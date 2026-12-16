import 'package:flutter/material.dart';

import '../../util/platform_detection.dart';
import 'app_glass_button.dart';

class HorizontalScrollSection extends StatefulWidget {
  final String title;
  final Widget Function(BuildContext context, ScrollController controller)
  builder;
  final ScrollController? scrollController;
  final TextStyle? titleStyle;
  final EdgeInsetsGeometry headerPadding;
  final double contentSpacing;
  final Widget? trailing;
  final bool showControls;
  final VoidCallback? onScrollPastStart;
  final VoidCallback? onScrollPastEnd;

  /// When the section is handed a bounded height, let the content take what is
  /// left under the header instead of insisting on its natural height.
  ///
  /// A row that a list pins to a fixed extent can only agree with a fixed
  /// content box by arithmetic, and that arithmetic has to guess at the
  /// header's line box. The guess is wrong as soon as the face or the OS text
  /// size changes, and the row overflows the extent by the difference. Flexing
  /// the content removes the guess: the header takes what its type needs and
  /// the content takes the rest.
  ///
  /// Off by default. A section inside a scroll view is measured with an
  /// unbounded height, where a flex child is illegal, and those callers should
  /// not pay for a LayoutBuilder they cannot use.
  final bool fitContentToHeight;

  const HorizontalScrollSection({
    super.key,
    required this.title,
    required this.builder,
    this.scrollController,
    this.titleStyle,
    this.headerPadding = EdgeInsets.zero,
    this.contentSpacing = 12,
    this.trailing,
    this.showControls = true,
    this.onScrollPastStart,
    this.onScrollPastEnd,
    this.fitContentToHeight = false,
  });

  @override
  State<HorizontalScrollSection> createState() =>
      _HorizontalScrollSectionState();
}

class _HorizontalScrollSectionState extends State<HorizontalScrollSection> {
  late ScrollController _controller;
  late bool _ownsController;

  static const _scrollStep = 480.0;
  static const _scrollDuration = Duration(milliseconds: 380);
  static const _scrollCurve = Curves.easeInOut;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.scrollController == null;
    _controller = widget.scrollController ?? ScrollController();
  }

  @override
  void didUpdateWidget(covariant HorizontalScrollSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.scrollController == widget.scrollController) {
      return;
    }

    if (_ownsController) {
      _controller.dispose();
    }
    _ownsController = widget.scrollController == null;
    _controller = widget.scrollController ?? ScrollController();
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _scrollBy(double delta) {
    if (!_controller.hasClients) {
      if (delta < 0) {
        widget.onScrollPastStart?.call();
      } else {
        widget.onScrollPastEnd?.call();
      }
      return;
    }

    final current = _controller.offset;
    final target = (_controller.offset + delta).clamp(
      0.0,
      _controller.position.maxScrollExtent,
    );

    if ((target - current).abs() < 0.5) {
      if (delta < 0) {
        widget.onScrollPastStart?.call();
      } else {
        widget.onScrollPastEnd?.call();
      }
      return;
    }

    _controller.animateTo(
      target,
      duration: _scrollDuration,
      curve: _scrollCurve,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.fitContentToHeight) return _buildColumn(context, null);
    // A flex child is only legal against a bounded main axis, so the section
    // asks what it was given before it flexes anything.
    return LayoutBuilder(
      builder: (context, constraints) => _buildColumn(context, constraints),
    );
  }

  Widget _buildColumn(BuildContext context, BoxConstraints? constraints) {
    final hasControls = widget.showControls && PlatformDetection.useDesktopUi;
    final hasHeader =
        widget.title.isNotEmpty || widget.trailing != null || hasControls;
    final fitContent =
        widget.fitContentToHeight && (constraints?.hasBoundedHeight ?? false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (hasHeader)
          Padding(
            padding: widget.headerPadding,
            child: Row(
              children: [
                if (widget.title.isEmpty)
                  const Spacer()
                else
                  Expanded(
                    child: Text(
                      widget.title,
                      style:
                          widget.titleStyle ??
                          Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                if (widget.trailing != null) widget.trailing!,
                if (hasControls) ...[
                  Focus(
                    canRequestFocus: false,
                    skipTraversal: true,
                    descendantsAreFocusable: false,
                    child: AppGlassButton.icon(
                      icon: Icons.chevron_left,
                      label: null,
                      compact: true,
                      onPressed: () => _scrollBy(-_scrollStep),
                    ),
                  ),
                  Focus(
                    canRequestFocus: false,
                    skipTraversal: true,
                    descendantsAreFocusable: false,
                    child: AppGlassButton.icon(
                      icon: Icons.chevron_right,
                      label: null,
                      compact: true,
                      onPressed: () => _scrollBy(_scrollStep),
                    ),
                  ),
                ],
              ],
            ),
          ),
        if (hasHeader && widget.contentSpacing > 0)
          SizedBox(height: widget.contentSpacing),
        if (fitContent)
          Flexible(child: widget.builder(context, _controller))
        else
          widget.builder(context, _controller),
      ],
    );
  }
}
