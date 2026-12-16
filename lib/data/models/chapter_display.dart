/// Which of a video's chapters the app may show as a chapter list.
///
/// the owner, 2026-10-17: "If a movie is going to display chapters, they should be
/// named and have thumbnails." Most files carry chapter marks with no real
/// names ("Chapter 1", "Chapter 01", "00:12:30") and, until the server has
/// extracted their pictures, no thumbnail either; showing them drew a row of
/// grey tiles captioned "Chapter 7". So a list is shown only when it is real:
///
///  * every chapter of the file has a real name. A list with any generic name
///    ("Chapter 3", "Scene 2", "12", "0:42:10", empty) is hidden whole: a
///    time stamp is not a name, and half-named lists ("Chapter 1, Credits,
///    Chapter 2") read as junk;
///  * every chapter shown has a thumbnail (an `ImageTag`); a chapter without
///    one is left out rather than drawn blank;
///  * at least two chapters remain.
///
/// Anything else shows no chapter list at all: no Chapters row or tab on the
/// detail page, no Chapters button or menu in the player. Audiobooks keep
/// their own chapter handling; this is for video.
library;

/// One chapter the app may show. [index] is the chapter's position in the
/// item's full `Chapters` list: the server's chapter image is addressed by
/// it, so it survives the filtering.
class DisplayChapter {
  const DisplayChapter({
    required this.index,
    required this.start,
    required this.name,
    required this.imageTag,
  });

  final int index;
  final Duration start;
  final String name;
  final String imageTag;

  int get startMs => start.inMilliseconds;
}

final RegExp _numbered = RegExp(
  r'^(?:(?:chapter|chap|ch|scene|part|kapitel|chapitre|cap[ií]tulo|capitolo|hoofdstuk|track)\s*[#.:\-_]*\s*)?'
  r'\d+\s*\.?$',
  caseSensitive: false,
);
final RegExp _timestamp = RegExp(r'^\d{1,2}(?::\d{2}){1,2}(?:[.,]\d+)?$');

/// Whether [name] says nothing a viewer could recognise a scene by.
bool isGenericChapterName(String? name) {
  final n = (name ?? '').trim();
  if (n.isEmpty) return true;
  return _numbered.hasMatch(n) || _timestamp.hasMatch(n);
}

int _ticks(Object? v) => v is int ? v : (v is num ? v.toInt() : 0);

/// The chapters of [raw] (a Jellyfin `Chapters` array) that may be shown,
/// in order, or an empty list when the item should show no chapters at all.
List<DisplayChapter> displayChaptersOf(List<Map<String, dynamic>>? raw) {
  if (raw == null || raw.length < 2) return const [];
  // Names are judged over the whole list, pictures or not: one "Chapter 7"
  // anywhere means the file's names are not the disc's.
  if (raw.any((c) => isGenericChapterName(c['Name'] as String?))) {
    return const [];
  }
  final out = <DisplayChapter>[];
  for (var i = 0; i < raw.length; i++) {
    final c = raw[i];
    final tag = (c['ImageTag'] as String?)?.trim() ?? '';
    if (tag.isEmpty) continue;
    final name = (c['Name'] as String).trim();
    out.add(DisplayChapter(
      index: i,
      start: Duration(microseconds: _ticks(c['StartPositionTicks']) ~/ 10),
      name: name,
      imageTag: tag,
    ));
  }
  return out.length < 2 ? const [] : out;
}
