/// Tells a queue event that moved to another item from one that did not.
///
/// The queue speaks for every change: the next episode, but also the three
/// events of a reopen after a failure (cleared, set back, the rest added) and
/// the next season's episodes being added ahead of time. A player that
/// counted each as "another episode" asked "Are you still watching?" early
/// and brought a dismissed Next Up card back (Fable review 2026-11-29, V-L1).
class QueueItemChange {
  QueueItemChange([String? current])
    : _id = (current == null || current.isEmpty) ? null : current;

  String? _id;

  /// True when [id] is an item and not the one last seen. No item (the queue
  /// cleared in the middle of a reopen) is not a move, and is not remembered.
  bool movedTo(String? id) {
    if (id == null || id.isEmpty || id == _id) return false;
    _id = id;
    return true;
  }
}
