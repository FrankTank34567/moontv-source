/// House sync: several Moon TV screens of one server watching one thing
/// together (the server scripts the design notes; the
/// Unified Search plugin's `/UnifiedSearch/HouseSync` routes).
///
/// A SEPARATE interface for the reason `LiveBufferApi` is one: test fakes
/// `implements UnifiedSearchApi` directly, and a new member there stops every
/// one of them compiling. Callers ask `is HouseSyncApi`.
///
/// Every answer is a status and a body, never a throw for a refusal (404 is
/// "no such sync" or an older plugin, 403 a profile that may not, 409 a
/// screen that cannot); a network failure throws.
library;

class HouseSyncReply {
  const HouseSyncReply(this.status, this.body);

  final int status;
  final Map<String, dynamic> body;

  bool get ok => status >= 200 && status < 300 && body['Ok'] != false;

  String? get message => body['Message'] is String ? body['Message'] as String : null;
}

abstract class HouseSyncApi {
  /// `GET /UnifiedSearch/HouseSync/Time`: {Rx, Tx}, the server's ms.
  Future<HouseSyncReply> houseSyncTime();

  /// `POST /UnifiedSearch/HouseSync/Hello`.
  Future<HouseSyncReply> houseSyncHello({required int protocol, required String kind});

  /// `GET /UnifiedSearch/HouseSync/Screens`.
  Future<HouseSyncReply> houseSyncScreens({String? itemId, bool live = false});

  /// `POST /UnifiedSearch/HouseSync/Groups`.
  Future<HouseSyncReply> houseSyncCreate({
    required List<String> invite,
    required Map<String, dynamic> content,
    required Map<String, dynamic> play,
  });

  Future<HouseSyncReply> houseSyncGroup(String groupId);

  Future<HouseSyncReply> houseSyncJoin(String groupId);

  Future<HouseSyncReply> houseSyncEvent(String groupId, Map<String, dynamic> body);

  Future<HouseSyncReply> houseSyncBeat(String groupId, {int? posMs});

  Future<HouseSyncReply> houseSyncInvite(String groupId, List<String> invite);

  Future<HouseSyncReply> houseSyncLeave(String groupId, String reason);
}
