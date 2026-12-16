import 'package:get_it/get_it.dart';

import '../../auth/models/user.dart';
import '../../auth/repositories/user_repository.dart';
import '../../demo/demo_mode.dart';

/// What the signed-in profile may do with recordings and requests, read from
/// its own server policy (the owner, 2026-09-27: Kids and Guest keep requests
/// "but should only work for things in their age scope", and neither may
/// record).
///
/// This decides what the app OFFERS. The server decides what is allowed and
/// refuses the rest on its own, so a stale or missing answer here can only
/// show a row that the server then declines, never let something through.
/// That is why "not known" reads as [unrestricted]: a recording household
/// never loses its record rows to a profile that has not been read yet.
class ProfileRights {
  /// The policy's EnableLiveTvManagement: record, Watch For, change or stop a
  /// rule, cancel a request.
  final bool canRecord;

  /// The policy has a MaxParentalRating. Requests shown to this profile are
  /// only the ones the server says are within its age scope.
  final bool ageLimited;

  /// Whether the Recording Manager lists the household's standing rules to
  /// this profile. A profile that may record sees them (and changes them);
  /// one that may not sees requests only (the owner, 2026-09-27), EXCEPT in the
  /// demo (design proposal P3, review 2026-11-09): the demo's profile may
  /// not record, and without its sample rule the Manager was an empty
  /// screen. There the rules are shown read-only ([canRecord] still false:
  /// nothing opens, nothing moves, and the demo server refuses every write).
  final bool seesRules;

  const ProfileRights({
    this.canRecord = true,
    this.ageLimited = false,
    bool? seesRules,
  }) : seesRules = seesRules ?? canRecord;

  static const ProfileRights unrestricted = ProfileRights();

  factory ProfileRights.ofUser(User? user) => user == null
      ? unrestricted
      : ProfileRights(
          canRecord: user.canManageRecordings,
          ageLimited: user.isAgeLimited,
          seesRules: user.canManageRecordings || DemoMode.instance.isActive,
        );

  /// The signed-in profile, or [unrestricted] when nobody is signed in (or in
  /// a test that never registered a [UserRepository]).
  static ProfileRights current() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<UserRepository>()) return unrestricted;
    return ProfileRights.ofUser(getIt<UserRepository>().currentUser);
  }

  @override
  bool operator ==(Object other) =>
      other is ProfileRights &&
      other.canRecord == canRecord &&
      other.ageLimited == ageLimited &&
      other.seesRules == seesRules;

  @override
  int get hashCode => Object.hash(canRecord, ageLimited, seesRules);

  @override
  String toString() => 'ProfileRights(canRecord: $canRecord, '
      'ageLimited: $ageLimited, seesRules: $seesRules)';
}
