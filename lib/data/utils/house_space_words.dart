import 'package:intl/intl.dart';
import 'package:server_core/server_core.dart';

/// The words for the house's space and a request's cost (2026-10-17, the owner:
/// "advise the target users the tradeoffs, space vs quality. Dynamic info
/// about storage space would be helpful. But stay concise."). Every number is
/// the server's; a number it did not send is said as not known, never
/// guessed here.

/// One decimal gigabyte (plugin 840e8f69, 2026-10-29, the owner: the sizes "didn't
/// make sense"): every size the server sends and every one said here is
/// decimal, 1 GB = 10^9 bytes and 1 TB = 1,000 GB, as the retention tile, the
/// disk's label and the internet allowance count them. Never GiB called GB.
const int _gb = 1000000000;

/// Disk bytes in decimal units: "1.4 TB", "620 GB", "7 GB", "2.5 GB". The
/// same rule as the plugin's own label (HouseStorage.Size).
String diskSize(int bytes) {
  final gb = bytes / _gb;
  if (gb >= 1000) return '${(gb / 1000).toStringAsFixed(1)} TB';
  if (gb >= 10) return '${NumberFormat('#,##0', 'en_US').format(gb.round())} GB';
  final one = (gb * 10).round() / 10;
  return one == one.roundToDouble()
      ? '${one.round()} GB'
      : '${one.toStringAsFixed(1)} GB';
}

/// Allowance GB are decimal, as the meter and the provider count them.
String allowanceGb(double gb) =>
    '${NumberFormat('#,##0', 'en_US').format(gb.round())} GB';

String _wholeGb(int bytes) {
  final gb = (bytes / _gb).round();
  return gb < 1 ? 'under 1 GB' : '${NumberFormat('#,##0', 'en_US').format(gb)} GB';
}

// TODO(l10n): the request sheet's lines, plain English like the Recording
// Manager's.

/// "Full quality: about 15 to 35 GB (4K HDR where there is one). Standard:
/// about 7 GB (1080p)." the owner, 2026-10-17: "The size not known yet part of the
/// request pop up isn't helpful." So nothing here ever says "not known": a
/// size the server did not send is left out of the sentence, and with
/// neither size the line is left out altogether (null). The server already
/// estimates from a typical length when the runtime is missing.
String? requestSizesLine(TitleRequestOptions o) {
  final low = o.fullQualityLowBytes;
  final high = o.fullQualityHighBytes;
  final standard = o.standardBytes;
  final parts = <String>[];
  if (high != null || low != null) {
    if (low == null || high == null || _wholeGb(low) == _wholeGb(high)) {
      parts.add('Full quality: about ${_wholeGb(high ?? low!)} '
          '(4K HDR where there is one).');
    } else {
      final lo = (low / _gb).round();
      parts.add('Full quality: about $lo to ${_wholeGb(high)} '
          '(4K HDR where there is one).');
    }
  }
  if (standard != null) {
    parts.add('Standard: about ${_wholeGb(standard)} (1080p).');
  }
  if (parts.isEmpty) return null;
  final episodes = o.episodes;
  if (episodes != null && episodes > 1) parts.add('For all $episodes episodes.');
  return parts.join(' ');
}

/// "This house has 1.4 TB free · 620 GB of this month's 1,000 GB internet
/// allowance left." Either half only when the server sent it; neither, and
/// the line is left out (null), never a "not known" placeholder.
///
/// 2026-11-06 (TODO "the two room lines disagree"): when the server also
/// measured the room above the line the house keeps free (roomBytes,
/// roomLineBytes), the line says that. 2026-11-28 (the owner's iPhone: "381 GB
/// free, none of it above the 400 GB kept for recordings and cleanup" beside
/// "More than the room here (0 GB)" was hard to read, and at a spoke the line
/// is where deliveries stop, not cleanup): "381 GB free, under the 400 GB it
/// keeps free", or "1.4 TB free, 906 GB above the 494 GB it keeps free". The
/// server's red line under it says what happens when a request is bigger.
String? requestRoomLine(TitleRequestOptions o) {
  final storage = o.storage;
  final a = o.allowance;
  final room = storage == null ? null : _roomWords(storage);
  final allowance = a == null
      ? null
      : "${allowanceGb(a.leftGb)} of this month's ${allowanceGb(a.limitGb)} "
          'internet allowance left.';
  if (room == null && allowance == null) return null;
  if (room == null) {
    return allowance![0].toUpperCase() + allowance.substring(1);
  }
  if (allowance == null) return '$room.';
  return '$room · $allowance';
}

String _roomWords(HouseStorage s) {
  final free = diskSize(s.freeBytes);
  final line = s.roomLineBytes;
  final room = s.roomBytes;
  if (line == null || line <= 0 || room == null) {
    return 'This house has $free free';
  }
  final kept = 'the ${diskSize(line)} it keeps free';
  if (room <= 0) return 'This house has $free free, under $kept';
  return 'This house has $free free, ${diskSize(room)} above $kept';
}

/// The storage bar's line: the server's label when it wrote one.
String storageLine(HouseStorage s) {
  if (s.label.trim().isNotEmpty) return s.label.trim();
  return 'Media storage: ${s.usedPercent}% used · ${diskSize(s.freeBytes)} '
      'free of ${diskSize(s.totalBytes)}';
}

// TODO(l10n): the series page's sheets ("Finish the series", "Better
// quality", 2026-10-24), in the request sheet's own words.

/// "season 11", "seasons 9 to 16", "seasons 1, 3 and 5".
String seasonsPhrase(List<int> seasons) {
  final s = [...seasons]..sort();
  if (s.isEmpty) return '';
  if (s.length == 1) return 'season ${s.first}';
  final runs = s.last - s.first + 1 == s.length;
  if (runs) return 'seasons ${s.first} to ${s.last}';
  return 'seasons ${s.sublist(0, s.length - 1).join(', ')} and ${s.last}';
}

/// "3 episodes, in season 11 · about 4 GB". The size only when the server
/// sent one; never a "not known".
String seriesScopeLine(SeriesScope scope) {
  final n = scope.episodes;
  final what = '$n episode${n == 1 ? '' : 's'}, in ${seasonsPhrase(scope.seasons)}';
  final bytes = scope.bytes;
  return bytes == null ? what : '$what · about ${_wholeGb(bytes)}';
}

/// "This house has 37 of 52 episodes." Null when nothing has aired. Episodes
/// the house watched and deleted on purpose (round 15) are said too, so the
/// count reads honestly: "This house has 30 of 52 episodes; 7 watched and
/// deleted."
String? seriesHaveLine(SeriesRequestPlan plan) {
  final aired = plan.airedEpisodes;
  if (aired <= 0) return null;
  final here = plan.hereEpisodes.clamp(0, aired);
  final gone = plan.letGoEpisodes.clamp(0, aired - here);
  final base = 'This house has $here of $aired episode${aired == 1 ? '' : 's'}';
  if (gone <= 0) return '$base.';
  return '$base; $gone watched and deleted.';
}

/// The three steps of "Better quality", by the server's word.
const Map<String, String> seriesQualityLabels = {
  'high': 'High',
  'standard': 'Standard',
  'low': 'Low',
};

/// The request sheet's own words for each step, with this series' size:
/// "Full quality: about 15 to 35 GB (4K HDR where there is one).",
/// "Standard: about 7 GB (1080p).", "Low: about 3 GB (a smaller picture).".
/// Without a size: the words alone.
String seriesQualityLine(String step, SeriesQualityChoice c) {
  String size(int? lo, int? hi) {
    if (hi == null && lo == null) return '';
    if (lo == null || hi == null || _wholeGb(lo) == _wholeGb(hi)) {
      return 'about ${_wholeGb(hi ?? lo!)} ';
    }
    return 'about ${(lo / _gb).round()} to ${_wholeGb(hi)} ';
  }

  final (name, lo, what) = switch (step) {
    'high' => ('Full quality', c.lowBytes, '4K HDR where there is one'),
    'standard' => ('Standard', null, '1080p'),
    _ => ('Low', null, 'a smaller picture'),
  };
  final about = size(lo, c.bytes);
  return about.isEmpty ? '$name ($what).' : '$name: $about($what).';
}

/// "What this house has now: Standard." Null when it has none of it.
String? seriesCurrentQualityLine(SeriesQuality q) {
  final label = seriesQualityLabels[q.current];
  return label == null ? null : 'What this house has now: $label.';
}
