import 'package:flutter/services.dart';

import '../util/focus/dpad_keys.dart';
import 'remote_command.dart';
import 'remote_command_defaults.dart';

/// Turns what arrives from tvOS into a [RemoteCommandEvent]. A pure table:
/// no state, no screen, no device.
///
/// Two inputs, because tvOS has two kinds of arrival:
///
///  * [fromKeyEvent] for the keyboard door. Flutter already delivers a
///    hardware keyboard key (`UIPress.key`) as a [KeyEvent], so each screen
///    asks this table about a key it would otherwise have ignored.
///  * [fromNative] for the other three doors, which native code forwards as a
///    small map (`tvos/Runner/RemoteCommandBridge.swift`, and the player
///    wrapper for Now Playing).
abstract final class RemoteCommandMap {
  /// Keys whose meaning is a fact about the key. Choices live in
  /// [RemoteCommandDefaults.keyAssignments], which is consulted first.
  ///
  /// The DOM-style keys (guide, info, dvr, exit, the colour keys, channel up
  /// and down) cannot reach an app from a UIKey on tvOS today: UIKit carries
  /// only the HID keyboard page (design 2.2). They are here so the table is
  /// complete for an engine or a synthesiser that ever emits them.
  static final Map<LogicalKeyboardKey, RemoteCommand> _facts =
      <LogicalKeyboardKey, RemoteCommand>{
    // Apple: "While your content plays, change the channel when your app
    // receives pageUp or pageDown", and in a guide, page. The screen decides
    // which, so both arrive as the channel commands.
    LogicalKeyboardKey.pageUp: RemoteCommand.channelUp,
    LogicalKeyboardKey.pageDown: RemoteCommand.channelDown,
    LogicalKeyboardKey.channelUp: RemoteCommand.channelUp,
    LogicalKeyboardKey.channelDown: RemoteCommand.channelDown,
    LogicalKeyboardKey.digit0: RemoteCommand.digit0,
    LogicalKeyboardKey.digit1: RemoteCommand.digit1,
    LogicalKeyboardKey.digit2: RemoteCommand.digit2,
    LogicalKeyboardKey.digit3: RemoteCommand.digit3,
    LogicalKeyboardKey.digit4: RemoteCommand.digit4,
    LogicalKeyboardKey.digit5: RemoteCommand.digit5,
    LogicalKeyboardKey.digit6: RemoteCommand.digit6,
    LogicalKeyboardKey.digit7: RemoteCommand.digit7,
    LogicalKeyboardKey.digit8: RemoteCommand.digit8,
    LogicalKeyboardKey.digit9: RemoteCommand.digit9,
    LogicalKeyboardKey.numpad0: RemoteCommand.digit0,
    LogicalKeyboardKey.numpad1: RemoteCommand.digit1,
    LogicalKeyboardKey.numpad2: RemoteCommand.digit2,
    LogicalKeyboardKey.numpad3: RemoteCommand.digit3,
    LogicalKeyboardKey.numpad4: RemoteCommand.digit4,
    LogicalKeyboardKey.numpad5: RemoteCommand.digit5,
    LogicalKeyboardKey.numpad6: RemoteCommand.digit6,
    LogicalKeyboardKey.numpad7: RemoteCommand.digit7,
    LogicalKeyboardKey.numpad8: RemoteCommand.digit8,
    LogicalKeyboardKey.numpad9: RemoteCommand.digit9,
    LogicalKeyboardKey.numpadDecimal: RemoteCommand.channelSeparator,
    LogicalKeyboardKey.guide: RemoteCommand.guide,
    LogicalKeyboardKey.info: RemoteCommand.info,
    LogicalKeyboardKey.dvr: RemoteCommand.recordings,
    LogicalKeyboardKey.exit: RemoteCommand.exit,
    LogicalKeyboardKey.mediaRecord: RemoteCommand.record,
    LogicalKeyboardKey.colorF0Red: RemoteCommand.colourRed,
    LogicalKeyboardKey.colorF1Green: RemoteCommand.colourGreen,
    LogicalKeyboardKey.colorF2Yellow: RemoteCommand.colourYellow,
    LogicalKeyboardKey.colorF3Blue: RemoteCommand.colourBlue,
    LogicalKeyboardKey.mediaPlay: RemoteCommand.play,
    LogicalKeyboardKey.play: RemoteCommand.play,
    LogicalKeyboardKey.mediaPause: RemoteCommand.pause,
    LogicalKeyboardKey.pause: RemoteCommand.pause,
    LogicalKeyboardKey.mediaStop: RemoteCommand.stop,
    LogicalKeyboardKey.mediaFastForward: RemoteCommand.fastForward,
    LogicalKeyboardKey.mediaRewind: RemoteCommand.rewind,
    LogicalKeyboardKey.mediaSkipForward: RemoteCommand.skipForward,
    LogicalKeyboardKey.mediaSkipBackward: RemoteCommand.skipBackward,
    LogicalKeyboardKey.mediaTrackNext: RemoteCommand.nextTrack,
    LogicalKeyboardKey.mediaTrackPrevious: RemoteCommand.previousTrack,
    LogicalKeyboardKey.liveContent: RemoteCommand.live,
  };

  /// Names for the probe line. A logical key's `debugName` is compiled out
  /// of profile builds (it is built inside an assert), and a key's label can
  /// be a letter the viewer typed, so the probe names keys from this table
  /// and from nothing else.
  static final Map<LogicalKeyboardKey, String> _names = () {
    final names = <LogicalKeyboardKey, String>{
      LogicalKeyboardKey.pageUp: 'pageUp',
      LogicalKeyboardKey.pageDown: 'pageDown',
      LogicalKeyboardKey.channelUp: 'channelUp',
      LogicalKeyboardKey.channelDown: 'channelDown',
      LogicalKeyboardKey.numpadDecimal: 'numpadDecimal',
      LogicalKeyboardKey.guide: 'guide',
      LogicalKeyboardKey.info: 'info',
      LogicalKeyboardKey.dvr: 'dvr',
      LogicalKeyboardKey.exit: 'exit',
      LogicalKeyboardKey.mediaRecord: 'mediaRecord',
      LogicalKeyboardKey.colorF0Red: 'colorF0Red',
      LogicalKeyboardKey.colorF1Green: 'colorF1Green',
      LogicalKeyboardKey.colorF2Yellow: 'colorF2Yellow',
      LogicalKeyboardKey.colorF3Blue: 'colorF3Blue',
      LogicalKeyboardKey.mediaPlay: 'mediaPlay',
      LogicalKeyboardKey.play: 'play',
      LogicalKeyboardKey.mediaPause: 'mediaPause',
      LogicalKeyboardKey.pause: 'pause',
      LogicalKeyboardKey.mediaStop: 'mediaStop',
      LogicalKeyboardKey.mediaFastForward: 'mediaFastForward',
      LogicalKeyboardKey.mediaRewind: 'mediaRewind',
      LogicalKeyboardKey.mediaSkipForward: 'mediaSkipForward',
      LogicalKeyboardKey.mediaSkipBackward: 'mediaSkipBackward',
      LogicalKeyboardKey.mediaTrackNext: 'mediaTrackNext',
      LogicalKeyboardKey.mediaTrackPrevious: 'mediaTrackPrevious',
      LogicalKeyboardKey.liveContent: 'liveContent',
      LogicalKeyboardKey.home: 'home',
      LogicalKeyboardKey.end: 'end',
      LogicalKeyboardKey.tv: 'tv',
      // The Siri Remote's keys, named so the probe can say which one it was.
      LogicalKeyboardKey.arrowUp: 'arrowUp',
      LogicalKeyboardKey.arrowDown: 'arrowDown',
      LogicalKeyboardKey.arrowLeft: 'arrowLeft',
      LogicalKeyboardKey.arrowRight: 'arrowRight',
      LogicalKeyboardKey.select: 'select',
      LogicalKeyboardKey.enter: 'enter',
      LogicalKeyboardKey.numpadEnter: 'numpadEnter',
      LogicalKeyboardKey.escape: 'escape',
      LogicalKeyboardKey.goBack: 'goBack',
      LogicalKeyboardKey.browserBack: 'browserBack',
      LogicalKeyboardKey.contextMenu: 'contextMenu',
      LogicalKeyboardKey.mediaPlayPause: 'mediaPlayPause',
    };
    const digits = <LogicalKeyboardKey>[
      LogicalKeyboardKey.digit0,
      LogicalKeyboardKey.digit1,
      LogicalKeyboardKey.digit2,
      LogicalKeyboardKey.digit3,
      LogicalKeyboardKey.digit4,
      LogicalKeyboardKey.digit5,
      LogicalKeyboardKey.digit6,
      LogicalKeyboardKey.digit7,
      LogicalKeyboardKey.digit8,
      LogicalKeyboardKey.digit9,
    ];
    const numpad = <LogicalKeyboardKey>[
      LogicalKeyboardKey.numpad0,
      LogicalKeyboardKey.numpad1,
      LogicalKeyboardKey.numpad2,
      LogicalKeyboardKey.numpad3,
      LogicalKeyboardKey.numpad4,
      LogicalKeyboardKey.numpad5,
      LogicalKeyboardKey.numpad6,
      LogicalKeyboardKey.numpad7,
      LogicalKeyboardKey.numpad8,
      LogicalKeyboardKey.numpad9,
    ];
    for (var i = 0; i < 10; i++) {
      names[digits[i]] = 'digit$i';
      names[numpad[i]] = 'numpad$i';
    }
    for (var i = 0; i < functionKeys.length; i++) {
      names[functionKeys[i]] = 'f${i + 1}';
    }
    return names;
  }();

  /// F1 to F24, in order. Every one a remote can carry; the ones with no
  /// assignment in [RemoteCommandDefaults.keyAssignments] are unmapped.
  static const List<LogicalKeyboardKey> functionKeys = <LogicalKeyboardKey>[
    LogicalKeyboardKey.f1,
    LogicalKeyboardKey.f2,
    LogicalKeyboardKey.f3,
    LogicalKeyboardKey.f4,
    LogicalKeyboardKey.f5,
    LogicalKeyboardKey.f6,
    LogicalKeyboardKey.f7,
    LogicalKeyboardKey.f8,
    LogicalKeyboardKey.f9,
    LogicalKeyboardKey.f10,
    LogicalKeyboardKey.f11,
    LogicalKeyboardKey.f12,
    LogicalKeyboardKey.f13,
    LogicalKeyboardKey.f14,
    LogicalKeyboardKey.f15,
    LogicalKeyboardKey.f16,
    LogicalKeyboardKey.f17,
    LogicalKeyboardKey.f18,
    LogicalKeyboardKey.f19,
    LogicalKeyboardKey.f20,
    LogicalKeyboardKey.f21,
    LogicalKeyboardKey.f22,
    LogicalKeyboardKey.f23,
    LogicalKeyboardKey.f24,
  ];

  /// Every key the table gives a meaning to, facts and choices together. For
  /// the Remote buttons page (`remote_button_guide.dart`), which asks
  /// [commandForKey] about each so it says what the screens do.
  static Iterable<LogicalKeyboardKey> get tableKeys => <LogicalKeyboardKey>{
        ..._facts.keys,
        ...RemoteCommandDefaults.keyAssignments.keys,
      };

  /// True for every key the Siri Remote sends, and for the other keys the app
  /// already gives a meaning to (Back, Select, the context menu). These are
  /// NEVER commands: this layer must not change a single thing the Siri
  /// Remote does.
  static bool isSiriKey(LogicalKeyboardKey key) =>
      key.isDirectional ||
      key.isSelectKey ||
      key.isBackKey ||
      key.isContextMenuKey ||
      key == LogicalKeyboardKey.mediaPlayPause;

  /// The command a key means, or null for a Siri key or a key with none.
  static RemoteCommand? commandForKey(LogicalKeyboardKey key) {
    if (isSiriKey(key)) return null;
    return RemoteCommandDefaults.keyAssignments[key] ?? _facts[key];
  }

  /// A key's name for the probe line, or null when the table has none (the
  /// probe then prints only the key's numbers, and only when that is safe).
  static String? nameForKey(LogicalKeyboardKey key) => _names[key];

  /// The command a key event carries, or null.
  ///
  /// A key coming up is only a command for fast forward and rewind, where it
  /// ends a hold ([RemoteCommand.scanEnd]); every other key's release is
  /// left alone. A repeat is delivered as a repeat, and each screen decides
  /// whether a held button means anything.
  static RemoteCommandEvent? fromKeyEvent(KeyEvent event) {
    final command = commandForKey(event.logicalKey);
    if (command == null) return null;
    final RemoteCommandPhase phase;
    var carried = command;
    if (event is KeyUpEvent) {
      if (command != RemoteCommand.fastForward &&
          command != RemoteCommand.rewind) {
        return null;
      }
      phase = RemoteCommandPhase.up;
      carried = RemoteCommand.scanEnd;
    } else if (event is KeyRepeatEvent) {
      phase = RemoteCommandPhase.repeat;
    } else {
      phase = RemoteCommandPhase.down;
    }
    return RemoteCommandEvent(
      command: carried,
      source: RemoteCommandSource.key,
      name: nameForKey(event.logicalKey) ?? 'key',
      raw: event.logicalKey.keyId,
      hid: event.physicalKey.usbHidUsage,
      phase: phase,
    );
  }

  /// The command in a native message, or [RemoteCommand.unknown]. Never
  /// throws: a message this table does not recognise is a button nobody has
  /// mapped yet, and the probe line is how it gets mapped.
  ///
  /// Shape (pinned by `remote_command_protocol_drift_test.dart`):
  /// `{source: press|userActivity|nowPlaying, name, raw?, hid?, phase?, ts?}`,
  /// plus `rate`, `previousRate` and `cardRate` on a Now Playing
  /// `changePlaybackRate` begin.
  static RemoteCommandEvent fromNative(Object? payload) {
    if (payload is! Map) {
      return const RemoteCommandEvent(
        command: RemoteCommand.unknown,
        source: RemoteCommandSource.press,
        name: 'malformed',
      );
    }
    final sourceName = payload[RemoteCommandWire.source]?.toString();
    final name = payload[RemoteCommandWire.name]?.toString() ?? '';
    final raw = _toInt(payload[RemoteCommandWire.raw]);
    final hid = _toInt(payload[RemoteCommandWire.hid]);
    final phase = _phaseFor(payload[RemoteCommandWire.phase]?.toString());
    final source = switch (sourceName) {
      'press' => RemoteCommandSource.press,
      'userActivity' => RemoteCommandSource.userActivity,
      'nowPlaying' => RemoteCommandSource.nowPlaying,
      'key' => RemoteCommandSource.key,
      _ => null,
    };
    final command = switch (source) {
      RemoteCommandSource.press => switch (raw) {
          32 => RemoteCommand.enterChannelNumber,
          33 => RemoteCommand.colours,
          _ => RemoteCommand.unknown,
        },
      RemoteCommandSource.userActivity =>
        name == 'guide' ? RemoteCommand.guide : RemoteCommand.unknown,
      RemoteCommandSource.nowPlaying => _nowPlaying(name, phase, payload),
      RemoteCommandSource.key || null => RemoteCommand.unknown,
    };
    return RemoteCommandEvent(
      command: command,
      source: source ?? RemoteCommandSource.press,
      name: name.isEmpty ? (sourceName ?? 'malformed') : name,
      raw: raw,
      hid: hid,
      phase: phase,
    );
  }

  static RemoteCommand _nowPlaying(
    String name,
    RemoteCommandPhase phase,
    Map<dynamic, dynamic> payload,
  ) {
    final ending = phase == RemoteCommandPhase.end;
    return switch (name) {
      'seekForward' => ending ? RemoteCommand.scanEnd : RemoteCommand.fastForward,
      'seekBackward' => ending ? RemoteCommand.scanEnd : RemoteCommand.rewind,
      // A tap of fast forward or rewind: the native side sends a begin and an
      // immediate end (`AetherPlayerWrapper.swift`), so the end is the one a
      // held press would send, and the begin's direction is read from its
      // rates.
      'changePlaybackRate' => ending
          ? RemoteCommand.scanEnd
          : scanForRate(
              rate: _toDouble(payload[RemoteCommandWire.rate]),
              previousRate: _toDouble(payload[RemoteCommandWire.previousRate]),
              cardRate: _toDouble(payload[RemoteCommandWire.cardRate]),
            ),
      'skipForward' => RemoteCommand.skipForward,
      'skipBackward' => RemoteCommand.skipBackward,
      'nextTrack' => RemoteCommand.nextTrack,
      'previousTrack' => RemoteCommand.previousTrack,
      'stop' => RemoteCommand.stop,
      'play' => RemoteCommand.play,
      'pause' => RemoteCommand.pause,
      'togglePlayPause' => RemoteCommand.playPause,
      _ => RemoteCommand.unknown,
    };
  }

  /// Which way a `changePlaybackRateCommand` points:
  /// [RemoteCommand.fastForward], [RemoteCommand.rewind], or
  /// [RemoteCommand.unknown] when it cannot be told.
  ///
  /// Apple says a SHORT press of a dedicated fast forward or rewind button
  /// arrives as this command, that "Each subsequent press of that button will
  /// increase the seek rate", and that "If the opposite button is pressed
  /// while seeking, it decreases the seek rate" (developer.apple.com/news/
  /// ?id=33cpm46r). It does not say what a REWIND press sends: its own sample
  /// sets a held rewind to -24.0, but `supportedPlaybackRates` says "Negative
  /// values are not supported". So every reading is covered, and the native
  /// probe line (`MTV-CMD native changePlaybackRate rate=...`) records what
  /// the television actually sends:
  ///
  ///  * a negative [rate] is rewind;
  ///  * a [rate] different from [previousRate] (the last rate command's, until
  ///    a play, pause, stop or held scan end) is fast forward when higher and
  ///    rewind when lower, which is the system stepping its own seek rate up
  ///    or down;
  ///  * otherwise a [rate] above the card's rate ([cardRate], never taken as
  ///    below normal speed) is fast forward, and one below it is rewind;
  ///  * the same rate as the card's, or no usable rate at all, is unknown.
  ///
  /// One known cost: if the system wraps a fifth fast forward tap back to
  /// normal speed (Apple: "Once someone passes the last seek rate, the player
  /// returns to its normal playback rate"), that tap reads as a step down.
  ///
  /// The rate itself is never played: each command is one rung of the app's
  /// own scan, as a key press or a Now Playing seek is.
  static RemoteCommand scanForRate({
    required double? rate,
    double? previousRate,
    double? cardRate,
  }) {
    if (rate == null || !rate.isFinite) return RemoteCommand.unknown;
    if (rate < 0) return RemoteCommand.rewind;
    if (previousRate != null && previousRate.isFinite && rate != previousRate) {
      return rate > previousRate
          ? RemoteCommand.fastForward
          : RemoteCommand.rewind;
    }
    final card = cardRate;
    final base = card == null || !card.isFinite || card < 1 ? 1.0 : card;
    if (rate > base) return RemoteCommand.fastForward;
    if (rate < base) return RemoteCommand.rewind;
    return RemoteCommand.unknown;
  }

  static RemoteCommandPhase _phaseFor(String? phase) => switch (phase) {
        'end' || 'cancel' || 'up' => RemoteCommandPhase.end,
        'changed' || 'repeat' => RemoteCommandPhase.repeat,
        _ => RemoteCommandPhase.begin,
      };

  static double? _toDouble(Object? value) => switch (value) {
        final num v => v.toDouble(),
        final String v => double.tryParse(v),
        _ => null,
      };

  static int? _toInt(Object? value) => switch (value) {
        final int v => v,
        final num v => v.toInt(),
        final String v => int.tryParse(v),
        _ => null,
      };
}

/// The native wire, shared with `tvos/Runner/RemoteCommandBridge.swift` and
/// `tvos/Runner/Playback/Aether/AetherPlayerWrapper.swift`. Changing a value
/// here without changing the Swift side is caught by
/// `test/input/remote_command_protocol_drift_test.dart`.
abstract final class RemoteCommandWire {
  static const String channel = 'moonfin/remote_commands';
  static const String commandMethod = 'command';
  static const String readyMethod = 'ready';

  /// The event name on `moonfin/appletv_video_events` for a Now Playing
  /// command the host decides the meaning of.
  static const String videoEvent = 'remoteCommand';

  static const String source = 'source';
  static const String name = 'name';
  static const String raw = 'raw';
  static const String hid = 'hid';
  static const String phase = 'phase';
  static const String timestamp = 'ts';

  /// A Now Playing `changePlaybackRate` begin only: the rate the event asked
  /// for, the rate the previous rate command asked for, and the rate the
  /// card last told the system. Read by [RemoteCommandMap.scanForRate].
  static const String rate = 'rate';
  static const String previousRate = 'previousRate';
  static const String cardRate = 'cardRate';
}
