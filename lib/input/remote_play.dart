import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'remote_command.dart';
import 'remote_command_defaults.dart';
import 'remote_command_map.dart';
import 'remote_command_router.dart';
import '../util/focus/named_focus_node.dart';

/// Play on a menu plays the thing that has focus.
///
/// the owner, 2026-09-24: "Pressing play on anything should jump to playing it."
/// On a poster or card on Home and its rows, the detail screen, Recordings,
/// search results and an episode list, the remote's Play or Play/Pause button
/// starts that thing the way pressing Select and then Play would: the item
/// page's own play, so a part-watched film carries on from where it stopped
/// and a show plays its next episode. Inside a player Play/Pause is the
/// player's and nothing here is involved: every player host answers its keys
/// before they could reach a target below it, and no target is ever put
/// inside a player.
///
/// **Which buttons.** The Siri Remote's Play/Pause
/// ([LogicalKeyboardKey.mediaPlayPause], which is never a remote command:
/// [RemoteCommandMap.isSiriKey]) and the separate Play keys a television or
/// universal remote sends ([LogicalKeyboardKey.mediaPlay],
/// [LogicalKeyboardKey.play]). Pause is not Play and is left alone.
///
/// **How a thing says it can be played.** A [RemotePlayTarget] round it (or,
/// for a row that keeps focus on itself and moves an index,
/// [RemotePlay.register] on the row's own node). A key goes up the focus tree
/// from whatever has focus, so the NEAREST target answers: an episode card on
/// a show's page plays that episode, anywhere else on the page plays the
/// page's own item. A target that has nothing to play right now answers null,
/// and the key goes on up exactly as it did before.
///
/// **The other door.** A Play or Play/Pause that arrives as a command (the
/// Now Playing commands, when the app holds them) reaches
/// `AppRemoteCommandFallback` on a menu, which calls [playFocused]: the same
/// walk from the focus upwards, the same targets.
abstract final class RemotePlay {
  /// The keys that mean Play here.
  static bool isPlayKey(LogicalKeyboardKey key) =>
      key == LogicalKeyboardKey.mediaPlayPause ||
      key == LogicalKeyboardKey.mediaPlay ||
      key == LogicalKeyboardKey.play;

  static final Expando<RemotePlayResolver> _targets =
      Expando<RemotePlayResolver>('remote play target');

  /// Makes [node] a target: a Play that reaches it runs what [resolve] hands
  /// back, and [resolve] returning null means "nothing to play here".
  static void register(FocusNode node, RemotePlayResolver resolve) =>
      _targets[node] = resolve;

  /// Undoes [register]. Only when [resolve] is the one registered, or null.
  /// Compared with `==`, which is what makes two tear-offs of the same
  /// method on the same object the same resolver.
  static void unregister(FocusNode node, [RemotePlayResolver? resolve]) {
    if (resolve == null || _targets[node] == resolve) {
      _targets[node] = null;
    }
  }

  /// The play action for whatever has focus, nearest target first, or null.
  static VoidCallback? resolveFocused([FocusNode? from]) {
    final focus = from ?? FocusManager.instance.primaryFocus;
    if (focus == null) return null;
    for (final node in <FocusNode>[focus, ...focus.ancestors]) {
      final resolve = _targets[node];
      if (resolve == null) continue;
      final action = resolve();
      if (action != null) return action;
    }
    return null;
  }

  /// Plays whatever has focus. True when something started.
  static bool playFocused() {
    final action = resolveFocused();
    if (action == null) return false;
    return _start(action);
  }

  static DateTime? _lastStart;

  /// The clock the duplicate check reads. Tests move it.
  @visibleForTesting
  static DateTime Function() clock = DateTime.now;

  @visibleForTesting
  static void debugReset() {
    _lastStart = null;
    clock = DateTime.now;
  }

  /// Runs [action] unless a start already ran inside the router's duplicate
  /// window. One press of Play/Pause can arrive twice (as the key and as a
  /// Now Playing command, design 4.6 item 3), and a second start would open
  /// the item a second time on top of the first.
  static bool _start(VoidCallback action) {
    final now = clock();
    final last = _lastStart;
    if (last != null &&
        now.difference(last) < RemoteCommandDefaults.dedupWindow) {
      return true;
    }
    _lastStart = now;
    action();
    return true;
  }

  /// The key half, for a target's own key handler. A Play key going down
  /// starts [resolve]'s action; its repeats and its release are taken too,
  /// so nothing else acts on the rest of the same press. With nothing to
  /// play, or while the app-wide guard is up (the cold open, text entry),
  /// the key is ignored and carries on up as before.
  static KeyEventResult handleKey(KeyEvent event, RemotePlayResolver resolve) {
    final key = event.logicalKey;
    if (!isPlayKey(key)) return KeyEventResult.ignored;
    final action = resolve();
    if (action == null) return KeyEventResult.ignored;
    if (event is! KeyDownEvent) return KeyEventResult.handled;
    final guard = RemoteCommandRouter.instance.guard?.call(
      RemoteCommandEvent(
        command: RemoteCommand.play,
        source: RemoteCommandSource.key,
        name: RemoteCommandMap.nameForKey(key) ?? 'key',
        raw: key.keyId,
        hid: event.physicalKey.usbHidUsage,
        phase: RemoteCommandPhase.down,
      ),
    );
    if (guard != null) return KeyEventResult.ignored;
    _start(action);
    return KeyEventResult.handled;
  }
}

/// What a target plays right now, or null for nothing.
typedef RemotePlayResolver = VoidCallback? Function();

/// Marks everything under it as playable by the remote's Play button, with
/// [onPlay] as what Play does. Null [onPlay] makes it a plain pass-through.
///
/// It adds one focus node that can never take focus itself and is skipped by
/// traversal, so arrows, Select and the ring behave exactly as before; it
/// only sees keys on their way up from something inside it.
class RemotePlayTarget extends StatelessWidget {
  const RemotePlayTarget({super.key, required this.onPlay, required this.child});

  final VoidCallback? onPlay;
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      _RemotePlayFocus(resolve: () => onPlay, child: child);
}

/// The focus node a target listens on. [resolve] is asked at the press, so
/// a target always answers with what it holds then.
class _RemotePlayFocus extends StatefulWidget {
  const _RemotePlayFocus({required this.resolve, required this.child});

  final RemotePlayResolver resolve;
  final Widget child;

  @override
  State<_RemotePlayFocus> createState() => _RemotePlayFocusState();
}

class _RemotePlayFocusState extends State<_RemotePlayFocus> {
  final FocusNode _node = NamedFocusNode(
    debugLabel: 'RemotePlayTarget',
    canRequestFocus: false,
    skipTraversal: true,
  );

  // One resolver for the node's life, reading the newest widget, so the
  // registration never has to be redone when the widget is rebuilt.
  VoidCallback? _resolve() => widget.resolve();

  @override
  void initState() {
    super.initState();
    RemotePlay.register(_node, _resolve);
  }

  @override
  void dispose() {
    RemotePlay.unregister(_node, _resolve);
    _node.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Focus(
        focusNode: _node,
        canRequestFocus: false,
        skipTraversal: true,
        onKeyEvent: (_, event) => RemotePlay.handleKey(event, _resolve),
        child: widget.child,
      );
}

/// A play target whose action is supplied later, by a widget inside it: the
/// item page's own Play button, which is built deep in the page and knows
/// exactly what Select then Play would do (a season's next episode, a
/// recording's filed place). [RemotePlaySlotState.bind] from that widget,
/// [RemotePlaySlotState.unbind] when it goes. With nothing bound (a person's
/// page, a page still loading) the press goes on up as before.
class RemotePlaySlot extends StatefulWidget {
  const RemotePlaySlot({super.key, required this.child});

  final Widget child;

  /// The nearest slot above [context], or null.
  static RemotePlaySlotState? maybeOf(BuildContext context) =>
      context.findAncestorStateOfType<RemotePlaySlotState>();

  @override
  State<RemotePlaySlot> createState() => RemotePlaySlotState();
}

class RemotePlaySlotState extends State<RemotePlaySlot> {
  Object? _owner;
  VoidCallback? _action;

  /// Sets what Play does, on behalf of [owner].
  void bind(Object owner, VoidCallback? action) {
    _owner = owner;
    _action = action;
  }

  /// Clears it, if [owner] is the one that set it.
  void unbind(Object owner) {
    if (!identical(_owner, owner)) return;
    _owner = null;
    _action = null;
  }

  /// What Play would do now. For tests.
  @visibleForTesting
  VoidCallback? get debugAction => _action;

  @override
  Widget build(BuildContext context) =>
      _RemotePlayFocus(resolve: () => _action, child: widget.child);
}
