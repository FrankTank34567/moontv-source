import 'dart:async';

import 'package:server_core/server_core.dart';

import '../models/media_segment.dart';
import '../utils/media_segment_actions.dart';
import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../util/mtv_probe.dart';

class MediaSegmentService {
  final MediaServerClient _client;
  final FeatureDetector _featureDetector;
  final UserPreferences _prefs;

  List<MediaSegment> _segments = [];
  MediaSegment? _activeSegment;

  /// Segments already skipped automatically, until playback is seen at or
  /// before their start again.
  ///
  /// A skip is a seek to the segment's end, and most players land a frame
  /// short of a seek target, which is still inside the segment. That landing
  /// looks like a fresh entry once a sample past the end has reset
  /// [_activeSegment]. Under SyncPlay every client lands there at once, and
  /// each one that re-fired asked the group to skip again, which made
  /// everyone land there again: an endless loop of group seeks. Skipping a
  /// segment once, until a real rewind to its start, cannot loop.
  final Set<MediaSegment> _autoSkipped = <MediaSegment>{};

  List<MediaSegment> get segments => _segments;
  MediaSegment? get activeSegment => _activeSegment;

  MediaSegmentService(this._client, this._featureDetector, this._prefs);

  bool get isSupported => _featureDetector.supportsSkipSegments;

  Future<void> loadSegments(String itemId) async {
    _segments = [];
    _activeSegment = null;
    _autoSkipped.clear();
    if (!isSupported) return;

    try {
      final raw = await _client.itemsApi.getMediaSegments(itemId);
      _segments = raw.map((e) => MediaSegment.fromJson(e)).toList();
      mtvProbe('MTV-SEG loaded item=$itemId count=${_segments.length} '
          'types=${_segments.map((s) => s.type.name).toSet().join(",")}');
    } catch (e) {
      // NOT silent any more. This swallowed everything, so "no advert skip
      // button" and "the server refused the request" looked identical from the
      // outside, and the only way to tell them apart was to read the code.
      // Owner, 2026-09-14: "watching the shop talk after hours episode, i dont
      // see any advert skip buttons" -- with a silent catch there was nothing
      // to check.
      mtvProbe('MTV-SEG FAILED item=$itemId error=$e');
      _segments = [];
    }
  }

  void clear() {
    _segments = [];
    _activeSegment = null;
    _autoSkipped.clear();
  }

  /// The stored value laid over the shipped default, never the bare parse:
  /// a kind the stored string does not mention follows the default rather
  /// than falling to Off. The server's copy of this preference predates
  /// adverts being configurable and has no commercial entry, so the bare
  /// parse switched advert skipping off on every signed-in Apple TV.
  Map<MediaSegmentType, MediaSegmentAction> get actionMap =>
      effectiveMediaSegmentActions(
        _prefs.get(UserPreferences.mediaSegmentActions),
      );

  /// Names the last decision this made, so "no skip button" can be told apart
  /// from "no segment here" and from "a segment, and the household has this
  /// type set to do nothing".
  ///
  /// Added 2026-09-14 for the same reason the silent catch above was replaced:
  /// the owner reported no skip buttons on a recording the server says has three
  /// commercial segments, and from outside the app those two look identical.
  /// The load probe proved the segments arrive; this one covers the rest of the
  /// path. Deduplicated, because `checkPosition` runs on every position tick.
  String _lastDecision = '';
  static final _posField = RegExp(r' pos=-?\d+s');

  SegmentCheckResult checkPosition(Duration position) {
    if (_segments.isEmpty) {
      _probeDecision('none-loaded pos=${position.inSeconds}s');
      return SegmentCheckResult.none;
    }

    // Back at or before the start is a rewind into the segment on purpose,
    // so it is armed again. A landing just short of its end is not.
    _autoSkipped.removeWhere((segment) => position <= segment.start);

    for (final segment in _segments) {
      if (position >= segment.start && position < segment.end) {
        final action = actionMap[segment.type] ?? MediaSegmentAction.nothing;
        _probeDecision(
          'inside type=${segment.type.name} action=${action.name} '
          'seg=${segment.start.inSeconds}-${segment.end.inSeconds}s '
          'pos=${position.inSeconds}s active=${_activeSegment?.id == segment.id}',
        );
        // Seeks travel as whole milliseconds; a truncated end would still be
        // inside the segment.
        final skipTo = Duration(
          milliseconds: (segment.end.inMicroseconds + 999) ~/ 1000,
        );

        if (_activeSegment?.id == segment.id) {
          if (action == MediaSegmentAction.askToSkip) {
            return SegmentCheckResult(
              action: MediaSegmentAction.askToSkip,
              segment: segment,
              skipTo: skipTo,
              isNew: false,
            );
          }
          return SegmentCheckResult.none;
        }

        _activeSegment = segment;
        if (action == MediaSegmentAction.nothing) {
          return SegmentCheckResult.none;
        }

        final minDuration = action == MediaSegmentAction.skip
            ? const Duration(seconds: 1)
            : const Duration(seconds: 3);
        if (segment.duration < minDuration) {
          return SegmentCheckResult.none;
        }

        if (action == MediaSegmentAction.skip) {
          if (!_autoSkipped.add(segment)) return SegmentCheckResult.none;
          return SegmentCheckResult(
            action: MediaSegmentAction.skip,
            segment: segment,
            skipTo: skipTo,
          );
        }
        return SegmentCheckResult(
          action: MediaSegmentAction.askToSkip,
          segment: segment,
          skipTo: skipTo,
        );
      }
    }

    _activeSegment = null;
    _probeDecision(
      'outside pos=${position.inSeconds}s of ${_segments.length} segment(s)',
    );
    return SegmentCheckResult.none;
  }

  void _probeDecision(String line) {
    if (!mtvProbes) return;
    // Keyed without the position: the position changes every tick, so keying
    // on the whole line printed a line a second and pushed everything else
    // out of the 2,000-line report ring. The first line of each state keeps
    // its position, which is the one that matters.
    final key = line.replaceAll(_posField, '');
    if (key == _lastDecision) return;
    _lastDecision = key;
    mtvProbe('MTV-SEG decide $line');
  }
}

class SegmentCheckResult {
  final MediaSegmentAction action;
  final MediaSegment? segment;
  final Duration? skipTo;
  final bool isNew;

  const SegmentCheckResult({
    this.action = MediaSegmentAction.nothing,
    this.segment,
    this.skipTo,
    this.isNew = true,
  });

  static const none = SegmentCheckResult();

  bool get shouldSkip => action == MediaSegmentAction.skip;
  bool get shouldAsk => action == MediaSegmentAction.askToSkip;
  bool get isNone => action == MediaSegmentAction.nothing;
}
