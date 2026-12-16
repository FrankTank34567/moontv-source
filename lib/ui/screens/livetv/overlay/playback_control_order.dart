import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'live_playback_overlay.dart' show LiveOverlayControl;

/// How the remote reaches a drawer control without the drawer, so the
/// control can say so on its second line ("Hold ◀") and the viewer learns
/// the shortcut by seeing it.
///
/// Only the Siri Remote's own gestures count, because that is the remote
/// all the households hold. A universal remote's extra keys (Live, Record,
/// the colours) are listed in Settings > Live TV > Remote buttons; a control
/// that only such a key reaches is a control with no shortcut here.
///
/// Measured from the two hosts' root key handlers
/// (`appletv_livetv_overlay_host_screen.dart` and
/// `appletv_player_host_screen.dart`, `_rootKey`), over clean video:
///   * a tap of Left or Right skips 10 s back or forward (`_arrowSkip`,
///     `_glideBy`), unless "Left and right change channels" is on, on live
///     television only;
///   * holding Left or Right scans back or forward, and a forward scan stops
///     at the live edge (`TransportScanner`, "a forward scan that reaches the
///     live edge drops to 1x at the edge"), which is how a held Right gets
///     back to live;
///   * the Play/Pause button plays and pauses everywhere;
///   * Back over live video opens the guide.
enum RemoteShortcut {
  pressLeft,
  holdLeft,
  pressRight,
  holdRight,
  playPauseButton,
  back,
}

/// The order of the drawer's control row, and which controls go on its
/// first line.
///
/// the owner, 2026-10-17: *"We also need to reorder or double row the main
/// controls in the drawer during playback for anything. Most playback and
/// time shifting is available via shortcuts, so the first controls to be
/// presented should be the ones there's no shortcut for, subtitles, etc."*
///
/// So the vocabulary is split in two:
///  * the TOP line, first in the order and with the first focus: the
///    controls the remote has no gesture for (Subtitles, Audio, Record, Up
///    next, Keep, Delete);
///  * the BOTTOM line: the controls that repeat a gesture (the transport
///    cluster, Live, Start over, Guide), each with its gesture written under
///    its name.
///
/// When everything fits on one readable line the drawer draws one line in
/// this same order; when it does not, it draws the two lines (see
/// `LivePlaybackOverlay`).
///
/// THE PERSON'S ORDER. Settings > Live TV > Playback controls moves any
/// control anywhere, across the line break too, with the ↕ Move handle
/// (the owner, 2026-09-26: reorderable lists use the grab handle). Stored once per
/// person ([encode], `UserPreferences.playbackControlOrder`, synced through
/// `person_settings_sync.dart` as `all.playbackControlOrder`). The empty
/// string is the standard order, so a household that never opens the screen
/// stores nothing and follows any later change to the standard.
@immutable
class PlaybackControlOrder {
  const PlaybackControlOrder._(this.top, this.bottom);

  /// The first line, left to right.
  final List<LiveOverlayControl> top;

  /// The second line, left to right.
  final List<LiveOverlayControl> bottom;

  /// The standard order (the default).
  ///
  /// the owner, 2026-10-25: *"the new button row arrangements should put live and
  /// guide and any button that isn't time transport related in the first
  /// row"*; 2026-10-29: a Home button there too (*"several ways to Home"*).
  ///
  /// Top: everything that is not a move along the time axis. Subtitles
  /// first because it is the one a hard-of-hearing viewer reaches for every
  /// evening, then Audio, Picture quality (the owner 2026-11-14: "there is no
  /// quality control on the Apple tv side"; beside the other two lists of
  /// the picture's own settings), Record, Up next, Keep, Delete, Live, Guide and
  /// Home, in the owner's order. Go to series and Go to film (the owner, 2026-11-13)
  /// stand just before Home: like Home they take the viewer to a page and
  /// back, and on the iPhone and iPad that puts them beside Details, the
  /// other "about this show" button. A context offers one of the two at
  /// most, so the line never grows by two. Picture in Picture is the old control-row
  /// button, built only by a host that has not moved it to the drawer's
  /// picture row (both hosts have), so it is kept in the vocabulary and off
  /// the settings screen.
  ///
  /// Bottom: time transport only, the time axis left to right. Start over
  /// (the beginning) at the left end, then the transport cluster in the
  /// order every remote and every TV app puts it, Pause in its middle
  /// (TIVO-DESIGN-PRINCIPLES §1; owner, 2026-09-12).
  static const PlaybackControlOrder standard = PlaybackControlOrder._(
    <LiveOverlayControl>[
      LiveOverlayControl.subtitles,
      LiveOverlayControl.audio,
      LiveOverlayControl.quality,
      // The rest of Player Buttons (the owner, 2026-11-21), beside the three
      // above: together they are Player Buttons' slots, which it fills in
      // its own order (player_buttons_order.dart).
      LiveOverlayControl.speed,
      LiveOverlayControl.chapters,
      LiveOverlayControl.castAndCrew,
      LiveOverlayControl.zoom,
      LiveOverlayControl.info,
      LiveOverlayControl.favorite,
      LiveOverlayControl.syncPlay,
      LiveOverlayControl.record,
      LiveOverlayControl.upNext,
      LiveOverlayControl.keep,
      LiveOverlayControl.delete,
      LiveOverlayControl.live,
      LiveOverlayControl.guide,
      // Sync screens (the owner 2026-11-26): after Guide, so on the TV it is
      // usually in More; ↕ Move puts it anywhere.
      LiveOverlayControl.houseSync,
      LiveOverlayControl.goToSeries,
      LiveOverlayControl.goToFilm,
      LiveOverlayControl.home,
      LiveOverlayControl.pictureInPicture,
      // Not placed by anyone: the drawer adds it on the TV when a line has
      // more than six (the owner 2026-11-22). Kept in the order only because every
      // control is in it exactly once; decode adds it to an older string.
      LiveOverlayControl.more,
    ],
    <LiveOverlayControl>[
      LiveOverlayControl.startOver,
      LiveOverlayControl.rewind,
      LiveOverlayControl.back10,
      LiveOverlayControl.playPause,
      LiveOverlayControl.forward10,
      LiveOverlayControl.fastForward,
    ],
  );

  /// The first token of an order stored by this build (2026-10-29, the
  /// rows of [standard] above). An older build reads it as an unknown name
  /// and drops it; this build reads a string WITHOUT it as one written
  /// under the 2026-10-17 standard, which had Live and Guide on the bottom
  /// line, and moves them up (see [decode]).
  static const String version = 'v2';

  /// The token that separates the two lines in the stored string.
  static const String lineBreak = '|';

  /// Every control, top line first.
  List<LiveOverlayControl> get all => <LiveOverlayControl>[...top, ...bottom];

  /// Whether [control] is on the first line.
  bool isTop(LiveOverlayControl control) => top.contains(control);

  /// [available] split into the two lines in this order. A control not
  /// available in this context is left out; the order of the rest is kept.
  ({List<LiveOverlayControl> top, List<LiveOverlayControl> bottom}) arrange(
    Iterable<LiveOverlayControl> available,
  ) {
    final set = available.toSet();
    return (
      top: [
        for (final c in top)
          if (set.contains(c)) c,
      ],
      bottom: [
        for (final c in bottom)
          if (set.contains(c)) c,
      ],
    );
  }

  /// The gesture that does what [control] does, or null when the remote has
  /// none. [arrowsSkip] is false on live television while "Left and right
  /// change channels" is on: a tap of Left or Right is then a channel, not a
  /// skip, and Back 10 s and Forward 10 s have no gesture.
  static RemoteShortcut? shortcutOf(
    LiveOverlayControl control, {
    bool arrowsSkip = true,
  }) => switch (control) {
    LiveOverlayControl.rewind => RemoteShortcut.holdLeft,
    LiveOverlayControl.back10 => arrowsSkip ? RemoteShortcut.pressLeft : null,
    LiveOverlayControl.playPause => RemoteShortcut.playPauseButton,
    LiveOverlayControl.forward10 =>
      arrowsSkip ? RemoteShortcut.pressRight : null,
    LiveOverlayControl.fastForward => RemoteShortcut.holdRight,
    // A forward scan stops at the live edge.
    LiveOverlayControl.live => RemoteShortcut.holdRight,
    // A rewind runs back to the start of a file, and on live television
    // past the start of the programme (Start over is only offered while
    // that start is still held). the owner's "time shifting is available via
    // shortcuts" puts it with the transport.
    LiveOverlayControl.startOver => RemoteShortcut.holdLeft,
    LiveOverlayControl.guide => RemoteShortcut.back,
    LiveOverlayControl.record ||
    LiveOverlayControl.subtitles ||
    LiveOverlayControl.audio ||
    LiveOverlayControl.quality ||
    LiveOverlayControl.keep ||
    LiveOverlayControl.delete ||
    LiveOverlayControl.upNext ||
    LiveOverlayControl.goToSeries ||
    LiveOverlayControl.goToFilm ||
    // Home is on the top menu (Up from the bar), not on a gesture over the
    // picture.
    LiveOverlayControl.home ||
    LiveOverlayControl.pictureInPicture ||
    // Info has a key on a universal remote, not a Siri Remote gesture.
    LiveOverlayControl.speed ||
    LiveOverlayControl.chapters ||
    LiveOverlayControl.castAndCrew ||
    LiveOverlayControl.zoom ||
    LiveOverlayControl.info ||
    LiveOverlayControl.favorite ||
    LiveOverlayControl.syncPlay ||
    LiveOverlayControl.houseSync ||
    LiveOverlayControl.more => null,
  };

  /// The stored form: [version], the top line's names, [lineBreak], the
  /// bottom line's. The standard order is stored as the empty string.
  String encode() {
    if (this == standard) return '';
    return [
      version,
      for (final c in top) c.name,
      lineBreak,
      for (final c in bottom) c.name,
    ].join(',');
  }

  /// Reads a stored order. Empty, unreadable or from another build: the
  /// standard order. Unknown names are dropped; a control the string does
  /// not name (one added after it was written) goes where the standard order
  /// puts it, on the line the standard puts it on, after the controls the
  /// string placed there. A string with no line break puts everything on
  /// the top line, which is what a person who moved the break to the end
  /// asked for.
  ///
  /// A string without the [version] token was written under the 2026-10-17
  /// standard, when Live and Guide stood on the bottom line because a
  /// gesture reaches them. the owner's 2026-10-25 rule (the bottom line is time
  /// transport only) reaches that person too: Live and Guide, when the
  /// string has them on the bottom line, go to the end of the top line in
  /// the standard's order; everything else the person placed stays.
  static PlaybackControlOrder decode(String? stored) {
    final raw = stored?.trim() ?? '';
    if (raw.isEmpty) return standard;
    final byName = {for (final c in LiveOverlayControl.values) c.name: c};
    final top = <LiveOverlayControl>[];
    final bottom = <LiveOverlayControl>[];
    var line = top;
    final parts = raw.split(',');
    final current = parts.first.trim() == version;
    for (final part in current ? parts.skip(1) : parts) {
      final name = part.trim();
      if (name == lineBreak) {
        line = bottom;
        continue;
      }
      final control = byName[name];
      if (control == null ||
          top.contains(control) ||
          bottom.contains(control)) {
        continue;
      }
      line.add(control);
    }
    if (top.isEmpty && bottom.isEmpty) return standard;
    if (!current) {
      for (final c in const [LiveOverlayControl.live, LiveOverlayControl.guide]) {
        if (bottom.remove(c)) top.add(c);
      }
    }
    for (final c in standard.top) {
      if (!top.contains(c) && !bottom.contains(c)) top.add(c);
    }
    for (final c in standard.bottom) {
      if (!top.contains(c) && !bottom.contains(c)) bottom.add(c);
    }
    return of(top, bottom);
  }

  /// An order from two lines. Every control must appear exactly once.
  static PlaybackControlOrder of(
    List<LiveOverlayControl> top,
    List<LiveOverlayControl> bottom,
  ) {
    assert(
      {...top, ...bottom}.length == LiveOverlayControl.values.length &&
          top.length + bottom.length == LiveOverlayControl.values.length,
      'every control exactly once',
    );
    return PlaybackControlOrder._(
      List<LiveOverlayControl>.unmodifiable(top),
      List<LiveOverlayControl>.unmodifiable(bottom),
    );
  }

  /// [control] moved one step up ([up] true) or down the settings list, which
  /// is the top line, the break, then the bottom line. A step across the
  /// break moves the control to the other line and nothing else. Null when
  /// there is nowhere to go (the first or last place).
  PlaybackControlOrder? moved(LiveOverlayControl control, {required bool up}) {
    final t = [...top];
    final b = [...bottom];
    final ti = t.indexOf(control);
    if (ti >= 0) {
      if (up) {
        if (ti == 0) return null;
        t.insert(ti - 1, t.removeAt(ti));
      } else if (ti == t.length - 1) {
        // Down from the end of the top line: to the head of the bottom line.
        t.removeAt(ti);
        b.insert(0, control);
      } else {
        t.insert(ti + 1, t.removeAt(ti));
      }
      return of(t, b);
    }
    final bi = b.indexOf(control);
    if (bi < 0) return null;
    if (up) {
      if (bi == 0) {
        // Up from the head of the bottom line: to the end of the top line.
        b.removeAt(0);
        t.add(control);
      } else {
        b.insert(bi - 1, b.removeAt(bi));
      }
    } else {
      if (bi == b.length - 1) return null;
      b.insert(bi + 1, b.removeAt(bi));
    }
    return of(t, b);
  }

  @override
  bool operator ==(Object other) =>
      other is PlaybackControlOrder &&
      listEquals(other.top, top) &&
      listEquals(other.bottom, bottom);

  @override
  int get hashCode => Object.hash(Object.hashAll(top), Object.hashAll(bottom));

  @override
  String toString() =>
      'PlaybackControlOrder(${top.map((c) => c.name).join(',')} | '
      '${bottom.map((c) => c.name).join(',')})';
}

/// The glyphs a [RemoteShortcut] is drawn with: Material icons, which the
/// app bundles, never a text character the tvOS font may not have (the same
/// reason the ↕ Move handle draws [Icons.swap_vert]).
List<IconData> remoteShortcutGlyphs(RemoteShortcut shortcut) =>
    switch (shortcut) {
      RemoteShortcut.pressLeft ||
      RemoteShortcut.holdLeft => const [Icons.arrow_left_rounded],
      RemoteShortcut.pressRight ||
      RemoteShortcut.holdRight => const [Icons.arrow_right_rounded],
      // The Siri Remote's own mark on that button: play and pause together.
      RemoteShortcut.playPauseButton => const [
        Icons.play_arrow_rounded,
        Icons.pause_rounded,
      ],
      RemoteShortcut.back => const <IconData>[],
    };
