/// The choices, one press deeper, as sentences.
///
/// Nobody is required to come here. The card's one press already does the
/// obvious thing with the defaults below, and those defaults are the product
/// decision, not a placeholder:
///
///  * **New episodes only.** Measured in this household's guide on 2026-09-13:
///    the only channel carrying Night Desk is a 24/7 loop channel literally
///    named "Night Desk" (channel 1234) running Episodes 37, 38 and 39 round
///    and round. "Record everything" there fills the disk with one season on
///    repeat, which is why the default is not "everything".
///  * **Keep the last 10.**
///  * **Over the air first, then internet.**
///
/// Every row is a sentence about an outcome. A row the backing system cannot
/// actually write is disabled and says why in one line -- never a control that
/// quietly does nothing.
library;

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../widgets/focus/focusable_wrapper.dart';
import '../../widgets/overlay_sheet.dart';
import 'search_ground.dart';
import 'unified_result_row.dart';

/// Which airings a Watch For rule accepts.
///
/// [newOnly] and [alsoRepeats] are NOT sent to the server today: the Dart
/// `UnifiedSearchApi.recordSeries` has no parameter that distinguishes them,
/// and the rule engine that will is being rewritten. Their two rows are
/// disabled and say so, rather than pretending. [justNextOne] is real: it is
/// a standing rule that keeps exactly one, which is what the sentence means.
enum EntityEpisodeChoice { newOnly, alsoRepeats, justNextOne }

/// How many to keep before the oldest is dropped.
enum EntityKeepChoice { last5, last10, everything }

/// The whole set of choices behind one card.
class EntityWatchOptions {
  final EntityEpisodeChoice episodes;
  final EntityKeepChoice keep;

  /// Where the rule is allowed to record from, as the server spells it: one of
  /// [UnifiedSourcePreference.values].
  ///
  /// The client keeps the server's own token rather than an enum of its own.
  /// A second vocabulary here would mean a translation somewhere, and a
  /// translation is a place for the screen and the recorder to disagree about
  /// the same rule.
  ///
  /// It really is sent now. `UnifiedSearchApi.recordSeries` carries a
  /// `SourcePreference`, and a rule created with each of the three was read
  /// back off this household's server on 2026-09-13 to check the setting
  /// stuck: `InternetOnly` in, `"sourcePreference": "InternetOnly"` and
  /// `"coverage": "internet-only"` out.
  final String sourcePreference;

  const EntityWatchOptions({
    this.episodes = EntityEpisodeChoice.newOnly,
    this.keep = EntityKeepChoice.last10,
    this.sourcePreference = UnifiedSourcePreference.antennaFirst,
  });

  /// The defaults, spelled out rather than implied by a bare constructor.
  ///
  /// The source default is the recorder-agnostic one, which is the owner's own
  /// instruction: favour the aerial, but take a series, film or show the
  /// aerial does not carry from the internet rather than missing it.
  static const EntityWatchOptions defaults = EntityWatchOptions();

  EntityWatchOptions copyWith({
    EntityEpisodeChoice? episodes,
    EntityKeepChoice? keep,
    String? sourcePreference,
  }) => EntityWatchOptions(
    episodes: episodes ?? this.episodes,
    keep: keep ?? this.keep,
    sourcePreference: sourcePreference ?? this.sourcePreference,
  );

  /// What `recordSeries` is given for "how many to keep". Zero is the server's
  /// own "keep them all". "Just record the next one" is one, which is the
  /// whole of what that sentence promises.
  int get maxCount {
    if (episodes == EntityEpisodeChoice.justNextOne) return 1;
    return switch (keep) {
      EntityKeepChoice.last5 => 5,
      EntityKeepChoice.last10 => 10,
      EntityKeepChoice.everything => 0,
    };
  }
}

/// Every sentence in the options list, in one place so a test can hold them.
abstract final class EntityOptionStrings {
  static const String newOnly = 'New episodes only';
  static const String alsoRepeats = 'Also record repeats';
  static const String justNextOne = 'Just record the next one';
  static const String keep5 = 'Keep the last 5';
  static const String keep10 = 'Keep the last 10';
  static const String keepEverything = 'Keep everything';
  static const String stopWatching = 'Stop watching for this';

  /// The heading over the three source rows. The only word this file writes
  /// about sources -- the rows themselves are the server's sentences.
  static const String sourceHeading = 'Record it from';

  /// Shown under the first two rows. Same reason: the choice cannot be sent
  /// yet, so the row is dimmed and the truth is written down.
  static const String repeatsPending =
      'Whether repeats count cannot be set yet. It aims for new episodes.';

  /// Shown under the keep rows once a watch already exists.
  static const String changePending =
      'Stop watching for this, then start again, to change this.';

  /// Shown under the source rows once a watch already exists, in place of the
  /// three live rows.
  ///
  /// A rule that already exists is changed in the Recording Manager, which is
  /// the single central place everything this box is going to record is
  /// listed. Offering the same setting in two places is how two screens end up
  /// disagreeing, so this one names the other rather than duplicating it.
  static const String changeInManager =
      'Change this in the Recording Manager, where everything being recorded '
      'is listed.';
}

/// The options list itself, without a dialog around it, so it can be laid out
/// and measured on its own.
class EntityOptionsList extends StatelessWidget {
  /// The title the options belong to, shown as the heading.
  final String entityTitle;

  final EntityWatchOptions options;

  /// True when a Watch For rule (or a request, or a one-off recording) already
  /// exists. The airing and keep rows cannot be rewritten on a live rule, so
  /// they are disabled and say so; "Stop watching for this" is only here then.
  final bool watching;

  /// The three choices as the server words them, when the response in hand
  /// carried them. Empty falls back to the three transcribed off this
  /// household's server (see [SourcePreferenceOption.fallback]), which is the
  /// case for the plain search offer -- measured 2026-09-13: a team result's
  /// `StandingRuleOffer` carries `SourcePreferenceOptions`, the plain one does
  /// not.
  final List<SourcePreferenceOption> sourceOptions;

  final ValueChanged<EntityWatchOptions> onChanged;
  final VoidCallback onStop;

  const EntityOptionsList({
    super.key,
    required this.entityTitle,
    required this.options,
    required this.watching,
    required this.onChanged,
    required this.onStop,
    this.sourceOptions = const <SourcePreferenceOption>[],
  });

  /// The chosen source's own sentence, for the line under the band. Null when
  /// the server sent none, and then there is no line rather than one written
  /// here.
  String? _describe(List<SourcePreferenceOption> choices) {
    for (final option in choices) {
      if (option.value != options.sourcePreference) continue;
      final text = option.description.trim();
      return text.isEmpty ? null : text;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    // The server's list when the response in hand carried one, the transcribed
    // three otherwise. Resolved once, so the rows and the line under them can
    // never be drawn from two different lists.
    final sources = sourcePreferenceOptionsOr(sourceOptions);
    final chosenNote = _describe(sources);
    final rows = <Widget>[
      // Disabled, and sending nothing, until the rule engine can be told
      // about repeats. Never a control that pretends.
      _EntityOptionRow(
        label: EntityOptionStrings.newOnly,
        selected: options.episodes == EntityEpisodeChoice.newOnly,
        onSelect: null,
      ),
      _EntityOptionRow(
        label: EntityOptionStrings.alsoRepeats,
        selected: options.episodes == EntityEpisodeChoice.alsoRepeats,
        onSelect: null,
      ),
      const _EntityOptionNote(EntityOptionStrings.repeatsPending),
      _EntityOptionRow(
        label: EntityOptionStrings.justNextOne,
        selected: options.episodes == EntityEpisodeChoice.justNextOne,
        autofocus: true,
        onSelect: watching
            ? null
            : () => onChanged(
                options.copyWith(episodes: EntityEpisodeChoice.justNextOne),
              ),
      ),
      _EntityOptionRow(
        label: EntityOptionStrings.keep5,
        selected: options.keep == EntityKeepChoice.last5,
        onSelect: watching
            ? null
            : () => onChanged(options.copyWith(keep: EntityKeepChoice.last5)),
      ),
      _EntityOptionRow(
        label: EntityOptionStrings.keep10,
        selected: options.keep == EntityKeepChoice.last10,
        onSelect: watching
            ? null
            : () => onChanged(options.copyWith(keep: EntityKeepChoice.last10)),
      ),
      _EntityOptionRow(
        label: EntityOptionStrings.keepEverything,
        selected: options.keep == EntityKeepChoice.everything,
        onSelect: watching
            ? null
            : () =>
                  onChanged(options.copyWith(keep: EntityKeepChoice.everything)),
      ),
      if (watching) const _EntityOptionNote(EntityOptionStrings.changePending),
      // The three-way source choice, live. Every row's words are the server's
      // own `SourcePreferenceOptions` label, and the line under the band is
      // its description; this file writes only the heading above them.
      const _EntityOptionHeading(EntityOptionStrings.sourceHeading),
      for (final option in sources)
        _EntityOptionRow(
          label: option.label,
          selected: options.sourcePreference == option.value,
          onSelect: watching
              ? null
              : () => onChanged(
                  options.copyWith(sourcePreference: option.value),
                ),
        ),
      if (watching)
        const _EntityOptionNote(EntityOptionStrings.changeInManager)
      else if (chosenNote != null)
        _EntityOptionNote(chosenNote),
      if (watching)
        _EntityOptionRow(
          label: EntityOptionStrings.stopWatching,
          selected: false,
          onSelect: onStop,
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            left: AppSpacing.spaceXs,
            bottom: AppSpacing.spaceMd,
          ),
          child: Text(
            entityTitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColorScheme.onSurface,
              fontSize: AppTypography.fontSizeLg,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        ...rows,
      ],
    );
  }
}

class _EntityOptionRow extends StatelessWidget {
  final String label;
  final bool selected;
  final bool autofocus;

  /// Null means the row cannot be written today. It stays visible, dimmed, with
  /// the reason in the note under its band.
  final VoidCallback? onSelect;

  const _EntityOptionRow({
    required this.label,
    required this.selected,
    this.autofocus = false,
    this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.spaceSm),
      child: FocusableWrapper(
        autofocus: autofocus && onSelect != null,
        onSelect: onSelect,
        autoScroll: true,
        disableScale: !searchExpandOnFocus(context),
        borderRadius: kUnifiedRowRadius,
        semanticLabel: selected ? '$label. Chosen' : label,
        child: Opacity(
          opacity: onSelect == null ? 0.5 : 1,
          child: searchSurface(
            context,
            selected: selected,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.spaceLg,
                vertical: AppSpacing.spaceMd,
              ),
              child: Row(
                children: [
                  // Shape first, colour never the only signal. The tick gutter
                  // grows with the viewer's text size rather than squeezing
                  // the glyph at a larger UI scale.
                  SizedBox(
                    width: scaledForText(context, AppTypography.fontSizeLg) +
                        AppSpacing.spaceSm,
                    child: Text(
                      selected ? '✓' : '',
                      style: TextStyle(
                        color: AppColorScheme.onSurface,
                        fontSize: AppTypography.fontSizeLg,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColorScheme.onSurface,
                        fontSize: AppTypography.fontSizeLg,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A band heading inside the list. Not a focus stop: it is a label for the
/// three rows under it, and a row that cannot be pressed must never be able to
/// take focus away from one that can.
class _EntityOptionHeading extends StatelessWidget {
  final String text;

  const _EntityOptionHeading(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.spaceXs,
        top: AppSpacing.spaceSm,
        bottom: AppSpacing.spaceSm,
      ),
      child: Text(
        text,
        style: TextStyle(
          color: AppColorScheme.onSurface.withValues(alpha: 0.7),
          fontSize: AppTypography.fontSizeMd,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _EntityOptionNote extends StatelessWidget {
  final String text;

  const _EntityOptionNote(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.spaceXs,
        right: AppSpacing.spaceXs,
        bottom: AppSpacing.spaceMd,
      ),
      child: Text(
        text,
        style: TextStyle(
          color: AppColorScheme.onSurface.withValues(alpha: 0.6),
          fontSize: AppTypography.fontSizeSm,
          height: 1.35,
        ),
      ),
    );
  }
}

/// Open the options over the card, restoring focus to the row that opened it.
Future<void> showEntityOptions({
  required BuildContext context,
  required String entityTitle,
  required EntityWatchOptions options,
  required bool watching,
  required ValueChanged<EntityWatchOptions> onChanged,
  required VoidCallback onStop,
  List<SourcePreferenceOption> sourceOptions =
      const <SourcePreferenceOption>[],
}) async {
  var current = options;
  await showFocusRestoringDialog<void>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => Dialog(
        backgroundColor: AppColorScheme.surface,
        // The same inset the dialog had, spelled in the scale rather than as
        // two loose numbers.
        insetPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.space3xl + AppSpacing.space2xl,
          vertical: AppSpacing.space2xl + AppSpacing.spaceSm,
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.spaceXl),
          child: SingleChildScrollView(
            child: EntityOptionsList(
              entityTitle: entityTitle,
              options: current,
              watching: watching,
              sourceOptions: sourceOptions,
              onChanged: (next) {
                setState(() => current = next);
                onChanged(next);
              },
              onStop: () {
                Navigator.of(ctx).pop();
                onStop();
              },
            ),
          ),
        ),
      ),
    ),
  );
}
