/// Where trailers may come from in this build (round 9, 2026-10-31; App
/// Store plan 3.9 item 3 and the owner's decision 3.9a: trailers STAY, from an
/// Apple-acceptable source).
///
/// App Review guideline 5.2.3 and YouTube's terms: an app may not fetch
/// YouTube's video streams outside YouTube's own player. The resolver in
/// lib/data/services/youtube_stream_resolver.dart does exactly that
/// (YouTube's private player API, then Piped and Invidious), so it runs only
/// in builds that ask for it, and the App Store build never does.
///
/// Every build, in this order (the first that has the trailer wins):
///  1. the household server's own trailers (local trailer files, special
///     features filed as trailers), played by the app's player, as always;
///  2. a remote trailer that is not YouTube (a direct link to a licensed
///     host), played by the app's player;
///  3. YouTube:
///     * Apple TV, iPhone, iPad: handed to the YouTube app
///       ([youTubeAppLinks], [youTubeTrailersOpenInYouTubeApp]); on iPhone
///       and iPad the browser takes it when the app is not there. Since the owner's
///       decision of 2026-11-14 this holds in every build, the household
///       ones with [kYouTubeStreamsInApp] too: what the app could fetch
///       itself and play to the end was only YouTube's 360p file (commit
///       367b82f79), and the YouTube app plays the trailer at full quality.
///     * Mac: YouTube's own embedded player (the web view in
///       lib/ui/widgets/web_youtube_trailer*.dart), as before.
///     * Home's background previews behind the top bar cannot hand off to
///       another app, so they are unchanged: with [kYouTubeStreamsInApp] the
///       app's own player shows what plays to the end (in practice 360p),
///       silent unless Home's trailer sound setting is on.
///
/// APPLE PLATFORMS ONLY. Android, Tizen, Windows and Linux are not sold
/// through Apple and keep the resolver as upstream has it.
///
/// OPT-IN on Apple, so a build that forgets the flag is the compliant one:
/// `--dart-define=MOONTV_YOUTUBE_STREAMS=true` is passed by build-tvos.sh on
/// its debug and profile lines (the Mac-signed household builds) and by
/// tool/ios_free_team/build_and_install.sh. build-tvos.sh's release line and
/// tool/app_store/archive.sh never pass it (archive.sh refuses one that
/// does).
library;

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart'
    show AppLifecycleState, WidgetsBinding, WidgetsBindingObserver;
import 'package:url_launcher/url_launcher.dart';

import 'household_build.dart';
import 'platform_detection.dart';

/// Whether this Apple build fetches YouTube's streams itself.
const bool kYouTubeStreamsInApp =
    bool.fromEnvironment('MOONTV_YOUTUBE_STREAMS');

/// A test's answer instead of the build's. Read only inside an assert, so a
/// release or profile build (asserts off) always answers the const.
@visibleForTesting
bool? debugYouTubeStreamsInApp;

/// Whether the app may fetch YouTube's streams itself here: off Apple
/// platforms always; on them only with [kYouTubeStreamsInApp]; or a test's
/// [debugYouTubeStreamsInApp].
bool get youTubeStreamsInApp {
  var allowed = kYouTubeStreamsInApp || !PlatformDetection.useApplePreviewPlayer;
  assert(() {
    allowed = debugYouTubeStreamsInApp ?? allowed;
    return true;
  }());
  return allowed;
}

/// Whether Home's media bar may play YouTube's embedded player (the
/// youtube-nocookie iframe) as its muted background preview here. Off in the
/// App Store build on iPhone and iPad (2026-11-16): a silent, control-less,
/// cropped background is not a use YouTube's embedded player terms allow.
/// The household builds keep it ([householdBuild]); the Apple TV never had
/// it (no WebView); other platforms are not sold through Apple.
bool get embeddedYouTubePreviewAllowedHere =>
    !PlatformDetection.isIOS || householdBuild;

/// Whether this device can play the media bar's trailer in YouTube's
/// embedded player at all: allowed here ([embeddedYouTubePreviewAllowedHere])
/// and a platform with a web view the media bar uses for it. Never the
/// Apple TV (no web view).
bool get embeddedYouTubePreviewPlatformHere =>
    embeddedYouTubePreviewAllowedHere &&
    !PlatformDetection.isAppleTV &&
    (PlatformDetection.isWeb ||
        PlatformDetection.isAndroid ||
        PlatformDetection.isIOS ||
        PlatformDetection.isMacOS);

/// Whether "Trailer captions" can change anything here. Only the embedded
/// YouTube player reads it (media_bar.dart), so on the Apple TV and in the
/// App Store build on iPhone and iPad it changes nothing and is not drawn
/// (settings audit 2026-11-21).
bool get trailerCaptionsApplyHere => embeddedYouTubePreviewPlatformHere;

/// Whether a YouTube trailer opens in the YouTube app instead of playing
/// in this app: Apple TV, iPhone and iPad (the owner, 2026-11-14). The server's
/// own trailers and non-YouTube links still play in the app.
bool get youTubeTrailersOpenInYouTubeApp =>
    PlatformDetection.isAppleTV || PlatformDetection.isIOS;

/// The links that open a YouTube video in the YouTube app, best first: the
/// app's own scheme, then the web address (a universal link on iPhone and
/// iPad, the browser when the app is not installed; on Apple TV, which has
/// no browser, only the YouTube app answers it, if anything does).
List<Uri> youTubeAppLinks(String videoId) => [
      Uri.parse('youtube://watch/$videoId'),
      Uri.https('www.youtube.com', '/watch', {'v': videoId}),
    ];

/// The Apple TV host's system channel (tvos/Runner/AppleTvSystemChannel.swift).
const MethodChannel _appleTvSystem = MethodChannel('moonfin/appletv_system');

/// Hands [link] to whichever app answers it and says whether one did.
///
/// On Apple TV this goes through the host's own `openUrl`, not
/// url_launcher: url_launcher has no tvOS implementation, so the iOS half
/// it falls back to finds no host there (the tvOS Runner installs only the
/// *_tvos plugin pods) and every launch failed, which read as "no YouTube
/// app" on a set that has it. `UIApplication.open` answers false when no
/// installed app takes the link, which is how a missing YouTube app shows.
Future<bool> openLinkInAnotherApp(Uri link) async {
  try {
    if (PlatformDetection.isAppleTV) {
      return await _appleTvSystem.invokeMethod<bool>(
            'openUrl',
            link.toString(),
          ) ??
          false;
    }
    return await launchUrl(link, mode: LaunchMode.externalApplication);
  } catch (_) {
    return false;
  }
}

/// Whether the app left the screen (any lifecycle state but `resumed`)
/// while it waited for another app to take a link, and whether it came back.
///
/// WHY (TV proofs 2026-11-17, the owner: "Its on both TVs, thers just a message
/// that says 'open in youtube' that pops up"). tvOS answers
/// `UIApplication.open` for the YouTube app with its own "Open in YouTube?"
/// question. The app goes `inactive` under it 36 ms after asking (A19,
/// 22:27:52.39 to 22:27:52.43) and the answer to `open` arrives only once
/// the viewer has answered, so a long wait is a question on screen, not a
/// hang. A question at all means the YouTube app is there: a `false` after
/// one is the viewer saying no, not a missing app.
class LeftScreenWatch with WidgetsBindingObserver {
  LeftScreenWatch({this.onChange});

  /// Each change while watched, for the caller's log line.
  final void Function(AppLifecycleState state)? onChange;

  bool _watching = false;

  /// The app was not `resumed` at some point while watched.
  bool left = false;

  /// It was `resumed` again after [left].
  bool back = false;

  void start() {
    if (_watching) return;
    _watching = true;
    WidgetsBinding.instance.addObserver(this);
  }

  void stop() {
    if (!_watching) return;
    _watching = false;
    WidgetsBinding.instance.removeObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      left = true;
    } else if (left) {
      back = true;
    }
    onChange?.call(state);
  }
}

/// Opens [videoId] in the YouTube app (on iPhone and iPad the browser when
/// the app is not there); false when nothing took it.
///
/// The web address is tried only when the app's own link was refused
/// WITHOUT a question on screen ([LeftScreenWatch]): a refusal after the
/// system's "Open in YouTube?" is the viewer's "no", and the web address
/// would only put the same question up a second time.
Future<bool> openYouTubeTrailerElsewhere(String videoId) async {
  final watch = LeftScreenWatch()..start();
  try {
    for (final link in youTubeAppLinks(videoId)) {
      if (await openLinkInAnotherApp(link)) return true;
      if (watch.left) return false;
    }
    return false;
  } finally {
    watch.stop();
  }
}

// TODO(l10n): shown when no YouTube app (and on iPhone or iPad no browser)
// took the trailer. the owner's words, 2026-11-14.
const String trailerNeedsYouTubeApp =
    'Install the YouTube app to watch this trailer.';
