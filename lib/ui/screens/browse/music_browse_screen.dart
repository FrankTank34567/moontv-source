import 'dart:async';
import 'dart:math' as math;

import '../../widgets/offline_aware_image.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart' show Preference;
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';
import 'package:playback_core/playback_core.dart';
import '../../../data/services/media_server_client_factory.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/services/background_service.dart';
import '../../../data/services/row_data_source.dart';
import '../../../data/viewmodels/music_browse_view_model.dart';
import '../../../preference/user_preferences.dart';
import '../../../ui/mixins/focus_state_mixin.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/platform_detection.dart';
import '../../../util/system_motion.dart';
import '../../../util/viewer_failure_log.dart';
import '../../navigation/destinations.dart';
import '../../theme/app_theme.dart' as app_theme;
import '../../widgets/adaptive/glass_dialog_frame.dart';
import '../../widgets/focus/focus_lift.dart';
import '../../widgets/focus/focusable_toolbar_button.dart';
import '../../widgets/focus/focusable_wrapper.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/fullscreen_backdrop_switcher.dart';
import '../../../l10n/app_localizations.dart';
import '../../util/home_row_title_localizer.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/focus/focus_theme.dart';
import '../../widgets/screen_header.dart';
import '../../widgets/status_banner_pill.dart';
import '../../widgets/top_menu_surface.dart';
import '../../widgets/adaptive/adaptive_layout.dart';

Color get _navyBackground => AppColorScheme.background;

double get _horizontalPadding => PlatformDetection.useMobileUi ? 20.0 : 60.0;
double get _cardSize => PlatformDetection.useMobileUi
    ? 112.0
    : (PlatformDetection.isTV ? 168.0 : 148.0);
const _cardSpacing = 12.0;

/// Padding the music rows put above and below their cards.
const _rowTopPadding = 6.0;
const _rowBottomPadding = 12.0;

/// Padding a card keeps inside that, above and below its own content.
const _cardVerticalPadding = 6.0;

/// The gap between a card's artwork and the title under it.
const _cardTitleGap = 6.0;

/// The two label lines a card draws under its artwork, on the type ladder
/// (16 on Apple TV). The row height below is measured from these, so the
/// row grows with them.
const _cardTitleStyle = TextStyle(
  fontSize: AppTypography.fontSizeSm,
  fontWeight: FontWeight.w500,
  height: 1.1,
);
const _cardSubtitleStyle = TextStyle(
  fontSize: AppTypography.fontSizeXs,
  height: 1.1,
);

/// A type size never under the Apple TV floor ([AppTypography.fontSize2xs]
/// is 16 there).
double _type(double size) =>
    size < AppTypography.fontSize2xs ? AppTypography.fontSize2xs : size;

/// A scroll that Reduce Motion turns into a cut.
Duration _motion(BuildContext context, int milliseconds) =>
    systemReduceMotion(context)
    ? Duration.zero
    : Duration(milliseconds: milliseconds);

/// The key a test measures the screen's floor by.
@visibleForTesting
const musicBrowseGroundKey = ValueKey<String>('music_browse_ground');

/// Slack per line so descenders are not clipped.
const _cardLineSlack = 1.0;

/// The text engine rounds a line box up before it stacks the lines, so a
/// reservation worked out in exact arithmetic comes up short of what the
/// paragraph actually measures. Round the same way, then add the slack.
double _cardLineHeight(TextStyle style, TextScaler scaler) =>
    (scaler.scale(style.fontSize!) * style.height!).ceilToDouble() +
    _cardLineSlack;

/// The height a music row has to be for a card to fit: the paddings, the
/// square artwork, and the two labels under it at the OS text size in force.
///
/// The artwork is sized in logical pixels and the labels in text-scaled ones,
/// so neither number can stand in for the other. Never shorter than the row
/// has always been, so the layout only changes when the text needs the room.
double _musicRowHeight(BuildContext context) {
  final scaler = MediaQuery.textScalerOf(context);
  final labels =
      _cardTitleGap +
      _cardLineHeight(_cardTitleStyle, scaler) +
      _cardLineHeight(_cardSubtitleStyle, scaler);
  return math.max(
    _cardSize + 72,
    _rowTopPadding +
        _rowBottomPadding +
        _cardVerticalPadding * 2 +
        _cardSize +
        labels,
  );
}

/// music library category shown in the chip bar (mobile/TV) and the desktop
/// rail, routing to the matching all-items screen.
class _MusicCategory {
  final IconData icon;
  final String label;
  final String route;
  const _MusicCategory(this.icon, this.label, this.route);
}

List<_MusicCategory> _musicCategories(BuildContext context, String libraryId) {
  final l10n = AppLocalizations.of(context);
  return [
    _MusicCategory(
      Icons.person,
      l10n.artists,
      Destinations.library(libraryId, includeItemTypes: const ['AlbumArtist']),
    ),
    _MusicCategory(
      Icons.album,
      l10n.albums,
      Destinations.library(libraryId, includeItemTypes: const ['MusicAlbum']),
    ),
    _MusicCategory(
      Icons.music_note,
      l10n.songs,
      Destinations.library(libraryId, includeItemTypes: const ['Audio']),
    ),
    _MusicCategory(
      Icons.queue_music,
      l10n.playlists,
      Destinations.library(libraryId, includeItemTypes: const ['Playlist']),
    ),
    _MusicCategory(
      Icons.category,
      l10n.genres,
      Destinations.libraryGenresOf(libraryId),
    ),
    _MusicCategory(
      Icons.favorite,
      l10n.favorites,
      Destinations.library(libraryId, favorites: true),
    ),
  ];
}

class MusicBrowseScreen extends StatefulWidget {
  final String libraryId;

  const MusicBrowseScreen({super.key, required this.libraryId});

  @override
  State<MusicBrowseScreen> createState() => _MusicBrowseScreenState();
}

class _MusicBrowseScreenState extends State<MusicBrowseScreen> {
  late final MusicBrowseViewModel _vm;
  final _backgroundService = GetIt.instance<BackgroundService>();
  final _prefs = GetIt.instance<UserPreferences>();
  StreamSubscription<String?>? _backgroundSub;
  String? _backdropUrl;
  Timer? _backdropDebounce;
  bool _initialBackdropApplied = false;

  @override
  void initState() {
    super.initState();
    _vm = MusicBrowseViewModel(
      libraryId: widget.libraryId,
      dataSource: GetIt.instance<RowDataSource>(),
      client: GetIt.instance<MediaServerClient>(),
    );
    _vm.addListener(_onChanged);
    _vm.load();
    _backgroundSub = _backgroundService.backgroundStream.listen((url) {
      if (mounted) setState(() => _backdropUrl = url);
    });
    _prefs.addListener(_onChanged);
  }

  @override
  void dispose() {
    _backgroundSub?.cancel();
    _backdropDebounce?.cancel();
    _vm.removeListener(_onChanged);
    _prefs.removeListener(_onChanged);
    _vm.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (!mounted) return;
    // Seed the backdrop from this library's own featured item once it loads,
    // instead of inheriting whatever the previous screen left in the shared
    // service. Focus and hover take over from here.
    if (!_initialBackdropApplied) {
      final featured = _vm.featuredItem;
      if (featured != null) {
        _initialBackdropApplied = true;
        _backgroundService.setBackground(featured);
      }
    }
    setState(() {});
  }

  void _onItemFocused(AggregatedItem item) {
    _vm.setFocusedItem(item);
    _setBackdrop(item);
  }

  // Debounced so sweeping the mouse or holding a d-pad direction across cards
  // doesnt thrash the shared background service with every card in between.
  void _setBackdrop(AggregatedItem item) {
    _backdropDebounce?.cancel();
    _backdropDebounce = Timer(const Duration(milliseconds: 250), () {
      if (!mounted) return;
      _backgroundService.setBackground(item);
    });
  }

  void _onItemTap(AggregatedItem item) {
    if (item.type == 'Audio') {
      unawaited(playMusicTrackDirectly(context, item));
      return;
    }
    context.push(Destinations.item(item.id, serverId: item.serverId));
  }

  void _showFilterDialog(BuildContext context) {
    OverlaySheetController.show<void>(
      context,
      builder: (sheetContext) => _MusicRowVisibilityDialog(
        libraryName: _vm.libraryName,
        // The sheet can report a saved choice after Back has closed this
        // screen too, and its view model is disposed by then.
        onChanged: () {
          if (mounted) _vm.load();
        },
      ),
    );
  }

  VoidCallback? _seeAllForRow(String rowId) {
    String? route;
    if (rowId.startsWith('musicalbum_')) {
      route = Destinations.library(
        widget.libraryId,
        includeItemTypes: const ['MusicAlbum'],
      );
    } else if (rowId.startsWith('albumartist_')) {
      route = Destinations.library(
        widget.libraryId,
        includeItemTypes: const ['AlbumArtist'],
      );
    } else if (rowId.startsWith('musicartist_')) {
      route = Destinations.library(
        widget.libraryId,
        includeItemTypes: const ['MusicArtist'],
      );
    } else if (rowId == 'playlists') {
      route = Destinations.library(
        widget.libraryId,
        includeItemTypes: const ['Playlist'],
      );
    } else if (rowId.startsWith('favorites_')) {
      // The row itself only holds albums, so keep the same shape behind See All.
      route = Destinations.library(
        widget.libraryId,
        includeItemTypes: const ['MusicAlbum'],
        favorites: true,
      );
    }
    if (route == null) return null;
    final target = route;
    return () => context.push(target);
  }

  @override
  Widget build(BuildContext context) => RequestInitialFocus(
    // THE MAIN MENU. the owner, 2026-09-25: every library screen gets the home bar
    // at the top in place of its exit control. On the television the pill is
    // drawn at rest by the [TopMenuBar] at the top of [_MusicHeader], where
    // the home glyph used to lead the button row; elsewhere it is the
    // pull-down on a dead-end Up, which this screen had no answer to before.
    child: TopMenuSurface(
      docked: TopMenuSurface.docksOnThisDevice,
      // A music library is a library, so the Libraries entry belongs in the
      // menu whatever a cold memo says. See [NavAvailabilityMemo].
      knownHasLibraries: true,
      child: _buildContent(context),
    ),
  );

  Widget _buildContent(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isMobile = PlatformDetection.useMobileUi;
    final isDesktop = PlatformDetection.useDesktopUi;
    final hideBackdrops = _prefs.get(UserPreferences.hideBackdropsInLibraries);
    final hasBackdrop = !isMobile && !hideBackdrops && _backdropUrl != null;
    return Scaffold(
      backgroundColor: _navyBackground,
      body: Stack(
        children: [
          if (hasBackdrop)
            Positioned.fill(
              child: FullscreenBackdropSwitcher(
                imageUrl: _backdropUrl!,
                duration: BackgroundService.transitionDuration,
              ),
            ),
          // The floor (S): solid under Reduce Transparency, deeper under
          // Increase Contrast.
          Positioned.fill(
            child: ColoredBox(
              key: musicBrowseGroundKey,
              color: app_theme.AppTheme.modalBarrierColor(
                scrim: _navyBackground.withAlpha(hasBackdrop ? 140 : 191),
              ),
            ),
          ),
          Row(
            children: [
              if (isDesktop)
                _MusicCategoryRail(
                  libraryId: widget.libraryId,
                  libraryName: _vm.libraryName,
                ),
              Expanded(
                child: Column(
            children: [
              _MusicHeader(
                libraryName: _vm.libraryName,
                focusedItem: _vm.focusedItem,
                vm: _vm,
                onFilterTap: () => _showFilterDialog(context),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: _vm.isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                          color: AppColorScheme.accent,
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: _vm.refresh,
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final screenHeight = MediaQuery.of(context).size.height;
                            final bottomPadding = screenHeight > 0 ? screenHeight / 2 : 400.0;
                            return ListView.builder(
                              padding: EdgeInsets.only(top: 24, bottom: bottomPadding),
                              itemCount: _vm.rows.length + 1,
                              itemBuilder: (context, index) {
                                if (index == 0) {
                                  final featured = _vm.featuredItem;
                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (featured != null)
                                        _MusicHero(
                                          key: ValueKey('hero_${featured.id}'),
                                          item: featured,
                                          imageUrl: _vm.getMusicImageUrl(featured),
                                          subtitle: _vm.getMusicSubtitle(featured),
                                          onFocused: () => _onItemFocused(featured),
                                          onHover: () => _setBackdrop(featured),
                                        ),
                                      if (!isDesktop)
                                        _MusicCategoryBar(
                                          key: const ValueKey('category_bar'),
                                          libraryId: widget.libraryId,
                                        ),
                                    ],
                                  );
                                }
                                final row = _vm.rows[index - 1];
                                return _MusicItemRow(
                                  key: ValueKey(row.id),
                                  title: localizeHomeRowTitle(
                                    row: row,
                                    l10n: l10n,
                                  ),
                                  items: row.items,
                                  imageApi: _vm.imageApi,
                                  getSubtitle: _vm.getMusicSubtitle,
                                  getImageUrl: _vm.getMusicImageUrl,
                                  onFocused: _onItemFocused,
                                  onHovered: _setBackdrop,
                                  onTap: _onItemTap,
                                  onLoadMore: () => _vm.loadMoreForRow(index - 1),
                                  onSeeAll: _seeAllForRow(row.id),
                                );
                              },
                            );
                          },
                        ),
                      ),
              ),
            ],
          ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MusicHeader extends StatelessWidget {
  final String libraryName;
  final AggregatedItem? focusedItem;
  final MusicBrowseViewModel vm;
  final VoidCallback onFilterTap;

  const _MusicHeader({
    required this.libraryName,
    this.focusedItem,
    required this.vm,
    required this.onFilterTap,
  });

  String? _getHeaderSubtitle(AggregatedItem item, MusicBrowseViewModel vm) {
    final sub = vm.getMusicSubtitle(item);
    final year = item.productionYear;
    if (item.type == 'MusicAlbum' || item.type == 'Audio') {
      if (sub.isNotEmpty && year != null) {
        return '$sub ($year)';
      } else if (sub.isNotEmpty) {
        return sub;
      } else if (year != null) {
        return '$year';
      }
      return null;
    }
    if (sub.isNotEmpty) return sub;
    if (year != null) return '$year';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    // On the television the title is the app's one screen header (UI
    // consistency audit item 21), and the rest of this header starts where
    // that one ends.
    final family = ScreenHeader.appliesHere;
    final topPad = family ? 0.0 : MediaQuery.of(context).padding.top + 8;
    final header = Padding(
      padding: EdgeInsets.fromLTRB(
        _horizontalPadding,
        topPad,
        _horizontalPadding,
        4,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // The desktop rail already shows the library title.
          if (!family && !PlatformDetection.useDesktopUi) ...[
            Center(
              child: Text(
                libraryName,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w300,
                  color: AppColorScheme.onSurface,
                ),
              ),
            ),
            const SizedBox(height: 6),
          ],
          Row(
            children: [
              // No home glyph on the television: the home bar above the
              // header is the way out (see the surface in the screen's build).
              if (!PlatformDetection.isTV) ...[
                FocusableToolbarButton(
                  icon: Icons.home,
                  size: 52,
                  iconSize: 28,
                  variant: ToolbarButtonVariant.translucent,
                  scaleOnFocus:
                      GetIt.instance<UserPreferences>().get(
                        UserPreferences.cardFocusExpansion,
                      )
                      ? FocusTheme.scale
                      : 1.0,
                  onTap: () => context.go(Destinations.home),
                ),
                const SizedBox(width: 12),
              ],
              FocusableToolbarButton(
                icon: Icons.filter_alt,
                size: 52,
                iconSize: 28,
                variant: ToolbarButtonVariant.translucent,
                scaleOnFocus:
                    GetIt.instance<UserPreferences>().get(
                      UserPreferences.cardFocusExpansion,
                    )
                    ? FocusTheme.scale
                    : 1.0,
                onTap: onFilterTap,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SizedBox(
                  // Two lines at the viewer's text size, never shorter than
                  // the 56 it always was.
                  height: math.max(
                    56.0,
                    (MediaQuery.textScalerOf(context).scale(20) +
                                MediaQuery.textScalerOf(
                                  context,
                                ).scale(AppTypography.fontSizeSm)) *
                            1.1 +
                        4,
                  ),
                  child: focusedItem != null
                      ? Builder(
                          builder: (context) {
                            final subtitle = _getHeaderSubtitle(focusedItem!, vm);
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  focusedItem!.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    height: 1.1,
                                    color: AppColorScheme.onSurface,
                                  ),
                                ),
                                if (subtitle != null)
                                  Text(
                                    subtitle,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: AppTypography.fontSizeSm,
                                      height: 1.1,
                                      color: AppColorScheme.onSurface.withAlpha(179),
                                    ),
                                  ),
                              ],
                            );
                          }
                        )
                      : const SizedBox.shrink(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
    // The home bar first, at the very top, so its pill sits where the home
    // screen's does, and on the television the title row under it. The bar
    // draws nothing off a docked surface.
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (family)
          ScreenHeader(title: libraryName)
        else
          const TopMenuBar(),
        header,
      ],
    );
  }
}

/// Featured/resume hero at the top of the library: large album art, name and
/// subtitle, with a Play affordance. Focusable for D-pad; tapping (or Play)
/// opens the item detail, which already owns playback.
class _MusicHero extends StatefulWidget {
  final AggregatedItem item;
  final String? imageUrl;
  final String subtitle;
  final VoidCallback onFocused;
  final VoidCallback? onHover;

  const _MusicHero({
    super.key,
    required this.item,
    required this.imageUrl,
    required this.subtitle,
    required this.onFocused,
    this.onHover,
  });

  @override
  State<_MusicHero> createState() => _MusicHeroState();
}

class _MusicHeroState extends State<_MusicHero> with FocusStateMixin {
  void _open({bool play = true}) {
    if (widget.item.type == 'Audio') {
      unawaited(playMusicTrackDirectly(context, widget.item));
      return;
    }
    context.push(
      Destinations.item(
        widget.item.id,
        serverId: widget.item.serverId,
        autoPlay: play,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = AdaptiveLayout.phoneSized(context);
    final height = isMobile ? 108.0 : (PlatformDetection.isTV ? 220.0 : 168.0);
    const radius = 16.0;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        _horizontalPadding,
        isMobile ? 4 : 8,
        _horizontalPadding,
        isMobile ? 8 : 12,
      ),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) {
          setHovered(true);
          widget.onHover?.call();
        },
        onExit: (_) => setHovered(false),
        child: Focus(
          onFocusChange: (hasFocus) {
            setFocused(hasFocus);
            if (hasFocus) widget.onFocused();
          },
          onKeyEvent: (_, event) {
            if (isActivateKey(event)) {
              _open();
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: GestureDetector(
            onTap: () => _open(),
            // Lift and light, the viewer's ring only when it is wanted. It
            // was an accent glow and a ring on every focus, with no lift. The
            // hero is nearly as wide as the screen, so it lifts only a
            // little; the light is what carries focus on it.
            child: FocusLift(
              focused: showFocusBorder,
              radius: radius,
              maxGrowth: 12,
              child: Container(
              height: height,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: AppRadius.circular(radius),
                color: AppColorScheme.onSurface.withAlpha(18),
              ),
              child: Row(
                children: [
                  AspectRatio(
                    aspectRatio: 1,
                    child: widget.imageUrl != null
                        ? OfflineAwareImage(
                            imageUrl: widget.imageUrl!,
                            fit: BoxFit.cover,
                            errorWidget: (_, _, _) => _heroArtPlaceholder(),
                          )
                        : _heroArtPlaceholder(),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 14 : 24,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'JUMP BACK IN',
                            style: TextStyle(
                              fontSize: AppTypography.fontSizeXs,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.2,
                              color: AppColorScheme.accent,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.item.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: isMobile ? 18 : 24,
                              fontWeight: FontWeight.w800,
                              color: AppColorScheme.onSurface,
                            ),
                          ),
                          if (widget.subtitle.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              widget.subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: isMobile ? 13 : _type(15),
                                color: AppColorScheme.onSurface.withAlpha(179),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: isMobile ? 14 : 24),
                    child: GestureDetector(
                      onTap: () => _open(play: true),
                      child: Container(
                        width: isMobile ? 40 : 52,
                        height: isMobile ? 40 : 52,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColorScheme.accent,
                        ),
                        child: Icon(
                          Icons.play_arrow_rounded,
                          color: AppColorScheme.onAccent,
                          size: isMobile ? 26 : 32,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _heroArtPlaceholder() => Container(
    color: AppColorScheme.onSurface.withAlpha(20),
    child: Center(
      child: Icon(
        Icons.album,
        size: 40,
        color: AppColorScheme.onSurface.withAlpha(51),
      ),
    ),
  );
}

/// Horizontal category chips (mobile / TV) under the hero.
class _MusicCategoryBar extends StatefulWidget {
  final String libraryId;
  const _MusicCategoryBar({super.key, required this.libraryId});

  @override
  State<_MusicCategoryBar> createState() => _MusicCategoryBarState();
}

class _MusicCategoryBarState extends State<_MusicCategoryBar>
    with AutomaticKeepAliveClientMixin {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  void _ensureVisible(bool isFirst) {
    if (!mounted) return;
    Scrollable.ensureVisible(
      context,
      alignment: 0.5,
      duration: _motion(context, 240),
      curve: Curves.easeInOut,
    );
    if (isFirst && _scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: _motion(context, 240),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final categories = _musicCategories(context, widget.libraryId);
    return SizedBox(
      // A button at the viewer's text size and the Apple TV floor, never
      // shorter than the 56 it always was.
      height: math.max(56.0, _CategoryButton.heightFor(context) + 14),
      child: ListView.separated(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: EdgeInsets.fromLTRB(_horizontalPadding, 6, _horizontalPadding, 8),
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final c = categories[i];
          return _CategoryButton(
            icon: c.icon,
            label: c.label,
            isFirst: i == 0,
            isLast: i == categories.length - 1,
            onFocused: () => _ensureVisible(i == 0),
            onTap: () => context.push(c.route),
          );
        },
      ),
    );
  }
}

/// Vertical category rail shown on the left of the desktop layout.
class _MusicCategoryRail extends StatelessWidget {
  final String libraryId;
  final String libraryName;
  const _MusicCategoryRail({
    required this.libraryId,
    required this.libraryName,
  });

  @override
  Widget build(BuildContext context) {
    final categories = _musicCategories(context, libraryId);
    final title = libraryName.isEmpty
        ? AppLocalizations.of(context).music
        : libraryName;
    return Container(
      width: 244,
      color: AppColorScheme.onSurface.withAlpha(12),
      child: SafeArea(
        right: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 24, 20, 18),
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColorScheme.onSurface,
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: categories.length,
                separatorBuilder: (_, _) => const SizedBox(height: 4),
                itemBuilder: (context, i) {
                  final c = categories[i];
                  return _CategoryButton(
                    icon: c.icon,
                    label: c.label,
                    vertical: true,
                    onTap: () => context.push(c.route),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A focusable category control rendered either as a horizontal pill (chip
/// bar) or a full-width tile (desktop rail)
class _CategoryButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final VoidCallback? onFocused;
  final bool isFirst;
  final bool isLast;
  final bool vertical;

  const _CategoryButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.onFocused,
    this.isFirst = false,
    this.isLast = false,
    this.vertical = false,
  });

  static double get _fontSize => _type(15);

  /// The horizontal pill's height at the viewer's text size.
  static double heightFor(BuildContext context) => math.max(
    20.0,
    (MediaQuery.textScalerOf(context).scale(_fontSize) * 1.25).ceilToDouble(),
  ) +
      20;

  @override
  State<_CategoryButton> createState() => _CategoryButtonState();
}

class _CategoryButtonState extends State<_CategoryButton> with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final active = showFocusBorder;
    // The label stays in the theme's own colour. Focus used to fill the
    // pill with the accent and turn its words to the accent's ink, with an
    // accent glow and no lift; it is now lift and light, with the viewer's
    // ring only when it is wanted.
    final fg = active
        ? AppColorScheme.onSurface
        : AppColorScheme.onSurface.withAlpha(220);
    final radius = widget.vertical ? 12.0 : 22.0;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        onFocusChange: (hasFocus) {
          setFocused(hasFocus);
          if (hasFocus) widget.onFocused?.call();
        },
        onKeyEvent: (_, event) {
          if (isActivateKey(event)) {
            widget.onTap();
            return KeyEventResult.handled;
          }
          if (event.isActionable && !widget.vertical) {
            if (widget.isFirst && event.logicalKey.isLeftKey) {
              return KeyEventResult.handled;
            }
            if (widget.isLast && event.logicalKey.isRightKey) {
              return KeyEventResult.handled;
            }
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: widget.onTap,
          child: FocusLift(
            focused: active,
            radius: radius,
            // A rail row is as wide as the rail; it lifts only as far as its
            // margin.
            maxGrowth: widget.vertical ? 12 : null,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: widget.vertical ? 16 : 18,
                vertical: widget.vertical ? 12 : 10,
              ),
              decoration: BoxDecoration(
                color: widget.vertical
                    ? Colors.transparent
                    : AppColorScheme.onSurface.withAlpha(22),
                borderRadius: AppRadius.circular(radius),
              ),
              child: Row(
                mainAxisSize: widget.vertical
                    ? MainAxisSize.max
                    : MainAxisSize.min,
                children: [
                  Icon(widget.icon, size: 20, color: fg),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      widget.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: _CategoryButton._fontSize,
                        fontWeight: FontWeight.w700,
                        color: fg,
                      ),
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

class _MusicItemRow extends StatefulWidget {
  final String title;
  final List<AggregatedItem> items;
  final ImageApi imageApi;
  final String Function(AggregatedItem) getSubtitle;
  final String? Function(AggregatedItem) getImageUrl;
  final ValueChanged<AggregatedItem> onFocused;
  final ValueChanged<AggregatedItem>? onHovered;
  final ValueChanged<AggregatedItem> onTap;
  final VoidCallback? onLoadMore;
  final VoidCallback? onSeeAll;

  const _MusicItemRow({
    super.key,
    required this.title,
    required this.items,
    required this.imageApi,
    required this.getSubtitle,
    required this.getImageUrl,
    required this.onFocused,
    this.onHovered,
    required this.onTap,
    this.onLoadMore,
    this.onSeeAll,
  });

  @override
  State<_MusicItemRow> createState() => _MusicItemRowState();
}

class _MusicItemRowState extends State<_MusicItemRow> with AutomaticKeepAliveClientMixin {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  void _onCardFocused(AggregatedItem item, bool isFirst) {
    widget.onFocused(item);
    if (mounted) {
      Scrollable.ensureVisible(
        context,
        alignment: 0.5,
        duration: _motion(context, 240),
        curve: Curves.easeInOut,
      );
      if (isFirst && _scrollController.hasClients) {
        _scrollController.animateTo(
          0,
          duration: _motion(context, 240),
          curve: Curves.easeInOut,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    if (widget.items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            _horizontalPadding,
            16,
            _horizontalPadding,
            8,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColorScheme.onSurface,
                  ),
                ),
              ),
              // A bare GestureDetector here was a dead control on a
              // television: nothing in the row but the cards could take
              // focus, so "See All" could be seen and read but never
              // reached, and the only way past the row was holding Right
              // through every card in it.
              if (widget.onSeeAll != null)
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  // Lift and light like every other control, the viewer's
                  // ring only when it is wanted (it was a tint with no
                  // lift).
                  child: FocusableWrapper(
                    onSelect: widget.onSeeAll,
                    borderRadius: 8,
                    autoScroll: true,
                    scrollAlignment: 0.0,
                    semanticLabel:
                        '${AppLocalizations.of(context).seeAll} ${widget.title}',
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      child: Text(
                        '${AppLocalizations.of(context).seeAll} ›',
                        style: TextStyle(
                          fontSize: AppTypography.fontSizeSm,
                          fontWeight: FontWeight.w600,
                          color: AppColorScheme.accent,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        SizedBox(
          height: _musicRowHeight(context),
          child: ListView.separated(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            padding: EdgeInsets.fromLTRB(
              _horizontalPadding,
              _rowTopPadding,
              _horizontalPadding,
              _rowBottomPadding,
            ),
            itemCount: widget.items.length,
            separatorBuilder: (_, _) => const SizedBox(width: _cardSpacing),
            itemBuilder: (_, i) {
              final item = widget.items[i];
              final isFirst = i == 0;
              return _MusicSquareCard(
                title: item.name,
                subtitle: widget.getSubtitle(item),
                imageUrl: widget.getImageUrl(item),
                isCircular:
                    item.type == 'MusicArtist' || item.type == 'AlbumArtist',
                onFocus: () {
                  _onCardFocused(item, isFirst);
                  if (i >= widget.items.length - 8) {
                    widget.onLoadMore?.call();
                  }
                },
                onHover: () => widget.onHovered?.call(item),
                onTap: () => widget.onTap(item),
                isFirst: isFirst,
                isLast: i == widget.items.length - 1,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _MusicSquareCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String? imageUrl;
  final VoidCallback? onFocus;
  final VoidCallback? onHover;
  final VoidCallback? onTap;
  final bool isFirst;
  final bool isLast;
  final bool isCircular;

  const _MusicSquareCard({
    required this.title,
    required this.subtitle,
    this.imageUrl,
    this.onFocus,
    this.onHover,
    this.onTap,
    this.isFirst = false,
    this.isLast = false,
    this.isCircular = false,
  });

  @override
  State<_MusicSquareCard> createState() => _MusicSquareCardState();
}

class _MusicSquareCardState extends State<_MusicSquareCard>
    with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final cardExpansion = GetIt.instance<UserPreferences>().get(
      UserPreferences.cardFocusExpansion,
    );
    final imgRadius = widget.isCircular ? _cardSize / 2 : 12.0;

    return SizedBox(
      width: _cardSize,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) {
          setHovered(true);
          widget.onHover?.call();
        },
        onExit: (_) => setHovered(false),
        child: Focus(
          onFocusChange: (hasFocus) {
            setFocused(hasFocus);
            if (hasFocus) widget.onFocus?.call();
          },
          onKeyEvent: (_, event) {
            if (isActivateKey(event)) {
              widget.onTap?.call();
              return KeyEventResult.handled;
            }
            if (event.isActionable) {
              if (widget.isFirst && event.logicalKey.isLeftKey) {
                return KeyEventResult.handled;
              }
              if (widget.isLast && event.logicalKey.isRightKey) {
                return KeyEventResult.handled;
              }
            }
            return KeyEventResult.ignored;
          },
          child: GestureDetector(
            onTap: widget.onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: _cardVerticalPadding,
              ),
              child: Column(
                crossAxisAlignment: widget.isCircular
                    ? CrossAxisAlignment.center
                    : CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // The artwork lifts and lights the way a focused poster
                  // does, with the viewer's ring only when it is wanted. It
                  // used to take its own 1.08 at a fixed 150 ms, an accent
                  // glow and a ring on every focus. Card Focus Expansion off
                  // keeps it at its own size.
                  FocusLift(
                    focused: showFocusBorder,
                    card: true,
                    radius: imgRadius,
                    maxGrowth: cardExpansion ? null : 0,
                    child: ClipRRect(
                      borderRadius: AppRadius.circular(imgRadius),
                      child: Container(
                        width: _cardSize,
                        height: _cardSize,
                        color: AppColorScheme.onSurface.withAlpha(15),
                        child: widget.imageUrl != null
                            ? OfflineAwareImage(
                                imageUrl: widget.imageUrl!,
                                fit: BoxFit.cover,
                                fadeInDuration: const Duration(
                                  milliseconds: 200,
                                ),
                                errorWidget: (_, _, _) => _albumPlaceholder(),
                              )
                            : _albumPlaceholder(),
                      ),
                    ),
                  ),
                  const SizedBox(height: _cardTitleGap),
                  // The row reserves exactly these two lines. Flexible is
                  // the backstop: if a font ever measures taller than the
                  // reservation the labels give up their slack instead of
                  // painting an overflow stripe.
                  Flexible(
                    child: Text(
                      widget.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: _cardTitleStyle.copyWith(
                        color: AppColorScheme.onSurface,
                      ),
                    ),
                  ),
                  Flexible(
                    child: Text(
                      widget.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: _cardSubtitleStyle.copyWith(
                        color: AppColorScheme.onSurface.withAlpha(128),
                      ),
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

  Widget _albumPlaceholder() {
    return Center(
      child: Icon(
        Icons.album,
        size: 48,
        color: AppColorScheme.onSurface.withAlpha(51),
      ),
    );
  }
}

class _MusicRowVisibilityDialog extends StatefulWidget {
  final String libraryName;
  final VoidCallback onChanged;

  const _MusicRowVisibilityDialog({
    required this.libraryName,
    required this.onChanged,
  });

  @override
  State<_MusicRowVisibilityDialog> createState() => _MusicRowVisibilityDialogState();
}

class _MusicRowVisibilityDialogState extends State<_MusicRowVisibilityDialog> {
  final _prefs = GetIt.instance<UserPreferences>();
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Stores one choice, redraws the ticks and tells the screen.
  ///
  /// The write is awaited, and Back can close the sheet before it lands; a
  /// setState then would be on a State that is gone. The screen is still told
  /// either way, because the choice was saved and its rows have to follow it.
  Future<void> _save<T>(Preference<T> pref, T value) async {
    await _prefs.set(pref, value);
    if (mounted) setState(() {});
    widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final onSurface = AppColorScheme.onSurface;
    final accent = AppColorScheme.accent;
    final dividerColor = onSurface.withValues(alpha: 0.12);
    final dialogWidth = (MediaQuery.sizeOf(context).width - 32).clamp(280.0, 380.0);

    final sortOpt = _prefs.get(UserPreferences.audioSortOption);

    final showLatest = _prefs.get(UserPreferences.displayAudioLatest);
    final showLastPlayed = _prefs.get(UserPreferences.displayAudioLastPlayed);
    final showFavorites = _prefs.get(UserPreferences.displayAudioFavorites);
    final showPlaylists = _prefs.get(UserPreferences.displayAudioPlaylists);
    final showAlbumArtists = _prefs.get(UserPreferences.displayAudioAlbumArtists);
    final showArtists = _prefs.get(UserPreferences.displayAudioArtists);
    final showAlbums = _prefs.get(UserPreferences.displayAudioAlbums);

    // The app's glass dialog shell (it was a flat surface at 92%).
    return GlassDialogFrame(
      padding: EdgeInsets.zero,
      child: SizedBox(
        width: dialogWidth,
        child: ListView(
          controller: _scrollController,
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(vertical: 20),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Text(
                l10n.sortAndFilter,
                style: TextStyle(
                  fontSize: AppTypography.fontSizeXl,
                  fontWeight: FontWeight.w600,
                  color: onSurface,
                ),
              ),
            ),
            Divider(color: dividerColor),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Text(
                l10n.sortBy,
                style: TextStyle(
                  fontSize: AppTypography.fontSizeSm,
                  fontWeight: FontWeight.w600,
                  color: accent,
                ),
              ),
            ),
            _DialogCheckboxTile(
              label: l10n.librarySortName,
              checked: sortOpt == 'name',
              isRadio: true,
              autofocus: true,
              onFocused: () {
                if (_scrollController.hasClients) {
                  _scrollController.animateTo(
                    0.0,
                    duration: _motion(context, 150),
                    curve: Curves.easeOut,
                  );
                }
              },
              onChanged: (val) async {
                if (val) {
                  await _save(UserPreferences.audioSortOption, 'name');
                }
              },
            ),
            _DialogCheckboxTile(
              label: l10n.musicSortReleaseYear,
              checked: sortOpt == 'release_year',
              isRadio: true,
              onChanged: (val) async {
                if (val) {
                  await _save(UserPreferences.audioSortOption, 'release_year');
                }
              },
            ),
            _DialogCheckboxTile(
              label: l10n.musicSortDateAddedToLibrary,
              checked: sortOpt == 'date_added',
              isRadio: true,
              onChanged: (val) async {
                if (val) {
                  await _save(UserPreferences.audioSortOption, 'date_added');
                }
              },
            ),
            Divider(color: dividerColor),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Text(
                l10n.musicRowVisibility,
                style: TextStyle(
                  fontSize: AppTypography.fontSizeSm,
                  fontWeight: FontWeight.w600,
                  color: accent,
                ),
              ),
            ),
            _DialogCheckboxTile(
              label: l10n.latestLibraryName(widget.libraryName),
              checked: showLatest,
              onChanged: (val) async {
                await _save(UserPreferences.displayAudioLatest, val);
              },
            ),
            _DialogCheckboxTile(
              label: l10n.lastPlayed,
              checked: showLastPlayed,
              onChanged: (val) async {
                await _save(UserPreferences.displayAudioLastPlayed, val);
              },
            ),
            _DialogCheckboxTile(
              label: l10n.favorites,
              checked: showFavorites,
              onChanged: (val) async {
                await _save(UserPreferences.displayAudioFavorites, val);
              },
            ),
            _DialogCheckboxTile(
              label: l10n.playlists,
              checked: showPlaylists,
              onChanged: (val) async {
                await _save(UserPreferences.displayAudioPlaylists, val);
              },
            ),
            _DialogCheckboxTile(
              label: l10n.albumArtists,
              checked: showAlbumArtists,
              onChanged: (val) async {
                await _save(UserPreferences.displayAudioAlbumArtists, val);
              },
            ),
            _DialogCheckboxTile(
              label: l10n.artists,
              checked: showArtists,
              onChanged: (val) async {
                await _save(UserPreferences.displayAudioArtists, val);
              },
            ),
            _DialogCheckboxTile(
              label: l10n.albums,
              checked: showAlbums,
              onChanged: (val) async {
                await _save(UserPreferences.displayAudioAlbums, val);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DialogCheckboxTile extends StatefulWidget {
  final String label;
  final bool checked;
  final ValueChanged<bool> onChanged;
  final bool autofocus;
  final bool isRadio;
  final VoidCallback? onFocused;

  const _DialogCheckboxTile({
    required this.label,
    required this.checked,
    required this.onChanged,
    this.autofocus = false,
    this.isRadio = false,
    this.onFocused,
  });

  @override
  State<_DialogCheckboxTile> createState() => _DialogCheckboxTileState();
}

class _DialogCheckboxTileState extends State<_DialogCheckboxTile> {
  bool _focused = false;

  /// The row's margin inside the dialog, and how far it may lift past it.
  static const double _inset = 16;

  @override
  Widget build(BuildContext context) {
    final onSurface = AppColorScheme.onSurface;
    final accent = AppColorScheme.accent;
    final onAccent = AppColorScheme.onAccent;

    return Focus(
      autofocus: widget.autofocus,
      onFocusChange: (f) {
        setState(() => _focused = f);
        if (f && widget.onFocused != null) {
          widget.onFocused!();
        }
      },
      onKeyEvent: (node, event) {
        if (isActivateKey(event)) {
          widget.onChanged(!widget.checked);
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: GestureDetector(
        onTap: () => widget.onChanged(!widget.checked),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: _inset, vertical: 4),
          // Lift and light, the viewer's ring only when it is wanted. It was
          // a faint tint, with the ring the one thing a viewer who asked for
          // it got.
          child: FocusLift(
            focused: _focused,
            radius: 8,
            maxGrowth: _inset,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      shape: widget.isRadio
                          ? BoxShape.circle
                          : BoxShape.rectangle,
                      borderRadius: widget.isRadio
                          ? null
                          : AppRadius.circular(4),
                      border: Border.fromBorderSide(
                        ThemeRegistry.active.borders.chipBorder.copyWith(
                          color: widget.checked
                              ? accent
                              : onSurface.withAlpha(128),
                          width: 2,
                        ),
                      ),
                      color: widget.checked ? accent : Colors.transparent,
                    ),
                    child: widget.checked
                        ? Center(
                            child: widget.isRadio
                                ? Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: onAccent,
                                    ),
                                  )
                                : Icon(Icons.check, size: 14, color: onAccent),
                          )
                        : null,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      widget.label,
                      style: TextStyle(
                        fontSize: AppTypography.fontSizeMd,
                        fontWeight: _focused
                            ? FontWeight.w600
                            : FontWeight.normal,
                        color: widget.checked || _focused
                            ? onSurface
                            : onSurface.withAlpha(179),
                      ),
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

/// Plays [item] (with its album as the queue) and opens the player.
@visibleForTesting
Future<void> playMusicTrackDirectly(
  BuildContext context,
  AggregatedItem item,
) async {
  final navigator = Navigator.of(context, rootNavigator: true);
  final manager = GetIt.instance<PlaybackManager>();
  // The spinner is a route of its own, taken away by name. Back on the remote
  // closes any popup, this one included; a blind pop after that took the
  // music screen away instead, and the player never opened (Fable review
  // 2026-11-29, R-M1).
  final route = DialogRoute<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => const Center(child: CircularProgressIndicator()),
  );
  unawaited(navigator.push(route));
  void dismissLoading() {
    if (route.isActive) navigator.removeRoute(route);
  }

  final albumId =
      item.albumId?.isNotEmpty == true ? item.albumId : item.parentId;

  try {
    var tracks = <AggregatedItem>[item];
    var startIndex = 0;

    if (albumId != null && albumId.isNotEmpty) {
      final factory = GetIt.instance<MediaServerClientFactory>();
      final client = item.serverId.isNotEmpty
          ? factory.getClientIfExists(item.serverId) ??
                GetIt.instance<MediaServerClient>()
          : GetIt.instance<MediaServerClient>();

      final data = await client.itemsApi.getItems(
        parentId: albumId,
        includeItemTypes: const ['Audio'],
        sortBy: 'ParentIndexNumber,IndexNumber,SortName',
        fields: 'PrimaryImageAspectRatio,BasicSyncInfo',
      );

      final loadedTracks = (data['Items'] as List?)
              ?.whereType<Map>()
              .map((raw) => raw.cast<String, dynamic>())
              .where((raw) => raw['Id']?.toString().isNotEmpty == true)
              .map((raw) => AggregatedItem(
                    id: raw['Id'].toString(),
                    serverId: item.serverId,
                    rawData: raw,
                  ))
              .toList() ??
          const <AggregatedItem>[];

      if (loadedTracks.isNotEmpty) {
        tracks = loadedTracks;
        final idx = tracks.indexWhere((t) => t.id == item.id);
        if (idx >= 0) {
          startIndex = idx;
        }
      }
    }

    await manager.playItems(tracks, startIndex: startIndex);
    dismissLoading();
    if (context.mounted) {
      context.push(Destinations.audioPlayer);
    }
  } catch (_) {
    dismissLoading();
    try {
      await manager.playItems([item]);
    } catch (e) {
      // A refusal says something.
      logViewerFailure('Music: playing a track failed', e);
      if (context.mounted) {
        showMessagePill(
          context,
          AppLocalizations.of(context).playbackCouldNotPlay,
        );
      }
      return;
    }
    if (context.mounted) {
      context.push(Destinations.audioPlayer);
    }
  }
}
