import 'picture_grade.dart';

/// How big a thing is being talked about.
///
/// This is the concept the whole design turns on, and getting it named is most
/// of the work. A household says "get me a better copy of THIS" pointing at one
/// episode, and "finish THIS SHOW" pointing at a series, and the two buttons
/// look unrelated -- but the only real difference between them is the grain of
/// the thing being pointed at. Everything downstream is the same mechanism.
///
/// The grain also decides whether a promise can be kept at all: see
/// `Want.routeCanHold` in want.dart. Not every route can promise every grain,
/// and a promise that cannot be kept must never be offered.
enum WantGrain { series, season, episode, film }

/// The thing being pointed at, in whatever words each system needs to hear it.
///
/// One target, several names, because the air knows titles, the server knows
/// ids and the internet knows TMDb numbers. Keeping them on one object is what
/// stops the two buttons drifting into two half-translations of the same show.
class WantTarget {
  const WantTarget({
    required this.grain,
    required this.title,
    this.itemId,
    this.seriesId,
    this.seasonNumber,
    this.episodeNumber,
    this.tmdbId,
    this.tmdbMediaType,
  });

  final WantGrain grain;

  /// The household's own words. This reaches a screen, so it is the title and
  /// nothing else: no year, no resolution, no source.
  final String title;

  final String? itemId;
  final String? seriesId;
  final int? seasonNumber;
  final int? episodeNumber;

  /// TMDb identity, when the item carries it. Without this the internet route
  /// cannot be used at all -- a request needs a number, not a title.
  final int? tmdbId;

  /// "tv" or "movie", as the request route spells it.
  final String? tmdbMediaType;

  bool get hasInternetIdentity =>
      tmdbId != null && (tmdbMediaType == 'tv' || tmdbMediaType == 'movie');

  WantTarget atGrain(WantGrain wider) => WantTarget(
        grain: wider,
        title: title,
        itemId: wider == grain ? itemId : null,
        seriesId: seriesId,
        seasonNumber: wider == WantGrain.series ? null : seasonNumber,
        episodeNumber: wider == WantGrain.episode ? episodeNumber : null,
        tmdbId: tmdbId,
        tmdbMediaType: tmdbMediaType,
      );
}

/// Why this target is on the list.
enum GapKind {
  /// Nothing is held. A virtual episode, or a season holding fewer episodes
  /// than the season is known to have.
  nothingHeld,

  /// Something IS held, and the ladder says a strictly better grade exists
  /// above it. Whether anyone will actually deliver that better grade is a
  /// separate question and is not answered here.
  heldButBeatable,
}

/// One addressable hole in the household's library.
///
/// A gap is a fact about the shelf. It is NOT a promise and it is NOT a button:
/// turning a gap into something that will be acted on is `Want`, and the
/// conversion is allowed to refuse. Keeping the two apart is what makes it
/// possible to say "there are four gaps here and none of them can be filled",
/// which is the common case in a library curated on quality and is exactly the
/// case where no button may be drawn.
class LibraryGap {
  const LibraryGap({
    required this.target,
    required this.kind,
    this.heldGrade = PictureGrade.unknown,
    this.heldWidth,
    this.heldHeight,
    this.missingCount,
    this.expectedCount,
  });

  final WantTarget target;
  final GapKind kind;

  /// The grade of what is held. [PictureGrade.unknown] for [GapKind.nothingHeld]
  /// and for anything the server never measured.
  final PictureGrade heldGrade;
  final int? heldWidth;
  final int? heldHeight;

  /// For a season gap: how many episodes are absent, and how many the season is
  /// known to have. Both null when the count is not known, and null must be
  /// read as "do not claim a number", never as zero -- a sentence saying
  /// "4 episodes missing" that was derived from an absent count is the kind of
  /// quiet lie nobody in these the households would ever catch.
  final int? missingCount;
  final int? expectedCount;
}
