import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/app_localizations.dart';
import '../../util/platform_detection.dart';
import '../../util/source_code.dart';
import 'focus/focusable_wrapper.dart';
import 'track_selector_dialog.dart';

// The donation dialog that used to live here pointed at upstream's
// buymeacoffee page. This is a private build for the households; there is
// nobody to donate to and sending a viewer to a stranger's tip jar is
// wrong, so the row and the dialog are gone rather than renamed.

/// What the About screen's "Source Code" row opens.
///
/// This app is GPL-3.0-or-later (see LICENSE and NOTICE at the repo root). The
/// dialog names the licence, says where the complete source is
/// ([kSourceCodeUrl], one tag per App Store build) and points at the Licenses
/// row, where the full text is bundled.
///
/// History: it once said the source "is available from the person who set up
/// this TV", which was true for a hand-installed household build and wrong for
/// anyone installing from the App Store. the owner decided on 2026-11-09 that the
/// app carried no source offer at all ("9 no"); that is superseded by his
/// 2026-11-16 decision to publish a clean source copy, so the notice now
/// names the public repository. The words still work offline: the address
/// is printed, and the Apple TV shows it as a code to scan.
// TODO(l10n): plain English until the About screen strings are revisited.
const String kSourceCodeNotice =
    'Moon TV is free software, licensed under the GNU General Public License '
    'version 3 or (at your option) any later version. Its complete source '
    'code is published at $kSourceCodeUrl, where each App Store version is '
    'tagged $kSourceTagPrefix followed by its build number. The full licence, '
    'and the licences of everything Moon TV is built with, are under Licenses '
    'in this menu.';

Future<void> showSourceAvailabilityDialog(BuildContext context) {
  final notice = Text(
    kSourceCodeNotice,
    style: TextStyle(
      fontSize: 15,
      height: 1.4,
      color: AppColorScheme.onSurface.withValues(alpha: 0.85),
    ),
  );
  return showStyledPlayerDialog<void>(
    context,
    title: AppLocalizations.of(context).sourceCode,
    // Wide enough on the television for the words and the code side by side.
    maxWidth: PlatformDetection.isTV ? 720 : 440,
    builder: (ctx) => SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
      child: PlatformDetection.isTV
          // The television has no browser: the address as a code to scan.
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: notice),
                const SizedBox(width: 24),
                const _LinkCode(url: kSourceCodeUrl),
              ],
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                notice,
                const SizedBox(height: 8),
                FocusableWrapper(
                  onSelect: () => launchUrl(
                    Uri.parse(kSourceCodeUrl),
                    mode: LaunchMode.externalApplication,
                  ),
                  semanticLabel: AppLocalizations.of(ctx).openLink,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        Icon(
                          Icons.open_in_browser,
                          size: 22,
                          color:
                              AppColorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          AppLocalizations.of(ctx).openLink,
                          style: TextStyle(
                            fontSize: 15,
                            color: AppColorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    ),
    showCancel: true,
    glassFrame: true,
  );
}

/// [url] as a QR code on a light plate, for a screen with no browser.
class _LinkCode extends StatelessWidget {
  const _LinkCode({required this.url});

  final String url;

  @override
  Widget build(BuildContext context) => Semantics(
    image: true,
    label: AppLocalizations.of(context).scanWithYourPhone,
    value: url,
    child: Container(
      decoration: BoxDecoration(
        color: AppColorScheme.onSurface,
        borderRadius: AppRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: QrImageView(
        data: url,
        version: QrVersions.auto,
        size: 140,
        backgroundColor: AppColorScheme.onSurface,
        eyeStyle: QrEyeStyle(
          eyeShape: QrEyeShape.square,
          color: AppColorScheme.background,
        ),
        dataModuleStyle: QrDataModuleStyle(
          dataModuleShape: QrDataModuleShape.square,
          color: AppColorScheme.background,
        ),
      ),
    ),
  );
}

Future<void> showQrOrLaunch(
  BuildContext context, {
  required String url,
  required String title,
}) async {
  if (!PlatformDetection.isTV) {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    return;
  }

  final choice = await showStyledPlayerDialog<String>(
    context,
    title: title,
    builder: (ctx) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 8),
        Semantics(
          image: true,
          label: AppLocalizations.of(ctx).scanWithYourPhone,
          value: url,
          child: Container(
            decoration: BoxDecoration(
              color: AppColorScheme.onSurface,
              borderRadius: AppRadius.circular(12),
            ),
            padding: const EdgeInsets.all(12),
            child: QrImageView(
              data: url,
              version: QrVersions.auto,
              size: 180,
              backgroundColor: AppColorScheme.onSurface,
              eyeStyle: QrEyeStyle(
                eyeShape: QrEyeShape.square,
                color: AppColorScheme.background,
              ),
              dataModuleStyle: QrDataModuleStyle(
                dataModuleShape: QrDataModuleShape.square,
                color: AppColorScheme.background,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          AppLocalizations.of(ctx).scanWithYourPhone,
          style: TextStyle(
            color: AppColorScheme.onSurface.withValues(alpha: 0.7),
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          url,
          style: TextStyle(
            color: AppColorScheme.onSurface.withValues(alpha: 0.54),
            fontSize: 11,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        FocusableWrapper(
          onSelect: () => Navigator.of(ctx).pop('open'),
          semanticLabel: AppLocalizations.of(ctx).openLink,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: Row(
              children: [
                Icon(
                  Icons.open_in_browser,
                  size: 22,
                  color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                ),
                const SizedBox(width: 16),
                Text(
                  AppLocalizations.of(ctx).openLink,
                  style: TextStyle(
                    fontSize: 15,
                    color: AppColorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
    showCancel: true,
    glassFrame: true,
  );

  if (choice == 'open') {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }
}
