import 'package:flutter/material.dart';
import '../epg/epg_genre.dart';
import '../epg/widgets/epg_filter_rail.dart' show GuideKindDot;
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../widgets/adaptive/adaptive_glass.dart';
import '../../../widgets/focus/focusable_wrapper.dart';
import '../../search/tv_search_keyboard.dart';
import '../channel_display_name.dart';
import '../overlay/live_overlay_constants.dart';
import '../widgets/live_tv_section_scaffold.dart' show LiveTvRowLift;
import 'guide_key.dart';
import 'guide_lineup.dart';
import '../../../../util/focus/named_focus_node.dart';

/// The left-edge panel the guide opens when Left is pressed from the channel
/// column: direct dial, search by name, the channels this household watches,
/// and which slice of the lineup the guide is showing.
///
/// WHY THIS EXISTS
///
/// 851 channels. Scrolling is bounded now (the proportional tier crosses any
/// lineup in about seven seconds) but seven seconds is still seven seconds,
/// and a viewer who knows they want 1234 should not have to travel at all.
/// The owner asked for it in these words: "it also needs some sort of clear
/// press left all the way to get a direct dial or search while in the guide
/// type feature". Left from the leftmost column is a dead press today, which
/// makes it free, and "further left than the leftmost thing" is a gesture
/// with an obvious meaning.
///
/// WHAT IT IS NOT
///
/// Not a screen. Design principles §7 rule 2: no modes, shallow hierarchy.
/// The guide stays where it was underneath, the panel is a strip over its
/// left edge, one press of Back closes it, and focus returns to the exact
/// cell it came from. Someone who presses Left by accident loses nothing.
///
/// THE ORDER, and why
///
///  0. **What the marks mean** -- the guide's key (the owner, 2026-11-08: "the
///     guide also needs a small legend/key that shows what all the symbols
///     on the guide mean"). Select shows it beside the panel; Back, Select
///     again, or moving off the row puts it away. Nothing in it takes the
///     ring, so it can never hold the remote. At the top, above Showing, so
///     Showing stays one press up from where the panel opens.
///  1. **Showing** -- one row naming the current filter. First because it is
///     status before it is a control: a viewer who has landed in a filtered
///     guide needs to be told so, at the top, in words. Its list holds every
///     choice the phone's chips offer (Sports, Movies, Series, News, Kids,
///     Premiere, Favorites) and the two ways of picking channels only the
///     television has room to name.
///  2. **The numbers.** First of the three ways to jump, because a channel
///     number is what someone actually knows. Entry builds up as digits are
///     pressed and jumps the moment only one channel still matches.
///  3. **By name**, collapsed to a single row until asked for, expanding in
///     place into the same compact keyboard the search screen uses.
///  4. **Recent** -- the handful this household watches. For most viewing
///     this is the whole answer.
///
/// Restraint (§7 rule 3) is why the filter list stays folded under one row
/// until asked for, why "recent" is capped at five, and why there is no
/// configuration anywhere in here.
///
/// HOW IT LOOKS (glass audit Part 1 section 5 item 5, batch W1-F)
///
/// The panel is a glass pane: a real blur of the guide beside it when nothing
/// is playing behind the guide, and the zero-blur sheen pane when the live
/// picture is ([overVideo]; no blur goes over the video until the device
/// check, decision R3). Near-opaque under Reduce Transparency, the high
/// contrast scrim under Increase Contrast. It was a flat 94% black strip.
///
/// Keys and rows lift and light, with the ring only when the viewer asked for
/// one, in their own colour. The lift is capped ([LiveTvRowLift]) so a row as
/// wide as the panel never reaches the panel's edge, it follows Card Focus
/// Expansion, and it arrives in one frame under Reduce Motion. They used to
/// be told `disableScale: true` and did not lift at all.
class GuideJumpPanel extends StatefulWidget {
  /// The whole lineup, unfiltered: a number typed in here must find its
  /// channel even when the current filter would have hidden it.
  final List<GuideChannel> channels;

  final GuideFilter filter;
  final ValueChanged<GuideFilter> onFilterChanged;

  /// The one sport the Sports filter is narrowed to, null for all of them.
  final GuideSport? sport;

  /// The sports on in the guide's loaded hours, with how many of each
  /// ([LiveTvGuideViewModel.sportsInGuide]): what Sports opens to, under
  /// "All sports".
  final List<GuideSportCount> sports;

  /// Narrow Sports to one sport, or null for all of them. Without it Sports
  /// is one choice, as it always was.
  final ValueChanged<GuideSport?>? onSportChanged;

  /// Channel ids, most recent first. Ids that are no longer in the lineup are
  /// skipped rather than shown as dead rows.
  final List<String> recentChannelIds;

  /// Go to this channel and close. The guide decides what "go to" means:
  /// focus the row, or tune it.
  final ValueChanged<GuideChannel> onJumpToChannel;

  /// Close and put focus back where it came from.
  final VoidCallback onClose;

  /// True when the live picture may be playing behind the guide, which pins
  /// the pane to the zero-blur sheen tier (see [adaptiveGlass]). Defaults to
  /// true, the safe answer when a caller does not know.
  final bool overVideo;

  /// Whether the "Showing" row is there. Off where the panel is only for
  /// finding a channel and there is no filter to show (Settings > Live TV >
  /// Channels, whose lists are always the whole lineup).
  final bool showFilter;

  /// Whether the "What the marks mean" row is there. Only over the guide,
  /// whose marks it explains; with [cellsGlassLook] saying which look the
  /// guide's cells are drawn in.
  final bool showKey;
  final bool cellsGlassLook;

  const GuideJumpPanel({
    super.key,
    required this.channels,
    required this.filter,
    required this.onFilterChanged,
    this.sport,
    this.sports = const <GuideSportCount>[],
    this.onSportChanged,
    required this.recentChannelIds,
    required this.onJumpToChannel,
    required this.onClose,
    this.overVideo = true,
    this.showFilter = true,
    this.showKey = false,
    this.cellsGlassLook = true,
  });

  /// The key as it shows beside the panel.
  static const Key keyCardKey = ValueKey<String>('guide-jump-key-card');

  /// How far a focused row or key may grow past each of its edges: inside
  /// the panel's 16 pt inset, and inside the 8 pt gap between keys.
  static const double liftRoom = 6;

  /// Pad keys, reading order. `.` is there because antenna numbers are
  /// `major.minor`; a viewer who does not use it still finds N.1 by typing N1.
  static const List<String> padKeys = <String>[
    '1', '2', '3', //
    '4', '5', '6', //
    '7', '8', '9', //
    '.', '0', '<', //
  ];

  static const int padColumns = 3;

  /// Where focus lands when the panel opens: the top row's centre key.
  ///
  /// Every channel number in this lineup begins with 1, 2 or 3, so the first
  /// digit of anything the viewer wants is either under the cursor already or
  /// one press away.
  static const int initialPadIndex = 1;

  @override
  State<GuideJumpPanel> createState() => _GuideJumpPanelState();
}

class _GuideJumpPanelState extends State<GuideJumpPanel> {
  final ScrollController _scroll = ScrollController();

  /// The panel's own scope, so a focus change can be told apart from one
  /// anywhere else in the app.
  final FocusScopeNode _scopeNode = NamedFocusScopeNode(
    debugLabel: 'GuideJump',
  );

  /// Heading, field, matches and keyboard of the name search: kept on screen
  /// as one block while the viewer types (see [_revealFocused]).
  final GlobalKey _nameSectionKey = GlobalKey(
    debugLabel: 'GuideJump:nameSection',
  );

  final FocusNode _keyNode = NamedFocusNode(debugLabel: 'GuideJump:key');
  final FocusNode _filterNode = NamedFocusNode(debugLabel: 'GuideJump:filter');
  final List<FocusNode> _filterOptionNodes = [];

  /// The sports under Sports, keyed by sport (null is "All sports") rather
  /// than by place: the list fills in as the guide's batches land, and the
  /// ring stays on the sport it is on while rows arrive above it.
  final Map<GuideSport?, FocusNode> _sportNodes = {};
  final List<FocusNode> _padNodes = [];
  final FocusNode _goNode = NamedFocusNode(debugLabel: 'GuideJump:go');
  final FocusNode _nameNode = NamedFocusNode(debugLabel: 'GuideJump:name');
  final List<FocusNode> _keyboardNodes = [];
  final List<FocusNode> _nameMatchNodes = [];
  final List<FocusNode> _recentNodes = [];

  bool _keyShown = false;
  bool _filterExpanded = false;

  /// Whether Sports is open to its sports, inside the open filter list.
  bool _sportsOpen = false;
  bool _nameExpanded = false;
  String _numberEntry = '';
  String _nameEntry = '';

  List<GuideFilter> get _filters => kGuidePanelFilters;

  @override
  void initState() {
    super.initState();
    for (var i = 0; i < _filters.length; i++) {
      _filterOptionNodes.add(NamedFocusNode(debugLabel: 'GuideJump:filter$i'));
    }
    for (var i = 0; i < GuideJumpPanel.padKeys.length; i++) {
      _padNodes.add(NamedFocusNode(debugLabel: 'GuideJump:pad$i'));
    }
    for (var i = 0; i < TvSearchKeyboard.keyCount; i++) {
      _keyboardNodes.add(NamedFocusNode(debugLabel: 'GuideJump:key$i'));
    }
    for (var i = 0; i < GuideLayoutConstants.jumpPanelNameMatchLimit; i++) {
      _nameMatchNodes.add(NamedFocusNode(debugLabel: 'GuideJump:match$i'));
    }
    for (var i = 0; i < GuideLayoutConstants.jumpPanelRecentLimit; i++) {
      _recentNodes.add(NamedFocusNode(debugLabel: 'GuideJump:recent$i'));
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _padNodes[GuideJumpPanel.initialPadIndex].requestFocus();
    });
    FocusManager.instance.addListener(_onPrimaryFocusChange);
    _keyNode.addListener(_onKeyNodeFocus);
  }

  /// The key belongs to its row: it goes away when the ring leaves the row,
  /// so it is never left over the guide with nothing on screen owning it.
  void _onKeyNodeFocus() {
    if (!_keyNode.hasFocus && _keyShown && mounted) {
      setState(() => _keyShown = false);
    }
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_onPrimaryFocusChange);
    _scroll.dispose();
    _scopeNode.dispose();
    _keyNode.removeListener(_onKeyNodeFocus);
    _keyNode.dispose();
    _filterNode.dispose();
    for (final node in [
      ..._filterOptionNodes,
      ..._sportNodes.values,
      ..._padNodes,
      _goNode,
      _nameNode,
      ..._keyboardNodes,
      ..._nameMatchNodes,
      ..._recentNodes,
    ]) {
      node.dispose();
    }
    super.dispose();
  }

  // ------------------------------------------------------------------
  // Data
  // ------------------------------------------------------------------

  List<GuideChannel> get _numberMatches =>
      GuideChannelNumberQuery.matches(widget.channels, _numberEntry);

  List<GuideChannel> get _nameMatches => GuideChannelNameQuery.matches(
    widget.channels,
    _nameEntry,
    limit: GuideLayoutConstants.jumpPanelNameMatchLimit,
  );

  List<GuideChannel> get _recentChannels {
    final byId = <String, GuideChannel>{
      for (final channel in widget.channels) channel.id: channel,
    };
    final out = <GuideChannel>[];
    for (final id in widget.recentChannelIds) {
      final channel = byId[id];
      if (channel == null) continue;
      out.add(channel);
      if (out.length >= GuideLayoutConstants.jumpPanelRecentLimit) break;
    }
    return out;
  }

  // ------------------------------------------------------------------
  // Actions
  // ------------------------------------------------------------------

  void _jump(GuideChannel channel) {
    widget.onJumpToChannel(channel);
  }

  void _appendDigit(String digit) {
    setState(() => _numberEntry = '$_numberEntry$digit');
    final hit = GuideChannelNumberQuery.unambiguousMatch(
      widget.channels,
      _numberEntry,
    );
    if (hit != null) _jump(hit);
  }

  void _backspaceDigit() {
    if (_numberEntry.isEmpty) return;
    setState(
      () => _numberEntry = _numberEntry.substring(0, _numberEntry.length - 1),
    );
  }

  void _commitNumber() {
    final hit = GuideChannelNumberQuery.bestMatch(
      widget.channels,
      _numberEntry,
    );
    if (hit != null) _jump(hit);
  }

  void _toggleFilterExpanded() {
    setState(() {
      _filterExpanded = !_filterExpanded;
      _sportsOpen = false;
    });
    if (_filterExpanded) {
      final index = _filters.indexOf(widget.filter);
      _focus(_filterOptionNodes[index < 0 ? 0 : index]);
    } else {
      _focus(_filterNode);
    }
  }

  bool get _hasSports => widget.onSportChanged != null;

  FocusNode _sportNode(GuideSport? sport) => _sportNodes.putIfAbsent(
    sport,
    () => NamedFocusNode(debugLabel: 'GuideJump:sport:${sport?.name ?? 'all'}'),
  );

  void _chooseFilter(GuideFilter filter) {
    // Sports opens to its sports first (the owner 2026-11-14: "lets you select
    // type of sport or all"): every sport is on at once, and the ring is on
    // the sport that is on, so one more press picks Football. Sports again
    // while it is open keeps every sport and closes the list.
    if (filter == GuideFilter.sports && _hasSports && !_sportsOpen) {
      final already = widget.filter == GuideFilter.sports;
      if (!already) widget.onFilterChanged(filter);
      setState(() => _sportsOpen = true);
      // A remembered sport with nothing on in these hours has no row: the
      // ring goes to "All sports" instead of nowhere.
      final listed =
          already && widget.sports.any((e) => e.sport == widget.sport);
      _focus(_sportNode(listed ? widget.sport : null));
      return;
    }
    widget.onFilterChanged(filter);
    setState(() {
      _filterExpanded = false;
      _sportsOpen = false;
    });
    _focus(_filterNode);
  }

  /// One sport, or every sport for null: chosen, and the list closes, the
  /// way choosing any filter closes it.
  void _chooseSport(GuideSport? sport) {
    widget.onSportChanged?.call(sport);
    setState(() {
      _filterExpanded = false;
      _sportsOpen = false;
    });
    _focus(_filterNode);
  }

  /// Back from the sports: every sport again, and the ring back on Sports.
  void _closeSports() {
    widget.onSportChanged?.call(null);
    setState(() => _sportsOpen = false);
    final index = _filters.indexOf(GuideFilter.sports);
    if (index >= 0) _focus(_filterOptionNodes[index]);
  }

  void _toggleNameExpanded() {
    setState(() {
      _nameExpanded = !_nameExpanded;
      if (!_nameExpanded) _nameEntry = '';
    });
    if (_nameExpanded) {
      _focus(_keyboardNodes[0]);
    } else {
      _focus(_nameNode);
    }
  }

  /// Back: close the innermost thing that is open, and only then the panel.
  /// Back always means exactly one step, everywhere (design principles §1).
  void _handleBack() {
    if (_keyShown) {
      setState(() => _keyShown = false);
      _focus(_keyNode);
      return;
    }
    if (_sportsOpen) {
      _closeSports();
      return;
    }
    if (_filterExpanded) {
      setState(() => _filterExpanded = false);
      _focus(_filterNode);
      return;
    }
    if (_nameExpanded) {
      setState(() {
        _nameExpanded = false;
        _nameEntry = '';
      });
      _focus(_nameNode);
      return;
    }
    widget.onClose();
  }

  void _focus(FocusNode node) {
    if (node.canRequestFocus) node.requestFocus();
  }

  // ------------------------------------------------------------------
  // Keeping the focus on screen
  // ------------------------------------------------------------------

  /// THE PANEL IS TALLER THAN THE SCREEN, AND NOTHING USED TO SCROLL IT.
  ///
  /// Every move inside the panel is an explicit `requestFocus` from a key
  /// handler, not Flutter's directional traversal, and only the traversal
  /// scrolls a focused widget into view. So with the name search open, the
  /// keyboard sat below the bottom of a 744 pt Apple TV canvas and the ring
  /// went down into keys nobody could see (the owner 2026-10-16: "it doesn't
  /// scroll, so when searching by name, the keyboard goes off the screen").
  /// Now every focus change inside the panel scrolls the focused thing into
  /// view, and while the name search is open the whole search block (its
  /// heading, the typed text, the matches and the keyboard) is lifted to the
  /// top together whenever it fits, so the field stays in sight while typing.
  void _onPrimaryFocusChange() {
    final primary = FocusManager.instance.primaryFocus;
    if (primary == null || !mounted) return;
    if (!primary.ancestors.contains(_scopeNode)) return;
    // After layout: opening the name search changes the panel's height in
    // the same frame the focus moves.
    WidgetsBinding.instance.addPostFrameCallback((_) => _revealFocused());
  }

  void _revealFocused() {
    if (!mounted || !_scroll.hasClients) return;
    final primary = FocusManager.instance.primaryFocus;
    final context = primary?.context;
    if (primary == null || context == null) return;
    if (!primary.ancestors.contains(_scopeNode)) return;
    final section = _nameSectionKey.currentContext;
    final inNameSearch =
        _nameExpanded &&
        (identical(primary, _nameNode) ||
            _keyboardNodes.contains(primary) ||
            _nameMatchNodes.contains(primary));
    if (inNameSearch && section != null) {
      final box = section.findRenderObject();
      if (box is RenderBox &&
          box.hasSize &&
          box.size.height <= _scroll.position.viewportDimension) {
        Scrollable.ensureVisible(section);
        return;
      }
    }
    // One of the two only ever moves anything: the first when the focused
    // thing is below the bottom edge, the second when it is above the top.
    Scrollable.ensureVisible(
      context,
      alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
    );
    Scrollable.ensureVisible(
      context,
      alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart,
    );
  }

  /// Right leaves the panel for the grid, from anywhere in it. Returning true
  /// says the press was consumed so it never reaches the grid's accelerator.
  bool _exitRight() {
    widget.onClose();
    return true;
  }

  // ------------------------------------------------------------------
  // Build
  // ------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final recents = _recentChannels;
    final nameMatches = _nameExpanded ? _nameMatches : const <GuideChannel>[];

    return FocusScope(
      node: _scopeNode,
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onKeyEvent: (node, event) {
          if (event is! KeyDownEvent) return KeyEventResult.ignored;
          if (event.logicalKey.isBackKey) {
            _handleBack();
            return KeyEventResult.handled;
          }
          // Nothing in the panel may leak an arrow press into the grid
          // underneath, where it would start an accelerated scroll the viewer
          // cannot see happening.
          if (event.logicalKey.isDirectional) return KeyEventResult.handled;
          return KeyEventResult.ignored;
        },
        // Stretch: the panel is the full height of the screen, as it always
        // was; the key beside it sizes itself (see [_buildKeyCard]).
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: GuideLayoutConstants.jumpPanelWidth,
              child: adaptiveGlass(
                context: context,
                overVideo: widget.overVideo,
                reinforced: true,
                shadow: true,
                // Flush with the screen's left edge and full height: square.
                cornerRadius: 0,
                fallbackColor: AppColorScheme.surface.withValues(
                  alpha: GlassSettings.reduceTransparency ? 1 : 0.94,
                ),
                child: SingleChildScrollView(
                  controller: _scroll,
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (widget.showKey) _buildKeyRow(),
                      if (widget.showFilter) ...[
                        ..._buildFilterSection(),
                        const SizedBox(height: 14),
                      ],
                      _sectionHeading('CHANNEL NUMBER'),
                      _buildNumberDisplay(),
                      const SizedBox(height: 8),
                      ..._buildPad(),
                      const SizedBox(height: 8),
                      _buildGoRow(),
                      const SizedBox(height: 14),
                      Column(
                        key: _nameSectionKey,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _sectionHeading('BY NAME'),
                          _buildNameRow(),
                          if (_nameExpanded) ...[
                            const SizedBox(height: 8),
                            ..._buildNameMatches(nameMatches),
                            const SizedBox(height: 8),
                            TvSearchKeyboard(
                              nodeFor: (index) => _keyboardNodes[index],
                              onCharacter: (ch) =>
                                  setState(() => _nameEntry = '$_nameEntry$ch'),
                              onSpace: () =>
                                  setState(() => _nameEntry = '$_nameEntry '),
                              onBackspace: () {
                                if (_nameEntry.isEmpty) return;
                                setState(
                                  () => _nameEntry = _nameEntry.substring(
                                    0,
                                    _nameEntry.length - 1,
                                  ),
                                );
                              },
                              // Left at the panel's own left edge goes nowhere: there is
                              // nothing further left than this. Swallowed so it cannot
                              // reach the grid.
                              onExitLeft: () => true,
                              onExitUp: () {
                                _focus(
                                  nameMatches.isEmpty
                                      ? _nameNode
                                      : _nameMatchNodes[nameMatches.length - 1],
                                );
                                return true;
                              },
                              onExitRight: _exitRight,
                            ),
                          ],
                        ],
                      ),
                      if (!_nameExpanded && recents.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        _sectionHeading('RECENT'),
                        ..._buildRecents(recents),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            if (_keyShown) _buildKeyCard(),
          ],
        ),
      ),
    );
  }

  // --- What the marks mean (the key) ---

  Widget _buildKeyRow() {
    return _PanelRow(
      focusNode: _keyNode,
      label: GuideKey.title,
      trailing: _keyShown ? Icons.chevron_left : Icons.chevron_right,
      onSelect: () => setState(() => _keyShown = !_keyShown),
      onKeyEvent: (event) => _rowKeys(
        event,
        onUp: null,
        onDown: () => _focus(
          widget.showFilter
              ? _filterNode
              : _padNodes[GuideJumpPanel.initialPadIndex],
        ),
      ),
    );
  }

  /// The key, beside the panel and level with its top. Nothing in it is
  /// focusable. Scaled down rather than cut off if a large text size makes
  /// it taller than the screen.
  Widget _buildKeyCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 16, 0, 16),
      child: LayoutBuilder(
        builder: (context, constraints) => Align(
          alignment: Alignment.topLeft,
          child: ConstrainedBox(
            key: GuideJumpPanel.keyCardKey,
            constraints: BoxConstraints(maxHeight: constraints.maxHeight),
            child: adaptiveGlass(
              context: context,
              overVideo: widget.overVideo,
              reinforced: true,
              shadow: true,
              cornerRadius: 16,
              fallbackColor: AppColorScheme.surface.withValues(
                alpha: GlassSettings.reduceTransparency ? 1 : 0.94,
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 8),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.topLeft,
                  child: SizedBox(
                    width: GuideLayoutConstants.jumpPanelWidth * 1.25,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _sectionHeading(GuideKey.title.toUpperCase()),
                        const SizedBox(height: 4),
                        GuideKey(
                          view: GuideKeyView.grid,
                          apple: widget.cellsGlassLook,
                          tvText: true,
                          nowLine: true,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionHeading(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        // TODO(l10n)
        text,
        style: TextStyle(
          color: AppColorScheme.onSurface.withValues(alpha: 0.6),
          fontSize: AppTypography.fontSizeXs,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.1,
        ),
      ),
    );
  }

  // --- Showing (the filter) ---

  List<Widget> _buildFilterSection() {
    final l10n = AppLocalizations.of(context);
    final options = _filterExpanded
        ? _openOptions(l10n)
        : const <_FilterOption>[];
    final rows = <Widget>[
      _PanelRow(
        focusNode: _filterNode,
        // TODO(l10n)
        label:
            'Showing: ${guideFilterLabel(widget.filter, l10n, sport: widget.sport)}',
        trailing: _filterExpanded ? Icons.expand_less : Icons.expand_more,
        onSelect: _toggleFilterExpanded,
        onKeyEvent: (event) => _rowKeys(
          event,
          onUp: widget.showKey ? () => _focus(_keyNode) : null,
          onDown: () => _focus(
            options.isNotEmpty
                ? options.first.node
                : _padNodes[GuideJumpPanel.initialPadIndex],
          ),
        ),
      ),
    ];
    for (var i = 0; i < options.length; i++) {
      final option = options[i];
      rows.add(
        _PanelRow(
          focusNode: option.node,
          label: option.label,
          semanticLabel: option.spoken,
          count: option.count,
          indent: true,
          subIndent: option.sub,
          selected: option.selected,
          trailing: option.trailing,
          dot: option.dot,
          onSelect: option.onSelect,
          onKeyEvent: (event) => _rowKeys(
            event,
            onUp: () => _focus(i == 0 ? _filterNode : options[i - 1].node),
            onDown: i == options.length - 1
                ? () => _focus(_padNodes[GuideJumpPanel.initialPadIndex])
                : () => _focus(options[i + 1].node),
          ),
        ),
      );
    }
    return rows;
  }

  /// The open list, top to bottom, with the sports under Sports while it is
  /// open: one list, so Up and Down walk it the same way whatever is open.
  List<_FilterOption> _openOptions(AppLocalizations l10n) {
    final out = <_FilterOption>[];
    for (var i = 0; i < _filters.length; i++) {
      final filter = _filters[i];
      final sportsRow = filter == GuideFilter.sports && _hasSports;
      out.add(
        _FilterOption(
          node: _filterOptionNodes[i],
          label: guideFilterLabel(filter, l10n),
          dot: epgFilterColor(filter),
          selected: filter == widget.filter,
          trailing: sportsRow
              ? (_sportsOpen ? Icons.expand_less : Icons.expand_more)
              : null,
          onSelect: () => _chooseFilter(filter),
        ),
      );
      if (!sportsRow || !_sportsOpen) continue;
      final on = widget.filter == GuideFilter.sports;
      out.add(
        _FilterOption(
          node: _sportNode(null),
          label: l10n.guideAllSports,
          sub: true,
          selected: on && widget.sport == null,
          onSelect: () => _chooseSport(null),
        ),
      );
      for (final entry in widget.sports) {
        final name = guideSportLabel(entry.sport, l10n);
        out.add(
          _FilterOption(
            node: _sportNode(entry.sport),
            label: name,
            spoken: l10n.guideSportCountSpoken(name, entry.count),
            count: '${entry.count}',
            sub: true,
            selected: on && widget.sport == entry.sport,
            onSelect: () => _chooseSport(entry.sport),
          ),
        );
      }
    }
    return out;
  }

  // --- The number pad ---

  Widget _buildNumberDisplay() {
    final matches = _numberMatches;
    final preview = _numberEntry.isEmpty
        // TODO(l10n)
        ? 'Type a channel number'
        : matches.isEmpty
        ? 'No channel $_numberEntry'
        : displayChannelLabel(
            name: matches.first.name,
            number: matches.first.number,
          );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColorScheme.surface.withValues(alpha: 0.5),
        borderRadius: AppRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _numberEntry.isEmpty ? '·' : _numberEntry,
            maxLines: 1,
            style: TextStyle(
              color: AppColorScheme.onSurface,
              fontSize: 38,
              fontWeight: FontWeight.w700,
              height: 1.1,
            ),
          ),
          Text(
            preview,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColorScheme.onSurface.withValues(alpha: 0.75),
              fontSize: AppTypography.fontSizeMd,
            ),
          ),
          if (matches.length > 1)
            Text(
              // TODO(l10n)
              '${matches.length} channels start with $_numberEntry',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColorScheme.onSurface.withValues(alpha: 0.55),
                fontSize: AppTypography.fontSizeXs,
              ),
            ),
        ],
      ),
    );
  }

  List<Widget> _buildPad() {
    const columns = GuideJumpPanel.padColumns;
    final rowCount = GuideJumpPanel.padKeys.length ~/ columns;
    final rows = <Widget>[];
    for (var row = 0; row < rowCount; row++) {
      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            children: [
              for (var column = 0; column < columns; column++)
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: column == columns - 1 ? 0 : 8,
                    ),
                    child: _buildPadKey(row * columns + column, row, column),
                  ),
                ),
            ],
          ),
        ),
      );
    }
    return rows;
  }

  Widget _buildPadKey(int index, int row, int column) {
    const columns = GuideJumpPanel.padColumns;
    final rowCount = GuideJumpPanel.padKeys.length ~/ columns;
    final key = GuideJumpPanel.padKeys[index];
    final isBackspace = key == '<';

    // The lift is LiveTvRowLift's (capped, Card Focus Expansion, Reduce
    // Motion); the wrapper lights the key and draws the ring when wanted.
    return LiveTvRowLift(
      focusNode: _padNodes[index],
      maxGrowth: GuideJumpPanel.liftRoom,
      child: FocusableWrapper(
        focusNode: _padNodes[index],
        autoScroll: true,
        useComfortableZone: true,
        disableScale: true,
        borderRadius: 10,
        // TODO(l10n)
        semanticLabel: isBackspace ? 'Delete' : key,
        onSelect: () => isBackspace ? _backspaceDigit() : _appendDigit(key),
        onKeyEvent: (node, event) {
          if (!event.isActionable) return KeyEventResult.ignored;
          final logical = event.logicalKey;
          if (logical.isLeftKey) {
            // Nothing further left than the panel.
            if (column == 0) return KeyEventResult.handled;
            _focus(_padNodes[index - 1]);
            return KeyEventResult.handled;
          }
          if (logical.isRightKey) {
            if (column == columns - 1) {
              _exitRight();
              return KeyEventResult.handled;
            }
            _focus(_padNodes[index + 1]);
            return KeyEventResult.handled;
          }
          if (logical.isUpKey) {
            if (row == 0) {
              // Nothing above the pad when there is no "Showing" row.
              if (!widget.showFilter) {
                if (widget.showKey) _focus(_keyNode);
                return KeyEventResult.handled;
              }
              _focus(
                _filterExpanded
                    ? _filterOptionNodes[_filterOptionNodes.length - 1]
                    : _filterNode,
              );
            } else {
              _focus(_padNodes[index - columns]);
            }
            return KeyEventResult.handled;
          }
          if (logical.isDownKey) {
            if (row == rowCount - 1) {
              _focus(_goNode);
            } else {
              _focus(_padNodes[index + columns]);
            }
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColorScheme.surface.withValues(alpha: 0.55),
            borderRadius: AppRadius.circular(10),
          ),
          child: SizedBox(
            height: GuideLayoutConstants.jumpPanelKeyHeight,
            child: Center(
              child: Text(
                isBackspace ? '⌫' : key,
                maxLines: 1,
                style: TextStyle(
                  color: AppColorScheme.onSurface,
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGoRow() {
    final best = GuideChannelNumberQuery.bestMatch(
      widget.channels,
      _numberEntry,
    );
    return _PanelRow(
      focusNode: _goNode,
      // TODO(l10n)
      label: best == null
          ? 'Go'
          : 'Go to ${displayChannelLabel(name: best.name, number: best.number)}',
      emphasised: true,
      onSelect: _commitNumber,
      onKeyEvent: (event) => _rowKeys(
        event,
        onUp: () => _focus(
          _padNodes[GuideJumpPanel.padKeys.length -
              GuideJumpPanel.padColumns +
              1],
        ),
        onDown: () => _focus(_nameNode),
      ),
    );
  }

  // --- By name ---

  Widget _buildNameRow() {
    final recents = _recentChannels;
    final matches = _nameExpanded ? _nameMatches : const <GuideChannel>[];
    return _PanelRow(
      focusNode: _nameNode,
      // TODO(l10n)
      label: _nameExpanded
          ? (_nameEntry.isEmpty ? 'Type a channel name' : _nameEntry)
          : 'Search by name',
      trailing: _nameExpanded ? Icons.expand_less : Icons.expand_more,
      onSelect: _toggleNameExpanded,
      onKeyEvent: (event) => _rowKeys(
        event,
        onUp: () => _focus(_goNode),
        onDown: () {
          if (_nameExpanded) {
            _focus(matches.isEmpty ? _keyboardNodes[0] : _nameMatchNodes[0]);
            return;
          }
          if (recents.isNotEmpty) _focus(_recentNodes[0]);
        },
      ),
    );
  }

  List<Widget> _buildNameMatches(List<GuideChannel> matches) {
    if (matches.isEmpty) {
      return [
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(
            // TODO(l10n)
            _nameEntry.isEmpty ? '' : 'No channel matches “$_nameEntry”',
            style: TextStyle(
              color: AppColorScheme.onSurface.withValues(alpha: 0.55),
              fontSize: AppTypography.fontSizeSm,
            ),
          ),
        ),
      ];
    }
    return [
      for (var i = 0; i < matches.length; i++)
        _PanelRow(
          focusNode: _nameMatchNodes[i],
          label: displayChannelLabel(
            name: matches[i].name,
            number: matches[i].number,
          ),
          onSelect: () => _jump(matches[i]),
          onKeyEvent: (event) => _rowKeys(
            event,
            onUp: () => _focus(i == 0 ? _nameNode : _nameMatchNodes[i - 1]),
            onDown: () => _focus(
              i == matches.length - 1
                  ? _keyboardNodes[0]
                  : _nameMatchNodes[i + 1],
            ),
          ),
        ),
    ];
  }

  // --- Recent ---

  List<Widget> _buildRecents(List<GuideChannel> recents) {
    return [
      for (var i = 0; i < recents.length; i++)
        _PanelRow(
          focusNode: _recentNodes[i],
          label: displayChannelLabel(
            name: recents[i].name,
            number: recents[i].number,
          ),
          onSelect: () => _jump(recents[i]),
          onKeyEvent: (event) => _rowKeys(
            event,
            onUp: () => _focus(i == 0 ? _nameNode : _recentNodes[i - 1]),
            onDown: i == recents.length - 1
                ? null
                : () => _focus(_recentNodes[i + 1]),
          ),
        ),
    ];
  }

  /// Shared arrow handling for the one-wide rows: Up and Down walk the column,
  /// Left stops at the panel edge, Right leaves for the grid.
  KeyEventResult _rowKeys(
    KeyEvent event, {
    required VoidCallback? onUp,
    required VoidCallback? onDown,
  }) {
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key.isLeftKey) return KeyEventResult.handled;
    if (key.isRightKey) {
      _exitRight();
      return KeyEventResult.handled;
    }
    if (key.isUpKey) {
      onUp?.call();
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      onDown?.call();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }
}

/// One row of the open filter list.
class _FilterOption {
  const _FilterOption({
    required this.node,
    required this.label,
    required this.onSelect,
    this.spoken,
    this.count,
    this.sub = false,
    this.selected = false,
    this.trailing,
    this.dot,
  });

  final FocusNode node;

  /// The kind colour beside a kind of programme ([epgFilterColor]).
  final Color? dot;
  final String label;
  final String? spoken;
  final String? count;
  final bool sub;
  final bool selected;
  final IconData? trailing;
  final VoidCallback onSelect;
}

/// One walkable row of the panel: large type on a flat fill inside the glass
/// (not a second pane: glass on glass is the one thing Apple says not to do),
/// the app's own focus treatment, nothing else.
class _PanelRow extends StatelessWidget {
  final FocusNode focusNode;
  final String label;

  /// What VoiceOver says, when it is more than [label]: a sport with its
  /// count ("Football, 12 in the guide").
  final String? semanticLabel;

  /// A number at the row's far end, dimmer than the label: how many.
  final String? count;
  final IconData? trailing;
  final Color? dot;
  final bool indent;

  /// One step further in than [indent]: the sports under Sports.
  final bool subIndent;
  final bool selected;
  final bool emphasised;
  final VoidCallback onSelect;
  final KeyEventResult Function(KeyEvent event) onKeyEvent;

  const _PanelRow({
    required this.focusNode,
    required this.label,
    required this.onSelect,
    required this.onKeyEvent,
    this.semanticLabel,
    this.count,
    this.trailing,
    this.dot,
    this.indent = false,
    this.subIndent = false,
    this.selected = false,
    this.emphasised = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: 6,
        left: subIndent ? 32 : (indent ? 16 : 0),
      ),
      child: LiveTvRowLift(
        focusNode: focusNode,
        maxGrowth: GuideJumpPanel.liftRoom,
        child: FocusableWrapper(
          focusNode: focusNode,
          autoScroll: true,
          useComfortableZone: true,
          disableScale: true,
          borderRadius: 10,
          semanticLabel: semanticLabel ?? label,
          onSelect: onSelect,
          onKeyEvent: (node, event) => onKeyEvent(event),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColorScheme.surface.withValues(
                alpha: emphasised ? 0.75 : 0.45,
              ),
              borderRadius: AppRadius.circular(10),
            ),
            child: SizedBox(
              height: GuideLayoutConstants.jumpPanelRowHeight,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    if (selected) ...[
                      Icon(
                        Icons.check,
                        color: AppColorScheme.onSurface,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                    ],
                    if (dot != null) ...[
                      GuideKindDot(color: dot!, size: 12),
                      const SizedBox(width: 10),
                    ],
                    Expanded(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColorScheme.onSurface,
                          fontSize: AppTypography.fontSizeMd,
                          fontWeight: emphasised
                              ? FontWeight.w700
                              : FontWeight.w600,
                        ),
                      ),
                    ),
                    if (count != null)
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Text(
                          count!,
                          maxLines: 1,
                          style: TextStyle(
                            color: AppColorScheme.onSurface.withValues(
                              alpha: 0.6,
                            ),
                            fontSize: AppTypography.fontSizeSm,
                            fontWeight: FontWeight.w600,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ),
                    if (trailing != null)
                      Icon(
                        trailing,
                        color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                        size: 22,
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Plain words for a filter. Deliberately outside the widget so the guide's
/// chips, its status chip and this panel all read their words from here: a
/// filter must read identically everywhere it appears, or it is two features.
///
/// The panel used to keep its own words ("Everything", "Favourites", "Sport",
/// "Premieres") beside the chips' "All", "Favorites", "Sports", "Premiere":
/// two names and two spellings of English on one screen. The chips' words,
/// in American English, are the ones kept (UI consistency audit item 18,
/// 2026-09-26).
/// A sport as the guide's filter says it: "Football", "Other sports".
String guideSportLabel(GuideSport sport, AppLocalizations l10n) =>
    l10n.guideSportName(sport.name);

/// A filter as the guide says it, with its one sport when Sports is narrowed
/// to one: "Sports: Football".
String guideFilterLabel(
  GuideFilter filter,
  AppLocalizations l10n, {
  GuideSport? sport,
}) => filter == GuideFilter.sports && sport != null
    ? l10n.guideSportsFilterLabel(guideSportLabel(sport, l10n))
    : switch (filter) {
        GuideFilter.all => l10n.all,
        // TODO(l10n)
        GuideFilter.overTheAir => 'Over the air only',
        // TODO(l10n)
        GuideFilter.withGuideData => 'Channels with a schedule',
        GuideFilter.favorites => l10n.favorites,
        GuideFilter.sports => l10n.sports,
        GuideFilter.movies => l10n.movies,
        GuideFilter.series => l10n.series,
        GuideFilter.news => l10n.news,
        GuideFilter.kids => l10n.kids,
        GuideFilter.premiere => l10n.premiere,
      };
