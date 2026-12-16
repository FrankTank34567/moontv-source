import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';

import '../../ui/navigation/destinations.dart';
import '../../ui/screens/home/new_for_you_row.dart' show isRecordingCard;
import '../../util/platform_detection.dart';
import '../models/aggregated_item.dart';
import '../models/home_row.dart';
import '../viewmodels/live_tv_guide_view_model.dart' show currentProgramOnAt;
import 'deep_link_service.dart';
import 'log_service.dart';
import 'voice_commands.dart';

/// Publishes the short list of things a viewer can ask for by name (their
/// channels, their recordings, and whatever they were last watching) and routes
/// the resulting requests back into the app.
///
/// The published list is a plain snapshot written to the app's own storage. It
/// is what makes "play Channel 4" resolvable at a moment when the app is not
/// running and nothing can be fetched, so it is deliberately small and is
/// rewritten whenever home reloads. Nothing here reaches the network: the names
/// come from what home already loaded, and a request that arrives later is
/// handed to the app as an ordinary in-app route.
///
/// Publishing: iPhone, iPad and Mac only (the Shortcuts app's channel and
/// recording pickers read it; the Apple TV has no Shortcuts app). Requests:
/// those three and, since round 9, the Apple TV, where Siri runs the fixed
/// phrases (play CALM, put on the game, record, what's on), which
/// [VoiceCommands] acts on and answers in one sentence.
class VoiceShortcutsService {
  factory VoiceShortcutsService() => _instance;
  VoiceShortcutsService._();
  static final VoiceShortcutsService _instance = VoiceShortcutsService._();

  static const _channel = MethodChannel('moonfin/voice_shortcuts');

  /// Caps on the snapshot. A viewer names one of a handful of things, and a
  /// long list costs launch time on every home reload for no benefit.
  static const _maxChannels = 60;
  static const _maxRecordings = 40;

  static const _debounceDelay = Duration(seconds: 2);

  static bool get _enabled =>
      !PlatformDetection.isWeb &&
      !PlatformDetection.isTizen &&
      !PlatformDetection.isAppleTV &&
      (PlatformDetection.isIOS || PlatformDetection.isMacOS);

  /// Where Siri's requests arrive: the publishing platforms and the Apple TV.
  static bool get _requestsEnabled =>
      _enabled || (PlatformDetection.isAppleTV && !PlatformDetection.isWeb);

  /// What acts on the requests that need more than a route.
  @visibleForTesting
  static VoiceCommands commands = VoiceCommands();

  Timer? _debounce;
  String? _lastSignature;

  /// Schedules a refresh of the published list, coalescing the several calls a
  /// single home load makes into one write.
  void update(List<HomeRow> rows) {
    if (!_enabled) return;
    final snapshot = List<HomeRow>.unmodifiable(rows);
    _debounce?.cancel();
    _debounce = Timer(_debounceDelay, () => unawaited(_publish(snapshot)));
  }

  String? _lastTeams;

  String? _lastOnNow;

  /// The latest "on now" sentence, for Siri's "What's on Moon TV" to say at
  /// once (round 10). Kept natively until [OnNowSentence.validUntil]; the
  /// question still asks the app when the kept one has run out.
  void publishOnNow(OnNowSentence sentence) {
    if (!_requestsEnabled) return;
    final signature =
        '${sentence.text}|${sentence.validUntil.millisecondsSinceEpoch}';
    if (signature == _lastOnNow) return;
    _lastOnNow = signature;
    unawaited(() async {
      try {
        await _channel.invokeMethod('publishOnNow', {
          'text': sentence.text,
          'validUntilMs': sentence.validUntil.millisecondsSinceEpoch,
        });
      } catch (_) {}
    }());
  }

  /// The household's followed teams, for Siri's one-breath phrase "Put on
  /// the `<team>` game on Moon TV" (the owner, 2026-10-31: allowed, with team names
  /// in the published phrases). Every platform Siri's requests reach, the
  /// Apple TV included. Sent only when the list changed.
  ///
  /// [ruleIds] maps a team's name to its Team rule's id, so the request Siri
  /// makes names the rule (`team-game?team=Riverside Lions&rule=<id>`) and the
  /// app keeps only that rule's games (Siri revisit 2026-11-17, bug 1). Only
  /// the names are in Siri's phrases; the ids stay on the device.
  void publishTeams(List<String> teams, {Map<String, String> ruleIds = const {}}) {
    if (!_requestsEnabled) return;
    final clean = <String>{
      for (final t in teams)
        if (t.trim().isNotEmpty) t.trim(),
    }.toList()
      ..sort();
    final rules = <String, String>{
      for (final name in clean)
        if ((ruleIds[name] ?? '').trim().isNotEmpty) name: ruleIds[name]!.trim(),
    };
    final signature =
        '${clean.join('\n')}|${[for (final e in rules.entries) '${e.key}=${e.value}'].join('\n')}';
    if (signature == _lastTeams) return;
    _lastTeams = signature;
    unawaited(() async {
      try {
        await _channel.invokeMethod('publishTeams', {
          'teams': clean,
          if (rules.isNotEmpty) 'rules': rules,
        });
      } catch (_) {}
    }());
  }

  /// Drops the published list, so a signed-out device stops offering names
  /// that no longer belong to anybody.
  Future<void> clear() async {
    _lastTeams = null;
    _lastOnNow = null;
    if (_requestsEnabled && !_enabled) {
      // The Apple TV publishes only the teams.
      try {
        await _channel.invokeMethod('publishTeams', {'teams': <String>[]});
      } catch (_) {}
      return;
    }
    if (!_enabled) return;
    _debounce?.cancel();
    _debounce = null;
    _lastSignature = null;
    try {
      await _channel.invokeMethod('clear');
    } catch (_) {}
  }

  void dispose() {
    _debounce?.cancel();
    _debounce = null;
  }

  Future<void> _publish(List<HomeRow> rows) async {
    try {
      final payload = <String, dynamic>{
        'version': 1,
        'channels': _channels(rows),
        'recordings': _recordings(rows),
        'resume': ?_resume(rows),
      };

      final signature = jsonEncode(payload);
      if (signature == _lastSignature) return;
      _lastSignature = signature;

      await _channel.invokeMethod('publish', payload);
    } catch (_) {
      // Publishing is an extra, never a requirement. A failure here leaves the
      // previous list in place and changes nothing the viewer can see.
    }
  }

  /// The channels worth naming: the viewer's favourites first, then whatever is
  /// on now, de-duplicated by channel id.
  List<Map<String, dynamic>> _channels(List<HomeRow> rows) {
    final seen = <String>{};
    final out = <Map<String, dynamic>>[];

    void add(String id, String name, {String? number, String? now, String? serverId}) {
      if (id.isEmpty || name.trim().isEmpty) return;
      if (!seen.add(id)) return;
      if (out.length >= _maxChannels) return;
      out.add({
        'id': id,
        'name': name.trim(),
        if (number != null && number.trim().isNotEmpty) 'number': number.trim(),
        if (now != null && now.trim().isNotEmpty) 'now': now.trim(),
        if (serverId != null && serverId.isNotEmpty) 'serverId': serverId,
      });
    }

    for (final row in rows) {
      if (row.rowType != HomeRowType.liveTvFavorites) continue;
      for (final item in row.items) {
        if (!Destinations.isLiveTvChannelType(item.type)) continue;
        add(
          item.id,
          item.name,
          number: _string(item.rawData['ChannelNumber']),
          // Only a programme still on when this is written.
          now: _string(currentProgramOnAt(
            item.rawData['CurrentProgram'],
            DateTime.now(),
          )?['Name']),
          serverId: item.serverId,
        );
      }
    }

    for (final row in rows) {
      if (row.rowType != HomeRowType.liveTvOnNow &&
          row.rowType != HomeRowType.liveTv) {
        continue;
      }
      for (final item in row.items) {
        if (Destinations.isLiveTvChannelType(item.type)) {
          add(
            item.id,
            item.name,
            number: _string(item.rawData['ChannelNumber']),
            serverId: item.serverId,
          );
          continue;
        }
        // An airing names its channel; the channel is what actually tunes.
        final channelId = item.channelId;
        final channelName = _string(item.rawData['ChannelName']);
        if (channelId == null || channelId.isEmpty || channelName == null) {
          continue;
        }
        add(
          channelId,
          channelName,
          number: _string(item.rawData['ChannelNumber']),
          now: item.name,
          serverId: item.serverId,
        );
      }
    }

    return out;
  }

  List<Map<String, dynamic>> _recordings(List<HomeRow> rows) {
    final seen = <String>{};
    final out = <Map<String, dynamic>>[];
    for (final row in rows) {
      for (final item in row.items) {
        // The Recordings row, or a recording on "New for you" (2026-11-23).
        if (!isRecordingCard(row, item)) continue;
        if (out.length >= _maxRecordings) break;
        if (item.id.isEmpty || item.name.trim().isEmpty) continue;
        if (!seen.add(item.id)) continue;
        out.add(_itemPayload(item));
      }
    }
    return out;
  }

  /// The single title "carry on where I left off" should land on.
  Map<String, dynamic>? _resume(List<HomeRow> rows) {
    for (final row in rows) {
      if (row.rowType != HomeRowType.resume) continue;
      for (final item in row.items) {
        if (item.id.isEmpty || item.name.trim().isEmpty) continue;
        return _itemPayload(item);
      }
    }
    return null;
  }

  Map<String, dynamic> _itemPayload(AggregatedItem item) {
    final subtitle = item.seriesName ?? item.subtitle;
    return {
      'id': item.id,
      'name': item.name.trim(),
      if (subtitle != null && subtitle.trim().isNotEmpty)
        'subtitle': subtitle.trim(),
      if (item.serverId.isNotEmpty) 'serverId': item.serverId,
    };
  }

  static String? _string(Object? value) {
    if (value is String) return value.isEmpty ? null : value;
    if (value is num) return '$value';
    return null;
  }

  /// Starts listening for requests, including any the app was launched by, and
  /// forwards the resolved in-app route to [onRoute].
  void startRequestListener(void Function(String route) onRoute) {
    if (!_requestsEnabled) return;
    VoiceCommands.onNowAnswered = publishOnNow;
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onRequest') {
        // The answer is the sentence Siri says (MoonTvShortcutsStore.ask).
        return dispatchRequest(call.arguments as String?, onRoute);
      }
      return null;
    });

    () async {
      try {
        final url = await _channel.invokeMethod<String>('takePendingRequest');
        final reply = await dispatchRequest(url, onRoute);
        // A request the app was launched by: its sentence goes back by name.
        if (url != null && reply != null) {
          await _channel.invokeMethod('reply', {'url': url, 'text': reply});
        }
      } catch (_) {}
    }();
  }

  /// One request: a plain route, or a command acted on and answered. The
  /// sentence for Siri, or null for a plain route.
  @visibleForTesting
  static Future<String?> dispatchRequest(
    String? url,
    void Function(String route) onRoute,
  ) async {
    if (url == null) return null;
    final uri = Uri.tryParse(url);
    if (uri == null) return null;
    if (VoiceCommands.handles(uri)) {
      // In the diagnostic report: which request came, how long the answer
      // took (Siri waits ten seconds for it), what was said and where the
      // app went. the owner's first try on the phone (2026-10-31) left no trace.
      final watch = Stopwatch()..start();
      // "MTV-SIRI" (2026-11-17): the one tag a test of Siri greps for, on
      // every request that reaches the app (the native side logs the intent
      // that ran with the same tag, MoonTvSiriLog).
      _note('MTV-SIRI Siri: asked "${uri.host}"');
      final answer = await commands.run(uri);
      final route = answer.route;
      _note('MTV-SIRI Siri: "${uri.host}" answered in '
          '${watch.elapsedMilliseconds} ms: '
          '"${answer.reply}"${route == null ? '' : ' -> $route'}');
      if (route != null) onRoute(route);
      return answer.reply;
    }
    final route = routeForRequest(uri);
    _note('MTV-SIRI Siri: asked "${uri.host}"'
        '${route == null ? ', nothing to open' : ' -> $route'}');
    if (route != null) onRoute(route);
    return null;
  }

  static void _note(String line) {
    if (!GetIt.instance.isRegistered<LogService>()) return;
    GetIt.instance<LogService>()
        .log(LogCategory.general, line, level: LogLevel.info);
  }

  /// Resolves one of the `moonfin://` requests these shortcuts emit into an
  /// in-app route, or null when it is not one of them.
  ///
  /// A channel request uses the fallback-to-guide form on purpose: the
  /// published list can name a channel the lineup has since dropped, and a
  /// viewer who asked for a channel should land on the guide rather than on an
  /// error.
  static String? routeForRequest(Uri uri) {
    if (uri.scheme != 'moonfin') return null;
    switch (uri.host) {
      case 'guide':
        return Destinations.liveTvGuide;
      case 'recordings':
        return Destinations.liveTvRecordings;
      case 'scheduled':
        return Destinations.liveTvSchedule;
      case 'recording-manager':
        return Destinations.liveTvWatchingFor;
      case 'search':
        final query = uri.queryParameters['q']?.trim() ?? '';
        return query.isEmpty
            ? Destinations.search
            : Destinations.searchWith(query);
      case 'channel':
        final id = uri.queryParameters['id'];
        if (id == null || id.isEmpty) return Destinations.liveTvGuide;
        return Destinations.liveTvResumeChannel(id);
      default:
        return DeepLinkService.routeForDeepLink(uri);
    }
  }
}
