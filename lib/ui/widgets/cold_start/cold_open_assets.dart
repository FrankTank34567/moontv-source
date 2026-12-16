/// The pieces the cold open is made of, and the two numbers that decide how
/// long the household waits for them.
///
/// Everything here is a constant on purpose. The cold open is the one screen
/// every viewer sees every time, so the levers that change how long it lasts
/// and what it sounds like are gathered in one file rather than buried in the
/// widget that happens to read them.
library;

import 'dart:math' as math;
import 'dart:ui' show Size;

/// Which cut of the cold open a screen gets.
///
/// the owner, 2026-11-08: the phone "isn't just a zoomed in view during a cold
/// open like it is now", and then, on the frames: "Tv should fill most of
/// the frame without getting cut off, regardless of what device it's on."
/// One 16:9 clip covered onto a portrait phone keeps the middle fifth of
/// the picture and throws the rest away, which was the zoom; a clip framed
/// with a safe area big enough for every crop leaves the set small. So
/// there is a cut per shape of screen this app meets, each a centred crop
/// of one rendered master in which the set fills about 83% of 1080 pixels,
/// and a screen is shown the cut nearest its own aspect, cover-fitted. The
/// nearest cut is within a few percent of any real device's aspect, so the
/// cover crop is a sliver of stage and never television.
enum ColdOpenShape {
  /// 16:9. The Apple TV, and any landscape screen nearer this than the
  /// others (a Mac window, most Android TVs if they ever grow a player).
  tv(1920, 1080, 'tv'),

  /// 19.5:9. An iPhone on its side.
  phoneWide(2340, 1080, 'phone_wide'),

  /// 9:19.5. An iPhone upright.
  phoneTall(1080, 2340, 'phone_tall'),

  /// About 10:7. An iPad on its side. The iPad line runs from 4:3 (the
  /// 13-inch) through 1.44 (the 10.9 and 11-inch) to 1.52 (the mini), so
  /// one cut cannot be any of them exactly; 1540x1080 (1.426) is within 1%
  /// of the 11-inch class and within 6.5% of both ends, and the set's
  /// margin in the frame is bigger than half of that.
  tabletWide(1540, 1080, 'tablet_wide'),

  /// About 7:10. An iPad upright.
  tabletTall(1080, 1540, 'tablet_tall');

  const ColdOpenShape(this.width, this.height, this.fileTag);

  /// The pixel size the cut was rendered at.
  final int width;
  final int height;

  /// The part of the asset's file name that says which cut it is. The 16:9
  /// cut keeps the plain names the app has always had.
  final String fileTag;

  Size get size => Size(width.toDouble(), height.toDouble());
  double get aspect => width / height;

  /// The cut for a screen of [size]: the one whose aspect is nearest in
  /// log terms, so a 19.5:9 screen and a 9:19.5 screen are the same
  /// distance from their cuts. Ties go to the earlier value, which is the
  /// wider one.
  static ColdOpenShape forSize(Size size) {
    if (size.width <= 0 || size.height <= 0) return ColdOpenShape.tv;
    final want = math.log(size.width / size.height);
    var best = ColdOpenShape.tv;
    var bestDistance = double.infinity;
    for (final shape in ColdOpenShape.values) {
      final distance = (math.log(shape.aspect) - want).abs();
      if (distance < bestDistance) {
        best = shape;
        bestDistance = distance;
      }
    }
    return best;
  }

  /// The cuts a device of [physicalSize] can be asked for, whichever way
  /// round it is held: the cut for the size as given and the cut for it
  /// turned through ninety degrees. A television yields one cut; a phone
  /// or a tablet yields its pair. An unknown size yields the 16:9 cut.
  static List<ColdOpenShape> forDevice(Size? physicalSize) {
    if (physicalSize == null ||
        physicalSize.width <= 0 ||
        physicalSize.height <= 0) {
      return const [ColdOpenShape.tv];
    }
    final asHeld = forSize(physicalSize);
    final turned = forSize(Size(physicalSize.height, physicalSize.width));
    return asHeld == turned ? [asHeld] : [asHeld, turned];
  }

  /// What a cover fit onto a screen of [size] crops away from this cut, as
  /// a fraction of the cut's limiting dimension (0.02 is two percent off
  /// the two cropped edges together). Tests pin that the nearest cut for
  /// every device the app ships to crops only a few percent.
  double coverCrop(Size size) {
    final screen = size.width / size.height;
    final ratio = screen / aspect;
    return ratio >= 1 ? 1 - 1 / ratio : 1 - ratio;
  }
}

/// The clips, the stills and the sound, plus the timing derived from the clip.
abstract final class ColdOpenAssets {
  /// THE PICTURE, 16:9.
  ///
  /// Remade 2026-11-08. the owner: "it's too uncanny right now. It should be a
  /// playful 3d cartoon TV that matches the style of the 2d 50s esque one we
  /// originally built." ElevenLabs' image and video generation turned out to
  /// be gated to a Pro plan that evening (402 `paid_plan_required` on
  /// `/v1/flows/image` and `/v1/flows/video`; the account is pay-as-you-go),
  /// so the clip is not generated at all. It is RENDERED, by
  /// `tools/cold_open_render.py`: a signed-distance scene of the console set
  /// in `tools/moontv_logo.svg` (once `assets/icons/moontv_logo.svg`), every proportion and colour read off
  /// the SVG, sphere-traced per pixel in numpy with three-band toon shading
  /// and ink outlines. Nothing in it is sampled from a model, so nothing in
  /// it can warp, melt or grow an extra knob between frames.
  ///
  /// Shipped: 1920x1080, H.264 High, yuv420p, 24 fps, 96 frames, 4.000 s,
  /// no audio track, faststart. The master frames (PNG) and the renderer
  /// are in `media-review/cold-open-2026-11-08/`.
  ///
  /// H.264 rather than HEVC deliberately, as before: this asset is in the
  /// shared bundle and has to decode on every platform that ever grows a
  /// player for it.
  static const String video = 'assets/video/cold_open.mp4';

  /// THE OTHER CUTS: the same 96 master frames cropped to each shape of
  /// screen, `cold_open_phone_wide.mp4` (2340x1080), `cold_open_phone_tall`
  /// (1080x2340), `cold_open_tablet_wide` (1540x1080) and
  /// `cold_open_tablet_tall` (1080x1540). Each is around half a megabyte.
  static String videoFor(ColdOpenShape shape) => shape == ColdOpenShape.tv
      ? video
      : 'assets/video/cold_open_${shape.fileTag}.mp4';

  /// The pixel size each clip was rendered at. The player's texture is laid
  /// out at this size and then cover-fitted to the screen, so the aspect is
  /// what matters, and it must be the clip's own or the picture is stretched.
  static Size sizeFor(ColdOpenShape shape) => shape.size;

  /// THE STILL, for Reduce Motion. Frame 95 of the clip, i.e. the last one,
  /// which is the settled set: the same picture the animation arrives at,
  /// without the arriving. JPEG q2 from the renderer's PNG master.
  static const String still = 'assets/images/cold_open_still.jpg';

  /// The Reduce Motion still of each other cut, `cold_open_still_<tag>.jpg`.
  static String stillFor(ColdOpenShape shape) => shape == ColdOpenShape.tv
      ? still
      : 'assets/images/cold_open_still_${shape.fileTag}.jpg';

  /// THE SOUND, AND THE ONE LINE THAT CHANGES IT.
  ///
  /// `cold_open_c.wav` is `cold_open_C_3000ms`: four pieces made with
  /// ElevenLabs sound generation on 2026-09-18 (a paid plan) and assembled
  /// at fixed beats. On 2026-11-16 it was replaced by an in-house remake
  /// (`tools/make-ui-cues.py`, cold_open_c); the owner heard that on 2026-11-17
  /// ("horrid"), so the original is back in every build, byte for byte, and
  /// the committed file is its source. `cold_open_assets_test.dart` holds it
  /// to the original's md5 and fails if the generator ever writes it again.
  ///
  /// the owner had not picked a cold-open sound by ear before then; on 2026-11-17
  /// he chose this one over the remake. The other candidates are in
  /// `server-scripts/sounds-staging`: `tube_v1/v2/v3` at 1.40 to 1.75s, and
  /// the three assembled pieces `cold_open_A_2200ms`, `cold_open_B_2600ms`
  /// and `cold_open_C_3000ms`, which have named beats.
  ///
  /// C is the default because it is the longest and the picture is four
  /// seconds. The 2026-11-08 picture is cut to C's beats: the set lands
  /// during the swell, the raster line flashes open on the strike at 1650 ms,
  /// the crescent settles with the small bump at 2400 ms, and the picture is
  /// still by the time C ends at 3000 ms, which is the right place for a
  /// sound to stop.
  ///
  /// TO SWAP IT: copy the candidate from sounds-staging into `assets/sounds/`
  /// and change this one line. `LiveSoundCues` stages and plays the sound
  /// and reads this constant rather than a copy of the path, and
  /// `cold_open_assets_test.dart` fails if that ever stops being true.
  static const String sound = 'assets/sounds/cold_open_c.wav';

  /// How long the clip runs: 96 frames at 24 fps, exactly.
  ///
  /// This is the cold open's floor, and therefore the cost of the cold open.
  /// It replaces the painted animation's floor of 2650ms
  /// (`ColdStartGate.minimumHold`), so a launch whose startup work finishes
  /// inside the floor now reaches Home 1350ms later than it did. Shortening the splash is this
  /// one number plus a re-render of the clip; see the report in TODO.md.
  static const Duration clipDuration = Duration(milliseconds: 4000);

  /// How long before the clip ends the picture starts dissolving into Home.
  ///
  /// Sits INSIDE [clipDuration], so the cold open still costs exactly four
  /// seconds and Home begins to appear at 3500ms. The painted animation
  /// spends 1300ms on its hand-off because it has a travelling wash to get
  /// across the panel; this has no wash, only a settled set to dissolve, and
  /// 500ms is the length of a dissolve rather than of an effect.
  static const Duration handoffLead = Duration(milliseconds: 500);
}
