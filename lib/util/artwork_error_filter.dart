import 'dart:async';

/// Whether an error the app's crash handlers caught is a picture that did not
/// load: a 404 for an item's artwork, a header timeout as the box wakes up, a
/// dropped connection while fetching a poster.
///
/// the owner, 2026-10-23 ("yes"; TODO-LOG 2026-10-23 21:30 local time item 4): six of the
/// crash reports from 10-19 to 10-23 were exactly these. The card shows its
/// fallback picture and nothing is wrong with the app, so they are kept in the
/// diagnostic log (the evidence of missing artwork stays) but never become a
/// crash report that goes to the server on its own.
///
/// Matched by what the failure is, not by its words:
/// - anything Flutter reports from its image pipeline
///   (`library == 'image resource service'`, ImageStreamCompleter.reportError);
/// - the cache manager's "Invalid statusCode: 404" (HttpExceptionWithStatus)
///   and Flutter's own NetworkImageLoadException, wherever they surface;
/// - a timeout or a network error whose stack runs through the artwork
///   fetchers (image_file_service.dart's 20 s header timeout, the cache
///   manager, cached_network_image, an ImageProvider).
///
/// Type names are compared as text so this file needs neither dart:io (the web
/// build has none) nor the cache manager's internals.
bool isArtworkLoadFailure(
  Object error,
  StackTrace? stack, {
  String? library,
}) {
  if (library == 'image resource service') return true;
  final type = error.runtimeType.toString();
  if (_artworkErrorTypes.contains(type)) return true;
  if (error is TimeoutException || _networkErrorTypes.contains(type)) {
    final frames = stack?.toString() ?? '';
    return _artworkFrames.any(frames.contains);
  }
  return false;
}

/// Errors that only an image fetch throws.
const _artworkErrorTypes = {
  'HttpExceptionWithStatus',
  'NetworkImageLoadException',
};

/// Errors any network read throws; artwork only when the stack says so.
const _networkErrorTypes = {
  'SocketException',
  'HttpException',
  'ClientException',
  'HandshakeException',
  'TlsException',
};

/// Frames of the code that fetches artwork.
const _artworkFrames = [
  'image_file_service.dart',
  'package:flutter_cache_manager/',
  'package:cached_network_image/',
  'bounded_network_image.dart',
  'painting/image_provider.dart',
  'painting/_network_image_io.dart',
];
