import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart' show Ticker;
import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:flutter/services.dart';
import 'package:flutter_tvos/flutter_tvos.dart'
    show TvRemoteController, TvRemoteTouchEvent, TvRemoteTouchPhase;
import 'package:moonfin_design/moonfin_design.dart';

import 'new_arrival_badge.dart';
import 'seerr/seerr_media_type_badge.dart';
import '../../l10n/app_localizations.dart';
import '../../preference/preference_constants.dart';
import '../../util/platform_detection.dart';
import '../../util/system_motion.dart';
import '../../util/focus/dpad_keys.dart';
import '../../util/focus/key_event_utils.dart';
import 'bounded_network_image.dart';
import 'focus/focus_theme.dart';
import 'marquee_text.dart';
import 'seerr/seerr_status_dot.dart';
import '../mixins/focus_state_mixin.dart';
import 'adaptive/adaptive_layout.dart';
import 'item_status_dot.dart';
import 'whole_picture.dart';

class MediaCard extends StatefulWidget {
  /// How long a card waits for artwork before it stops drawing a blank tile
  /// and says so instead.
  ///
  /// The number is chosen to sit ABOVE every bound the fetch itself has, so a
  /// slow-but-working link is never pre-empted: the artwork file service
  /// allows 20s to headers and 20s without bytes, and retries once, so a fetch
  /// that is going to fail on its own reports back inside roughly 40s. This
  /// only fires for a fetch that reports nothing at all -- and even then the
  /// image stays mounted and still replaces the placeholder if it lands.
  ///
  /// On a healthy household LAN a poster answers in single-digit milliseconds
  /// (measured 2026-09-21 against this server: HTTP 200, 3ms, 55KB), so this
  /// is three orders of magnitude of headroom before a viewer ever sees it.
  /// NOT `const`, AND ONLY SO A TEST CAN SHORTEN IT. Left as a plain static
  /// with [debugSetArtworkStallTimeout] as the only intended writer: the
  /// existing coverage of the late-arrival case has to burn 45 seconds of
  /// FAKE time to make this fire, then switch to the real clock for a real
  /// decode, and mixing the two clocks is itself a suspect in why that test
  /// is red. A test that can shorten this runs on one clock throughout.
  static Duration artworkStallTimeout = const Duration(seconds: 45);

  /// Shortens (or restores) the watchdog for a test. Always restore it in a
  /// tearDown: it is process-wide.
  @visibleForTesting
  static void debugSetArtworkStallTimeout(Duration value) {
    artworkStallTimeout = value;
  }

  /// The shipped value, so a test can put it back without hard-coding 45.
  static const Duration defaultArtworkStallTimeout = Duration(seconds: 45);

  /// How much a focused card grows. The scale is centered, so a card paints
  /// half the extra size past each edge of its cell, and a layout that packs
  /// cards against a clip boundary or each other has to leave that much room
  /// or the focused card loses its edges.
  ///
  /// Both numbers come from [FocusElevation] so the card lift and the lift
  /// every other focusable uses are one vocabulary rather than two.
  static double get focusScale => PlatformDetection.isAppleTV
      ? FocusElevation.cardLiftScale
      : FocusElevation.compactCardLiftScale;

  /// How much room to leave beside a card of [extent] so a focused one keeps
  /// its edges.
  ///
  /// Cards paint in the order they are laid out, so the one after the focused
  /// card covers whatever the growth pushed into the gap. Wide artwork grows
  /// by the same fraction of a much larger number, so a gap that suits a
  /// poster does not suit a banner.
  static double focusGap(double extent, {double minimum = 12.0}) =>
      math.max(minimum, extent * (focusScale - 1) / 2);

  /// The gap between the artwork and the title line.
  static const double titleGap = 6.0;

  /// The gap between the title line and whatever sits under it.
  static const double subtitleGap = 2.0;

  /// Slack added to each label line so shadows and descenders are not clipped.
  static const double _lineSlack = 2.0;

  /// Used when the theme's body-small style leaves [TextStyle.height] unset.
  static const double _fallbackLineHeightFactor = 1.2;

  /// The title is drawn one point larger than the theme's body-small style.
  static const double _titleFontBump = 1.0;

  static TextStyle _labelBaseStyle(BuildContext context) =>
      Theme.of(context).textTheme.bodySmall ?? const TextStyle(fontSize: 12);

  /// iPhone and iPad (the owner, 2026-10-05: "the title under each card easier to
  /// read: size, contrast, two lines, no truncation at large text"). A card's
  /// title there is 14 pt semibold (scaled by Dynamic Type) at full contrast,
  /// and wraps to up to three lines, the clamp the touch design allows for
  /// cards (section 3 rule 3): on the iPhone 17 simulator two lines cut
  /// "The Winter Garden" and most episode names. From the accessibility sizes
  /// up the rows become stacks or lists
  /// (AdaptiveLayout.stacksForAccessibilityText), where nothing is clipped.
  /// Television, desktop and Android keep the one-line label.
  static bool _readableLabels(BuildContext context) =>
      AdaptiveLayout.governing(context) != null;

  /// How many lines a card's title may take here.
  static int titleLinesFor(BuildContext context) =>
      _readableLabels(context) ? readableTitleLines : 1;

  static const int readableTitleLines = 3;

  /// Above the 13 pt the label used before, at Apple's footnote-to-
  /// subheadline step for a caption under artwork.
  static const double readableTitleSize = 14;

  static TextStyle _titleBaseStyle(BuildContext context) {
    if (_readableLabels(context)) {
      final body = Theme.of(context).textTheme.bodyMedium ??
          const TextStyle(fontSize: readableTitleSize);
      return body.copyWith(fontSize: readableTitleSize);
    }
    final base = _labelBaseStyle(context);
    return base.copyWith(fontSize: (base.fontSize ?? 12) + _titleFontBump);
  }

  /// The line under the title: on iPhone and iPad at 0.8 opacity (it was
  /// 0.6, under 4.5:1 on the darker grounds), elsewhere as before.
  static double subtitleAlphaFor(BuildContext context) =>
      _readableLabels(context) ? 0.8 : 153 / 255;

  static double _lineHeight(TextStyle style, TextScaler scaler) =>
      scaler.scale(style.fontSize ?? 12) *
          (style.height ?? _fallbackLineHeightFactor) +
      _lineSlack;

  /// Height of everything the card draws below its artwork: the gap above the
  /// title, the title's line box, and -- when [hasSubtitle] -- the gap and the
  /// line box under it.
  ///
  /// A grid that hands a card a fixed cell height has to add this to the image
  /// height, or the card overflows its cell by however much the two
  /// calculations disagree. It reads the same theme style and the same text
  /// scaler the card itself does, so it stays right at any OS text size --
  /// callers must not scale the result again.
  static double labelBlockHeight(
    BuildContext context, {
    required bool hasSubtitle,
  }) {
    final base = _labelBaseStyle(context);
    final scaler = MediaQuery.textScalerOf(context);
    final titleStyle = _titleBaseStyle(context);
    var height =
        titleGap + _lineHeight(titleStyle, scaler) * titleLinesFor(context);
    if (hasSubtitle) {
      height += subtitleGap + _lineHeight(base, scaler);
    }
    return height;
  }

  /// How many lines a card's [reason] may wrap to (HOME-REDESIGN-2026-10-24
  /// section 6: on the phone the reason is the card's second line, "wrapping
  /// to two lines").
  static const int reasonLines = 2;

  /// The [reason] line's key, for tests.
  static const Key reasonKey = ValueKey<String>('media-card-reason');

  /// The room a [reason] needs beyond the one subtitle line
  /// [labelBlockHeight] already keeps: its second line, at the live text
  /// size. A row that may draw a reason adds this to its label reserve.
  static double reasonExtraHeight(BuildContext context) =>
      _lineHeight(_labelBaseStyle(context), MediaQuery.textScalerOf(context)) *
      (reasonLines - 1);

  /// What VoiceOver says for a card: its title, then its subtitle when it
  /// has one (the year, the episode, the channel), as the card shows them.
  /// Empty when the card has no title.
  ///
  /// [status] is the words of the card's status glyph ([statusDot], e.g.
  /// "Recording now"), said after the rest: the Semantics round the card
  /// excludes what the card draws, so without it the glyph that carries the
  /// state in shape and colour would say nothing to VoiceOver, the third
  /// carrier `ItemStatusDot` promises.
  static String semanticLabelFor({
    String? title,
    String? subtitle,
    String? status,
  }) {
    final name = title?.trim() ?? '';
    if (name.isEmpty) return '';
    final more = subtitle?.trim() ?? '';
    final state = status?.trim() ?? '';
    return [name, if (more.isNotEmpty) more, if (state.isNotEmpty) state]
        .join(', ');
  }

  final String? title;
  final String? subtitle;
  final Widget? subtitleWidget;

  /// Why the card is on Home (lib/ui/screens/home/home_reason.dart), drawn
  /// in place of [subtitle] and [subtitleWidget] as the card's second line,
  /// in the subtitle's size at full contrast and semibold, wrapping to
  /// [reasonLines] lines. Only the iPhone and iPad Home pass one; a row that
  /// does keeps [reasonExtraHeight] more room under its cards. Banner cards
  /// draw one inline line and never show it.
  final String? reason;
  final String? imageUrl;
  final double width;
  final double aspectRatio;
  final VoidCallback? onTap;
  final VoidCallback? onPressStart;
  final VoidCallback? onPressEnd;
  final VoidCallback? onFocus;
  final VoidCallback? onFocusLost;
  final VoidCallback? onHoverStart;
  final VoidCallback? onHoverEnd;
  final VoidCallback? onLongPress;

  /// The one status glyph, in the one position: top right of the artwork.
  ///
  /// TIVO-DESIGN-PRINCIPLES.md section 5 is the whole design here. Status on the
  /// box this replaces "lived in four colored dots, no legend needed ... Four
  /// states, one glyph position, zero words required to scan a whole list", and
  /// its rule for this project is "a small, fixed, reused vocabulary of status
  /// dots/colors, three to five, no more, identical everywhere". This is the one
  /// place a card draws one, so every screen that shows cards gets the same
  /// glyph in the same corner meaning the same thing.
  ///
  /// Null is the ordinary state and draws nothing. That is deliberate and is
  /// most of the value: a glyph on everything is a glyph on nothing, and the eye
  /// is meant to go to the exception.
  final ItemStatus? statusDot;
  final bool isFavorite;
  final bool isPlayed;
  final int? unplayedCount;
  final double? playedPercentage;
  final WatchedIndicatorBehavior watchedBehavior;
  final String? itemType;
  final String? seerrMediaType;
  final int? seerrStatus;
  final Color? focusColor;
  final bool cardFocusExpansion;
  final FocusNode? focusNode;
  final KeyEventResult Function(FocusNode, KeyEvent)? onKeyEvent;
  final bool? externalIsFocused;
  final bool autofocus;
  final bool suppressImageFocusBorder;
  final bool suppressFocusGlow;
  final Color? titleColor;
  final Color? subtitleColor;
  final bool isGenreFallback;

  /// A bundled picture to draw when there is no server image, instead of
  /// the item's name in spaced capitals. Used by the My Media row, whose
  /// tiles are libraries: one the server has never given artwork (Live TV
  /// is a virtual view and has none) rendered as text on a gradient, which
  /// on a television reads as an error. The caller chooses it by collection
  /// type; see libraryTileFallbackAsset in home_screen.dart.
  final String? fallbackAsset;

  /// Puts the title and subtitle on one line, which is what the very wide
  /// banner artwork has room for. The caller sets this rather than having the
  /// card guess from [aspectRatio].
  final bool isBanner;

  /// Extra widgets layered over the poster image (inside its clip), e.g.
  /// format badges. Position each with [Positioned].
  final List<Widget> imageOverlays;

  /// Set when an [imageOverlays] entry occupies the top-left corner so the
  /// favorite heart shifts down, like it does for the Seerr badge.
  final bool overlayOccupiesTopLeft;

  /// A title this house requested that has just arrived ([ArrivalMarks]):
  /// a small "New" top left of the artwork ([NewArrivalBadge]), while
  /// nothing of it has been played.
  final bool newBadge;

  /// How the artwork is fitted to the card, or null for the card's own rule
  /// (cover, logos letterboxed). [BoxFit.contain] draws the whole picture at
  /// its own shape on a soft, enlarged copy of itself where it leaves the
  /// card bare, never on a black field: a game's landscape matchup card on a
  /// poster-shaped card (`game_card_art.dart`, `whole_picture.dart`).
  final BoxFit? imageFit;

  const MediaCard({
    super.key,
    this.title,
    this.subtitle,
    this.subtitleWidget,
    this.reason,
    this.imageUrl,
    this.width = 150,
    this.aspectRatio = 2 / 3,
    this.onTap,
    this.onPressStart,
    this.onPressEnd,
    this.onFocus,
    this.onFocusLost,
    this.onHoverStart,
    this.onHoverEnd,
    this.onLongPress,
    this.statusDot,
    this.isFavorite = false,
    this.isPlayed = false,
    this.unplayedCount,
    this.playedPercentage,
    this.watchedBehavior = WatchedIndicatorBehavior.always,
    this.itemType,
    this.seerrMediaType,
    this.seerrStatus,
    this.focusColor,
    this.cardFocusExpansion = true,
    this.focusNode,
    this.onKeyEvent,
    this.externalIsFocused,
    this.autofocus = false,
    this.suppressImageFocusBorder = false,
    this.suppressFocusGlow = false,
    this.titleColor,
    this.subtitleColor,
    this.imageOverlays = const [],
    this.overlayOccupiesTopLeft = false,
    this.isGenreFallback = false,
    this.newBadge = false,
    this.fallbackAsset,
    this.isBanner = false,
    this.imageFit,
  });

  /// The genre name grows with the card, so it reads well both on a poster
  /// and on a focused thumbnail. Long names shrink to fit.
  static const _genreLabelRatio = 14 / 200;
  static const _genreLabelMinSize = 14.0;
  static const _genreLabelMaxSize = 24.0;

  /// The Seerr genre rows draw their own label and call this, so both come out
  /// the same size.
  static double genreLabelFontSize(double cardWidth) =>
      (cardWidth * _genreLabelRatio).clamp(
        _genreLabelMinSize,
        _genreLabelMaxSize,
      );

  /// Letter spacing grows with the text.
  static double genreLabelLetterSpacing(double fontSize) => fontSize * 0.18;

  static IconData iconForType(String? type) {
    switch (type) {
      case 'Folder':
      case 'CollectionFolder':
      case 'UserView':
        return Icons.folder_rounded;
      case 'Series':
        return Icons.tv;
      case 'Season':
        return Icons.format_list_numbered;
      case 'Movie':
        return Icons.movie;
      case 'Episode':
      case 'Video':
      case 'MusicVideo':
        return Icons.play_circle_outline;
      case 'Audio':
        return Icons.music_note;
      case 'MusicAlbum':
        return Icons.album;
      case 'MusicArtist':
      case 'Person':
        return Icons.person;
      case 'Photo':
        return Icons.photo;
      case 'PhotoAlbum':
        return Icons.photo_library;
      case 'BoxSet':
        return Icons.collections_bookmark;
      case 'Playlist':
        return Icons.playlist_play;
      case 'Book':
        return Icons.book;
      case 'AudioBook':
        return Icons.headphones;
      case 'BookSeries':
        return Icons.collections_bookmark;
      default:
        return Icons.movie;
    }
  }

  static double aspectRatioForType(String? type) {
    switch (type) {
      case 'Episode':
      case 'Program':
      case 'Recording':
      case 'Video':
      case 'MusicVideo':
        return 16 / 9;
      case 'MusicAlbum':
      case 'Audio':
      case 'MusicArtist':
      case 'Playlist':
      case 'Person':
        return 1;
      default:
        return 2 / 3;
    }
  }

  @override
  State<MediaCard> createState() => _MediaCardState();
}

class _MediaCardState extends State<MediaCard> with FocusStateMixin {
  final _selectKeyHandler = LongPressSelectKeyHandler();

  @override
  void initState() {
    super.initState();
    _addFocusListener();
  }

  @override
  void didUpdateWidget(covariant MediaCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      _removeFocusListener(oldWidget.focusNode);
      _addFocusListener();
    }
  }

  @override
  void dispose() {
    _removeFocusListener(widget.focusNode);
    _selectKeyHandler.dispose();
    super.dispose();
  }

  void _addFocusListener() {
    widget.focusNode?.addListener(_onFocusNodeChanged);
  }

  void _removeFocusListener(FocusNode? node) {
    node?.removeListener(_onFocusNodeChanged);
  }

  void _onFocusNodeChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  /// Title and subtitle on one line, which is the shape banner artwork wants.
  /// A rich [MediaCard.subtitleWidget] can't be inlined here, so the caller
  /// renders it below instead, the same precedence the taller cards use.
  Widget _bannerLabel({
    required TextStyle titleStyle,
    required TextStyle subtitleStyle,
    required bool showMarquee,
  }) {
    const separator = '  •  ';
    final inlineSubtitle =
        widget.subtitleWidget == null &&
            widget.subtitle != null &&
            widget.subtitle!.isNotEmpty
        ? widget.subtitle
        : null;
    // Both branches share these spans so the subtitle keeps its own style
    // once the card is focused and the text starts scrolling.
    final spans = <InlineSpan>[
      TextSpan(text: widget.title!),
      if (inlineSubtitle != null) ...[
        TextSpan(text: separator, style: subtitleStyle),
        TextSpan(text: inlineSubtitle, style: subtitleStyle),
      ],
    ];
    return showMarquee
        ? MarqueeText(
            text: inlineSubtitle != null
                ? '${widget.title}$separator$inlineSubtitle'
                : widget.title!,
            style: titleStyle,
            spans: spans,
          )
        : Text.rich(
            TextSpan(style: titleStyle, children: spans),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          );
  }

  @override
  Widget build(BuildContext context) {
    final isNeon = ThemeRegistry.active.id == ThemeRegistry.neonPulseId;
    final baseTextStyle = MediaCard._labelBaseStyle(context);
    final readable = MediaCard._readableLabels(context);
    final titleLines = widget.isBanner ? 1 : MediaCard.titleLinesFor(context);
    final subtitleColor =
        widget.subtitleColor ??
        (isNeon
            ? AppColorScheme.onSurface
            : Theme.of(context).colorScheme.onSurface.withValues(
                alpha: MediaCard.subtitleAlphaFor(context),
              ));
    final titleStyle = MediaCard._titleBaseStyle(context).copyWith(
      color:
          widget.titleColor ??
          (isNeon ? AppColorScheme.accent : AppColorScheme.onSurface),
      fontWeight: readable ? FontWeight.w600 : FontWeight.bold,
      shadows: _labelShadows,
    );
    final subtitleStyle = baseTextStyle.copyWith(
      color: subtitleColor,
      shadows: _labelShadows,
    );
    final textScaler = MediaQuery.textScalerOf(context);
    final titleLineHeight = MediaCard._lineHeight(titleStyle, textScaler);
    // How many of its [titleLines] the title fills at [width]: one for a
    // one-line label, otherwise measured the way the Text below lays it out.
    int titleLinesUsed(double width) {
      final title = widget.title;
      if (titleLines <= 1 || title == null || title.isEmpty) return titleLines;
      final painter = TextPainter(
        // The style the Text gets: the inherited default merged with ours.
        text: TextSpan(
          text: title,
          style: DefaultTextStyle.of(context).style.merge(titleStyle),
        ),
        maxLines: titleLines,
        textHeightBehavior: DefaultTextStyle.of(context).textHeightBehavior,
        textDirection: Directionality.maybeOf(context) ?? TextDirection.ltr,
        textScaler: textScaler,
      )..layout(maxWidth: width);
      final used = painter.computeLineMetrics().length;
      painter.dispose();
      return used.clamp(1, titleLines);
    }
    final subtitleLineHeight = MediaCard._lineHeight(subtitleStyle, textScaler);
    // The reason: the subtitle's size, so its lines are the subtitle's line
    // height, at full contrast and semibold, as the television's reason line.
    final reasonStyle = subtitleStyle.copyWith(
      color: AppColorScheme.onSurface,
      fontWeight: FontWeight.w600,
    );
    int linesUsed(String text, TextStyle style, int maxLines, double width) {
      final painter = TextPainter(
        text: TextSpan(
          text: text,
          style: DefaultTextStyle.of(context).style.merge(style),
        ),
        maxLines: maxLines,
        textHeightBehavior: DefaultTextStyle.of(context).textHeightBehavior,
        textDirection: Directionality.maybeOf(context) ?? TextDirection.ltr,
        textScaler: textScaler,
      )..layout(maxWidth: width);
      final used = painter.computeLineMetrics().length;
      painter.dispose();
      return used.clamp(1, maxLines);
    }
    final externallyDriven = widget.externalIsFocused != null;
    final hasNodeFocus = widget.focusNode?.hasFocus ?? false;
    // On a phone or tablet the focus half counts only while a keyboard is in
    // use (FocusTheme.visible); hover is the pointer's own.
    final effectiveFocused = externallyDriven
        ? (FocusTheme.visible(context, widget.externalIsFocused!) || hovered)
        : FocusTheme.visible(context, focused || hasNodeFocus);
    final showMarquee = hovered || effectiveFocused;
    final cardActive =
        widget.cardFocusExpansion &&
        (externallyDriven ? effectiveFocused : showFocusBorder);
    final shownStatus =
        SeerrMediaStatus.hasDot(widget.seerrStatus) ? null : widget.statusDot;
    final reason = widget.isBanner ? null : widget.reason?.trim();
    final hasReason = reason != null && reason.isNotEmpty;
    final semanticLabel = MediaCard.semanticLabelFor(
      title: widget.title,
      // What the card shows as its second line, so VoiceOver reads the
      // reason with the card (HOME-REDESIGN build plan item 7).
      subtitle: hasReason ? reason : widget.subtitle,
      status: shownStatus == null
          ? null
          : ItemStatusDot.labelFor(context, shownStatus),
    );
    final inner = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => widget.onPressStart?.call(),
      onTapUp: (_) => widget.onPressEnd?.call(),
      onTapCancel: widget.onPressEnd,
      onTap: widget.onTap,
      onLongPressStart: (_) {
        widget.onPressEnd?.call();
        widget.onLongPress?.call();
      },
      onSecondaryTap: widget.onLongPress == null
          ? null
          : () => widget.onLongPress!(),
      // Everything the card draws, artwork included, is said once by the
      // Semantics round the card below. With nothing to say there (no title),
      // what the card draws still speaks for itself, as before.
      child: ExcludeSemantics(
        excluding: semanticLabel.isNotEmpty,
        child: RepaintBoundary(
          child: _withTvParallax(
            active: cardActive,
            child: AnimatedScale(
              scale: cardActive ? MediaCard.focusScale : 1.0,
              // The lift still happens under Reduce Motion; it arrives in one
              // frame, as FocusTheme.durationFor has every other lift do.
              duration: systemReduceMotion(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 150),
              curve: PlatformDetection.isAppleTV
                  ? Curves.easeOutCubic
                  : Curves.linear,
              child: LayoutBuilder(
                builder: (context, cardConstraints) {
                  final cardWidth = cardConstraints.maxWidth.isFinite
                      ? cardConstraints.maxWidth
                      : (widget.width.isFinite ? widget.width : 150.0);
                  // A grid hands the card a cell of a fixed height. When the
                  // caller's height arithmetic disagrees with the card's -- an
                  // older screen carrying a hardcoded label height, or one that
                  // did not account for the OS text size -- the labels give up
                  // their slack instead of painting an overflow stripe. Flex only
                  // works against a bounded height, and a card in a horizontal
                  // row is measured with an unbounded one, so it stays fixed
                  // there (nothing constrains it, so nothing can overflow).
                  final labelsCanShrink = cardConstraints.hasBoundedHeight;
                  Widget label(Widget child, double preferredHeight) =>
                      labelsCanShrink
                      ? Flexible(
                          // Weighted by the height each line wants, so a squeeze
                          // takes from title and subtitle in proportion.
                          flex: math.max(1, (preferredHeight * 10).round()),
                          child: child,
                        )
                      : child;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _CardImage(
                        imageUrl: widget.imageUrl,
                        title: widget.title,
                        aspectRatio: widget.aspectRatio,
                        isFavorite: widget.isFavorite,
                        isPlayed: widget.isPlayed,
                        unplayedCount: widget.unplayedCount,
                        playedPercentage: widget.playedPercentage,
                        watchedBehavior: widget.watchedBehavior,
                        focused: effectiveFocused,
                        hovered: hovered,
                        focusColor: widget.focusColor,
                        suppressFocusBorder: widget.suppressImageFocusBorder,
                        suppressFocusGlow: widget.suppressFocusGlow,
                        isCircular: widget.itemType == 'Person',
                        itemType: widget.itemType,
                        seerrMediaType: widget.seerrMediaType,
                        seerrStatus: widget.seerrStatus,
                        imageOverlays: [
                          if (_showsNewBadge)
                            const Positioned(
                              top: 6,
                              left: 6,
                              child: NewArrivalBadge(),
                            ),
                          ..._overlaysWithHint(effectiveFocused),
                        ],
                        overlayOccupiesTopLeft:
                            widget.overlayOccupiesTopLeft || _showsNewBadge,
                        isGenreFallback: widget.isGenreFallback,
                        fallbackAsset: widget.fallbackAsset,
                        imageFit: widget.imageFit,
                      ),
                      if (widget.isBanner) ...[
                        if (widget.title != null) ...[
                          const SizedBox(height: MediaCard.titleGap),
                          label(
                            SizedBox(
                              height: titleLineHeight,
                              width: cardWidth,
                              child: _bannerLabel(
                                titleStyle: titleStyle,
                                subtitleStyle: subtitleStyle,
                                showMarquee: showMarquee,
                              ),
                            ),
                            titleLineHeight,
                          ),
                        ],
                        if (widget.subtitleWidget != null) ...[
                          SizedBox(
                            height: widget.title != null
                                ? MediaCard.subtitleGap
                                : MediaCard.titleGap,
                          ),
                          widget.subtitleWidget!,
                        ],
                      ] else ...[
                        if (widget.title != null) ...[
                          const SizedBox(height: MediaCard.titleGap),
                          label(
                            SizedBox(
                              // The lines this title takes, not the most it
                              // may take: a two-line title with a three-line
                              // box left its subtitle a blank line below it
                              // (iPhone On Now, 2026-11-16). The row still
                              // reserves the most, so the slack sits under
                              // the card, not between its lines.
                              height: titleLineHeight * titleLinesUsed(cardWidth),
                              width: cardWidth,
                              child: showMarquee && titleLines == 1
                                  ? MarqueeText(
                                      text: widget.title!,
                                      style: titleStyle,
                                    )
                                  : Text(
                                      widget.title!,
                                      maxLines: titleLines,
                                      softWrap: titleLines > 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: titleStyle,
                                    ),
                            ),
                            titleLineHeight * titleLinesUsed(cardWidth),
                          ),
                        ],
                        if (hasReason) ...[
                          SizedBox(
                            height: widget.title != null
                                ? MediaCard.subtitleGap
                                : MediaCard.titleGap,
                          ),
                          label(
                            SizedBox(
                              // The lines the reason takes, as the title's
                              // box is; the row keeps room for all of them.
                              height: subtitleLineHeight *
                                  linesUsed(
                                    reason,
                                    reasonStyle,
                                    MediaCard.reasonLines,
                                    cardWidth,
                                  ),
                              width: cardWidth,
                              child: Text(
                                reason,
                                key: MediaCard.reasonKey,
                                maxLines: MediaCard.reasonLines,
                                softWrap: true,
                                overflow: TextOverflow.ellipsis,
                                style: reasonStyle,
                              ),
                            ),
                            subtitleLineHeight *
                                linesUsed(
                                  reason,
                                  reasonStyle,
                                  MediaCard.reasonLines,
                                  cardWidth,
                                ),
                          ),
                        ] else if (widget.subtitleWidget != null) ...[
                          SizedBox(
                            height: widget.title != null
                                ? MediaCard.subtitleGap
                                : MediaCard.titleGap,
                          ),
                          widget.subtitleWidget!,
                        ] else if (widget.subtitle != null &&
                            widget.subtitle!.isNotEmpty) ...[
                          const SizedBox(height: MediaCard.subtitleGap),
                          label(
                            SizedBox(
                              height: subtitleLineHeight,
                              width: cardWidth,
                              child: showMarquee
                                  ? MarqueeText(
                                      text: widget.subtitle!,
                                      style: subtitleStyle,
                                    )
                                  : Text(
                                      widget.subtitle!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: subtitleStyle,
                                    ),
                            ),
                            subtitleLineHeight,
                          ),
                        ],
                      ],
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );

    final mouseRegion = MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setHovered(true);
        widget.onHoverStart?.call();
      },
      onExit: (_) {
        setHovered(false);
        widget.onHoverEnd?.call();
      },
      child: externallyDriven
          ? inner
          : Focus(
              focusNode: widget.focusNode,
              autofocus: widget.autofocus,
              onKeyEvent: (node, event) {
                if (widget.onLongPress != null) {
                  final handlerResult = _selectKeyHandler.handleKeyEvent(
                    event,
                    onTap: () => widget.onTap?.call(),
                    onLongPress: () => widget.onLongPress?.call(),
                    stillHeld: () => mounted && node.hasFocus,
                  );
                  if (handlerResult != KeyEventResult.ignored) {
                    return handlerResult;
                  }
                } else if (event is KeyDownEvent &&
                    event.logicalKey.isSelectKey) {
                  widget.onTap?.call();
                  return KeyEventResult.handled;
                }
                return widget.onKeyEvent?.call(node, event) ??
                    KeyEventResult.ignored;
              },
              onFocusChange: (hasFocus) {
                setFocused(hasFocus);
                if (hasFocus) {
                  widget.onFocus?.call();
                } else {
                  widget.onFocusLost?.call();
                }
              },
              child: inner,
            ),
    );

    // ONE VOICEOVER STOP PER CARD: a button, named by what it is (audit D3).
    // Apple, HIG VoiceOver: "Provide alternative labels for all key interface
    // elements" and "Exclude purely decorative images from VoiceOver." The
    // card had no Semantics, so VoiceOver met the poster, the title and the
    // subtitle as separate pieces with no role, or met an unlabelled image
    // on a card that draws no title. The Focus inside adds focusable and
    // focused to this node, and the GestureDetector the tap and long press.
    // The Start Watching card (`start_watching_card.dart`) has the same shape.
    return SizedBox(
      width: widget.width,
      child: Semantics(
        container: true,
        button: true,
        label: semanticLabel.isEmpty ? null : semanticLabel,
        // The visible "..." is inside what this node excludes, so VoiceOver
        // gets the same menu as a named action (iPhone and iPad only).
        customSemanticsActions:
            widget.onLongPress != null &&
                AdaptiveLayout.governing(context) != null
            ? <CustomSemanticsAction, VoidCallback>{
                CustomSemanticsAction(
                  label: AppLocalizations.of(context).more,
                ): widget.onLongPress!,
              }
            : null,
        child: mouseRegion,
      ),
    );
  }

  /// The card's own overlays, plus the one that tells a viewer the menu is
  /// there.
  ///
  /// **Why a badge at all.** The press-and-hold menu is invisible. A hidden
  /// gesture is worth nothing to somebody in their seventies who has never
  /// been told about it, and nobody in this house is going to read a release
  /// note. So the card that currently holds focus says what it can do, in
  /// words, on the artwork, and only that card: exactly one of these is on
  /// screen at a time, on the thing the viewer is already looking at, so it
  /// teaches without becoming clutter.
  ///
  /// It only appears where there is really a menu to open ([MediaCard.onLongPress]
  /// set) and only while the card is focused or hovered, so a card with
  /// nothing behind it never makes a promise the app cannot keep.
  bool get _showsNewBadge =>
      widget.newBadge &&
      !widget.isPlayed &&
      (widget.playedPercentage ?? 0) <= 0;

  List<Widget> _overlaysWithHint(bool effectiveFocused) {
    // One glyph position means one glyph in it. The Seerr request dot already
    // lives in this corner on the discovery cards, so on the rare card that
    // could carry both, the Seerr one keeps the corner it had first rather than
    // the two being drawn on top of each other.
    final status =
        SeerrMediaStatus.hasDot(widget.seerrStatus) ? null : widget.statusDot;
    // The status glyph is NOT conditional on focus. Its whole job is to be
    // readable while the eye runs down a list of things none of which are
    // focused yet, so it is drawn whenever there is one to draw.
    final base = status == null
        ? widget.imageOverlays
        : <Widget>[
            ...widget.imageOverlays,
            Positioned(
              top: 6,
              right: 6,
              child: IgnorePointer(child: ItemStatusDot(status: status)),
            ),
          ];
    if (widget.onLongPress == null) return base;
    // On iPhone and iPad the menu has a visible button on every card that has
    // one: touch and hold opens the same menu, but no action is hold-only
    // (.spec/the design notes section 2.2). Bottom right,
    // clear of the status glyph (top right) and of the resume bar. Never on a
    // television, which has no AdaptiveLayout.
    final withMenuButton = AdaptiveLayout.governing(context) == null
        ? base
        : <Widget>[
            ...base,
            Positioned(
              right: 0,
              bottom: (widget.playedPercentage != null &&
                      widget.playedPercentage! > 0)
                  ? 12
                  : 0,
              child: _CardMenuButton(onPressed: widget.onLongPress!),
            ),
          ];
    if (!effectiveFocused && !hovered) return withMenuButton;
    if (!identical(withMenuButton, base)) return withMenuButton;
    return [
      ...base,
      Positioned(
        left: 6,
        right: 6,
        // Clear of the resume bar when there is one, so the two never sit on
        // top of each other.
        bottom: (widget.playedPercentage != null &&
                widget.playedPercentage! > 0)
            ? 18
            : 6,
        child: const IgnorePointer(child: _ContextMenuHint()),
      ),
    ];
  }

  Widget _withTvParallax({required bool active, required Widget child}) {
    if (!PlatformDetection.isAppleTV) return child;
    // Apple's Reduce Motion guidance names z-axis depth animation specifically,
    // and a tilt is exactly that. Read through systemReduceMotion, not
    // MediaQuery.disableAnimationsOf, because on Apple TV the embedder sets a
    // different accessibility bit and the MediaQuery check is inert there
    // (measured 2026-09-12, see lib/util/system_motion.dart).
    if (systemReduceMotion(context)) return child;
    return _TvFocusParallax(active: active, child: child);
  }
}

class _TvFocusParallax extends StatefulWidget {
  final bool active;
  final Widget child;

  const _TvFocusParallax({required this.active, required this.child});

  @override
  State<_TvFocusParallax> createState() => _TvFocusParallaxState();
}

class _TvFocusParallaxState extends State<_TvFocusParallax>
    with SingleTickerProviderStateMixin {
  static const double _maxAngle = 0.10;
  static const double _ease = 0.18;

  /// Created on demand, and ONLY while this State is alive.
  ///
  /// This was `late final _ticker = createTicker(_onTick)`, and the laziness was
  /// the bug rather than an optimisation. A card that scrolls past without ever
  /// being touched never reads the field, so `createTicker` has not run by the
  /// time the card is disposed. `dispose` then called `_detach`, which called
  /// `_startTicker`, which read the field for the FIRST time, so `createTicker`
  /// ran during dispose. `SingleTickerProviderStateMixin.createTicker` looks up
  /// the `TickerMode` inherited widget, and that lookup on an already
  /// deactivated element throws:
  ///
  ///     Looking up a deactivated widget's ancestor is unsafe.
  ///       TickerMode.getValuesNotifier          (ticker_provider.dart:177)
  ///       SingleTickerProviderStateMixin.createTicker (ticker_provider.dart:345)
  ///       _TvFocusParallaxState._startTicker    (media_card.dart)
  ///       _TvFocusParallaxState._detach         (media_card.dart)
  ///       _TvFocusParallaxState.dispose         (media_card.dart)
  ///
  /// That throw leaves the element tree half unmounted, and the damage does not
  /// stay local. Measured on the tvOS simulator on 2026-09-12 from a handful of
  /// presses of Down on the home screen: 3 of this error, then 3 "Duplicate
  /// GlobalKey detected in widget tree", 14 "Cannot get renderObject of inactive
  /// element" and 52 "'_elements.contains(element)': is not true". On screen that
  /// was a wall of red, two hero banners composited on top of each other, and a
  /// home list that scrolled erratically.
  ///
  /// Nullable rather than late, so "was one ever made?" is answerable without
  /// making one as a side effect of asking.
  Ticker? _ticker;

  /// Set before anything else in [dispose] so nothing downstream can build a
  /// ticker on the way out.
  bool _disposed = false;

  final ValueNotifier<Offset> _tilt = ValueNotifier<Offset>(Offset.zero);
  Offset _target = Offset.zero;
  bool _listening = false;

  @override
  void initState() {
    super.initState();
    if (widget.active) _attach();
  }

  @override
  void didUpdateWidget(_TvFocusParallax oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active && !oldWidget.active) {
      _attach();
    } else if (!widget.active && oldWidget.active) {
      _detach();
    }
  }

  @override
  void dispose() {
    // First, so the _detach below cannot start or create a ticker.
    _disposed = true;
    _detach();
    // Only if one was ever made. Reading a `late final` here would have built one.
    _ticker?.dispose();
    _tilt.dispose();
    super.dispose();
  }

  void _attach() {
    if (_listening) return;
    _listening = true;
    TvRemoteController.instance.addRawListener(_onTouch);
  }

  void _detach() {
    if (_listening) {
      TvRemoteController.instance.removeRawListener(_onTouch);
      _listening = false;
    }
    _target = Offset.zero;
    _startTicker();
  }

  void _onTouch(TvRemoteTouchEvent event) {
    if (!widget.active) return;
    switch (event.phase) {
      case TvRemoteTouchPhase.started:
      case TvRemoteTouchPhase.move:
      case TvRemoteTouchPhase.loc:
        _target = Offset(event.x.clamp(-1.0, 1.0), event.y.clamp(-1.0, 1.0));
        _startTicker();
      case TvRemoteTouchPhase.ended:
      case TvRemoteTouchPhase.cancelled:
        _target = Offset.zero;
        _startTicker();
      case TvRemoteTouchPhase.clickStart:
      case TvRemoteTouchPhase.clickEnd:
        break;
    }
  }

  void _startTicker() {
    if (_disposed) return;
    // Nothing to animate towards and nothing to animate from, so do not pay for
    // a Ticker. This is the common case for a card that is scrolled past: it is
    // built, never tilted, and disposed, and it now costs no ticker at all.
    if (_target == Offset.zero && _tilt.value == Offset.zero) return;
    final ticker = _ticker ??= createTicker(_onTick);
    if (!ticker.isActive) ticker.start();
  }

  void _onTick(Duration _) {
    final next = Offset.lerp(_tilt.value, _target, _ease)!;
    if (_target == Offset.zero && next.distance < 0.002) {
      _tilt.value = Offset.zero;
      _ticker?.stop();
      return;
    }
    _tilt.value = next;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Offset>(
      valueListenable: _tilt,
      child: widget.child,
      builder: (context, tilt, child) {
        if (tilt == Offset.zero) return child!;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0012)
            ..rotateY(tilt.dx * _maxAngle)
            ..rotateX(-tilt.dy * _maxAngle),
          child: child,
        );
      },
    );
  }
}

class _CardImage extends StatelessWidget {
  final String? imageUrl;
  final String? title;
  final double aspectRatio;
  final bool isFavorite;
  final bool isPlayed;
  final int? unplayedCount;
  final double? playedPercentage;
  final WatchedIndicatorBehavior watchedBehavior;
  final bool focused;
  final bool hovered;
  final Color? focusColor;
  final bool suppressFocusBorder;
  final bool suppressFocusGlow;
  final bool isCircular;
  final String? itemType;
  final String? seerrMediaType;
  final int? seerrStatus;
  final List<Widget> imageOverlays;
  final bool overlayOccupiesTopLeft;
  final bool isGenreFallback;
  /// See the same field on MediaCard.
  final String? fallbackAsset;
  final BoxFit? imageFit;

  const _CardImage({
    this.imageUrl,
    this.title,
    required this.aspectRatio,
    required this.isFavorite,
    required this.isPlayed,
    this.unplayedCount,
    this.playedPercentage,
    required this.watchedBehavior,
    required this.focused,
    this.hovered = false,
    this.focusColor,
    this.suppressFocusBorder = false,
    this.suppressFocusGlow = false,
    this.isCircular = false,
    this.itemType,
    this.seerrMediaType,
    this.seerrStatus,
    this.imageOverlays = const [],
    this.overlayOccupiesTopLeft = false,
    this.isGenreFallback = false,
    this.fallbackAsset,
    this.imageFit,
  });

  /// What stands in for artwork the server does not have: the bundled picture
  /// if one was given, else the name-in-capitals placeholder.
  ///
  /// Kept separate from [_artworkFailed] since 2026-09-21. Until then one
  /// method served both, so "this recording has no poster" and "the poster
  /// never arrived" drew the same thing, and a wall of blank cards could not
  /// be told from a wall of artless items without a debugger. Three rounds of
  /// diagnosis on the Shows library turned on that ambiguity.
  Widget _noArtwork() => fallbackAsset != null
      ? Image.asset(fallbackAsset!, fit: BoxFit.cover)
      : _PlaceholderIcon(itemType: itemType, title: title);

  /// What stands in for artwork the app asked for and did not get -- a 404, a
  /// refused connection, a decode error, or a fetch that simply never answered
  /// (see [MediaCard.artworkStallTimeout]).
  ///
  /// A bundled fallback still wins: where a caller supplied a picture for this
  /// slot, showing it beats showing a fault mark. Everywhere else this carries
  /// the fault mark that [_noArtwork] does not, which is the whole point.
  Widget _artworkFailed() => fallbackAsset != null
      ? Image.asset(fallbackAsset!, fit: BoxFit.cover)
      : _PlaceholderIcon(itemType: itemType, title: title, failed: true);

  @override
  Widget build(BuildContext context) {
    final radius = isCircular ? 999.0 : 8.0;
    final showBorder =
        !suppressFocusBorder && (FocusTheme.visible(context, focused) || hovered);
    // The caller's colour, or the viewer's Focus Border Color on Apple TV
    // and wherever the tvOS look is on. It was a fixed white there.
    final borderColor = FocusTheme.resolveColor(context, focusColor);
    final borders = ThemeRegistry.active.borders;
    // The poster's focus indicator is the lift: the card is already scaled by
    // MediaCard.focusScale and it now takes a shadow so it reads as raised.
    // The ring on top of it is held back for a viewer who asked for one.
    final showRing = showBorder && FocusTheme.showOutline;
    final showGlow = showBorder && !suppressFocusGlow;

    return AspectRatio(
      aspectRatio: aspectRatio,
      child: Stack(
        fit: StackFit.expand,
        clipBehavior: Clip.none,
        children: [
          if (showGlow)
            Positioned(
              top: -3.5,
              bottom: -3.5,
              left: -3.5,
              right: -3.5,
              child: IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: isCircular
                        ? AppRadius.circular(radius + 3.5)
                        : borders.cardRadius + AppRadius.circular(3.5),
                    boxShadow: FocusTheme.liftShadow(card: true),
                  ),
                ),
              ),
            ),
          ClipRRect(
            borderRadius: isCircular
                ? AppRadius.circular(radius)
                : borders.cardRadius,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Container(
                  color: (itemType == 'Network' || itemType == 'Studio')
                      ? Theme.of(context).colorScheme.surfaceContainerHighest
                      : (imageUrl != null && imageFit == BoxFit.contain)
                      ? Colors.black
                      : (imageUrl != null
                            ? Theme.of(context)
                                  .colorScheme
                                  .surfaceContainerHighest
                                  .withValues(alpha: 0.2)
                            : Colors.transparent),
                  padding: (itemType == 'Network' || itemType == 'Studio')
                      ? const EdgeInsets.all(8.0)
                      : EdgeInsets.zero,
                  child: imageUrl != null
                      ? Stack(
                          fit: StackFit.expand,
                          children: [
                            _CardArtwork(
                              imageUrl: imageUrl!,
                              frameAspectRatio: aspectRatio,
                              // A picture the caller asked to have drawn
                              // whole (a game's 16:9 card on a poster) sits
                              // on a soft copy of itself where it leaves the
                              // card bare, never on a black field (the owner,
                              // 2026-12-06; whole_picture.dart). Network and
                              // studio marks keep their plain ground.
                              wholeOnGround: imageFit == BoxFit.contain &&
                                  itemType != 'Network' &&
                                  itemType != 'Studio',
                              // Network and studio marks are logos to begin
                              // with, so they already letterbox.
                              fit: imageFit ??
                                  ((itemType == 'Network' ||
                                          itemType == 'Studio')
                                      ? BoxFit.contain
                                      : BoxFit.cover),
                              maxWidth: aspectRatio > 1.2 ? 960 : 640,
                              errorBuilder: (context) => _artworkFailed(),
                            ),
                            if (isGenreFallback) ...[
                              Container(
                                color: AppColorScheme.scrim.withValues(
                                  alpha: 0.45,
                                ),
                              ),
                              if (title != null && title!.isNotEmpty)
                                LayoutBuilder(
                                  builder: (context, constraints) {
                                    final fontSize =
                                        MediaCard.genreLabelFontSize(
                                          constraints.maxWidth,
                                        );
                                    return Center(
                                      child: Padding(
                                        padding: const EdgeInsets.all(12.0),
                                        child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(
                                            title!.toUpperCase(),
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: fontSize,
                                              fontWeight: FontWeight.bold,
                                              letterSpacing:
                                                  MediaCard.genreLabelLetterSpacing(
                                                    fontSize,
                                                  ),
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onSurface
                                                  .withValues(alpha: 0.9),
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                            ],
                          ],
                        )
                      : _noArtwork(),
                ),
                if (isFavorite)
                  Positioned(
                    top: (_showSeerrMediaTypeBadge || overlayOccupiesTopLeft)
                        ? 28
                        : 4,
                    left: 4,
                    child: Icon(
                      Icons.favorite,
                      color: AppColorScheme.recordingActive,
                      size: 18,
                    ),
                  ),
                if (_showSeerrMediaTypeBadge)
                  Positioned(
                    top: 6,
                    left: 6,
                    child: SeerrMediaTypeBadge(mediaType: seerrMediaType),
                  ),
                if (_showSeerrStatusIndicator)
                  Positioned(
                    top: 6,
                    right: 6,
                    child: SeerrStatusDot(status: seerrStatus),
                  )
                else if (_showWatchedIndicator)
                  Positioned(top: 4, right: 4, child: _buildWatchedIndicator()),
                if (playedPercentage != null && playedPercentage! > 0)
                  Positioned(
                    left: 6,
                    right: 6,
                    bottom: 6,
                    child: ClipRRect(
                      borderRadius: AppRadius.circular(3),
                      child: LinearProgressIndicator(
                        value: playedPercentage! / 100,
                        minHeight: 6,
                        backgroundColor: AppColorScheme.scrim.withValues(
                          alpha: 0.54,
                        ),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColorScheme.accent,
                        ),
                      ),
                    ),
                  ),
                ...imageOverlays,
                // The focused poster lights up, the way a focused image view
                // does on tvOS through adjustsImageWhenAncestorFocused. Inside
                // the ClipRRect so it follows the card's corners, and gentler
                // than the control illumination because artwork carries its
                // own detail.
                ?FocusTheme.illuminationOverlay(
                  isFocused: showBorder,
                  radius: 0,
                  card: true,
                ),
              ],
            ),
          ),
          if (showRing)
            Positioned(
              top: -3.5,
              bottom: -3.5,
              left: -3.5,
              right: -3.5,
              child: IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: isCircular
                        ? AppRadius.circular(radius + 3.5)
                        : borders.cardRadius + AppRadius.circular(3.5),
                    border: FocusTheme.outlineBorder(
                      isFocused: showBorder,
                      color: borderColor,
                      width: 3.0,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  bool get _showWatchedIndicator {
    switch (watchedBehavior) {
      case WatchedIndicatorBehavior.always:
        return isPlayed || (unplayedCount != null && unplayedCount! > 0);
      case WatchedIndicatorBehavior.hideUnwatched:
        return isPlayed;
      case WatchedIndicatorBehavior.episodesOnly:
        return itemType == 'Episode' &&
            (isPlayed || (unplayedCount != null && unplayedCount! > 0));
      case WatchedIndicatorBehavior.never:
        return false;
    }
  }

  bool get _showSeerrMediaTypeBadge {
    final type = seerrMediaType?.toLowerCase();
    return type == 'movie' || type == 'tv';
  }

  bool get _showSeerrStatusIndicator => SeerrMediaStatus.hasDot(seerrStatus);

  Widget _buildWatchedIndicator() {
    if (isPlayed) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: AppColorScheme.badgeWatched,
          shape: BoxShape.circle,
        ),
        child: Padding(
          padding: EdgeInsets.all(2),
          child: Icon(Icons.check, color: AppColorScheme.onBadge, size: 12),
        ),
      );
    }
    if (unplayedCount != null && unplayedCount! > 0) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
        decoration: BoxDecoration(
          color: AppColorScheme.badgeUnplayed,
          borderRadius: AppRadius.circular(8),
        ),
        child: Text(
          '$unplayedCount',
          style: TextStyle(
            color: AppColorScheme.onBadge,
            // 10 elsewhere, the 16 floor on Apple TV.
            fontSize: AppTypography.fontSize2xs,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}

/// A card's artwork, letterboxed instead of cropped when what came back from
/// the server turns out to be shaped like a logo.
///
/// DVR recordings and live TV items routinely have no artwork of their own, and
/// Jellyfin answers with the channel's logo instead. Drawn with [BoxFit.cover]
/// in a card frame, a wide wordmark is blown up until only its middle letters
/// are on screen. Nothing on the item marks an image as a logo -- it arrives as
/// the item's own primary image -- so its shape has to decide, once it has
/// loaded and its real size is known.
/// The shadow under a card's title and subtitle: the theme black at 54%.
final List<Shadow> _labelShadows = [
  Shadow(blurRadius: 4, color: AppColors.black.withValues(alpha: 0.54)),
];

class _CardArtwork extends StatefulWidget {
  final String imageUrl;

  /// The shape of the frame the image has to fill.
  final double frameAspectRatio;

  /// How real artwork is drawn here. Only [BoxFit.cover] can crop a logo to
  /// pieces, so it is the only fit this widget ever overrides.
  final BoxFit fit;
  final int maxWidth;
  final Widget Function(BuildContext context) errorBuilder;

  /// Draw a soft copy of the picture behind it where, drawn whole, it leaves
  /// the frame bare ([WholePictureGround]).
  final bool wholeOnGround;

  const _CardArtwork({
    required this.imageUrl,
    required this.frameAspectRatio,
    required this.fit,
    required this.maxWidth,
    required this.errorBuilder,
    this.wholeOnGround = false,
  });

  /// An image counts as a logo only if it clears both bars:
  ///
  ///  * [_logoMinAspect] -- wider than any artwork this app asks for. Posters
  ///    come back at 0.67 and thumbs and backdrops at 1.78, so neither ever
  ///    qualifies, and even a 2.39:1 scope backdrop stays under it.
  ///  * [_logoFrameFactor] times the frame's own ratio -- banner artwork is
  ///    very wide (5.4) but sits in an equally wide frame, so it fails here and
  ///    keeps filling its card.
  ///
  /// What clears both is far wider than the hole it has to fill, which no real
  /// artwork in this app is, and gets centred and letterboxed rather than
  /// cropped.
  static const double _logoMinAspect = 2.5;
  static const double _logoFrameFactor = 1.6;

  @override
  State<_CardArtwork> createState() => _CardArtworkState();
}

class _CardArtworkState extends State<_CardArtwork> {
  double? _imageAspect;

  /// Whether the LAST attempt at this url reported an error.
  ///
  /// Written only by [_onSettled], which is told the outcome by
  /// [BoundedNetworkImage.onLoadSettled]. It used to be set inside the error
  /// builder during build, which made it a one-way latch: nothing cleared it
  /// on a success, so `loaded = !_errorSeen` came out false even for an
  /// attempt that had just decoded a perfectly good poster, the state machine
  /// then early-returned because nothing had "changed", and the fault
  /// placeholder stayed painted over a working picture for the life of the
  /// widget.
  ///
  /// That retry is ordinary: [BoundedNetworkImage] keys its ResizeImage on the
  /// painted width in physical pixels, so any relayout that changes the card's
  /// width re-resolves the provider and fetches again. Pinned by
  /// test/ui/widgets/media_card_artwork_latch_test.dart.
  bool _errorSeen = false;

  bool _stalled = false;
  bool _loaded = false;
  Timer? _watchdog;

  bool get _isLogoShaped {
    final aspect = _imageAspect;
    if (aspect == null || widget.fit != BoxFit.cover) return false;
    return aspect >= _CardArtwork._logoMinAspect &&
        aspect >=
            widget.frameAspectRatio * _CardArtwork._logoFrameFactor;
  }

  @override
  void initState() {
    super.initState();
    _startWatchdog();
  }

  @override
  void dispose() {
    _watchdog?.cancel();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant _CardArtwork oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageUrl != widget.imageUrl) {
      _imageAspect = null;
      _errorSeen = false;
      _loaded = false;
      _stalled = false;
      _startWatchdog();
    }
  }

  /// A fetch that neither answers nor fails has to stop being invisible.
  ///
  /// Nothing below this widget can do it. The fetch itself is already bounded
  /// (BoundedImageFileService: 20s to headers, 20s without bytes), but every
  /// bound there is inside flutter_cache_manager's download path, and there
  /// are places ABOVE that path where the chain can simply stop -- an unopened
  /// cache index leaves a Completer that is never completed, and a failed
  /// cache write leaves a progress controller that is never closed and a
  /// download slot that is never given back. Neither throws where anything can
  /// catch it, so the widget sees no image, no error and no end of stream, for
  /// ever. This timer is the only place that can notice.
  ///
  /// It does not cancel anything -- the image stays mounted below the
  /// placeholder and still swaps itself in if it ever does arrive. All it
  /// changes is what the viewer is looking at while they wait.
  void _startWatchdog() {
    _watchdog?.cancel();
    _watchdog = Timer(MediaCard.artworkStallTimeout, () {
      if (!mounted || _loaded) return;
      setState(() => _stalled = true);
    });
  }

  void _onSettled(bool succeeded) {
    if (!mounted) return;
    _watchdog?.cancel();
    _watchdog = null;
    _errorSeen = !succeeded;
    final loaded = succeeded;
    if (_loaded == loaded && _stalled == !loaded) return;
    setState(() {
      _loaded = loaded;
      _stalled = !loaded;
    });
  }

  void _onImageSize(Size size) {
    if (!mounted || size.height <= 0) return;
    final aspect = size.width / size.height;
    if (_imageAspect == aspect) return;
    setState(() => _imageAspect = aspect);
  }

  @override
  Widget build(BuildContext context) {
    final letterbox = _isLogoShaped;
    final image = BoundedNetworkImage(
      imageUrl: widget.imageUrl,
      fit: letterbox ? BoxFit.contain : widget.fit,
      fadeInDuration: Duration.zero,
      maxWidth: widget.maxWidth,
      onLoadSettled: _onSettled,
      // Dropped once the shape is known: the answer cannot change while the
      // same image is on screen, and the listener is not worth keeping per
      // card in a grid.
      onImageSize: _imageAspect == null &&
              (widget.fit == BoxFit.cover || widget.wholeOnGround)
          ? _onImageSize
          : null,
      // The outcome is reported through onLoadSettled above, not latched from
      // here; this builder only has to keep the failed image from painting.
      errorBuilder: (context, _, _) => const SizedBox.shrink(),
    );
    final Widget framed = letterbox
        // A letterboxed logo leaves the frame's corners bare, so the card's
        // usual placeholder ground goes behind it rather than dead space.
        ? Stack(
            fit: StackFit.expand,
            children: [
              const _PlaceholderIcon(),
              Padding(padding: const EdgeInsets.all(10), child: image),
            ],
          )
        : image;

    // Failed, or waited past the stall timeout: the fault placeholder is
    // painted OVER the image rather than instead of it, so a late arrival
    // still replaces it and a slow link recovers without a restart.
    final showFault = !_loaded && (_stalled || _errorSeen);

    // The wrapper is unconditional, and that is load bearing. Returning
    // [framed] bare in one state and nested in a Stack in another re-parents
    // the image element, which unmounts CachedNetworkImage and starts the
    // whole fetch again -- so the very state that means "this fetch is not
    // answering" would throw away the fetch that might still answer. Keeping
    // one shape means only the overlay is added and removed.
    // The ground has a slot of its own that is always there, for the same
    // reason: [framed] must never change place in this list.
    final ground = widget.wholeOnGround &&
        WholePictureGround.leavesBare(_imageAspect, widget.frameAspectRatio);
    return Stack(
      fit: StackFit.expand,
      children: [
        ground
            ? WholePictureGround(imageUrl: widget.imageUrl)
            : const SizedBox.shrink(),
        framed,
        if (showFault) widget.errorBuilder(context),
      ],
    );
  }
}

class _PlaceholderIcon extends StatelessWidget {
  final String? itemType;
  final String? title;

  /// Draws the fault variant: a different tint and a broken-picture mark.
  ///
  /// The tint carries the signal, not the mark. A viewer photographs a whole
  /// grid from across the room, and at that size a 20px glyph is a smudge
  /// while a wall that is red rather than blue is unmistakable. The mark is
  /// for whoever looks closely afterwards.
  final bool failed;

  const _PlaceholderIcon({this.itemType, this.title, this.failed = false});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    if (itemType != 'Person') {
      final tint = failed ? scheme.error : scheme.primary;
      final wash = failed ? scheme.error : scheme.secondary;
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              tint.withValues(alpha: failed ? 0.28 : 0.25),
              wash.withValues(alpha: 0.05),
              Colors.transparent,
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
        child: _body(context, scheme),
      );
    }

    return Center(
      child: Icon(
        failed ? Icons.broken_image_outlined : MediaCard.iconForType(itemType),
        size: 32,
        color: AppColorScheme.onSurface.withValues(alpha: 0.38),
      ),
    );
  }

  /// The name centred, and the fault mark in the corner.
  ///
  /// Deliberately a [Stack] and not a [Column]: cards in this app run from a
  /// 2:3 poster down to a 16:9 thumb, and in the short ones a name and a mark
  /// stacked vertically would fight for the same few points and overflow. Laid
  /// out this way neither one can push the other out of the card.
  Widget? _body(BuildContext context, ColorScheme scheme) {
    final hasTitle = title != null && title!.isNotEmpty;
    if (!hasTitle && !failed) return null;
    return Stack(
      fit: StackFit.expand,
      children: [
        if (hasTitle)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: _titleText(scheme),
            ),
          ),
        if (failed)
          Positioned(
            right: AppSpacing.spaceXs,
            bottom: AppSpacing.spaceXs,
            child: Icon(
              Icons.broken_image_outlined,
              size: 20,
              color: scheme.onSurface.withValues(alpha: 0.55),
            ),
          ),
      ],
    );
  }

  /// The name, laid out so it stays readable.
  ///
  /// This used to be a [FittedBox] over a single unwrapped line, which gives
  /// the text unbounded width: a long name never wrapped, it shrank to fit.
  /// Measured 2026-09-21 in this Apple TV's own 100pt library poster cell:
  ///
  ///     "Family Ledger"  scale 0.230 -> 3.2px of a 14px font
  ///     "Handy House"      scale 0.288 -> 4.0px
  ///     "Spyglass"                scale 0.768 -> 10.7px
  ///
  /// At 50 percent opacity the first two are invisible on a television and
  /// invisible in a photograph of one, while the short name is legible. So a
  /// grid where EVERY card had failed photographed as one card with a name on
  /// it and the rest blank -- which is exactly the photograph three rounds of
  /// diagnosis then disagreed about. The difference between "failed" and
  /// "still loading" was on screen the whole time and could not be seen.
  ///
  /// Wrapping instead of shrinking keeps every name at one legible size
  /// whatever its length, and ellipsis rather than overflow keeps a very long
  /// one inside its card.
  Widget _titleText(ColorScheme scheme) {
    return Text(
      title!.toUpperCase(),
      textAlign: TextAlign.center,
      maxLines: 4,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        // 14 elsewhere, the 16 floor on Apple TV.
        fontSize: AppTypography.fontSizeSm,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.5,
        height: 1.2,
        color: scheme.onSurface.withValues(alpha: failed ? 0.72 : 0.5),
      ),
    );
  }
}

/// The one visible thing that says the press-and-hold menu exists.
///
/// Drawn on the focused card's artwork and nowhere else. Every colour comes
/// from the active theme, so it is glass-dark on glass and surface-dark
/// elsewhere, and the words come from the viewer's own language rather than
/// from a glyph they would have to interpret.
class _ContextMenuHint extends StatelessWidget {
  const _ContextMenuHint();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // A mouse does not hold, it right clicks, and a remote has no named
    // button to call out. Both sentences say what to do with the device the
    // viewer is holding.
    final label = PlatformDetection.useDesktopUi
        ? l10n.contextMenuHintRightClick
        : l10n.contextMenuHintHold;
    // This is a caption laid over a picture, not content. It has to follow the
    // viewer's text-size setting, but past about 1.4x it stops being a caption
    // and starts being a sticker covering the artwork, so growth stops there.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.4,
      child: Align(
        alignment: Alignment.bottomLeft,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColorScheme.scrim.withValues(alpha: 0.72),
            borderRadius: AppRadius.circular(6),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.spaceSm,
              vertical: AppSpacing.space2xs,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.more_horiz,
                  size: AppTypography.fontSizeSm,
                  color: AppColorScheme.onSurface,
                ),
                const SizedBox(width: AppSpacing.spaceXs),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColorScheme.onSurface,
                      fontSize: AppTypography.fontSize2xs,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


/// The "..." on a card's artwork that opens the card's menu, for touch: a
/// 44 pt target (Apple's default control size, the app's floor) around a
/// small dark disc, so it reads on any poster without covering it.
class _CardMenuButton extends StatelessWidget {
  const _CardMenuButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      button: true,
      label: l10n.more,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Center(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColorScheme.scrim.withValues(alpha: 0.72),
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Icon(
                  Icons.more_horiz,
                  size: 20,
                  color: AppColorScheme.onSurface,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
