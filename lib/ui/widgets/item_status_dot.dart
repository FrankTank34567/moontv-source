import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../l10n/app_localizations.dart';
import '../screens/livetv/widgets/recording_manager_theme.dart';

/// The whole status vocabulary, and deliberately the whole of it.
///
/// TIVO-DESIGN-PRINCIPLES.md section 5, on the box this project is a replacement
/// for: "Status lived in four colored dots, no legend needed: green = kept until
/// you delete it, yellow = may be deleted within days, yellow+'!' = within a day,
/// red = recording now. Four states, one glyph position, zero words required to
/// scan a whole list." Its rule for this project, same section: "A small, fixed,
/// reused vocabulary of status dots/colors, three to five, no more, identical
/// everywhere."
///
/// So: four states, one position, one meaning each, and no fifth. The ordinary
/// state has no glyph at all. A mark on everything is a mark on nothing, and the
/// point of this vocabulary is that the eye goes to the exception.
///
/// COLOUR IS NEVER THE ONLY CARRIER. These screens go to households where some
/// viewers will not reliably tell green from red. Each state therefore has its own
/// outline shape as well as its own colour, and its own sentence, which is attached
/// as a semantics label and is what a screen reader says. Shape, colour and words
/// each carry the state on their own.
enum ItemStatus {
  /// Somebody asked for this to be kept. The storage policy will never remove it
  /// to make room. A filled circle with a tick.
  keptUntilDeleted,

  /// Being recorded at this moment. A filled circle, the record symbol.
  recordingNow,

  /// TiVo's yellow mark: in line to be removed to make room, but not today. A
  /// triangle.
  ///
  /// WIRED 2026-10-05 from the server's own answer (Recently Deleted's
  /// `DeletingSoon`, state `MayBeDeletedSoon`; see [itemStatusForRoom] and
  /// `RoomMarks`). Never worked out on the client: a recording carries it
  /// only while the server says so, and none carries it while there is room.
  mayBeRemovedSoon,

  /// TiVo's yellow mark with "!": may be removed at any time to make room
  /// (`MayBeDeletedAnyTime`). A triangle with an exclamation.
  mayBeRemovedToday,
}

/// The glyph for the clean-up's state of one recording, or null for none.
///
/// Only the two yellow states have a glyph here. Kept-until-deleted comes
/// from the keep mark itself and recording-now from the recording, so each
/// is drawn from the one source that knows it.
ItemStatus? itemStatusForRoom(RoomState? state) => switch (state) {
      RoomState.mayBeDeletedAnyTime => ItemStatus.mayBeRemovedToday,
      RoomState.mayBeDeletedSoon => ItemStatus.mayBeRemovedSoon,
      _ => null,
    };

/// The glyph for an item's keep state as `GET /UnifiedSearch/Keep` answers it
/// ([KeepMark.state]; the design notes section 5), or null
/// for the ordinary state. A server that sends no state falls back to the
/// mark itself: kept is green, anything else no glyph.
ItemStatus? itemStatusForKeepMark(KeepMark? mark) {
  if (mark == null) return null;
  return switch (mark.state) {
    RoomState.keepUntilIDelete => ItemStatus.keptUntilDeleted,
    RoomState.mayBeDeletedSoon => ItemStatus.mayBeRemovedSoon,
    RoomState.mayBeDeletedAnyTime => ItemStatus.mayBeRemovedToday,
    RoomState.recording => ItemStatus.recordingNow,
    RoomState.spaceNeeded => null,
    null => mark.kept ? ItemStatus.keptUntilDeleted : null,
  };
}

/// One status glyph, in the one position, drawn identically wherever an item is
/// shown. Pass null for the ordinary state and nothing is drawn.
class ItemStatusDot extends StatelessWidget {
  final ItemStatus? status;

  /// What VoiceOver says instead of [labelFor]'s words: the server's own
  /// sentence where it gave one (`StateLabel`, e.g. "May be removed within
  /// 15 minutes to make room.").
  final String? semanticLabel;

  /// The glyph's diameter before the viewer's text-size setting is applied. It
  /// scales with text, because a viewer who turned the type up did so to be able
  /// to see things.
  final double size;

  const ItemStatusDot({
    super.key,
    required this.status,
    this.size = 12,
    this.semanticLabel,
  });

  /// The colour for a state, read from the active theme rather than named
  /// directly, so the glyph follows whichever theme the viewer has chosen.
  static Color colorFor(ItemStatus status) {
    switch (status) {
      case ItemStatus.keptUntilDeleted:
        return AppColorScheme.statusAvailable;
      case ItemStatus.recordingNow:
        return AppColorScheme.recordingActive;
      case ItemStatus.mayBeRemovedSoon:
      case ItemStatus.mayBeRemovedToday:
        return AppColorScheme.statusPending;
    }
  }

  /// The shape for a state. The second carrier of meaning, so the vocabulary
  /// survives a viewer who cannot separate the colours.
  static IconData iconFor(ItemStatus status) {
    switch (status) {
      case ItemStatus.keptUntilDeleted:
        return Icons.check_circle;
      case ItemStatus.recordingNow:
        return Icons.fiber_manual_record;
      case ItemStatus.mayBeRemovedSoon:
        return Icons.change_history;
      case ItemStatus.mayBeRemovedToday:
        return Icons.warning;
    }
  }

  /// The third carrier: the state in words, in the viewer's own language. Used as
  /// the semantics label and available to any screen that wants to print it.
  static String labelFor(BuildContext context, ItemStatus status) {
    final l10n = AppLocalizations.of(context);
    switch (status) {
      case ItemStatus.keptUntilDeleted:
        return l10n.statusKeptUntilDeleted;
      case ItemStatus.recordingNow:
        return l10n.statusRecordingNow;
      case ItemStatus.mayBeRemovedSoon:
        return l10n.statusMayBeRemovedSoon;
      case ItemStatus.mayBeRemovedToday:
        return l10n.statusMayBeRemovedToday;
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = status;
    if (current == null) {
      return const SizedBox.shrink();
    }

    // Clamped, not merely scaled. At three times text a glyph that grew without a
    // ceiling would cover the artwork it sits on, which loses the picture to gain
    // a dot, and the dot is the smaller of the two things.
    final glyph = scaledForTouch(context, size, max: size * 2.0);

    return Semantics(
      label: (semanticLabel != null && semanticLabel!.trim().isNotEmpty)
          ? semanticLabel!.trim()
          : labelFor(context, current),
      excludeSemantics: true,
      child: DecoratedBox(
        // A ring of the surface colour behind the glyph, so it stays readable on
        // whatever artwork happens to be underneath it.
        decoration: BoxDecoration(
          color: AppColorScheme.scrim.withValues(alpha: 0.72),
          shape: BoxShape.circle,
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.space2xs),
          child: Icon(
            iconFor(current),
            size: glyph,
            color: colorFor(current),
          ),
        ),
      ),
    );
  }
}
