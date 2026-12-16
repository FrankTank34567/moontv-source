import 'dart:async';

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/repositories/unified_search_repository.dart';
import '../../../data/services/discover_access.dart';
import '../../../l10n/app_localizations.dart';
import '../../navigation/destinations.dart';
import '../../navigation/panel_over_picture.dart';
import '../../widgets/media_card.dart';
import '../../widgets/navigation_layout.dart';
import '../../widgets/screen_header.dart';
import 'discover_press.dart';

/// The Discover screen (the owner, 2026-10-24: Discover for ADULTS only): the five
/// lists `GET /UnifiedSearch/Discover` serves, one row each: Trending, Popular
/// films, Popular shows, Coming soon (films), Coming soon (shows).
///
/// It replaces the screen that read Moonbase's Seerr link, which is off at
/// every house on purpose (it would bypass the age limits) and so drew
/// "Unavailable because Discover is turned off on the server" for everyone.
///
/// What it says, and to whom:
///  * an adult whose house answers: the rows;
///  * an adult whose house cannot read its lists right now: one plain line,
///    [DiscoverAccess.notAvailableNow];
///  * a profile the server refuses (Kids, Guest): nothing at all. The entry
///    that leads here is not offered to it in the first place.
class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PanelOverPicture.isPanel(context)
          ? Colors.transparent
          : AppColorScheme.background,
      body: const NavigationLayout(
        activeRoute: Destinations.seerrDiscover,
        showBackButton: true,
        child: DiscoverBody(),
      ),
    );
  }
}

/// The screen's content without its navigation chrome, so a test can drive
/// it alone.
class DiscoverBody extends StatefulWidget {
  const DiscoverBody({super.key, this.access, this.repository});

  /// The app's own [DiscoverAccess] when null.
  final DiscoverAccess? access;

  /// For the request press; the app's own when null.
  final UnifiedSearchRepository? repository;

  /// The screen's title off the television (on it, [ScreenHeader] draws it).
  static const Key titleKey = ValueKey('discover-title');

  @override
  State<DiscoverBody> createState() => _DiscoverBodyState();
}

class _ListState {
  DiscoverOutcome? outcome;
  final items = <DiscoverTitle>[];
  int page = 0;
  bool hasMore = false;
  bool loadingMore = false;
}

class _DiscoverBodyState extends State<DiscoverBody> {
  final _lists = {for (final l in DiscoverList.values) l: _ListState()};
  bool _loading = true;

  DiscoverAccess? get _access => widget.access ?? DiscoverAccess.maybeInstance;

  @override
  void initState() {
    super.initState();
    unawaited(_loadAll());
  }

  Future<void> _loadAll() async {
    final access = _access;
    if (access == null) {
      if (mounted) setState(() => _loading = false);
      return;
    }
    await Future.wait([
      for (final list in DiscoverList.values) _loadPage(access, list, 1),
    ]);
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _loadPage(DiscoverAccess access, DiscoverList list, int page) async {
    final state = _lists[list]!;
    final outcome = await access.load(list, page: page);
    if (!mounted) return;
    setState(() {
      if (page == 1) state.outcome = outcome;
      if (outcome is DiscoverShown) {
        final seen = {for (final t in state.items) '${t.mediaType}-${t.tmdbId}'};
        state.items.addAll(outcome.page.items
            .where((t) => seen.add('${t.mediaType}-${t.tmdbId}')));
        state.page = page;
        state.hasMore = outcome.page.hasMore;
      } else if (page > 1) {
        state.hasMore = false;
      }
    });
  }

  void _maybeLoadMore(DiscoverList list, int index) {
    final state = _lists[list]!;
    final access = _access;
    if (access == null ||
        !state.hasMore ||
        state.loadingMore ||
        index < state.items.length - 4) {
      return;
    }
    state.loadingMore = true;
    unawaited(_loadPage(access, list, state.page + 1)
        .whenComplete(() => state.loadingMore = false));
  }

  Future<void> _press(DiscoverList list, int index) async {
    final state = _lists[list]!;
    final t = state.items[index];
    final asked = await openDiscoverTitle(
      context,
      t,
      repository: widget.repository,
    );
    if (!asked || !mounted) return;
    // No request id comes back: the card reads "Requested" from now on, as
    // a search card does, until the list is read again.
    setState(() {
      state.items[index] = DiscoverTitle(
        tmdbId: t.tmdbId,
        mediaType: t.mediaType,
        title: t.title,
        year: t.year,
        imageUrl: t.imageUrl,
        overview: t.overview,
        requestStatus: 'Requested',
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    final shown = [
      for (final list in DiscoverList.values)
        if (_lists[list]!.items.isNotEmpty) list,
    ];
    if (shown.isEmpty) {
      // A refused profile, or a server without Discover: nothing, and
      // nothing said. Only an adult whose house could not read its lists is
      // told, in plain words.
      final refused = _access?.refused ?? true;
      final unavailable = _lists.values
          .any((s) => s.outcome is DiscoverUnavailable);
      if (refused || !unavailable) return const SizedBox.shrink();
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(48),
          child: Text(
            DiscoverAccess.notAvailableNow,
            key: const ValueKey('discover-not-available'),
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColorScheme.onSurface,
              fontSize: AppTypography.fontSizeXl,
            ),
          ),
        ),
      );
    }
    final title = AppLocalizations.of(context).discover;
    // The television: the app's one screen header under the pinned bar
    // (Search and Folders do the same), the rows on its 32 px gutter.
    if (ScreenHeader.appliesHere) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ScreenHeader(title: title, band: ScreenHeaderBand.reserved),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                  ScreenHeader.gutter - _cardInset, 0, 0, 48),
              children: [
                for (final (i, list) in shown.indexed)
                  _row(context, list, autofocusFirst: i == 0),
              ],
            ),
          ),
        ],
      );
    }
    // A phone or a tablet: a large title, as iOS puts at the top of a tab,
    // on the device's own margin (16 pt in compact width), clear of the
    // status bar and the floating back control.
    final compact = MediaQuery.sizeOf(context).width < 600;
    final margin = compact ? 16.0 : 48.0;
    final top = MediaQuery.paddingOf(context).top + 64;
    return ListView(
      padding: EdgeInsets.fromLTRB(margin - _cardInset, top, 0, 48),
      children: [
        Padding(
          padding: const EdgeInsets.only(
              left: _cardInset, bottom: AppSpacing.spaceLg),
          child: Semantics(
            header: true,
            child: Text(
              title,
              key: DiscoverBody.titleKey,
              style: TextStyle(
                color: AppColorScheme.onSurface,
                fontSize: compact ? 34 : 40,
                fontWeight: FontWeight.w700,
                height: 1.1,
              ),
            ),
          ),
        ),
        for (final (i, list) in shown.indexed)
          _row(context, list, autofocusFirst: i == 0),
      ],
    );
  }

  /// Each card's own side padding, which the row title shares, so a list
  /// padded [_cardInset] short of a margin puts both on that margin.
  static const _cardInset = 8.0;

  static const _cardWidth = 150.0;

  Widget _row(BuildContext context, DiscoverList list, {required bool autofocusFirst}) {
    final state = _lists[list]!;
    final ink = AppColorScheme.onSurface;
    return Padding(
      key: ValueKey('discover-row-${list.wire}'),
      padding: const EdgeInsets.only(bottom: AppSpacing.spaceLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: _cardInset, bottom: 8),
            child: Text(
              DiscoverAccess.titleOf(list),
              style: TextStyle(
                color: ink,
                fontSize: AppTypography.fontSizeXl,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(
            height: _cardWidth * 3 / 2 + 84,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: state.items.length,
              itemBuilder: (context, index) {
                final t = state.items[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: _cardInset),
                  child: MediaCard(
                    key: ValueKey('discover-card-${list.wire}-${t.mediaType}-${t.tmdbId}'),
                    title: t.title,
                    subtitle: discoverCardCaption(t),
                    imageUrl: discoverPosterUrl(t.imageUrl),
                    width: _cardWidth,
                    aspectRatio: 2 / 3,
                    itemType: t.isSeries ? 'Series' : 'Movie',
                    autofocus: autofocusFirst && index == 0,
                    onFocus: () => _maybeLoadMore(list, index),
                    onTap: () => unawaited(_press(list, index)),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
