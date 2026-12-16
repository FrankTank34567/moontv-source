import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../l10n/app_localizations.dart';
import '../../../data/services/log_service.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/platform_detection.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/settings/clean_settings_typography.dart';
import '../../widgets/settings/preference_tiles.dart';
import 'settings_app_bar.dart';

class DiagnosticsSettingsScreen extends StatefulWidget {
  const DiagnosticsSettingsScreen({super.key});

  @override
  State<DiagnosticsSettingsScreen> createState() =>
      _DiagnosticsSettingsScreenState();
}

class _DiagnosticsSettingsScreenState extends State<DiagnosticsSettingsScreen> {
  LogService get _log => GetIt.instance<LogService>();

  bool _uploading = false;
  LogCategory? _filter;

  Future<void> _sendReport() async {
    setState(() => _uploading = true);
    try {
      final fileName = await _log.uploadToServer();
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      _showSnack(
        fileName == null
            ? l10n.diagnosticsReportSent
            : l10n.diagnosticsReportSentNamed(fileName),
      );
    } catch (e) {
      // The exception text is for the log; the snack bar says one plain
      // sentence (CO-2). uploadToServer's own StateErrors already are one.
      _log.log(
        LogCategory.general,
        'Diagnostic report upload failed',
        level: LogLevel.warning,
        error: e,
      );
      if (!mounted) return;
      _showSnack(
        e is StateError
            ? e.message
            : AppLocalizations.of(context).diagnosticsReportNotSent,
      );
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  /// Whether this device has a clipboard to copy into.
  static bool get _canCopy => !PlatformDetection.isAppleTV;

  Future<void> _copyAll() async {
    await Clipboard.setData(ClipboardData(text: _log.exportText()));
    if (!mounted) return;
    _showSnack(AppLocalizations.of(context).diagnosticsLogsCopied);
  }

  Future<void> _copyEntry(LogEntry entry) async {
    await Clipboard.setData(ClipboardData(text: entry.format()));
    if (!mounted) return;
    _showSnack(AppLocalizations.of(context).diagnosticsEntryCopied);
  }

  void _clearLogs() {
    _log.clear();
    _showSnack(AppLocalizations.of(context).diagnosticsLogsCleared);
  }

  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  bool get _supportsUpload {
    if (!GetIt.instance.isRegistered<MediaServerClientFactory>()) return false;
    try {
      return GetIt.instance<MediaServerClientFactory>()
              .getActiveClient()
              .clientLogApi !=
          null;
    } catch (_) {
      return false;
    }
  }

  Future<void> _pickFilter() async {
    final l10n = AppLocalizations.of(context);
    final selected = await showFocusRestoringModalBottomSheet<_FilterChoice>(
      context: context,
      builder: (ctx) => SafeArea(
        child: RadioGroup<LogCategory?>(
          groupValue: _filter,
          onChanged: (value) => Navigator.pop(ctx, _FilterChoice(value)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<LogCategory?>(
                title: Text(l10n.diagnosticsAllCategories),
                value: null,
              ),
              for (final category in LogCategory.values)
                RadioListTile<LogCategory?>(
                  title: Text(_categoryLabel(l10n, category)),
                  value: category,
                ),
            ],
          ),
        ),
      ),
    );
    if (selected != null && mounted) {
      setState(() => _filter = selected.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return RequestInitialFocus(
      child: withCleanSettingsTypography(
        context,
        Scaffold(
          appBar: buildSettingsAppBar(
            context,
            Text(AppLocalizations.of(context).aboutDiagnosticsAndLogging),
          ),
          body: AnimatedBuilder(
            animation: _log,
            builder: (context, _) => _buildBody(context),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final enabled = _log.isEnabled;
    final count = _log.entryCount;
    final hasEntries = count > 0;

    final entries = _log.entries
        .where((e) => _filter == null || e.category == _filter)
        .toList()
        .reversed
        .toList();

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Section(title: l10n.diagnosticsLogging),
              SwitchPreferenceTile(
                preference: UserPreferences.diagnosticLoggingEnabled,
                title: l10n.diagnosticsEnableLogging,
                // Rule 13 (2026-09-25): "Seerr login" is "Discover sign-in";
                // round 13: no "to the server".
                subtitle: l10n.diagnosticsEnableLoggingSubtitle,
                icon: Icons.bug_report,
              ),
              SwitchPreferenceTile(
                preference: UserPreferences.crashReportsEnabled,
                // Was "Send crash reports to server" (rule 13, round 12).
                title: l10n.diagnosticsSendCrashReports,
                subtitle: l10n.diagnosticsSendCrashReportsSubtitle,
                icon: Icons.report_outlined,
              ),
              _Section(
                title: enabled
                    ? l10n.diagnosticsReportsCaptured(count)
                    : l10n.diagnosticsReports,
              ),
              _ActionTile(
                icon: Icons.cloud_upload,
                title: l10n.diagnosticsSendReport,
                subtitle: _sendSubtitle(l10n, enabled),
                enabled:
                    enabled && hasEntries && _supportsUpload && !_uploading,
                trailing: _uploading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : null,
                onTap: _sendReport,
              ),
              // tvOS has no clipboard (UIPasteboard is not there), so a copy
              // on the Apple TV went nowhere while the screen said "Logs
              // copied" (settings audit 2026-11-21). Not offered there; the
              // report above is the way to send them.
              if (_canCopy)
              _ActionTile(
                icon: Icons.copy_all,
                title: l10n.diagnosticsCopyAllLogs,
                subtitle: l10n.diagnosticsCopyAllLogsSubtitle,
                enabled: hasEntries,
                onTap: _copyAll,
              ),
              _ActionTile(
                icon: Icons.delete_outline,
                title: l10n.diagnosticsClearLogs,
                subtitle: l10n.diagnosticsClearLogsSubtitle,
                enabled: hasEntries,
                destructive: true,
                onTap: _clearLogs,
              ),
              _Section(
                title: _filter == null
                    ? l10n.diagnosticsRecentLogs
                    : l10n.diagnosticsRecentLogsFiltered(entries.length, count),
              ),
              _ActionTile(
                icon: Icons.filter_list,
                title: l10n.diagnosticsFilter,
                subtitle: _filter == null
                    ? l10n.diagnosticsAllCategories
                    : _categoryLabel(l10n, _filter!),
                enabled: enabled || hasEntries,
                trailing: const Icon(Icons.expand_more, size: 20),
                onTap: _pickFilter,
              ),
            ],
          ),
        ),
        if (entries.isEmpty)
          SliverToBoxAdapter(child: _buildEmptyState(context, enabled))
        else
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _LogTile(
                entry: entries[index],
                onTap: _canCopy ? () => _copyEntry(entries[index]) : () {},
              ),
              childCount: entries.length,
            ),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }

  String _sendSubtitle(AppLocalizations l10n, bool enabled) {
    if (!enabled) return l10n.diagnosticsEnableLoggingFirst;
    if (!_supportsUpload) return l10n.diagnosticsReportsNotTaken;
    if (_log.entryCount == 0) return l10n.diagnosticsNoEntriesYet;
    return l10n.diagnosticsSendReportSubtitle;
  }

  Widget _buildEmptyState(BuildContext context, bool enabled) {
    final l10n = AppLocalizations.of(context);
    final total = _log.entryCount;
    final filtered = _filter != null && total > 0;

    final IconData icon;
    final String message;
    if (filtered) {
      icon = Icons.filter_list_off;
      message = l10n.diagnosticsFilteredEmpty(
        _categoryLabel(l10n, _filter!),
        total,
      );
    } else if (enabled) {
      icon = Icons.hourglass_empty;
      message = l10n.diagnosticsNoLogEntries;
    } else {
      icon = Icons.toggle_off_outlined;
      message = l10n.diagnosticsLoggingOff;
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
      child: Column(
        children: [
          Icon(
            icon,
            size: 40,
            color: AppColorScheme.onSurface.withValues(alpha: 0.4),
          ),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }

  static String _categoryLabel(
    AppLocalizations l10n,
    LogCategory category,
  ) => switch (category) {
    LogCategory.general => l10n.general,
    LogCategory.media => l10n.diagnosticsCategoryMedia,
    LogCategory.seerr => l10n.diagnosticsCategoryDiscoverSignIn,
    LogCategory.network => l10n.network,
    LogCategory.auth => l10n.authentication,
    LogCategory.playback => l10n.playback,
    LogCategory.sync => l10n.diagnosticsCategorySync,
  };
}

class _FilterChoice {
  const _FilterChoice(this.value);
  final LogCategory? value;
}

class _Section extends StatelessWidget {
  const _Section({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: AppTypography.fontSizeSm,
          fontWeight: FontWeight.w600,
          color: AppColorScheme.accent,
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.trailing,
    this.enabled = true,
    this.destructive = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Widget? trailing;
  final bool enabled;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final accent = destructive
        ? AppColorScheme.statusRequested
        : AppColorScheme.accent;

    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: (_, event) {
        if (!event.logicalKey.isSelectKey) return KeyEventResult.ignored;
        if (event is KeyDownEvent && enabled) onTap();
        return KeyEventResult.handled;
      },
      child: TvFocusHighlight(
        builder: (context, focused) {
          // Light on every state: the row's frame carries focus (lift and
          // light). Text used to turn black for the white slab it sat on.
          final foreground = !enabled
              ? AppColorScheme.onSurface.withValues(alpha: 0.38)
              : (destructive ? accent : AppColorScheme.onSurface);
          final iconColor = !enabled
              ? AppColorScheme.onSurface.withValues(alpha: 0.38)
              : accent;

          return ListTile(
            enabled: enabled,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            leading: Icon(icon, color: iconColor),
            title: Text(
              title,
              style: TextStyle(
                fontSize: AppTypography.fontSizeSm,
                fontWeight: FontWeight.w600,
                color: foreground,
              ),
            ),
            subtitle: Text(
              subtitle,
              style: TextStyle(
                fontSize: AppTypography.fontSizeXs,
                color: foreground.withValues(alpha: 0.7),
              ),
            ),
            trailing: trailing,
            onTap: enabled ? onTap : null,
          );
        },
      ),
    );
  }
}

class _LogTile extends StatelessWidget {
  const _LogTile({required this.entry, required this.onTap});

  final LogEntry entry;
  final VoidCallback onTap;

  Color _levelColor() => switch (entry.level) {
    LogLevel.error => AppColorScheme.statusRequested,
    LogLevel.warning => AppColorScheme.statusPending,
    LogLevel.info => AppColorScheme.statusAvailable,
    LogLevel.debug => AppColorScheme.onSurface.withValues(alpha: 0.6),
  };

  @override
  Widget build(BuildContext context) {
    final time = entry.time;
    final hh = time.hour.toString().padLeft(2, '0');
    final mm = time.minute.toString().padLeft(2, '0');
    final ss = time.second.toString().padLeft(2, '0');
    final levelColor = _levelColor();

    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: (_, event) {
        if (!event.logicalKey.isSelectKey) return KeyEventResult.ignored;
        if (event is KeyDownEvent) onTap();
        return KeyEventResult.handled;
      },
      child: TvFocusHighlight(
        builder: (context, focused) {
          final textColor = AppColorScheme.onSurface;
          return ListTile(
            dense: true,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            onTap: onTap,
            leading: Container(
              width: 4,
              height: 40,
              decoration: BoxDecoration(
                color: levelColor,
                borderRadius: AppRadius.circular(2),
              ),
            ),
            title: Text(
              '$hh:$mm:$ss  ${entry.level.label}  ${entry.category.label}',
              style: TextStyle(
                fontSize: AppTypography.fontSize2xs,
                fontWeight: FontWeight.w600,
                color: levelColor,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.message,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: AppTypography.fontSizeXs,
                    color: textColor,
                  ),
                ),
                if (entry.error != null)
                  Text(
                    entry.error!,
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: AppTypography.fontSize2xs,
                      color: AppColorScheme.statusRequested,
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
