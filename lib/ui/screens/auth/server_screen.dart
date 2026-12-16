import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart';

import '../../../auth/models/login_state.dart';
import '../../../auth/models/server.dart';
import '../../../auth/repositories/auth_repository.dart';
import '../../../auth/repositories/server_repository.dart';
import '../../../auth/repositories/server_user_repository.dart';
import '../../../auth/repositories/session_repository.dart';
import '../../../auth/store/authentication_preferences.dart';
import '../../../data/services/household_profiles.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../l10n/app_localizations.dart';
import '../../../util/pin_code_util.dart';
import '../../../util/platform_detection.dart';
import '../../navigation/destinations.dart';
import '../../widgets/login_scaffold.dart';
import '../home/recommended_home.dart';
import '../profiles/who_is_watching.dart';
import '../../widgets/pin_entry_dialog.dart';
import '../../widgets/brand_mark.dart';
import '../../widgets/focus/focus_theme.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../widgets/adaptive/adaptive_layout.dart';
import '../../widgets/app_glass_button.dart';

/// Height of the wordmark lockup above the sign in card.
const _kBrandMarkHeight = 80.0;


class ServerScreen extends StatefulWidget {
  final String serverId;
  const ServerScreen({super.key, required this.serverId});

  @override
  State<ServerScreen> createState() => _ServerScreenState();
}

class _ServerScreenState extends State<ServerScreen> {
  static const _scrollStep = 150.0;

  final _serverRepo = GetIt.instance<ServerRepository>();
  final _userRepo = GetIt.instance<ServerUserRepository>();
  final _authRepo = GetIt.instance<AuthRepository>();
  final _sessionRepo = GetIt.instance<SessionRepository>();
  final _clientFactory = GetIt.instance<MediaServerClientFactory>();

  Server? _server;
  List<_MergedUser> _users = [];
  bool _isLoading = true;
  String? _errorMessage;
  final _scrollController = ScrollController();
  final List<FocusNode> _userFocusNodes = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      await _serverRepo.loadStoredServers();
      final server = _serverRepo.getServer(widget.serverId);
      if (server == null) {
        if (mounted) context.go(Destinations.serverSelect);
        return;
      }

      final stored = _userRepo.getStoredServerUsers(server.id);
      final publicUsers = await _userRepo.getPublicServerUsers(server);

      final merged = <String, _MergedUser>{};
      for (final u in stored) {
        merged[u.id] = _MergedUser(
          id: u.id,
          name: u.name,
          imageTag: u.imageTag,
          hasToken: true,
          hasPassword: true,
          isAdministrator: u.isAdministrator,
        );
      }
      for (final u in publicUsers) {
        merged.putIfAbsent(
          u.id,
          () => _MergedUser(
            id: u.id,
            name: u.name,
            imageTag: u.imageTag,
            hasToken: false,
            hasPassword: u.hasPassword,
            isAdministrator: u.isAdministrator,
          ),
        );
      }

      if (mounted && merged.isEmpty) {
        context.go('${Destinations.login}?serverId=${server.id}');
        return;
      }

      if (!mounted) return;
      for (final node in _userFocusNodes) {
        node.dispose();
      }
      final allUsers = merged.values.toList();
      _userFocusNodes
        ..clear()
        ..addAll(List.generate(
          allUsers.length,
          (i) => NamedFocusNode(debugLabel: 'ServerScreen.user$i'),
        ));

      setState(() {
        _server = server;
        _users = allUsers;
        _isLoading = false;
        _errorMessage = null;
      });

      if (allUsers.isNotEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _userFocusNodes.isNotEmpty) {
            _userFocusNodes[0].requestFocus();
          }
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = AppLocalizations.of(context).unableToConnectToServer;
      });
    }
  }

  String _buildUserLoginRoute(Server server, _MergedUser user) {
    return Uri(
      path: Destinations.login,
      queryParameters: {
        'serverId': server.id,
        'username': user.name,
        if (!user.hasPassword) 'hasPassword': 'false',
      },
    ).toString();
  }

  Future<void> _onUserTap(_MergedUser user) async {
    final server = _server;
    if (server == null) return;

    // The household rule (household_profiles.dart, switchNeedsPin): from a
    // kid, a guest, nobody, or a profile reached from a kid without a PIN, a
    // grown-up with a password is opened only with that password, and the
    // administrator only with its own from anyone else, under either PIN
    // choice (security review 2026-11-24, H1). This page
    // is reached from Account options ("Add user", "Select server") and used
    // to open a stored grown-up with its token and no question (review
    // 2026-11-07). A profile with no stored sign-in goes to the sign-in
    // page below, which asks the password itself. Every platform.
    if (user.hasToken) {
      final source = WhoIsWatchingLaunch.source();
      final profile = await _householdProfileOf(server, user, source);
      if (!mounted) return;
      if (householdSwitchNeedsPin(source, profile)) {
        final result = await openHouseholdProfile(
          context,
          source: source,
          profile: profile,
        );
        if (!mounted || result != SwitchResult.switched) return;
        context.go(Destinations.home);
        return;
      }
    }

    final store = GetIt.instance<PreferenceStore>();
    final pinUtil = PinCodeUtil(store, user.id);

    if (pinUtil.isPinEnabled) {
      final verified = await PinEntryDialog.show(
        context,
        mode: PinEntryMode.verify,
        onVerify: pinUtil.verifyPin,
        onForgotPin: () {
          if (mounted) {
            context.go(_buildUserLoginRoute(server, user));
          }
        },
      );
      if (!verified) return;
    }

    final alwaysAuthenticate =
        GetIt.instance<AuthenticationPreferences>().shouldAlwaysAuthenticate;

    if (user.hasToken && !alwaysAuthenticate) {
      final success = await _trySwitchSession(server.id, user.id);
      if (success && mounted) {
        context.go(Destinations.home);
        return;
      }
      if (mounted) {
        context.go(_buildUserLoginRoute(server, user));
      }
      return;
    }

    if (!user.hasPassword && !alwaysAuthenticate) {
      final result = await _tryPasswordlessAuth(server, user);
      if (result is Authenticated && mounted) {
        final switched = await _sessionRepo.switchCurrentSession(
          serverId: server.id,
          userId: result.userId,
        );
        if (switched && mounted) {
          context.go(Destinations.home);
          return;
        }
      }
      if (mounted) {
        context.go(_buildUserLoginRoute(server, user));
      }
      return;
    }

    if (mounted) {
      context.go(_buildUserLoginRoute(server, user));
    }
  }

  /// [user] as the household picker knows it: the server's own policy and
  /// password flag where it lists the profile. One the list does not hold
  /// (the list could not be read) is read as a grown-up with the password
  /// this page knows of, so a PIN is asked rather than skipped.
  static Future<HouseholdProfile> _householdProfileOf(
    Server server,
    _MergedUser user,
    HouseholdProfileSource source,
  ) async {
    List<HouseholdProfile> listed = const [];
    try {
      listed = await source.load();
    } catch (_) {}
    String norm(String id) => id.replaceAll('-', '').toLowerCase();
    for (final p in listed) {
      if (p.serverId == server.id && norm(p.id) == norm(user.id)) return p;
    }
    return HouseholdProfile(
      id: user.id,
      name: user.name,
      serverId: server.id,
      kind: ProfileKind.adult,
      hasPassword: user.hasPassword,
      imageTag: user.imageTag,
      signedInHere: user.hasToken,
      isAdministrator: user.isAdministrator,
    );
  }

  Future<bool> _trySwitchSession(String serverId, String userId) async {
    try {
      return await _sessionRepo.switchCurrentSession(
        serverId: serverId,
        userId: userId,
      );
    } catch (_) {
      return false;
    }
  }

  Future<LoginState?> _tryPasswordlessAuth(
    Server server,
    _MergedUser user,
  ) async {
    final client = _clientFactory.getClient(
      serverId: server.id,
      serverType: server.serverType,
      baseUrl: server.address,
    );
    try {
      return await _authRepo.authenticate(
        client: client,
        serverId: server.id,
        username: user.name,
        password: '',
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final server = _server;
    if (server == null) {
      return Scaffold(
        body: Center(
          child: Text(
            _errorMessage ??
                AppLocalizations.of(context).unableToConnectToServer,
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    final l10n = AppLocalizations.of(context);
    return LoginScaffold(
      header: const Padding(
        padding: EdgeInsets.only(bottom: AppSpacing.spaceXl),
        child: BrandMark(height: _kBrandMarkHeight),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            server.name,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.whosWatching,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          if (server.loginDisclaimer != null &&
              server.loginDisclaimer!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              server.loginDisclaimer!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColorScheme.onSurface.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: 24),
          _buildUserRow(),
          if (_errorMessage != null) ...[
            const SizedBox(height: 12),
            Text(
              _errorMessage!,
              style: const TextStyle(color: Color(0xFFef4444)),
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: 24),
          // Stacked in a phone-wide window; side by side on a full iPad.
          if (AdaptiveLayout.phoneSized(context))
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppGlassButton(
                  onPressed: () =>
                      context.go('${Destinations.login}?serverId=${server.id}'),
                  icon: Icons.person,
                  label: l10n.addUser,
                ),
                const SizedBox(height: 10),
                AppGlassButton(
                  onPressed: () => context.go(Destinations.serverSelect),
                  icon: Icons.home,
                  label: l10n.selectServer,
                ),
              ],
            )
          else
            Row(
              children: [
                Expanded(
                  child: AppGlassButton(
                    onPressed: () => context.go(
                      '${Destinations.login}?serverId=${server.id}',
                    ),
                    icon: Icons.person,
                    label: l10n.addUser,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppGlassButton(
                    onPressed: () => context.go(Destinations.serverSelect),
                    icon: Icons.home,
                    label: l10n.selectServer,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildUserRow() {
    final items = <Widget>[
      for (var i = 0; i < _users.length; i++) _buildUserCard(_users[i], i),
    ];

    final listView = SizedBox(
      width: double.infinity,
      height: 130,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: constraints.maxWidth),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: items,
              ),
            ),
          );
        },
      ),
    );

    if (!PlatformDetection.useDesktopUi) {
      return listView;
    }

    // Anything laid out past the edge of its parent still paints but stops
    // answering the mouse, so the arrows take their own room rather than
    // hanging off the sides of the list.
    return Row(
      children: [
        _buildScrollArrow(Icons.chevron_left, -_scrollStep),
        Expanded(child: listView),
        _buildScrollArrow(Icons.chevron_right, _scrollStep),
      ],
    );
  }

  Widget _buildScrollArrow(IconData icon, double delta) {
    final l10n = AppLocalizations.of(context);
    return AppGlassButton.icon(
      onPressed: () => _scrollController.animateTo(
        (_scrollController.offset + delta).clamp(
          0,
          _scrollController.position.maxScrollExtent,
        ),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      ),
      icon: icon,
      label: delta < 0 ? l10n.scrollLeft : l10n.scrollRight,
    );
  }

  String _userImageUrl(_MergedUser user) {
    final server = _server!;
    return '${server.address}/Users/${user.id}/Images/Primary?tag=${user.imageTag}';
  }

  Widget _buildUserCard(_MergedUser user, int index) {
    final hasFocus = ValueNotifier(false);
    final focusNode = index < _userFocusNodes.length
        ? _userFocusNodes[index]
        : NamedFocusNode(debugLabel: 'ServerScreen.user$index');

    return ValueListenableBuilder<bool>(
      valueListenable: hasFocus,
      builder: (context, focused, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: SizedBox(
            width: 110,
            child: AnimatedScale(
              scale: focused ? 1.08 : 1.0,
              duration: const Duration(milliseconds: 120),
              curve: Curves.easeOut,
              child: InkWell(
                focusNode: focusNode,
                onFocusChange: (f) => hasFocus.value = f,
                onTap: () => _onUserTap(user),
                borderRadius: AppRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: FocusTheme.outlineBorder(
                            isFocused: focused,
                            color: Theme.of(context).colorScheme.primary,
                            width: 3,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 36,
                          backgroundColor: AppColorScheme.onSurface.withValues(alpha: 0.1),
                          backgroundImage: user.imageTag != null
                              ? NetworkImage(
                                  _userImageUrl(user),
                                  headers: serverImageHeaders,
                                )
                              : null,
                          child: user.imageTag == null
                              ? Icon(
                                  Icons.person,
                                  size: 32,
                                  color: AppColorScheme.onSurface.withValues(
                                    alpha: 0.6,
                                  ),
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        user.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: focused
                              ? Theme.of(context).colorScheme.primary
                              : null,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    for (final node in _userFocusNodes) {
      node.dispose();
    }
    super.dispose();
  }
}

class _MergedUser {
  final String id;
  final String name;
  final String? imageTag;
  final bool hasToken;
  final bool hasPassword;
  final bool isAdministrator;

  const _MergedUser({
    required this.id,
    required this.name,
    this.imageTag,
    required this.hasToken,
    required this.hasPassword,
    this.isAdministrator = false,
  });
}
