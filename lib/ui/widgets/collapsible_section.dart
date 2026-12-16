import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../auth/repositories/user_repository.dart';
import 'focus/focusable_wrapper.dart';

/// Collapsible section headers, app-wide (the owner, 2026-10-17: "I'd like to be
/// able to collapse the sections to move around them more quickly.").
///
/// ONE MECHANISM, three parts:
///
///  * [CollapsedSections], the memory: which sections this person has
///    folded, by a stable key ("recording-manager/requested",
///    "settings/live-tv/Channels"), kept on the device under the person's
///    Jellyfin id, so one person folding a group does not fold it for the
///    next person to sign in. Everything starts open.
///  * [CollapsibleSectionHeader], the control: the section's own heading,
///    made a focus stop. Select folds or unfolds it. A folded section draws
///    nothing below its heading but the count of what it holds, so on a
///    television Up and Down go heading to heading over a folded group: the
///    quick way down a long screen.
///  * [collapsibleSections], for a screen that lays its sections out as one
///    flat list of children (every Settings page does: a heading, then its
///    rows): it finds the headings and folds what follows each.
class CollapsedSections extends ChangeNotifier {
  CollapsedSections({PreferenceStore? store, String? Function()? userId})
      : _storeOverride = store,
        _userIdOverride = userId;

  static CollapsedSections instance = CollapsedSections();

  final PreferenceStore? _storeOverride;
  final String? Function()? _userIdOverride;

  PreferenceStore? get _store {
    if (_storeOverride != null) return _storeOverride;
    final getIt = GetIt.instance;
    return getIt.isRegistered<PreferenceStore>()
        ? getIt<PreferenceStore>()
        : null;
  }

  String get _person {
    if (_userIdOverride != null) return _userIdOverride() ?? 'anyone';
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<UserRepository>()) return 'anyone';
    return getIt<UserRepository>().currentUser?.id ?? 'anyone';
  }

  String get _key => 'collapsed_sections_v1_$_person';

  /// Folded this session before the store answered (or with no store).
  final Map<String, Set<String>> _memory = <String, Set<String>>{};

  Set<String> _read() {
    final store = _store;
    // Per store as well as per person: a new sign-in, or a test's fresh
    // store, never reads another's folds out of memory.
    final slot = '${identityHashCode(store)}:$_person';
    final cached = _memory[slot];
    if (cached != null) return cached;
    final stored = store?.getStringList(_key) ?? const <String>[];
    return _memory[slot] = stored.toSet();
  }

  bool isCollapsed(String sectionKey) => _read().contains(sectionKey);

  Future<void> setCollapsed(String sectionKey, bool collapsed) async {
    final set = _read();
    final changed = collapsed ? set.add(sectionKey) : set.remove(sectionKey);
    if (!changed) return;
    notifyListeners();
    await _store?.setStringList(_key, set.toList(growable: false));
  }

  Future<void> toggle(String sectionKey) =>
      setCollapsed(sectionKey, !isCollapsed(sectionKey));

  @visibleForTesting
  void debugForget() => _memory.clear();
}

/// A section heading that folds its section.
///
/// [child] is the screen's own heading widget, drawn unchanged; this adds the
/// fold mark beside it, the focus stop, and, when folded, how many things
/// the section holds ("3"), so a folded group is never mistaken for an empty
/// one.
class CollapsibleSectionHeader extends StatelessWidget {
  final String sectionKey;
  final Widget child;

  /// What the section holds, said when it is folded. Null says nothing.
  final int? count;

  /// The heading's words, for VoiceOver.
  final String label;
  final FocusNode? focusNode;
  final CollapsedSections? sections;

  const CollapsibleSectionHeader({
    super.key,
    required this.sectionKey,
    required this.label,
    required this.child,
    this.count,
    this.focusNode,
    this.sections,
  });

  @override
  Widget build(BuildContext context) {
    final memory = sections ?? CollapsedSections.instance;
    return ListenableBuilder(
      listenable: memory,
      builder: (context, _) {
        final folded = memory.isCollapsed(sectionKey);
        final dim = AppColorScheme.onSurface.withValues(alpha: 0.6);
        return FocusableWrapper(
          focusNode: focusNode,
          autoScroll: true,
          disableScale: true,
          borderRadius: 10,
          // TODO(l10n)
          semanticLabel: folded
              ? '$label, folded${count == null ? '' : ', $count'}'
              : '$label, open',
          onSelect: () => memory.toggle(sectionKey),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(child: child),
              if (folded && count != null)
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Text(
                    '$count',
                    style: TextStyle(
                      color: dim,
                      fontSize: AppTypography.fontSizeSm,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Icon(
                  folded ? Icons.chevron_right : Icons.expand_more,
                  color: dim,
                  size: AppTypography.fontSizeLg * 1.3,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Draws [children] only while [sectionKey] is open.
class CollapsibleSectionBody extends StatelessWidget {
  final String sectionKey;
  final List<Widget> children;
  final CollapsedSections? sections;

  const CollapsibleSectionBody({
    super.key,
    required this.sectionKey,
    required this.children,
    this.sections,
  });

  @override
  Widget build(BuildContext context) {
    final memory = sections ?? CollapsedSections.instance;
    return ListenableBuilder(
      listenable: memory,
      builder: (context, _) {
        if (memory.isCollapsed(sectionKey)) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: children,
        );
      },
    );
  }
}

/// Folds a flat list of section children: every child for which
/// [headingText] answers a heading starts a section that runs to the next
/// heading. Children before the first heading are left as they are. The key
/// of each section is `<screenKey>/<heading>`.
List<Widget> collapsibleSections(
  String screenKey,
  List<Widget> children, {
  required String? Function(Widget child) headingText,
  CollapsedSections? sections,
}) {
  final out = <Widget>[];
  String? heading;
  Widget? headingWidget;
  var body = <Widget>[];

  void flush() {
    final text = heading;
    final widget = headingWidget;
    if (text == null || widget == null) return;
    final key = '$screenKey/$text';
    out
      ..add(CollapsibleSectionHeader(
        key: ValueKey<String>('section-header:$key'),
        sectionKey: key,
        label: text,
        sections: sections,
        child: widget,
      ))
      ..add(CollapsibleSectionBody(
        key: ValueKey<String>('section-body:$key'),
        sectionKey: key,
        sections: sections,
        children: body,
      ));
  }

  for (final child in children) {
    final text = headingText(child);
    if (text != null) {
      flush();
      heading = text;
      headingWidget = child;
      body = <Widget>[];
    } else if (heading == null) {
      out.add(child);
    } else {
      body.add(child);
    }
  }
  flush();
  return out;
}
