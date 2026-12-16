part of '../settings_side_panel.dart';

class _PanelEntry {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final FocusNode? focusNode;

  /// False draws the row greyed out: it cannot take the focus or be pressed,
  /// and [subtitle] says why in one plain sentence. Shown, never hidden, so a
  /// row does not come and go without a reason (CALM! on a server without
  /// it, the owner 2026-11-23: "greyed out").
  final bool enabled;

  const _PanelEntry({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.focusNode,
    this.enabled = true,
  });
}

class _PanelEntryTile extends StatelessWidget {
  final _PanelEntry entry;

  const _PanelEntryTile({required this.entry});

  /// How much of a greyed-out row shows.
  static const double disabledOpacity = 0.5;

  @override
  Widget build(BuildContext context) {
    if (!entry.enabled) {
      return Semantics(
        enabled: false,
        child: ExcludeFocus(
          child: IgnorePointer(
            child: Opacity(
              opacity: disabledOpacity,
              child: _TvSettingsListTile(
                leading: Icon(entry.icon),
                title: Text(entry.title),
                subtitle: Text(entry.subtitle),
              ),
            ),
          ),
        ),
      );
    }
    return _TvSettingsListTile(
      focusNode: entry.focusNode,
      autofocus: entry.focusNode != null,
      leading: Icon(entry.icon),
      title: Text(entry.title),
      subtitle: Text(entry.subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: entry.onTap,
    );
  }
}

class _TvSettingsListTile extends StatefulWidget {
  final FocusNode? focusNode;
  final bool autofocus;
  final Widget? leading;
  final Widget title;
  final Widget? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _TvSettingsListTile({
    super.key,
    this.focusNode,
    this.autofocus = false,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  State<_TvSettingsListTile> createState() => _TvSettingsListTileState();
}

class _TvSettingsListTileState extends State<_TvSettingsListTile> {
  late final FocusNode _focusNode;
  late final bool _ownsFocusNode;

  void _invokeTap() {
    final onTap = widget.onTap;
    if (onTap != null) onTap();
  }

  @override
  void initState() {
    super.initState();
    if (widget.focusNode != null) {
      _focusNode = widget.focusNode!;
      _ownsFocusNode = false;
    } else {
      _focusNode = NamedFocusNode(debugLabel: 'settings_panel_infra.focusNode');
      _ownsFocusNode = true;
    }
  }

  @override
  void dispose() {
    if (_ownsFocusNode) _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final resolvedTrailing =
        widget.trailing ??
        (widget.onTap != null ? const Icon(Icons.chevron_right) : null);
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: (_, event) {
        if (!event.logicalKey.isSelectKey) return KeyEventResult.ignored;
        if (event is KeyDownEvent) {
          _invokeTap();
        }
        return KeyEventResult.handled;
      },
      child: TvFocusHighlight(
        builder: (context, focused) {
          final highlighted = focused && settingsTileInvertsOnFocus;
          return ListTile(
            focusNode: _focusNode,
            autofocus: widget.autofocus,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            leading: widget.leading != null
                ? buildSettingsLeadingIconShell(
                    context,
                    icon: widget.leading!,
                    focused: focused,
                    iconColor: highlighted
                        ? AppColors.black.withValues(alpha: 0.54)
                        : AppColorScheme.onSurface.withValues(alpha: 0.78),
                  )
                : null,
            title: DefaultTextStyle.merge(
              // 16 on Apple TV, the floor for anything read from the sofa.
              style: TextStyle(
                fontSize: AppTypography.fontSizeSm,
                fontWeight: FontWeight.w600,
                color: highlighted
                    ? AppColors.black.withValues(alpha: 0.87)
                    : settingsHeadlineColor(),
              ),
              child: widget.title,
            ),
            subtitle: widget.subtitle != null
                ? DefaultTextStyle.merge(
                    style: TextStyle(
                      fontSize: AppTypography.fontSizeXs,
                      color: highlighted
                          ? AppColors.black.withValues(alpha: 0.54)
                          : AppColorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                    child: widget.subtitle!,
                  )
                : null,
            trailing: resolvedTrailing != null
                ? IconTheme(
                    data: IconThemeData(
                      size: 20,
                      color: highlighted
                          ? AppColors.black.withValues(alpha: 0.54)
                          : AppColorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                    child: resolvedTrailing,
                  )
                : null,
            onTap: _invokeTap,
          );
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String text;
  const _SectionHeader(this.text);

  @override
  Widget build(BuildContext context) => SettingsSectionHeader(text);
}

/// A long Settings page's sections, each folding under its heading with
/// Select and remembered per person (the owner, 2026-10-17: "collapse the sections
/// to move around them more quickly"). [screenKey] names the page, so two
/// pages' "Advanced" are two sections. See `collapsible_section.dart`.
List<Widget> _collapsible(String screenKey, List<Widget> children) =>
    collapsibleSections(
      'settings/$screenKey',
      children,
      headingText: (child) => switch (child) {
        _SectionHeader(:final text) => text,
        SettingsSectionHeader(:final text) => text,
        _ => null,
      },
    );

String _formatCamelCaseLabel(String camelCase) {
  final buf = StringBuffer();
  for (var i = 0; i < camelCase.length; i++) {
    final c = camelCase[i];
    if (i == 0) {
      buf.write(c.toUpperCase());
    } else if (c == c.toUpperCase() && c != c.toLowerCase()) {
      buf.write(' ');
      buf.write(c);
    } else {
      buf.write(c);
    }
  }
  return buf.toString();
}

/// The shared settings scroll-into-view, which arrives in one frame under
/// Reduce Motion.
void _ensureSettingsTileVisible(
  BuildContext context, {
  double alignment = 0.9,
}) => ensureSettingsFocusVisible(context, alignment: alignment);
