import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

/// The one "loading" a screen shows while its first content is on the way: a
/// centred spinner in the theme's accent.
///
/// There were three: the theme's default spinner on Home, the guide and
/// Search, an accent spinner on Recordings, the Recording Manager and the
/// libraries, and a hard-coded `0xFF32B9E8` on the author page (UI
/// consistency audit 2026-09-26, P2 item 13). The accent is the one most of
/// the Apple TV screens already drew, and it follows the theme the viewer
/// picked instead of a colour written into one screen.
class LoadingState extends StatelessWidget {
  const LoadingState({super.key});

  /// The spinner's colour, for the few places that draw their own spinner
  /// inside a control and must still match.
  static Color get color => AppColorScheme.accent;

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator(color: color));
  }
}
