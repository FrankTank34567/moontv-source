import 'package:flutter/material.dart';

import '../../data/services/app_tunnel_service.dart';
import 'adaptive/adaptive_dialog.dart';

/// Copy for the pairing confirmation. iPhone and iPad only (the Apple TV
/// never links the tunnel). TODO(l10n): move to app_en.arb on a quiet tree.
///
/// the owner, 2026-10-11 (audit N-4): "simple but informative for a household user
/// (which home it connects to, which device, what it replaces; plain words,
/// one Pair button)". So: a question naming the home, three labelled lines
/// (Home, This device, Replaces), one sentence of caution, and the same
/// Pair button whether or not something is replaced.
abstract final class TunnelPairingWords {
  static String title(AppTunnelPairingPreview next) => next.site.isNotEmpty
      ? 'Connect to ${next.site}?'
      : 'Connect to your home?';

  static const String intro =
      'Moon TV on this device will reach your home\'s TV, shows and '
      'recordings, at home or away.';

  static const String homeLabel = 'Home';
  static const String deviceLabel = 'This device';
  static const String replacesLabel = 'Replaces';

  /// The home: its name, then its TV server's name when that says more.
  static String home(AppTunnelPairingPreview next) {
    final site = next.site.trim();
    final server = next.name.trim();
    if (site.isEmpty) return server.isEmpty ? 'Your home' : server;
    if (server.isEmpty || server == site) return site;
    return '$site ($server)';
  }

  /// The name the home gave this device when it made the link.
  static String device(AppTunnelPairingPreview next) =>
      next.device.trim().isNotEmpty
      ? next.device.trim()
      : 'This iPhone or iPad';

  /// What pairing takes away.
  static String replaces(AppTunnelPairingPreview next, AppTunnelInfo? current) {
    if (current == null) return 'Nothing. This is its first home.';
    final where = current.site.trim().isNotEmpty
        ? current.site.trim()
        : 'another home';
    final sameHome =
        current.serverId.isNotEmpty && current.serverId == next.serverId;
    return sameHome
        ? 'Its old link to $where.'
        : 'Its link to $where. That home will need to send a new link.';
  }

  static const String caution =
      'Only pair with a link someone in your home gave you.';

  static const String pair = 'Pair';
  static const String cancel = 'Cancel';
}

/// Asks before a `moonfin://tunnel` link pairs the device. Names the site,
/// server and device the link is for; when a pairing exists, says that it
/// would be replaced. Returns true only when the person chose to pair.
Future<bool> confirmTunnelPairing(
  BuildContext context,
  AppTunnelPairingPreview next,
  AppTunnelInfo? current,
) async {
  final result = await showDialog<bool>(
    context: context,
    useRootNavigator: true,
    builder: (ctx) => TunnelPairingConfirmDialog(next: next, current: current),
  );
  return result == true;
}

class TunnelPairingConfirmDialog extends StatelessWidget {
  const TunnelPairingConfirmDialog({
    super.key,
    required this.next,
    required this.current,
  });

  final AppTunnelPairingPreview next;
  final AppTunnelInfo? current;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.75),
    );
    Widget line(String label, String value, {bool warn = false}) => Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.labelMedium),
          Text(
            value,
            style: warn
                ? theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.error,
                  )
                : theme.textTheme.bodyLarge,
          ),
        ],
      ),
    );
    return AlertDialog.adaptive(
      title: Text(TunnelPairingWords.title(next)),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(TunnelPairingWords.intro),
            line(TunnelPairingWords.homeLabel, TunnelPairingWords.home(next)),
            line(
              TunnelPairingWords.deviceLabel,
              TunnelPairingWords.device(next),
            ),
            line(
              TunnelPairingWords.replacesLabel,
              TunnelPairingWords.replaces(next, current),
              warn: current != null,
            ),
            const SizedBox(height: 12),
            Text(TunnelPairingWords.caution, style: muted),
          ],
        ),
      ),
      actions: [
        adaptiveDialogAction(
          autofocus: true,
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text(TunnelPairingWords.cancel),
        ),
        // One Pair button, whether or not something is replaced: what is
        // replaced is said above it, in words.
        adaptiveDialogAction(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text(TunnelPairingWords.pair),
        ),
      ],
    );
  }
}
