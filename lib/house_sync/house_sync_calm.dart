/// CALM! decided once for a whole sync (the server scripts
/// the design notes section 5). Pure.
///
/// LIVE TV: the leader's CALM! decides. Its breaks grow while they are
/// watched, marks reach each screen at a different poll, and the leader's
/// keep-behind decides when a break ends, so two screens deciding for
/// themselves would disagree. A follower never starts or ends a break by its
/// own reading (the live host blocks its CALM! while it follows); it enters
/// each break the leader names once ([HouseCalmFollower]) and comes back at
/// the moment the leader names, to the place it names. The starter's CALM!
/// choice holds for every screen (the owner 2026-11-26).
///
/// A screen with no CALM! over live (a phone, an iPad) stays in sync and
/// mutes for the break, with a short note (the owner 2026-11-26).
///
/// RECORDINGS: the breaks are fixed marks, so each screen's own CALM! starts
/// and ends the break when its synced position reaches the marks, and each
/// follows its own CALM! switch (the owner 2026-11-26). An early end on one screen
/// (Select) is a jump, shared as an ordinary seek; a screen in a break that
/// receives a seek leaves its break to that place ([HouseSyncController]).
library;

import 'house_sync_models.dart';

/// How far ahead the leader names a break's end, so every screen starts its
/// return at one moment (the leader waits for it too).
const int kHouseCalmExitLeadMs = 400;

enum HouseCalmStepKind { none, enter, exit, mute, unmute }

class HouseCalmStep {
  const HouseCalmStep._(
    this.kind, {
    this.n = 0,
    this.startMs = 0,
    this.endMs,
    this.fromMs = 0,
    this.returnMs,
    this.live = false,
  });

  static const HouseCalmStep none = HouseCalmStep._(HouseCalmStepKind.none);

  final HouseCalmStepKind kind;
  final int n;
  final int startMs;
  final int? endMs;
  final int fromMs;
  final int? returnMs;
  final bool live;

  @override
  String toString() => 'calm ${kind.name} n=$n'
      '${kind == HouseCalmStepKind.exit ? ' to ${live ? 'live' : '${returnMs}ms'}' : ''}';
}

/// A follower's side: each break entered once, left once.
class HouseCalmFollower {
  int _enteredN = 0;
  int _leftN = 0;
  bool _muted = false;

  bool get muted => _muted;

  /// This screen leads now and its sound was put back by the controller: a
  /// leader takes no follower steps, so nothing else would clear the mark.
  void clearMuted() => _muted = false;

  /// What this screen does now about the group's [calm].
  ///
  /// [canCalm]: the screen can put a CALM! clip over live (the TV's live
  /// host); else it mutes. [localInBreak]: its own clip is up now.
  HouseCalmStep step({
    required HouseCalmState calm,
    required bool liveGroup,
    required bool canCalm,
    required bool localInBreak,
    required int serverNowMs,
  }) {
    if (!liveGroup) {
      if (_muted) {
        _muted = false;
        return const HouseCalmStep._(HouseCalmStepKind.unmute);
      }
      return HouseCalmStep.none;
    }
    if (calm.on) {
      if (calm.n <= _enteredN) return HouseCalmStep.none;
      _enteredN = calm.n;
      if (!canCalm) {
        if (_muted) return HouseCalmStep.none;
        _muted = true;
        return HouseCalmStep._(HouseCalmStepKind.mute, n: calm.n);
      }
      if (localInBreak) return HouseCalmStep.none;
      return HouseCalmStep._(
        HouseCalmStepKind.enter,
        n: calm.n,
        startMs: calm.startMs,
        endMs: calm.endMs,
        fromMs: calm.fromMs,
      );
    }
    // Off: the break the group last named is over, from its exit moment.
    final exitAt = calm.exitAtMs;
    if (exitAt != null && serverNowMs < exitAt) return HouseCalmStep.none;
    if (_muted) {
      _muted = false;
      _leftN = calm.n;
      return HouseCalmStep._(HouseCalmStepKind.unmute, n: calm.n);
    }
    if (calm.n == 0 || calm.n <= _leftN) return HouseCalmStep.none;
    _leftN = calm.n;
    if (!localInBreak) return HouseCalmStep.none;
    return HouseCalmStep._(
      HouseCalmStepKind.exit,
      n: calm.n,
      returnMs: calm.returnMs,
      live: calm.live,
    );
  }

  /// A screen joining mid-sync starts counting from the group's.
  void seed(HouseCalmState calm) {
    if (!calm.on) {
      _enteredN = calm.n;
      _leftN = calm.n;
    }
  }
}

/// The leader's side: its own CALM!'s breaks as the group's.
class HouseCalmLeader {
  int _n = 0;

  int get n => _n;

  /// Continue the group's numbering (a screen that became leader).
  void seed(int n) {
    if (n > _n) _n = n;
  }

  HouseCalmState entered({
    required int startMs,
    int? endMs,
    required int fromMs,
    required int serverNowMs,
  }) {
    _n++;
    return HouseCalmState(
      on: true,
      n: _n,
      startMs: startMs,
      endMs: endMs,
      fromMs: fromMs,
      atMs: serverNowMs,
    );
  }

  HouseCalmState exiting({
    required HouseCalmState from,
    required int returnMs,
    required bool live,
    required int serverNowMs,
  }) =>
      HouseCalmState(
        on: false,
        n: from.n == 0 ? _n : from.n,
        startMs: from.startMs,
        endMs: from.endMs,
        fromMs: from.fromMs,
        atMs: from.atMs,
        exitAtMs: serverNowMs + kHouseCalmExitLeadMs,
        returnMs: returnMs,
        live: live,
      );
}

/// A screen that becomes leader while the group's break is on (the leader
/// left mid-break): when it leaves the break and where to. With a published
/// end, at that end, at the moment the end is reached; without one, now, to
/// the break's own place (the commercials, never lost programme).
({int exitAtMs, int returnMs}) houseCalmInheritedExit(
  HouseCalmState calm, {
  required int serverNowMs,
}) {
  final place = calm.fromMs + (serverNowMs - calm.atMs);
  final end = calm.endMs;
  if (end != null && end > place) {
    return (exitAtMs: calm.atMs + (end - calm.fromMs), returnMs: end);
  }
  return (exitAtMs: serverNowMs, returnMs: end ?? place);
}
