/// What this Apple TV can show two-up, and how the small picture has to be
/// fetched to get there. Pure: every rule here is a table a test can pin.
///
/// Design: `.spec/PICTURE-IN-PICTURE-UX-2026-09-26.md` sections 3 and 5.4,
/// decided by the owner 2026-09-27 ("start work on multi screen with all your
/// recommendations"):
///
///  * A15 and newer: any pair, both layouts.
///  * A12 (the house): at most one picture that decodes on the processor (an
///    antenna channel, or an interlaced internet channel) unless the Stage 0
///    measurement passed; if it did not, the SMALL antenna picture is
///    converted by the server to H.264 for as long as it is on screen, and
///    only then (question 6: nothing always-on).
///  * A10X and the HD: Apple's own Picture in Picture window only; the app
///    does not offer "Two pictures" at all, so no dead button.
///
/// The model is the same `utsname.machine` read the glass tiers use
/// ([GlassHardware.modelId], lib/util/idiom/glass_hardware.dart).
library;

import '../../data/viewmodels/live_tv_guide_view_model.dart';

/// How many pictures this box may draw itself.
enum TwoPicturesTier {
  /// A15 and newer (`AppleTV14,1` and any later identifier): any pair.
  full,

  /// The A12 (`AppleTV11,1`): one processor-decoded picture at a time,
  /// unless [kTwoProcessorPicturesMeasuredOnA12].
  limited,

  /// A10X (`AppleTV6,2`), HD (`AppleTV5,3`), or anything that is not an
  /// Apple TV identifier this table knows: Apple's window only.
  appleWindowOnly,
}

/// STAGE 0 (spec section 6). False until the owner has run the ten-minute test on
/// an Apple TV (guide preview on, one antenna channel big, rest
/// on a second antenna channel for five minutes) and the report shows the big
/// picture held its pace. Flip to true in the same commit that records the
/// measurement; until then an antenna small picture next to an antenna big
/// picture on the A12 is converted by the server while it is showing.
const bool kTwoProcessorPicturesMeasuredOnA12 = false;

/// the owner, 2026-09-27, question 6: the server may convert the small picture
/// while it is showing. Kept as a named switch so the refusal wording below
/// is still reachable if the answer ever changes.
const bool kServerMayConvertSmallPicture = true;

/// The tier for a model identifier. Null or unreadable is treated as the A12
/// (limited): the one box this app is known to run on is the A12, and the
/// conservative answer only ever costs a server conversion, never a stutter
/// on the programme being watched.
TwoPicturesTier twoPicturesTierForModel(String? model) {
  if (model == null || model.trim().isEmpty) return TwoPicturesTier.limited;
  final match = RegExp(r'^AppleTV(\d+),(\d+)$').firstMatch(model.trim());
  if (match == null) return TwoPicturesTier.appleWindowOnly;
  final major = int.parse(match.group(1)!);
  if (major > 11) return TwoPicturesTier.full;
  if (major == 11) return TwoPicturesTier.limited;
  return TwoPicturesTier.appleWindowOnly;
}

/// How a picture's source is decoded, as far as the app can tell BEFORE it
/// opens (after it opens the engine reports its real route, see
/// [TwoPicturesPolicy.needsConversionAfterRoute]).
enum PictureSourceKind {
  /// An antenna channel: MPEG-2, decoded on the processor (software route).
  antenna,

  /// An internet channel or CALM!. Usually progressive H.264/HEVC on Apple's
  /// player; an interlaced one turns out to be [processor] once it opens.
  internet,

  /// Known to decode on the processor (a recording of an antenna channel,
  /// or a picture whose engine reported the software route).
  processor,

  /// A film or a recording whose decoding is not known here.
  unknown,

  /// A film or a recording Apple's player decodes (progressive H.264 or
  /// HEVC), read from its media streams ([pictureKindOfStreams]).
  hardware,
}

/// The kind of a film or recording from its media streams: MPEG-2 (every
/// antenna recording), VC-1, VP9, AV1 or anything interlaced decodes on the
/// processor; progressive H.264 or HEVC is Apple's player's; no video stream
/// or no answer is [PictureSourceKind.unknown].
PictureSourceKind pictureKindOfStreams(List<Map<String, dynamic>>? streams) {
  if (streams == null) return PictureSourceKind.unknown;
  for (final stream in streams) {
    if (stream['Type']?.toString() != 'Video') continue;
    final codec = (stream['Codec']?.toString() ?? '').toLowerCase();
    if (stream['IsInterlaced'] == true) return PictureSourceKind.processor;
    if (codec == 'h264' || codec == 'hevc' || codec == 'h265') {
      return PictureSourceKind.hardware;
    }
    if (codec.isEmpty) return PictureSourceKind.unknown;
    return PictureSourceKind.processor;
  }
  return PictureSourceKind.unknown;
}

/// The kind of a guide channel. An antenna channel's number is `4.1`-shaped
/// ([LiveTvGuideViewModel.isOverTheAir]); everything else is internet.
PictureSourceKind pictureKindOfChannel(GuideChannel channel) =>
    LiveTvGuideViewModel.isOverTheAir(channel)
        ? PictureSourceKind.antenna
        : PictureSourceKind.internet;

/// Whether a kind decodes on the processor. Unknown counts as yes on the
/// limited tier: the cost of being wrong the safe way is a server conversion.
bool decodesOnProcessor(PictureSourceKind kind) =>
    kind == PictureSourceKind.antenna ||
    kind == PictureSourceKind.processor ||
    kind == PictureSourceKind.unknown;

/// How the small picture will be fetched.
enum SmallPictureRoute {
  /// The channel as it comes, decoded here, like the main picture.
  direct,

  /// Converted by the server to H.264 for as long as it is on screen.
  converted,

  /// Not offered. [SmallPictureDecision.message] says why, in plain words.
  refused,
}

class SmallPictureDecision {
  const SmallPictureDecision._(this.route, [this.message]);

  const SmallPictureDecision.direct() : this._(SmallPictureRoute.direct);
  const SmallPictureDecision.converted()
      : this._(SmallPictureRoute.converted);
  const SmallPictureDecision.refused(String message)
      : this._(SmallPictureRoute.refused, message);

  final SmallPictureRoute route;

  /// Only for [SmallPictureRoute.refused]. Never names the machinery
  /// (STANDING-RULES 13): the channel's kind is the viewer's business, the
  /// part of the system that does the work is not.
  final String? message;

  @override
  String toString() => 'SmallPictureDecision(${route.name})';
}

// TODO(l10n): plain English until AppLocalizations is regenerated in a
// change of its own (gen-l10n rewrites 68 files).
abstract final class TwoPicturesWords {
  static const String appleWindowOnly =
      'This Apple TV shows one picture at a time.';
  static const String oneLocalAtATime =
      'This Apple TV can show one local channel at a time next to another. '
      'Pick an internet channel for the small picture, or swap.';
  static const String sameChannel = 'That channel is already the big picture.';
  /// Measured: not enough memory free, even after the app gave back what it
  /// could (the word on screen is "room"; "memory" is machinery). Nothing says it will change by itself, so no "try again later".
  static const String noRoomNow =
      "This Apple TV doesn't have room for a second picture while this is "
      'playing.';

  /// A real memory warning (the native host's) less than ten seconds ago
  /// (`MemoryPressure.warningHold`), or less than a minute ago without room
  /// to spare (`MemoryPressure.warningSettleExtraBytes`). Since 2026-11-13 the
  /// app going to the background is not a warning, so this is no longer
  /// shown after a trip to the Home screen or a system panel.
  static const String noRoomJustNow =
      'This Apple TV was short of room a moment ago. Try again in a minute.';

  /// Nothing could be measured and the older ten-minute rule says memory is
  /// short. Only where the Apple TV host does not answer.
  static const String noRoomForAWhile =
      "There isn't room for a second picture right now. Try again in a few "
      'minutes.';

  /// Measured (2026-10-24): the whole Apple TV is short of memory, not this
  /// app; a 4K HDR picture in the system's own render server is the known
  /// cause. It changes only when that picture does, which nothing here can
  /// promise, so no "try again later".
  static const String boxHasNoRoom =
      "This Apple TV is giving all its room to the picture that's playing, "
      "so it can't show a second one.";

  /// Serious or critical heat.
  static const String tooWarm =
      'This Apple TV is running warm, so it shows one picture until it cools '
      'down.';

  /// tvOS 27's reduced-resource preference.
  static const String appleTvAsksForLess =
      'This Apple TV has asked apps to do less for now, so it shows one '
      'picture.';
  static const String closedToKeepSmooth =
      'The small picture was closed so the main picture stays smooth.';
  static const String smallStopped =
      "The small picture's channel stopped coming in.";
  static const String bigTookSmallChannel =
      'The small picture closed: the big picture is on that channel now.';
  static const String smallWouldNotStart =
      "The small picture's channel would not start.";
  static const String pickTheSmallPicture =
      'Pick the small picture. Back keeps things as they are.';
  static const String closedForAppleWindow =
      'The small picture closed: the big picture is in its own window now.';
}

abstract final class TwoPicturesPolicy {
  /// Whether "Two pictures" is offered at all on this box.
  static bool offered(TwoPicturesTier tier) =>
      tier != TwoPicturesTier.appleWindowOnly;

  /// How to fetch [small] next to [big] on [tier].
  static SmallPictureDecision decide({
    required TwoPicturesTier tier,
    required PictureSourceKind big,
    required PictureSourceKind small,
    bool twoProcessorPicturesMeasured = kTwoProcessorPicturesMeasuredOnA12,
    bool serverMayConvert = kServerMayConvertSmallPicture,
  }) {
    switch (tier) {
      case TwoPicturesTier.appleWindowOnly:
        return const SmallPictureDecision.refused(
          TwoPicturesWords.appleWindowOnly,
        );
      case TwoPicturesTier.full:
        return const SmallPictureDecision.direct();
      case TwoPicturesTier.limited:
        if (twoProcessorPicturesMeasured) {
          return const SmallPictureDecision.direct();
        }
        // An internet channel is fetched as it comes and checked once it
        // opens: if it turns out to be interlaced (the processor route), it
        // is converted then ([needsConversionAfterRoute]).
        if (small == PictureSourceKind.internet) {
          return const SmallPictureDecision.direct();
        }
        if (!decodesOnProcessor(big)) {
          return const SmallPictureDecision.direct();
        }
        return serverMayConvert
            ? const SmallPictureDecision.converted()
            : const SmallPictureDecision.refused(
                TwoPicturesWords.oneLocalAtATime,
              );
    }
  }

  /// The small picture opened direct and its engine reported [route]
  /// (`software`, `loopback`, `remoteBypass`). True when that turns the pair
  /// into two processor pictures the tier does not allow, so it has to be
  /// fetched again converted. Asked once per open.
  static bool needsConversionAfterRoute({
    required TwoPicturesTier tier,
    required PictureSourceKind big,
    required String? route,
    bool twoProcessorPicturesMeasured = kTwoProcessorPicturesMeasuredOnA12,
    bool serverMayConvert = kServerMayConvertSmallPicture,
  }) {
    if (tier != TwoPicturesTier.limited) return false;
    if (twoProcessorPicturesMeasured || !serverMayConvert) return false;
    if (route != 'software') return false;
    return decodesOnProcessor(big);
  }

  /// The bitrate the server is asked to convert the small picture to: a
  /// picture 30 percent of the screen wide is 576 pixels across on a 1080
  /// panel, so 4 Mbps of H.264 is more than it can show.
  static const int convertedMaxBitrate = 4000000;
}
