part of '../settings_side_panel.dart';

/// The order of the primary nav, and the switch that turns each entry on or
/// off, in one list.
///
/// The order written here reaches all three surfaces that draw the nav (the
/// top bar, the left sidebar and the bottom bar) because all three read the
/// same list from `lib/ui/navigation/nav_entries.dart`. A setting that only
/// moved the top bar would be a bug, not a feature.
///
/// Three ways to move a row, because a household has a remote, a mouse and
/// sometimes a keyboard:
///
/// 1. The two arrows at the right of the row: press, click or tap them.
/// 2. On a remote, Right walks into the arrows and Select presses one. Left
///    and Right are swallowed at the row's edges so focus never escapes
///    sideways into whatever happens to be beside it.
/// 3. Shift with the up or down arrow key moves the row from anywhere in it,
///    so a keyboard needs no trip out to the buttons at all.
///
/// A drag handle sits at the left for a pointer. It is deliberately NOT the
/// only way in: a drag handle cannot be reached from a TV remote.
///
/// Strings are plain English for now (TODO(l10n): move to app_en.arb once a
/// build can regenerate AppLocalizations).
class _NavbarOrderScreen extends StatefulWidget {
  const _NavbarOrderScreen();

  @override
  State<_NavbarOrderScreen> createState() => _NavbarOrderScreenState();
}

class _NavbarOrderScreenState extends State<_NavbarOrderScreen> {
  final _prefs = GetIt.instance<UserPreferences>();

  /// Focus stops, owned by the screen and keyed by entry id rather than by
  /// list position.
  ///
  /// This is what makes the arrows feel like arrows: the row the viewer is
  /// moving keeps focus and travels with them. Keying on position instead
  /// would strand the highlight on whatever slid into the old slot, which is
  /// the classic way this control goes wrong.
  final Map<String, _NavOrderRowNodes> _rowNodes = <String, _NavOrderRowNodes>{};

  /// The last refusal, in plain words, or null.
  String? _notice;
  Timer? _noticeTimer;

  _NavOrderRowNodes _nodesFor(String id) =>
      _rowNodes.putIfAbsent(id, () => _NavOrderRowNodes(id));

  @override
  void dispose() {
    _noticeTimer?.cancel();
    for (final nodes in _rowNodes.values) {
      nodes.dispose();
    }
    super.dispose();
  }

  List<NavEntry> get _rows =>
      orderedNavEntries(_prefs.get(UserPreferences.navbarOrder));

  void _say(String message) {
    _noticeTimer?.cancel();
    setState(() => _notice = message);
    // The notice is drawn without the ring moving, so VoiceOver would say
    // nothing about a move that was refused (Fable review 2026-11-29, F-L3).
    announceToScreenReader(context, message);
    _noticeTimer = Timer(const Duration(seconds: 4), () {
      if (mounted) setState(() => _notice = null);
    });
  }

  void _clearNotice() {
    if (_notice == null) return;
    _noticeTimer?.cancel();
    setState(() => _notice = null);
  }

  /// One arrow press.
  ///
  /// [planNavMove] decides whether the move is real; a refused one puts its
  /// reason in the line under the heading and moves nothing. Either way the
  /// press is acknowledged, and either way focus stays where it is, because
  /// the node belongs to the entry and travels with the row.
  void _move(NavEntry entry, {required bool up}) {
    final rows = _rows;
    final move = planNavMove(rows, entry, up: up);
    final order = move.order;
    if (order == null) {
      _say(move.blockedReason!);
      return;
    }
    _clearNotice();
    _write(order, movedId: entry.id, movingUp: up);
  }

  void _onDragReorder(int oldIndex, int newIndex) {
    final rows = _rows;
    final move = planNavDrag(rows, oldIndex, newIndex);
    final order = move.order;
    // A drag that lands where it started is not worth a sentence on screen.
    if (order == null) return;
    _clearNotice();
    final moved = rows[oldIndex];
    _write(
      order,
      movedId: moved.id,
      movingUp: order.indexOf(moved) < oldIndex,
    );
  }

  void _write(
    List<NavEntry> reordered, {
    required String movedId,
    required bool movingUp,
  }) {
    unawaited(
      _prefs.set(UserPreferences.navbarOrder, encodeNavOrder(reordered)).then((
        _,
      ) {
        if (!mounted) return;
        _pushPersonalizationSync();
        setState(() {});
        _keepRowVisible(movedId, movingUp: movingUp);
      }),
    );
  }

  /// A row that travels has to take the viewport with it. Called once the
  /// write has landed, because that is what rebuilds the list, and the row has
  /// to be sitting in its new place before it can be scrolled to.
  void _keepRowVisible(String id, {required bool movingUp}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final rowContext = _rowNodes[id]?.body.context;
      if (rowContext == null || !rowContext.mounted) return;
      unawaited(
        Scrollable.ensureVisible(
          rowContext,
          duration: systemReduceMotion(rowContext)
              ? Duration.zero
              : const Duration(milliseconds: 160),
          curve: Curves.easeOut,
          alignmentPolicy: movingUp
              ? ScrollPositionAlignmentPolicy.keepVisibleAtStart
              : ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        ),
      );
    });
  }

  void _setShown(NavEntry entry, bool shown) {
    final preference = entry.visibilityPreference;
    if (preference == null) return;
    _clearNotice();
    unawaited(
      _prefs.set(preference, shown).then((_) {
        if (!mounted) return;
        _pushPersonalizationSync();
        setState(() {});
      }),
    );
  }

  void _resetOrder() {
    _clearNotice();
    unawaited(
      _prefs.set(UserPreferences.navbarOrder, '').then((_) {
        if (!mounted) return;
        _pushPersonalizationSync();
        setState(() {});
        // TODO(l10n)
        _say(AppLocalizations.of(context).navOrderPutBack);
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final hint = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final seerrLabel = GetIt.instance<SeerrPreferences>().labelOrDefault(
      l10n.seerr,
    );

    return RequestInitialFocus(
      child: withCleanSettingsTypography(
        context,
        Scaffold(
          // TODO(l10n)
          appBar: buildSettingsAppBar(context, Text(AppLocalizations.of(context).navButtonOrder)),
          // Rebuilt from the store on every change rather than from a copy
          // taken when the screen opened. The same switches live on the
          // Navigation screen and the profile sync writes them too, so a copy
          // goes stale and the next write here would undo whichever landed
          // last.
          body: ListenableBuilder(
            listenable: _prefs,
            builder: (context, _) => _buildList(l10n, seerrLabel, hint),
          ),
        ),
      ),
    );
  }

  Widget _buildList(
    AppLocalizations l10n,
    String seerrLabel,
    TextStyle? hint,
  ) {
    final rows = _rows;
    return ReorderableListView.builder(
      // The handle is explicit so a press-and-hold anywhere on the row cannot
      // start a drag by accident. The arrows are the way in everywhere that is
      // not a pointer.
      buildDefaultDragHandles: false,
      padding: const EdgeInsets.only(bottom: 24),
      header: _buildHeader(hint),
      footer: _buildFooter(hint),
      itemCount: rows.length,
      onReorder: _onDragReorder,
      itemBuilder: (context, index) {
        final entry = rows[index];
        final preference = entry.visibilityPreference;
        return _NavOrderRow(
          // Keyed by the entry, not by the slot, so the row and its focus
          // travel together.
          key: ValueKey<String>('nav-order:${entry.id}'),
          index: index,
          entry: entry,
          label: entry.label(l10n, seerrLabel: seerrLabel),
          nodes: _nodesFor(entry.id),
          shown: preference == null || _prefs.get(preference),
          canToggle: preference != null,
          isFirst: index == 0,
          isLast: index == rows.length - 1,
          onMoveUp: () => _move(entry, up: true),
          onMoveDown: () => _move(entry, up: false),
          onShownChanged: (value) => _setShown(entry, value),
        );
      },
    );
  }

  Widget _buildHeader(TextStyle? hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(
            // TODO(l10n)
            AppLocalizations.of(context).navOrderIntro,
            style: hint,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
          child: Text(
            // TODO(l10n)
            AppLocalizations.of(context).navOrderHowToMove,
            style: hint,
          ),
        ),
        // Kept at a minimum height rather than appearing and disappearing, so
        // the list does not jump under the viewer when a refusal is answered.
        ConstrainedBox(
          constraints: BoxConstraints(minHeight: _scaledForText(context, 28)),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              _notice ?? '',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooter(TextStyle? hint) {
    final l10n = AppLocalizations.of(context);
    final seerrLabel = GetIt.instance<SeerrPreferences>().labelOrDefault(
      l10n.seerr,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 8),
        // TODO(l10n)
        _SectionHeader(AppLocalizations.of(context).navOrderAlwaysLast),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Text(
            // TODO(l10n)
            AppLocalizations.of(context).navOrderAlwaysLastSubtitle,
            style: hint,
          ),
        ),
        adaptiveListSection(
          children: [
            for (final entry in NavEntry.pinned)
              ListTile(
                leading: Icon(entry.settingsIcon),
                title: Text(entry.label(l10n, seerrLabel: seerrLabel)),
                trailing: Icon(
                  Icons.lock_outline,
                  size: 18,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        adaptiveListSection(
          children: [
            ListTile(
              leading: const Icon(Icons.restart_alt),
              // TODO(l10n)
              title: Text(AppLocalizations.of(context).navOrderReset),
              // TODO(l10n)
              subtitle: Text(
                AppLocalizations.of(context).navOrderResetSubtitle,
              ),
              onTap: _resetOrder,
            ),
          ],
        ),
      ],
    );
  }
}

/// Same primitive the rest of the app sizes fixed boxes with: the square grows
/// with the viewer's text setting rather than staying a pinned 48pt.
double _scaledForText(BuildContext context, double base) =>
    MediaQuery.textScalerOf(context).scale(base);

/// The three focus stops one row owns: the row itself, then its two arrows.
///
/// They belong to the screen and are keyed by entry id. See the note on
/// [_NavbarOrderScreenState._rowNodes].
class _NavOrderRowNodes {
  final FocusNode body;
  final FocusNode up;
  final FocusNode down;

  _NavOrderRowNodes(String id)
      : body = NamedFocusNode(debugLabel: 'NavOrder:$id'),
        up = NamedFocusNode(debugLabel: 'NavOrder:$id:up'),
        down = NamedFocusNode(debugLabel: 'NavOrder:$id:down');

  void dispose() {
    body.dispose();
    up.dispose();
    down.dispose();
  }
}

class _NavOrderRow extends StatefulWidget {
  const _NavOrderRow({
    super.key,
    required this.index,
    required this.entry,
    required this.label,
    required this.nodes,
    required this.shown,
    required this.canToggle,
    required this.isFirst,
    required this.isLast,
    required this.onMoveUp,
    required this.onMoveDown,
    required this.onShownChanged,
  });

  final int index;
  final NavEntry entry;
  final String label;
  final _NavOrderRowNodes nodes;
  final bool shown;
  final bool canToggle;
  final bool isFirst;
  final bool isLast;
  final VoidCallback onMoveUp;
  final VoidCallback onMoveDown;
  final ValueChanged<bool> onShownChanged;

  @override
  State<_NavOrderRow> createState() => _NavOrderRowState();
}

class _NavOrderRowState extends State<_NavOrderRow> {
  bool _focused = false;

  void _toggle() {
    if (widget.canToggle) widget.onShownChanged(!widget.shown);
  }

  /// Shift with up or down moves the row from anywhere in it, so a keyboard
  /// needs no trip out to the arrows. The arrows stay for the remote and the
  /// mouse: more than one way in is always available, never one instead of
  /// the other.
  bool _handleMoveShortcut(KeyEvent event) {
    if (!HardwareKeyboard.instance.isShiftPressed) return false;
    if (event.logicalKey.isUpKey) {
      widget.onMoveUp();
      return true;
    }
    if (event.logicalKey.isDownKey) {
      widget.onMoveDown();
      return true;
    }
    return false;
  }

  KeyEventResult _onBodyKey(FocusNode _, KeyEvent event) {
    final select = handleOneShotSelect(event, _toggle);
    if (select != KeyEventResult.ignored) return select;
    if (!event.isActionable) return KeyEventResult.ignored;
    if (_handleMoveShortcut(event)) return KeyEventResult.handled;
    final key = event.logicalKey;
    if (key.isRightKey) {
      widget.nodes.up.requestFocus();
      return KeyEventResult.handled;
    }
    // Swallowed at the row's left edge so focus never leaves sideways.
    if (key.isLeftKey) return KeyEventResult.handled;
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onSurface = theme.colorScheme.onSurface;
    final muted = theme.colorScheme.onSurfaceVariant;
    final isTv = PlatformDetection.isTV;

    return Focus(
      focusNode: widget.nodes.body,
      onKeyEvent: _onBodyKey,
      onFocusChange: (f) {
        if (_focused != f && mounted) setState(() => _focused = f);
      },
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          widget.nodes.body.requestFocus();
          _toggle();
        },
        // Focus is the settings rows' lift and light, with the viewer's ring
        // only when one is wanted. It was a theme tint and a ring in the
        // theme's colour drawn on every focus, whatever the viewer had
        // chosen for Focus Border Color or the focus outline.
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
          child: FocusLift(
            focused: _focused,
            radius: 12,
            maxGrowth: 12,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  // Pointer only. A remote cannot reach a drag handle, which is
                  // exactly why the arrows exist.
                  ExcludeFocus(
                    child: ReorderableDragStartListener(
                      index: widget.index,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Icon(
                          Icons.drag_indicator,
                          color: muted.withValues(alpha: 0.7),
                          semanticLabel: AppLocalizations.of(context).navOrderDragToMove, // TODO(l10n)
                        ),
                      ),
                    ),
                  ),
                  Icon(
                    widget.entry.settingsIcon,
                    color: widget.shown ? onSurface : muted.withValues(alpha: 0.6),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.label,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: widget.shown
                                ? onSurface
                                : muted.withValues(alpha: 0.7),
                          ),
                        ),
                        if (!widget.shown)
                          Text(
                            // TODO(l10n)
                            AppLocalizations.of(context).navOrderSwitchedOff,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: muted,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (widget.canToggle)
                    // A remote works the whole row from the outside, so nothing in
                    // here collects a highlight of its own there.
                    ExcludeFocus(
                      excluding: isTv,
                      child: Switch.adaptive(
                        value: widget.shown,
                        onChanged: widget.onShownChanged,
                      ),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Icon(
                        Icons.lock_outline,
                        size: 18,
                        color: muted.withValues(alpha: 0.7),
                        semanticLabel: AppLocalizations.of(context).navOrderAlwaysShown, // TODO(l10n)
                      ),
                    ),
                  const SizedBox(width: 8),
                  _NavOrderMoveButton(
                    node: widget.nodes.up,
                    up: true,
                    enabled: !widget.isFirst,
                    onActivate: widget.onMoveUp,
                    onLeft: () => widget.nodes.body.requestFocus(),
                    onRight: () => widget.nodes.down.requestFocus(),
                    onShortcut: _handleMoveShortcut,
                  ),
                  const SizedBox(width: 6),
                  _NavOrderMoveButton(
                    node: widget.nodes.down,
                    up: false,
                    enabled: !widget.isLast,
                    onActivate: widget.onMoveDown,
                    onLeft: () => widget.nodes.up.requestFocus(),
                    onRight: null,
                    onShortcut: _handleMoveShortcut,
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

/// One of the two arrows.
///
/// It is always pressable, even when the move is refused: pressing it then
/// puts the reason on screen ("This is already first.") rather than the press
/// silently doing nothing. [enabled] only dims it, so the control never
/// disappears out from under the focus that is sitting on it.
class _NavOrderMoveButton extends StatefulWidget {
  const _NavOrderMoveButton({
    required this.node,
    required this.up,
    required this.enabled,
    required this.onActivate,
    required this.onLeft,
    required this.onRight,
    required this.onShortcut,
  });

  final FocusNode node;
  final bool up;
  final bool enabled;
  final VoidCallback onActivate;
  final VoidCallback? onLeft;
  final VoidCallback? onRight;
  final bool Function(KeyEvent) onShortcut;

  @override
  State<_NavOrderMoveButton> createState() => _NavOrderMoveButtonState();
}

class _NavOrderMoveButtonState extends State<_NavOrderMoveButton> {
  bool _focused = false;

  KeyEventResult _onKey(FocusNode _, KeyEvent event) {
    final select = handleOneShotSelect(event, widget.onActivate);
    if (select != KeyEventResult.ignored) return select;
    if (!event.isActionable) return KeyEventResult.ignored;
    if (widget.onShortcut(event)) return KeyEventResult.handled;
    final key = event.logicalKey;
    if (key.isLeftKey) {
      widget.onLeft?.call();
      return KeyEventResult.handled;
    }
    if (key.isRightKey) {
      widget.onRight?.call();
      // Swallowed at the row's right-hand edge so focus never leaves the row
      // sideways into whatever happens to be beside it.
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Big targets, read from a sofa: the square grows with the viewer's text
    // size rather than staying a pinned 48pt.
    final side = _scaledForText(context, 48);
    return Focus(
      focusNode: widget.node,
      onKeyEvent: _onKey,
      onFocusChange: (f) {
        if (_focused != f && mounted) setState(() => _focused = f);
      },
      child: Semantics(
        button: true,
        // TODO(l10n)
        label: widget.up ? AppLocalizations.of(context).navOrderMoveUp : AppLocalizations.of(context).navOrderMoveDown,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            widget.node.requestFocus();
            widget.onActivate();
          },
          // Lift and light, the ring only when wanted and in the viewer's
          // colour (it was a theme tint and a theme-coloured ring).
          child: FocusLift(
            focused: _focused,
            radius: 10,
            child: Container(
              width: side,
              height: side,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
                borderRadius: AppRadius.circular(10),
              ),
              child: Icon(
                widget.up
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                color: theme.colorScheme.onSurface.withValues(
                  alpha: widget.enabled ? 0.95 : 0.3,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
