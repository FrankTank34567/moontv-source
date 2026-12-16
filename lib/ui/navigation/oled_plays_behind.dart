import '../widgets/oled/oled_shift.dart';
import 'live_behind_home.dart';

/// Tells OLED protection when a picture is playing behind the pages and can
/// be seen, so that no page rests (dims) over a programme being watched
/// ([OledPixelShift.playsBehind]).
///
/// That is the channel behind Home while its picture is up
/// ([LiveBehindHome.pictureUp]) and NOT while a focused item's backdrop has
/// taken the ground over from it ([LiveBehindHome.takeover], after a few
/// seconds on one card): Home left alone over a channel is then a still
/// backdrop page, the very page the rest is for, though the picture is
/// still "up" underneath.
abstract final class OledPlaysBehind {
  static bool _bound = false;

  /// Starts following the two. Safe to call twice.
  static void bind() {
    if (!_bound) {
      _bound = true;
      final behind = LiveBehindHome.instance;
      behind.pictureUp.addListener(_sync);
      behind.takeover.addListener(_sync);
    }
    _sync();
  }

  static void unbind() {
    if (!_bound) return;
    _bound = false;
    final behind = LiveBehindHome.instance;
    behind.pictureUp.removeListener(_sync);
    behind.takeover.removeListener(_sync);
  }

  static void _sync() {
    final behind = LiveBehindHome.instance;
    OledPixelShift.instance.playsBehind.value =
        behind.pictureUp.value && !behind.takeover.value;
  }
}
