/// What a remote Play and a DisplayMessage do on this TV (Moon TV HomeKit,
/// round 10; spec in the server scripts TODO.md, `"Hey Siri, Lions game" to any
/// HomePod`, items 2-5).
///
/// The sender is server-tv-command at the hub server, through Jellyfin. Measured on
/// real Jellyfin 12 (2026-10-31), the socket receives:
///  * `{"MessageType":"Play","Data":{"ItemIds":["<TvChannel id>"],
///    "PlayCommand":"PlayNow",...}}` to tune the game's channel;
///  * `{"MessageType":"GeneralCommand","Data":{"Name":"DisplayMessage",
///    "Arguments":{"Header":"Moon TV","Text":"No Riverside Red Wings game is on
///    now.","TimeoutMs":"8000"}}}` when there is no game (TimeoutMs arrives
///    as a STRING).
///
/// A channel (or a programme, by its channel) is tuned by the route Siri's
/// "play CALM" and the Top Shelf use, `Destinations.liveTvChannel`, opened
/// by `navigateWhenReady`: Home underneath, the channel loader on top, whose
/// live host runs the guide's own gates on its first tune (the profile's age
/// limit, the aerial's tuners and the yield question, the data budget). So a
/// switch flipped in Home ends full screen on the channel from any screen,
/// refused the way a press in the guide is refused when it would be. Nothing
/// here decides whether a channel may play.
///
/// While "Who's watching?" is coming or open, or a profile switch is still
/// settling, the Play waits ([RemotePlayHold]) and then tunes as whoever was
/// picked. PlayNext and PlayLast for a channel are ignored: a channel cannot
/// be queued. Everything that is not a channel or a programme is played the
/// way any Jellyfin remote Play is (the caller's own path).
library;

import 'dart:async';

import 'package:server_core/server_core.dart';

import '../../ui/navigation/destinations.dart';
import '../../ui/screens/livetv/channel_display_name.dart';
import '../viewmodels/live_tv_guide_view_model.dart' show currentProgramOnAt;

// TODO(l10n): the toast a remote tune shows. Outcomes only, never machinery
// (Rule 13): no server, session or command is named.
abstract final class RemotePlayWords {
  static String tuningTo(String programme, String channel) =>
      'Tuning to $programme on $channel';
  static String tuningToChannel(String channel) => 'Tuning to $channel';
}

/// How a remote Play was answered.
enum RemotePlayOutcome {
  /// A channel or a programme: handed to the guide's tune route.
  tuned,

  /// A channel or a programme asked to be queued (PlayNext, PlayLast).
  ignored,

  /// A channel or a programme that could not be read, or a programme with
  /// no channel. Nothing happens.
  unreadable,

  /// Not live TV: the caller plays it the ordinary way.
  notLive,
}

/// Holds remote tunes while "Who's watching?" is due, open, or switching
/// profiles. The picker begins a hold when it is armed and ends it when it is
/// done (lib/ui/screens/profiles/who_is_watching.dart). A counter, not a
/// flag: the launch picker and the top menu's can overlap.
abstract final class RemotePlayHold {
  static int _holds = 0;

  static bool get held => _holds > 0;

  static void begin() => _holds++;

  static void end() {
    if (_holds > 0) _holds--;
  }

  /// Tests only.
  static void reset() => _holds = 0;
}

/// The longest a Play is held for the household: the server's own wait for
/// the TV (TVCMD_PENDING_SECONDS, five minutes). Past it the request is
/// stale on the server too, so it is dropped here as well.
const Duration kRemotePlayHoldLimit = Duration(minutes: 5);

/// The longest a DisplayMessage stays up, whatever it asks for, and what it
/// gets when it names no time.
const Duration kRemoteNoticeLongest = Duration(seconds: 30);
const Duration kRemoteNoticeDefault = Duration(seconds: 8);

/// How long the "Tuning to" toast stays.
const Duration kRemoteTuneToastHold = Duration(seconds: 4);

class RemotePlayHandler {
  RemotePlayHandler({
    required this.fetchItem,
    required this.openRoute,
    required this.untilFree,
    required this.toast,
    required this.notice,
    void Function(String line)? log,
  }) : _log = log ?? ((_) {});

  /// The item's raw DTO (the server's /Items/{id}), or a throw.
  final Future<Map<String, dynamic>> Function(String itemId) fetchItem;

  /// Opens an in-app route the way a deep link is opened (navigateWhenReady).
  final void Function(String route) openRoute;

  /// Completes when nothing holds a tune back ([RemotePlayHold], a sign-in
  /// or profile switch still settling); false when it gave up.
  final Future<bool> Function() untilFree;

  /// A short line over whatever is on screen, for [hold].
  final void Function(String text, Duration hold) toast;

  /// A notice with a header, for [hold].
  final void Function(String? header, String text, Duration hold) notice;

  final void Function(String line) _log;

  /// The newest tune waiting. Two Plays held over one "Who's watching?" (a
  /// switch flipped twice, two teams' switches) end on the last one asked
  /// for, opened once, not on each in turn.
  int _generation = 0;

  /// Answers [message]; [RemotePlayOutcome.notLive] leaves it to the caller.
  Future<RemotePlayOutcome> play(PlayMessage message) async {
    if (message.itemIds.isEmpty) return RemotePlayOutcome.notLive;
    final index = message.startIndex.clamp(0, message.itemIds.length - 1);
    final itemId = message.itemIds[index];
    Map<String, dynamic> item;
    try {
      item = await fetchItem(itemId);
    } catch (e) {
      // Not known to be live TV, so the caller's ordinary path gets it (it
      // reads the item again and gives up the same way when it cannot).
      _log('MTV-REMOTE play: item unreadable (${e.runtimeType})');
      return RemotePlayOutcome.notLive;
    }
    final type = item['Type'] as String?;
    final isChannel = Destinations.isLiveTvChannelType(type);
    final isProgramme = Destinations.isLiveTvProgramType(type);
    if (!isChannel && !isProgramme) return RemotePlayOutcome.notLive;

    final command = message.playCommand.toLowerCase();
    if (command == 'playnext' ||
        command == 'playlast' ||
        command == 'enqueue') {
      _log('MTV-REMOTE play: $command for a channel ignored');
      return RemotePlayOutcome.ignored;
    }

    final String channelId;
    String? channelName;
    String? programme;
    if (isChannel) {
      channelId = itemId;
      channelName = item['Name'] as String?;
      // The server's "on now" only while it is: else just the channel.
      programme = currentProgramOnAt(item['CurrentProgram'], DateTime.now())?[
          'Name'] as String?;
    } else {
      final id = item['ChannelId']?.toString();
      if (id == null || id.isEmpty) {
        _log('MTV-REMOTE play: programme has no channel');
        return RemotePlayOutcome.unreadable;
      }
      channelId = id;
      channelName = item['ChannelName'] as String?;
      programme = item['Name'] as String?;
    }

    _log(
      'MTV-REMOTE play: tune ${isChannel ? 'channel' : 'programme'} '
      'held=${RemotePlayHold.held}',
    );
    final generation = ++_generation;
    if (!await untilFree()) {
      _log('MTV-REMOTE play: given up, the household was busy too long');
      return RemotePlayOutcome.unreadable;
    }
    if (generation != _generation) {
      _log('MTV-REMOTE play: a newer tune was asked for meanwhile');
      return RemotePlayOutcome.ignored;
    }
    final text = tuneToastText(channelName: channelName, programme: programme);
    if (text != null) toast(text, kRemoteTuneToastHold);
    _log('MTV-REMOTE play: route liveTvChannel');
    openRoute(Destinations.liveTvChannel(channelId));
    return RemotePlayOutcome.tuned;
  }

  /// Shows a DisplayMessage; false when it has nothing to show.
  bool displayMessage(GeneralCommandMessage message) {
    final text = message.arguments['Text']?.trim() ?? '';
    if (text.isEmpty) return false;
    final header = message.arguments['Header']?.trim();
    final hold = noticeHold(message.arguments['TimeoutMs']);
    _log('MTV-REMOTE notice for ${hold.inMilliseconds} ms');
    notice(header == null || header.isEmpty ? null : header, text, hold);
    return true;
  }

  /// "Tuning to David Ortiz: Legend of the Fall on FOX Sports", or just the
  /// channel when the guide has nothing on it now; null with no channel name.
  static String? tuneToastText({String? channelName, String? programme}) {
    final channel = displayChannelName(channelName ?? '');
    final now = programme?.trim() ?? '';
    if (channel.isEmpty) {
      return now.isEmpty ? null : RemotePlayWords.tuningToChannel(now);
    }
    return now.isEmpty
        ? RemotePlayWords.tuningToChannel(channel)
        : RemotePlayWords.tuningTo(now, channel);
  }

  /// TimeoutMs as sent (a string on Jellyfin 12, a number elsewhere), held
  /// to a sensible range: never under two seconds, never over
  /// [kRemoteNoticeLongest].
  static Duration noticeHold(String? timeoutMs) {
    final ms =
        int.tryParse(timeoutMs?.trim() ?? '') ??
        double.tryParse(timeoutMs?.trim() ?? '')?.round();
    if (ms == null || ms <= 0) return kRemoteNoticeDefault;
    final hold = Duration(milliseconds: ms);
    if (hold < const Duration(seconds: 2)) return const Duration(seconds: 2);
    if (hold > kRemoteNoticeLongest) return kRemoteNoticeLongest;
    return hold;
  }
}
