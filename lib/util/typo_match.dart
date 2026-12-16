/// Typo tolerance for the searches the app does itself (2026-09-26, audit H1):
/// the channel names in Search and in the guide's jump panel, and game titles.
/// The programme search is the server's and has the same rules there
/// (UnifiedSearchPlugin `FuzzyText`); this is the app's copy of them, kept
/// deliberately the same so a word that finds a programme also finds a
/// channel.
///
/// The household types on a television keyboard, so "hallmrk", "westrens" and
/// "fox nwes" should still find the channel. The rules, all on normalised words
/// (see [TypoMatch.normalize]):
///
///  * An exact word beats a word-start prefix, which beats a fuzzy word.
///  * A word of 1 to 3 letters is never fuzzy: exact or prefix only.
///  * A fuzzy word is within a Damerau-Levenshtein distance (an adjacent swap
///    counts once) of 1 for a query word of 4 to 7 letters and 2 for 8 or more.
///  * A query word of 6 or more letters may be 2 edits away when both words
///    sound the same (Soundex, full length): "trivya" and "trivia".
///  * The last query word may be half typed, so it may also be 1 edit from the
///    start of a longer word ("westr" finds "Westerns").
///  * A word with a digit is never fuzzy: channel 2 is not a typo for 3.
///
/// Callers keep their exact matching first and use this only to fill what is
/// left, so an exact match is never pushed down by a guess.
abstract final class TypoMatch {
  static const int none = 0;
  static const int fuzzy = 1;
  static const int prefix = 2;
  static const int exact = 3;

  static const Map<String, String> _numberWords = {
    'zero': '0', 'one': '1', 'two': '2', 'three': '3', 'four': '4',
    'five': '5', 'six': '6', 'seven': '7', 'eight': '8', 'nine': '9',
    'ten': '10', 'eleven': '11', 'twelve': '12', 'thirteen': '13',
    'fourteen': '14', 'fifteen': '15', 'sixteen': '16', 'seventeen': '17',
    'eighteen': '18', 'nineteen': '19', 'twenty': '20', 'thirty': '30',
    'forty': '40', 'fifty': '50', 'sixty': '60', 'seventy': '70',
    'eighty': '80', 'ninety': '90', 'hundred': '100',
  };

  // Dart has no Unicode normaliser, so the accents a channel or title is
  // likely to carry are folded by hand.
  static const Map<String, String> _accents = {
    'à': 'a', 'á': 'a', 'â': 'a', 'ã': 'a', 'ä': 'a', 'å': 'a',
    'ç': 'c', 'è': 'e', 'é': 'e', 'ê': 'e', 'ë': 'e',
    'ì': 'i', 'í': 'i', 'î': 'i', 'ï': 'i', 'ñ': 'n',
    'ò': 'o', 'ó': 'o', 'ô': 'o', 'õ': 'o', 'ö': 'o', 'ø': 'o',
    'ù': 'u', 'ú': 'u', 'û': 'u', 'ü': 'u', 'ý': 'y', 'ÿ': 'y',
  };

  static const Set<String> _apostrophes = {"'", '’', '‘', '`', 'ʼ'};

  static final RegExp _letterOrDigit = RegExp(r'[\p{L}\p{N}]', unicode: true);
  static final RegExp _letters = RegExp(r'^\p{L}+$', unicode: true);

  /// Lower case, common accents folded, "&" spelled "and", apostrophes
  /// dropped ("America's" is "americas"), anything else that is not a letter
  /// or digit a single space ("FOX-NEWS" is "fox news").
  static String normalize(String text) {
    final lower = text.replaceAll('&', ' and ').toLowerCase();
    final out = StringBuffer();
    var space = true;
    for (final rune in lower.runes) {
      var ch = String.fromCharCode(rune);
      if (_apostrophes.contains(ch)) continue;
      ch = _accents[ch] ?? ch;
      if (_letterOrDigit.hasMatch(ch)) {
        out.write(ch);
        space = false;
      } else if (!space) {
        out.write(' ');
        space = true;
      }
    }
    return out.toString().trimRight();
  }

  /// The normalised words, number words written as digits.
  static List<String> tokens(String text) {
    final n = normalize(text);
    if (n.isEmpty) return const [];
    return [
      for (final w in n.split(' '))
        if (w.isNotEmpty) _numberWords[w] ?? w,
    ];
  }

  /// Edits allowed for a query word of this many letters.
  static int allowedEdits(int length) =>
      length <= 3 ? 0 : (length <= 7 ? 1 : 2);

  /// Damerau-Levenshtein distance (optimal string alignment), stopping early:
  /// anything over [max] comes back as `max + 1`.
  static int distance(String a, String b, int max) {
    if ((a.length - b.length).abs() > max) return max + 1;
    if (a.isEmpty || b.isEmpty) return a.length > b.length ? a.length : b.length;
    var prev2 = List<int>.filled(b.length + 1, 0);
    var prev = List<int>.generate(b.length + 1, (j) => j);
    var cur = List<int>.filled(b.length + 1, 0);
    for (var i = 1; i <= a.length; i++) {
      cur[0] = i;
      var rowMin = i;
      for (var j = 1; j <= b.length; j++) {
        final cost = a.codeUnitAt(i - 1) == b.codeUnitAt(j - 1) ? 0 : 1;
        var v = prev[j] + 1;
        if (cur[j - 1] + 1 < v) v = cur[j - 1] + 1;
        if (prev[j - 1] + cost < v) v = prev[j - 1] + cost;
        if (i > 1 &&
            j > 1 &&
            a.codeUnitAt(i - 1) == b.codeUnitAt(j - 2) &&
            a.codeUnitAt(i - 2) == b.codeUnitAt(j - 1) &&
            prev2[j - 2] + 1 < v) {
          v = prev2[j - 2] + 1;
        }
        cur[j] = v;
        if (v < rowMin) rowMin = v;
      }
      if (rowMin > max) return max + 1;
      final spare = prev2;
      prev2 = prev;
      prev = cur;
      cur = spare;
    }
    final d = prev[b.length];
    return d > max ? max + 1 : d;
  }

  /// American Soundex without the four-character cut. Letters only; anything
  /// else gives an empty key, which never matches.
  static String soundex(String word) {
    if (word.isEmpty || !_letters.hasMatch(word)) return '';
    final out = StringBuffer(word[0].toUpperCase());
    var last = _soundexCode(word[0]);
    for (var i = 1; i < word.length; i++) {
      final ch = word[i];
      if (ch == 'h' || ch == 'w') continue;
      final code = _soundexCode(ch);
      if (code != '0' && code != last) out.write(code);
      last = code;
    }
    return out.toString();
  }

  static String _soundexCode(String ch) => switch (ch) {
    'b' || 'f' || 'p' || 'v' => '1',
    'c' || 'g' || 'j' || 'k' || 'q' || 's' || 'x' || 'z' => '2',
    'd' || 't' => '3',
    'l' => '4',
    'm' || 'n' => '5',
    'r' => '6',
    _ => '0',
  };

  /// How one normalised query word matches one normalised text word.
  /// [partial] is true for the last word of the query, which may be half typed.
  static int wordTier(String query, String word, {bool partial = false}) {
    if (query == word) return exact;
    if (word.startsWith(query)) return prefix;
    if (query.length < 4 ||
        word.length < 3 ||
        !_letters.hasMatch(query) ||
        !_letters.hasMatch(word)) {
      return none;
    }
    final budget = allowedEdits(query.length);
    if (distance(query, word, budget) <= budget) return fuzzy;
    if (partial && query.length >= 5 && word.length > query.length) {
      for (var len = query.length - 1;
          len <= query.length + 1 && len < word.length;
          len++) {
        if (distance(query, word.substring(0, len), 1) <= 1) return fuzzy;
      }
    }
    if (query.length >= 6 &&
        word.length >= 6 &&
        query[0] == word[0] &&
        distance(query, word, 2) <= 2) {
      final key = soundex(query);
      if (key.isNotEmpty && key == soundex(word)) return fuzzy;
    }
    return none;
  }

  /// How closely [query] matches [text] word by word: every query word must
  /// match some word of the text (in any order). Null when one does not. The
  /// score is higher for closer: the sum of the word tiers, plus one when the
  /// query covers every word of the text ("hallmark" is a closer match for
  /// "Hallmark" than for "Hallmark Movies & Mysteries").
  static TypoScore? score(String query, String text) =>
      scoreTokens(tokens(query), tokens(text));

  /// [score] on words already split by [tokens].
  static TypoScore? scoreTokens(List<String> query, List<String> words) {
    if (query.isEmpty || words.isEmpty) return null;
    final used = List<bool>.filled(words.length, false);
    var sum = 0;
    var fuzzyWords = 0;
    for (var i = 0; i < query.length; i++) {
      final partial = i == query.length - 1;
      var best = none;
      var bestAt = -1;
      for (var j = 0; j < words.length; j++) {
        final t = wordTier(query[i], words[j], partial: partial);
        if (t > best) {
          best = t;
          bestAt = j;
          if (t == exact) break;
        }
      }
      if (best == none) return null;
      used[bestAt] = true;
      sum += best;
      if (best == fuzzy) fuzzyWords++;
    }
    return TypoScore(
      score: sum + (used.every((u) => u) ? 1 : 0),
      fuzzyWords: fuzzyWords,
    );
  }

  /// The items whose [nameOf] matches [query] by the word rules and is NOT in
  /// [exclude], closest first, at most [limit]. For filling the room an exact
  /// search left, never for reordering it.
  static List<T> closeMatches<T>(
    Iterable<T> items,
    String query,
    String Function(T) nameOf, {
    required int limit,
    Set<T> exclude = const {},
  }) {
    if (limit <= 0) return const [];
    final q = tokens(query);
    if (q.isEmpty) return const [];
    final scored = <(T, TypoScore, int)>[];
    var order = 0;
    for (final item in items) {
      if (exclude.contains(item)) continue;
      final s = scoreTokens(q, tokens(nameOf(item)));
      if (s != null) scored.add((item, s, order++));
    }
    scored.sort((a, b) {
      final byScore = b.$2.score.compareTo(a.$2.score);
      if (byScore != 0) return byScore;
      final byFuzzy = a.$2.fuzzyWords.compareTo(b.$2.fuzzyWords);
      if (byFuzzy != 0) return byFuzzy;
      return a.$3.compareTo(b.$3);
    });
    return [for (final s in scored.take(limit)) s.$1];
  }
}

/// How a whole query matched a whole name: higher [score] is closer;
/// [fuzzyWords] counts the query words that matched only by a typo rule.
class TypoScore {
  final int score;
  final int fuzzyWords;

  const TypoScore({required this.score, required this.fuzzyWords});
}
