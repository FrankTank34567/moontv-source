import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../epg/epg_genre.dart';
import '../epg/widgets/epg_now_next_card.dart';
import '../epg/widgets/epg_program_cell.dart';
import '../overlay/live_overlay_constants.dart';
import '../overlay/live_program_info.dart';

/// The guide's key: every mark the guide draws, drawn by the code that draws
/// it in the guide, with one line of plain words beside it.
///
/// the owner, 2026-11-08: "the guide also needs a small legend/key that shows what
/// all the symbols on the guide mean". On the Apple TV it opens from the
/// guide's left panel ("What the marks mean"); on iPhone and iPad from the
/// button at the end of the filter chips.
///
/// WHY IT CANNOT DRIFT
///
/// Nothing in here draws a mark of its own. The programme cell's marks come
/// from [EpgProgramCell.markSample], the phone list card's from
/// [EpgNowNextCard.markSample], the now line and the loading band from the
/// same widgets the grid builds ([GuideNowLine], [GuidePlaceholderBand]). The
/// words are an exhaustive switch over [EpgCellMark] and [EpgCardMark], so a
/// mark given a name is a compile error until it has words, and
/// test/livetv/guide_key_test.dart fails if a cell draws anything that is
/// not a named mark.
enum GuideKeyView {
  /// The grid of programmes: the Apple TV, the iPad, and the phone's grid.
  grid,

  /// The phone's channel list, one card per channel with what is on now and
  /// next.
  list,
}

/// The guide's now line: a thin rule down the grid at the current time.
class GuideNowLine extends StatelessWidget {
  const GuideNowLine({super.key});

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: ColoredBox(color: AppColorScheme.accent.withValues(alpha: 0.9)),
  );
}

/// The faint band a row shows while its channel's listings are on their way.
class GuidePlaceholderBand extends StatelessWidget {
  const GuidePlaceholderBand({super.key});

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: AppColorScheme.onSurface.withValues(alpha: 0.06),
      borderRadius: AppRadius.circular(6),
    ),
    child: const SizedBox.expand(),
  );
}

/// One line of the key.
class GuideKeyLine {
  /// Stable name, for the line's key ([GuideKey.lineKey]).
  final String id;

  /// What the mark means, in plain words.
  final String meaning;
  const GuideKeyLine(this.id, this.meaning);
}

class GuideKey extends StatelessWidget {
  final GuideKeyView view;

  /// The cells' glass look, which draws the kind of programme as a dot
  /// rather than a bar down the left edge.
  final bool apple;

  /// The television's sizes.
  final bool tvText;

  /// Whether this guide draws the now line (the 10-foot grid does).
  final bool nowLine;

  const GuideKey({
    super.key,
    required this.view,
    required this.apple,
    this.tvText = false,
    this.nowLine = false,
  });

  /// The heading the key is shown under, and the words of the control that
  /// opens it.
  // TODO(l10n)
  static const String title = 'What the marks mean';

  static Key lineKey(String id) => ValueKey<String>('guide-key-$id');

  /// The words for a programme cell's mark.
  static String cellMeaning(EpgCellMark mark) => switch (mark) {
    // TODO(l10n)
    EpgCellMark.genre =>
      'The color says what kind of program it is, the same color as its '
          'choice in the filter',
    EpgCellMark.live => 'Happening right now, as you see it',
    EpgCellMark.replay => 'A game or event that was shown before',
    // The status bar's own words for the same three marks
    // (ProgramRecordingStatus.label), so the key, the bar and the detail
    // panel's "Will record this showing" say one thing.
    EpgCellMark.recordingNow => ProgramRecordingStatus.recordingNow.label,
    EpgCellMark.willRecord => ProgramRecordingStatus.willRecord.label,
    EpgCellMark.everyEpisode => ProgramRecordingStatus.everyEpisode.label,
    EpgCellMark.recordedBar => 'Recorded so far: you can rewind into it',
  };

  /// The words for a list card's mark.
  static String cardMeaning(EpgCardMark mark) => switch (mark) {
    // TODO(l10n)
    EpgCardMark.live => cellMeaning(EpgCellMark.live),
    EpgCardMark.replay => cellMeaning(EpgCellMark.replay),
    EpgCardMark.progress => 'How much of it has been on so far',
  };

  /// Under the every-episode line: what a cell with no recording mark means.
  /// the owner, 2026-11-21: the clock had been on every episode of a show set to
  /// record every episode, the ones it skips included; now only a showing
  /// that will record has a mark, and the key says so. Where the reason is
  /// said: the programme's menu on the television (Select, or a hold on one
  /// on the air), its details box on iPhone, iPad and the Mac.
  // TODO(l10n)
  static String noMarkMeaning({required bool tv}) => tv
      ? 'No mark: not recording; on a show set to record every episode, its '
          'menu says why'
      : 'No mark: not recording; on a show set to record every episode, its '
          'details say why';

  // TODO(l10n)
  static const String nowLineMeaning =
      'The time now: what it crosses is on now';
  // TODO(l10n)
  static const String loadingMeaning = 'This channel is still loading';
  // TODO(l10n)
  static const String otherGenreLabel = 'Anything else';

  /// Every line this key shows, in order.
  List<GuideKeyLine> get lines => [
    if (view == GuideKeyView.grid) ...[
      for (final mark in EpgCellMark.values)
        GuideKeyLine(mark.name, cellMeaning(mark)),
      if (nowLine) const GuideKeyLine('nowLine', nowLineMeaning),
      const GuideKeyLine('loading', loadingMeaning),
    ] else
      for (final mark in EpgCardMark.values)
        GuideKeyLine('card-${mark.name}', cardMeaning(mark)),
  ];

  double get _textSize => tvText
      ? AppTypography.fontSizeMd
      : AppTypography.fontSizeSm;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    if (view == GuideKeyView.grid) {
      for (final mark in EpgCellMark.values) {
        rows.add(
          _line(
            context,
            id: mark.name,
            sample: EpgProgramCell.markSample(
              context,
              mark,
              apple: apple,
              tvText: tvText,
            ),
            meaning: cellMeaning(mark),
            below: switch (mark) {
              EpgCellMark.genre => _genres(context),
              EpgCellMark.everyEpisode => Text(
                noMarkMeaning(tv: tvText),
                key: lineKey('noMark'),
                style: _wordsStyle(muted: true),
              ),
              _ => null,
            },
          ),
        );
      }
      if (nowLine) {
        rows.add(
          _line(
            context,
            id: 'nowLine',
            sample: SizedBox(
              width: GuideLayoutConstants.nowLineWidth,
              height: _textSize * 1.5,
              child: const GuideNowLine(),
            ),
            meaning: nowLineMeaning,
          ),
        );
      }
      rows.add(
        _line(
          context,
          id: 'loading',
          sample: SizedBox(
            width: 48,
            height: _textSize * 1.1,
            child: const GuidePlaceholderBand(),
          ),
          meaning: loadingMeaning,
        ),
      );
    } else {
      for (final mark in EpgCardMark.values) {
        rows.add(
          _line(
            context,
            id: 'card-${mark.name}',
            sample: EpgNowNextCard.markSample(mark),
            meaning: cardMeaning(mark),
          ),
        );
      }
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: rows,
    );
  }

  /// The colours of the kinds of programme, each with its word.
  Widget _genres(BuildContext context) {
    final genres = <EpgGenre>[
      ...kEpgNamedGenres,
      EpgGenre(otherGenreLabel, epgOtherGenre().color),
    ];
    return Wrap(
      spacing: 14,
      runSpacing: 6,
      children: [
        for (final genre in genres)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ExcludeSemantics(
                child: EpgProgramCell.markSample(
                  context,
                  EpgCellMark.genre,
                  apple: apple,
                  tvText: tvText,
                  genre: genre,
                ),
              ),
              const SizedBox(width: 6),
              Text(genre.label, style: _wordsStyle(muted: true)),
            ],
          ),
      ],
    );
  }

  TextStyle _wordsStyle({bool muted = false}) => TextStyle(
    color: AppColorScheme.onSurface.withValues(alpha: muted ? 0.75 : 0.92),
    fontSize: _textSize,
    fontWeight: FontWeight.w500,
    height: 1.25,
  );

  Widget _line(
    BuildContext context, {
    required String id,
    required Widget sample,
    required String meaning,
    Widget? below,
  }) {
    final sampleWidth = tvText ? 104.0 : 76.0;
    return Padding(
      key: lineKey(id),
      padding: EdgeInsets.only(bottom: tvText ? 10 : 8),
      child: MergeSemantics(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: sampleWidth,
              // Scaled down, never cut, when a large text size makes a badge
              // wider than its slot.
              child: Padding(
                padding: const EdgeInsets.only(top: 3),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: sample,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(meaning, style: _wordsStyle()),
                  if (below != null) ...[const SizedBox(height: 6), below],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
