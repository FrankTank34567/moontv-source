/// Settings > Video > Player Buttons in the Apple TV's normal players.
///
/// the owner, 2026-11-21: "the chosen buttons show in the normal film/episode
/// players and the normal live TV player on the TV, not only the Simple
/// one, in the order and set the setting chooses." Until then only the
/// Simple live player (native) read it.
///
/// The normal players' drawer has its own order, the person's Playback
/// controls (the owner, 2026-10-17: the two lines). The two are joined this way:
/// the drawer keeps its slots, and Player Buttons decides which of ITS
/// buttons fill them and in what order. A Player Button switched off is not
/// drawn; the ones switched on take the drawer's Player Button slots in the
/// Player Buttons order. Controls that are not Player Buttons (the transport,
/// Live, Record, Guide, Keep, Delete, Up next and the rest) are untouched.
///
/// Every Player Button the TV offers is in the normal drawer: Subtitles,
/// Audio and Quality (the drawer's own), and since the second part of the
/// same decision Speed, Chapters, Cast and crew, Zoom, Info, Favorite and
/// Watch Together, each opening a menu or panel the app already has
/// (tv_player_buttons.dart).
library;

import '../../../../preference/user_preferences.dart';
import '../../playback/osd_buttons.dart'
    show OsdButton, osdButtonLayout, visibleOsdButtonIds;
import 'live_playback_overlay.dart' show LiveOverlayControl;
import 'playback_control_order.dart';

/// The drawer control each Player Button is, where the drawer has one.
const Map<OsdButton, LiveOverlayControl> kPlayerButtonControls = {
  OsdButton.syncPlay: LiveOverlayControl.syncPlay,
  OsdButton.favorite: LiveOverlayControl.favorite,
  OsdButton.speed: LiveOverlayControl.speed,
  OsdButton.chapters: LiveOverlayControl.chapters,
  OsdButton.subtitles: LiveOverlayControl.subtitles,
  OsdButton.audio: LiveOverlayControl.audio,
  OsdButton.castAndCrew: LiveOverlayControl.castAndCrew,
  OsdButton.quality: LiveOverlayControl.quality,
  OsdButton.zoom: LiveOverlayControl.zoom,
  OsdButton.info: LiveOverlayControl.info,
};

/// [order] with the Player Buttons order applied: the drawer's Player
/// Button slots, wherever the person put them, are filled first with the
/// ones switched on ([visibleIds], `visibleOsdButtonIds`, in that order),
/// then with the rest. Every control stays in the order exactly once; which
/// are drawn is [playerButtonShown]'s.
PlaybackControlOrder withPlayerButtons(
  PlaybackControlOrder order,
  List<String> visibleIds,
) {
  final managed = kPlayerButtonControls.values.toSet();
  final shown = <LiveOverlayControl>[
    for (final id in visibleIds)
      for (final e in kPlayerButtonControls.entries)
        if (e.key.id == id) e.value,
  ];
  final sequence = <LiveOverlayControl>[
    ...shown,
    for (final c in order.all)
      if (managed.contains(c) && !shown.contains(c)) c,
  ];
  var next = 0;
  List<LiveOverlayControl> fill(List<LiveOverlayControl> line) => [
    for (final c in line) managed.contains(c) ? sequence[next++] : c,
  ];
  final top = fill(order.top);
  final bottom = fill(order.bottom);
  return PlaybackControlOrder.of(top, bottom);
}

/// Whether the drawer draws [button]: switched on in Player Buttons.
bool playerButtonShown(OsdButton button, List<String> visibleIds) =>
    visibleIds.contains(button.id);

/// The Player Buttons switched on, in the order the drawer should fill its
/// slots with them: the person's Player Buttons order once they have set one
/// on this kind of device; until then the drawer's own standard order
/// (Subtitles first, the owner 2026-10-17), so a household that never opened
/// Player Buttons keeps the row it knows, with the new buttons after Quality.
List<String> playerButtonIdsForDrawer(UserPreferences prefs) {
  final visible = visibleOsdButtonIds(prefs);
  if (prefs.get(osdButtonLayout.orderPreference).trim().isNotEmpty) {
    return visible;
  }
  final rank = <String, int>{
    for (final e in kPlayerButtonControls.entries)
      e.key.id: PlaybackControlOrder.standard.all.indexOf(e.value),
  };
  return [
    for (final id in visible)
      if (rank.containsKey(id)) id,
  ]..sort((a, b) => rank[a]!.compareTo(rank[b]!));
}

/// The drawer's order as the TV draws it: the person's Playback controls
/// order with the Player Buttons order applied ([withPlayerButtons]). The
/// one settings screen that arranges the drawer (the owner, 2026-11-22: Live TV >
/// Control row, Playback controls and Player Buttons merged) lists exactly
/// this, so what it shows is what the drawer draws.
PlaybackControlOrder effectiveDrawerOrder(UserPreferences prefs) =>
    withPlayerButtons(
      PlaybackControlOrder.decode(prefs.get(UserPreferences.playbackControlOrder)),
      playerButtonIdsForDrawer(prefs),
    );

/// The Player Button ids in [order]'s order, every one of them, switched on
/// or off: what the merged screen writes as the Player Buttons order after a
/// move, so the two orders are one ([withPlayerButtons] then changes
/// nothing) and the Simple live player, which reads the Player Buttons
/// order, follows the drawer. The STORED ORDERS OF EVERYONE ELSE ARE NOT
/// TOUCHED: a person's first move on the merged screen writes both from what
/// the drawer drew, which is how an older pair of orders becomes one.
List<String> playerButtonIdsInOrder(PlaybackControlOrder order) => [
  for (final c in order.all)
    for (final e in kPlayerButtonControls.entries)
      if (e.value == c) e.key.id,
];
