import 'package:jellyfin_preference/jellyfin_preference.dart';

import '../util/platform_detection.dart';
import 'user_preferences.dart';

/// How one row of buttons is arranged, kept per kind of device. A phone and a
/// TV want very different rows, and these settings follow the user between
/// devices, so each keeps its own arrangement rather than the last one edited
/// winning.
class ButtonLayout {
  const ButtonLayout({
    required this.hiddenTv,
    required this.hiddenMobile,
    required this.hiddenDesktop,
    required this.orderTv,
    required this.orderMobile,
    required this.orderDesktop,
    this.defaultHiddenTv = const <String>{},
  });

  /// The buttons a TV starts with switched off, for a person who has never
  /// set this row there (the owner, 2026-11-21, Player Buttons: Cast and crew,
  /// Zoom, Info, Favorite and Watch Together off until switched on).
  ///
  /// NEVER SET versus SET. Both stored values are synced, and every device
  /// that pushes its settings sends them, so an empty string comes back from
  /// the server for a person who never touched the row: empty cannot mean
  /// "chose nothing hidden". So a choice is written with [chosenMark] in the
  /// hidden list (an id no button has, harmless to an older build), and the
  /// row counts as set once either value holds anything: a hidden button,
  /// the mark, or an order. A person who had set the row before keeps exactly
  /// what they had; only a row nobody set takes [defaultHiddenTv].
  final Set<String> defaultHiddenTv;

  /// See [defaultHiddenTv].
  static const String chosenMark = '*';

  /// These hold the buttons switched off rather than the ones left on, so a
  /// button the app starts offering later shows up for people who already have
  /// a list.
  final Preference<String> hiddenTv;
  final Preference<String> hiddenMobile;
  final Preference<String> hiddenDesktop;

  final Preference<String> orderTv;
  final Preference<String> orderMobile;
  final Preference<String> orderDesktop;

  Preference<String> get hiddenPreference =>
      _forThisDevice(hiddenTv, hiddenMobile, hiddenDesktop);

  Preference<String> get orderPreference =>
      _forThisDevice(orderTv, orderMobile, orderDesktop);

  Set<String> hidden(UserPreferences prefs) {
    if (!isSet(prefs)) return {..._defaultHiddenHere};
    return _ids(prefs.get(hiddenPreference)).toSet()..remove(chosenMark);
  }

  /// Whether the person has set this row on this kind of device (see
  /// [defaultHiddenTv]).
  bool isSet(UserPreferences prefs) =>
      prefs.get(hiddenPreference).trim().isNotEmpty ||
      prefs.get(orderPreference).trim().isNotEmpty;

  Set<String> get _defaultHiddenHere =>
      PlatformDetection.useLeanbackUi ? defaultHiddenTv : const <String>{};

  /// [ids] as the stored hidden list: with [chosenMark] where this kind of
  /// device has defaults, so "nothing hidden" is a choice that stays one.
  String encodeHidden(Iterable<String> ids) => [
    if (_defaultHiddenHere.isNotEmpty) chosenMark,
    for (final id in ids)
      if (id != chosenMark) id,
  ].join(',');

  /// Writes the defaults as the person's own before their first change, so
  /// a first move (which writes only the order) does not switch the
  /// default-off buttons on by making the row count as set.
  Future<void> keepDefaultsAsChosen(UserPreferences prefs) async {
    if (isSet(prefs) || _defaultHiddenHere.isEmpty) return;
    await prefs.set(hiddenPreference, encodeHidden(_defaultHiddenHere));
  }

  /// [all] rearranged into the order the user put this device's buttons in.
  /// Anything they never placed, such as a button added since they last
  /// touched this, follows the placed button it was declared after, so it
  /// lands where it belongs rather than at the end of the row.
  List<T> ordered<T>(
    List<T> all,
    String Function(T) idOf,
    UserPreferences prefs,
  ) {
    final stored = _ids(prefs.get(orderPreference));
    if (stored.isEmpty) return all;

    final placed = <String, int>{
      for (var i = 0; i < stored.length; i++) stored[i]: i,
    };
    final ranked = <({int rank, int declared, T item})>[];
    var carried = -1;
    for (var i = 0; i < all.length; i++) {
      carried = placed[idOf(all[i])] ?? carried;
      ranked.add((rank: carried, declared: i, item: all[i]));
    }
    ranked.sort((a, b) {
      final byRank = a.rank.compareTo(b.rank);
      return byRank != 0 ? byRank : a.declared.compareTo(b.declared);
    });
    return [for (final entry in ranked) entry.item];
  }

  Preference<String> _forThisDevice(
    Preference<String> tv,
    Preference<String> mobile,
    Preference<String> desktop,
  ) {
    if (PlatformDetection.useLeanbackUi) return tv;
    if (PlatformDetection.useMobileUi) return mobile;
    return desktop;
  }

  static List<String> _ids(String stored) =>
      stored.split(',').where((id) => id.isNotEmpty).toList();
}
