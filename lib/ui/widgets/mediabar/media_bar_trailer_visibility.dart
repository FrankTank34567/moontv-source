/// Single source of truth for the media bar's trailer/backdrop crossfade.
///
/// SAFETY: this exists because the featured-media bar was reported to flash the
/// static backdrop in and out at random while a trailer played, which is a
/// photosensitive-seizure hazard rather than a cosmetic glitch. The opacity used
/// to be a bare `double` written from eight scattered places, so any stray
/// re-entry into a "reset to 0" path dropped the trailer layer for a frame or
/// two and popped the backdrop back at full brightness.
///
/// Everything the crossfade needs is derived from one small state machine here,
/// which enforces two invariants that make the flash unrepresentable:
///
///  1. [videoOpacity] is 1 only in [MediaBarTrailerStage.revealed], and a stage
///     can only reach `revealed` from `preparing` for the *same* item. Repeating
///     a prepare/reveal for the item that is already revealed is a no-op, so a
///     re-entrant caller can never produce a 1 -> 0 -> 1 blip. Leaving `revealed`
///     requires an explicit [stop] (or a [prepare] for a different item, which is
///     an implicit stop), so every drop to 0 is a deliberate, one-way transition.
///
///  2. [hidesBackdrop] implies `videoOpacity == 1`, and it is only ever set by
///     [markCoveringBackdrop] once the caller has confirmed the trailer layer has
///     finished fading in and is fully opaque on top of the backdrop. The
///     backdrop therefore only ever changes its own opacity underneath an opaque
///     video layer, where the change cannot be seen. Any prepare/stop clears it
///     synchronously, so the backdrop is already back before the trailer layer
///     starts fading out (or vanishes outright).
///
/// Pure Dart with no Flutter dependency, so the whole transition table is
/// unit-testable without media_kit, Media3 or AppleTvPreviewPlayer.
library;

/// The lifecycle of one trailer as far as the crossfade is concerned.
enum MediaBarTrailerStage {
  /// No trailer layer on screen. The backdrop owns the bar.
  idle,

  /// A trailer for [MediaBarTrailerVisibility.itemId] has been opened but has
  /// not proven it is rendering yet. Still fully backdrop.
  preparing,

  /// The trailer for [MediaBarTrailerVisibility.itemId] genuinely started and
  /// is the visible layer.
  revealed,
}

class MediaBarTrailerVisibility {
  MediaBarTrailerStage _stage = MediaBarTrailerStage.idle;
  String? _itemId;
  bool _coveringBackdrop = false;

  MediaBarTrailerStage get stage => _stage;

  /// The item the current stage belongs to, or null when [isIdle].
  String? get itemId => _itemId;

  bool get isIdle => _stage == MediaBarTrailerStage.idle;

  bool get isRevealed => _stage == MediaBarTrailerStage.revealed;

  /// Target opacity of the trailer video layer. Never anything but 0 or 1, and
  /// never 1 outside [MediaBarTrailerStage.revealed].
  double get videoOpacity => isRevealed ? 1.0 : 0.0;

  /// Whether the backdrop may stop painting. True only while the trailer layer
  /// is fully opaque over it, so toggling it is invisible either way.
  bool get hidesBackdrop => isRevealed && _coveringBackdrop;

  /// Whether this item already owns the pipeline, so a re-schedule for it would
  /// only restart something that is already prepared or playing.
  bool holds(String itemId) => !isIdle && _itemId == itemId;

  /// A trailer for [itemId] has opened. Returns whether the caller must rebuild.
  ///
  /// Re-preparing the item that is already preparing or revealed is a no-op:
  /// that is the guard that stops a re-entrant prepare from blinking the
  /// backdrop through a playing trailer. Preparing a *different* item implicitly
  /// stops the current one, which is a single one-way 1 -> 0 transition.
  bool prepare(String itemId) {
    if (_itemId == itemId && !isIdle) return false;
    _stage = MediaBarTrailerStage.preparing;
    _itemId = itemId;
    _coveringBackdrop = false;
    return true;
  }

  /// The trailer for [itemId] has proven it is rendering. Returns whether the
  /// caller must rebuild.
  ///
  /// Ignored unless this exact item is currently [MediaBarTrailerStage.preparing],
  /// so a stale async continuation can neither resurrect a stopped trailer nor
  /// reveal the wrong item's video over the current backdrop.
  bool reveal(String itemId) {
    if (_stage != MediaBarTrailerStage.preparing || _itemId != itemId) {
      return false;
    }
    _stage = MediaBarTrailerStage.revealed;
    return true;
  }

  /// The revealed trailer for [itemId] has finished fading in and is now fully
  /// opaque, so the backdrop underneath may stop painting. Returns whether the
  /// caller must rebuild.
  bool markCoveringBackdrop(String itemId) {
    if (!isRevealed || _itemId != itemId || _coveringBackdrop) return false;
    _coveringBackdrop = true;
    return true;
  }

  /// Tear the trailer layer down. Returns whether the caller must rebuild.
  bool stop() {
    if (isIdle && _itemId == null && !_coveringBackdrop) return false;
    _stage = MediaBarTrailerStage.idle;
    _itemId = null;
    _coveringBackdrop = false;
    return true;
  }
}
