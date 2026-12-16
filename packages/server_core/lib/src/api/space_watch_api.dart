/// Space Watch, Live TV channel N.4 (the server scripts
/// the design notes; the owner, 2026-12-09): what Moon TV asks
/// about it beside its picture, which is asked for as Ship Watch's is
/// (`DrawnChannelsApi`). All of it through the household's Unified Search
/// plugin, and none of it says where the house is.
///
/// A separate interface for the reason `ShipWatchApi` is one.
library;

import 'package:characters/characters.dart';

abstract class SpaceWatchApi {
  /// `GET /UnifiedSearch/Space/Now`: the one quiet line, or null when there
  /// is nothing to say (nearly always). Throws [SpaceWatchNotHere] on a
  /// server without the route: there is no point in asking it again soon.
  Future<SpaceWatchLine?> spaceWatchLine();

  /// `GET /UnifiedSearch/Space/Tips`: seeing and photographing the northern
  /// lights. Null on a server without Space Watch.
  Future<SpaceWatchTips?> spaceWatchTips();

  /// `GET /UnifiedSearch/Space/Settings`: the house's switches for the
  /// channel. Null when this account may not change them (an administrator
  /// with no age limit may), or the server has no Space Watch.
  Future<SpaceWatchSwitches?> spaceWatchSwitches();

  /// `PUT /UnifiedSearch/Space/Settings`: one switch. Throws when it was not
  /// saved.
  Future<SpaceWatchSwitches> setSpaceWatchSwitch(String name, bool on);
}

/// This server has no Space Watch routes (a 404).
class SpaceWatchNotHere implements Exception {
  const SpaceWatchNotHere();
}

/// "Northern lights overhead now. Step outside and look up."
class SpaceWatchLine {
  const SpaceWatchLine({required this.night, required this.text, required this.until});

  /// The night it belongs to (the evening's date, `2026-12-10`): a device
  /// shows one line a night.
  final String night;
  final String text;

  /// When these words stop being true.
  final DateTime until;

  /// Null for anything out of shape: never half a line.
  static SpaceWatchLine? fromJson(Object? json) {
    final line = json is Map ? json['line'] : null;
    if (line is! Map) return null;
    final night = line['night'], text = line['text'], until = line['until'];
    if (night is! String || !RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(night)) return null;
    if (text is! String || text.trim().isEmpty || text.length > 120) return null;
    if (until is! num || until <= 0) return null;
    return SpaceWatchLine(
      night: night,
      text: text.trim(),
      until: DateTime.fromMillisecondsSinceEpoch(until.toInt() * 1000, isUtc: true),
    );
  }
}

/// One tip: a few words, then two or three short lines.
class SpaceWatchTip {
  const SpaceWatchTip(this.title, this.lines);
  final String title;
  final List<String> lines;

  static const int titleMax = 60;
  static const int lineMax = 160;

  /// Cut by whole characters as a person counts them, so an emoji or an
  /// accented letter at the limit is kept or left out, never split.
  static String _clip(String s, int max) {
    final c = s.characters;
    return c.length <= max ? s : '${c.take(max - 1).toString().trimRight()}\u2026';
  }

  static List<SpaceWatchTip> listFrom(Object? json) => <SpaceWatchTip>[
        if (json is List)
          for (final t in json.take(20))
            if (t is Map && t['title'] is String && t['lines'] is List)
              SpaceWatchTip(_clip(t['title'] as String, titleMax), <String>[
                for (final l in (t['lines'] as List).take(6))
                  if (l is String) _clip(l, lineMax),
              ]),
      ];
}

class SpaceWatchTips {
  const SpaceWatchTips({this.see = const <SpaceWatchTip>[], this.photo = const <SpaceWatchTip>[]});

  /// Seeing them tonight. Empty while the house does not show the lights yet
  /// (its three quiet weeks) or does not know its place.
  final List<SpaceWatchTip> see;

  /// Photographing them with an iPhone's own Camera.
  final List<SpaceWatchTip> photo;

  static SpaceWatchTips? fromJson(Object? json) {
    if (json is! Map) return null;
    final t = SpaceWatchTips(
        see: SpaceWatchTip.listFrom(json['see']),
        photo: SpaceWatchTip.listFrom(json['photo']));
    return t.see.isEmpty && t.photo.isEmpty ? null : t;
  }
}

/// The house's switches, by the names the server uses.
class SpaceWatchSwitches {
  const SpaceWatchSwitches(this.on);

  static const String satellites = 'satellites';
  static const String figures = 'figures';
  static const String line = 'line';

  final Map<String, bool> on;

  bool operator [](String name) => on[name] ?? true;

  static SpaceWatchSwitches? fromJson(Object? json) {
    if (json is! Map) return null;
    final from = json['settings'] is Map ? json['settings'] as Map : json;
    final on = <String, bool>{
      for (final n in const [satellites, figures, line])
        if (from[n] is bool) n: from[n] as bool,
    };
    return on.isEmpty ? null : SpaceWatchSwitches(Map.unmodifiable(on));
  }
}
