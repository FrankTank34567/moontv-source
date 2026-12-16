import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/aggregated_library.dart';
import '../../../data/repositories/multi_server_repository.dart';
import '../../../data/repositories/user_views_repository.dart';
import '../../../data/services/log_service.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/game_library.dart';
import '../../navigation/destinations.dart';
import '../../navigation/library_routes.dart';
import '../../widgets/focus/dpad_list_tile.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../livetv/widgets/live_tv_section_scaffold.dart';
import '../../../util/focus/named_focus_node.dart';

/// Every library, as a list of rows, at `/libraries`.
///
/// **Why this screen exists.** the owner, 2026-09-18, on the main menu that comes
/// down over a playing film: libraries must be in it and selectable. The
/// three shipped nav surfaces reach a library through a dropdown, an inline
/// fan-out or a bottom sheet, none of which is a route, and none of which can
/// be shown from over a player. A menu entry needs somewhere to GO, so this
/// is that somewhere: the same list the toolbar holds, drawn as a screen.
///
/// **What it loads is what the toolbar loads.** `_load` is the toolbar's
/// `_loadLibraries` rule: the aggregated list when multi-server is on, the
/// user's views otherwise, and the My Media exclusions applied to the
/// aggregated list the same way. A library the toolbar would not show is not
/// shown here either, so the two can never disagree about what a household
/// has.
///
/// **Where a row goes is [libraryRouteFor]**, one rule shared with nothing
/// else yet but written so the other three surfaces could adopt it.
///
/// **The shell is [LiveTvSectionScaffold]** despite the name. It is the app's
/// one management-screen shell: the header with the single back control, the
/// home screen's carried backdrop, the scrim the overlay work measured for
/// legibility. Recordings, Schedule, Suggestions and the search action screen
/// all draw in it, and a Libraries list that drew its own Scaffold would be
/// the odd one out in exactly the way the owner objected to on 2026-09-13.
///
/// **Focus lands on the first row**, and the node for it exists from the
/// first frame, before the list has loaded. [RequestInitialFocus] retries
/// until a named target attaches; a target it is only told about AFTER the
/// list arrives is too late, because by then its generic grab has parked the
/// ring on the back button and it will not move settled focus (measured on
/// the Suggestions screen, and again here).
class LibrariesScreen extends StatefulWidget {
  const LibrariesScreen({super.key});

  /// Test handle for one row. Found by key rather than by text because the
  /// harness font measures nothing like the television's.
  static Key rowKey(String libraryId) => ValueKey('library_row_$libraryId');

  /// Test handle for the empty state.
  static const Key emptyKey = Key('libraries-empty');

  @override
  State<LibrariesScreen> createState() => _LibrariesScreenState();
}

class _LibrariesScreenState extends State<LibrariesScreen> {
  static const double _gutter = AppSpacing.space2xl;
  static const double _sectionGap = AppSpacing.spaceXl;

  List<AggregatedLibrary> _libraries = const [];
  bool _loading = true;

  /// The first row's node. Exists before the list does: see the class note.
  final FocusNode _firstRow = NamedFocusNode(debugLabel: 'Libraries:first');

  /// One node per remaining row, keyed by the library's id rather than its
  /// position, so a reload that reorders the list does not leave the ring on
  /// whatever slid into the old slot.
  final Map<String, FocusNode> _rowNodes = <String, FocusNode>{};

  FocusNode _nodeFor(int index, String id) => index == 0
      ? _firstRow
      : _rowNodes.putIfAbsent(
          id,
          () => NamedFocusNode(debugLabel: 'Libraries:$id'),
        );

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    for (final node in _rowNodes.values) {
      node.dispose();
    }
    _firstRow.dispose();
    super.dispose();
  }

  static T? _maybe<T extends Object>() =>
      GetIt.instance.isRegistered<T>() ? GetIt.instance<T>() : null;

  Future<void> _load() async {
    List<AggregatedLibrary> loaded = const [];
    try {
      final prefs = _maybe<UserPreferences>();
      final useMultiServer =
          prefs?.get(UserPreferences.enableMultiServerLibraries) ?? false;
      final viewsRepo = GetIt.instance<UserViewsRepository>();
      final libs = useMultiServer
          ? await GetIt.instance<MultiServerRepository>()
              .getAggregatedLibraries()
          : await viewsRepo.getUserViews();

      // So a game library routes to the games browser rather than the
      // generic view. Guarded, unlike the toolbar's call, because this screen
      // is also mounted in tests that register nothing but the repository.
      final games = _maybe<GameLibraryRegistry>();
      if (games != null) unawaited(games.refresh());

      loaded = libs;
      if (useMultiServer) {
        try {
          final config = await viewsRepo.getUserConfiguration();
          final excluded = config.myMediaExcludes.toSet();
          if (excluded.isNotEmpty) {
            loaded = libs.where((lib) => !excluded.contains(lib.id)).toList();
          }
        } catch (_) {}
      }
    } catch (e) {
      // Rule 13: the viewer sees the same "no libraries" state whether the
      // server refused or returned none. The reason goes to the log, not the
      // screen.
      _maybe<LogService>()?.log(
        LogCategory.network,
        'Loading libraries failed',
        level: LogLevel.warning,
        error: e,
      );
    }
    if (!mounted) return;
    setState(() {
      _libraries = loaded;
      _loading = false;
    });
  }

  void _open(AggregatedLibrary lib) {
    final route = libraryRouteFor(lib);
    if (route == null) {
      context.navigateToGuide();
      return;
    }
    context.navigateTopLevel(route);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return LiveTvSectionScaffold(
      title: l10n.libraries,
      // True by construction: this screen IS the library list. Without it a
      // cold memo -- a deep link, or the top menu over a player on a fresh
      // process -- would draw a main menu here with no Libraries entry, on
      // the one screen where the viewer can see the libraries in front of
      // them. See [NavAvailabilityMemo].
      knownHasLibraries: true,
      body: RequestInitialFocus(
        // Named while loading too, so the retry loop is waiting for it when
        // it attaches. Null only once it is known there will be no rows.
        targetNode: !_loading && _libraries.isEmpty ? null : _firstRow,
        child: _buildBody(l10n),
      ),
    );
  }

  Widget _buildBody(AppLocalizations l10n) {
    if (_loading) {
      return Center(
        child: CircularProgressIndicator(color: AppColorScheme.accent),
      );
    }
    if (_libraries.isEmpty) {
      return Center(
        key: LibrariesScreen.emptyKey,
        child: Padding(
          padding: const EdgeInsets.all(_gutter),
          child: Text(
            l10n.noLibrariesFound,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColorScheme.onSurface.withValues(alpha: 0.7),
              fontSize: AppTypography.fontSizeLg,
              height: 1.35,
            ),
          ),
        ),
      );
    }
    return ListView(
      padding: const EdgeInsets.symmetric(
        vertical: _sectionGap,
        horizontal: _gutter,
      ),
      children: [
        for (var i = 0; i < _libraries.length; i++)
          DpadListTile(
            key: LibrariesScreen.rowKey(_libraries[i].id),
            focusNode: _nodeFor(i, _libraries[i].id),
            leading: _libraries[i].collectionType == 'livetv'
                // The television the main menu draws for Live TV
                // (NavEntry.liveTv), not the films' clapperboard (design
                // proposal P4, review 2026-11-09).
                ? Icon(
                    Icons.live_tv,
                    size: 28,
                    color: AppColorScheme.onSurface.withValues(alpha: 0.85),
                  )
                : Image.asset(
                    'assets/icons/clapperboard.png',
                    width: 28,
                    height: 28,
                    color: AppColorScheme.onSurface.withValues(alpha: 0.85),
                    fit: BoxFit.contain,
                  ),
            title: Text(
              _libraries[i].name,
              style: TextStyle(
                color: AppColorScheme.onSurface,
                fontSize: AppTypography.fontSizeLg,
              ),
            ),
            onTap: () => _open(_libraries[i]),
          ),
        // Room under the last row so a focus ring on it is never flush
        // against the bottom edge at a large text size.
        const SizedBox(height: _sectionGap),
      ],
    );
  }
}
