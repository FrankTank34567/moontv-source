#!/usr/bin/env python3
"""The structural checks App Store Connect runs on an uploaded build, run here first.

  preflight.py <Runner.app> [--ipa-root <dir>] [--build <n>] [--bundle-id <id>] [--signing distribution|any]

<Runner.app> is the app inside an unpacked .ipa (--ipa-root is the folder holding Payload/, for the
Signatures/ folder of SDK signatures) or inside an .xcarchive (--signing any: an archive is signed for
development; the export re-signs it). tool/app_store/preflight.sh unpacks and calls this, with the
purpose strings, the privacy manifests, the notices, the privacy scan and Apple's own validate-app.

Every check prints one line: "ok   <id>: ...", "WARN <id>: ..." or "FAIL <id>: ...". Nothing stops at the
first failure; the exit code is 1 when any check FAILs. The ids are the ones in the inventory,
.spec/APP-STORE-READINESS-2026-11-16.md, "Preflight", which gives Apple's source for each.

A WARN is a rule from Apple's documentation that Apple's upload or processing did not enforce on the
builds of 2026-11-15 to 11-17 (2026111604 to 2026111607 were all accepted with it): printed every run
so it is decided, not found later.
"""
import argparse
import datetime
import glob
import json
import os
import plistlib
import re
import subprocess
import sys

# Apple, Upcoming requirements: from 2026-04-28 apps uploaded to App Store Connect must be built with
# Xcode 26 or later and the iOS 26 / tvOS 26 SDK (https://developer.apple.com/news/upcoming-requirements/).
MIN_SDK = {'iphoneos': 26, 'appletvos': 26}
MIN_XCODE = 2600
TEAM = '<team ID>'

# Apple's list of commonly used third-party SDKs that must carry their own privacy manifest (and, as a
# binary dependency, a signature): https://developer.apple.com/support/third-party-SDK-requirements/
# Names as Apple lists them; matched against framework names and SwiftPM/CocoaPods resource bundles.
THIRD_PARTY_SDKS = {
    'Abseil', 'AFNetworking', 'Alamofire', 'AppAuth', 'BoringSSL', 'openssl_grpc', 'Capacitor', 'Charts',
    'connectivity_plus', 'Cordova', 'device_info_plus', 'DKImagePickerController', 'DKPhotoGallery',
    'FBAEMKit', 'FBLPromises', 'FBSDKCoreKit', 'FBSDKCoreKit_Basics', 'FBSDKLoginKit', 'FBSDKShareKit',
    'file_picker', 'FirebaseABTesting', 'FirebaseAuth', 'FirebaseCore', 'FirebaseCoreDiagnostics',
    'FirebaseCoreExtension', 'FirebaseCoreInternal', 'FirebaseCrashlytics', 'FirebaseDynamicLinks',
    'FirebaseFirestore', 'FirebaseInstallations', 'FirebaseMessaging', 'FirebaseRemoteConfig', 'Flutter',
    'flutter_inappwebview', 'flutter_local_notifications', 'fluttertoast', 'FMDB', 'geolocator_apple',
    'GoogleDataTransport', 'GoogleSignIn', 'GoogleToolboxForMac', 'GoogleUtilities', 'grpcpp', 'GTMAppAuth',
    'GTMSessionFetcher', 'hermes', 'image_picker_ios', 'IQKeyboardManager', 'IQKeyboardManagerSwift',
    'Kingfisher', 'leveldb', 'Lottie', 'MBProgressHUD', 'nanopb', 'OneSignal', 'OneSignalCore',
    'OneSignalExtension', 'OneSignalOutcomes', 'OpenSSL', 'OrderedSet', 'package_info', 'package_info_plus',
    'path_provider', 'path_provider_ios', 'Promises', 'Protobuf', 'Reachability', 'RealmSwift', 'RxCocoa',
    'RxRelay', 'RxSwift', 'SDWebImage', 'share_plus', 'shared_preferences_ios', 'SnapKit', 'sqflite',
    'Starscream', 'SVProgressHUD', 'SwiftyGif', 'SwiftyJSON', 'Toast', 'UnityFramework', 'url_launcher',
    'url_launcher_ios', 'video_player_avfoundation', 'wakelock', 'webview_flutter_wkwebview',
}

# App Intents the store build may carry: none in the app itself, and in an extension only these,
# each not discoverable (so neither Siri nor Shortcuts offers it) and named by no App Shortcut.
# Siri comes back in household builds only (MOONTV_SIRI); a store build refuses it.
ALLOWED_INTENTS = {
    # The CALM widget's one button (ios/MoonTVWidgets/CalmWidget.swift): Button(intent:) needs an
    # AppIntent; isDiscoverable false, no App Shortcut (W2, the owner 2026-11).
    ('MoonTVWidgets.appex', 'PutCalmOnTheTVIntent'),
}

results = []


def report(level, cid, msg):
    results.append((level, cid, msg))
    print(f'{level:<4} {cid}: {msg}', flush=True)


def ok(cid, msg):
    report('ok', cid, msg)


def warn(cid, msg):
    report('WARN', cid, msg)


def fail(cid, msg):
    report('FAIL', cid, msg)


def run(*cmd):
    return subprocess.run(cmd, capture_output=True, text=True, errors='replace')


def load_plist(path):
    try:
        with open(path, 'rb') as f:
            return plistlib.load(f)
    except (OSError, plistlib.InvalidFileException, ValueError):
        return None


def vtuple(s):
    try:
        return tuple(int(x) for x in str(s).split('.'))
    except ValueError:
        return (0,)


def is_macho(path):
    try:
        with open(path, 'rb') as f:
            magic = f.read(4)
    except OSError:
        return False
    return magic in (b'\xcf\xfa\xed\xfe', b'\xce\xfa\xed\xfe', b'\xca\xfe\xba\xbe', b'\xfe\xed\xfa\xcf',
                     b'\xfe\xed\xfa\xce', b'\xbe\xba\xfe\xca')


def rel(app, p):
    return os.path.relpath(p, os.path.dirname(app))


class App:
    def __init__(self, path):
        self.path = path
        self.info = load_plist(os.path.join(path, 'Info.plist')) or {}
        plats = self.info.get('CFBundleSupportedPlatforms') or ['']
        self.platform = {'iPhoneOS': 'iphoneos', 'AppleTVOS': 'appletvos'}.get(plats[0], plats[0])
        self.extensions = sorted(glob.glob(os.path.join(path, 'PlugIns', '*.appex')) +
                                 glob.glob(os.path.join(path, 'Extensions', '*.appex')))
        self.frameworks = sorted(glob.glob(os.path.join(path, 'Frameworks', '*.framework')))
        for x in self.extensions:
            self.frameworks += sorted(glob.glob(os.path.join(x, 'Frameworks', '*.framework')))
        self.machos = []
        for root, dirs, files in os.walk(path):
            for f in files:
                p = os.path.join(root, f)
                if not os.path.islink(p) and is_macho(p):
                    self.machos.append(p)
        self.machos.sort()
        self._undef = {}

    def undefined(self, binary):
        if binary not in self._undef:
            self._undef[binary] = set(run('xcrun', 'nm', '-u', '-j', binary).stdout.split())
        return self._undef[binary]

    def bundles(self):
        return [self.path] + self.extensions


def bundle_exe(bundle):
    d = load_plist(os.path.join(bundle, 'Info.plist')) or {}
    name = d.get('CFBundleExecutable')
    return os.path.join(bundle, name) if name else None


# ---- identity and versions ----------------------------------------------------------------------

def check_identity(app, want_id, want_build):
    info = app.info
    bid = info.get('CFBundleIdentifier', '')
    if want_id and bid != want_id:
        fail('BUNDLE-ID', f'CFBundleIdentifier {bid!r}, the App Store record is {want_id!r}')
    else:
        ok('BUNDLE-ID', bid)
    if info.get('CFBundlePackageType') != 'APPL':
        fail('BUNDLE-ID', f'CFBundlePackageType {info.get("CFBundlePackageType")!r}, wanted APPL')
    short, build = str(info.get('CFBundleShortVersionString', '')), str(info.get('CFBundleVersion', ''))
    # Apple: one to three period-separated non-negative integers, for both.
    pat = re.compile(r'^\d+(\.\d+){0,2}$')
    if not pat.match(short):
        fail('VERSION', f'CFBundleShortVersionString {short!r} is not 1 to 3 period-separated integers (ITMS-90060)')
    if not pat.match(build):
        fail('VERSION', f'CFBundleVersion {build!r} is not 1 to 3 period-separated integers')
    if want_build and build != want_build:
        fail('VERSION', f'CFBundleVersion {build}, wanted {want_build}')
    if pat.match(short) and pat.match(build):
        ok('VERSION', f'{short} ({build})')
    for x in app.extensions:
        d = load_plist(os.path.join(x, 'Info.plist')) or {}
        n = os.path.basename(x)
        xid = d.get('CFBundleIdentifier', '')
        if not xid.startswith(bid + '.') or '.' in xid[len(bid) + 1:]:
            fail('EXTENSION', f'{n}: CFBundleIdentifier {xid!r} must be {bid}.<one component> (ITMS-90347)')
        if str(d.get('CFBundleShortVersionString')) != short:
            fail('EXTENSION', f'{n}: CFBundleShortVersionString {d.get("CFBundleShortVersionString")} is not the app\'s {short} (ITMS-90473)')
        if str(d.get('CFBundleVersion')) != build:
            fail('EXTENSION', f'{n}: CFBundleVersion {d.get("CFBundleVersion")} is not the app\'s {build} (ITMS-90473)')
        if d.get('CFBundlePackageType') != 'XPC!':
            fail('EXTENSION', f'{n}: CFBundlePackageType {d.get("CFBundlePackageType")!r}, wanted XPC!')
        ext = d.get('NSExtension') or {}
        point = ext.get('NSExtensionPointIdentifier') or (d.get('EXAppExtensionAttributes') or {}).get('EXExtensionPointIdentifier')
        if not point:
            fail('EXTENSION', f'{n}: no NSExtension/NSExtensionPointIdentifier')
        if os.path.isdir(os.path.join(x, 'Frameworks')):
            fail('EXTENSION', f'{n} has a Frameworks folder; frameworks belong in the app (ITMS-90206)')
        if os.path.isdir(os.path.join(x, 'PlugIns')):
            fail('EXTENSION', f'{n} has a PlugIns folder; extensions cannot nest (ITMS-90206)')
        exe = bundle_exe(x)
        if not exe or not os.path.isfile(exe):
            fail('EXTENSION', f'{n}: CFBundleExecutable missing')
        if vtuple(d.get('MinimumOSVersion', '0')) < vtuple(info.get('MinimumOSVersion', '0')):
            warn('EXTENSION', f'{n}: MinimumOSVersion {d.get("MinimumOSVersion")} below the app\'s')
        ok('EXTENSION', f'{n}: {xid}, {point}')


def check_platform(app):
    info, plat = app.info, app.platform
    if plat not in MIN_SDK:
        fail('PLATFORM', f'CFBundleSupportedPlatforms {info.get("CFBundleSupportedPlatforms")} is not a device platform')
        return
    if info.get('DTPlatformName') != plat:
        fail('PLATFORM', f'DTPlatformName {info.get("DTPlatformName")!r}: not a {plat} build (simulator?)')
    fam = info.get('UIDeviceFamily') or []
    want = {1, 2} if plat == 'iphoneos' else {3}
    if not fam or not set(fam) <= want:
        fail('PLATFORM', f'UIDeviceFamily {fam} on {plat}')
    for b in app.bundles():
        d = load_plist(os.path.join(b, 'Info.plist')) or {}
        sdk = re.sub(r'^[a-z]+', '', str(d.get('DTSDKName', '')))
        n = os.path.basename(b)
        if vtuple(sdk or '0')[0] < MIN_SDK[plat]:
            fail('SDK', f'{n}: built with the {d.get("DTSDKName")} SDK; uploads need the {plat} {MIN_SDK[plat]} SDK or later (ITMS-90725)')
        elif int(str(d.get('DTXcode', '0')) or 0) < MIN_XCODE:
            fail('SDK', f'{n}: DTXcode {d.get("DTXcode")}; uploads need Xcode {MIN_XCODE // 100} or later')
        else:
            ok('SDK', f'{n}: {d.get("DTSDKName")}, Xcode {d.get("DTXcode")} ({d.get("DTXcodeBuild")})')
    if not info.get('MinimumOSVersion'):
        fail('MINOS', 'no MinimumOSVersion in the app Info.plist')
    elif plat == 'iphoneos' and vtuple(info['MinimumOSVersion']) < (13,):
        fail('MINOS', f'MinimumOSVersion {info["MinimumOSVersion"]}: iOS apps must target iOS 13 or later (since 2026-09-09)')
    # A beta Xcode's build ends in a letter (27A5280a); App Store Connect refuses its builds (ITMS-90534).
    for b in app.bundles():
        xb = str((load_plist(os.path.join(b, 'Info.plist')) or {}).get('DTXcodeBuild', ''))
        if re.search(r'[a-z]$', xb):
            fail('SDK', f'{os.path.basename(b)}: built with beta Xcode {xb} (ITMS-90534)')
    caps = info.get('UIRequiredDeviceCapabilities') or []
    if isinstance(caps, dict):
        caps = [k for k, v in caps.items() if v]
    if 'armv7' in caps:
        fail('CAPABILITIES', 'UIRequiredDeviceCapabilities names armv7 (32-bit); the App Store is arm64 only')
    else:
        ok('CAPABILITIES', f'UIRequiredDeviceCapabilities {caps}')


# ---- Info.plist rules ------------------------------------------------------------------------------

def check_plist_rules(app):
    info, plat = app.info, app.platform
    if 'ITSAppUsesNonExemptEncryption' not in info:
        fail('EXPORT-COMPLIANCE', 'ITSAppUsesNonExemptEncryption missing: every build waits on the export compliance question')
    elif info['ITSAppUsesNonExemptEncryption'] is True and not info.get('ITSEncryptionExportComplianceCode'):
        warn('EXPORT-COMPLIANCE', 'ITSAppUsesNonExemptEncryption true and no ITSEncryptionExportComplianceCode: App Store Connect asks for documentation')
    else:
        ok('EXPORT-COMPLIANCE', f'ITSAppUsesNonExemptEncryption {info["ITSAppUsesNonExemptEncryption"]}')
    # The UIScene life cycle: with the SDK after iOS 26 an app without a scene manifest does not
    # launch (TN3187); Moon TV builds with the 27 SDK.
    scenes = (info.get('UIApplicationSceneManifest') or {}).get('UISceneConfigurations') or {}
    if 'UIWindowSceneSessionRoleApplication' not in scenes:
        fail('SCENE', 'no UIApplicationSceneManifest window scene: an app built with the 27 SDK must use the UIScene life cycle')
    else:
        ok('SCENE', 'UIApplicationSceneManifest has a window scene')
    launch = info.get('UILaunchStoryboardName')
    if launch:
        sb = glob.glob(os.path.join(app.path, '**', launch + '.storyboardc'), recursive=True)
        if not sb:
            fail('LAUNCH', f'UILaunchStoryboardName {launch!r} but no {launch}.storyboardc in the bundle')
        else:
            ok('LAUNCH', f'launch storyboard {rel(app.path, sb[0])}')
    elif 'UILaunchScreen' in info:
        ok('LAUNCH', 'UILaunchScreen')
    else:
        fail('LAUNCH', 'no UILaunchStoryboardName or UILaunchScreen (ITMS-90475/90476)')
    if plat == 'iphoneos':
        fam = info.get('UIDeviceFamily') or []
        orient = info.get('UISupportedInterfaceOrientations~ipad') or info.get('UISupportedInterfaceOrientations') or []
        if 2 in fam:
            if info.get('UIRequiresFullScreen'):
                warn('IPAD-MULTITASKING', 'UIRequiresFullScreen is set; Apple deprecated it in iOS 26 and ignores it in a future release')
            else:
                need = {'UIInterfaceOrientationPortrait', 'UIInterfaceOrientationPortraitUpsideDown',
                        'UIInterfaceOrientationLandscapeLeft', 'UIInterfaceOrientationLandscapeRight'}
                if not need <= set(orient):
                    fail('IPAD-MULTITASKING', f'an iPad app without UIRequiresFullScreen must list all four orientations (ITMS-90474): has {sorted(orient)}')
                else:
                    ok('IPAD-MULTITASKING', 'all four iPad orientations')
        if not info.get('UISupportedInterfaceOrientations'):
            fail('ORIENTATIONS', 'no UISupportedInterfaceOrientations')
    modes = info.get('UIBackgroundModes') or []
    if 'processing' in modes and not info.get('BGTaskSchedulerPermittedIdentifiers'):
        fail('BACKGROUND', "UIBackgroundModes has 'processing' and BGTaskSchedulerPermittedIdentifiers is empty")
    if 'location' in modes and not info.get('NSLocationAlwaysAndWhenInUseUsageDescription'):
        fail('BACKGROUND', "UIBackgroundModes has 'location' and no NSLocationAlwaysAndWhenInUseUsageDescription")
    if 'bluetooth-central' in modes and not info.get('NSBluetoothAlwaysUsageDescription'):
        fail('BACKGROUND', "UIBackgroundModes has 'bluetooth-central' and no NSBluetoothAlwaysUsageDescription")
    ok('BACKGROUND', f'UIBackgroundModes {modes}')
    for b in app.bundles():
        d = load_plist(os.path.join(b, 'Info.plist')) or {}
        if d.get('NSBonjourServices') and not str(d.get('NSLocalNetworkUsageDescription', '')).strip():
            fail('LOCAL-NETWORK', f'{os.path.basename(b)}: NSBonjourServices without NSLocalNetworkUsageDescription')
    ats = info.get('NSAppTransportSecurity') or {}
    if ats.get('NSAllowsArbitraryLoads'):
        warn('ATS', 'NSAllowsArbitraryLoads true (home servers on plain http): App Review may ask why; say so in the review notes')


# ---- icons -----------------------------------------------------------------------------------------

def assets(car):
    r = run('xcrun', 'assetutil', '--info', car)
    try:
        return json.loads(r.stdout)[1:]
    except (ValueError, IndexError):
        return None


def check_icons(app):
    info, car = app.info, os.path.join(app.path, 'Assets.car')
    if not os.path.isfile(car):
        fail('ICON', 'no Assets.car: the app icon must come from an asset catalog (ITMS-90713)')
        return
    rends = assets(car)
    if rends is None:
        fail('ICON', 'assetutil cannot read Assets.car')
        return
    if app.platform == 'iphoneos':
        names = {k: ((info.get(k) or {}).get('CFBundlePrimaryIcon') or {}).get('CFBundleIconName')
                 for k in ('CFBundleIcons', 'CFBundleIcons~ipad')}
        if not names['CFBundleIcons']:
            fail('ICON', 'no CFBundleIcons/CFBundlePrimaryIcon/CFBundleIconName (ITMS-90713)')
            return
        if 2 in (info.get('UIDeviceFamily') or []) and not names['CFBundleIcons~ipad']:
            fail('ICON', 'an iPad app without CFBundleIcons~ipad/CFBundlePrimaryIcon/CFBundleIconName (ITMS-90713)')
        name = names['CFBundleIcons']
        big = [r for r in rends if r.get('Name') == name and r.get('AssetType') == 'Icon Image'
               and r.get('PixelWidth') == 1024 and r.get('PixelHeight') == 1024
               and not re.search(r'-(dark|tinted)', str(r.get('RenditionName')))]
        if not big:
            fail('ICON', f'no 1024x1024 App Store icon in {name} (ITMS-90704)')
        elif not all(r.get('Opaque') for r in big):
            fail('ICON', f'the 1024x1024 {name} icon has an alpha channel (ITMS-90717)')
        else:
            idioms = sorted({r.get('Idiom') for r in big})
            ok('ICON', f'{name}: 1024x1024 opaque App Store icon ({", ".join(idioms)}), asset catalog')
        return
    # tvOS: a layered (Image Stack) icon named by CFBundleIcons/CFBundlePrimaryIcon, the App Store
    # icon 1280x768, the Home screen icon 400x240 and 800x480, and the Top Shelf images.
    name = (info.get('CFBundleIcons') or {}).get('CFBundlePrimaryIcon')
    if isinstance(name, dict):
        name = name.get('CFBundleIconName')
    if not name:
        fail('ICON', 'no CFBundleIcons/CFBundlePrimaryIcon on tvOS')
        return
    stacks = [r for r in rends if r.get('AssetType') == 'ImageStack' and r.get('Name') == name]
    if not stacks:
        fail('ICON', f'{name!r} is not a layered image stack in Assets.car (ITMS-90523)')

    def have(n, w, h, idiom=None):
        return any(r.get('Name', '').split('/')[0] in (n, n + ' - App Store') and r.get('PixelWidth') == w
                   and r.get('PixelHeight') == h and (idiom is None or r.get('Idiom') == idiom) for r in rends)

    missing = [f'{w}x{h}' for w, h, idiom in ((400, 240, 'tv'), (800, 480, 'tv'), (1280, 768, 'marketing'))
               if not have(name, w, h, idiom)]
    backs = [r for r in rends if r.get('Name', '').startswith(name) and '/Back/' in r.get('Name', '')]
    if missing:
        fail('ICON', f'{name}: no {", ".join(missing)} rendition (Home screen 400x240 @1x, 800x480 @2x; App Store 1280x768)')
    elif backs and not all(r.get('Opaque') for r in backs):
        fail('ICON', f'{name}: the back layer has transparency; it must be opaque (ITMS-90523)')
    else:
        ok('ICON', f'{name}: layered, 400x240, 800x480 and the 1280x768 App Store icon, opaque back layer')
    top = info.get('TVTopShelfImage') or {}
    for key, sizes in (('TVTopShelfPrimaryImage', ((1920, 720), (3840, 1440))),
                       ('TVTopShelfPrimaryImageWide', ((2320, 720), (4640, 1440)))):
        n = top.get(key)
        if not n:
            fail('TOP-SHELF', f'no TVTopShelfImage/{key} (ITMS-90513, ITMS-90471)')
            continue
        miss = [f'{w}x{h}' for w, h in sizes if not have(n, w, h)]
        clear = [r for r in rends if r.get('Name') == n and r.get('Opaque') is False]
        if miss:
            fail('TOP-SHELF', f'{key} {n!r}: no {", ".join(miss)} rendition (ITMS-90471)')
        elif clear:
            fail('TOP-SHELF', f'{key} {n!r} has transparency; Top Shelf images must be opaque (ITMS-90497)')
        else:
            ok('TOP-SHELF', f'{key} {n!r}: {" and ".join(f"{w}x{h}" for w, h in sizes)}')


# ---- binaries --------------------------------------------------------------------------------------

def check_binaries(app, ipa_root=None):
    plat_ok = {'iphoneos': {'IOS'}, 'appletvos': {'TVOS'}}.get(app.platform, set())
    app_min = vtuple(app.info.get('MinimumOSVersion', '0'))
    allowed = set()
    for b in app.bundles():
        e = bundle_exe(b)
        if e:
            allowed.add(e)
    for f in app.frameworks:
        e = bundle_exe(f)
        if e:
            allowed.add(e)
    bad_arch, sim, bitcode, stray, private, objects, over_minos, text_big = [], [], [], [], [], [], [], []
    swift_embedded = []
    for m in app.machos:
        r = rel(app.path, m)
        archs = run('lipo', '-archs', m).stdout.split()
        if not archs or set(archs) - {'arm64', 'arm64e'}:
            bad_arch.append(f'{r} ({" ".join(archs) or "none"})')
        loads = run('otool', '-l', m).stdout
        if 'filetype' in loads:
            pass
        hdr = run('otool', '-h', '-v', m).stdout
        if re.search(r'\bOBJECT\b', hdr):
            objects.append(r)
        if re.search(r'segname __LLVM\b', loads):
            bitcode.append(r)
        plats = set(re.findall(r'^\s*platform (\S+)', run('xcrun', 'vtool', '-show-build', m).stdout, re.M))
        if plats and not plats <= plat_ok:
            sim.append(f'{r} ({" ".join(sorted(plats))})')
        minos = re.findall(r'^\s*minos (\S+)', run('xcrun', 'vtool', '-show-build', m).stdout, re.M)
        # An extension may need a newer OS than the app (it is then simply not offered below it).
        own = next((x for x in app.extensions if m.startswith(x + '/')), None)
        floor = vtuple((load_plist(os.path.join(own, 'Info.plist')) or {}).get('MinimumOSVersion', '0')) if own else app_min
        if minos and vtuple(minos[0]) > floor:
            over_minos.append(f'{r} minos {minos[0]}')
        for seg in re.finditer(r'segname __TEXT\n\s+vmaddr \S+\n\s+vmsize (0x[0-9a-f]+)', loads):
            if int(seg.group(1), 16) > 500 * 1024 * 1024:
                text_big.append(f'{r} __TEXT {int(seg.group(1), 16) // 2**20} MB')
        if m not in allowed and not (m.endswith('.dylib') and '/Frameworks/' in m):
            stray.append(r)
        for line in run('otool', '-L', m).stdout.splitlines()[1:]:
            if '/PrivateFrameworks/' in line:
                private.append(f'{r}: {line.strip().split(" (")[0]}')
            if '@rpath/libswift' in line:
                swift_embedded.append(f'{r}: {line.strip().split(" (")[0]}')
    n = len(app.machos)
    (fail('ARCH', 'not arm64 only (ITMS-90087): ' + '; '.join(bad_arch)) if bad_arch
     else ok('ARCH', f'{n} Mach-O files, arm64 only'))
    (fail('ARCH', 'built for another platform or the simulator (ITMS-90087): ' + '; '.join(sim)) if sim
     else ok('ARCH', f'every Mach-O is built for {"/".join(sorted(plat_ok))}, none for a simulator'))
    (fail('BITCODE', 'bitcode (__LLVM segment), refused since Xcode 14 (ITMS-90482): ' + ', '.join(bitcode)) if bitcode
     else ok('BITCODE', 'no bitcode'))
    (fail('STRUCTURE', 'object files in the bundle (ITMS-90171): ' + ', '.join(objects)) if objects
     else ok('STRUCTURE', 'no object files'))
    (fail('STRUCTURE', 'Mach-O files outside a bundle executable or Frameworks (ITMS-90171): ' + ', '.join(stray)) if stray
     else ok('STRUCTURE', 'every Mach-O is a bundle executable or an embedded framework'))
    (fail('PRIVATE-API', 'links a private framework (ITMS-90338): ' + '; '.join(private)) if private
     else ok('PRIVATE-API', 'no PrivateFrameworks linked'))
    (fail('SIZE', 'an executable over the 500 MB __TEXT limit: ' + ', '.join(text_big)) if text_big
     else ok('SIZE', 'every __TEXT under 500 MB'))
    if swift_embedded and not (ipa_root and os.path.isdir(os.path.join(ipa_root, 'SwiftSupport'))):
        (fail if ipa_root else warn)('STRUCTURE', 'binaries load Swift libraries from the bundle and the .ipa has no SwiftSupport/ (ITMS-90426): ' + '; '.join(swift_embedded))
    else:
        ok('STRUCTURE', 'no embedded Swift runtime needed (Swift is in the OS)' if not swift_embedded else 'SwiftSupport/ present')
    misplaced = [rel(app.path, p) for p in glob.glob(os.path.join(app.path, '**', '*.appex'), recursive=True)
                 if os.path.basename(os.path.dirname(p)) not in ('PlugIns', 'Extensions')]
    (fail('STRUCTURE', 'app extensions outside PlugIns/ (ITMS-90680): ' + ', '.join(misplaced)) if misplaced
     else ok('STRUCTURE', 'every extension is in PlugIns/'))
    sources = [rel(app.path, os.path.join(r_, f)) for r_, _, fs in os.walk(app.path) for f in fs
               if re.search(r'\.(swift|m|mm|c|cc|cpp|o)$', f)]
    if sources:
        warn('STRUCTURE', f'{len(sources)} source or object file(s) in the bundle (ITMS-90171 names stray files): ' + ', '.join(sources[:8]))
    if over_minos:
        # A FAIL since 2026-11-17: tvOS App.framework at 27.2 under an app that says 26.0 was accepted by
        # Apple (2026111607) but would not be loaded by a tvOS 26 device. archive.sh's framework_minos.py
        # fix lowers codeless stubs; anything with code is to be built for the app's minimum.
        fail('MINOS', f'binaries built for a newer OS than the app\'s MinimumOSVersion {app.info.get("MinimumOSVersion")} '
                      f'(a device below it may not load them; ITMS-90208): ' + '; '.join(over_minos))
    else:
        ok('MINOS', f'no binary needs more than MinimumOSVersion {app.info.get("MinimumOSVersion")}')
    total = sum(os.path.getsize(os.path.join(r, f)) for r, _, fs in os.walk(app.path) for f in fs
                if not os.path.islink(os.path.join(r, f)))
    (fail('SIZE', f'the app is {total / 2**30:.1f} GB uncompressed; the limit is 4 GB') if total > 4 * 2**30
     else ok('SIZE', f'{total / 2**20:.0f} MB uncompressed (limit 4 GB)'))


def check_frameworks(app):
    app_min = vtuple(app.info.get('MinimumOSVersion', '0'))
    statics = [rel(app.path, p) for p in glob.glob(os.path.join(app.path, '**', '*.a'), recursive=True)]
    (fail('STRUCTURE', 'static libraries in the bundle (ITMS-90171): ' + ', '.join(statics)) if statics
     else ok('STRUCTURE', 'no static libraries'))
    nested = [rel(app.path, p) for f in app.frameworks for p in glob.glob(os.path.join(f, 'Frameworks', '*'))]
    (fail('STRUCTURE', 'frameworks inside frameworks (ITMS-90205): ' + ', '.join(nested)) if nested
     else ok('STRUCTURE', 'no nested frameworks'))
    probs, above, unlike = [], [], []
    plat_name = {'iphoneos': 'iPhoneOS', 'appletvos': 'AppleTVOS'}.get(app.platform)
    for f in app.frameworks:
        n = os.path.basename(f)
        d = load_plist(os.path.join(f, 'Info.plist'))
        if d is None:
            probs.append(f'{n}: no Info.plist')
            continue
        # CFBundleSupportedPlatforms is not required: Flutter.framework has none and was accepted.
        for k in ('CFBundleExecutable', 'CFBundleIdentifier', 'CFBundleShortVersionString', 'CFBundleVersion',
                  'MinimumOSVersion'):
            if not d.get(k):
                probs.append(f'{n}: no {k}')
        if d.get('CFBundlePackageType') != 'FMWK':
            probs.append(f'{n}: CFBundlePackageType {d.get("CFBundlePackageType")!r}')
        sp = d.get('CFBundleSupportedPlatforms') or []
        if sp and plat_name not in sp:
            probs.append(f'{n}: CFBundleSupportedPlatforms {sp}')
        if d.get('CFBundleShortVersionString') and not re.match(r'^\d+(\.\d+){0,2}$', str(d['CFBundleShortVersionString'])):
            probs.append(f'{n}: CFBundleShortVersionString {d["CFBundleShortVersionString"]!r}')
        exe = bundle_exe(f)
        if not exe or not os.path.isfile(exe):
            probs.append(f'{n}: executable missing')
        if d.get('MinimumOSVersion') and vtuple(d['MinimumOSVersion']) > app_min:
            above.append(f'{n} {d["MinimumOSVersion"]}')
        if exe and os.path.isfile(exe) and d.get('MinimumOSVersion'):
            bm = re.search(r'^\s*minos (\S+)', run('xcrun', 'vtool', '-show-build', exe).stdout, re.M)
            if bm and vtuple(bm.group(1)) != vtuple(d['MinimumOSVersion']):
                unlike.append(f'{n} plist {d["MinimumOSVersion"]}, binary {bm.group(1)}')
    (fail('FRAMEWORK-PLIST', 'framework Info.plist problems (ITMS-90057/90056/90360): ' + '; '.join(probs)) if probs
     else ok('FRAMEWORK-PLIST', f'{len(app.frameworks)} frameworks, each with a complete Info.plist'))
    if above:
        fail('FRAMEWORK-PLIST', f'framework MinimumOSVersion above the app\'s {app.info.get("MinimumOSVersion")} '
                                f'(ITMS-90208): ' + ', '.join(above))
    if unlike:
        warn('FRAMEWORK-PLIST', 'framework MinimumOSVersion differs from its binary\'s LC_BUILD_VERSION minos '
                                '(archive.sh\'s framework_minos.py fix makes them agree): ' + ', '.join(unlike))


def check_deprecated(app):
    hits = []
    for m in app.machos:
        if '_OBJC_CLASS_$_UIWebView' in app.undefined(m):
            hits.append(rel(app.path, m))
    (fail('UIWEBVIEW', 'references UIWebView, refused since 2020 (ITMS-90809): ' + ', '.join(hits)) if hits
     else ok('UIWEBVIEW', 'no UIWebView'))


def check_private_exit(app):
    """UIApplication's private `suspend` (Back on Home goes to the Home Screen) is a household-build feature
    only (the owner 2026-11-30, "Drop the private call"; MOONTV_HOUSEHOLD_EXIT in build-tvos.sh's profile builds).
    Each branch of MoonTvFlutterViewController.leaveToHomeScreen compiles its own literal into the Runner:
    a store app must carry "MTV-STORE-EXIT-HINT" and not "MTV-HOUSEHOLD-EXIT". The `suspend` selector cannot
    be the test: AetherEngine, linked statically, names the public URLSessionDataTask.suspend(), so it is in
    every Runner (re-review 2026-11-30). tvOS only: the call was only ever tvos/Runner code."""
    if app.platform != 'appletvos':
        ok('PRIVATE-EXIT', 'not a tvOS app (the private exit was only ever tvOS code)')
        return
    exe = bundle_exe(app.path)
    data = b''
    for m in (exe, os.path.join(app.path, 'Runner.debug.dylib') if exe else None):
        if m and os.path.isfile(m):
            with open(m, 'rb') as f:
                data += f.read()
    house = data.count(b'\0MTV-HOUSEHOLD-EXIT\0')
    store = data.count(b'\0MTV-STORE-EXIT-HINT\0')
    if house:
        fail('PRIVATE-EXIT', 'the Runner holds the household exit (the private UIApplication suspend call, guideline '
                             '2.5.1): MOONTV_HOUSEHOLD_EXIT or DEBUG reached the Swift compiler')
    elif not store:
        fail('PRIVATE-EXIT', 'the Runner holds neither exit mark: built from a commit before 2026-11-30, or '
                             'MoonTvFlutterViewController changed; the store exit cannot be proved')
    else:
        ok('PRIVATE-EXIT', 'the store exit (MTV-STORE-EXIT-HINT), no household exit: no private suspend call')


def check_push(app, ents):
    sel = re.compile(rb'(?<![A-Za-z0-9_:])registerForRemoteNotifications\0')
    users = []
    for m in app.machos:
        with open(m, 'rb') as f:
            if sel.search(f.read()):
                users.append(rel(app.path, m))
    has_aps = any('aps-environment' in (e or {}) for e in ents.values())
    if users and not has_aps:
        warn('PUSH', 'registerForRemoteNotifications is named but no bundle has aps-environment: App Store Connect '
                     'mails ITMS-90078 when the app registers for push without it: ' + ', '.join(users))
    else:
        ok('PUSH', 'aps-environment matches what the binaries ask for' if users else 'no push registration')


# ---- App Intents, App Shortcuts and Siri (store builds) -----------------------------------------------

def check_siri(app, ents):
    for b in app.bundles():
        n = os.path.basename(b)
        d = load_plist(os.path.join(b, 'Info.plist')) or {}
        for k in ('INIntentsSupported', 'IntentsSupported', 'INAlternativeAppNames', 'NSSiriUsageDescription'):
            if k in d or k in ((d.get('NSExtension') or {}).get('NSExtensionAttributes') or {}):
                fail('SIRI', f'{n}/Info.plist has {k}: Siri is household builds only')
        point = (d.get('NSExtension') or {}).get('NSExtensionPointIdentifier', '')
        if point.startswith('com.apple.intents'):
            fail('SIRI', f'{n} is an Intents extension ({point}): Siri is household builds only')
        if 'com.apple.developer.siri' in (ents.get(b) or {}):
            fail('SIRI', f'{n} is signed with com.apple.developer.siri')
        md = os.path.join(b, 'Metadata.appintents')
        if not os.path.isdir(md):
            continue
        if b == app.path:
            fail('SIRI', f'{n} carries Metadata.appintents: App Intents in the app are Siri and Shortcuts; household builds only (MOONTV_SIRI)')
        try:
            with open(os.path.join(md, 'extract.actionsdata')) as f:
                a = json.load(f)
        except (OSError, ValueError):
            fail('SIRI', f'{n}/Metadata.appintents has no readable extract.actionsdata')
            continue
        for k in ('autoShortcuts', 'assistantIntents', 'assistantEntities', 'negativePhrases',
                  'assistantIntentNegativePhrases'):
            if a.get(k):
                fail('SIRI', f'{n}/Metadata.appintents has {k} ({len(a[k])}): App Shortcuts and Siri phrases are household builds only')
        for name, act in (a.get('actions') or {}).items():
            disc = act.get('isDiscoverable', True) or (act.get('visibilityMetadata') or {}).get('isDiscoverable', False)
            if disc:
                fail('SIRI', f'{n}: intent {name} is discoverable (Shortcuts and Siri offer it)')
            elif (n, name) not in ALLOWED_INTENTS and b != app.path:
                fail('SIRI', f'{n}: intent {name} is not in preflight.py ALLOWED_INTENTS')
            elif b != app.path:
                ok('SIRI', f'{n}: intent {name} (not discoverable, no App Shortcut; the widget button)')
    for m in app.machos:
        syms = app.undefined(m)
        if any('AppShortcutsProvider' in s or 'AppShortcutsBuilder' in s for s in syms) \
                or any(s.startswith('_$s10AppIntents0A17ShortcutsProvider') for s in syms):
            fail('SIRI', f'{rel(app.path, m)} references AppShortcutsProvider: App Shortcuts are household builds only')
    if not any(r[0] == 'FAIL' and r[1] == 'SIRI' for r in results):
        ok('SIRI', 'no Siri: no App Intents in the app, no App Shortcut, no Intents extension, no Siri entitlement')


# ---- privacy manifests are valid (TN3181) ---------------------------------------------------------

REASONS = {
    'NSPrivacyAccessedAPICategoryFileTimestamp': {'DDA9.1', 'C617.1', '3B52.1', '0A2A.1'},
    'NSPrivacyAccessedAPICategorySystemBootTime': {'35F9.1', '8FFB.1', '3D61.1'},
    'NSPrivacyAccessedAPICategoryDiskSpace': {'85F4.1', 'E174.1', '7D9E.1', 'B728.1'},
    'NSPrivacyAccessedAPICategoryActiveKeyboards': {'3EC4.1', '54BD.1'},
    'NSPrivacyAccessedAPICategoryUserDefaults': {'CA92.1', '1C8F.1', 'C56D.1', 'AC6B.1'},
}


def manifest_problems(d):
    """(level, problem) for one parsed manifest, by TN3181's rules."""
    out = []
    tracking, domains = d.get('NSPrivacyTracking'), d.get('NSPrivacyTrackingDomains')
    if tracking is not None and not isinstance(tracking, bool):
        out.append(('FAIL', 'NSPrivacyTracking is not a Boolean'))
    if domains is not None and (not isinstance(domains, list) or not all(isinstance(x, str) for x in domains)):
        out.append(('FAIL', 'NSPrivacyTrackingDomains is not an array of strings'))
    elif domains:
        if tracking is not True:
            out.append(('FAIL', 'NSPrivacyTracking false with NSPrivacyTrackingDomains entries'))
        bad = [x for x in domains if '/' in x or '?' in x or '.' not in x]
        if bad:
            out.append(('FAIL', f'tracking domains with a path, query or no domain: {bad}'))
    elif tracking is True:
        out.append(('FAIL', 'NSPrivacyTracking true with no NSPrivacyTrackingDomains'))
    types = d.get('NSPrivacyAccessedAPITypes')
    if types is None:
        return out
    if not isinstance(types, list) or not all(isinstance(t, dict) for t in types):
        out.append(('FAIL', 'NSPrivacyAccessedAPITypes is not an array of dictionaries'))
        return out
    if not types:
        # TN3181: "The value is an empty array of dictionaries" is invalid; "If NSPrivacyAccessedAPITypes is
        # empty, remove it". A FAIL since 2026-11-17: privacy_manifests.py fix removes every one in the archive.
        out.append(('FAIL', 'NSPrivacyAccessedAPITypes is an empty array, which TN3181 calls invalid (remove the key; '
                            'archive.sh\'s privacy_manifests.py fix does)'))
    for t in types:
        cat, why = t.get('NSPrivacyAccessedAPIType'), t.get('NSPrivacyAccessedAPITypeReasons')
        if cat not in REASONS:
            out.append(('FAIL', f'NSPrivacyAccessedAPIType {cat!r} is not a required-reason category (ITMS-91054)'))
            continue
        if not isinstance(why, list) or not why:
            out.append(('FAIL', f'{cat}: no NSPrivacyAccessedAPITypeReasons'))
        elif not set(why) <= REASONS[cat]:
            out.append(('FAIL', f'{cat}: reasons {sorted(set(why) - REASONS[cat])} are not Apple\'s for it'))
    return out


def check_manifests(app):
    found = sorted(glob.glob(os.path.join(app.path, '**', 'PrivacyInfo.xcprivacy'), recursive=True))
    bad = 0
    for p in found:
        r = rel(app.path, p)
        d = load_plist(p)
        if not isinstance(d, dict):
            fail('MANIFEST-VALID', f'{r} is not a property list (plutil -lint) (ITMS-91056)')
            bad += 1
            continue
        for _, msg in manifest_problems(d):
            fail('MANIFEST-VALID', f'{r}: {msg} (ITMS-91056)')
            bad += 1
    if not bad:
        ok('MANIFEST-VALID', f'{len(found)} privacy manifests parse, with valid categories, reasons and tracking keys')


# ---- third-party SDKs ------------------------------------------------------------------------------

def sdk_name(bundle_name):
    """The SDK a framework or resource bundle is, if it is on Apple's list."""
    base = bundle_name.rsplit('.', 1)[0]
    cands = {base}
    # SwiftPM resource bundles are <package>_<target>.bundle; CocoaPods ones <pod>.bundle or <pod>_Privacy.bundle.
    if '_' in base:
        cands |= {base.split('_', 1)[1], base.split('_', 1)[0], base.rsplit('_', 1)[0]}
    cands |= {re.sub(r'_(ios|tvos|darwin|foundation|apple|Privacy)$', '', c) for c in list(cands)}
    for c in sorted(cands, key=len, reverse=True):
        if c in THIRD_PARTY_SDKS:
            return c
    return None


def check_sdks(app, ipa_root):
    sigs = set()
    if ipa_root and os.path.isdir(os.path.join(ipa_root, 'Signatures')):
        sigs = {s.split('.xcframework')[0] for s in os.listdir(os.path.join(ipa_root, 'Signatures'))}
    found = {}
    for f in app.frameworks:
        s = sdk_name(os.path.basename(f))
        if s:
            found.setdefault(s, []).append(('framework', f))
    for b in sorted(glob.glob(os.path.join(app.path, '*.bundle'))):
        s = sdk_name(os.path.basename(b))
        if s:
            found.setdefault(s, []).append(('bundle', b))
    unsigned = []
    for s, where in sorted(found.items()):
        # A framework may keep its manifest in a resource bundle of its own (OrderedSet.framework/
        # OrderedSet_privacy.bundle); a static SDK in a <name>_privacy.bundle beside its resources.
        manifest = any(glob.glob(os.path.join(p, '**', 'PrivacyInfo.xcprivacy'), recursive=True) for _, p in where) \
            or any(glob.glob(os.path.join(app.path, f'{os.path.basename(p).rsplit(".", 1)[0]}_[Pp]rivacy.bundle', 'PrivacyInfo.xcprivacy'))
                   for _, p in where)
        kinds = {k for k, _ in where}
        names = ', '.join(os.path.basename(p) for _, p in where)
        if not manifest and 'framework' in kinds:
            fail('SDK-MANIFEST', f'{s} ({names}) is on Apple\'s third-party SDK list and ships no PrivacyInfo.xcprivacy (ITMS-91061)')
        elif not manifest:
            warn('SDK-MANIFEST', f'{s} ({names}) is on Apple\'s list and its resource bundle has no PrivacyInfo.xcprivacy '
                                 f'(statically linked; Apple accepted 2026111604-07 with it, ITMS-91061 if it starts to)')
        else:
            ok('SDK-MANIFEST', f'{s}: manifest in {names}')
        if 'framework' in kinds and ipa_root and s not in sigs:
            unsigned.append(s)
    if unsigned:
        warn('SDK-SIGNATURE', f'listed SDKs embedded as frameworks with no Signatures/<name>.xcframework-*.signature: '
                              f'{", ".join(unsigned)}. ITMS-91065 wants one from a BINARY (prebuilt) SDK only; those '
                              f'built here from source need none. Flutter.framework is prebuilt and copied by '
                              f'Flutter\'s own build phase, so Xcode records no signature (accepted 2026111604-07)')
    if ipa_root:
        ok('SDK-SIGNATURE', f'{len(sigs)} xcframework signature(s) recorded: {", ".join(sorted(sigs)) or "none"}')


# ---- signing ---------------------------------------------------------------------------------------

def entitlements(bundle):
    r = subprocess.run(['codesign', '-d', '--entitlements', ':-', bundle], capture_output=True)
    try:
        return plistlib.loads(r.stdout) if r.stdout.strip() else {}
    except Exception:  # noqa: BLE001 (codesign prints a blob header on some versions)
        return {}


def profile(bundle):
    p = os.path.join(bundle, 'embedded.mobileprovision')
    if not os.path.isfile(p):
        return None
    r = subprocess.run(['security', 'cms', '-D', '-i', p], capture_output=True)
    try:
        return plistlib.loads(r.stdout)
    except Exception:  # noqa: BLE001
        return None


def _matches(have, allowed):
    if isinstance(allowed, str) and allowed.endswith('*'):
        return isinstance(have, str) and have.startswith(allowed[:-1])
    return have == allowed


def entitlement_allowed(key, have, allowed):
    if isinstance(have, list):
        pool = allowed if isinstance(allowed, list) else [allowed]
        return all(any(_matches(h, a) for a in pool) for h in have)
    if isinstance(have, bool) and isinstance(allowed, bool):
        return (not have) or allowed
    if isinstance(allowed, list):
        return any(_matches(have, a) for a in allowed)
    return _matches(have, allowed)


def check_signing(app, mode):
    ents = {}
    r = run('codesign', '--verify', '--deep', '--strict', app.path)
    (fail('SIGNATURE', f'codesign --verify --deep --strict: {r.stderr.strip()[:300]}') if r.returncode
     else ok('SIGNATURE', 'codesign --verify --deep --strict'))
    now = datetime.datetime.now(datetime.timezone.utc)
    want_plat = {'iphoneos': 'iOS', 'appletvos': 'tvOS'}.get(app.platform)
    unsigned = []
    for b in app.bundles() + app.frameworks:
        dv = run('codesign', '-dvv', b).stderr
        auth = re.findall(r'^Authority=(.*)$', dv, re.M)
        if mode == 'distribution' and (not auth or not auth[0].startswith('Apple Distribution')):
            unsigned.append(f'{os.path.basename(b)} ({auth[0] if auth else "unsigned"})')
    if unsigned:
        fail('SIGNATURE', 'not signed by Apple Distribution: ' + ', '.join(unsigned))
    elif mode == 'distribution':
        ok('SIGNATURE', f'{len(app.bundles()) + len(app.frameworks)} bundles signed by Apple Distribution')
    for b in app.bundles():
        n = os.path.basename(b)
        d = load_plist(os.path.join(b, 'Info.plist')) or {}
        bid = d.get('CFBundleIdentifier', '')
        e = entitlements(b)
        ents[b] = e
        pp = profile(b)
        if pp is None:
            fail('PROFILE', f'{n}: no readable embedded.mobileprovision (ITMS-90161)')
            continue
        team = (pp.get('TeamIdentifier') or [TEAM])[0]
        allowed = pp.get('Entitlements') or {}
        if not _matches(f'{team}.{bid}', allowed.get('application-identifier', '')):
            fail('PROFILE', f'{n}: the profile is for {allowed.get("application-identifier")}, the bundle is {team}.{bid}')
        if e.get('application-identifier') != f'{team}.{bid}':
            fail('ENTITLEMENTS', f'{n}: application-identifier {e.get("application-identifier")!r}, wanted {team}.{bid}')
        if want_plat and want_plat not in (pp.get('Platform') or []):
            fail('PROFILE', f'{n}: profile platform {pp.get("Platform")}, wanted {want_plat}')
        exp = pp.get('ExpirationDate')
        if exp and exp.replace(tzinfo=datetime.timezone.utc) < now:
            fail('PROFILE', f'{n}: profile {pp.get("Name")!r} expired {exp:%Y-%m-%d}')
        if mode == 'distribution':
            if pp.get('ProvisionedDevices') or pp.get('ProvisionsAllDevices'):
                fail('PROFILE', f'{n}: {pp.get("Name")!r} is not an App Store profile (device list or all devices)')
            if e.get('get-task-allow'):
                fail('ENTITLEMENTS', f'{n}: get-task-allow true (a development signature, ITMS-90046)')
            if e.get('aps-environment') not in (None, 'production'):
                fail('ENTITLEMENTS', f'{n}: aps-environment {e.get("aps-environment")!r}, wanted production')
        extra = [k for k, v in e.items() if k not in allowed or not entitlement_allowed(k, v, allowed[k])]
        if extra:
            fail('ENTITLEMENTS', f'{n}: signed with entitlements its profile does not grant (ITMS-90161/90046): {", ".join(extra)}')
        else:
            days = (exp.replace(tzinfo=datetime.timezone.utc) - now).days if exp else '?'
            ok('ENTITLEMENTS', f'{n}: {len(e)} entitlements, all granted by {pp.get("Name")!r} (ends in {days} days)')
    return ents


def main(argv):
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('app')
    ap.add_argument('--ipa-root')
    ap.add_argument('--build')
    ap.add_argument('--bundle-id', default='com.moontv.app')
    ap.add_argument('--signing', choices=('distribution', 'any'), default='distribution')
    a = ap.parse_args(argv[1:])
    app = App(a.app.rstrip('/'))
    if not app.info:
        print(f'FAIL APP: no Info.plist in {a.app}', file=sys.stderr)
        return 2
    print(f'preflight: {app.path} ({app.platform}, {app.info.get("CFBundleShortVersionString")} '
          f'({app.info.get("CFBundleVersion")}), {len(app.machos)} Mach-O, {len(app.extensions)} extension(s))')
    check_identity(app, a.bundle_id, a.build)
    check_platform(app)
    check_plist_rules(app)
    check_icons(app)
    check_binaries(app, a.ipa_root)
    check_manifests(app)
    check_frameworks(app)
    check_deprecated(app)
    check_private_exit(app)
    ents = check_signing(app, a.signing)
    check_push(app, ents)
    check_siri(app, ents)
    check_sdks(app, a.ipa_root)
    fails = [r for r in results if r[0] == 'FAIL']
    warns = [r for r in results if r[0] == 'WARN']
    print(f'preflight.py: {len(fails)} FAIL, {len(warns)} WARN, {len(results) - len(fails) - len(warns)} ok')
    return 1 if fails else 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
