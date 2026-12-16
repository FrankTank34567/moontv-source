/// Emergency alerts outside Moon TV (the server scripts
/// docs/EMERGENCY-ALERTS-API.md section 7.4): the Unified Search plugin's
/// `POST /UnifiedSearch/Alerts/Devices` (this device's registration: its
/// push token, its outside choices, what it dismissed, its own badge part)
/// and `POST /UnifiedSearch/Alerts/Devices/Remove` (sign-out).
///
/// A SEPARATE interface for the reason [EmergencyAlertsApi] is one: a new
/// member on an existing interface stops every test fake that `implements`
/// it from compiling. Callers ask `is EmergencyAlertDevicesApi` first.
abstract class EmergencyAlertDevicesApi {
  /// Sends [body] (at most 16 KB, the contract's shape). Answers the home's
  /// JSON (`{"ok": true, "badge": N, "push": "..."}`). Throws when the server
  /// could not be reached or answered an error (an older server: 404).
  Future<Map<String, dynamic>> registerAlertDevice(Map<String, Object?> body);

  /// `{"v": 1, "installId": "..."}`: the home forgets this device after one
  /// last clean-up push. Throws as [registerAlertDevice] does.
  Future<void> removeAlertDevice(Map<String, Object?> body);
}
