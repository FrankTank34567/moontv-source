/// The channels the Sync sheet names a screen's live TV by (2026-11-27: the
/// sheet said "watching server-live-buffer-ca79d630-1795798151", the CALM!
/// buffer's own name, which is the house's machinery and never the
/// viewer's business; Rule 13).
///
/// The house reports what each screen plays by its item's name, and a
/// screen on live TV plays the house's buffer of the channel, named
/// `server-live-buffer-<the channel's id, first 8>-<when>`. The channel is
/// looked up here: the lineup a live host already holds ([note]), else the
/// server's channel list read once per server and profile ([ensure]).
library;

import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../house_sync/house_sync_words.dart';

abstract final class HouseChannelNames {
  /// The channels known, by their id without dashes, lower case.
  static final Map<String, GuideChannel> _byId = <String, GuideChannel>{};
  static String? _readFor;
  static Future<void>? _reading;

  /// At most this many channels are kept (a lineup is a few hundred).
  static const int maxChannels = 4000;

  static String _norm(String id) => id.replaceAll('-', '').toLowerCase();

  /// A lineup already in hand (the live host's own).
  static void note(Iterable<GuideChannel> channels) {
    for (final c in channels) {
      if (c.id.isEmpty) continue;
      if (_byId.length >= maxChannels && !_byId.containsKey(_norm(c.id))) {
        break;
      }
      _byId[_norm(c.id)] = c;
    }
  }

  /// "N.1 KAAA" for the channel whose id starts with [prefix], or null when
  /// none known does (or more than one).
  static String? labelFor(String prefix) {
    final p = prefix.toLowerCase();
    GuideChannel? found;
    for (final e in _byId.entries) {
      if (!e.key.startsWith(p)) continue;
      if (found != null) return null;
      found = e.value;
    }
    if (found == null) return null;
    final number = found.number?.trim() ?? '';
    final name = found.name.trim();
    if (number.isEmpty) return name.isEmpty ? null : name;
    return name.isEmpty ? number : '$number $name';
  }

  /// Whether any of [playing] names a buffer whose channel is not known yet.
  static bool wants(Iterable<String?> playing) => playing.any((p) {
        final prefix = p == null ? null : HouseSyncWords.liveBufferChannel(p);
        return prefix != null && labelFor(prefix) == null;
      });

  /// Reads the server's channel list once per server and profile.
  static Future<void> ensure() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<MediaServerClient>()) return Future<void>.value();
    final client = getIt<MediaServerClient>();
    final key = '${client.baseUrl}|${client.userId ?? ''}';
    if (_readFor == key) return _reading ?? Future<void>.value();
    _readFor = key;
    return _reading = () async {
      try {
        final response = await client.liveTvApi
            .getChannels(enableTotalRecordCount: false, userId: client.userId)
            .timeout(const Duration(seconds: 12));
        final items = (response['Items'] as List?) ?? const <Object?>[];
        note([
          for (final raw in items.whereType<Map>())
            GuideChannel.fromRawItem(raw.cast<String, dynamic>()),
        ]);
      } catch (_) {
        // Unread: the sheet says "live TV", and the next opening asks again.
        _readFor = null;
      } finally {
        _reading = null;
      }
    }();
  }

  /// For a test.
  static void debugReset() {
    _byId.clear();
    _readFor = null;
    _reading = null;
  }
}
