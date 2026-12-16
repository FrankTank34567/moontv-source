/// Holds the Calm library in memory so a break costs the server nothing.
///
/// THE ONE REQUEST HAPPENS EARLY, NEVER AT A BREAK. The weighting tags ride
/// along in the ordinary item list, so one fetch gives the selection engine
/// everything it will ever need: the ids, the lengths, the tags. After that
/// the choice at a break is arithmetic over a few dozen entries. That is the
/// whole of "zero server cost by design" from the tier 3 plan.
///
/// IT ALSO ANSWERS "IS THERE ANY CALM AT ALL", which the settings screen
/// needs before it can honestly offer a control that replaces adverts with
/// Calm. On 2026-09-19 the answer was one clip, because the sixteen bought
/// masters are on a volume CT<n> has no mount for yet. An empty or
/// unreachable library is a live case here, not a hypothetical.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../../util/mtv_probe.dart';
import 'calm_availability.dart';
import 'calm_clip.dart';
import 'calm_video_format.dart';

export 'calm_availability.dart';

/// The name of the library on this server.
///
/// Matching by name is the only handle there is: the Calm library has no
/// collection type of its own and never will, because Jellyfin has no
/// category for "ambient vistas". It is the same word the owner named the feature
/// with, so the two cannot drift apart without somebody noticing.
const String kCalmLibraryName = 'Calm!';

/// Reduce a library name to the letters and digits in it, folded to lower
/// case, so a decorated name still matches an undecorated one.
///
/// the owner renamed the library from "Calm" to "Calm!" on 2026-09-19. A plain
/// comparison would have switched the whole feature off silently the moment
/// the server was renamed and before a new build reached the televisions,
/// and nothing would have said so: [CalmAvailability.empty] is a legitimate
/// answer that the settings screen reports as "there is nothing in Calm to
/// play yet". A defect that presents as a correct-looking empty state is the
/// worst kind to leave available, so the punctuation is simply not part of
/// the comparison. "Calm", "Calm!", "calm " and "CALM!!" all resolve; a
/// genuinely different library still does not.
String calmNameKey(String raw) =>
    raw.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');

/// Intermediates the ingest leaves beside the finished file.
///
/// server-calm-ingest.sh writes the pre-injection copy as
/// `<base>.orig-no-clli.mp4` next to the real one, and on 2026-09-19 one of
/// those was indexed and showing as a second moon. It is the same footage
/// with the wrong mastering metadata, which is exactly the thing most likely
/// to make a television renegotiate, so it must never be chosen. Narrow on
/// purpose: real clips are named `calm-<subject>-<nn>.mp4` and cannot
/// collide with this.
const String kCalmIngestIntermediateSuffix = '.orig-no-clli';

/// How many views named like the Calm library are worth asking.
///
/// MEASURED 2026-09-19. Renaming the library to "Calm!" left a GHOST: the old
/// "Calm" view stayed in /UserViews while disappearing from
/// /Library/VirtualFolders, and asking that id for its items answered HTTP
/// 400. One rename leaves at most one ghost, so two is the case that actually
/// happened and three is the margin. This is a bound on the work, not a
/// policy: the point is that a viewer never waits behind a queue of dead
/// libraries.
const int kCalmLibraryCandidateLimit = 3;

/// How long a candidate that still has a rival gets to answer.
///
/// Applied only while there is something left to fall back to. The last
/// candidate is awaited for as long as it takes, so a single slow library
/// still loads instead of being reported as [CalmAvailability.unavailable] --
/// a timeout that can invent "not now" out of "slow" would be a worse defect
/// than the one this file is fixing. A timeout stops the waiting, not the
/// request; the abandoned answer is simply never read.
const Duration kCalmLibraryCandidateTimeout = Duration(seconds: 8);

class CalmLibraryService extends ChangeNotifier {
  CalmLibraryService(this._client);

  final MediaServerClient _client;

  CalmAvailability _availability = CalmAvailability.unknown;
  List<CalmClip> _clips = const <CalmClip>[];
  Future<void>? _inFlight;

  CalmAvailability get availability => _availability;

  /// The clips, in the order the server listed them. Empty until a load has
  /// succeeded.
  List<CalmClip> get clips => List<CalmClip>.unmodifiable(_clips);

  /// True when there is something to play. The settings screen and
  /// [resolveCalmBreakPlan] both hang off this one answer.
  bool get hasClips => _clips.isNotEmpty;

  /// Loads once. Safe to call from every screen that cares; concurrent calls
  /// share the one request.
  Future<void> ensureLoaded() {
    if (_availability == CalmAvailability.ready) return Future<void>.value();
    return refresh();
  }

  /// Loads again, whatever the current state. Concurrent calls share the one
  /// request rather than stacking up.
  Future<void> refresh() {
    final existing = _inFlight;
    if (existing != null) return existing;
    final future = _load().whenComplete(() => _inFlight = null);
    _inFlight = future;
    return future;
  }

  Future<void> _load() async {
    try {
      final candidates = await _findLibraryIds();
      if (candidates.isEmpty) {
        // The server answered and has no library by that name. That is a real
        // answer, and it is "there is no Calm", not "we could not tell".
        _settle(CalmAvailability.empty, const <CalmClip>[]);
        mtvProbe('MTV-CALM no library named $kCalmLibraryName');
        return;
      }

      // A GHOST CANNOT WIN. Trusting the first matching view is what cost the
      // household the feature on 2026-09-19: two views answered to the name,
      // one of them dead, and the dead one was asked. So every candidate gets
      // a turn, best first, and the one that actually has clips is the one
      // the app settles on.
      var anyAnswered = false;
      for (var i = 0; i < candidates.length; i++) {
        final id = candidates[i];
        final isLast = i == candidates.length - 1;
        final List<CalmClip> clips;
        try {
          var request = _client.itemsApi.getItems(
            parentId: id,
            recursive: true,
            includeItemTypes: const <String>['Movie', 'Video', 'Episode'],
            // Tags is the whole point. Path is read only to drop the ingest's
            // intermediates, and never shown to anyone. MediaSources carries
            // the range, frame rate and size the server measured off the
            // file, which is reported on the cue; it is read from the stream
            // rather than from a tag because a tag can be stale and a
            // measurement cannot.
            fields: 'Tags,Path,MediaSources',
            enableTotalRecordCount: false,
          );
          if (!isLast) request = request.timeout(kCalmLibraryCandidateTimeout);
          clips = _parseClips(await request);
        } catch (e) {
          // This one is dead. Not the library's verdict, just this view's.
          mtvProbe('MTV-CALM view $id did not answer ($e)');
          continue;
        }
        anyAnswered = true;
        if (clips.isNotEmpty) {
          _settle(CalmAvailability.ready, clips);
          mtvProbe('MTV-CALM loaded ${clips.length} clip(s) from view $id');
          return;
        }
        mtvProbe('MTV-CALM view $id answered with nothing in it');
      }

      if (anyAnswered) {
        // Somebody answered, and what they had was nothing. "There is nothing
        // in Calm to play yet" is the honest sentence for that.
        _settle(CalmAvailability.empty, const <CalmClip>[]);
        return;
      }
      // Every candidate threw. Only now is it fair to say we could not tell.
      _settle(CalmAvailability.unavailable, const <CalmClip>[]);
      mtvProbe('MTV-CALM no view named $kCalmLibraryName would answer');
    } catch (e) {
      // NOT silent, for the same reason MediaSegmentService stopped being
      // silent on 2026-09-14: "no Calm" and "the request failed" look
      // identical from the outside, and the difference decides whether the
      // settings control says "not yet" or "not now".
      _settle(CalmAvailability.unavailable, const <CalmClip>[]);
      mtvProbe('MTV-CALM FAILED $e');
    }
  }

  /// Every view that could be the Calm library, best first.
  ///
  /// RETURNS ALL OF THEM, not the first. Jellyfin can hold two views under
  /// one name: a rename on 2026-09-19 left the old "Calm" in /UserViews after
  /// it had gone from /Library/VirtualFolders, and that stale id answers HTTP
  /// 400. Whichever of the two came first in the list decided whether the
  /// feature worked, and the one that came first was the dead one.
  ///
  /// EXACT BEFORE FOLDED. [calmNameKey] deliberately ignores punctuation so a
  /// rename cannot switch the feature off silently, which means "Calm" and
  /// "Calm!" both match and the ghost is no less likely to be picked than the
  /// real one. Ordering the exact spelling first costs nothing and puts the
  /// library the owner actually named at the front of the queue.
  ///
  /// includeHidden, because the Calm library is not something a viewer
  /// browses and may well be hidden from My Media. Hidden from the home
  /// screen must not mean invisible to the feature it exists for.
  Future<List<String>> _findLibraryIds() async {
    final views = await _client.userViewsApi.getUserViews(includeHidden: true);
    final items = (views['Items'] as List?) ?? const [];
    final wanted = calmNameKey(kCalmLibraryName);
    final exact = <String>[];
    final folded = <String>[];
    for (final raw in items) {
      if (raw is! Map) continue;
      final name = raw['Name']?.toString().trim() ?? '';
      if (calmNameKey(name) != wanted) continue;
      final id = raw['Id']?.toString();
      if (id == null || id.isEmpty) continue;
      (name == kCalmLibraryName ? exact : folded).add(id);
    }
    final ordered = <String>[];
    for (final id in <String>[...exact, ...folded]) {
      if (!ordered.contains(id)) ordered.add(id);
    }
    return ordered.length <= kCalmLibraryCandidateLimit
        ? ordered
        : ordered.sublist(0, kCalmLibraryCandidateLimit);
  }

  static List<CalmClip> _parseClips(Map<String, dynamic> response) {
    final out = <CalmClip>[];
    for (final raw in (response['Items'] as List?) ?? const []) {
      if (raw is! Map) continue;
      final id = raw['Id']?.toString();
      if (id == null || id.isEmpty) continue;

      final path = raw['Path']?.toString() ?? '';
      if (_isIngestIntermediate(path)) continue;

      final ticks = raw['RunTimeTicks'];
      final duration = ticks is int && ticks > 0
          // Ticks are 100 nanoseconds. Integer division to microseconds
          // rather than a double, so the length never drifts.
          ? Duration(microseconds: ticks ~/ 10)
          : null;

      out.add(
        CalmClip.fromTags(
          id: id,
          name: raw['Name']?.toString(),
          duration: duration,
          tags: ((raw['Tags'] as List?) ?? const []).map((t) => t.toString()),
          format: _formatOf(raw),
        ),
      );
    }
    return out;
  }

  /// The range, frame rate and size the server measured, from the first
  /// video stream of the first media source.
  ///
  /// Everything is optional and nothing is inferred. A missing frame rate
  /// stays missing rather than becoming a guess, because the only thing this
  /// is used for is an honest report about whether a cut would matter.
  static CalmVideoFormat _formatOf(Map<dynamic, dynamic> raw) {
    final sources = (raw['MediaSources'] as List?) ?? const [];
    for (final source in sources) {
      if (source is! Map) continue;
      for (final stream in (source['MediaStreams'] as List?) ?? const []) {
        if (stream is! Map) continue;
        if (stream['Type']?.toString() != 'Video') continue;
        final rate = stream['RealFrameRate'] ?? stream['AverageFrameRate'];
        return CalmVideoFormat(
          range: _rangeOf(stream),
          frameRate: rate is num && rate > 0 ? rate.toDouble() : null,
          width: stream['Width'] is int ? stream['Width'] as int : null,
          height: stream['Height'] is int ? stream['Height'] as int : null,
          bitDepth: stream['BitDepth'] is int ? stream['BitDepth'] as int : null,
        );
      }
    }
    return CalmVideoFormat.unknown;
  }

  static CalmDynamicRange _rangeOf(Map<dynamic, dynamic> stream) {
    // VideoRangeType is the precise one ("HDR10", "HLG", "SDR"); VideoRange
    // is the coarse one ("HDR", "SDR") and only fills in what the first left
    // blank. Anything else, including Dolby Vision, stays unknown rather
    // than being filed under a range it is not.
    switch (stream['VideoRangeType']?.toString().toUpperCase()) {
      case 'HDR10':
        return CalmDynamicRange.hdr10;
      case 'HLG':
        return CalmDynamicRange.hlg;
      case 'SDR':
        return CalmDynamicRange.sdr;
    }
    return stream['VideoRange']?.toString().toUpperCase() == 'SDR'
        ? CalmDynamicRange.sdr
        : CalmDynamicRange.unknown;
  }

  static bool _isIngestIntermediate(String path) {
    if (path.isEmpty) return false;
    final slash = path.lastIndexOf(RegExp(r'[/\\]'));
    final base = slash >= 0 ? path.substring(slash + 1) : path;
    final dot = base.lastIndexOf('.');
    final stem = dot > 0 ? base.substring(0, dot) : base;
    return stem.endsWith(kCalmIngestIntermediateSuffix);
  }

  void _settle(CalmAvailability availability, List<CalmClip> clips) {
    final changed = availability != _availability ||
        !listEquals(clips.map((c) => c.id).toList(),
            _clips.map((c) => c.id).toList());
    _availability = availability;
    _clips = clips;
    if (changed) notifyListeners();
  }
}
