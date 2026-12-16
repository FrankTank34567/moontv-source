import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:get_it/get_it.dart';

import '../../preference/user_preferences.dart';

const Set<String> sponsorBlockDefaultCategories = {
  'sponsor',
  'selfpromo',
  'interaction',
  'intro',
  'outro',
  'preview',
  'music_offtopic',
  'filler',
};

/// How many hex digits of the video id's SHA-256 a lookup names. Four is
/// what SponsorBlock's own clients send: 65,536 buckets, each shared by a
/// great many videos.
const int sponsorBlockHashPrefixLength = 4;

/// The bucket [videoId] is looked up under.
String sponsorBlockHashPrefix(String videoId) => sha256
    .convert(utf8.encode(videoId))
    .toString()
    .substring(0, sponsorBlockHashPrefixLength);

class SponsorBlockService {
  static const _requestTimeout = Duration(seconds: 4);
  static const _successTtl = Duration(hours: 12);
  static const _emptyTtl = Duration(minutes: 30);

  final Dio _dio;
  final bool Function() _isEnabled;
  final Map<String, _CacheEntry> _cache = <String, _CacheEntry>{};

  /// How many answers are remembered. Expired ones were never removed, so
  /// the map grew for as long as the app ran.
  static const int maxCachedAnswers = 128;

  @visibleForTesting
  int get debugCachedAnswers => _cache.length;

  void _remember(String key, _CacheEntry entry, DateTime now) {
    _cache.remove(key);
    _cache[key] = entry;
    if (_cache.length <= maxCachedAnswers) return;
    _cache.removeWhere((_, e) => !e.expiresAt.isAfter(now));
    while (_cache.length > maxCachedAnswers) {
      _cache.remove(_cache.keys.first);
    }
  }

  SponsorBlockService({Dio? dio, bool Function()? isEnabled})
      : _dio = dio ??
            Dio(
              BaseOptions(
                connectTimeout: _requestTimeout,
                receiveTimeout: _requestTimeout,
              ),
            ),
        _isEnabled = isEnabled ?? _sponsorBlockAllowed;

  /// Reads the consent gate. Defaults to refusing when preferences are not
  /// available yet, so a request can never slip out during startup.
  static bool _sponsorBlockAllowed() {
    if (!GetIt.instance.isRegistered<UserPreferences>()) return false;
    return GetIt.instance<UserPreferences>().get(
      UserPreferences.sponsorBlockEnabled,
    );
  }

  Future<List<SponsorBlockSegment>> fetchSegments(
    String videoId, {
    required Set<String> categories,
  }) async {
    // The only place in the app that contacts sponsor.ajay.app. Even by hash
    // prefix the request says a trailer is about to play, so it happens only
    // when the viewer has turned the setting on. Returning an empty list is exactly
    // what callers already handle when a video has no segments, so nothing
    // downstream needs to know about the gate.
    if (!_isEnabled()) return const <SponsorBlockSegment>[];

    final normalizedVideoId = videoId.trim();
    if (normalizedVideoId.isEmpty || categories.isEmpty) {
      return const <SponsorBlockSegment>[];
    }

    final sortedCategories = categories.toList()..sort();
    final cacheKey = '$normalizedVideoId|${sortedCategories.join(',')}';
    final now = DateTime.now();
    final cached = _cache[cacheKey];
    if (cached != null && cached.expiresAt.isAfter(now)) {
      return cached.segments;
    }

    try {
      // By hash prefix, not by video id (privacy audit 2026-11-15).
      // SponsorBlock's k-anonymity lookup: the request names only the first
      // [sponsorBlockHashPrefixLength] hex digits of the id's SHA-256, the service
      // answers every video in that bucket, and the one asked about is picked
      // out here. sponsor.ajay.app no longer learns which trailer is about to
      // play, only a bucket that thousands of videos share.
      final response = await _dio.get<List<dynamic>>(
        'https://sponsor.ajay.app/api/skipSegments/'
        '${sponsorBlockHashPrefix(normalizedVideoId)}',
        queryParameters: <String, dynamic>{
          'categories': jsonEncode(sortedCategories),
        },
        options: Options(
          sendTimeout: _requestTimeout,
          receiveTimeout: _requestTimeout,
        ),
      );

      final raw = <dynamic>[
        for (final video in response.data ?? const <dynamic>[])
          if (video is Map && video['videoID'] == normalizedVideoId)
            ...((video['segments'] as List?) ?? const <dynamic>[]),
      ];
      final parsed = _normalizeSegments(
        raw
            .whereType<Map>()
            .map(
              (entry) =>
                  SponsorBlockSegment.fromJson(entry.cast<String, dynamic>()),
            )
            .whereType<SponsorBlockSegment>()
            .toList(),
      );

      _remember(
        cacheKey,
        _CacheEntry(
          segments: parsed,
          expiresAt: now.add(parsed.isEmpty ? _emptyTtl : _successTtl),
        ),
        now,
      );
      return parsed;
    } catch (_) {
      _remember(
        cacheKey,
        _CacheEntry(
          segments: const <SponsorBlockSegment>[],
          expiresAt: now.add(_emptyTtl),
        ),
        now,
      );
      return const <SponsorBlockSegment>[];
    }
  }

  List<SponsorBlockSegment> _normalizeSegments(
    List<SponsorBlockSegment> segments,
  ) {
    if (segments.isEmpty) return const <SponsorBlockSegment>[];
    final ordered = List<SponsorBlockSegment>.from(segments)
      ..sort((a, b) => a.start.compareTo(b.start));

    final merged = <SponsorBlockSegment>[];
    for (final segment in ordered) {
      if (merged.isEmpty) {
        merged.add(segment);
        continue;
      }

      final last = merged.last;
      if (segment.start <= last.end) {
        merged[merged.length - 1] = SponsorBlockSegment(
          id: '${last.id}|${segment.id}',
          category: last.category,
          start: last.start,
          end: segment.end > last.end ? segment.end : last.end,
        );
      } else {
        merged.add(segment);
      }
    }

    return List.unmodifiable(merged);
  }
}

class SponsorBlockSegment {
  final String id;
  final String category;
  final Duration start;
  final Duration end;

  const SponsorBlockSegment({
    required this.id,
    required this.category,
    required this.start,
    required this.end,
  });

  Duration get duration => end - start;

  static SponsorBlockSegment? fromJson(Map<String, dynamic> json) {
    final range = json['segment'];
    if (range is! List || range.length < 2) return null;

    final startSeconds = _asDouble(range[0]);
    final endSeconds = _asDouble(range[1]);
    if (startSeconds == null || endSeconds == null) return null;
    if (startSeconds < 0 || endSeconds <= startSeconds) return null;

    final category = (json['category'] as String? ?? '').trim();
    if (category.isEmpty) return null;

    final start = Duration(milliseconds: (startSeconds * 1000).round());
    final end = Duration(milliseconds: (endSeconds * 1000).round());
    if (end <= start) return null;

    return SponsorBlockSegment(
      id: '$category:${start.inMilliseconds}-${end.inMilliseconds}',
      category: category,
      start: start,
      end: end,
    );
  }

  static double? _asDouble(dynamic value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }
}

class SponsorBlockSkipSession {
  static const _minSegmentDuration = Duration(milliseconds: 800);

  List<SponsorBlockSegment> _segments = const <SponsorBlockSegment>[];
  SponsorBlockSegment? _activeSegment;

  void setSegments(List<SponsorBlockSegment> segments) {
    _segments = segments;
    _activeSegment = null;
  }

  void clear() {
    _segments = const <SponsorBlockSegment>[];
    _activeSegment = null;
  }

  SponsorBlockSkipDecision checkPosition(Duration position) {
    if (_segments.isEmpty) {
      _activeSegment = null;
      return SponsorBlockSkipDecision.none;
    }

    for (final segment in _segments) {
      if (position >= segment.start && position < segment.end) {
        if (segment.duration < _minSegmentDuration) {
          return SponsorBlockSkipDecision.none;
        }

        if (_activeSegment?.id == segment.id) {
          return SponsorBlockSkipDecision.none;
        }

        _activeSegment = segment;
        return SponsorBlockSkipDecision(skipTo: segment.end, segment: segment);
      }
    }

    _activeSegment = null;
    return SponsorBlockSkipDecision.none;
  }
}

class SponsorBlockSkipDecision {
  final Duration? skipTo;
  final SponsorBlockSegment? segment;

  const SponsorBlockSkipDecision({this.skipTo, this.segment});

  static const none = SponsorBlockSkipDecision();

  bool get shouldSkip => skipTo != null;
}

class _CacheEntry {
  final List<SponsorBlockSegment> segments;
  final DateTime expiresAt;

  const _CacheEntry({required this.segments, required this.expiresAt});
}
