import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../l10n/app_localizations.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../../data/viewmodels/unified_search_view_model.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/focus/focusable_wrapper.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../livetv/widgets/live_tv_section_scaffold.dart';
import 'guide_regions.dart';
import 'search_ground.dart';
import 'unified_result_row.dart';
import '../../../util/focus/named_focus_node.dart';

/// The "Never a Dead End" screen: search text goes in, and there is always something
/// to do with the answer -- never a bare "no results". Reached from the main
/// [SearchScreen]'s empty-results state via a "Watch for this" button
/// (see search_screen.dart's `SearchState.ready when results.isEmpty` branch).
///
/// Three-screen flow from the design doc, collapsed into one widget with local state
/// (Section 03 "The flow, screen by screen"):
///   1. Results, bucketed into three fixed rows (On now & coming up / In your library /
///      Not available yet) -- the last row is always present, even when the first two
///      have real hits, so the standing-rule gesture is one consistent thing a user
///      learns once rather than a failure-only special case.
///   2. Tapping a result opens an action picker (a dialog here, not a separate route --
///      simpler focus handling for a first pass, revisit if it feels cramped on an
///      actual TV).
///   3. A single plain-language confirmation with one button, worded from the result's
///      own `coverage` field so it never overpromises what can actually be recorded.
///
/// TODO (deliberately not implemented here): the "Watch now" action from the design's
/// Screen 2. A plugin search result carries a channel name/number and TVHeadend event
/// id, not a Jellyfin PlayableItem id, so wiring real playback from here would mean
/// guessing at an internal Jellyfin channel-id resolution path this pass couldn't
/// verify against a live server. Shown as an informational "on now" label instead of a
/// button; use the existing Live TV guide to actually tune in for now.
class UnifiedSearchActionScreen extends StatefulWidget {
  final String initialQuery;

  const UnifiedSearchActionScreen({super.key, required this.initialQuery});

  @override
  State<UnifiedSearchActionScreen> createState() =>
      _UnifiedSearchActionScreenState();
}

class _UnifiedSearchActionScreenState extends State<UnifiedSearchActionScreen> {
  /// One spacing rhythm for the screen instead of a fresh number per block.
  /// The gutter is the one every Live TV section screen lays its rows against,
  /// so this screen and the Recording Manager line up down the same edge.
  static const double _gutter = recordingSectionGutter;
  static const double _sectionGap = AppSpacing.spaceXl;
  static const double _rowRadius = kUnifiedRowRadius;

  late final UnifiedSearchViewModel _vm;

  /// The first result card. The back control is a reachable traversal stop but
  /// never the landing spot -- the screen's content keeps initial focus.
  final FocusNode _firstResultFocusNode =
      NamedFocusNode(debugLabel: 'UnifiedSearchResult:0');

  @override
  void initState() {
    super.initState();
    final client = GetIt.instance<MediaServerClient>();
    _vm = UnifiedSearchViewModel(UnifiedSearchRepository(client));
    _vm.addListener(_onChanged);
    _vm.search(widget.initialQuery);
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _vm.removeListener(_onChanged);
    _vm.dispose();
    _firstResultFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The shell the Recording Manager, Suggestions, Recordings and Schedule
    // already share, used directly rather than copied. This screen is a pushed
    // route with a title and one back control, which is exactly what that
    // shell is, so it gets the header, the ground and the scrim for free: over
    // a playing channel the picture stays and is dimmed, with nothing playing
    // the home screen's blurred backdrop, with backdrops off the theme's flat
    // field. It used to be a Scaffold on AppColorScheme.background with
    // nothing behind it at all, which on the television is flat black.
    //
    // (The main SearchScreen cannot use this shell: it is a top-level
    // destination inside NavigationLayout and already has its own back
    // control, so it takes the ground alone, through SearchGround.)
    return LiveTvSectionScaffold(
      title: '"${widget.initialQuery}"',
      body: RequestInitialFocus(
        targetNode: _firstResultFocusNode,
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    switch (_vm.state) {
      case UnifiedSearchState.idle:
      case UnifiedSearchState.loading:
        return Center(
          child: CircularProgressIndicator(color: AppColorScheme.accent),
        );
      case UnifiedSearchState.unavailable:
        // TODO(l10n) -- this screen is plain English throughout; match it.
        // Standing rule 13: it used to read "This server doesn't have the
        // search-and-record feature installed yet.", which handed the
        // household a server and a feature name. Say what they cannot do
        // here, and leave the machinery out.
        return _buildMessage(
          AppLocalizations.of(context).watchForNotAvailable,
        );
      case UnifiedSearchState.error:
        return _buildMessage(AppLocalizations.of(context).watchForSomethingWrong);
      case UnifiedSearchState.ready:
        return _buildResults();
    }
  }

  Widget _buildMessage(String text) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.space2xl),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColorScheme.onSurface.withValues(alpha: 0.7),
            fontSize: AppTypography.fontSizeLg,
            height: 1.35,
          ),
        ),
      ),
    );
  }

  Widget _buildResults() {
    final scheduled = _vm.results.where((r) => r.startUtc != null).toList();
    final library = _vm.results
        .where((r) => r.startUtc == null && r.source == UnifiedResultSource.jellyfinLibrary)
        .toList();
    final other = _vm.results
        .where((r) => r.startUtc == null && r.source != UnifiedResultSource.jellyfinLibrary)
        .toList();
    final offer = _vm.standingRuleOffer;

    // Whichever row comes first is the screen's landing focus, so the back
    // control in the app bar stays a reachable traversal stop without becoming
    // the thing a remote lands on.
    final firstResult = scheduled.isNotEmpty
        ? scheduled.first
        : library.isNotEmpty
            ? library.first
            : other.isNotEmpty
                ? other.first
                : null;

    return ListView(
      padding: const EdgeInsets.symmetric(
        vertical: _sectionGap,
        horizontal: _gutter,
      ),
      children: [
        if (scheduled.isNotEmpty)
          _buildSection(AppLocalizations.of(context).watchForOnNowComingUp, scheduled, firstResult),
        if (library.isNotEmpty)
          _buildSection(
            AppLocalizations.of(context).watchForInYourLibrary,
            library,
            firstResult,
            withRuleAbove: scheduled.isNotEmpty,
          ),
        if (other.isNotEmpty)
          _buildSection(
            AppLocalizations.of(context).watchForElsewhere,
            other,
            firstResult,
            withRuleAbove: scheduled.isNotEmpty || library.isNotEmpty,
          ),
        _buildStandingRuleRow(offer, claimsInitialFocus: firstResult == null),
      ],
    );
  }

  Widget _buildSection(
    String title,
    List<UnifiedSearchResult> items,
    UnifiedSearchResult? firstResult, {
    bool withRuleAbove = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: _sectionGap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The same band heading the On TV list uses, so a section title is
          // one thing in this app rather than two.
          SearchRegionHeading(label: title, withRuleAbove: withRuleAbove),
          ...items.map(
            (r) => UnifiedResultRow(
              result: r,
              focusNode:
                  identical(r, firstResult) ? _firstResultFocusNode : null,
              onTap: () => _openActions(r),
            ),
          ),
        ],
      ),
    );
  }

  /// Section 03's one non-obvious decision: this row is always present, whatever else
  /// was found, and it always holds the same single card: "Watch for X".
  Widget _buildStandingRuleRow(
    UnifiedSearchResult? offer, {
    required bool claimsInitialFocus,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.spaceSm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // TODO(l10n)
          SearchRegionHeading(
            label: AppLocalizations.of(context).watchForNotAvailableYet,
            withRuleAbove: true,
          ),
          if (offer == null)
            Text(
              // TIVO-DESIGN-PRINCIPLES.md §3b: "nothing yet" is patience, not a
              // refusal, and never a sentence about server configuration.
              //
              // It used to finish "this server isn't set up to record from an
              // antenna", which stopped being true when standing rules stopped
              // being an aerial-only thing: a rule written today records over
              // the air first and from the internet when the aerial does not
              // carry it. It also explained a box to somebody who only wanted
              // to watch television (STANDING-RULES 13).
              // TODO(l10n)
              AppLocalizations.of(context).watchForNothingYet,
              style: TextStyle(
                color: AppColorScheme.onSurface.withValues(alpha: 0.6),
                fontSize: AppTypography.fontSizeMd,
                height: 1.35,
              ),
            )
          else
            _StandingRuleCard(
              query: widget.initialQuery,
              focusNode: claimsInitialFocus ? _firstResultFocusNode : null,
              onTap: () => _confirmStandingRule(offer),
            ),
        ],
      ),
    );
  }

  Future<void> _openActions(UnifiedSearchResult result) =>
      showUnifiedResultActions(context: context, viewModel: _vm, result: result);

  Future<void> _confirmStandingRule(UnifiedSearchResult offer) async {
    final confirmed = await showFocusRestoringDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        backgroundColor: AppColorScheme.surface,
        title: Text(
          AppLocalizations.of(context).watchForThisQuestion,
          style: TextStyle(color: AppColorScheme.onSurface),
        ),
        content: Text(
          UnifiedSearchViewModel.coverageMessage(offer.coverage, widget.initialQuery),
          style: TextStyle(
          color: AppColorScheme.onSurface.withValues(alpha: 0.8),
        ),
        ),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(AppLocalizations.of(context).rescanNotNow),
          ),
          adaptiveDialogAction(
            isDefault: true,
            onPressed: () => Navigator.of(ctx).pop(true),
            // A verb that says what the press does, not "OK".
            child: Text(AppLocalizations.of(context).watchForItAction),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    final ok = await _vm.recordStandingRule();
    if (!mounted) return;
    _showConfirmation(ok);
  }

  void _showConfirmation(bool ok) =>
      showUnifiedActionConfirmation(context: context, viewModel: _vm, ok: ok);
}

class _StandingRuleCard extends StatelessWidget {
  final String query;
  final FocusNode? focusNode;
  final VoidCallback onTap;

  const _StandingRuleCard({
    required this.query,
    required this.onTap,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    final label = AppLocalizations.of(context).watchForQuery(query);
    return FocusableWrapper(
      focusNode: focusNode,
      onSelect: onTap,
      autoScroll: true,
      disableScale: !searchExpandOnFocus(context),
      borderRadius: _UnifiedSearchActionScreenState._rowRadius,
      semanticLabel: label,
      child: searchSurface(
        context,
        cornerRadius: _UnifiedSearchActionScreenState._rowRadius,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.spaceLg,
            vertical: AppSpacing.spaceLg,
          ),
          child: Text(
            label,
            style: TextStyle(
              color: AppColorScheme.onSurface,
              fontSize: AppTypography.fontSizeLg,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
