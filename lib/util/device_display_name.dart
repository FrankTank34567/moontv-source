/// The name an iPhone or iPad reports itself under to the server.
///
/// The phone's own name and nothing else (`.spec/IOS-IPADOS-PLAN-2026-09-25.md`
/// section 3.1, item 5): the server's device list should read "the owner's iPhone"
/// or "Family iPad", the way the households name them. Until Phase 1 the app
/// sent the name followed by the model, which in the iOS 27 simulator read
/// "iPhone 17 iPhone" (`GET /Devices`, 2026-10-04).
///
/// [name] is `UIDevice.name`, [model] is `UIDevice.model` ("iPhone", "iPad").
/// Since iOS 16 an app without Apple's user-assigned-device-name entitlement
/// is given the generic model name ("iPhone") as [name]; that is what is sent
/// then, because it is still the truth, and the server keeps the devices
/// apart by their DeviceId, not by this.
String iosDeviceDisplayName({String? name, String? model}) {
  final own = name?.trim() ?? '';
  if (own.isNotEmpty) return own;
  final kind = model?.trim() ?? '';
  if (kind.isNotEmpty) return kind;
  return 'iPhone';
}
