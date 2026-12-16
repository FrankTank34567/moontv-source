import 'dart:typed_data';

/// Emergency alerts for the box's place (the server scripts
/// docs/EMERGENCY-ALERTS-API.md): the Unified Search plugin's
/// `GET /UnifiedSearch/Alerts`, `GET /UnifiedSearch/Alerts/Catalog`,
/// `GET /UnifiedSearch/Alerts/Sound` and `GET /UnifiedSearch/Alerts/Places`.
///
/// A SEPARATE interface for the reason `AwayLiveApi` is one: a new member on
/// `UnifiedSearchApi` stops every test fake that `implements` it from
/// compiling. Callers ask `is EmergencyAlertsApi` first. The answers are the
/// route's JSON as a map; the app reads them (lib/emergency_alerts/).
abstract class EmergencyAlertsApi {
  /// `GET /UnifiedSearch/Alerts?county=<code>` (no [county]: the home's own
  /// area). Throws when the server could not be reached or the route is
  /// missing (an older server answers 404).
  Future<Map<String, dynamic>> emergencyAlerts({String? county});

  /// `GET /UnifiedSearch/Alerts/Catalog`: the alert types, their groups,
  /// defaults and fallback. Null when the server has no such route (an older
  /// server answers 404: the app then uses the catalog it ships with).
  /// Throws when the server could not be reached.
  Future<Map<String, dynamic>?> emergencyAlertCatalog();

  /// `GET /UnifiedSearch/Alerts/Sound?key=<key>`: the bytes of a recording
  /// the catalog lists under `soundAssets` (today `caAttention`, Canada's
  /// official attention signal, `audio/mpeg`). Null when the server has no
  /// such sound or route (404), or when the answer is bigger than [maxBytes]
  /// (the download is stopped there). Throws when the server could not be
  /// reached. The caller checks the bytes against the catalog's SHA-256.
  Future<Uint8List?> emergencyAlertSound(String key, {int maxBytes});

  /// `GET /UnifiedSearch/Alerts/Places`, with [state] (its counties) or
  /// [zip] (the counties the ZIP code lies in), or neither (the states).
  Future<Map<String, dynamic>> emergencyAlertPlaces({String? state, String? zip});
}

/// `GET /UnifiedSearch/Alerts` with the viewer's place (alerts API v1.5,
/// 2026-11-22; the owner: "TVs, phones and iPads follow where the device itself
/// is"): a named [place] of the home, or the device's own point ([lat],
/// [lon], already rounded to 0.01 degree by the caller), with [county] as
/// the fallback an older plugin still passes on. A SEPARATE interface for
/// the reason [EmergencyAlertsApi] is one: a new member stops every fake that
/// `implements` it from compiling. Callers ask `is EmergencyAlertsPointApi`.
abstract class EmergencyAlertsPointApi {
  Future<Map<String, dynamic>> emergencyAlertsAt({
    String? county,
    String? place,
    double? lat,
    double? lon,
  });
}
