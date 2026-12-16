/// What a plain-http server's `/System/Info/Public` said about who it is,
/// against the Id saved for it (security review 2026-11-17, M3).
enum ServerIdentityVerdict {
  /// It answered with the saved Id: the stored token may go.
  same,

  /// Nothing was saved yet (a server added before the check existed): its
  /// answer becomes the saved Id.
  learned,

  /// It answered with ANOTHER server's Id: a different server now sits at the
  /// saved address (another house's network, a reused address). The stored
  /// token must not go to it.
  different,

  /// No usable answer (offline, slow, no Id). The token is not sent by the
  /// check; what follows behaves as before, so the offline experience holds.
  unknown,
}

ServerIdentityVerdict compareServerIdentity(
  String? saved,
  Map<String, dynamic>? info,
) {
  final answered = info?['Id']?.toString().trim();
  if (answered == null || answered.isEmpty) {
    return ServerIdentityVerdict.unknown;
  }
  if (saved == null || saved.isEmpty) return ServerIdentityVerdict.learned;
  return saved.toLowerCase() == answered.toLowerCase()
      ? ServerIdentityVerdict.same
      : ServerIdentityVerdict.different;
}
