import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../widgets/adaptive/adaptive_layout.dart';
import '../../../../widgets/adaptive/content_surface.dart';
import '../../../../widgets/focus/focusable_wrapper.dart';
import '../../../../widgets/live_tv/channel_logo_image.dart';

/// Every mark the phone's channel list card draws beside its words. As with
/// the grid cell's [EpgCellMark], the guide's key draws each one with
/// [EpgNowNextCard.markSample], the card's own code.
enum EpgCardMark {
  /// The event is happening as it is shown.
  live,

  /// Sport shown before.
  replay,

  // No "on now" badge since 2026-11-22: the card's first line is what is on
  // now, with its progress bar (the owner: "trim, keep live/replay").

  /// How much of what is on now has been shown. A thin bar on a track, not
  /// the guide grid's bold recorded bar.
  progress,
}

/// Premium mobile guide card: channel logo + number chip + name on the left,
/// the current program with a live progress bar and remaining time, and the
/// next program beneath. Idiom-aware: a frosted-glass squircle on Apple, a flat
/// tokenized surface on Material. Purely presentational.
class EpgNowNextCard extends StatelessWidget {
  final String? logoUrl;
  final String channelName;
  final String? channelNumber;
  final String? nowTitle;
  final double nowProgress; // 0..1
  final String? remainingLabel;
  final String? nextLabel;

  /// The clock is inside the current programme's slot.
  final bool isLive;

  /// The current programme is a genuinely live broadcast. Without this the
  /// card said LIVE for anything on the air, which is the same lie the guide
  /// grid used to tell.
  final bool isLiveBroadcast;

  /// The current programme is a replayed event.
  final bool isReplay;
  final bool apple;
  final VoidCallback onTap;
  final FocusNode? focusNode;

  const EpgNowNextCard({
    super.key,
    required this.logoUrl,
    required this.channelName,
    required this.channelNumber,
    required this.nowTitle,
    required this.nowProgress,
    required this.remainingLabel,
    required this.nextLabel,
    required this.isLive,
    this.isLiveBroadcast = false,
    this.isReplay = false,
    required this.apple,
    required this.onTap,
    this.focusNode,
  });

  /// What every mark the card draws is wrapped in.
  static Key markKey(EpgCardMark mark) =>
      ValueKey<String>('epg-card-mark-${mark.name}');

  /// [mark] on its own, drawn by the card's own code, for the guide's key.
  static Widget markSample(EpgCardMark mark) => KeyedSubtree(
    key: markKey(mark),
    child: mark == EpgCardMark.progress
        ? SizedBox(width: 48, child: _progressBar(0.6))
        : _statusBadgeFor(mark),
  );

  EpgCardMark? get _badgeMark => isLiveBroadcast
      ? EpgCardMark.live
      : (isReplay ? EpgCardMark.replay : null);

  Widget _badge() => KeyedSubtree(
    key: markKey(_badgeMark!),
    child: _statusBadgeFor(_badgeMark!),
  );

  Widget _progress() => KeyedSubtree(
    key: markKey(EpgCardMark.progress),
    child: _progressBar(nowProgress),
  );

  static Widget _progressBar(double value) => ClipRRect(
    borderRadius: AppRadius.circular(2),
    child: LinearProgressIndicator(
      value: value.clamp(0.0, 1.0),
      minHeight: 4,
      // The theme's range colours, as the guide grid's cells and the
      // overlay's timeline use.
      backgroundColor: AppColorScheme.rangeTrack,
      valueColor: AlwaysStoppedAnimation<Color>(AppColorScheme.rangeProgress),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final muted = AppColorScheme.onSurface.withValues(alpha: 0.7);
    final radius = apple ? 18.0 : 14.0;

    // At the accessibility text sizes the row becomes a stack: the channel
    // line, then what is on, then the time, then what is next, each the full
    // width of the card and each free to wrap (.spec/IOS-IPADOS-TOUCH-DESIGN-
    // 2026-10-04.md section 3, rule 2). Off TV only: a television never has
    // an AdaptiveLayout, so it never takes this branch.
    final stacked = AdaptiveLayout.stacksForAccessibilityText(context);
    final content = stacked
        ? _stackedContent(context, muted)
        : Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _logo(radius: apple ? 12 : 10),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            channelName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.titleMedium,
                          ),
                        ),
                        if (channelNumber != null) ...[
                          const SizedBox(width: 8),
                          _numberChip(channelNumber!),
                        ],
                      ],
                    ),
                    const SizedBox(height: 6),
                    if (nowTitle != null)
                      Row(
                        children: [
                          if (isLive && _badgeMark != null) ...[
                            _badge(),
                            const SizedBox(width: 6),
                          ],
                          Flexible(
                            child: Text(
                              nowTitle!,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(child: _progress()),
                        if (remainingLabel != null) ...[
                          const SizedBox(width: 12),
                          Text(
                            remainingLabel!,
                            style: textTheme.labelSmall?.copyWith(color: muted),
                          ),
                        ],
                      ],
                    ),
                    if (nextLabel != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        nextLabel!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.labelMedium?.copyWith(color: muted),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          );

    final padded = Padding(padding: const EdgeInsets.all(14), child: content);

    // Channel, then what is on, then what is next: one node saying the whole
    // card, because a viewer swiping through the guide wants the row, not
    // five fragments of it.
    return FocusableWrapper(
      focusNode: focusNode,
      onSelect: onTap,
      borderRadius: radius,
      semanticLabel: [
        if (channelNumber != null && channelNumber!.isNotEmpty) channelNumber!,
        channelName,
        if (nowTitle != null && nowTitle!.isNotEmpty) nowTitle!,
        if (remainingLabel != null && remainingLabel!.isNotEmpty)
          remainingLabel!,
        if (nextLabel != null && nextLabel!.isNotEmpty) nextLabel!,
      ].join(', '),
      // Programme content (decision D3): a plain card on the Liquid Glass
      // look, the glass it was on the other Apple looks.
      child: apple
          ? contentSurface(
              context: context,
              cornerRadius: radius,
              blur: 18,
              fallbackColor: AppColorScheme.surface.withValues(alpha: 0.42),
              tint: AppColorScheme.surface.withValues(alpha: 0.2),
              child: padded,
            )
          : DecoratedBox(
              decoration: BoxDecoration(
                color: AppColorScheme.surface.withValues(alpha: 0.55),
                borderRadius: AppRadius.circular(radius),
              ),
              child: padded,
            ),
    );
  }

  /// The stacked card for the accessibility text sizes. Nothing is cut to
  /// one line: titles wrap, and the remaining time sits on its own line under
  /// the progress bar rather than squeezing it.
  Widget _stackedContent(BuildContext context, Color muted) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            _logo(radius: apple ? 12 : 10),
            if (channelNumber != null) ...[
              const SizedBox(width: 12),
              Flexible(child: _numberChip(channelNumber!)),
            ],
          ],
        ),
        const SizedBox(height: 8),
        Text(channelName, style: textTheme.titleMedium),
        if (nowTitle != null) ...[
          const SizedBox(height: 8),
          if (isLive && _badgeMark != null) ...[
            _badge(),
            const SizedBox(height: 4),
          ],
          Text(nowTitle!, style: textTheme.bodyMedium),
        ],
        const SizedBox(height: 8),
        _progress(),
        if (remainingLabel != null) ...[
          const SizedBox(height: 4),
          Text(
            remainingLabel!,
            style: textTheme.labelSmall?.copyWith(color: muted),
          ),
        ],
        if (nextLabel != null) ...[
          const SizedBox(height: 8),
          Text(
            nextLabel!,
            style: textTheme.labelMedium?.copyWith(color: muted),
          ),
        ],
      ],
    );
  }

  Widget _logo({required double radius}) {
    return SizedBox(
      width: 56,
      height: 56,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: AppRadius.circular(radius),
            child: (logoUrl != null && logoUrl!.isNotEmpty)
                // The logo cache: one file per channel and image tag (TODO-LOG L22423).
                ? ChannelLogoImage(
                    imageUrl: logoUrl!,
                    fit: BoxFit.contain,
                    errorWidget: (context, url, error) => _logoFallback(),
                  )
                : _logoFallback(),
          ),
          if (isLive)
            Center(
              child: Icon(
                Icons.play_circle_outline,
                size: 26,
                color: AppColorScheme.onSurface.withValues(alpha: 0.92),
              ),
            ),
        ],
      ),
    );
  }

  Widget _logoFallback() => ColoredBox(
    color: AppColorScheme.surface.withValues(alpha: 0.6),
    child: Icon(
      Icons.tv,
      color: AppColorScheme.onSurface.withValues(alpha: 0.4),
    ),
  );

  Widget _numberChip(String number) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: AppColorScheme.accent,
      borderRadius: AppRadius.circular(8),
    ),
    child: Text(
      number,
      style: TextStyle(
        fontSize: AppTypography.fontSize2xs,
        fontWeight: FontWeight.w600,
        color: AppColorScheme.onAccent,
      ),
    ),
  );

  /// Same three words, and the same rule, as the guide grid's cell: LIVE is a
  /// claim about the event, REPLAY says it has been shown before, NOW says
  /// only that it is on the air.
  static Widget _statusBadgeFor(EpgCardMark kind) {
    final replay = kind == EpgCardMark.replay;
    final label = replay ? 'REPLAY' : 'LIVE';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: replay ? const Color(0xFFB9C2CC) : const Color(0xFFE0685C),
        borderRadius: AppRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: AppTypography.fontSize2xs,
          fontWeight: FontWeight.w600,
          color: replay ? const Color(0xFF23292F) : const Color(0xFF3A0E0A),
        ),
      ),
    );
  }
}
