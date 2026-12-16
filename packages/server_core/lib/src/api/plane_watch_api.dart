/// Plane Watch, Live TV channel N.3 (the server scripts
/// the design notes): the settings Moon TV can change.
/// Its picture is asked for as Ship Watch's is (`DrawnChannelsApi`).
///
/// A separate interface for the reason `ShipWatchApi` is one.
abstract class PlaneWatchApi {
  /// `GET /UnifiedSearch/Planes/Settings`. Null when this account may not
  /// change them (an administrator with no age limit may), or the server has
  /// no Plane Watch.
  Future<PlaneWatchSettings?> planeWatchSettings();

  /// `PUT /UnifiedSearch/Planes/Settings`: the [changes] only. Throws when
  /// they were not saved.
  Future<PlaneWatchSettings> savePlaneWatchSettings(
      Map<String, Object?> changes);
}

/// How the channel stands. Where its Home is, which the answer also carries,
/// is not read here: nothing in the app shows or keeps it.
class PlaneWatchSettings {
  const PlaneWatchSettings({
    this.emergenciesFirst = true,
    this.follow = true,
    this.fewNames = false,
  });

  /// An aircraft that says it is in trouble comes before everything else.
  final bool emergenciesFirst;

  /// The map closes in on the aircraft that matters, and opens again.
  final bool follow;

  /// Only the larger places, ranges and rivers are named.
  final bool fewNames;

  static PlaneWatchSettings? fromJson(Object? json) {
    if (json is! Map) return null;
    final e = json['emergenciesFirst'], f = json['follow'], n = json['names'];
    if (e is! bool || f is! bool || (n != 'all' && n != 'few')) return null;
    return PlaneWatchSettings(
        emergenciesFirst: e, follow: f, fewNames: n == 'few');
  }
}
