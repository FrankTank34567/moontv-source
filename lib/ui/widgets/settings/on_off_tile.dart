import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../screens/settings/pairing/phones_and_tablets_screen.dart'
    show PairingTile;

/// A settings row that is on or off and is not one of the app's own
/// preferences (those use `SwitchPreferenceTile`): the house server's
/// switches for a channel, or a choice this device works out by itself.
class OnOffTile extends StatelessWidget {
  const OnOffTile({
    super.key,
    required this.icon,
    required this.title,
    required this.on,
    required this.onChanged,
    this.subtitle,
    this.autofocus = false,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final bool on;
  final ValueChanged<bool> onChanged;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return MergeSemantics(
      child: Semantics(
        toggled: on,
        child: PairingTile(
          autofocus: autofocus,
          leading: icon,
          title: title,
          subtitle: subtitle,
          trailing: Text(on ? l.buttonValueOn : l.off),
          onTap: () => onChanged(!on),
        ),
      ),
    );
  }
}
