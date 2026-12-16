/// How much the app may spend on THIS Apple TV, by its model and its memory
/// (the owner, 2026-10-29: "app memory under control on every Apple TV model").
///
/// The memory rules of 2026-10-24 (MemoryPressure: the box-wide headroom,
/// the second-picture and transient margins, the small picture's floor) were
/// measured on one box, the household's Apple TV 4K (2nd generation),
/// AppleTV11,1, A12, `ProcessInfo.physicalMemory` 3,010 MB. The kernel's own
/// lines are fractions of the RAM (jetsam kills at about 5 % available and
/// warns at about three times that: INFERRED from XNU and the one kill on
/// record, 158 MB on this box), so the figures that guard those lines scale
/// with the box's RAM, anchored so the A12 keeps exactly the figures it was
/// measured with. What a decode or a screen COSTS (the guide's 384 MB, a
/// film's 320, a second picture's 300) is the same on every model and does
/// not scale.
///
/// Per model, on top of the scaling:
///
/// | Model (identifier)                 | Chip | RAM  | Second picture | Image cache |
/// |------------------------------------|------|------|----------------|-------------|
/// | Apple TV HD (AppleTV5,3)           | A8   | 2 GB | never          | 64 MB cap   |
/// | Apple TV 4K 1st gen (AppleTV6,2)   | A10X | 3 GB | by the margins | as measured |
/// | Apple TV 4K 2nd gen (AppleTV11,1)  | A12  | 3 GB | by the margins | as measured |
/// | Apple TV 4K 3rd gen (AppleTV14,1)  | A15  | 4 GB | by the margins | as measured |
/// | newer / unknown                    |  -   | read | by the margins | as measured |
///
/// The Apple TV HD's A8 has no 4K HEVC decoder and 2 GB, and one HD
/// picture plus the interface already fills it: a second decode there is
/// refused outright rather than judged. Its image cache is held to 64 MB
/// (its screen is 1080p, so the hero pictures are a quarter of the 4K size).
/// A model this table does not know is judged by the RAM it reports, never
/// by a guess about its chip.
///
/// Test matrix: test/util/box_memory_budget_test.dart pins every row; the
/// devices it stands for are in .spec/MEMORY-PER-MODEL-2026-10-29.md (only
/// the A12 has been measured on hardware).
library;

import 'dart:math' as math;

import 'package:flutter/foundation.dart';

/// The Apple TV models the table knows.
enum AppleTvModel { hd, k4Gen1, k4Gen2, k4Gen3, other }

@immutable
class BoxMemoryBudget {
  const BoxMemoryBudget._({
    required this.model,
    required this.modelId,
    required this.totalBytes,
    required this.secondPictureAllowed,
    required this.imageCacheCapBytes,
  });

  /// The box the 2026-10-24 figures were measured on: 3,010 MB.
  static const int measuredTotalBytes = 3010 << 20;

  /// The A12's measured figures (MemoryPressure keeps the same numbers as
  /// its constants, which this scales).
  static const int measuredSecondDecodeBoxMarginBytes = 200 << 20;
  static const int measuredSecondDecodeBoxFloorBytes = 256 << 20;
  static const int measuredTransientBoxMarginBytes = 256 << 20;

  /// The box's own warning line on the A12: INFERRED, three times the kill
  /// line of about 150 MB (XNU's memorystatus warns at about three times the
  /// level it kills at; see MemoryPressure.secondDecodeBoxMarginBytes). Used
  /// only to judge a memory report the native host did not confirm
  /// (MemoryPressure.judgeFlutterReport): a box measured under it is short
  /// whatever the report's cause.
  static const int measuredBoxWarningLineBytes = 450 << 20;

  /// What the box must still have after a NEW second picture is paid for,
  /// so that paying for it does not take the box under its warning line
  /// (the owner 2026-11-15, "Make room automatically"). MEASURED on the A12: the
  /// eleven native memory warnings on record (10-24 to 11-15) arrived with
  /// the box at 307 to 371 MB available, and on 11-15 a small picture let
  /// in at 530 MB with the 200 MB margin above was closed by one 3.2 s
  /// later (06:35:56 local time, 371 MB). Asked of a second picture when it
  /// starts (the small picture, a grid picture); short of it, the big
  /// picture is first stepped down to a lighter stream
  /// (`BigPictureRoom`), and only if that does not free enough is the
  /// picture refused. The watches that close a picture already playing
  /// keep their own, lower floors.
  static const int measuredSecondDecodeWarningMarginBytes = 400 << 20;

  /// The scaling never goes past these: a box reporting a tiny or a huge
  /// figure (a misread, a simulator on a Mac) is held to half or twice the
  /// A12.
  static const double minScale = 0.5;
  static const double maxScale = 2.0;

  final AppleTvModel model;
  final String? modelId;

  /// The RAM the figures are scaled by.
  final int totalBytes;

  /// False only where a second decode cannot fit at all (Apple TV HD).
  final bool secondPictureAllowed;

  /// The most the image cache may hold on this box, or null for "as
  /// configured" (the measured standard).
  final int? imageCacheCapBytes;

  /// RAM by model, where the model is known (Apple's technical
  /// specifications; the A12's is the measured 3,010 MB).
  static const Map<AppleTvModel, int> nominalBytes = {
    AppleTvModel.hd: 2048 << 20,
    AppleTvModel.k4Gen1: 3010 << 20,
    AppleTvModel.k4Gen2: 3010 << 20,
    AppleTvModel.k4Gen3: 4096 << 20,
  };

  /// The model a `utsname.machine` identifier names.
  static AppleTvModel modelOf(String? id) => switch (id?.trim()) {
        'AppleTV5,3' => AppleTvModel.hd,
        'AppleTV6,2' => AppleTvModel.k4Gen1,
        'AppleTV11,1' => AppleTvModel.k4Gen2,
        'AppleTV14,1' => AppleTvModel.k4Gen3,
        _ => AppleTvModel.other,
      };

  /// The budget for a box. [reportedTotalBytes] (ProcessInfo.physicalMemory,
  /// the heartbeat's boxTotalMB) wins when it is a real reading; else the
  /// model's nominal RAM; else the A12's.
  static BoxMemoryBudget forBox({String? modelId, int? reportedTotalBytes}) {
    final model = modelOf(modelId);
    final reported =
        reportedTotalBytes != null && reportedTotalBytes > (256 << 20)
            ? reportedTotalBytes
            : null;
    final total = reported ?? nominalBytes[model] ?? measuredTotalBytes;
    // A box under 2.5 GB is a 2 GB box: what the HD has, whatever it is called.
    final small = model == AppleTvModel.hd || total < (2560 << 20);
    return BoxMemoryBudget._(
      model: model,
      modelId: modelId,
      totalBytes: total,
      secondPictureAllowed: !small,
      imageCacheCapBytes: small ? 64 << 20 : null,
    );
  }

  /// The A12 the figures were measured on, until the box has been read.
  static final BoxMemoryBudget measured =
      forBox(modelId: 'AppleTV11,1', reportedTotalBytes: measuredTotalBytes);

  static BoxMemoryBudget _current = measured;
  static String? _modelSeen;
  static int? _totalSeen;

  /// This box's budget. The A12's until [setBox] has run.
  static BoxMemoryBudget get current => _current;

  /// Records the box (the model read at launch, the RAM from the first
  /// memory snapshot). Either may come first; each call keeps what the other
  /// gave. Returns true when the budget changed.
  static bool setBox({String? modelId, int? reportedTotalBytes}) {
    _modelSeen = modelId ?? _modelSeen;
    _totalSeen = reportedTotalBytes ?? _totalSeen;
    final next = forBox(modelId: _modelSeen, reportedTotalBytes: _totalSeen);
    final changed = next != _current;
    _current = next;
    return changed;
  }

  @visibleForTesting
  static void resetForTest() {
    _current = measured;
    _modelSeen = null;
    _totalSeen = null;
  }

  @override
  bool operator ==(Object other) =>
      other is BoxMemoryBudget &&
      other.model == model &&
      other.modelId == modelId &&
      other.totalBytes == totalBytes &&
      other.secondPictureAllowed == secondPictureAllowed &&
      other.imageCacheCapBytes == imageCacheCapBytes;

  @override
  int get hashCode => Object.hash(
      model, modelId, totalBytes, secondPictureAllowed, imageCacheCapBytes);

  /// RAM over the A12's, held to [minScale]..[maxScale].
  /// Within 3 % of the A12 it is the A12 (the reading's own bytes versus the
  /// rounded 3,010 MB), so the box the figures were measured on keeps them
  /// exactly.
  double get scale {
    final raw = totalBytes / measuredTotalBytes;
    if ((raw - 1).abs() < 0.03) return 1.0;
    return raw.clamp(minScale, maxScale).toDouble();
  }

  int _scaled(int measuredBytes) => (measuredBytes * scale).round();

  /// What the box must still have after a second picture is paid for.
  int get secondDecodeBoxMarginBytes =>
      _scaled(measuredSecondDecodeBoxMarginBytes);

  /// What the box must still have after a new second picture starts
  /// ([measuredSecondDecodeWarningMarginBytes]).
  int get secondDecodeWarningMarginBytes =>
      _scaled(measuredSecondDecodeWarningMarginBytes);

  /// Below this the small picture's watch closes it.
  int get secondDecodeBoxFloorBytes =>
      _scaled(measuredSecondDecodeBoxFloorBytes);

  /// What the box must still have after the guide opens or a film starts.
  int get transientBoxMarginBytes => _scaled(measuredTransientBoxMarginBytes);

  /// Below this the box itself is near the kernel's warning line.
  int get boxWarningLineBytes => _scaled(measuredBoxWarningLineBytes);

  /// The image cache's byte limit on this box, from the one [configured]
  /// for the screen: never above [imageCacheCapBytes].
  int imageCacheBytes(int configured) {
    final cap = imageCacheCapBytes;
    return cap == null ? configured : math.min(configured, cap);
  }

  /// For the log: `model=AppleTV11,1 (k4Gen2) totalMB=3010 scale=1.00
  /// secondPicture=yes boxMarginMB=200 boxFloorMB=256 transientMarginMB=256
  /// imageCapMB=-`.
  String describe() => 'model=${modelId ?? 'unknown'} (${model.name}) '
      'totalMB=${totalBytes >> 20} scale=${scale.toStringAsFixed(2)} '
      'secondPicture=${secondPictureAllowed ? 'yes' : 'no'} '
      'boxMarginMB=${secondDecodeBoxMarginBytes >> 20} '
      'boxFloorMB=${secondDecodeBoxFloorBytes >> 20} '
      'transientMarginMB=${transientBoxMarginBytes >> 20} '
      'imageCapMB=${imageCacheCapBytes == null ? '-' : imageCacheCapBytes! >> 20}';
}
