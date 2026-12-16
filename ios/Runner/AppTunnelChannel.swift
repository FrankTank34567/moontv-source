import AVFoundation
#if !MOONTV_NO_APP_TUNNEL
import AppTunnel
#endif
import Flutter
import Foundation
import Network
import Security
import UIKit
import VisionKit

#if !MOONTV_NO_APP_TUNNEL
/// The iPhone/iPad app's own way home (APP-TUNNEL-DESIGN-2026-10-10).
///
/// A userspace WireGuard peer with its own network stack runs inside the app
/// (native/app_tunnel, Go, linked as AppTunnel.xcframework). It is not an iOS
/// VPN: the phone's own VPN keeps its slot and our sealed UDP rides inside it.
/// The paired home server's address in the app is http://127.0.0.1:<port>;
/// every connection made there goes to the TV server over the home LAN when
/// the LAN answers with the paired server's Id, otherwise through WireGuard.
///
/// Only the iOS Runner links this. The Apple TV target never does.
final class AppTunnelController {
  static let shared = AppTunnelController()

  private let keychainService = "moontv.apptunnel"
  private let keychainAccount = "home"
  private let preferLanKey = "moontv.apptunnel.preferLan"
  private var pathMonitor: NWPathMonitor?
  private let queue = DispatchQueue(label: "moontv.apptunnel")
  private(set) var pairing: [String: Any]?
  private var foregroundObserver: NSObjectProtocol?

  /// The per-launch secret the Go forwarder requires on every connection's
  /// first request (`X-MoonTV-Tunnel`), audit 2026-10-11 A-9 / N-1: iOS does
  /// not isolate loopback TCP between apps, so without it any app on the
  /// phone could reach the home server through 127.0.0.1:<port>. Minted
  /// once per process from the system CSPRNG, handed to Go in the start
  /// config and to Dart in `publicInfo()["token"]`; never written anywhere.
  let launchToken: String = AppTunnelController.makeLaunchToken()

  private init() {}

  static func makeLaunchToken() -> String {
    var bytes = [UInt8](repeating: 0, count: 16)
    let status = SecRandomCopyBytes(kSecRandomDefault, bytes.count, &bytes)
    if status != errSecSuccess {
      // SecRandomCopyBytes failing is not a case Apple documents on iOS; the
      // fallback is the system generator behind Swift's random(in:).
      bytes = (0..<16).map { _ in UInt8.random(in: 0...255) }
    }
    return bytes.map { String(format: "%02x", $0) }.joined()
  }

  /// Called before the Flutter engine runs, so the loopback address answers
  /// before the app's first request to it.
  func startIfPaired() {
    #if targetEnvironment(simulator)
      // Simulator test hook (no phone build compiles it; the Runner target has
      // no DEBUG condition): pair from a link in a file
      // (`SIMCTL_CHILD_MOONTV_TUNNEL_PAIR_FILE=... xcrun simctl launch`), because
      // `simctl openurl` stops at a system "Open in" prompt on a headless
      // simulator.
      if let path = ProcessInfo.processInfo.environment["MOONTV_TUNNEL_PAIR_FILE"],
        let text = try? String(contentsOfFile: path, encoding: .utf8),
        let c = URLComponents(string: text.trimmingCharacters(in: .whitespacesAndNewlines))?
          .queryItems?.first(where: { $0.name == "c" })?.value,
        let p = Self.decodePayload(c), (p["v"] as? Int) == 1
      {
        NSLog("MTV-TUNNEL test pairing from file stored: %@", savePairing(p) ? "yes" : "no")
      }
    #endif
    guard let stored = loadPairing() else { return }
    let reply = start(pairing: stored)
    // Never the keys: only whether it started and why not.
    NSLog("MTV-TUNNEL start: ok=%@ port=%@ error=%@", "\(reply["ok"] ?? "nil")",
          "\(reply["port"] ?? "-")", "\(reply["error"] ?? "")")
    // Token kept and the add guarded: a second `startIfPaired()` used to add
    // a second observer (audit 2026-10-11 B-14).
    if foregroundObserver == nil {
      foregroundObserver = NotificationCenter.default.addObserver(
        forName: UIApplication.willEnterForegroundNotification, object: nil, queue: nil
      ) { [weak self] _ in
        MtvTunnelRecheck()
        self?.settleAndReport()
      }
    }
  }

  /// The Dart side of `moontv/app_tunnel`, for `pathChanged` (set by
  /// AppTunnelChannel when the Flutter engine is up).
  weak var channel: FlutterMethodChannel?

  private let settleQueue = DispatchQueue(label: "moontv.apptunnel.settle")
  private var settling = false
  private var settleAgain = false
  private var lastReportedGen = -1

  /// After a path update (the owner 2026-10-17, Wi-Fi to cellular and back): wait
  /// for the Go side's decision to finish and, when the path it uses really
  /// changed (`pathGen` moved), tell Dart with the status, so the server
  /// probe, the WebSocket, the downloads and a playing channel react at
  /// once and only to a real change. connectivity_plus cannot do this: it
  /// does not see a move between two Wi-Fi networks, NWPathMonitor does.
  func settleAndReport() {
    settleQueue.async { [weak self] in
      guard let self else { return }
      if self.settling {
        self.settleAgain = true
        return
      }
      self.settling = true
      defer { self.settling = false }
      repeat {
        self.settleAgain = false
        let deadline = Date().addingTimeInterval(20)
        var st = self.status()
        while (st["deciding"] as? Bool) == true, Date() < deadline {
          Thread.sleep(forTimeInterval: 0.2)
          st = self.status()
        }
        let gen = (st["pathGen"] as? NSNumber)?.intValue ?? -1
        if gen >= 0, gen != self.lastReportedGen {
          self.lastReportedGen = gen
          // The endpoint is the household's address, and NSLog keeps it in
          // the device log of a release build (privacy audit 2026-11-15):
          // a debug build names it, a release one says only whether it has one.
          #if DEBUG
          let endpoint = "\(st["endpoint"] ?? "-")"
          #else
          let endpoint = st["endpoint"] == nil ? "-" : "set"
          #endif
          NSLog("MTV-TUNNEL path: mode=%@ endpoint=%@ gen=%d",
                "\(st["mode"] ?? "?")", endpoint, gen)
          DispatchQueue.main.async { [weak self] in
            self?.channel?.invokeMethod("pathChanged", arguments: st)
          }
        }
      } while self.settleAgain
    }
  }

  var preferLan: Bool {
    get { UserDefaults.standard.object(forKey: preferLanKey) as? Bool ?? true }
    set {
      UserDefaults.standard.set(newValue, forKey: preferLanKey)
      MtvTunnelSetPreferLan(newValue ? 1 : 0)
    }
  }

  /// Turns the pairing payload into the Go side's Config and starts it.
  @discardableResult
  func start(pairing p: [String: Any]) -> [String: Any] {
    var cfg: [String: Any] = [
      "privateKey": p["pk"] as? String ?? "",
      "peerPublicKey": p["spk"] as? String ?? "",
      "address": p["addr"] as? String ?? "",
      "endpoints": p["ep"] as? [String] ?? [],
      "target": p["target"] as? String ?? "",
      "listenPort": p["lp"] as? Int ?? 0,
      "preferLan": preferLan,
      "token": launchToken,
    ]
    if let psk = p["psk"] as? String { cfg["presharedKey"] = psk }
    if let lan = p["lan"] as? String { cfg["lan"] = lan }
    if let sid = p["sid"] as? String { cfg["serverId"] = sid }
    if let info = p["info"] as? [String] { cfg["info"] = info }
    guard let json = try? JSONSerialization.data(withJSONObject: cfg),
      let text = String(data: json, encoding: .utf8)
    else { return ["ok": false, "error": "bad pairing"] }
    let reply = call { text.withCString { MtvTunnelStart(UnsafeMutablePointer(mutating: $0)) } }
    if reply["ok"] as? Bool == true {
      pairing = p
      watchPath()
      watchEndpoints()
    }
    return reply
  }

  private var endpointTimer: DispatchSourceTimer?

  /// The site publishes its current public address (no outside DDNS, the owner
  /// 2026-10-10) and the Go side adopts it whenever it can reach home. This
  /// keeps the Keychain copy in step, so the next launch away from home dials
  /// the new address. Only the endpoint list is rewritten.
  private func watchEndpoints() {
    guard endpointTimer == nil else { return }
    let timer = DispatchSource.makeTimerSource(queue: .main)  // pairing is touched on main only
    timer.schedule(deadline: .now() + 20, repeating: 60)
    timer.setEventHandler { [weak self] in self?.persistEndpointsIfChanged() }
    timer.resume()
    endpointTimer = timer
  }

  func persistEndpointsIfChanged() {
    guard var p = pairing,
      let eps = status()["endpoints"] as? [String], !eps.isEmpty,
      eps != (p["ep"] as? [String] ?? [])
    else { return }
    p["ep"] = eps
    if savePairing(p) {
      pairing = p
      NSLog("MTV-TUNNEL endpoints refreshed from the site: %d", eps.count)
    }
  }

  private func watchPath() {
    guard pathMonitor == nil else { return }
    let monitor = NWPathMonitor()
    // Wi-Fi to cellular, home to away, a VPN on or off: decide again, and
    // tell Dart once the decision is in.
    monitor.pathUpdateHandler = { [weak self] _ in
      MtvTunnelRecheck()
      self?.settleAndReport()
    }
    monitor.start(queue: queue)
    pathMonitor = monitor
  }

  func status() -> [String: Any] { call { MtvTunnelStatus() } }

  func forget() {
    MtvTunnelStop()
    endpointTimer?.cancel()
    endpointTimer = nil
    pathMonitor?.cancel()
    pathMonitor = nil
    pairing = nil
    let query: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: keychainService,
      kSecAttrAccount as String: keychainAccount,
    ]
    SecItemDelete(query as CFDictionary)
  }

  private func call(_ body: () -> UnsafeMutablePointer<CChar>?) -> [String: Any] {
    guard let raw = body() else { return [:] }
    defer { MtvTunnelFree(raw) }
    let data = Data(String(cString: raw).utf8)
    return (try? JSONSerialization.jsonObject(with: data)) as? [String: Any] ?? [:]
  }

  // The pairing holds the phone's private key: Keychain only, this device
  // only (never in a backup or on another phone), readable after first unlock
  // so playback that continues in the background keeps its way home.
  func savePairing(_ p: [String: Any]) -> Bool {
    guard let data = try? JSONSerialization.data(withJSONObject: p) else { return false }
    let base: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: keychainService,
      kSecAttrAccount as String: keychainAccount,
    ]
    SecItemDelete(base as CFDictionary)
    var add = base
    add[kSecValueData as String] = data
    add[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
    let status = SecItemAdd(add as CFDictionary, nil)
    if status != errSecSuccess { NSLog("MTV-TUNNEL keychain add failed: %d", status) }
    return status == errSecSuccess
  }

  func loadPairing() -> [String: Any]? {
    let query: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: keychainService,
      kSecAttrAccount as String: keychainAccount,
      kSecReturnData as String: true,
      kSecMatchLimit as String: kSecMatchLimitOne,
    ]
    var out: CFTypeRef?
    guard SecItemCopyMatching(query as CFDictionary, &out) == errSecSuccess,
      let data = out as? Data
    else { return nil }
    return (try? JSONSerialization.jsonObject(with: data)) as? [String: Any]
  }

  /// Decodes the `c` parameter of moonfin://tunnel?v=1&c=... (base64url JSON).
  static func decodePayload(_ c: String) -> [String: Any]? {
    var s = c.replacingOccurrences(of: "-", with: "+").replacingOccurrences(of: "_", with: "/")
    while s.count % 4 != 0 { s += "=" }
    guard let data = Data(base64Encoded: s) else { return nil }
    return (try? JSONSerialization.jsonObject(with: data)) as? [String: Any]
  }

  /// What Dart may see: never the keys.
  func publicInfo() -> [String: Any]? {
    guard let p = pairing ?? loadPairing() else { return nil }
    return [
      "site": p["site"] as? String ?? "",
      "name": p["name"] as? String ?? "",
      "device": p["dev"] as? String ?? "",
      "serverId": p["sid"] as? String ?? "",
      "port": p["lp"] as? Int ?? 0,
      "address": "http://127.0.0.1:\(p["lp"] as? Int ?? 0)",
      // Every request to `address` must carry `X-MoonTV-Tunnel: <token>`
      // (Dio's default headers, the player's and the image loaders' request
      // headers, the WebSocket upgrade). Per launch: read it from `info` at
      // each start, never store it.
      "token": launchToken,
      "preferLan": preferLan,
      // The paired TV server on the home LAN (host:port), so a download made
      // at home can go there directly on the system's background downloads
      // (DOWNLOADS-2026-10-10 section 3). An address, not a key.
      "lan": p["lan"] as? String ?? "",
    ]
  }
}

/// Method channel `moontv/app_tunnel` for lib/data/services/app_tunnel_service.dart.
final class AppTunnelChannel: NSObject {
  private let channel: FlutterMethodChannel

  init(messenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(name: "moontv/app_tunnel", binaryMessenger: messenger)
    super.init()
    AppTunnelController.shared.channel = channel
    channel.setMethodCallHandler { call, result in
      let ctl = AppTunnelController.shared
      let args = call.arguments as? [String: Any] ?? [:]
      switch call.method {
      case "info":
        result(ctl.publicInfo())
      case "pair":
        guard let c = args["payload"] as? String,
          let p = AppTunnelController.decodePayload(c),
          (p["v"] as? Int) == 1
        else {
          result(FlutterError(code: "bad_payload", message: "Not a pairing code", details: nil))
          return
        }
        // A pairing link arrives from outside the app (a QR code, a message),
        // and replacing the home this phone is paired with is not something a
        // link gets to do on its own: the Dart side shows the confirmation
        // sheet and passes `confirmedReplace: true` (audit 2026-10-11 N-4).
        if (ctl.pairing ?? ctl.loadPairing()) != nil, args["confirmedReplace"] as? Bool != true {
          result(FlutterError(
            code: "already_paired",
            message: "This phone is already paired with a home; replacing it needs confirmation.",
            details: nil))
          return
        }
        let reply = ctl.start(pairing: p)
        guard reply["ok"] as? Bool == true else {
          result(FlutterError(code: "start_failed", message: reply["error"] as? String, details: nil))
          return
        }
        guard ctl.savePairing(p) else {
          ctl.forget()
          result(FlutterError(code: "keychain", message: "Could not store the pairing", details: nil))
          return
        }
        result(ctl.publicInfo())
      case "status":
        result(ctl.status())
      case "setPreferLan":
        ctl.preferLan = args["on"] as? Bool ?? true
        result(nil)
      case "recheck":
        MtvTunnelRecheck()
        ctl.settleAndReport()
        result(nil)
      case "forget":
        ctl.forget()
        result(nil)
      case "scan":
        PairingCodeScanner.shared.scan(result: result)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }
}

#else

/// Store builds (tool/app_store/archive.sh sets MOONTV_NO_APP_TUNNEL unless the
/// build asks for the tunnel, security review 2026-11-17): the in-app tunnel
/// is the household's way home and no store build switches it on
/// (MOONFIN_APP_TUNNEL), so its WireGuard (wireguard-go: ChaCha20-Poly1305,
/// Curve25519, implemented in the app rather than by iOS) is left out of the
/// binary altogether. Nothing here references the AppTunnel library, so the
/// linker takes none of it; archive.sh proves that on the archived Runner.
/// The channel is not registered: the Dart side never calls it with the
/// tunnel switched off (AppTunnelService.enabled).
final class AppTunnelController {
  static let shared = AppTunnelController()
  private init() {}
  func startIfPaired() {}
}

final class AppTunnelChannel: NSObject {
  init(messenger: FlutterBinaryMessenger) { super.init() }
}

#endif

/// Settings > "Connect to home" (the owner 2026-10-17): reads the square code the
/// television shows with VisionKit's own scanner (iOS 16+; no extra library).
/// Answers the `moonfin://tunnel` link, nil for Cancel, or a FlutterError
/// `unsupported` (no camera reader: the simulator, an old device) or
/// `camera_denied`. The link is a secret: it is handed to Dart and never
/// logged.
final class PairingCodeScanner: NSObject, DataScannerViewControllerDelegate {
  static let shared = PairingCodeScanner()
  private var pending: FlutterResult?
  private weak var presented: UIViewController?

  func scan(result: @escaping FlutterResult) {
    DispatchQueue.main.async {
      guard self.pending == nil else {
        result(FlutterError(code: "busy", message: "Already reading a code", details: nil))
        return
      }
      guard DataScannerViewController.isSupported else {
        result(FlutterError(code: "unsupported", message: "No camera reader here", details: nil))
        return
      }
      switch AVCaptureDevice.authorizationStatus(for: .video) {
      case .authorized:
        self.present(result: result)
      case .notDetermined:
        AVCaptureDevice.requestAccess(for: .video) { granted in
          DispatchQueue.main.async {
            if granted {
              self.present(result: result)
            } else {
              result(FlutterError(code: "camera_denied", message: nil, details: nil))
            }
          }
        }
      default:
        result(FlutterError(code: "camera_denied", message: nil, details: nil))
      }
    }
  }

  private func topController() -> UIViewController? {
    let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
    var top = scenes.flatMap { $0.windows }.first { $0.isKeyWindow }?.rootViewController
    while let next = top?.presentedViewController { top = next }
    return top
  }

  private func present(result: @escaping FlutterResult) {
    guard DataScannerViewController.isAvailable, let host = topController() else {
      result(FlutterError(code: "unsupported", message: "The camera reader is not available", details: nil))
      return
    }
    let scanner = DataScannerViewController(
      recognizedDataTypes: [.barcode(symbologies: [.qr])],
      qualityLevel: .balanced,
      recognizesMultipleItems: false,
      isHighFrameRateTrackingEnabled: false,
      isHighlightingEnabled: true
    )
    scanner.delegate = self
    scanner.title = "Point at the code on the television."
    scanner.navigationItem.leftBarButtonItem = UIBarButtonItem(
      systemItem: .cancel,
      primaryAction: UIAction { [weak self] _ in self?.finish(nil) }
    )
    let nav = UINavigationController(rootViewController: scanner)
    nav.modalPresentationStyle = .fullScreen
    pending = result
    presented = nav
    host.present(nav, animated: true) {
      do {
        try scanner.startScanning()
      } catch {
        self.finish(FlutterError(code: "unsupported", message: "The camera did not start", details: nil))
      }
    }
  }

  private func finish(_ answer: Any?) {
    guard let result = pending else { return }
    pending = nil
    let done = { result(answer) }
    if let p = presented {
      presented = nil
      (p as? UINavigationController)?.viewControllers
        .compactMap { $0 as? DataScannerViewController }
        .forEach { $0.stopScanning() }
      p.dismiss(animated: true, completion: done)
    } else {
      done()
    }
  }

  func dataScanner(
    _ dataScanner: DataScannerViewController, didAdd addedItems: [RecognizedItem],
    allItems: [RecognizedItem]
  ) {
    for item in addedItems {
      if case .barcode(let code) = item, let text = code.payloadStringValue,
        text.hasPrefix("moonfin://tunnel")
      {
        finish(text)
        return
      }
    }
  }
}
