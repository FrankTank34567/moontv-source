/// The Apple TV's saved caption styles (Settings > Accessibility > Subtitles
/// and Captioning > Style), as the native bridge lists them, and what came of
/// asking it to switch to one.
///
/// The host half is `listCaptionProfiles` and `setCaptionProfile` on
/// `moonfin/appletv_system` (tvos/Runner/AppleTvSystemChannel.swift, commit
/// e1eb252f7). This file only parses and names results; the calls themselves
/// are made by [AppleTvAccessibility], and the picker that shows them is
/// lib/ui/screens/settings/system_caption_styles_screen.dart (plan
/// .spec/TVOS27-FULL-ADOPTION-PLAN-2026-09-24.md, batch D1).
library;

import 'package:flutter/foundation.dart';

import '../../playback/system_caption_style.dart';

/// One saved caption style.
@immutable
class CaptionProfile {
  const CaptionProfile({
    required this.id,
    required this.name,
    required this.active,
    required this.style,
  });

  /// Apple's id for it: "a non-human-readable ID"
  /// (MACaptionAppearanceCopyProfileIDs). Only ever handed back to the host.
  final String id;

  /// "A human-readable name of the provided profileID"
  /// (MACaptionAppearanceCopyProfileName), shown as it is.
  final String name;

  /// Whether it is the style the Apple TV is using now.
  final bool active;

  /// How it looks, read by the host as if it were active. Null when the host
  /// could not read it (Apple does not say its read runs before the call
  /// returns; the host sends null rather than another style's look). A null
  /// style is listed by name with no sample line.
  final SystemCaptionStyle? style;
}

/// Everything `listCaptionProfiles` answered.
@immutable
class CaptionProfiles {
  const CaptionProfiles({required this.activeId, required this.profiles});

  /// The style in use, or null if the host did not say.
  final String? activeId;
  final List<CaptionProfile> profiles;

  /// Builds from the channel payload
  /// `{"activeId": String, "profiles": [{"id", "name", "active", "style"}]}`.
  /// Null when [raw] is not that shape at all. An entry without a text id is
  /// left out, since it could not be chosen; an entry without a name shows its
  /// id rather than a blank row. Which style is in use follows `activeId` when
  /// the host sent one, and each entry's own `active` otherwise.
  static CaptionProfiles? fromMap(Object? raw) {
    if (raw is! Map) return null;
    final list = raw['profiles'];
    if (list is! List) return null;
    final activeId = raw['activeId'] is String ? raw['activeId'] as String : null;
    final profiles = <CaptionProfile>[];
    for (final entry in list) {
      if (entry is! Map) continue;
      final id = entry['id'];
      if (id is! String || id.isEmpty) continue;
      final name = entry['name'];
      final style = entry['style'];
      profiles.add(
        CaptionProfile(
          id: id,
          name: name is String && name.trim().isNotEmpty ? name : id,
          active: activeId != null ? id == activeId : entry['active'] == true,
          style: style is Map
              ? SystemCaptionStyle.fromMap(style.cast<Object?, Object?>())
              : null,
        ),
      );
    }
    return CaptionProfiles(activeId: activeId, profiles: profiles);
  }
}

/// What came of asking the Apple TV to use a style.
enum CaptionProfileSetOutcome {
  /// The host read the style back as the one in use.
  accepted,

  /// The host answered false (the style in use did not change to it), or the
  /// call failed. Whether tvOS lets an app other than Settings change the
  /// style has not been tried on the box, so this is the expected answer if
  /// it does not.
  notAccepted,

  /// The host refused the id with `unknown_caption_profile`: it is not one of
  /// the styles the Apple TV has now (deleted in Settings since the list was
  /// read, for example).
  unknownStyle,
}

/// Where the picker reads and sets caption styles. [AppleTvAccessibility] in
/// the app; a fake in tests. It notifies when the caption appearance changes,
/// so the list can be read again.
abstract interface class CaptionProfileSource implements Listenable {
  /// Null when the styles could not be read.
  Future<CaptionProfiles?> listCaptionProfiles();

  Future<CaptionProfileSetOutcome> setCaptionProfile(String id);
}
