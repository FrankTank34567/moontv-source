import UIKit

/// Owns the Stage 2 detail panel over the native player screen for films,
/// episodes and recordings (TVOS-PLAYBACK-AND-GUIDE-SPEC.md §4.1 to §4.6).
///
/// The player screen (`AppleTvPlayerViewController`) is Stage 0/1: clean
/// video, or its own OSD. It reports the Stage 1 -> 2 press through
/// `onExpandInfo`; this presents the panel over it, keeps the OSD held for the
/// duration (`holdsOsdForInfoPanel`), and on collapse asks the player to show
/// its status bar again so the viewer lands on Stage 1, never on clean video
/// (spec §4.5). The channel creates one of these per presented player and
/// tears it down with the player.
@MainActor
final class PlaybackInfoCoordinator {
    private weak var host: AppleTvPlayerViewController?
    private let progress: () -> PlaybackInfoPanelViewController.Progress
    private let togglePlayPause: () -> Void
    private let send: ([String: Any]) -> Void
    private var model: PlaybackInfoModel?
    private weak var panel: PlaybackInfoPanelViewController?
    private var isTearingDown = false

    init(
        host: AppleTvPlayerViewController,
        progress: @escaping () -> PlaybackInfoPanelViewController.Progress,
        togglePlayPause: @escaping () -> Void,
        send: @escaping ([String: Any]) -> Void
    ) {
        self.host = host
        self.progress = progress
        self.togglePlayPause = togglePlayPause
        self.send = send
    }

    var isExpanded: Bool { panel != nil }

    /// A fresh payload from Dart. Applied in place when the panel is up, so
    /// an episode change under an open panel never shows the previous item.
    func apply(_ args: [String: Any]) {
        guard let parsed = PlaybackInfoModel(args) else {
            MoonTvLog.probe("MTV-INFO native setPlaybackInfo ignored: no title in payload")
            return
        }
        model = parsed
        panel?.apply(parsed)
    }

    /// Spec §4.1: Stage 1 -> 2.
    func expand(cause: String) {
        guard let host, panel == nil, host.presentedViewController == nil else { return }
        guard let model else {
            MoonTvLog.probe("MTV-INFO native expand refused (\(cause)): no info pushed yet")
            return
        }
        let vc = PlaybackInfoPanelViewController(
            model: model, progress: progress, togglePlayPause: togglePlayPause)
        vc.onCollapsed = { [weak self] cause in self?.panelDidCollapse(cause: cause) }
        host.holdsOsdForInfoPanel = true
        panel = vc
        // The panel animates its own rise (spec §4.6), so UIKit's modal
        // transition is switched off.
        host.present(vc, animated: false)
        MoonTvLog.probe("MTV-INFO native stage statusBar -> expanded (\(cause))")
        send(["event": "infoExpanded", "cause": cause])
    }

    /// Spec §4.5: Stage 2 -> 1, from Dart (a queue change, an exit).
    func collapse(cause: String) {
        panel?.collapse(cause: cause)
    }

    private func panelDidCollapse(cause: String) {
        panel = nil
        guard let host else { return }
        host.holdsOsdForInfoPanel = false
        if !isTearingDown {
            // Spec §4.5: a collapse from Stage 2 lands on Stage 1.
            host.showStatusBar()
        }
        MoonTvLog.probe("MTV-INFO native stage expanded -> statusBar (\(cause))")
        send(["event": "infoCollapsed", "cause": cause])
    }

    /// The player is going away; nothing here may touch it afterwards.
    func tearDown() {
        isTearingDown = true
        host?.holdsOsdForInfoPanel = false
        if let panel {
            panel.onCollapsed = nil
            panel.dismiss(animated: false)
        }
        panel = nil
        host = nil
    }
}
