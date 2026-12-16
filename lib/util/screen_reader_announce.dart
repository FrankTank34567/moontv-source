import 'package:flutter/semantics.dart';
import 'package:flutter/widgets.dart';

import 'system_motion.dart';

/// Tells VoiceOver something changed that it has no other way to notice.
///
/// Apple, VoiceOver: "Inform VoiceOver when visible content or layout changes
/// occur." A focus move or a rebuilt label announces itself; a sheet sliding
/// in over the screen, or the channel behind the guide changing under the
/// viewer, does not. Those are the cases this is for, and only those: an
/// announcement interrupts whatever the screen reader was saying, so one per
/// real change and no more.
///
/// The older one-argument announce call is deprecated for multi-window, so the
/// view is resolved from the calling context instead. Nothing happens when the
/// caller is no longer mounted, or when the message is empty.
void announceToScreenReader(BuildContext context, String message) {
  if (message.isEmpty) return;
  if (!context.mounted) return;
  SemanticsService.sendAnnouncement(
    View.of(context),
    message,
    Directionality.maybeOf(context) ?? TextDirection.ltr,
  );
}

/// [announceToScreenReader], but only while VoiceOver or Switch Control is
/// running ([systemAccessibleNavigation]).
///
/// For a change a viewer who can see the screen reads off the picture itself,
/// such as subtitles appearing: nothing on screen says it in words, so only
/// the screen reader needs telling. Audit G2's remainder: "Inform VoiceOver
/// when visible content or layout changes occur."
void announceUnderScreenReader(BuildContext context, String message) {
  if (!context.mounted || !systemAccessibleNavigation(context)) return;
  announceToScreenReader(context, message);
}

/// What VoiceOver is told when the viewer turns subtitles on or off, from the
/// Subtitles list, a colour button or Siri. Plain English for now, as the
/// playback hosts' other messages are (TODO(l10n)).
String subtitlesTurnedAnnouncement({required bool on}) =>
    on ? 'Subtitles on' : 'Subtitles off';
