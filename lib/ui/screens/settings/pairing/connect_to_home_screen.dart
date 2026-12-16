import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import '../../../../auth/repositories/server_repository.dart';

import '../../../../data/services/app_tunnel_service.dart';
import '../../../../data/services/home_pairing.dart';
import '../../../../util/household_build.dart';
import '../../../navigation/destinations.dart';
import '../../../widgets/settings/clean_settings_typography.dart';
import '../../../widgets/tunnel_pairing_confirm.dart';
import '../settings_app_bar.dart';
import 'phones_and_tablets_screen.dart' show currentHomePairing;
import '../../../widgets/adaptive/adaptive_dialog.dart';
import '../../../widgets/app_glass_button.dart';

/// The phone's Settings > "Connect to home" (the owner, 2026-10-17: "a
/// corresponding page for the phone app to pair"). Reads the square code on
/// the television with the camera, or takes the eight characters typed, then
/// pairs exactly as an opened pairing link does: the confirmation sheet
/// (audit N-4, the owner's words in tunnel_pairing_confirm.dart) comes first and
/// nothing is paired without Pair. iPhone and iPad builds with the way home
/// only (`AppTunnelService.enabled`). Screens and words: the server scripts
/// the design notes section 6.1.
abstract final class ConnectToHomeWords {
  static const String title = 'Connect to home';
  static const String subtitle = 'Watch your home\'s television when away';
  static const String intro =
      'Watch your home\'s television when you are away.';
  static String connectedTo(String home) =>
      'Connected to $home. At home this phone uses the home Wi-Fi; away it '
      'uses your home\'s own connection, through nobody else.';
  static const String scan = 'Scan the code on the TV';
  static const String type = 'Type the code';
  static const String disconnect = 'Disconnect';
  static const String howTo =
      'On the television, open Settings, Phones and tablets, Add a phone or '
      'tablet.';
  static const String codeLabel = 'Code';
  static const String codeHint = 'The code is under the square on the television.';
  static const String addressLabel = 'Address';
  static const String addressHint =
      'Only if asked: the television shows it under the code.';
  static const String connect = 'Connect';
  static const String connected =
      'Connected. At home this phone uses the home Wi-Fi; away it uses your '
      'home\'s own connection, through nobody else.';
  static const String done = 'Done';
  static const String cannotScan =
      'This device cannot read the code with its camera. Type the code '
      'instead.';
  static const String noCamera =
      'Moon TV may not use the camera. Allow it in Settings, or type the '
      'code instead.';
  static const String notPaired = 'That did not connect. Try again.';
  static const String disconnectTitle = 'Disconnect from home?';
  static const String disconnectMessage =
      'This phone will no longer watch your home\'s television away from '
      'home. The television can add it again later.';
  static const String keep = 'Keep';
  static const String disconnectedNotRemoved =
      'Disconnected here. Remove this phone on the television too: Settings, '
      'Phones and tablets.';

  /// Round 19: the AirPlay relay is proved at home before a trip by making
  /// the phone reach the server as it would away, through its own
  /// connection, while it is still on the home Wi-Fi with the Apple TV.
  /// Household builds only (lib/util/household_build.dart); an App Store
  /// build neither draws it nor obeys a stored value
  /// ([AppTunnelService.info]).
  static const String alwaysAway = 'Act as if away from home';
  static const String alwaysAwayHint =
      'For testing. The phone reaches home through its own connection even '
      'on the home Wi-Fi, so AirPlay to the Apple TV goes through the phone '
      'as it would on a trip. Turn it off when done.';
}

/// The camera reader and the pairing, replaceable in tests.
abstract class ConnectToHomeActions {
  /// The current pairing, or null.
  Future<AppTunnelInfo?> current();

  /// The camera's reading of a square code (a `moonfin://tunnel` link), or
  /// null for Cancel. Throws a [PlatformException] `unsupported` or
  /// `camera_denied`.
  Future<String?> scan();

  /// Pairs from [link] after the confirmation sheet. The id of the home
  /// server added for it, or null when not paired (declined or failed).
  Future<String?> pair(BuildContext context, String link);

  /// The house's addresses on the home network, from the signed-in server.
  Future<List<String>> houseAddresses();

  /// Asks the house to forget this device, then forgets the pairing here.
  /// True when the house agreed.
  Future<bool> disconnect(AppTunnelInfo current);
}

class _AppConnectToHomeActions implements ConnectToHomeActions {
  const _AppConnectToHomeActions();

  @override
  Future<AppTunnelInfo?> current() => AppTunnelService.instance.info();

  @override
  Future<String?> scan() => AppTunnelService.instance.scanPairingCode();

  @override
  Future<String?> pair(BuildContext context, String link) async {
    final server = await AppTunnelService.instance.pairAndAdd(
      link,
      GetIt.instance<ServerRepository>(),
      confirm: (next, current) => confirmTunnelPairing(context, next, current),
    );
    return server?.id;
  }

  @override
  Future<List<String>> houseAddresses() async {
    final a = await currentHomePairing().devices();
    return a.value?.info ?? const <String>[];
  }

  @override
  Future<bool> disconnect(AppTunnelInfo current) async {
    var removed = false;
    if (current.device.isNotEmpty) {
      final r = await currentHomePairing().revoke(current.device);
      removed = r.value == true;
    }
    await AppTunnelService.instance.forget();
    return removed;
  }
}

class ConnectToHomeScreen extends StatefulWidget {
  const ConnectToHomeScreen({
    super.key,
    this.actions,
    this.lookup,
    this.setAlwaysAway,
  });

  final ConnectToHomeActions? actions;
  final PairingCodeLookup? lookup;

  /// The "act as if away" switch's action, replaceable in tests: the app's
  /// tells the tunnel to stop preferring the home LAN and decides again.
  final Future<void> Function(bool on)? setAlwaysAway;

  static Future<void> _setAlwaysAwayInApp(bool on) async {
    await AppTunnelService.instance.setPreferLan(!on);
    await AppTunnelService.instance.recheckAndSettle();
  }

  @override
  State<ConnectToHomeScreen> createState() => _ConnectToHomeScreenState();
}

class _ConnectToHomeScreenState extends State<ConnectToHomeScreen> {
  late final ConnectToHomeActions _actions =
      widget.actions ?? const _AppConnectToHomeActions();
  late final PairingCodeLookup _lookup = widget.lookup ?? PairingCodeLookup();
  AppTunnelInfo? _current;
  bool _loaded = false;
  bool _typing = false;
  bool _busy = false;
  bool _justConnected = false;
  String? _serverId;
  String? _message;
  bool _askAddress = false;
  final _code = TextEditingController();
  final _address = TextEditingController();

  @override
  void initState() {
    super.initState();
    unawaited(_refresh());
  }

  @override
  void dispose() {
    _code.dispose();
    _address.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    AppTunnelInfo? c;
    try {
      c = await _actions.current();
    } catch (_) {}
    if (!mounted) return;
    setState(() {
      _current = c;
      _loaded = true;
    });
  }

  Future<void> _pairWith(String link) async {
    // A pairing can throw: the system's question about the connection was
    // refused, the home did not answer, the code could not be read. That is
    // "did not connect", said below, never a press that looks dead (Fable
    // review 2026-11-29, F-M2).
    String? serverId;
    try {
      serverId = await _actions.pair(context, link);
    } catch (e) {
      // The link carries the pairing secret: only the kind of failure is kept.
      debugPrint('MTV-TUNNEL pairing failed: ${e.runtimeType}');
    }
    if (!mounted) return;
    if (serverId != null) {
      setState(() {
        _serverId = serverId;
        _justConnected = true;
        _typing = false;
        _message = null;
      });
      await _refresh();
    } else {
      setState(() => _message = ConnectToHomeWords.notPaired);
    }
  }

  Future<void> _scan() async {
    setState(() => _message = null);
    String? link;
    try {
      link = await _actions.scan();
    } on PlatformException catch (e) {
      if (!mounted) return;
      setState(() {
        _typing = true;
        _message = e.code == 'camera_denied'
            ? ConnectToHomeWords.noCamera
            : ConnectToHomeWords.cannotScan;
      });
      return;
    }
    if (link == null || !mounted) return;
    await _pairWith(link);
  }

  Future<void> _connectTyped() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      final typedAddress = normaliseInfoAddress(_address.text);
      final addresses = typedAddress != null
          ? [typedAddress]
          : await _actions.houseAddresses();
      if (!mounted) return;
      if (addresses.isEmpty) {
        setState(() {
          _askAddress = true;
          _message = PairingWords.noAddress;
        });
        return;
      }
      final r = await _lookup.linkFor(code: _code.text, addresses: addresses);
      if (!mounted) return;
      final link = r.value;
      if (link == null) {
        setState(() => _message = r.error);
        return;
      }
      _code.clear();
      await _pairWith(link);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _setAlwaysAway(bool on) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await (widget.setAlwaysAway ?? ConnectToHomeScreen._setAlwaysAwayInApp)(on);
    } catch (_) {
      // The switch shows what the tunnel reports after the refresh.
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    await _refresh();
  }

  Future<void> _disconnect(AppTunnelInfo current) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        title: const Text(ConnectToHomeWords.disconnectTitle),
        content: const Text(ConnectToHomeWords.disconnectMessage),
        actions: [
          adaptiveDialogAction(
            autofocus: true,
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text(ConnectToHomeWords.keep),
          ),
          adaptiveDialogAction(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text(ConnectToHomeWords.disconnect),
          ),
        ],
      ),
    );
    if (yes != true || !mounted) return;
    final removed = await _actions.disconnect(current);
    if (!mounted) return;
    setState(() {
      _justConnected = false;
      _message = removed ? null : ConnectToHomeWords.disconnectedNotRemoved;
    });
    await _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final current = _current;
    final children = <Widget>[
      Text(ConnectToHomeWords.intro, style: theme.textTheme.bodyLarge),
      const SizedBox(height: 12),
      if (_justConnected)
        Text(ConnectToHomeWords.connected, style: theme.textTheme.bodyLarge)
      else if (current != null)
        Text(
          ConnectToHomeWords.connectedTo(
            current.site.isNotEmpty ? current.site : 'your home',
          ),
          style: theme.textTheme.bodyLarge,
        )
      else if (_loaded)
        Text(ConnectToHomeWords.howTo, style: theme.textTheme.bodyMedium),
      const SizedBox(height: 16),
      if (_justConnected)
        AppGlassButton(
          // On to the home's sign-in, as a pairing link opened from the
          // Camera does (app.dart, _pairFromLink).
          onPressed: () => _serverId == null
              ? Navigator.of(context).maybePop()
              : context.go('${Destinations.server}?serverId=$_serverId'),
          tone: AppGlassTone.primary,
          label: ConnectToHomeWords.done,
        )
      else ...[
        AppGlassButton(
          onPressed: _busy ? null : () => unawaited(_scan()),
          icon: Icons.qr_code_scanner,
          tone: AppGlassTone.primary,
          label: ConnectToHomeWords.scan,
        ),
        const SizedBox(height: 8),
        AppGlassButton(
          onPressed: _busy ? null : () => setState(() => _typing = true),
          icon: Icons.keyboard,
          label: ConnectToHomeWords.type,
        ),
      ],
      if (_typing && !_justConnected) ...[
        const SizedBox(height: 16),
        TextField(
          key: const ValueKey('pairing-code-field'),
          controller: _code,
          autofocus: true,
          textCapitalization: TextCapitalization.characters,
          autocorrect: false,
          enableSuggestions: false,
          maxLength: 9,
          decoration: const InputDecoration(
            labelText: ConnectToHomeWords.codeLabel,
            hintText: '7KQ4-M2XB',
            helperText: ConnectToHomeWords.codeHint,
          ),
          onSubmitted: (_) => unawaited(_connectTyped()),
        ),
        if (_askAddress)
          TextField(
            key: const ValueKey('pairing-address-field'),
            controller: _address,
            keyboardType: TextInputType.url,
            autocorrect: false,
            decoration: const InputDecoration(
              labelText: ConnectToHomeWords.addressLabel,
              hintText: '192.168.0.20',
              helperText: ConnectToHomeWords.addressHint,
            ),
          ),
        const SizedBox(height: 8),
        AppGlassButton(
          onPressed: _busy ? null : () => unawaited(_connectTyped()),
          tone: AppGlassTone.primary,
          label: ConnectToHomeWords.connect,
        ),
      ],
      if (_message != null) ...[
        const SizedBox(height: 12),
        Text(
          _message!,
          key: const ValueKey('connect-to-home-message'),
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.error,
          ),
        ),
      ],
      if (current != null && !_justConnected) ...[
        // A household test aid (the owner 2026-11-09: "hide it in the App Store
        // build"): drawn only in a household build.
        if (householdBuild) ...[
          const SizedBox(height: 24),
          SwitchListTile.adaptive(
            key: const ValueKey('always-away-switch'),
            contentPadding: EdgeInsets.zero,
            value: !current.preferLan,
            onChanged: _busy ? null : (on) => unawaited(_setAlwaysAway(on)),
            title: const Text(ConnectToHomeWords.alwaysAway),
            subtitle: const Text(ConnectToHomeWords.alwaysAwayHint),
          ),
        ],
        const SizedBox(height: 16),
        AppGlassButton(
          onPressed: () => unawaited(_disconnect(current)),
          tone: AppGlassTone.destructive,
          label: ConnectToHomeWords.disconnect,
        ),
      ],
    ];
    return withCleanSettingsTypography(
      context,
      Scaffold(
        appBar: buildSettingsAppBar(context, const Text(ConnectToHomeWords.title)),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: children,
          ),
        ),
      ),
    );
  }
}
