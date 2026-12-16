import 'dart:async';

import 'package:playback_core/playback_core.dart';

import 'playback_failure_controller.dart';

/// Feeds a [PlaybackFailureController] from a [PlaybackManager]: what the
/// player says (playing, buffering, position, duration, bring-up) and the
/// engine's errors, across backend changes.
///
/// For the phone's players (iPhone and iPad: `VideoPlayerScreen`,
/// `LiveTvPlayerScreen`), whose controllers run in
/// [PlaybackFailureController.serverLossOnly] mode: the television's hosts
/// feed their controllers themselves, with their own holds (a seek, a Calm
/// break) in between.
class PlaybackFailureFeed {
  PlaybackFailureFeed(this.controller, this.manager);

  final PlaybackFailureController controller;
  final PlaybackManager manager;

  final _subs = <StreamSubscription<Object?>>[];
  StreamSubscription<Map<String, dynamic>>? _errorSub;
  bool _attached = false;

  void attach() {
    if (_attached) return;
    _attached = true;
    final state = manager.state;
    _noteItem();
    controller.noteDuration(state.duration);
    controller.notePlaying(state.isPlaying);
    controller.noteBuffering(state.isBuffering);
    _subs
      ..add(state.playingStream.listen(controller.notePlaying))
      ..add(state.bufferingStream.listen(controller.noteBuffering))
      ..add(state.positionStream.listen(controller.notePosition))
      ..add(state.durationStream.listen(controller.noteDuration))
      ..add(manager.queueService.queueChangedStream.listen((_) => _noteItem()))
      ..add(manager.bringupStateStream.listen((bringup) {
        // The item first: "a picture was seen" must mean this item's.
        _noteItem();
        controller.noteBringup(bringup);
      }))
      ..add(manager.backendChangedStream.listen(_listenForErrors));
    _listenForErrors(manager.backend);
  }

  /// Tells the controller which item is playing. The queue moving to another
  /// item (the next episode, another channel) is a new tune: the controller
  /// forgets the last item's picture and the place it last moved, so the
  /// next one is never reopened at the last one's final minute (Fable review
  /// 2026-11-29, V-H1). A reopen clears the queue and sets the same item
  /// back; no item, or the same one, changes nothing.
  void _noteItem() {
    String? id;
    try {
      final item = manager.queueService.currentItem;
      if (item != null) id = MediaStreamResolver.extractItemId(item);
    } catch (_) {
      id = null;
    }
    if (id == null || id.isEmpty) return;
    if (controller.noteItem(id)) {
      // The reset forgot the length, and its stream only speaks on a change.
      controller.noteDuration(manager.state.duration);
    }
  }

  void _listenForErrors(PlayerBackend? backend) {
    unawaited(_errorSub?.cancel());
    _errorSub = backend?.errorStream?.listen(
      // The phone keeps its own handling for every error; the controller
      // only asks the server about it.
      (event) => controller.notePlayerError(event),
      onError: (Object _) {},
    );
  }

  void detach() {
    if (!_attached) return;
    _attached = false;
    for (final sub in _subs) {
      unawaited(sub.cancel());
    }
    _subs.clear();
    unawaited(_errorSub?.cancel());
    _errorSub = null;
  }
}
