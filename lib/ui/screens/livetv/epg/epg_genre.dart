import 'package:flutter/widgets.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../data/viewmodels/live_tv_guide_view_model.dart';

/// A program's genre label + accent color, used for the program-cell accent
/// (a left bar on Material, a subtle dot on Apple). Semantic constants.
class EpgGenre {
  final String label;
  final Color color;
  const EpgGenre(this.label, this.color);
}

const _movie = Color(0xFF6C4BD8);
const _series = Color(0xFF2E7D8A);
const _sports = Color(0xFF2E8B57);
const _news = Color(0xFFC08A2E);
const _kids = Color(0xFFC0497A);

const EpgGenre _movieGenre = EpgGenre('Movie', _movie);
const EpgGenre _sportsGenre = EpgGenre('Sports', _sports);
const EpgGenre _newsGenre = EpgGenre('News', _news);
const EpgGenre _kidsGenre = EpgGenre('Kids', _kids);
const EpgGenre _seriesGenre = EpgGenre('Series', _series);

/// Every named colour [epgGenreFor] can hand a cell, in the order it tests
/// them. The guide's key reads this list, so a colour added here is a colour
/// the key explains.
const List<EpgGenre> kEpgNamedGenres = <EpgGenre>[
  _movieGenre,
  _sportsGenre,
  _newsGenre,
  _kidsGenre,
  _seriesGenre,
];

/// The colour the guide's filter puts beside a kind of programme, the same
/// colour its cells wear (the owner, 2026-11-22, design drift review M2: a kind
/// colour stays only where the filter shows it, so it is learnt where it is
/// chosen). Null for a filter that is not a kind (All, Favorites, and the
/// rest).
Color? epgFilterColor(GuideFilter filter) => switch (filter) {
  GuideFilter.movies => _movie,
  GuideFilter.series => _series,
  GuideFilter.sports => _sports,
  GuideFilter.news => _news,
  GuideFilter.kids => _kids,
  _ => null,
};

/// The colour of a programme the guide has no kind for: the theme's accent.
EpgGenre epgOtherGenre() => EpgGenre('', AppColorScheme.accent);

EpgGenre epgGenreFor(GuideProgram p) {
  if (p.isMovie) return _movieGenre;
  if (p.isSports) return _sportsGenre;
  if (p.isNews) return _newsGenre;
  if (p.isKids) return _kidsGenre;
  if (p.isSeries) return _seriesGenre;
  return epgOtherGenre();
}
