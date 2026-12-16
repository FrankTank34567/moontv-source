import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../util/server_certificate_trust.dart';
import 'adaptive/adaptive_dialog.dart';

/// Asks once a saved server's remembered self-signed certificate is replaced
/// by a different one (security review 2026-11-17, M2). Until the person
/// chooses "Trust the new certificate" the server is refused, so a man in the
/// middle with his own certificate gets nothing. Returns true when trusted.
Future<bool> confirmCertificateChange(
  BuildContext context,
  CertificateChange change,
  ServerCertificateTrust trust,
) async {
  final l10n = AppLocalizations.of(context);
  final result = await showDialog<bool>(
    context: context,
    useRootNavigator: true,
    builder: (ctx) => AlertDialog.adaptive(
      title: Text(l10n.certificateChangedTitle),
      content: Text(l10n.certificateChangedBody(change.host)),
      actions: [
        adaptiveDialogAction(
          onPressed: () => Navigator.of(ctx).pop(false),
          isDefault: true,
          autofocus: true,
          child: Text(l10n.certificateChangedNotNow),
        ),
        adaptiveDialogAction(
          onPressed: () => Navigator.of(ctx).pop(true),
          isDestructive: true,
          child: Text(l10n.certificateChangedTrust),
        ),
      ],
    ),
  );
  if (result == true) {
    trust.trustNew(change);
    return true;
  }
  trust.dismiss(change);
  return false;
}
