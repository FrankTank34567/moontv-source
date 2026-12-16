/// What is known about the Calm library right now.
///
/// Its own file, with nothing imported into it, so the viewer-facing wording
/// can name these states without dragging the server client in behind them.
library;

enum CalmAvailability {
  /// Nothing has been asked yet. Not the same as "there is none": the app has
  /// simply not looked.
  unknown,

  /// Looked, and could not get an answer. A control that depends on Calm must
  /// not claim it can work.
  unavailable,

  /// Looked, got an answer, and there is nothing in it.
  empty,

  /// There is at least one clip to play.
  ready,
}

extension CalmAvailabilityQueries on CalmAvailability {
  /// True when Calm is known not to be playable. [CalmAvailability.unknown] is
  /// deliberately false: the app has not looked, and "we have not checked" is
  /// not a reason to tell a viewer their television cannot do something.
  bool get knownUnplayable =>
      this == CalmAvailability.empty || this == CalmAvailability.unavailable;
}
