import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:jellyfin_preference/jellyfin_preference.dart';

/// Utility for PIN code hashing and verification.
///
/// Uses SHA-256 to store and verify user PINs securely.
/// PIN preferences are scoped per-user via prefixed keys.
class PinCodeUtil {
  final PreferenceStore _store;
  final String _userId;

  PinCodeUtil(this._store, this._userId);

  String get _pinHashKey => 'user_pin_hash_$_userId';
  String get _pinEnabledKey => 'user_pin_enabled_$_userId';

  /// Whether the user has a PIN enabled.
  bool get isPinEnabled => _store.getBool(_pinEnabledKey) ?? false;

  /// Hash a PIN string using SHA-256.
  static String hashPin(String pin) {
    final bytes = utf8.encode(pin);
    return sha256.convert(bytes).toString();
  }

  // A four-digit PIN is ten thousand guesses, and nothing counted them: a
  // child at the pad could walk through all of them (Fable review
  // 2026-11-29, D-L1). After [freeTries] wrong ones in a row the pad refuses
  // every entry for [firstLock], twice as long after each further wrong one,
  // up to [longestLock]. The count is kept with the PIN (per person, in the
  // preference store), so closing the pad or the app does not start it over.
  // "Forgot PIN?" still leads out, by signing in again.
  String get _wrongTriesKey => 'user_pin_wrong_tries_$_userId';
  String get _lockedUntilKey => 'user_pin_locked_until_$_userId';

  static const int freeTries = 5;
  static const Duration firstLock = Duration(seconds: 30);
  static const Duration longestLock = Duration(hours: 1);

  @visibleForTesting
  static DateTime Function() clock = DateTime.now;

  static Duration? _lastRefusalLock;

  /// How long the pad stays shut after the entry [verifyPin] last refused,
  /// or null when that refusal was a plain wrong PIN (or there was none).
  /// Read once: taking it clears it.
  static Duration? takeRefusalLock() {
    final lock = _lastRefusalLock;
    _lastRefusalLock = null;
    return lock;
  }

  /// How much longer every entry is refused, or null when the pad is open.
  Duration? get lockedFor {
    final until = _store.getInt(_lockedUntilKey);
    if (until == null) return null;
    final now = clock().millisecondsSinceEpoch;
    final left = until - now;
    if (left <= 0) return null;
    // A clock set back must not shut the pad for longer than any lock lasts.
    // The stored end is brought in too, not only the wait reported: a lock
    // written while the clock ran days ahead would otherwise keep refusing
    // the right PIN for those days (independent review of 505b0aeed).
    if (left > longestLock.inMilliseconds) {
      unawaited(_store.setInt(_lockedUntilKey, now + longestLock.inMilliseconds));
      return longestLock;
    }
    return Duration(milliseconds: left);
  }

  static Duration lockAfter(int wrongTries) {
    if (wrongTries < freeTries) return Duration.zero;
    final doublings = wrongTries - freeTries;
    if (doublings >= 7) return longestLock;
    final lock = firstLock * (1 << doublings);
    return lock > longestLock ? longestLock : lock;
  }

  /// Verify a PIN against the stored hash. While the pad is shut after too
  /// many wrong tries, every entry is refused, the right one too.
  bool verifyPin(String pin) {
    _lastRefusalLock = null;
    final storedHash = _store.getString(_pinHashKey);
    if (storedHash == null || storedHash.isEmpty) return false;
    final shut = lockedFor;
    if (shut != null) {
      _lastRefusalLock = shut;
      return false;
    }
    if (hashPin(pin) == storedHash) {
      if (_store.getInt(_wrongTriesKey) != null) {
        unawaited(_store.remove(_wrongTriesKey));
        unawaited(_store.remove(_lockedUntilKey));
      }
      return true;
    }
    final tries = (_store.getInt(_wrongTriesKey) ?? 0) + 1;
    unawaited(_store.setInt(_wrongTriesKey, tries));
    final lock = lockAfter(tries);
    if (lock > Duration.zero) {
      unawaited(_store.setInt(
        _lockedUntilKey,
        clock().add(lock).millisecondsSinceEpoch,
      ));
      _lastRefusalLock = lock;
    }
    return false;
  }

  Future<void> _forgetTries() async {
    await _store.remove(_wrongTriesKey);
    await _store.remove(_lockedUntilKey);
  }

  /// Set a new PIN (hashes and stores it).
  Future<void> setPin(String pin) async {
    await _store.setString(_pinHashKey, hashPin(pin));
    await _store.setBool(_pinEnabledKey, true);
    await _forgetTries();
  }

  /// Remove the PIN and disable it.
  Future<void> removePin() async {
    await _store.remove(_pinHashKey);
    await _store.setBool(_pinEnabledKey, false);
    await _forgetTries();
  }

  /// Enable or disable PIN without changing the hash.
  Future<void> setPinEnabled(bool enabled) async {
    await _store.setBool(_pinEnabledKey, enabled);
  }
}
