import '../models/media_segment.dart';
import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';

/// Segment types that can be given an action of their own, in the order they
/// are offered in settings. [MediaSegmentType.unknown] is deliberately absent:
/// it is the parser's fallback for a type this build does not recognise, not
/// something a user can meaningfully configure.
const List<MediaSegmentType> configurableMediaSegmentTypes = <MediaSegmentType>[
  MediaSegmentType.intro,
  MediaSegmentType.recap,
  MediaSegmentType.preview,
  MediaSegmentType.commercial,
  MediaSegmentType.outro,
];

/// The action's name as it appears in the stored preference.
///
/// [MediaSegmentAction.nothing] is written as `doNothing` because that is what
/// the preset values used before this was configurable per type. Any
/// unrecognised name parses back to [MediaSegmentAction.nothing], so the two
/// round trip.
String mediaSegmentActionName(MediaSegmentAction action) => switch (action) {
  MediaSegmentAction.skip => 'skip',
  MediaSegmentAction.askToSkip => 'askToSkip',
  MediaSegmentAction.nothing => 'doNothing',
};

MediaSegmentAction mediaSegmentActionFromName(String value) =>
    switch (value.trim()) {
      'skip' => MediaSegmentAction.skip,
      'askToSkip' => MediaSegmentAction.askToSkip,
      _ => MediaSegmentAction.nothing,
    };

/// Reads the `type:action` pairs out of a stored preference value.
///
/// Malformed entries are skipped rather than thrown on. This is read on every
/// position tick during playback, so one bad entry must not take the skip
/// prompt with it.
Map<MediaSegmentType, MediaSegmentAction> parseMediaSegmentActions(String raw) {
  final actions = <MediaSegmentType, MediaSegmentAction>{};
  for (final part in raw.split(',')) {
    final pair = part.split(':');
    if (pair.length != 2) continue;
    final name = pair[0].trim();
    // Reaching for the first letter of a nameless entry throws.
    if (name.isEmpty) continue;
    final type = MediaSegmentType.fromServerString(
      name[0].toUpperCase() + name.substring(1),
    );
    actions[type] = mediaSegmentActionFromName(pair[1]);
  }
  return actions;
}

/// Writes the pairs back out in [configurableMediaSegmentTypes] order.
///
/// Types with no entry are left out rather than written as `doNothing`. An
/// absent type is not Off: [effectiveMediaSegmentActions] fills it in from
/// the shipped default when the value is read. Off is only ever written
/// out loud, as `doNothing`, so that a value with a type missing from it and
/// a value with that type switched off can never be confused.
String serializeMediaSegmentActions(
  Map<MediaSegmentType, MediaSegmentAction> actions,
) {
  final parts = <String>[];
  for (final type in configurableMediaSegmentTypes) {
    final action = actions[type];
    if (action == null) continue;
    parts.add('${type.name}:${mediaSegmentActionName(action)}');
  }
  return parts.join(',');
}

/// What each configurable type does, once the stored value has been laid over
/// the shipped default.
///
/// This is the only reading of the preference that playback and the settings
/// screen may use. [parseMediaSegmentActions] alone is not enough, because a
/// type it does not mention is absent, and absent used to be treated as Off
/// at both call sites. The Moonbase store on the server still holds the
/// value this app shipped before adverts were configurable,
/// `intro:askToSkip,outro:askToSkip`, and PluginSyncService writes that
/// string over the local default with no merge, on sign-in and on every
/// settingsUpdated. Read as "absent is Off", it switched advert skipping off
/// on every Apple TV in the household the moment it signed in, while a
/// fresh install with no server said the opposite (item 1.1, 2026-09-18).
///
/// Read as "absent is the shipped default", the same stored value asks about
/// adverts, which is what the default promises. A type the viewer has turned
/// off is stored as `doNothing` and stays Off; a type nobody has ever set
/// follows the default. The server's copy is corrected the first time a
/// skipping setting is written on this device, because
/// [withMediaSegmentAction] writes every type out in full.
Map<MediaSegmentType, MediaSegmentAction> effectiveMediaSegmentActions(
  String raw,
) {
  final actions = parseMediaSegmentActions(
    UserPreferences.mediaSegmentActions.defaultValue,
  );
  actions.addAll(parseMediaSegmentActions(raw));
  return actions;
}

/// The stored value with [type] set to [action], leaving other types alone.
///
/// Every configurable type is written out, including the ones [raw] never
/// mentioned, which take the action they were already getting from the
/// shipped default. A value this produced is complete: nothing in it is left
/// to be filled in later, and Off is written as `doNothing`. It is also the
/// value that reaches the server on the next push, which is how a server
/// copy that predates advert skipping gets its missing types back.
String withMediaSegmentAction(
  String raw,
  MediaSegmentType type,
  MediaSegmentAction action,
) {
  final actions = effectiveMediaSegmentActions(raw);
  actions[type] = action;
  return serializeMediaSegmentActions(actions);
}
