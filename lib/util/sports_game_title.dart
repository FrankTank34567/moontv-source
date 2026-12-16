/// A recorded game's own title, as the server names it.
///
/// the owner, 2026-11-15: *"for sports recordings, the season should be the year
/// (even if it spans multiple years e.g. 26-27) and each title card should be
/// the matchup and the date/time. right now the small title cards are still
/// generic sports ones."*
///
/// The server's art pass (`server-team-art.py` v1.6) works out which game a
/// recording is and writes its title, "Washington at Lakeside State, Sat Nov
/// 14 4:15 PM", into `ProviderIds.MoonTvGame`, and its season ("2026-27")
/// into `ProviderIds.MoonTvSeason`, the same way the loudness figure travels
/// as `MoonTvLufs`. A recording filed as an episode also gets the title as its
/// name, but a game the recorder filed as a film keeps the guide's name
/// ("Live: College Football"), because that name is what tells this app and
/// the server that it is a game at all. So the title is read from here, for
/// display only: nothing that decides what a recording IS reads it. The one
/// other reader is also display: a card for one game draws the game's own
/// picture when the server has marked it ([isServerMarkedGame] in
/// `game_card_art.dart`), because the server writes this id only with that
/// picture.
///
/// A recording without it (not a game, or not yet looked at by the server)
/// shows its name exactly as before.
library;

/// The provider id key the server writes a game's title under.
const String kSportsGameTitleKey = 'MoonTvGame';

/// The provider id key the server writes a game's season under.
const String kSportsGameSeasonKey = 'MoonTvSeason';

String? _providerId(Map<String, dynamic> raw, String key) {
  final ids = raw['ProviderIds'];
  if (ids is! Map) return null;
  final value = ids[key];
  if (value is! String) return null;
  final trimmed = value.trim();
  return trimmed.isEmpty ? null : trimmed;
}

/// "Washington at Lakeside State, Sat Nov 14 4:15 PM", or null.
String? sportsGameTitle(Map<String, dynamic> raw) =>
    _providerId(raw, kSportsGameTitleKey);

/// "2026-27" (or "2026" for a league inside one year), or null.
String? sportsGameSeason(Map<String, dynamic> raw) =>
    _providerId(raw, kSportsGameSeasonKey);
