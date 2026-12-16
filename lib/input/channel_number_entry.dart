import 'dart:async';

import 'package:flutter/foundation.dart';

import 'remote_command_defaults.dart';

typedef ChannelEntryTimerFactory = Timer Function(Duration, void Function());

Timer _realTimer(Duration duration, void Function() callback) =>
    Timer(duration, callback);

/// What a typed channel number came to.
@immutable
class ChannelNumberCommit<T> {
  const ChannelNumberCommit(this.entry, this.match);

  /// What was typed, digits and at most one point.
  final String entry;

  /// The channel it found, or null for "No channel 1234".
  final T? match;

  @override
  String toString() => 'ChannelNumberCommit($entry -> $match)';
}

/// Typing a channel number on a remote's digit keys (design 4.7).
///
/// Pure Dart apart from [ValueNotifier], with the clock injectable, so the
/// timing rules are unit-testable without a device.
///
/// **It waits, even when the number is already unambiguous.** A television
/// with a keypad waits a moment for the next digit, or for Select. The guide's
/// on-screen pad jumps the instant only one channel matches, which is right
/// for a pad the viewer is looking at and confusing for a keypad they are not:
/// `3` would jump before `31` could be typed. So here a number tunes on
/// Select, on the timeout, or when the longest number the lineup has
/// ([RemoteCommandDefaults.channelEntryMaxDigits]) has been typed.
///
/// Back clears it without tuning.
class ChannelNumberEntry<T> {
  ChannelNumberEntry({
    required this.resolve,
    this.timeout = RemoteCommandDefaults.channelEntryTimeout,
    this.missLinger = RemoteCommandDefaults.channelEntryMissLinger,
    this.maxDigits = RemoteCommandDefaults.channelEntryMaxDigits,
    ChannelEntryTimerFactory timerFactory = _realTimer,
  }) : _timerFactory = timerFactory;

  /// Finds the channel a number means, or null.
  final T? Function(String entry) resolve;
  final Duration timeout;
  final Duration missLinger;
  final int maxDigits;
  final ChannelEntryTimerFactory _timerFactory;

  /// The text to show, or null when nothing should be on screen.
  final ValueNotifier<String?> readout = ValueNotifier<String?>(null);

  final StreamController<ChannelNumberCommit<T>> _commits =
      StreamController<ChannelNumberCommit<T>>.broadcast(sync: true);

  /// One event per number that was committed, matched or not.
  Stream<ChannelNumberCommit<T>> get commitStream => _commits.stream;

  String _buffer = '';
  bool _active = false;
  bool _disposed = false;
  Timer? _timer;

  /// True from the first digit (or [open]) until the number is committed or
  /// cleared. While it is true, Select commits and Back clears.
  bool get isActive => _active;

  /// What has been typed so far.
  String get buffer => _buffer;

  int get _digitCount => _buffer.replaceAll('.', '').length;

  /// The "123" button: start an entry with nothing typed yet.
  void open() {
    if (_disposed) return;
    _active = true;
    _buffer = '';
    _publish();
    _arm();
  }

  /// Starts (or continues) an entry with [seed], for digits typed somewhere
  /// else before this screen was there to take them.
  void seed(String seed) {
    if (_disposed) return;
    open();
    for (final char in seed.split('')) {
      if (char == '.') {
        separator();
      } else {
        final n = int.tryParse(char);
        if (n != null) digit(n);
      }
      if (!_active) return;
    }
  }

  void digit(int n) {
    if (_disposed || n < 0 || n > 9) return;
    if (!_active) {
      _active = true;
      _buffer = '';
    }
    if (_digitCount >= maxDigits) return;
    _buffer += '$n';
    if (_digitCount >= maxDigits) {
      commit();
      return;
    }
    _publish();
    _arm();
  }

  /// The sub-channel point. Only after a digit, and only once.
  void separator() {
    if (_disposed || !_active || _buffer.isEmpty || _buffer.contains('.')) {
      return;
    }
    _buffer += '.';
    _publish();
    _arm();
  }

  /// Select, or the timeout: look the number up and say what it came to.
  void commit() {
    if (_disposed || !_active) return;
    _cancel();
    _active = false;
    final entry = _buffer.endsWith('.')
        ? _buffer.substring(0, _buffer.length - 1)
        : _buffer;
    _buffer = '';
    if (entry.isEmpty) {
      readout.value = null;
      return;
    }
    final match = resolve(entry);
    if (match == null) {
      readout.value = missText(entry);
      _timer = _timerFactory(missLinger, () {
        _timer = null;
        if (!_disposed && !_active) readout.value = null;
      });
    } else {
      readout.value = null;
    }
    _commits.add(ChannelNumberCommit<T>(entry, match));
  }

  /// Back: forget it, tune nothing.
  void clear() {
    if (_disposed) return;
    _cancel();
    _active = false;
    _buffer = '';
    readout.value = null;
  }

  static String typingText(String buffer) =>
      buffer.isEmpty ? 'Channel _' : 'Channel $buffer';

  static String missText(String entry) => 'No channel $entry';

  void _publish() => readout.value = typingText(_buffer);

  void _arm() {
    _cancel();
    _timer = _timerFactory(timeout, () {
      _timer = null;
      commit();
    });
  }

  void _cancel() {
    _timer?.cancel();
    _timer = null;
  }

  void dispose() {
    _disposed = true;
    _cancel();
    unawaited(_commits.close());
    readout.dispose();
  }
}

/// The index in [channels] a typed [entry] means, or null.
///
/// An EXACT number first, so `7` is channel 7 on a lineup that has both 7 and
/// 70; then the same number written without its point (`N1` for `N.1`); then
/// the first channel whose number begins with what was typed, in lineup
/// order, which is the rule the guide's number pad commits with
/// (`GuideChannelNumberQuery.bestMatch`, pinned against this by
/// `test/input/channel_number_entry_test.dart`). Pure, and generic over the
/// channel type so it needs nothing from the screens.
int? resolveChannelNumber<T>(
  List<T> channels,
  String entry,
  String? Function(T channel) numberOf,
) {
  final notNumeric = RegExp(r'[^0-9.]');
  String normalize(String? value) =>
      (value ?? '').trim().replaceAll(notNumeric, '');
  final typed = normalize(entry);
  if (typed.isEmpty) return null;
  final typedCompact = typed.replaceAll('.', '');
  final numbers = [for (final c in channels) normalize(numberOf(c))];
  for (var i = 0; i < numbers.length; i++) {
    if (numbers[i].isNotEmpty && numbers[i] == typed) return i;
  }
  for (var i = 0; i < numbers.length; i++) {
    if (numbers[i].isNotEmpty && numbers[i].replaceAll('.', '') == typedCompact) {
      return i;
    }
  }
  for (var i = 0; i < numbers.length; i++) {
    final n = numbers[i];
    if (n.isEmpty) continue;
    if (n.startsWith(typed) || n.replaceAll('.', '').startsWith(typedCompact)) {
      return i;
    }
  }
  return null;
}

/// Digits typed on a screen that cannot tune (home, the recordings list),
/// held for the live TV screen that is about to open.
///
/// The live host takes them when it mounts ([take]) and carries on the entry
/// from there, so "1 2 3" typed on the home screen lands on channel 123 even
/// though live television was not yet on screen for the first digit. Digits
/// typed while it is still opening are added to the same number ([append]).
abstract final class PendingChannelNumber {
  static String? _entry;
  static DateTime? _at;

  static DateTime Function() clock = DateTime.now;

  /// True while a number is waiting and has not gone stale.
  static bool get isPending {
    final at = _at;
    if (_entry == null || at == null) return false;
    if (clock().difference(at) > RemoteCommandDefaults.pendingChannelNumberMaxAge) {
      _entry = null;
      _at = null;
      return false;
    }
    return true;
  }

  static void start(String first) {
    _entry = first;
    _at = clock();
  }

  static void append(String more) {
    if (!isPending) {
      start(more);
      return;
    }
    _entry = '${_entry!}$more';
    _at = clock();
  }

  /// The waiting number, once. Null when there is none or it went stale.
  static String? take() {
    if (!isPending) return null;
    final entry = _entry;
    _entry = null;
    _at = null;
    return entry;
  }

  @visibleForTesting
  static void debugClear() {
    _entry = null;
    _at = null;
    clock = DateTime.now;
  }
}
