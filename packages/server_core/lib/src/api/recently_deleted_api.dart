import '../models/recently_deleted_models.dart';

/// Recently Deleted and "Keep until I delete" per rule (Unified Search,
/// 2026-10-05; the server scripts the design notes section 5).
///
/// A SEPARATE interface for the reason `DataBudgetApi` is one: test fakes
/// `implements UnifiedSearchApi` directly, and a new member there stops every
/// one of them compiling. Callers ask `is RecentlyDeletedApi`; a server without
/// the routes answers 404 or 503, which these methods throw, and the app then
/// draws none of the new pieces.
abstract class RecentlyDeletedApi {
  /// `GET /UnifiedSearch/RecentlyDeleted`. Throws on 503/404/network.
  Future<RecentlyDeletedListing> recentlyDeleted();

  /// `POST /UnifiedSearch/RecentlyDeleted/Restore {Key}`: TiVo's "Recover
  /// this show". 200/202/403/404/409 are answers; anything else throws.
  Future<RecycleActionResult> restoreDeleted(String key);

  /// `POST /UnifiedSearch/RecentlyDeleted/Purge {Key, Confirm: true}`: TiVo's
  /// "Permanently Delete", sent only after the viewer said Yes to "Do you
  /// want to permanently delete this recording?".
  Future<RecycleActionResult> purgeDeleted(String key);

  /// Permanently delete a batch of Recently Deleted items by key ("Delete
  /// all", the owner 2026-11-07): `POST /UnifiedSearch/RecentlyDeleted/PurgeAll`
  /// with `Confirm: true`. The answer names every key that did not go.
  Future<RecyclePurgeAllResult> purgeAllDeleted(List<String> keys);

  /// `GET /UnifiedSearch/RecentlyDeleted/Requests/{id}` for a 202.
  Future<RecycleActionResult> recycleRequest(String requestId);
}

/// `POST /UnifiedSearch/Rules/{id}/Settings` with only the keeping keys:
/// TiVo's OnePass "Keep until" and "Keep at most", for a Watch For rule, a
/// team rule or a series recording alike (the design notes
/// section 5, "Keeping settings on every rule").
///
/// A SEPARATE interface for the reason `DataBudgetApi` is one. The repository
/// asks `is RuleKeepingApi`, and offers the rows only on a rule whose own row
/// carried `KeepUntil` and `KeepEditable: true`, which is the only signal that
/// this server takes the write. Throws on anything but a 2xx.
abstract class RuleKeepingApi {
  Future<RuleKeepingAnswer> setRuleKeeping({
    required String id,
    String? keepUntil,
    int? keepAtMost,
  });
}

/// `GET /UnifiedSearch/Shelf/Item/{itemId}`: what deleting an item would mean
/// at this house (2026-10-17). A SEPARATE interface for the reason
/// [RecentlyDeletedApi] is one. Throws on 404/503/network; the caller then
/// treats the delete as an ordinary one.
abstract class ShelfItemApi {
  Future<ShelfItemAnswer> shelfItem(String itemId);
}
