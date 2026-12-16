import 'package:dio/dio.dart';

/// The sentence the server wrote when it said no, or null when the failure was
/// anything else.
///
/// Since 2026-09-27 the search routes refuse some actions for a profile on
/// purpose, and say why in plain words: a request for a title above the
/// profile's age limit ("The Matrix is rated R, which is above what this
/// profile can request."), a title with no age rating, or a recording from a
/// profile that may not record. Those come back as HTTP 403 with a JSON body
/// carrying `message`. Before this, every failure read "Couldn't do that right
/// now. Try again in a moment.", which for a refusal is untrue: trying again
/// gets the same answer.
///
/// A 403 counts, and a 409 whose body says `refused: true` (the request
/// route's Fitness and no-series refusals, 2026-10-24). A 5xx, a 409 that does
/// not say so, or a network error is a real failure and keeps the caller's own
/// fallback wording.
String? refusalMessageOf(Object error) {
  if (error is! DioException) return null;
  final response = error.response;
  if (response == null) return null;
  final status = response.statusCode;
  final data = response.data;
  // A 409 is a refusal only when it says so (2026-10-24): "Fitness requests
  // aren't set up at this house yet, so nothing was requested." and "This
  // can't be requested as a series yet ...". Trying again gets the same
  // answer, so it must not read as "try again later".
  final refused409 = status == 409 && data is Map && data['refused'] == true;
  if (status != 403 && !refused409) return null;
  if (data is Map) {
    final message = data['message'] ?? data['Message'];
    if (message is String && message.trim().isNotEmpty) {
      return message.trim();
    }
  }
  return null;
}
