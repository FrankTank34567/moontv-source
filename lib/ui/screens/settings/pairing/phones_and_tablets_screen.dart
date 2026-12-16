import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:server_core/server_core.dart';

import '../../../../data/services/home_pairing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../widgets/settings/clean_settings_typography.dart';
import '../../../widgets/settings/preference_tiles.dart';
import '../../../widgets/settings/settings_panel.dart';
import '../../livetv/widgets/live_tv_confirm_dialog.dart';
import '../../../widgets/overlay_sheet.dart';
import '../settings_app_bar.dart';
import '../../../../util/calendar_days.dart';

/// The television's Settings > "Phones and tablets" (the owner, 2026-10-17: "a
/// pairing page in Settings with simple instructions"). Lists the phones and
/// tablets that can watch this house's television away from home, adds one
/// by showing a square code (and an eight-character code under it) for the
/// phone to read, and removes one. Screens and words: the server scripts
/// the design notes section 6.1; rule 13 throughout (no
/// server, tunnel or plugin names on screen).
///
/// The words are the ARB's (round 13 literal sweep, 2026-11-19): an instance
/// over [AppLocalizations], so tests read the English off
/// `PhonesAndTabletsWords(AppLocalizationsEn())`.
final class PhonesAndTabletsWords {
  const PhonesAndTabletsWords(this._l);

  static PhonesAndTabletsWords of(BuildContext context) =>
      PhonesAndTabletsWords(AppLocalizations.of(context));

  final AppLocalizations _l;

  String get title => _l.phonesTabletsTitle;
  String get subtitle => _l.phonesTabletsSubtitle;
  String get intro => _l.phonesTabletsIntro;
  String get none => _l.phonesTabletsNone;
  String get add => _l.phonesTabletsAdd;
  String get remove => _l.remove;
  String get keep => _l.keep;
  String get looking => _l.phonesTabletsLooking;
  String get tryAgain => _l.tryAgainButton;
  String get whichTitle => _l.phonesTabletsWhichTitle;
  String get whichMessage => _l.phonesTabletsWhichMessage;

  String lastUsed(PairedDevice d, {DateTime? now}) {
    if (d.online) return _l.phonesTabletsInUseNow;
    final seen = d.lastSeen?.toLocal();
    if (seen == null) return _l.phonesTabletsNeverUsed;
    final ago = calendarDaysBetween(seen, now ?? DateTime.now());
    if (ago <= 0) return _l.phonesTabletsLastUsedToday;
    if (ago == 1) return _l.phonesTabletsLastUsedYesterday;
    if (ago < 7) return _l.phonesTabletsLastUsedOn(_weekday(seen.weekday));
    return _l.phonesTabletsLastUsedOnDate(
      seen.day,
      _l.phonesTabletsMonth('${seen.month}'),
    );
  }

  String removeTitle(String name) => _l.phonesTabletsRemoveTitle(name);
  String removeMessage(String name) => _l.phonesTabletsRemoveMessage(name);

  String get step1 => _l.phonesTabletsStep1;
  String get step2 => _l.phonesTabletsStep2;
  String get oneUse => _l.phonesTabletsOneUse;
  String addressLine(String host) => _l.phonesTabletsAddressLine(host);
  String timeLeft(Duration left) {
    final s = left.inSeconds.clamp(0, 3600);
    final m = s ~/ 60;
    final r = (s % 60).toString().padLeft(2, '0');
    return _l.bookTimeLeft('$m:$r');
  }

  String get ranOut => _l.phonesTabletsRanOut;
  String get done => _l.done;
  String get cancel => _l.cancel;
  String get ok => _l.ok;
  String added(String name) => _l.phonesTabletsAdded(name);
  String get codeForPhone => _l.phonesTabletsCodeForPhone;

  String _weekday(int d) => [
    _l.adminDayMonday,
    _l.adminDayTuesday,
    _l.adminDayWednesday,
    _l.adminDayThursday,
    _l.adminDayFriday,
    _l.adminDaySaturday,
    _l.adminDaySunday,
  ][d - 1];
}

/// The plugin client of the server this television is signed in to.
HomePairing currentHomePairing() {
  final getIt = GetIt.instance;
  if (!getIt.isRegistered<MediaServerClient>()) return HomePairing(null);
  try {
    final api = getIt<MediaServerClient>().unifiedSearchApi;
    return HomePairing(api is PairingApi ? api as PairingApi : null);
  } catch (_) {
    return HomePairing(null);
  }
}

/// A focusable row that Select (the remote's centre press) activates, as the
/// settings rows do.
class PairingTile extends StatelessWidget {
  const PairingTile({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.onTap,
    this.autofocus = false,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final IconData? leading;
  final VoidCallback? onTap;
  final bool autofocus;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: (_, event) {
        if (onTap == null || !event.logicalKey.isSelectKey) {
          return KeyEventResult.ignored;
        }
        if (event is KeyDownEvent) onTap!();
        return KeyEventResult.handled;
      },
      child: TvFocusHighlight(
        builder: (context, focused) => ListTile(
          autofocus: autofocus,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          leading: leading == null
              ? null
              : buildSettingsLeadingIconShell(
                  context,
                  icon: Icon(leading),
                  focused: focused,
                  iconColor: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.78),
                ),
          title: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: settingsHeadlineColor(),
            ),
          ),
          subtitle: subtitle == null ? null : Text(subtitle!),
          trailing: trailing,
          onTap: onTap,
        ),
      ),
    );
  }
}

class PhonesAndTabletsScreen extends StatefulWidget {
  const PhonesAndTabletsScreen({super.key, this.pairing, this.now});

  /// For tests; defaults to the signed-in server's.
  final HomePairing? pairing;
  final DateTime Function()? now;

  /// How often the list is read again while the page is open.
  static const Duration refreshEvery = Duration(seconds: 30);

  @override
  State<PhonesAndTabletsScreen> createState() => _PhonesAndTabletsScreenState();
}

class _PhonesAndTabletsScreenState extends State<PhonesAndTabletsScreen> {
  late final HomePairing _pairing = widget.pairing ?? currentHomePairing();
  PairingOutcome<PairingDevices>? _answer;
  Timer? _timer;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
    _timer = Timer.periodic(PhonesAndTabletsScreen.refreshEvery, (_) {
      if (!_busy) unawaited(_load());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    final a = await _pairing.devices();
    if (!mounted) return;
    setState(() => _answer = a);
  }

  List<PairedDevice> get _devices =>
      _answer?.value?.devices ?? const <PairedDevice>[];

  Future<void> _add() async {
    final kind = await _askKind();
    if (kind == null || !mounted) return;
    final name = suggestPairingName(kind, _devices.map((d) => d.name));
    _busy = true;
    try {
      final begun = await _pairing.begin(name);
      if (!mounted) return;
      final start = begun.value;
      if (start == null) {
        await _tell(
          begun.notAvailable ? PairingWords.notAvailable : begun.error!,
        );
        return;
      }
      await context.pushSettingsScreen(
        PairingCodeScreen(
          pairing: _pairing,
          start: start,
          deviceName: name,
          now: widget.now,
        ),
      );
    } finally {
      _busy = false;
      if (mounted) unawaited(_load());
    }
  }

  Future<PairingDeviceKind?> _askKind() => showFocusRestoringDialog<
    PairingDeviceKind
  >(
    context: context,
    builder: (dialogContext) => LiveTvConfirmDialog(
      title: PhonesAndTabletsWords.of(context).whichTitle,
      message: PhonesAndTabletsWords.of(context).whichMessage,
      actions: [
        for (final k in PairingDeviceKind.values)
          LiveTvDialogAction(
            label: pairingKindWord(k),
            onPressed: () => Navigator.of(dialogContext).pop(k),
          ),
      ],
    ),
  );

  Future<void> _remove(PairedDevice d) async {
    final words = PhonesAndTabletsWords.of(context);
    final yes = await showLiveTvConfirmDialog(
      context,
      title: words.removeTitle(d.name),
      message: words.removeMessage(d.name),
      keepLabel: words.keep,
      confirmLabel: words.remove,
    );
    if (yes != true || !mounted) return;
    final r = await _pairing.revoke(d.name);
    if (!mounted) return;
    if (r.value == null) {
      await _tell(r.notAvailable ? PairingWords.notAvailable : r.error!);
    }
    await _load();
  }

  Future<void> _tell(String message) => showFocusRestoringDialog<void>(
    context: context,
    builder: (dialogContext) => LiveTvConfirmDialog(
      title: PhonesAndTabletsWords.of(context).title,
      message: message,
      actions: [
        LiveTvDialogAction(
          label: PhonesAndTabletsWords.of(context).ok,
          onPressed: () => Navigator.of(dialogContext).pop(),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final words = PhonesAndTabletsWords.of(context);
    final answer = _answer;
    final now = widget.now?.call();
    final List<Widget> body;
    if (answer == null) {
      body = [_Line(words.looking)];
    } else if (answer.notAvailable) {
      body = [const _Line(PairingWords.notAvailable)];
    } else if (answer.value == null) {
      body = [
        _Line(answer.error ?? PairingWords.noAnswer),
        PairingTile(
          autofocus: true,
          leading: Icons.refresh,
          title: words.tryAgain,
          onTap: () => unawaited(_load()),
        ),
      ];
    } else if (!answer.value!.enabled) {
      body = [const _Line(PairingWords.notSetUp)];
    } else {
      body = [
        _Line(words.intro),
        PairingTile(
          autofocus: true,
          leading: Icons.add,
          title: words.add,
          onTap: () => unawaited(_add()),
        ),
        if (_devices.isEmpty) _Line(words.none),
        for (final d in _devices)
          PairingTile(
            key: ValueKey('paired-${d.name}'),
            leading: Icons.smartphone,
            title: d.name,
            subtitle: words.lastUsed(d, now: now),
            trailing: Text(words.remove),
            onTap: () => unawaited(_remove(d)),
          ),
      ];
    }
    return withCleanSettingsTypography(
      context,
      Scaffold(
        appBar: buildSettingsAppBar(context, Text(words.title)),
        body: FocusScope(autofocus: true, child: ListView(children: body)),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
    child: Text(text, style: Theme.of(context).textTheme.bodyLarge),
  );
}

/// "Add a phone or tablet": the steps, the square code, the eight
/// characters under it and the time left. Cancel takes the half-made phone
/// away again; Done just closes (the phone may still be finishing).
class PairingCodeScreen extends StatefulWidget {
  const PairingCodeScreen({
    super.key,
    required this.pairing,
    required this.start,
    required this.deviceName,
    this.now,
    this.watchEvery = const Duration(seconds: 5),
  });

  final HomePairing pairing;
  final PairingStart start;
  final String deviceName;
  final DateTime Function()? now;

  /// How often the house is asked whether the phone has arrived.
  final Duration watchEvery;

  @override
  State<PairingCodeScreen> createState() => _PairingCodeScreenState();
}

class _PairingCodeScreenState extends State<PairingCodeScreen> {
  Timer? _tick;
  Timer? _watch;
  bool _added = false;
  bool _closing = false;

  DateTime _now() => widget.now?.call() ?? DateTime.now();

  Duration get _left => widget.start.expiresAt.difference(_now());

  @override
  void initState() {
    super.initState();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      // Once the code has run out nothing on this page changes again, and
      // no phone can arrive with it: both timers stop, so a page left up
      // overnight asks the server nothing (Fable review 2026-11-29, F-L13).
      if (_left <= Duration.zero) {
        _tick?.cancel();
        _watch?.cancel();
      }
      if (mounted) setState(() {});
    });
    _watch = Timer.periodic(widget.watchEvery, (_) => unawaited(_check()));
  }

  @override
  void dispose() {
    _tick?.cancel();
    _watch?.cancel();
    // Back (the remote's Menu) before the phone arrived is a Cancel: the
    // half-made phone goes now rather than when the two minutes run out.
    if (!_closing && !_added) {
      unawaited(widget.pairing.cancel(widget.start.pairingId));
    }
    super.dispose();
  }

  Future<void> _check() async {
    if (_added) return;
    final a = await widget.pairing.devices();
    if (!mounted) return;
    final arrived =
        a.value?.devices.any((d) => d.name == widget.deviceName) ?? false;
    if (arrived) {
      _watch?.cancel();
      setState(() => _added = true);
    }
  }

  Future<void> _cancel() async {
    if (_closing) return;
    _closing = true;
    await widget.pairing.cancel(widget.start.pairingId);
    if (mounted) Navigator.of(context).pop(false);
  }

  void _done() {
    if (_closing) return;
    _closing = true;
    Navigator.of(context).pop(_added);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final words = PhonesAndTabletsWords.of(context);
    final List<Widget> body;
    if (_added) {
      body = [
        _Line(words.added(widget.deviceName)),
        PairingTile(
          autofocus: true,
          leading: Icons.check,
          title: words.ok,
          onTap: _done,
        ),
      ];
    } else if (_left <= Duration.zero) {
      body = [
        _Line(words.ranOut),
        PairingTile(
          autofocus: true,
          leading: Icons.check,
          title: words.ok,
          onTap: _done,
        ),
      ];
    } else {
      final address = pairingAddressLine(widget.start.info);
      body = [
        _Line(words.step1),
        _Line(words.step2),
        Center(
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 12),
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: QrImageView(
              data: widget.start.link,
              size: 280,
              backgroundColor: Colors.white,
              semanticsLabel: words.codeForPhone,
            ),
          ),
        ),
        Center(
          child: Text(
            widget.start.code,
            key: const ValueKey('pairing-code'),
            style: theme.textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: 4,
            ),
          ),
        ),
        _Line(words.oneUse),
        if (address != null) _Line(words.addressLine(address)),
        _Line(words.timeLeft(_left)),
        PairingTile(
          autofocus: true,
          leading: Icons.check,
          title: words.done,
          onTap: _done,
        ),
        PairingTile(
          leading: Icons.close,
          title: words.cancel,
          onTap: () => unawaited(_cancel()),
        ),
      ];
    }
    return withCleanSettingsTypography(
      context,
      Scaffold(
        appBar: buildSettingsAppBar(context, Text(words.add)),
        body: FocusScope(autofocus: true, child: ListView(children: body)),
      ),
    );
  }
}
