// The key-message entry is deprecated against RawKeyEvent's removal but is
// still the only public way to stand in front of the focus tree (see
// lib/ui/widgets/cold_start/cold_open_skip.dart for the measurement).
// ignore_for_file: deprecated_member_use
import 'package:flutter/services.dart';

/// A filter in front of the focus tree: answers a [KeyMessage] itself
/// (returning whether it consumed it) or hands it on with [next].
typedef KeyMessageFilter = bool Function(
  KeyMessage message,
  KeyMessageHandler next,
);

/// The ONE place this app stands in front of `KeyEventManager.keyMessageHandler`.
///
/// the owner, 2026-10-23 23:2x local time on the Apple TV (6abdda05a, 4923a9bbc): "i cant
/// move the cursor at all". Two parts of the app each replaced the handler and
/// kept the one they found to call next: the cold open's swallow and the held
/// arrow's repeat filter. Whichever went first could not put things back while
/// the other was on top, and the cold open's left-behind handler answered
/// "handled" for every press of the evening.
///
/// Here the handler is replaced once, by a dispatcher over an ordered list.
/// [add] and [remove] work in any order, at any time, including from inside a
/// filter while a message is being dispatched; the newest filter runs first,
/// and the last one removed puts the original handler back.
abstract final class KeyMessageChain {
  static final List<KeyMessageFilter> _filters = <KeyMessageFilter>[];
  static KeyMessageHandler? _base;
  static const KeyMessageHandler _dispatcher = _dispatch;

  /// Puts [filter] in front of everything added before it.
  static void add(KeyMessageFilter filter) {
    if (_filters.contains(filter)) return;
    final manager = ServicesBinding.instance.keyEventManager;
    if (!identical(manager.keyMessageHandler, _dispatcher)) {
      _base = manager.keyMessageHandler;
      manager.keyMessageHandler = _dispatcher;
    }
    _filters.add(filter);
  }

  /// Takes [filter] out, wherever it stands.
  static void remove(KeyMessageFilter filter) {
    if (!_filters.remove(filter)) return;
    if (_filters.isNotEmpty) return;
    final manager = ServicesBinding.instance.keyEventManager;
    if (identical(manager.keyMessageHandler, _dispatcher)) {
      manager.keyMessageHandler = _base;
    }
    _base = null;
  }

  /// Whether [filter] is in the chain.
  static bool contains(KeyMessageFilter filter) => _filters.contains(filter);

  /// Whether the chain stands in front of the focus tree at all.
  static bool get isInstalled => identical(
        ServicesBinding.instance.keyEventManager.keyMessageHandler,
        _dispatcher,
      );

  static bool _dispatch(KeyMessage message) {
    // A snapshot: a filter may take itself out while it runs.
    final filters = List<KeyMessageFilter>.of(_filters);
    final base = _base;
    bool run(int i, KeyMessage m) {
      if (i < 0) return base?.call(m) ?? false;
      return filters[i](m, (next) => run(i - 1, next));
    }

    return run(filters.length - 1, message);
  }
}
