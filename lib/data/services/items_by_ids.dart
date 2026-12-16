import 'dart:math' as math;

import 'package:server_core/server_core.dart';

/// How many ids go in one `GET /Users/{uid}/Items?Ids=` request.
///
/// A 32-character id and its comma are 35 bytes once the comma is
/// percent-encoded; 50 of them are under 2 KB, comfortably inside the 8 KB
/// request line Kestrel accepts by default. On 2026-09-24 the On Now row
/// asked for 500 ids in one request (a 17 KB URL) and the server answered
/// 414 twice during the Home load, so the row had no cards at all.
const int kItemsByIdsPerRequest = 50;

/// `GET /Items?Ids=` for [ids] of any length: at most [perRequest] ids per
/// request, the requests in flight together, the answer shaped like one
/// `getItems` response with the items in the order of [ids].
///
/// Duplicate and empty ids are dropped before the requests go out; an id
/// the server does not return is simply absent from `Items`. Anything one
/// request throws, the whole call throws, as a single request would have.
Future<Map<String, dynamic>> getItemsByIds(
  ItemsApi api,
  List<String> ids, {
  String? fields,
  String? enableImageTypes,
  int? imageTypeLimit,
  int perRequest = kItemsByIdsPerRequest,
}) async {
  assert(perRequest > 0);
  final wanted = <String>[];
  final seen = <String>{};
  for (final id in ids) {
    if (id.isEmpty || !seen.add(id)) continue;
    wanted.add(id);
  }
  if (wanted.isEmpty) {
    return <String, dynamic>{'Items': <dynamic>[], 'TotalRecordCount': 0};
  }
  final chunks = <List<String>>[
    for (var i = 0; i < wanted.length; i += perRequest)
      wanted.sublist(i, math.min(i + perRequest, wanted.length)),
  ];
  final responses = await Future.wait(<Future<Map<String, dynamic>>>[
    for (final chunk in chunks)
      api.getItems(
        ids: chunk,
        fields: fields,
        enableImageTypes: enableImageTypes,
        imageTypeLimit: imageTypeLimit,
        enableTotalRecordCount: false,
      ),
  ]);
  final byId = <String, Map<String, dynamic>>{};
  for (final response in responses) {
    for (final raw in (response['Items'] as List?) ?? const <dynamic>[]) {
      if (raw is! Map) continue;
      final id = raw['Id']?.toString();
      if (id == null || id.isEmpty) continue;
      byId[id] = raw.cast<String, dynamic>();
    }
  }
  final items = <Map<String, dynamic>>[
    for (final id in wanted)
      if (byId[id] case final item?) item,
  ];
  return <String, dynamic>{'Items': items, 'TotalRecordCount': items.length};
}
