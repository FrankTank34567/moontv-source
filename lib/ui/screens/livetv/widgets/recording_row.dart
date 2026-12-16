import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../../data/viewmodels/recordings_view_model.dart';
import '../../../../input/remote_play.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../widgets/adaptive/adaptive_layout.dart';
import '../../../widgets/bounded_network_image.dart';
import '../../../widgets/item_status_dot.dart';
import '../../../widgets/media_card.dart';
import '../../../widgets/title_list_row.dart';
import '../../../widgets/whole_picture.dart';
import 'recording_manager_theme.dart';
import '../../../widgets/app_glass_button.dart';

/// One titled, horizontally scrolling row of recordings or timers, built from
/// the app's own [MediaCard].
///
/// Shared by the Recordings screen (its rows and its Schedule tab) and the
/// standalone Schedule screen, so there is exactly ONE schedule row in the
/// app. Until 2026-09-12 the standalone screen kept a private pre-refactor
/// card with 13 px and 11 px labels, its own focus ring and a 60 px gutter,
/// and shipped beside this one as a visibly different product.
class RecordingRow extends StatelessWidget {
  final String title;
  final List<RecordingItem> items;
  final ImageApi imageApi;
  final ValueChanged<RecordingItem> onItemFocused;
  final ValueChanged<RecordingItem> onItemTap;

  /// Null on the schedule tab. A timer that has not fired is not a recording
  /// on disk, and offering "delete this recording" for one would be offering
  /// something that is not there. Cancelling a timer is what that tab's press
  /// already does.
  final ValueChanged<RecordingItem>? onItemLongPress;

  /// What the remote's Play button does on a card, or null for a card with
  /// nothing to play (the owner, 2026-09-24: "pressing play on anything should jump
  /// to playing it"). Null altogether on the schedule tab: a timer that has
  /// not fired has nothing to play yet.
  final VoidCallback? Function(RecordingItem item)? playFor;

  /// The one status glyph each row may carry, in the one position every card in
  /// the app puts it. Null for the ordinary state, which is most rows.
  final ItemStatus? Function(RecordingItem)? statusFor;

  /// What a card is called, when the row stands for something larger than the
  /// single recording behind the card.
  ///
  /// The series row hands one card per series rather than one per episode, and
  /// that card is named after the series while still being backed by a real
  /// recording so it has artwork to draw and something to open. Null leaves
  /// every card named after its own recording, which is every other row.
  final String Function(RecordingItem)? titleFor;

  /// The line under the title, for the same reason. Null leaves the
  /// recording's own channel-and-episode line in place.
  final String? Function(RecordingItem)? subtitleFor;

  /// Draw this row as POSTERS rather than 16:9 stills.
  ///
  /// Set on the strips whose cards stand for a show. See
  /// [recordingPosterWidth] for why the shape has to change and not just the
  /// picture inside it.
  final bool posterCards;

  /// One plain sentence under the strip's title, or null for none. The
  /// Recently Deleted strips say what they are and what to do with them
  /// ("Deleted recordings stay here until room is needed.").
  final String? note;

  /// The picture on a card, for the same reason as [titleFor].
  ///
  /// A collapsed strip hands one card per SHOW, and that card should carry the
  /// show's poster, not a frame grabbed out of whichever episode happens to
  /// back it. the owner, 2026-09-20: *"using the same pitcure cards as the main
  /// screen, not screengrabs from the recording"*. Null leaves every card on
  /// its own recording's picture, which is right for every uncollapsed strip.
  final String? Function(RecordingItem)? imageUrlFor;

  /// How a card's picture is fitted, or null for the card's own rule. A game
  /// on a poster strip draws its own landscape matchup card whole
  /// ([BoxFit.contain]; `game_card_art.dart`).
  final BoxFit? Function(RecordingItem)? imageFitFor;

  const RecordingRow({
    super.key,
    required this.title,
    required this.items,
    required this.imageApi,
    required this.onItemFocused,
    required this.onItemTap,
    this.onItemLongPress,
    this.playFor,
    this.statusFor,
    this.titleFor,
    this.subtitleFor,
    this.imageUrlFor,
    this.imageFitFor,
    this.posterCards = false,
    this.note,
  });

  @override
  Widget build(BuildContext context) {
    // The card-free List view (the owner, 2026-10-05), on every device: the
    // strip's title as a large heading and one row of words per card.
    if (RecordingRowListView.of(context)) {
      return _PlainRecordingList(row: this);
    }
    // At the accessibility text sizes a strip of 160 pt posters with a title
    // under each is unreadable, so on iPhone and iPad the strip becomes a
    // list of wide rows, a small picture beside the words
    // (.spec/the design notes section 3, rule 2). A
    // television has no AdaptiveLayout and keeps the strip.
    if (AdaptiveLayout.stacksForAccessibilityText(context)) {
      return _StackedRecordingList(row: this);
    }
    // An iPhone (compact width) scrolls vertically, as iOS apps do (the owner,
    // 2026-10-05): the strip's cards wrap into a grid under its title
    // instead of running off the side. iPad keeps the strip.
    if (AdaptiveLayout.governing(context)?.isCompactWidth ?? false) {
      return _WrappedRecordingGrid(row: this);
    }
    final prefs = GetIt.instance<UserPreferences>();
    final focusColor =
        Color(prefs.get(UserPreferences.focusColor).colorValue);
    final cardFocusExpansion =
        prefs.get(UserPreferences.cardFocusExpansion);
    // The row is exactly as tall as a card needs to be: the artwork, plus the
    // label block MEASURED by the card itself at the viewer's current text
    // size. the owner, 2026-09-07: "the entries dont automatically resize like the
    // rest of the interface." They didn't, because the row was a hardcoded
    // 160pt while the labels under each thumbnail grew, so past roughly 140%
    // the subtitle was clipped off the bottom. MediaCard.labelBlockHeight is
    // the same measurement the home screen's rows are built from, so there is
    // one piece of arithmetic for this in the app rather than two that can
    // drift apart.
    //
    // A row mixes items that carry a subtitle with items that do not, and a
    // horizontal list has to pick one extent, so the reserve is the two-line
    // one.
    final labelBlock =
        MediaCard.labelBlockHeight(context, hasSubtitle: true);
    final cardScale = AdaptiveLayout.cardScale(context);
    final artWidth =
        (posterCards ? recordingPosterWidth : recordingThumbWidth) * cardScale;
    final artHeight =
        (posterCards ? recordingPosterHeight : recordingThumbHeight) * cardScale;
    final artAspect = posterCards ? recordingPosterAspect : recordingThumbAspect;
    final cardHeight = artHeight + labelBlock;
    // A focused card grows about its own centre, so it paints half the extra
    // size past each edge. The row has to leave that much room or the viewport
    // clips the top and bottom off whichever card the viewer is on.
    // MediaCard.focusGap is the app's own answer for exactly this, and the
    // home screen's rows reserve it the same way.
    final sideGap = cardFocusExpansion
        ? MediaCard.focusGap(artWidth)
        : 12.0;
    final growthRoom =
        cardFocusExpansion ? MediaCard.focusGap(cardHeight) * 2 : 0.0;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: recordingSectionGutter, bottom: 8),
            child: Text(
              title,
              style: TextStyle(
                // AppTypography, not a loose 18: the same constant the screen
                // title and the Recording Manager's own rows are set in.
                fontSize: AppTypography.fontSizeLg,
                fontWeight: FontWeight.w600,
                color: AppColorScheme.onSurface,
              ),
            ),
          ),
          if (note != null) recordingRowNote(note!),
          SizedBox(
            height: cardHeight + growthRoom,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              // Clip.none while cards grow, the way the home screen's rows
              // are built (home_screen.dart, `cardExpansion ? Clip.none :
              // Clip.hardEdge`). The strip is exactly as tall as a grown card,
              // and the card's focus shadow (FocusElevation.cardLift) reaches
              // about 50 pt below the card, so a clipping strip cut the shadow
              // off flat along its bottom edge (the owner, 2026-09-25: "clips the
              // screen when items lift to show selection"). Sideways nothing
              // changes: the strip spans the screen, so its clip was the
              // screen edge already. With Card Focus Expansion off the cards
              // do not grow and the strip clips as any list does.
              clipBehavior: cardFocusExpansion ? Clip.none : Clip.hardEdge,
              padding: const EdgeInsets.symmetric(horizontal: recordingSectionGutter),
              itemCount: items.length,
              separatorBuilder: (_, _) => SizedBox(width: sideGap),
              itemBuilder: (context, index) {
                final item = items[index];
                // MediaCard is the app's card. Every other row of artwork in
                // the app is made of these, and this row used to be the one
                // exception: a private copy with its own 13pt and 11pt labels,
                // its own focus border and no marquee, which is why the
                // Recordings screen read as a different product from the home
                // screen it sits beside. The labels now come from the theme's
                // own body-small style, so they follow the viewer's font-size
                // setting like everything else.
                final subtitle = subtitleFor != null
                    ? subtitleFor!(item)
                    : (item.subtitle.isEmpty ? null : item.subtitle);
                return Center(
                  child: SizedBox(
                    height: cardHeight,
                    width: artWidth,
                    child: RemotePlayTarget(
                      onPlay: playFor?.call(item),
                      child: MediaCard(
                        title: titleFor?.call(item) ?? item.displayName,
                        subtitle: subtitle,
                        imageUrl:
                            imageUrlFor?.call(item) ?? item.imageUrl(imageApi),
                        width: artWidth,
                        aspectRatio: artAspect,
                        imageFit: imageFitFor?.call(item),
                        itemType: 'Video',
                        focusColor: focusColor,
                        cardFocusExpansion: cardFocusExpansion,
                        onFocus: () => onItemFocused(item),
                        onHoverStart: () => onItemFocused(item),
                        onTap: () => onItemTap(item),
                        onLongPress: onItemLongPress == null
                            ? null
                            : () => onItemLongPress!(item),
                        statusDot: statusFor?.call(item),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


/// Whether the [RecordingRow]s below draw as the card-free List view.
/// Recordings puts one of these round its strips from the viewer's Grid/List
/// choice (ScreenViewModes, screen `recordings`).
class RecordingRowListView extends InheritedWidget {
  const RecordingRowListView({
    super.key,
    required this.listView,
    required super.child,
  });

  final bool listView;

  static bool of(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<RecordingRowListView>()
          ?.listView ??
      false;

  @override
  bool updateShouldNotify(RecordingRowListView oldWidget) =>
      listView != oldWidget.listView;
}

/// [RecordingRow] as the card-free List view: the strip's title as a large
/// heading with its count, its note, then one [TitleListRow] per card,
/// [_pageSize] at a time with a button for the rest (a strip can hold
/// hundreds and sits inside the screen's own scrolling list).
class _PlainRecordingList extends StatefulWidget {
  const _PlainRecordingList({required this.row});
  final RecordingRow row;

  @override
  State<_PlainRecordingList> createState() => _PlainRecordingListState();
}

class _PlainRecordingListState extends State<_PlainRecordingList> {
  static const _pageSize = 12;
  int _shown = _pageSize;

  @override
  Widget build(BuildContext context) {
    final row = widget.row;
    final l10n = AppLocalizations.of(context);
    final shown = row.items.take(_shown).toList();
    final remaining = row.items.length - shown.length;
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TitleListSectionHeader(
            title: row.title,
            count: row.items.length,
            note: row.note,
            padding: const EdgeInsets.fromLTRB(
              recordingSectionGutter,
              0,
              recordingSectionGutter,
              10,
            ),
          ),
          for (final item in shown)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                recordingSectionGutter,
                0,
                recordingSectionGutter,
                TitleListRow.gap,
              ),
              child: SizedBox(
                height: TitleListRow.extentFor(context),
                child: TitleListRow(
                  title: row.titleFor?.call(item) ?? item.displayName,
                  subtitle: row.subtitleFor != null
                      ? row.subtitleFor!(item)
                      : (item.subtitle.isEmpty ? null : item.subtitle),
                  status: row.statusFor?.call(item),
                  onTap: () => row.onItemTap(item),
                  onLongPress: row.onItemLongPress == null
                      ? null
                      : () => row.onItemLongPress!(item),
                  onFocus: () => row.onItemFocused(item),
                  onPlay: row.playFor?.call(item),
                ),
              ),
            ),
          if (remaining > 0)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: recordingSectionGutter,
              ),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 44),
                  child: AppGlassButton(
                    label: l10n.showMore,
                    onPressed: () => setState(() => _shown += _pageSize),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// [RecordingRow] on an iPhone (compact width): the strip's cards wrapped
/// into a grid under its title, so the screen scrolls one way only. Two rows
/// of cards to begin with and a button for more.
class _WrappedRecordingGrid extends StatefulWidget {
  const _WrappedRecordingGrid({required this.row});
  final RecordingRow row;

  @override
  State<_WrappedRecordingGrid> createState() => _WrappedRecordingGridState();
}

class _WrappedRecordingGridState extends State<_WrappedRecordingGrid> {
  int? _shown;

  @override
  Widget build(BuildContext context) {
    final row = widget.row;
    final l10n = AppLocalizations.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 10.0;
        final cardScale = AdaptiveLayout.cardScale(context);
        final want = (row.posterCards ? recordingPosterWidth : recordingThumbWidth) *
            cardScale;
        final aspect =
            row.posterCards ? recordingPosterAspect : recordingThumbAspect;
        final inner = constraints.maxWidth - recordingSectionGutter * 2;
        final perRow =
            ((inner + gap) / (want + gap)).floor().clamp(row.posterCards ? 3 : 2, 8);
        final cardWidth = (inner - gap * (perRow - 1)) / perRow;
        final labelBlock = MediaCard.labelBlockHeight(context, hasSubtitle: true);
        final cardHeight = cardWidth / aspect + labelBlock;
        final shownCount = math.min(row.items.length, _shown ?? perRow * 2);
        final remaining = row.items.length - shownCount;
        return Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  left: recordingSectionGutter,
                  bottom: 8,
                ),
                child: Text(
                  row.title,
                  style: TextStyle(
                    fontSize: AppTypography.fontSizeLg,
                    fontWeight: FontWeight.w600,
                    color: AppColorScheme.onSurface,
                  ),
                ),
              ),
              if (row.note != null) recordingRowNote(row.note!),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: recordingSectionGutter,
                ),
                child: Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [
                    for (final item in row.items.take(shownCount))
                      SizedBox(
                        width: cardWidth,
                        height: cardHeight,
                        child: RemotePlayTarget(
                          onPlay: row.playFor?.call(item),
                          child: MediaCard(
                            title: row.titleFor?.call(item) ?? item.displayName,
                            subtitle: row.subtitleFor != null
                                ? row.subtitleFor!(item)
                                : (item.subtitle.isEmpty
                                    ? null
                                    : item.subtitle),
                            imageUrl: row.imageUrlFor?.call(item) ??
                                item.imageUrl(row.imageApi),
                            imageFit: row.imageFitFor?.call(item),
                            width: cardWidth,
                            aspectRatio: aspect,
                            itemType: 'Video',
                            cardFocusExpansion: false,
                            onTap: () => row.onItemTap(item),
                            onLongPress: row.onItemLongPress == null
                                ? null
                                : () => row.onItemLongPress!(item),
                            statusDot: row.statusFor?.call(item),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              if (remaining > 0)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    recordingSectionGutter,
                    4,
                    recordingSectionGutter,
                    0,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 44),
                    child: AppGlassButton(
                      label: l10n.showMore,
                      onPressed: () => setState(
                        () => _shown = shownCount + perRow * 3,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// The sentence under a strip's title ([RecordingRow.note]): body size, a
/// little dimmer than the title, wrapping rather than cut off.
Widget recordingRowNote(String note) => Padding(
      padding: const EdgeInsets.fromLTRB(
        recordingSectionGutter,
        0,
        recordingSectionGutter,
        10,
      ),
      child: Text(
        note,
        softWrap: true,
        style: TextStyle(
          fontSize: AppTypography.fontSizeMd,
          height: 1.3,
          color: AppColorScheme.onSurface.withValues(alpha: 0.75),
        ),
      ),
    );

/// [RecordingRow] at the accessibility text sizes: the row's title, then one
/// wide row per recording (a small picture, the title and its line beside
/// it, wrapping freely) and, where the recording has a menu, a visible "More"
/// button that opens the same menu touch and hold opens (section 2.2: no
/// action is hold-only).
///
/// A strip can hold hundreds of recordings and this list sits inside the
/// screen's own scrolling list, so it shows [_pageSize] at a time with a
/// button for the next ones rather than laying out all of them.
class _StackedRecordingList extends StatefulWidget {
  const _StackedRecordingList({required this.row});

  final RecordingRow row;

  @override
  State<_StackedRecordingList> createState() => _StackedRecordingListState();
}

class _StackedRecordingListState extends State<_StackedRecordingList> {
  static const _pageSize = 8;
  int _shown = _pageSize;

  @override
  Widget build(BuildContext context) {
    final row = widget.row;
    final l10n = AppLocalizations.of(context);
    final shown = row.items.take(_shown).toList();
    final remaining = row.items.length - shown.length;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              recordingSectionGutter,
              0,
              recordingSectionGutter,
              8,
            ),
            child: Text(
              row.title,
              style: TextStyle(
                fontSize: AppTypography.fontSizeLg,
                fontWeight: FontWeight.w600,
                color: AppColorScheme.onSurface,
              ),
            ),
          ),
          if (row.note != null) recordingRowNote(row.note!),
          for (final item in shown)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                recordingSectionGutter,
                0,
                recordingSectionGutter,
                12,
              ),
              child: _StackedRecordingTile(row: row, item: item),
            ),
          if (remaining > 0)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: recordingSectionGutter,
              ),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 44),
                  child: AppGlassButton(
                    label: l10n.showMore,
                    onPressed: () => setState(() => _shown += _pageSize),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _StackedRecordingTile extends StatelessWidget {
  const _StackedRecordingTile({required this.row, required this.item});

  /// From here the picture goes above the words (between AX2 1.94 and AX3
  /// 2.35).
  static const double _pictureAboveTextScale = 2.2;

  final RecordingRow row;
  final RecordingItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final title = row.titleFor?.call(item) ?? item.displayName;
    final subtitle = row.subtitleFor != null
        ? row.subtitleFor!(item)
        : (item.subtitle.isEmpty ? null : item.subtitle);
    final status = row.statusFor?.call(item);
    final imageUrl = row.imageUrlFor?.call(item) ?? item.imageUrl(row.imageApi);
    final pictureWidth = row.posterCards ? 64.0 : 96.0;
    final pictureAspect =
        row.posterCards ? recordingPosterAspect : recordingThumbAspect;
    final onMenu = row.onItemLongPress == null
        ? null
        : () => row.onItemLongPress!(item);
    final label = MediaCard.semanticLabelFor(
      title: title,
      subtitle: subtitle,
      status: status == null ? null : ItemStatusDot.labelFor(context, status),
    );
    final muted = AppColorScheme.onSurface.withValues(alpha: 0.72);
    final pictureAbove =
        MediaQuery.textScalerOf(context).scale(10) / 10 >=
            _pictureAboveTextScale;
    return RemotePlayTarget(
      onPlay: row.playFor?.call(item),
      child: Material(
        color: AppColorScheme.surface.withValues(alpha: 0.42),
        borderRadius: AppRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Semantics(
                button: true,
                label: label,
                excludeSemantics: true,
                child: InkWell(
                  onTap: () => row.onItemTap(item),
                  onLongPress: onMenu,
                  onHover: (hovering) {
                    if (hovering) row.onItemFocused(item);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    // From about AX3 the words get the whole width, the
                    // picture above them: beside a 64 pt poster a phone has
                    // room for five letters a line at AX5, and "Handy
                    // House" broke inside its words (iPhone 17
                    // simulator, 2026-10-05).
                    child: Flex(
                      direction: pictureAbove ? Axis.vertical : Axis.horizontal,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: AppRadius.circular(8),
                          child: SizedBox(
                            width: pictureWidth,
                            child: AspectRatio(
                              aspectRatio: pictureAspect,
                              child: imageUrl == null
                                  ? ColoredBox(color: AppColorScheme.surface)
                                  : row.imageFitFor?.call(item) ==
                                        BoxFit.contain
                                  // A picture drawn whole sits on a soft
                                  // copy of itself, never on a black field
                                  // (the owner, 2026-12-06; whole_picture.dart).
                                  ? WholePicture(
                                      imageUrl: imageUrl,
                                      errorBuilder: (_) => ColoredBox(
                                        color: AppColorScheme.surface,
                                      ),
                                    )
                                  : BoundedNetworkImage(
                                      imageUrl: imageUrl,
                                      fit: row.imageFitFor?.call(item) ??
                                          BoxFit.cover,
                                      errorBuilder: (_, _, _) => ColoredBox(
                                        color: AppColorScheme.surface,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12, height: 12),
                        Flexible(
                          // A vertical stack is not height-bounded inside the
                          // screen's list, so there the words take no flex.
                          flex: pictureAbove ? 0 : 1,
                          fit: FlexFit.tight,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (status != null) ...[
                                ItemStatusDot(status: status),
                                const SizedBox(height: 4),
                              ],
                              Text(
                                title,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      color: AppColorScheme.onSurface,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              if (subtitle != null && subtitle.isNotEmpty) ...[
                                const SizedBox(height: 4),
                                Text(
                                  subtitle,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(color: muted),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (onMenu != null)
              SizedBox(
                width: 48,
                height: 48,
                child: AppGlassButton.icon(
                  onPressed: onMenu,
                  label: l10n.more,
                  icon: Icons.more_horiz,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
