/// Matching a title the way a person types it.
///
/// the owner, 2026-10-17: "Library search bars don't work." The library's own
/// filter compared what was typed with Jellyfin's SortName and nothing else,
/// and SortName is not the title. On the remote site's real library (read
/// 2026-10-17, after the G3.4b rename) Jellyfin drops "the", "a" and "an"
/// wherever they stand, drops punctuation and pads every number to ten digits:
/// "duel of decades", "starman: homecoming", "iron man 0000000002",
/// "wizard school and hall of echoes". 29 of the 52 films and 25 of the 64
/// series have a SortName that does not contain their own name, so typing
/// "the yard", "iron man 2" or "wizard school and the" found nothing.
///
/// The television's search keys are letters, digits and a space: there is no
/// apostrophe, hyphen, colon or full stop to type. So "dans diner" has to
/// find "Dan's Diner" and "starman" has to find "Star-Man: Homecoming",
/// which Jellyfin's own search does not do (measured on the remote site the same
/// day: /Items?searchTerm=dans diner and =starman answer nothing).
///
/// The rule: both sides are folded to lower case letters and digits only,
/// with common Latin accents taken off and every space and mark removed, and
/// the typed text matches when it appears anywhere in the title, its sort
/// name or its original title. Nothing here knows any one title.
library;

final RegExp _notLetterOrDigit = RegExp(r'[^\p{L}\p{N}]', unicode: true);

const Map<String, String> _accentFolds = {
  'à': 'a', 'á': 'a', 'â': 'a', 'ã': 'a', 'ä': 'a', 'å': 'a', 'æ': 'ae',
  'ç': 'c',
  'è': 'e', 'é': 'e', 'ê': 'e', 'ë': 'e',
  'ì': 'i', 'í': 'i', 'î': 'i', 'ï': 'i',
  'ñ': 'n',
  'ò': 'o', 'ó': 'o', 'ô': 'o', 'õ': 'o', 'ö': 'o', 'ø': 'o', 'œ': 'oe',
  'ù': 'u', 'ú': 'u', 'û': 'u', 'ü': 'u',
  'ý': 'y', 'ÿ': 'y',
  'ß': 'ss',
};

/// [text] as the matcher compares it: lower case letters and digits only.
///
/// "Dan's Diner" and "dans diner" both give "dansdiner"; "Star-Man:
/// Homecoming" gives "starmanhomecoming"; "Amélie" gives "amelie".
String titleSearchKey(String text) {
  if (text.isEmpty) return '';
  final lower = text.toLowerCase();
  final folded = StringBuffer();
  for (final rune in lower.runes) {
    final ch = String.fromCharCode(rune);
    folded.write(_accentFolds[ch] ?? ch);
  }
  return folded.toString().replaceAll(_notLetterOrDigit, '');
}

/// Whether [query] finds a title known by any of [names] (its name, its sort
/// name, its original title; nulls and blanks are skipped). An empty query
/// matches everything, so a cleared box shows the whole list.
bool titleMatchesQuery(String query, Iterable<String?> names) {
  final wanted = titleSearchKey(query);
  if (wanted.isEmpty) return true;
  for (final name in names) {
    if (name == null || name.isEmpty) continue;
    if (titleSearchKey(name).contains(wanted)) return true;
  }
  return false;
}
