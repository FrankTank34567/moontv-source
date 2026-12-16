import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../auth/repositories/user_repository.dart';
import '../../../data/models/aggregated_item.dart';
import '../../../data/models/recording_rule_options.dart';
import '../../../data/models/want.dart';
import '../../../data/repositories/item_mutation_repository.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../../data/services/item_deletion.dart';
import '../../../data/services/want_service.dart';
import '../../../input/remote_play.dart';
import '../../../l10n/app_localizations.dart';
import '../../../playback/in_progress_recording.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/item_watch_state.dart';
import '../../navigation/destinations.dart';
import '../../screens/home/your_team_small_picture.dart';
import '../../screens/livetv/widgets/live_tv_confirm_dialog.dart';
import '../adaptive/adaptive_dialog.dart';
import '../change_artwork_dialog.dart';
import '../overlay_sheet.dart';
import '../status_banner_pill.dart';
import 'home_delete_sheet.dart';
import 'want_rows.dart';

/// One row of the press-and-hold menu.
class ItemContextAction {
  final IconData icon;
  final String label;
  final Future<void> Function() onSelect;

  /// Drawn in the warning colour and, for the one action that cannot be taken
  /// back, put behind a confirmation by its own [onSelect].
  final bool isDestructive;

  const ItemContextAction({
    required this.icon,
    required this.label,
    required this.onSelect,
    this.isDestructive = false,
  });
}

/// Item types the server exposes a `/Items/RemoteSearch/{type}` endpoint for.
/// Episodes and Seasons qualify because Identify redirects them to their
/// parent series. Anything else would just 404 with a raw error toast.
const _identifiableTypes = <String>{
  'Movie',
  'Series',
  'Season',
  'Episode',
  'BoxSet',
  'Person',
  'MusicAlbum',
  'MusicArtist',
  'Book',
  'Trailer',
  'MusicVideo',
};

bool canIdentifyItemType(String? type) => _identifiableTypes.contains(type);

/// Types that can be played, marked, favourited and deleted, so they get the
/// full list. `Recording` and `Video` are here because a finished recording
/// comes back as one or the other depending on how the server filed it.
const _playableTypes = <String>{
  'Movie',
  'Episode',
  'Series',
  'Season',
  'Audio',
  'MusicAlbum',
  'BoxSet',
  'Recording',
  'Video',
};

/// The kinds of thing that are not played but whose picture an administrator
/// can change from the press-and-hold menu (see [contextActionsFor]).
const _artworkTypes = <String>{
  'Folder',
  'CollectionFolder',
  'UserView',
  'Genre',
  'MusicGenre',
  'Studio',
  'Network',
};

bool _canChangeArtwork(String? type, ServerType serverType, bool isAdmin) =>
    _artworkTypes.contains(type) && serverType == ServerType.jellyfin && isAdmin;

/// Whether holding [item] opens a menu with anything in it, answered before
/// the hold, so a card only says "Hold for options" when there are options.
///
/// It follows [contextActionsFor]: everything playable leads with Play, so it
/// always has a menu; anything else has one row at most, Change artwork, and
/// only for an administrator on a server that supports it. A folder held by
/// anyone else has nothing to offer. The rows the menu asks the server about
/// while it opens (keeping a copy, wanting a better one) only ever join a
/// playable thing's menu, so they cannot turn an empty menu into a full one.
bool contextMenuHasEntries(AggregatedItem item) {
  if (_playableTypes.contains(item.type)) return true;
  if (!_artworkTypes.contains(item.type)) return false;
  final getIt = GetIt.instance;
  if (!getIt.isRegistered<MediaServerClient>() ||
      !getIt.isRegistered<UserRepository>()) {
    return false;
  }
  final isAdmin =
      getIt<UserRepository>().currentUser?.isAdministrator ?? false;
  return _canChangeArtwork(
      item.type, getIt<MediaServerClient>().serverType, isAdmin);
}

/// Whether the remote's Play button plays [item] from a card: the same kinds
/// of thing whose press-and-hold menu leads with Play, from this server.
bool canPlayFromCard(AggregatedItem item) =>
    item.serverId != 'seerr' &&
    !item.id.startsWith('tmdb:') &&
    _playableTypes.contains(item.type);

/// Plays the thing with [itemId] the way pressing Select and then Play does:
/// its page opens and plays at once (`ItemDetailScreen.autoPlay`), so a
/// part-watched film resumes where it stopped, a recording where this app
/// filed its place, and a show plays its next episode. The press-and-hold
/// menu's Play row and the remote's Play button both come here.
/// [seasonContext] is the season an episode was listed under, as its card's
/// Select carries it, so the play queue stays on the season on screen.
void playItemFromCard(
  BuildContext context,
  String itemId, {
  String? serverId,
  String? seasonContext,
}) {
  if (!context.mounted) return;
  context.push(
    Destinations.item(
      itemId,
      serverId: serverId,
      autoPlay: true,
      seasonContext: seasonContext,
    ),
  );
}

/// What the remote's Play button does on a card showing [item], or null when
/// it is not something that plays (a person, a folder, a genre, a request).
/// [before] runs first: a screen that has a preview running under the card
/// stops it, as its Select does.
VoidCallback? remotePlayFor(
  BuildContext context,
  AggregatedItem item, {
  VoidCallback? before,
}) {
  if (!canPlayFromCard(item)) return null;
  return () {
    before?.call();
    playItemFromCard(context, item.id, serverId: item.serverId);
  };
}

/// A card on an item's page (a similar title, a season, an extra, an album,
/// a request) as a play target: the remote's Play plays the card's own
/// [item] when it plays, and otherwise does nothing. It never falls through
/// to the page, whose own Play would start a different thing than the one the
/// viewer is looking at. Null [item] is a card that is not a library item.
Widget playTargetOnPage(
  BuildContext context,
  AggregatedItem? item,
  Widget card,
) => RemotePlayTarget(
  onPlay: (item == null ? null : remotePlayFor(context, item)) ?? _nothingToPlay,
  child: card,
);

void _nothingToPlay() {}

/// Builds the press-and-hold menu for one thing on screen.
///
/// **Six rows is the ceiling, and it is a design rule rather than a budget.**
/// the owner's household is three people in their seventies replacing a TiVo. A menu
/// that has to be read is a menu that gets abandoned, and the row somebody
/// wants is only findable at a glance while the whole list still fits in one.
/// `test/livetv/context_menu_test.dart` holds every type to it, so a future
/// row cannot be added without something being argued out first.
///
/// Things deliberately kept out, none of them lost:
///
///  * *Add to Collection* and *Add to Playlist*. Neither is something this
///    household does, and each cost a row on every card in the app. Both are
///    still on the item screen, which is one press away.
///  * *Refresh metadata*, *Identify* and *Change artwork* for a film or a
///    show. All three are maintenance, all three are admin-only, and all
///    three are already on the item screen's own more-options dialog. Change
///    artwork survives here only for the shelf-level things (a library, a
///    genre) that have no item screen to hold it.
///  * *Hide from Continue Watching* and *Hide from Next Up* as two rows. They
///    named the home screen's internal rows, which a viewer never sees named,
///    and they asked the viewer to know which of the two a card had come from.
///    One row, *Remove from Home Screen*, now does both jobs at once (see
///    [removeFromHomeRow] below). It was cut once on the argument that *Mark as
///    Watched* already takes a part-watched thing off the home screen, so the
///    two were "two ways to say one thing". They are not. Marking watched is
///    permanent and changes what the library records about the thing; the
///    remove row changes nothing about the thing, only whether the home screen
///    keeps offering it, and it undoes itself the next time the thing is
///    played (main.dart's playback listener). A viewer three episodes into a
///    show who does not want it on the home screen this week is not asking to
///    have those episodes marked as seen. the owner ruled the row back in, merged,
///    on 2026-09-18.
///  * *More information*. Pressing the card without holding it already opens
///    the item screen, which is the more-information screen. A row that
///    repeats the plain press teaches a viewer that the menu is where the
///    ordinary things live, which is the opposite of the point.
///  * *Record this showing*. There is nothing to record about a thing already
///    sitting in the library; it belongs to a programme in the guide, and the
///    guide's own action list has carried it all along
///    (`ProgramActionKind.recordThisShowing`). Offering it here would be a row
///    that cannot do anything, which is worse than no row.
///
/// What went in is what a TiVo remote could do without leaving the picture:
/// play it, start it over, mark it, favourite it, record the rest of it, stop
/// being offered it, and throw a recording away.
///
/// [isRecording] is passed by the Recordings screen. It is part of what
/// decides whether the delete row appears at all, and it changes its wording
/// from the general "Delete" to "Delete this recording", which is the
/// difference between a viewer being sure and a viewer guessing.
///
/// [offerDelete] is false where the card stands for more than one recording
/// (a show's card on the Recordings screen gathers all its episodes): Delete
/// there would throw away whichever one episode happens to back the card.
/// Delete is for one recording, an episode or a film, and nothing wider.
///
/// [onHomeScreenRow] is passed by the home screen for a card in one of the rows
/// the remove row can clear (the resume rows, the next-up row, and the merged
/// one). It is what lets a fresh, never-played episode carry *Remove from Home
/// Screen*: such an episode is on the home screen only because its show is
/// being followed, and nothing about the item itself says so.
///
/// [onHome] is passed by every Home card (the owner, 2026-11-13: "the context menus
/// on the home screen should also have a delete option, that offers all of
/// the delete options once clicked"). It puts one *Delete* row last, for an
/// adult profile that may delete ([homeDeleteOffered]), on films and shows as
/// well as recordings, and that row opens the second sheet listing every
/// delete that applies (`home_delete_sheet.dart`). It stands in for the
/// recording-only delete row below, and it never yields to the ceiling: the
/// other rows are trimmed to six as before and Delete comes after them.
List<ItemContextAction> contextActionsFor(
  BuildContext context,
  AggregatedItem item, {
  VoidCallback? onChanged,
  bool isRecording = false,
  KeepMark? keepMark,
  WantRows wants = const WantRows(),
  bool onHomeScreenRow = false,
  bool offerDelete = true,
  bool onHome = false,
}) {
  final l10n = AppLocalizations.of(context);
  final mutations = GetIt.instance<ItemMutationRepository>();
  final client = GetIt.instance<MediaServerClient>();
  final currentUser = GetIt.instance<UserRepository>().currentUser;
  final isAdminUser = currentUser?.isAdministrator ?? false;
  final actions = <ItemContextAction>[];

  // Held rather than appended blind, because these are the rows that yield when
  // the ceiling below is reached, in this order. See [_trimToCeiling].
  ItemContextAction? stopSuggestingRow;
  ItemContextAction? removeFromHomeRow;
  ItemContextAction? betterCopyRow;
  ItemContextAction? completeShowRow;
  ItemContextAction? keepRow;
  final type = item.type;
  final isMediaType = _playableTypes.contains(type);

  // TWO PICTURES: a followed team's game on now, while something is playing
  // under this Home: "Watch in the small picture" (your_team_small_picture.dart).
  final smallPicture = yourTeamSmallPictureRow(context, item);
  if (smallPicture != null) {
    actions.add(ItemContextAction(
      icon: Icons.picture_in_picture_alt_rounded,
      label: smallPicture.label,
      onSelect: smallPicture.onSelect,
    ));
  }

  // Whether the suggestions engine is reachable at all. A server without it
  // must not be offered a row that would silently do nothing, so this is a
  // gate and not a try/catch after the fact.
  final suggestions = UnifiedSearchRepository(client);
  final hasSuggestions = suggestions.isAvailable;

  if (isMediaType) {
    final watchState = watchStateOf(item);
    final hasProgress = item.playbackPositionTicks != null &&
        item.playbackPositionTicks! > 0 &&
        !item.isPlayed;

    // First so a remote lands on it with no extra presses. The item screen
    // does the playing, which keeps the next-episode lookup for a show and the
    // external-player preference working the way the Play button does.
    actions.add(ItemContextAction(
      icon: Icons.play_arrow,
      label: watchState.hasProgress ? l10n.resume : l10n.play,
      onSelect: () async =>
          playItemFromCard(context, item.id, serverId: item.serverId),
    ));

    // Only when there is something to start over from. Offering it on a thing
    // that has never been played is offering the same row twice.
    if (hasProgress) {
      actions.add(ItemContextAction(
        icon: Icons.replay,
        label: l10n.contextMenuStartFromBeginning,
        onSelect: () async {
          // Clearing the stored position is what makes the next play start at
          // zero; the item screen then plays it the ordinary way. Through the
          // one shared helper, so this row, the overview's Start over and the
          // drawer's Start over cannot drift apart again
          // (ItemMutationRepository.startOver, and the owner's ruling quoted
          // there). A failure here is not worth stopping the play over: the
          // worst case is a resume point that survives one more viewing.
          try {
            await mutations.startOver(item.id);
          } catch (_) {}
          if (!context.mounted) return;
          context.push(
            Destinations.item(item.id, serverId: item.serverId, autoPlay: true),
          );
          onChanged?.call();
        },
      ));
    }

    actions.add(ItemContextAction(
      icon: item.isPlayed
          ? Icons.visibility_off_outlined
          : Icons.visibility_outlined,
      label: item.isPlayed
          ? l10n.contextMenuMarkUnwatched
          : l10n.contextMenuMarkWatched,
      onSelect: () async {
        await mutations.setPlayed(item.id, isPlayed: !item.isPlayed);
        onChanged?.call();
      },
    ));

    if (type == 'Episode' && (item.seriesId?.isNotEmpty ?? false)) {
      actions.add(ItemContextAction(
        icon: Icons.tv_outlined,
        label: l10n.contextMenuGoToSeries,
        onSelect: () async {
          if (!context.mounted) return;
          context.push(
            Destinations.item(item.seriesId!, serverId: item.serverId),
          );
        },
      ));
    }

    // Not offered on an episode: a household favourites a show, not one
    // instalment of it, and the episode's own row would sit right beside "Go
    // to the series" doing something subtly different.
    if (type != 'Episode') {
      actions.add(ItemContextAction(
        icon: item.isFavorite ? Icons.favorite : Icons.favorite_border,
        label: item.isFavorite
            ? l10n.contextMenuRemoveFromFavorites
            : l10n.contextMenuAddToFavorites,
        onSelect: () async {
          await mutations.setFavorite(item.id, isFavorite: !item.isFavorite);
          onChanged?.call();
        },
      ));
    }

    // "Record every episode" only where there is a run of episodes to catch:
    // a show, or an episode of one. A film has one showing and the row would
    // be a lie.
    final recordTitle = (type == 'Episode' ? item.seriesName : item.name)
            ?.trim() ??
        '';
    final canRecordSeries = hasSuggestions &&
        !isRecording &&
        recordTitle.isNotEmpty &&
        (type == 'Series' || type == 'Season' || type == 'Episode');
    if (canRecordSeries) {
      actions.add(ItemContextAction(
        icon: Icons.fiber_manual_record,
        label: l10n.contextMenuRecordEveryEpisode,
        onSelect: () async {
          final response = await suggestions.recordSeries(
            query: recordTitle,
            titleOnly: true,
          );
          if (!context.mounted) return;
          // The server answers with its own sentence, including the honest
          // "nothing airing yet, still watching" case, which is a success and
          // not a failure. Shown verbatim rather than second-guessed.
          final message = response?.message;
          _notify(
            context,
            (message != null && message.isNotEmpty)
                ? message
                : (response == null
                    ? l10n.contextMenuRecordEveryEpisodeFailed
                    : l10n.contextMenuRecordEveryEpisodeDone(recordTitle)),
          );
          onChanged?.call();
        },
      ));
    }

    // ---- The two acquisition rows ----
    //
    // Directly after "record every episode" and before "stop suggesting this",
    // because all three are about what the house will have in future rather
    // than about the copy in front of the viewer, and that is where the
    // existing acquisition row already lives.
    //
    // ONLY [OfferWant] DRAWS ANYTHING. The other three answers each mean "do
    // not offer the row", for their own reason: [AlreadyPromised] because a
    // second rule would be a second thing competing for four tuners,
    // [NothingBetterReachable] because what is held is already as good as
    // either route can deliver, and [CannotTell] because offering a better copy
    // against an unmeasured one is how a good copy gets replaced by a worse
    // one. None of them draws a greyed control and none draws a line of text: a
    // dead stop in a list of pressable rows is worse than nothing on a remote.
    final fulfil = wants.fulfil;
    final betterOffer = wants.betterCopy;
    if (fulfil != null &&
        betterOffer is OfferWant &&
        // Asked again here as well as in the prefetch, so the rule about which
        // kinds of thing may carry this row can be held to without a server.
        wantsBetterCopyQuestion(type, item.seriesId)) {
      final want = betterOffer.want;
      betterCopyRow = ItemContextAction(
        icon: Icons.hd_outlined,
        label: l10n.contextMenuBetterCopy,
        onSelect: () async {
          final outcome = await fulfil(want);
          if (!context.mounted) return;
          _notifyWantOutcome(context, want, outcome);
          onChanged?.call();
        },
      );
      actions.add(betterCopyRow);
    }

    final showOffer = wants.completeShow;
    if (fulfil != null &&
        showOffer is OfferWant &&
        wantsCompleteShowQuestion(type)) {
      final want = showOffer.want;
      // THE ROW THAT IS NOT DRAWN, and the reason is measured rather than
      // preferred. A fillGaps want on the air becomes
      // `createAirRule(title, episodic: true)`, which is
      // `recordSeries(query: title, titleOnly: true, maxCount: 10)` -- the
      // identical call, with the identical arguments, that the "record every
      // episode" row above already makes. No picture floor is written for a
      // fillGaps want and the intent never reaches the server, so the two
      // rules would be the same rule under two different names. Two ways to
      // say one thing is the confusion the six-row rule exists to prevent.
      final wouldRepeatRecordEveryEpisode =
          want.route == WantRoute.theAir && want.intent == RuleIntent.fillGaps;
      if (!wouldRepeatRecordEveryEpisode) {
        final fillsGaps = want.intent == RuleIntent.fillGaps;
        completeShowRow = ItemContextAction(
          icon: fillsGaps ? Icons.playlist_add : Icons.hd_outlined,
          label: fillsGaps
              ? l10n.contextMenuCompleteShow
              : l10n.contextMenuBetterCopiesOfShow,
          onSelect: () async {
            final outcome = await fulfil(want);
            if (!context.mounted) return;
            _notifyWantOutcome(context, want, outcome);
            onChanged?.call();
          },
        );
        actions.add(completeShowRow);
      }
    }

    // ---- Remove from Home Screen ----
    //
    // OFFERED ONLY ON A THING THAT CAN BE ON THE HOME SCREEN: something part
    // watched, wherever it was met, or an episode being held in a home screen
    // row because its show is being followed. On anything else the row would
    // promise to take away something that was never there.
    //
    // One row, not two. The home screen keeps a part-watched thing in one row
    // and the next episode of a followed show in another, and a viewer neither
    // knows nor should have to know which of the two a card came from. So both
    // hides are written at once: the item by its own id, and the show by its
    // series id when it has one. The filters that read them
    // (UserPreferences.filterContinueWatching / filterNextUp) match either key,
    // so an episode hidden here takes its whole show off the home screen and a
    // film takes only itself.
    //
    // TEMPORARY AND SELF-REVERSING, which is why it is not *Mark as Watched*
    // said twice. Playing the thing again (main.dart's queue listener) or the
    // server recording a later play (the filters' own LastPlayedDate check)
    // puts it straight back. Nothing about the thing itself changes, so there
    // is no confirmation and nothing to undo.
    final canBeOnHomeScreen = hasProgress ||
        (onHomeScreenRow &&
            type == 'Episode' &&
            (item.seriesId?.isNotEmpty ?? false));
    if (canBeOnHomeScreen) {
      removeFromHomeRow = ItemContextAction(
        icon: Icons.home_outlined,
        label: l10n.contextMenuRemoveFromHomeScreen,
        onSelect: () async {
          final prefs = GetIt.instance<UserPreferences>();
          await prefs.hideFromContinueWatching(item.id);
          final seriesId = item.seriesId;
          if (seriesId != null && seriesId.isNotEmpty) {
            // The show's id goes into BOTH lists. The home rows show one card
            // per show (oneCardPerSeries), so the card held is the show, not
            // the episode: were only the episode hidden, the show's next
            // part-watched episode would take the same slot and the press
            // would look as if it had failed. filterContinueWatching already
            // matched the show's id; it just was never written here.
            await prefs.hideFromContinueWatching(seriesId);
            await prefs.hideFromNextUp(seriesId);
          }
          onChanged?.call();
        },
      );
      actions.add(removeFromHomeRow);
    }

    // The one the household needs at the moment they see the thing, rather
    // than by going hunting in a settings screen.
    final suggestTitle =
        (type == 'Episode' ? (item.seriesName ?? item.name) : item.name).trim();
    if (hasSuggestions &&
        suggestTitle.isNotEmpty &&
        (type == 'Movie' ||
            type == 'Series' ||
            type == 'Season' ||
            type == 'Episode' ||
            type == 'Recording' ||
            type == 'Video')) {
      stopSuggestingRow = ItemContextAction(
        icon: Icons.thumb_down_off_alt,
        label: l10n.contextMenuStopSuggesting,
        onSelect: () async {
          final ok = await suggestions.stopSuggestingShow(
            title: suggestTitle,
            seriesId: item.seriesId,
          );
          if (!context.mounted) return;
          _notify(
            context,
            ok
                ? l10n.contextMenuStopSuggestingDone(suggestTitle)
                : l10n.contextMenuStopSuggestingFailed,
          );
          onChanged?.call();
        },
      );
      actions.add(stopSuggestingRow);
    }

    // The keep mark. Second to last, directly above the delete row, because the
    // two are the same question asked in opposite directions: whether this
    // survives, and whether it goes now. Reading them together is what makes the
    // pair make sense.
    //
    // WORDING. Taken from the box this replaces rather than invented.
    // TIVO-DESIGN-PRINCIPLES.md section 2 records the original option and its two
    // values verbatim: "Keep until (space needed / I delete)". Both are stated as
    // outcomes in the viewer's own words, and the unprotected value says plainly
    // that room may be made, rather than leaving it to be inferred from the
    // absence of the other.
    //
    // NO CONFIRMATION, deliberately. Section 7 rule 4: "Every action gets gentle,
    // consistent feedback. Mistakes stay cheap to undo." Marking something to be
    // kept destroys nothing and the opposite row undoes it in one press, so a
    // dialog here would only be a step added to a task that did not need one,
    // which is on section 6's refuse-these list.
    //
    // OFFERED ONLY WHERE IT CAN WORK. A null mark means the question could not be
    // asked at all: no plugin, no answer, or an item the storage policy cannot
    // see. [KeepMark.isOffered] additionally requires that the server can write
    // where the item lives. A row that looked like it did something and did not
    // is the trap named in section 6 ("a control that looks like it records but
    // doesn't"), and it is worse than no row.
    final mark = keepMark;
    if (mark != null && mark.isOffered) {
      final wantKeep = !mark.kept;
      keepRow = ItemContextAction(
        icon: wantKeep ? Icons.lock_outline : Icons.lock_open,
        label: wantKeep
            ? l10n.contextMenuKeepUntilIDelete
            : l10n.contextMenuKeepUntilSpaceNeeded,
        onSelect: () async {
          final result = await UnifiedSearchRepository(client)
              .setKeepMark(itemId: item.id, keep: wantKeep);
          if (!context.mounted) return;
          _notify(
            context,
            result == null
                ? l10n.contextMenuKeepFailed
                : (result.kept
                    ? l10n.contextMenuKeptUntilDeleted(item.name)
                    : l10n.contextMenuKeptUntilSpaceNeeded(item.name)),
          );
          onChanged?.call();
        },
      );
      actions.add(keepRow);
    }

    // Last, and on its own: the only row here that cannot be taken back.
    //
    // Offered ONLY on a recording, never on something in the on-demand
    // library, and that restriction is the point rather than an oversight.
    // `canDelete` is the server's permission bit, and for the account this
    // house signs in with it is true of every film and every episode in the
    // library: honouring it alone would put "permanently erase this film from
    // the server" two presses from a card on the home screen, reachable by
    // somebody who held the button a moment too long. Deleting a recording is
    // the throw-it-away a TiVo had and the household expects; deleting a
    // library title is administration, it stays on the item screen behind an
    // admin dialog, and it is not something a remote should stumble into.
    //
    // Both conditions are required. The screen saying so ([isRecording]) is
    // the reliable signal; the type string covers a recording met somewhere
    // that did not say. The server's own permission still has the last word.
    //
    // NOT WHILE IT IS STILL RECORDING. Deleting a file the tuner is still
    // writing is not a throw-away, it is a fight with the recorder; the card
    // already carries the recording-now mark, so the row is simply not
    // offered.
    final isOnDiskRecording = isRecording || type == 'Recording';
    if (!onHome &&
        isOnDiskRecording &&
        offerDelete &&
        item.canDelete &&
        !InProgressRecording.isRecordingNow(item.rawData)) {
      actions.add(ItemContextAction(
        icon: Icons.delete_outline,
        isDestructive: true,
        label: isRecording
            ? l10n.contextMenuDeleteRecording
            : l10n.contextMenuDelete,
        onSelect: () async {
          if (!context.mounted) return;
          final confirmed = await confirmContextDelete(
            context,
            name: item.name,
            isRecording: isRecording,
          );
          if (confirmed != true) return;
          // One path for every delete (`item_deletion.dart`): a recording
          // that is also on the player has its stop reported first, a 404
          // is "already deleted", and the Top Shelf, home rows and the
          // screen's own re-read after a delete that worked are follow-ups
          // whose failures go to the log, never to the screen.
          final result = await deleteItemFromServer(
            itemId: item.id,
            delete: client.itemsApi.deleteItem,
            surface: 'MTV-CONTEXT',
            playing: playingItemSessionNow(),
            afterGone: onChanged,
          );
          if (!context.mounted) return;
          _notify(
            context,
            deleteOutcomeMessage(l10n, result.outcome, name: item.name),
          );
        },
      ));
    }

    // On a home screen row the remove row is the last to go, not the second
    // (see [_trimToCeiling] for both orders and why they differ).
    final trimmed = _trimToCeiling(
      actions,
      onHomeScreenRow
          ? <ItemContextAction?>[
              stopSuggestingRow,
              keepRow,
              betterCopyRow,
              completeShowRow,
              removeFromHomeRow,
            ]
          : <ItemContextAction?>[
              stopSuggestingRow,
              removeFromHomeRow,
              betterCopyRow,
              completeShowRow,
            ],
    );
    if (onHome && homeDeleteOffered(item)) {
      trimmed.add(ItemContextAction(
        icon: Icons.delete_outline,
        isDestructive: true,
        label: l10n.contextMenuDelete,
        onSelect: () async {
          if (!context.mounted) return;
          await showHomeDeleteSheet(
            context,
            item,
            onChanged: onChanged,
            isRecording: isRecording,
            keepMark: keepMark,
          );
        },
      ));
    }
    return trimmed;
  }

  // Everything that is not a playable thing: a library, a genre, a studio.
  // These have no item screen carrying a more-options dialog, so the one
  // maintenance action that applies to them stays reachable from here.
  final canChangeArtwork =
      _canChangeArtwork(type, client.serverType, isAdminUser);

  if (canChangeArtwork) {
    actions.add(ItemContextAction(
      icon: Icons.image_outlined,
      label: l10n.changeArtwork,
      onSelect: () async {
        if (!context.mounted) return;
        final changed = await ChangeArtworkDialog.show(context, item: item);
        if (changed == true) onChanged?.call();
      },
    ));
  }

  return actions;
}

/// The six-row ceiling, enforced here rather than left to arithmetic.
///
/// It used to hold because nobody had added a seventh row yet, which is not the
/// same as holding. The keep row is the seventh on the worst case the tests
/// already pump: a part-watched episode that is also a recording, which offers
/// resume, start again, mark watched, go to series, stop suggesting and delete.
///
/// So one row has to yield, and rather than deleting a control, the order in
/// which they yield is written down. *Stop suggesting this* is the one, for two
/// reasons. It is the only row in the menu that changes nothing about the thing
/// the viewer is pointing at, and it is the only one whose job is also done by a
/// whole screen built for it, the suggestions screen, which lists everything
/// learned and lets any of it be changed in place. Nothing is removed from the
/// app: on a crowded item its shortcut steps aside for a row about whether that
/// item still exists next month.
///
/// TIVO-DESIGN-PRINCIPLES.md section 6 refuses "removing a control people loved
/// instead of fixing what was wrong with it". This is not that. The control keeps
/// its home and loses a shortcut on the small number of items that have six other
/// things to offer.
///
/// [yieldOrder] is that argument written down, now that there is more than one
/// row in it. First to go, and why:
///
///  1. *Stop suggesting this*, unchanged and for the reasons above.
///  2. *Remove from Home Screen*. It is only ever offered on the items that are
///     crowded (part-watched ones), it is the other row here that changes
///     nothing about the thing itself, and on the crowded item the job it does
///     is already done twice over: *Mark as Watched* and *Delete this
///     recording* both take the thing off the home screen, and both are on the
///     same menu. It comes back on its own once the menu is less crowded, and
///     it comes back on the item screen's card, so nothing is lost.
///  3. *Look for a better copy*. On a crowded item -- which is a recording, part
///     watched, kept and deletable -- the household's immediate business is
///     watch it, keep it or throw it away. The same title's library card offers
///     the row again once the recording has been filed, so nothing is lost, only
///     deferred by one press.
///  4. The complete-show row, last, because it is the only one of the four that
///     is about the shelf as a whole rather than about the one thing in front of
///     the viewer, and it is the row least likely to be offered at all.
///
/// ON A HOME SCREEN ROW THE ORDER IS DIFFERENT, and the remove row goes last.
/// the owner, on the television, 2026-09-25: the first card of the merged row (a
/// part-watched Fixer Lane recorded off the air, so the keep mark is
/// offered for it) opened "a seemingly different menu than the rest of the
/// cards. There's no remove from this list." Eight rows wanted in and, by the
/// order above, *Remove from Home Screen* was the second to yield, on the one
/// screen where it is the row the card was held for. The argument in 2 does
/// not hold there: on the home screen nothing about the thing itself is in
/// question, only whether the home screen keeps offering it, and the two rows
/// said to do the same job (*Mark as Watched*, *Delete this recording*) are
/// exactly what the remove row exists NOT to be. So on a home screen row the
/// keep row yields ahead of it, then the two acquisition rows, and the remove
/// row only after all of them, which today means never. The keep row is not
/// lost: the same recording's card on the Recordings screen and the player's
/// own menu still offer it, and neither of those is where a household decides
/// what its home screen shows. Every card in the row now opens the same menu
/// with the same remove row, which is what a viewer expects of a row.
List<ItemContextAction> _trimToCeiling(
  List<ItemContextAction> actions,
  List<ItemContextAction?> yieldOrder,
) {
  const ceiling = 6;
  if (actions.length <= ceiling) return actions;

  for (final yielding in yieldOrder) {
    if (yielding == null) continue;
    if (!actions.remove(yielding)) continue;
    if (actions.length <= ceiling) return actions;
  }

  // Unreachable by construction today, and deliberately not a silent truncation
  // if a future row makes it reachable: the rows kept are the ones nearest the
  // top, which is the order a remote reaches them in.
  return actions.sublist(0, ceiling);
}

/// The one line a viewer is shown after a delete, the same from every door
/// (the player's status bar and the press-and-hold menu).
///
/// A thing that was already gone is said to be already deleted, not to have
/// failed: what the viewer asked for is true. Only a DELETE that did not go
/// through is a failure, and it says so in plain words, never with the
/// server's own error.
String deleteOutcomeMessage(
  AppLocalizations l10n,
  ItemDeleteOutcome outcome, {
  required String name,
}) {
  final named = name.trim().isNotEmpty;
  return switch (outcome) {
    ItemDeleteOutcome.deleted =>
      named ? l10n.contextMenuDeleted(name) : l10n.itemDeleted,
    ItemDeleteOutcome.alreadyGone => named
        ? l10n.contextMenuAlreadyDeleted(name)
        : l10n.contextMenuAlreadyDeletedNoName,
    ItemDeleteOutcome.failed => l10n.contextMenuDeleteFailed,
  };
}

/// Asks before deleting (it goes to Recently Deleted, recoverable until room is needed).
///
/// Its own function so the Recordings screen and the menu ask in exactly the
/// same words, and so a test can assert on the question rather than on the
/// deletion.
Future<bool?> confirmContextDelete(
  BuildContext context, {
  required String name,
  bool isRecording = false,
}) {
  final l10n = AppLocalizations.of(context);
  // Focus-restoring, so a viewer who keeps it lands back on the card they
  // were on rather than at the top of the screen, and so Back / the Menu
  // button close the question without deleting anything.
  //
  // THE SAME QUESTION BOX AS EVERY OTHER QUESTION. This was a flat
  // `AlertDialog.adaptive` on `surface`, with the Keep ring forced to the
  // accent and the Delete ring to red over the viewer's own focus colour,
  // while Cancel Recording and the other Live TV questions asked in glass
  // with lifted answers. It is now that box (`LiveTvConfirmDialog`): glass
  // shell, lift and light, the ring only when the viewer asked for one, in
  // their colour. Keep still comes first and holds focus, so a viewer who
  // opened this by accident gets out by pressing the button focus is already
  // on (UI consistency audit 2026-09-26, P1 item 5). The words are unchanged.
  return showLiveTvConfirmDialog(
    context,
    title: l10n.contextMenuDeleteConfirmTitle(name),
    message: isRecording
        ? l10n.contextMenuDeleteRecordingConfirmBody
        : l10n.contextMenuDeleteConfirmBody,
    keepLabel: l10n.contextMenuDeleteConfirmKeep,
    confirmLabel: l10n.contextMenuDeleteConfirmAction,
  );
}

/// One line of confirmation, in the app's one message pill
/// ([showMessagePill]), the same shell as every other short message.
///
/// Returns false when there was no messenger to show it on, which used to be a
/// silent no-op. The five callers that predate the want rows ignore the answer
/// and behave exactly as before; the want rows use it to fall back to a dialog,
/// because a press that reached a server and changed something there must never
/// be the press that appeared to do nothing.
bool _notify(BuildContext context, String message) =>
    showMessagePill(context, message);

/// What the viewer is told after asking for a copy or for the rest of a show.
///
/// THE APP'S OWN WORDS IN BOTH DIRECTIONS, and the server's sentence to the log
/// only. This is a deliberate difference from the "record every episode" row
/// above, which prints the server's sentence verbatim: a recorder's or a
/// request service's sentence can name a tuner, a path or a rule id, nothing
/// screens it on the way to the television, and standing rule 13 is not
/// negotiable. The four [WantFailure] values are four things a log reader wants
/// to tell apart and one thing a viewer can act on, so they collapse to one
/// sentence here and are printed separately.
///
/// [WantOutcome.keptExisting] gets the SAME success sentence rather than
/// silence: a second press on a card that did not visibly change has to say
/// something, or the viewer presses a third time.
void _notifyWantOutcome(
  BuildContext context,
  Want want,
  WantOutcome outcome,
) {
  final l10n = AppLocalizations.of(context);
  final serverMessage = outcome.serverMessage;
  if (serverMessage != null && serverMessage.isNotEmpty) {
    debugPrint('Want: the server said "$serverMessage".');
  }
  if (!outcome.landed) {
    debugPrint('Want: "${want.target.title}" did not land '
        '(${outcome.failure?.name ?? 'no reason given'}).');
    if (!_notify(context, l10n.contextMenuWantFailed)) {
      unawaited(_tellInADialog(context, l10n.contextMenuWantFailed));
    }
    return;
  }

  // A promise made for something coarser than what was pointed at has to say
  // so. want.dart: "Pointing at one episode and being given a rule for the
  // whole series is fine; being given it silently is not." No row in this file
  // can produce a widened want today, because the better-copy row is offered on
  // single files only; this branch is the guard that keeps the next row honest.
  final String message;
  if (want.widenedFrom != null) {
    message = l10n.contextMenuWantWholeShowPlaced(want.target.title);
  } else if (want.intent == RuleIntent.fillGaps) {
    message = l10n.contextMenuWantRestPlaced(want.target.title);
  } else {
    message = l10n.contextMenuWantBetterCopyPlaced(want.target.title);
  }
  if (!_notify(context, message)) {
    unawaited(_tellInADialog(context, message));
  }
}

/// The same sentence, in the focus-restoring dialog, for a screen with no
/// messenger under it. One button, and the ring lands back on the card.
Future<void> _tellInADialog(BuildContext context, String message) {
  final l10n = AppLocalizations.of(context);
  return showFocusRestoringDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog.adaptive(
      backgroundColor: AppColorScheme.surface,
      content: Text(
        message,
        style: TextStyle(
          color: AppColorScheme.onSurface.withValues(alpha: 0.85),
          height: 1.4,
        ),
      ),
      actions: [
        adaptiveDialogAction(
          autofocus: true,
          focusRingColor: AppColorScheme.accent,
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(l10n.ok),
        ),
      ],
    ),
  );
}
