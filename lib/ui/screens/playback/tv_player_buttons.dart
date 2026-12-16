/// The Player Buttons the Apple TV's normal players gained on 2026-11-21
/// (the owner: "build the remaining buttons into the NORMAL TV players ... use each
/// one's existing menu or panel"): what each one reads from the item, and
/// the lists Speed, Chapters and Cast and crew open.
///
/// Every list is the television's own question box ([TrackSelectorDialog]),
/// the one Subtitles, Audio and Picture quality already open from the same
/// drawer. Info is the drawer's own detail panel (the remote's Info button,
/// `expandDetail`), Watch Together the group sheet every player opens
/// (`SyncPlayPlayerButton.showSheet`), Favorite the same call the item page
/// makes (`ItemMutationRepository.setFavorite`), Zoom the picture's own
/// `setZoomMode`. Chapters, Cast and crew and Watch Together open over the
/// paused picture (the owner, 2026-09-26: menus over the paused picture); the
/// hosts pause before and play on after, when they paused.
library;

import 'package:flutter/widgets.dart';

import '../../../l10n/app_localizations.dart';
import '../../../preference/preference_constants.dart';
import '../../widgets/track_selector_dialog.dart';
import 'touch_player.dart' show TouchPlayerChrome;

/// The speeds offered, as on the iPhone and iPad.
const List<double> kTvPlayerSpeeds = [0.5, 0.75, 1.0, 1.25, 1.5, 2.0];

/// "1.5x".
String tvSpeedLabel(double speed) => TouchPlayerChrome.speedLabel(speed);

/// One chapter of a film or episode.
@immutable
class TvChapter {
  const TvChapter(this.name, this.start);
  final String name;
  final Duration start;
}

/// [raw]'s chapters (`Chapters`: `Name`, `StartPositionTicks`), in order.
/// Empty when it has none.
List<TvChapter> tvChaptersOf(Map<String, dynamic>? raw) {
  final list = raw?['Chapters'];
  if (list is! List) return const [];
  final out = <TvChapter>[];
  for (final c in list) {
    if (c is! Map) continue;
    final ticks = c['StartPositionTicks'];
    if (ticks is! num) continue;
    final name = (c['Name']?.toString() ?? '').trim();
    out.add(TvChapter(name, Duration(microseconds: ticks ~/ 10)));
  }
  out.sort((a, b) => a.start.compareTo(b.start));
  return out;
}

/// One person in it.
@immutable
class TvPerson {
  const TvPerson(this.name, this.role);
  final String name;

  /// "as Jack" for an actor, the job for anyone else; may be empty.
  final String role;
}

/// [raw]'s people (`People`: `Name`, `Role`, `Type`), actors first as the
/// item page lists them.
List<TvPerson> tvPeopleOf(Map<String, dynamic>? raw) {
  final list = raw?['People'];
  if (list is! List) return const [];
  final actors = <TvPerson>[];
  final crew = <TvPerson>[];
  for (final p in list) {
    if (p is! Map) continue;
    final name = (p['Name']?.toString() ?? '').trim();
    if (name.isEmpty) continue;
    final role = (p['Role']?.toString() ?? '').trim();
    final type = (p['Type']?.toString() ?? '').trim();
    if (type == 'Actor' || type == 'GuestStar') {
      actors.add(TvPerson(name, role));
    } else {
      crew.add(TvPerson(name, role.isNotEmpty ? role : type));
    }
  }
  return [...actors, ...crew];
}

/// Whether [raw] is one of the person's Favorites.
bool tvIsFavorite(Map<String, dynamic>? raw) {
  final data = raw?['UserData'];
  return data is Map && data['IsFavorite'] == true;
}

/// Fit, then Auto Crop, then Stretch, then Fit.
ZoomMode tvNextZoomMode(ZoomMode mode) =>
    ZoomMode.values[(mode.index + 1) % ZoomMode.values.length];

String tvZoomLabel(AppLocalizations l10n, ZoomMode mode) => switch (mode) {
  ZoomMode.fit => l10n.fit,
  ZoomMode.autoCrop => l10n.autoCrop,
  ZoomMode.stretch => l10n.stretch,
};

/// The words for [context], English where no table is mounted (the hosts'
/// tests mount them bare, as the drawer allows).
AppLocalizations tvPlayerButtonsL10n(BuildContext context) =>
    Localizations.of<AppLocalizations>(context, AppLocalizations) ??
    lookupAppLocalizations(const Locale('en'));

/// The chapter [position] is in, or -1 before the first.
int tvChapterAt(List<TvChapter> chapters, Duration position) {
  var at = -1;
  for (var i = 0; i < chapters.length; i++) {
    if (chapters[i].start <= position) at = i;
  }
  return at;
}

String _clock(Duration d) {
  final h = d.inHours;
  final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
  final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
  return h > 0 ? '$h:$m:$s' : '${d.inMinutes}:$s';
}

/// The three lists, opened as Picture quality's is: [opened] and [closed]
/// are the host's (its stage's sheet state and its focus).
abstract final class TvPlayerButtonMenus {
  static AppLocalizations _l10n(BuildContext context) =>
      Localizations.of<AppLocalizations>(context, AppLocalizations) ??
      lookupAppLocalizations(const Locale('en'));

  /// The speed picked, or null when the list was closed.
  static Future<double?> speed(
    BuildContext context, {
    required double current,
    VoidCallback? opened,
    VoidCallback? closed,
  }) async {
    final l10n = _l10n(context);
    opened?.call();
    final row = await TrackSelectorDialog.show(
      context,
      title: l10n.playerTooltipPlaybackSpeed,
      options: [
        for (final s in kTvPlayerSpeeds) TrackOption(label: tvSpeedLabel(s)),
      ],
      selectedIndex: kTvPlayerSpeeds.indexWhere((s) => (s - current).abs() < 0.01),
      useRootNavigator: false,
    );
    closed?.call();
    if (row == null || row < 0 || row >= kTvPlayerSpeeds.length) return null;
    return kTvPlayerSpeeds[row];
  }

  /// Where the chapter picked starts, or null when the list was closed.
  static Future<Duration?> chapters(
    BuildContext context, {
    required List<TvChapter> chapters,
    required Duration position,
    VoidCallback? opened,
    VoidCallback? closed,
  }) async {
    if (chapters.isEmpty) return null;
    final l10n = _l10n(context);
    opened?.call();
    final row = await TrackSelectorDialog.show(
      context,
      title: l10n.chapters,
      options: [
        for (var i = 0; i < chapters.length; i++)
          TrackOption(
            label: chapters[i].name.isEmpty
                ? '${i + 1}'
                : chapters[i].name,
            subtitle: _clock(chapters[i].start),
          ),
      ],
      selectedIndex: tvChapterAt(chapters, position),
      useRootNavigator: false,
    );
    closed?.call();
    if (row == null || row < 0 || row >= chapters.length) return null;
    return chapters[row].start;
  }

  /// Who is in it. A row picked closes the list; nothing else happens.
  static Future<void> castAndCrew(
    BuildContext context, {
    required List<TvPerson> people,
    VoidCallback? opened,
    VoidCallback? closed,
  }) async {
    if (people.isEmpty) return;
    final l10n = _l10n(context);
    opened?.call();
    await TrackSelectorDialog.show(
      context,
      title: l10n.castAndCrew,
      options: [
        for (final p in people)
          TrackOption(label: p.name, subtitle: p.role.isEmpty ? null : p.role),
      ],
      useRootNavigator: false,
    );
    closed?.call();
  }
}
