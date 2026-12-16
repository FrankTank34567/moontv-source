import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../util/platform_detection.dart';

/// Why voice search is or is not on offer right now.
enum OnDeviceVoiceAvailability {
  /// This box cannot do it, at any point, and never will until it is replaced.
  unsupported,

  /// Everything needed is in place.
  ready,

  /// It could work, but the language has not been fetched onto the box yet.
  modelMissing,

  /// The language is being fetched.
  modelDownloading,

  /// Nothing is connected that can listen.
  noMicrophone,
}

enum OnDeviceVoicePermission { granted, denied, undetermined }

typedef OnDeviceVoiceTextListener =
    void Function(String text, {required bool isFinal});

/// Speech to text that runs on the Apple TV itself and feeds the app's own
/// search. It resolves against the viewer's channels and recordings, not
/// against any service, and once the language has been fetched it needs no
/// connection at all.
///
/// The whole point of [isOffered] is that the search screen asks before it
/// draws anything. An Apple TV has no microphone of its own, so for most
/// viewers the honest answer is no, and the correct behaviour then is to show
/// nothing rather than a microphone that cannot hear them.
class OnDeviceVoiceSearchController extends ChangeNotifier {
  OnDeviceVoiceSearchController({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel('moonfin/voice_search');

  final MethodChannel _channel;

  OnDeviceVoiceAvailability _availability =
      OnDeviceVoiceAvailability.unsupported;
  OnDeviceVoicePermission _permission = OnDeviceVoicePermission.undetermined;
  bool _isListening = false;
  bool _isStarting = false;
  bool _cancelledWhileStarting = false;
  bool _disposed = false;
  bool _checked = false;
  String? _lastFailureReason;

  OnDeviceVoiceAvailability get availability => _availability;
  OnDeviceVoicePermission get permission => _permission;
  bool get isListening => _isListening;
  bool get isStarting => _isStarting;
  String? get lastFailureReason => _lastFailureReason;

  /// Whether the microphone is worth drawing at all. A viewer who has never
  /// been asked for permission still counts, because asking is part of the
  /// first tap; a viewer who has said no does not, because tapping again would
  /// do nothing they can see.
  bool get isOffered =>
      _checked &&
      _availability == OnDeviceVoiceAvailability.ready &&
      _permission != OnDeviceVoicePermission.denied;

  static bool get _enabled => PlatformDetection.isAppleTV;

  OnDeviceVoiceTextListener? _onText;

  /// Reads the current state and, when the only thing missing is the language
  /// itself, quietly starts fetching it. Nothing is shown either way: if the
  /// fetch succeeds the microphone simply appears the next time this screen is
  /// opened, and if it does not, nothing was ever promised.
  Future<void> refreshAvailability({required String localeCode}) async {
    if (!_enabled) {
      _checked = true;
      return;
    }

    _channel.setMethodCallHandler(_handleNativeCall);

    try {
      final raw = await _channel.invokeMapMethod<String, dynamic>(
        'capabilities',
        {'locale': localeCode},
      );
      _availability = _parseAvailability(raw?['availability'] as String?);
      _permission = _parsePermission(raw?['permission'] as String?);
    } catch (_) {
      _availability = OnDeviceVoiceAvailability.unsupported;
      _permission = OnDeviceVoicePermission.undetermined;
    }

    _checked = true;
    notifyListeners();

    if (_availability == OnDeviceVoiceAvailability.modelMissing) {
      try {
        await _channel.invokeMethod('prepare', {'locale': localeCode});
      } catch (_) {}
    }
  }

  /// Starts listening. Returns true once audio is flowing. A false return has
  /// already updated [availability] and [permission], so the caller can simply
  /// stop offering the control rather than explain a failure.
  Future<bool> startListening({
    required String localeCode,
    required OnDeviceVoiceTextListener onText,
  }) async {
    if (!_enabled || _isListening || _isStarting) return _isListening;

    _cancelledWhileStarting = false;
    _onText = onText;
    _lastFailureReason = null;
    _isStarting = true;
    notifyListeners();

    Map<String, dynamic>? raw;
    try {
      raw = await _channel.invokeMapMethod<String, dynamic>('start', {
        'locale': localeCode,
      });
    } catch (_) {
      raw = null;
    }

    _isStarting = false;

    // The viewer left search (or pressed again) while the start was getting
    // ready, for one the microphone question. The start must not leave the
    // microphone open with nobody to close it.
    if (_cancelledWhileStarting || _disposed) {
      _cancelledWhileStarting = false;
      if (raw?['started'] == true) {
        try {
          await _channel.invokeMethod('cancel');
        } catch (_) {}
      }
      if (!_disposed) notifyListeners();
      return false;
    }

    if (raw?['started'] == true) {
      _isListening = true;
      notifyListeners();
      return true;
    }

    _applyFailure(raw?['reason'] as String?);
    notifyListeners();
    return false;
  }

  /// Stops listening but lets the last words finish arriving.
  Future<void> stopListening() async {
    if (!_enabled || !_isListening) return;
    _isListening = false;
    notifyListeners();
    try {
      await _channel.invokeMethod('stop');
    } catch (_) {}
  }

  /// Stops listening and throws away what was said.
  Future<void> cancelListening() async {
    if (!_enabled) return;
    if (_isStarting) _cancelledWhileStarting = true;
    _isListening = false;
    _onText = null;
    notifyListeners();
    try {
      await _channel.invokeMethod('cancel');
    } catch (_) {}
  }

  Future<dynamic> _handleNativeCall(MethodCall call) async {
    switch (call.method) {
      case 'onText':
        final args = call.arguments;
        if (args is! Map) return null;
        final text = (args['text'] as String? ?? '').trim();
        if (text.isEmpty) return null;
        final isFinal = args['isFinal'] as bool? ?? false;
        _onText?.call(text, isFinal: isFinal);
        if (isFinal && _isListening) {
          _isListening = false;
          notifyListeners();
        }
      case 'onError':
        final args = call.arguments;
        _applyFailure(args is Map ? args['reason'] as String? : null);
        _isListening = false;
        notifyListeners();
    }
    return null;
  }

  /// Turns a failure into the state that stops it being offered again, so the
  /// same dead control is never drawn twice.
  void _applyFailure(String? reason) {
    _lastFailureReason = reason;
    switch (reason) {
      case 'unsupported':
        _availability = OnDeviceVoiceAvailability.unsupported;
      case 'noMicrophone':
      case 'audioUnavailable':
        _availability = OnDeviceVoiceAvailability.noMicrophone;
      case 'modelUnavailable':
        _availability = OnDeviceVoiceAvailability.modelMissing;
      case 'permissionDenied':
        _permission = OnDeviceVoicePermission.denied;
    }
  }

  static OnDeviceVoiceAvailability _parseAvailability(String? value) =>
      switch (value) {
        'ready' => OnDeviceVoiceAvailability.ready,
        'modelMissing' => OnDeviceVoiceAvailability.modelMissing,
        'modelDownloading' => OnDeviceVoiceAvailability.modelDownloading,
        'noMicrophone' => OnDeviceVoiceAvailability.noMicrophone,
        _ => OnDeviceVoiceAvailability.unsupported,
      };

  static OnDeviceVoicePermission _parsePermission(String? value) =>
      switch (value) {
        'granted' => OnDeviceVoicePermission.granted,
        'denied' => OnDeviceVoicePermission.denied,
        _ => OnDeviceVoicePermission.undetermined,
      };

  @override
  void dispose() {
    _disposed = true;
    if (_enabled) {
      _channel.invokeMethod('cancel').catchError((_) => null);
    }
    _onText = null;
    super.dispose();
  }
}
