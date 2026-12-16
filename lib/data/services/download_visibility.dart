/// Age limits on downloads (DOWNLOADS-2026-10-10 section 4; the owner 2026-09-28:
/// "any user with an age restriction should only be displayed things for that
/// restriction").
///
/// Downloads belong to the device, and several profiles share a phone. A
/// download is shown to a profile when the profile has no limit, when it made
/// the download itself (Jellyfin had already scoped the item to it), or when
/// the item's rating is within its limit. An unrated download someone else made
/// is not shown to a limited profile: fail closed, as the guide does.
library;

import '../../auth/models/user.dart';
import '../utils/age_scope.dart';

/// The signed-in profile, as far as downloads go.
typedef DownloadViewer = ({String? userId, int? maxScore});

/// A [DownloadViewer.maxScore] meaning the profile's age limit has never been
/// read (a user stored by a build before the field existed). Below every
/// rating's score, so nothing rated passes, and named so the refusal can say
/// why (audit 2026-10-11, D-3).
const int kAgeLimitUnknown = -1;

/// The viewer record for [user]. A user whose policy was never read is
/// limited to its own downloads until the next session start reads it:
/// failing open there let an old record see everything.
DownloadViewer downloadViewerOf(User? user, {String? fallbackUserId}) {
  if (user == null) return (userId: fallbackUserId, maxScore: null);
  return (
    userId: user.id,
    maxScore: user.parentalPolicyKnown ? user.maxParentalRating : kAgeLimitUnknown,
  );
}

String? ratingOfMetadata(Map<String, dynamic> metadata) {
  final official = metadata['OfficialRating'];
  if (official is String && official.trim().isNotEmpty) return official;
  final custom = metadata['CustomRating'];
  if (custom is String && custom.trim().isNotEmpty) return custom;
  return null;
}

bool downloadVisibleTo(
  DownloadViewer viewer, {
  required String? ownerUserId,
  required Map<String, dynamic> metadata,
}) {
  final max = viewer.maxScore;
  if (max == null) return true;
  if (ownerUserId != null && ownerUserId == viewer.userId) return true;
  final score = ageScoreOf(ratingOfMetadata(metadata));
  return score != null && score <= max;
}

/// Why [metadata] may not be downloaded by [viewer] now, or null when it may.
String? downloadRefusal(DownloadViewer viewer, Map<String, dynamic> metadata) {
  if (isStillRecording(metadata)) {
    return 'This is still being recorded. Download it when the recording ends.';
  }
  final max = viewer.maxScore;
  if (max == null) return null;
  if (max == kAgeLimitUnknown) {
    return 'This profile\'s age limit has not been read yet. '
        'Sign in again, then download.';
  }
  final rating = ratingOfMetadata(metadata);
  final score = ageScoreOf(rating);
  // Fail closed, as viewing does: an unreadable or missing rating is not a
  // pass (audit 2026-10-11, D-3; until then it was allowed here and hidden
  // in the list, the two halves disagreeing).
  if (score == null) {
    return 'Not rated, so this profile\'s age limit does not allow it.';
  }
  if (score > max) {
    return 'Rated $rating, above this profile\'s age limit.';
  }
  return null;
}

/// An in-progress DVR recording: Jellyfin lists it as a `Recording` (or with
/// `Status: InProgress`) until the file is finished.
bool isStillRecording(Map<String, dynamic> metadata) {
  if (metadata['Type'] == 'Recording') return true;
  final status = metadata['Status'];
  return status is String && status.toLowerCase() == 'inprogress';
}
