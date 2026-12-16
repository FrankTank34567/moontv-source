import 'package:server_core/server_core.dart';

class Server {
  final String id;
  final String name;
  final String address;
  final String version;
  final ServerType serverType;
  final String? loginDisclaimer;
  final bool splashscreenEnabled;
  final bool setupCompleted;
  final DateTime dateAdded;
  final DateTime dateLastAccessed;

  /// The server's own Id (`/System/Info/Public` Id), learned when it was
  /// added or on the first launch that reached it. Before a stored token goes
  /// to a plain-http server the app checks it still answers with this Id
  /// (security review 2026-11-17, M3). Null for a server saved before then.
  final String? serverIdentity;

  /// Whether the connection to this server is unencrypted (plain http). The
  /// in-app tunnel's loopback address is not: it rides an encrypted tunnel.
  bool get isUnencrypted {
    final uri = Uri.tryParse(address);
    if (uri == null || uri.scheme.toLowerCase() != 'http') return false;
    final host = uri.host.toLowerCase();
    return host != '127.0.0.1' && host != 'localhost' && host != '::1';
  }

  const Server({
    required this.id,
    required this.name,
    required this.address,
    required this.version,
    required this.serverType,
    this.loginDisclaimer,
    this.splashscreenEnabled = false,
    this.setupCompleted = true,
    required this.dateAdded,
    DateTime? dateLastAccessed,
    this.serverIdentity,
  }) : dateLastAccessed = dateLastAccessed ?? dateAdded;

  Server copyWith({
    String? name,
    String? address,
    String? version,
    ServerType? serverType,
    String? loginDisclaimer,
    bool? splashscreenEnabled,
    bool? setupCompleted,
    DateTime? dateLastAccessed,
    String? serverIdentity,
  }) {
    return Server(
      id: id,
      name: name ?? this.name,
      address: address ?? this.address,
      version: version ?? this.version,
      serverType: serverType ?? this.serverType,
      loginDisclaimer: loginDisclaimer ?? this.loginDisclaimer,
      splashscreenEnabled: splashscreenEnabled ?? this.splashscreenEnabled,
      setupCompleted: setupCompleted ?? this.setupCompleted,
      dateAdded: dateAdded,
      dateLastAccessed: dateLastAccessed ?? this.dateLastAccessed,
      serverIdentity: serverIdentity ?? this.serverIdentity,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'address': address,
        'version': version,
        'serverType': serverType.name,
        'loginDisclaimer': loginDisclaimer,
        'splashscreenEnabled': splashscreenEnabled,
        'setupCompleted': setupCompleted,
        'dateAdded': dateAdded.toIso8601String(),
        'dateLastAccessed': dateLastAccessed.toIso8601String(),
        if (serverIdentity != null) 'serverIdentity': serverIdentity,
      };

  factory Server.fromJson(String id, Map<String, dynamic> json) {
    return Server(
      id: id,
      name: json['name'] as String? ?? '',
      address: json['address'] as String? ?? '',
      version: json['version'] as String? ?? '',
      serverType: ServerType.values.firstWhere(
        (t) => t.name == json['serverType'],
        orElse: () => ServerType.jellyfin,
      ),
      loginDisclaimer: json['loginDisclaimer'] as String?,
      splashscreenEnabled: json['splashscreenEnabled'] as bool? ?? false,
      setupCompleted: json['setupCompleted'] as bool? ?? true,
      dateAdded: DateTime.tryParse(json['dateAdded'] as String? ?? '') ??
          DateTime.now(),
      dateLastAccessed:
          DateTime.tryParse(json['dateLastAccessed'] as String? ?? ''),
      serverIdentity: json['serverIdentity'] as String?,
    );
  }
}
