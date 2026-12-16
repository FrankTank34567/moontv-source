import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;
import 'package:flutter/services.dart';

import '../../../util/idiom/app_ui_idiom.dart';
import '../../../util/platform_detection.dart';
import 'adaptive_icons.dart';

const _sfChannel = MethodChannel('moonfin/sf_symbols');

bool get _sfAvailable =>
    !kIsWeb &&
    (PlatformDetection.isIOS ||
        PlatformDetection.isMacOS ||
        PlatformDetection.isAppleTV);

final Map<String, Future<Uint8List?>> _sfCache = {};

/// When a render last failed, by key. A failure used to be kept for the life
/// of the app, so one refused render left that icon as the stand-in glyph
/// until relaunch. It is asked for again once [_sfRetryAfter] has passed.
final Map<String, DateTime> _sfFailedAt = {};
const Duration _sfRetryAfter = Duration(seconds: 30);

/// The most renders kept. The keys are name, size, scale and colour, so the
/// set is small in practice; the cap is what makes that a rule (nothing
/// grows without bound). The oldest goes first.
const int _sfCacheMax = 256;

@visibleForTesting
int get debugSfSymbolCacheLength => _sfCache.length;

@visibleForTesting
void debugClearSfSymbolCache() {
  _sfCache.clear();
  _sfFailedAt.clear();
}

@visibleForTesting
Future<Uint8List?> debugRenderSfSymbol(
  String name,
  double size,
  double scale,
  Color color, {
  DateTime Function() clock = DateTime.now,
}) => _renderSymbol(name, size, scale, color, clock: clock);

Future<Uint8List?> _renderSymbol(
  String name,
  double size,
  double scale,
  Color color, {
  DateTime Function() clock = DateTime.now,
}) {
  final key = '$name|$size|$scale|${color.toARGB32()}';
  final failedAt = _sfFailedAt[key];
  if (failedAt != null && clock().difference(failedAt) >= _sfRetryAfter) {
    _sfFailedAt.remove(key);
    _sfCache.remove(key);
  }
  final kept = _sfCache[key];
  if (kept != null) return kept;
  while (_sfCache.length >= _sfCacheMax) {
    final oldest = _sfCache.keys.first;
    _sfCache.remove(oldest);
    _sfFailedAt.remove(oldest);
  }
  return _sfCache[key] = () async {
    try {
      return await _sfChannel.invokeMethod<Uint8List>('render', {
        'name': name,
        'size': size,
        'scale': scale,
        'r': color.r,
        'g': color.g,
        'b': color.b,
        'a': color.a,
      });
    } catch (_) {
      _sfFailedAt[key] = clock();
      return null;
    }
  }();
}

class AdaptiveIcon extends StatelessWidget {
  const AdaptiveIcon(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.symbolName,
  });

  final IconData icon;
  final double? size;
  final Color? color;

  /// The SF Symbol to draw instead of the one [sfSymbolNameFor] maps [icon]
  /// to. Null keeps the shared table, which the television reads too.
  final String? symbolName;

  @override
  Widget build(BuildContext context) {
    if (!AppUiIdiomResolver.isApple && !PlatformDetection.isAppleTV) {
      return Icon(icon, size: size, color: color);
    }
    final iconTheme = IconTheme.of(context);
    return SfSymbol(
      material: icon,
      size: size ?? iconTheme.size ?? 24,
      color: color ?? iconTheme.color ?? const Color(0xFFFFFFFF),
      symbolName: symbolName,
    );
  }
}

class SfSymbol extends StatelessWidget {
  const SfSymbol({
    super.key,
    required this.material,
    required this.size,
    required this.color,
    this.symbolName,
  });

  final IconData material;
  final double size;
  final Color color;

  /// Overrides the shared table's name for [material]; see [AdaptiveIcon].
  final String? symbolName;

  @override
  Widget build(BuildContext context) {
    final fallback = Icon(cupertinoGlyphFor(material), size: size, color: color);
    final name = symbolName ?? sfSymbolNameFor(material);
    if (!_sfAvailable || name == null) return fallback;
    final scale = MediaQuery.maybeOf(context)?.devicePixelRatio ?? 2.0;
    return FutureBuilder<Uint8List?>(
      future: _renderSymbol(name, size, scale, color),
      builder: (context, snapshot) {
        final bytes = snapshot.data;
        if (bytes == null) return fallback;
        return SizedBox(
          width: size,
          height: size,
          child: Center(
            child: Image.memory(
              bytes,
              width: size * 0.82,
              height: size * 0.82,
              fit: BoxFit.contain,
              gaplessPlayback: true,
            ),
          ),
        );
      },
    );
  }
}
