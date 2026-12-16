sealed class User {
  String get id;
  String get name;
  String get serverId;
  String? get imageTag;
  bool get isAdministrator;
  bool get canDownload;
  bool get canManageSubtitles;
  bool get canManageCollections;

  /// The server policy's EnableLiveTvManagement: may this profile set up,
  /// change or stop recordings. Kids and Guest on the remote site may not
  /// (2026-09-27). True when the policy has never been read (a user stored by
  /// an older build), because the server refuses the write regardless and a
  /// recording household should not lose its rows to a missing field; every
  /// sign-in and every session start reads the real value.
  bool get canManageRecordings;

  /// The server policy's MaxParentalRating score, or null for no limit.
  int? get maxParentalRating;

  /// Whether this profile has an age limit at all.
  bool get isAgeLimited => maxParentalRating != null;

  /// Whether [maxParentalRating] was ever read from the server. False for a
  /// user stored by a build before the field existed, whose null means
  /// "unknown", not "no limit"; downloads fail closed until the next session
  /// start reads the policy (audit 2026-10-11, D-3).
  bool get parentalPolicyKnown => true;

  const User();
}

class PrivateUser extends User {
  @override
  final String id;
  @override
  final String name;
  @override
  final String serverId;
  final String accessToken;
  final DateTime lastUsed;
  @override
  final String? imageTag;
  @override
  final bool isAdministrator;
  @override
  final bool canDownload;
  @override
  final bool canManageSubtitles;
  @override
  final bool canManageCollections;
  @override
  final bool canManageRecordings;
  @override
  final int? maxParentalRating;
  @override
  final bool parentalPolicyKnown;

  const PrivateUser({
    required this.id,
    required this.name,
    required this.serverId,
    required this.accessToken,
    required this.lastUsed,
    this.imageTag,
    this.isAdministrator = false,
    this.canDownload = false,
    this.canManageSubtitles = false,
    this.canManageCollections = false,
    this.canManageRecordings = true,
    this.maxParentalRating,
    this.parentalPolicyKnown = true,
  });

  /// Without the access token: that lives in the Keychain
  /// (AuthenticationStore + CredentialStore, audit 2026-10-11, S-1). The
  /// store adds it back only where the Keychain could not take it.
  Map<String, dynamic> toJson() => {
        'name': name,
        'lastUsed': lastUsed.toIso8601String(),
        'imageTag': imageTag,
        'isAdministrator': isAdministrator,
        'canDownload': canDownload,
        'canManageSubtitles': canManageSubtitles,
        'canManageCollections': canManageCollections,
        'canManageRecordings': canManageRecordings,
        // Written only once read: a null with the key means no limit, no key
        // means never read, and a rewrite must not turn one into the other.
        if (parentalPolicyKnown) 'maxParentalRating': maxParentalRating,
      };

  factory PrivateUser.fromJson(
    String id,
    String serverId,
    Map<String, dynamic> json,
  ) {
    return PrivateUser(
      id: id,
      name: json['name'] as String? ?? '',
      serverId: serverId,
      accessToken: json['accessToken'] as String? ?? '',
      lastUsed: DateTime.tryParse(json['lastUsed'] as String? ?? '') ??
          DateTime.now(),
      imageTag: json['imageTag'] as String?,
      isAdministrator: json['isAdministrator'] as bool? ?? false,
      canDownload: json['canDownload'] as bool? ?? false,
      canManageSubtitles: json['canManageSubtitles'] as bool? ?? false,
      canManageCollections: json['canManageCollections'] as bool? ?? false,
      canManageRecordings: json['canManageRecordings'] as bool? ?? true,
      maxParentalRating: json['maxParentalRating'] as int?,
      // A record written before the field existed has no key at all; one
      // written since always has it, null meaning no limit.
      parentalPolicyKnown: json.containsKey('maxParentalRating'),
    );
  }

  PrivateUser copyWith({
    String? id,
    String? name,
    String? serverId,
    String? accessToken,
    DateTime? lastUsed,
    String? imageTag,
    bool? isAdministrator,
    bool? canDownload,
    bool? canManageSubtitles,
    bool? canManageCollections,
    bool? canManageRecordings,
    int? Function()? maxParentalRating,
  }) {
    return PrivateUser(
      id: id ?? this.id,
      name: name ?? this.name,
      serverId: serverId ?? this.serverId,
      accessToken: accessToken ?? this.accessToken,
      lastUsed: lastUsed ?? this.lastUsed,
      imageTag: imageTag ?? this.imageTag,
      isAdministrator: isAdministrator ?? this.isAdministrator,
      canDownload: canDownload ?? this.canDownload,
      canManageSubtitles: canManageSubtitles ?? this.canManageSubtitles,
      canManageCollections: canManageCollections ?? this.canManageCollections,
      canManageRecordings: canManageRecordings ?? this.canManageRecordings,
      maxParentalRating: maxParentalRating != null
          ? maxParentalRating()
          : this.maxParentalRating,
      // Setting the limit is reading the policy; copying keeps what was known.
      parentalPolicyKnown: maxParentalRating != null || parentalPolicyKnown,
    );
  }
}

class PublicUser extends User {
  @override
  final String id;
  @override
  final String name;
  @override
  final String serverId;
  final bool hasPassword;
  @override
  final String? imageTag;
  @override
  final bool isAdministrator;
  @override
  final bool canDownload;
  @override
  final bool canManageSubtitles;
  @override
  final bool canManageCollections;
  @override
  final bool canManageRecordings;
  @override
  final int? maxParentalRating;

  const PublicUser({
    required this.id,
    required this.name,
    required this.serverId,
    required this.hasPassword,
    this.imageTag,
    this.isAdministrator = false,
    this.canDownload = false,
    this.canManageSubtitles = false,
    this.canManageCollections = false,
    this.canManageRecordings = true,
    this.maxParentalRating,
  });
}
