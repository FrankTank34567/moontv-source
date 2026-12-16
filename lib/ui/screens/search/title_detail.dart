/// The title card detail: one expanded card for a show or a film, the same
/// wherever a title is pressed that is not opened as a library item.
///
/// the owner, 2026-10-24: "the search function should just show cards, clicking on
/// the card should expand it with airing times, recording options, and options
/// to request. it should also have a small synopsis of what the card is,
/// whatever gets made for the things not in the library should mirror that."
/// And the same evening: "i get failed to load on every movie and series card
/// when using the tmdb and other lists" -- those cards opened Moonbase's Seerr
/// page for a TMDb id, and Seerr is off at every house, so the page could only
/// fail.
///
/// So there is one surface, [TitleDetailSheet], opened by [showTitleDetail]:
///
///  * Search: a show or film card is a plain card (poster and title); Select
///    opens this.
///  * Home's external lists (TMDb charts, IMDb, Letterboxd, MDBList, any custom
///    list) and Discover cards: a title the house has opens its own item page;
///    any other title opens this ([openListTitle]).
///
/// Everything the card offers is the search card's, read from the same
/// [UnifiedEntity]: the server's own action list (a profile that may not
/// record has no record action; a request above a profile's age limit is
/// refused by the server in its own words), [UnifiedEntity.actionAt] (never a
/// dimmed main action while something else can be pressed), and the presses
/// go through [EntityCardController]. Nothing here decides a right itself.
///
/// WATCH TRAILER (the owner, 2026-12-03: "the pop ups for the discovery cards for
/// shows and movies that we don't have should also have a watch trailer
/// button in addition to the summary"). A title the house does not have
/// offers "Watch trailer" under its synopsis and above its request, when the
/// server knows a YouTube trailer or teaser for it ([TitleTrailerApi],
/// `GET /UnifiedSearch/Trailer`, from Seerr's `relatedVideos`). No trailer
/// known, an older server, a title this profile may not see: no button. On
/// the Apple TV, iPhone and iPad the trailer is handed to the YouTube app
/// (lib/util/trailer_sources.dart; on iPhone and iPad the browser when the
/// app is not there) and the card stays open behind it, so Request is one
/// press away on the way back; never played in this app's own player there.
/// Elsewhere it opens the trailer screen as every other trailer does. A
/// library title keeps its own trailers on its item page and gets no button.
library;

import 'dart:async';

import 'package:flutter/foundation.dart' show ValueListenable, visibleForTesting;
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../../data/viewmodels/unified_search_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../util/mtv_probe.dart';
import '../../../util/trailer_sources.dart';
import '../../navigation/destinations.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../widgets/focus/focusable_wrapper.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/request_quality_sheet.dart';
import '../livetv/channel_display_name.dart';
import '../livetv/recording_options_route.dart';
import '../livetv/widgets/recording_manager_theme.dart';
import 'entity_card.dart';
import 'entity_card_controller.dart';
import 'search_detail_line.dart';
import 'search_ground.dart';
import 'unified_result_row.dart';

/// The rules the search card and the detail share. Moved here from
/// search_screen.dart (2026-10-24) so there is one copy of each.
abstract final class TitleDetailRules {
  /// Options exist for a recording, not for a Play and not for a request.
  /// A film is not offered the door at all: everything behind it is about a
  /// series (which episodes, how many to keep).
  static bool hasOptions(UnifiedEntity entity, DateTime nowUtc) {
    if (entity.kind == UnifiedEntityKind.film) return false;
    final action = entity.actionAt(nowUtc);
    // Nothing to choose about a rule this profile may not make.
    if (!entity.allows(action)) return false;
    return action == UnifiedEntityAction.watchForNewEpisodes ||
        action == UnifiedEntityAction.recordIt;
  }

  /// Why [action] cannot be pressed, in one line, or null when it can.
  /// [canOpen]: the household's copy has an id to open.
  static String? disabledReason(
    UnifiedEntity entity,
    UnifiedEntityAction action,
    bool on, {
    required bool canOpen,
    required EntityCardStrings strings,
  }) {
    // The server's action list, read exactly as a row's is: a profile that
    // may not record has no record action on the card either.
    if (!entity.allows(action)) {
      if (action != UnifiedEntityAction.watchForIt) {
        return strings.recordingNotAllowed;
      }
      return strings.requestRefusal(entity);
    }
    // TODO(l10n)
    if (action == UnifiedEntityAction.play && !canOpen) {
      return 'Open it from your library to play it.';
    }
    if (action == UnifiedEntityAction.watchForIt && on) {
      // A request cannot be withdrawn from here: asking for one returns no id
      // to withdraw. The screen that lists it can.
      return 'Stop it in the Recording Manager, under Requested.';
    }
    return null;
  }

  /// The library item a press on Play / Open goes to: a show's own page, a
  /// film's item. Null when the house's copy has no id here.
  static String? openItemId(UnifiedEntity entity, {AggregatedItem? item}) {
    if (entity.kind != UnifiedEntityKind.film) {
      return entity.server?.seriesId ?? item?.id ?? entity.libraryItemId;
    }
    return item?.id ?? entity.libraryItemId;
  }

  /// Whether the detail may offer a trailer for [entity]: a title the house
  /// does not have, with the TMDb id the server looks its videos up by. A
  /// library title has its own trailers on its item page (Jellyfin's), so
  /// it gets no second button here.
  static bool offersTrailer(UnifiedEntity entity) {
    final id = entity.tmdbId;
    final type = entity.requestMediaType;
    return !entity.isInLibrary &&
        id != null &&
        id > 0 &&
        (type == 'movie' || type == 'tv');
  }

  /// A short synopsis: the TMDb overview the request row carries, else the
  /// library's or the guide's, else [fallback] (a Discover title's own).
  static String? synopsisOf(UnifiedEntity entity, {String? fallback}) {
    String? clean(String? s) {
      final t = s?.trim() ?? '';
      return t.isEmpty ? null : t;
    }

    final fromRows = clean(entity.requestRow?.description) ??
        clean(entity.libraryRow?.description);
    if (fromRows != null) return fromRows;
    for (final row in entity.rows) {
      final d = clean(row.description);
      if (d != null) return d;
    }
    return clean(fallback);
  }

  /// "Tomorrow 8:00 PM · N.1 KAAA · New": one airing in the detail. A film
  /// says no New or Repeat; a show says which. TODO(l10n)
  static String airingLine(UnifiedSearchResult airing, UnifiedEntityKind kind) {
    final channel = displayChannelLabel(
      name: airing.channelName ?? '',
      number: airing.channelNumber,
    );
    final episode = seasonEpisodeLabel(
      season: airing.seasonNumber,
      episode: airing.episodeNumber,
    );
    final when =
        unifiedResultIsLive(airing) ? 'On now' : unifiedResultAirLabel(airing);
    return [
      ?when,
      if (channel.isNotEmpty) channel,
      ?episode,
      if (kind != UnifiedEntityKind.film) airing.isRepeat ? 'Repeat' : 'New',
    ].join(' · ');
  }
}

/// The one press on a card's action, for search and the detail alike: Play or
/// Open goes to the item ([open]), a request asks the quality sheet first
/// where the house offers a choice, and everything else is the controller's.
/// What the server says comes back as a dialog in its own words.
Future<void> pressTitleAction(
  BuildContext context, {
  required UnifiedEntity entity,
  required UnifiedEntityAction action,
  required EntityCardController cards,
  required void Function(String location) open,
  AggregatedItem? libraryItem,
  UnifiedSearchRepository? repository,
}) async {
  if (action == UnifiedEntityAction.play) {
    // A show is opened on its own page (2026-10-24); a film is played.
    final series = entity.kind != UnifiedEntityKind.film;
    final itemId = TitleDetailRules.openItemId(entity, item: libraryItem);
    if (itemId == null) return;
    open(
      Destinations.item(
        itemId,
        serverId: libraryItem?.serverId,
        autoPlay: !series,
      ),
    );
    return;
  }
  // The full-quality switch (2026-10-17) and "Put it in Fitness"
  // (2026-10-24), where the house offers them.
  var choice = RequestChoice.standard;
  final tmdbId = entity.tmdbId;
  if (action == UnifiedEntityAction.watchForIt &&
      tmdbId != null &&
      !cards.isOn(entity, action)) {
    final chosen = await chooseRequestQuality(
      context,
      tmdbId: tmdbId,
      mediaType: entity.requestMediaType,
      title: entity.title,
      repository: repository,
      actionLabel: entity.requestAgain
          ? AppLocalizations.of(context).entityCardRequestItAgain
          : null,
    );
    if (chosen == null || !context.mounted) return;
    choice = chosen;
  }
  var message = await cards.press(
    entity,
    action,
    fullQuality: choice.fullQuality,
    fitness: choice.fitness,
  );
  if (!context.mounted || message == null) return;
  // The server refused the request for want of the second yes (a large copy
  // its own look found): asked here with a real yes, then sent again once.
  if (action == UnifiedEntityAction.watchForIt && tmdbId != null) {
    final again = await confirmRefusedRequest(
      context,
      tmdbId: tmdbId,
      mediaType: entity.requestMediaType,
      title: entity.title,
    );
    if (!context.mounted) return;
    // Asked and answered Cancel: the viewer's own no. Nothing was sent and
    // there is no refusal to show.
    if (again == false) return;
    if (again == true) {
      message = await cards.press(
        entity,
        action,
        fullQuality: choice.fullQuality,
        fitness: choice.fitness,
      );
      if (!context.mounted) return;
      if (message == null) return;
    }
  }
  if (message == EntityCardController.unavailable) {
    // Standing rule 13: never name the server here.
    showUnifiedMessageDialog(
      context: context,
      message: AppLocalizations.of(context).watchForUnavailableForThis,
    );
    return;
  }
  // A deliberate refusal (a request above this profile's age limit, a
  // profile that may not record) arrives in the server's own words.
  showUnifiedMessageDialog(
    context: context,
    message: EntityCardController.sentenceFor(
      message,
      AppLocalizations.of(context),
    ),
  );
}

/// The expanded card. A surface (TvSurfaceScope through
/// [showFocusRestoringDialog]): the ring lands on its first live control,
/// arrows stay inside, Back closes it and the ring goes back to the card.
class TitleDetailSheet extends StatelessWidget {
  const TitleDetailSheet({
    super.key,
    required this.entity,
    required this.cards,
    required this.open,
    this.synopsis,
    this.posterUrl,
    this.libraryItem,
    this.onOptions,
    this.onAiring,
    this.repository,
    this.now,
    this.trailer,
  });

  static const Key sheetKey = ValueKey<String>('title-detail-sheet');

  final UnifiedEntity entity;
  final EntityCardController cards;

  /// Goes to a route after the detail has closed (Play, Open).
  final void Function(String location) open;
  final String? synopsis;
  final String? posterUrl;
  final AggregatedItem? libraryItem;

  /// "Change how this is recorded". Null: the row is not offered.
  final VoidCallback? onOptions;

  /// One airing pressed: its own Watch / Record menu. Null: the airings are
  /// listed, not pressable.
  final void Function(UnifiedSearchResult airing)? onAiring;
  final UnifiedSearchRepository? repository;
  final DateTime? now;

  /// The trailer the server found for this title ([TitleTrailerLookup]);
  /// null, or a null value, draws no button. Read only where
  /// [TitleDetailRules.offersTrailer] holds.
  final ValueListenable<TitleTrailer?>? trailer;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final maxWidth = media.size.width < 760.0
        ? media.size.width - AppSpacing.space2xl
        : 720.0;
    return Material(
      key: sheetKey,
      type: MaterialType.transparency,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: maxWidth < 240 ? 240 : maxWidth,
          maxHeight: media.size.height * 0.85,
        ),
        child: recordingSurface(
          context,
          child: ListenableBuilder(
            listenable: cards,
            builder: (context, _) => SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.spaceXl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: _children(context),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _children(BuildContext context) {
    final nowUtc = (now ?? DateTime.now()).toUtc();
    final action = entity.actionAt(nowUtc);
    final canOpen =
        TitleDetailRules.openItemId(entity, item: libraryItem) != null;
    final text = synopsis?.trim() ?? '';
    final trailerLookup =
        TitleDetailRules.offersTrailer(entity) ? trailer : null;

    Widget actionRow(UnifiedEntityAction a, {FocusNode? focusNode}) {
      final on = cards.isOn(entity, a);
      final reason =
          TitleDetailRules.disabledReason(
            entity,
            a,
            on,
            canOpen: canOpen,
            strings: EntityCardStrings.of(context),
          );
      return EntityPrimaryActionRow(
        focusNode: focusNode,
        entity: entity,
        action: a,
        on: on,
        stoppedJustNow: cards.stoppedJustNowFor(entity, a),
        busy: cards.isBusyFor(entity, a),
        onSelect: reason != null
            ? null
            : () => unawaited(
                  pressTitleAction(
                    context,
                    entity: entity,
                    action: a,
                    cards: cards,
                    open: open,
                    libraryItem: libraryItem,
                    repository: repository,
                  ),
                ),
        disabledReason: reason,
      );
    }

    return [
      EntityCardHeader(entity: entity, posterUrl: posterUrl, now: now),
      if (text.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.spaceLg),
          child: Text(
            text,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColorScheme.onSurface.withValues(alpha: 0.8),
              fontSize: AppTypography.fontSizeMd,
              height: 1.35,
            ),
          ),
        ),
      // Summary, then Watch trailer, then Request (the owner, 2026-12-03). The
      // slot is always here for such a title, empty until the server
      // answers, so a trailer that arrives after the sheet opened slides in
      // above Request without rebuilding the rows below it (the focus stays
      // where the viewer is).
      if (trailerLookup != null)
        ValueListenableBuilder<TitleTrailer?>(
          valueListenable: trailerLookup,
          builder: (context, found, _) => found == null
              ? const SizedBox.shrink()
              : TitleTrailerRow(trailer: found, open: open),
        ),
      // The title's own action holds the ring when the detail opens, whether
      // Watch trailer above it is there yet or arrives a moment later (the
      // Fable review: the first press went to YouTube or to Request
      // depending on which answered first).
      if (trailerLookup != null)
        _TakesFirstFocus(builder: (node) => actionRow(action, focusNode: node))
      else
        actionRow(action),
      if (entity.offersRequestBesideAt(nowUtc))
        actionRow(UnifiedEntityAction.watchForIt),
      if (onOptions != null && TitleDetailRules.hasOptions(entity, nowUtc))
        EntityOptionsRow(onSelect: onOptions!),
      for (final airing in entity.airings)
        _TitleAiringRow(
          label: TitleDetailRules.airingLine(airing, entity.kind),
          onSelect: onAiring == null ? null : () => onAiring!(airing),
        ),
      if (entity.moreAiringsCount > 0)
        EntityMoreAirings(count: entity.moreAiringsCount),
    ];
  }
}

/// Gives its child a focus node and asks for the ring once, after the first
/// frame: after the dialog's own first-focus pass (which takes the first
/// row in traversal order), so this row is where the viewer starts.
class _TakesFirstFocus extends StatefulWidget {
  const _TakesFirstFocus({required this.builder});

  final Widget Function(FocusNode node) builder;

  @override
  State<_TakesFirstFocus> createState() => _TakesFirstFocusState();
}

class _TakesFirstFocusState extends State<_TakesFirstFocus> {
  final FocusNode _node = NamedFocusNode(debugLabel: 'title-detail:primary');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _node.context != null && _node.canRequestFocus) {
        _node.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _node.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(_node);
}

class _TitleAiringRow extends StatelessWidget {
  const _TitleAiringRow({required this.label, this.onSelect});

  final String label;
  final VoidCallback? onSelect;

  @override
  Widget build(BuildContext context) {
    final row = searchResultSurface(
      context,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.spaceLg,
          vertical: AppSpacing.spaceMd,
        ),
        child: Text(
          label,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: AppColorScheme.onSurface.withValues(alpha: 0.85),
            fontSize: AppTypography.fontSizeMd,
          ),
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.spaceSm),
      child: onSelect == null
          ? row
          : FocusableWrapper(
              onSelect: onSelect,
              autoScroll: true,
              disableScale: !searchExpandOnFocus(context),
              borderRadius: kUnifiedRowRadius,
              semanticLabel: label,
              child: row,
            ),
    );
  }
}

/// Opens the detail for [entity] over the screen [context] is on.
Future<void> showTitleDetail(
  BuildContext context, {
  required UnifiedEntity entity,
  required EntityCardController cards,
  String? synopsis,
  String? posterUrl,
  AggregatedItem? libraryItem,
  Future<void> Function()? onOptions,
  void Function(UnifiedSearchResult airing)? onAiring,
  UnifiedSearchRepository? repository,
  ValueListenable<TitleTrailer?>? trailer,
}) async {
  // The trailer of a title the house does not have: asked for here unless
  // the caller already started asking ([openListTitle] asks beside its
  // search), and let go when the detail closes.
  TitleTrailerLookup? ownLookup;
  if (trailer == null &&
      repository != null &&
      TitleDetailRules.offersTrailer(entity)) {
    ownLookup = TitleTrailerLookup.start(
      repository,
      mediaType: entity.requestMediaType,
      tmdbId: entity.tmdbId!,
    );
  }
  final shown = trailer ?? ownLookup;
  try {
    await _showTitleDetailDialog(
      context,
      entity: entity,
      cards: cards,
      synopsis: synopsis,
      posterUrl: posterUrl,
      libraryItem: libraryItem,
      onOptions: onOptions,
      onAiring: onAiring,
      repository: repository,
      trailer: shown,
    );
  } finally {
    ownLookup?.dispose();
  }
}

Future<void> _showTitleDetailDialog(
  BuildContext context, {
  required UnifiedEntity entity,
  required EntityCardController cards,
  String? synopsis,
  String? posterUrl,
  AggregatedItem? libraryItem,
  Future<void> Function()? onOptions,
  void Function(UnifiedSearchResult airing)? onAiring,
  UnifiedSearchRepository? repository,
  ValueListenable<TitleTrailer?>? trailer,
}) {
  return showFocusRestoringDialog<void>(
    context: context,
    builder: (dialogContext) {
      void closeThen(VoidCallback next) {
        Navigator.of(dialogContext).pop();
        if (context.mounted) next();
      }

      return Center(
        child: TitleDetailSheet(
          entity: entity,
          cards: cards,
          synopsis: synopsis,
          posterUrl: posterUrl,
          libraryItem: libraryItem,
          repository: repository,
          trailer: trailer,
          open: (location) => closeThen(() => context.push(location)),
          onOptions: onOptions == null
              ? null
              : () => closeThen(() => unawaited(onOptions())),
          onAiring: onAiring == null
              ? null
              : (airing) => closeThen(() => onAiring(airing)),
        ),
      );
    },
  );
}

// --- Titles from a list (Home's external lists, Discover) -----------------

/// A title on a list that is not the library: what the list itself knows.
class ListTitle {
  const ListTitle({
    required this.title,
    required this.mediaType,
    this.tmdbId,
    this.imdbId,
    this.year,
    this.overview,
    this.posterUrl,
    this.inLibrary = false,
    this.libraryItemId,
    this.requestStatus,
    this.requestAgain = false,
    this.availableActions,
  });

  final String title;

  /// "movie" or "tv".
  final String mediaType;
  final int? tmdbId;
  final String? imdbId;
  final int? year;
  final String? overview;

  /// Absolute. A plugin picture signs in by header on its own
  /// (server_image_auth.dart); a TMDb one is public.
  final String? posterUrl;

  /// What a Discover title says for this viewer; an external list says none
  /// of it ([availableActions] null: unknown, the server decides on press).
  final bool inLibrary;
  final String? libraryItemId;
  final String? requestStatus;
  final bool requestAgain;
  final List<String>? availableActions;

  bool get isSeries => mediaType == 'tv';

  /// A Discover title, as its card holds it.
  factory ListTitle.fromDiscover(DiscoverTitle t, {String? posterUrl}) =>
      ListTitle(
        title: t.title,
        mediaType: t.mediaType,
        tmdbId: t.tmdbId,
        year: t.year,
        overview: t.overview,
        posterUrl: posterUrl,
        inLibrary: t.inLibrary,
        libraryItemId: t.libraryItemId,
        requestStatus: t.requestStatus,
        requestAgain: t.requestAgain,
        availableActions: t.availableActions,
      );

  /// A Home external-list card (TMDb charts, IMDb, Letterboxd, MDBList, a
  /// custom list): `serverId: 'seerr'` with the list's ids in ProviderIds.
  /// Null when it carries neither a TMDb nor an IMDb id.
  static ListTitle? fromListItem(AggregatedItem item) {
    final raw = item.rawData;
    final ids = raw['ProviderIds'];
    String? id(String key) {
      if (ids is! Map) return null;
      final v = ids[key]?.toString().trim() ?? '';
      return v.isEmpty ? null : v;
    }

    var tmdb = int.tryParse(id('Tmdb') ?? '');
    var imdb = id('Imdb');
    // A list that keyed the card by its id alone.
    if (tmdb == null && imdb == null) {
      final own = item.id.trim();
      if (own.startsWith('tt')) {
        imdb = own;
      } else {
        tmdb = int.tryParse(own);
      }
    }
    if ((tmdb == null || tmdb <= 0) && imdb == null) return null;
    final seerrType = raw['SeerrMediaType'] as String?;
    final type = raw['Type'] as String?;
    final mediaType = seerrType == 'tv' || type == 'Series' || type == 'tv'
        ? 'tv'
        : 'movie';
    final poster = (raw['PosterPath'] as String?)?.trim() ?? '';
    final overview = (raw['Overview'] as String?)?.trim() ?? '';
    final year = raw['ProductionYear'];
    return ListTitle(
      title: (raw['Name'] as String?)?.trim().isNotEmpty == true
          ? (raw['Name'] as String).trim()
          : item.name,
      mediaType: mediaType,
      tmdbId: tmdb != null && tmdb > 0 ? tmdb : null,
      imdbId: imdb,
      year: year is num ? year.toInt() : null,
      overview: overview.isEmpty ? null : overview,
      posterUrl: poster.isEmpty
          ? null
          : (poster.startsWith('/')
                ? 'https://image.tmdb.org/t/p/w342$poster'
                : poster),
    );
  }
}

/// The card in [grouping] that is [t]: by TMDb id and kind, or, for a list
/// that only knows the IMDb id, by title (and year for a film).
UnifiedEntity? matchListTitle(UnifiedEntityGrouping grouping, ListTitle t) {
  final wantKind = t.isSeries ? 'tv' : 'movie';
  final id = t.tmdbId;
  if (id != null) {
    for (final e in grouping.entities) {
      if (e.requestMediaType != wantKind) continue;
      if (e.tmdbId == id || (e.server?.alsoTmdbIds.contains(id) ?? false)) {
        return e;
      }
    }
    return null;
  }
  final wanted = UnifiedEntityGrouping.normalizeTitle(t.title);
  if (wanted.isEmpty) return null;
  for (final e in grouping.entities) {
    final film = e.kind == UnifiedEntityKind.film;
    if (film == t.isSeries) continue;
    if (UnifiedEntityGrouping.normalizeTitle(e.title) != wanted) continue;
    if (film && t.year != null && e.year != null && e.year != t.year) continue;
    return e;
  }
  return null;
}

/// The card for [t] when the server's search has none (or cannot be asked):
/// what the list said, and a request the server decides when pressed. A
/// title with no TMDb id has nothing to ask for, and says so.
UnifiedEntity listTitleEntity(ListTitle t) {
  final kind = t.isSeries ? UnifiedEntityKind.series : UnifiedEntityKind.film;
  final key = t.tmdbId != null
      ? 'tmdb:${t.mediaType}:${t.tmdbId}'
      : 'list:${t.mediaType}:${t.imdbId ?? t.title}';
  return UnifiedEntity(
    key: key,
    kind: kind,
    title: t.title,
    year: t.year,
    rows: const [],
    airings: const [],
    server: UnifiedServerEntity(
      key: key,
      kind: kind,
      title: t.title,
      year: t.year,
      tmdbId: t.tmdbId,
      mediaType: t.mediaType,
      inLibrary: t.inLibrary,
      libraryItemId: t.libraryItemId,
      seriesId: t.isSeries ? t.libraryItemId : null,
      requestStatus: t.requestStatus,
      requestAgain: t.requestAgain,
      availableActions: t.availableActions ??
          [if (t.tmdbId != null) UnifiedActionToken.request],
    ),
  );
}

/// Asks the server's search for [t], for this profile: its airings, its
/// library copy and what this profile may do. Falls back to
/// [listTitleEntity] when the search has no such card or cannot answer.
Future<UnifiedEntity> resolveListTitle(
  UnifiedSearchRepository? repository,
  ListTitle t, {
  Duration timeout = const Duration(seconds: 6),
}) async {
  if (repository != null && t.title.trim().isNotEmpty) {
    try {
      final response = await repository.search(t.title).timeout(timeout);
      if (response != null) {
        final grouping =
            UnifiedEntityGrouping.forResponse(response, query: t.title);
        final found = matchListTitle(grouping, t);
        if (found != null) return found;
      }
    } catch (_) {
      // No answer is not a fact about the title: the list's own facts stand.
    }
  }
  return listTitleEntity(t);
}

/// The press on a Home external-list card (TMDb charts, IMDb, Letterboxd,
/// MDBList, any custom list): [openListTitle] for what the card carries. It
/// used to open Moonbase's Seerr page for the TMDb id, which is off at every
/// house, so every card said "Failed to load" (the owner, 2026-10-24).
Future<void> openExternalListCard(
  BuildContext context,
  AggregatedItem item, {
  UnifiedSearchRepository? repository,
}) async {
  final title = ListTitle.fromListItem(item);
  if (title == null) {
    // A card with no id to look up: the press still says something (Fable
    // review 2026-11-29, R-L9).
    showUnifiedMessageDialog(
      context: context,
      message: "Couldn't look that up right now. Try again in a moment.",
    );
    return;
  }
  await openListTitle(context, title, repository: repository);
}

bool _listTitleOpening = false;

/// The press on a list's title card (Home's external lists, Discover):
///
///  * in this house's library: its own item page;
///  * otherwise: the title card detail, with its airings, recording and
///    request options, as search shows it.
///
/// Never Moonbase's Seerr page, which is off at every house (it failed to
/// load for every title, 2026-10-24). Answers true when a request was sent.
Future<bool> openListTitle(
  BuildContext context,
  ListTitle t, {
  UnifiedSearchRepository? repository,
}) async {
  if (t.inLibrary && t.libraryItemId != null) {
    context.push(Destinations.item(t.libraryItemId!));
    return false;
  }
  // One press at a time: a second Select while the search answers would open
  // a second detail.
  if (_listTitleOpening) return false;
  _listTitleOpening = true;
  final repo = repository ??
      (GetIt.instance.isRegistered<MediaServerClient>()
          ? UnifiedSearchRepository(GetIt.instance<MediaServerClient>())
          : null);
  // The trailer is asked for beside the search, so it is usually known by
  // the time the detail opens and Watch trailer is there from its first
  // frame (2026-12-03).
  final listTmdbId = t.tmdbId;
  final earlyTrailer =
      repo != null && !t.inLibrary && listTmdbId != null && listTmdbId > 0
          ? TitleTrailerLookup.start(
              repo,
              mediaType: t.mediaType,
              tmdbId: listTmdbId,
            )
          : null;
  UnifiedEntity entity;
  try {
    entity = await resolveListTitle(repo, t);
  } catch (_) {
    earlyTrailer?.dispose();
    rethrow;
  } finally {
    _listTitleOpening = false;
  }
  if (!context.mounted) {
    earlyTrailer?.dispose();
    return false;
  }
  final itemId = TitleDetailRules.openItemId(entity);
  if (entity.isInLibrary && itemId != null) {
    earlyTrailer?.dispose();
    context.push(Destinations.item(itemId));
    return false;
  }
  if (repo == null) {
    showUnifiedMessageDialog(
      context: context,
      message: "Couldn't look that up right now. Try again in a moment.",
    );
    return false;
  }
  final cards = EntityCardController(repo);
  final served = entity.imageUrl;
  final base = GetIt.instance.isRegistered<MediaServerClient>()
      ? GetIt.instance<MediaServerClient>().baseUrl.trim()
      : '';
  final poster = served != null && served.startsWith('/') && base.isNotEmpty
      ? '${base.endsWith('/') ? base.substring(0, base.length - 1) : base}$served'
      : t.posterUrl;
  try {
    await showTitleDetail(
      context,
      entity: entity,
      cards: cards,
      repository: repo,
      synopsis: TitleDetailRules.synopsisOf(entity, fallback: t.overview),
      posterUrl: poster,
      trailer: earlyTrailer,
      onOptions: () async {
        await openRecordingOptions(context, title: entity.ruleQuery);
        cards.forget(entity.key);
      },
      onAiring: (airing) => unawaited(() async {
        final viewModel = UnifiedSearchViewModel(repo);
        try {
          await showUnifiedResultActions(
            context: context,
            viewModel: viewModel,
            result: airing,
          );
        } finally {
          viewModel.dispose();
        }
      }()),
    );
    // Asked for here: on now, and not because of a request made before.
    return cards.isOn(entity, UnifiedEntityAction.watchForIt) &&
        !(entity.requestStatus != null && !entity.requestAgain);
  } finally {
    // A press still settling ends harmlessly after this.
    cards.dispose();
    earlyTrailer?.dispose();
  }
}

// --- Watch trailer (the owner, 2026-12-03) -----------------------------------------

/// Asks the server for a title's trailer once and holds the answer: null
/// until it comes, and null for good when there is none (no button). An
/// answer that arrives after [dispose] is dropped.
class TitleTrailerLookup extends ValueNotifier<TitleTrailer?> {
  TitleTrailerLookup.start(
    UnifiedSearchRepository repository, {
    required String mediaType,
    required int tmdbId,
    Duration timeout = const Duration(seconds: 8),
  }) : super(null) {
    // Never in the way of the detail: an ask that cannot even start (a
    // stand-in repository without the method) is simply no trailer.
    final Future<TitleTrailer?> ask;
    try {
      ask = repository.titleTrailer(mediaType: mediaType, tmdbId: tmdbId);
    } catch (_) {
      return;
    }
    unawaited(
      ask
          .timeout(timeout, onTimeout: () => null)
          .then<void>((found) {
        if (!_disposed && found != null) value = found;
      }, onError: (Object _) {}),
    );
  }

  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

// TODO(l10n): the title card's trailer button, plain English like the rest
// of the card (the owner's words, 2026-12-03).
const String watchTrailerLabel = 'Watch trailer';

/// Plays [trailer] the way this device plays a YouTube trailer:
///
///  * Apple TV, iPhone, iPad ([youTubeTrailersOpenInYouTubeApp]): handed to
///    the YouTube app (`youtube://watch/<id>`, then the web address, which on
///    iPhone and iPad the browser takes when the app is not there) through
///    the system's public `UIApplication.open`, in every build. Never this
///    app's own player: App Review 5.2.3 and YouTube's terms. The detail
///    stays open behind it. tvOS asks "Open in YouTube?" first; a "no" to
///    that ([LeftScreenWatch]) goes back quietly, and only a link nothing
///    took says [trailerNeedsYouTubeApp].
///  * Anywhere else: the trailer screen ([open], which closes the detail),
///    as every other YouTube trailer opens there (YouTube's embedded player
///    on the Mac).
Future<void> watchTitleTrailer(
  BuildContext context,
  TitleTrailer trailer, {
  required void Function(String location) open,
}) async {
  final id = trailer.youTubeId;
  if (!(TitleTrailerRow.debugHandsOff ?? youTubeTrailersOpenInYouTubeApp)) {
    mtvProbe('MTV-TRAILER route=player from=title-card');
    open(Destinations.trailer(videoId: id));
    return;
  }
  mtvProbe('MTV-TRAILER route=youtube-app from=title-card asked');
  final watch = LeftScreenWatch()..start();
  bool opened;
  try {
    opened = await TitleTrailerRow.openInYouTubeApp(id);
  } finally {
    watch.stop();
  }
  mtvProbe('MTV-TRAILER youtube-app from=title-card opened=$opened '
      'leftScreen=${watch.left}');
  if (opened || watch.left || !context.mounted) return;
  showUnifiedMessageDialog(context: context, message: trailerNeedsYouTubeApp);
}

/// "Watch trailer", between the synopsis and the request. One press at a
/// time: a second Select while tvOS's "Open in YouTube?" is up asks nothing
/// more.
class TitleTrailerRow extends StatefulWidget {
  const TitleTrailerRow({super.key, required this.trailer, required this.open});

  static const Key rowKey = ValueKey<String>('title-detail-watch-trailer');

  /// How long the row takes no press after it appears.
  static Duration settle = const Duration(milliseconds: 500);

  final TitleTrailer trailer;

  /// Goes to a route after the detail has closed (the trailer screen).
  final void Function(String location) open;

  /// The hand-off ([openYouTubeTrailerElsewhere]), swappable for a test.
  @visibleForTesting
  static Future<bool> Function(String videoId) openInYouTubeApp =
      openYouTubeTrailerElsewhere;

  /// A test's answer to whether this device hands the trailer to another
  /// app; null reads [youTubeTrailersOpenInYouTubeApp].
  @visibleForTesting
  static bool? debugHandsOff;

  @override
  State<TitleTrailerRow> createState() => _TitleTrailerRowState();
}

class _TitleTrailerRowState extends State<TitleTrailerRow> {
  bool _busy = false;

  /// The row slides in above Request when the server answers, which on a
  /// phone moves Request down under the thumb: a tap in the row's first
  /// moment on screen was aimed at what was there before, and opens nothing.
  bool _settled = TitleTrailerRow.settle <= Duration.zero;
  Timer? _settling;

  @override
  void initState() {
    super.initState();
    if (!_settled) {
      _settling = Timer(TitleTrailerRow.settle, () => _settled = true);
    }
  }

  @override
  void dispose() {
    _settling?.cancel();
    super.dispose();
  }

  Future<void> _press() async {
    if (_busy || !_settled) return;
    _busy = true;
    try {
      await watchTitleTrailer(context, widget.trailer, open: widget.open);
    } finally {
      _busy = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      key: TitleTrailerRow.rowKey,
      padding: const EdgeInsets.only(bottom: AppSpacing.spaceSm),
      child: FocusableWrapper(
        onSelect: () => unawaited(_press()),
        autoScroll: true,
        disableScale: !searchExpandOnFocus(context),
        borderRadius: kUnifiedRowRadius,
        semanticLabel: watchTrailerLabel,
        child: searchResultSurface(
          context,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.spaceLg,
              vertical: AppSpacing.spaceMd,
            ),
            child: Row(
              children: [
                // Shape first, as the card's own action carries its glyph.
                Text(
                  '▶',
                  style: TextStyle(
                    color: AppColorScheme.onSurface,
                    fontSize: AppTypography.fontSizeMd,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: AppSpacing.spaceMd),
                Expanded(
                  child: Text(
                    watchTrailerLabel,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColorScheme.onSurface.withValues(alpha: 0.85),
                      fontSize: AppTypography.fontSizeMd,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
