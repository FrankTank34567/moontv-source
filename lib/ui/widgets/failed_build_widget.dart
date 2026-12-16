import 'package:flutter/widgets.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../util/mtv_probe.dart';

/// What stands in for a widget whose build threw, installed as
/// [ErrorWidget.builder] on the Apple TV (lib/main.dart).
///
/// In a release build it is the theme's background colour and nothing else.
/// The people watching are not developers, and standing rule 13 says the
/// viewer never meets the machinery: before the 2026-09-24 audit (AP-1) this
/// builder was gated on the platform rather than the build mode, so a bad row
/// card or an odd server payload replaced the widget with red Dart exception
/// text and stack frames on the television.
///
/// In a debug or profile build ([mtvProbes]) it keeps the readable developer
/// view: the exception and its stack, scrollable, on a dark panel.
///
/// Nothing is lost by drawing nothing. The framework reports the same error
/// through [FlutterError.onError] before it asks for this widget, and the
/// app's handler there writes it to the diagnostic log, redacted
/// (`_installCrashHandlers` and `_captureCrash` in lib/main.dart).
///
/// The release widget is a childless [ColoredBox], which takes the smallest
/// size its constraints allow. That is deliberate: this widget must never
/// throw a layout error of its own, and a box that tried to fill an unbounded
/// row would.
Widget buildFailedWidget(
  FlutterErrorDetails details, {
  bool developerView = mtvProbes,
}) {
  if (!developerView) {
    return ColoredBox(color: AppColorScheme.background);
  }
  return Directionality(
    textDirection: TextDirection.ltr,
    child: Container(
      color: const Color(0xF2000000),
      padding: const EdgeInsets.all(28),
      alignment: Alignment.topLeft,
      child: SingleChildScrollView(
        child: Text(
          '${details.exceptionAsString()}\n\n${details.stack ?? ''}',
          style: const TextStyle(color: Color(0xFFFF6E6E), fontSize: 15),
        ),
      ),
    ),
  );
}
