import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../util/mtv_probe.dart';
import 'remote_colour_buttons.dart';
import 'remote_command.dart';
import 'remote_command_defaults.dart';
import 'remote_command_map.dart';
import 'remote_language_option.dart';

/// Hands a remote command to whatever owns the remote right now.
///
/// **Key events are not intercepted here.** Each screen asks
/// [RemoteCommandMap.fromKeyEvent] about a key inside its own key handler,
/// just before the point where it would have ignored the key, and dispatches
/// from there with `startAt: this`. That keeps every existing ordering clause
/// on those screens (the top menu, a sheet, Calm, the in-host guide) exactly
/// where it was. The app root does the same for keys no screen took.
///
/// **Native commands arrive here directly**: the "123" and colour presses and
/// the Guide activity on [RemoteCommandWire.channel], Now Playing commands
/// through `AppleTvBackend` (the video events channel). They go to the top
/// handler, down the stack while handlers pass, then to [fallback].
///
/// Before any handler: the app-wide [guard] (screensaver, cold open, text
/// entry), then the duplicate check ([RemoteCommandDefaults.dedupWindow]).
/// Every dispatch writes one `MTV-CMD` probe line in a debug or profile build.
class RemoteCommandRouter {
  RemoteCommandRouter({
    DateTime Function()? clock,
    Duration dedupWindow = RemoteCommandDefaults.dedupWindow,
    void Function(String line)? probeSink,
  })  : _clock = clock ?? DateTime.now,
        _dedupWindow = dedupWindow,
        _probeSink = probeSink;

  /// The app's router. Replaced only by tests, through [debugReset].
  static RemoteCommandRouter instance = RemoteCommandRouter();

  @visibleForTesting
  static void debugReset({
    DateTime Function()? clock,
    void Function(String line)? probeSink,
  }) {
    instance = RemoteCommandRouter(clock: clock, probeSink: probeSink);
  }

  static const MethodChannel _channel = MethodChannel(RemoteCommandWire.channel);

  final DateTime Function() _clock;
  final Duration _dedupWindow;
  final void Function(String line)? _probeSink;

  final List<RemoteCommandHandler> _stack = <RemoteCommandHandler>[];

  /// The app-wide handler for screens that do not have one of their own
  /// (home, recordings, detail). Set by `lib/app.dart` on Apple TV.
  RemoteCommandHandler? fallback;

  /// What a colour button has been given, or null for none. The app's is
  /// [RemoteColourButtons.commandFor]; a test may pass its own.
  RemoteCommand? Function(RemoteCommand colour) colourCommand =
      RemoteColourButtons.commandFor;

  /// The app-wide guard. Returns the guard that is up, or null. May have a
  /// side effect for a native command (waking the screensaver), which is why
  /// it is given the event.
  RemoteCommandGuard? Function(RemoteCommandEvent event)? guard;

  /// Every handler, bottom first. For tests and the probe.
  @visibleForTesting
  List<RemoteCommandHandler> get debugStack => List.unmodifiable(_stack);

  /// The screen at the top, for the probe line.
  String get topScreen =>
      _stack.isEmpty ? (fallback?.remoteCommandScreen ?? 'none') : _stack.last.remoteCommandScreen;

  /// True while any screen has a handler on the stack.
  bool get hasScreenHandler => _stack.isNotEmpty;

  void push(RemoteCommandHandler handler) {
    _stack.remove(handler);
    _stack.add(handler);
  }

  void remove(RemoteCommandHandler handler) => _stack.remove(handler);

  bool _attached = false;

  /// Starts listening for native commands and tells the native side it may
  /// send the ones it has been holding. Idempotent.
  void attachNative() {
    if (_attached) return;
    _attached = true;
    _channel.setMethodCallHandler((call) async {
      if (call.method == RemoteCommandWire.commandMethod) {
        dispatchNative(call.arguments);
      }
      return null;
    });
    unawaited(
      _channel.invokeMethod<void>(RemoteCommandWire.readyMethod).catchError(
        // No native side (a test, a platform without the bridge). Nothing to
        // be ready for.
        (Object _) {},
      ),
    );
  }

  /// A message from native code. Never throws.
  RemoteCommandResult dispatchNative(Object? payload) =>
      dispatch(RemoteCommandMap.fromNative(payload));

  // ---------------------------------------------------------------------
  // Dispatch
  // ---------------------------------------------------------------------

  /// The last arrival of each transport command, for [_isDuplicate].
  final Map<(RemoteCommand, bool), (RemoteCommandSource, DateTime)> _recent =
      <(RemoteCommand, bool), (RemoteCommandSource, DateTime)>{};

  static const Set<RemoteCommand> _dedupable = <RemoteCommand>{
    RemoteCommand.play,
    RemoteCommand.pause,
    RemoteCommand.playPause,
    RemoteCommand.stop,
    RemoteCommand.fastForward,
    RemoteCommand.rewind,
    RemoteCommand.scanEnd,
    RemoteCommand.skipForward,
    RemoteCommand.skipBackward,
    RemoteCommand.nextTrack,
    RemoteCommand.previousTrack,
  };

  /// True when this is the same transport command, at the same edge, that a
  /// DIFFERENT door delivered inside the window. The engine turns some Now
  /// Playing commands into key events and the app registers its own targets
  /// for the same commands, so one press can arrive twice (design 4.6 item
  /// 3). Two presses through the same door are two presses.
  bool _isDuplicate(RemoteCommandEvent event) {
    if (!_dedupable.contains(event.command) || event.isRepeat) return false;
    final edge = (event.command, event.isStart);
    final now = _clock();
    final last = _recent[edge];
    _recent[edge] = (event.source, now);
    if (last == null) return false;
    final (source, at) = last;
    return source != event.source && now.difference(at) < _dedupWindow;
  }

  /// Delivers [event]. With [startAt], delivery starts at that handler (a
  /// screen dispatching a key from its own key handler); without it, at the
  /// top of the stack. [RemoteCommandResult.passed] moves down the stack and
  /// then to [fallback].
  RemoteCommandResult dispatch(
    RemoteCommandEvent event, {
    RemoteCommandHandler? startAt,
  }) {
    final appGuard = guard?.call(event);
    if (appGuard != null) {
      _probe(event, screen: topScreen, result: RemoteCommandResult.dropped, guard: appGuard);
      return RemoteCommandResult.dropped;
    }
    if (_isDuplicate(event)) {
      _probe(event, screen: topScreen, result: RemoteCommandResult.duplicate);
      return RemoteCommandResult.duplicate;
    }
    // A colour given a job in Settings is that job's button from here on
    // (`remote_colour_buttons.dart`). After the duplicate check, which is
    // about the door a press came through, not what it has been given.
    if (event.command.isColour) {
      final given = colourCommand(event.command);
      if (given != null) event = event.withCommand(given);
    }

    final List<RemoteCommandHandler> order;
    if (startAt == null) {
      order = _stack.reversed.toList();
    } else {
      final index = _stack.lastIndexOf(startAt);
      order = index < 0
          ? <RemoteCommandHandler>[startAt]
          : _stack.sublist(0, index + 1).reversed.toList();
    }
    for (final handler in [...order, ?fallback]) {
      final screenGuard = handler.remoteCommandGuard;
      if (screenGuard != null && !handler.remoteCommandPassesGuard(event)) {
        _probe(event,
            screen: handler.remoteCommandScreen,
            result: RemoteCommandResult.dropped,
            guard: screenGuard);
        return RemoteCommandResult.dropped;
      }
      final result = handler.handleRemoteCommand(event);
      if (result == RemoteCommandResult.passed) continue;
      _probe(event, screen: handler.remoteCommandScreen, result: result);
      return result;
    }
    _probe(event, screen: topScreen, result: RemoteCommandResult.passed);
    return RemoteCommandResult.passed;
  }

  // ---------------------------------------------------------------------
  // Now Playing language options
  // ---------------------------------------------------------------------

  /// A Now Playing `enableLanguageOptionCommand` or
  /// `disableLanguageOptionCommand` (`remote_language_option.dart`), as the
  /// native message. Never throws.
  RemoteCommandResult dispatchLanguageOptionNative(Object? payload) =>
      dispatchLanguageOption(LanguageOptionCommand.fromWire(payload));

  /// Delivers [command] to the topmost screen that plays something with
  /// tracks ([LanguageOptionHandler]). The app-wide guard and that screen's
  /// own guard come first, exactly as for a command: under a Calm clip the
  /// engine is playing a vista, and a subtitle turned on there would be the
  /// vista's. A screen without tracks (the guide pushed over the picture) is
  /// passed over rather than asked, since it has nothing to turn on; the
  /// player underneath it is still playing.
  RemoteCommandResult dispatchLanguageOption(LanguageOptionCommand command) {
    final event = RemoteCommandEvent(
      command: RemoteCommand.unknown,
      source: RemoteCommandSource.nowPlaying,
      name: command.name,
    );
    final appGuard = guard?.call(event);
    if (appGuard != null) {
      _probeLanguage(command,
          screen: topScreen,
          result: RemoteCommandResult.dropped,
          guard: appGuard);
      return RemoteCommandResult.dropped;
    }
    for (final handler in _stack.reversed) {
      if (handler is! LanguageOptionHandler) continue;
      final screenGuard = handler.remoteCommandGuard;
      if (screenGuard != null) {
        _probeLanguage(command,
            screen: handler.remoteCommandScreen,
            result: RemoteCommandResult.dropped,
            guard: screenGuard);
        return RemoteCommandResult.dropped;
      }
      final result = handler.handleLanguageOption(command);
      if (result == RemoteCommandResult.passed) continue;
      _probeLanguage(command,
          screen: handler.remoteCommandScreen, result: result);
      return result;
    }
    _probeLanguage(command,
        screen: topScreen, result: RemoteCommandResult.passed);
    return RemoteCommandResult.passed;
  }

  void _probeLanguage(
    LanguageOptionCommand command, {
    required String screen,
    required RemoteCommandResult result,
    RemoteCommandGuard? guard,
  }) {
    final sink = _probeSink;
    if (sink == null && !mtvProbes) return;
    final line = RemoteCommandProbe.languageLine(
      command,
      screen: screen,
      result: result,
      guard: guard,
    );
    if (sink != null) {
      sink(line);
    } else {
      mtvProbe(line);
    }
  }

  void _probe(
    RemoteCommandEvent event, {
    required String screen,
    required RemoteCommandResult result,
    RemoteCommandGuard? guard,
  }) {
    final sink = _probeSink;
    if (sink == null && !mtvProbes) return;
    final line = RemoteCommandProbe.dispatchLine(
      event,
      screen: screen,
      result: result,
      guard: guard,
    );
    if (sink != null) {
      sink(line);
    } else {
      // Through mtvProbe, not debugPrint: mtvProbe also copies the line into
      // the app's log (mtvProbeSink), so a diagnostic report from the
      // television carries it. debugPrint alone reached only the device
      // console, and the 2026-09-24 Harmony run came back with no MTV-CMD line.
      mtvProbe(line);
    }
  }

  // ---------------------------------------------------------------------
  // The observe-only key probe
  // ---------------------------------------------------------------------

  /// A [HardwareKeyboard] handler that names every key before any screen sees
  /// it, and never handles one. Registered by `lib/app.dart` on Apple TV.
  /// [textInput] says whether a text field has the focus, in which case a key
  /// that could be a typed character is not identified at all.
  bool observeKey(KeyEvent event, {required bool textInput}) {
    final sink = _probeSink;
    if (sink == null && !mtvProbes) return false;
    final line = RemoteCommandProbe.keyLine(event, textInput: textInput);
    if (sink != null) {
      sink(line);
    } else {
      mtvProbe(line);
    }
    return false;
  }
}

/// The `MTV-CMD` probe lines, as pure functions so their shape is testable.
///
/// Two kinds of line, both prefixed `MTV-CMD`:
///
/// ```
/// MTV-CMD src=key name=pageUp logical=0x100000308 hid=0x7004b phase=down cmd=channelUp guard=none
/// MTV-CMD dispatch src=nowPlaying name=seekForward raw=- phase=begin cmd=fastForward screen=live result=acted handled=true guard=none
/// ```
///
/// The first is written for EVERY key, before any screen, so a button that
/// produces a key always leaves a line (`cmd=unmapped` when the table has no
/// meaning for it yet). The second is written for every command that reaches
/// the router, whichever door it came through. A button that leaves neither
/// line is one tvOS never delivered to the app.
///
/// NEVER A CHARACTER. The same remote can type a search over Bluetooth. A
/// key's character is never read, its label is never printed, and a key in
/// the Unicode plane (which is what a letter is) is named `key` with its
/// numbers redacted whenever a text field has the focus.
abstract final class RemoteCommandProbe {
  static String keyLine(KeyEvent event, {required bool textInput}) {
    final key = event.logicalKey;
    final phase = switch (event) {
      KeyDownEvent() => 'down',
      KeyRepeatEvent() => 'repeat',
      _ => 'up',
    };
    final command = RemoteCommandMap.commandForKey(key);
    // A logical key in the Unicode plane IS a character: its id is the code
    // point. Its USB usage says which key on a keyboard, which for a letter
    // is the same thing, and its command (digit4) names it too. None of them
    // is printed while a text field is focused.
    final printable = (key.keyId & LogicalKeyboardKey.planeMask) ==
        LogicalKeyboardKey.unicodePlane;
    final redact = textInput && printable;
    final cmd = redact
        ? '<redacted>'
        : RemoteCommandMap.isSiriKey(key)
            ? 'siri'
            : (command?.name ?? 'unmapped');
    final name = redact ? 'key' : (RemoteCommandMap.nameForKey(key) ?? 'key');
    final logical = redact ? '<redacted>' : '0x${key.keyId.toRadixString(16)}';
    final hid = redact
        ? '<redacted>'
        : '0x${event.physicalKey.usbHidUsage.toRadixString(16)}';
    return 'MTV-CMD src=key name=$name logical=$logical hid=$hid '
        'phase=$phase cmd=$cmd guard=${textInput ? 'textInput' : 'none'}';
  }

  /// The line for a Now Playing language option command:
  ///
  /// ```
  /// MTV-CMD dispatch src=nowPlaying name=enableLanguageOption kind=legible id=cc:1 tag=en auto=0 setting=nowPlayingItemOnly screen=live result=acted guard=none
  /// ```
  ///
  /// Ids and tags only, never a track's display name.
  static String languageLine(
    LanguageOptionCommand command, {
    required String screen,
    required RemoteCommandResult result,
    RemoteCommandGuard? guard,
  }) =>
      'MTV-CMD dispatch src=nowPlaying ${command.describe()} '
      'screen=$screen result=${result.name} guard=${guard?.name ?? 'none'}';

  static String dispatchLine(
    RemoteCommandEvent event, {
    required String screen,
    required RemoteCommandResult result,
    RemoteCommandGuard? guard,
  }) {
    final raw = event.raw;
    // A key dropped because a text field has the focus may be a digit the
    // viewer is typing: it is not identified.
    final redact = guard == RemoteCommandGuard.textInput &&
        event.source == RemoteCommandSource.key;
    final rawText = redact
        ? '<redacted>'
        : raw == null
            ? '-'
            : (event.source == RemoteCommandSource.key
                ? '0x${raw.toRadixString(16)}'
                : '$raw');
    final name = redact ? 'key' : event.name;
    final cmd = redact ? '<redacted>' : event.command.name;
    return 'MTV-CMD dispatch src=${event.source.name} name=$name '
        'raw=$rawText phase=${event.phase.name} cmd=$cmd '
        'screen=$screen result=${result.name} '
        'handled=${result == RemoteCommandResult.acted || result == RemoteCommandResult.reserved || result == RemoteCommandResult.duplicate} '
        'guard=${guard?.name ?? 'none'}';
  }
}

/// A Now Playing fast forward or rewind that began and has not ended: after
/// [RemoteCommandDefaults.heldThreshold] it is a held button.
///
/// Keys do not need this (a held key repeats); a Now Playing seek sends
/// begin, then nothing, then end.
class RemoteHoldTimer {
  RemoteHoldTimer({
    this.threshold = RemoteCommandDefaults.heldThreshold,
    Timer Function(Duration, void Function())? timerFactory,
  }) : _timerFactory = timerFactory ?? Timer.new;

  final Duration threshold;
  final Timer Function(Duration, void Function()) _timerFactory;
  Timer? _timer;

  bool get isArmed => _timer?.isActive ?? false;

  void start(void Function() onHeld) {
    cancel();
    _timer = _timerFactory(threshold, () {
      _timer = null;
      onHeld();
    });
  }

  void cancel() {
    _timer?.cancel();
    _timer = null;
  }

  void dispose() => cancel();
}
