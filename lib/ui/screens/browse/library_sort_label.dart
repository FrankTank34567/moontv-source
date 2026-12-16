import '../../../l10n/app_localizations.dart';
import '../../../preference/preference_constants.dart';

/// The words a sort dialog shows for [option], in the viewer's language.
///
/// [LibrarySortBy.displayName] is English written into the enum, and the
/// library and favourites dialogs used to show it as is. [music] is a songs
/// or music list, where Runtime reads as Length and Premiere Date as Release
/// Date.
String librarySortLabel(
  AppLocalizations l10n,
  LibrarySortBy option, {
  bool music = false,
}) {
  return switch (option) {
    LibrarySortBy.playlistOrder => l10n.librarySortPlaylistOrder,
    LibrarySortBy.name => l10n.librarySortName,
    LibrarySortBy.dateAdded => l10n.librarySortDateAdded,
    LibrarySortBy.dateEpisodeAdded => l10n.librarySortDateEpisodeAdded,
    LibrarySortBy.premiereDate =>
      music ? l10n.librarySortReleaseDate : l10n.librarySortPremiereDate,
    LibrarySortBy.rating => l10n.librarySortRating,
    LibrarySortBy.runtime =>
      music ? l10n.librarySortLength : l10n.librarySortRuntime,
    LibrarySortBy.random => l10n.librarySortRandom,
    LibrarySortBy.criticRating => l10n.librarySortCriticRating,
    LibrarySortBy.communityRating => l10n.librarySortCommunityRating,
    LibrarySortBy.myRating => l10n.librarySortMyRating,
    LibrarySortBy.datePlayed => l10n.librarySortLastPlayed,
    LibrarySortBy.playCount => l10n.librarySortPlayCount,
    LibrarySortBy.albumArtist => l10n.librarySortAlbumArtist,
    LibrarySortBy.album => l10n.librarySortAlbum,
    LibrarySortBy.artist => l10n.librarySortArtist,
    LibrarySortBy.trackNumber => l10n.librarySortNumber,
    LibrarySortBy.genre => l10n.librarySortGenre,
    LibrarySortBy.foldersFirst => l10n.librarySortFoldersFirst,
  };
}
