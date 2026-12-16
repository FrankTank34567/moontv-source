import UIKit

/// Stage 2 of the playback overlay for a film, episode or recording
/// (TVOS-PLAYBACK-AND-GUIDE-SPEC.md §4.1, §4.3, §4.5, §4.6), presented over
/// the native player screen, whose own OSD is Stage 1 and stays exactly where
/// it is underneath (the coordinator holds it on screen).
///
/// Geometry, on the 1920x1080 canvas the spec is written for:
///  - bottom-anchored panel, 600 pt tall (spec §4.1), grown upward from the
///    bottom edge; video stays visible above it;
///  - the panel's own blocks occupy the upper part of that 600 pt; the lower
///    250 pt are left to the player's OSD rows (its scrubber, times and
///    control row sit in the bottom 226 pt, measured from
///    `AppleTvPlayerViewController.setupOsd`), so nothing is drawn over a
///    control and the scrim fades out above them;
///  - 72% flat scrim with a 96 pt soft top (spec §4.1); no blur.
///
/// Content, top to bottom (the spec's blocks, adapted for items with no
/// channel or airing window; the mapping is documented in
/// `lib/playback/info/playback_info.dart`):
///  - the episode line (spec §4.2 row 3) with "N min left" at the right;
///  - block A: art 288x162 beside the description, up to four lines visible,
///    Down scrolls one line per press, a text hint says when there is more;
///  - block B: the detail chips on one line under the description;
///  - block C: "Up next" = the next item in the play queue (episodes);
///  - block D: the cast line and the director.
/// Nothing in it is focusable; Up and Menu collapse it (spec §4.5), Menu
/// never exits from here. Play/Pause on the remote still works.
final class PlaybackInfoPanelViewController: UIViewController {
    struct Progress {
        let positionSeconds: Double
        let durationSeconds: Double
        let rate: Double
    }

    /// Fired once, after the panel has left the screen, with what caused it
    /// ("up", "menu", "host", "system").
    var onCollapsed: ((String) -> Void)?

    private var model: PlaybackInfoModel
    private let progress: () -> Progress
    private let togglePlayPause: () -> Void

    // Spec §4.1 / §4.6 numbers.
    private let panelHeight: CGFloat = 600
    private let sideMargin: CGFloat = 96
    private let topPadding: CGFloat = 72
    private let bottomInset: CGFloat = 250
    private let scrimOpacity: CGFloat = 0.72
    private let expandDuration: TimeInterval = 0.24
    private let collapseDuration: TimeInterval = 0.18
    private let crossfadeDuration: TimeInterval = 0.12
    private let artSize = CGSize(width: 288, height: 162)
    private let bodyFont = UIFont.systemFont(ofSize: 26, weight: .regular)
    private let overviewVisibleLines = 4

    private let panel = UIView()
    private let scrim = CAGradientLayer()
    private let content = UIStackView()
    private let episodeLabel = UILabel()
    private let timeLeftLabel = UILabel()
    private let artView = UIImageView()
    private let overviewScroll = UIScrollView()
    private let overviewLabel = UILabel()
    private let chipsLabel = UILabel()
    private let moreHintLabel = UILabel()
    private let upNextLabel = UILabel()
    private let castLabel = UILabel()

    private var artUrlInFlight = ""
    private var tick: Timer?
    private var isCollapsing = false
    private var didReportCollapse = false
    private var didAnimateIn = false

    init(
        model: PlaybackInfoModel,
        progress: @escaping () -> Progress,
        togglePlayPause: @escaping () -> Void
    ) {
        self.model = model
        self.progress = progress
        self.togglePlayPause = togglePlayPause
        super.init(nibName: nil, bundle: nil)
        modalPresentationStyle = .overFullScreen
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private var reduceMotion: Bool { UIAccessibility.isReduceMotionEnabled }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .clear

        panel.translatesAutoresizingMaskIntoConstraints = false
        panel.clipsToBounds = true
        view.addSubview(panel)
        NSLayoutConstraint.activate([
            panel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            panel.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            panel.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            panel.heightAnchor.constraint(equalToConstant: panelHeight),
        ])

        // Spec §4.1: translucent flat scrim, 96 pt soft top; it fades out
        // again above the OSD rows so those keep their own ground.
        let dark = UIColor(white: 0, alpha: scrimOpacity).cgColor
        scrim.colors = [UIColor.clear.cgColor, dark, dark, UIColor.clear.cgColor]
        scrim.locations = [0, 0.16, 0.55, 0.70]
        panel.layer.addSublayer(scrim)

        content.translatesAutoresizingMaskIntoConstraints = false
        content.axis = .vertical
        content.alignment = .fill
        content.spacing = 6
        panel.addSubview(content)
        NSLayoutConstraint.activate([
            content.leadingAnchor.constraint(equalTo: panel.leadingAnchor, constant: sideMargin),
            content.trailingAnchor.constraint(equalTo: panel.trailingAnchor, constant: -sideMargin),
            content.topAnchor.constraint(equalTo: panel.topAnchor, constant: topPadding),
            content.bottomAnchor.constraint(
                lessThanOrEqualTo: panel.bottomAnchor, constant: -bottomInset),
        ])

        // Row: episode line, time left.
        episodeLabel.font = .systemFont(ofSize: 28, weight: .semibold)
        episodeLabel.textColor = .white
        episodeLabel.numberOfLines = 1
        episodeLabel.lineBreakMode = .byTruncatingTail
        episodeLabel.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        timeLeftLabel.font = .monospacedDigitSystemFont(ofSize: 26, weight: .medium)
        timeLeftLabel.textColor = UIColor(white: 1, alpha: 0.8)
        timeLeftLabel.textAlignment = .right
        timeLeftLabel.setContentHuggingPriority(.required, for: .horizontal)
        timeLeftLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        let head = UIStackView(arrangedSubviews: [episodeLabel, timeLeftLabel])
        head.axis = .horizontal
        head.alignment = .firstBaseline
        head.spacing = 24
        content.addArrangedSubview(head)

        // Block A + B: art beside description, chips beneath the description.
        artView.contentMode = .scaleAspectFill
        artView.clipsToBounds = true
        artView.layer.cornerRadius = 6
        artView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            artView.widthAnchor.constraint(equalToConstant: artSize.width),
            artView.heightAnchor.constraint(equalToConstant: artSize.height),
        ])

        overviewLabel.font = bodyFont
        overviewLabel.textColor = .white
        overviewLabel.numberOfLines = 0
        overviewLabel.translatesAutoresizingMaskIntoConstraints = false
        overviewScroll.translatesAutoresizingMaskIntoConstraints = false
        overviewScroll.isScrollEnabled = false
        overviewScroll.showsVerticalScrollIndicator = false
        overviewScroll.clipsToBounds = true
        overviewScroll.addSubview(overviewLabel)
        NSLayoutConstraint.activate([
            overviewLabel.leadingAnchor.constraint(equalTo: overviewScroll.contentLayoutGuide.leadingAnchor),
            overviewLabel.trailingAnchor.constraint(equalTo: overviewScroll.contentLayoutGuide.trailingAnchor),
            overviewLabel.topAnchor.constraint(equalTo: overviewScroll.contentLayoutGuide.topAnchor),
            overviewLabel.bottomAnchor.constraint(equalTo: overviewScroll.contentLayoutGuide.bottomAnchor),
            overviewLabel.widthAnchor.constraint(equalTo: overviewScroll.frameLayoutGuide.widthAnchor),
            overviewScroll.heightAnchor.constraint(
                equalToConstant: lineHeight * CGFloat(overviewVisibleLines)),
        ])

        chipsLabel.font = .systemFont(ofSize: 24, weight: .regular)
        chipsLabel.textColor = UIColor(white: 1, alpha: 0.75)
        chipsLabel.numberOfLines = 1
        chipsLabel.lineBreakMode = .byTruncatingTail
        chipsLabel.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        moreHintLabel.font = .systemFont(ofSize: 24, weight: .regular)
        moreHintLabel.textColor = UIColor(white: 1, alpha: 0.75)
        moreHintLabel.textAlignment = .right
        moreHintLabel.setContentHuggingPriority(.required, for: .horizontal)
        moreHintLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        // A glyph and a word, never colour alone (TIVO-DESIGN-PRINCIPLES §5).
        moreHintLabel.text = "\u{25BE} Down for more"
        moreHintLabel.isHidden = true
        let chipsRow = UIStackView(arrangedSubviews: [chipsLabel, moreHintLabel])
        chipsRow.axis = .horizontal
        chipsRow.spacing = 24

        let column = UIStackView(arrangedSubviews: [overviewScroll, chipsRow])
        column.axis = .vertical
        column.spacing = 6

        let body = UIStackView(arrangedSubviews: [artView, column])
        body.axis = .horizontal
        body.alignment = .top
        body.spacing = 28
        content.addArrangedSubview(body)

        // Block C and D.
        for label in [upNextLabel, castLabel] {
            label.font = bodyFont
            label.textColor = UIColor(white: 1, alpha: 0.8)
            label.numberOfLines = 1
            label.lineBreakMode = .byTruncatingTail
            content.addArrangedSubview(label)
        }

        // Menu belongs to a recognizer, the same arbitration the player screen
        // relies on: otherwise the system tears the panel down under us.
        let menuTap = UITapGestureRecognizer(target: self, action: #selector(handleMenuTap))
        menuTap.allowedPressTypes = [NSNumber(value: UIPress.PressType.menu.rawValue)]
        view.addGestureRecognizer(menuTap)
        for direction in [UISwipeGestureRecognizer.Direction.up, .down] {
            let swipe = UISwipeGestureRecognizer(target: self, action: #selector(handleSwipe(_:)))
            swipe.direction = direction
            view.addGestureRecognizer(swipe)
        }

        render()

        // Spec §4.6: the panel grows from the bottom edge; content fades in
        // 100 ms after the height animation starts. Reduce Motion: crossfade.
        if reduceMotion {
            panel.alpha = 0
        } else {
            panel.transform = CGAffineTransform(translationX: 0, y: panelHeight)
            content.alpha = 0
        }
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        scrim.frame = panel.bounds
        updateMoreHint()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard !didAnimateIn else { return }
        didAnimateIn = true
        if reduceMotion {
            UIView.animate(withDuration: crossfadeDuration) { self.panel.alpha = 1 }
        } else {
            let grow = UIViewPropertyAnimator(
                duration: expandDuration,
                controlPoint1: CGPoint(x: 0.2, y: 0.8), controlPoint2: CGPoint(x: 0.2, y: 1))
            grow.addAnimations { self.panel.transform = .identity }
            grow.startAnimation()
            let fade = UIViewPropertyAnimator(duration: crossfadeDuration, curve: .easeOut) {
                self.content.alpha = 1
            }
            fade.startAnimation(afterDelay: 0.1)
        }
        tick?.invalidate()
        tick = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.updateTimeLeft() }
        }
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        tick?.invalidate()
        tick = nil
        // Whatever took the panel down (the system's own Menu handling
        // included), the coordinator hears exactly once.
        if !didReportCollapse {
            didReportCollapse = true
            onCollapsed?("system")
        }
    }

    // MARK: - Content

    private var lineHeight: CGFloat { (bodyFont.lineHeight * 1.28).rounded() }

    func apply(_ next: PlaybackInfoModel) {
        model = next
        render()
        overviewScroll.setContentOffset(.zero, animated: false)
        view.setNeedsLayout()
    }

    private func render() {
        let m = model
        let separator = PlaybackInfoModel.separator
        let available = view.bounds.width - sideMargin * 2 - 24 - 160
        let font = episodeLabel.font ?? .systemFont(ofSize: 28, weight: .semibold)
        let line = PlaybackInfoModel.fitParts(m.episodeLineParts) { candidate in
            (candidate as NSString).size(withAttributes: [.font: font]).width <= max(400, available)
        }
        episodeLabel.text = line.isEmpty ? m.title : line
        episodeLabel.isHidden = false

        let overview = m.overview.trimmingCharacters(in: .whitespacesAndNewlines)
        overviewLabel.text = overview.isEmpty ? m.strings.noOverview : overview
        overviewLabel.textColor = overview.isEmpty ? UIColor(white: 1, alpha: 0.55) : .white

        chipsLabel.text = m.chips.joined(separator: separator)
        chipsLabel.isHidden = m.chips.isEmpty

        if let next = m.upNext {
            upNextLabel.text = "\(m.strings.upNext)\(separator)\(next.line)"
            upNextLabel.isHidden = false
        } else {
            upNextLabel.isHidden = true
        }

        var people: [String] = []
        if !m.castLine.isEmpty { people.append(m.castLine) }
        if !m.directorLine.isEmpty { people.append(m.directorLine) }
        castLabel.text = people.joined(separator: separator)
        castLabel.isHidden = people.isEmpty

        loadArt(m.artUrl)
        updateTimeLeft()
    }

    private func loadArt(_ urlString: String) {
        guard !urlString.isEmpty, let url = URL(string: urlString) else {
            artView.isHidden = true
            artView.image = nil
            artUrlInFlight = ""
            return
        }
        guard urlString != artUrlInFlight else { return }
        artUrlInFlight = urlString
        artView.isHidden = false
        artView.image = nil
        URLSession.shared.dataTask(with: URLRequest(url: url)) { [weak self] data, _, _ in
            let image = data.flatMap { UIImage(data: $0) }
            DispatchQueue.main.async {
                guard let self, self.artUrlInFlight == urlString else { return }
                if let image {
                    self.artView.image = image
                } else {
                    // Spec §4.3 block A: no placeholder box; the art column
                    // collapses and the text takes the width.
                    self.artView.isHidden = true
                }
            }
        }.resume()
    }

    private func updateTimeLeft() {
        let p = progress()
        timeLeftLabel.text = model.timeLeftLabel(
            positionSeconds: p.positionSeconds, durationSeconds: p.durationSeconds, rate: p.rate)
    }

    /// Spec §4.3 block A: Down scrolls the text one line per press. Returns
    /// whether anything moved, so Up at the top can collapse instead.
    @discardableResult
    private func scrollOverview(by lines: Int) -> Bool {
        overviewScroll.layoutIfNeeded()
        let maxOffset = max(0, overviewScroll.contentSize.height - overviewScroll.bounds.height)
        let current = overviewScroll.contentOffset.y
        let target = min(maxOffset, max(0, current + CGFloat(lines) * lineHeight))
        guard abs(target - current) > 0.5 else { return false }
        overviewScroll.setContentOffset(CGPoint(x: 0, y: target), animated: !reduceMotion)
        updateMoreHint(offset: target)
        return true
    }

    private func updateMoreHint(offset: CGFloat? = nil) {
        let y = offset ?? overviewScroll.contentOffset.y
        let hasMore = overviewScroll.contentSize.height - (y + overviewScroll.bounds.height) > 1
        moreHintLabel.isHidden = !hasMore
    }

    // MARK: - Remote (spec §4.5)

    @objc private func handleMenuTap() {
        collapse(cause: "menu")
    }

    @objc private func handleSwipe(_ recognizer: UISwipeGestureRecognizer) {
        switch recognizer.direction {
        case .up:
            if !scrollOverview(by: -1) { collapse(cause: "up") }
        case .down:
            scrollOverview(by: 1)
        default:
            break
        }
    }

    override func pressesBegan(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        for press in presses {
            switch press.type {
            case .menu:
                // Consumed so the down press cannot reach the system while
                // the recognizer decides on release.
                return
            case .upArrow:
                // Up walks back up through the description first, then
                // collapses to Stage 1 (spec §4.3 focus notes, §4.5).
                if !scrollOverview(by: -1) { collapse(cause: "up") }
                return
            case .downArrow:
                scrollOverview(by: 1)
                return
            case .playPause:
                togglePlayPause()
                return
            case .select, .leftArrow, .rightArrow:
                // Nothing here is focusable; the transport stays where it is.
                return
            default:
                break
            }
        }
        super.pressesBegan(presses, with: event)
    }

    /// Spec §4.6: collapsing is faster than expanding (180 ms); Reduce Motion
    /// crossfades. Reports once, through `onCollapsed`, after dismissal.
    func collapse(cause: String) {
        guard !isCollapsing else { return }
        isCollapsing = true
        let finish = { [weak self] in
            guard let self else { return }
            self.didReportCollapse = true
            self.dismiss(animated: false) { [weak self] in
                self?.onCollapsed?(cause)
            }
        }
        if reduceMotion {
            UIView.animate(
                withDuration: crossfadeDuration,
                animations: { self.panel.alpha = 0 },
                completion: { _ in finish() })
        } else {
            let shrink = UIViewPropertyAnimator(
                duration: collapseDuration,
                controlPoint1: CGPoint(x: 0.2, y: 0.8), controlPoint2: CGPoint(x: 0.2, y: 1))
            shrink.addAnimations {
                self.panel.transform = CGAffineTransform(translationX: 0, y: self.panelHeight)
                self.content.alpha = 0
            }
            shrink.addCompletion { _ in finish() }
            shrink.startAnimation()
        }
    }
}
