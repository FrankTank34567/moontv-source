import 'package:flutter/foundation.dart';

/// Whether the top menu drawer is down, and nothing else.
///
/// **Why a controller and not a `setState` bool.** The drawer is drawn by the
/// player hosts, but the thing that opens it is a key press handled in
/// `_rootKey`, the thing that closes it is `_onMenu`, and the thing that has to
/// know whether it is open is the Back guard. Three call sites on two screens,
/// each of which has to agree. [LiveOverlayStageController] exists for the
/// bottom drawer for the same reason, and this is deliberately the same shape
/// so the pair reads as one idea in the source as well as on the screen.
///
/// Deliberately NOT a stage machine. The bottom drawer has three stages because
/// it has two useful heights; the top drawer has one. Adding a stage enum here
/// to "match" would be symmetry for its own sake.
class TopMenuController extends ChangeNotifier {
  bool _isOpen = false;

  /// True while the menu is down and owns the remote.
  bool get isOpen => _isOpen;

  /// Bring the menu down. Idempotent: a second Up while it is already open is
  /// not a toggle, because the viewer who presses Up twice is trying to get
  /// INTO the menu, not out of it. Back is the only way out.
  void open() {
    if (_isOpen) return;
    _isOpen = true;
    notifyListeners();
  }

  void close() {
    if (!_isOpen) return;
    _isOpen = false;
    notifyListeners();
  }
}
