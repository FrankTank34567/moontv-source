import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';

import '../widgets/oled/oled_shift.dart';

/// OLED protection for every page, in the one place every ordinary page
/// passes through: the theme's transition (lib/ui/theme/app_theme.dart). The
/// players and the guide over a channel are pages of another kind
/// (`CustomTransitionPage`, lib/ui/navigation/app_router.dart) and never come
/// here, which is what keeps their pictures still.
///
/// By the route's name: a trailer is a moving picture and is left alone, and
/// the music player, over which the screensaver never comes, rests sooner.
/// Literal paths (`Destinations.trailerPlayer`, `Destinations.audioPlayer`):
/// the theme does not import the router's own files.
Widget oledPageFor(String? name, Widget page) => switch (name) {
  '/player/trailer' => page,
  '/player/audio' => OledPage(rest: OledRest.listen, child: page),
  _ => OledPage(child: page),
};

/// Apple's slide, as it comes, over a page that OLED protection moves.
class OledCupertinoPageTransitionsBuilder
    extends CupertinoPageTransitionsBuilder {
  const OledCupertinoPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => super.buildTransitions<T>(
    route,
    context,
    animation,
    secondaryAnimation,
    oledPageFor(route.settings.name, child),
  );
}
