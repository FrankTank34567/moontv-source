// TODO(l10n): house sync's words (the server scripts the design notes
// section 7). Outcomes only, never machinery (Rule 13): no server, session,
// group or protocol is named.
import 'house_sync.dart' show HouseSyncStatus;
import 'house_sync_controller.dart';
import 'house_sync_models.dart';

abstract final class HouseSyncWords {
  static const String button = 'Sync screens';
  static String inSync(int screens) => 'Synced ($screens)';

  static String _screens(int n) => n == 1 ? '1 screen' : '$n screens';

  /// The drawer's button, from the sync as it is now (the owner 2026-11-28: "maybe
  /// the button should change"): "Sync screens" out of one, "Syncing with 1
  /// screen" in one, "Waiting for 1 screen" while the screens asked in have
  /// not joined yet.
  static String buttonFor(HouseSyncStatus s) {
    if (!s.inSync) return button;
    if (s.others > 0) return 'Syncing with ${_screens(s.others)}';
    if (s.waiting > 0) return 'Waiting for ${_screens(s.waiting)}';
    return 'Syncing';
  }

  /// The player's small mark while in a sync (null: no mark), from the same
  /// live state as the button.
  static String? markFor(HouseSyncStatus s) {
    if (!s.inSync) return null;
    if (s.others > 0) return 'Synced with ${_screens(s.others)}';
    if (s.waiting > 0) return 'Waiting for ${_screens(s.waiting)}';
    return 'Synced';
  }

  /// The picker's confirm button for [ticked] screens: "Sync now" with none
  /// ticked (and dim), "Sync with 2 screens"; in a sync, "Add 1 screen".
  static String confirm(int ticked, {required bool adding}) {
    if (ticked <= 0) return adding ? addScreens : syncNow;
    return adding ? 'Add ${_screens(ticked)}' : 'Sync with ${_screens(ticked)}';
  }

  /// What VoiceOver says of a row's tick.
  static const String ticked = 'Selected';
  static const String notTicked = 'Not selected';

  /// Said under the list when two screens in it have one name (the house's
  /// Apple TVs are all "Apple TV" until one is renamed).
  static const String sameName =
      'Two screens have the same name. To tell them apart, rename one in '
      'Settings, Administration, Devices.';

  /// A screen last heard from a while ago ([HouseScreen.seenSecs]); null
  /// under a minute.
  static String? seenLine(int? secs) {
    if (secs == null || secs < 60) return null;
    final m = secs ~/ 60;
    return m == 1 ? 'seen 1 min ago' : 'seen $m min ago';
  }
  static const String title = 'Sync screens';
  static const String intro =
      'Pick the screens to watch this with. They switch to it now, and pause, '
      'rewind and skip with you.';
  static const String syncNow = 'Sync now';
  static const String cancel = 'Cancel';
  static const String addScreens = 'Add screens';
  static const String leave = 'Leave sync';
  static const String close = 'Close';
  static const String looking = 'Looking for screens…';
  static const String none = 'No other screens are on right now.';
  static const String unreachable = "Couldn't reach the other screens. Try again in a moment.";
  static const String kids = "A grown-up's profile starts a sync.";
  static const String leadsCalm = 'Leads CALM!';
  static const String thisScreen = 'This screen';
  static const String invitedLine = 'Joining…';
  static String inSyncWith(int n) =>
      n == 1 ? 'In sync with 1 other screen.' : 'In sync with $n other screens.';
  static String couldNotStart(String? why) =>
      why == null || why.isEmpty ? "The sync couldn't start." : why;

  static String why(HouseWhy? w) => switch (w) {
        null => '',
        HouseWhy.olderApp => 'Needs the newest Moon TV',
        HouseWhy.notForProfile => 'Not for this profile',
        HouseWhy.inAnotherSync => 'In another sync',
        HouseWhy.inThisSync => 'Already in this sync',
        HouseWhy.notOn => 'Not on now',
        HouseWhy.other => "Can't join",
      };

  /// What a row says the screen is playing: the item's name as the house
  /// gave it, except the house's CALM! buffer of a channel, which is the
  /// channel ("N.1 KAAA", through [channelFor] with the channel id's first
  /// eight characters) or "live TV" when it is not known here. Never the
  /// buffer's own name (2026-11-27: "watching
  /// server-live-buffer-ca79d630-1795798151").
  static String? playingLine(
    String? playing, {
    String? Function(String channelIdPrefix)? channelFor,
  }) {
    if (playing == null || playing.trim().isEmpty) return null;
    final prefix = liveBufferChannel(playing);
    if (prefix == null) return playing;
    return channelFor?.call(prefix) ?? liveTv;
  }

  static const String liveTv = 'live TV';

  /// The first eight characters of the channel id a CALM! buffer's name
  /// carries (`<service>-live-buffer-<id8>-<when>`), or null for any other
  /// name. The buffer service's own prefix is matched as any name, never
  /// spelled out: it names the site, and an App Store binary carries no
  /// site's name (tool/app_store/archive.sh fails one that does).
  static String? liveBufferChannel(String name) =>
      _bufferName.firstMatch(name.trim())?.group(1)?.toLowerCase();

  static final RegExp _bufferName = RegExp(
      r'^[a-z0-9]+(?:-[a-z0-9]+)*?-live-buffer-([0-9a-fA-F]{8})(?:-|$)');

  static String screenLine(
    HouseScreen s, {
    String? Function(String channelIdPrefix)? channelFor,
  }) {
    final playing = playingLine(s.playing, channelFor: channelFor);
    final seen = seenLine(s.seenSecs);
    final parts = <String>[
      if (s.user.isNotEmpty) s.user,
      if (playing != null) 'watching $playing',
      ?seen,
    ];
    return parts.join(' · ');
  }

  /// The quiet note for [n] (title, body).
  static (String, String) note(HouseNote n) => switch (n.kind) {
        HouseNoteKind.joined => (
            n.name == null || n.name!.isEmpty ? 'Synced' : 'Synced with ${n.name}',
            'Change channel or pick something else to leave.',
          ),
        HouseNoteKind.left => (
            n.reason == HouseLeave.lost ? 'Lost the sync' : 'Left the sync',
            n.reason == HouseLeave.refused
                ? "This screen can't show this."
                : 'The other screens carry on.',
          ),
        HouseNoteKind.otherLeft => (
            '${n.name ?? 'A screen'} ${n.reason == HouseLeave.lost ? 'lost' : 'left'} the sync',
            n.reason == HouseLeave.refused ? "It can't show this." : '',
          ),
        HouseNoteKind.ended => ('The sync ended', ''),
        HouseNoteKind.cantKeepUp => (
            'Running a little behind',
            'This screen is running a little behind the others.',
          ),
        HouseNoteKind.calmMuted => (
            'CALM! is on the TVs',
            'The commercials are muted here.',
          ),
      };
}
