part of '../settings_side_panel.dart';

/// Shows the privacy policy's words in the app: the Apple TV's way to it (no
/// browser), and the fallback on any device that could not open the page.
/// The words are store/privacy.md's, the same as the published page
/// (lib/legal/privacy_policy.dart); nothing is fetched.
class _PrivacyPolicyScreen extends StatefulWidget {
  const _PrivacyPolicyScreen();

  @override
  State<_PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<_PrivacyPolicyScreen> {
  final _scrollController = ScrollController();
  final _scrollFocusNode = NamedFocusNode(debugLabel: 'PrivacyPolicyScroll');

  @override
  void dispose() {
    _scrollController.dispose();
    _scrollFocusNode.dispose();
    super.dispose();
  }

  KeyEventResult _onScrollKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (!_scrollController.hasClients) return KeyEventResult.ignored;

    const delta = 120.0;
    if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
      _scrollBy(delta);
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
      _scrollBy(-delta);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _scrollBy(double delta) {
    final position = _scrollController.position;
    final target = (position.pixels + delta).clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );
    _scrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final blocks = PrivacyPolicyText.children(context);
    return RequestInitialFocus(
      targetNode: PlatformDetection.isTV ? _scrollFocusNode : null,
      child: Scaffold(
        appBar: buildSettingsAppBar(context, Text(l10n.settingsPrivacyPolicy)),
        body: Focus(
          focusNode: _scrollFocusNode,
          onKeyEvent: _onScrollKey,
          child: Scrollbar(
            controller: _scrollController,
            thumbVisibility: true,
            child: ListView.builder(
              controller: _scrollController,
              // Room on the right for the scrollbar, which stands inside the
              // screen's safe area: on the Apple TV that is the overscan
              // inset, so the thumb sat over the ends of the lines (first
              // run, 2026-11-09).
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                MediaQuery.paddingOf(context).right + 24,
                24,
              ),
              itemCount: blocks.length,
              itemBuilder: (context, index) => blocks[index],
            ),
          ),
        ),
      ),
    );
  }
}
