sealed class ServerAdditionState {
  const ServerAdditionState();
}

class ServerConnecting extends ServerAdditionState {
  final String address;
  const ServerConnecting({required this.address});
}

class ServerUnableToConnect extends ServerAdditionState {
  final List<String> candidatesTried;
  final String? lastCandidate;
  final String? lastErrorType;
  final int? lastStatusCode;
  final String? lastErrorMessage;

  /// Every address tried was https: the person typed https://, and the app
  /// never falls back to plain http on its own (security review 2026-11-17,
  /// M1). The failure message tells them so.
  final bool encryptedOnly;

  const ServerUnableToConnect({
    required this.candidatesTried,
    this.encryptedOnly = false,
    this.lastCandidate,
    this.lastErrorType,
    this.lastStatusCode,
    this.lastErrorMessage,
  });
}

class ServerConnected extends ServerAdditionState {
  final String id;
  final Map<String, dynamic> publicInfo;
  const ServerConnected({required this.id, required this.publicInfo});
}
