import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../util/platform_detection.dart';

/// Which Picture in Picture door this device has.
enum PipPlatform {
  android,
  ios,

  /// System Picture in Picture on tvOS (`AppleTvPiPController.swift`),
  /// Stage 0 of `.spec/TVOS-CAPABILITIES-AND-PIP-2026-09-24.md` 1.7.
  appleTv,
  none,
}

/// The Apple TV wire, shared with
/// `tvos/Runner/Playback/Aether/AppleTvPiPController.swift` (`Wire`).
/// Changing a value here without the Swift side is caught by
/// `test/platform/pip_channel_protocol_drift_test.dart`.
abstract final class AppleTvPipWire {
  static const String channel = 'moonfin/appletv_pip';

  // Dart to native.
  static const String ready = 'ready';
  static const String start = 'startPiP';
  static const String stop = 'stopPiP';

  // Native to Dart.
  static const String possible = 'onPipPossible';
  static const String canStop = 'onPipCanStop';
  static const String changed = 'onPiPChanged';
  static const String action = 'onPiPAction';
  static const String failed = 'onPipFailed';

  /// The one action: the viewer chose Full Screen from the system menu.
  static const String restore = 'restore';

  /// The error code `startPiP` answers with when it is not possible.
  static const String unavailable = 'pip_unavailable';
}

class PipService {
  PipService({@visibleForTesting PipPlatform? platform})
      : _platform = platform ?? _detectPlatform() {
    final channel = _activeChannel;
    if (channel != null) {
      channel.setMethodCallHandler(_handleMethod);
    }
    if (_platform == PipPlatform.appleTv) {
      // Tells native it may push state. Native re-sends the current state on
      // this, so a restarted isolate catches up.
      unawaited(
        _appleTvChannel.invokeMethod<void>(AppleTvPipWire.ready).catchError(
          // No native side (a test, a build without the controller).
          (Object _) {},
        ),
      );
    }
  }

  static PipPlatform _detectPlatform() {
    if (PlatformDetection.isAppleTV) return PipPlatform.appleTv;
    if (PlatformDetection.isAndroid) return PipPlatform.android;
    if (PlatformDetection.isIOS) return PipPlatform.ios;
    return PipPlatform.none;
  }

  final PipPlatform _platform;
  PipPlatform get platform => _platform;

  static const _androidChannel = MethodChannel('org.moonfin.androidtv/pip');
  static const _iosChannel = MethodChannel('org.moonfin.ios/pip');
  static const _appleTvChannel = MethodChannel(AppleTvPipWire.channel);

  MethodChannel? get _activeChannel => switch (_platform) {
        PipPlatform.android => _androidChannel,
        PipPlatform.ios => _iosChannel,
        PipPlatform.appleTv => _appleTvChannel,
        PipPlatform.none => null,
      };

  bool _isInPiP = false;
  bool get isInPiP => _isInPiP;

  Object? _autoPiPOwner;

  bool _isIosPiPInitialized = false;

  bool _isScreenLocked = false;
  bool get isScreenLocked => _isScreenLocked;

  /// Apple TV, iPhone and iPad: whether the picture now playing can go into
  /// the corner (`isPictureInPicturePossible`, observed by native). False
  /// until native says otherwise, and false for every source native cannot
  /// bind. The in-player button is drawn only while this is true.
  bool _isPipPossible = false;
  bool get isPipPossible => _isPipPossible;

  /// Apple TV: whether ANY Picture in Picture window is up and can be closed,
  /// this app's or another's (tvOS `canStopPictureInPicture`).
  bool _canStopPip = false;
  bool get canStopPip => _canStopPip;

  final _pipChangedController = StreamController<bool>.broadcast();
  Stream<bool> get onPiPChanged => _pipChangedController.stream;

  final _actionController = StreamController<String>.broadcast();
  Stream<String> get onPiPAction => _actionController.stream;

  final _screenLockController = StreamController<bool>.broadcast();
  Stream<bool> get onScreenLock => _screenLockController.stream;

  final _possibleController = StreamController<bool>.broadcast();
  Stream<bool> get onPipPossible => _possibleController.stream;

  final _canStopController = StreamController<bool>.broadcast();
  Stream<bool> get onPipCanStop => _canStopController.stream;

  /// Apple TV: a start the system refused, as `domain:code`. Never a message.
  final _failedController = StreamController<String>.broadcast();
  Stream<String> get onPipFailed => _failedController.stream;

  bool _disposed = false;

  /// A native call, decoded. The tests drive it through the mock messenger.
  Future<dynamic> _handleMethod(MethodCall call) async {
    if (_disposed) return null;
    switch (call.method) {
      case 'onPiPChanged':
        _isInPiP = call.arguments == true;
        if (!_pipChangedController.isClosed) {
          _pipChangedController.add(_isInPiP);
        }
        return null;
      case 'onPiPAction':
        final action = call.arguments;
        if (action is String && !_actionController.isClosed) {
          _actionController.add(action);
        }
        return null;
      case 'onScreenLock':
        _isScreenLocked = call.arguments == true;
        if (!_screenLockController.isClosed) {
          _screenLockController.add(_isScreenLocked);
        }
        return null;
      case 'onPipReady':
        // Native has a bindable PiP source, so PiP requests work from
        // here on.
        _isIosPiPInitialized = true;
        return null;
      case AppleTvPipWire.possible:
        _isPipPossible = call.arguments == true;
        if (!_possibleController.isClosed) {
          _possibleController.add(_isPipPossible);
        }
        return null;
      case AppleTvPipWire.canStop:
        _canStopPip = call.arguments == true;
        if (!_canStopController.isClosed) {
          _canStopController.add(_canStopPip);
        }
        return null;
      case AppleTvPipWire.failed:
        final reason = call.arguments;
        if (!_failedController.isClosed) {
          _failedController.add(reason is String ? reason : 'unknown');
        }
        return null;
      default:
        return null;
    }
  }

  Future<void> enableAutoPiP(bool enabled, {Object? owner}) async {
    if (enabled) {
      _autoPiPOwner = owner;
    } else if (owner != null && !identical(_autoPiPOwner, owner)) {
      return;
    } else {
      _autoPiPOwner = null;
    }
    // tvOS has no automatic Picture in Picture: the 27 SDK marks
    // canStartPictureInPictureAutomaticallyFromInline API_UNAVAILABLE(tvos).
    // The viewer always starts it.
    if (_platform == PipPlatform.appleTv) return;
    final channel = _activeChannel;
    if (channel == null) return;
    try {
      if (_platform == PipPlatform.android) {
        await channel.invokeMethod('enableAutoPiP', {'enabled': enabled});
      } else if (_platform == PipPlatform.ios && !enabled) {
        await channel.invokeMethod('dismissPiP');
      }
    } catch (_) {}
  }

  /// iPhone and iPad: puts the picture in the corner, on a viewer's action in
  /// the foreground and from nothing else (Apple refuses a start from the
  /// background; the system's own automatic start covers leaving the app).
  /// False before native has a source (`onPipReady`), when native answered
  /// [AppleTvPipWire.unavailable], or with no native side.
  Future<bool> startIosPiP() async {
    if (_platform != PipPlatform.ios || _disposed) return false;
    if (!_isIosPiPInitialized) {
      return false;
    }
    try {
      await _iosChannel.invokeMethod('startPiP');
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Apple TV: puts the picture in the corner. False when it is not possible
  /// (native answered [AppleTvPipWire.unavailable]) or there is no native
  /// side. The window appearing is [onPiPChanged] `true`, not this result:
  /// the system can still refuse after accepting the request
  /// ([onPipFailed]).
  ///
  /// Apple allows this only on a viewer's action, never on its own
  /// ("Adopting Picture in Picture in a custom player"), so it is called
  /// from a remote command or a control and from nothing else.
  Future<bool> startPiP() async {
    if (_platform != PipPlatform.appleTv || _disposed) return false;
    try {
      await _appleTvChannel.invokeMethod<void>(AppleTvPipWire.start);
      return true;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Apple TV, iPhone and iPad: closes the corner window.
  Future<void> stopPiP() async {
    if (_disposed) return;
    try {
      switch (_platform) {
        case PipPlatform.appleTv:
          await _appleTvChannel.invokeMethod<void>(AppleTvPipWire.stop);
        case PipPlatform.ios:
          await _iosChannel.invokeMethod<void>('dismissPiP');
        case PipPlatform.android:
        case PipPlatform.none:
          return;
      }
    } on PlatformException {
      // Nothing to close.
    } on MissingPluginException {
      // No native side.
    }
  }

  /// iPhone and iPad: a restart of what plays in the window is coming that
  /// first asks the server and may take up to [within] before the engine
  /// has a source again (the away ladder's restart after its end). Native
  /// holds the window through a reload for
  /// `IosPiPController.reloadHoldSeconds` from the stop; told this, it holds
  /// it until [within] has passed, so a cold restart of the ladder never
  /// closes the window, and with it the channel, before the server has
  /// answered (review 2026-11-11, finding 9). Nothing elsewhere.
  Future<void> expectReload({required Duration within}) async {
    if (_disposed || _platform != PipPlatform.ios || !_isInPiP) return;
    try {
      await _iosChannel.invokeMethod<void>(
        'expectReload',
        <String, Object>{'seconds': within.inSeconds},
      );
    } on PlatformException {
      // An older native side: its own hold stands.
    } on MissingPluginException {
      // No native side.
    }
  }

  /// Apple TV, iPhone and iPad: one button, both ways. Closes this app's
  /// window when it is up, otherwise asks for one. Returns whether a request
  /// was sent.
  Future<bool> togglePictureInPicture() async {
    if (_platform != PipPlatform.appleTv && _platform != PipPlatform.ios) {
      return false;
    }
    if (_isInPiP) {
      await stopPiP();
      return true;
    }
    return _platform == PipPlatform.ios ? startIosPiP() : startPiP();
  }

  Future<void> updateIosTimeline({
    required int positionMs,
    required int durationMs,
    required bool isPlaying,
  }) async {
    if (_platform != PipPlatform.ios || !_isIosPiPInitialized) return;
    try {
      await _iosChannel.invokeMethod('updateTimeline', {
        'positionMs': positionMs,
        'durationMs': durationMs,
        'isPlaying': isPlaying,
      });
    } catch (_) {}
  }

  Future<void> updatePiPActions({required bool isPlaying}) async {
    if (_platform == PipPlatform.android && !_isInPiP) return;
    try {
      final channel = _activeChannel;
      if (channel == null) return;
      if (_platform == PipPlatform.android) {
        await channel.invokeMethod('updatePiPActions', {'isPlaying': isPlaying});
      } else if (_platform == PipPlatform.ios) {
        await channel.invokeMethod('updatePlaybackState', {'isPlaying': isPlaying});
      }
    } catch (_) {}
  }

  void dispose() {
    _disposed = true;
    _activeChannel?.setMethodCallHandler(null);
    _pipChangedController.close();
    _actionController.close();
    _screenLockController.close();
    _possibleController.close();
    _canStopController.close();
    _failedController.close();
  }
}
