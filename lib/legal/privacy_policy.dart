import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../util/platform_detection.dart';
import 'privacy_policy_text.g.dart';

export 'privacy_policy_text.g.dart' show kPrivacyPolicyMarkdown;

/// Where the privacy policy is published. App Store Connect's Privacy Policy
/// URL field must name the same page. To move it, change this one line (and
/// the support link at the end of store/privacy.md if that moves too).
const String kPrivacyPolicyUrl =
    'https://franktank34567.github.io/moontv-support/privacy.html';

/// Whether this device opens the published page rather than showing the text
/// in the app. A television has no browser, so the Apple TV (and any TV
/// build) shows the words itself; every other platform opens the page.
bool get privacyPolicyOpensPage => !PlatformDetection.isTV;

/// One block of the policy: the title, a heading, or a paragraph.
enum PrivacyBlockKind { title, heading, paragraph }

typedef PrivacyBlock = ({PrivacyBlockKind kind, String text});

/// The policy split into blocks, from the same small markdown the published
/// page is made from ("# " title, "## " headings, blank-line paragraphs).
List<PrivacyBlock> privacyPolicyBlocks([String source = kPrivacyPolicyMarkdown]) {
  final out = <PrivacyBlock>[];
  for (final raw in source.trim().split(RegExp(r'\n\s*\n'))) {
    final block = raw.trim();
    if (block.isEmpty) continue;
    if (block.startsWith('# ')) {
      out.add((kind: PrivacyBlockKind.title, text: block.substring(2).trim()));
    } else if (block.startsWith('## ')) {
      out.add((kind: PrivacyBlockKind.heading, text: block.substring(3).trim()));
    } else {
      out.add((
        kind: PrivacyBlockKind.paragraph,
        text: block.split(RegExp(r'\s+')).join(' '),
      ));
    }
  }
  return out;
}

/// Opens the published policy in an in-app browser sheet. Returns false when
/// it could not be opened (no browser, no network handler); the caller then
/// shows the same words in the app.
Future<bool> openPrivacyPolicyPage() async {
  try {
    return await launchUrl(
      Uri.parse(kPrivacyPolicyUrl),
      mode: LaunchMode.inAppBrowserView,
    );
  } catch (_) {
    return false;
  }
}

/// The policy's words as widgets, for the screen that shows them in the app.
class PrivacyPolicyText extends StatelessWidget {
  const PrivacyPolicyText({super.key, this.includeTitle = false});

  /// The screen's own bar already names the policy, so the title block is
  /// left out unless asked for.
  final bool includeTitle;

  static List<Widget> children(BuildContext context, {bool includeTitle = false}) {
    final theme = Theme.of(context).textTheme;
    final widgets = <Widget>[];
    for (final block in privacyPolicyBlocks()) {
      switch (block.kind) {
        case PrivacyBlockKind.title:
          if (!includeTitle) continue;
          widgets.add(Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(block.text, style: theme.headlineSmall),
          ));
        case PrivacyBlockKind.heading:
          widgets.add(Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 8),
            child: Text(
              block.text,
              style: theme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
          ));
        case PrivacyBlockKind.paragraph:
          widgets.add(Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(block.text, style: const TextStyle(height: 1.45)),
          ));
      }
    }
    return widgets;
  }

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children(context, includeTitle: includeTitle),
      );
}
