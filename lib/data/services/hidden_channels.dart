import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import 'channel_source_tags.dart';

/// The channels this household has taken out of the lineup (Settings > Live
/// TV > Channels > Channel list), TiVo's "Channel list" checkmarks.
///
/// WHERE THE LIST LIVES, AND WHY THERE
///
/// the owner, 2026-09-26: an "Edit guide" that is household-wide, like a TiVo box,
/// and stored on the server. The list is a tag on each hidden channel,
/// [tag], written to the channel item itself. That makes it:
///
///  * **household-wide**: a channel's tags are the same for every account and
///    every device, the way a TiVo's channel list belongs to the box and not
///    to whoever holds the remote;
///  * **on the server, re-read at every launch**: the tags ride along in the
///    channel list the guide, the channel loader, search and this settings
///    screen already fetch (`Fields=Tags`), so there is no second store to
///    fall out of step and nothing to pull separately;
///  * **proven here**: `server-scripts/100-tag-local-channels.py` has written
///    `moontv:local` and `moontv:calm` the same way since 2026-09-20, measured
///    to survive a full "Refresh Channels" run, and that script keeps every
///    tag it does not own, so it leaves this one alone.
///
/// The Moonbase settings (synced_fields.dart) were considered first and are
/// the wrong home for this. They are per account, not per household (the
/// `global` profile is one account's settings across its devices), and the
/// plugin's profile schema is a fixed list of properties with no catch-all
/// (MoonfinSettingsProfile.cs at a235360 has no JsonExtensionData), so a new
/// key is dropped on arrival and would never leave the device.
///
/// WHO CAN CHANGE IT
///
/// Writing a channel's tags is an item metadata edit (`POST /Items/{id}`),
/// which the server allows administrators only. Everyone else sees the list
/// read only. On this server both accounts are administrators
/// (TODO-LOG, 2026-09-13), so every television can edit it.
///
/// WHAT HIDDEN MEANS
///
/// Gone from the guide, channel up and down, typing a number, the jump
/// panel, search, and the live rows on Home. NOT gone from recordings (a
/// recording is a recording, not a channel), and NOT a change to what gets
/// recorded: a Watch For rule that finds its show on a hidden channel keeps
/// recording it. Hiding is about what the household is offered to watch.
abstract final class HiddenChannels {
  /// The tag on a hidden channel. Namespaced `moontv:` like every tag this app
  /// reads, so it can never collide with one a person set by hand ("Kids").
  static const String tag = 'moontv:hidden';

  /// The ids of the hidden channels. Replaced whenever a whole lineup is
  /// read ([noteLineup]); changed in place by [setHidden].
  static final ValueNotifier<Set<String>> ids = ValueNotifier<Set<String>>(
    const <String>{},
  );

  /// When a whole lineup was last read, and from which server. A lineup read
  /// for another server always counts as stale.
  static DateTime? _readAt;
  static String? _readFrom;
  static Future<void>? _inFlight;

  /// How long a lineup read stays good enough for [ensureLoaded]. Every guide
  /// open reads the lineup anyway and refreshes this for free; this bound is
  /// only for places that never open the guide (Home, search).
  static const Duration freshFor = Duration(minutes: 10);

  static DateTime Function() clock = DateTime.now;

  /// Whether [channelId] is hidden, as far as this device last heard.
  static bool contains(String? channelId) =>
      channelId != null &&
      channelId.isNotEmpty &&
      ids.value.contains(channelId);

  /// Whether a raw channel item from the server carries [tag]. Read
  /// defensively, like the guide's own tag reader: anything that is not a
  /// list of strings is "not hidden", never an error.
  static bool isHiddenRaw(Map<String, dynamic> raw) {
    final tags = raw['Tags'];
    if (tags is! Iterable) return false;
    for (final t in tags) {
      if (t != null && t.toString().trim().toLowerCase() == tag) return true;
    }
    return false;
  }

  /// A whole lineup has just been read with `Fields=Tags`: it is the truth
  /// about which channels are hidden. Only a WHOLE lineup may be passed, or a
  /// hidden channel that happened not to be in it would be forgotten.
  static void noteLineup(
    Iterable<Map<String, dynamic>> rawChannels, {
    MediaServerClient? client,
  }) {
    final next = <String>{
      for (final raw in rawChannels)
        if (isHiddenRaw(raw)) raw['Id']?.toString() ?? '',
    }..remove('');
    _readAt = clock();
    _readFrom = _serverOf(client ?? _registeredClient());
    if (!setEquals(next, ids.value)) ids.value = Set.unmodifiable(next);
    // The same read says which channels are the aerial's and which the
    // house's, for a channel later reached without its tags.
    ChannelSourceTags.noteLineup(rawChannels);
  }

  /// Reads the lineup if nothing has been read for this server lately. Never
  /// throws: a server that cannot answer leaves the list as it was, and the
  /// worst that does is show a channel someone hid.
  static Future<void> ensureLoaded({MediaServerClient? client}) {
    final c = client ?? _registeredClient();
    if (c == null) return Future<void>.value();
    final server = _serverOf(c);
    final at = _readAt;
    if (at != null &&
        _readFrom == server &&
        clock().difference(at) < freshFor) {
      return Future<void>.value();
    }
    return _inFlight ??= () async {
      try {
        // Only the tags are read here, so a server that can leave out each
        // channel's current programme, images and user data is asked to:
        // 0.04 s instead of 0.72 s on the household's 812 channels, and a
        // quarter of the bytes to parse on the old box (2026-11-13).
        final api = c.liveTvApi;
        final response = api is ChannelTagsApi
            ? await (api as ChannelTagsApi).getChannelTags(userId: c.userId)
            : await api.getChannels(
                fields: 'Tags',
                enableTotalRecordCount: false,
                userId: c.userId,
              );
        final items = (response['Items'] as List?) ?? const [];
        noteLineup(items.whereType<Map<String, dynamic>>(), client: c);
      } catch (e) {
        debugPrint('MTV-HIDDEN lineup read failed: $e');
      } finally {
        _inFlight = null;
      }
    }();
  }

  /// Hides or shows [channelId] for the whole household.
  ///
  /// Read the whole item, change only its tags, write the whole item back:
  /// the server's item update takes a complete item and clears what it is not
  /// sent. This is exactly what 100-tag-local-channels.py does. The local list
  /// changes first so the switch answers at once, and is put back if the
  /// server refuses.
  static Future<void> setHidden(
    MediaServerClient client,
    String channelId,
    bool hidden,
  ) async {
    final before = ids.value;
    final next = Set<String>.of(before);
    if (hidden) {
      next.add(channelId);
    } else {
      next.remove(channelId);
    }
    ids.value = Set.unmodifiable(next);
    try {
      final item = Map<String, dynamic>.of(
        await client.itemsApi.getItem(channelId),
      );
      item['Tags'] = tagsWith(item['Tags'], hidden: hidden);
      await client.adminItemsApi.updateItem(channelId, item);
    } catch (_) {
      ids.value = before;
      rethrow;
    }
  }

  /// [raw]'s tags with [tag] added or taken off, every other tag kept as it
  /// was, in its order and its spelling.
  static List<String> tagsWith(Object? raw, {required bool hidden}) {
    final kept = <String>[
      if (raw is Iterable)
        for (final t in raw)
          if (t != null && t.toString().trim().toLowerCase() != tag)
            t.toString(),
    ];
    if (hidden) kept.add(tag);
    return kept;
  }

  /// [items] without the ones on a hidden channel, for rows of programmes.
  static List<T> withoutHidden<T>(
    Iterable<T> items,
    String? Function(T item) channelIdOf,
  ) {
    final hidden = ids.value;
    if (hidden.isEmpty) return items.toList();
    return [
      for (final item in items)
        if (!hidden.contains(channelIdOf(item))) item,
    ];
  }

  static MediaServerClient? _registeredClient() {
    try {
      return GetIt.instance.isRegistered<MediaServerClient>()
          ? GetIt.instance<MediaServerClient>()
          : null;
    } catch (_) {
      return null;
    }
  }

  static String? _serverOf(MediaServerClient? client) {
    if (client == null) return null;
    try {
      return '${client.baseUrl}|${client.userId}';
    } catch (_) {
      return null;
    }
  }

  @visibleForTesting
  static void debugReset() {
    ids.value = const <String>{};
    _readAt = null;
    _readFrom = null;
    _inFlight = null;
    clock = DateTime.now;
  }
}
