part of '../settings_side_panel.dart';

class _ExternalListsScreen extends StatefulWidget {
  const _ExternalListsScreen();

  @override
  State<_ExternalListsScreen> createState() => _ExternalListsScreenState();
}

class _ExternalListsScreenState extends State<_ExternalListsScreen> {
  final _externalListsScope = NamedFocusScopeNode(
    debugLabel: 'ExternalListsScope',
    traversalEdgeBehavior: TraversalEdgeBehavior.stop,
  );
  final _homeSectionsFocusNode = NamedFocusNode(
    debugLabel: 'home_sections_shortcut_button',
  );
  final _refreshFocusNode = NamedFocusNode(
    debugLabel: 'refresh_lists_button',
  );

  bool _radarrInstalled = false;
  bool _sonarrInstalled = false;
  bool _checkingServices = true;

  @override
  void initState() {
    super.initState();
    _checkServices();
  }

  Future<void> _checkServices() async {
    try {
      final repo = GetIt.instance<SeerrRepository>();
      final radarr = await repo.getRadarrSettings();
      final sonarr = await repo.getSonarrSettings();
      if (mounted) {
        setState(() {
          _radarrInstalled = radarr.isNotEmpty;
          _sonarrInstalled = sonarr.isNotEmpty;
          _checkingServices = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _checkingServices = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _externalListsScope.dispose();
    _homeSectionsFocusNode.dispose();
    _refreshFocusNode.dispose();
    super.dispose();
  }

  String _mediaTypeBadgeBehaviorLabel(
    AppLocalizations l10n,
    MediaTypeBadgeBehavior behavior,
  ) => switch (behavior) {
    MediaTypeBadgeBehavior.always => l10n.always,
    MediaTypeBadgeBehavior.mixedRowsOnly => l10n.mixedRowsOnly,
    MediaTypeBadgeBehavior.never => l10n.never,
  };

  Future<void> _refreshAllEnabledLists() async {
    final prefs = GetIt.instance<UserPreferences>();
    
    bool dialogDismissed = false;
    unawaited(
      showFocusRestoringDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) {
          return withCleanSettingsTypography(
            ctx,
            PopScope(
              canPop: false,
              child: AlertDialog(
                title: Text(AppLocalizations.of(context).extListsRefreshingTitle),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 8),
                    const SizedBox(
                      width: 50,
                      height: 50,
                      child: CircularProgressIndicator(),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      AppLocalizations.of(context).extListsRefreshingBody,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: AppTypography.fontSizeXs,
                        color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ).then((_) {
        dialogDismissed = true;
      }),
    );

    try {
      final futures = <Future<void>>[];
      // Rows whose refresh was refused. One is enough to not say "refreshed"
      // (Fable review 2026-11-29, F-L6: with the server away every row
      // failed, was only logged, and the screen said it had worked).
      var failed = 0;

      // Custom Enabled Rows
      final customService = GetIt.instance<CustomExternalListsService>();
      final configs = prefs.homeSectionsConfig;
      for (final config in configs) {
        if (config.pluginSource == HomeSectionPluginSource.custom && config.enabled) {
          futures.add(() async {
            try {
              final items = await customService.fetchCustomRow(config, forceRefresh: true);
              if (items.isNotEmpty) {
                await customService.saveCustomRowToCache(config, items);
              }
            } catch (e) {
              failed++;
              debugPrint('[RefreshAll] Failed to refresh custom row ${config.pluginSection}: $e');
            }
          }());
        }
      }

      if (futures.isNotEmpty) {
        await Future.wait(futures);
      }

      if (failed == 0) {
        await prefs.set(
          UserPreferences.lastExternalRowsRefreshTime,
          DateTime.now().millisecondsSinceEpoch,
        );
      }

      if (GetIt.instance.isRegistered<HomeViewModel>()) {
        GetIt.instance<HomeViewModel>().load(preserveExisting: true);
      }

      if (mounted && !dialogDismissed) {
        Navigator.of(context, rootNavigator: true).pop();
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              failed == 0
                  ? AppLocalizations.of(context).extListsRefreshedAll
                  : AppLocalizations.of(context).extListsRefreshFailed,
            ),
          ),
        );
      }
    } catch (e) {
      // The failure's own text is for the log, never the screen (CO-2).
      logViewerFailure('External lists: refresh all failed', e);
      if (mounted && !dialogDismissed) {
        Navigator.of(context, rootNavigator: true).pop();
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context).extListsRefreshFailed,
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return withCleanSettingsTypography(
      context,
      Builder(
        builder: (context) {
          final l10n = AppLocalizations.of(context);
          final syncService = GetIt.instance<PluginSyncService>();
          final tmdbAvailable = syncService.tmdbAvailable;
          final showUpcomingCalendars = !_checkingServices && (_radarrInstalled || _sonarrInstalled);

          return RequestInitialFocus(
            targetNode: PlatformDetection.isTV ? _homeSectionsFocusNode : null,
            child: Scaffold(
              appBar: buildSettingsAppBar(
                context,
                Text(l10n.externalLists),
              ),
              body: FocusScope(
                node: _externalListsScope,
                autofocus: true,
                child: ListView(
                  children: _collapsible('external-lists', [
                    _SectionHeader(AppLocalizations.of(context).extListsMaintenance),
                    adaptiveListSection(
                      children: [
                        _TvSettingsListTile(
                          focusNode: _homeSectionsFocusNode,
                          leading: const Icon(Icons.list),
                          title: Text(l10n.homeSections),
                          subtitle: Text(l10n.reorderToggleHomeRows),
                          onTap: () => context.pushSettingsScreen(
                            const HomeSectionsScreen(showGeneralOptions: false),
                          ),
                        ),
                        _TvSettingsListTile(
                          focusNode: _refreshFocusNode,
                          leading: const Icon(Icons.refresh),
                          title: Text(AppLocalizations.of(context).extListsRefreshAll),
                          subtitle: Text(AppLocalizations.of(context).extListsRefreshAllSubtitle),
                          onTap: _refreshAllEnabledLists,
                        ),
                      ],
                    ),
                    _SectionHeader(AppLocalizations.of(context).extListsDisplay),
                    adaptiveListSection(
                      children: [
                        EnumPreferenceTile<MediaTypeBadgeBehavior>(
                          preference: UserPreferences.mediaTypeBadgeBehavior,
                          title: AppLocalizations.of(context).extListsTypeBadges,
                          description:
                              AppLocalizations.of(context).extListsTypeBadgesSubtitle,
                          icon: Icons.info_outline,
                          labelOf: (behavior) =>
                              _mediaTypeBadgeBehaviorLabel(l10n, behavior),
                          onChanged: () {
                            if (!mounted) return;
                            setState(() {});
                          },
                        ),
                      ],
                    ),
                    _SectionHeader(AppLocalizations.of(context).extListsConfigurations),
                    adaptiveListSection(
                      children: [
                        _TvSettingsListTile(
                          leading: const Icon(Icons.movie_outlined),
                          title: Text(AppLocalizations.of(context).extListsImdb),
                          subtitle: Text(AppLocalizations.of(context).extListsImdbSubtitle),
                          onTap: () => context.pushSettingsScreen(const _ImdbListsScreen()),
                        ),
                        _TvSettingsListTile(
                          leading: const Icon(Icons.trending_up),
                          title: Text(AppLocalizations.of(context).extListsTmdb),
                          subtitle: Text(
                            tmdbAvailable
                                ? AppLocalizations.of(context).extListsTmdbSubtitle
                                : AppLocalizations.of(context).extListsTmdbNeedsKey,
                          ),
                          onTap: tmdbAvailable
                              ? () => context.pushSettingsScreen(const _TmdbListsScreen())
                              : null,
                        ),
                        if (showUpcomingCalendars)
                          _TvSettingsListTile(
                            leading: const Icon(Icons.calendar_month),
                            title: Text(AppLocalizations.of(context).extListsUpcoming),
                            subtitle: Text(AppLocalizations.of(context).extListsUpcomingSubtitle),
                            onTap: () => context.pushSettingsScreen(const _UpcomingCalendarsScreen()),
                          ),
                        if (syncService.seerrAvailable)
                          _TvSettingsListTile(
                            // Rule 13 (plain-words pass 2026-09-25): no service
                            // name and no service logo. The icon is the one the
                            // navigation bar already uses for Discover.
                            leading: const Icon(Icons.video_library_outlined),
                            title: Text(AppLocalizations.of(context).extListsDiscover),
                            subtitle: Text(AppLocalizations.of(context).extListsDiscoverSubtitle),
                            onTap: () =>
                                context.pushSettingsScreen(const _SeerrListsScreen()),
                          ),
                        _TvSettingsListTile(
                          leading: const Icon(Icons.tune_outlined),
                          title: Text(AppLocalizations.of(context).extListsWizard),
                          subtitle: Text(
                              AppLocalizations.of(context).extListsWizardSubtitle),
                          onTap: () => context
                              .pushSettingsScreen(const _CustomListsScreen()),
                        ),
                      ],
                    ),
                  ]),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ImdbListsScreen extends StatefulWidget {
  const _ImdbListsScreen();

  @override
  State<_ImdbListsScreen> createState() => _ImdbListsScreenState();
}

class _ImdbListsScreenState extends State<_ImdbListsScreen> {
  bool _isFetching = false;
  final _scope = NamedFocusScopeNode(debugLabel: 'ImdbListsScope');
  final _firstFocusNode = NamedFocusNode(debugLabel: 'imdb_top_250_movies');

  @override
  void dispose() {
    _scope.dispose();
    _firstFocusNode.dispose();
    super.dispose();
  }

  Future<bool> _fetchAndCacheList(HomeSectionType type, String title) async {
    if (_isFetching) return false;
    _isFetching = true;

    var dialogDismissed = false;

    unawaited(
      showFocusRestoringDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) {
          return withCleanSettingsTypography(
            ctx,
            PopScope(
              canPop: false,
              child: AlertDialog(
                title: Text(AppLocalizations.of(context).extListsFetching(title)),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 8),
                    const SizedBox(
                      width: 50,
                      height: 50,
                      child: CircularProgressIndicator(),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      AppLocalizations.of(context).extListsGettingList,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: AppTypography.fontSizeXs,
                        color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ).then((_) {
        dialogDismissed = true;
      }),
    );

    try {
      final customService = GetIt.instance<CustomExternalListsService>();
      final config = HomeSectionConfig.pluginDynamic(
        serverId: 'seerr', // placeholder
        pluginSection: type.serializedName,
        pluginDisplayText: title,
        pluginSource: HomeSectionPluginSource.custom,
        pluginAdditionalData: jsonEncode({
          'source': 'imdb',
          'type': type.serializedName,
        }),
      );

      final items = await customService
          .fetchCustomRow(config, forceRefresh: true)
          .timeout(const Duration(seconds: 15));
      if (items.isEmpty) {
        throw Exception('Server returned no items.');
      }
      return true;
    } catch (e) {
      // The failure's own text is for the log, never the screen (CO-2).
      logViewerFailure('External lists: fetching $title failed', e);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).extListsFetchFailed(title)),
          ),
        );
      }
      return false;
    } finally {
      _isFetching = false;
      if (mounted && !dialogDismissed) {
        Navigator.of(context, rootNavigator: true).pop();
      }
    }
  }

  void _syncSingleImdbSectionState(HomeSectionType type, bool enabled) {
    final prefs = GetIt.instance<UserPreferences>();
    final configs = List<HomeSectionConfig>.from(prefs.homeSectionsConfig);

    final idx = configs.indexWhere((c) => c.type == type);
    var changed = false;
    if (idx >= 0) {
      if (configs[idx].enabled != enabled) {
        configs[idx] = configs[idx].copyWith(enabled: enabled);
        changed = true;
      }
    } else {
      configs.add(HomeSectionConfig(
        type: type,
        enabled: enabled,
        order: configs.length,
      ));
      changed = true;
    }

    if (changed) {
      prefs.setHomeSectionsConfig(configs);
    }
    _pushPersonalizationSync();
  }

  void _pushPersonalizationSync() {
    final syncService = GetIt.instance<PluginSyncService>();
    final client = GetIt.instance.isRegistered<MediaServerClient>()
        ? GetIt.instance<MediaServerClient>()
        : null;
    if (client != null) {
      syncService.pushSettings(client);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefs = GetIt.instance<UserPreferences>();

    return withCleanSettingsTypography(
      context,
      RequestInitialFocus(
        targetNode: PlatformDetection.isTV ? _firstFocusNode : null,
        child: Scaffold(
          appBar: buildSettingsAppBar(
            context,
            Text(AppLocalizations.of(context).extListsImdb),
          ),
          body: FocusScope(
            node: _scope,
            autofocus: true,
            child: ListView(
              children: [
                adaptiveListSection(
                  children: [
                    SwitchPreferenceTile(
                      focusNode: _firstFocusNode,
                      preference: UserPreferences.imdbTop250MoviesEnabled,
                      title: l10n.imdbTop250Movies,
                      icon: Icons.movie_outlined,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.imdbTop250Movies,
                            l10n.imdbTop250Movies,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.imdbTop250MoviesEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleImdbSectionState(
                          HomeSectionType.imdbTop250Movies,
                          isEnabled,
                        );
                      },
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.imdbTop250TvShowsEnabled,
                      title: l10n.imdbTop250TvShows,
                      icon: Icons.live_tv,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.imdbTop250TvShows,
                            l10n.imdbTop250TvShows,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.imdbTop250TvShowsEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleImdbSectionState(
                          HomeSectionType.imdbTop250TvShows,
                          isEnabled,
                        );
                      },
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.imdbMostPopularMoviesEnabled,
                      title: l10n.imdbMostPopularMovies,
                      icon: Icons.trending_up,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.imdbMostPopularMovies,
                            l10n.imdbMostPopularMovies,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.imdbMostPopularMoviesEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleImdbSectionState(
                          HomeSectionType.imdbMostPopularMovies,
                          isEnabled,
                        );
                      },
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.imdbMostPopularTvShowsEnabled,
                      title: l10n.imdbMostPopularTvShows,
                      icon: Icons.live_tv,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.imdbMostPopularTvShows,
                            l10n.imdbMostPopularTvShows,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.imdbMostPopularTvShowsEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleImdbSectionState(
                          HomeSectionType.imdbMostPopularTvShows,
                          isEnabled,
                        );
                      },
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.imdbLowestRatedMoviesEnabled,
                      title: l10n.imdbLowestRatedMovies,
                      icon: Icons.trending_down,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.imdbLowestRatedMovies,
                            l10n.imdbLowestRatedMovies,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.imdbLowestRatedMoviesEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleImdbSectionState(
                          HomeSectionType.imdbLowestRatedMovies,
                          isEnabled,
                        );
                      },
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.imdbTopEnglishMoviesEnabled,
                      title: l10n.imdbTopEnglishMovies,
                      icon: Icons.language,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.imdbTopEnglishMovies,
                            l10n.imdbTopEnglishMovies,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.imdbTopEnglishMoviesEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleImdbSectionState(
                          HomeSectionType.imdbTopEnglishMovies,
                          isEnabled,
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TmdbListsScreen extends StatefulWidget {
  const _TmdbListsScreen();

  @override
  State<_TmdbListsScreen> createState() => _TmdbListsScreenState();
}

class _TmdbListsScreenState extends State<_TmdbListsScreen> {
  bool _isFetching = false;
  final _scope = NamedFocusScopeNode(debugLabel: 'TmdbListsScope');
  final _firstFocusNode = NamedFocusNode(debugLabel: 'tmdb_popular_movies');

  @override
  void dispose() {
    _scope.dispose();
    _firstFocusNode.dispose();
    super.dispose();
  }

  Future<bool> _fetchAndCacheList(HomeSectionType type, String title) async {
    return true;
  }

  void _syncSingleTmdbSectionState(HomeSectionType type, bool enabled) {
    final prefs = GetIt.instance<UserPreferences>();
    final configs = List<HomeSectionConfig>.from(prefs.homeSectionsConfig);

    final idx = configs.indexWhere((c) => c.type == type);
    var changed = false;
    if (idx >= 0) {
      if (configs[idx].enabled != enabled) {
        configs[idx] = configs[idx].copyWith(enabled: enabled);
        changed = true;
      }
    } else {
      configs.add(HomeSectionConfig(
        type: type,
        enabled: enabled,
        order: configs.length,
      ));
      changed = true;
    }

    if (changed) {
      prefs.setHomeSectionsConfig(configs);
    }
    _pushPersonalizationSync();
  }

  @override
  Widget build(BuildContext context) {
    final prefs = GetIt.instance<UserPreferences>();

    return withCleanSettingsTypography(
      context,
      RequestInitialFocus(
        targetNode: PlatformDetection.isTV ? _firstFocusNode : null,
        child: Scaffold(
          appBar: buildSettingsAppBar(
            context,
            Text(AppLocalizations.of(context).extListsTmdb),
          ),
          body: FocusScope(
            node: _scope,
            autofocus: true,
            child: ListView(
              children: [
                adaptiveListSection(
                  children: [
                    SwitchPreferenceTile(
                      focusNode: _firstFocusNode,
                      preference: UserPreferences.tmdbPopularMoviesEnabled,
                      title: AppLocalizations.of(context).extListsPopularMovies,
                      icon: Icons.movie_outlined,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.tmdbPopularMovies,
                            AppLocalizations.of(context).extListsPopularMovies,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.tmdbPopularMoviesEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleTmdbSectionState(
                          HomeSectionType.tmdbPopularMovies,
                          isEnabled,
                        );
                      },
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.tmdbTopRatedMoviesEnabled,
                      title: AppLocalizations.of(context).extListsTopRatedMovies,
                      icon: Icons.star_border,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.tmdbTopRatedMovies,
                            AppLocalizations.of(context).extListsTopRatedMovies,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.tmdbTopRatedMoviesEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleTmdbSectionState(
                          HomeSectionType.tmdbTopRatedMovies,
                          isEnabled,
                        );
                      },
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.tmdbNowPlayingMoviesEnabled,
                      title: AppLocalizations.of(context).extListsNowPlayingMovies,
                      icon: Icons.play_arrow_outlined,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.tmdbNowPlayingMovies,
                            AppLocalizations.of(context).extListsNowPlayingMovies,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.tmdbNowPlayingMoviesEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleTmdbSectionState(
                          HomeSectionType.tmdbNowPlayingMovies,
                          isEnabled,
                        );
                      },
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.tmdbUpcomingMoviesEnabled,
                      title: AppLocalizations.of(context).extListsUpcomingMovies,
                      icon: Icons.upcoming,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.tmdbUpcomingMovies,
                            AppLocalizations.of(context).extListsUpcomingMovies,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.tmdbUpcomingMoviesEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleTmdbSectionState(
                          HomeSectionType.tmdbUpcomingMovies,
                          isEnabled,
                        );
                      },
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.tmdbPopularTvEnabled,
                      title: AppLocalizations.of(context).extListsPopularTv,
                      icon: Icons.live_tv,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.tmdbPopularTv,
                            AppLocalizations.of(context).extListsPopularTv,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.tmdbPopularTvEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleTmdbSectionState(
                          HomeSectionType.tmdbPopularTv,
                          isEnabled,
                        );
                      },
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.tmdbTopRatedTvEnabled,
                      title: AppLocalizations.of(context).extListsTopRatedTv,
                      icon: Icons.live_tv,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.tmdbTopRatedTv,
                            AppLocalizations.of(context).extListsTopRatedTv,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.tmdbTopRatedTvEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleTmdbSectionState(
                          HomeSectionType.tmdbTopRatedTv,
                          isEnabled,
                        );
                      },
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.tmdbAiringTodayTvEnabled,
                      title: AppLocalizations.of(context).extListsAiringTodayTv,
                      icon: Icons.calendar_today,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.tmdbAiringTodayTv,
                            AppLocalizations.of(context).extListsAiringTodayTv,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.tmdbAiringTodayTvEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleTmdbSectionState(
                          HomeSectionType.tmdbAiringTodayTv,
                          isEnabled,
                        );
                      },
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.tmdbOnTheAirTvEnabled,
                      title: AppLocalizations.of(context).extListsOnTheAirTv,
                      icon: Icons.live_tv,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.tmdbOnTheAirTv,
                            AppLocalizations.of(context).extListsOnTheAirTv,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.tmdbOnTheAirTvEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleTmdbSectionState(
                          HomeSectionType.tmdbOnTheAirTv,
                          isEnabled,
                        );
                      },
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.tmdbTrendingMovieDailyEnabled,
                      title: AppLocalizations.of(context).extListsTrendingMoviesDaily,
                      icon: Icons.trending_up,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.tmdbTrendingMovieDaily,
                            AppLocalizations.of(context).extListsTrendingMoviesDaily,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.tmdbTrendingMovieDailyEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleTmdbSectionState(
                          HomeSectionType.tmdbTrendingMovieDaily,
                          isEnabled,
                        );
                      },
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.tmdbTrendingMovieWeeklyEnabled,
                      title: AppLocalizations.of(context).extListsTrendingMoviesWeekly,
                      icon: Icons.trending_up,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.tmdbTrendingMovieWeekly,
                            AppLocalizations.of(context).extListsTrendingMoviesWeekly,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.tmdbTrendingMovieWeeklyEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleTmdbSectionState(
                          HomeSectionType.tmdbTrendingMovieWeekly,
                          isEnabled,
                        );
                      },
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.tmdbTrendingTvDailyEnabled,
                      title: AppLocalizations.of(context).extListsTrendingTvDaily,
                      icon: Icons.trending_up,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.tmdbTrendingTvDaily,
                            AppLocalizations.of(context).extListsTrendingTvDaily,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.tmdbTrendingTvDailyEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleTmdbSectionState(
                          HomeSectionType.tmdbTrendingTvDaily,
                          isEnabled,
                        );
                      },
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.tmdbTrendingTvWeeklyEnabled,
                      title: AppLocalizations.of(context).extListsTrendingTvWeekly,
                      icon: Icons.trending_up,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.tmdbTrendingTvWeekly,
                            AppLocalizations.of(context).extListsTrendingTvWeekly,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.tmdbTrendingTvWeeklyEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleTmdbSectionState(
                          HomeSectionType.tmdbTrendingTvWeekly,
                          isEnabled,
                        );
                      },
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.tmdbTrendingAllWeeklyEnabled,
                      title: AppLocalizations.of(context).extListsTrendingAllWeekly,
                      icon: Icons.trending_up,
                      enabled: !_isFetching,
                      onChangedValue: (isEnabled) async {
                        if (_isFetching) return;
                        if (isEnabled) {
                          final success = await _fetchAndCacheList(
                            HomeSectionType.tmdbTrendingAllWeekly,
                            AppLocalizations.of(context).extListsTrendingAllWeekly,
                          );
                          if (!success) {
                            await prefs.set(UserPreferences.tmdbTrendingAllWeeklyEnabled, false);
                            if (mounted) setState(() {});
                            return;
                          }
                        }
                        _syncSingleTmdbSectionState(
                          HomeSectionType.tmdbTrendingAllWeekly,
                          isEnabled,
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _UpcomingCalendarsScreen extends StatefulWidget {
  const _UpcomingCalendarsScreen();

  @override
  State<_UpcomingCalendarsScreen> createState() => _UpcomingCalendarsScreenState();
}

class _UpcomingCalendarsScreenState extends State<_UpcomingCalendarsScreen> {
  final _scope = NamedFocusScopeNode(debugLabel: 'UpcomingCalendarsScope');
  final _firstNode = NamedFocusNode(debugLabel: 'radarr_calendar_enable');

  @override
  void dispose() {
    _scope.dispose();
    _firstNode.dispose();
    super.dispose();
  }

  void _syncCalendarSectionState(HomeSectionType type, bool enabled) {
    final prefs = GetIt.instance<UserPreferences>();
    final configs = List<HomeSectionConfig>.from(prefs.homeSectionsConfig);

    final idx = configs.indexWhere((c) => c.type == type);
    var changed = false;
    if (idx >= 0) {
      if (configs[idx].enabled != enabled) {
        configs[idx] = configs[idx].copyWith(enabled: enabled);
        changed = true;
      }
    } else {
      configs.add(HomeSectionConfig(
        type: type,
        enabled: enabled,
        order: configs.length,
      ));
      changed = true;
    }

    if (changed) {
      prefs.setHomeSectionsConfig(configs);
    }
    _pushPersonalizationSync();
  }

  @override
  Widget build(BuildContext context) {
    final prefs = GetIt.instance<UserPreferences>();

    final radarrEnabled = prefs.get(UserPreferences.enableRadarrCalendar);
    final sonarrEnabled = prefs.get(UserPreferences.enableSonarrCalendar);
    final calendarsCanMerge = radarrEnabled && sonarrEnabled;

    if (!calendarsCanMerge && prefs.get(UserPreferences.mergeRadarrSonarrCalendars)) {
      prefs.set(UserPreferences.mergeRadarrSonarrCalendars, false);
    }

    return withCleanSettingsTypography(
      context,
      RequestInitialFocus(
        targetNode: PlatformDetection.isTV ? _firstNode : null,
        child: Scaffold(
          appBar: buildSettingsAppBar(
            context,
            Text(AppLocalizations.of(context).extListsUpcoming),
          ),
          body: FocusScope(
            node: _scope,
            autofocus: true,
            child: ListView(
              children: [
                adaptiveListSection(
                  children: [
                    SwitchPreferenceTile(
                      key: const ValueKey('mergeRadarrSonarrCalendars'),
                      preference: UserPreferences.mergeRadarrSonarrCalendars,
                      title: AppLocalizations.of(context).extListsMergeCalendars,
                      icon: Icons.merge_type,
                      enabled: calendarsCanMerge,
                      onChanged: () => setState(() {}),
                    ),
                  ],
                ),
                const _SectionHeader('Radarr'),
                adaptiveListSection(
                  children: [
                    SwitchPreferenceTile(
                      key: const ValueKey('enableRadarrCalendar'),
                      focusNode: _firstNode,
                      preference: UserPreferences.enableRadarrCalendar,
                      title: AppLocalizations.of(context).extListsEnableRadarr,
                      icon: Icons.movie_outlined,
                      onChangedValue: (isEnabled) {
                        _syncCalendarSectionState(
                          HomeSectionType.radarrCalendar,
                          isEnabled,
                        );
                        setState(() {});
                      },
                    ),
                    if (radarrEnabled) ...[
                      SwitchPreferenceTile(
                        key: const ValueKey('radarrCalendarShowCinema'),
                        preference: UserPreferences.radarrCalendarShowCinema,
                        title: AppLocalizations.of(context).extListsCinemaReleases,
                        icon: Icons.theater_comedy,
                        onChanged: () => setState(() {}),
                      ),
                      SwitchPreferenceTile(
                        key: const ValueKey('radarrCalendarShowDigital'),
                        preference: UserPreferences.radarrCalendarShowDigital,
                        title: AppLocalizations.of(context).extListsDigitalReleases,
                        icon: Icons.tv,
                        onChanged: () => setState(() {}),
                      ),
                      SwitchPreferenceTile(
                        key: const ValueKey('radarrCalendarShowPhysical'),
                        preference: UserPreferences.radarrCalendarShowPhysical,
                        title: AppLocalizations.of(context).extListsPhysicalReleases,
                        icon: Icons.album,
                        onChanged: () => setState(() {}),
                      ),
                      SwitchPreferenceTile(
                        key: const ValueKey('radarrCalendarShowDate'),
                        preference: UserPreferences.radarrCalendarShowDate,
                        title: AppLocalizations.of(context).extListsShowReleaseDate,
                        icon: Icons.calendar_month,
                        onChanged: () => setState(() {}),
                      ),
                    ],
                  ],
                ),
                const _SectionHeader('Sonarr'),
                adaptiveListSection(
                  children: [
                    SwitchPreferenceTile(
                      key: const ValueKey('enableSonarrCalendar'),
                      preference: UserPreferences.enableSonarrCalendar,
                      title: AppLocalizations.of(context).extListsEnableSonarr,
                      icon: Icons.live_tv,
                      onChangedValue: (isEnabled) {
                        _syncCalendarSectionState(
                          HomeSectionType.sonarrCalendar,
                          isEnabled,
                        );
                        setState(() {});
                      },
                    ),
                    if (sonarrEnabled) ...[
                      SwitchPreferenceTile(
                        key: const ValueKey('sonarrCalendarShowEpisodeInfo'),
                        preference: UserPreferences.sonarrCalendarShowEpisodeInfo,
                        title: AppLocalizations.of(context).extListsEpisodeInfo,
                        icon: Icons.info_outline,
                        onChanged: () => setState(() {}),
                      ),
                      SwitchPreferenceTile(
                        key: const ValueKey('sonarrCalendarShowDate'),
                        preference: UserPreferences.sonarrCalendarShowDate,
                        title: AppLocalizations.of(context).extListsShowReleaseDate,
                        icon: Icons.calendar_month,
                        onChanged: () => setState(() {}),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SeerrListsScreen extends StatefulWidget {
  const _SeerrListsScreen();

  @override
  State<_SeerrListsScreen> createState() => _SeerrListsScreenState();
}

class _SeerrListsScreenState extends State<_SeerrListsScreen> {
  late List<SeerrRowConfig> _rows;
  final _syncService = GetIt.instance<PluginSyncService>();
  final _seerrPrefs = GetIt.instance<SeerrPreferences>();
  final _scope = NamedFocusScopeNode(debugLabel: 'SeerrListsScope');
  final _firstFocusNode = NamedFocusNode(debugLabel: 'seerr_display_rows');

  @override
  void initState() {
    super.initState();
    _rows = List.of(_seerrPrefs.homeRowsConfig);
  }

  @override
  void dispose() {
    _scope.dispose();
    _firstFocusNode.dispose();
    super.dispose();
  }

  void _pushPersonalizationSync() {
    final client = GetIt.instance.isRegistered<MediaServerClient>()
        ? GetIt.instance<MediaServerClient>()
        : null;
    if (client != null) {
      _syncService.pushSettings(client);
    }
  }

  void _saveRows() {
    _seerrPrefs.setHomeRowsConfig(_rows);

    final prefs = GetIt.instance<UserPreferences>();
    final configs = List<HomeSectionConfig>.from(prefs.homeSectionsConfig);
    var changed = false;
    for (final row in _rows) {
      final type = row.type.homeSectionType;
      final idx = configs.indexWhere((c) => c.type == type);
      if (idx >= 0) {
        if (configs[idx].enabled != row.enabled) {
          configs[idx] = configs[idx].copyWith(enabled: row.enabled);
          changed = true;
        }
      } else {
        configs.add(HomeSectionConfig(
          type: type,
          enabled: row.enabled,
          order: configs.length,
        ));
        changed = true;
      }
    }
    if (changed) {
      prefs.setHomeSectionsConfig(configs);
    }

    _pushPersonalizationSync();
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return withCleanSettingsTypography(
      context,
      RequestInitialFocus(
        targetNode: PlatformDetection.isTV ? _firstFocusNode : null,
        child: Scaffold(
          appBar: buildSettingsAppBar(
            context,
            Text(AppLocalizations.of(context).extListsDiscover),
          ),
          body: FocusScope(
            node: _scope,
            autofocus: true,
            child: ListView(
              children: [
                _SectionHeader(AppLocalizations.of(context).extListsDiscoverRows),
                adaptiveListSection(
                  children: _rows.asMap().entries.map((entry) {
                    final rowIndex = entry.key;
                    final row = entry.value;
                    return _SeerrRowSwitchTile(
                      focusNode: rowIndex == 0 ? _firstFocusNode : null,
                      title: localizeSeerrRowTitle(row.type, l10n),
                      value: row.enabled,
                      onChanged: (enabled) {
                        setState(() {
                          _rows[rowIndex] = row.copyWith(enabled: enabled);
                        });
                        _saveRows();
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SeerrRowSwitchTile extends StatelessWidget {
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;
  final FocusNode? focusNode;

  const _SeerrRowSwitchTile({
    required this.title,
    required this.value,
    required this.onChanged,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return TvFocusHighlight(
      enabled: true,
      builder: (context, focused) {
        final iconColor = focused && settingsTileInvertsOnFocus
            ? AppColors.black.withValues(alpha: 0.54)
            : (Theme.of(context).iconTheme.color ?? AppColorScheme.onSurface);
        final secondary = buildSettingsLeadingIconShell(
          context,
          icon: const Icon(Icons.list_alt),
          focused: focused,
          iconColor: iconColor,
        );

        return SwitchListTile.adaptive(
          focusNode: focusNode,
          secondary: secondary,
          title: Text(
            title,
            style: const TextStyle(
              fontSize: AppTypography.fontSizeSm,
              fontWeight: FontWeight.w600,
            ),
          ),
          value: value,
          onChanged: onChanged,
        );
      },
    );
  }
}

class _CustomListsScreen extends StatefulWidget {
  const _CustomListsScreen();

  @override
  State<_CustomListsScreen> createState() => _CustomListsScreenState();
}

class _CustomListsScreenState extends State<_CustomListsScreen> {
  final _scope = NamedFocusScopeNode(debugLabel: 'CustomListsScope');
  final _addFocusNode = NamedFocusNode(debugLabel: 'custom_add_button');
  final _syncService = GetIt.instance<PluginSyncService>();

  void _pushPersonalizationSync() {
    final client = GetIt.instance.isRegistered<MediaServerClient>()
        ? GetIt.instance<MediaServerClient>()
        : null;
    if (client != null) {
      _syncService.pushSettings(client);
    }
  }

  List<HomeSectionConfig> _getCustomConfigs() {
    final prefs = GetIt.instance<UserPreferences>();
    return prefs.homeSectionsConfig
        .where((c) => c.isPluginDynamic && c.pluginSource == HomeSectionPluginSource.custom)
        .toList();
  }

  void _toggleConfig(HomeSectionConfig config, bool enabled) async {
    final prefs = GetIt.instance<UserPreferences>();
    final configs = List<HomeSectionConfig>.from(prefs.homeSectionsConfig);
    final idx = configs.indexWhere((c) => c.stableId == config.stableId);
    if (idx >= 0) {
      configs[idx] = configs[idx].copyWith(enabled: enabled);
      await prefs.setHomeSectionsConfig(configs);
      _pushPersonalizationSync();
      if (!mounted) return;
      setState(() {});
    }
  }

  void _deleteConfig(HomeSectionConfig config) async {
    final confirmed = await showFocusRestoringDialog<bool>(
      context: context,
      builder: (ctx) => withCleanSettingsTypography(
        ctx,
        AlertDialog(
          title: Text(AppLocalizations.of(context).extListsDeleteRow),
          content: Text(AppLocalizations.of(context)
              .extListsDeleteConfirm(config.pluginDisplayText ?? '')),
          actions: [
            AppGlassButton(
              onPressed: () => Navigator.pop(ctx, false),
              label: AppLocalizations.of(context).cancel,
            ),
            AppGlassButton(
              onPressed: () => Navigator.pop(ctx, true),
              tone: AppGlassTone.destructive,
              label: AppLocalizations.of(context).delete,
            ),
          ],
        ),
      ),
    );

    if (confirmed == true) {
      final prefs = GetIt.instance<UserPreferences>();
      final configs = List<HomeSectionConfig>.from(prefs.homeSectionsConfig);
      configs.removeWhere((c) => c.stableId == config.stableId);
      await prefs.setHomeSectionsConfig(configs);
      _pushPersonalizationSync();
      if (!mounted) return;
      setState(() {});
    }
  }

  void _showAddEditDialog(HomeSectionConfig? existing) async {
    final saved = await showFocusRestoringDialog<bool>(
      context: context,
      builder: (ctx) => _AddEditCustomRowDialog(existing: existing),
    );
    if (saved == true && mounted) {
      setState(() {});
    }
  }

  String _getSourceLabel(String source) {
    switch (source) {
      case 'imdb':
        return 'IMDb';
      case 'tmdb':
        return 'TMDB';
      case 'letterboxd':
        return 'Letterboxd';
      case 'mdblist':
        return 'MDBList';
      default:
        return source.toUpperCase();
    }
  }

  String _getTypeLabel(String type, String source) {
    switch (type) {
      case 'user_list':
        if (source == 'tmdb') {
          return AppLocalizations.of(context).extListsTypeList;
        }
        if (source == 'mdblist') {
          return AppLocalizations.of(context).extListsTypeFromUserId;
        }
        return AppLocalizations.of(context).extListsTypeFromUrl;
      case 'list_url':
        if (source == 'mdblist') {
          return AppLocalizations.of(context).extListsTypeFromUrl;
        }
        return AppLocalizations.of(context).extListsTypeFromUrl;
      case 'user_diary':
        return AppLocalizations.of(context).extListsTypeDiary;
      case 'watchlist':
        return AppLocalizations.of(context).watchlist;
      case 'films':
        return AppLocalizations.of(context).extListsTypeCompleteFilms;
      case 'awards_events':
        return AppLocalizations.of(context).extListsTypeAwards;
      case 'movie_collection':
        if (source == 'tmdb') {
          return AppLocalizations.of(context).collection;
        }
        return AppLocalizations.of(context).extListsTypeMovieCollection;
      default:
        return type;
    }
  }

  @override
  void dispose() {
    _scope.dispose();
    _addFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final customConfigs = _getCustomConfigs();

    return withCleanSettingsTypography(
      context,
      RequestInitialFocus(
        targetNode: PlatformDetection.isTV ? _addFocusNode : null,
        child: Scaffold(
          appBar: buildSettingsAppBar(
            context,
            Text(AppLocalizations.of(context).extListsWizard),
          ),
          body: FocusScope(
            node: _scope,
            autofocus: true,
            child: ListView(
              children: [
                adaptiveListSection(
                  children: [
                    _TvSettingsListTile(
                      focusNode: _addFocusNode,
                      leading: const Icon(Icons.add),
                      title: Text(AppLocalizations.of(context).extListsAddNewRow),
                      subtitle: Text(AppLocalizations.of(context).extListsAddNewRowSubtitle),
                      onTap: () => _showAddEditDialog(null),
                    ),
                  ],
                ),
                if (customConfigs.isNotEmpty) ...[
                  _SectionHeader(AppLocalizations.of(context).extListsSavedRows),
                  adaptiveListSection(
                    children: customConfigs.map((config) {
                      Map<String, dynamic> rowConfig = {};
                      try {
                        rowConfig = jsonDecode(config.pluginAdditionalData ?? '{}') as Map<String, dynamic>;
                      } catch (_) {}
                      final source = rowConfig['source'] as String? ?? 'imdb';
                      final type = rowConfig['type'] as String? ?? 'user_list';

                      return TvFocusHighlight(
                        enabled: true,
                        builder: (ctx, focused) {
                          final iconColor = focused && settingsTileInvertsOnFocus
                              ? AppColors.black.withValues(alpha: 0.54)
                              : (Theme.of(ctx).iconTheme.color ??
                                  AppColorScheme.onSurface);
                          final leadingIcon = buildSettingsLeadingIconShell(
                            ctx,
                            icon: const Icon(Icons.tune_outlined),
                            focused: focused,
                            iconColor: iconColor,
                          );

                          return SwitchListTile.adaptive(
                            secondary: leadingIcon,
                            title: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    config.pluginDisplayText ?? AppLocalizations.of(context).extListsCustomRow,
                                    style: const TextStyle(
                                      fontSize: AppTypography.fontSizeSm,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    AppGlassButton.icon(
                                      icon: Icons.edit_outlined,
                                      label: AppLocalizations.of(context).edit,
                                      onPressed: () => _showAddEditDialog(config),
                                    ),
                                    AppGlassButton.icon(
                                      icon: Icons.delete_outline,
                                      label: AppLocalizations.of(context).delete,
                                      tone: AppGlassTone.destructive,
                                      onPressed: () => _deleteConfig(config),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            subtitle: Text(
                              AppLocalizations.of(context).extListsSourceAndType(
                                _getSourceLabel(source),
                                _getTypeLabel(type, source),
                              ),
                              style: TextStyle(
                                fontSize: AppTypography.fontSizeXs,
                                color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                              ),
                            ),
                            value: config.enabled,
                            onChanged: (enabled) => _toggleConfig(config, enabled),
                          );
                        },
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AddEditCustomRowDialog extends StatefulWidget {
  final HomeSectionConfig? existing;

  const _AddEditCustomRowDialog({this.existing});

  @override
  State<_AddEditCustomRowDialog> createState() => _AddEditCustomRowDialogState();
}

class _AddEditCustomRowDialogState extends State<_AddEditCustomRowDialog> {
  final _formKey = GlobalKey<FormState>();

  late String _source;
  late String _type;
  String _sortBy = 'none';
  String _sortOrder = 'desc';
  bool _showUserRatings = false;
  bool _isValidating = false;
  bool _allowPop = false;

  final _nameController = TextEditingController();
  final _letterboxdUsernameController = TextEditingController();
  final _tmdbIdController = TextEditingController();
  final _mdblistUsernameController = TextEditingController();
  final _mdblistListNameController = TextEditingController();

  final _nameFocusNode = NamedFocusNode(debugLabel: 'custom_row_name_field');
  final _letterboxdUsernameFocusNode = NamedFocusNode(debugLabel: 'letterboxd_user_field');
  final _tmdbIdFocusNode = NamedFocusNode(debugLabel: 'tmdb_id_field');
  final _mdblistUsernameFocusNode = NamedFocusNode(debugLabel: 'mdblist_user_field');
  final _mdblistListNameFocusNode = NamedFocusNode(debugLabel: 'mdblist_list_field');
  final _sortByFocusNode = NamedFocusNode(debugLabel: 'custom_row_sort_by_field');
  final _sortOrderFocusNode = NamedFocusNode(debugLabel: 'custom_row_sort_order_field');
  final _sourceFocusNode = NamedFocusNode(debugLabel: 'custom_row_source_field');
  final _typeFocusNode = NamedFocusNode(debugLabel: 'custom_row_type_field');
  final _showUserRatingsFocusNode = NamedFocusNode(debugLabel: 'custom_row_show_user_ratings');

  final _syncService = GetIt.instance<PluginSyncService>();

  @override
  void initState() {
    super.initState();
    CustomTVTextField.isKeyboardVisibleNotifier.value = false;
    if (widget.existing != null) {
      _nameController.text = widget.existing!.pluginDisplayText ?? '';
      Map<String, dynamic> rowConfig = {};
      try {
        rowConfig = jsonDecode(widget.existing!.pluginAdditionalData ?? '{}') as Map<String, dynamic>;
      } catch (_) {}
      _source = rowConfig['source'] as String? ?? 'tmdb';
      _type = rowConfig['type'] as String? ?? 'user_list';
      _sortBy = rowConfig['sort_by'] as String? ?? 'none';
      _sortOrder = rowConfig['sort_order'] as String? ?? 'desc';
      _showUserRatings = rowConfig['show_user_ratings'] as bool? ?? false;
      final params = rowConfig['params'] as Map<String, dynamic>? ?? {};

      if (_source == 'imdb') {
        _source = 'tmdb';
        _type = 'user_list';
      }

      if (_source == 'letterboxd') {
        _letterboxdUsernameController.text = params['user'] as String? ?? '';
      } else if (_source == 'tmdb') {
        _tmdbIdController.text = params['id'] as String? ?? '';
      } else if (_source == 'mdblist') {
        _mdblistUsernameController.text = params['username'] as String? ?? '';
        if (_type == 'list_url') {
          final user = params['username'] as String? ?? '';
          final list = params['listname'] as String? ?? '';
          if (user.isNotEmpty && list.isNotEmpty) {
            _mdblistListNameController.text = 'https://mdblist.com/lists/$user/$list';
          } else {
            _mdblistListNameController.text = '';
          }
        } else {
          _mdblistListNameController.text = params['listname'] as String? ?? '';
        }
      }
    } else {
      _source = 'tmdb';
      _type = 'user_list';
      _sortBy = 'none';
      _sortOrder = 'desc';
    }
  }

  @override
  void dispose() {
    CustomTVTextField.isKeyboardVisibleNotifier.value = false;
    _nameController.dispose();
    _letterboxdUsernameController.dispose();
    _tmdbIdController.dispose();
    _mdblistUsernameController.dispose();
    _mdblistListNameController.dispose();

    _nameFocusNode.dispose();
    _letterboxdUsernameFocusNode.dispose();
    _tmdbIdFocusNode.dispose();
    _mdblistUsernameFocusNode.dispose();
    _mdblistListNameFocusNode.dispose();
    _sortByFocusNode.dispose();
    _sortOrderFocusNode.dispose();
    _sourceFocusNode.dispose();
    _typeFocusNode.dispose();
    _showUserRatingsFocusNode.dispose();

    super.dispose();
  }

  List<String> _getTypesForSource(String source) {
    switch (source) {
      case 'tmdb':
        return ['user_list', 'movie_collection'];
      case 'letterboxd':
        return ['user_diary'];
      case 'mdblist':
        return ['list_url', 'user_list'];
      default:
        return ['user_list'];
    }
  }

  String _getTypeLabel(String type) {
    switch (type) {
      case 'user_list':
        if (_source == 'tmdb') {
          return AppLocalizations.of(context).extListsTypeFromTmdbList;
        }
        if (_source == 'mdblist') {
          return AppLocalizations.of(context).extListsTypeFromUserId;
        }
        return AppLocalizations.of(context).extListsTypeFromUrl;
      case 'list_url':
        if (_source == 'mdblist') {
          return AppLocalizations.of(context).extListsTypeFromUrl;
        }
        return AppLocalizations.of(context).extListsTypeFromUrl;
      case 'user_diary':
        return AppLocalizations.of(context).extListsTypeDiary;
      case 'watchlist':
        return AppLocalizations.of(context).watchlist;
      case 'films':
        return AppLocalizations.of(context).extListsTypeCompleteFilms;
      case 'awards_events':
        return AppLocalizations.of(context).extListsTypeAwards;
      case 'movie_collection':
        if (_source == 'tmdb') {
          return AppLocalizations.of(context).extListsTypeFromTmdbCollection;
        }
        return AppLocalizations.of(context).extListsTypeMovieCollection;
      default:
        return type;
    }
  }

  void _dismiss(bool result) {
    setState(() => _allowPop = true);
    Navigator.pop(context, result);
  }

  void _maybeExit() async {
    final bool exit = await showFocusRestoringDialog<bool>(
      context: context,
      builder: (ctx) => withCleanSettingsTypography(
        ctx,
        AlertDialog(
          title: Text(
            AppLocalizations.of(context).extListsDiscardTitle,
            style: TextStyle(color: AppColorScheme.onSurface),
          ),
          content: Text(
            AppLocalizations.of(context).extListsDiscardBody,
            style: TextStyle(color: AppColorScheme.onSurface.withValues(alpha: 0.7)),
          ),
          actions: [
            AppGlassButton(
              onPressed: () => Navigator.pop(ctx, false),
              label: AppLocalizations.of(context).extListsNo,
            ),
            AppGlassButton(
              onPressed: () => Navigator.pop(ctx, true),
              label: AppLocalizations.of(context).extListsYes,
            ),
          ],
        ),
      ),
    ) ?? false;

    if (exit && mounted) {
      _dismiss(false);
    }
  }

  void _pushPersonalizationSync() {
    final client = GetIt.instance.isRegistered<MediaServerClient>()
        ? GetIt.instance<MediaServerClient>()
        : null;
    if (client != null) {
      _syncService.pushSettings(client);
    }
  }

  void _save() async {
    if (!_formKey.currentState!.validate()) return;

    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    final params = <String, dynamic>{};
    if (_source == 'letterboxd') {
      params['user'] = _letterboxdUsernameController.text.trim().toLowerCase();
    } else if (_source == 'tmdb') {
      var rawId = _tmdbIdController.text.trim();
      if (rawId.contains('/') || rawId.startsWith('http')) {
        if (rawId.endsWith('/')) {
          rawId = rawId.substring(0, rawId.length - 1);
        }
        final parts = rawId.split('/');
        if (parts.isNotEmpty) {
          rawId = parts.last;
        }
      }
      params['id'] = rawId;
    } else if (_source == 'mdblist') {
      if (_type == 'list_url') {
        // Accept https://mdblist.com/lists/{username}/{listname} with an
        // optional trailing slash, query string, or fragment. Anchoring on the
        // /lists/ segment keeps extra path segments from producing the wrong
        // username and listname pair.
        var rawUrl = _mdblistListNameController.text.trim();
        final queryStart = rawUrl.indexOf(RegExp(r'[?#]'));
        if (queryStart >= 0) {
          rawUrl = rawUrl.substring(0, queryStart);
        }
        while (rawUrl.endsWith('/')) {
          rawUrl = rawUrl.substring(0, rawUrl.length - 1);
        }
        final parts = rawUrl.split('/').where((s) => s.isNotEmpty).toList();
        String parsedUser = '';
        String parsedList = '';
        final listsIndex = parts.lastIndexOf('lists');
        if (listsIndex >= 0 && parts.length >= listsIndex + 3) {
          parsedUser = parts[listsIndex + 1];
          parsedList = parts[listsIndex + 2];
        } else if (parts.length >= 2) {
          parsedList = parts.last;
          parsedUser = parts[parts.length - 2];
        }
        params['username'] = parsedUser;
        params['listname'] = parsedList;
      } else {
        params['username'] = _mdblistUsernameController.text.trim();
        params['listname'] = _mdblistListNameController.text.trim();
      }
    }

    final additionalData = jsonEncode({
      'source': _source,
      'type': _type,
      'params': params,
      'sort_by': _sortBy,
      'sort_order': _sortOrder,
      'show_user_ratings': _showUserRatings,
    });

    final prefs = GetIt.instance<UserPreferences>();
    final configs = List<HomeSectionConfig>.from(prefs.homeSectionsConfig);

    setState(() => _isValidating = true);

    final isEditing = widget.existing != null;
    final newConfig = HomeSectionConfig.pluginDynamic(
      serverId: 'custom',
      pluginSection: isEditing ? widget.existing!.pluginSection! : 'custom_row_${DateTime.now().millisecondsSinceEpoch}',
      pluginDisplayText: name,
      pluginAdditionalData: additionalData,
      pluginSource: HomeSectionPluginSource.custom,
      enabled: isEditing ? widget.existing!.enabled : true,
      order: isEditing ? widget.existing!.order : configs.length,
    );

    try {
      final customService = GetIt.instance<CustomExternalListsService>();
      final items = await customService.fetchCustomRow(newConfig);
      if (items.isEmpty) {
        throw Exception('No results returned.');
      }
    } catch (e) {
      if (!mounted) return;
      final customService = GetIt.instance<CustomExternalListsService>();
      final url = customService.constructSourceUrl(_source, _type, params);
      setState(() => _isValidating = false);

      // The address can carry an API key in its query, so it stays out of
      // the log; the reason is kept for diagnosis.
      final reason = e
          .toString()
          .replaceAll('Constructed URL: $url. ', '')
          .replaceAll('Constructed URL: $url', '')
          .replaceAll(url, '<address>');
      debugPrint('[CustomRow] validation failed: $reason');

      showFocusRestoringDialog(
        context: context,
        builder: (ctx) => withCleanSettingsTypography(
          ctx,
          AlertDialog(
            title: Text(
              AppLocalizations.of(context).extListsRowNotLoaded,
              style: TextStyle(color: AppColorScheme.onSurface),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context).extListsNothingFetched,
                  style: TextStyle(color: AppColorScheme.onSurface),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    url,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColorScheme.accent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  AppLocalizations.of(context).extListsCheckAddress,
                  style: TextStyle(color: AppColorScheme.onSurface.withValues(alpha: 0.7)),
                ),
              ],
            ),
            actions: [
              AppGlassButton(
                onPressed: () => Navigator.pop(ctx),
                label: 'OK',
              ),
            ],
          ),
        ),
      );
      return;
    }

    setState(() => _isValidating = false);

    if (isEditing) {
      final idx = configs.indexWhere((c) => c.stableId == widget.existing!.stableId);
      if (idx >= 0) {
        configs[idx] = newConfig;
      }
    } else {
      configs.add(newConfig);
    }

    // Proactively clear row data source cache so it forces a reload of the new config
    try {
      final customService = GetIt.instance<CustomExternalListsService>();
      final file = await customService.cacheFile(newConfig);
      if (file.existsSync()) {
        await file.delete();
      }
    } catch (_) {}

    await prefs.setHomeSectionsConfig(configs);
    _pushPersonalizationSync();

    if (mounted) {
      _dismiss(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final typeOptions = _getTypesForSource(_source);
    if (!typeOptions.contains(_type)) {
      _type = typeOptions.first;
    }

    final prefs = GetIt.instance<UserPreferences>();
    final tmdbApiKey = prefs.get(UserPreferences.tmdbApiKey);
    // A server-wide admin key also works and never syncs to this device, so only
    // warn when the plugin reports MDBList as unavailable too.
    final mdblistConfigured =
        prefs.get(UserPreferences.mdblistApiKey).isNotEmpty ||
        GetIt.instance<PluginSyncService>().mdblistAvailable;

    return withCleanSettingsTypography(
      context,
      PopScope(
        canPop: _allowPop,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          _maybeExit();
        },
        child: Align(
          alignment: PlatformDetection.isTV ? const Alignment(0, -0.8) : Alignment.center,
          child: ValueListenableBuilder<bool>(
            valueListenable: CustomTVTextField.isKeyboardVisibleNotifier,
            builder: (context, isKeyboardVisible, child) {
              return AlertDialog(
                insetPadding: PlatformDetection.isTV
                    ? EdgeInsets.fromLTRB(40, 24, 40, isKeyboardVisible ? 280 : 24)
                    : const EdgeInsets.symmetric(horizontal: 40.0, vertical: 24.0),
                title: Text(
                  widget.existing != null ? AppLocalizations.of(context).extListsEditRow : AppLocalizations.of(context).extListsAddRow,
                  style: TextStyle(color: AppColorScheme.onSurface),
                ),
                content: child!,
                actions: _isValidating
                    ? [
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        )
                      ]
                    : [
                        AppGlassButton(
                          onPressed: () => _dismiss(false),
                          label: AppLocalizations.of(context).cancel,
                        ),
                        AppGlassButton(
                          onPressed: _save,
                          tone: AppGlassTone.primary,
                          label: AppLocalizations.of(context).save,
                        ),
                      ],
              );
            },
            child: Form(
              key: _formKey,
              child: AbsorbPointer(
                absorbing: _isValidating,
            child: SizedBox(
              width: 500,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   _FieldLabel(AppLocalizations.of(context).extListsSource),
                   const SizedBox(height: 4),
                   ListenableBuilder(
                     listenable: _sourceFocusNode,
                     builder: (context, child) {
                       final hasFocus = _sourceFocusNode.hasFocus;
                       return _dropdownFrame(
                         focused: hasFocus,
                         child: DropdownButtonFormField<String>(
                           value: _source,
                           focusNode: _sourceFocusNode,
                           dropdownColor: AppColorScheme.surface,
                           style: _dropdownTextStyle(),
                           decoration: _dropdownDecoration(),
                           items: const [
                             DropdownMenuItem(value: 'tmdb', child: Text('TMDB')),
                             DropdownMenuItem(value: 'letterboxd', child: Text('Letterboxd')),
                             DropdownMenuItem(value: 'mdblist', child: Text('MDBList')),
                           ],
                           onChanged: (val) {
                             if (val != null) {
                               setState(() {
                                 _source = val;
                                 _type = _getTypesForSource(val).first;
                               });
                             }
                           },
                         ),
                       );
                     },
                   ),
                     if (typeOptions.length > 1) ...[
                       const SizedBox(height: 16),
                       _FieldLabel(AppLocalizations.of(context).extListsType),
                       const SizedBox(height: 4),
                       ListenableBuilder(
                         listenable: _typeFocusNode,
                         builder: (context, child) {
                           final hasFocus = _typeFocusNode.hasFocus;
                           return _dropdownFrame(
                             focused: hasFocus,
                             child: DropdownButtonFormField<String>(
                               value: _type,
                               focusNode: _typeFocusNode,
                               dropdownColor: AppColorScheme.surface,
                               style: _dropdownTextStyle(),
                               decoration: _dropdownDecoration(),
                               items: typeOptions.map((t) {
                                 return DropdownMenuItem(value: t, child: Text(_getTypeLabel(t)));
                               }).toList(),
                               onChanged: (val) {
                                 if (val != null) {
                                   setState(() {
                                     _type = val;
                                   });
                                 }
                               },
                             ),
                           );
                         },
                       ),
                     ],
                   const SizedBox(height: 16),
 
                   // Source + Type specific parameters
 
                   if (_source == 'letterboxd') ...[
                     _FieldLabel(AppLocalizations.of(context).extListsLetterboxdUsername),
                     const SizedBox(height: 4),
                     _SettingsTextField(
                       controller: _letterboxdUsernameController,
                       hint: AppLocalizations.of(context).extListsUsername,
                       focusNode: _letterboxdUsernameFocusNode,
                     ),
                     if (tmdbApiKey.isEmpty) ...[
                       const SizedBox(height: 12),
                       _FieldWarning(
                         AppLocalizations.of(context).extListsLetterboxdNeedsKey,
                       ),
                     ],
                   ],
 
                   if (_source == 'tmdb') ...[
                     _FieldLabel(_type == 'movie_collection' ? AppLocalizations.of(context).extListsTmdbCollectionId : AppLocalizations.of(context).extListsTmdbListId),
                     const SizedBox(height: 4),
                     _SettingsTextField(
                       controller: _tmdbIdController,
                       hint: _type == 'movie_collection'
                           ? '12345 OR https://www.themoviedb.org/collection/12345'
                           : '12345 OR https://www.themoviedb.org/list/12345',
                       focusNode: _tmdbIdFocusNode,
                     ),
                     if (tmdbApiKey.isEmpty) ...[
                       const SizedBox(height: 12),
                       _FieldWarning(
                         AppLocalizations.of(context).extListsTmdbNeedsKey,
                       ),
                     ],
                   ],
 
                   if (_source == 'mdblist') ...[
                     if (_type == 'list_url') ...[
                       _FieldLabel(AppLocalizations.of(context).extListsMdblistUrl),
                       const SizedBox(height: 4),
                       _SettingsTextField(
                         controller: _mdblistListNameController,
                         hint: 'e.g. https://mdblist.com/lists/username/list-slug',
                         focusNode: _mdblistListNameFocusNode,
                       ),
                     ] else ...[
                       _FieldLabel(AppLocalizations.of(context).extListsMdblistUsername),
                       const SizedBox(height: 4),
                       _SettingsTextField(
                         controller: _mdblistUsernameController,
                         hint: AppLocalizations.of(context).extListsUsername,
                         focusNode: _mdblistUsernameFocusNode,
                       ),
                       const SizedBox(height: 16),
                       _FieldLabel(AppLocalizations.of(context).extListsListSlug),
                       const SizedBox(height: 4),
                       _SettingsTextField(
                         controller: _mdblistListNameController,
                         hint: 'list-name-slug',
                         focusNode: _mdblistListNameFocusNode,
                       ),
                     ],
                     if (!mdblistConfigured) ...[
                       const SizedBox(height: 12),
                       _FieldWarning(
                         AppLocalizations.of(context).extListsMdblistNeedsKey,
                       ),
                     ],
                   ],
 
                   const SizedBox(height: 16),
                   _FieldLabel(AppLocalizations.of(context).extListsSortBy),
                   const SizedBox(height: 4),
                   ListenableBuilder(
                     listenable: _sortByFocusNode,
                     builder: (context, child) {
                       final hasFocus = _sortByFocusNode.hasFocus;
                       return _dropdownFrame(
                         focused: hasFocus,
                         child: DropdownButtonFormField<String>(
                           value: _sortBy,
                           focusNode: _sortByFocusNode,
                           dropdownColor: AppColorScheme.surface,
                           style: _dropdownTextStyle(),
                           decoration: _dropdownDecoration(),
                           items: [
                             DropdownMenuItem(value: 'none', child: Text(AppLocalizations.of(context).extListsSortDefault)),
                             DropdownMenuItem(value: 'title', child: Text(AppLocalizations.of(context).extListsSortFilmName)),
                             DropdownMenuItem(value: 'popularity', child: Text(AppLocalizations.of(context).extListsSortPopularity)),
                             DropdownMenuItem(value: 'year', child: Text(AppLocalizations.of(context).extListsSortReleaseDate)),
                             DropdownMenuItem(value: 'rating', child: Text(AppLocalizations.of(context).extListsSortRating)),
                             DropdownMenuItem(value: 'shuffle', child: Text(AppLocalizations.of(context).extListsSortShuffle)),
                           ],
                           onChanged: (val) {
                             if (val != null) {
                               setState(() {
                                 _sortBy = val;
                                 if (val == 'title') {
                                   _sortOrder = 'asc';
                                 } else {
                                   _sortOrder = 'desc';
                                 }
                               });
                             }
                           },
                         ),
                       );
                     },
                   ),
                   if (_sortBy != 'none' && _sortBy != 'shuffle') ...[
                     const SizedBox(height: 16),
                     _FieldLabel(AppLocalizations.of(context).extListsSortOrder),
                     const SizedBox(height: 4),
                     ListenableBuilder(
                       listenable: _sortOrderFocusNode,
                       builder: (context, child) {
                         final hasFocus = _sortOrderFocusNode.hasFocus;
                         return _dropdownFrame(
                           focused: hasFocus,
                           child: DropdownButtonFormField<String>(
                             value: _sortOrder,
                             focusNode: _sortOrderFocusNode,
                             dropdownColor: AppColorScheme.surface,
                             style: _dropdownTextStyle(),
                             decoration: _dropdownDecoration(),
                             items: _sortBy == 'title'
                                 ? [
                                     DropdownMenuItem(value: 'asc', child: Text(AppLocalizations.of(context).extListsAtoZ)),
                                     DropdownMenuItem(value: 'desc', child: Text(AppLocalizations.of(context).extListsZtoA)),
                                   ]
                                 : (_sortBy == 'year'
                                     ? [
                                         DropdownMenuItem(value: 'desc', child: Text(AppLocalizations.of(context).extListsNewestFirst)),
                                         DropdownMenuItem(value: 'asc', child: Text(AppLocalizations.of(context).extListsEarliestFirst)),
                                       ]
                                     : (_sortBy == 'popularity'
                                         ? [
                                             DropdownMenuItem(value: 'desc', child: Text(AppLocalizations.of(context).extListsMostPopularFirst)),
                                             DropdownMenuItem(value: 'asc', child: Text(AppLocalizations.of(context).extListsLeastPopularFirst)),
                                           ]
                                         : [
                                             DropdownMenuItem(value: 'desc', child: Text(AppLocalizations.of(context).extListsHighestFirst)),
                                             DropdownMenuItem(value: 'asc', child: Text(AppLocalizations.of(context).extListsLowestFirst)),
                                           ])),
                             onChanged: (val) {
                               if (val != null) {
                                 setState(() {
                                   _sortOrder = val;
                                 });
                               }
                             },
                           ),
                         );
                       },
                     ),
                   ],

                  (() {
                    final isUserRatingRelevant = _source == 'letterboxd';
                    if (isUserRatingRelevant) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 16),
                          TvFocusHighlight(
                            enabled: true,
                            builder: (context, focused) {
                              return SwitchListTile.adaptive(
                                focusNode: _showUserRatingsFocusNode,
                                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                                title: Text(
                                  AppLocalizations.of(context).extListsShowUserRatings,
                                  style: TextStyle(
                                    color: AppColorScheme.onSurface,
                                    fontSize: AppTypography.fontSizeSm,
                                  ),
                                ),
                                value: _showUserRatings,
                                onChanged: (val) {
                                  setState(() {
                                    _showUserRatings = val;
                                  });
                                },
                              );
                            },
                          ),
                        ],
                      );
                    }
                    return const SizedBox.shrink();
                  })(),

                  const SizedBox(height: 16),
                  _FieldLabel(AppLocalizations.of(context).extListsCustomName),
                  const SizedBox(height: 4),
                  _SettingsTextField(
                    controller: _nameController,
                    hint: AppLocalizations.of(context).extListsEnterRowName,
                    focusNode: _nameFocusNode,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  ),
),
);
  }
}

class _SettingsTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final FocusNode focusNode;

  const _SettingsTextField({
    required this.controller,
    required this.hint,
    required this.focusNode,
  });

  @override
  State<_SettingsTextField> createState() => _SettingsTextFieldState();
}

class _SettingsTextFieldState extends State<_SettingsTextField> {
  final _tvFieldKey = GlobalKey<CustomTVTextFieldState>();

  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(_onFocusChange);
    CustomTVTextField.isKeyboardVisibleNotifier.addListener(_onKeyboardVisibilityChange);
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_onFocusChange);
    CustomTVTextField.isKeyboardVisibleNotifier.removeListener(_onKeyboardVisibilityChange);
    super.dispose();
  }

  void _onFocusChange() {
    if (widget.focusNode.hasFocus) {
      _ensureVisible();
    }
  }

  void _onKeyboardVisibilityChange() {
    if (widget.focusNode.hasFocus && CustomTVTextField.isKeyboardVisibleNotifier.value) {
      _ensureVisible();
    }
  }

  void _ensureVisible() {
    Future.delayed(const Duration(milliseconds: 150), () {
      if (!mounted) return;
      try {
        Scrollable.ensureVisible(
          context,
          duration: systemReduceMotion(context)
              ? Duration.zero
              : const Duration(milliseconds: 300),
          alignment: 0.5,
          curve: Curves.easeInOut,
        );
      } catch (_) {}
    });
  }

  @override
  Widget build(BuildContext context) {
    final isTV = PlatformDetection.isTV;
    if (isTV) {
      return Focus(
        focusNode: widget.focusNode,
        onKeyEvent: (node, event) {
          if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
            return KeyEventResult.ignored;
          }
          final isKeyboardVisible = _tvFieldKey.currentState?.isKeyboardVisible ?? false;
          if (event.logicalKey.isBackKey) {
            if (isKeyboardVisible) {
              _tvFieldKey.currentState?.closeKeyboard();
              widget.focusNode.requestFocus();
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          }
          if (event.logicalKey == LogicalKeyboardKey.enter ||
              event.logicalKey == LogicalKeyboardKey.select) {
            if (!isKeyboardVisible) {
              _tvFieldKey.currentState?.openKeyboard();
              return KeyEventResult.handled;
            }
          }
          if (!isKeyboardVisible) {
            if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
              FocusScope.of(context).nextFocus();
              return KeyEventResult.handled;
            }
            if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
              FocusScope.of(context).previousFocus();
              return KeyEventResult.handled;
            }
          }
          return KeyEventResult.ignored;
        },
        child: ListenableBuilder(
          listenable: widget.focusNode,
          builder: (_, _) {
            final focused = widget.focusNode.hasFocus;
            // Lift and light, the viewer's ring only when one is wanted; the
            // field keeps the theme's input fill. It used to swap to a white
            // tint and an accent edge on focus, over a fixed black well.
            return FocusLift(
              focused: focused,
              radius: 8,
              maxGrowth: 6,
              child: CustomTVTextField(
                key: _tvFieldKey,
                controller: widget.controller,
                isFocused: focused,
                popParentOnKeyboardClose: false,
                hint: widget.hint,
                preferSystemIme: GetIt.instance<UserPreferences>().get(
                  UserPreferences.preferSystemImeKeyboard,
                ),
                filled: true,
                fillColor: AppColorScheme.inputBackground,
                borderRadius: AppColorScheme.isPixel ? 0 : 8,
                borderColor: Colors.transparent,
                focusedBorderColor: Colors.transparent,
                hintStyle: TextStyle(
                  color: AppColorScheme.onSurface.withValues(alpha: 0.55),
                ),
                onFieldSubmitted: (_) {
                  widget.focusNode.requestFocus();
                },
              ),
            );
          },
        ),
      );
    } else {
      return TextField(
        controller: widget.controller,
        focusNode: widget.focusNode,
        style: TextStyle(color: AppColorScheme.onSurface),
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: TextStyle(
            color: AppColorScheme.onSurface.withValues(alpha: 0.4),
          ),
          filled: true,
          fillColor: AppColorScheme.onSurface.withValues(alpha: 0.08),
          border: OutlineInputBorder(
            borderRadius: AppRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      );
    }
  }
}

/// The dropdowns in the custom row dialog: lifted and lit on focus, with the
/// viewer's ring only when one is wanted, and no highlight of the theme's own
/// on top. They used to swap to a white tint and an accent edge.
Widget _dropdownFrame({required bool focused, required Widget child}) =>
    Builder(
      builder: (context) => Theme(
        data: Theme.of(context).copyWith(
          canvasColor: AppColorScheme.surface,
          focusColor: Colors.transparent,
        ),
        child: FocusLift(
          focused: focused,
          radius: 8,
          maxGrowth: 6,
          child: child,
        ),
      ),
    );

TextStyle _dropdownTextStyle() => TextStyle(
  color: AppColorScheme.onSurface,
  fontSize: AppTypography.fontSizeSm,
);

/// The theme's input well, the same at rest and in focus; focus is the lift.
InputDecoration _dropdownDecoration() {
  final none = OutlineInputBorder(
    borderRadius: AppRadius.circular(8),
    borderSide: BorderSide.none,
  );
  return InputDecoration(
    filled: true,
    fillColor: AppColorScheme.inputBackground,
    border: none,
    enabledBorder: none,
    focusedBorder: none,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  );
}

/// A field's caption in the custom row dialog.
class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: TextStyle(
      color: AppColorScheme.onSurface.withValues(alpha: 0.7),
      fontSize: AppTypography.fontSizeXs,
    ),
  );
}

/// A missing-key warning in the custom row dialog, in the theme's warning
/// colour and at least 16 on Apple TV.
class _FieldWarning extends StatelessWidget {
  const _FieldWarning(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: TextStyle(
      color: AppColorScheme.statusPending,
      fontSize: AppTypography.fontSizeXs,
      fontWeight: FontWeight.bold,
    ),
  );
}
