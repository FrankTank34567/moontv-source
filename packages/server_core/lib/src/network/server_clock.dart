import 'dart:io' show HttpDate;

/// The server's clock as this device reads it (review I6, 2026-11-22).
///
/// CALM! over live TV measures a buffer from the house's own stamps (its
/// start, its live edge, both written by the server's clock) against "now".
/// "Now" on the TV is the TV's clock, and any skew between the two moves
/// every decision by that much: the viewer lands that much off three minutes
/// behind, and Calm begins that much early or late. Every answer from the
/// server carries its clock in the HTTP `Date` header, so the client keeps
/// the difference and [now] answers in the server's time.
///
/// `Date` is whole seconds: each sample is taken as the middle of its
/// second, and [offset] is the median of the last [samples] answers, so one
/// slow answer moves nothing. Until an answer has been seen, [offset] is
/// zero and [now] is the device's clock, exactly as before.
abstract final class ServerClock {
  static const int samples = 9;

  /// The most a skew is believed: a `Date` further out than this is a
  /// misconfigured proxy, not a clock, and is not taken.
  static const Duration plausible = Duration(hours: 12);

  static final List<int> _offsetsMs = <int>[];
  static Duration _offset = Duration.zero;
  static DateTime Function() _deviceNow = DateTime.now;

  /// Server minus device.
  static Duration get offset => _offset;

  /// How many answers the offset rests on.
  static int get sampleCount => _offsetsMs.length;

  /// The server's time now, in UTC.
  static DateTime now() => _deviceNow().toUtc().add(_offset);

  /// A moment read off the device's clock, in the server's time.
  static DateTime toServer(DateTime device) => device.toUtc().add(_offset);

  /// One answer's `Date` header, received at [receivedAt] (device clock).
  static void noteDateHeader(String? date, {DateTime? receivedAt}) {
    if (date == null || date.isEmpty) return;
    DateTime server;
    try {
      server = HttpDate.parse(date);
    } catch (_) {
      return;
    }
    final at = (receivedAt ?? _deviceNow()).toUtc();
    final sample = server.add(const Duration(milliseconds: 500)).difference(at);
    if (sample.abs() > plausible) return;
    _offsetsMs.add(sample.inMilliseconds);
    while (_offsetsMs.length > samples) {
      _offsetsMs.removeAt(0);
    }
    final sorted = [..._offsetsMs]..sort();
    _offset = Duration(milliseconds: sorted[sorted.length ~/ 2]);
  }

  /// Tests only.
  static void debugReset({DateTime Function()? deviceNow}) {
    _offsetsMs.clear();
    _offset = Duration.zero;
    _deviceNow = deviceNow ?? DateTime.now;
  }
}
