import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../util/platform_detection.dart';

/// On-device search understanding (TODO "Foundation Models", the owner 2026-10-31;
/// built 2026-11-19, `.spec/ON-DEVICE-SEARCH-2026-11-19.md`).
///
/// A search such as "Star Wars, not the cartoons" or "Lions game Sunday" says
/// more than a title. Today the household server asks the hub server's AI gate to
/// turn it into a few fixed filters (`POST /v1/understand`, the Unified Search
/// plugin's `QueryUnderstanding`), which costs a request over the remote site's
/// capped link. On an iPhone or iPad with Apple Intelligence the phone can do
/// that itself with Apple's own on-device model (FoundationModels,
/// `ios/Runner/SearchUnderstandingChannel.swift`) and hand the server the
/// answer, so the server's AI call is skipped.
///
/// The filters are exactly the gate's: [SearchFilters]. Every value the model
/// writes is checked here the way the gate (`clean_filters` in
/// server-ai-gate.py) and the plugin (`QueryUnderstanding.Parse`) check it,
/// and the server checks it again: the model only ever suggests.
///
/// Anything else (an older phone, Apple Intelligence off or still
/// downloading, a language the model does not speak, any error, or no answer
/// within [OnDeviceSearchUnderstander.timeout]) is null, and the search goes
/// the way it always went: the plain query to the server.
///
/// Off by default; ON in the household iPhone/iPad builds since 2026-11-21
/// (the owner: "do it"), when the Unified Search plugin began to read a client's
/// filters (`GET /UnifiedSearch/Search?q=..&filters=..`, plugin e225a1c8).
/// [SearchUnderstanding.switchedOn] is the build switch
/// (`--dart-define=MOONTV_ON_DEVICE_SEARCH=true`). A server without the new
/// plugin ignores the parameter and asks its own AI, as before; a search
/// with the filters that fails is sent again the usual way
/// (`UnifiedSearchRepository._searchOnce`).

/// The gate's filters for one search (task contract 1, `/v1/understand`).
@immutable
class SearchFilters {
  /// The title, name or topic words to search for, the viewer's own words in
  /// their order. Empty when the search as typed should be searched.
  final String words;

  /// Kinds of programme the viewer said they do not want ([kinds] only).
  final List<String> exclude;

  /// The one kind the viewer asked for, or empty.
  final String only;

  /// A day the viewer named ([days] only), or empty.
  final String day;

  /// True when the viewer asked for a game, match, race or fight.
  final bool game;

  const SearchFilters({
    this.words = '',
    this.exclude = const [],
    this.only = '',
    this.day = '',
    this.game = false,
  });

  /// The plugin's and the gate's fixed lists (QueryUnderstanding.Kinds/Days,
  /// UNDERSTAND_KINDS/UNDERSTAND_DAYS).
  static const kinds = <String>[
    'animation',
    'documentary',
    'reality',
    'news',
    'talk',
    'kids',
    'sport',
    'film',
    'series',
    'horror',
  ];

  static const days = <String>[
    'monday',
    'tuesday',
    'wednesday',
    'thursday',
    'friday',
    'saturday',
    'sunday',
    'today',
    'tonight',
    'tomorrow',
    'weekend',
  ];

  /// True when a filter would change anything at all (the plugin's `Narrows`).
  bool get narrows =>
      exclude.isNotEmpty || only.isNotEmpty || day.isNotEmpty || game;

  /// The shape the gate answers in `filters`, for the server.
  Map<String, Object> toJson() => {
    'words': words,
    'exclude': exclude,
    'only': only,
    'day': day,
    'game': game,
  };

  /// Whatever the model wrote, as the fixed shape, or null when [raw] is not
  /// an object at all. Each rule is the gate's and the plugin's:
  ///  * words must be words of the query, in its order, or there are none;
  ///  * a kind is excluded only from the list, and only when the viewer said
  ///    a word of refusal ("not", "without", ...) (gate v1.3.1);
  ///  * only is one kind from the list and never an excluded one;
  ///  * a day must be one the viewer said;
  ///  * a game only when the viewer said game, match, race, fight or live.
  static SearchFilters? clean(Object? raw, String query) {
    if (raw is! Map) return null;
    final qwords = searchWords(query);

    var words = (raw['words'] is String ? raw['words'] as String : '')
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .join(' ');
    final ws = searchWords(words);
    var pos = 0;
    for (final w in ws) {
      final at = qwords.indexOf(w, pos);
      if (at < 0) {
        words = '';
        break;
      }
      pos = at + 1;
    }
    if (ws.isEmpty) words = '';

    final rawExclude = raw['exclude'];
    final excludeList = rawExclude is String
        ? [rawExclude]
        : rawExclude is List
        ? rawExclude
        : const [];
    var exclude =
        excludeList
            .whereType<String>()
            .map((x) => x.trim().toLowerCase())
            .where(kinds.contains)
            .toSet()
            .toList()
          ..sort();
    if (!qwords.any(_notWords.contains)) exclude = const [];

    String one(Object? v, List<String> allowed) {
      if (v is List) v = v.isEmpty ? '' : v.first;
      final s = (v is String ? v : '').trim().toLowerCase();
      return allowed.contains(s) ? s : '';
    }

    var only = one(raw['only'], kinds);
    if (exclude.contains(only)) only = '';

    var day = one(raw['day'], days);
    if (!qwords.contains(day)) day = '';

    final game = raw['game'] == true && qwords.any(_gameWords.contains);

    return SearchFilters(
      words: words,
      exclude: List.unmodifiable(exclude),
      only: only,
      day: day,
      game: game,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is SearchFilters &&
      other.words == words &&
      listEquals(other.exclude, exclude) &&
      other.only == only &&
      other.day == day &&
      other.game == game;

  @override
  int get hashCode =>
      Object.hash(words, Object.hashAll(exclude), only, day, game);

  @override
  String toString() => 'SearchFilters${toJson()}';

  // The gate's _NOT_WORDS (v1.3.1).
  static const _notWords = <String>{
    'not', 'no', 'non', 'without', 'except', 'excluding', 'exclude', 'minus', //
    'skip', 'avoid', 'never', 'but', 'dont', "don't", 'isnt', "isn't",
    'nothing', 'none', 'hate', 'instead',
  };

  // The plugin's game check in QueryUnderstanding.Parse.
  static const _gameWords = <String>{
    'game', 'games', 'match', 'matches', 'race', 'fight', 'live', //
  };
}

/// The plugin's word rule (`[\p{L}\p{N}']+`, lower case).
List<String> searchWords(String? s) => _wordRx
    .allMatches((s ?? '').toLowerCase())
    .map((m) => m.group(0)!)
    .toList();

final _wordRx = RegExp(r"[\p{L}\p{N}']+", unicode: true);

// QueryUnderstanding.Cues: a word that suggests the search says more than a
// title.
const _cues = <String>{
  'not', 'no', 'without', 'except', 'excluding', 'but', 'only', //
  'monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday',
  'sunday', 'today', 'tonight', 'tomorrow', 'weekend',
  'game', 'games', 'match', 'matches', 'race', 'fight',
  'cartoon', 'cartoons', 'animated', 'animation', 'documentary',
  'documentaries', 'reality', 'kids', 'children',
  'movie', 'movies', 'film', 'films', 'show', 'shows', 'series', 'horror',
  'scary',
};

/// The plugin's `QueryUnderstanding.ShouldAsk`: at least two words (at most
/// twelve) and a cue word that is not the first word. "No
/// Harbor for Old Ships", "Not Going Out" and "Sunday Brunch" are titles; "Lions game Sunday"
/// is not one. The server asks its AI only then, so the phone does too.
bool searchSaysMoreThanATitle(String? query) {
  final words = searchWords(query);
  if (words.length < 2 || words.length > 12) return false;
  return words.skip(1).any(_cues.contains);
}

final _spokenLead = RegExp(
  r"^(?:please\s+)?(?:(?:can|could|would)\s+you\s+(?:please\s+)?(?:find|show|search\s+for|look\s+for|put\s+on)(?:\s+me)?|i\s+(?:want|would\s+like|'d\s+like)\s+to\s+(?:watch|see)|i'd\s+like\s+to\s+(?:watch|see)|let'?s\s+watch|search\s+for|look\s+for)\s+",
  caseSensitive: false,
);

final _spokenEnd = RegExp(r'[\s.?!,;:]+$');

/// The plugin's `QueryUnderstanding.CleanSpoken`: the text the server itself
/// understands, so the phone understands the same words. White space made
/// single, the closing punctuation off, and a spoken lead-in that never
/// begins a title ("Can you find", "I want to watch") off when words remain.
String cleanSpokenSearch(String? text) {
  var s = (text ?? '')
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .join(' ');
  final cut = s.replaceAll(_spokenEnd, '');
  if (cut.isNotEmpty) s = cut;
  final lead = _spokenLead.firstMatch(s);
  if (lead != null && lead.end < s.length) s = s.substring(lead.end);
  return s;
}

/// Something that can turn a search into [SearchFilters] before it is sent.
abstract class SearchUnderstander {
  /// The filters for [query], or null to search the usual way. Never throws.
  Future<SearchFilters?> understand(String query);

  /// Get ready for a search that is probably coming (the search screen
  /// opened). Never throws; does nothing where nothing can be done.
  Future<void> prepare();
}

/// Why the on-device model did or did not answer, for the log and the tests.
enum OnDeviceUnderstandingOutcome {
  answered,
  notAsked,
  unavailable,
  failed,
  timedOut,
}

/// [SearchUnderstander] backed by Apple's on-device model through the
/// `moontv/search_understanding` channel (iPhone and iPad only; the Apple TV
/// has no such channel and FoundationModels is unavailable on tvOS).
///
/// The wire:
///  * `understand` {query, timeoutMs} -> {status: "answered", filters: {..}}
///    or {status: "unavailable", reason: "deviceNotEligible" |
///    "appleIntelligenceNotEnabled" | "modelNotReady" | "unsupportedLanguage" |
///    "unsupportedOS" | ...}; a FlutterError on a failure.
///  * `prepare` -> null (loads the model ahead of the first search).
class OnDeviceSearchUnderstander implements SearchUnderstander {
  OnDeviceSearchUnderstander({
    MethodChannel? channel,
    this.timeout = defaultTimeout,
    bool Function()? supported,
  }) : _channel = channel ?? const MethodChannel(channelName),
       _supported = supported ?? _platformMayHaveIt;

  static const channelName = 'moontv/search_understanding';

  /// How long the viewer may wait for the phone before the search goes the
  /// usual way. The server's own AI wait is of the same order.
  static const defaultTimeout = Duration(seconds: 2);

  final MethodChannel _channel;
  final Duration timeout;
  final bool Function() _supported;

  OnDeviceUnderstandingOutcome? _lastOutcome;
  String? _lastReason;

  /// What the last [understand] came to, and why when it did not answer.
  OnDeviceUnderstandingOutcome? get lastOutcome => _lastOutcome;
  String? get lastReason => _lastReason;

  // A capability question answered at run time by the phone itself; this is
  // only the coarse "could there be a channel here at all".
  static bool _platformMayHaveIt() =>
      PlatformDetection.isIOS && !PlatformDetection.isAppleTV;

  @override
  Future<void> prepare() async {
    if (!_supported()) return;
    try {
      await _channel.invokeMethod<void>('prepare');
    } catch (_) {}
  }

  @override
  Future<SearchFilters?> understand(String query) async {
    final typed = cleanSpokenSearch(query);
    if (!_supported() || !searchSaysMoreThanATitle(typed)) {
      _note(OnDeviceUnderstandingOutcome.notAsked, null);
      return null;
    }
    try {
      final answer = await _channel
          .invokeMapMethod<String, Object?>('understand', {
            'query': typed,
            'timeoutMs': timeout.inMilliseconds,
          })
          .timeout(timeout);
      if (answer == null || answer['status'] != 'answered') {
        _note(
          OnDeviceUnderstandingOutcome.unavailable,
          answer?['reason'] as String? ?? 'no answer',
        );
        return null;
      }
      final filters = SearchFilters.clean(answer['filters'], typed);
      if (filters == null) {
        _note(OnDeviceUnderstandingOutcome.failed, 'not the filters shape');
        return null;
      }
      _note(OnDeviceUnderstandingOutcome.answered, null);
      return filters;
    } on TimeoutException {
      _note(OnDeviceUnderstandingOutcome.timedOut, null);
      return null;
    } on MissingPluginException {
      _note(OnDeviceUnderstandingOutcome.unavailable, 'no channel');
      return null;
    } catch (e) {
      _note(OnDeviceUnderstandingOutcome.failed, e.toString());
      return null;
    }
  }

  void _note(OnDeviceUnderstandingOutcome outcome, String? reason) {
    _lastOutcome = outcome;
    _lastReason = reason;
    if (outcome != OnDeviceUnderstandingOutcome.notAsked) {
      debugPrint(
        'MTV-SEARCH-UNDERSTAND on-device outcome=${outcome.name}'
        '${reason == null ? '' : ' reason=$reason'}',
      );
    }
  }
}

/// The app's one [SearchUnderstander], or null when the phone should not
/// understand searches itself (the switch is off, or this is not an iPhone
/// or iPad).
abstract final class SearchUnderstanding {
  /// The build switch: on in the household iPhone/iPad builds
  /// (tool/ios_free_team/build_and_install.sh and the gate's phone build),
  /// off in the App Store build and the Apple TV (which never has a model).
  static const bool switchedOn = bool.fromEnvironment(
    'MOONTV_ON_DEVICE_SEARCH',
  );

  static SearchUnderstander? _instance;

  /// Replaces [current] in tests.
  @visibleForTesting
  static set debugOverride(SearchUnderstander? value) {
    _instance = value;
    _overridden = true;
  }

  static bool _overridden = false;

  @visibleForTesting
  static void debugReset() {
    _instance = null;
    _overridden = false;
  }

  static SearchUnderstander? get current {
    if (_overridden) return _instance;
    if (!switchedOn ||
        !PlatformDetection.isIOS ||
        PlatformDetection.isAppleTV) {
      return null;
    }
    return _instance ??= OnDeviceSearchUnderstander();
  }
}
