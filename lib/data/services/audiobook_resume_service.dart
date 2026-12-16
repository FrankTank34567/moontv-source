import 'package:shared_preferences/shared_preferences.dart';

/// Stores an audiobook's last playback position locally, keyed per server+item.
///
/// Handoff spec: .spec/HANDOFF-SHARED-STATE-2026-09-25.md, section 3.
///
/// The server holds the shared place: the item's user data
/// PlaybackPositionTicks, moved by this app's progress reports every 5 s and
/// by its stop report, exactly as for a film, so a phone resumes the book
/// where the TV left it. Jellyfin measures an AudioBook's resume window in
/// minutes, not percent (UserDataManager.UpdatePlayState, MinAudiobookResume /
/// MaxAudiobookResume, 5 and 5 on the household server): the first and the
/// last five minutes of a book are not kept as a place on the server.
///
/// This local copy is the fallback for exactly those minutes and for a place
/// the server never heard (a report lost to the network). [chooseStartMs] is
/// the rule between the two. Each save also records when it was made, which
/// is what that rule compares.
class AudiobookResumeService {
  static String _key(String serverId, String itemId) =>
      'audiobook_resume_${serverId}_$itemId';

  static String _savedAtKey(String serverId, String itemId) =>
      'audiobook_resume_at_${serverId}_$itemId';

  Future<void> save(
    String serverId,
    String itemId,
    int positionMs, {
    DateTime? now,
  }) async {
    if (positionMs <= 0) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_key(serverId, itemId), positionMs);
    await prefs.setInt(
      _savedAtKey(serverId, itemId),
      (now ?? DateTime.now()).toUtc().millisecondsSinceEpoch,
    );
  }

  Future<int?> load(String serverId, String itemId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_key(serverId, itemId));
  }

  /// When [load]'s value was saved. Null for a place saved before this was
  /// recorded (before 2026-09-25).
  Future<DateTime?> loadSavedAt(String serverId, String itemId) async {
    final prefs = await SharedPreferences.getInstance();
    final ms = prefs.getInt(_savedAtKey(serverId, itemId));
    return ms == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);
  }

  /// Where a book should start, from the server's place and this device's.
  ///
  /// Last listener wins. Jellyfin sets the item's LastPlayedDate when a
  /// session starts (SessionManager.OnPlaybackStart), so:
  /// * a session started anywhere after this device last saved means another
  ///   device (or a later session) holds the newer place: the server's,
  ///   including 0 when it finished the book or is in its first minutes;
  /// * this device saved after the last session started, so it was the
  ///   last listener: its own place, which also covers the minutes Jellyfin
  ///   does not keep;
  /// * a place with no save time (kept before 2026-09-25) is used only when
  ///   the server has none, as before; the server is kept current by the
  ///   progress reports.
  static int chooseStartMs({
    required int? localMs,
    required DateTime? localSavedAt,
    required int serverPositionMs,
    required DateTime? serverLastPlayed,
  }) {
    if (localMs == null || localMs <= 0) return serverPositionMs;
    if (localSavedAt == null) {
      return serverPositionMs > 0 ? serverPositionMs : localMs;
    }
    if (serverLastPlayed != null && serverLastPlayed.isAfter(localSavedAt)) {
      return serverPositionMs;
    }
    return localMs;
  }

  /// The item's UserData.LastPlayedDate from its raw server data, if any.
  static DateTime? serverLastPlayedOf(Map<String, dynamic> rawItem) {
    final userData = rawItem['UserData'];
    if (userData is! Map) return null;
    final value = userData['LastPlayedDate'];
    return value is String ? DateTime.tryParse(value) : null;
  }

  /// Every locally-tracked resume position for [serverId], keyed by itemId.
  /// Used to build a "Continue listening" shelf; the car's server-side resume
  /// list omits books in their first or last minutes, which are kept here.
  Future<Map<String, int>> loadAll(String serverId) async {
    final prefs = await SharedPreferences.getInstance();
    final prefix = _key(serverId, '');
    final result = <String, int>{};
    for (final key in prefs.getKeys()) {
      if (!key.startsWith(prefix)) continue;
      final itemId = key.substring(prefix.length);
      if (itemId.isEmpty) continue;
      final ms = prefs.getInt(key);
      if (ms != null && ms > 0) result[itemId] = ms;
    }
    return result;
  }

  Future<void> clear(String serverId, String itemId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key(serverId, itemId));
    await prefs.remove(_savedAtKey(serverId, itemId));
  }
}
