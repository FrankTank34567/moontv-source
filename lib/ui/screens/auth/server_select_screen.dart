import 'dart:async';

import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/services/app_tunnel_service.dart';
import '../../../auth/models/server.dart';
import '../../../auth/models/server_addition_state.dart';
import '../../../auth/models/user.dart';
import '../../../auth/repositories/server_repository.dart';
import '../../../auth/repositories/session_repository.dart';
import '../../../util/build_release.dart';
import '../../../auth/services/jellyfin_credentials_bridge.dart';
import '../../../auth/store/authentication_preferences.dart';
import '../../../auth/store/authentication_store.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../demo/demo_mode.dart';
import '../../../demo/demo_words.dart';
import '../../../auth/services/server_discovery_service.dart';
import '../../../l10n/app_localizations.dart';
import '../../../platform/web_runtime_config.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/live_focus_context.dart';
import '../../../util/platform_detection.dart';
import '../../../util/server_url.dart';
import '../../../util/web_diagnostics_failure.dart';
import '../../navigation/destinations.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/login_scaffold.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/tunnel_pairing_confirm.dart';
import '../../widgets/server_type_icon.dart';
import '../../widgets/brand_mark.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../widgets/app_glass_button.dart';

/// Height of the wordmark lockup above the sign in card.
const _kBrandMarkHeight = 80.0;

/// Read through a getter, not a top-level final: a final is initialised once
/// and would keep the accent of whichever theme was active at first use.
Color get _kAccent => AppColorScheme.accent;

class ServerSelectScreen extends StatefulWidget {
  const ServerSelectScreen({super.key});

  @override
  State<ServerSelectScreen> createState() => _ServerSelectScreenState();
}

class _ServerSelectScreenState extends State<ServerSelectScreen> {
  final _addressController = TextEditingController();
  final _serverRepo = GetIt.instance<ServerRepository>();
  final _sessionRepo = GetIt.instance<SessionRepository>();
  final _clientFactory = GetIt.instance<MediaServerClientFactory>();
  final _authStore = GetIt.instance<AuthenticationStore>();
  final _authPrefs = GetIt.instance<AuthenticationPreferences>();
  final _deviceInfo = GetIt.instance<DeviceInfo>();
  final _discoveryService = ServerDiscoveryService();
  StreamSubscription<ServerAdditionState>? _additionSub;
  StreamSubscription<DiscoveredServer>? _discoverySub;

  bool _isConnecting = false;
  String? _errorMessage;
  bool _attemptedAutoConnect = false;
  bool _suppressAutoNavigationOnServerConnected = false;

  final List<DiscoveredServer> _discoveredServers = [];
  bool _isDiscovering = false;
  bool _isStartingDemo = false;

  bool get _isWebPluginMode =>
      PlatformDetection.isWeb && webRuntimeConfig.pluginMode;

  String? get _webDefaultServerUrl {
    if (!PlatformDetection.isWeb) return null;
    final normalized = normalizeServerBaseUrl(
      webRuntimeConfig.defaultServerUrl?.trim() ?? '',
    );
    return normalized.isEmpty ? null : normalized;
  }

  String? get _webAutoConnectServerUrl {
    if (!PlatformDetection.isWeb) return null;

    final forced = normalizeServerBaseUrl(
      webRuntimeConfig.forcedServerUrl?.trim() ?? '',
    );
    if (forced.isNotEmpty) return forced;

    if (_isWebPluginMode) {
      final origin = normalizeServerBaseUrl(Uri.base.origin);
      if (origin.isNotEmpty) return origin;
    }

    return null;
  }

  Color _loginForeground(double alpha) {
    return AppColorScheme.onSurface.withValues(alpha: alpha);
  }

  /// Failure text colour. statusError is the semantic token for a failure;
  /// statusRequested is the purple used for a pending request and reads as
  /// decoration rather than a problem.
  Color get _loginErrorColor => AppColorScheme.statusError;

  bool _maybeOpenWebDiagnosticsForFailure({
    required String? targetUrl,
    String? errorType,
    int? statusCode,
    String? message,
  }) {
    if (!PlatformDetection.isWeb || !mounted) {
      return false;
    }

    final reason = inferWebDiagnosticsFailureReason(
      pageUri: Uri.base,
      targetUrl: targetUrl,
      errorType: errorType,
      statusCode: statusCode,
      message: message,
    );
    if (reason == null) {
      return false;
    }

    context.go(
      Destinations.webDiagnosticsRoute(
        reason: webDiagnosticsFailureReasonToQuery(reason),
        targetUrl: targetUrl,
        detail: message,
      ),
    );
    return true;
  }

  @override
  void initState() {
    super.initState();
    DemoMode.instance.active.addListener(_onDemoChanged);
    // Reaching sign in from inside the demo (Change server, Sign out) leaves
    // it, so nothing the demo wrote carries into a household's sign-in.
    if (DemoMode.instance.isActive) unawaited(DemoMode.instance.end());
    _additionSub = _serverRepo.additionState.listen(_onAdditionState);
    _loadServers();
    _startDiscovery();
  }

  void _onDemoChanged() {
    if (mounted) setState(() {});
  }

  /// "Try the demo": only on a device with no household stored
  /// ([DemoMode.isOffered]), and never while one is already running.
  bool get _offerDemo =>
      !_isWebPluginMode &&
      !DemoMode.instance.isActive &&
      DemoMode.isOffered(storedServers: _serverRepo.servers);

  Future<void> _startDemo() async {
    if (_isStartingDemo || _isConnecting) return;
    setState(() {
      _isStartingDemo = true;
      _errorMessage = null;
    });
    final started = await DemoMode.instance.start();
    if (!mounted) return;
    setState(() => _isStartingDemo = false);
    if (started) {
      context.go(Destinations.home);
    } else {
      setState(() => _errorMessage = DemoWords.couldNotOpen);
    }
  }

  @override
  void dispose() {
    DemoMode.instance.active.removeListener(_onDemoChanged);
    _addressController.dispose();
    _additionSub?.cancel();
    _discoverySub?.cancel();
    super.dispose();
  }

  Future<void> _loadServers() async {
    await _serverRepo.loadStoredServers();
    if (mounted) {
      setState(() {});
    }
    await _autoConnectConfiguredServer();
  }

  Future<void> _autoConnectConfiguredServer() async {
    if (!mounted || _attemptedAutoConnect) return;

    final configuredAddress = _webAutoConnectServerUrl;
    if (configuredAddress == null) return;

    _attemptedAutoConnect = true;

    if (_isWebPluginMode) {
      final autoLoggedIn = await _tryAutoLoginFromJellyfinCredentials(
        preferredAddress: configuredAddress,
      );
      if (autoLoggedIn) {
        return;
      }
    }

    for (final server in _serverRepo.servers) {
      final normalized = normalizeServerBaseUrl(server.address).toLowerCase();
      if (normalized == configuredAddress.toLowerCase()) {
        if (mounted) {
          context.go('${Destinations.server}?serverId=${server.id}');
        }
        return;
      }
    }

    try {
      await _addServerWithoutAutoNavigation(configuredAddress);
    } catch (_) {
      if (!mounted) return;
      _maybeOpenWebDiagnosticsForFailure(targetUrl: configuredAddress);
      setState(() {
        _isConnecting = false;
        _errorMessage = AppLocalizations.of(context).addServerConnectFailed;
      });
    }
  }

  Future<bool> _tryAutoLoginFromJellyfinCredentials({
    required String preferredAddress,
  }) async {
    final credentials = await loadJellyfinBootstrapCredentials(
      preferredServerAddress: preferredAddress,
    );
    if (credentials == null) {
      return false;
    }

    final candidateAddress = normalizeServerBaseUrl(
      credentials.serverAddress.isNotEmpty
          ? credentials.serverAddress
          : preferredAddress,
    );
    if (candidateAddress.isEmpty) {
      return false;
    }

    final server = await _ensureServer(candidateAddress);
    if (server == null) {
      return false;
    }

    final client = _clientFactory.getClient(
      serverId: server.id,
      serverType: server.serverType,
      baseUrl: server.address,
    );
    client.accessToken = credentials.accessToken;
    client.userId = credentials.userId;

    try {
      final currentUser = await client.usersApi.getCurrentUser();
      final resolvedUserId =
          currentUser.id.trim().isNotEmpty ? currentUser.id : credentials.userId;
      if (resolvedUserId.trim().isEmpty) {
        return false;
      }

      final resolvedUserName = (currentUser.name ?? '').trim();
      final user = PrivateUser(
        id: resolvedUserId,
        name: resolvedUserName.isNotEmpty ? resolvedUserName : 'Moon TV User',
        serverId: server.id,
        accessToken: credentials.accessToken,
        lastUsed: DateTime.now(),
        imageTag: currentUser.primaryImageTag,
        isAdministrator: currentUser.policy?.isAdministrator ?? false,
        canDownload: currentUser.policy?.enableContentDownloading ?? false,
        canManageSubtitles: currentUser.policy?.canFetchRemoteSubtitles ??
            false,
        canManageCollections:
          currentUser.policy?.enableCollectionManagement ?? false,
        canManageRecordings:
            currentUser.policy?.enableLiveTvManagement ?? true,
        maxParentalRating: currentUser.policy?.maxParentalRating,
      );

      await _authStore.putUser(user);
      await _authPrefs.setLastServerId(server.id);
      await _authPrefs.setLastUserId(user.id);

      final switched = await _sessionRepo.switchCurrentSession(
        serverId: server.id,
        userId: user.id,
      );
      if (!switched) {
        return false;
      }

      if (mounted) {
        context.go(Destinations.home);
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<Server?> _ensureServer(String address) async {
    final existing = _findServerByAddress(address);
    if (existing != null) {
      return existing;
    }

    final added = await _addServerWithoutAutoNavigation(address);
    if (added != null) {
      return added;
    }

    return _findServerByAddress(address);
  }

  Server? _findServerByAddress(String address) {
    final normalizedAddress = normalizeServerBaseUrl(address).toLowerCase();
    if (normalizedAddress.isEmpty) {
      return null;
    }

    for (final server in _serverRepo.servers) {
      final normalized = normalizeServerBaseUrl(server.address).toLowerCase();
      if (normalized == normalizedAddress) {
        return server;
      }
    }

    return null;
  }

  Future<Server?> _addServerWithoutAutoNavigation(String address) async {
    _suppressAutoNavigationOnServerConnected = true;
    try {
      return await _serverRepo.addServer(address);
    } finally {
      _suppressAutoNavigationOnServerConnected = false;
    }
  }

  void _startDiscovery() {
    setState(() => _isDiscovering = true);
    _discoveredServers.clear();

    _discoverySub?.cancel();
    _discoverySub = _discoveryService.discoverLocalServers().listen(
      (server) {
        final savedAddresses = _serverRepo.servers
            .map((s) => s.address)
            .toSet();
        if (!savedAddresses.contains(server.address)) {
          if (mounted) {
            setState(() => _discoveredServers.add(server));
          }
        }
      },
      onDone: () {
        if (mounted) setState(() => _isDiscovering = false);
      },
      onError: (_) {
        if (mounted) setState(() => _isDiscovering = false);
      },
    );
  }

  void _onAdditionState(ServerAdditionState state) {
    if (!mounted) return;
    final shouldHandleAdditionState = _isConnecting || _isAddDialogOpen;
    switch (state) {
      case ServerConnecting():
        if (!shouldHandleAdditionState) return;
        setState(() {
          _isConnecting = true;
          _errorMessage = null;
        });
      case ServerConnected(:final id):
        if (!shouldHandleAdditionState) return;
        setState(() => _isConnecting = false);
        _addressController.clear();
        if (_suppressAutoNavigationOnServerConnected) {
          return;
        }
        context.go('${Destinations.server}?serverId=$id');
      case ServerUnableToConnect(
        :final candidatesTried,
        :final lastCandidate,
        :final lastErrorType,
        :final lastStatusCode,
        :final lastErrorMessage,
        :final encryptedOnly,
      ):
        if (!shouldHandleAdditionState) return;
        final targetUrl = (lastCandidate != null && lastCandidate.isNotEmpty)
            ? lastCandidate
            : (candidatesTried.isNotEmpty ? candidatesTried.first : null);
        setState(() {
          _isConnecting = false;
          final l10n = AppLocalizations.of(context);
          _errorMessage = encryptedOnly
              ? l10n.addServerEncryptedConnectFailed
              : l10n.addServerConnectFailed;
        });
        _maybeOpenWebDiagnosticsForFailure(
          targetUrl: targetUrl,
          errorType: lastErrorType,
          statusCode: lastStatusCode,
          message: lastErrorMessage,
        );
    }
  }

  Future<void> _connectToDiscovered(DiscoveredServer discovered) async {
    if (_isConnecting) return;
    if (mounted) {
      setState(() {
        _isConnecting = true;
        _errorMessage = null;
      });
    }

    try {
      await _serverRepo.addServer(discovered.address);
    } catch (e) {
      if (!mounted) return;
      _maybeOpenWebDiagnosticsForFailure(
        targetUrl: discovered.address,
        message: e.toString(),
      );
      setState(() {
        _isConnecting = false;
        _errorMessage = AppLocalizations.of(context).addServerConnectFailed;
      });
    }
  }

  Future<void> _deleteServer(Server server) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showFocusRestoringDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        title: Text(l10n.removeServer),
        content: Text(l10n.removeServerConfirmation(server.name)),
        actions: [
          adaptiveDialogAction(onPressed: () => ctx.pop(false), child: Text(l10n.cancel)),
          adaptiveDialogAction(onPressed: () => ctx.pop(true), isDestructive: true, child: Text(l10n.remove)),
        ],
      ),
    );
    if (confirmed == true) {
      await _serverRepo.deleteServer(server.id);
      // Take the remembered username with it. Leaving it behind would resurrect
      // a stale name if the same server were ever added again, which on a shared
      // household box means showing somebody else's.
      await _authPrefs.clearUsernameForServer(server.id);
      if (mounted) setState(() {});
    }
  }

  Widget _buildFooterActionButton({
    Key? key,
    required VoidCallback? onPressed,
    required Widget icon,
    required String label,
  }) {
    return AppGlassButton(
      key: key,
      onPressed: onPressed,
      glyph: icon,
      label: label,
    );
  }

  @override
  Widget build(BuildContext context) {
    final servers = sortServers(
      _serverRepo.servers,
      GetIt.instance.isRegistered<AuthenticationPreferences>()
          ? GetIt.instance<AuthenticationPreferences>().userSortBy
          : UserSortBy.lastUsed,
    );
    final l10n = AppLocalizations.of(context);

    return LoginScaffold(
      header: const Padding(
        padding: EdgeInsets.only(bottom: AppSpacing.spaceXl),
        child: BrandMark(height: _kBrandMarkHeight),
      ),
      footer: Padding(
        padding: const EdgeInsets.only(top: AppSpacing.spaceLg),
        child: Text(
          l10n.appVersionFooter(versionWithRelease(_deviceInfo.appVersion)),
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: _loginForeground(0.4)),
          textAlign: TextAlign.center,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (servers.isNotEmpty) ...[
            Text(
              l10n.savedServers,
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...servers.map((server) => _buildSavedServerTile(server)),
            const SizedBox(height: 20),
          ],
          Text(
            l10n.discoveredServers,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          if (_discoveredServers.isNotEmpty)
            ..._discoveredServers.map(
              (server) => _buildDiscoveredServerTile(server),
            )
          else if (_isDiscovering)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(
                child: SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                l10n.noneFound,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: _loginForeground(0.4),
                ),
              ),
            ),
          if (_isDiscovering && _discoveredServers.isNotEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 4, bottom: 8),
              child: Center(
                child: SizedBox(
                  height: 16,
                  width: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            ),
          if (_errorMessage != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                _errorMessage!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: _loginErrorColor,
                ),
              ),
            ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final isVerySmall = constraints.maxWidth < 360;
              final actions = <Widget>[];

              if (!_isWebPluginMode) {
                actions.add(
                  _buildFooterActionButton(
                    onPressed: _isConnecting || _isStartingDemo
                        ? null
                        : _showAddServerDialog,
                    icon: const Icon(Icons.add, size: 16),
                    label: l10n.addServer,
                  ),
                );

                if (_offerDemo) {
                  actions.add(
                    _buildFooterActionButton(
                      key: const ValueKey('tryTheDemo'),
                      onPressed:
                          _isConnecting || _isStartingDemo ? null : _startDemo,
                      icon: const Icon(Icons.movie_filter_outlined, size: 16),
                      label: _isStartingDemo
                          ? DemoWords.opening
                          : DemoWords.tryTheDemo,
                    ),
                  );
                }

                actions.add(
                  _buildFooterActionButton(
                    onPressed: _isConnecting
                        ? null
                        : () => context.go(Destinations.embyConnect),
                    icon: const ServerTypeIcon(
                      serverType: ServerType.emby,
                      size: 16,
                    ),
                    label: l10n.embyConnect,
                  ),
                );
              }

              if (PlatformDetection.isWeb) {
                actions.add(
                  _buildFooterActionButton(
                    onPressed: () => context.go(Destinations.webDiagnostics),
                    icon: const Icon(Icons.bug_report, size: 16),
                    label: l10n.webDiagnostics,
                  ),
                );
              }

              if (actions.isEmpty) {
                return const SizedBox.shrink();
              }

              if (actions.length == 2 && !isVerySmall) {
                return Row(
                  children: [
                    Expanded(child: actions[0]),
                    const SizedBox(width: 8),
                    Expanded(child: actions[1]),
                  ],
                );
              }

              return Column(
                children: [
                  for (var i = 0; i < actions.length; i++) ...[
                    SizedBox(width: double.infinity, child: actions[i]),
                    if (i < actions.length - 1) const SizedBox(height: 8),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  /// The username last used on this server, or empty if nobody has signed in
  /// on it yet from this device.
  String _savedUsername(Server server) =>
      _authPrefs.usernameForServer(server.id);

  Widget _buildSavedServerTile(Server server) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: _FocusableTile(
        onTap: () => context.go('${Destinations.server}?serverId=${server.id}'),
        onLongPress: () => _deleteServer(server),
        child: Row(
          children: [
            ServerTypeIcon(
              serverType: server.serverType,
              size: 24,
              color: _loginForeground(0.7),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    server.name,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: _loginForeground(0.9),
                        ),
                  ),
                  Text(
                    // Show WHO last signed in on this box, ahead of the address.
                    // On a remote control a username is a thing you have to spell
                    // out one letter at a time, so not having to is the whole
                    // point. The server version is developer information and is
                    // dropped once there is something a viewer actually cares
                    // about to put in its place.
                    _savedUsername(server).isEmpty
                        ? '${server.address} • ${server.version}'
                        : '${_savedUsername(server)} • ${server.address}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: _loginForeground(0.5),
                        ),
                  ),
                ],
              ),
            ),
            // Quiet, and only for plain http (security review 2026-11-17,
            // M3): on that connection anyone on the same network can read
            // the sign-in. The in-app tunnel's address is encrypted and is
            // not marked.
            if (server.isUnencrypted)
              Padding(
                key: const ValueKey('server-not-encrypted'),
                padding: const EdgeInsets.only(left: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.lock_open,
                      size: 14,
                      color: _loginForeground(0.45),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      AppLocalizations.of(context).serverNotEncrypted,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: _loginForeground(0.45),
                          ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiscoveredServerTile(DiscoveredServer server) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: _FocusableTile(
        onTap: _isConnecting ? null : () => _connectToDiscovered(server),
        child: Row(
          children: [
            ServerTypeIcon(
              serverType: server.serverType,
              size: 24,
              color: _loginForeground(0.7),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    server.name,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: _loginForeground(0.9),
                    ),
                  ),
                  Text(
                    server.address,
                    style: TextStyle(
                      fontSize: 13,
                      color: _loginForeground(0.5),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _isAddDialogOpen = false;

  Future<void> _showAddServerDialog() async {
    if (_isAddDialogOpen) return;
    _isAddDialogOpen = true;
    final defaultAddress = _webDefaultServerUrl;
    _addressController.text = defaultAddress ?? '';
    _addressController.selection = TextSelection.collapsed(
      offset: _addressController.text.length,
    );
    try {
      await showFocusRestoringDialog<void>(
        context: context,
        builder: (ctx) => AddServerDialog(
          l10n: AppLocalizations.of(context),
          controller: _addressController,
          serverRepo: _serverRepo,
        ),
      );
    } finally {
      _isAddDialogOpen = false;
    }
  }
}

class _FocusableTile extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const _FocusableTile({
    required this.child,
    required this.onTap,
    this.onLongPress,
  });

  @override
  State<_FocusableTile> createState() => _FocusableTileState();
}

class _FocusableTileState extends State<_FocusableTile> {
  bool _focused = false;
  Timer? _selectHoldTimer;
  bool _longPressFiredFromKey = false;
  bool _selectKeyPressed = false;

  void _clearSelectKeyState() {
    _selectHoldTimer?.cancel();
    _selectHoldTimer = null;
    _selectKeyPressed = false;
    _longPressFiredFromKey = false;
  }

  Color _tileIdleColor() {
    return AppColorScheme.onSurface.withValues(alpha: 0.05);
  }

  @override
  void dispose() {
    _clearSelectKeyState();
    super.dispose();
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    if (widget.onTap == null) return KeyEventResult.ignored;

    if (!event.logicalKey.isSelectKey) {
      return KeyEventResult.ignored;
    }

    if (event is KeyDownEvent) {
      if (_selectKeyPressed) {
        return KeyEventResult.handled;
      }
      _selectKeyPressed = true;
      _longPressFiredFromKey = false;
      _selectHoldTimer?.cancel();
      if (widget.onLongPress != null) {
        _selectHoldTimer = Timer(const Duration(milliseconds: 500), () {
          _longPressFiredFromKey = true;
          widget.onLongPress?.call();
        });
      }
      return KeyEventResult.handled;
    }

    if (event is KeyRepeatEvent) {
      if (widget.onLongPress != null && !_longPressFiredFromKey) {
        _longPressFiredFromKey = true;
        _selectHoldTimer?.cancel();
        _selectHoldTimer = null;
        widget.onLongPress?.call();
      }
      return KeyEventResult.handled;
    }

    if (event is KeyUpEvent) {
      final wasPressed = _selectKeyPressed;
      _selectKeyPressed = false;
      _selectHoldTimer?.cancel();
      _selectHoldTimer = null;
      if (wasPressed && !_longPressFiredFromKey) {
        widget.onTap?.call();
      }
      _longPressFiredFromKey = false;
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final radius = AppRadius.circular(12);
    return Material(
      color: _focused ? _kAccent.withValues(alpha: 0.18) : _tileIdleColor(),
      borderRadius: radius,
      child: Focus(
        onFocusChange: (f) {
          if (!f) {
            _clearSelectKeyState();
          }
          setState(() => _focused = f);
        },
        onKeyEvent: _onKeyEvent,
        child: InkWell(
          canRequestFocus: false,
          borderRadius: radius,
          focusColor: _kAccent.withValues(alpha: 0.2),
          hoverColor: _kAccent.withValues(alpha: 0.12),
          onTap: widget.onTap,
          onLongPress: widget.onLongPress,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 120),
            decoration: BoxDecoration(
              borderRadius: radius,
              border: Border.all(
                color: _focused ? _kAccent : Colors.transparent,
                width: 2,
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

class AddServerDialog extends StatefulWidget {
  final AppLocalizations l10n;
  final TextEditingController controller;
  final ServerRepository serverRepo;

  const AddServerDialog({
    super.key,
    required this.l10n,
    required this.controller,
    required this.serverRepo,
  });

  @override
  State<AddServerDialog> createState() => _AddServerDialogState();
}

class _AddServerDialogState extends State<AddServerDialog> {
  final _userPreferences = GetIt.instance<UserPreferences>();
  final _addressFocus = NamedFocusNode(debugLabel: 'addServerAddress');
  final _connectFocus = NamedFocusNode(debugLabel: 'addServerConnect');
  final _cancelFocus = NamedFocusNode(debugLabel: 'addServerCancel');
  final _tvFieldKey = GlobalKey<CustomTVTextFieldState>();

  bool _isConnecting = false;
  String? _errorMessage;
  bool _dialogDismissed = false;

  /// Known server addresses, freshest first, offered as keyboard chips so
  /// re-adding a server is one press instead of a typed URL.
  List<String> get _recentServerAddresses {
    final servers = [...widget.serverRepo.servers]
      ..sort((a, b) => b.dateLastAccessed.compareTo(a.dateLastAccessed));
    return [for (final server in servers) server.address];
  }

  Color _dialogForeground(double alpha) {
    return AppColorScheme.onSurface.withValues(alpha: alpha);
  }

  Color get _dialogForegroundSolid => AppColorScheme.onSurface;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _addressFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _addressFocus.dispose();
    _connectFocus.dispose();
    _cancelFocus.dispose();
    super.dispose();
  }

  void _dismissDialog({bool suppressNextPopRoute = false}) {
    if (_dialogDismissed || !mounted) return;
    _dialogDismissed = true;
    if (suppressNextPopRoute) {
      DialogBackSuppressor.markDismissed();
    }

    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
      return;
    }

    final rootNavigator = Navigator.of(context, rootNavigator: true);
    if (rootNavigator.canPop()) {
      rootNavigator.pop();
    }
  }

  Future<void> _submit() async {
    final address = widget.controller.text.trim();
    if (address.isEmpty) return;

    setState(() {
      _isConnecting = true;
      _errorMessage = null;
    });

    // A pairing link pasted into a build without the tunnel: refused here,
    // so the link (which holds the phone's keys) is never sent to addServer
    // or written into its failure detail (audit 2026-10-11, S-4).
    if (!AppTunnelService.enabled &&
        AppTunnelService.payloadFromLink(address) != null) {
      _showError(widget.l10n.addServerConnectFailed);
      return;
    }

    try {
      // A pairing link from the TV's QR code or the server's pairing script
      // (moonfin://tunnel?...) pairs the built-in way home first and then
      // adds the home server at its loopback address (APP-TUNNEL-DESIGN).
      // The person confirms the site and server before anything is paired
      // (audit 2026-10-11, N-4).
      final server =
          AppTunnelService.enabled &&
              AppTunnelService.payloadFromLink(address) != null
          ? await AppTunnelService.instance.pairAndAdd(
              address,
              widget.serverRepo,
              confirm: (next, current) =>
                  confirmTunnelPairing(context, next, current),
            )
          : await widget.serverRepo.addServer(address);
      if (!mounted) return;
      if (server != null) {
        _dismissDialog();
      } else {
        _showError(widget.l10n.addServerConnectFailed);
      }
    } catch (e) {
      if (!mounted) return;
      _showError(widget.l10n.addServerConnectFailed);
    }
  }

  void _showError(String message) {
    setState(() {
      _isConnecting = false;
      _errorMessage = message;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _connectFocus.requestFocus();
    });
  }

  void _cancel() {
    _dismissDialog();
  }

  KeyEventResult _onDialogKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;

    if (key.isBackKey) {
      if (event is KeyDownEvent) {
        if (PlatformDetection.isTV &&
            (_tvFieldKey.currentState?.isKeyboardVisible ?? false)) {
          _tvFieldKey.currentState?.closeKeyboard();
          _addressFocus.requestFocus();
          return KeyEventResult.handled;
        }
        // A focused text field owns backspace (editing the URL); only treat
        // it as "close dialog" when no editable text has primary focus.
        if (focusIsInEditableText(FocusManager.instance.primaryFocus)) {
          return KeyEventResult.ignored;
        }
        _dismissDialog(suppressNextPopRoute: true);
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }

    if (!PlatformDetection.isTV) return KeyEventResult.ignored;

    final onField = _addressFocus.hasFocus;
    final onCancel = _cancelFocus.hasFocus;
    final onConnect = _connectFocus.hasFocus;

    if (onField) {
      if (key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.select) {
        _tvFieldKey.currentState?.openKeyboard();
        return KeyEventResult.handled;
      }
      if (key == LogicalKeyboardKey.arrowDown) {
        _connectFocus.requestFocus();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }

    if (onCancel || onConnect) {
      if (key == LogicalKeyboardKey.arrowUp) {
        _addressFocus.requestFocus();
        return KeyEventResult.handled;
      }
      if (key == LogicalKeyboardKey.arrowLeft && onConnect) {
        _cancelFocus.requestFocus();
        return KeyEventResult.handled;
      }
      if (key == LogicalKeyboardKey.arrowRight && onCancel) {
        _connectFocus.requestFocus();
        return KeyEventResult.handled;
      }
    }

    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = widget.l10n;
    final isTV = PlatformDetection.isTV;

    final field = isTV
        ? Focus(
            focusNode: _addressFocus,
            child: ListenableBuilder(
              listenable: _addressFocus,
              builder: (_, _) {
                final focused = _addressFocus.hasFocus;
                return CustomTVTextField(
                  key: _tvFieldKey,
                  controller: widget.controller,
                  isFocused: focused,
                  inputPurpose: InputPurpose.url,
                  recentSuggestions: _recentServerAddresses,
                  preferSystemIme: _userPreferences.get(
                    UserPreferences.preferSystemImeKeyboard,
                  ),
                  hint: l10n.serverAddressHint,
                  textFieldType: TextFieldType.url,
                  keyboardType: KeyboardType.alphabetic,
                  filled: true,
                  fillColor: focused
                      ? _dialogForegroundSolid
                      : _dialogForeground(0.08),
                  borderColor: Theme.of(context).colorScheme.outline,
                  focusedBorderColor: _kAccent,
                  hintStyle: TextStyle(
                    color: focused
                        ? AppColors.black.withValues(alpha: 0.5)
                        : _dialogForeground(0.5),
                  ),
                  textStyle: TextStyle(
                    color: focused ? AppColors.black : _dialogForegroundSolid,
                  ),
                  prefixIcon: Icon(
                    Icons.dns,
                    color: focused ? AppColors.black : _dialogForegroundSolid,
                  ),
                  popParentOnKeyboardClose: false,
                  onFieldSubmitted: (_) => _submit(),
                );
              },
            ),
          )
        : TextField(
            controller: widget.controller,
            focusNode: _addressFocus,
            decoration: InputDecoration(
              labelText: l10n.serverAddress,
              hintText: l10n.serverAddressHint,
              border: const OutlineInputBorder(),
              prefixIcon: const Icon(Icons.dns),
            ),
            keyboardType: TextInputType.url,
            // An address, not words: nothing corrected or suggested over it,
            // and AutoFill may offer one the device has saved (H12).
            autocorrect: false,
            enableSuggestions: false,
            textCapitalization: TextCapitalization.none,
            autofillHints: const [AutofillHints.url],
            autofocus: true,
            onSubmitted: (value) => _submit(),
          );

    final cancelButton = AppGlassButton(
      focusNode: _cancelFocus,
      onPressed: _isConnecting ? null : _cancel,
      label: widget.l10n.cancel,
    );

    final connectButton = AppGlassButton(
      focusNode: _connectFocus,
      onPressed: _isConnecting ? null : _submit,
      busy: _isConnecting,
      tone: AppGlassTone.primary,
      label: widget.l10n.connect,
    );

    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: _onDialogKey,
      child: AlertDialog.adaptive(
        title: Text(widget.l10n.connectToServer),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            field,
            if (_errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                _errorMessage!,
                style: const TextStyle(color: Color(0xFFef4444), fontSize: 12),
              ),
            ],
          ],
        ),
        actions: [cancelButton, connectButton],
      ),
    );
  }
}
