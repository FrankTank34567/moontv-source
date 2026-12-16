import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../l10n/app_localizations.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/platform_detection.dart';
import '../livetv/widgets/recording_manager_theme.dart' show scaledForText;
import 'search_screen.dart' show SearchQueryBox;

/// A library's search box: the top row's Search, in the same box, opened on
/// that library.
///
/// the owner, 2026-10-17: "Library search bars don't work", then "The library
/// search bars should match the universal search style and format from the
/// top row." The library used to draw a search field of its own
/// (LocalSearchField) that filtered the grid in place. It matched Jellyfin's
/// sort name only, so "the yard" or "iron man 2" found nothing, and on Apple
/// TV it took the whole screen with the system keyboard and showed nothing
/// until that was closed. This is the universal search's own glass box
/// ([SearchQueryBox]) with the words the search screen puts in it; Select or
/// a tap opens that screen scoped to the library ([onOpen]), with its keys
/// down the left, its microphone, and results as you type.
class SearchEntryBox extends StatefulWidget {
  const SearchEntryBox({
    super.key,
    required this.focusNode,
    required this.onOpen,
    this.onTvKeyEvent,
  });

  final FocusNode focusNode;

  /// Opens the search screen on this library.
  final VoidCallback onOpen;

  /// The remote's other presses (the screen decides where Down and Up go).
  final FocusOnKeyEventCallback? onTvKeyEvent;

  @override
  State<SearchEntryBox> createState() => _SearchEntryBoxState();
}

class _SearchEntryBoxState extends State<SearchEntryBox> {
  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(_onFocusChanged);
  }

  @override
  void didUpdateWidget(SearchEntryBox oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      oldWidget.focusNode.removeListener(_onFocusChanged);
      widget.focusNode.addListener(_onFocusChanged);
    }
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_onFocusChanged);
    super.dispose();
  }

  void _onFocusChanged() {
    if (mounted) setState(() {});
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event.isActionable && event.logicalKey.isSelectKey) {
      widget.onOpen();
      return KeyEventResult.handled;
    }
    return widget.onTvKeyEvent?.call(node, event) ?? KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hint = l10n.searchThisLibrary;
    final usesDpad = PlatformDetection.isTV || PlatformDetection.useDesktopUi;
    final focused = usesDpad && widget.focusNode.hasFocus;
    final foreground = AppColorScheme.onSurface;
    return Semantics(
      button: true,
      label: hint,
      child: Focus(
        focusNode: widget.focusNode,
        onKeyEvent: _onKey,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onOpen,
          child: SearchQueryBox(
            focused: focused,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.spaceLg,
                vertical: AppSpacing.spaceMd,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.search,
                    color: focused
                        ? foreground
                        : foreground.withValues(alpha: 0.7),
                    size: scaledForText(context, AppTypography.fontSize2xl),
                  ),
                  const SizedBox(width: AppSpacing.spaceMd),
                  Expanded(
                    child: ExcludeSemantics(
                      child: Text(
                        hint,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: foreground.withValues(alpha: 0.5),
                          fontSize: AppTypography.fontSizeXl,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
