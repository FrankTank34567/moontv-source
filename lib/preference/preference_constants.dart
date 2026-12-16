import '../util/platform_detection.dart';

enum SubtitleMode {
  flagged,
  always,
  foreign,
  forced,
  none,
}

/// What the server re-encodes audio to when it has no choice. TrueHD isn't an
/// option, since Jellyfin can't repackage it into a streaming container and the
/// track lands silent.
enum AudioFallbackCodec {
  auto,
  aac,
  ac3,
  eac3,
  mp3,
  opus,
  flac,
}

/// How compressed surround audio reaches the output device.
/// - [disabled]: never bitstream, every codec decodes locally.
/// - [auto]: bitstream whatever the platform reports the route can take.
/// - [manual]: bitstream only the codecs the user toggled on.
enum AudioPassthroughMode {
  disabled,
  auto,
  manual,
}

/// Passthrough-controllable base codecs. Variants ride inside the base
/// bitstream: Atmos (JOC) in eac3, DTS:X in dtsHd, Atmos in trueHd.
enum PassthroughCodec {
  ac3('ac3'),
  eac3('eac3'),
  dtsCore('dts'),
  dtsHd('dtshd'),
  trueHd('truehd');

  const PassthroughCodec(this.wireName);

  /// The codec token shared with the native player and mpv synthesis.
  final String wireName;
}

enum PlaybackEnginePreference {
  media3,
  mpv,
}

enum DolbyVisionFallbackBehavior {
  ask,
  hdr10Fallback,
  transcode,
}

enum DolbyVisionProfile7DirectPlayBehavior {
  auto,
  enabled,
  disabled,
}

/// When "Who's watching?" asks for the PIN (Settings > Account; the owner,
/// 2026-11-21). A PIN is the profile's own password, so a profile with none
/// is never asked for one either way. Under both choices a grown-up's
/// profile, the administrator's included, opened from one that is not a
/// grown-up's (a kid, a guest, nobody, or one reached from a kid without a
/// PIN) asks for its PIN (security review 2026-11-24, H1; switchNeedsPin).
/// One grown-up opens another, the administrator too, as the choice says
/// (the owner 2026-11-24).
enum WhosWatchingPin {
  /// Every switch to a profile that has a PIN asks for it.
  always,

  /// A switch away from a kids' profile (age limited: the profile kind
  /// ProfileKind.kids, the same test AgeScopeGuide uses, a
  /// MaxParentalRating) asks, for the PIN of the profile being opened,
  /// whatever kind it is; so does the floor above. One grown-up opens
  /// another, the administrator included, without one. A profile watching now whose kind is not known is
  /// treated as a kids' profile, so not knowing never opens a door. The
  /// default.
  leavingKids,
}

enum ClockBehavior {
  always,
  inMenus,
  never,
}

enum MaxVideoResolution {
  auto(width: 0, height: 0),
  res480p(width: 720, height: 480),
  res720p(width: 1280, height: 720),
  res1080p(width: 1920, height: 1080),
  res2160p(width: 3840, height: 2160);

  const MaxVideoResolution({required this.width, required this.height});
  final int width;
  final int height;
}

enum NavbarPosition {
  top,
  left,
  bottom,
}

enum NextUpBehavior {
  extended,
  minimal,
  disabled;

  static const nextUpTimerDisabled = 0;
}

enum PosterSize {
  small(portraitHeight: 120, landscapeHeight: 88),
  medium(portraitHeight: 150, landscapeHeight: 110),
  large(portraitHeight: 180, landscapeHeight: 132),
  extraLarge(portraitHeight: 210, landscapeHeight: 154);

  const PosterSize({required this.portraitHeight, required this.landscapeHeight});
  final int portraitHeight;
  final int landscapeHeight;
}

enum FavoritesViewStyle {
  home,
  library,
}

/// How a library screen draws its titles: cards, or the card-free list (the owner,
/// 2026-10-05: "a card-free LIST option for Shows, Movies and Recordings").
/// One choice per screen; see `lib/data/services/screen_view_modes.dart`.
enum LibraryViewMode {
  grid,
  list,
}

/// The screens that offer [LibraryViewMode].
enum ViewModeScreen {
  shows,
  movies,
  recordings,
}

enum HomeRowsStyle {
  v1,
  v2,
}

/// The app's own UI size (Settings, "UI Scaling": Small, Medium, Large,
/// Extra Large).
///
/// the owner, 2026-11-08, on the Apple TV at Small: "this current size should be
/// medium, with all the other steps scaled off of that." So the ladder moved
/// down one step. The old ladder was 0.9, 1.0, 1.15, 1.3; the new Medium is
/// the old Small (0.9) and every other step keeps its old ratio to Medium:
/// Small 0.9 x 0.9 = 0.81, Large 0.9 x 1.15 = 1.035, Extra Large
/// 0.9 x 1.3 = 1.17.
///
/// **The stored names.** A choice is stored, and synced through Moonbase's
/// `desktopUiScale`, as the step's [name]. The new Small is named [smaller],
/// not `small`, so that `small` on this device or from the server always
/// means the OLD Small (0.9), which is the new Medium exactly: a viewer who
/// had picked Small sees the same size after the update, whether the value
/// is read from this device or re-pulled from the server at launch, and
/// whichever device pushed it ([legacyStoredNames], read in
/// `PreferenceStore` and in `PluginSyncService`). Every other stored step
/// keeps its name and takes the new, smaller size: no new step reproduces
/// the old Medium (1.0), Large (1.15) or Extra Large (1.3), and the whole
/// point of the change is that those were too big.
enum DesktopUiScale {
  /// Shown as "Small".
  smaller(0.81),
  medium(0.9),
  large(1.035),
  extraLarge(1.17);

  const DesktopUiScale(this.stepFactor);

  /// The step's size, on every platform.
  final double stepFactor;

  /// The size this platform applies: [stepFactor] everywhere but iPhone and
  /// iPad, where the setting is not offered (HIG audit H11) and the layout
  /// stays at 1.0, the size it had at the old default Medium. Without this
  /// the phone, whose own Moonbase layer holds `medium`, would have shrunk
  /// with the television's ladder although nobody chose anything there.
  double get scaleFactor => PlatformDetection.isIOS ? 1.0 : stepFactor;

  /// Stored names from before 2026-11-08 whose step changed name: the old
  /// Small is the new Medium.
  static const Map<String, DesktopUiScale> legacyStoredNames = {
    'small': DesktopUiScale.medium,
  };
}

enum RefreshRateSwitchingBehavior {
  disabled,
  scaleOnTv,
  scaleOnDevice,
}

enum AutoHdrSwitchingBehavior {
  disabled,
  whenFullscreen,
  always,
}

enum StillWatchingBehavior {
  short_(episodes: 2, hours: 1.0),
  medium(episodes: 3, hours: 1.5),
  long_(episodes: 5, hours: 2.5),
  veryLong(episodes: 8, hours: 4.0),
  disabled(episodes: 0, hours: 0);

  const StillWatchingBehavior({required this.episodes, required this.hours});
  final int episodes;
  final double hours;
}

enum WatchedIndicatorBehavior {
  always,
  hideUnwatched,
  episodesOnly,
  never,
}

enum ZoomMode {
  fit,
  autoCrop,
  stretch,
}

/// "Sharper picture" (tvOS 27 plan, item E2). Apple TV only. `automatic`
/// lets the engine scale lower-resolution channels and recordings up with
/// the Apple TV's own video processor when the box says it can and keeps up;
/// `off` plays every picture as it comes. Sent with each source as
/// `sharperPicture` on the `setSource` payload (AppleTvBackend.play).
enum SharperPictureMode {
  automatic,
  off,
}

/// What a trailing time label next to a progress bar shows.
enum PlaybackTimeDisplay {
  /// Total runtime of the item, e.g. `1:58:33`.
  totalDuration,

  /// Time left until the item ends, e.g. `-1:16:23`.
  timeRemaining,

  /// Wall-clock time the item will finish at, e.g. `Ends at 21:45`.
  endsAt,
}

/// What one of the six configurable slots around the video progress bar shows.
enum PlaybackTimeSlot {
  /// Nothing is rendered and the slot collapses.
  none,

  /// How far into the item playback is, e.g. `42:10`.
  elapsed,

  /// Total runtime of the item, e.g. `1:58:33`.
  totalDuration,

  /// Time left until the item ends, e.g. `-1:16:23`.
  timeRemaining,

  /// Wall-clock time the item will finish at, e.g. `Ends at 21:45`.
  endsAt,
}

enum DesktopScrollWheelAction {
  off,
  seek,
  volume,
}

/// Glass rendering budget. `auto` picks per-device (real blur on capable
/// hardware, zero-blur sheen on TV boxes/web); `full` forces real blur;
/// `reduced` forces the zero-blur sheen everywhere.
enum GlassQualityMode { auto, full, reduced }

/// How much this device is asked to spend on decoded images and inline video.
/// [DevicePerformanceMode.auto] measures the device, the other two pin it.
enum DevicePerformanceMode { auto, standard, reduced }

/// Persisted settled quality of the adaptive glass renderer, mirroring the
/// package's GlassQuality tiers. `unset` means no benchmark has settled yet,
/// so the adaptive scope runs its warm-up pass on next launch. Kept as a
/// Moonfin enum so the preference layer doesn't depend on
/// liquid_glass_widgets.
enum GlassSettledQuality { unset, minimal, standard, premium }

/// Layered on top of whichever theme is active. `subtle` and `vivid` crush
/// chrome toward pure black so OLED pixels switch off, and boost artwork
/// saturation/contrast. `off` leaves every theme exactly as authored.
enum OledMode { off, subtle, vivid }

enum AppTheme {
  white(0xFFFFFFFF),
  black(0xFF000000),
  gray(0xFF808080),
  darkBlue(0xFF003366),
  purple(0xFF6A0DAD),
  teal(0xFF008080),
  navy(0xFF000080),
  charcoal(0xFF36454F),
  brown(0xFF8B4513),
  darkRed(0xFF8B0000),
  darkGreen(0xFF006400),
  slate(0xFF708090),
  indigo(0xFF4B0082),
  moonfinCyan(0xFF00A4DC),
  neonPulseMagenta(0xFFFF2E92),
  eightBitGold(0xFFFFCD75);

  const AppTheme(this.colorValue);
  final int colorValue;
}

enum VisualThemeId {
  moonfin,
  neonPulse,
  glass,
  eightbitHero,
}

/// Selectable structural style for the media detail screen.
///
/// [classic] is the original centered-stack layout. [modern] is the responsive
/// cinematic layout (landscape two-pane / portrait stack) and is the default.
/// Stored per server and user.
enum DetailScreenStyle {
  classic,
  modern;
}

/// Selectable algorithm source for similarity recommendation system.
enum RecommendationSystemSource {
  local,
  online;
}

/// Default mobile (portrait phone) view for the Live TV guide: a Now/Next
/// channel card list or the compact time grid.
enum EpgMobileView {
  list,
  grid,
}

enum RatingType {
  tomatoes,
  rtAudience,
  stars,
  imdb,
  tmdb,
  metacritic,
  metacriticUser,
  trakt,
  letterboxd,
  myAnimeList,
  aniList,
  hidden,
}

enum PersonalRatingStyle {
  thumbs,
  stars,
  numeric,
}

enum MediaSegmentAction {
  nothing,
  skip,
  askToSkip,
}

/// What plays during an advert break in a recording.
///
/// the owner's three states, 2026-09-15: "replace adverts with Calm!?
/// (automatically (all detected advertisements use calm programming instead
/// of their original programming, but offer button to skip anyways), yes
/// (overrides skip adverts, everything is calm) and no".
///
/// [off] is his "no", [withSkipOffer] his "automatically" and [always] his
/// "yes". The names say what each one does rather than which word he used,
/// because "automatically" and "yes" do not tell the next reader which of
/// them is the one that overrides.
///
/// Declared least surprising first, matching the order the adverts row
/// offers Off, Ask me and Skip automatically, and matching how much the
/// machine is being allowed to decide. [EnumPreferenceTile] shows them in
/// declaration order, so this is the order a viewer sees.
enum CalmAdvertReplacement {
  /// The adverts play. Whatever the adverts row says still happens.
  off,

  /// Calm plays instead of the break, and a skip control is still offered.
  withSkipOffer,

  /// Calm plays instead of the break and nothing is offered. This is the
  /// state that overrides the adverts row.
  always,
}

enum MediaSegmentCountdown {
  progressBar,
  timer,
  both,
  none,
}

/// How long the skip intro and outro button stays up before it hides itself.
/// Off is zero, which means no timer runs.
/// The choices "Hide the status bar after" (`liveTvOverlayAutoHideSeconds`)
/// offers, in seconds. "Never" (0) was removed on 2026-09-27 (the owner, OLED
/// burn-in question 2): a status bar that never hides, over a film, while
/// the app's screensaver is not armed because something is playing, is a
/// static panel for the length of the film.
const List<int> kOverlayAutoHideChoices = <int>[3, 5, 8];

/// Reads any stored or synced "Hide the status bar after" value as one the
/// app can honour. "Never" (0, or anything below 1) becomes the longest
/// remaining choice, the one nearest to what the viewer had asked for. Any
/// other positive value is kept as it is: another client may offer numbers
/// this one does not, and they are still a real time-out.
int normalizeOverlayAutoHideSeconds(int seconds) =>
    seconds <= 0 ? kOverlayAutoHideChoices.last : seconds;

enum MediaSegmentAutoHide {
  s5(5),
  s10(10),
  off(0);

  const MediaSegmentAutoHide(this.seconds);
  final int seconds;
}

/// Banner artwork is authored at 1000x185. Card geometry and image requests
/// both use this so the artwork that comes back matches what gets drawn.
const double kBannerAspectRatio = 1000 / 185;

/// Card height for banner mode. Banner mode hides the poster size control, so
/// it reads this instead of PosterSize.landscapeHeight, which would otherwise
/// keep resizing banners with no way to change them.
const double kBannerCardHeight = 110;

/// [strip] shows a Netflix-style filmstrip spanning the scrub position.
/// [full] temporarily replaces the video with the trickplay image while
/// scrubbing.
enum TrickplayMode {
  disabled,
  single,
  strip,
  full,
}

enum ImageType {
  poster,
  thumb,
  banner,
}

enum UserSelectBehavior {
  disabled,
  lastUser,
  currentUser,
}

enum HomeSectionType {
  mediaBar('mediabar'),

  /// The one merged row above My Media: what is being recorded now, what was
  /// started, what is on soon from a standing rule, and the next episode.
  /// See lib/ui/screens/home/start_watching_row.dart for the ordering rule.
  startWatching('startwatching'),

  /// Live sports on now or starting within the next few hours (the owner,
  /// 2026-10-17: "make it [a selectable row]"). On by default and first;
  /// absent from Home whenever no game is on or coming. See
  /// lib/data/services/live_sports.dart.
  liveSports('livesports'),
  latestMedia('latestmedia'),

  /// "New for you" (the owner, 2026-11-23): Recordings and Recently Added in one
  /// row, newest first. It replaces the two in the recommended Home; a
  /// person who arranged their own rows keeps theirs and finds this one in
  /// Home rows, switched off. See lib/ui/screens/home/new_for_you_row.dart.
  newForYou('newforyou'),
  recentlyReleased('recentlyreleased'),
  libraryTilesSmall('smalllibrarytiles'),
  libraryButtons('librarybuttons'),
  resume('resume'),
  resumeAudio('resumeaudio'),
  resumeBook('resumebook'),
  activeRecordings('activerecordings'),
  nextUp('nextup'),
  playlists('playlists'),
  audioArtists('audioartists'),
  audioAlbums('audioalbums'),
  audioPlaylists('audioplaylists'),
  favoriteMovies('favoritemovies'),
  favoriteSeries('favoriteseries'),
  favoriteEpisodes('favoriteepisodes'),
  favoritePeople('favoritepeople'),
  favoriteArtists('favoriteartists'),
  favoriteMusicVideos('favoritemusicvideos'),
  favoriteAlbums('favoritealbums'),
  favoriteSongs('favoritesongs'),
  collections('collections'),
  genres('genres'),
  studios('studios'),
  liveTv('livetv'),
  seerrShortcuts('seerr_shortcuts'),
  seerrRecentRequests('seerr_recent_requests'),
  seerrWatchlist('seerr_watchlist'),
  seerrRecentlyAdded('seerr_recently_added'),
  seerrPopularMovies('seerr_popular_movies'),
  seerrUpcomingMovies('seerr_upcoming_movies'),
  seerrPopularSeries('seerr_popular_series'),
  seerrUpcomingSeries('seerr_upcoming_series'),
  seerrTrending('seerr_trending'),
  seerrMovieGenres('seerr_movie_genres'),
  seerrStudios('seerr_studios'),
  seerrSeriesGenres('seerr_series_genres'),
  seerrNetworks('seerr_networks'),
  imdbTop250Movies('imdb_top_250_movies'),
  imdbTop250TvShows('imdb_top_250_tv_shows'),
  imdbMostPopularMovies('imdb_most_popular_movies'),
  imdbMostPopularTvShows('imdb_most_popular_tv_shows'),
  imdbLowestRatedMovies('imdb_lowest_rated_movies'),
  imdbTopEnglishMovies('imdb_top_english_movies'),
  tmdbPopularMovies('tmdb_popular_movies'),
  tmdbTopRatedMovies('tmdb_top_rated_movies'),
  tmdbNowPlayingMovies('tmdb_now_playing_movies'),
  tmdbUpcomingMovies('tmdb_upcoming_movies'),
  tmdbPopularTv('tmdb_popular_tv'),
  tmdbTopRatedTv('tmdb_top_rated_tv'),
  tmdbAiringTodayTv('tmdb_airing_today_tv'),
  tmdbOnTheAirTv('tmdb_on_the_air_tv'),
  tmdbTrendingMovieDaily('tmdb_trending_movie_daily'),
  tmdbTrendingMovieWeekly('tmdb_trending_movie_weekly'),
  tmdbTrendingTvDaily('tmdb_trending_tv_daily'),
  tmdbTrendingTvWeekly('tmdb_trending_tv_weekly'),
  tmdbTrendingAllWeekly('tmdb_trending_all_weekly'),
  radarrCalendar('radarr_calendar'),
  sonarrCalendar('sonarr_calendar'),
  sinceYouWatched1('sinceyouwatched1'),
  sinceYouWatched2('sinceyouwatched2'),
  sinceYouWatched3('sinceyouwatched3'),
  sinceYouWatched4('sinceyouwatched4'),
  sinceYouWatched5('sinceyouwatched5'),
  rewatch('rewatch'),
  // "Because you watched" (2026-10-24): the house's local AI's list for this
  // person, from GET /UnifiedSearch/BecauseYouWatched.
  becauseYouWatched('becauseyouwatched'),
  none('none');

  const HomeSectionType(this.serializedName);
  final String serializedName;

  static HomeSectionType fromSerialized(String name) {
    if (name == 'watchlist') return HomeSectionType.playlists;
    return HomeSectionType.values.firstWhere(
      (e) => e.serializedName == name,
      orElse: () => HomeSectionType.none,
    );
  }
}

/// Every sort ends on SortName so items the server ranks equally keep a stable
/// order between pages, which a bare key leaves to whatever the database
/// returns.
enum LibrarySortBy {
  playlistOrder('SortName', 'Playlist Order', usesDedicatedEndpoint: true),
  name('SortName', 'Name'),
  dateAdded('DateCreated,SortName', 'Date Added'),
  dateEpisodeAdded('DateLastContentAdded,SortName', 'Date Episode Added'),
  premiereDate('PremiereDate,SortName', 'Premiere Date'),
  rating('OfficialRating,SortName', 'Rating'),
  runtime('Runtime,SortName', 'Runtime'),
  random('Random', 'Random'),
  criticRating('CriticRating,SortName', 'Critic Rating'),
  communityRating('CommunityRating,SortName', 'Community Rating'),

  /// Served by the Moonfin plugin rather than the Items API, since neither
  /// server sorts on the user's own rating. The api value is the fallback for
  /// consumers without the dedicated path.
  myRating('SortName', 'My Rating', usesDedicatedEndpoint: true),
  datePlayed('DatePlayed,SortName', 'Last Played'),
  playCount('PlayCount,SortName', 'Play Count'),
  albumArtist('AlbumArtist,Album,SortName', 'Album Artist'),
  album('Album,SortName', 'Album'),
  artist('Artist,Album,SortName', 'Artist'),
  trackNumber('IndexNumber,SortName', 'Number'),
  genre('Genre,SortName', 'Genre'),
  foldersFirst('IsFolder,SortName', 'Folders First');

  const LibrarySortBy(
    this.apiValue,
    this.displayName, {
    this.usesDedicatedEndpoint = false,
  });

  /// Always a value the Items API accepts, so any caller can pass it through.
  final String apiValue;
  final String displayName;

  /// Whether the row this option belongs to reads from its own endpoint rather
  /// than sorting through the Items API. Rows that know about the endpoint act
  /// on this, and everything else falls back to [apiValue].
  final bool usesDedicatedEndpoint;

  /// The options a row can offer when it only ever sorts through the Items API.
  static List<LibrarySortBy> get itemsApiValues =>
      values.where((v) => !v.usesDedicatedEndpoint).toList();

  /// What a library offers, since a sort is only worth showing when the items
  /// carry the field it reads. Album and track ordering belong to music,
  /// episode dates to series, and folders to the libraries that show them.
  static List<LibrarySortBy> optionsFor({
    bool isSongsBrowse = false,
    bool isMusicBrowse = false,
    bool isSeriesLibrary = false,
    bool isBookLibrary = false,
    bool isFolderyLibrary = false,
    bool isMovieOrSeriesLibrary = false,
    bool supportsMyRating = false,
  }) {
    if (isFolderyLibrary) {
      return const [
        name,
        dateAdded,
        datePlayed,
        playCount,
        runtime,
        random,
        foldersFirst,
      ];
    }

    if (isSongsBrowse) {
      return const [
        name,
        dateAdded,
        albumArtist,
        album,
        artist,
        trackNumber,
        premiereDate,
        datePlayed,
        playCount,
        runtime,
        random,
      ];
    }

    return [
      if (supportsMyRating) myRating,
      name,
      dateAdded,
      if (isSeriesLibrary) dateEpisodeAdded,
      premiereDate,
      // Group By covers parental rating better than a sort does, so the
      // libraries offering it drop the duplicate.
      if (!isMovieOrSeriesLibrary && !isMusicBrowse) rating,
      datePlayed,
      if (!isMusicBrowse) playCount,
      if (isBookLibrary) trackNumber,
      if (!isMusicBrowse) criticRating,
      if (!isMusicBrowse) communityRating,
      if (isMusicBrowse) albumArtist,
      if (isMusicBrowse) album,
      if (isMusicBrowse) genre,
      runtime,
      random,
    ];
  }
}

enum LibraryGroupBy {
  none,
  genres,
  parentalRatings,
  decade,
  studio,
}

enum ChannelSortBy {
  number('Channel Number'),
  name('Name'),
  favoritesFirst('Favorites First');

  const ChannelSortBy(this.displayName);
  final String displayName;
}

enum GenresRowItemFilter {
  movies(['Movie'], 'Movies'),
  series(['Series'], 'Series'),
  both(['Movie', 'Series'], 'Both');

  const GenresRowItemFilter(this.includeItemTypes, this.displayName);
  final List<String> includeItemTypes;
  final String displayName;
}

enum SortDirection {
  ascending('Ascending'),
  descending('Descending');

  const SortDirection(this.apiValue);

  final String apiValue;
}

enum PlayedStatusFilter {
  all,
  watched,
  unwatched,
  inProgress,
}

/// Filters a library on the viewer's own like or dislike, which both server
/// types expose as the Likes and Dislikes item filters.
enum LikedStatusFilter {
  all,
  liked,
  disliked,
}

enum SeriesStatusFilter {
  all,
  continuing,
  ended,
  unreleased,
}

/// Extras an item can carry, each its own flag on the items query rather than
/// a value in the shared Filters list.
enum LibraryFeatureFilter {
  subtitles,
  trailer,
  extras,
  themeSong,
  themeVideo,
}

/// Picture qualities, which the servers answer with a plain flag each. SD is
/// the same flag as HD asked the other way round, so the two cancel out and
/// selecting both is the same as selecting neither.
enum LibraryVideoQualityFilter {
  sd,
  hd,
  uhd,
  threeD,
}

/// What the file was ripped from, passed through as the server's VideoType.
enum LibraryVideoSourceFilter {
  dvd('Dvd', 'DVD'),
  bluray('BluRay', 'Blu-ray'),
  iso('Iso', 'ISO');

  const LibraryVideoSourceFilter(this.apiValue, this.displayName);

  final String apiValue;
  final String displayName;
}

enum LibraryScrollDirection {
  vertical,
  horizontal,
}

/// Where a shelf is arranged as a row per genre rather than one long grid.
///
/// One setting for every surface, not one per surface. the households on
/// three Apple TV remotes with three independent arrangements is three ways
/// to be lost, and the same reasoning picked a global choice for the
/// list-versus-cards question.
///
/// The names are deliberately about surfaces the viewer can point at. The
/// grouping and the scroll direction that carry this out are machinery and
/// never reach a label.
///
/// RECORDINGS ARE NOT IN THIS SETTING'S SCOPE, and that is a measurement
/// rather than an omission. It shipped with a third state reading "Movies,
/// Shows and Recordings", nothing in the app read it, and the Recordings tab
/// drew the same seven, six and one cards under all three states. Asked
/// honestly of the household's own box on 2026-09-19, over the 55 rows whose
/// path sits under a DVR root:
///
/// ```
/// 55 recordings   54 Episode + 1 Movie   7 shows   7 genres
/// Comedy 46 (45 of them one sitcom)  Holiday 7  Sport 4  Reality 3
/// Animation 1  Educational 1  Family 1
/// genres per recording:  46 carry one, 7 carry two, 1 carries three,
///                         1 carries none at all
/// ```
///
/// A row per genre is seven rows. Collapsed one card per show, which every
/// strip on that tab already is, those seven rows come to NINE CARDS: Comedy
/// 2, Sport 2, and five rows of exactly one. Pat the Painter is the single
/// card in three of them, the comedy special belongs to none of them, and
/// the nine cards are the same six shows the TV Series strip already draws,
/// split up and repeated. Folding the singles together leaves three rows of
/// seven cards with Handy House in two of them. On this box the genre
/// axis and the show axis are the same axis, so genre only fragments. It is
/// one line to add if a household's box ever looks different; it is not
/// something to claim on a label today.
enum GenreRowsMode {
  /// Movie and series libraries are arranged by genre. Recordings keep the
  /// arrangement they already have.
  ///
  /// A household who stored the removed `everywhere` reads back as this one,
  /// because an unknown stored name falls to the default, and this is what
  /// `everywhere` actually did.
  moviesAndShows,

  /// Nothing is arranged by genre.
  off,
}

extension GenreRowsModeScope on GenreRowsMode {
  /// Whether a movie or series library opens on genre rows.
  bool get appliesToLibraries => this != GenreRowsMode.off;
}

enum FavoriteTypeFilter {
  all,
  movie,
  series,
  episode,
  person,
  musicVideo,
  musicAlbum,
  musicArtist,
  audio,
  collection;

  String get displayName => switch (this) {
    all => 'All',
    movie => 'Movies',
    series => 'Series',
    episode => 'Episodes',
    person => 'People',
    musicVideo => 'Music Videos',
    musicAlbum => 'Albums',
    musicArtist => 'Artists',
    audio => 'Songs',
    collection => 'Collections',
  };

  List<String>? get itemTypes => switch (this) {
    all => null,
    movie => ['Movie'],
    series => ['Series'],
    episode => ['Episode'],
    person => ['Person'],
    musicVideo => ['MusicVideo'],
    musicAlbum => ['MusicAlbum'],
    musicArtist => ['MusicArtist'],
    audio => ['Audio'],
    collection => ['BoxSet'],
  };

  static FavoriteTypeFilter fromRowId(String id) {
    return switch (id) {
      'favorites_movies' => FavoriteTypeFilter.movie,
      'favorites_series' => FavoriteTypeFilter.series,
      'favorites_episodes' => FavoriteTypeFilter.episode,
      'favorites_people' => FavoriteTypeFilter.person,
      'favorites_artists' => FavoriteTypeFilter.musicArtist,
      'favorites_musicvideos' => FavoriteTypeFilter.musicVideo,
      'favorites_albums' => FavoriteTypeFilter.musicAlbum,
      'favorites_songs' => FavoriteTypeFilter.audio,
      'favorites_collections' => FavoriteTypeFilter.collection,
      _ => FavoriteTypeFilter.all,
    };
  }
}

enum SeerrFetchLimit {
  small(25),
  medium(50),
  large(75);

  const SeerrFetchLimit(this.limit);
  final int limit;
}

enum SeerrRowType {
  shortcuts('shortcuts'),
  recentRequests('recent_requests'),
  yourWatchlist('watchlist'),
  recentlyAdded('recently_added'),
  trending('trending'),
  popularMovies('popular_movies'),
  movieGenres('movie_genres'),
  upcomingMovies('upcoming_movies'),
  studios('studios'),
  popularSeries('popular_series'),
  seriesGenres('series_genres'),
  upcomingSeries('upcoming_series'),
  networks('networks');

  const SeerrRowType(this.serializedName);
  final String serializedName;

  static SeerrRowType fromSerialized(String name) =>
      SeerrRowType.values.firstWhere(
        (e) => e.serializedName == name,
        orElse: () => SeerrRowType.trending,
      );
}

extension SeerrRowTypeHomeSection on SeerrRowType {
  HomeSectionType get homeSectionType => switch (this) {
        SeerrRowType.shortcuts => HomeSectionType.seerrShortcuts,
        SeerrRowType.recentRequests => HomeSectionType.seerrRecentRequests,
        SeerrRowType.yourWatchlist => HomeSectionType.seerrWatchlist,
        SeerrRowType.recentlyAdded => HomeSectionType.seerrRecentlyAdded,
        SeerrRowType.trending => HomeSectionType.seerrTrending,
        SeerrRowType.popularMovies => HomeSectionType.seerrPopularMovies,
        SeerrRowType.movieGenres => HomeSectionType.seerrMovieGenres,
        SeerrRowType.upcomingMovies => HomeSectionType.seerrUpcomingMovies,
        SeerrRowType.studios => HomeSectionType.seerrStudios,
        SeerrRowType.popularSeries => HomeSectionType.seerrPopularSeries,
        SeerrRowType.seriesGenres => HomeSectionType.seerrSeriesGenres,
        SeerrRowType.upcomingSeries => HomeSectionType.seerrUpcomingSeries,
        SeerrRowType.networks => HomeSectionType.seerrNetworks,
      };
}

extension HomeSectionTypeSeerrRow on HomeSectionType {
  SeerrRowType? get seerrRowType => switch (this) {
        HomeSectionType.seerrShortcuts => SeerrRowType.shortcuts,
        HomeSectionType.seerrRecentRequests => SeerrRowType.recentRequests,
        HomeSectionType.seerrWatchlist => SeerrRowType.yourWatchlist,
        HomeSectionType.seerrRecentlyAdded => SeerrRowType.recentlyAdded,
        HomeSectionType.seerrTrending => SeerrRowType.trending,
        HomeSectionType.seerrPopularMovies => SeerrRowType.popularMovies,
        HomeSectionType.seerrMovieGenres => SeerrRowType.movieGenres,
        HomeSectionType.seerrUpcomingMovies => SeerrRowType.upcomingMovies,
        HomeSectionType.seerrStudios => SeerrRowType.studios,
        HomeSectionType.seerrPopularSeries => SeerrRowType.popularSeries,
        HomeSectionType.seerrSeriesGenres => SeerrRowType.seriesGenres,
        HomeSectionType.seerrUpcomingSeries => SeerrRowType.upcomingSeries,
        HomeSectionType.seerrNetworks => SeerrRowType.networks,
        _ => null,
      };
}

enum ScreensaverMode { library, logo }

enum ScreensaverClockMode { off, staticCorner, bouncing }

enum ScreensaverTimeout {
  m1(1),
  m2(2),
  m3(3),
  m5(5),
  m10(10),
  m15(15),
  m30(30);

  const ScreensaverTimeout(this.minutes);
  final int minutes;
}

enum SinceYouWatchedSource {
  local,
  online;

  String get displayName => this == local ? 'Local' : 'Online';
}

enum SinceYouWatchedSourceType {
  movies,
  shows,
  both;

  String get displayName {
    switch (this) {
      case movies: return 'Movies';
      case shows: return 'Shows';
      case both: return 'Both';
    }
  }
}

enum SinceYouWatchedSourceItem {
  recentlyWatched,
  favorites,
  random;

  String get displayName {
    switch (this) {
      case recentlyWatched: return 'Recently Watched';
      case favorites: return 'Favorites';
      case random: return 'Random';
    }
  }
}

enum SinceYouWatchedNumRows {
  one(1),
  two(2),
  three(3),
  four(4),
  five(5);

  const SinceYouWatchedNumRows(this.value);
  final int value;

  String get displayName => value.toString();
}

enum RewatchSortBy {
  recentlyWatched,
  random;

  String get displayName => this == recentlyWatched ? 'Recently Watched' : 'Random';
}

/// Which record dates a show in the recently released row of a TV library. A
/// series carries its first episode's date, so a long running show stops
/// surfacing. The row shows series cards whichever of these is picked.
enum RecentlyReleasedSeriesType { series, season, episode }

/// When a home row card shows its MOVIE or SERIES label. Only external rows
/// carry a media type, so the rest are unaffected either way.
enum MediaTypeBadgeBehavior { always, mixedRowsOnly, never }

/// Where the tuned channel keeps playing while the Live TV guide is open
/// (TVOS-PLAYBACK-AND-GUIDE-SPEC.md §6.2 "Guide video"). Two named values on
/// purpose -- a single-choice list, not a toggle, so both options are named.
///
/// - [behind]: the channel keeps playing full-screen and the guide is a
///   translucent panel over it (the shipped default -- one-line constant, ask
///   the owner).
/// - [corner]: the channel plays in a 480x270 window at the top-right of the
///   guide's top strip, where the station-ID image used to sit; the guide is
///   fully opaque.
/// - [behindWithPreview]: the tuned channel keeps playing full-screen behind
///   the glass (as [behind]) *and* the highlighted row's channel is previewed,
///   muted, in the corner window. the owner's addition, 2026-09-07.
///
///   This is the one mode that tunes a second stream, so it is the one mode
///   with a real cost: the HDHomeRun has four physical tuners that TVHeadend's
///   EPG scan and any active recording already compete for (LESSONS-LEARNED
///   §3). The preview is therefore debounced until focus settles, opens at
///   most one extra stream at a time, closes the server-side live stream when
///   focus moves on, and degrades to a still card rather than retrying when a
///   tuner is unavailable. Spec §6.3 refuses preview-on-focus as a *default*
///   for exactly this reason; as an opt-in setting the viewer has chosen it,
///   which keeps Plan §3.0 #6 ("nothing appears because the app wants it
///   there") intact.
/// Where the tuned channel plays while the guide is open, and what a
/// highlighted row does (owner's ruling, 2026-09-12):
///  * [behind]: the tuned channel keeps playing behind the translucent guide;
///    highlighting a row does nothing; Select tunes.
///  * [corner]: the tuned channel plays small in the corner; the guide sits on
///    a dark ground.
///  * [behindWithPreview]: the tuned channel stays behind; the highlighted
///    channel appears IN ADDITION, muted, in the corner. Never replaces what is
///    playing.
///  * [behindTuneOnDwell]: resting on a row for a second re-tunes the picture
///    behind the guide to that channel.
enum LiveTvGuideVideoMode { behind, corner, behindWithPreview, behindTuneOnDwell }

/// Which live-TV player shell Apple TV uses. [unified] is the fork's status
/// bar / expanded-detail / record-sheet overlay rendered in Flutter over the
/// video texture (spec §4-§6); [native] is upstream Moonfin's native tvOS
/// player, kept as the escape hatch until the texture path is verified on a
/// real box (§11 #6).
enum LiveTvOverlayStyle { unified, native }

/// Whether the focus outline is drawn on top of the tvOS lift.
///
/// tvOS has its own switch for this, Settings > Accessibility > Increase
/// Contrast > Focus Style, but it is not readable by third-party apps (Apple,
/// developer forums thread 691596: "There isn't currently a way to observer
/// this setting"). This is the app's own copy so a household that wants the
/// outline can have it without anybody having to find out whether the system
/// setting reaches us. It does not.
enum FocusOutlineMode {
  /// Follow the accessibility switches the app CAN read: Differentiate
  /// Without Colour, Button Shapes, Increase Contrast. No outline on a stock
  /// Apple TV, which is what tvOS itself does. The default until 2026-09-24.
  auto,

  /// Always draw the outline, on top of the lift. The default since
  /// 2026-09-24 (the owner: "Focus Outline default = Always").
  always,

  /// Never draw the outline; the lift carries focus alone.
  never,
}

/// "Home background" (the owner, 2026-10-17): what plays behind Home on the Apple
/// TV. `.spec/LIVE-BEHIND-HOME-2026-10-17.md` section 11.
enum BehindHomeSource {
  /// The last channel at a cold start; Home from live television keeps it
  /// playing; Home from a recording or a film pauses it, as before.
  lastChannel,

  /// The last channel at a cold start, and Home from ANY playback (live, a
  /// recording, a film or an episode) keeps that playback going behind it.
  whateverWasPlaying,

  /// Nothing plays behind Home: a cold start is plain Home, and Home from
  /// playback pauses it behind the panel (the owner's 2026-09-26 rule).
  nothing,
}

/// How bright the picture behind Home is: the dimming under Home's rows.
enum BehindHomeBrightness {
  dim(0.55),
  medium(0.40),
  bright(0.25);

  const BehindHomeBrightness(this.scrimAlpha);

  /// The dimming in the middle of the screen, where the picture shows most.
  /// Home's rows and title area get more (`behindHomeScrimStops`).
  final double scrimAlpha;
}

/// The sound of what plays behind Home.
enum BehindHomeSound {
  off(0),
  low(15);

  const BehindHomeSound(this.volume);

  /// On the engine's 0 to 100 scale.
  final double volume;
}

/// How long focus rests on a Home item before its artwork takes over the
/// background from the picture behind Home.
enum BehindHomeTakeover {
  off(null),
  s2(Duration(seconds: 2)),
  s4(Duration(seconds: 4)),
  s8(Duration(seconds: 8));

  const BehindHomeTakeover(this.after);

  final Duration? after;
}
