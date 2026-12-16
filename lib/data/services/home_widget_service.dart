import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart' show NetworkPlace;
import 'package:server_core/server_core.dart';

import '../../playback/adaptive_quality_service.dart';
import '../../ui/screens/home/start_watching_row.dart'
    show startWatchingChannelLabel, startWatchingEndTime, startWatchingStartTime;
import '../../util/platform_detection.dart';
import '../models/aggregated_item.dart';
import '../models/home_row.dart';
import '../viewmodels/recordings_view_model.dart' show TimerItem;
import 'app_tunnel_service.dart';
import 'log_service.dart';
import 'topshelf_feeds.dart';

/// The iPhone's Home Screen widgets (round 13; design in the fork's
/// .spec/IOS-IPADOS-PLAN-2026-09-25.md section 13): W1 "On now / Next
/// recording" and W2 "Put CALM! on the TV".
///
/// The widget extension is a separate process with no sign-in of its own. The
/// app hands it a small snapshot (`widget-state.json` in the App Group
/// container `group.com.moontv.app`) and the authorisation the app itself
/// sends, kept in a Keychain item the extension can read (never a password,
/// never a file). With them the extension may ask the household's server on
/// the home network for a fresher programme, and W2 may start CALM! on an
/// idle television. Nothing is written for a server reached from away: the
/// extension cannot run the app's tunnel, so it is LAN only, and away it
/// keeps the last home snapshot and says when that was.
class HomeWidgetService {
  factory HomeWidgetService() => _instance;
  HomeWidgetService._();
  static final HomeWidgetService _instance = HomeWidgetService._();

  static const MethodChannel channel = MethodChannel('moonfin/home_widget');

  /// How often the parts that need their own server reads (the next
  /// recording, CALM!, the television) are read again while the app runs.
  static const Duration refreshEvery = Duration(minutes: 15);

  static const Duration _debounce = Duration(seconds: 2);

  List<HomeRow> _rows = const [];
  Map<String, dynamic>? _nextRecording;
  Map<String, dynamic>? _calm;
  Map<String, dynamic>? _tv;
  DateTime? _readAt;
  Timer? _timer;
  String? _lastSignature;

  /// Home's rows changed: the On now row may have a new programme.
  void update(List<HomeRow> rows) {
    if (!_enabled) return;
    _rows = List<HomeRow>.unmodifiable(rows);
    _timer?.cancel();
    _timer = Timer(_debounce, () => unawaited(_refreshAndWrite()));
  }

  static bool get _enabled =>
      PlatformDetection.isIOS && !PlatformDetection.isAppleTV;

  Future<void> _refreshAndWrite() async {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<MediaServerClient>()) return;
    final client = getIt<MediaServerClient>();
    final userId = client.userId;
    final token = client.accessToken;
    if (userId == null || token == null || token.isEmpty) return;
    String? tunnelLan;
    if (isLoopbackHost(client.baseUrl) && AppTunnelService.enabled) {
      try {
        tunnelLan = (await AppTunnelService.instance.info())?.lan;
      } catch (_) {}
    }
    final serverUrl = widgetServerUrl(
      baseUrl: client.baseUrl,
      tunnelEnabled: AppTunnelService.enabled,
      tunnelMode: AppTunnelService.instance.lastPath?.mode,
      tunnelLan: tunnelLan,
    );
    if (serverUrl == null) {
      _note('not at home: the widget keeps its last snapshot');
      return;
    }
    final now = DateTime.now();
    final readAt = _readAt;
    if (readAt == null || now.difference(readAt) >= refreshEvery) {
      _readAt = now;
      await Future.wait([
        _readNextRecording(client, now),
        _readCalm(),
        _readTelevision(client),
      ]);
    }
    final state = buildHomeWidgetState(
      serverUrl: serverUrl,
      userId: userId,
      deviceId: client.deviceInfo.id,
      writtenAt: now,
      rows: _rows,
      nextRecording: _nextRecording,
      calm: _calm,
      tv: _tv,
    );
    final authorization = buildServerAuthorizationHeader(
      scheme: 'MediaBrowser',
      deviceInfo: client.deviceInfo,
      accessToken: token,
    );
    final json = jsonEncode(state);
    // The write time alone changing is no news to the widget.
    final signature = jsonEncode({...state, 'writtenAt': null});
    if (signature == _lastSignature) return;
    try {
      await channel.invokeMethod<void>('write', {
        'json': json,
        'authorization': authorization,
      });
      _lastSignature = signature;
      _note('snapshot written (on now: ${state.containsKey('onNow')}, '
          'recording: ${state.containsKey('nextRecording')}, '
          'CALM!: ${state.containsKey('calm')}, TV: ${state.containsKey('tv')})');
    } catch (_) {
      // An older native build has no channel: nothing to show.
    }
  }

  void _note(String message) {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<LogService>()) return;
    getIt<LogService>().log(LogCategory.general, 'Widget: $message');
  }

  /// Forget everything (sign out): the widget then shows nothing of this
  /// household.
  Future<void> clear() async {
    if (!_enabled) return;
    _rows = const [];
    _nextRecording = null;
    _calm = null;
    _tv = null;
    _readAt = null;
    _lastSignature = null;
    try {
      await channel.invokeMethod<void>('clear');
    } catch (_) {}
  }

  Future<void> _readNextRecording(MediaServerClient client, DateTime now) async {
    try {
      final response = await client.liveTvApi.getTimers();
      final raw = response['Items'];
      final timers = <TimerItem>[
        if (raw is List)
          for (final entry in raw)
            if (entry is Map) TimerItem.fromJson(Map<String, dynamic>.from(entry)),
      ];
      _nextRecording = nextRecordingFor(timers, now);
    } catch (_) {
      // The last answer stands.
    }
  }

  Future<void> _readCalm() async {
    try {
      final feeds = await TopShelfFeeds.instance.load();
      final calm = feeds?.calm;
      _calm = calm == null
          ? null
          : {
              'channelId': calm.id,
              'name': (calm.rawData['Name'] as String?)?.trim() ?? 'CALM!',
            };
    } catch (_) {}
  }

  Future<void> _readTelevision(MediaServerClient client) async {
    try {
      final sessions = await client.sessionApi.getSessions();
      final tv = televisionFor(sessions);
      if (tv != null) _tv = tv;
    } catch (_) {}
  }

  /// Pure: the address the extension may use, or null to write nothing.
  /// A home address as it is. Through the in-app tunnel (whose loopback
  /// address is the app's own process) only when the tunnel says it is on
  /// the home Wi-Fi, and then the paired server's own LAN address
  /// ([AppTunnelInfo.lan], `host:port`). Away: nothing.
  static String? widgetServerUrl({
    required String baseUrl,
    required bool tunnelEnabled,
    String? tunnelMode,
    String? tunnelLan,
  }) {
    if (isLoopbackHost(baseUrl)) {
      if (!tunnelEnabled || tunnelMode != 'lan') return null;
      final lan = tunnelLan?.trim() ?? '';
      if (lan.isEmpty) return null;
      final url = lan.contains('://') ? lan : 'http://$lan';
      final host = Uri.tryParse(url)?.host ?? '';
      return AdaptiveQualityService.isHomeHost(host) && !isLoopbackHost(url)
          ? url
          : null;
    }
    final place = AdaptiveQualityService.placeFor(
      baseUrl: baseUrl,
      tunnelEnabled: tunnelEnabled,
      tunnelMode: tunnelMode,
    );
    return place == NetworkPlace.home ? baseUrl : null;
  }

  /// Pure: is [baseUrl] this device's own loopback (the tunnel's address)?
  static bool isLoopbackHost(String baseUrl) {
    final host = (Uri.tryParse(baseUrl)?.host ?? '').toLowerCase();
    return host == 'localhost' || host == '::1' || host.startsWith('127.');
  }

  /// Pure: the household's Apple TV as `/Sessions` lists it, the most recent
  /// first; null when none is listed.
  static Map<String, dynamic>? televisionFor(List<Map<String, dynamic>> sessions) {
    Map<String, dynamic>? best;
    DateTime? bestAt;
    for (final entry in sessions) {
      final client = entry['Client']?.toString() ?? '';
      final deviceId = entry['DeviceId']?.toString() ?? '';
      if (client != 'Moon TV for tvOS' || deviceId.isEmpty) continue;
      final at = DateTime.tryParse(entry['LastActivityDate']?.toString() ?? '');
      if (best == null || (at != null && (bestAt == null || at.isAfter(bestAt)))) {
        best = {
          'deviceId': deviceId,
          'name': entry['DeviceName']?.toString() ?? '',
        };
        bestAt = at;
      }
    }
    return best;
  }

  /// Pure: the next booking that will record, soonest first; one recording
  /// now counts as next until it ends.
  static Map<String, dynamic>? nextRecordingFor(
    List<TimerItem> timers,
    DateTime now,
  ) {
    TimerItem? next;
    for (final t in timers) {
      final start = t.startDate;
      if (start == null || !t.willRecord) continue;
      final end = t.endDate;
      if (end != null && !end.isAfter(now)) continue;
      if (next == null || start.isBefore(next.startDate!)) next = t;
    }
    if (next == null) return null;
    final programme = next.programInfo;
    final title = (programme?['Name'] as String?)?.trim();
    return {
      'title': (title == null || title.isEmpty) ? next.name : title,
      'channelName': next.channelName ?? '',
      'start': next.startDate!.toUtc().toIso8601String(),
      if (next.endDate != null) 'end': next.endDate!.toUtc().toIso8601String(),
    };
  }
}

/// Pure: the snapshot the widget extension reads (`widget-state.json`).
/// Version 1; the extension ignores a version it does not know.
Map<String, dynamic> buildHomeWidgetState({
  required String serverUrl,
  required String userId,
  required String deviceId,
  required DateTime writtenAt,
  required List<HomeRow> rows,
  Map<String, dynamic>? nextRecording,
  Map<String, dynamic>? calm,
  Map<String, dynamic>? tv,
}) {
  return {
    'v': 1,
    'serverUrl': serverUrl,
    'userId': userId,
    'deviceId': deviceId,
    'writtenAt': writtenAt.toUtc().toIso8601String(),
    'onNow': ?onNowForWidget(rows, writtenAt),
    'nextRecording': ?nextRecording,
    'calm': ?calm,
    'tv': ?tv,
  };
}

/// Pure: the first programme of Home's On now row (the viewer's favourites
/// first, as Home orders it) that is airing at [now].
Map<String, dynamic>? onNowForWidget(List<HomeRow> rows, DateTime now) {
  for (final row in rows) {
    if (row.id != 'liveTvOnNow') continue;
    for (final AggregatedItem item in row.items) {
      final channelId = item.rawData['ChannelId']?.toString();
      final start = startWatchingStartTime(item);
      final end = startWatchingEndTime(item);
      if (channelId == null || channelId.isEmpty) continue;
      if (start != null && start.isAfter(now)) continue;
      if (end != null && !end.isAfter(now)) continue;
      final name = (item.rawData['Name'] as String?)?.trim() ?? '';
      return {
        'channelId': channelId,
        'channel': startWatchingChannelLabel(item) ?? '',
        'program': name,
        if (start != null) 'start': start.toUtc().toIso8601String(),
        if (end != null) 'end': end.toUtc().toIso8601String(),
      };
    }
  }
  return null;
}
