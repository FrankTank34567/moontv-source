/// What the right-hand side of the search screen holds before a query exists.
///
/// the owner, 2026-09-13, on the restyled screen: *"it also highlights how the search
/// UI is not consistent with the rest of the App."* Two thirds of the screen
/// was black. Nothing else in this app presents empty space that size: home,
/// the guide and the Recording Manager all have something on them the moment
/// they open.
///
/// The fix is not a decorative filler. It is the two things the app already
/// knows about this household at the moment search opens:
///
///  * what they have looked for before ([SearchRecentChip]), which the app has
///    stored in `RecentSearchesStore` all along and never showed anyone; and
///  * what is on right now, which the search screen asks `RowDataSource` for
///    by the same call the home screen's "On Now" and "Worth a Look" rows use,
///    so they are literally the same cards from the same data.
///
/// The cards are built in `search_screen.dart` because they need the screen's
/// own `_resultItemCard`; only the chip lives here.
library;

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../widgets/focus/focusable_wrapper.dart';
import 'search_ground.dart';

/// One previous search, as a focusable pill.
///
/// A pill rather than a card because it is a word, not a thing: there is no
/// artwork for "lions". It is drawn on [searchResultSurface] at
/// [kSearchPillRadius], which is the query box's own shape, so a past query
/// and the current one read as the same kind of object. On the Liquid Glass
/// look it is a result, not a control, so a plain surface (decision D2).
class SearchRecentChip extends StatelessWidget {
  final String query;
  final FocusNode? focusNode;
  final VoidCallback onSelect;
  final KeyEventResult Function(FocusNode, KeyEvent)? onKeyEvent;

  const SearchRecentChip({
    super.key,
    required this.query,
    required this.onSelect,
    this.focusNode,
    this.onKeyEvent,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        right: AppSpacing.spaceSm,
        bottom: AppSpacing.spaceSm,
      ),
      child: FocusableWrapper(
        focusNode: focusNode,
        onSelect: onSelect,
        onKeyEvent: onKeyEvent,
        autoScroll: true,
        disableScale: !searchExpandOnFocus(context),
        borderRadius: kSearchPillRadius,
        semanticLabel: query,
        child: searchResultSurface(
          context,
          cornerRadius: kSearchPillRadius,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.spaceLg,
              vertical: AppSpacing.spaceMd,
            ),
            child: Text(
              query,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColorScheme.onSurface,
                fontSize: AppTypography.fontSizeLg,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
