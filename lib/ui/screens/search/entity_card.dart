/// The show card and the film card: the same thing the team card already is.
///
/// A query that matches forty airings of one title answers with the title,
/// once, at the top: artwork if the library has any, the name, a quiet line of
/// facts, one sentence saying where it stands right now, and ONE action named
/// by its outcome. The airings stay, underneath, as the ordinary rows they
/// always were.
///
/// Drawn as a header plus a stack of ordinary focus stops rather than as one
/// composite widget, for the same reason [TeamTileHeader] is: the On TV list is
/// a single column and a card must not invent a second navigation model inside
/// itself. The header and the two status lines are decoration; the action row,
/// the options row and each airing are focus stops.
library;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../l10n/app_localizations.dart';
import '../../sound/app_sounds.dart';
import '../../widgets/bounded_network_image.dart';
import '../../widgets/focus/focusable_wrapper.dart';
import '../../widgets/offline_aware_image.dart';
import '../livetv/channel_display_name.dart';
import 'search_ground.dart';
import 'unified_result_row.dart';

/// Every sentence an entity card can say, in one place.
///
/// Read off the ARB (round 12, 2026-11-01): an instance over the viewer's
/// [AppLocalizations], made with [EntityCardStrings.of] on a screen, so a test
/// can still assert the wording without building a widget
/// (`EntityCardStrings(AppLocalizationsEn())`). The standing rule is "Watch
/// for" as a verb, and asking for something that is not on TV is "Request it"
/// / "Requested", the same words the program action list and the Recording
/// Manager use (2026-09-26). OnePass, Season Pass, WishList and TiVo
/// Suggestions are not words this app knows. Neither are IPTV, TVHeadend,
/// tuner, autorec, Seerr or central server.
final class EntityCardStrings {
  const EntityCardStrings(this._l);

  static EntityCardStrings of(BuildContext context) =>
      EntityCardStrings(AppLocalizations.of(context));

  final AppLocalizations _l;

  String get inLibrary => _l.watchForInYourLibrary;

  /// Only when the server did not say how far ahead the guide reaches. With
  /// a window it is [notOnTvThrough].
  String get notOnTv => _l.entityCardNotOnTv;
  String get pressToStop => _l.entityCardPressToStop;
  String get options => _l.entityCardOptions;

  /// Why the one control is dimmed on a profile that may not record.
  String get recordingNotAllowed => _l.entityCardRecordingNotAllowed;

  /// Why the one control is dimmed on a profile that may not ask for things.
  String get requestNotAllowed => _l.entityCardRequestNotAllowed;

  /// Why a request on [entity] cannot be pressed (2026-10-24). Only a title
  /// that could be asked for at all is refused "on this profile"; one with no
  /// TMDb identity has nothing to ask for, which is a different sentence.
  String requestRefusal(UnifiedEntity entity) =>
      entity.tmdbId == null ? nothingToAskFor : requestNotAllowed;

  /// The same words (the same key) as EntityCardController.nothingToAsk.
  String get nothingToAskFor => _l.entityCardNothingToAskFor;

  /// The second line after a Watch For press when every showing in the guide
  /// is a repeat and the household records new showings only.
  String get onlyRepeatsSoFar => _l.entityCardOnlyRepeatsSoFar;

  /// "Saturday, 11 October": how a date is said on a card.
  static String _spokenDate(DateTime local) =>
      DateFormat('EEEE, d MMMM').format(local);

  /// "Not on TV through Saturday, 11 October": nothing in the guide, and how
  /// far ahead the guide was looked through. Without a window, [notOnTv].
  String notOnTvThrough(DateTime? windowEndUtc) {
    if (windowEndUtc == null) return notOnTv;
    return _l.entityCardNotOnTvThrough(_spokenDate(windowEndUtc.toLocal()));
  }

  /// "Only repeats on through Saturday, 11 October": every showing the guide
  /// holds is one the household's new-showings-only setting turns down.
  String onlyRepeatsThrough(DateTime? windowEndUtc) {
    if (windowEndUtc == null) return _l.entityCardOnlyRepeatsForNow;
    return _l.entityCardOnlyRepeatsThrough(_spokenDate(windowEndUtc.toLocal()));
  }

  /// "Next: Tomorrow 6:55 PM", "Next: Tuesday 8:00 PM", and past a week
  /// "Next: Tuesday, 21 October 8:00 PM". Null without a time.
  String? nextLine(DateTime? startUtc, {DateTime? now}) {
    final start = startUtc?.toLocal();
    if (start == null) return null;
    final at = (now ?? DateTime.now()).toLocal();
    final today = DateTime(at.year, at.month, at.day);
    final day = DateTime(start.year, start.month, start.day);
    final time = DateFormat('h:mm a').format(start);
    final String when;
    if (day == today) {
      when = _l.entityCardToday;
    } else if (day == today.add(const Duration(days: 1))) {
      when = _l.entityCardTomorrow;
    } else if (day.isBefore(today.add(const Duration(days: 7)))) {
      when = DateFormat('EEEE').format(start);
    } else {
      when = _spokenDate(start);
    }
    return _l.entityCardNextLine(when, time);
  }

  /// "On now on 1234 Night Desk".
  String onNow(String channelLabel) => channelLabel.isEmpty
      ? _l.entityCardOnNow
      : _l.entityCardOnNowOn(channelLabel);

  /// "Today 8:00 PM", "Tomorrow 8:00 PM", "Next Tuesday 8:00 PM".
  ///
  /// Deliberately a different sentence from the row badge's "Tue 8:00 PM": the
  /// card is answering "where does this stand", so it says the day the way it
  /// would be said out loud.
  String? nextAiring(DateTime? startUtc) {
    final start = startUtc?.toLocal();
    if (start == null) return null;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(start.year, start.month, start.day);
    final time = DateFormat('h:mm a').format(start);
    if (day == today) return _l.entityCardTodayAt(time);
    if (day == today.add(const Duration(days: 1))) {
      return _l.entityCardTomorrowAt(time);
    }
    return _l.entityCardNextDayAt(DateFormat('EEEE').format(start), time);
  }

  /// The label on the one control. Never a mechanism, always the outcome.
  /// [series]: a show the household has is opened, not played (2026-10-24).
  /// [again]: its earlier request failed or was removed ("Request it
  /// again", the Discover card's words).
  String primaryLabel(
    UnifiedEntityAction action, {
    required bool on,
    bool series = false,
    bool again = false,
  }) {
    switch (action) {
      case UnifiedEntityAction.watchForNewEpisodes:
        return on
            ? _l.entityCardWatchingForNewEpisodes
            : _l.entityCardWatchForNewEpisodes;
      case UnifiedEntityAction.play:
        return series ? _l.entityCardOpen : _l.play;
      case UnifiedEntityAction.recordIt:
        return on ? _l.entityCardRecordingIt : _l.entityCardRecordIt;
      case UnifiedEntityAction.watchForIt:
        if (on) return _l.seerrRequestedStatus;
        return again ? _l.entityCardRequestItAgain : _l.entityCardRequestIt;
      case UnifiedEntityAction.watchForShowings:
        return on ? _l.entityCardWatchingForIt : _l.watchForItAction;
    }
  }

  /// What is now true, in two short lines, after one press. Empty before the
  /// press and after the undo has been acknowledged.
  List<String> afterPress(
    UnifiedEntityAction action,
    String title, {
    required bool on,
    required bool stoppedJustNow,
    bool allAiringsRepeat = false,
  }) {
    if (stoppedJustNow) {
      switch (action) {
        case UnifiedEntityAction.watchForNewEpisodes:
        case UnifiedEntityAction.watchForShowings:
          return [_l.entityCardStoppedWatchingFor(title)];
        case UnifiedEntityAction.recordIt:
          return [_l.entityCardWontBeRecorded(title)];
        case UnifiedEntityAction.watchForIt:
          return [_l.entityCardCanceledRequest(title)];
        case UnifiedEntityAction.play:
          return const [];
      }
    }
    if (!on) return const [];
    switch (action) {
      case UnifiedEntityAction.watchForNewEpisodes:
        return [
          _l.entityCardWatchingForNewEpisodesOf(title),
          // Deliberately weaker than the design's own "New episodes only, from
          // now on." Nothing this client can send today distinguishes a new
          // episode from a repeat -- `recordSeries` has no parameter for it --
          // so that sentence would be a promise the recorder cannot keep, and
          // the 1234 loop channel is exactly where it would be broken. This
          // line is true under any recorder behaviour.
          //
          // WHEN YOU WIRE THE REPEATS PARAMETER: change this back to
          // "New episodes only, from now on." (a new key) in the same pass
          // that makes it true, and enable the two dimmed rows in
          // entity_options.dart.
          //
          // Except when the server has said every showing in the guide is a
          // repeat the household's setting turns down (2026-10-04): then "it
          // will record" is the untrue sentence, and this one says why
          // nothing is set yet.
          allAiringsRepeat ? onlyRepeatsSoFar : _l.entityCardWillRecordWhenOn,
        ];
      case UnifiedEntityAction.watchForShowings:
        return [
          _l.entityCardWatchingForTitle(title),
          _l.entityCardWillRecordWheneverOn,
        ];
      case UnifiedEntityAction.recordIt:
        return [_l.entityCardRecordingTitle(title), _l.entityCardJustThisOnce];
      case UnifiedEntityAction.watchForIt:
        return [
          _l.entityCardRequestedNotHereYet,
          _l.entityCardInRecordingManager,
        ];
      case UnifiedEntityAction.play:
        return const [];
    }
  }

  /// "1999 · 1234 Night Desk · TV-14", with whatever is missing simply
  /// absent. Never a row of empty labels.
  static String facts(UnifiedEntity entity) {
    final airing = entity.airings.isEmpty ? null : entity.airings.first;
    final server = entity.server;
    var channel = airing == null
        ? ''
        : displayChannelLabel(
            name: airing.channelName ?? '',
            number: airing.channelNumber,
          );
    if (channel.isEmpty && server != null) {
      // No airing row came with the card (all on hidden channels, say), but
      // the server named where it is on.
      channel = server.onNow
          ? displayChannelLabel(
              name: server.onNowChannelName ?? '',
              number: server.onNowChannelNumber,
            )
          : (server.nextAiringUtc != null
                ? displayChannelLabel(
                    name: server.nextAiringChannelName ?? '',
                    number: server.nextAiringChannelNumber,
                  )
                : '');
    }
    return [
      if (entity.year != null) '${entity.year}',
      if (channel.isNotEmpty) channel,
      ?entity.officialRating,
    ].join(' · ');
  }

  /// Where this stands right now, in one sentence.
  String status(UnifiedEntity entity, DateTime nowUtc) {
    if (entity.server != null) return _serverStatus(entity, nowUtc);
    final live = entity.airingNow(nowUtc);
    if (live != null) {
      return onNow(
        displayChannelLabel(
          name: live.channelName ?? '',
          number: live.channelNumber,
        ),
      );
    }
    if (entity.isInLibrary) return inLibrary;
    final next = nextAiring(entity.nextAiring(nowUtc)?.startUtc);
    if (next != null) return next;
    return notOnTv;
  }

  /// The same sentence for a card the server built, which knows more: how far
  /// ahead the guide reaches, and whether everything on is a repeat.
  ///
  /// On now, then the next showing (or "only repeats" when that is all there
  /// is), then the household's own copy, then "not on TV through" the end of
  /// the guide. The airings under the card are read first because they are
  /// what this household can actually see (hidden channels are gone from
  /// them); the server's own on-now and next facts stand in when no airing
  /// row came with the card.
  String _serverStatus(UnifiedEntity entity, DateTime nowUtc) {
    final server = entity.server!;
    final live = entity.airingNow(nowUtc);
    if (live != null) {
      return onNow(
        displayChannelLabel(
          name: live.channelName ?? '',
          number: live.channelNumber,
        ),
      );
    }
    if (entity.airings.isEmpty && server.onNow) {
      return onNow(
        displayChannelLabel(
          name: server.onNowChannelName ?? '',
          number: server.onNowChannelNumber,
        ),
      );
    }
    final nextStart =
        entity.nextAiring(nowUtc)?.startUtc ??
        (entity.airings.isEmpty ? server.nextAiringUtc : null);
    if (nextStart != null && entity.allAiringsRepeat) {
      return onlyRepeatsThrough(entity.guideWindowEndUtc);
    }
    final next = nextLine(nextStart, now: nowUtc);
    if (next != null) return next;
    if (entity.isInLibrary) return inLibrary;
    return notOnTvThrough(entity.guideWindowEndUtc);
  }

  /// "and 34 more times." A count, never a control: the one action above it
  /// already covers every one of them.
  String moreAirings(int count) => _l.entityCardMoreAirings(count);
}

/// Artwork, title, facts, status. Not focusable.
class EntityCardHeader extends StatelessWidget {
  final UnifiedEntity entity;

  /// The item's own poster from the library, or null. There is no placeholder:
  /// a box of letters where a poster should be is worse than nothing at four
  /// metres, and unlike a team there is no monogram design to fall back on.
  final String? posterUrl;

  /// Headers the poster is fetched with. Set for the server's own picture
  /// (`SearchEntity.ImageUrl`), which is behind the server's ordinary sign-in
  /// exactly like a team mark and is fetched the same way; null for a library
  /// poster URL that already carries what it needs.
  final Map<String, String>? posterHeaders;

  /// Injectable so a test can pin the sentence instead of racing the clock.
  final DateTime? now;

  const EntityCardHeader({
    super.key,
    required this.entity,
    this.posterUrl,
    this.posterHeaders,
    this.now,
  });

  /// 2:3, the shape a poster really is. Not text, so it is a real bound; the
  /// block beside it sizes to its own type instead.
  static const double _posterWidth = 96;
  static const double _posterHeight = 144;

  @override
  Widget build(BuildContext context) {
    final nowUtc = (now ?? DateTime.now()).toUtc();
    final facts = EntityCardStrings.facts(entity);
    final url = posterUrl;

    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppSpacing.spaceLg,
        top: AppSpacing.spaceXs,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (url != null) ...[
            ClipRRect(
              borderRadius: AppRadius.circular(kSearchRowRadius),
              child: SizedBox(
                width: _posterWidth,
                height: _posterHeight,
                child: posterHeaders != null
                    ? OfflineAwareImage(
                        imageUrl: url,
                        httpHeaders: posterHeaders,
                        width: _posterWidth,
                        height: _posterHeight,
                        fit: BoxFit.cover,
                        memCacheWidth: BoundedNetworkImage.cacheWidthFor(
                          _posterWidth,
                          MediaQuery.devicePixelRatioOf(context),
                        ),
                        // Nothing, never a broken-image box (design §2).
                        errorWidget: (_, _, _) => const SizedBox.shrink(),
                      )
                    : BoundedNetworkImage(
                        imageUrl: url,
                        fit: BoxFit.cover,
                        // Nothing, never a broken-image box (design §2).
                        errorBuilder: (_, _, _) => const SizedBox.shrink(),
                      ),
              ),
            ),
            const SizedBox(width: AppSpacing.spaceLg),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  entity.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    // The card title. One step above the band heading at
                    // fontSizeXl and two above a row title at fontSizeLg, so
                    // the ranking of card over heading over row is the type
                    // scale's own rather than three loose numbers.
                    color: AppColorScheme.onSurface,
                    fontSize: AppTypography.fontSize2xl,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (facts.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.space2xs),
                  Text(
                    facts,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColorScheme.onSurface.withValues(alpha: 0.6),
                      fontSize: AppTypography.fontSizeMd,
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.spaceSm),
                Text(
                  EntityCardStrings.of(context).status(entity, nowUtc),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColorScheme.onSurface.withValues(alpha: 0.85),
                    fontSize: AppTypography.fontSizeLg,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The card's one action, and what it made true.
///
/// One press performs it. There is no question first: an additive action that
/// asks "are you sure?" has made the viewer do the work twice for nothing. The
/// same control pressed again stops it. Deleting a recording is a different
/// thing entirely and still asks, elsewhere.
class EntityPrimaryActionRow extends StatelessWidget {
  final UnifiedEntity entity;
  final UnifiedEntityAction action;

  /// True once this household is watching for / recording / has asked for it.
  final bool on;

  /// True for the one draw after the same control turned it off again.
  final bool stoppedJustNow;

  /// True while the write is in flight, and through the settling window after
  /// it lands, so a remote double-press cannot ask twice.
  final bool busy;

  /// Null disables the control. [disabledReason] then says why, in one line,
  /// rather than leaving a dead row on the screen.
  final VoidCallback? onSelect;
  final String? disabledReason;

  final VoidCallback? onLongPress;
  final FocusNode? focusNode;
  final KeyEventResult Function(FocusNode, KeyEvent)? onKeyEvent;

  const EntityPrimaryActionRow({
    super.key,
    required this.entity,
    required this.action,
    required this.on,
    required this.busy,
    this.stoppedJustNow = false,
    this.onSelect,
    this.disabledReason,
    this.onLongPress,
    this.focusNode,
    this.onKeyEvent,
  });

  @override
  Widget build(BuildContext context) {
    final label = EntityCardStrings.of(context).primaryLabel(
      action,
      on: on,
      series: entity.kind != UnifiedEntityKind.film,
      again: entity.requestAgain,
    );
    final enabled = onSelect != null && !busy;
    final lines = EntityCardStrings.of(context).afterPress(
      action,
      entity.title,
      on: on,
      stoppedJustNow: stoppedJustNow,
      allAiringsRepeat: entity.allAiringsRepeat,
    );
    final hint = enabled && on && action != UnifiedEntityAction.play
        ? EntityCardStrings.of(context).pressToStop
        : (onSelect == null ? disabledReason : null);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.spaceSm),
      child: FocusableWrapper(
        focusNode: focusNode,
        onKeyEvent: onKeyEvent,
        // The card's one control acts (record, watch for, request, play), so
        // a press makes the rising tone (lib/ui/sound/app_sounds.dart).
        onSelect: enabled
            ? () {
                AppSounds.chose();
                onSelect!();
              }
            : null,
        onLongPress: onLongPress,
        enableLongPress: onLongPress != null,
        autoScroll: true,
        disableScale: !searchExpandOnFocus(context),
        borderRadius: kUnifiedRowRadius,
        semanticLabel: [label, ?hint, ...lines].join('. '),
        child: Opacity(
          opacity: onSelect == null ? 0.55 : 1,
          child: searchResultSurface(
            context,
            selected: on,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.spaceLg,
                vertical: AppSpacing.spaceLg,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Shape first: the glyph carries the state, not the colour.
                  Text(
                    _glyph,
                    style: TextStyle(
                      color: AppColorScheme.onSurface,
                      fontSize: AppTypography.fontSizeLg,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.spaceMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          label,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColorScheme.onSurface,
                            fontSize: AppTypography.fontSizeLg,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (hint != null)
                          Text(
                            hint,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: AppColorScheme.onSurface.withValues(
                                alpha: 0.6,
                              ),
                              fontSize: AppTypography.fontSizeSm,
                            ),
                          ),
                        for (final line in lines) ...[
                          const SizedBox(height: AppSpacing.spaceXs),
                          Text(
                            line,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: AppColorScheme.onSurface.withValues(
                                alpha: 0.75,
                              ),
                              fontSize: AppTypography.fontSizeSm,
                              height: 1.3,
                            ),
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
    );
  }

  String get _glyph {
    if (action == UnifiedEntityAction.play) return '▶';
    return on ? '✓' : '+';
  }
}

/// The way one press deeper, as a sentence. Nobody is required to go here: the
/// defaults are new episodes only, keep the last 10, over the air first.
class EntityOptionsRow extends StatelessWidget {
  final VoidCallback onSelect;
  final FocusNode? focusNode;
  final KeyEventResult Function(FocusNode, KeyEvent)? onKeyEvent;

  const EntityOptionsRow({
    super.key,
    required this.onSelect,
    this.focusNode,
    this.onKeyEvent,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.spaceSm),
      child: FocusableWrapper(
        focusNode: focusNode,
        onKeyEvent: onKeyEvent,
        onSelect: onSelect,
        autoScroll: true,
        disableScale: !searchExpandOnFocus(context),
        borderRadius: kUnifiedRowRadius,
        semanticLabel: EntityCardStrings.of(context).options,
        child: searchResultSurface(
          context,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.spaceLg,
              vertical: AppSpacing.spaceMd,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    EntityCardStrings.of(context).options,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColorScheme.onSurface.withValues(alpha: 0.8),
                      fontSize: AppTypography.fontSizeMd,
                    ),
                  ),
                ),
                Text(
                  '›',
                  style: TextStyle(
                    color: AppColorScheme.onSurface.withValues(alpha: 0.6),
                    fontSize: AppTypography.fontSizeLg,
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

/// "and 34 more times." Decoration, not a focus stop.
class EntityMoreAirings extends StatelessWidget {
  final int count;

  const EntityMoreAirings({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppSpacing.spaceMd,
        left: AppSpacing.spaceXs,
      ),
      child: Text(
        EntityCardStrings.of(context).moreAirings(count),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: AppColorScheme.onSurface.withValues(alpha: 0.6),
          fontSize: AppTypography.fontSizeMd,
          height: 1.35,
        ),
      ),
    );
  }
}

/// A show or film in search's list, as the owner asked for it (2026-10-24: "the
/// search function should just show cards, clicking on the card should expand
/// it"): the poster and the title, one focus stop. Select opens the title
/// card detail (title_detail.dart), where the airings, the recording options
/// and the request are.
class EntityPlainCard extends StatelessWidget {
  final UnifiedEntity entity;
  final String? posterUrl;
  final Map<String, String>? posterHeaders;
  final VoidCallback onSelect;
  final FocusNode? focusNode;
  final KeyEventResult Function(FocusNode, KeyEvent)? onKeyEvent;

  const EntityPlainCard({
    super.key,
    required this.entity,
    required this.onSelect,
    this.posterUrl,
    this.posterHeaders,
    this.focusNode,
    this.onKeyEvent,
  });

  static const double _posterWidth = 64;
  static const double _posterHeight = 96;

  @override
  Widget build(BuildContext context) {
    final url = posterUrl;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.spaceSm),
      child: FocusableWrapper(
        focusNode: focusNode,
        onKeyEvent: onKeyEvent,
        onSelect: () {
          AppSounds.opened();
          onSelect();
        },
        autoScroll: true,
        disableScale: !searchExpandOnFocus(context),
        borderRadius: kUnifiedRowRadius,
        semanticLabel: entity.title,
        child: searchResultSurface(
          context,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.spaceSm),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: AppRadius.circular(kSearchRowRadius),
                  child: SizedBox(
                    width: _posterWidth,
                    height: _posterHeight,
                    // The frame is kept with no picture, so the titles keep
                    // one left edge.
                    child: url == null
                        ? const SizedBox.shrink()
                        : posterHeaders != null
                        ? OfflineAwareImage(
                            imageUrl: url,
                            httpHeaders: posterHeaders,
                            width: _posterWidth,
                            height: _posterHeight,
                            fit: BoxFit.cover,
                            errorWidget: (_, _, _) => const SizedBox.shrink(),
                          )
                        : BoundedNetworkImage(
                            imageUrl: url,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => const SizedBox.shrink(),
                          ),
                  ),
                ),
                const SizedBox(width: AppSpacing.spaceLg),
                Expanded(
                  child: Text(
                    entity.title,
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
    );
  }
}
