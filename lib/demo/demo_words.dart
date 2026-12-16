// TODO(l10n): plain English until the demo's strings go through gen-l10n,
// the way the other recent Moon TV strings are kept (ConnectToHomeWords).

/// What the demo says on screen. Nothing here names a server or any other
/// part of how the app is built (STANDING-RULES rule 13): the demo is "the
/// demo", and leaving it is leaving the demo.
abstract final class DemoWords {
  static const String tryTheDemo = 'Try the demo';
  static const String opening = 'Opening the demo…';
  static const String couldNotOpen =
      'The demo could not open. Check the internet connection and try again.';

  /// The small label that stays on screen while in the demo.
  static const String badge = 'Demo';

  /// The name the demo's home goes by, wherever a home's name is shown.
  static const String homeName = 'Demo';

  static const String leave = 'Leave the demo';
  static const String leaveSubtitle =
      'Back to sign in. Everything the demo changed is forgotten.';

  static const String creditsTitle = 'Demo credits';
  static const String creditsSubtitle =
      'The films in the demo and their licenses';
  static const String creditsIntro =
      'The demo plays open films made by the Blender Foundation and shared '
      'under Creative Commons Attribution licenses. They play from their '
      "publishers' sites and from public test hosts.";

  /// The line under the film credits, here and in every overview.
  static const String artworkCredit =
      'Artwork: stills from the films, cropped.';

  /// "(c) copyright 2008, Blender Foundation / www.bigbuckbunny.org, CC BY
  /// 3.0".
  static String creditLine(String credit, String licence) =>
      '$credit, $licence';
}
