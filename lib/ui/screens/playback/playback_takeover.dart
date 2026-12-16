import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:playback_core/playback_core.dart';

import '../../../util/mtv_probe.dart';

/// Releases decoded-image memory before a full-screen playback surface takes
/// over.
///
/// Games and video are memory-hungry in a way the rest of the app is not. The
/// game hosts allocate frame buffers plus a core's own heap, or run a whole
/// WebAssembly emulator in a separate WebView process the OS kills outright
/// when memory runs short (buglog bug-033, a 3 GB Shield with ~46 MB free).
/// A 4K Dolby Vision decode is no lighter, the codec alone was holding 75 MB
/// of graphics buffers when a 2 GB onn box was killed mid-playback.
///
/// Pausing artwork work stops new allocations but frees nothing already
/// resident. This drops what is held, so the memory goes to the decoder
/// instead. Nothing artwork-backed is visible behind a full-screen surface,
/// so clearing live images costs only a re-decode of whatever the user
/// returns to, and buys headroom on exactly the low-end hardware that needs
/// it most.
void releaseImageMemoryForPlayback() {
  final cache = PaintingBinding.instance.imageCache;
  cache.clear();
  cache.clearLiveImages();
}

/// Detaches any lingering IME connection before a playback surface takes over
/// input.
///
/// The browse and search screens have text fields, and focusing one binds the
/// system IME to this app. That binding is not released when the field loses
/// focus, Android keeps `mBoundToMethod=true` with `mServedView=null`, so
/// every subsequent key, including the d-pad, is offered to the IME before it
/// reaches us. Once the IME's channel goes stale that send fails (EPIPE), and
/// the input dispatcher then holds the next key back, logging "Waiting to
/// send key ... because there are unprocessed events that may cause focus to
/// change". The symptom is exactly what it sounds like: presses that arrive
/// late or appear to stick.
///
/// Nothing on a full-screen playback surface wants a text connection, so drop
/// it on the way in. Flutter re-attaches on its own the next time a field is
/// focused, via the setClient it always sends.
void detachTextInputForPlayback() {
  FocusManager.instance.primaryFocus?.unfocus();
  SystemChannels.textInput.invokeMethod<void>('TextInput.hide');
  SystemChannels.textInput.invokeMethod<void>('TextInput.clearClient');
}

/// Ends [held], the programme a host kept behind a panel (paused, or playing
/// silently behind Home), when something chosen inside the panel takes
/// playback over. Returns the stop, or null when there was nothing to stop.
///
/// THE NEW PLAYER MAY NEVER TOUCH THE MANAGER. A film, an episode or a song
/// starts through `PlaybackManager.playItems`, whose own stop ends what was
/// there (and the panel's mark, `releaseServerResourcesWhenStopped`, gives
/// the tuner back with it). A trailer does not: it has a preview player of
/// its own (`AppleTvPreviewPlayer`, media_kit elsewhere), and neither do a
/// photo, a game or the external player. the owner, 2026-11-10 20:33 local time: "I tried
/// to watch a trailer and the tv audio played alongside it". The channel
/// behind Home played on under the trailer for 75 seconds, at the full volume
/// the retiring host had just written into its engine, holding its stream,
/// its tuner and its memory, until Live TV was chosen again.
///
/// So the host ends it itself, and only while the manager's queue still
/// holds it: a programme that already took the manager (`playItems` called
/// before the push, as a song's is) has stopped it on its way in, and a stop
/// from here would end the new one. A queue that still holds it (a queue
/// advance keeps the same queue) means nothing else has asked; the launcher
/// that pushes the film player before its `playItems` gets the same answer,
/// and its `playItems` then waits on this stop, as a channel change waits on
/// the release before it asks for the next channel.
Future<void>? endHeldProgrammeForTakeover(
  PlaybackManager manager,
  Object? held, {
  required String what,
}) {
  if (held == null) return null;
  final stillHeld = manager.queueService.items.any(
    (item) => identical(item, held),
  );
  if (!stillHeld) {
    mtvProbe('MTV-PANEL takeover-stop none: the new programme has the manager, '
        '$what was ended on its way in');
    return null;
  }
  mtvProbe('MTV-PANEL takeover-stop: nothing else stopped $what; stopping it '
      'and giving its stream back');
  return manager.stopAndReleaseServerResources().catchError((Object _) {});
}
