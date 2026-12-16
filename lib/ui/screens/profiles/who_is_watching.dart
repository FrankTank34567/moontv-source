/// "Who's watching?" on the television (the owner, 2026-10-24: "add who's
/// watching"; rules in .spec/WHOS-WATCHING-2026-10-24.md, the box's side in
/// lib/data/services/household_profiles.dart).
///
///  * AT LAUNCH, once per process, on a TV with more than one profile: big
///    avatars and names, the last person's already chosen, and after ten
///    seconds with no press the last person is kept ([kAutoPickAfter]). It
///    opens after the launch has settled ([WhoIsWatchingLaunch]): over Home,
///    and so over the silent picture when the last channel or the paused
///    programme is behind Home.
///  * FROM THE TOP MENU: the avatar in the navigation bar opens the same
///    picker (no countdown), with "Account options" for the old menu.
///  * A PIN only where [householdSwitchNeedsPin] says: the profile's
///    Jellyfin password, on a number pad.
///  * The focus standard (lib/ui/widgets/focus/tv_surface.dart): the picker
///    and the PIN pad are dialogs (showFocusRestoringDialog: TvSurfaceScope
///    and SurfaceOpener); the ring lands on the last person, arrows stay
///    inside, Back closes and keeps whoever is watching.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';

import '../../../data/services/household_profiles.dart';
import '../../../data/services/remote_play.dart';
import '../../../util/mtv_probe.dart';
import '../../../util/platform_detection.dart';
import '../../../util/system_motion.dart';
import '../../navigation/destinations.dart';
import '../../navigation/route_stack.dart';
import '../../widgets/cold_start/cold_start_gate.dart';
import '../../widgets/overlay_sheet.dart';
import '../livetv/last_channel_behind_home.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../widgets/app_glass_button.dart';

/// How long the launch picker waits before keeping the last person.
const Duration kAutoPickAfter = Duration(seconds: 10);

// TODO(l10n): the picker's words.
const String kWhoIsWatchingTitle = "Who's watching?";
const String kAccountOptionsLabel = 'Account options';

/// "Starting as the owner in 7".
String autoPickWords(String name, int seconds) => 'Starting as $name in $seconds';

/// The picker: one big tile per profile.
class WhoIsWatchingPanel extends StatefulWidget {
  const WhoIsWatchingPanel({
    super.key,
    required this.profiles,
    required this.currentId,
    required this.onPick,
    this.autoPickAfter,
    this.onAccountOptions,
    this.avatarUrl,
  });

  final List<HouseholdProfile> profiles;

  /// The person watching now (the last person, at launch): already chosen.
  final String? currentId;
  final ValueChanged<HouseholdProfile> onPick;

  /// Null: no countdown (the top menu's picker).
  final Duration? autoPickAfter;
  final VoidCallback? onAccountOptions;

  /// The picture for a profile, or null for its letter.
  final String? Function(HouseholdProfile profile)? avatarUrl;

  static ValueKey<String> tileKey(String id) => ValueKey<String>('profile:$id');
  static const countdownKey = ValueKey<String>('whoIsWatching.countdown');

  @override
  State<WhoIsWatchingPanel> createState() => _WhoIsWatchingPanelState();
}

class _WhoIsWatchingPanelState extends State<WhoIsWatchingPanel> {
  Timer? _tick;
  int _left = 0;
  bool _picked = false;
  bool _pressed = false;
  late final Map<String, FocusNode> _nodes = {
    for (final p in widget.profiles)
      p.id: NamedFocusNode(debugLabel: 'profile:${p.name}'),
  };

  HouseholdProfile? get _current {
    for (final p in widget.profiles) {
      if (_same(p.id, widget.currentId)) return p;
    }
    return null;
  }

  static bool _same(String a, String? b) =>
      b != null &&
      a.replaceAll('-', '').toLowerCase() == b.replaceAll('-', '').toLowerCase();

  /// The last person is chosen already: the ring goes onto their tile, after
  /// the surface's own first-focus pass (which takes the first live item),
  /// and again a frame later, unless the viewer has pressed something.
  void _ringOnCurrent([int frame = 0]) {
    if (!mounted || _pressed) return;
    final current = _current ?? widget.profiles.first;
    final node = _nodes[current.id];
    if (node != null && !node.hasPrimaryFocus && node.context != null) {
      node.requestFocus();
    }
    if (frame < 3) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => scheduleMicrotask(() => _ringOnCurrent(frame + 1)),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => scheduleMicrotask(_ringOnCurrent),
    );
    final after = widget.autoPickAfter;
    if (after != null && _current != null) {
      _left = after.inSeconds;
      _tick = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        if (_left <= 1) {
          _stopCountdown();
          _pick(_current!);
          return;
        }
        setState(() => _left--);
      });
    }
  }

  void _stopCountdown() {
    _tick?.cancel();
    _tick = null;
    if (mounted && _left != 0) setState(() => _left = 0);
  }

  void _pick(HouseholdProfile p) {
    if (_picked) return;
    _picked = true;
    _stopCountdown();
    widget.onPick(p);
  }

  @override
  void dispose() {
    _tick?.cancel();
    for (final n in _nodes.values) {
      n.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final current = _current;
    final counting = _tick != null && current != null && _left > 0;
    // Any press is the viewer choosing: the countdown stops. Observed here,
    // never answered (the surface's own scope answers the arrows).
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent) {
          _pressed = true;
          if (_tick != null) _stopCountdown();
        }
        return KeyEventResult.ignored;
      },
      child: Material(
        type: MaterialType.transparency,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                kWhoIsWatchingTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 36),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 28,
                runSpacing: 28,
                children: [
                  for (final (i, p) in widget.profiles.indexed)
                    _ProfileTile(
                      key: WhoIsWatchingPanel.tileKey(p.id),
                      node: _nodes[p.id]!,
                      profile: p,
                      // One colour each on the screen, in the list's order.
                      color: Color(HouseholdProfile.avatarPalette[
                          i % HouseholdProfile.avatarPalette.length]),
                      autofocus: current == null
                          ? identical(p, widget.profiles.first)
                          : identical(p, current),
                      isCurrent: identical(p, current),
                      avatarUrl: widget.avatarUrl?.call(p),
                      onTap: () => _pick(p),
                    ),
                ],
              ),
              const SizedBox(height: 28),
              SizedBox(
                height: 30,
                child: counting
                    ? Text(
                        autoPickWords(current.name, _left),
                        key: WhoIsWatchingPanel.countdownKey,
                        style: const TextStyle(fontSize: 22, color: Colors.white70),
                      )
                    : null,
              ),
              if (widget.onAccountOptions != null) ...[
                const SizedBox(height: 12),
                AppGlassButton(
                  onPressed: widget.onAccountOptions,
                  label: kAccountOptionsLabel,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileTile extends StatefulWidget {
  const _ProfileTile({
    super.key,
    required this.node,
    required this.color,
    required this.profile,
    required this.autofocus,
    required this.isCurrent,
    required this.onTap,
    this.avatarUrl,
  });

  final FocusNode node;
  final Color color;
  final HouseholdProfile profile;
  final bool autofocus;
  final bool isCurrent;
  final VoidCallback onTap;
  final String? avatarUrl;

  @override
  State<_ProfileTile> createState() => _ProfileTileState();
}

class _ProfileTileState extends State<_ProfileTile> {
  FocusNode get _node => widget.node;

  @override
  void initState() {
    super.initState();
    _node.addListener(_onFocus);
  }

  void _onFocus() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _node.removeListener(_onFocus);
    super.dispose();
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    final key = event.logicalKey;
    final select = key == LogicalKeyboardKey.select ||
        key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter ||
        key == LogicalKeyboardKey.gameButtonA;
    if (!select) return KeyEventResult.ignored;
    if (event is KeyDownEvent) widget.onTap();
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.profile;
    final focused = _node.hasFocus;
    final color = widget.color;
    const size = 132.0;
    final fallback = Container(
      color: color,
      alignment: Alignment.center,
      child: Text(
        p.initial,
        style: const TextStyle(
          fontSize: 60,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
    final url = widget.avatarUrl;
    final avatar = ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child: url == null
            ? fallback
            : Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => fallback,
              ),
      ),
    );
    return Semantics(
      button: true,
      selected: widget.isCurrent,
      label: widget.isCurrent ? '${p.name}, watching now' : p.name,
      child: Focus(
        focusNode: _node,
        autofocus: widget.autofocus,
        onKeyEvent: _onKey,
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedScale(
            scale: focused ? 1.1 : 1.0,
            duration: systemReduceMotion(context)
                ? Duration.zero
                : const Duration(milliseconds: 150),
            child: SizedBox(
              width: 190,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: focused ? Colors.white : Colors.transparent,
                        width: 4,
                      ),
                    ),
                    child: avatar,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    p.name,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: focused ? FontWeight.w700 : FontWeight.w500,
                      color: focused ? Colors.white : Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Where a profile's PIN is typed: a number pad, or, with "Use letters", the
/// full on-screen keyboard (letters, capitals, digits and symbols), because
/// the PIN is the profile's own Jellyfin password and that need not be a
/// number (all four remote site profiles have one; coordinator, 2026-10-24).
///
/// Both are drawn inside the one dialog, so the focus standard holds for
/// either: the ring lands on the first key ('1', or 'a'), arrows stay
/// inside, Back closes the dialog and nothing is opened. Switching moves the
/// ring to the new page's first key. Which page a profile was opened with
/// last is remembered per profile ([PinEntryMemory]); the password itself
/// is kept only on this screen while it is typed and handed to the sign-in.
class WhoIsWatchingPinPad extends StatefulWidget {
  const WhoIsWatchingPinPad({
    super.key,
    required this.name,
    required this.verify,
    this.startWithLetters = false,
    this.onLettersChanged,
  });

  final String name;

  /// True when [pin] opened the profile.
  final Future<bool> Function(String pin) verify;

  /// Open on the keyboard instead of the number pad.
  final bool startWithLetters;

  /// The page in use when the PIN opened the profile (true: letters).
  final ValueChanged<bool>? onLettersChanged;

  static const okKey = ValueKey<String>('pinPad.ok');
  static const messageKey = ValueKey<String>('pinPad.message');
  static const switchKey = ValueKey<String>('pinPad.switch');
  static const shiftKey = ValueKey<String>('pinPad.kb.shift');
  static const symbolsKey = ValueKey<String>('pinPad.kb.symbols');
  static const spaceKey = ValueKey<String>('pinPad.kb.space');
  static ValueKey<String> digitKey(String d) => ValueKey<String>('pinPad.$d');

  /// A key of the keyboard page, by the character it types unshifted.
  static ValueKey<String> charKey(String c) => ValueKey<String>('pinPad.kb.$c');

  // TODO(l10n): the pad's words.
  static String title(String name) => 'PIN for $name';
  static String lettersTitle(String name) => 'Password for $name';
  static const wrong = "That isn't right. Try again.";
  static const useLetters = 'Use letters';
  static const useNumbers = 'Use numbers';
  static const maxDigits = 8;
  static const maxChars = 64;

  /// The keyboard's letter rows, then its symbols page.
  static const List<String> letterRows = ['abcdefghij', 'klmnopqrst', 'uvwxyz-_.@'];
  static const List<String> symbolRows = ['!#\$%^&*()+', '=[]{};:\'",', '<>?/\\|~`'];
  static const String digitRow = '1234567890';

  @override
  State<WhoIsWatchingPinPad> createState() => _WhoIsWatchingPinPadState();
}

class _WhoIsWatchingPinPadState extends State<WhoIsWatchingPinPad> {
  String _pin = '';
  String? _message;
  bool _busy = false;
  late bool _letters = widget.startWithLetters;
  bool _shift = false;
  bool _symbols = false;
  final FocusNode _firstDigit = NamedFocusNode(debugLabel: 'pinPad.first-digit');
  final FocusNode _firstLetter = NamedFocusNode(debugLabel: 'pinPad.first-letter');

  @override
  void dispose() {
    _firstDigit.dispose();
    _firstLetter.dispose();
    super.dispose();
  }

  int get _max =>
      _letters ? WhoIsWatchingPinPad.maxChars : WhoIsWatchingPinPad.maxDigits;

  void _type(String c) {
    if (_busy || _pin.length >= _max) return;
    setState(() {
      _pin += c;
      _message = null;
    });
  }

  void _delete() {
    if (_busy || _pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  void _switchPage() {
    if (_busy) return;
    setState(() {
      _letters = !_letters;
      _shift = false;
      _symbols = false;
      // What was typed stays: a PIN started on the pad can go on in letters.
      if (_pin.length > _max) _pin = _pin.substring(0, _max);
    });
    final target = _letters ? _firstLetter : _firstDigit;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && target.context != null) target.requestFocus();
    });
  }

  Future<void> _ok() async {
    if (_busy || _pin.isEmpty) return;
    setState(() => _busy = true);
    final typed = _pin;
    final ok = await widget.verify(typed);
    if (!mounted) return;
    if (ok) {
      widget.onLettersChanged?.call(_letters);
      Navigator.of(context).pop(true);
      return;
    }
    setState(() {
      _busy = false;
      _pin = '';
      _message = WhoIsWatchingPinPad.wrong;
    });
  }

  Widget _key(
    String label,
    VoidCallback onTap, {
    Key? key,
    bool autofocus = false,
    IconData? icon,
    FocusNode? focusNode,
    double width = 92,
    double height = 64,
    double fontSize = 26,
    bool selected = false,
  }) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: SizedBox(
        width: width,
        height: height,
        // A key of the pad: the family's capsule with the digit or letter
        // as its glyph, at the pad's own size so it reads across a room.
        child: AppGlassButton(
          key: key,
          autofocus: autofocus,
          focusNode: focusNode,
          tone: selected ? AppGlassTone.primary : AppGlassTone.standard,
          onPressed: _busy ? null : onTap,
          label: label,
          showLabel: false,
          glyph: icon == null
              ? Text(label, style: TextStyle(fontSize: fontSize))
              : Icon(icon, size: 28),
        ),
      ),
    );
  }

  Widget _row(List<Widget> keys) =>
      Row(mainAxisSize: MainAxisSize.min, children: keys);

  List<Widget> _numberPad() {
    Widget d(String n) => _key(
          n,
          () => _type(n),
          key: WhoIsWatchingPinPad.digitKey(n),
          autofocus: n == '1',
          focusNode: n == '1' ? _firstDigit : null,
        );
    return [
      _row([d('1'), d('2'), d('3')]),
      _row([d('4'), d('5'), d('6')]),
      _row([d('7'), d('8'), d('9')]),
      _row([
        _key(
          'Delete',
          _delete,
          key: WhoIsWatchingPinPad.digitKey('del'),
          icon: Icons.backspace_outlined,
        ),
        d('0'),
        _key('OK', _ok, key: WhoIsWatchingPinPad.okKey),
      ]),
    ];
  }

  List<Widget> _keyboard() {
    const w = 62.0;
    const h = 54.0;
    Widget c(String base, {bool first = false}) {
      final typed = (_shift && !_symbols) ? base.toUpperCase() : base;
      return _key(
        typed,
        () => _type(typed),
        key: WhoIsWatchingPinPad.charKey(base),
        autofocus: first,
        focusNode: first ? _firstLetter : null,
        width: w,
        height: h,
        fontSize: 22,
      );
    }

    final rows = _symbols ? WhoIsWatchingPinPad.symbolRows : WhoIsWatchingPinPad.letterRows;
    return [
      for (final (i, r) in rows.indexed)
        _row([
          for (final (j, ch) in r.split('').indexed) c(ch, first: i == 0 && j == 0),
        ]),
      _row([for (final ch in WhoIsWatchingPinPad.digitRow.split('')) c(ch)]),
      _row([
        _key(
          _symbols ? 'abc' : 'Shift',
          () => setState(() {
            if (_symbols) {
              _symbols = false;
            } else {
              _shift = !_shift;
            }
          }),
          key: WhoIsWatchingPinPad.shiftKey,
          width: 120,
          height: h,
          fontSize: 20,
          selected: _shift && !_symbols,
        ),
        _key(
          '#+=',
          () => setState(() => _symbols = !_symbols),
          key: WhoIsWatchingPinPad.symbolsKey,
          width: 100,
          height: h,
          fontSize: 20,
          selected: _symbols,
        ),
        _key(
          'Space',
          () => _type(' '),
          key: WhoIsWatchingPinPad.spaceKey,
          width: 160,
          height: h,
          fontSize: 20,
        ),
        _key(
          'Delete',
          _delete,
          key: WhoIsWatchingPinPad.digitKey('del'),
          icon: Icons.backspace_outlined,
          width: 100,
          height: h,
        ),
        _key('OK', _ok, key: WhoIsWatchingPinPad.okKey, width: 100, height: h, fontSize: 22),
      ]),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      // Drawn at the television's size and scaled down where the screen is
      // narrower (a phone, since the household rule reached phones on
      // 2026-11-07): the keyboard's rows are 720 px across.
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _letters
                  ? WhoIsWatchingPinPad.lettersTitle(widget.name)
                  : WhoIsWatchingPinPad.title(widget.name),
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _pin.isEmpty ? ' ' : List.filled(_pin.length, '●').join(' '),
              maxLines: 1,
              overflow: TextOverflow.clip,
              style: const TextStyle(fontSize: 28, color: Colors.white),
            ),
            SizedBox(
              height: 28,
              child: _message == null
                  ? null
                  : Text(
                      _message!,
                      key: WhoIsWatchingPinPad.messageKey,
                      style: const TextStyle(fontSize: 20, color: Color(0xFFFFB4A9)),
                    ),
            ),
            ...(_letters ? _keyboard() : _numberPad()),
            const SizedBox(height: 10),
            // The switch, under the keys and in words: "Use letters" on the
            // pad, "Use numbers" on the keyboard. Under them, so the first key
            // is the first item in reading order and the ring starts there.
            AppGlassButton(
              key: WhoIsWatchingPinPad.switchKey,
              onPressed: _busy ? null : _switchPage,
              icon: _letters ? Icons.dialpad : Icons.keyboard,
              label: _letters
                  ? WhoIsWatchingPinPad.useNumbers
                  : WhoIsWatchingPinPad.useLetters,
            ),
          ],
        ),
        ),
      ),
    );
  }
}

/// Which page of [WhoIsWatchingPinPad] a profile was opened with last
/// (true: letters). Only that one flag per profile is kept, never anything
/// typed. Kept on this box ([PreferenceStore]); without one (a test, an
/// early start), for as long as the app runs.
class PinEntryMemory {
  PinEntryMemory({PreferenceStore? store}) : _store = store;

  final PreferenceStore? _store;
  static final Map<String, bool> _session = <String, bool>{};

  PreferenceStore? get _resolved =>
      _store ??
      (GetIt.instance.isRegistered<PreferenceStore>()
          ? GetIt.instance<PreferenceStore>()
          : null);

  static String keyFor(String userId) =>
      'whos_watching_letters_${userId.replaceAll('-', '').toLowerCase()}';

  bool usesLetters(String userId) =>
      _resolved?.getBool(keyFor(userId)) ?? _session[keyFor(userId)] ?? false;

  Future<void> remember(String userId, {required bool letters}) async {
    _session[keyFor(userId)] = letters;
    await _resolved?.setBool(keyFor(userId), letters);
  }

  @visibleForTesting
  static void debugReset() => _session.clear();
}

/// The dialog's frame: a dark, rounded pane, so the picture behind Home is
/// still there around it.
Widget _pane(Widget child) => Center(
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xF7101418),
          borderRadius: BorderRadius.circular(28),
        ),
        child: child,
      ),
    );

/// Opens the picker and then the chosen profile. [atLaunch] adds the
/// countdown and skips a box with one profile. Returns once the picker is
/// closed (and, when someone else was chosen, Home is starting again as
/// them).
Future<void> showWhoIsWatching(
  BuildContext context, {
  required HouseholdProfileSource source,
  bool atLaunch = false,
  VoidCallback? onAccountOptions,
  String? Function(HouseholdProfile profile)? avatarUrl,
}) async {
  // A remote tune (a HomeKit switch, round 10) that arrives while the picker
  // is up waits for the pick, the PIN and the switch, then tunes as whoever
  // was chosen, under that profile's own age limit (remote_play.dart).
  RemotePlayHold.begin();
  try {
    await _showWhoIsWatching(
      context,
      source: source,
      atLaunch: atLaunch,
      onAccountOptions: onAccountOptions,
      avatarUrl: avatarUrl,
    );
  } finally {
    RemotePlayHold.end();
  }
}

Future<void> _showWhoIsWatching(
  BuildContext context, {
  required HouseholdProfileSource source,
  required bool atLaunch,
  VoidCallback? onAccountOptions,
  String? Function(HouseholdProfile profile)? avatarUrl,
}) async {
  final profiles = await source.load();
  if (!context.mounted) return;
  if (profiles.length < 2) {
    mtvProbe('MTV-PROFILES picker not shown: ${profiles.length} profile(s)');
    if (!atLaunch) onAccountOptions?.call();
    return;
  }
  final router = GoRouter.maybeOf(context);
  // One line a check on the television can read (a profile build keeps no
  // focus labels): the tiles in order, by kind and password, and which is
  // the profile signed in now.
  final current = profiles.indexWhere((p) =>
      source.activeUserId != null &&
      p.id.replaceAll('-', '').toLowerCase() ==
          source.activeUserId!.replaceAll('-', '').toLowerCase());
  mtvProbe('MTV-PROFILES picker shown atLaunch=$atLaunch '
      'order=${profiles.map((p) => '${p.kind.name}${p.hasPassword ? '+pw' : ''}').join(',')} '
      'current=$current');
  final chosen = await showFocusRestoringDialog<HouseholdProfile>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.35),
    builder: (dialogContext) => _pane(
      WhoIsWatchingPanel(
        profiles: profiles,
        currentId: source.activeUserId,
        autoPickAfter: atLaunch ? kAutoPickAfter : null,
        avatarUrl: avatarUrl,
        onPick: (p) => Navigator.of(dialogContext).pop(p),
        onAccountOptions: onAccountOptions == null
            ? null
            : () {
                Navigator.of(dialogContext).pop();
                onAccountOptions();
              },
      ),
    ),
  );
  if (chosen == null || !context.mounted) return;
  mtvProbe('MTV-PROFILES picked kind=${chosen.kind.name} '
      'index=${profiles.indexOf(chosen)}');
  final currentId = source.activeUserId;
  if (currentId != null &&
      chosen.id.replaceAll('-', '').toLowerCase() ==
          currentId.replaceAll('-', '').toLowerCase()) {
    return; // The person watching stays.
  }
  final result = await openHouseholdProfile(context, source: source, profile: chosen);
  final go = router;
  switch (result) {
    case SwitchResult.switched:
      mtvProbe('MTV-PROFILES switched kind=${chosen.kind.name}');
      go?.go('${Destinations.startup}?bootstrap=1');
    case SwitchResult.needsSignInScreen:
      go?.go(
        '${Destinations.login}?serverId=${chosen.serverId}'
        '&username=${Uri.encodeComponent(chosen.name)}',
      );
    case SwitchResult.wrongPin:
    case SwitchResult.failed:
      break;
  }
}

/// Opens [profile] by the box's rules, asking its PIN where one is needed.
/// Null PIN dialog result (Back) is [SwitchResult.failed]: nothing changed.
Future<SwitchResult> openHouseholdProfile(
  BuildContext context, {
  required HouseholdProfileSource source,
  required HouseholdProfile profile,
  PinEntryMemory? pinMemory,
}) async {
  final needsPin = householdSwitchNeedsPin(source, profile);
  if (needsPin) {
    var opened = false;
    final memory = pinMemory ?? PinEntryMemory();
    final ok = await showFocusRestoringDialog<bool>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.35),
      builder: (_) => _pane(
        WhoIsWatchingPinPad(
          name: profile.name,
          startWithLetters: memory.usesLetters(profile.id),
          onLettersChanged: (letters) =>
              unawaited(memory.remember(profile.id, letters: letters)),
          verify: (pin) async {
            final r = await source.open(profile, route: SwitchRoute.pin, pin: pin);
            opened = r == SwitchResult.switched;
            return opened;
          },
        ),
      ),
    );
    return (ok == true && opened) ? SwitchResult.switched : SwitchResult.failed;
  }
  final route = planProfileSwitch(
    needsPin: false,
    signedInHere: profile.signedInHere,
    hasPassword: profile.hasPassword,
    adminSignInHere: await source.adminSignInHere(),
  );
  return source.open(profile, route: route);
}

// TODO(l10n)
const String kAGrownUp = 'a grown-up';

/// A door that is not a profile switch but still needs a grown-up's word
/// (signing the box out, forgetting every sign-in; review 2026-11-07): true
/// when it may open. Opens at once for a grown-up watching, and for a
/// household with no grown-up that has a password ([doorNeedsGrownUp]);
/// otherwise the picker's PIN pad asks for a grown-up's password and any
/// grown-up's opens it ([HouseholdProfileSource.verifyPin], which opens no
/// session). Back, or a wrong password, keeps the door shut and the profile
/// watching now stays: nothing here can lock the household out, and the
/// password itself is the one the household administrator sets for that
/// profile on the server.
Future<bool> askGrownUpForDoor(
  BuildContext context, {
  required HouseholdProfileSource source,
  PinEntryMemory? pinMemory,
}) async {
  List<HouseholdProfile> profiles = const [];
  try {
    profiles = await source.load();
  } catch (_) {}
  if (!context.mounted) return false;
  if (!doorNeedsGrownUp(
    from: source.activeKind,
    profiles: profiles,
    fromKidsChain: source.activeCameFromKids,
  )) {
    return true;
  }
  final grownUps = grownUpsWithPin(profiles);
  final name = grownUps.length == 1 ? grownUps.first.name : kAGrownUp;
  final memory = pinMemory ?? PinEntryMemory();
  final memoryKey = grownUps.length == 1 ? grownUps.first.id : 'door';
  var opened = false;
  final ok = await showFocusRestoringDialog<bool>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.35),
    builder: (_) => _pane(
      WhoIsWatchingPinPad(
        name: name,
        startWithLetters: memory.usesLetters(memoryKey),
        onLettersChanged: (letters) =>
            unawaited(memory.remember(memoryKey, letters: letters)),
        verify: (pin) async {
          for (final p in grownUps) {
            if (await source.verifyPin(p, pin)) {
              opened = true;
              return true;
            }
          }
          return false;
        },
      ),
    ),
  );
  return ok == true && opened;
}

/// The launch's picker, once per process (see the library doc).
class WhoIsWatchingLaunch {
  WhoIsWatchingLaunch._();

  static bool _armed = false;
  static bool _answeredByLink = false;

  /// A Top Shelf tile has been followed as the profile whose shelf it is
  /// (`shelf_link_follower.dart`): the tile said who is watching, so the
  /// launch picker is not shown after it (the owner 2026-12-06, "straight into
  /// playback"). The picker from the top menu is unaffected.
  static void answeredByLink() => _answeredByLink = true;

  @visibleForTesting
  static bool get debugAnsweredByLink => _answeredByLink;

  /// How long the launch waits for Home to be the screen with the cold open
  /// gone before it lets the picker go (a wizard or a sign-in got there).
  static const Duration homeWait = Duration(seconds: 25);

  /// The box's profiles; tests replace it.
  static HouseholdProfileSource Function() source = HouseholdProfiles.new;

  /// When the launch's own work is done; tests replace it.
  @visibleForTesting
  static Future<void> Function() launchSettled =
      () => LastChannelBehindHome.launchSettled;

  /// Whether the cold open has gone; tests replace it.
  @visibleForTesting
  static bool Function() coldOpenGone = () => ColdStartGate.instance.isReady;

  /// Arms the picker once per process, on [router]. TV only.
  static void arm({required GoRouter router}) {
    if (!PlatformDetection.isTV) return;
    if (_armed) return;
    _armed = true;
    // From armed to done, a remote tune waits: the picker is coming, and the
    // channel is for whoever is picked (a cold open by the household within
    // the server's five minutes gets its Play about 5 s after the socket
    // opens, before this picker is up).
    RemotePlayHold.begin();
    unawaited(_openWhenSettled(router).whenComplete(RemotePlayHold.end));
  }

  static Future<void> _openWhenSettled(GoRouter router) async {
    // The last channel's launch first, so the picker is over the picture and
    // a press in the picker is never read as the viewer using Home.
    try {
      await launchSettled().timeout(homeWait);
    } catch (_) {}
    const step = Duration(milliseconds: 250);
    var waited = Duration.zero;
    while (true) {
      if (_answeredByLink) {
        mtvProbe('MTV-PROFILES launch picker not shown: a Top Shelf tile '
            'named who is watching');
        return;
      }
      final top = topRouteLocation(router.routerDelegate.currentConfiguration);
      final ready = coldOpenGone() && top == Destinations.home;
      if (ready) break;
      if (waited >= homeWait) {
        mtvProbe('MTV-PROFILES launch picker not shown: top=$top');
        return;
      }
      await Future<void>.delayed(step);
      waited += step;
    }
    final context = router.routerDelegate.navigatorKey.currentContext;
    if (context == null || !context.mounted) return;
    try {
      await showWhoIsWatching(
        context,
        source: source(),
        atLaunch: true,
        avatarUrl: householdAvatarUrlOnThisBox,
      );
    } catch (e) {
      // A launch never fails for the picker: Home is there as it was.
      mtvProbe('MTV-PROFILES launch picker failed (${e.runtimeType})');
    }
  }

  @visibleForTesting
  static void debugReset() {
    _armed = false;
    _answeredByLink = false;
    RemotePlayHold.reset();
    source = HouseholdProfiles.new;
    launchSettled = () => LastChannelBehindHome.launchSettled;
    coldOpenGone = () => ColdStartGate.instance.isReady;
  }
}
