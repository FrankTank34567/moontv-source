import 'package:flutter/widgets.dart';

/// THE SYSTEM BOLD TEXT SETTING, FOR CODE THAT MEASURES TEXT ITSELF.
///
/// Flutter's [Text] already honours Bold Text: it reads
/// [MediaQuery.boldTextOf], which comes from the engine's accessibility
/// bits, and draws its text bold. The app keeps that working by only ever
/// `copyWith`-ing the MediaQuery it is given, never building one from
/// scratch. `test/util/bold_text_test.dart` pins that end to end.
///
/// What Flutter cannot do is tell a [TextPainter] about it. A painter built
/// by hand to ask "does this fit?" or "how wide is this?" measures the
/// regular weight while the [Text] beside it draws the bold one, and the two
/// disagree: a title measured as fitting is drawn wider than its box, an
/// overview measured as short gets no way to expand. Every hand-built
/// measurement of text that a [Text] then draws goes through one of these.
///
/// With Bold Text off both return their input unchanged, so nothing about
/// the ordinary path moves.

/// [style] as a [Text] given it would draw it: bold when the viewer has
/// asked for Bold Text. Mirrors `Text.build`, which merges bold over the
/// style it was handed.
TextStyle? withSystemBoldText(BuildContext context, TextStyle? style) {
  if (!MediaQuery.boldTextOf(context)) return style;
  return (style ?? const TextStyle()).merge(_bold);
}

/// [span] as `Text.rich` would draw it: under Bold Text, wrapped in a bold
/// root. Mirrors `Text.build`, which puts its bold style at the ROOT of the
/// tree, so a child span that names its own weight keeps it, exactly as it
/// does on screen.
InlineSpan withSystemBoldTextSpan(BuildContext context, InlineSpan span) {
  if (!MediaQuery.boldTextOf(context)) return span;
  return TextSpan(style: _bold, children: <InlineSpan>[span]);
}

const TextStyle _bold = TextStyle(fontWeight: FontWeight.bold);
