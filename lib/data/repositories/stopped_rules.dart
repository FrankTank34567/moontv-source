/// The rules this app has stopped and the server has confirmed are gone, held
/// just long enough to outlive the server's own listing lag.
///
/// **Why this exists, measured rather than assumed.** The Recording Manager's
/// list comes from `GET /UnifiedSearch/Rules`, and on this server that response
/// is not read live: it is a snapshot the host rebuilds roughly every fifteen
/// minutes. Every write goes to the real recorder immediately, but the snapshot
/// does not learn about it until the next rebuild. Proved on the live server
/// 2026-09-13 by creating a rule and immediately asking for the list: the rule
/// was on disk and absent from the list. The same lag in the other direction is
/// what a viewer sees as a Stop that does not stop.
///
/// From the client log of the real report, times as the device recorded them:
///
/// ```text
/// 15:08:28.226  DELETE .../Rules/wf-c06acd2864   ->  200
/// 15:08:28.283  GET    .../Rules                 ->  200, rule still listed
/// 15:08:35.037  DELETE .../Rules/wf-c06acd2864   ->  404, it was already gone
/// 15:08:35.109  GET    .../Rules                 ->  200, rule still listed
/// ```
///
/// The rule really was deleted on the first press. The list kept showing it, so
/// the viewer pressed Stop again and was told it could not be removed.
///
/// **This does not paper over a disagreement; it settles one.** An id is only
/// held here after the server has said, about that exact id, either "deleted"
/// or "there is no such rule". Both answers mean the same thing about the
/// world, and the manager showing the row after that would be the list telling
/// the viewer something the recorder does not agree with.
///
/// **Two guards keep it from ever hiding a live rule.** Rule ids are derived
/// from what the rule matches, so setting the same thing up again mints the
/// same id. So [clear] is called on every rule this app creates, and nothing is
/// held longer than [window] regardless. The failure mode is therefore a row
/// that reappears for one refresh, never a rule that records invisibly.
library;

/// How long a confirmed-gone id is held.
///
/// The snapshot is rebuilt every fifteen minutes, so twenty leaves room for a
/// rebuild that starts late without ever becoming a long-lived claim.
const Duration _window = Duration(minutes: 20);

final Map<String, DateTime> _stopped = <String, DateTime>{};

/// Injectable clock, so the expiry can be tested without waiting twenty
/// minutes. Production never sets this.
DateTime Function() stoppedRulesClock = DateTime.now;

/// The window an id is held for.
Duration get window => _window;

/// Record that the server has confirmed this rule no longer exists.
void rememberStopped(String id) {
  if (id.isEmpty) return;
  _prune();
  _stopped[id] = stoppedRulesClock();
}

/// True while the manager should keep this row out of the list because the
/// server has said it is gone and its own listing has not caught up.
bool isStopped(String id) {
  if (id.isEmpty) return false;
  _prune();
  return _stopped.containsKey(id);
}

/// Forget every held id.
///
/// Called whenever this app creates a standing rule, because a new rule can be
/// minted with an id that was stopped a moment ago, and a rule that is really
/// recording must never be missing from the manager. Erring toward showing a
/// row too long is the only acceptable direction here.
void clearStopped() => _stopped.clear();

void _prune() {
  final now = stoppedRulesClock();
  _stopped.removeWhere((_, at) => now.difference(at) >= _window);
}
