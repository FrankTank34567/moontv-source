import 'dart:io';

import 'package:get_it/get_it.dart';

import 'airplay_relay_rules.dart';
import 'cast_provider.dart' show castDiag;
import 'native_cast_channel.dart';

/// The address the AirPlay relay may bind on this phone right now: the
/// Wi-Fi interface's IPv4 address, or null when there is none a receiver
/// could reach (Wi-Fi off, cellular only, a VPN alone).
///
/// The system is asked which interface is Wi-Fi (NWPathMonitor on the
/// native side; Apple TN3179 says never to assume `en0`), then dart:io
/// lists the interfaces and [chooseRelayAddress] applies the rule. Pure
/// rule, thin edge.
class AirPlayRelayHost {
  const AirPlayRelayHost._();

  static Future<String?> addressNow({NativeCastChannel? native}) async {
    String? wifiName;
    String? wifiAddress;
    try {
      final channel = native ??
          (GetIt.instance.isRegistered<NativeCastChannel>()
              ? GetIt.instance<NativeCastChannel>()
              : null);
      final info = await channel?.airPlayRelayInterface();
      wifiName = info?['name']?.toString();
      wifiAddress = info?['address']?.toString();
    } catch (e) {
      castDiag('MTV-AIRPLAY relay interface not read: $e');
    }
    final candidates = <RelayInterfaceCandidate>[];
    if (wifiName != null && wifiName.isNotEmpty && wifiAddress != null) {
      candidates.add(RelayInterfaceCandidate(wifiName, wifiAddress));
    }
    try {
      final listed = await NetworkInterface.list(
        type: InternetAddressType.IPv4,
        includeLoopback: false,
        includeLinkLocal: false,
      );
      for (final i in listed) {
        for (final a in i.addresses) {
          candidates.add(RelayInterfaceCandidate(i.name, a.address));
        }
      }
    } catch (e) {
      castDiag('MTV-AIRPLAY relay interfaces not listed: $e');
    }
    final chosen = chooseRelayAddress(candidates, wifiInterfaceName: wifiName);
    castDiag(
      'MTV-AIRPLAY relay address wifi=${wifiName ?? '-'} '
      'candidates=${candidates.map((c) => c.name).toSet().join(',')} '
      'chosen=${chosen == null ? 'none' : 'yes'}',
    );
    return chosen;
  }
}
