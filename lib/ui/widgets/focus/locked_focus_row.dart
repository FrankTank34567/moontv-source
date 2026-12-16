import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../../input/remote_play.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/held_arrow_navigation.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../../util/focus/scroll_utils.dart';
import 'hub_focus_memory.dart';
import '../../../util/focus/named_focus_node.dart';

const _kSelectLongPressDuration = Duration(milliseconds: 500);

typedef LockedFocusItemBuilder<T> = Widget Function(
  BuildContext context,
  T item,
  int index,
  bool isFocused,
);

typedef LockedFocusVerticalNav = bool Function(bool isUp);

class LockedFocusRow<T> extends StatefulWidget {
  final List<T> items;
  final String hubKey;
  final double itemExtent;
  final double leadingPadding;
  final double itemSpacing;
  final ScrollController? controller;
  final FocusNode? focusNode;
  final LockedFocusItemBuilder<T> itemBuilder;
  final void Function(int index, T item)? onTap;
  final void Function(int index, T item)? onLongPress;

  /// What the remote's Play button does on the focused item, or null when
  /// that item has nothing to play (see `lib/input/remote_play.dart`). The
  /// row keeps focus on itself and moves an index, so it is its own play
  /// target: a card inside it never holds focus to be one.
  final VoidCallback? Function(int index, T item)? playFor;
  final void Function(int index, T item)? onIndexChanged;
  final ValueChanged<bool>? onFocusChange;
  final LockedFocusVerticalNav? onVerticalNavigation;
  final VoidCallback? onBack;
  final VoidCallback? onLeftEdge;
  final VoidCallback? onRightEdge;
  final EdgeInsets padding;
  final double height;
  final bool autofocus;
  final Clip clipBehavior;

  const LockedFocusRow({
    super.key,
    required this.items,
    required this.hubKey,
    required this.itemExtent,
    required this.itemBuilder,
    required this.height,
    this.leadingPadding = 0,
    this.itemSpacing = 0,
    this.controller,
    this.focusNode,
    this.onTap,
    this.onLongPress,
    this.playFor,
    this.onIndexChanged,
    this.onFocusChange,
    this.onVerticalNavigation,
    this.onBack,
    this.onLeftEdge,
    this.onRightEdge,
    this.padding = EdgeInsets.zero,
    this.autofocus = false,
    this.clipBehavior = Clip.hardEdge,
  });

  @override
  State<LockedFocusRow<T>> createState() => LockedFocusRowState<T>();
}

class LockedFocusRowState<T> extends State<LockedFocusRow<T>> {
  late FocusNode _focusNode;
  bool _ownsFocusNode = false;
  late ScrollController _scrollController;
  bool _ownsScrollController = false;
  List<GlobalKey> _itemKeys = const [];
  int _focusedIndex = 0;
  bool _hasRowFocus = false;
  Timer? _selectHoldTimer;
  bool _selectLongPressFired = false;
  bool _selectDownSeen = false;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ??
        NamedFocusNode(debugLabel: 'LockedFocusRow:${widget.hubKey}');
    _ownsFocusNode = widget.focusNode == null;
    _scrollController = widget.controller ?? ScrollController();
    _ownsScrollController = widget.controller == null;
    _focusedIndex = HubFocusMemory.getForHub(widget.hubKey, widget.items.length);
    _syncItemKeys();
    _focusNode.addListener(_onRowFocusChange);
    RemotePlay.register(_focusNode, _resolvePlay);
  }

  /// The Play button's action for the focused item, asked at the press.
  VoidCallback? _resolvePlay() {
    final playFor = widget.playFor;
    final idx = _focusedIndex;
    if (playFor == null || idx < 0 || idx >= widget.items.length) return null;
    return playFor(idx, widget.items[idx]);
  }

  @override
  void didUpdateWidget(covariant LockedFocusRow<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      _focusNode.removeListener(_onRowFocusChange);
      RemotePlay.unregister(_focusNode, _resolvePlay);
      if (_ownsFocusNode) {
        _focusNode.dispose();
      }
      _focusNode = widget.focusNode ??
          NamedFocusNode(debugLabel: 'LockedFocusRow:${widget.hubKey}');
      _ownsFocusNode = widget.focusNode == null;
      _focusNode.addListener(_onRowFocusChange);
      RemotePlay.register(_focusNode, _resolvePlay);
    }
    if (widget.items.length != oldWidget.items.length) {
      _focusedIndex =
          _focusedIndex.clamp(0, widget.items.isEmpty ? 0 : widget.items.length - 1);
      _syncItemKeys();
    }
    if (_hasRowFocus && widget.items.isNotEmpty && _focusedIndex < widget.items.length) {
      final oldItem = (oldWidget.items.length > _focusedIndex)
          ? oldWidget.items[_focusedIndex]
          : null;
      final newItem = widget.items[_focusedIndex];
      if (oldItem != newItem) {
        widget.onIndexChanged?.call(_focusedIndex, newItem);
      }
    }
  }

  @override
  void dispose() {
    _selectHoldTimer?.cancel();
    _focusNode.removeListener(_onRowFocusChange);
    RemotePlay.unregister(_focusNode, _resolvePlay);
    if (_ownsFocusNode) _focusNode.dispose();
    if (_ownsScrollController) _scrollController.dispose();
    super.dispose();
  }

  bool get hasFocusedItem => _hasRowFocus;
  int get focusedIndex => _focusedIndex;

  void _syncItemKeys() {
    _itemKeys = List<GlobalKey>.generate(widget.items.length, (_) => GlobalKey());
  }

  void requestFocusAt(int index) {
    if (widget.items.isEmpty) return;
    if (!_focusNode.canRequestFocus) return;
    final clamped = index.clamp(0, widget.items.length - 1);
    _setFocusedIndex(clamped);
    _focusNode.requestFocus();
    _scrollToIndex(clamped);
  }

  void requestFocusFromMemory() {
    final idx = HubFocusMemory.getForHub(widget.hubKey, widget.items.length);
    requestFocusAt(idx);
  }

  void _onRowFocusChange() {
    if (!mounted) return;
    final has = _focusNode.hasFocus;
    if (has != _hasRowFocus) {
      setState(() => _hasRowFocus = has);
      widget.onFocusChange?.call(has);
    }
    if (has) {
      _scrollToIndex(_focusedIndex);
      final idx = _focusedIndex;
      if (idx >= 0 && idx < widget.items.length) {
        widget.onIndexChanged?.call(idx, widget.items[idx]);
      }
    }
  }

  void _setFocusedIndex(int index) {
    if (widget.items.isEmpty) return;
    if (index == _focusedIndex) return;
    setState(() => _focusedIndex = index);
    HubFocusMemory.set(widget.hubKey, index);
    if (index >= 0 && index < widget.items.length) {
      widget.onIndexChanged?.call(index, widget.items[index]);
    }
  }

  void _scrollToIndex(int index) {
    if (!_scrollController.hasClients) return;
    scrollListToIndex(
      _scrollController,
      index,
      itemExtent: widget.itemExtent + widget.itemSpacing,
      leadingPadding: widget.leadingPadding,
    );
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    if (widget.items.isEmpty) return KeyEventResult.ignored;

    // Play or Play/Pause on the focused item plays it (the owner, 2026-09-24).
    // Nothing to play leaves the key to go on up, as it always did.
    final play = RemotePlay.handleKey(event, _resolvePlay);
    if (play != KeyEventResult.ignored) return play;

    if (event.logicalKey.isSelectKey) {
      if (widget.onLongPress != null) {
        if (event is KeyDownEvent) {
          _selectDownSeen = true;
          _selectLongPressFired = false;
          _selectHoldTimer?.cancel();
          _selectHoldTimer = Timer(_kSelectLongPressDuration, () {
            if (!mounted || !_focusNode.hasFocus) return;
            final idx = _focusedIndex;
            if (idx < 0 || idx >= widget.items.length) return;
            _selectLongPressFired = true;
            widget.onLongPress!(idx, widget.items[idx]);
          });
          return KeyEventResult.handled;
        }
        if (event is KeyRepeatEvent) {
          return KeyEventResult.handled;
        }
        if (event is KeyUpEvent) {
          if (!_selectDownSeen) return KeyEventResult.ignored;
          _selectDownSeen = false;
          _selectHoldTimer?.cancel();
          _selectHoldTimer = null;
          final fired = _selectLongPressFired;
          _selectLongPressFired = false;
          if (!fired) {
            final idx = _focusedIndex;
            if (idx >= 0 && idx < widget.items.length) {
              widget.onTap?.call(idx, widget.items[idx]);
            }
          }
          return KeyEventResult.handled;
        }
      } else {
        final select = handleOneShotSelect(event, () {
          final idx = _focusedIndex;
          if (idx >= 0 && idx < widget.items.length) {
            widget.onTap?.call(idx, widget.items[idx]);
          }
        });
        if (select != KeyEventResult.ignored) return select;
      }
    }

    if (widget.onBack != null) {
      final back = handleBackKeyAction(event, widget.onBack!);
      if (back != KeyEventResult.ignored) return back;
    }

    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key.isLeftKey || key.isRightKey) {
      final isRtl = Directionality.of(context) == TextDirection.rtl;
      final movesToNextIndex = key.isRightKey != isRtl;
      if (movesToNextIndex) {
        if (_focusedIndex < widget.items.length - 1) {
          _setFocusedIndex(_focusedIndex + 1);
          _scrollToIndex(_focusedIndex);
          return KeyEventResult.handled;
        }
        final edge = isRtl ? widget.onLeftEdge : widget.onRightEdge;
        if (edge != null) {
          edge();
          return KeyEventResult.handled;
        }
        return KeyEventResult.handled;
      } else {
        if (_focusedIndex > 0) {
          _setFocusedIndex(_focusedIndex - 1);
          _scrollToIndex(_focusedIndex);
          return KeyEventResult.handled;
        }
        final edge = isRtl ? widget.onRightEdge : widget.onLeftEdge;
        if (edge != null) {
          edge();
          return KeyEventResult.handled;
        }
        return KeyEventResult.handled;
      }
    }
    if (key.isUpKey) {
      final handled = widget.onVerticalNavigation?.call(true) ?? false;
      return handled ? KeyEventResult.handled : KeyEventResult.ignored;
    }
    if (key.isDownKey) {
      final handled = widget.onVerticalNavigation?.call(false) ?? false;
      return handled ? KeyEventResult.handled : KeyEventResult.ignored;
    }
    if (key.isContextMenuKey && widget.onLongPress != null) {
      final idx = _focusedIndex;
      if (idx >= 0 && idx < widget.items.length) {
        widget.onLongPress!(idx, widget.items[idx]);
        return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  /// For a held arrow (held_arrow_navigation.dart): one more press past the
  /// first or last item would fire the edge callback, so the hold stops here.
  bool _atEnd(TraversalDirection direction) {
    if (direction != TraversalDirection.left &&
        direction != TraversalDirection.right) {
      return true;
    }
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final next = (direction == TraversalDirection.right) != isRtl;
    return next ? _focusedIndex >= widget.items.length - 1 : _focusedIndex <= 0;
  }

  @override
  Widget build(BuildContext context) {
    return HeldArrowList(
      axis: Axis.horizontal,
      atEnd: _atEnd,
      child: _buildRow(context),
    );
  }

  Widget _buildRow(BuildContext context) {
    return Focus(
      focusNode: _focusNode,
      autofocus: widget.autofocus,
      onKeyEvent: _onKeyEvent,
      child: SizedBox(
        height: widget.height,
        child: ListView.separated(
          controller: _scrollController,
          scrollDirection: Axis.horizontal,
          clipBehavior: widget.clipBehavior,
          padding: widget.padding,
          itemCount: widget.items.length,
          separatorBuilder: (_, _) => SizedBox(width: widget.itemSpacing),
          itemBuilder: (context, index) {
            final isFocused = _hasRowFocus && index == _focusedIndex;
            return KeyedSubtree(
              key: _itemKeys[index],
              child: widget.itemBuilder(
                context,
                widget.items[index],
                index,
                isFocused,
              ),
            );
          },
        ),
      ),
    );
  }
}
