// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'Kontoindstillinger';

  @override
  String get interfaceLanguage => 'Sprog i brugerflade';

  @override
  String get systemLanguageDefault => 'Samme som system';

  @override
  String get signIn => 'Log ind';

  @override
  String get empty => 'Tom';

  @override
  String connectingToServer(String serverName) {
    return 'Opretter forbindelse til $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Adgangskode';

  @override
  String get username => 'Brugernavn';

  @override
  String get email => 'E-mail';

  @override
  String get quickConnectInstruction =>
      'Indtast denne kode på din servers web-dashboard:';

  @override
  String get waitingForAuthorization => 'Venter på godkendelse...';

  @override
  String get back => 'Tilbage';

  @override
  String get serverUnavailable => 'Serveren er ikke tilgængelig';

  @override
  String get loginFailed => 'Login mislykkedes';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect er ikke tilgængelig: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect er ikke tilgængelig ($status): $detail';
  }

  @override
  String get loginWrongPassword =>
      'That username and password didn\'t match. Please try again.';

  @override
  String get loginServerNotAnswering =>
      'The server isn\'t answering right now. Please try again in a moment.';

  @override
  String get loginDidNotWork => 'Signing in didn\'t work. Please try again.';

  @override
  String get quickConnectOffUseForm =>
      'Quick Connect is turned off. You can sign in below instead.';

  @override
  String get quickConnectNotWorkingUseForm =>
      'Quick Connect isn\'t working right now. You can sign in below instead.';

  @override
  String get startupStillConnecting =>
      'Still connecting to your server. This can take a moment.';

  @override
  String get whosWatching => 'Hvem ser med?';

  @override
  String get addUser => 'Tilføj bruger';

  @override
  String get selectServer => 'Vælg server';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV version $version';
  }

  @override
  String get savedServers => 'Gemte servere';

  @override
  String get discoveredServers => 'Fundne servere';

  @override
  String get noneFound => 'Ingen fundet';

  @override
  String get unableToConnectToServer =>
      'Kan ikke oprette forbindelse til serveren';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Tilføj server';

  @override
  String get embyConnect => 'Emby Connect';

  @override
  String get removeServer => 'Fjern server';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Vil du fjerne \"$serverName\" fra dine servere?';
  }

  @override
  String get cancel => 'Annullér';

  @override
  String get remove => 'Fjern';

  @override
  String get connectToServer => 'Opret forbindelse til server';

  @override
  String get serverAddress => 'Server-adresse';

  @override
  String get serverAddressHint => 'https://din-server.eksempel.dk';

  @override
  String get connect => 'Forbind';

  @override
  String get secureStorageUnavailable =>
      'Sikker opbevaring er ikke tilgængelig';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV kunne ikke få adgang til din systemnøglering. Login kan fortsætte, men sikker token-opbevaring er muligvis ikke tilgængelig, før nøgleringen er låst op.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'App-tema';

  @override
  String get detailScreenStyle => 'Detaljeskærmens stil';

  @override
  String get detailScreenStyleSubtitle =>
      'Klassisk er det oprindelige centrerede Moon TV-layout. Moderne er et responsivt, filmisk layout.';

  @override
  String get detailScreenStyleMoonfin => 'Klassisk';

  @override
  String get detailScreenStyleModern => 'Moderne';

  @override
  String get expandedTabs => 'Udvidede faneblade';

  @override
  String get expandedTabsSubtitle =>
      'Vis automatisk indholdet, når du bladrer gennem faneblade. Slå fra for at åbne og lukke hvert faneblad manuelt.';

  @override
  String get showTechnicalDetails => 'Vis tekniske detaljer?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Vis codec, opløsning og streamoplysninger i banneroversigten';

  @override
  String get recommendationSystem => 'Anbefalingssystem';

  @override
  String get recommendationSystemSubtitle =>
      'Brug Moon TV Anbefaler-algoritmen til dit lokale bibliotek eller TMDb\'s lighedsmålinger online. Bemærk: Onlineanbefalinger kræver, at Opdage er sat op.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV Anbefaler';

  @override
  String get recommendationSystemTmdb => 'TMDb-lighed';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Begræns efter aldersgrænse?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Begræns forslag fra Moon TV Anbefaler efter målmediets aldersgrænse';

  @override
  String get interfaceStyle => 'Grænsefladestil';

  @override
  String get interfaceStyleSubtitle =>
      'Automatisk tilpasser sig din enhed. Vælg Apple eller Material for at fastlåse et udseende.';

  @override
  String get interfaceStyleAutomatic => 'Automatisk';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Interface Layout';

  @override
  String get interfaceLayoutSubtitle =>
      'Override the detected layout when this device is read wrong. Restart Moon TV for changes to take effect.';

  @override
  String get interfaceLayoutAutomatic => 'Automatic';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Desktop';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'Glaskvalitet';

  @override
  String get oledMode => 'OLED Tilstand';

  @override
  String get oledModeSubtitle =>
      'Dybere sort og forbedre illustrationer. Virker bedst på OLED skærme.';

  @override
  String get oledModeSubtle => 'Fin';

  @override
  String get oledModeVivid => 'Levende';

  @override
  String get glassQualitySubtitle =>
      'Auto vælger den bedste glaseffekt til denne enhed. Fuld fremtvinger ægte sløring; Reduceret bruger et let glas, der sparer GPU-strøm.';

  @override
  String get glassQualityAuto => 'Auto';

  @override
  String get glassQualityFull => 'Fuld';

  @override
  String get glassQualityReduced => 'Reduceret';

  @override
  String get performanceMode => 'Performance';

  @override
  String get performanceModeSubtitle =>
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => 'Auto';

  @override
  String get performanceModeStandard => 'Standard';

  @override
  String get performanceModeReduced => 'Reduced';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Skift mellem Moonfin og Neon Pulse uden at genstarte appen';

  @override
  String get customThemeTitle => 'Brugerdefineret tema';

  @override
  String get customThemeSubtitle =>
      'Brugerdefinerede temaer ændrer visuelle elementer i hele Moon TV. Vælg en af disse muligheder, der passer til din stil.';

  @override
  String get keyboardPreferSystemIme => 'Foretræk systemtastatur';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Brug din enheds inputmetode som standard til tekstindtastning';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Klassisk';

  @override
  String get themeMoonfinSubtitle => 'Det oprindelige, rene standardudseende.';

  @override
  String get themeNeonPulse => 'Neonpuls';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave-styling med magenta glød, cyan tekst og stærkere kromkontrast';

  @override
  String get themeGlass => 'Glas';

  @override
  String get themeGlassSubtitle =>
      'Flydende glas-design med en glidende gradientbaggrund, frostede overflader og Apple-blå accentfarve';

  @override
  String get theme8BitHero => '8-bit-helt';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pixelart-design med en fed palet, kantede rammer, hårde slagskygger og en pixelskrifttype';

  @override
  String get embyConnectSignInSubtitle => 'Log ind med din Emby Connect-konto';

  @override
  String get emailOrUsername => 'E-mail eller brugernavn';

  @override
  String get selectAServer => 'Vælg en server';

  @override
  String get tryAgain => 'Prøv igen';

  @override
  String get noLinkedServers =>
      'Ingen servere knyttet til denne Emby Connect-konto';

  @override
  String get invalidEmbyConnectCredentials =>
      'Ugyldige Emby Connect-legitimationsoplysninger';

  @override
  String get invalidEmbyConnectLogin =>
      'Ugyldigt Emby Connect brugernavn eller adgangskode';

  @override
  String get embyConnectExchangeNotSupported =>
      'Serveren understøtter ikke Emby Connect-udveksling';

  @override
  String get embyConnectNetworkError =>
      'Netværksfejl under kontakt til Emby Connect eller den valgte server';

  @override
  String get loadingLinkedServers => 'Indlæser linkede servere...';

  @override
  String get connectingToServerEllipsis => 'Opretter forbindelse til server...';

  @override
  String get noReachableAddress => 'Ingen tilgængelig adresse angivet';

  @override
  String get invalidServerExchangeResponse =>
      'Ugyldigt svar fra serverudvekslingsslutpunkt';

  @override
  String unableToConnectTo(String target) {
    return 'Kan ikke oprette forbindelse til $target';
  }

  @override
  String get exitApp => 'Afslut Moon TV?';

  @override
  String get exitAppConfirmation => 'Er du sikker på, at du vil afslutte?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Afslut';

  @override
  String get gameMenu => 'Menu';

  @override
  String get gamePaused => 'Sat på pause';

  @override
  String get gameSaveState => 'Gem tilstand';

  @override
  String get games => 'Spil';

  @override
  String get gameLoadState => 'Indlæs tilstand';

  @override
  String get gameFastForward => 'Spol frem';

  @override
  String get gameEmulatorSettings => 'Emulatorindstillinger';

  @override
  String get gameNoCoreOptions =>
      'Denne kerne har ingen justerbare indstillinger.';

  @override
  String get gameHoldToOpenMenu => 'Hold nede for at åbne menuen';

  @override
  String get gamePlaybackUnsupported =>
      'Spil understøttes endnu ikke på denne enhed.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Ingen Hjem-rækker kunne indlæses';

  @override
  String get noHomeRowsHint =>
      'Prøv at opdatere eller reducere aktive Hjem-sektioner.';

  @override
  String get retryHomeRows => 'Genindlæs Hjem-rækkerne';

  @override
  String get guide => 'Guide';

  @override
  String get recordings => 'Optagelser';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Planlægning';

  @override
  String get noItemsFound => 'Ingen elementer fundet';

  @override
  String get home => 'Hjem';

  @override
  String get browseAll => 'Gennemse alle';

  @override
  String get genres => 'Genrer';

  @override
  String get collectionPlaceholder => 'Samlingselementer vises her';

  @override
  String get browseByLetter => 'Gennemse efter bogstav';

  @override
  String get alphabeticalBrowsePlaceholder => 'Alfabetisk oversigt vises her';

  @override
  String get suggestions => 'Forslag';

  @override
  String get suggestionsPlaceholder => 'Foreslåede elementer vises her';

  @override
  String get failedToLoadLibraries => 'Kunne ikke indlæse biblioteker';

  @override
  String get noLibrariesFound => 'Ingen biblioteker fundet';

  @override
  String get library => 'Bibliotek';

  @override
  String get displaySettings => 'Skærmindstillinger';

  @override
  String get allGenres => 'Alle genrer';

  @override
  String get noGenresFound => 'Ingen genrer fundet';

  @override
  String failedToLoadFolderError(String error) {
    return 'Kunne ikke indlæse mappen: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Denne mappe er tom';

  @override
  String itemCountLabel(int count) {
    return '$count elementer';
  }

  @override
  String get failedToLoadFavorites => 'Favoritter kunne ikke indlæses';

  @override
  String get retry => 'Prøv igen';

  @override
  String get noFavoritesYet => 'Ingen favoritter endnu';

  @override
  String get favorites => 'Favoritter';

  @override
  String totalCountItems(int count) {
    return '$count elementer';
  }

  @override
  String get continuing => 'Fortsætter';

  @override
  String get ended => 'Afsluttet';

  @override
  String get sortAndFilter => 'Sortér og filtrér';

  @override
  String get sortBy => 'Sorter efter';

  @override
  String get display => 'Vise';

  @override
  String get small => 'Lille';

  @override
  String get medium => 'Mellem';

  @override
  String get large => 'Stor';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Genrer';
  }

  @override
  String get views => 'Visninger';

  @override
  String get albums => 'Album';

  @override
  String get albumArtists => 'Album kunstnere';

  @override
  String get artists => 'Kunstnere';

  @override
  String get bookmarks => 'Bogmærker';

  @override
  String get noSavedBookmarks => 'Ingen gemte bogmærker for denne titel endnu.';

  @override
  String get openBook => 'Åbn bog';

  @override
  String get chapter => 'Kapitel';

  @override
  String get page => 'Side';

  @override
  String get bookmark => 'Bogmærke';

  @override
  String get justNow => 'Lige nu';

  @override
  String minutesAgo(int count) {
    return '${count}m siden';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h siden';
  }

  @override
  String daysAgo(int count) {
    return '${count}d siden';
  }

  @override
  String get discoverySubjects => 'Opdagelsesfag';

  @override
  String get pickDiscoverySubjects =>
      'Vælg, hvilke emnefeeds der skal vises i Discover.';

  @override
  String get apply => 'Anvend';

  @override
  String get openLink => 'Åbn link';

  @override
  String get scanWithYourPhone => 'Scan med din telefon';

  @override
  String get audiobookGenres => 'Lydbog genrer';

  @override
  String get pickAudiobookGenres =>
      'Vælg, hvilke genrer der skal vises i Audiobook Discover.';

  @override
  String get discoverAudiobooks => 'Opdag lydbøger';

  @override
  String get librivoxDescription =>
      'Populære public domain-titler fra LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count titler';
  }

  @override
  String get scrollLeft => 'Rul til venstre';

  @override
  String get scrollRight => 'Rul til højre';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Kunne ikke indlæse denne genre lige nu.';

  @override
  String get continueReading => 'Fortsæt med at læse';

  @override
  String get savedHighlights => 'Gemte højdepunkter';

  @override
  String get continueListening => 'Fortsæt med at lytte';

  @override
  String get listen => 'Lytte';

  @override
  String get resume => 'Genoptag';

  @override
  String get failedToLoadLibrary => 'Kunne ikke indlæse biblioteket';

  @override
  String get popularNow => 'Populær nu';

  @override
  String get savedForLater => 'Gemt til senere';

  @override
  String get topListens => 'Top lytter';

  @override
  String get unreadDiscoveries => 'Ulæste opdagelser';

  @override
  String get pickUpAgain => 'Saml op igen';

  @override
  String get bookHighlightsDescription =>
      'Dine bøger med højdepunkter, favoritter eller læsefremskridt.';

  @override
  String get handPickedFromLibrary => 'Håndplukket fra dit bibliotek.';

  @override
  String get handPickedFromListeningQueue => 'Håndplukket fra din lyttekø.';

  @override
  String get booksWithHighlights =>
      'Bøger med højdepunkter, favoritter eller læsefremskridt.';

  @override
  String get jumpBackNarration =>
      'Hop tilbage til fortælling uden at gå på jagt efter dit sted.';

  @override
  String get unreadBooksReady => 'Ulæste bøger klar til den næste stille time.';

  @override
  String get quickAccessFavorites =>
      'Hurtig adgang til de bøger, du bliver ved med at vende tilbage til.';

  @override
  String get searchAudiobooks => 'Søg lydbøger';

  @override
  String get searchYourLibrary => 'Søg i dit bibliotek';

  @override
  String get pickUpStory => 'Fortsæt historien, hvor du slap';

  @override
  String get savedPlacesChapters => 'Dine gemte steder og ufærdige kapitler';

  @override
  String authorsCount(int count) {
    return '$count forfattere';
  }

  @override
  String genresCount(int count) {
    return '$count genrer';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% fuldført';
  }

  @override
  String get readyWhenYouAre => 'Klar, når du er';

  @override
  String get details => 'Detaljer';

  @override
  String get listeningRoom => 'Lytterum';

  @override
  String get bookmarksAndProgress => 'Bogmærker og fremskridt';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count titler arrangeret til læsning-først browsing.';
  }

  @override
  String get titles => 'Titler';

  @override
  String get allTitles => 'Alle titler';

  @override
  String get authors => 'Forfattere';

  @override
  String get browseByAuthor => 'Gennemse efter forfatter';

  @override
  String get browseByGenre => 'Gennemse efter genre';

  @override
  String get discover => 'Opdage';

  @override
  String get trendingTitlesOpenLibrary =>
      'Populære titler efter emne fra Open Library.';

  @override
  String get noBookmarkedItems => 'Ingen bogmærkede varer endnu';

  @override
  String get nothingMatchesSection =>
      'Intet matcher dette afsnit endnu. Prøv en anden fane, eller kom tilbage, når bibliotekssynkroniseringen er afsluttet.';

  @override
  String noLabelFound(String label) {
    return 'Ingen $label fundet';
  }

  @override
  String get folder => 'Mappe';

  @override
  String get filters => 'Filtre';

  @override
  String get readingStatus => 'Læsestatus';

  @override
  String get playedStatus => 'Spillet status';

  @override
  String get readStatus => 'Læse';

  @override
  String get watched => 'Set';

  @override
  String get unwatched => 'Ikke set';

  @override
  String get seriesStatus => 'Seriestatus';

  @override
  String get allLibraries => 'Alle biblioteker';

  @override
  String get books => 'Bøger';

  @override
  String get latestBooks => 'Seneste bøger';

  @override
  String get latestAudiobooks => 'Seneste lydbøger';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bøger',
      one: '1 bog',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Bog';

  @override
  String get bookFormatAudiobook => 'Lydbog';

  @override
  String bookPercentRead(int percent) {
    return '$percent% læst';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time tilbage';
  }

  @override
  String get bookHeroRead => 'Læs';

  @override
  String get bookHeroListen => 'Lyt';

  @override
  String get author => 'Forfatter';

  @override
  String get unknownAuthor => 'Ukendt forfatter';

  @override
  String get uncategorized => 'Ikke kategoriseret';

  @override
  String get overview => 'Oversigt';

  @override
  String get noLibrivoxDescription =>
      'Ingen beskrivelse leveret af LibriVox for denne titel endnu.';

  @override
  String get readers => 'Læsere';

  @override
  String get openLinks => 'Åbn links';

  @override
  String get librivoxPage => 'LibriVox side';

  @override
  String get internetArchive => 'Internetarkiv';

  @override
  String get rssFeed => 'RSS-feed';

  @override
  String get downloadZip => 'Download zip';

  @override
  String sectionCountLabel(int count) {
    return '$count sektioner';
  }

  @override
  String get noOpenLibraryOverview =>
      'Der er endnu ingen tilgængelig oversigt fra Open Library for denne titel.';

  @override
  String get subjects => 'Emner';

  @override
  String get all => 'Alle';

  @override
  String booksCount(int count) {
    return '$count bøger';
  }

  @override
  String get couldNotLoadSubject => 'Kunne ikke indlæse dette emne lige nu.';

  @override
  String get audiobookDetails => 'Lydbog detaljer';

  @override
  String authorsCountTitle(int count) {
    return '$count Forfattere';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lydbøger',
      one: '1 lydbog',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Sporliste';

  @override
  String get itemListPlaceholder => 'Vareliste vises her';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Slet';

  @override
  String get save => 'Gem';

  @override
  String get moreLikeThis => 'Mere som denne';

  @override
  String get castAndCrew => 'Medvirkende & hold';

  @override
  String get collection => 'Samling';

  @override
  String get episodes => 'Episoder';

  @override
  String get seasons => 'Sæsoner';

  @override
  String get chapters => 'kapitler';

  @override
  String get features => 'Funktioner';

  @override
  String get movies => 'Film';

  @override
  String get musicVideos => 'Musikvideoer';

  @override
  String get series => 'Serier';

  @override
  String get other => 'Andre';

  @override
  String get discography => 'Diskografi';

  @override
  String get similarArtists => 'Lignende kunstnere';

  @override
  String get tableOfContents => 'Indholdsfortegnelse';

  @override
  String get tracklist => 'Trackliste';

  @override
  String discNumber(int number) {
    return 'Disk $number';
  }

  @override
  String get biography => 'Biografi';

  @override
  String get authorDetails => 'Forfatterdetaljer';

  @override
  String get noOverviewAvailable =>
      'Ingen oversigt tilgængelig for denne titel endnu.';

  @override
  String get noBiographyAvailable =>
      'Ingen biografi tilgængelig for denne forfatter.';

  @override
  String get noBooksFound => 'Ingen bøger fundet for denne forfatter.';

  @override
  String get unableToLoadAuthorDetails =>
      'Kan ikke indlæse forfatteroplysninger lige nu.';

  @override
  String firstPublished(int year) {
    return 'Først offentliggjort $year';
  }

  @override
  String published(int year) {
    return 'Udgivet $year';
  }

  @override
  String get publicationDateUnknown => 'Udgivelsesdato ukendt';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sæsoner',
      one: '1 sæson',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Slutter kl. $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Elementer';

  @override
  String get extras => 'Ekstramateriale';

  @override
  String get behindTheScenes => 'Bag kulisserne';

  @override
  String get deletedScenes => 'Slettede scener';

  @override
  String get featurettes => 'Featurettes';

  @override
  String get interviews => 'Interviews';

  @override
  String get scenes => 'Scener';

  @override
  String get shorts => 'Kortfilm';

  @override
  String timeRemaining(String time) {
    return '$time tilbage';
  }

  @override
  String endsIn(String time) {
    return 'Slutter om $time';
  }

  @override
  String get view => 'Udsigt';

  @override
  String get resumeReading => 'Genoptag læsning';

  @override
  String get read => 'Læse';

  @override
  String resumeFrom(String position) {
    return 'Genoptag fra $position';
  }

  @override
  String get startOver => 'Start forfra';

  @override
  String get restart => 'Genstart';

  @override
  String get readOffline => 'Læs offline';

  @override
  String get playOffline => 'Spil offline';

  @override
  String get audio => 'Lyd';

  @override
  String get subtitles => 'Undertekster';

  @override
  String get version => 'Version';

  @override
  String get cast => 'Cast';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Trailer';

  @override
  String get finished => 'Færdig';

  @override
  String get unread => 'Ulæst';

  @override
  String get favorited => 'Foretrukken';

  @override
  String get favorite => 'Favorit';

  @override
  String get playlist => 'Afspilningsliste';

  @override
  String get downloaded => 'Downloadet';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Download alle';

  @override
  String get download => 'Download';

  @override
  String get deleteDownloaded => 'Slet downloadet';

  @override
  String get goToSeries => 'Gå til serie';

  @override
  String get editMetadata => 'Rediger metadata';

  @override
  String get less => 'Mindre';

  @override
  String get more => 'Mere';

  @override
  String get deleteItem => 'Slet vare';

  @override
  String get deletePlaylist => 'Slet afspilningsliste';

  @override
  String get deletePlaylistMessage =>
      'Vil du slette denne afspilningsliste fra serveren?';

  @override
  String get deleteItemMessage => 'Vil du slette dette element fra serveren?';

  @override
  String get failedToDeletePlaylist => 'Afspilningslisten kunne ikke slettes';

  @override
  String get failedToDeleteItem => 'Elementet kunne ikke slettes';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Omdøb afspilningsliste';

  @override
  String get playlistName => 'Afspilningslistenavn';

  @override
  String get deleteDownloadedAlbum => 'Slet downloadet album';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Vil du slette downloadede numre for \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Downloadede numre slettet';

  @override
  String get downloadedTracksDeleteFailed =>
      'Nogle downloadede numre kunne ikke slettes';

  @override
  String get noTracksLoaded => 'Ingen spor indlæst';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Ingen $itemLabel indlæst';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Downloader $title ($count elementer)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Er du sikker på, at du vil slette \"$name\" fra serveren? Denne handling kan ikke fortrydes.';
  }

  @override
  String get itemDeleted => 'Varen er slettet';

  @override
  String get noPlayableTrailerFound => 'Ingen spilbar trailer fundet.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Ikke-understøttet bogformat: .$extension';
  }

  @override
  String get audioTrack => 'Lydspor';

  @override
  String get subtitleTrack => 'Undertekstspor';

  @override
  String get none => 'Ingen';

  @override
  String get downloadSubtitlesLabel => 'Download undertekster...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Søg ved hjælp af OpenSubtitles plugin';

  @override
  String get downloadSubtitles => 'Download undertekster';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Den valgte undertekst er ugyldig.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Undertekst downloadet og valgt: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Undertekster downloadet. Det kan tage et øjeblik at dukke op, mens Jellyfin opdaterer elementet.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Ingen fjernundertekster fundet for $language.';
  }

  @override
  String get selectVersion => 'Vælg Version';

  @override
  String versionNumber(int number) {
    return 'Version $number';
  }

  @override
  String get downloadAllQuality => 'Download alle — kvalitet';

  @override
  String get downloadQuality => 'Download kvalitet';

  @override
  String get originalFileNoReencoding => 'Original fil, ingen omkodning';

  @override
  String get originalFilesNoReencoding => 'Originale filer, ingen omkodning';

  @override
  String get noEpisodesLoaded => 'Ingen episoder indlæst';

  @override
  String downloadingItem(String name, String quality) {
    return 'Downloader $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Slet downloadede filer';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Vil du slette lokale filer for $typeLabel?\n\nDette vil frigøre lagerplads. Du kan downloade igen senere.';
  }

  @override
  String get downloadedFilesDeleted => 'Downloadede filer slettet';

  @override
  String get failedToDeleteFiles => 'Kunne ikke slette filer';

  @override
  String get deleteFiles => 'Slet filer';

  @override
  String get director => 'DIREKTØR';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'INSTRUKTØRER';

  @override
  String get writer => 'FORFATTER';

  @override
  String get writers => 'MANUSKRIPTFORFATTERE';

  @override
  String get studio => 'STUDIE';

  @override
  String studioMoreCount(int count) {
    return '+$count mere';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Afsnit';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Afsnit $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Kapitel $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numre',
      one: '1 nummer',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapitler',
      one: '1 kapitel',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Født $date';
  }

  @override
  String died(String date) {
    return 'Død $date';
  }

  @override
  String age(int age) {
    return 'Alder $age';
  }

  @override
  String get showLess => 'Vis mindre';

  @override
  String get readMore => 'Læs mere';

  @override
  String get shuffle => 'Bland';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Bland al musik';

  @override
  String get carSignInPrompt => 'Log ind på Moon TV på din telefon';

  @override
  String get carServerUnreachable => 'Kan ikke få forbindelse til din server';

  @override
  String downloadsCount(int count) {
    return '$count downloads';
  }

  @override
  String get perfectMatch => 'Perfekt match';

  @override
  String get aiTranslated => 'AI Translated';

  @override
  String get machineTranslated => 'Machine Translated';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String channelsCount(int count) {
    return '${count}ch';
  }

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Stereo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Fjernundertekst $action kræver Jellyfin tilladelse til administration af undertekster for denne bruger.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return '\"$action\" for undertekster mislykkedes: titlen blev ikke fundet.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Fjernundertekst $action mislykkedes: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return '\"$action\" for undertekster lykkedes ikke lige nu. Prøv igen om et øjeblik.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Mislykkedes til $action fjernundertekster.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'alle downloadede afsnit for \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'alle downloadede afsnit i denne sæson';

  @override
  String get stillWatching => 'Ser du stadig?';

  @override
  String get unableToLoadTrailerStream => 'Kan ikke indlæse trailer.';

  @override
  String get trailerTimedOut => 'Traileren fik timeout under indlæsning.';

  @override
  String get playbackFailedForTrailer =>
      'Afspilning mislykkedes for denne trailer.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Casting er ikke tilgængelig under offlineafspilning.';

  @override
  String castActionFailed(String label, String error) {
    return '$label handling mislykkedes: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Kunne ikke indstille cast-volumen: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Betjeningselementer';
  }

  @override
  String get deviceVolume => 'Enhedsvolumen';

  @override
  String get unavailable => 'Ikke tilgængelig';

  @override
  String get syncPosition => 'Synkroniseringsposition';

  @override
  String stopCast(String label) {
    return 'Stop $label';
  }

  @override
  String get queueIsEmpty => 'Køen er tom';

  @override
  String trackNumber(int number) {
    return 'Spor $number';
  }

  @override
  String get remotePlayback => 'Fjernafspilning';

  @override
  String get castingToGoogleCast => 'Caster til Google Cast';

  @override
  String get castingViaAirPlay => 'Caster via AirPlay';

  @override
  String get castingViaDlna => 'Caster via DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekunder';
  }

  @override
  String get longPressToUnlock => 'Langt tryk for at låse op';

  @override
  String get off => 'Fra';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Auto';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'Bitrate Tilsidesættelse';

  @override
  String get audioDelay => 'Lydforsinkelse';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Undertekstforsinkelse';

  @override
  String get reset => 'Nulstil';

  @override
  String get playbackInformation => 'Afspilningsoplysninger';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Afspilning';

  @override
  String get playMethod => 'Spillemetode';

  @override
  String get directPlay => 'Direkte spil';

  @override
  String get transcoding => 'Omkodning';

  @override
  String get transcodeReasons => 'Omkodningsårsager';

  @override
  String get player => 'Afspiller';

  @override
  String get container => 'Beholder';

  @override
  String get bitrate => 'Bitrate';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Opløsning';

  @override
  String get hdr => 'HDR';

  @override
  String get hdrOutput => 'HDR output';

  @override
  String hdrOutputActive(String format) {
    return 'Active: $format';
  }

  @override
  String get hdrOutputActiveTonemapped =>
      'Active, tone-mapped to SDR for this display';

  @override
  String get hdrOutputDisplayNotHdr =>
      'Inactive: the display is not in HDR mode';

  @override
  String get hdrOutputContentSdr => 'Inactive: this is SDR';

  @override
  String get hdrOutputDisabled => 'Inactive: turned off in Settings';

  @override
  String get hdrOutputFailed =>
      'Inactive: it could not start, so the standard picture is used';

  @override
  String get nativeHdrOutput => 'Native HDR output';

  @override
  String get nativeHdrOutputDescription =>
      'Sends HDR video to the display untouched instead of converting it to SDR. Used only when the display is already in HDR mode and the title is HDR.';

  @override
  String get codec => 'Codec';

  @override
  String get videoBitrate => 'Video bitrate';

  @override
  String get track => 'Spor';

  @override
  String get channels => 'Kanaler';

  @override
  String get audioBitrate => 'Lyd bitrate';

  @override
  String get sampleRate => 'Samplingsfrekvens';

  @override
  String get format => 'Format';

  @override
  String get type => 'Type';

  @override
  String get external => 'Ekstern';

  @override
  String get embedded => 'Indlejret';

  @override
  String get soundtrackUnnamed => 'Soundtrack';

  @override
  String get subtitlesUnnamed => 'Subtitles';

  @override
  String get subtitlesLanguageUnknown => 'Unknown language';

  @override
  String get subtitleLanguages => 'Subtitle languages';

  @override
  String get subtitleLanguagesDescription =>
      'Subtitle menus list only these languages. Subtitles in an unknown language are always listed.';

  @override
  String get subtitleLanguagesShowAll => 'Show all languages';

  @override
  String get subtitleLanguagesShowAllSubtitle =>
      'List every subtitle a video has';

  @override
  String get subtitleLanguagesAll => 'All languages';

  @override
  String subtitleLanguagesSummaryMore(String names, int count) {
    return '$names and $count more';
  }

  @override
  String get subtitleLanguagesAlwaysShown =>
      'Your default or fallback subtitle language';

  @override
  String subtitlesLanguageUnknownNamed(String title) {
    return '$title, unknown language';
  }

  @override
  String get trackCommentary => 'commentary';

  @override
  String get trackDescribesThePicture => 'describes the picture';

  @override
  String get trackWithSoundsDescribed => 'with sounds described';

  @override
  String get trackForOtherLanguages => 'for other languages';

  @override
  String trackChoiceNumbered(String label, int number) {
    return '$label ($number)';
  }

  @override
  String castSessionError(String protocol) {
    return '$protocol sessionsfejl';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Kunne ikke indlæse bogdetaljer: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB-gengivelse i appen er endnu ikke tilgængelig på denne platform.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Dette format (.$extension) kan endnu ikke gengives i appen.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Integreret dokumentgengivelse er ikke tilgængelig på denne platform.';

  @override
  String get couldNotOpenExternalViewer => 'Kunne ikke åbne ekstern fremviser.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Kunne ikke åbne in-app-læser: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Bogmærket er allerede gemt på $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Tilføjet bogmærke: $label';
  }

  @override
  String get noBookmarksYet =>
      'Ingen bogmærker endnu.\nTryk på bogmærkeikonet, mens du læser for at gemme din position.';

  @override
  String get noTableOfContentsAvailable =>
      'Ingen indholdsfortegnelse tilgængelig';

  @override
  String pageLabel(int number) {
    return 'Side $number';
  }

  @override
  String get position => 'Position';

  @override
  String get bookReader => 'Boglæser';

  @override
  String formatExtension(String extension) {
    return 'Format: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% læst';
  }

  @override
  String get updating => 'Opdaterer...';

  @override
  String get markUnread => 'Marker som ulæst';

  @override
  String get markAsRead => 'Markér som læst';

  @override
  String get reloadReader => 'Genindlæs Reader';

  @override
  String get noPagesFound => 'Ingen sider fundet.';

  @override
  String get failedToDecodePageImage => 'Sidebilledet kunne ikke afkodes.';

  @override
  String resetZoom(String zoom) {
    return 'Nulstil zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'Enkelt side';

  @override
  String get twoPageSpread => 'Opslag på to sider';

  @override
  String get addBookmark => 'Tilføj bogmærke';

  @override
  String get bookmarksEllipsis => 'Bogmærker...';

  @override
  String get markedAsRead => 'Markeret som læst';

  @override
  String get markedAsUnread => 'Markeret som ulæst';

  @override
  String failedToUpdateReadState(String error) {
    return 'Kunne ikke opdatere læsetilstand: $error';
  }

  @override
  String get themeSystem => 'Tema: System';

  @override
  String get themeLight => 'Tema: Lys';

  @override
  String get themeDark => 'Tema: Mørk';

  @override
  String get themeSepia => 'Tema: Sepia';

  @override
  String get invertColorsFixedLayout => 'Inverter farver (fast layout)';

  @override
  String get invertColorsPdf => 'Inverter farver (PDF)';

  @override
  String get preparingInAppReader => 'Forbereder in-app-læser...';

  @override
  String get pdfDataNotAvailable => 'PDF-data er ikke tilgængelige.';

  @override
  String get readerFallbackModeActive => 'Læser fallback-tilstand aktiv';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Denne platform kan ikke være vært for den indlejrede dokumentmotor for $extension-filer.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Brug Reload Reader efter skift til et understøttet platformsmål (Android, iOS, macOS).';

  @override
  String get openExternally => 'Åbn eksternt';

  @override
  String get noEpubChaptersFound => 'Ingen EPUB-kapitler fundet.';

  @override
  String get readerNotReady => 'Læseren er ikke klar.';

  @override
  String get seriesRecordings => 'Serie optagelser';

  @override
  String get now => 'Nu';

  @override
  String get sports => 'Sport';

  @override
  String get news => 'Nyheder';

  @override
  String get kids => 'Børn';

  @override
  String get premiere => 'Premiere';

  @override
  String get guideTimeline => 'Guide Tidslinje';

  @override
  String failedToLoadGuide(String error) {
    return 'Kunne ikke indlæse guiden: $error';
  }

  @override
  String get guideCouldNotLoad =>
      'The guide couldn\'t be loaded. Try again in a moment.';

  @override
  String channelNotComingThrough(String channel) {
    return '$channel isn\'t coming through right now.';
  }

  @override
  String channelNoSignal(String number) {
    return 'Channel $number has no signal right now.';
  }

  @override
  String get channelNotComingThroughRetryHint =>
      'Press Select to try again, or Guide to pick another channel.';

  @override
  String get channelNotComingThroughGuideHint =>
      'Pick another channel, or press Menu to go back and try again.';

  @override
  String channelTuning(String channel) {
    return 'Tuning $channel…';
  }

  @override
  String get channelTuningHint => 'This takes a moment on a big picture.';

  @override
  String get calmTuning => 'Your calm is on its way.';

  @override
  String get calmTuningHint => 'It will not be hurried.';

  @override
  String get failureSignalLostHeadline => 'Signal lost.';

  @override
  String get failureSignalLostDetail => 'Check the antenna.';

  @override
  String get failureStalledHeadline => 'The picture stopped.';

  @override
  String get failureStalledDetail => 'Trying to get it back.';

  @override
  String get failureServerLostHeadline =>
      'Lost the connection to the TV server.';

  @override
  String get failureServerLostDetail => 'Reconnecting…';

  @override
  String get failureServerLostWaitingDetail =>
      'The TV server isn\'t answering yet. Still trying.';

  @override
  String get failureTryAgainButton => 'Try again';

  @override
  String get failureInternetChannelDownHeadline =>
      'This internet channel isn\'t answering.';

  @override
  String get failureChannelDownHeadline =>
      'This channel isn\'t coming through.';

  @override
  String get failureChannelDownDetail =>
      'Everything else is working. Trying again.';

  @override
  String get failureDataLimitHeadline => 'Data limit reached.';

  @override
  String failureDataLimitDetail(String date) {
    return 'Back on $date.';
  }

  @override
  String get failureDataLimitNoDate => 'Back next month.';

  @override
  String get failureBackHint => 'Press Back to go back.';

  @override
  String get failureSourceSlowHeadline =>
      'This internet channel is slow right now.';

  @override
  String get failureSourceSlowDetail =>
      'It isn\'t sending fast enough. Pausing for a minute can help.';

  @override
  String get playbackCouldNotPlay => 'This couldn\'t be played right now.';

  @override
  String get airPlayAwayFromHome =>
      'Away from home, the Apple TV needs this phone on the same Wi-Fi to show the picture. The sound still plays there. Join the Wi-Fi, or use Screen Mirroring in Control Center.';

  @override
  String get airPlayThroughPhone =>
      'Playing on the Apple TV through this phone. The picture is sized to what your connection to home can carry.';

  @override
  String get airPlayThroughPhoneSmall =>
      'Playing on the Apple TV through this phone. Your connection to home is slow, so the picture will be small and may pause.';

  @override
  String get airPlayReceiverCannotReachPhone =>
      'The Apple TV could not reach this phone over this Wi-Fi. Some networks keep devices apart. Playing here instead. To show the picture, use Screen Mirroring in Control Center.';

  @override
  String get airPlayDidNotStart =>
      'The Apple TV did not start playing. Playing here instead.';

  @override
  String get airPlayNotFromThisPhone =>
      'A download plays on this phone only. To show it on the Apple TV, use Screen Mirroring in Control Center.';

  @override
  String get appleTvCannotPlay =>
      'This Apple TV cannot play video right now. Restart it: hold Back and TV together until the light blinks. Then turn the TV and the receiver off and on.';

  @override
  String get failureGuideButton => 'Guide';

  @override
  String get failurePictureLostHeadline =>
      'This channel\'s picture has dropped out.';

  @override
  String get failurePictureLostRecordingHeadline =>
      'The picture has dropped out.';

  @override
  String get failurePictureLostDetail =>
      'Try again, or change to another channel.';

  @override
  String get failurePictureLostChannelsButton => 'Change channel';

  @override
  String get channelCouldNotOpen =>
      'This channel couldn\'t be opened right now.';

  @override
  String get channelCouldNotOpenHint =>
      'Press Select to try again, or Menu to go back.';

  @override
  String get noChannelsFound => 'Ingen kanaler fundet';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'LEVENDE';

  @override
  String guideNextProgram(String time, String title) {
    return 'Næste: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes min tilbage';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours t tilbage';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours t $minutes min tilbage';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Fjernet fra yndlingskanaler';

  @override
  String get addedToFavoriteChannels => 'Tilføjet til foretrukne kanaler';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Det lykkedes ikke at opdatere favoritkanalen';

  @override
  String get unfavoriteChannel => 'Uforetrukken kanal';

  @override
  String get favoriteChannel => 'Yndlingskanal';

  @override
  String get record => 'Optag';

  @override
  String get cancelRecordingAction => 'Annuller optagelse';

  @override
  String get programSetToRecord => 'Program indstillet til optagelse';

  @override
  String get recordingCancelled => 'Optagelse annulleret';

  @override
  String get unableToCreateRecording => 'Kan ikke oprette optagelse';

  @override
  String get recordSeries => 'Record every episode';

  @override
  String get seriesSetToRecord => 'Series set to record';

  @override
  String get seriesRecordingCancelled => 'Series recording canceled';

  @override
  String get unableToCreateSeriesRecording =>
      'Unable to create series recording';

  @override
  String get watch => 'Se';

  @override
  String get close => 'Luk';

  @override
  String failedToPlayChannel(String name) {
    return 'Kunne ikke spille $name';
  }

  @override
  String get failedToLoadRecordings => 'Optagelserne kunne ikke indlæses';

  @override
  String get scheduledInNext24Hours => 'Planlagt i de næste 24 timer';

  @override
  String get recentRecordings => 'Seneste optagelser';

  @override
  String get tvSeries => 'TV-serie';

  @override
  String get failedToLoadSchedule => 'Kunne ikke indlæse tidsplanen';

  @override
  String get noScheduledRecordings => 'Ingen planlagte optagelser';

  @override
  String get cancelRecording => 'Vil du annullere optagelsen?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Vil du annullere planlagt optagelse af \"$name\"?';
  }

  @override
  String get no => 'Nej';

  @override
  String get yesCancel => 'Ja, annuller';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Optagelsen kunne ikke annulleres';

  @override
  String get recordingsCouldNotLoad =>
      'Recordings couldn\'t be loaded. Try again in a moment.';

  @override
  String get scheduleCouldNotLoad =>
      'The schedule couldn\'t be loaded. Try again in a moment.';

  @override
  String get recordingCouldNotCancel =>
      'That recording couldn\'t be canceled. Try again in a moment.';

  @override
  String get recordingCouldNotSet =>
      'That recording couldn\'t be set up. Try again in a moment.';

  @override
  String get seriesRecordingCouldNotSet =>
      'The series couldn\'t be set to record. Try again in a moment.';

  @override
  String get seriesRecordingCouldNotCancel =>
      'The series recording couldn\'t be canceled. Try again in a moment.';

  @override
  String get favoriteChannelsCouldNotChange =>
      'Favorite channels couldn\'t be changed. Try again in a moment.';

  @override
  String get failedToLoadSeriesRecordings =>
      'Serieoptagelser kunne ikke indlæses';

  @override
  String get noSeriesRecordings => 'Ingen serieoptagelser';

  @override
  String get cancelSeriesRecording => 'Annuller serieoptagelse';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Vil du annullere serieoptagelse?';

  @override
  String stopRecordingName(String name) {
    return 'Vil du stoppe med at optage \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Serieoptagelsen kunne ikke annulleres';

  @override
  String get searchThisLibrary => 'Søg i dette bibliotek...';

  @override
  String get searchEllipsis => 'Søge...';

  @override
  String noResultsForQuery(String query) {
    return 'Ingen resultater for \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Søgning mislykkedes: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Kontotype for Opdage';

  @override
  String get jellyfinAccount => 'Serverkonto';

  @override
  String get localAccount => 'Lokal';

  @override
  String get savedMedia => 'Gemte medier';

  @override
  String get tvShows => 'TV-shows';

  @override
  String get music => 'Musik';

  @override
  String get musicAlbums => 'Musikalbum';

  @override
  String get noMediaInFilter => 'Ingen medier i dette filter';

  @override
  String get noDownloadedMediaYet => 'Ingen downloadede medier endnu';

  @override
  String get browseLibrary => 'Gennemse biblioteket';

  @override
  String get deleteDownload => 'Slet download';

  @override
  String removeItemAndFiles(String name) {
    return 'Vil du fjerne \"$name\" og dets filer?';
  }

  @override
  String tracksCount(int count) {
    return '$count spor';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Afspil album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Kunne ikke indlæse album: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Der blev ikke fundet nogen downloadede numre for $name.';
  }

  @override
  String get season => 'Sæson';

  @override
  String get errorLoadingEpisodes => 'Fejl ved indlæsning af episoder';

  @override
  String get noDownloadedEpisodes => 'Ingen downloadede afsnit';

  @override
  String get deleteEpisode => 'Slet afsnit';

  @override
  String removeName(String name) {
    return 'Vil du fjerne \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'S$season E$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'Afsnit $number';
  }

  @override
  String get seriesNotFound => 'Serie ikke fundet';

  @override
  String get errorLoadingSeries => 'Fejl ved indlæsning af serien';

  @override
  String get downloadedEpisodes => 'Downloadede episoder';

  @override
  String seasonNumber(int number) {
    return 'Sæson $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Tilbud';

  @override
  String get deleteSeason => 'Slet sæson';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Vil du slette alle downloadede afsnit i $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episoder',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Lagerstyring';

  @override
  String get storageBreakdown => 'Opbevaringssammenbrud';

  @override
  String get downloadedItems => 'Downloadede varer';

  @override
  String get deleteAllDownloads => 'Slet alle downloads';

  @override
  String get deleteAllDownloadsWarning =>
      'Dette vil fjerne alle downloadede mediefiler og kan ikke fortrydes.';

  @override
  String get deleteAll => 'Slet alle';

  @override
  String get deleteSelected => 'Slet valgte';

  @override
  String deleteSelectedCount(int count) {
    return 'Vil du slette $count downloadede elementer?';
  }

  @override
  String get musicAndAudiobooks => 'Musik og lydbøger';

  @override
  String get images => 'Billeder';

  @override
  String get database => 'Database';

  @override
  String ofStorageLimit(String limit) {
    return 'af $limit grænse';
  }

  @override
  String get settings => 'Indstillinger';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Autentificering';

  @override
  String get autoLoginServerManagement => 'Automatisk login, serverstyring';

  @override
  String get pinCode => 'PIN-kode';

  @override
  String get setUpPinCodeProtection => 'Konfigurer PIN-kodebeskyttelse';

  @override
  String get parentalControls => 'Forældrekontrol';

  @override
  String get contentRatingRestrictions =>
      'Indholdsklassificeringsbegrænsninger';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, opløsning, adfærd';

  @override
  String get languageSizeAppearance => 'Sprog, størrelse, udseende';

  @override
  String get qualityStorage => 'Kvalitet, opbevaring';

  @override
  String get serverSyncAndPluginStatus =>
      'Serversynkronisering og plugin-status';

  @override
  String get mediaRequestIntegration => 'Medieanmodningsintegration';

  @override
  String get switchServer => 'Skift server';

  @override
  String get signOut => 'Log ud';

  @override
  String get versionLicenses => 'Version, licenser';

  @override
  String get account => 'Konto';

  @override
  String get signInAndSecurity => 'Log-in og sikkerhed';

  @override
  String get administration => 'Administration';

  @override
  String get serverSettingsUsersLibraries =>
      'Serverindstillinger, brugere, biblioteker';

  @override
  String get customization => 'Tilpasning';

  @override
  String get themeAndLayout => 'Tema og layout';

  @override
  String get videoAndSubtitles => 'Video og undertekster';

  @override
  String get integrations => 'Integrationer';

  @override
  String get pluginAndRequests => 'Plugin og anmodninger';

  @override
  String get customizeAccountPlaybackInterface =>
      'Tilpas konto, afspilning og grænsefladeadfærd';

  @override
  String optionsCount(int count) {
    return '$count muligheder';
  }

  @override
  String get themeAndAppearance => 'Tema & Udseende';

  @override
  String get focusBorderColor => 'Fokus kantfarve';

  @override
  String get focusOutline => 'Focus Outline';

  @override
  String get focusOutlineDescription =>
      'Apple TV shows what is selected by lifting it. Turn the outline on if you would rather also see a border around it.';

  @override
  String get focusOutlineAuto => 'Automatic';

  @override
  String get focusOutlineAlways => 'Always Show';

  @override
  String get focusOutlineNever => 'Never Show';

  @override
  String get watchedIndicators => 'Overvågede indikatorer';

  @override
  String get always => 'Altid';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Skjul uovervåget';

  @override
  String get episodesOnly => 'Kun episoder';

  @override
  String get never => 'Aldrig';

  @override
  String get focusExpansionAnimation => 'Animation for fokusudvidelse';

  @override
  String get desktopUiScale => 'Desktop UI-skala';

  @override
  String get scaleFocusedCards =>
      'Skala fokuserede eller svævende kort og fliser';

  @override
  String get backgroundBackdrops => 'Baggrundsbaggrunde';

  @override
  String get showBackdropImages => 'Vis baggrundsbilleder bag indhold';

  @override
  String get seriesThumbnails => 'Serie miniaturebilleder';

  @override
  String get seriesThumbnailsDescription =>
      'Kun episoder: brug serieillustrationer, der matcher hver række billedtype';

  @override
  String get homeRowInfoOverlay => 'Hjem Række Info Overlay';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Vis titel og metadata, når du gennemser hjemmerækker';

  @override
  String get clockDisplay => 'Ur Display';

  @override
  String get inMenus => 'I menuer';

  @override
  String get inVideo => 'I video';

  @override
  String get seasonalEffects => 'Sæsoneffekter';

  @override
  String get seasonalEffectsDescription =>
      'Visuelle effekter og sæsonbestemte dekorationer';

  @override
  String get snow => 'Sne';

  @override
  String get fireworks => 'Fyrværkeri';

  @override
  String get confetti => 'Konfetti';

  @override
  String get fallingLeaves => 'Faldende Blade';

  @override
  String get themeMusic => 'Tema musik';

  @override
  String get playThemeMusicOnDetailPages => 'Afspil temamusik på detaljesider';

  @override
  String get themeMusicVolume => 'Tema musikvolumen';

  @override
  String get themeMusicSettingsSubtitle =>
      'Detaljesider, rækker på startskærmen og lydstyrke';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Temamusik på Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Spil, når du browser på startskærmen';

  @override
  String get loopThemeMusic => 'Gentag temamusik';

  @override
  String get loopThemeMusicSubtitle =>
      'Gentag nummeret i stedet for at afspille det én gang';

  @override
  String get detailsBackgroundBlur => 'Detaljer Baggrundssløring';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Browser baggrundssløring';

  @override
  String get maxStreamingBitrate => 'Max streaming bitrate';

  @override
  String get maxResolution => 'Max opløsning';

  @override
  String get playerZoomMode => 'Afspillerzoomtilstand';

  @override
  String get settingsScrollWheelAction => 'Scrollhjul';

  @override
  String get settingsScrollWheelActionDescription =>
      'Vælg hvad der sker når der scrolles på musens hjul.';

  @override
  String get scrollWheelActionOff => 'Fra';

  @override
  String get scrollWheelActionSeek => 'Søg (frem/tilbage)';

  @override
  String get scrollWheelActionVolume => 'Lydstyrke';

  @override
  String get playerTooltipVolume => 'Lydstyrke';

  @override
  String get fit => 'Passe';

  @override
  String get autoCrop => 'Automatisk beskæring';

  @override
  String get stretch => 'Strække';

  @override
  String get refreshRateSwitching => 'Skift af opdateringshastighed';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Skala på TV';

  @override
  String get scaleOnDevice => 'Skala på enhed';

  @override
  String get trickPlay => 'Trickspil';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Vis forhåndsvisningsminiaturer, når du søger';

  @override
  String get trickplayDisplayStyleSingle => 'Single Thumbnail';

  @override
  String get trickplayDisplayStyleStrip => 'Filmstrip';

  @override
  String get trickplayModeFull => 'Full Screen';

  @override
  String get trickplaySettingsPreviewHint =>
      'Drag the slider to preview scrubbing';

  @override
  String get trickplayPreviewScale => 'Preview Size';

  @override
  String get trickplayVerticalOffset => 'Distance From Seekbar';

  @override
  String get trickplayFollowScrubPosition => 'Follow Scrub Position';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Preview slides along the seekbar as you scrub, instead of staying centered';

  @override
  String get showDescriptionOnPause => 'Vis beskrivelse på pause';

  @override
  String get dimVideoShowOverview =>
      'Dæmp video, og vis oversigtstekst, mens den er sat på pause';

  @override
  String get osdLockButton => 'OSD-låseknap';

  @override
  String get osdLockButtonDescription =>
      'Vis en låseknap, der blokerer berøringsinput, indtil der trykkes længe';

  @override
  String get playerLockControls => 'Lock the controls';

  @override
  String get playerSwipeGestures => 'Volume and Brightness Swipes';

  @override
  String get playerSwipeGesturesDescription =>
      'Slide up or down on the player to change brightness on the left and volume on the right';

  @override
  String get osdButtons => 'Player Buttons';

  @override
  String get osdButtonsDescription => 'Choose which buttons the player shows';

  @override
  String get osdButtonsSectionDescription =>
      'Playback controls are always shown. Everything below is up to you, and each kind of device keeps its own list.';

  @override
  String get detailButtons => 'Action Buttons';

  @override
  String get detailButtonsDescription =>
      'Choose which buttons the details screen shows';

  @override
  String get detailButtonsSectionDescription =>
      'Play is always first and the locked buttons are always shown. Everything else is up to you, and each kind of device keeps its own list.';

  @override
  String get moveUp => 'Move Up';

  @override
  String get moveDown => 'Move Down';

  @override
  String get buttonOrderHint =>
      'Use the arrows to change the order. On a remote, left and right move the highlighted button. Switching one off drops it below the rest.';

  @override
  String get orientationLock => 'Orientation Lock';

  @override
  String get fullscreen => 'Fullscreen';

  @override
  String get audioBehavior => 'Lydadfærd';

  @override
  String get directStream => 'Direkte stream';

  @override
  String get downmixToStereo => 'Downmix til stereo';

  @override
  String get defaultAudioLanguage => 'Standard lydsprog';

  @override
  String get fallbackAudioLanguage => 'Reservesprog for lyd';

  @override
  String get preferDefaultAudioTrack => 'Foretræk standardlydspor';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Foretræk det originale lydspor frem for lokaliseret eftersynkronisering.';

  @override
  String get preferAudioDescription => 'Foretræk synstolkningsspor';

  @override
  String get preferAudioDescriptionDescription =>
      'Foretræk synstolkningsspor frem for normale spor.';

  @override
  String get transcodingAudio => 'Transkodning (lyd)';

  @override
  String get directStreamRemux => 'Direct Stream (remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Transkodning (bitrate eller opløsning)';

  @override
  String get transcodingVideoAndAudio => 'Transkodning (video og lyd)';

  @override
  String get transcodingVideo => 'Transkodning (video)';

  @override
  String get autoServerDefault => 'Auto (serverstandard)';

  @override
  String get english => 'engelsk';

  @override
  String get spanish => 'spansk';

  @override
  String get french => 'fransk';

  @override
  String get german => 'tysk';

  @override
  String get italian => 'italiensk';

  @override
  String get portuguese => 'portugisisk';

  @override
  String get japanese => 'japansk';

  @override
  String get korean => 'koreansk';

  @override
  String get chinese => 'kinesisk';

  @override
  String get russian => 'russisk';

  @override
  String get arabic => 'arabisk';

  @override
  String get hindi => 'hindi';

  @override
  String get dutch => 'hollandsk';

  @override
  String get swedish => 'svensk';

  @override
  String get norwegian => 'norsk';

  @override
  String get danish => 'dansk';

  @override
  String get finnish => 'finsk';

  @override
  String get polish => 'Polere';

  @override
  String get ac3Passthrough => 'AC3-passthrough';

  @override
  String get dtsPassthrough => 'DTS-passthrough';

  @override
  String get trueHdSupport => 'TrueHD-understøttelse';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS-lyd kun til AVR; kræver modtagerunderstøttelse og DTS-kildespor';

  @override
  String get settingsAudioFallbackCodec => 'Reservecodec for lyd';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Vælg det format, flerkanalslyd skal transkodes til, når kildestrømmen hverken kan afspilles direkte eller sendes igennem.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Registrér automatisk\n(anbefales)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(standard)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(kun stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(effektiv)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(tabsfri)';

  @override
  String get settingsMaxAudioChannels => 'Maks. antal lydkanaler';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Angiv det maksimale antal kanaler i dit lydanlæg. Alt med flere kanaler bliver downmixet eller konverteret, så det passer.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Registrér automatisk\n(hardwarestandard)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Kvadrofonisk';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (avanceret)';

  @override
  String get settingsAudioCodecPassthrough => 'Codec-passthrough';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Aktiver kun formater, som din AVR eller HDMI-vask understøtter.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3-passthrough';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core-passthrough';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA-passthrough';

  @override
  String get settingsAudioPassthroughMode => 'Passthrough';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'How compressed surround sound reaches your TV or receiver.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Disabled (always decode on this device)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Auto (match detected device support)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Manual (choose formats below)';

  @override
  String get settingsDownmixToStereoDescription =>
      'Mix all decoded audio down to two channels.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Bitstream E-AC-3, including Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Bitstream DTS-HD, including DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Bitstream TrueHD, including Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD-passthrough';

  @override
  String get settingsDetectedAudioCapabilities => 'Detekteret lydkapacitet';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Der er endnu ikke et øjebliksbillede af runtime-kapacitet tilgængelig.';

  @override
  String get settingsAudioRouteLabel => 'Rute';

  @override
  String get settingsAudioDecodeLabel => 'Afkode';

  @override
  String get settingsAudioPassthroughLabel => 'Gennemløb';

  @override
  String get settingsAudioHdRoute => 'HD audio rute';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Højttaler';

  @override
  String get settingsAudioRouteHeadphones => 'Hovedtelefoner';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count-kanals PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Diagnostik';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Video niveau';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Videorækkevidde';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Undertekst-codec';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Tilladte lyd-codecs';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'HLS MPEG-TS-lydcodecs';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs => 'HLS fMP4-lydcodecs';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'audio-spdif-passthrough';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute => 'Aktiv lydrute';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'HD-lydunderstøttelse for ruten';

  @override
  String get nightMode => 'Nattilstand';

  @override
  String get compressDynamicRange => 'Komprimer det dynamiske område';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'Avanceret mpv';

  @override
  String get enableCustomMpvConf => 'Aktiver Custom mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Anvend en brugerspecificeret mpv.conf før afspilning starter';

  @override
  String get unsafeAdvancedMpvOptions => 'Usikre avancerede mpv-indstillinger';

  @override
  String get unsafeMpvOptionsDescription =>
      'Tillad et bredere sæt af mpv-indstillinger. Kan bryde afspilningsadfærd.';

  @override
  String get hardwareDecoding => 'Hardware afkodning';

  @override
  String get hardwareDecodingSubtitle =>
      'Kan forbedre ydeevnen, men kan forårsage afspilningsproblemer på nogle enheder.';

  @override
  String get nextUpAndQueuing => 'Næste op & i kø';

  @override
  String get nextUpDisplay => 'Visning af Næste op';

  @override
  String get extended => 'Udvidet';

  @override
  String get minimal => 'Minimal';

  @override
  String get nextUpTimeout => 'Næste op timeout';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Mediekø';

  @override
  String get autoQueueNextEpisodes => 'Sæt automatisk næste afsnit i kø';

  @override
  String get stillWatchingPrompt => 'Ser stadig prompt';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Efter $episodes episoder / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Genoptag og spring over';

  @override
  String get resumeRewind => 'Genopspol tilbage';

  @override
  String get unpauseRewind => 'Genoptag Spol tilbage';

  @override
  String get fiveSeconds => '5 sekunder';

  @override
  String get tenSeconds => '10 sekunder';

  @override
  String get fifteenSeconds => '15 sekunder';

  @override
  String get thirtySeconds => '30 sekunder';

  @override
  String get skipBackLength => 'Spring tilbage Længde';

  @override
  String get skipForwardLength => 'Spring fremad længde';

  @override
  String get customMpvConfPath => 'Brugerdefineret mpv.conf-sti';

  @override
  String get notSetMpvConf =>
      'Ikke indstillet. Moon TV vil prøve en standard mpv.conf i app/data-mapper.';

  @override
  String get selectMpvConf => 'Vælg mpv.conf';

  @override
  String get pathToMpvConf => '/sti/til/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Stilindstillinger (størrelse, farve, offset) gælder for tekstbaserede undertekster (SRT, VTT, TTML). ASS/SSA-undertekster bruger deres egen indlejrede stil, medmindre \"ASS/SSA Direct Play\" er slået fra. Bitmap-undertekster (PGS, DVB, VobSub) kan ikke ændres.';

  @override
  String get defaultSubtitleLanguage => 'Standardsprog for undertekster';

  @override
  String get defaultToNoSubtitles => 'Standard til Ingen undertekster';

  @override
  String get turnOffSubtitlesByDefault => 'Slå undertekster fra som standard';

  @override
  String get subtitleSize => 'Undertekst størrelse';

  @override
  String get textFillColor => 'Tekstfyldfarve';

  @override
  String get backgroundColor => 'Baggrundsfarve';

  @override
  String get textStrokeColor => 'Tekst stregfarve';

  @override
  String get subtitleCustomization => 'Tilpasning af undertekster';

  @override
  String get subtitleCustomizationDescription =>
      'Tilpas undertekstens udseende';

  @override
  String get subtitleMode => 'Underteksttilstand';

  @override
  String get subtitleModeFlagged => 'Markeret';

  @override
  String get subtitleModeAlways => 'Altid';

  @override
  String get subtitleModeForeign => 'Fremmedsprog';

  @override
  String get subtitleModeForced => 'Tvungen';

  @override
  String get subtitleModeFlaggedDescription =>
      'Afspiller spor, der i mediefilens metadata er markeret som \"default\" eller \"forced\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Indlæser og viser automatisk undertekster, hver gang en video starter.';

  @override
  String get subtitleModeForeignDescription =>
      'Slår automatisk undertekster til, hvis standardlydsporet er på et fremmedsprog.';

  @override
  String get subtitleModeForcedDescription =>
      'Indlæser kun undertekster, der udtrykkeligt er mærket med det tvungne metadataflag.';

  @override
  String get subtitleModeNoneDescription =>
      'Deaktiverer automatisk indlæsning af undertekster fuldstændigt.';

  @override
  String get fallbackSubtitleLanguage => 'Reservesprog for undertekster';

  @override
  String get subtitleStream => 'Undertekststrøm';

  @override
  String get subtitlePreviewText =>
      'Den hurtige brune ræv hopper over den dovne hund';

  @override
  String get verticalOffset => 'Lodret offset';

  @override
  String get pgsDirectPlay => 'PGS direkte spil';

  @override
  String get directPlayPgsSubtitles => 'Direkte afspilning af PGS-undertekster';

  @override
  String get assSsaDirectPlay => 'ASS/SSA Direct Play';

  @override
  String get directPlayAssSsaSubtitles => 'Afspil ASS/SSA undertekster direkte';

  @override
  String get white => 'Hvid';

  @override
  String get black => 'Sort';

  @override
  String get yellow => 'Gul';

  @override
  String get green => 'Grøn';

  @override
  String get cyan => 'Cyan';

  @override
  String get red => 'Rød';

  @override
  String get transparent => 'Gennemsigtig';

  @override
  String get semiTransparentBlack => 'Semi-transparent sort';

  @override
  String get global => 'Global';

  @override
  String get desktop => 'Computer';

  @override
  String get mobile => 'Mobil';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Indlæste $profile profilindstillinger.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Kunne ikke indlæse $profile profilindstillinger.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Synkroniserede lokale indstillinger til $profile profil.';
  }

  @override
  String get customizationProfile => 'Tilpasningsprofil';

  @override
  String get customizationProfileDescription =>
      'Vælg den profil, der skal indlæses, redigere og synkronisere. Global gælder overalt, medmindre en enhedsprofil tilsidesætter det. Den grønne prik markerer din aktuelle enhedsprofil.';

  @override
  String get loadProfile => 'Indlæs profil';

  @override
  String get syncing => 'Synkroniserer...';

  @override
  String get syncToProfile => 'Synkroniser til profil';

  @override
  String get resetProfile => 'Reset Profile';

  @override
  String resetProfileTitle(String profile) {
    return 'Reset $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'This deletes the $profile profile from the server and puts every synced setting on this device back to its default.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'This deletes every saved profile from the server and puts every synced setting on this device back to its default.';

  @override
  String profileReset(String profile) {
    return 'Reset $profile profile to defaults.';
  }

  @override
  String get resetRatingsTitle => 'Reset ratings?';

  @override
  String get resetRatingsDescription =>
      'This puts every ratings setting back to its default, including which sources show and the order they appear in.';

  @override
  String get ratingsReset => 'Reset ratings to defaults.';

  @override
  String failedToResetProfile(String profile) {
    return 'Failed to reset $profile profile.';
  }

  @override
  String get profileSyncHidden => 'Profilsynkronisering skjult';

  @override
  String get enablePluginSyncDescription =>
      'Aktiver Server Plugin Sync i Plugin-indstillinger for at vise profilkontrolelementer her.';

  @override
  String get quality => 'Kvalitet';

  @override
  String get defaultDownloadQuality => 'Standard downloadkvalitet';

  @override
  String get network => 'Netværk';

  @override
  String get wifiOnlyDownloads => 'Kun WiFi-downloads';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Vis downloads på serveren';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Lad serveradministratoren se dine transkodede downloads i kontrolpanelet';

  @override
  String get onlyDownloadOnWifi => 'Download kun, når du er tilsluttet WiFi';

  @override
  String get storage => 'Opbevaring';

  @override
  String get storageUsed => 'Opbevaring brugt';

  @override
  String get manage => 'Styre';

  @override
  String get calculating => 'Beregner...';

  @override
  String get downloadLocation => 'Download placering';

  @override
  String get defaultLabel => 'Misligholdelse';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Gem i mappen Downloads';

  @override
  String get downloadsVisibleToOtherApps =>
      'Downloads/MoonTV, synlig for andre apps';

  @override
  String get dangerZone => 'Farezone';

  @override
  String get clearAllDownloads => 'Ryd alle downloads';

  @override
  String get original => 'Original';

  @override
  String get changeDownloadLocation => 'Skift downloadplacering';

  @override
  String get changeDownloadLocationDescription =>
      'Nye downloads vil blive gemt i den valgte mappe. Eksisterende downloads forbliver på deres nuværende placering og kan administreres fra lagerindstillinger.';

  @override
  String get confirm => 'Bekræfte';

  @override
  String get cannotWriteToFolder =>
      'Kan ikke skrive til den valgte mappe. Vælg en anden placering, eller giv lagertilladelser.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Vil du gemme i mappen Downloads?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Downloadede medier vil blive gemt i Downloads/MoonTV på din enhed. Disse filer vil være synlige for andre apps, såsom dit galleri eller din musikafspiller.\n\nEksisterende downloads forbliver på deres nuværende placering.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Aktiver';

  @override
  String get clearAllDownloadsWarning =>
      'Dette vil slette alle downloadede medier og kan ikke fortrydes.';

  @override
  String get clearAll => 'Ryd alle';

  @override
  String get navigationStyle => 'Navigationsstil';

  @override
  String get topBar => 'Top bar';

  @override
  String get leftSidebar => 'Venstre sidebjælke';

  @override
  String get showShuffleButton => 'Vis Shuffle-knap';

  @override
  String get showGenresButton => 'Vis genrer knap';

  @override
  String get showFavoritesButton => 'Knappen Vis favoritter';

  @override
  String get showLibrariesInToolbar => 'Vis biblioteker i værktøjslinjen';

  @override
  String get navbarAlwaysExpanded => 'Udvid altid navigationslinjens etiketter';

  @override
  String get showSeerrButton => 'Vis Opdage-knap';

  @override
  String get navbarOpacity => 'Navbar Opacitet';

  @override
  String get navbarColor => 'Navbar farve';

  @override
  String get gray => 'Grå';

  @override
  String get darkBlue => 'Mørkeblå';

  @override
  String get purple => 'Lilla';

  @override
  String get teal => 'Blågrøn';

  @override
  String get navy => 'Flåde';

  @override
  String get charcoal => 'Trækul';

  @override
  String get brown => 'Brun';

  @override
  String get darkRed => 'Mørkerød';

  @override
  String get darkGreen => 'Mørkegrøn';

  @override
  String get slate => 'Skifer';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Biblioteksvisning';

  @override
  String get posterSize => 'Plakat størrelse';

  @override
  String get extraLarge => 'Ekstra stor';

  @override
  String get imageType => 'Billedtype';

  @override
  String get posterLabel => 'Plakat';

  @override
  String get thumbnailLabel => 'Miniaturebillede';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get overridePerLibrarySettings =>
      'Tilsidesæt indstillingerne pr. bibliotek';

  @override
  String get applyImageTypeToAllLibraries =>
      'Anvend billedtype på alle biblioteker';

  @override
  String get multiServerLibraries => 'Multi-Server biblioteker';

  @override
  String get showLibrariesFromAllServers =>
      'Vis biblioteker fra alle tilsluttede servere';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Aktiver mappevisning';

  @override
  String get showFolderBrowsingOption => 'Vis mulighed for browsing af mapper';

  @override
  String get genreRows => 'Genre Rows';

  @override
  String get genreRowsDescription =>
      'Show a row for each genre instead of one long grid.';

  @override
  String get genreRowsMoviesAndShows => 'Movies and Shows';

  @override
  String get genreRowsMoviesAndShowsDetail =>
      'Recordings keep the arrangement they have.';

  @override
  String get genreRowsOffDetail =>
      'Everything stays in one grid, in alphabetical order.';

  @override
  String get groupItemsIntoCollections => 'Gruppér elementer i samlinger';

  @override
  String get hideCollectionAssociatedItems =>
      'Skjul biblioteksemner, der hører til en samling, når du gennemser biblioteker';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Bemærkning om biblioteksgruppering';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'For at bruge denne indstilling skal du sikre dig, at biblioteksindstillingerne \"Gruppér film i samlinger\" og/eller \"Gruppér serier i samlinger\" er slået til under dit biblioteks visningsindstillinger på serveren.';

  @override
  String get libraryVisibility => 'Bibliotekets synlighed';

  @override
  String get libraryVisibilityDescription =>
      'Skift startsidesynlighed pr. bibliotek. Genstart Moon TV for at ændringerne træder i kraft.';

  @override
  String get showInNavigation => 'Vis i navigation';

  @override
  String get showInLatestMedia => 'Vis i seneste medier';

  @override
  String get sourceLibraries => 'Kildebiblioteker';

  @override
  String get unknown => 'Ukendt';

  @override
  String get sourceCollections => 'Kildesamlinger';

  @override
  String get excludedGenres => 'Udelukkede genrer';

  @override
  String get selectAll => 'Vælg alle';

  @override
  String itemsSelected(int count) {
    return '$count valgt';
  }

  @override
  String get mediaBar => 'Mediebar';

  @override
  String get mediaSources => 'Mediekilder';

  @override
  String get behavior => 'Opførsel';

  @override
  String get seconds => 'sekunder';

  @override
  String get localPreviews => 'Lokale forhåndsvisninger';

  @override
  String get localPreviewsDescription =>
      'Konfigurer trailer-, medie- og lydeksempler.';

  @override
  String get mediaBarMode => 'Mediebar stil';

  @override
  String get mediaBarModeDescription =>
      'Vælg mellem forskellige medielinjestilarter, eller slå medielinjen fra';

  @override
  String get mediaBarModeMoonfin => 'Klassisk';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Fra';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Aktiver Media Bar';

  @override
  String get showFeaturedContentSlideshow =>
      'Vis slideshow med fremhævet indhold hjemme';

  @override
  String get contentType => 'Indholdstype';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Film og tv-serier';

  @override
  String get moviesOnly => 'Kun film';

  @override
  String get tvShowsOnly => 'Kun tv-udsendelser';

  @override
  String get itemCount => 'Vareantal';

  @override
  String get noneSelected => 'Ingen valgt';

  @override
  String get noneExcluded => 'Ingen udelukket';

  @override
  String get autoAdvance => 'Automatisk fremrykning';

  @override
  String get autoAdvanceSlides => 'Gå automatisk videre til næste dias';

  @override
  String get autoAdvanceInterval => 'Auto fremrykningsinterval';

  @override
  String get trailerPreview => 'Forhåndsvisning af trailer';

  @override
  String get autoPlayTrailers =>
      'Afspil trailere automatisk i mediebjælken efter 3 sekunder';

  @override
  String get trailerAudio => 'Trailerlyd';

  @override
  String get enableTrailerAudio => 'Aktivér lyd for trailere i mediebaren';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'Forhåndsvisning af episode';

  @override
  String get mediaPreview => 'Medie-forhåndsvisning';

  @override
  String get episodePreviewDescription =>
      'Spil en 30-sekunders indlejret forhåndsvisning på fokuserede, svævende eller langtrykte kort';

  @override
  String get mediaPreviewDescription =>
      'Spil en 30-sekunders indlejret forhåndsvisning på fokuserede, svævende eller langtrykte kort';

  @override
  String get previewAudio => 'Forhåndsvisning af lyd';

  @override
  String get enablePreviewAudio =>
      'Aktiver lyd for forhåndsvisning af trailer og episode';

  @override
  String get latestMedia => 'Seneste medier';

  @override
  String get recentlyReleased => 'For nylig udgivet';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Mine medier';

  @override
  String get myMediaSmall => 'Mine medier (lille)';

  @override
  String get continueWatching => 'Fortsæt med at se';

  @override
  String get resumeAudio => 'Genoptag lyd';

  @override
  String get resumeBooks => 'CV-bøger';

  @override
  String get activeRecordings => 'Aktive optagelser';

  @override
  String get nextUp => 'Næste op';

  @override
  String get playlists => 'Afspilningslister';

  @override
  String get liveTV => 'Live tv';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Hjem sektioner';

  @override
  String get resetToDefaults => 'Nulstil til standardindstillinger';

  @override
  String get homeRowPosterSize => 'Hjemmerække plakatstørrelse';

  @override
  String get perRowImageTypeSelection => 'Valg af billedtype pr. række';

  @override
  String get configureImageTypeForEachRow =>
      'Konfigurer billedtype for hver aktiveret startrække';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Flet Fortsæt med at se og Næste';

  @override
  String get combineBothRows =>
      'Kombiner begge rækker til en enkelt hjemmesektion';

  @override
  String get nextUpMaxDays => 'Max days in Up next';

  @override
  String get nextUpMaxDaysDescription =>
      'How long a show stays in Up next after you last watched it';

  @override
  String daysValue(int days) {
    return '$days days';
  }

  @override
  String get fullScreenRows => 'Udvidede rækker på startskærmen';

  @override
  String get fullScreenRowsDescription =>
      'Begræns startskærmen til én række pr. skærm';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Billedtype pr. række';

  @override
  String get perRowSettings => 'Indstillinger pr. række';

  @override
  String get autoLogin => 'Automatisk login';

  @override
  String get lastUser => 'Sidste bruger';

  @override
  String get currentUser => 'Nuværende bruger';

  @override
  String get alwaysAuthenticate => 'Autentificer altid';

  @override
  String get requirePasswordWithToken => 'Kræv adgangskode selv med gemt token';

  @override
  String get confirmExit => 'Bekræft Afslut';

  @override
  String get showConfirmationBeforeExiting =>
      'Vis bekræftelse, før du forlader';

  @override
  String get blockContentWithRatings =>
      'Bloker indhold med følgende klassificeringer:';

  @override
  String get noContentRatingsFound =>
      'Ingen indholdsklassificeringer blev fundet på denne server endnu.';

  @override
  String get couldNotLoadServerRatings =>
      'Kunne ikke indlæse servervurderinger. Viser kun gemte bedømmelser.';

  @override
  String get couldNotRefreshRatings =>
      'Kunne ikke opdatere vurderinger fra serveren. Viser gemte bedømmelser.';

  @override
  String get enablePinCode => 'Aktiver PIN-kode';

  @override
  String get requirePinToAccess =>
      'Kræv en pinkode for at få adgang til din konto';

  @override
  String get changePin => 'Skift pinkode';

  @override
  String get setNewPinCode => 'Indstil en ny PIN-kode';

  @override
  String get removePin => 'Fjern PIN-koden';

  @override
  String get removePinProtection => 'Fjern PIN-kodebeskyttelsen';

  @override
  String get screensaver => 'Pauseskærm';

  @override
  String get inAppScreensaver => 'Pauseskærm i appen';

  @override
  String get enableBuiltInScreensaver => 'Aktiver den indbyggede pauseskærm';

  @override
  String get mode => 'Tilstand';

  @override
  String get libraryArt => 'Bibliotekskunst';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Ur';

  @override
  String get timeout => 'Tidsgrænse';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Dæmpningsniveau';

  @override
  String get maxAgeRating => 'Max aldersvurdering';

  @override
  String get any => 'Enhver';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Kræv aldersvurdering';

  @override
  String get onlyShowRatedContent => 'Vis kun bedømt indhold';

  @override
  String get showClock => 'Vis ur';

  @override
  String get displayClockDuringScreensaver => 'Vis ur under pauseskærm';

  @override
  String get clockModeStatic => 'Fast';

  @override
  String get clockModeBouncing => 'Hoppende';

  @override
  String get rottenTomatoesCritics => 'Rådne tomater (kritikere)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Publikum)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakritisk';

  @override
  String get metacriticUser => 'Metacritic (bruger)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Fællesskabsvurdering';

  @override
  String get ratings => 'Bedømmelser';

  @override
  String get additionalRatings => 'Yderligere vurderinger';

  @override
  String get showMdbListAndTmdbRatings => 'Vis MDBList og TMDB ratings';

  @override
  String get ratingLabels => 'Bedømmelsesetiketter';

  @override
  String get showLabelsNextToIcons => 'Vis etiketter ud for vurderingsikoner';

  @override
  String get ratingBadges => 'Bedømmelsesmærker';

  @override
  String get showDecorativeBadges => 'Vis dekorative badges bag vurderinger';

  @override
  String get episodeRatings => 'Afsnitsbedømmelser';

  @override
  String get showRatingsOnEpisodes => 'Vis bedømmelser på individuelle afsnit';

  @override
  String get ratingSources => 'Bedømmelseskilder';

  @override
  String get ratingSourcesDescription =>
      'Aktiver og omarranger de vurderingskilder, der vises i hele appen';

  @override
  String get pluginLabel => 'Moonbase-plugin';

  @override
  String get pluginDetected => 'Plugin fundet';

  @override
  String get pluginNotDetected => 'Plugin ikke fundet';

  @override
  String get pluginDetectedDescription =>
      'Server-plugin fundet. Synkronisering aktiveres automatisk, første gang pluginnet findes.';

  @override
  String get pluginNotDetectedDescription =>
      'Server-plugin er ikke fundet i øjeblikket. Lokale indstillinger bruger stadig deres gemte værdier eller indbyggede standarder.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nVersion: $version';
  }

  @override
  String get availableServices => 'Tilgængelige tjenester';

  @override
  String get serverPluginSync => 'Synkronisering af serverplugin';

  @override
  String get syncSettingsWithPlugin =>
      'Synkroniser indstillinger med serverpluginnet';

  @override
  String get whatSyncControls => 'Hvad synkronisering styrer';

  @override
  String get syncControlsDescription =>
      'Synkronisering styrer kun, om plugin-støttede indstillinger skubbes til og trækkes fra serveren. Profilvalg og profilsynkroniseringshandlinger er i tilpasningsindstillingerne, når plugin-synkronisering er aktiveret.';

  @override
  String get recentRequests => 'Seneste anmodninger';

  @override
  String get recentlyAdded => 'Nyligt tilføjet';

  @override
  String get trending => 'Populært lige nu';

  @override
  String get popularMovies => 'Populære film';

  @override
  String get movieGenres => 'Film genrer';

  @override
  String get upcomingMovies => 'Kommende film';

  @override
  String get studios => 'Studier';

  @override
  String get popularSeries => 'Populær serie';

  @override
  String get seriesGenres => 'Serie genrer';

  @override
  String get upcomingSeries => 'Kommende serie';

  @override
  String get networks => 'Netværk';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Opdage';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Nulstil rækker til standardindstillinger';

  @override
  String get enableSeerr => 'Aktiver Opdage';

  @override
  String get showSeerrInNavigation =>
      'Vis Opdage i navigation (skal sættes op på serveren)';

  @override
  String get seerrUnavailable =>
      'Ikke tilgængelig, fordi Opdage er slået fra på serveren.';

  @override
  String get nsfwFilter => 'NSFW filter';

  @override
  String get hideAdultContent => 'Skjul voksenindhold i resultater';

  @override
  String get seerrNotificationsSection => 'Notifikationer';

  @override
  String get seerrNotifyNewRequestsTitle => 'Notifikationer om nye anmodninger';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Giv mig besked, når nogen sender en anmodning';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Opdateringer om anmodninger';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Godkendt, afvist og tilføjet til dit bibliotek';

  @override
  String get seerrNotifyIssuesTitle => 'Opdateringer om problemer';

  @override
  String get seerrNotifyIssuesSubtitle => 'Nye problemer, svar og løsninger';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'Logget ind som: $username';
  }

  @override
  String get discoverRows => 'Opdage-side';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Vælg de rækker, der skal vises på Opdage-siden. Træk for at omarrangere. Din rækkefølge følger med til dine andre enheder.';

  @override
  String get discoverRowsDescription =>
      'Vælg de rækker, der skal vises på Opdage-siden. Træk for at omarrangere.';

  @override
  String get enabled => 'Aktiveret';

  @override
  String get hidden => 'Skjult';

  @override
  String get aboutTitle => 'Om';

  @override
  String versionValue(String version) {
    return 'Version $version';
  }

  @override
  String get openSourceLicenses => 'Open Source-licenser';

  @override
  String get sourceCode => 'Kildekode';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Søg efter opdateringer nu';

  @override
  String get checksLatestDesktopRelease =>
      'Kontrollerer seneste desktop-udgivelse for denne platform';

  @override
  String get youAreUpToDate => 'Du er opdateret.';

  @override
  String get couldNotCheckForUpdates =>
      'Kunne ikke søge efter opdateringer lige nu.';

  @override
  String get noCompatibleUpdate =>
      'Der blev ikke fundet nogen kompatibel opdateringspakke til denne platform.';

  @override
  String get updateChecksNotSupported =>
      'Opdateringstjek understøttes ikke på denne platform.';

  @override
  String get updateNotificationsDisabled =>
      'Opdateringsmeddelelser er deaktiveret.';

  @override
  String get pleaseWaitBeforeChecking => 'Vent venligst, før du tjekker igen.';

  @override
  String get latestUpdateAlreadyShown =>
      'Seneste opdatering blev allerede vist.';

  @override
  String get updateAvailable => 'Opdatering tilgængelig.';

  @override
  String updateAvailableVersion(String version) {
    return 'Opdatering tilgængelig: v$version';
  }

  @override
  String get updateNotifications => 'Opdater meddelelser';

  @override
  String get showWhenUpdatesAvailable =>
      'Vis, når opdateringer er tilgængelige';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Tilgængelig';
  }

  @override
  String get readReleaseNotes => 'Læs Release Notes';

  @override
  String get downloadingUpdate => 'Downloader opdatering...';

  @override
  String get updateDownloadFailed =>
      'Download af opdatering mislykkedes. Prøv venligst igen.';

  @override
  String get openReleasesPage => 'Åbn udgivelsessiden';

  @override
  String get navigation => 'Navigation';

  @override
  String get watchedIndicatorsBackdrops => 'Overvågede indikatorer, baggrunde';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Fokusfarve, overvågede indikatorer, baggrunde';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar stil, værktøjslinje knapper, udseende';

  @override
  String get reorderToggleHomeRows => 'Omarranger og skift hjem-rækker';

  @override
  String get featuredContentAppearance => 'Udvalgt indhold, udseende';

  @override
  String get posterSizeImageTypeFolderView =>
      'Plakatstørrelse, billedtype, mappevisning';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB og ratingkilder';

  @override
  String get storageLimit => 'Opbevaringsgrænse';

  @override
  String get noLimit => 'Ingen grænse';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Grænse for billedcache';

  @override
  String get clearImageCache => 'Ryd billedcache';

  @override
  String get imageCacheCleared => 'Billedcachen er ryddet';

  @override
  String get clear => 'Ryd';

  @override
  String get browse => 'Gennemse';

  @override
  String get seerr => 'Opdage';

  @override
  String get noResults => 'Ingen resultater';

  @override
  String get seerrAvailableStatus => 'Tilgængelig';

  @override
  String get seerrRequestedStatus => 'Anmodet';

  @override
  String get seerrDownloading => 'Downloading';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Downloading · $done / $total';
  }

  @override
  String seerrDownloadedOfTotal(String done, String total) {
    return '$done / $total';
  }

  @override
  String seerrPercentValue(int percent) {
    return '$percent%';
  }

  @override
  String seerrDownloadingPercent(int percent) {
    return 'Downloader · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importerer';

  @override
  String itemsCount(int count) {
    return '$count Elementer';
  }

  @override
  String get seerrSettings => 'Indstillinger for Opdage';

  @override
  String get requestMore => 'Anmod om mere';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Anmodning';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Annuller anmodning';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Spil i Moon TV';

  @override
  String requestedByName(String name) {
    return 'Anmodet af $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Godkende';

  @override
  String get declineAction => 'Nedgang';

  @override
  String get similar => 'Lignende';

  @override
  String get recommendations => 'Anbefalinger';

  @override
  String cancelRequestForTitle(String title) {
    return 'Annuller anmodning om \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Vil du annullere $count anmodninger om \"$title\"?';
  }

  @override
  String get keep => 'Holde';

  @override
  String get itemNotFoundInLibrary =>
      'Element blev ikke fundet i dit Moon TV-bibliotek';

  @override
  String get errorSearchingLibrary => 'Fejl ved søgning i bibliotek';

  @override
  String budgetAmount(String amount) {
    return 'Budget: $amount \$';
  }

  @override
  String revenueAmount(String amount) {
    return 'Omsætning: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Anmod om $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Indsend anmodning';

  @override
  String get allSeasons => 'Alle årstider';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Avancerede indstillinger';

  @override
  String get noServiceServersConfigured => 'Ingen serviceservere konfigureret';

  @override
  String get server => 'Server';

  @override
  String get qualityProfile => 'Kvalitetsprofil';

  @override
  String get rootFolder => 'Rodmappe';

  @override
  String get showMore => 'Vis mere';

  @override
  String get appearances => 'Optrædener';

  @override
  String get crewSection => 'Mandskab';

  @override
  String ageValue(int age) {
    return 'alder $age';
  }

  @override
  String get noRequests => 'Ingen anmodninger';

  @override
  String get pendingStatus => 'Indtil';

  @override
  String get declinedStatus => 'Afvist';

  @override
  String get partiallyAvailable => 'Delvis tilgængelig';

  @override
  String get downloadingStatus => 'Downloader';

  @override
  String get approvedStatus => 'Godkendt';

  @override
  String get notRequestedStatus => 'Ikke anmodet';

  @override
  String get blocklistedStatus => 'Bloklistet';

  @override
  String get deletedStatus => 'Slettet';

  @override
  String get failedStatus => 'Mislykkedes';

  @override
  String get processingStatus => 'Behandles';

  @override
  String modifiedByName(String name) {
    return 'Ændret af $name';
  }

  @override
  String get completedStatus => 'Fuldført';

  @override
  String get requestErrorDuplicate => 'Der er allerede anmodet om denne titel';

  @override
  String get requestErrorQuota => 'Grænsen for anmodninger er nået';

  @override
  String get requestErrorBlocklisted => 'Denne titel er blokeret';

  @override
  String get requestErrorNoSeasons => 'Der er ikke flere sæsoner at anmode om';

  @override
  String get requestErrorPermission =>
      'Du har ikke tilladelse til at foretage denne anmodning';

  @override
  String get seerrRequestsTitle => 'Anmodninger';

  @override
  String get seerrIssuesTitle => 'Problemer';

  @override
  String get sortNewest => 'Nyeste';

  @override
  String get sortLastModified => 'Senest ændret';

  @override
  String get noIssues => 'Ingen problemer';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining af $limit filmanmodninger tilbage';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining af $limit sæsonanmodninger tilbage';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Del af $name';
  }

  @override
  String get viewCollection => 'Vis samling';

  @override
  String get requestCollection => 'Anmod om samling';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total film · $available tilgængelige';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Anmod om $count film';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Anmoder om $current af $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Der er anmodet om $count film';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Der er anmodet om $ok af $total film';
  }

  @override
  String get collectionAllRequested =>
      'Alle film er allerede tilgængelige eller anmodet om';

  @override
  String get reportIssue => 'Rapportér problem';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Lyd';

  @override
  String get whatsWrong => 'Hvad er der galt?';

  @override
  String get allEpisodes => 'Alle episoder';

  @override
  String get episode => 'Episode';

  @override
  String get openStatus => 'Åben';

  @override
  String get resolvedStatus => 'Løst';

  @override
  String get resolveAction => 'Markér som løst';

  @override
  String get reopenAction => 'Genåbn';

  @override
  String reportedByName(String name) {
    return 'Rapporteret af $name';
  }

  @override
  String commentsCount(int count) {
    return '$count kommentarer';
  }

  @override
  String get addComment => 'Tilføj en kommentar';

  @override
  String get deleteIssueConfirm => 'Slet dette problem?';

  @override
  String get submitReport => 'Send rapport';

  @override
  String get tmdbScore => 'TMDB-score';

  @override
  String get releaseDateLabel => 'Udgivelsesdato';

  @override
  String get firstAirDateLabel => 'Første luftdato';

  @override
  String get revenueLabel => 'Indtægter';

  @override
  String get runtimeLabel => 'Spilletid';

  @override
  String get budgetLabel => 'Budget';

  @override
  String get originalLanguageLabel => 'Originalsprog';

  @override
  String get seasonsLabel => 'Sæsoner';

  @override
  String get episodesLabel => 'Episoder';

  @override
  String get access => 'Adgang';

  @override
  String get add => 'Tilføj';

  @override
  String get address => 'Adresse';

  @override
  String get analytics => 'Analyse';

  @override
  String get catalog => 'Katalog';

  @override
  String get content => 'Tilfreds';

  @override
  String get copy => 'Kopi';

  @override
  String get create => 'Skabe';

  @override
  String get disable => 'Deaktiver';

  @override
  String get done => 'Færdig';

  @override
  String get edit => 'Rediger';

  @override
  String get encoding => 'Kodning';

  @override
  String get error => 'Fejl';

  @override
  String get forward => 'Frem';

  @override
  String get general => 'Generelt';

  @override
  String get go => 'Gå';

  @override
  String get install => 'Installere';

  @override
  String get installed => 'Installeret';

  @override
  String get interval => 'Interval';

  @override
  String get name => 'Navn';

  @override
  String get networking => 'Netværk';

  @override
  String get next => 'Næste';

  @override
  String get path => 'Sti';

  @override
  String get paused => 'Pause';

  @override
  String get permissions => 'Tilladelser';

  @override
  String get play => 'Afspil';

  @override
  String get pause => 'Pause';

  @override
  String get processing => 'Forarbejdning';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Udbyder';

  @override
  String get refresh => 'Opfriske';

  @override
  String get remote => 'Fjernbetjening';

  @override
  String get rename => 'Omdøb';

  @override
  String get revoke => 'Tilbagekald';

  @override
  String get role => 'Rolle';

  @override
  String get root => 'Rod';

  @override
  String get run => 'Løbe';

  @override
  String get search => 'Søg';

  @override
  String get select => 'Vælge';

  @override
  String get send => 'Sende';

  @override
  String get sessions => 'Sessioner';

  @override
  String get set => 'Sæt';

  @override
  String get status => 'Status';

  @override
  String get stop => 'Stop';

  @override
  String get streaming => 'Streaming';

  @override
  String get time => 'Tid';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Afinstaller';

  @override
  String get up => 'Op';

  @override
  String get update => 'Opdatering';

  @override
  String get upload => 'Upload';

  @override
  String get unmute => 'Slå lyden til';

  @override
  String get mute => 'Slå lyd fra';

  @override
  String get branding => 'Branding';

  @override
  String get adminDrawerDashboard => 'Kontrolpanel';

  @override
  String get adminDrawerAnalytics => 'Analyse';

  @override
  String get adminDrawerSettings => 'Indstillinger';

  @override
  String get adminDrawerBranding => 'Branding';

  @override
  String get adminDrawerUsers => 'Brugere';

  @override
  String get adminDrawerLibraries => 'Biblioteker';

  @override
  String get adminDrawerDisplay => 'Visning';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'NFO-indstillinger';

  @override
  String get adminDrawerTranscoding => 'Omkodning';

  @override
  String get adminDrawerResume => 'Genoptag';

  @override
  String get adminDrawerStreaming => 'Streaming';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Enheder';

  @override
  String get adminDrawerActivity => 'Aktivitet';

  @override
  String get adminDrawerNetworking => 'Netværk';

  @override
  String get adminDrawerApiKeys => 'API nøgler';

  @override
  String get adminDrawerBackups => 'Sikkerhedskopier';

  @override
  String get adminDrawerLogs => 'Logfiler';

  @override
  String get adminDrawerScheduledTasks => 'Planlagte opgaver';

  @override
  String get adminDrawerPlugins => 'Plugins';

  @override
  String get adminDrawerRepositories => 'Depoter';

  @override
  String get adminDrawerLiveTv => 'Live tv';

  @override
  String get adminExitTooltip => 'Afslut Admin';

  @override
  String get adminDashboardLoadFailed =>
      'Betjeningspanelet kunne ikke indlæses';

  @override
  String get adminMediaOverview => 'Medieoversigt';

  @override
  String get adminMediaTotalsError => 'Kunne ikke indlæse servermedietotaler.';

  @override
  String get adminMediaOverviewSubtitle =>
      'En hurtig læsning om, hvor meget indhold der er på denne server.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Plugin-opdateringer tilgængelige: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Plugins, der kræver genstart: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Mislykkede planlagte opgaver: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Seneste advarsels-/fejlindtastninger: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Mediedistribution';

  @override
  String get analyticsVideoCodecs => 'Video codecs';

  @override
  String get analyticsAudioCodecs => 'Lyd-codecs';

  @override
  String get analyticsContainers => 'Containere';

  @override
  String get analyticsTopGenres => 'Top genrer';

  @override
  String get analyticsReleaseYears => 'Udgivelsesår';

  @override
  String get analyticsContentRatings => 'Indholdsvurderinger';

  @override
  String get analyticsRuntimeBuckets => 'Spilletidsintervaller';

  @override
  String get analyticsFileFormats => 'Filformater';

  @override
  String get analyticsNoData => 'Ingen tilgængelige data.';

  @override
  String get adminServerInfo => 'Server info';

  @override
  String get adminRestartPending => 'Genstart afventer';

  @override
  String get adminServerPaths => 'Serverstier';

  @override
  String get adminServerActions => 'Serverhandlinger';

  @override
  String get adminRestartServer => 'Genstart server';

  @override
  String get adminShutdownServer => 'Luk server';

  @override
  String get adminScanLibraries => 'Scan biblioteker';

  @override
  String get adminLibraryScanStarted => 'Biblioteksscanning startede';

  @override
  String errorGeneric(String error) {
    return 'Fejl: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Servergenstart er i gang';

  @override
  String get adminServerRebootMessage =>
      'Servergenstart er i gang. Genstart venligst Moon TV';

  @override
  String get adminActiveSessions => 'Aktive sessioner';

  @override
  String get adminSessionsLoadFailed => 'Kunne ikke indlæse sessioner';

  @override
  String get adminNoActiveSessions => 'Ingen aktive sessioner';

  @override
  String get adminRecentActivity => 'Seneste aktivitet';

  @override
  String get adminNoRecentActivity => 'Ingen nylig aktivitet';

  @override
  String adminCommandFailed(String error) {
    return 'Kommando mislykkedes: $error';
  }

  @override
  String get adminSendMessage => 'Send besked';

  @override
  String get adminMessageTextHint => 'Besked tekst';

  @override
  String get adminSetVolume => 'Indstil lydstyrke';

  @override
  String get sessionPrev => 'Forrige';

  @override
  String get sessionRewind => 'Spole tilbage';

  @override
  String get sessionForward => 'Spol frem';

  @override
  String get sessionNext => 'Næste';

  @override
  String get sessionVolumeDown => 'bind –';

  @override
  String get sessionVolumeUp => 'Lyd +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Spiller nu';

  @override
  String get volume => 'Lydstyrke';

  @override
  String get actions => 'Handlinger';

  @override
  String get videoCodec => 'Videocodec';

  @override
  String get audioCodec => 'Lydcodec';

  @override
  String get hwAccel => 'HW-accel';

  @override
  String get completion => 'Fuldførelse';

  @override
  String get direct => 'Direkte';

  @override
  String get adminDisconnect => 'Afbryde';

  @override
  String get failedToLoad => 'Kunne ikke indlæses';

  @override
  String get adminClearDates => 'Klare datoer';

  @override
  String get adminActivitySeverityAll => 'Alle alvorsgrader';

  @override
  String get adminActivityDateRange => 'Datointerval';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Kunne ikke indlæse aktivitetslog: $error';
  }

  @override
  String get adminNoActivityEntries => 'Ingen aktivitetsposter';

  @override
  String get adminEditDeviceName => 'Rediger enhedsnavn';

  @override
  String get adminCustomName => 'Brugerdefineret navn';

  @override
  String get adminDeviceNameUpdated => 'Enhedens navn er opdateret';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Kunne ikke opdatere enhed: $error';
  }

  @override
  String get adminDeleteDevice => 'Slet enhed';

  @override
  String get adminDeviceDeleted => 'Enheden er slettet';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Kunne ikke slette enhed: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Fjern enheden \'$name\'? Brugeren skal logge ind igen på denne enhed.';
  }

  @override
  String get adminDeleteAllDevices => 'Slet alle enheder';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Fjern $count enheder? Berørte brugere skal logge ind igen. Din nuværende enhed påvirkes ikke.';
  }

  @override
  String get adminDevicesDeletedAll => 'Enhederne er fjernet';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Nogle enheder blev fjernet; $count kunne ikke fjernes.';
  }

  @override
  String get adminDevicesLoadFailed => 'Kunne ikke indlæse enheder';

  @override
  String get adminSearchDevices => 'Søg efter enheder';

  @override
  String get adminThisDevice => 'Denne enhed';

  @override
  String get adminEditName => 'Rediger navn';

  @override
  String get adminLibrariesLoadFailed => 'Kunne ikke indlæse biblioteker';

  @override
  String get adminNoLibraries => 'Ingen biblioteker konfigureret';

  @override
  String get adminScanAllLibraries => 'Scan alle biblioteker';

  @override
  String get adminAddLibrary => 'Tilføj bibliotek';

  @override
  String adminScanFailed(String error) {
    return 'Kunne ikke starte scanning: $error';
  }

  @override
  String get adminRenameLibrary => 'Omdøb bibliotek';

  @override
  String get adminNewName => 'Nyt navn';

  @override
  String adminLibraryRenamed(String name) {
    return 'Bibliotek omdøbt til \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Kunne ikke omdøbe: $error';
  }

  @override
  String get adminDeleteLibrary => 'Slet bibliotek';

  @override
  String adminLibraryDeleted(String name) {
    return 'Biblioteket \"$name\" er slettet';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Kunne ikke slette bibliotek: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Kunne ikke tilføje stien: $error';
  }

  @override
  String get adminRemovePath => 'Fjern sti';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Vil du fjerne \"$path\" fra dette bibliotek?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Kunne ikke fjerne stien: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Biblioteksindstillinger er gemt';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Valgmulighederne kunne ikke gemmes: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Kunne ikke indlæse biblioteket';

  @override
  String get adminNoMediaPaths => 'Ingen mediestier konfigureret';

  @override
  String get adminAddPath => 'Tilføj sti';

  @override
  String get adminBrowseFilesystem => 'Gennemse serverfilsystem:';

  @override
  String get adminSaveOptions => 'Gem indstillinger';

  @override
  String get adminPreferredMetadataLanguage => 'Foretrukken metadatasprog';

  @override
  String get adminMetadataLanguageHint => 'f.eks. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metadata landekode';

  @override
  String get adminMetadataCountryHint => 'f.eks. USA, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Stier';

  @override
  String get adminLibraryTabOptions => 'Indstillinger';

  @override
  String get adminLibraryTabDownloaders => 'Downloadere';

  @override
  String get adminLibMetadataSavers => 'Metadatagemmere';

  @override
  String get adminLibSubtitleDownloaders => 'Undertekstdownloadere';

  @override
  String get adminLibLyricDownloaders => 'Sangtekstdownloadere';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metadatadownloadere: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Billedhentere: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Denne server har ingen downloadere til denne bibliotekstype.';

  @override
  String get adminLibrarySectionGeneral => 'Generelt';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Indlejrede oplysninger';

  @override
  String get adminLibrarySectionSubtitles => 'Undertekster';

  @override
  String get adminLibrarySectionImages => 'Billeder';

  @override
  String get adminLibrarySectionSeries => 'Serier';

  @override
  String get adminLibrarySectionMusic => 'Musik';

  @override
  String get adminLibrarySectionMovies => 'Film';

  @override
  String get adminLibRealtimeMonitor => 'Aktivér overvågning i realtid';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Registrér filændringer, og behandl dem automatisk.';

  @override
  String get adminLibArchiveMediaFiles => 'Behandl arkiver som mediefiler';

  @override
  String get adminLibEnablePhotos => 'Vis fotos';

  @override
  String get adminLibSaveLocalMetadata => 'Gem grafik i mediemapperne';

  @override
  String get adminLibRefreshInterval => 'Automatisk opdatering af metadata';

  @override
  String get adminLibRefreshNever => 'Aldrig';

  @override
  String get adminLibDefault => 'Standard';

  @override
  String get adminLibDisplayTitle => 'Visning';

  @override
  String get adminLibDisplaySection => 'Biblioteksvisning';

  @override
  String get adminLibFolderView =>
      'Vis en mappevisning med almindelige mediemapper';

  @override
  String get adminLibSpecialsInSeasons =>
      'Vis specialafsnit i de sæsoner, de blev sendt i';

  @override
  String get adminLibGroupMovies => 'Gruppér film i samlinger';

  @override
  String get adminLibGroupShows => 'Gruppér serier i samlinger';

  @override
  String get adminLibExternalSuggestions => 'Vis eksternt indhold i forslag';

  @override
  String get adminLibDateAddedSection => 'Adfærd for tilføjelsesdato';

  @override
  String get adminLibDateAddedLabel => 'Brug tilføjelsesdato fra';

  @override
  String get adminLibDateAddedImport => 'Datoen for scanning ind i biblioteket';

  @override
  String get adminLibDateAddedFile => 'Datoen filen blev oprettet';

  @override
  String get adminLibMetadataTitle => 'Metadata og billeder';

  @override
  String get adminLibMetadataLangSection => 'Foretrukket metadatasprog';

  @override
  String get adminLibChaptersSection => 'Kapitler';

  @override
  String get adminLibDummyChapterDuration =>
      'Varighed af dummy-kapitler (sekunder)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Længden på kapitler, der genereres til medier uden kapitler. Sæt til 0 for at deaktivere.';

  @override
  String get adminLibChapterImageResolution => 'Opløsning for kapitelbilleder';

  @override
  String get adminLibNfoTitle => 'NFO-indstillinger';

  @override
  String get adminLibNfoHelp =>
      'NFO-metadata er kompatible med Kodi og lignende klienter. Indstillingerne gælder for alle biblioteker, der gemmer NFO-metadata.';

  @override
  String get adminLibKodiUser => 'Bruger, hvis visningsdata gemmes i NFO-filer';

  @override
  String get adminLibSaveImagePaths => 'Gem billedstier i NFO-filer';

  @override
  String get adminLibPathSubstitution =>
      'Aktivér stierstatning for billedstier i NFO-filer';

  @override
  String get adminLibExtraThumbs =>
      'Kopiér extrafanart-billeder til en extrathumbs-mappe';

  @override
  String get adminLibNone => 'Ingen';

  @override
  String adminLibRefreshDays(int days) {
    return '$days dage';
  }

  @override
  String get adminLibEmbeddedTitles => 'Brug indlejrede titler';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Brug indlejrede titler til ekstramateriale';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Brug indlejrede episodeoplysninger';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Tillad indlejrede undertekster';

  @override
  String get adminLibEmbeddedAllowAll => 'Tillad alle';

  @override
  String get adminLibEmbeddedAllowText => 'Kun tekst';

  @override
  String get adminLibEmbeddedAllowImage => 'Kun billede';

  @override
  String get adminLibEmbeddedAllowNone => 'Ingen';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Spring download over, hvis der findes indlejrede undertekster';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Spring download over, hvis lydsporet matcher downloadsproget';

  @override
  String get adminLibRequirePerfectMatch => 'Kræv et perfekt undertekstmatch';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Gem undertekster i mediemapperne';

  @override
  String get adminLibChapterImageExtraction => 'Udtræk kapitelbilleder';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Udtræk kapitelbilleder under biblioteksscanningen';

  @override
  String get adminLibTrickplayExtraction =>
      'Aktivér udtrækning af trickplay-billeder';

  @override
  String get adminLibTrickplayDuringScan =>
      'Udtræk trickplay-billeder under biblioteksscanningen';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Gem trickplay-billeder i mediemapperne';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Flet automatisk serier, der er fordelt over flere mapper';

  @override
  String get adminLibSeasonZeroName => 'Visningsnavn for sæson nul';

  @override
  String get adminLibLufsScan => 'Aktivér LUFS-scanning til lydnormalisering';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Foretræk ikke-standardiseret artists-tag';

  @override
  String get adminLibAutoAddToCollection =>
      'Tilføj automatisk film til samlinger';

  @override
  String get adminLibraryNameRequired => 'Bibliotekets navn er påkrævet';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Kunne ikke oprette bibliotek: $error';
  }

  @override
  String get adminLibraryName => 'Bibliotekets navn';

  @override
  String get adminSelectedPaths => 'Valgte stier:';

  @override
  String get adminNoPathsAdded => 'Ingen stier tilføjet (kan tilføjes senere)';

  @override
  String get adminCreateLibrary => 'Opret bibliotek';

  @override
  String get paths => 'Stier:';

  @override
  String get adminDisableUser => 'Deaktiver bruger';

  @override
  String get adminEnableUser => 'Aktiver bruger';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Deaktiver $name? De vil ikke kunne logge ind.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Vil du aktivere $name? De vil være i stand til at logge ind igen.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Bruger \"$name\" deaktiveret';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Bruger \"$name\" aktiveret';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Kunne ikke opdatere brugerpolitikken: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Kunne ikke indlæse brugere';

  @override
  String get adminSearchUsers => 'Søg efter brugere';

  @override
  String get adminEditUser => 'Rediger bruger';

  @override
  String get adminAddUser => 'Tilføj bruger';

  @override
  String adminUserCreateFailed(String error) {
    return 'Kunne ikke oprette bruger: $error';
  }

  @override
  String get adminCreateUser => 'Opret bruger';

  @override
  String get adminPasswordOptional => 'Adgangskode (valgfrit)';

  @override
  String get adminUsernameRequired => 'Brugernavnet må ikke være tomt';

  @override
  String get adminNoProfileChanges => 'Ingen profilændringer at gemme';

  @override
  String get adminProfileSaved => 'Profil gemt';

  @override
  String adminSaveFailed(String error) {
    return 'Kunne ikke gemme: $error';
  }

  @override
  String get adminPermissionsSaved => 'Tilladelser gemt';

  @override
  String get adminPasswordsMismatch => 'Adgangskoder stemmer ikke overens';

  @override
  String adminFailed(String error) {
    return 'Mislykkedes: $error';
  }

  @override
  String get adminUserLoadFailed => 'Brugeren kunne ikke indlæses';

  @override
  String get adminBackToUsers => 'Tilbage til Brugere';

  @override
  String get adminSaveProfile => 'Gem profil';

  @override
  String get adminDeleteUser => 'Slet bruger';

  @override
  String get admin => 'Admin';

  @override
  String get adminFullAccessWarning =>
      'Administratorer har fuld adgang til serveren. Giv med forsigtighed.';

  @override
  String get administrator => 'Administrator';

  @override
  String get adminHiddenUser => 'Skjult bruger';

  @override
  String get disabled => 'Deaktiveret';

  @override
  String get adminAllowMediaPlayback => 'Tillad medieafspilning';

  @override
  String get adminAllowAudioTranscoding => 'Tillad lydomkodning';

  @override
  String get adminAllowVideoTranscoding => 'Tillad videoomkodning';

  @override
  String get adminAllowRemuxing => 'Tillad genblanding';

  @override
  String get adminForceRemoteTranscoding => 'Tving fjernkildeomkodning';

  @override
  String get adminAllowContentDeletion => 'Tillad sletning af indhold';

  @override
  String get adminAllowContentDownloading => 'Tillad download af indhold';

  @override
  String get adminAllowPublicSharing => 'Tillad offentlig deling';

  @override
  String get adminAllowRemoteControl =>
      'Tillad fjernbetjening af andre brugere';

  @override
  String get adminAllowSharedDeviceControl => 'Tillad delt enhedskontrol';

  @override
  String get adminAllowRemoteAccess => 'Tillad fjernadgang';

  @override
  String get adminRemoteBitrateLimit => 'Fjernklientbithastighedsgrænse (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Lad stå tomt uden grænse';

  @override
  String get adminMaxActiveSessions => 'Max aktive sessioner';

  @override
  String get adminAllowLiveTvAccess => 'Tillad direkte tv-adgang';

  @override
  String get adminAllowLiveTvManagement => 'Tillad direkte tv-styring';

  @override
  String get adminAllowCollectionManagement => 'Tillad samlingsstyring';

  @override
  String get adminAllowSubtitleManagement =>
      'Tillad administration af undertekster';

  @override
  String get adminAllowLyricManagement => 'Tillad tekststyring';

  @override
  String get adminSavePermissions => 'Gem tilladelser';

  @override
  String get adminEnableAllLibraryAccess =>
      'Aktiver adgang til alle biblioteker';

  @override
  String get adminSaveAccess => 'Gem adgang';

  @override
  String get adminChangePassword => 'Skift adgangskode';

  @override
  String get adminNewPassword => 'Ny adgangskode';

  @override
  String get adminConfirmPassword => 'Bekræft adgangskode';

  @override
  String get adminSetPassword => 'Indstil adgangskode';

  @override
  String get adminResetPassword => 'Nulstil adgangskode';

  @override
  String get adminPasswordReset => 'Adgangskode nulstillet';

  @override
  String get adminPasswordUpdated => 'Adgangskode opdateret';

  @override
  String get adminUserSettings => 'Brugerindstillinger';

  @override
  String get adminLibraryAccess => 'Biblioteksadgang';

  @override
  String get adminDeviceAndChannelAccess => 'Enheds- og kanaladgang';

  @override
  String get adminEnableAllDevices => 'Aktiver adgang til alle enheder';

  @override
  String get adminEnableAllChannels => 'Aktiver adgang til alle kanaler';

  @override
  String get adminParentalControl => 'Forældrekontrol';

  @override
  String get adminMaxParentalRating => 'Højest tilladte aldersgrænse';

  @override
  String get adminMaxParentalRatingHint =>
      'Indhold med en højere aldersgrænse skjules for denne bruger.';

  @override
  String get adminParentalRatingNone => 'Ingen';

  @override
  String get adminBlockUnratedItems =>
      'Blokér emner uden eller med ukendte aldersoplysninger';

  @override
  String get adminUnratedBook => 'Bøger';

  @override
  String get adminUnratedChannelContent => 'Kanaler';

  @override
  String get adminUnratedLiveTvChannel => 'Live TV';

  @override
  String get adminUnratedMovie => 'Film';

  @override
  String get adminUnratedMusic => 'Musik';

  @override
  String get adminUnratedTrailer => 'Trailere';

  @override
  String get adminUnratedSeries => 'Serier';

  @override
  String get adminAccessSchedules => 'Adgangsplaner';

  @override
  String get adminAccessSchedulesHint =>
      'Tillad kun adgang i de planlagte tidsrum nedenfor. Der er adgang hele døgnet, når der ikke er angivet en plan.';

  @override
  String get adminAddSchedule => 'Tilføj plan';

  @override
  String get adminScheduleDay => 'Dag';

  @override
  String get adminScheduleStart => 'Start';

  @override
  String get adminScheduleEnd => 'Slut';

  @override
  String get adminDayEveryday => 'Hver dag';

  @override
  String get adminDayWeekday => 'Hverdag';

  @override
  String get adminDayWeekend => 'Weekend';

  @override
  String get adminDaySunday => 'Søndag';

  @override
  String get adminDayMonday => 'Mandag';

  @override
  String get adminDayTuesday => 'Tirsdag';

  @override
  String get adminDayWednesday => 'Onsdag';

  @override
  String get adminDayThursday => 'Torsdag';

  @override
  String get adminDayFriday => 'Fredag';

  @override
  String get adminDaySaturday => 'Lørdag';

  @override
  String get adminAllowedTags => 'Tilladte tags';

  @override
  String get adminAllowedTagsHint =>
      'Kun indhold med disse tags vises. Lad feltet stå tomt for at tillade alt.';

  @override
  String get adminBlockedTags => 'Blokerede tags';

  @override
  String get adminBlockedTagsHint =>
      'Indhold med disse tags skjules for denne bruger.';

  @override
  String get adminAddTag => 'Tilføj tag';

  @override
  String get adminEnabledDevices => 'Aktiverede enheder';

  @override
  String get adminEnabledChannels => 'Aktiverede kanaler';

  @override
  String get adminAuthProvider => 'Godkendelsesudbyder';

  @override
  String get adminPasswordResetProvider =>
      'Udbyder til nulstilling af adgangskode';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Maksimalt antal mislykkede loginforsøg før låsning';

  @override
  String get adminLoginAttemptsHint =>
      'Sæt til 0 for standardværdien, eller -1 for at deaktivere låsning.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay-adgang';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Tillad oprettelse af og deltagelse i grupper';

  @override
  String get adminSyncPlayJoin => 'Tillad deltagelse i grupper';

  @override
  String get adminSyncPlayNone => 'Ingen adgang';

  @override
  String get adminContentDeletionFolders => 'Tillad sletning af indhold fra';

  @override
  String get adminResetPasswordWarning =>
      'Dette vil fjerne adgangskoden. Brugeren vil være i stand til at logge på uden adgangskode.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Server returnerede HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Er du sikker på, at du vil slette $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Bruger \"$name\" slettet';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Kunne ikke slette bruger: $error';
  }

  @override
  String get adminCreateApiKey => 'Opret API-nøgle';

  @override
  String get adminAppName => 'App navn';

  @override
  String get adminApiKeyCreated => 'API-nøgle oprettet';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Nøglen er oprettet. Serveren returnerede ikke tokenet. Tjek server API-nøgler.';

  @override
  String get adminKeyCopied => 'Nøglen er kopieret til udklipsholderen';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Kunne ikke oprette nøgle: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Nøgletoken mangler fra serversvar';

  @override
  String get adminRevokeApiKey => 'Tilbagekald API-nøgle';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Vil du tilbagekalde nøglen for $name?';
  }

  @override
  String get adminApiKeyRevoked => 'API-nøgle tilbagekaldt';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Nøglen kunne ikke tilbagekaldes: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Kunne ikke indlæse API-nøgler';

  @override
  String get adminApiKeysTitle => 'API nøgler';

  @override
  String get adminCreateKey => 'Opret nøgle';

  @override
  String get adminNoApiKeys => 'Ingen API-nøgler fundet';

  @override
  String get adminUnknownApp => 'Ukendt app';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nOprettet: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Opret sikkerhedskopi';

  @override
  String get adminBackupInclude =>
      'Vælg, hvad sikkerhedskopien skal indeholde.';

  @override
  String get adminBackupDatabase => 'Database';

  @override
  String get adminBackupDatabaseAlways => 'Altid inkluderet';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Undertekster';

  @override
  String get adminBackupTrickplay => 'Trickplay-billeder';

  @override
  String get adminCreatingBackup => 'Opretter backup...';

  @override
  String get adminBackupCreated => 'Sikkerhedskopien blev oprettet';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Kunne ikke oprette backup: $error';
  }

  @override
  String get adminBackupPathMissing => 'Backupsti mangler i serversvar';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Kunne ikke indlæse manifest: $error';
  }

  @override
  String get adminConfirmRestore => 'Bekræft gendannelse';

  @override
  String get adminRestoringBackup => 'Gendanner backup...';

  @override
  String adminRestoreFailed(String error) {
    return 'Kunne ikke gendanne backup: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Kunne ikke indlæse sikkerhedskopier';

  @override
  String get adminCreateBackup => 'Opret sikkerhedskopi';

  @override
  String get adminNoBackups => 'Ingen sikkerhedskopier fundet';

  @override
  String get adminViewDetails => 'Se detaljer';

  @override
  String get restore => 'Gendan';

  @override
  String get adminLogsLoadFailed => 'Kunne ikke indlæse serverlogfiler';

  @override
  String get adminNoLogFiles => 'Ingen logfiler fundet';

  @override
  String get adminLogCopied => 'Log kopieret til udklipsholder';

  @override
  String get adminSaveLogFile => 'Gem logfil';

  @override
  String adminSavedTo(String path) {
    return 'Gemt til $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Filen kunne ikke gemmes: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Kunne ikke indlæse $fileName';
  }

  @override
  String get adminSearchInLog => 'Søg i log';

  @override
  String get adminNoMatchingLines => 'Ingen matchende linjer';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Kunne ikke indlæse opgaver: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Ingen planlagte opgaver fundet';

  @override
  String get adminNoTasksMatchFilter =>
      'Ingen opgaver matcher det aktuelle filter';

  @override
  String adminTaskStartFailed(String error) {
    return 'Opgaven kunne ikke startes: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Opgaven kunne ikke stoppes: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Opgaven kunne ikke indlæses: $error';
  }

  @override
  String get adminRunNow => 'Kør nu';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Kunne ikke fjerne trigger: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Kunne ikke tilføje trigger: $error';
  }

  @override
  String get adminLastExecution => 'Sidste henrettelse';

  @override
  String get adminTriggers => 'Udløsere';

  @override
  String get adminAddTrigger => 'Tilføj trigger';

  @override
  String get adminNoTriggers => 'Ingen udløsere er konfigureret';

  @override
  String get adminTriggerType => 'Trigger type';

  @override
  String get adminTimeLimit => 'Tidsgrænse (valgfrit)';

  @override
  String get adminNoLimit => 'Ingen grænse';

  @override
  String adminHours(String hours) {
    return '$hours time(r)';
  }

  @override
  String get adminDayOfWeek => 'ugedag';

  @override
  String get adminSearchPlugins => 'Søg plugins...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Kunne ikke skifte plugin: $error';
  }

  @override
  String get adminUninstallPlugin => 'Afinstaller plugin';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Er du sikker på, at du vil afinstallere \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Kunne ikke afinstallere plugin: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Kunne ikke installere pakken: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Kunne ikke installere opdatering: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Kunne ikke indlæse plugins: $error';
  }

  @override
  String get adminNoPluginsMatchSearch => 'Ingen plugins matcher din søgning';

  @override
  String get adminNoPluginsInstalled => 'Ingen plugins installeret';

  @override
  String adminInstallUpdate(String version) {
    return 'Installer opdatering (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Kunne ikke indlæse katalog: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'Ingen pakker matcher din søgning';

  @override
  String get adminNoPackagesAvailable => 'Ingen tilgængelige pakker';

  @override
  String get adminExperimentalIntegration => 'Eksperimentel integration';

  @override
  String get adminExperimentalWarning =>
      'Integration af plugin-indstillinger er stadig eksperimentel. Nogle indstillingssider gengives muligvis ikke korrekt.';

  @override
  String get continueAction => 'Fortsætte';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" vil blive fjernet efter genstart af serveren';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Kunne ikke afinstallere: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Opdaterer \"$name\" til v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'Kan ikke åbne indstillinger: manglende godkendelsestoken.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Kunne ikke indlæse plugin: $error';
  }

  @override
  String get adminPluginNotFound => 'Plugin blev ikke fundet';

  @override
  String adminPluginVersion(String version) {
    return 'Version $version';
  }

  @override
  String get adminEnablePlugin => 'Aktiver plugin';

  @override
  String get adminPluginSettingsPage => 'Siden med plugin-indstillinger';

  @override
  String get adminRevisionHistory => 'Revisionshistorie';

  @override
  String get adminNoChangelog => 'Ingen ændringslog tilgængelig.';

  @override
  String get adminRemoveRepository => 'Fjern repository';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Er du sikker på, at du vil fjerne \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Kunne ikke gemme lagre: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Kunne ikke indlæse lagre: $error';
  }

  @override
  String get adminRepositoryNameHint => 'f.eks. Jellyfin Stald';

  @override
  String get adminRepositoryUrl => 'Depot-URL';

  @override
  String get adminAddEntry => 'Tilføj post';

  @override
  String get adminInvalidUrl => 'Ugyldig URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Kan ikke indlæse plugin-indstillinger: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Kunne ikke åbne $uri';
  }

  @override
  String get adminOpenInBrowser => 'Åbn i browser';

  @override
  String get adminOpenExternally => 'Åbn eksternt';

  @override
  String get adminGeneralSettings => 'Generelle indstillinger';

  @override
  String get adminServerName => 'Servernavn';

  @override
  String get adminPreferredMetadataCountry => 'Foretrukket metadataland';

  @override
  String get adminCachePath => 'Cache-sti';

  @override
  String get adminMetadataPath => 'Metadatasti';

  @override
  String get adminLibraryScanConcurrency => 'Biblioteksscanning samtidighed';

  @override
  String get adminParallelImageEncodingLimit =>
      'Grænse for kodning af parallelle billeder';

  @override
  String get adminSlowResponseThreshold => 'Tærskel for langsom respons (ms)';

  @override
  String get adminBrandingSaved => 'Indstillinger for branding er gemt';

  @override
  String get adminBrandingLoadFailed =>
      'Brandingindstillingerne kunne ikke indlæses';

  @override
  String get adminLoginDisclaimer => 'Login ansvarsfraskrivelse';

  @override
  String get adminLoginDisclaimerHint => 'HTML vist under login-formularen';

  @override
  String get adminCustomCss => 'Brugerdefineret CSS';

  @override
  String get adminCustomCssHint =>
      'Brugerdefineret CSS anvendt på webgrænsefladen';

  @override
  String get adminEnableSplashScreen => 'Aktiver splash screen';

  @override
  String get adminStreamingSaved => 'Streamingindstillinger gemt';

  @override
  String get adminStreamingLoadFailed =>
      'Kunne ikke indlæse streamingindstillinger';

  @override
  String get adminStreamingDescription =>
      'Indstil globale streamingbithastighedsgrænser for fjernforbindelser.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Ekstern klientbithastighedsgrænse (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Lad være tom eller 0 for ubegrænset';

  @override
  String get adminPlaybackSaved => 'Afspilningsindstillinger gemt';

  @override
  String get adminPlaybackLoadFailed =>
      'Kunne ikke indlæse afspilningsindstillinger';

  @override
  String get adminPlaybackTranscoding => 'Afspilning / omkodning';

  @override
  String get adminHardwareAcceleration => 'Hardwareacceleration';

  @override
  String get adminVaapiDevice => 'VA-API enhed';

  @override
  String get adminEnableHardwareEncoding => 'Aktiver hardwarekodning';

  @override
  String get adminEnableHardwareDecoding => 'Aktiver hardwareafkodning for:';

  @override
  String get adminEncodingThreads => 'Kodning af tråde';

  @override
  String get adminAutomatic => '0 = automatisk';

  @override
  String get adminTranscodingTempPath => 'Transkodning af temp sti';

  @override
  String get adminEnableFallbackFont => 'Aktiver reserveskrifttype';

  @override
  String get adminFallbackFontPath => 'Alternativ skrifttypesti';

  @override
  String get adminAllowSegmentDeletion => 'Tillad sletning af segmenter';

  @override
  String get adminSegmentKeepSeconds => 'Segmenthold (sekunder)';

  @override
  String get adminThrottleBuffering => 'Gasspjældbuffring';

  @override
  String get adminTrickplaySaved => 'Trickplay-indstillinger gemt';

  @override
  String get adminTrickplayLoadFailed =>
      'Kunne ikke indlæse trickplay-indstillinger';

  @override
  String get adminEnableHardwareAcceleration => 'Aktiver hardwareacceleration';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Aktiver kun udtræk af nøgleramme';

  @override
  String get adminKeyFrameSubtitle => 'Hurtigere men lavere nøjagtighed';

  @override
  String get adminScanBehavior => 'Scan adfærd';

  @override
  String get adminProcessPriority => 'Procesprioritet';

  @override
  String get adminImageSettings => 'Billedindstillinger';

  @override
  String get adminIntervalMs => 'Interval (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Hvor ofte skal man fange billeder';

  @override
  String get adminWidthResolutions => 'Bredde opløsninger';

  @override
  String get adminTileWidth => 'Flisebredde';

  @override
  String get adminTileHeight => 'Flisehøjde';

  @override
  String get adminQualitySubtitle =>
      'Lavere værdier = bedre kvalitet, større filer';

  @override
  String get adminProcessThreads => 'Bearbejd tråde';

  @override
  String get adminResumeSaved => 'Genoptag indstillinger gemt';

  @override
  String get adminResumeLoadFailed => 'Kunne ikke indlæse CV-indstillinger';

  @override
  String get adminResumeDescription =>
      'Konfigurer, hvornår indhold skal markeres som delvist afspillet eller fuldt afspillet.';

  @override
  String get adminMinResumePercentage => 'Minimum cv-procent';

  @override
  String get adminMinResumeSubtitle =>
      'Indhold skal afspilles over denne procentdel for at gemme fremskridt';

  @override
  String get adminMaxResumePercentage => 'Maksimal genoptagelsesprocent';

  @override
  String get adminMaxResumeSubtitle =>
      'Indhold betragtes som fuldt afspillet efter denne procentdel';

  @override
  String get adminMinResumeDuration =>
      'Minimum genoptagelsesvarighed (sekunder)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Elementer, der er kortere end dette, kan ikke genoptages';

  @override
  String get audiobooks => 'Lydbøger';

  @override
  String get adminMinAudiobookResume =>
      'Minimumsprocent for genoptagelse af lydbog';

  @override
  String get adminMaxAudiobookResume =>
      'Maksimal procentdel for genoptagelse af lydbøger';

  @override
  String get adminNetworkingSaved =>
      'Netværksindstillinger gemt. En servergenstart kan være påkrævet.';

  @override
  String get adminNetworkingLoadFailed =>
      'Netværksindstillinger kunne ikke indlæses';

  @override
  String get adminNetworkingWarning =>
      'Ændringer af netværksindstillinger kan kræve en genstart af serveren.';

  @override
  String get adminEnableRemoteAccess => 'Aktiver fjernadgang';

  @override
  String get ports => 'Havne';

  @override
  String get adminHttpPort => 'HTTP-port';

  @override
  String get adminHttpsPort => 'HTTPS-port';

  @override
  String get adminPublicHttpsPort => 'Offentlig HTTPS-port';

  @override
  String get adminBaseUrl => 'Basis URL';

  @override
  String get adminBaseUrlHint => 'f.eks. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Aktiver HTTPS';

  @override
  String get adminLocalNetwork => 'Lokalt netværk';

  @override
  String get adminLocalNetworkAddresses => 'Lokale netværksadresser';

  @override
  String get adminKnownProxies => 'Kendte fuldmagter';

  @override
  String get adminRemoteIpFilter => 'Eksternt IP-filter';

  @override
  String get adminRemoteIpFilterEntries => 'Eksternt IP-filter';

  @override
  String get adminCertificatePath => 'Certifikatsti';

  @override
  String get whitelist => 'Hvidliste';

  @override
  String get blacklist => 'Sortliste';

  @override
  String get notSet => 'Ikke indstillet';

  @override
  String get adminMetadataSaved => 'Metadata gemt';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Kunne ikke indlæse metadata: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Kunne ikke gemme metadata: $error';
  }

  @override
  String get adminRefreshMetadata => 'Opdater metadata';

  @override
  String get recursive => 'Rekursiv';

  @override
  String get adminReplaceAllMetadata => 'Erstat alle metadata';

  @override
  String get adminReplaceAllImages => 'Udskift alle billeder';

  @override
  String get adminMetadataRefreshRequested => 'Opdatering af metadata anmodet';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Kunne ikke opdatere metadata: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Ingen fjernmatch fundet';

  @override
  String get adminRemoteResults => 'Fjernresultater';

  @override
  String get adminRemoteMetadataApplied => 'Fjernmetadata anvendt';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Fjernsøgning mislykkedes: $error';
  }

  @override
  String get adminUpdateContentType => 'Opdater indholdstype';

  @override
  String get adminContentType => 'Indholdstype';

  @override
  String get adminContentTypeUpdated => 'Indholdstype opdateret';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Kunne ikke opdatere indholdstypen: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Kunne ikke indlæse metadata-editor';

  @override
  String get adminNoPeopleEntries => 'Ingen personer indtastninger';

  @override
  String get adminNoExternalIds => 'Ingen eksterne id\'er tilgængelige';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType billede opdateret';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Kunne ikke downloade billede: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Ikke-understøttet billedformat';

  @override
  String get adminImageReadFailed => 'Kunne ikke læse det valgte billede';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType billede uploadet';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Kunne ikke uploade billede: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Slet $imageType billede';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType billede slettet';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Kunne ikke slette billede: $error';
  }

  @override
  String get adminAllProviders => 'Alle udbydere';

  @override
  String get adminNoRemoteImages => 'Ingen fjernbilleder fundet';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Tunergenkendelse mislykkedes: $error';
  }

  @override
  String get adminAddTuner => 'Tilføj Tuner';

  @override
  String get adminEditTuner => 'Redigér tuner';

  @override
  String get adminTunerTypeM3u => 'M3U-tuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Fil eller URL';

  @override
  String get adminTunerIpAddress => 'Tunerens IP-adresse';

  @override
  String get adminTunerFriendlyName => 'Visningsnavn';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Grænse for samtidige forbindelser';

  @override
  String get adminTunerCountHelp =>
      'Det maksimale antal streams, tuneren tillader samtidigt. Sæt til 0 for ubegrænset.';

  @override
  String get adminTunerFallbackBitrate =>
      'Maksimal streamingbitrate som reserve';

  @override
  String get adminTunerImportFavoritesOnly => 'Importér kun favoritkanaler';

  @override
  String get adminTunerAllowHwTranscoding => 'Tillad hardwaretranskodning';

  @override
  String get adminTunerAllowFmp4 => 'Tillad fMP4 som transkodningscontainer';

  @override
  String get adminTunerAllowStreamSharing => 'Tillad deling af streams';

  @override
  String get adminTunerEnableStreamLooping => 'Aktivér looping af streams';

  @override
  String get adminTunerIgnoreDts => 'Ignorér DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Læs input med den oprindelige billedhastighed';

  @override
  String get adminEditProvider => 'Redigér udbyder';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Fil eller URL';

  @override
  String get adminXmltvMoviePrefix => 'Filmpræfiks';

  @override
  String get adminXmltvMovieCategories => 'Filmkategorier';

  @override
  String get adminXmltvCategoriesHelp =>
      'Adskil flere kategorier med en lodret streg.';

  @override
  String get adminXmltvKidsCategories => 'Børnekategorier';

  @override
  String get adminXmltvNewsCategories => 'Nyhedskategorier';

  @override
  String get adminXmltvSportsCategories => 'Sportskategorier';

  @override
  String get adminSdUsername => 'Brugernavn';

  @override
  String get adminSdPassword => 'Adgangskode';

  @override
  String get adminSdCountry => 'Land';

  @override
  String get adminSdCountrySelect => 'Vælg et land';

  @override
  String get adminSdPostalCode => 'Postnummer';

  @override
  String get adminSdGetListings => 'Hent programoversigter';

  @override
  String get adminSdListings => 'Programoversigter';

  @override
  String get adminEnableAllTuners => 'Aktivér alle tunere';

  @override
  String get adminTunerType => 'Tuner type';

  @override
  String get adminTunerAdded => 'Tuner tilføjet';

  @override
  String adminTunerAddFailed(String error) {
    return 'Kunne ikke tilføje tuner: $error';
  }

  @override
  String get adminAddGuideProvider => 'Tilføj guideudbyder';

  @override
  String get adminProviderType => 'Udbyder type';

  @override
  String get adminProviderAdded => 'Udbyder tilføjet';

  @override
  String adminProviderAddFailed(String error) {
    return 'Kunne ikke tilføje udbyder: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Kunne ikke fjerne tuner: $error';
  }

  @override
  String get adminTunerResetRequested => 'Tuner-nulstilling anmodet';

  @override
  String adminTunerResetFailed(String error) {
    return 'Kunne ikke nulstille tuner: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Denne tunertype understøtter ikke nulstilling.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Kunne ikke fjerne udbyder: $error';
  }

  @override
  String get adminRecordingSettings => 'Optagelsesindstillinger';

  @override
  String get adminPrePadding => 'Forudfyldning (minutter)';

  @override
  String get adminPostPadding => 'Efterpolstring (minutter)';

  @override
  String get adminRecordingPath => 'Optagelsessti';

  @override
  String get adminSeriesRecordingPath => 'Serieoptagelsessti';

  @override
  String get adminMovieRecordingPath => 'Sti til filmoptagelser';

  @override
  String get adminGuideDays => 'Antal dage med programdata';

  @override
  String get adminGuideDaysAuto => 'Automatisk';

  @override
  String adminGuideDaysValue(int days) {
    return '$days dage';
  }

  @override
  String get adminRecordingPostProcessor => 'Sti til efterbehandlingsprogram';

  @override
  String get adminRecordingPostProcessorArgs =>
      'Argumenter til efterbehandling';

  @override
  String get adminSaveRecordingNfo => 'Gem NFO-metadata for optagelser';

  @override
  String get adminSaveRecordingImages => 'Gem billeder for optagelser';

  @override
  String get adminLiveTvSectionTiming => 'Tidsindstilling';

  @override
  String get adminLiveTvSectionPaths => 'Stier til optagelser';

  @override
  String get adminLiveTvSectionPostProcessing => 'Efterbehandling';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Programdata: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'Optagelsesindstillinger gemt';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Kunne ikke gemme indstillinger: $error';
  }

  @override
  String get adminSetChannelMappings => 'Indstil kanaltilknytninger';

  @override
  String get adminMappingJson => 'Kortlægning af JSON';

  @override
  String get adminMappingJsonHint =>
      'Eksempel: kortlægninger af JSON-nyttelast';

  @override
  String get adminChannelMappingsUpdated => 'Kanalkortlægninger opdateret';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Kunne ikke opdatere tilknytninger: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Direkte tv-administration kunne ikke indlæses';

  @override
  String get adminTunerDevices => 'Tuner enheder';

  @override
  String get adminNoTunerHosts => 'Ingen tuner-værter konfigureret';

  @override
  String get adminGuideProviders => 'Guide udbydere';

  @override
  String get adminRefreshGuideData => 'Opdatér programdata';

  @override
  String get adminGuideRefreshStarted => 'Opdatering af programdata er startet';

  @override
  String get adminGuideRefreshUnavailable =>
      'Opgaven til opdatering af programoversigten er ikke tilgængelig på denne server.';

  @override
  String get adminAddProvider => 'Tilføj udbyder';

  @override
  String get adminNoListingProviders => 'Ingen listeudbydere konfigureret';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Optagelsessti: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Seriesti: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Forpolstring: $minutes min';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Efterpolstring: $minutes min';
  }

  @override
  String get adminTunerDiscovery => 'Registrering af tunere';

  @override
  String get adminChannelMappings => 'Kanalkortlægninger';

  @override
  String get adminNoDiscoveredTuners => 'Ingen opdagede tunere endnu';

  @override
  String get adminSettingsSaved => 'Indstillinger gemt';

  @override
  String get adminBackupsNotAvailable =>
      'Sikkerhedskopier er ikke tilgængelige på denne server build.';

  @override
  String get adminRestoreWarning1 =>
      'Gendannelse erstatter ALLE nuværende serverdata med backupdataene.';

  @override
  String get adminRestoreWarning2 =>
      'Aktuelle serverindstillinger, brugere og biblioteksdata vil blive overskrevet.';

  @override
  String get adminRestoreWarning3 => 'Serveren genstarter efter gendannelse.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Gendan backup $name nu?';
  }

  @override
  String get adminRestoreRequested =>
      'Gendannelse anmodet. Servergenstart kan muligvis afbryde forbindelsen til denne session.';

  @override
  String get adminBackupsTitle => 'Sikkerhedskopier';

  @override
  String get adminUnknownDate => 'Ukendt dato';

  @override
  String get adminUnnamedBackup => 'Unavngivet backup';

  @override
  String get adminLiveTvNotAvailable =>
      'Direkte tv-administration er ikke tilgængelig på denne serverbuild.';

  @override
  String get adminLiveTvTitle => 'Direkte tv-administration';

  @override
  String get adminApply => 'Anvend';

  @override
  String get adminNotSet => 'Ikke indstillet';

  @override
  String get adminReset => 'Nulstil';

  @override
  String get adminLogsTitle => 'Serverlogs';

  @override
  String get adminLogsNewestFirst => 'Nyeste først';

  @override
  String get adminLogsOldestFirst => 'Ældste først';

  @override
  String get adminLogsJustNow => 'Lige nu';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}m siden';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h siden';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d siden';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Kunne ikke indlæse $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count matcher';
  }

  @override
  String get adminLogViewerNoMatches => 'Ingen matchende linjer';

  @override
  String get adminMetadataEditorTitle => 'Metadataeditor';

  @override
  String get adminMetadataIdentify => 'Identificér';

  @override
  String get adminMetadataType => 'Type';

  @override
  String get adminMetadataDetails => 'Detaljer';

  @override
  String get adminMetadataExternalIds => 'Eksterne ID\'er';

  @override
  String get adminMetadataImages => 'Billeder';

  @override
  String get adminMetadataFieldTitle => 'Titel';

  @override
  String get adminMetadataFieldSortTitle => 'Sorter titel';

  @override
  String get adminMetadataFieldOriginalTitle => 'Original titel';

  @override
  String get adminMetadataFieldPremiereDate => 'Premieredato (ÅÅÅÅ-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Slutdato (ÅÅÅÅ-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Produktionsår';

  @override
  String get adminMetadataFieldOfficialRating => 'Officiel vurdering';

  @override
  String get adminMetadataFieldCommunityRating => 'Fællesskabets vurdering';

  @override
  String get adminMetadataFieldCriticRating => 'Kritiker vurdering';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Tagline';

  @override
  String get adminMetadataFieldOverview => 'Oversigt';

  @override
  String get adminMetadataFieldDisplayOrder => 'Display order';

  @override
  String get adminMetadataDisplayOrderAired => 'Aired';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'Original air date';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolute';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digital';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Story arc';

  @override
  String get adminMetadataDisplayOrderProduction => 'Production';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternate';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regional';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternate DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Date modified';

  @override
  String get adminMetadataDisplayOrderSortName => 'Sort name';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Release date';

  @override
  String get adminMetadataSettings => 'Metadata Settings';

  @override
  String get adminMetadataDownloadLanguage => 'Preferred download language';

  @override
  String get adminMetadataCountryRegion => 'Country/Region';

  @override
  String get adminMetadataInheritHelp =>
      'Leave this on Default to inherit the setting from a parent item, or from the server default.';

  @override
  String get adminMetadataField3DFormat => '3D format';

  @override
  String get adminMetadataPersonKindUnknown => 'Unknown';

  @override
  String get adminMetadataPersonKindActor => 'Actor';

  @override
  String get adminMetadataPersonKindDirector => 'Director';

  @override
  String get adminMetadataPersonKindComposer => 'Composer';

  @override
  String get adminMetadataPersonKindWriter => 'Writer';

  @override
  String get adminMetadataPersonKindGuestStar => 'Guest star';

  @override
  String get adminMetadataPersonKindProducer => 'Producer';

  @override
  String get adminMetadataPersonKindConductor => 'Conductor';

  @override
  String get adminMetadataPersonKindLyricist => 'Lyricist';

  @override
  String get adminMetadataPersonKindArranger => 'Arranger';

  @override
  String get adminMetadataPersonKindEngineer => 'Engineer';

  @override
  String get adminMetadataPersonKindMixer => 'Mixer';

  @override
  String get adminMetadataPersonKindRemixer => 'Remixer';

  @override
  String get adminMetadataPersonKindCreator => 'Creator';

  @override
  String get adminMetadataPersonKindArtist => 'Artist';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Album artist';

  @override
  String get adminMetadataPersonKindAuthor => 'Author';

  @override
  String get adminMetadataPersonKindIllustrator => 'Illustrator';

  @override
  String get adminMetadataPersonKindPenciller => 'Penciller';

  @override
  String get adminMetadataPersonKindInker => 'Inker';

  @override
  String get adminMetadataPersonKindColorist => 'Colorist';

  @override
  String get adminMetadataPersonKindLetterer => 'Letterer';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Cover artist';

  @override
  String get adminMetadataPersonKindEditor => 'Editor';

  @override
  String get adminMetadataPersonKindTranslator => 'Translator';

  @override
  String get adminMetadataPersonKindNarrator => 'Narrator';

  @override
  String get adminMetadataAirDays => 'Air days';

  @override
  String get adminMetadataLockItem =>
      'Lock this item to prevent future metadata changes';

  @override
  String get adminMetadataEnabledFields => 'Enabled Fields';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Uncheck a field to lock it and prevent its data from being changed.';

  @override
  String get adminMetadataLockFieldName => 'Name';

  @override
  String get adminMetadataLockFieldOverview => 'Overview';

  @override
  String get adminMetadataLockFieldGenres => 'Genres';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'People';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

  @override
  String get adminMetadataLockFieldRuntime => 'Runtime';

  @override
  String get adminMetadataLockFieldStudios => 'Studios';

  @override
  String get adminMetadataLockFieldTags => 'Tags';

  @override
  String get adminMetadataGenres => 'Genrer';

  @override
  String get adminMetadataTags => 'Tags';

  @override
  String get adminMetadataStudios => 'Studier';

  @override
  String get adminMetadataPeople => 'Mennesker';

  @override
  String get adminMetadataAddGenre => 'Tilføj genre';

  @override
  String get adminMetadataAddTag => 'Tilføj tag';

  @override
  String get adminMetadataAddStudio => 'Tilføj studie';

  @override
  String get adminMetadataAddPerson => 'Tilføj person';

  @override
  String get adminMetadataEditPerson => 'Rediger person';

  @override
  String get adminMetadataRole => 'Rolle';

  @override
  String get adminMetadataImagePrimary => 'Primær';

  @override
  String get adminMetadataImageBackdrop => 'Bagtæppe';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Banner';

  @override
  String get adminMetadataImageThumb => 'Tommelfinger';

  @override
  String get adminMetadataRecursive => 'Rekursiv';

  @override
  String get adminMetadataProvider => 'Udbyder';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType billede opdateret';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType billede uploadet';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType billede slettet';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Kunne ikke downloade billede: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Kunne ikke læse det valgte billede';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Kunne ikke uploade billede: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Slet $imageType billede';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Dette fjerner det aktuelle billede fra elementet.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Kunne ikke slette billede: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Vælg $imageType billede';
  }

  @override
  String get adminMetadataUpload => 'Upload';

  @override
  String get adminMetadataUpdate => 'Opdatering';

  @override
  String get adminMetadataRemoteImage => 'Fjernbillede';

  @override
  String get adminPluginsInstalled => 'Installeret';

  @override
  String get adminPluginsCatalog => 'Katalog';

  @override
  String get adminPluginsActive => 'Aktiv';

  @override
  String get adminPluginsRestart => 'Genstart';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults => 'Ingen plugins matcher din søgning';

  @override
  String get adminPluginsNoneInstalled => 'Ingen plugins installeret';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Opdatering tilgængelig: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Opdatering tilgængelig';

  @override
  String get adminPluginsPendingRemoval => 'Afventer fjernelse efter genstart';

  @override
  String get adminPluginsChangesPending => 'Ændringer afventer genstart';

  @override
  String get adminPluginsEnable => 'Aktiver';

  @override
  String get adminPluginsDisable => 'Deaktiver';

  @override
  String get adminPluginsInstallUpdate => 'Installer opdatering';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Installer opdatering (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Ingen pakker matcher din søgning';

  @override
  String get adminPluginsCatalogEmpty => 'Ingen tilgængelige pakker';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" er ved at blive installeret...';
  }

  @override
  String get adminPluginDetailExperimental => 'Eksperimentel integration';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Integration af plugin-indstillinger er stadig eksperimentel. Nogle felter eller layout gengives muligvis ikke korrekt endnu.';

  @override
  String get adminPluginDetailToggle404 =>
      'Kunne ikke skifte plugin. Serveren kunne ikke finde denne plugin-version. Prøv at opdatere plugins, og prøv derefter igen.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Kunne ikke skifte plugin. Tjek venligst serverlogfiler for detaljer.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Indstillinger';
  }

  @override
  String get adminPluginDetailDetails => 'Detaljer';

  @override
  String get adminPluginDetailDeveloper => 'Udvikler';

  @override
  String get adminPluginDetailRepository => 'Depot';

  @override
  String get adminPluginDetailBundled => 'Bundet';

  @override
  String get adminPluginDetailEnablePlugin => 'Aktiver plugin';

  @override
  String get adminPluginDetailRestartRequired =>
      'En servergenstart er påkrævet for at ændringer kan træde i kraft.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Dette plugin vil blive fjernet efter genstart af serveren.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Dette plugin har defekt og fungerer muligvis ikke korrekt.';

  @override
  String get adminPluginDetailNotSupported =>
      'Dette plugin understøttes ikke af den aktuelle serverversion.';

  @override
  String get adminPluginDetailSuperseded =>
      'Dette plugin er blevet afløst af en nyere version.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Kunne ikke indlæse lagre: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Fjern repository';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Er du sikker på, at du vil fjerne \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Fjern';

  @override
  String adminReposSaveFailed(String error) {
    return 'Kunne ikke gemme lagre: $error';
  }

  @override
  String get adminReposEmpty => 'Ingen lagre konfigureret';

  @override
  String get adminReposEmptySubtitle =>
      'Tilføj et lager for at gennemse tilgængelige plugins';

  @override
  String get adminReposUnnamed => '(unavngivet)';

  @override
  String get adminReposEditTitle => 'Rediger lager';

  @override
  String get adminReposAddTitle => 'Tilføj lager';

  @override
  String get adminReposUrl => 'Depot-URL';

  @override
  String get adminReposNameHint => 'f.eks. Jellyfin Stald';

  @override
  String get adminPluginSettingsInvalidUrl => 'Ugyldig URL';

  @override
  String get adminGeneralSettingsTitle => 'Generelle indstillinger';

  @override
  String get adminGeneralMetadataLanguage => 'Foretrukken metadatasprog';

  @override
  String get adminGeneralMetadataLanguageHint => 'f.eks. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Foretrukket metadataland';

  @override
  String get adminGeneralMetadataCountryHint => 'f.eks. USA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Biblioteksscanning samtidighed';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Grænse for kodning af parallelle billeder';

  @override
  String get adminUnknownError => 'Ukendt fejl';

  @override
  String get adminBrowse => 'Gennemse';

  @override
  String get adminCloseBrowser => 'Luk browseren';

  @override
  String get adminNetworkingTitle => 'Netværk';

  @override
  String get adminNetworkingRestartWarning =>
      'Ændringer af netværksindstillinger kan kræve en genstart af serveren.';

  @override
  String get adminNetworkingRemoteAccess => 'Aktiver fjernadgang';

  @override
  String get adminNetworkingPorts => 'Havne';

  @override
  String get adminNetworkingHttpPort => 'HTTP-port';

  @override
  String get adminNetworkingHttpsPort => 'HTTPS-port';

  @override
  String get adminNetworkingEnableHttps => 'Aktiver HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Lokalt netværk';

  @override
  String get adminNetworkingLocalAddresses => 'Lokale netværksadresser';

  @override
  String get adminNetworkingAddressHint => 'f.eks. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Kendte fuldmagter';

  @override
  String get adminNetworkingProxyHint => 'f.eks. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Hvidliste';

  @override
  String get adminNetworkingBlacklist => 'Sortliste';

  @override
  String get adminNetworkingAddEntry => 'Tilføj post';

  @override
  String get adminBrandingTitle => 'Branding';

  @override
  String get adminBrandingLoginDisclaimer => 'Login ansvarsfraskrivelse';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML vist under login-formularen';

  @override
  String get adminBrandingCustomCss => 'Brugerdefineret CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Brugerdefineret CSS anvendt på webgrænsefladen';

  @override
  String get adminBrandingEnableSplash => 'Aktiver splash screen';

  @override
  String get adminBrandingSplashUpload => 'Upload billede';

  @override
  String get adminBrandingSplashUploaded => 'Velkomstskærmen er opdateret';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Velkomstskærmen kunne ikke uploades';

  @override
  String get adminBrandingSplashDeleted => 'Velkomstskærmen er fjernet';

  @override
  String get adminBrandingNoSplash => 'Ingen tilpasset velkomstskærm';

  @override
  String get adminPlaybackHwAccel => 'Hardwareacceleration';

  @override
  String get adminPlaybackHwAccelLabel => 'Hardwareacceleration';

  @override
  String get adminPlaybackEnableHwEncoding => 'Aktiver hardwarekodning';

  @override
  String get adminPlaybackEnableHwDecoding => 'Aktiver hardwareafkodning for:';

  @override
  String get adminPlaybackQsvDevice => 'QSV-enhed';

  @override
  String get adminPlaybackEnhancedNvdec => 'Aktivér forbedret NVDEC-dekoder';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Foretræk systemets oprindelige hardwaredekoder';

  @override
  String get adminPlaybackColorDepth => 'Farvedybde ved hardwaredekodning';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bit HEVC-dekodning';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bit VP9-dekodning';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-bit-dekodning';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-bit-dekodning';

  @override
  String get adminPlaybackHwEncodingSection => 'Hardwarekodning';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Tillad HEVC-kodning';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Tillad AV1-kodning';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Aktivér Intels strømbesparende H.264-encoder';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Aktivér Intels strømbesparende HEVC-encoder';

  @override
  String get adminPlaybackToneMapping => 'Tone mapping';

  @override
  String get adminPlaybackEnableTonemapping => 'Aktivér tone mapping';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Aktivér VPP-tone mapping';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Aktivér VideoToolbox-tone mapping';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algoritme til tone mapping';

  @override
  String get adminPlaybackTonemappingMode => 'Tilstand for tone mapping';

  @override
  String get adminPlaybackTonemappingRange => 'Område for tone mapping';

  @override
  String get adminPlaybackTonemappingDesat => 'Afmætning ved tone mapping';

  @override
  String get adminPlaybackTonemappingPeak => 'Spidsværdi for tone mapping';

  @override
  String get adminPlaybackTonemappingParam => 'Parameter for tone mapping';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Lysstyrke for VPP-tone mapping';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Kontrast for VPP-tone mapping';

  @override
  String get adminPlaybackPresetsQuality => 'Forudindstillinger og kvalitet';

  @override
  String get adminPlaybackEncoderPreset => 'Forudindstilling for encoder';

  @override
  String get adminPlaybackH264Crf => 'CRF for H.264-kodning';

  @override
  String get adminPlaybackH265Crf => 'CRF for H.265-kodning (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Deinterlacing-metode';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Fordobl billedhastigheden ved deinterlacing';

  @override
  String get adminPlaybackAudioSection => 'Lyd';

  @override
  String get adminPlaybackEnableAudioVbr => 'Aktivér VBR-kodning af lyd';

  @override
  String get adminPlaybackDownmixBoost => 'Forstærkning ved downmix af lyd';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algoritme til stereo-downmix';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Maksimal størrelse på muxing-kø';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Kodning';

  @override
  String get adminPlaybackEncodingThreads => 'Kodning af tråde';

  @override
  String get adminPlaybackFallbackFont => 'Aktiver reserveskrifttype';

  @override
  String get adminPlaybackFallbackFontPath => 'Alternativ skrifttypesti';

  @override
  String get adminPlaybackStreaming => 'Streaming';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Lydbøger';

  @override
  String get adminResumeMinAudiobookPct =>
      'Minimumsprocent for genoptagelse af lydbog';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Maksimal procentdel for genoptagelse af lydbøger';

  @override
  String get adminStreamingBitrateLimit =>
      'Ekstern klientbithastighedsgrænse (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Lad være tom eller 0 for ubegrænset';

  @override
  String get adminTrickplayHwAccel => 'Aktiver hardwareacceleration';

  @override
  String get adminTrickplayHwEncoding => 'Aktiver hardwarekodning';

  @override
  String get adminTrickplayKeyFrameOnly => 'Aktiver kun udtræk af nøgleramme';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Hurtigere men lavere nøjagtighed';

  @override
  String get adminTrickplayNonBlocking => 'Ikke-blokerende';

  @override
  String get adminTrickplayBlocking => 'Blokering';

  @override
  String get adminTrickplayPriorityHigh => 'Høj';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Over Normal';

  @override
  String get adminTrickplayPriorityNormal => 'Normal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Under Normal';

  @override
  String get adminTrickplayPriorityIdle => 'Ledig';

  @override
  String get adminTrickplayImageSettings => 'Billedindstillinger';

  @override
  String get adminTrickplayInterval => 'Interval (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Hvor ofte skal man fange billeder';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Kommaseparerede pixelbredder (f.eks. 320)';

  @override
  String get adminTrickplayQuality => 'Kvalitet';

  @override
  String get adminTrickplayQScale => 'Kvalitets skala';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Lavere værdier = bedre kvalitet, større filer';

  @override
  String get adminTrickplayJpegQuality => 'JPEG kvalitet';

  @override
  String get adminTrickplayProcessing => 'Forarbejdning';

  @override
  String get adminTasksEmpty => 'Ingen planlagte opgaver fundet';

  @override
  String get adminTasksNoFilterMatch =>
      'Ingen opgaver matcher det aktuelle filter';

  @override
  String get adminTaskCancelling => 'Annullerer...';

  @override
  String get adminTaskRunning => 'Kører...';

  @override
  String get adminTaskNeverRun => 'Løb aldrig';

  @override
  String get adminTaskStop => 'Stop';

  @override
  String get adminRunningTasks => 'Kørende opgaver';

  @override
  String get adminTaskRun => 'Løbe';

  @override
  String get adminTaskDetailLastExecution => 'Sidste henrettelse';

  @override
  String get adminTaskDetailStarted => 'Startede';

  @override
  String get adminTaskDetailEnded => 'Afsluttet';

  @override
  String get adminTaskDetailDuration => 'Varighed';

  @override
  String get adminTaskDetailErrorLabel => 'Fejl:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Dagligt på $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Hver $day på $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Hver $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'Ved opstart af applikation';

  @override
  String get adminTaskTriggerTypeDaily => 'Daglig';

  @override
  String get adminTaskTriggerTypeWeekly => 'Ugentlig';

  @override
  String get adminTaskTriggerTypeInterval => 'På et interval';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interval';

  @override
  String get adminTaskTriggerEveryHour => 'Hver time';

  @override
  String get adminTaskTriggerEvery6Hours => 'Hver 6. time';

  @override
  String get adminTaskTriggerEvery12Hours => 'Hver 12. time';

  @override
  String get adminTaskTriggerEvery24Hours => 'Hver 24 timer';

  @override
  String get adminTaskTriggerEvery2Days => 'Hver 2. dag';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count timer',
      one: '1 time',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Tid';

  @override
  String get adminTaskTriggerNoLimit => 'Ingen grænse';

  @override
  String get adminActivityJustNow => 'Lige nu';

  @override
  String get adminActivityLastHour => 'Sidste time';

  @override
  String get adminActivityToday => 'I dag';

  @override
  String get adminActivityYesterday => 'I går';

  @override
  String get adminActivityOlder => 'Ældre';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d siden';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h siden';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}m siden';
  }

  @override
  String get adminActivityNow => 'nu';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '${hours}t';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '${days}d';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Konfigurer generering af trickplay-billeder til miniaturebilleder for søgeeksempler.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Offentlig HTTPS-port';

  @override
  String get adminNetworkingBaseUrl => 'Basis URL';

  @override
  String get adminNetworkingBaseUrlHint => 'f.eks. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Offentlig HTTP-port';

  @override
  String get adminNetworkingRequireHttps => 'Kræv HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Omdiriger alle fjernforespørgsler til HTTPS. Har ingen effekt, hvis serveren ikke har et gyldigt certifikat.';

  @override
  String get adminNetworkingCertPassword => 'Adgangskode til certifikat';

  @override
  String get adminNetworkingIpSettings => 'IP-indstillinger';

  @override
  String get adminNetworkingEnableIpv4 => 'Aktivér IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Aktivér IPv6';

  @override
  String get adminNetworkingAutoDiscovery => 'Aktivér automatisk portmapping';

  @override
  String get adminNetworkingLocalSubnets => 'LAN-netværk';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Liste over IP-adresser eller CIDR-undernet, adskilt med komma eller linjeskift, som behandles som en del af det lokale netværk.';

  @override
  String get adminNetworkingPublishedUris => 'Publicerede server-URI\'er';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Tilknyt et undernet eller en adresse til en publiceret URL, f.eks. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Certifikatsti';

  @override
  String get adminNetworkingRemoteIpFilter => 'Eksternt IP-filter';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Eksternt IP-filter';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API enhed';

  @override
  String get adminPlaybackAutomatic => '0 = automatisk';

  @override
  String get adminPlaybackTranscodeTempPath => 'Transkodning af temp sti';

  @override
  String get adminPlaybackSegmentDeletion => 'Tillad sletning af segmenter';

  @override
  String get adminPlaybackSegmentKeep => 'Segmenthold (sekunder)';

  @override
  String get adminPlaybackThrottleBuffering => 'Gasspjældbuffring';

  @override
  String get adminPlaybackThrottleDelay =>
      'Forsinkelse for throttling (sekunder)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Tillad udtrækning af undertekster undervejs';

  @override
  String get adminResumeMinPct => 'Minimum cv-procent';

  @override
  String get adminResumeMinPctSubtitle =>
      'Indhold skal afspilles over denne procentdel for at gemme fremskridt';

  @override
  String get adminResumeMaxPct => 'Maksimal genoptagelsesprocent';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Indhold betragtes som fuldt afspillet efter denne procentdel';

  @override
  String get adminResumeMinDuration =>
      'Minimum genoptagelsesvarighed (sekunder)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Elementer, der er kortere end dette, kan ikke genoptages';

  @override
  String get adminTrickplayScanBehavior => 'Scan adfærd';

  @override
  String get adminTrickplayProcessPriority => 'Procesprioritet';

  @override
  String get adminTrickplayTileWidth => 'Flisebredde';

  @override
  String get adminTrickplayTileHeight => 'Flisehøjde';

  @override
  String get adminTrickplayProcessThreads => 'Bearbejd tråde';

  @override
  String get adminTrickplayWidthResolutions => 'Bredde opløsninger';

  @override
  String get adminMetadataDefault => 'Misligholdelse';

  @override
  String get adminMetadataContentTypeUpdated => 'Indholdstype opdateret';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Kunne ikke opdatere indholdstypen: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Tærskel for langsom respons (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Aktivér advarsler om langsomme svar';

  @override
  String get adminGeneralQuickConnect => 'Aktivér Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Stier';

  @override
  String get adminGeneralSectionPerformance => 'Ydeevne';

  @override
  String get adminGeneralCachePath => 'Cache-sti';

  @override
  String get adminGeneralMetadataPath => 'Metadatasti';

  @override
  String get adminGeneralServerName => 'Servernavn';

  @override
  String get adminGeneralDisplayLanguage => 'Foretrukket visningssprog';

  @override
  String get adminSettingsLoadFailed => 'Indstillingerne kunne ikke indlæses';

  @override
  String get adminDiscover => 'Opdage';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Kunne ikke opdatere tilknytninger: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Tidsgrænse: $duration';
  }

  @override
  String get folders => 'Mapper';

  @override
  String get libraries => 'Biblioteker';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay deaktiveret';

  @override
  String get syncPlayDisabledMessage =>
      'Aktiver SyncPlay i Indstillinger for at bruge synkroniseret afspilning.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Serveren understøttes ikke';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay kræver en Jellyfin-server. Den aktuelle server understøtter det ikke.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay gruppe';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay gruppe';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# deltagere',
      one: '# deltager',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignorer vent';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Hold ikke gruppen oppe, mens denne enhed buffer';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Fortsæt lokalt uden at vente på langsomme medlemmer';

  @override
  String get syncPlayRepeat => 'Gentage';

  @override
  String get syncPlayRepeatOne => 'En';

  @override
  String get syncPlayShuffleModeShuffled => 'Blandet';

  @override
  String get syncPlayShuffleModeSorted => 'Sorteret';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Synkroniser den aktuelle afspilningskø';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Udskift gruppekøen med det, der spiller lokalt';

  @override
  String get syncPlayLeaveGroup => 'Forlad gruppen';

  @override
  String get syncPlayGroupQueue => 'Gruppekø';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Vare $index';
  }

  @override
  String get syncPlayPlayNow => 'Spil nu';

  @override
  String get syncPlayCreateNewGroup => 'Opret en ny gruppe';

  @override
  String get syncPlayGroupName => 'Gruppenavn';

  @override
  String get syncPlayDefaultGroupName => 'Min SyncPlay-gruppe';

  @override
  String get syncPlayCreateGroup => 'Opret gruppe';

  @override
  String get syncPlayAvailableGroups => 'Tilgængelige grupper';

  @override
  String get syncPlayNoGroupsAvailable => 'Ingen tilgængelige grupper';

  @override
  String get syncPlayJoinGroupQuestion => 'Vil du deltage i SyncPlay-gruppen?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Tilmelding til en SyncPlay-gruppe kan erstatte din nuværende afspilningskø. Fortsætte?';

  @override
  String get syncPlayJoin => 'Deltag';

  @override
  String get syncPlayStateIdle => 'Ledig';

  @override
  String get syncPlayStateWaiting => 'Venter';

  @override
  String get syncPlayStatePaused => 'Pause';

  @override
  String get syncPlayStatePlaying => 'Spiller';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName sluttede sig til SyncPlay-gruppen';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName venstre SyncPlay gruppen';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay-adgang nægtet';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Du har ikke adgang til et eller flere elementer i denne SyncPlay-gruppe. Bed gruppeejeren om at bekræfte bibliotekstilladelser eller vælge en anden kø.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Synkroniserer afspilning til $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Stemmesøgning er ikke tilgængelig.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Denne video startede ikke';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Denne Dolby Vision-video startede ikke på denne enhed. Prøv igen med en version lavet til denne enhed?';

  @override
  String get retryWithTranscode => 'Afspil kompatibel version';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision understøttes ikke';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Denne enhed kan ikke vise Dolby Vision direkte. Afspil den i HDR10 i stedet, eller afspil en version lavet til denne enhed.';

  @override
  String get rememberMyChoice => 'Husk mit valg';

  @override
  String get playHdr10Fallback => 'Afspil HDR10 fallback';

  @override
  String get requestTranscode => 'Afspil kompatibel version';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# rækker fundet',
      one: '# række fundet',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Se alle';

  @override
  String get noItems => 'Ingen varer';

  @override
  String get switchUser => 'Skift bruger';

  @override
  String get remoteControl => 'Fjernbetjening';

  @override
  String get mediaBarLoading => 'Indlæser mediebjælke...';

  @override
  String get mediaBarError => 'Mediebjælken kunne ikke indlæses';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Forbundet til internettet, men den aktuelle server er ikke tilgængelig.';

  @override
  String get offlineNoInternet =>
      'Du er offline. Kun downloadet indhold er tilgængeligt.';

  @override
  String get offlineFileNotAvailable => 'Filen er ikke tilgængelig';

  @override
  String get offlineSwitchServer => 'Skift server';

  @override
  String get offlineSavedMedia => 'Gemte medier';

  @override
  String get offlineBannerTitle => 'Du er offline';

  @override
  String get offlineBannerSubtitle => 'Viser dine downloads';

  @override
  String get offlineBannerAction => 'Downloads';

  @override
  String get serverUnreachableBannerTitle =>
      'Kan ikke få forbindelse til din server';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Afspiller fra downloads, indtil den er tilbage';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Fjernafspilning';

  @override
  String castControlFailed(String error) {
    return 'Cast-kontrol mislykkedes: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Betjeningselementer';
  }

  @override
  String get castDeviceVolume => 'Enhedsvolumen';

  @override
  String get castVolumeUnavailable => 'Ikke tilgængelig';

  @override
  String castStopKind(String kind) {
    return 'Stop $kind';
  }

  @override
  String get audioLabel => 'Lyd';

  @override
  String get subtitlesLabel => 'Undertekster';

  @override
  String get pinConfirmTitle => 'Bekræft PIN-kode';

  @override
  String get pinSetTitle => 'Indstil pinkode';

  @override
  String get pinEnterTitle => 'Indtast PIN-kode';

  @override
  String get pinReenterToConfirm => 'Indtast din PIN-kode igen for at bekræfte';

  @override
  String pinEnterNDigit(int length) {
    return 'Indtast en $length-cifret pinkode';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Indtast din $length-cifrede pinkode';
  }

  @override
  String get pinIncorrect => 'Forkert pinkode';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'PIN-koder stemmer ikke overens';

  @override
  String get pinForgot => 'Har du glemt PIN-koden?';

  @override
  String get pinClear => 'Ryd';

  @override
  String get pinBackspace => 'Tilbagetast';

  @override
  String get quickConnectAuthorized => 'Quick Connect-anmodning godkendt.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect-koden er ugyldig eller udløbet.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect understøttes ikke på denne server.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Kunne ikke godkende Quick Connect-koden.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect er deaktiveret på denne server.';

  @override
  String get quickConnectForbidden =>
      'Din konto kan ikke godkende denne Quick Connect-anmodning.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect-koden blev ikke fundet. Prøv en ny kode.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect mislykkedes: $message';
  }

  @override
  String get quickConnectEnterCode => 'Indtast kode';

  @override
  String get quickConnectAuthorize => 'Bemyndige';

  @override
  String remoteCommandFailed(String error) {
    return 'Kommando mislykkedes: $error';
  }

  @override
  String get remoteControlTitle => 'Fjernbetjening';

  @override
  String get remoteFailedToLoadSessions => 'Kunne ikke indlæse sessioner';

  @override
  String get remoteNoSessions => 'Ingen kontrollerbare sessioner';

  @override
  String get remoteStartPlayback => 'Start afspilning på en anden enhed';

  @override
  String get unknownUser => 'Ukendt';

  @override
  String get unknownItem => 'Ukendt';

  @override
  String get remoteNothingPlaying => 'Der spilles ikke noget i denne session';

  @override
  String get castingStarted => 'Casting startede på valgt enhed';

  @override
  String castingFailed(String error) {
    return 'Kunne ikke starte casting: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices => 'Ingen tilgængelige fjernafspilningsenheder.';

  @override
  String get noRemoteDevicesIos =>
      'Ingen tilgængelige fjernafspilningsenheder.\n\nPå iOS kan AirPlay-mål være utilgængelige i simulatoren.';

  @override
  String get trackActionPlayNext => 'Spil Næste';

  @override
  String get trackActionAddToQueue => 'Tilføj til kø';

  @override
  String get trackActionAddToPlaylist => 'Tilføj til afspilningsliste';

  @override
  String get trackActionCancelDownload => 'Annuller download';

  @override
  String get trackActionDeleteFromPlaylist => 'Slet fra afspilningsliste';

  @override
  String get trackActionMoveUp => 'Flyt op';

  @override
  String get trackActionMoveDown => 'Flyt ned';

  @override
  String get trackActionRemoveFromFavorites => 'Fjern fra favoritter';

  @override
  String get trackActionAddToFavorites => 'Føj til favoritter';

  @override
  String get trackActionGoToAlbum => 'Gå til Album';

  @override
  String get trackActionGoToArtist => 'Gå til kunstner';

  @override
  String trackActionDownloading(String name) {
    return 'Downloader $name...';
  }

  @override
  String get trackActionDeletedFile => 'Slettet downloadet fil';

  @override
  String get trackActionDeleteFileFailed =>
      'Den downloadede fil kunne ikke slettes';

  @override
  String get shuffleBy => 'Bland ved';

  @override
  String get shuffleSelectLibrary => 'Vælg Bibliotek';

  @override
  String get shuffleSelectGenre => 'Vælg Genre';

  @override
  String get shuffleLibrary => 'Bibliotek';

  @override
  String get shuffleGenre => 'Genre';

  @override
  String get shuffleNoLibraries => 'Ingen kompatible biblioteker tilgængelige.';

  @override
  String get shuffleNoGenres =>
      'Der blev ikke fundet nogen genrer for denne blandetilstand.';

  @override
  String get posterDisplayTitle => 'Vise';

  @override
  String get posterImageType => 'Billedtype';

  @override
  String get imageTypePoster => 'Plakat';

  @override
  String get imageTypeThumbnail => 'Miniaturebillede';

  @override
  String get imageTypeBanner => 'Banner';

  @override
  String get playlistAddFailed => 'Kunne ikke føje til afspilningslisten';

  @override
  String get playlistCreateFailed => 'Kunne ikke oprette afspilningsliste';

  @override
  String get playlistNew => 'Ny afspilningsliste';

  @override
  String get playlistCreate => 'Skabe';

  @override
  String get playlistCreateNew => 'Opret ny afspilningsliste';

  @override
  String get playlistNoneFound => 'Ingen afspilningslister fundet';

  @override
  String get addToPlaylist => 'Tilføj til afspilningsliste';

  @override
  String get lyricsNotAvailable => 'Ingen tilgængelige sangtekster';

  @override
  String get upNext => 'Næste';

  @override
  String get playNext => 'Spil Næste';

  @override
  String get stillWatchingContent =>
      'Afspilningen er blevet sat på pause. Ser du stadig?';

  @override
  String get stillWatchingStop => 'Stop';

  @override
  String get stillWatchingContinue => 'Fortsætte';

  @override
  String skipSegment(String segment) {
    return 'Spring over $segment';
  }

  @override
  String get liveTv => 'Live tv';

  @override
  String get continueWatchingAndNextUp => 'Fortsæt med at se og næste gang';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Downloader $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Downloader $fileName';
  }

  @override
  String get nextEpisode => 'Næste afsnit';

  @override
  String get moreFromThisSeason => 'Mere fra denne sæson';

  @override
  String get playerTooltipPlaybackSpeed => 'Afspilningshastighed';

  @override
  String get playerTooltipCastControls => 'Cast-kontroller';

  @override
  String get playerTooltipPlaybackQuality => 'Bitrate';

  @override
  String get playerTooltipEnterFullscreen => 'Indtast fuldskærm';

  @override
  String get playerTooltipExitFullscreen => 'Afslut fuldskærm';

  @override
  String get playerTooltipFloatOnTop => 'Flyde ovenpå';

  @override
  String get playerTooltipExitFloatOnTop => 'Deaktiver flyder ovenpå';

  @override
  String get playerTooltipLockLandscape => 'Lås landskab';

  @override
  String get playerTooltipUnlockOrientation => 'Tillad rotation';

  @override
  String get playerTooltipPrevious => 'Forrige';

  @override
  String get playerTooltipSeekBack => 'Søg tilbage';

  @override
  String get playerTooltipSeekForward => 'Søg frem';

  @override
  String get contextMenuMarkWatched => 'Marker som set';

  @override
  String get contextMenuMarkUnwatched => 'Markér som uovervåget';

  @override
  String get contextMenuAddToFavorites => 'Føj til favoritter';

  @override
  String get contextMenuRemoveFromFavorites => 'Fjern fra favoritter';

  @override
  String get contextMenuGoToSeries => 'Gå til serie';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Skjul fra Fortsæt med at se';

  @override
  String get contextMenuHideFromNextUp => 'Skjul fra Næste op';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Tilføj til samling';

  @override
  String get settingsAdministrationSubtitle =>
      'Få adgang til serveradministrationspanelet';

  @override
  String get settingsAccountSecurity => 'Konto & Sikkerhed';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Autentificering, PIN-kode og forældrekontrol';

  @override
  String get settingsPersonalization => 'Personalisering';

  @override
  String get settingsPersonalizationSubtitle =>
      'Tema, navigation, startrækker og bibliotekssynlighed';

  @override
  String get settingsDynamicContent => 'Dynamisk indhold';

  @override
  String get settingsDynamicContentSubtitle =>
      'Media Bar og visuelle overlejringer';

  @override
  String get settingsPlaybackSyncplay => 'Afspilning og SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Indstillinger for lyd/video, undertekster, downloads og SyncPlay-kontroller';

  @override
  String get settingsIntegrationsSubtitle =>
      'Synkronisering af indstillinger, Opdage, vurderinger og mere';

  @override
  String get settingsAboutSubtitle =>
      'Appversion, juridiske oplysninger og kreditter';

  @override
  String get settingsAuthenticationSection => 'GODKENDELSE';

  @override
  String get settingsSortServersBy => 'Sorter servere efter';

  @override
  String get settingsLastUsed => 'Sidst brugt';

  @override
  String get settingsAlphabetical => 'Alfabetisk';

  @override
  String get settingsConnectionSection => 'FORBINDELSE';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Tillad selvsignerede certifikater';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Stol på servere, der bruger selvsignerede TLS-certifikater eller certifikater fra en privat CA. Aktivér kun for servere, du selv kontrollerer. Dette deaktiverer certifikatvalidering for alle forbindelser.';

  @override
  String get settingsAllowSelfSignedCertsPinnedSubtitle =>
      'Trust your own servers\' certificates. Moon TV remembers each server\'s certificate the first time it connects and asks you if it ever changes. Every other connection is still checked as usual.';

  @override
  String get certificateChangedTitle =>
      'This server\'s certificate has changed';

  @override
  String certificateChangedBody(String host) {
    return 'Moon TV remembered the certificate $host used before. It is now using a different one, so Moon TV has stopped connecting to it. If you replaced the certificate yourself, trust the new one. If you did not, someone may be pretending to be your server: choose Not now.';
  }

  @override
  String get certificateChangedTrust => 'Trust the new certificate';

  @override
  String get certificateChangedNotNow => 'Not now';

  @override
  String get settingsPrivacyAndSafetySection => 'FORTROLIGHED OG SIKKERHED';

  @override
  String get settingsBlockedRatings => 'Blokerede vurderinger';

  @override
  String get settingsGeneralStyle => 'Generel stil';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Temaaccenter, baggrunde, sete indikatorer og temamusik';

  @override
  String get settingsDetailsScreen => 'Detaljeskærm';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Stil, baggrundssløring og faneadfærd';

  @override
  String get settingsHomePage => 'Hjemmeside';

  @override
  String get settingsHomePageSubtitle =>
      'Sektioner, billedtyper, overlejringer og medieforhåndsvisninger';

  @override
  String get settingsLibrariesSubtitle =>
      'Biblioteksynlighed, mappevisning og multiserveradfærd';

  @override
  String get settingsTwentyFourHourClock => '24-timers ur';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Brug 24-timers tidsformatering, uanset hvor uret vises';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Vis blandeknappen i navigationslinjen';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Vis genreknappen i navigationslinjen';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Vis knappen Favoritter i navigationslinjen';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Vis biblioteksknappen i navigationslinjen';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Vis Opdage-knappen i navigationslinjen';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Vis altid tekstetiketter i den øverste navigationslinje';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Skift startsidesynlighed pr. bibliotek. Genstart Moon TV for at ændringerne træder i kraft.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Mediebar og lokale forhåndsvisninger';

  @override
  String get settingsVisualOverlays => 'Visuelle overlejringer';

  @override
  String get settingsSeasonalSurprise => 'Sæsonbestemt overraskelse';

  @override
  String get settingsMetadataAndRatings => 'Metadata og vurderinger';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase driver integrationer på serversiden, herunder yderligere vurderingskilder, anmodninger via Opdage og synkroniserede præferencer.';

  @override
  String get settingsOfflineDownloads => 'Offline downloads';

  @override
  String get useNativeEmulator => 'Native Emulation';

  @override
  String get useNativeEmulatorSubtitle =>
      'Play games in the app\'s own built-in game player instead of the one that runs in a web page.';

  @override
  String get emulatorCores => 'Emulator Cores';

  @override
  String get emulatorCoresSubtitle => 'Download systems to play games natively';

  @override
  String get emulatorCoresDescription =>
      'Choose which systems to install. Cores are provided by the libretro project and let games run natively instead of in a browser view.';

  @override
  String get emulatorCoreDownloading => 'Downloading';

  @override
  String get emulatorCoreUnavailable => 'Not available for this device';

  @override
  String get emulatorCoreDownloadFailed =>
      'Could not download the core. Check your connection and try again.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Reset $system settings to defaults';
  }

  @override
  String get emulatorCoreSettingsReset => 'Settings reset to defaults.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Could not reset settings. Check your connection and try again.';

  @override
  String get downloadedGames => 'Downloaded Games';

  @override
  String get downloadedGamesSubtitle => 'Free up space used by game files';

  @override
  String get downloadedGamesDescription =>
      'Games are copied to this device before they play. Remove the ones you have finished to free up space. Saves are kept on the server and are not deleted.';

  @override
  String get downloadedGamesEmpty =>
      'No games have been downloaded to this device yet.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count games, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Remove All';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Remove $title from this device? It will download again the next time you play it.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Remove all downloaded games from this device? They will download again the next time you play them.';

  @override
  String get settingsHigh => 'Høj';

  @override
  String get settingsLow => 'Lav';

  @override
  String get settingsCustomPath => 'Brugerdefineret sti';

  @override
  String get settingsEnterDownloadFolderPath => 'Indtast download-mappestien';

  @override
  String get settingsConcurrentDownloads => 'Samtidige downloads';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maksimalt antal elementer at downloade på én gang.';

  @override
  String get settingsAppInfo => 'APPOPLYSNINGER';

  @override
  String get settingsJoinDiscord => 'Tilmeld dig Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Chat med fællesskabet';

  @override
  String get settingsJoinTheDiscord => 'Deltag i Discord';

  @override
  String get settingsSupportMoonfin => 'Støt Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Doner en kop kaffe til udvikleren';

  @override
  String get settingsLegal => 'JURIDISK';

  @override
  String get settingsLicenses => 'Licenser';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Open source-licensmeddelelser';

  @override
  String get settingsPrivacyPolicy => 'Privatlivspolitik';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Hvordan Moon TV håndterer dine data';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Se efter opdateringer';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Se efter den seneste Moon TV-udgivelse';

  @override
  String get settingsPoweredByFlutter => 'Drevet af Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# licensmeddelelser',
      one: '# licensmeddelelse',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter => 'Bland indholdstypefilter';

  @override
  String get settingsVideoPlaybackPreferences =>
      'Præferencer for videoafspilning';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Indstillinger for kernevideomotor og streamingkvalitet';

  @override
  String get settingsAudioPreferences => 'Lydpræferencer';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Muligheder for lydspor, behandling og passthrough';

  @override
  String get settingsAutomationAndQueue => 'Automatisering & kø';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automatisk afspilning og sekventering';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Downloadkvalitet, lagergrænser og køstørrelse';

  @override
  String get settingsSyncplaySubtitle =>
      'Synkroniseringslogik til gruppesessioner';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Specialiserede afspillerfunktioner. Brug med forsigtighed, da nogle muligheder kan forårsage afspilningsproblemer';

  @override
  String get settingsSkipIntrosAndOutros => 'Springe introer og outros over?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Nedtælling for mediesegment';

  @override
  String get settingsProgressBar => 'Statuslinje';

  @override
  String get settingsTimer => 'Timer';

  @override
  String get settingsBoth => 'Begge';

  @override
  String get settingsNone => 'Ingen';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Spørg bruger';

  @override
  String get settingsSkip => 'Springe';

  @override
  String get settingsDoNothing => 'Gør ingenting';

  @override
  String get settingsMaxBitrateDescription =>
      'Begræns streaming-bithastigheden. Alt derover bliver konverteret, så det passer.';

  @override
  String get settingsMaxResolutionDescription =>
      'Begræns den maksimale opløsning, som afspilleren vil anmode om. Alt i højere opløsning bliver konverteret ned til den.';

  @override
  String get settingsPlayerZoomDescription =>
      'Hvordan video skal skaleres, så den passer til skærmen.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Afspilningsmotor (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Vælg standardafspilningsmotoren på Android TV-enheder. Ændringer gælder for den næste afspilningssession.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (anbefales)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (forældet)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision-reserve';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Adfærd for Dolby Vision-titler på enheder uden Dolby Vision-afkodning.';

  @override
  String get settingsAskEachTime => 'Spørg hver gang';

  @override
  String get settingsPreferHdr10Fallback => 'Foretrækker HDR10 fallback';

  @override
  String get settingsPreferServerTranscode => 'Foretræk en kompatibel version';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 Direkte afspilning';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Styrer, om Dolby Vision-profil 7-streams med forbedringslag skal dirigere afspilning.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto (AFKTKRT aktiveret)';

  @override
  String get settingsEnabledOnThisDevice => 'Aktiveret på denne enhed';

  @override
  String get settingsDisabledPreferTranscode =>
      'Deaktiveret (foretrækker omkodning)';

  @override
  String get settingsResumeRewindDescription =>
      'Når du genoptager afspilningen (fra Fortsæt med at se eller en side med medieelementer), hvor mange sekunder skal der spoles tilbage?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Når du genoptager afspilningen efter at have trykket på pauseknappen, hvor mange sekunder skal der så spoles tilbage?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Hvor mange sekunder der skal springes tilbage efter at have trykket på tilbagespolingsknappen.';

  @override
  String get settingsOneSecond => '1 sekund';

  @override
  String get settingsThreeSeconds => '3 sekunder';

  @override
  String get settingsFortyFiveSeconds => '45 sekunder';

  @override
  String get settingsSixtySeconds => '60 sekunder';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Hvor mange sekunder der skal springes frem efter at have trykket på hurtig frem-knappen.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 til ekstern dekoder';

  @override
  String get settingsCinemaMode => 'Biograftilstand';

  @override
  String get settingsCinemaModeSubtitle => 'Spil trailere før en hovedfunktion';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Udvidet viser et fuldt kort med episodeillustrationer og beskrivelse. Minimal viser en kompakt nedtællingsoverlejring. Deaktiveret skjuler prompten helt.';

  @override
  String get settingsShort => 'Kort';

  @override
  String get settingsLong => 'Lang';

  @override
  String get settingsVeryLong => 'Meget lang';

  @override
  String get settingsVideoStartDelay => 'Forsinket videostart';

  @override
  String get nextUpTimeoutNoCountdown => 'No countdown';

  @override
  String get settingsVideoStartDelaySubtitle =>
      'A film or episode waits this long before it starts, so a TV or sound system that is still switching on does not miss the opening. Live TV and music start at once.';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Direkte direkte tv';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Aktiver direkte afspilning til live-tv';

  @override
  String get sharperPicture => 'Sharper picture';

  @override
  String get sharperPictureDescription =>
      'Makes lower-resolution channels and recordings look sharper when this Apple TV can';

  @override
  String get sharperPictureAutomatic => 'Automatic';

  @override
  String get sharperPictureAutomaticDetail =>
      'Sharpens lower-resolution channels and recordings when this Apple TV can. If the picture cannot keep up, it goes back to normal for the rest of that program.';

  @override
  String get sharperPictureOffDetail => 'Plays every picture as it comes.';

  @override
  String sharperPictureLineOn(String factor) {
    return 'Sharper picture: On ($factor)';
  }

  @override
  String get sharperPictureLineOffSetting =>
      'Sharper picture: Off (switched off in Settings)';

  @override
  String get sharperPictureLineOffAlreadySharp =>
      'Sharper picture: Off (this channel is already sharp)';

  @override
  String get sharperPictureLineOffAppleTv =>
      'Sharper picture: Off (not available on this Apple TV)';

  @override
  String get sharperPictureLineOffKind =>
      'Sharper picture: Off (not available for this kind of video)';

  @override
  String get sharperPictureLineOffKeepUp =>
      'Sharper picture: Off (this Apple TV could not keep up)';

  @override
  String get sharperPictureLineOffStopped =>
      'Sharper picture: Off (it stopped working on this program)';

  @override
  String get sharperPictureLineOff => 'Sharper picture: Off';

  @override
  String get settingsOpenGroups => 'Åbne grupper';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Opret, deltag eller administrer SyncPlay-grupper';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay aktiveret';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Aktiver gruppevisningsfunktioner';

  @override
  String get settingsSyncplayButton => 'SyncPlay-knap';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Vis knappen SyncPlay på navigationslinjen';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Avanceret korrektion';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Aktiver finkornet synkroniseringslogik';

  @override
  String get settingsSyncplaySyncCorrection => 'Synkroniseringskorrektion';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Juster automatisk afspilning for at forblive synkroniseret';

  @override
  String get settingsSyncplaySpeedToSync => 'Hastighed til synkronisering';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Brug justering af afspilningshastighed til at synkronisere';

  @override
  String get settingsSyncplaySkipToSync => 'Spring til synkronisering';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Brug søge til at synkronisere';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Minimum hastighedsforsinkelse';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Maksimal hastighedsforsinkelse';

  @override
  String get settingsSyncplaySpeedDuration => 'Hastighed Varighed';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Minimum Spring Delay';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Ekstra Offset';

  @override
  String get onNow => 'På nu';

  @override
  String get collections => 'Samlinger';

  @override
  String get lastPlayed => 'Sidst spillet';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Seneste $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Nyligt udgivet i $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Autoplay næste afsnit';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Afspil automatisk næste afsnit, når det er tilgængeligt.';

  @override
  String get skipSilenceTitle => 'Spring stilheden over';

  @override
  String get skipSilenceSubtitle =>
      'Spring automatisk tavse lydsegmenter over, når det understøttes af streamen.';

  @override
  String get allowExternalAudioEffectsTitle => 'Tillad eksterne lydeffekter';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Tillad equalizer- og effektapps (f.eks. Wavelet) at knytte til Media3 afspilningssessioner.';

  @override
  String get disableTunnelingTitle => 'Deaktiver tunneling';

  @override
  String get disableTunnelingSubtitle =>
      'Tving ikke-tunneleret afspilning. Nyttig på enheder med tunnellyd/video-afbrydelser.';

  @override
  String get enableTunnelingTitle => 'Aktivér tunneling';

  @override
  String get enableTunnelingSubtitle =>
      'Avanceret. Sender lyd og video gennem en koblet hardwaresti. Slået fra som standard, fordi det giver udfald i lyd og video på nogle enheder.';

  @override
  String get mapDolbyVisionP7Title => 'Kort Dolby Vision profil 7 til HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Afspil Dolby Vision profil 7-streams som HDR10-kompatibel HEVC på ikke-DV-enheder.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Brug indlejrede undertekststile';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Anvend farver, skrifttyper og positionering indlejret i undertekstsporet. Deaktiver for at bruge dine præferencer for billedtekststil i stedet.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Brug indlejrede undertekstskriftstørrelser';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Anvend tip til skriftstørrelse, der er indlejret i undertekstsporet. Deaktiver for at bruge undertekststørrelsen fra dine stilpræferencer.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Vis mediedetaljer';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Vis detaljer om det valgte emne øverst på bibliotekssider.';

  @override
  String get hideBackdropsInLibraries =>
      'Skjul baggrundsbilleder, mens du browser?';

  @override
  String get useDetailedSubHeadings => 'Brug detaljerede underoverskrifter';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Vis detaljeret eller minimal underrække på bibliotekssider.';

  @override
  String get savedThemesDeleteDialogTitle => 'Vil du slette gemt tema?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Vil du fjerne \"$themeName\" fra denne enheds cache?';
  }

  @override
  String get themeStore => 'Temabutik';

  @override
  String get themeStoreSubtitle => 'Gennemse og gem temaer fra fællesskabet';

  @override
  String get themeStoreDescription =>
      'Gem et tema for at bruge det ligesom dine andre gemte temaer.';

  @override
  String get themeStoreEmpty => 'Der er ingen temaer tilgængelige lige nu.';

  @override
  String get themeStoreLoadFailed =>
      'Temabutikken kunne ikke indlæses. Tjek din forbindelse, og prøv igen.';

  @override
  String get themeStoreSave => 'Gem';

  @override
  String get themeStoreSaveAndApply => 'Gem og anvend';

  @override
  String get themeStoreSaved => 'Gemt';

  @override
  String get themeStoreInvalidMessage => 'Dette tema kunne ikke indlæses.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" er gemt.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Slettet \"$themeName\" fra denne enhed.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Kunne ikke slette \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Gemte temaer';

  @override
  String get savedThemesDescription =>
      'Dette er temaer, der er downloadet fra den aktuelle server. Sletning fjerner kun denne lokale kopi.';

  @override
  String get savedThemesEmpty =>
      'Der blev ikke fundet nogen gemte temaer for denne server.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Aktiv i øjeblikket';
  }

  @override
  String get savedThemesDeleteTooltip => 'Slet gemt tema';

  @override
  String get savedThemesManageSubtitle =>
      'Administrer de temaer, der er downloadet til denne enhed';

  @override
  String get themeEditor => 'Tema redaktør';

  @override
  String get themeEditorSubtitle => 'Åbn Moonfin Theme Editor i din browser';

  @override
  String get homeScreen => 'Startskærm';

  @override
  String get bottomBar => 'Nederste bjælke';

  @override
  String get homeRowsStyleClassic => 'Klassisk';

  @override
  String get homeRowsStyleModern => 'Moderne';

  @override
  String get homeRowsSection => 'Hjemmerækker';

  @override
  String get homeRowDisplay => 'Visning af rækker på startskærmen';

  @override
  String get homeRowSections => 'Sektioner på startskærmen';

  @override
  String get homeRowToggles => 'Til/fra for rækker på startskærmen';

  @override
  String get homeRowTogglesSubtitle =>
      'Aktivér eller deaktivér biblioteksbaserede rækkekategorier på startskærmen';

  @override
  String get homeRowTogglesDescription =>
      'Aktivér følgende kontakter for at vise rækkerne i startskærmens sektioner.';

  @override
  String get rowsType => 'Rækketype';

  @override
  String get rowsTypeDescription =>
      'Classic beholder billedtype og infooverlejring pr. række. Moderne bruger portræt-til-bagtæppe rækker.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Vis favoritrækker';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Vis favoritfilm, -serier og andre favoritrækker i hjemmesektioner.';

  @override
  String get favoritesRowSorting => 'Sortering af favoritrækker';

  @override
  String get favoritesRowSortingDescription =>
      'Sorter favoritrækker efter tilføjet dato, udgivelsesdato, alfabetisk og mere.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Vis samlingsrækker';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Vis samlingsrækker i startsektioner.';

  @override
  String get collectionsRowSorting => 'Sortering af samlinger';

  @override
  String get collectionsRowSortingDescription =>
      'Sorter samlingsrækker efter tilføjet dato, udgivelsesdato, alfabetisk og mere.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Vis genrerrækker';

  @override
  String get displayGenresRowsSubtitle => 'Vis genrerrækker i startsektioner.';

  @override
  String get genresRowSorting => 'Genrer Rækkesortering';

  @override
  String get genresRowSortingDescription =>
      'Sorter genrerrækker efter tilføjet dato, udgivelsesdato, alfabetisk og mere.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Genrer Rækkeelementer';

  @override
  String get genresRowItemsDescription =>
      'Vis film, serier eller begge i genrerækker.';

  @override
  String get displayStudiosRows => 'Display Studio Row';

  @override
  String get displayStudiosRowsSubtitle => 'Show Studio row in Home Sections.';

  @override
  String get studiosRowSorting => 'Studio Row Sorting';

  @override
  String get studiosRowSortingDescription =>
      'Studio row by name, recently added, and more.';

  @override
  String get studiosRowSortOrderDescription =>
      'Choose Ascending or Descending sort order.';

  @override
  String get selectStudiosToInclude => 'Select Studios to Include';

  @override
  String get selectStudiosToIncludeDescription =>
      'Select which studios should be included on the home row.';

  @override
  String get selectAllStudios => 'Select All';

  @override
  String get deselectAllStudios => 'Deselect All';

  @override
  String get tvStudiosFilter => 'TV Studios';

  @override
  String get movieStudiosFilter => 'Movie Studios';

  @override
  String get selectedStudiosFilter => 'Selected Studios';

  @override
  String get unselectedStudiosFilter => 'Unselected Studios';

  @override
  String get filtersHeader => 'Filters';

  @override
  String get showHeader => 'Show';

  @override
  String get displayPlaylistsRows => 'Vis afspilningslisterækker';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Vis afspilningslisterækker i startskærmens sektioner.';

  @override
  String get playlistsRowSorting => 'Sortering af afspilningslisterækker';

  @override
  String get playlistsRowSortingDescription =>
      'Sortér afspilningslisterækker efter tilføjelsesdato, udgivelsesdato, alfabetisk og mere.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Vis lydrækker';

  @override
  String get displayAudioRowsSubtitle =>
      'Vis lydrækker i startskærmens sektioner.';

  @override
  String get audioRowsSorting => 'Sortering af lydrækker';

  @override
  String get audioRowsSortingDescription =>
      'Sortér lydrækker efter tilføjelsesdato, udgivelsesdato, alfabetisk og mere.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Lydafspilningslister';

  @override
  String get appearance => 'Udseende';

  @override
  String get layout => 'Layout';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Tastatur';

  @override
  String get navButtons => 'Knapper';

  @override
  String get rendering => 'Gengivelse';

  @override
  String get mpvConfiguration => 'MPV-konfiguration';

  @override
  String get cardSize => 'Kortstørrelse';

  @override
  String get externalPlayerApp => 'Ekstern afspiller app';

  @override
  String get externalPlayerAppDescription =>
      'Vælg en ekstern afspiller for at aktivere afspilning ved langt tryk';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Vis appvælgeren, når afspilningen starter.';

  @override
  String get loadingInstalledPlayers => 'Indlæser installerede afspillere...';

  @override
  String get connection => 'Forbindelse';

  @override
  String get audioTranscodeTarget => 'Lydtranskodningsmål';

  @override
  String get passthrough => 'Gennemløb';

  @override
  String get supportedOnThisDevice => 'Understøttet på denne enhed';

  @override
  String get notSupportedOnThisDevice => 'Ikke understøttet på denne enhed';

  @override
  String get mediaPlayerBehavior => 'Medieafspillerens opførsel';

  @override
  String get playbackEnhancements => 'Afspilningsforbedringer';

  @override
  String get alwaysOn => 'Altid tændt.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Erstat Skip Outro med Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Vis Next Up-overlejringen i stedet for knappen Spring Outro over.';

  @override
  String get playerRouting => 'Spillerruting';

  @override
  String get preferSoftwareDecoders => 'Foretrækker softwaredekodere';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Brug FFmpeg (lyd) og libgav1 (AV1) før hardwaredekodere. Deaktiver, hvis HDMI-lydgennemstrømningen bryder.';

  @override
  String get useExternalPlayer => 'Brug ekstern afspiller';

  @override
  String get useExternalPlayerSubtitle =>
      'Åbn videoafspilning i din valgte eksterne app på Android TV.';

  @override
  String get automaticQueuing => 'Automatisk kø';

  @override
  String get preferSdhSubtitles => 'Foretrækker SDH undertekster';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Prioriter SDH/CC-undertekstspor ved automatisk valg.';

  @override
  String get webDiagnostics => 'Webdiagnostik';

  @override
  String get webDiagnosticsTitle => 'Moon TV Webdiagnostik';

  @override
  String get webDiagnosticsIntro =>
      'Brug denne side til at diagnosticere problemer med browserforbindelse (CORS, blandet indhold og indstillinger for opdagelse).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Detekteret blandet indholdsfejl';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Detekteret CORS/Preflight-fejl';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV registrerede en HTTPS-side, der forsøgte at kalde en HTTP-server-URL. Browsere blokerer denne anmodning, før den når din server.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV har registreret en anmodningsfejl på browserniveau, der almindeligvis er forårsaget af manglende CORS eller preflight-headers på medieserveren.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Mål-URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detaljer: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Aktuel Runtime-kontekst';

  @override
  String get webDiagnosticsOrigin => 'Oprindelse';

  @override
  String get webDiagnosticsScheme => 'Ordning';

  @override
  String get webDiagnosticsPluginMode => 'Plugin-tilstand';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC-scanning';

  @override
  String get webDiagnosticsForcedServerUrl => 'Tvunget server-URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Standard server-URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL til discovery-proxy';

  @override
  String get notConfigured => 'ikke konfigureret';

  @override
  String get webDiagnosticsMixedContent => 'Blandet indhold';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Denne side indlæses via HTTPS, men en eller flere konfigurerede URL\'er er HTTP. Browsere blokerer HTTPS-sider fra at kalde HTTP API\'er.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Fix: server din medieserver eller proxy-slutpunkt via HTTPS, eller indlæs kun Moon TV over HTTP på betroede lokale netværk.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Ingen åbenlys konfiguration af blandet indhold fundet fra aktuelle runtime-indstillinger.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS tjekliste';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Tillad browserens oprindelse i Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Inkluder autorisation, X-Emby-Authorization og X-Emby-Token i Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Eksponer Content-Range og Accept-Ranges for streaming og søgeadfærd.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Returner 204 til OPTIONS preflight-anmodninger.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Eksempel på overskriftsstykke (nginx-stil)';

  @override
  String get note => 'Bemærk';

  @override
  String get webDiagnosticsNonWebNote =>
      'Denne diagnosticeringsrute er beregnet til webbuilds. Hvis du ser dette på en anden platform, gælder disse kontroller muligvis ikke.';

  @override
  String get backToServerSelect => 'Tilbage til server Vælg';

  @override
  String get signOutAllUsers => 'Log ud af alle brugere';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Mikrofontilladelse afvises permanent. Aktiver det i systemindstillinger.';

  @override
  String get voiceSearchPermissionRequired =>
      'Mikrofontilladelse er påkrævet for stemmesøgning.';

  @override
  String get voiceSearchNoMatch => 'Fangede det ikke. Prøv igen.';

  @override
  String get voiceSearchNoSpeechDetected => 'Ingen tale registreret.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofon fejl.';

  @override
  String get voiceSearchNeedsInternet => 'Stemmesøgning kræver internet.';

  @override
  String get voiceSearchServiceBusy => 'Taletjenesten er optaget. Prøv igen.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Mikrofontilladelse afvises permanent.';

  @override
  String get microphonePermissionDenied => 'Mikrofontilladelse er nægtet.';

  @override
  String get speechRecognitionUnavailable =>
      'Talegenkendelse er ikke tilgængelig på denne enhed.';

  @override
  String get openIosRoutePicker => 'Åbn iOS-rutevælgeren';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay rutevælger er ikke tilgængelig på denne enhed.';

  @override
  String get videos => 'Videoer';

  @override
  String get trailers => 'Trailere';

  @override
  String get programs => 'Programmer';

  @override
  String get songs => 'Sange';

  @override
  String get photoAlbums => 'Fotoalbum';

  @override
  String get photos => 'Fotos';

  @override
  String get people => 'Mennesker';

  @override
  String get recentlyReleasedEpisodes => 'Nyligt udgivne afsnit';

  @override
  String get watchAgain => 'Se igen';

  @override
  String get guestAppearances => 'Gæsteoptræden';

  @override
  String get appearancesSeerr => 'Optrædener';

  @override
  String get crewContributionsSeerr => 'Crewets bidrag';

  @override
  String get watchWithGroup => 'Se med gruppen';

  @override
  String get errors => 'Fejl';

  @override
  String get warnings => 'Advarsler';

  @override
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Åbn i browser';

  @override
  String get embeddedBrowserNotAvailable =>
      'Integreret browser er ikke tilgængelig på denne platform.';

  @override
  String get adminRestartServerConfirmation =>
      'Er du sikker på, at du vil genstarte serveren?';

  @override
  String get adminShutdownServerConfirmation =>
      'Er du sikker på, at du vil lukke serveren ned? Du skal genstarte den manuelt.';

  @override
  String get internal => 'Indre';

  @override
  String get idle => 'Ledig';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Ingen brugere fundet';

  @override
  String get adminNoUsersMatchSearch => 'Ingen brugere matcher din søgning';

  @override
  String get adminNoDevicesFound => 'Ingen enheder fundet';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Ingen enheder matcher de aktuelle filtre';

  @override
  String get passwordSet => 'Adgangskode indstillet';

  @override
  String get noPasswordConfigured => 'Ingen adgangskode konfigureret';

  @override
  String get remoteAccess => 'Fjernadgang';

  @override
  String get localOnly => 'Kun lokalt';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Medieanalyse kunne ikke indlæses';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Kombineret analyse på tværs af alle mediebiblioteker.';

  @override
  String get analyticsTopArtists => 'Top kunstnere';

  @override
  String get analyticsTopAuthors => 'Topforfattere';

  @override
  String get analyticsTopContributors => 'Topbidragydere';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biblioteker',
      one: '1 bibliotek',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Ingen indekserede medietotaler er tilgængelige for dette valg endnu.';

  @override
  String get analyticsLibraryDetails => 'Bibliotek detaljer';

  @override
  String get analyticsLibraryBreakdown => 'Bibliotekets opdeling';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Ingen biblioteker er tilgængelige.';

  @override
  String get adminServerAdministrationTitle => 'Server administration';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Billedcache';

  @override
  String get adminServerPathCache => 'Cache';

  @override
  String get adminServerPathLogs => 'Logfiler';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Omkode';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Ingen serverstier returneret af denne server.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% brugt';
  }

  @override
  String get userActivity => 'Brugeraktivitet';

  @override
  String get systemEvents => 'Systemhændelser';

  @override
  String get needsAttention => 'Har brug for opmærksomhed';

  @override
  String get adminDrawerSectionServer => 'Server';

  @override
  String get adminDrawerSectionPlayback => 'Afspilning';

  @override
  String get adminDrawerSectionDevices => 'Enheder';

  @override
  String get adminDrawerSectionAdvanced => 'Fremskreden';

  @override
  String get adminDrawerSectionPlugins => 'Plugins';

  @override
  String get adminDrawerSectionLiveTv => 'Live tv';

  @override
  String get homeVideos => 'Hjemmevideoer';

  @override
  String get mixedContent => 'Blandet indhold';

  @override
  String get homeVideosAndPhotos => 'Hjemmevideoer og billeder';

  @override
  String get mixedMoviesAndShows => 'Blandede film og serier';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Ingen optagelser fundet';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Ingen billedsider fundet i .$extension-arkivet.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Integreret renderer mislykkedes ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB-gengivelse mislykkedes ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Manglende lokal fil til læser: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status mens du åbner bogdata fra $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Intet læsbart bogslutpunkt tilgængeligt';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Ikke-understøttet tegneseriearkivformat: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR-ekstraktionsplugin er ikke tilgængeligt på denne platform.';

  @override
  String get cbrNotSupportedOnThisDevice =>
      'This comic is a RAR archive (CBR), which this device cannot open. Comics saved as CBZ, CB7 or CBT open here.';

  @override
  String get cbrNotSupportedNoCb7 =>
      'This comic is a RAR archive (CBR), which this device cannot open. Comics saved as CBZ or CBT open here.';

  @override
  String get cb7NotSupportedOnThisDevice =>
      'This comic is a 7z archive (CB7), which this device cannot open. Comics saved as CBZ or CBT open here.';

  @override
  String get failedToExtractCbrArchive => 'Kunne ikke udtrække .cbr-arkivet.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7-ekstraktion er ikke tilgængelig på denne platform.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7 ekstraktionsplugin er ikke tilgængelig på denne platform.';

  @override
  String get closeGenrePanel => 'Luk genrepanelet';

  @override
  String get loadingShuffle => 'Indlæser shuffle...';

  @override
  String get libraryShuffleLabel => 'BLAND BIBLIOTEK';

  @override
  String get randomShuffleLabel => 'BLAND TILFÆLDIGT';

  @override
  String get genresShuffleLabel => 'BLAND GENRER';

  @override
  String get autoHdrSwitching => 'Automatisk HDR-skift';

  @override
  String get autoHdrSwitchingDescription =>
      'Aktiver automatisk HDR for HDR-videoafspilning og gendan visningstilstand ved afslutning.';

  @override
  String get whenFullscreen => 'Når fuldskærm';

  @override
  String get changeArtwork => 'Skift grafik';

  @override
  String get missing => 'Mangler';

  @override
  String get transcodingLimits => 'Omkodningsgrænser';

  @override
  String get clearAllArtworkButton => 'Ryd al grafik?';

  @override
  String get clearAllArtworkWarning =>
      'Er du sikker på, at du vil rydde al downloadet grafik?';

  @override
  String get confirmClear => 'Bekræft rydning';

  @override
  String confirmClearMessage(String itemType) {
    return 'Er du sikker på, at du vil rydde dette billede ($itemType)?';
  }

  @override
  String get uploadButton => 'Upload?';

  @override
  String get resolutionLabel => 'Opløsning: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Vis kun grafik på grænsefladens sprog';

  @override
  String get confirmClearAll => 'Bekræft rydning af alt';

  @override
  String get imageUploadSuccess => 'Billedet blev uploadet!';

  @override
  String imageUploadFailed(String error) {
    return 'Billedet kunne ikke uploades: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Billedet kunne ikke anvendes: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Billedet kunne ikke slettes: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Al grafik kunne ikke ryddes: $error';
  }

  @override
  String get yes => 'Ja';

  @override
  String get posterCategory => 'Plakat';

  @override
  String get backdropsCategory => 'Baggrundsbilleder';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Miniature';

  @override
  String get artCategory => 'Grafik';

  @override
  String get discArtCategory => 'Diskgrafik';

  @override
  String get screenshotCategory => 'Skærmbillede';

  @override
  String get boxCoverCategory => 'Coverforside';

  @override
  String get boxRearCoverCategory => 'Coverbagside';

  @override
  String get menuArtCategory => 'Menugrafik';

  @override
  String get confirmItemPoster => 'plakat';

  @override
  String get confirmItemBackdrop => 'baggrundsbillede';

  @override
  String get confirmItemBanner => 'banner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'miniature';

  @override
  String get confirmItemArt => 'grafik';

  @override
  String get confirmItemDiscArt => 'diskgrafik';

  @override
  String get confirmItemScreenshot => 'skærmbillede';

  @override
  String get confirmItemBoxCover => 'coverforside';

  @override
  String get confirmItemBoxRearCover => 'coverbagside';

  @override
  String get confirmItemMenuArt => 'menugrafik';

  @override
  String get resolutionAll => 'Alle';

  @override
  String get resolutionHigh => 'Høj (1080p+)';

  @override
  String get resolutionMedium => 'Mellem (720p)';

  @override
  String get resolutionLow => 'Lav (<720p)';

  @override
  String get sources => 'Kilder';

  @override
  String get audiobookChapters => 'Kapitler';

  @override
  String get audiobookBookmarks => 'Bogmærker';

  @override
  String get audiobookNotes => 'Noter';

  @override
  String get audiobookQueue => 'Kø';

  @override
  String get audiobookTimeline => 'Tidslinje';

  @override
  String get audiobookTimelineEmpty => 'Tidslinjen er tom';

  @override
  String get audiobookFocusedTimeline => 'Fokuseret tidslinje';

  @override
  String get audiobookExportBookmarks => 'Eksportér bogmærker';

  @override
  String get audiobookExportNotes => 'Eksportér noter';

  @override
  String get audiobookExportAll => 'Eksportér alt';

  @override
  String audiobookExportSuccess(String path) {
    return 'Eksporteret til $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Eksport mislykkedes: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Sangtekster';

  @override
  String get audiobookAddBookmark => 'Tilføj bogmærke';

  @override
  String get audiobookAddNote => 'Tilføj note';

  @override
  String get audiobookEditNote => 'Redigér note';

  @override
  String get audiobookNoteHint => 'Skriv en note til dette tidspunkt';

  @override
  String get audiobookSleepTimer => 'Sleep-timer';

  @override
  String get audiobookSleepOff => 'Fra';

  @override
  String get audiobookSleepEndOfChapter => 'Slut på kapitlet';

  @override
  String get audiobookSleepCustom => 'Tilpasset';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining tilbage';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Afspilningshastighed';

  @override
  String get audiobookRemainingTime => 'Tilbage';

  @override
  String get audiobookElapsedTime => 'Forløbet';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Tilbage ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Frem ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Forrige kapitel';

  @override
  String get audiobookNextChapter => 'Næste kapitel';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Kapitel $current af $total';
  }

  @override
  String get audiobookNoChapters => 'Ingen kapitler';

  @override
  String get audiobookNoBookmarks => 'Ingen bogmærker endnu';

  @override
  String get audiobookNoNotes => 'Ingen noter endnu';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Bogmærke tilføjet ved $position';
  }

  @override
  String get audiobookSpeedReset => 'Nulstil til 1,0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Gem';

  @override
  String get audiobookCancel => 'Annullér';

  @override
  String get audiobookDelete => 'Slet';

  @override
  String get subtitlePreferences => 'Undertekstindstillinger';

  @override
  String get subtitlePreferencesDescription =>
      'Skift underteksttilstande, standardsprog, udseende og gengivelsesindstillinger.';

  @override
  String get subtitleRendering => 'Gengivelse af undertekster';

  @override
  String get displayOptions => 'Visningsindstillinger';

  @override
  String get releaseDateAscending => 'Udgivelsesdato (stigende)';

  @override
  String get releaseDateDescending => 'Udgivelsesdato (faldende)';

  @override
  String get groupContributions => 'Gruppér bidrag';

  @override
  String get groupMultipleRoles => 'Gruppér flere roller';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Advarsel om skriveadgang til bibliotek';

  @override
  String get libraryWriteAccessHowToFix => 'Sådan løser du det:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Giv Jellyfin-tjenestens bruger (f.eks. jellyfin eller Docker PUID/PGID) skriverettigheder til dine mediebiblioteksmapper på serveren.\n\n2. Eller gå til dit Jellyfin-kontrolpanel -> Biblioteker, redigér dette bibliotek, og slå \'Gem grafik i mediemapperne\' fra for at gemme grafikken i Jellyfins interne database.';

  @override
  String get dismiss => 'Afvis';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Dit bibliotek \'$libraryName\' er indstillet til at gemme grafik direkte i mediemapperne (\'Gem grafik i mediemapperne\' er slået til). Jellyfin har dog testet skriveadgangen og har ikke tilladelse til at skrive filer til denne mappe:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Det ser ud til, at Jellyfin ikke kunne opdatere grafikken. Dit bibliotek er indstillet til at gemme grafik direkte i mediemapperne (\'Gem grafik i mediemapperne\' er slået til). Denne fejl opstår typisk, når Jellyfin-serverprocessen ikke har tilladelse til at skrive filer til dine mediemapper.';

  @override
  String get externalLists => 'Eksterne lister';

  @override
  String get replay => 'Afspil igen';

  @override
  String get fileInformation => 'Filoplysninger';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Størrelse: $size  •  Format: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Vis alle ($count) lydspor';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Vis alle ($count) undertekstspor';
  }

  @override
  String get checkingDirectPlay => 'Kontrollerer Direct Play-understøttelse...';

  @override
  String get directPlayCapabilityLabel => 'Direct Play-understøttelse: ';

  @override
  String get forced => 'Tvungen';

  @override
  String get transcodeContainerNotSupported =>
      'Containerformatet understøttes ikke af afspilleren.';

  @override
  String get transcodeVideoCodecNotSupported => 'Videocodec understøttes ikke.';

  @override
  String get transcodeAudioCodecNotSupported => 'Lydcodec understøttes ikke.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Undertekstformatet understøttes ikke (kræver indbrænding).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Lydprofilen understøttes ikke.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Videoprofilen understøttes ikke.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Videoniveauet understøttes ikke.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Videoopløsningen understøttes ikke af denne enhed.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Videoens bitdybde understøttes ikke.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Videoens billedhastighed understøttes ikke.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Filens bitrate overskrider afspillerens streaminggrænse.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Videoens bitrate overskrider streaminggrænsen.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Lydens bitrate overskrider streaminggrænsen.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Antallet af lydkanaler understøttes ikke.';

  @override
  String get sortAlphabetical => 'Alfabetisk';

  @override
  String get sortReleaseAscending => 'Udgivelsesrækkefølge (stigende)';

  @override
  String get sortReleaseDescending => 'Udgivelsesrækkefølge (faldende)';

  @override
  String get sortCustomDragDrop => 'Tilpasset (træk og slip)';

  @override
  String get playlistSortOptions =>
      'Sorteringsindstillinger for afspilningsliste';

  @override
  String get resetSort => 'Nulstil sortering';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Se S$season:E$episode igen';
  }

  @override
  String get rewatchPlaylist => 'Se afspilningslisten igen';

  @override
  String get noSubtitlesFound => 'Der blev ikke fundet nogen undertekster.';

  @override
  String get adminControls => 'Administratorkontroller';

  @override
  String get impellerRendering => 'Gengivelsesmotor (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller er Flutters moderne GPU-renderer, der giver jævnere animationer og mindre hakken. På nogle TV-bokse og ældre GPU\'er kan den give grafikfejl eller sort video; slå den fra, hvis du oplever det. Automatisk vælger den bedste standardindstilling til din enhed. Genstart Moon TV for at anvende ændringen.';

  @override
  String get impellerAuto => 'Automatisk';

  @override
  String get impellerOn => 'Til';

  @override
  String get impellerOff => 'Fra';

  @override
  String get impellerRestartTitle => 'Genstart påkrævet';

  @override
  String get impellerRestartMessage =>
      'Moon TV skal genstartes for at skifte gengivelsesmotor. Luk appen nu, og åbn den igen for at anvende ændringen.';

  @override
  String get impellerCloseNow => 'Luk appen nu';

  @override
  String get adminRefreshLibrary => 'Opdatér bibliotek';

  @override
  String get adminRefreshAllLibraries => 'Opdatér alle biblioteker';

  @override
  String get adminRepoSortDateOldest => 'Tilføjelsesdato (ældste først)';

  @override
  String get adminRepoSortDateNewest => 'Tilføjelsesdato (nyeste først)';

  @override
  String get adminRepoSortNameAsc => 'Alfabetisk (A til Å)';

  @override
  String get adminRepoSortNameDesc => 'Alfabetisk (Å til A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Indlæser serveranalyse... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Match kilden';

  @override
  String get imdbTop250Movies => 'IMDb Top 250-film';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250-serier';

  @override
  String get imdbMostPopularMovies => 'Mest populære film på IMDb';

  @override
  String get imdbMostPopularTvShows => 'Mest populære serier på IMDb';

  @override
  String get imdbLowestRatedMovies => 'Lavest bedømte film på IMDb';

  @override
  String get imdbTopEnglishMovies =>
      'Bedst bedømte engelsksprogede film på IMDb';

  @override
  String get addToWatchlist => 'Add to Watchlist';

  @override
  String get removeFromWatchlist => 'Remove from Watchlist';

  @override
  String get watchlistUpdateFailed => 'Couldn\'t update watchlist';

  @override
  String get adminSearchParameters => 'Search Parameters';

  @override
  String get adminCurrentMetadata => 'Current Metadata';

  @override
  String get adminLabelYear => 'Year';

  @override
  String get adminLabelImdbId => 'IMDb Id';

  @override
  String get adminLabelTmdbMovieId => 'TheMovieDb Movie Id';

  @override
  String get adminLabelTmdbBoxSetId => 'TheMovieDb Box Set Id';

  @override
  String get adminLabelTvdbBoxSetId => 'TheTVDB Box Set Id';

  @override
  String get adminLabelTvdbId => 'TheTVDB Numerical Id';

  @override
  String get adminLabelTvdbSlug => 'TheTVDB Slug Movie Id';

  @override
  String get adminReplaceImages => 'Replace existing images';

  @override
  String get adminBackToSearch => 'Back to Search Criteria';

  @override
  String get grouping => 'Grouping';

  @override
  String get groupByType => 'Group by Type';

  @override
  String get playlistTypes => 'Playlist Types';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeAudio => 'Audio (Music)';

  @override
  String get playlistTypeAudiobook => 'Audiobook';

  @override
  String get playlistTypeBook => 'Book';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get audioPlaylistsSection => 'Audio Playlists';

  @override
  String get audiobookPlaylistsSection => 'Audiobook Playlists';

  @override
  String get bookPlaylistsSection => 'Book Playlists';

  @override
  String get photoPlaylistsSection => 'Photo Playlists';

  @override
  String get mixedPlaylistsSection => 'Mixed Playlists';

  @override
  String get playbackTimeDisplay => 'Progress Bar Time';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Choose which time labels appear around the playback progress bar.';

  @override
  String get playbackTimeTotal => 'Total duration';

  @override
  String get playbackTimeRemaining => 'Time remaining';

  @override
  String get playbackTimeEndsAt => 'Ends at';

  @override
  String get playbackTimeElapsed => 'Time elapsed';

  @override
  String get playbackTimeVideoSection => 'Video Player';

  @override
  String get playbackTimeMusicSection => 'Music Player';

  @override
  String get playbackTimeSlotDescription =>
      'Choose what is shown here, or hide it.';

  @override
  String get playbackTimeAboveBarLeft => 'Above bar, left';

  @override
  String get playbackTimeAboveBarCenter => 'Above bar, center';

  @override
  String get playbackTimeAboveBarRight => 'Above bar, right';

  @override
  String get playbackTimeBelowBarLeft => 'Below bar, left';

  @override
  String get playbackTimeBelowBarCenter => 'Below bar, center';

  @override
  String get playbackTimeBelowBarRight => 'Below bar, right';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Choose what is shown on the right side of the music progress bar.';

  @override
  String get groupByTitle => 'Group By';

  @override
  String get groupByDecade => 'Decade (Year)';

  @override
  String get groupByParentalRating => 'Parental Rating';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Show Alphabet';

  @override
  String get personalRatingStyle => 'Personal rating style';

  @override
  String get personalRatingThumbs => 'Like / dislike';

  @override
  String get personalRatingStars => '5 stars';

  @override
  String get personalRatingNumeric => 'Numeric score out of 10';

  @override
  String get rate => 'Rate';

  @override
  String get like => 'Like';

  @override
  String get dislike => 'Dislike';

  @override
  String get personalRatingClear => 'Clear rating';

  @override
  String get personalRatingRated => 'Rated';

  @override
  String get personalRatingMine => 'My Rating';

  @override
  String get personalRatingSaveFailed => 'Could not save rating';

  @override
  String get increase => 'Increase';

  @override
  String get decrease => 'Decrease';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'In Progress';

  @override
  String get filterUnreleased => 'Unreleased';

  @override
  String get filterTrailers => 'Trailers';

  @override
  String get filterExtras => 'Extras';

  @override
  String get filterThemeSongs => 'Theme Songs';

  @override
  String get filterThemeVideos => 'Theme Videos';

  @override
  String get source => 'Source';

  @override
  String get years => 'Years';

  @override
  String get audioLanguage => 'Audio Language';

  @override
  String get subtitleLanguage => 'Subtitle Language';

  @override
  String get clearFilters => 'Clear Filters';

  @override
  String get seerrShortcutsRow => 'Browse';

  @override
  String get seerrReleased => 'Released';

  @override
  String get seerrMinRating => 'Minimum Rating';

  @override
  String get seerrMinVotes => 'Minimum Votes';

  @override
  String get seerrOriginalLanguage => 'Original Language';

  @override
  String get seerrRuntime => 'Runtime';

  @override
  String get subtitleHdrSeparate => 'Separate HDR Style';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'White is much brighter in HDR than in SDR, so a dimmer style here avoids the glare';

  @override
  String get subtitlesFollowSystemStyle => 'Follow Apple TV settings';

  @override
  String get subtitlesFollowSystemStyleSubtitle =>
      'Subtitles look the way they are set in the Apple TV\'s Settings, under Accessibility > Subtitles and Captioning, and come on by themselves when Closed Captions and SDH is turned on there. Turn this off to choose colors and size here instead.';

  @override
  String get subtitlesFollowSystemStyleOverridden =>
      'Set by the Apple TV while Follow Apple TV settings is on';

  @override
  String subtitlesFollowDeviceStyle(String device) {
    return 'Follow $device settings';
  }

  @override
  String subtitlesFollowDeviceStyleSubtitle(String device) {
    return 'Subtitles look the way they are set in the $device\'s Settings, under Accessibility > Subtitles & Captioning, and come on by themselves when Closed Captions + SDH is turned on there. Turn this off to choose colors and size here instead.';
  }

  @override
  String subtitlesFollowDeviceStyleOverridden(String device) {
    return 'Set by the $device while Follow $device settings is on';
  }

  @override
  String get secondWindowAlreadyOpen =>
      'Moon TV is already open in another window.';

  @override
  String get systemCaptionStyles => 'Apple TV caption style';

  @override
  String get systemCaptionStylesSubtitle =>
      'Choose one of the caption styles saved on this Apple TV';

  @override
  String get systemCaptionStylesIntro =>
      'Choosing a style here changes it for the whole Apple TV, the same as choosing it in the Apple TV\'s Settings.';

  @override
  String get systemCaptionStylesReading =>
      'Reading the Apple TV\'s caption styles';

  @override
  String get systemCaptionStylesUnavailable =>
      'The Apple TV did not share its caption styles.';

  @override
  String get systemCaptionStylesTryAgain => 'Try again';

  @override
  String get systemCaptionStyleInUse => 'In use';

  @override
  String get systemCaptionStyleNotAccepted =>
      'The Apple TV did not accept that style. The one marked In use is the style it is using.';

  @override
  String get systemCaptionStyleGone =>
      'That style is no longer on the Apple TV. The list has been read again.';

  @override
  String get scrollSensitivity => 'Scroll Sensitivity';

  @override
  String get scrollSensitivitySubtitle =>
      'How far one mouse wheel notch scrolls';

  @override
  String get mediaDetailsAndSpoilers => 'Media Details and Spoilers';

  @override
  String get openTrailersExternally => 'Open Trailers in External App';

  @override
  String get openTrailersExternallySubtitle =>
      'Trailers open in the YouTube app or browser instead of the built-in player';

  @override
  String get hideDetailsMediaDescription =>
      'Hide Media Description on Details Page';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Hide the movie or episode descriptive text.';

  @override
  String get detailUseSeriesThumbnails =>
      'Use Series Thumbnails on Details Page';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Replace all thumbnails on Classic details page with series thumbnail';

  @override
  String get hideHomeMediaDescription => 'Hide Media Description on Home';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Hide the movie or episode descriptive text.';

  @override
  String get continueWatchingAndNextUpHeader => 'Continue Watching and Up next';

  @override
  String get setupSkip => 'Skip setup';

  @override
  String get setupNavbarQuestion => 'Where should navigation go?';

  @override
  String get setupMediaBarQuestion => 'How should the top of Home look?';

  @override
  String get setupHomeRowsQuestion => 'How should your rows look?';

  @override
  String get setupDetailQuestion =>
      'How should a movie or show look when you open it?';

  @override
  String get setupTourQuestion => 'You\'re set. Here\'s what else is in here.';

  @override
  String get setupStyleClassic => 'Classic';

  @override
  String get setupStyleModern => 'Modern';

  @override
  String get setupRowsClassicHint => 'Compact. More rows on screen at once.';

  @override
  String get setupRowsModernHint => 'Larger cards with titles underneath.';

  @override
  String get setupDetailClassicHint => 'Everything centered in one stack.';

  @override
  String get setupDetailModernHint =>
      'Cinematic, with tabs for cast and extras.';

  @override
  String get setupPickALook => 'Pick a look';

  @override
  String get setupTourMoreHeader => 'There is more waiting in Settings';

  @override
  String get setupTourBulletRequests => 'Requests for movies and shows';

  @override
  String get setupTourBulletSyncPlay => 'Watch Together, in step with friends';

  @override
  String get setupTourBulletThemes => 'Custom themes';

  @override
  String get setupTourBulletDownloads => 'Offline downloads';

  @override
  String get setupTourBulletMore => 'And plenty more';

  @override
  String get runSetupAgain => 'Run setup again';

  @override
  String get takeTheTour => 'Take the tour';

  @override
  String get takeTheTourSubtitle => 'What else is in here';

  @override
  String get showSidebar => 'Show sidebar';

  @override
  String get hideSidebar => 'Hide sidebar';

  @override
  String get signOutAllConfirmTitle => 'Sign out everyone?';

  @override
  String get signOutAllConfirmMessage =>
      'Everyone is signed out on this device and its saved servers are forgotten. Signing in again needs each server\'s address and each person\'s password.';

  @override
  String get keepSignedIn => 'Keep signed in';

  @override
  String get signOutEveryone => 'Sign out everyone';

  @override
  String get guideChooseDay => 'Choose a day';

  @override
  String get guideShowAsGrid => 'Show as a grid';

  @override
  String get guideShowAsList => 'Show as a list';

  @override
  String get guideEarlier => 'Earlier';

  @override
  String get guideLater => 'Later';

  @override
  String get guideEndOfListings => 'End of the guide';

  @override
  String guideNothingListedAfter(String time) {
    return 'Nothing is listed after $time.';
  }

  @override
  String get guideNoGuide => 'No guide';

  @override
  String get serverMessages => 'Messages';

  @override
  String get serverMessagesEmpty => 'No messages yet';

  @override
  String get serverMessagesMarkAllRead => 'Mark all as read';

  @override
  String get serverMessagesShowButton => 'Show messages button';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Adds a button to the menu for messages sent to your television';

  @override
  String get learnedTasteTitle => 'Your Suggestions';

  @override
  String get learnedTasteIntro =>
      'Here is what has been noticed about what gets watched.';

  @override
  String get learnedTasteEmptyTitle => 'Nothing worked out yet';

  @override
  String get learnedTasteEmptyBody =>
      'Nothing has been worked out about what gets watched here yet. Keep watching and things will start showing up on this list. You can take anything off it at any time.';

  @override
  String get learnedTasteGroupChannels => 'Channels';

  @override
  String get learnedTasteGroupCategories => 'Kinds of show';

  @override
  String get learnedTasteGroupShows => 'Shows';

  @override
  String get learnedTasteStrengthALot => 'You watch this a lot';

  @override
  String get learnedTasteStrengthSome => 'You watch this often';

  @override
  String get learnedTasteStrengthALittle => 'You watch this now and then';

  @override
  String get learnedTasteStrengthLearning => 'Still working this one out';

  @override
  String get learnedTasteStrengthNotSuggested => 'Not being suggested';

  @override
  String get learnedTasteFromWatchingOnly =>
      'Noticed from what was playing, not from anything you chose';

  @override
  String get learnedTasteStopSuggesting => 'Stop suggesting this';

  @override
  String get learnedTasteSuggestAgain => 'Suggest this again';

  @override
  String learnedTasteStoppedNotice(String name) {
    return '$name will stop being suggested.';
  }

  @override
  String learnedTasteSuggestAgainNotice(String name) {
    return '$name can be suggested again.';
  }

  @override
  String get learnedTasteCouldNotChange =>
      'That did not save. Try again in a moment.';

  @override
  String get learnedTasteSwitchTitle =>
      'Suggest things based on what gets watched';

  @override
  String get learnedTasteSwitchSubtitle =>
      'Turn this off and nothing on this list is used. Channels stay in their usual order. Nothing is forgotten, so you can turn it back on.';

  @override
  String get learnedTasteSuggestionsOnNotice => 'Suggestions are on.';

  @override
  String get learnedTasteSuggestionsOffNotice =>
      'Suggestions are off. Channels stay in their usual order.';

  @override
  String get learnedTasteStartOver => 'Start over';

  @override
  String get learnedTasteStartOverSubtitle =>
      'Clear this whole list and begin again.';

  @override
  String get learnedTasteResetConfirmTitle => 'Clear this whole list?';

  @override
  String get learnedTasteResetConfirmBody =>
      'Everything on this list is forgotten and suggestions start again from nothing. Your recordings, your scheduled recordings and everything you have asked to record are not touched.';

  @override
  String get learnedTasteResetConfirmCancel => 'Keep the list';

  @override
  String get learnedTasteResetConfirmAction => 'Clear the list';

  @override
  String get learnedTasteStartedOverNotice =>
      'The list is cleared. It will fill in again as things get watched.';

  @override
  String get learnedTasteUnavailable => 'Suggestions are not set up here.';

  @override
  String get learnedTasteError =>
      'That could not be loaded. Try again in a moment.';

  @override
  String get learnedTasteSettingsSubtitle =>
      'See what has been noticed about what gets watched, and change it';

  @override
  String get contextMenuKeepUntilIDelete => 'Keep Until I Delete It';

  @override
  String get contextMenuKeepUntilSpaceNeeded =>
      'Keep Only Until Space Is Needed';

  @override
  String contextMenuKeptUntilDeleted(String name) {
    return '$name will be kept until you delete it.';
  }

  @override
  String contextMenuKeptUntilSpaceNeeded(String name) {
    return '$name may now be removed to make room.';
  }

  @override
  String get contextMenuKeepFailed => 'That could not be changed just now.';

  @override
  String get statusKeptUntilDeleted => 'Kept until you delete it';

  @override
  String get statusRecordingNow => 'Recording now';

  @override
  String get statusMayBeRemovedSoon =>
      'May be removed within days to make room';

  @override
  String get statusMayBeRemovedToday =>
      'May be removed within a day to make room';

  @override
  String get contextMenuDelete => 'Delete';

  @override
  String get contextMenuDeleteRecording => 'Delete This Recording';

  @override
  String get contextMenuStartFromBeginning => 'Start over';

  @override
  String get contextMenuRecordEveryEpisode => 'Record every episode';

  @override
  String get contextMenuStopSuggesting => 'Stop Suggesting This';

  @override
  String get contextMenuStopSuggestingFailed =>
      'That could not be changed just now. Try again in a moment.';

  @override
  String contextMenuRecordEveryEpisodeDone(String title) {
    return 'We\'ll record every episode of \"$title\".';
  }

  @override
  String get contextMenuRecordEveryEpisodeFailed =>
      'Recording could not be set up just now. Try again in a moment.';

  @override
  String get contextMenuBetterCopy => 'Look for a Better Copy';

  @override
  String get contextMenuCompleteShow => 'Get the Rest of This Show';

  @override
  String get contextMenuBetterCopiesOfShow => 'Look for Better Copies';

  @override
  String contextMenuWantBetterCopyPlaced(String title) {
    return 'We\'ll watch for a better copy of $title.';
  }

  @override
  String contextMenuWantRestPlaced(String title) {
    return 'We\'ll watch for the rest of $title.';
  }

  @override
  String contextMenuWantWholeShowPlaced(String title) {
    return 'We\'ll watch for the whole of $title from now on.';
  }

  @override
  String get contextMenuWantFailed =>
      'That could not be set up just now. Try again in a moment.';

  @override
  String get contextMenuDeleteFailed =>
      'That could not be deleted just now. Try again in a moment.';

  @override
  String get contextMenuDeleteConfirmBody =>
      'This removes it for everyone in the house. It goes to Recently Deleted, where you can get it back until room is needed.';

  @override
  String get contextMenuDeleteRecordingConfirmBody =>
      'This removes the recording for everyone in the house. It goes to Recently Deleted, where you can get it back until room is needed.';

  @override
  String get contextMenuDeleteConfirmKeep => 'Keep it';

  @override
  String contextMenuDestructiveSemantics(String label) {
    return '$label, destructive';
  }

  @override
  String get contextMenuDeleteConfirmAction => 'Delete';

  @override
  String get contextMenuHintHold => 'Hold for options';

  @override
  String get contextMenuHintRightClick => 'Right-click for options';

  @override
  String get contextMenuTitleOptions => 'Options';

  @override
  String contextMenuStopSuggestingDone(String name) {
    return 'You will not be offered $name again.';
  }

  @override
  String contextMenuDeleted(String name) {
    return '$name has been deleted.';
  }

  @override
  String contextMenuAlreadyDeleted(String name) {
    return '$name was already deleted.';
  }

  @override
  String get contextMenuAlreadyDeletedNoName => 'That was already deleted.';

  @override
  String contextMenuDeleteConfirmTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get learnedTasteActionsHint =>
      'Stopping something keeps it on this list. Forgetting takes it off.';

  @override
  String get learnedTasteForget => 'Forget this completely';

  @override
  String learnedTasteForgetConfirmTitle(String name) {
    return 'Forget about $name?';
  }

  @override
  String learnedTasteForgetConfirmBody(String name) {
    return 'This takes $name off the list and forgets what was noticed about it. If it gets watched again it will come back as something new. Your recordings and your scheduled recordings are not touched.';
  }

  @override
  String get learnedTasteForgetConfirmCancel => 'Keep it on the list';

  @override
  String get learnedTasteForgetConfirmAction => 'Forget it';

  @override
  String learnedTasteForgotNotice(String name) {
    return '$name has been forgotten.';
  }

  @override
  String get liveControlRewind => 'Rewind';

  @override
  String get liveControlBack10 => 'Back 10 s';

  @override
  String get liveControlForward10 => 'Forward 10 s';

  @override
  String get liveControlFastForward => 'Fast forward';

  @override
  String get liveControlLive => 'Live';

  @override
  String get liveControlStartOver => 'Start over';

  @override
  String get liveControlUpNext => 'Up next';

  @override
  String get liveControlGoToSeries => 'Go to series';

  @override
  String get liveControlGoToFilm => 'Go to film';

  @override
  String get liveControlHintHold => 'Hold';

  @override
  String get liveControlHintPress => 'Press';

  @override
  String get liveControlHintBack => 'Press Back';

  @override
  String get liveControlHintSpokenHoldLeft => 'On the remote, hold left';

  @override
  String get liveControlHintSpokenHoldRight => 'On the remote, hold right';

  @override
  String get liveControlHintSpokenPressLeft => 'On the remote, press left';

  @override
  String get liveControlHintSpokenPressRight => 'On the remote, press right';

  @override
  String get liveControlHintSpokenPlayPause =>
      'On the remote, the play and pause button';

  @override
  String get liveControlHintSpokenBack => 'On the remote, press Back';

  @override
  String get liveControlMoreLikeThis => 'More like this';

  @override
  String get liveControlLessLikeThis => 'Less like this';

  @override
  String liveControlWatchFor(String name) {
    return 'Watch for \"$name\"…';
  }

  @override
  String get liveControlTimeline => 'Timeline';

  @override
  String get watchForUnavailableForThis =>
      'This one can\'t be added to the Recording Manager.';

  @override
  String get remoteButtonsTitle => 'Remote buttons';

  @override
  String get remoteButtonsSettingsSubtitle =>
      'What each button on your remote does';

  @override
  String get remoteButtonsSectionHeader => 'Remote';

  @override
  String get remoteButtonsAboutTitle => 'About these buttons';

  @override
  String get remoteButtonsIntro =>
      'Moon TV answers every button an Apple TV passes on to it. Below is what each one does. A button with no job does nothing.';

  @override
  String get remoteButtonsSiriRemote =>
      'On the Apple TV remote, the clickpad and Back work as they always have. Play/Pause pauses and plays while something is playing, and everywhere else it does what the Play button below does.';

  @override
  String get remoteButtonsSystemTitle => 'Buttons the Apple TV keeps';

  @override
  String get remoteButtonsSystemBody =>
      'Home or TV, Siri, volume, mute and power belong to the Apple TV. Moon TV never sees them, so they always do what the Apple TV does.';

  @override
  String get remoteButtonsPlayingOnly =>
      'Some remotes send fast forward, rewind, skip and Stop in a way the Apple TV only passes on while something is playing.';

  @override
  String get remoteButtonsBackOnLiveTv =>
      'While you watch live TV, Back brings up the guide over the picture. Press Back again to close the guide and carry on watching what you were watching. Back never leaves live TV: to go Home, press Up and choose Home.';

  @override
  String get remoteButtonsSimplePlayer =>
      'With Live TV player set to Simple full-screen player, only Guide, the channel buttons, the numbers, Recordings, Play, Pause and Stop work while you watch live TV.';

  @override
  String get remoteButtonsUniversalTitle => 'Setting up a universal remote';

  @override
  String get remoteButtonsUniversalBody =>
      'If your universal remote is set up as a keyboard, the small line under a button says which keyboard key to send for it.';

  @override
  String remoteButtonsKeyboardKeys(int count, String keys) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Keyboard keys: $keys',
      one: 'Keyboard key: $keys',
    );
    return '$_temp0';
  }

  @override
  String remoteButtonsLine(String screen, String effect) {
    return '$screen: $effect';
  }

  @override
  String get remoteButtonsNothingYet => 'Does nothing yet.';

  @override
  String get remoteScreenLiveTv => 'Live TV';

  @override
  String get remoteScreenGuide => 'Guide';

  @override
  String get remoteScreenPlayback => 'A recording or film';

  @override
  String get remoteScreenHome => 'Home';

  @override
  String get remoteScreenMenus => 'Other menus';

  @override
  String get remoteScreenEverywhere => 'Everywhere';

  @override
  String get remoteScreenEverywhereElse => 'Everywhere else';

  @override
  String get remoteButtonGuide => 'Guide';

  @override
  String get remoteButtonInfo => 'Info';

  @override
  String get remoteButtonRecordings => 'DVR or Recordings';

  @override
  String get remoteButtonRecord => 'Record';

  @override
  String get remoteButtonExit => 'Exit';

  @override
  String get remoteButtonChannelUp => 'Channel up';

  @override
  String get remoteButtonChannelDown => 'Channel down';

  @override
  String get remoteButtonPageUp => 'Page up';

  @override
  String get remoteButtonPageDown => 'Page down';

  @override
  String get remoteButtonNumbers => 'Numbers 0 to 9';

  @override
  String get remoteButtonDot => 'Dot, as in 3.1';

  @override
  String get remoteButtonOneTwoThree => '123';

  @override
  String get remoteButtonPlay => 'Play';

  @override
  String get remoteButtonPause => 'Pause';

  @override
  String get remoteButtonPlayPause => 'Play/Pause';

  @override
  String get remoteButtonStop => 'Stop';

  @override
  String get remoteButtonFastForward => 'Fast forward';

  @override
  String get remoteButtonRewind => 'Rewind';

  @override
  String get remoteButtonSkipForward => 'Skip forward';

  @override
  String get remoteButtonSkipBack => 'Skip back';

  @override
  String get remoteButtonNext => 'Next';

  @override
  String get remoteButtonPrevious => 'Previous';

  @override
  String get remoteButtonLive => 'Live';

  @override
  String get remoteButtonStartOver => 'Start over';

  @override
  String get remoteButtonPictureInPicture => 'Picture in picture';

  @override
  String get remoteButtonColors => 'Colors (one button with four colors)';

  @override
  String get remoteButtonRed => 'Red';

  @override
  String get remoteButtonGreen => 'Green';

  @override
  String get remoteButtonYellow => 'Yellow';

  @override
  String get remoteButtonBlue => 'Blue';

  @override
  String get remoteEffectNothing => 'Nothing';

  @override
  String get remoteEffectOpenGuide => 'Opens the guide';

  @override
  String get remoteEffectCloseGuide => 'Closes the guide';

  @override
  String get remoteEffectLeaveForGuide => 'Stops it and opens the guide';

  @override
  String get remoteEffectShowDetails =>
      'Shows more about what is on. Press again to put it away.';

  @override
  String get remoteEffectProgramChoices =>
      'Shows the choices for the highlighted program';

  @override
  String get remoteEffectOpenRecordings => 'Opens your recordings';

  @override
  String get remoteEffectRecordChoices =>
      'Shows the recording choices for what is on now';

  @override
  String get remoteEffectClearScreen =>
      'Clears the screen. It never changes the channel.';

  @override
  String get remoteEffectClearScreenOrStop =>
      'Clears the screen, or stops if it is already clear';

  @override
  String get remoteEffectGoBack => 'Goes back';

  @override
  String get remoteEffectNextChannel => 'Next channel';

  @override
  String get remoteEffectPreviousChannel => 'Previous channel';

  @override
  String get remoteEffectPageUpGuide => 'Up a page of channels';

  @override
  String get remoteEffectPageDownGuide => 'Down a page of channels';

  @override
  String get remoteEffectPageUpList => 'Up a page in a list';

  @override
  String get remoteEffectPageDownList => 'Down a page in a list';

  @override
  String get remoteEffectTypeChannel =>
      'Type a channel number. It changes after a moment, or when you press Select.';

  @override
  String get remoteEffectJumpToChannel => 'Type a channel number to jump to it';

  @override
  String get remoteEffectStartLiveTvOnChannel =>
      'Starts live TV on the channel you type';

  @override
  String get remoteEffectChannelPoint =>
      'Adds the dot in a channel number like 3.1';

  @override
  String get remoteEffectChannelNumberBox =>
      'Shows the box for typing a channel number';

  @override
  String get remoteEffectChannelNumberPad => 'Opens the channel number pad';

  @override
  String get remoteEffectStartLiveTvWithNumberBox =>
      'Starts live TV and shows the box for typing a channel number';

  @override
  String get remoteEffectPlay => 'Plays';

  @override
  String get remoteEffectPause => 'Pauses';

  @override
  String get remoteEffectPlayOrPause => 'Pauses, or plays if paused';

  @override
  String get remoteEffectPlayHighlighted =>
      'Plays what is highlighted, picking up where you left off';

  @override
  String get remoteEffectWatchProgramOrNow =>
      'Watches the highlighted program if it is on now. Otherwise goes back to what is on now.';

  @override
  String get remoteEffectStopAndLeave => 'Stops it and goes back';

  @override
  String get remoteEffectLeaveLiveTv => 'Leaves live TV';

  @override
  String get remoteEffectFastForward => 'Fast forward. Each press goes faster.';

  @override
  String get remoteEffectRewind => 'Rewind. Each press goes faster.';

  @override
  String get remoteEffectSkipForward => 'Jumps ahead';

  @override
  String get remoteEffectSkipBack => 'Jumps back';

  @override
  String get remoteEffectNextEpisode => 'Next episode';

  @override
  String get remoteEffectPreviousEpisode => 'Previous episode';

  @override
  String get remoteEffectBackToLive => 'Live';

  @override
  String get remoteEffectStartOverLive =>
      'Starts the program from the beginning';

  @override
  String get remoteEffectBackToBeginning => 'Start over';

  @override
  String get remoteEffectPictureInCorner =>
      'Moves the picture to the corner, or back';

  @override
  String get remoteEffectSubtitlesOnOff =>
      'Turns subtitles on, or off if they are on';

  @override
  String get remoteColourButtonsHeader => 'Color buttons';

  @override
  String get remoteColourButtonsNote =>
      'Choose what the red, green, yellow and blue buttons do. The choice is kept on this TV only. Further down, each button shows what it does on each kind of screen.';

  @override
  String remoteColourButtonTitle(String color) {
    return '$color button';
  }

  @override
  String get remoteColourActionNothing => 'Nothing';

  @override
  String get remoteColourActionGuide => 'Open the guide';

  @override
  String get remoteColourActionRecordings => 'Open your recordings';

  @override
  String get remoteColourActionLive => 'Live';

  @override
  String get remoteColourActionSkipBack => 'Jump back';

  @override
  String get remoteColourActionSkipForward => 'Jump ahead';

  @override
  String get remoteColourActionSubtitles => 'Subtitles on or off';

  @override
  String get remoteColourActionRecord => 'Record';

  @override
  String get remoteColourActionStartOver => 'Start over';

  @override
  String livePauseResumesSoon(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'This will start playing again in $minutes minutes, so you don\'t lose the part you paused on',
      one:
          'This will start playing again in 1 minute, so you don\'t lose the part you paused on',
      zero:
          'This will start playing again in less than a minute, so you don\'t lose the part you paused on',
    );
    return '$_temp0';
  }

  @override
  String get subtitlesOnSkipBack => 'Show subtitles after skipping back';

  @override
  String get subtitlesOnSkipBackSubtitle =>
      'When you go back a few seconds, subtitles come on for the part you hear again, then go off by themselves';

  @override
  String get subtitlesWhenMuted => 'Subtitles when muted';

  @override
  String get subtitlesWhenMutedSubtitle =>
      'Show subtitles while the sound is muted';

  @override
  String get yourTeamOnNow => 'Your team is on now';

  @override
  String yourTeamOnAt(String time) {
    return 'Your team is on at $time';
  }

  @override
  String yourTeamTimeLeft(String time) {
    return '$time left';
  }

  @override
  String yourTeamStartsIn(String time) {
    return 'Starts in $time';
  }

  @override
  String get yourTeamStartingNow => 'Starting now';

  @override
  String durationHoursMinutesWords(int hours, int minutes) {
    return '$hours hr $minutes min';
  }

  @override
  String durationHoursWords(int hours) {
    return '$hours hr';
  }

  @override
  String get searchKeepLooking => 'Watch for this';

  @override
  String get searchKeySpace => 'SPACE';

  @override
  String get musicSortReleaseYear => 'Release Year';

  @override
  String get musicSortDateAddedToLibrary => 'Date Added to Library';

  @override
  String get musicRowVisibility => 'Row Visibility';

  @override
  String get favoritesSwitchView => 'Switch View';

  @override
  String get favoritesHomeView => 'Home View';

  @override
  String get favoritesLibraryView => 'Library View';

  @override
  String get librarySortPlaylistOrder => 'Playlist Order';

  @override
  String get librarySortName => 'Name';

  @override
  String get librarySortDateAdded => 'Date Added';

  @override
  String get librarySortDateEpisodeAdded => 'Date Episode Added';

  @override
  String get librarySortPremiereDate => 'Premiere Date';

  @override
  String get librarySortRating => 'Rating';

  @override
  String get librarySortRuntime => 'Runtime';

  @override
  String get librarySortRandom => 'Random';

  @override
  String get librarySortCriticRating => 'Critic Rating';

  @override
  String get librarySortCommunityRating => 'Community Rating';

  @override
  String get librarySortMyRating => 'My Rating';

  @override
  String get librarySortLastPlayed => 'Last Played';

  @override
  String get librarySortPlayCount => 'Play Count';

  @override
  String get librarySortAlbumArtist => 'Album Artist';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortNumber => 'Number';

  @override
  String get librarySortGenre => 'Genre';

  @override
  String get librarySortFoldersFirst => 'Folders First';

  @override
  String get librarySortLength => 'Length';

  @override
  String get librarySortReleaseDate => 'Release Date';

  @override
  String get backToTheProgram => 'Back to the program';

  @override
  String get buttonValueOn => 'On';

  @override
  String get buttonValueOff => 'Off';

  @override
  String get videoQualityTitle => 'Picture quality';

  @override
  String get videoQualityRecordingOwnQuality =>
      'A recording still being made plays at its own quality, so this can\'t change it now.';

  @override
  String get videoQualityDescription =>
      'Automatic fits the picture to your connection: full quality at home, smaller when the connection is slow, and better again when it improves.';

  @override
  String get videoQualityAutomatic => 'Automatic (recommended)';

  @override
  String get videoQualityBest => 'Best available';

  @override
  String get videoQualityHigh => 'High (1080p)';

  @override
  String get videoQualityMedium => 'Medium (720p)';

  @override
  String get videoQualityLow => 'Low (480p)';

  @override
  String get videoQualityLowest => 'Lowest (360p)';

  @override
  String get videoQualityAutomaticDetail => 'Fits your connection by itself';

  @override
  String get videoQualityBestDetail =>
      'The full picture, whatever the connection';

  @override
  String get videoQualityHighDetail => 'About 8 Mbit/s';

  @override
  String get videoQualityMediumDetail => 'About 4 Mbit/s';

  @override
  String get videoQualityLowDetail => 'About 2 Mbit/s, for a weak connection';

  @override
  String get videoQualityLowestDetail => 'About 1 Mbit/s, uses the least data';

  @override
  String get liveTvSettingsWhileGuideOpen => 'While the guide is open';

  @override
  String get liveTvSettingsGuideVideo => 'Guide video';

  @override
  String get liveTvSettingsGuideVideoDescription =>
      'Where the channel you were watching keeps playing while you browse, and whether the channel you highlight is previewed too. All your TVs share this choice, and your phones and tablets share another.';

  @override
  String get liveTvSettingsGuideVideoBehind => 'Keep playing behind the guide';

  @override
  String get liveTvSettingsGuideVideoCorner => 'Keep playing in the corner';

  @override
  String get liveTvSettingsGuideVideoPreviewCorner =>
      'Preview the highlighted channel in the corner';

  @override
  String get liveTvSettingsGuideVideoPreviewTuning =>
      'Preview by tuning behind the guide';

  @override
  String get liveTvSettingsChannelsSubtitle =>
      'Choose which channels appear in the Guide for everyone in your home, and star your favorites.';

  @override
  String get liveTvSettingsDuringPlayback => 'During playback';

  @override
  String get liveTvSettingsControlRow => 'The control row';

  @override
  String get liveTvSettingsControlRowSubtitle =>
      'Press down while watching to bring up the controls under the progress bar. Which ones appear depends on what is playing. Change their order in Playback controls.';

  @override
  String get liveTvSettingsShowRecordButton => 'Show the Record button';

  @override
  String get liveTvSettingsShowRecordButtonSubtitle =>
      'Turning this off only removes the button. You can still set a recording from the guide.';

  @override
  String get liveTvSettingsStatusBar => 'Status bar';

  @override
  String get liveTvSettingsHideStatusBarAfter => 'Hide the status bar after';

  @override
  String get liveTvSettingsHideStatusBarDescription =>
      'The status bar stays while paused. The expanded detail closes after a minute with no press while something is playing.';

  @override
  String get liveTvSettingsSeconds3 => '3 seconds';

  @override
  String get liveTvSettingsSeconds5 => '5 seconds';

  @override
  String get liveTvSettingsSeconds8 => '8 seconds';

  @override
  String get liveTvSettingsNeverHideStatusBar => 'Never hide the status bar';

  @override
  String get liveTvSettingsNeverHideStatusBarSubtitle =>
      'Only while VoiceOver or Switch Control is on: the status bar stays until you press a button. With them off it still hides by itself.';

  @override
  String get liveTvSettingsLeftRightChannels =>
      'Left and right on the clickpad change channels';

  @override
  String get liveTvSettingsLeftRightChannelsSubtitle =>
      'Off (the Apple TV standard): left and right skip 10 seconds instead. Back 10 s is always on the control row either way.';

  @override
  String get liveTvSettingsPlayer => 'Player';

  @override
  String get liveTvSettingsLivePlayer => 'Live TV player';

  @override
  String get liveTvSettingsLivePlayerDescription =>
      'The status bar with show details and the Record button, or a simple full-screen player.';

  @override
  String get liveTvSettingsLivePlayerUnified =>
      'Status bar with details and Record';

  @override
  String get liveTvSettingsLivePlayerSimple => 'Simple full-screen player';

  @override
  String get liveTvSettingsPlaybackControls => 'Playback controls';

  @override
  String get liveTvSettingsPlaybackControlsSubtitle =>
      'The order of the buttons under the progress bar, for live TV, recordings and films. Subtitles and the others the remote has no button for come first.';

  @override
  String get liveTvSettingsDimFlashingLights => 'Dim Flashing Lights';

  @override
  String get liveTvSettingsDimFlashingLightsSubtitle =>
      'The Apple TV can dim flashing lights in what you watch (Settings, Accessibility, Motion). It does not do this on antenna channels or on recordings of them.';

  @override
  String get liveTvSettingsSuggestions => 'Suggestions';

  @override
  String get liveTvChannelsChannelList => 'Channel list';

  @override
  String get liveTvChannelsWhatHidingDoes =>
      'A channel you switch off leaves the Guide, channel up and down, and search for everyone in your home. Recordings from it stay in Recordings, and anything set to record keeps recording.';

  @override
  String get liveTvChannelsAdminOnly =>
      'Only an administrator account can show or hide channels. You can still change your favorites.';

  @override
  String get liveTvChannelsFavoritesSubtitle =>
      'Star the channels you watch most. The Guide can show just these.';

  @override
  String get liveTvChannelsJumpHint =>
      'Press left on any channel to jump to a number or a name.';

  @override
  String get liveTvChannelsLoading => 'Getting the channels...';

  @override
  String get liveTvChannelsFailed =>
      'The channels could not be loaded. Select to try again.';

  @override
  String liveTvChannelsShownOf(int shown, int total) {
    return '$shown of $total channels shown in the Guide';
  }

  @override
  String get liveTvChannelsCouldNotSave =>
      'That change didn\'t save. Try again in a moment.';

  @override
  String get liveTvChannelsHidden => 'Hidden channels';

  @override
  String get liveTvChannelsShowingAndHiding => 'Showing and hiding';

  @override
  String get liveTvChannelsSwitchOffIntro =>
      'Switch a channel off to hide it for everyone in your home.';

  @override
  String get liveTvChannelsStarIntro =>
      'Select a channel to add or take away its star.';

  @override
  String get liveTvChannelsStateShown => 'shown';

  @override
  String get liveTvChannelsStateHidden => 'hidden';

  @override
  String get liveTvChannelsStateFavorite => 'favorite';

  @override
  String get liveTvChannelsStateNotFavorite => 'not a favorite';

  @override
  String get rescanTitle => 'Rescan antenna channels';

  @override
  String get rescanHubSubtitle =>
      'Look for new antenna channels, and ones that have gone.';

  @override
  String get rescanExplanation =>
      'Looks for antenna channels again. Takes a few minutes and needs the whole antenna. If anything is recording or being watched on antenna, you are told what would stop and asked before it starts. Channels found or lost are listed when it finishes.';

  @override
  String get rescanAction => 'Rescan';

  @override
  String get rescanNotNow => 'Not now';

  @override
  String get rescanChecking => 'Checking whether a rescan can start...';

  @override
  String get rescanDidNotStart => 'The rescan did not start';

  @override
  String get rescanTryAgain => 'Try again';

  @override
  String get rescanLooking => 'Looking for antenna channels...';

  @override
  String rescanPercentDone(int percent) {
    return '$percent% done';
  }

  @override
  String rescanFoundSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count channels found so far',
      one: '1 channel found so far',
    );
    return '$_temp0';
  }

  @override
  String get rescanCanLeave =>
      'This takes a few minutes. You can leave this screen; the rescan carries on.';

  @override
  String get rescanLeave => 'Leave this screen';

  @override
  String get rescanFinished => 'Rescan finished';

  @override
  String get rescanDidNotFinish => 'The rescan did not finish';

  @override
  String get rescanNewChannels => 'New channels';

  @override
  String get rescanGoneChannels => 'Channels no longer found';

  @override
  String get rescanUnreachable =>
      'The rescan could not be asked for just now. Try again in a moment.';

  @override
  String get rescanStopped =>
      'The rescan stopped before it finished. Try again in a few minutes.';

  @override
  String get rescanLostTouch =>
      'This screen lost touch with the rescan. It carries on; come back in a few minutes to see what it found.';

  @override
  String get rescanWarnTitle => 'Rescanning now stops these';

  @override
  String get rescanWarnRecordingNow => 'Recording now';

  @override
  String get rescanWarnStartingSoon => 'Starting soon';

  @override
  String get rescanWarnLiveTv => 'Live TV';

  @override
  String get rescanWarnUnnamed => 'A recording';

  @override
  String rescanWarnRecordingUntil(String time) {
    return 'Stops now. It was recording until $time.';
  }

  @override
  String rescanWarnStartsAt(String time) {
    return 'Starts at $time, so it misses its start.';
  }

  @override
  String get rescanWarnLiveTvNote =>
      'Antenna live TV stops on every television until the rescan finishes, in a few minutes. Internet channels keep playing.';

  @override
  String get rescanWarnRecordingsUnknown =>
      'The server could not list its recordings, so anything recording from the antenna stops too.';

  @override
  String rescanWarnBusyTuners(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count antenna tuners are in use. Whatever is using them stops.',
      one: '1 antenna tuner is in use. Whatever is using it stops.',
    );
    return '$_temp0';
  }

  @override
  String get rescanGoAhead => 'Stop them and rescan';

  @override
  String get navButtonOrder => 'Button order';

  @override
  String get navButtonOrderSubtitle =>
      'Arrange the buttons in the menu, and turn each one on or off.';

  @override
  String get navShowLiveTv => 'Show Live TV';

  @override
  String get navShowLiveTvSubtitle =>
      'Goes straight back to the channel you were watching. Only appears when live TV is set up.';

  @override
  String get navShowRecordings => 'Show Recordings';

  @override
  String get navShowRecordingsSubtitle =>
      'Everything scheduled and everything already recorded. Only appears when live TV is set up.';

  @override
  String get navShowGuide => 'Show Guide';

  @override
  String get navShowGuideSubtitle =>
      'Goes straight to the Guide. On to start with. Live TV also opens the Guide when nothing is playing, so you can turn this off to save room.';

  @override
  String get navOrderPutBack => 'Put back the way it started.';

  @override
  String get navOrderIntro => 'The order the menu\'s buttons appear in.';

  @override
  String get navOrderHowToMove =>
      'Move one with the up and down arrows at the right of its row. The switch turns a button on or off without losing its place.';

  @override
  String get navOrderAlwaysLast => 'Always last';

  @override
  String get navOrderAlwaysLastSubtitle =>
      'These two stay at the end. Settings is the one button that has to be in the same place every time, on every screen, for anyone who was never told where it is.';

  @override
  String get navOrderReset => 'Put the order back';

  @override
  String get navOrderResetSubtitle =>
      'Returns every button to where it started. The on and off switches are left alone.';

  @override
  String get navOrderDragToMove => 'Drag to move';

  @override
  String get navOrderSwitchedOff => 'Switched off. It keeps its place here.';

  @override
  String get navOrderAlwaysShown => 'Always shown';

  @override
  String get navOrderMoveUp => 'Move up';

  @override
  String get navOrderMoveDown => 'Move down';

  @override
  String get aboutCheckUpdatesAutomatically =>
      'Check for updates automatically';

  @override
  String get aboutCheckUpdatesAutomaticallySubtitle =>
      'Look for a new release once a day and show a banner when one is available. Off by default, because this is the only request the app makes without being asked.';

  @override
  String get aboutSourceCodeSubtitle =>
      'Free software under the GNU GPL v3 or later';

  @override
  String get aboutDiagnosticsAndLogging => 'Diagnostics & Logging';

  @override
  String get aboutDiagnosticsSubtitle =>
      'Capture media, sign-in and network logs and send them as a report';

  @override
  String get homeExternalRows => 'External Home Rows';

  @override
  String get homeExternalRowsSubtitle =>
      'Set up outside sources for Home Rows (e.g., Discover, IMDb, Letterboxd, and more!)';

  @override
  String get homeBackground => 'Home background';

  @override
  String get homeBehindSource => 'Plays behind Home';

  @override
  String get homeBehindSourceDescription =>
      'What keeps playing behind Home, never keeping a channel from anyone else in your home.';

  @override
  String get homeBehindLastChannel => 'Last channel';

  @override
  String get homeBehindWhateverWasPlaying => 'Whatever was playing';

  @override
  String get homeBehindNothing => 'Nothing';

  @override
  String get homeBehindLastChannelDetail =>
      'The last channel when Moon TV starts, and live TV when you go to Home from it. A film or a recording pauses.';

  @override
  String get homeBehindWhateverDetail =>
      'The last channel when Moon TV starts, and whatever you were watching when you go to Home.';

  @override
  String get homeBehindNothingDetail =>
      'Home on its own. What you were watching pauses.';

  @override
  String get homeBehindBrightness => 'Brightness behind Home';

  @override
  String get homeBehindDim => 'Dim';

  @override
  String get homeBehindBright => 'Bright';

  @override
  String get homeBehindSound => 'Sound behind Home';

  @override
  String get homeBehindLow => 'Low';

  @override
  String get homeTakeoverAfter => 'Item preview takes over after';

  @override
  String get homeTakeoverDescription =>
      'Rest on a show or film this long and its picture fills the background.';

  @override
  String get homeSeconds2 => '2 seconds';

  @override
  String get homeSeconds4 => '4 seconds';

  @override
  String get watchForNotAvailable =>
      'Searching for shows to record isn\'t available yet.';

  @override
  String get watchForSomethingWrong =>
      'Something went wrong. Try again in a moment.';

  @override
  String get watchForOnNowComingUp => 'On now & coming up';

  @override
  String get watchForInYourLibrary => 'In your library';

  @override
  String get watchForElsewhere => 'Elsewhere';

  @override
  String get watchForNotAvailableYet => 'Not available yet';

  @override
  String get watchForNothingYet =>
      'Nothing to watch for here yet. Try a show\'s name, or a team\'s.';

  @override
  String get watchForThisQuestion => 'Watch for this?';

  @override
  String get watchForItAction => 'Watch for it';

  @override
  String get audioPlayerPlaybackSpeed => 'PLAYBACK SPEED';

  @override
  String get audioPlayerSleepTimer => 'SLEEP TIMER';

  @override
  String get audioPlayerEndOfTrack => 'End of track';

  @override
  String get audioPlayerSaveQueue => 'Save queue as playlist';

  @override
  String get audioPlayerSaveFailed =>
      'The playlist couldn\'t be saved. Try again in a moment.';

  @override
  String get audioPlayerMyPlaylist => 'My Playlist';

  @override
  String get audiobookSleepChosenTimer => 'chosen timer';

  @override
  String get audiobookSleepFinishedTitle => 'Sleep Timer Finished';

  @override
  String get audiobookSleepRestart => 'Restart Sleep Timer';

  @override
  String get audiobookSleepStopPlayback => 'Stop Playback';

  @override
  String get audiobookSleepAddCustom => 'Add Custom Value to Timer';

  @override
  String watchForQuery(String query) {
    return 'Watch for \"$query\"';
  }

  @override
  String audioPlayerMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String audioPlayerSaved(String name) {
    return 'Saved \"$name\"';
  }

  @override
  String audiobookSleepFinishedBody(String label) {
    return 'Your sleep timer ($label) has finished. What would you like to do?';
  }

  @override
  String get audioQualityLossless => 'Lossless';

  @override
  String get advancedPlaybackTitle => 'Advanced Playback';

  @override
  String get advancedPlaybackExternalPlayer => 'Open in External Player';

  @override
  String get extListsRefreshingTitle => 'Refreshing Lists';

  @override
  String get extListsRefreshingBody => 'Refreshing your lists...';

  @override
  String get extListsRefreshedAll =>
      'Successfully refreshed all enabled lists.';

  @override
  String get extListsRefreshFailed =>
      'Your lists couldn\'t be refreshed. Try again in a moment.';

  @override
  String get extListsMaintenance => 'Home Row Maintenance';

  @override
  String get extListsRefreshAll => 'Refresh All Enabled Lists';

  @override
  String get extListsRefreshAllSubtitle =>
      'Force a full update of TMDB and fully custom lists cache.';

  @override
  String get extListsDisplay => 'External Home Row Display';

  @override
  String get extListsTypeBadges => 'Media type badges';

  @override
  String get extListsTypeBadgesSubtitle =>
      'Show MOVIE / SERIES labels on external home-row cards';

  @override
  String get extListsConfigurations => 'External Home Row Configurations';

  @override
  String get extListsImdb => 'IMDb Lists';

  @override
  String get extListsImdbSubtitle =>
      'Configure IMDb Top 250, Popular, and other charts.';

  @override
  String get extListsTmdb => 'TMDB Lists';

  @override
  String get extListsTmdbSubtitle =>
      'Configure Popular, Top Rated, and Trending TMDB lists.';

  @override
  String get extListsTmdbNeedsKey =>
      'TMDB lists are not set up for this home yet.';

  @override
  String get extListsUpcoming => 'Upcoming Calendars';

  @override
  String get extListsUpcomingSubtitle =>
      'Toggle Upcoming Calendars from Radarr/Sonarr.';

  @override
  String get extListsDiscoverSubtitle => 'Choose the Discover rows on Home.';

  @override
  String get extListsWizard => 'Custom Home Rows Wizard';

  @override
  String get extListsWizardSubtitle =>
      'ADVANCED: Configure customized home rows from a variety of sources.';

  @override
  String get extListsGettingList => 'Getting the list...';

  @override
  String get extListsPopularMovies => 'Popular Movies';

  @override
  String get extListsTopRatedMovies => 'Top Rated Movies';

  @override
  String get extListsNowPlayingMovies => 'Now Playing Movies';

  @override
  String get extListsUpcomingMovies => 'Upcoming Movies';

  @override
  String get extListsPopularTv => 'Popular TV';

  @override
  String get extListsTopRatedTv => 'Top Rated TV';

  @override
  String get extListsAiringTodayTv => 'Airing Today TV';

  @override
  String get extListsOnTheAirTv => 'On The Air TV';

  @override
  String get extListsTrendingMoviesDaily => 'Trending Movies (Daily)';

  @override
  String get extListsTrendingMoviesWeekly => 'Trending Movies (Weekly)';

  @override
  String get extListsTrendingTvDaily => 'Trending TV (Daily)';

  @override
  String get extListsTrendingTvWeekly => 'Trending TV (Weekly)';

  @override
  String get extListsTrendingAllWeekly => 'Trending All (Weekly)';

  @override
  String get extListsMergeCalendars => 'Merge Sonarr and Radarr Calendars?';

  @override
  String get extListsEnableRadarr => 'Enable Radarr\'s Upcoming Calendar';

  @override
  String get extListsCinemaReleases => 'Show Upcoming Cinema Releases';

  @override
  String get extListsDigitalReleases => 'Show Upcoming Digital Releases';

  @override
  String get extListsPhysicalReleases => 'Show Upcoming Physical Releases';

  @override
  String get extListsShowReleaseDate => 'Show Release Date on Home?';

  @override
  String get extListsEnableSonarr => 'Enable Sonarr\'s Upcoming Calendar';

  @override
  String get extListsEpisodeInfo => 'Display Episode Information?';

  @override
  String get extListsDiscoverRows => 'Discover Rows on Home';

  @override
  String get extListsDeleteRow => 'Delete Custom Row';

  @override
  String get extListsTypeList => 'List';

  @override
  String get extListsTypeFromUserId => 'List from User ID';

  @override
  String get extListsTypeFromUrl => 'List from URL';

  @override
  String get extListsTypeDiary => 'Diary';

  @override
  String get extListsTypeCompleteFilms => 'Complete Films';

  @override
  String get extListsTypeAwards => 'Awards/Events';

  @override
  String get extListsTypeMovieCollection => 'Movie Collection';

  @override
  String get extListsAddNewRow => 'Add a New Custom Home Row';

  @override
  String get extListsAddNewRowSubtitle =>
      'Create a custom row from TMDB, Letterboxd, or MDBList.';

  @override
  String get extListsSavedRows => 'Saved Custom Home Rows';

  @override
  String get extListsCustomRow => 'Custom Row';

  @override
  String get extListsTypeFromTmdbList => 'List from TMDB List ID or URL';

  @override
  String get extListsTypeFromTmdbCollection =>
      'Collection from TMDB Collection ID or URL';

  @override
  String get extListsDiscardTitle => 'Discard Changes?';

  @override
  String get extListsDiscardBody =>
      'Unsaved changes, do you want to exit the wizard?';

  @override
  String get extListsNo => 'No';

  @override
  String get extListsYes => 'Yes';

  @override
  String get extListsRowNotLoaded => 'This row couldn\'t be loaded';

  @override
  String get extListsNothingFetched =>
      'Nothing could be fetched from this address:';

  @override
  String get extListsCheckAddress => 'Check the address and try again.';

  @override
  String get extListsEditRow => 'Edit Custom Home Row';

  @override
  String get extListsAddRow => 'Add Custom Home Row';

  @override
  String get extListsSource => 'Source';

  @override
  String get extListsType => 'Type';

  @override
  String get extListsLetterboxdUsername => 'Letterboxd Username';

  @override
  String get extListsUsername => 'Username';

  @override
  String get extListsLetterboxdNeedsKey =>
      'Letterboxd lists are not set up for this home yet.';

  @override
  String get extListsTmdbCollectionId => 'TMDB Collection ID or URL';

  @override
  String get extListsTmdbListId => 'TMDB List ID or URL';

  @override
  String get extListsMdblistUrl => 'MDBList URL';

  @override
  String get extListsMdblistUsername => 'MDBList Username';

  @override
  String get extListsListSlug => 'List Name (slug)';

  @override
  String get extListsMdblistNeedsKey =>
      'MDBList lists need an MDBList API key. Add one in Settings first.';

  @override
  String get extListsSortBy => 'Sort By';

  @override
  String get extListsSortDefault => 'Default (When Added)';

  @override
  String get extListsSortFilmName => 'Film Name';

  @override
  String get extListsSortPopularity => 'Film Popularity';

  @override
  String get extListsSortReleaseDate => 'Release Date';

  @override
  String get extListsSortRating => 'Average Rating';

  @override
  String get extListsSortShuffle => 'Shuffle';

  @override
  String get extListsSortOrder => 'Sort Order';

  @override
  String get extListsAtoZ => 'A to Z';

  @override
  String get extListsZtoA => 'Z to A';

  @override
  String get extListsNewestFirst => 'Newest First';

  @override
  String get extListsEarliestFirst => 'Earliest First';

  @override
  String get extListsMostPopularFirst => 'Most Popular First';

  @override
  String get extListsLeastPopularFirst => 'Least Popular First';

  @override
  String get extListsHighestFirst => 'Highest First';

  @override
  String get extListsLowestFirst => 'Lowest First';

  @override
  String get extListsShowUserRatings => 'Show User Ratings?';

  @override
  String get extListsCustomName => 'Home Row Custom Name';

  @override
  String get extListsEnterRowName => 'Enter row name...';

  @override
  String get extListsDiscover => 'Discover Lists';

  @override
  String extListsFetchFailed(String title) {
    return '$title couldn\'t be fetched. Try again in a moment.';
  }

  @override
  String extListsDeleteConfirm(String name) {
    return 'Are you sure you want to delete \"$name\"?';
  }

  @override
  String get audioPlayerLyrics => 'Lyrics';

  @override
  String extListsFetching(String title) {
    return 'Fetching $title';
  }

  @override
  String liveControlWatchForTeam(String team) {
    return 'Watch for $team';
  }

  @override
  String liveControlWatchingForTeam(String team) {
    return 'Watching for $team games';
  }

  @override
  String liveControlWatchingTeam(String team) {
    return 'Watching $team';
  }

  @override
  String liveControlStopWatchingTeam(String team) {
    return 'Stop watching $team?';
  }

  @override
  String liveControlWatchForTeamSport(String team, String sport) {
    return 'Watch for $team $sport';
  }

  @override
  String liveControlWatchingTeamSport(String team, String sport) {
    return 'Watching $team $sport';
  }

  @override
  String liveControlStopWatchingTeamSport(String team, String sport) {
    return 'Stop watching $team $sport?';
  }

  @override
  String liveControlWatchingForTeamSport(String team, String sport) {
    return 'Watching for $team $sport games';
  }

  @override
  String liveControlStoppedWatchingForTeamSport(String team, String sport) {
    return 'Stopped watching for $team $sport games';
  }

  @override
  String liveControlTeamSport(String sport) {
    String _temp0 = intl.Intl.selectLogic(sport, {
      'football': 'football',
      'basketball': 'basketball',
      'hockey': 'hockey',
      'baseball': 'baseball',
      'soccer': 'soccer',
      'softball': 'softball',
      'volleyball': 'volleyball',
      'lacrosse': 'lacrosse',
      'golf': 'golf',
      'tennis': 'tennis',
      'rugby': 'rugby',
      'cricket': 'cricket',
      'wrestling': 'wrestling',
      'field_hockey': 'field hockey',
      'water_polo': 'water polo',
      'beach_volleyball': 'beach volleyball',
      'other': '$sport',
    });
    return '$_temp0';
  }

  @override
  String liveControlTeamSportWomens(String sport) {
    return 'women\'s $sport';
  }

  @override
  String liveControlTeamSportMens(String sport) {
    return 'men\'s $sport';
  }

  @override
  String liveControlWatchingProgram(String name) {
    return 'Watching for \"$name\"';
  }

  @override
  String liveControlStopWatchingProgram(String name) {
    return 'Stop watching for \"$name\"?';
  }

  @override
  String liveControlStoppedWatchingForTeam(String team) {
    return 'Stopped watching for $team games';
  }

  @override
  String liveControlStoppedWatchingFor(String name) {
    return 'Stopped watching for \"$name\"';
  }

  @override
  String get liveControlStopWatchingFailed =>
      'Couldn\'t stop watching right now. Try again in a moment.';

  @override
  String get liveControlWatchingValue => 'Watching';

  @override
  String get liveControlStopWatchingPrompt =>
      'Press Select again to stop watching';

  @override
  String get liveControlRuleIsHousehold =>
      'The household watches for this, so this profile can\'t stop it.';

  @override
  String get houseDeleteWatchedChoice =>
      'Delete what\'s been watched, keep getting new episodes';

  @override
  String houseDeleteWatchedTitle(String name) {
    return 'Delete the watched episodes of \"$name\"?';
  }

  @override
  String houseDeleteWatchedEpisodes(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes you\'ve watched, $size, go to Recently Deleted',
      one: '1 episode you\'ve watched, $size, goes to Recently Deleted',
    );
    return '$_temp0';
  }

  @override
  String houseDeleteWatchedKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count episodes stay: you haven\'t finished them yet, they\'re still arriving, or someone is watching one right now',
      one:
          '1 episode stays: you haven\'t finished it yet, it\'s still arriving, or someone is watching it right now',
    );
    return '$_temp0';
  }

  @override
  String get houseDeleteWatchedNothing =>
      'You haven\'t finished any of it yet.';

  @override
  String houseDeleteWatchedOthersNotWatched(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count of these haven\'t been watched by $name yet',
      one: '1 of these hasn\'t been watched by $name yet',
    );
    return '$_temp0';
  }

  @override
  String get houseDeleteWatchedKeepsComing =>
      'New episodes keep coming to this house. The deleted ones won\'t come back unless you recover them.';

  @override
  String get houseDeleteWatchedConfirm => 'Delete watched';

  @override
  String houseDeleteWatchedDone(String name) {
    return 'Deleted the watched episodes of \"$name\"';
  }

  @override
  String get houseDeleteWatchedFailed =>
      'Couldn\'t delete the watched episodes right now. Try again in a moment.';

  @override
  String get houseDeleteChoice => 'Delete everything and stop getting it';

  @override
  String houseDeleteTitle(String name) {
    return 'Delete everything for \"$name\"?';
  }

  @override
  String houseDeleteFiles(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0, $size, go to Recently Deleted until room is needed';
  }

  @override
  String houseDeleteRequests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count requests are canceled',
      one: '1 request is canceled',
    );
    return '$_temp0';
  }

  @override
  String houseDeleteDownloads(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count downloads on their way are stopped',
      one: '1 download on its way is stopped',
    );
    return '$_temp0';
  }

  @override
  String houseDeleteRecordings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scheduled recordings are canceled',
      one: '1 scheduled recording is canceled',
    );
    return '$_temp0';
  }

  @override
  String houseDeleteRules(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recording rules are stopped',
      one: '1 recording rule is stopped',
    );
    return '$_temp0';
  }

  @override
  String get houseDeleteNothingHere => 'Nothing of it is in this house now.';

  @override
  String get houseDeleteNeverAgain =>
      'It won\'t be recorded, requested or delivered to this house again.';

  @override
  String get houseDeleteConfirm => 'Delete everything';

  @override
  String houseDeleteDone(String name) {
    return 'Deleted everything for \"$name\"';
  }

  @override
  String get houseDeleteStillWorking =>
      'Still deleting. This can take a few minutes; you can keep watching. What has gone so far is in Recently Deleted.';

  @override
  String get houseDeleteFailed =>
      'Couldn\'t delete everything right now. Try again in a moment.';

  @override
  String houseDeletePartly(String what) {
    return 'Some of it couldn\'t be done: $what';
  }

  @override
  String get liveControlPictures => 'Pictures';

  @override
  String get personalizationSounds => 'Sounds';

  @override
  String get personalizationSoundsSubtitle =>
      'A short rising tone when you choose something or a menu opens, a falling one when you go back. Moving around makes no sound.';

  @override
  String get styleOledProtection => 'OLED protection';

  @override
  String get styleOledProtectionSubtitle =>
      'Moves the menus, pages, messages and the screensaver\'s words by a pixel or two every few minutes. Channel Watch, Sky Watch and Space Watch drift slowly and dim a little after 45 minutes without a button press; weather radio and music dim after 20 minutes, and, with the screensaver off, the menus and the guide after 30. Films and other channels stay as they are.';

  @override
  String get homeRowsDisplayRewatchRow => 'Display Rewatch Row';

  @override
  String get homeRowsDisplayRewatchRowSubtitle =>
      'Show Rewatch row in Home Sections';

  @override
  String get homeRowsDisplaySinceYouWatched => 'Display Since You Watched Rows';

  @override
  String get homeRowsDisplaySinceYouWatchedSubtitle =>
      'Show and customize Since You Watched rows in Home Sections.';

  @override
  String get seasonalSurpriseSearchSubtitle =>
      'Off, Automatic, or one effect you pick';

  @override
  String get automationSkipping => 'Skipping';

  @override
  String get automationSegmentCountdown => 'Show how much is left';

  @override
  String get automationSegmentAutoHide => 'Take the offer away after';

  @override
  String get automationSegmentAutoHideDescription =>
      'How long the offer to skip waits on screen when you ignore it. Off leaves it up until the part it would skip has finished.';

  @override
  String get stillWatchingPromptDescription =>
      'Ask whether you are still watching after a number of episodes in a row.';

  @override
  String get diagnosticsSendCrashReports => 'Send crash reports';

  @override
  String get entityCardNotOnTv => 'Not on TV right now';

  @override
  String get entityCardPressToStop => 'Press to stop';

  @override
  String get entityCardOptions => 'Change how this is recorded';

  @override
  String get entityCardRecordingNotAllowed =>
      'Recording isn\'t available on this profile.';

  @override
  String get entityCardRequestNotAllowed =>
      'Asking for this isn\'t available on this profile.';

  @override
  String get entityCardNothingToAskFor =>
      'There\'s nothing to ask for here yet. It isn\'t on television and nobody has it.';

  @override
  String get entityCardOnlyRepeatsSoFar =>
      'Only repeats are on for now, so nothing is set to record yet.';

  @override
  String entityCardNotOnTvThrough(String date) {
    return 'Not on TV through $date';
  }

  @override
  String get entityCardOnlyRepeatsForNow => 'Only repeats on for now';

  @override
  String entityCardOnlyRepeatsThrough(String date) {
    return 'Only repeats on through $date';
  }

  @override
  String get entityCardToday => 'Today';

  @override
  String get entityCardTomorrow => 'Tomorrow';

  @override
  String entityCardNextLine(String when, String time) {
    return 'Next: $when $time';
  }

  @override
  String get entityCardOnNow => 'On now';

  @override
  String entityCardOnNowOn(String channel) {
    return 'On now on $channel';
  }

  @override
  String entityCardTodayAt(String time) {
    return 'Today $time';
  }

  @override
  String entityCardTomorrowAt(String time) {
    return 'Tomorrow $time';
  }

  @override
  String entityCardNextDayAt(String day, String time) {
    return 'Next $day $time';
  }

  @override
  String get entityCardWatchingForNewEpisodes => 'Watching for new episodes';

  @override
  String get entityCardWatchForNewEpisodes => 'Watch for new episodes';

  @override
  String get entityCardOpen => 'Open';

  @override
  String get entityCardRecordingIt => 'Recording it';

  @override
  String get entityCardRecordIt => 'Record it';

  @override
  String get entityCardRequestItAgain => 'Request it again';

  @override
  String get entityCardRequestIt => 'Request it';

  @override
  String get entityCardWatchingForIt => 'Watching for it';

  @override
  String entityCardStoppedWatchingFor(String title) {
    return 'Stopped watching for $title.';
  }

  @override
  String entityCardWontBeRecorded(String title) {
    return '$title won\'t be recorded.';
  }

  @override
  String entityCardCanceledRequest(String title) {
    return 'Canceled the request for $title.';
  }

  @override
  String entityCardWatchingForNewEpisodesOf(String title) {
    return 'Watching for new episodes of $title';
  }

  @override
  String get entityCardWillRecordWhenOn => 'It will record when it is on.';

  @override
  String entityCardWatchingForTitle(String title) {
    return 'Watching for $title';
  }

  @override
  String get entityCardWillRecordWheneverOn =>
      'It will record whenever it is on.';

  @override
  String entityCardRecordingTitle(String title) {
    return 'Recording $title';
  }

  @override
  String get entityCardJustThisOnce => 'Just this once, when it airs.';

  @override
  String get entityCardRequestedNotHereYet => 'Requested. Not here yet.';

  @override
  String get entityCardInRecordingManager =>
      'It is in the Recording Manager, under Requested.';

  @override
  String entityCardMoreAirings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'and $count more times.',
      one: 'and 1 more time.',
    );
    return '$_temp0';
  }

  @override
  String get entityCardCannotStopHere =>
      'You can take that off in the Recording Manager.';

  @override
  String get entityCardTryAgain =>
      'Couldn\'t do that right now. Try again in a moment.';

  @override
  String get entityCardSetUpFailed =>
      'Couldn\'t set that up right now. Try again in a moment.';

  @override
  String get playerSubtitleStyleHeading => 'How subtitles look';

  @override
  String get playerSubtitleSmaller => 'Smaller';

  @override
  String get playerSubtitleLarger => 'Larger';

  @override
  String get guideAllSports => 'All sports';

  @override
  String guideSportName(String sport) {
    String _temp0 = intl.Intl.selectLogic(sport, {
      'football': 'Football',
      'basketball': 'Basketball',
      'baseball': 'Baseball',
      'hockey': 'Hockey',
      'soccer': 'Soccer',
      'golf': 'Golf',
      'tennis': 'Tennis',
      'racing': 'Racing',
      'combat': 'Boxing and MMA',
      'wrestling': 'Wrestling',
      'volleyball': 'Volleyball',
      'softball': 'Softball',
      'lacrosse': 'Lacrosse',
      'rugby': 'Rugby',
      'cricket': 'Cricket',
      'poker': 'Poker',
      'rodeo': 'Rodeo',
      'outdoors': 'Fishing and hunting',
      'other': 'Other sports',
    });
    return '$_temp0';
  }

  @override
  String guideSportsFilterLabel(String sport) {
    return 'Sports: $sport';
  }

  @override
  String guideSportCountSpoken(String sport, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in the guide',
      one: '1 in the guide',
    );
    return '$sport, $_temp0';
  }

  @override
  String get carPlayListenTab => 'Listen';

  @override
  String get carPlayAntennaChannels => 'Antenna';

  @override
  String get carPlayInternetChannels => 'Internet';

  @override
  String get carPlayRecentlyRecorded => 'Recently recorded';

  @override
  String get carPlayAllBusyLong =>
      'Everything that can play at once is busy. Try again when something stops.';

  @override
  String get carPlayAllBusyShort => 'Everything is busy right now';

  @override
  String get carPlayWontPlayLong =>
      'This won\'t play right now. Try again in a moment.';

  @override
  String get carPlayWontPlayShort => 'Won\'t play right now';

  @override
  String carPlayTunerAskLong(String program, String channel) {
    return '$program is about to record on $channel. To record it, this screen needs to change channel.';
  }

  @override
  String carPlayTunerAskShort(String program) {
    return '$program is about to record';
  }

  @override
  String get carPlayTunerAskUnnamedLong =>
      'A recording is about to start. To record it, this screen needs to change channel.';

  @override
  String get carPlayTunerAskUnnamedShort => 'A recording is about to start';

  @override
  String get carPlayTunerRecord => 'Record it (change channel)';

  @override
  String get carPlayTunerKeep => 'Keep watching (don\'t record)';

  @override
  String carPlayTunerYieldedLong(String program) {
    return 'Recording $program. Choose another channel to keep watching.';
  }

  @override
  String carPlayTunerYieldedShort(String program) {
    return 'Recording $program';
  }

  @override
  String get carPlayTunerYieldedUnnamed =>
      'Something is recording now. Choose another channel to keep watching.';

  @override
  String get carPlayLoading => 'Loading';

  @override
  String get carPlayNothingHere => 'Nothing here yet';

  @override
  String get emulatorCoreSettingsNotDownloaded =>
      'This core is not downloaded yet.';

  @override
  String get emulatorCoreSettingsUnreadable =>
      'This core\'s settings cannot be read on this device. You can still reset them to defaults below.';

  @override
  String get emulatorCoreSettingsReadFailed =>
      'Could not read this core\'s settings.';

  @override
  String get emulatorCoreSettingsSaveFailed => 'Could not save these settings.';

  @override
  String get emulatorCoreSettingsResetFailed =>
      'Could not reset these settings.';

  @override
  String emulatorCoreSettingsTitle(String system) {
    return '$system settings';
  }

  @override
  String get emulatorCoreSettingsWarning =>
      'These are the emulator core\'s own settings. Some combinations can stop a game from starting, or close the app while it runs. If something breaks, use Reset to defaults below.';

  @override
  String get diagnosticsReportSent => 'Report sent';

  @override
  String diagnosticsReportSentNamed(String fileName) {
    return 'Report sent: $fileName';
  }

  @override
  String get diagnosticsReportNotSent =>
      'The report could not be sent. Try again in a moment.';

  @override
  String get diagnosticsLogsCopied => 'Logs copied to clipboard';

  @override
  String get diagnosticsEntryCopied => 'Entry copied to clipboard';

  @override
  String get diagnosticsLogsCleared => 'Logs cleared';

  @override
  String get diagnosticsAllCategories => 'All categories';

  @override
  String get diagnosticsLogging => 'Logging';

  @override
  String get diagnosticsEnableLogging => 'Enable diagnostic logging';

  @override
  String get diagnosticsEnableLoggingSubtitle =>
      'Capture media, Discover sign-in, network and other diagnostics so they can be sent as a report.';

  @override
  String get diagnosticsSendCrashReportsSubtitle =>
      'Save a report when the app crashes and send it to your own server the next time it connects. Nothing is sent anywhere else.';

  @override
  String get diagnosticsReports => 'Reports';

  @override
  String diagnosticsReportsCaptured(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Reports ($count entries captured)',
      one: 'Reports (1 entry captured)',
    );
    return '$_temp0';
  }

  @override
  String get diagnosticsSendReport => 'Send report to server';

  @override
  String get diagnosticsCopyAllLogs => 'Copy all logs';

  @override
  String get diagnosticsCopyAllLogsSubtitle =>
      'Copy the full report to the clipboard.';

  @override
  String get diagnosticsClearLogs => 'Clear captured logs';

  @override
  String get diagnosticsClearLogsSubtitle =>
      'Discard everything captured so far.';

  @override
  String get diagnosticsRecentLogs => 'Recent logs';

  @override
  String diagnosticsRecentLogsFiltered(int shown, int count) {
    return 'Recent logs ($shown of $count)';
  }

  @override
  String get diagnosticsFilter => 'Filter';

  @override
  String get diagnosticsEnableLoggingFirst =>
      'Enable diagnostic logging first.';

  @override
  String get diagnosticsReportsNotTaken =>
      'Your server cannot receive reports.';

  @override
  String get diagnosticsNoEntriesYet => 'No entries captured yet.';

  @override
  String get diagnosticsSendReportSubtitle =>
      'Send the captured logs to your own server as a report.';

  @override
  String diagnosticsFilteredEmpty(String category, int total) {
    return 'No $category entries. $total captured in other categories. Tap Filter to change.';
  }

  @override
  String get diagnosticsNoLogEntries =>
      'No log entries yet. Reproduce the issue, then send a report.';

  @override
  String get diagnosticsLoggingOff =>
      'Logging is off. Turn it on, reproduce the issue, then send a report.';

  @override
  String get diagnosticsCategoryMedia => 'Media';

  @override
  String get diagnosticsCategoryDiscoverSignIn => 'Discover sign-in';

  @override
  String get diagnosticsCategorySync => 'Sync';

  @override
  String get audioPrefsRedetect => 'Re-detect & apply recommended';

  @override
  String get audioPrefsRedetectSubtitle =>
      'Re-run audio detection and reset to the recommended settings.';

  @override
  String audioPrefsRedetected(String route) {
    return 'Audio re-detected: $route';
  }

  @override
  String get audioPrefsAudioStream => 'Audio Stream';

  @override
  String get audioPrefsAudioOutput => 'Audio Output';

  @override
  String get audioPrefsPassthroughSettings => 'Passthrough Settings';

  @override
  String get audioPrefsAdvanced => 'Advanced';

  @override
  String get phonesTabletsTitle => 'Phones and tablets';

  @override
  String get phonesTabletsSubtitle =>
      'Watch this house\'s television away from home';

  @override
  String get phonesTabletsIntro =>
      'Phones and tablets that can watch this house\'s television away from home.';

  @override
  String get phonesTabletsNone => 'None yet.';

  @override
  String get phonesTabletsAdd => 'Add a phone or tablet';

  @override
  String get phonesTabletsLooking =>
      'Looking for the house\'s phones and tablets…';

  @override
  String get phonesTabletsWhichTitle => 'What are you adding?';

  @override
  String get phonesTabletsWhichMessage =>
      'It gets a name here so you can tell it apart later.';

  @override
  String get phonesTabletsInUseNow => 'In use now';

  @override
  String get phonesTabletsNeverUsed => 'Never used';

  @override
  String get phonesTabletsLastUsedToday => 'Last used today';

  @override
  String get phonesTabletsLastUsedYesterday => 'Last used yesterday';

  @override
  String phonesTabletsLastUsedOn(String weekday) {
    return 'Last used $weekday';
  }

  @override
  String phonesTabletsLastUsedOnDate(int day, String month) {
    return 'Last used $day $month';
  }

  @override
  String phonesTabletsMonth(String month) {
    String _temp0 = intl.Intl.selectLogic(month, {
      '1': 'January',
      '2': 'February',
      '3': 'March',
      '4': 'April',
      '5': 'May',
      '6': 'June',
      '7': 'July',
      '8': 'August',
      '9': 'September',
      '10': 'October',
      '11': 'November',
      '12': 'December',
      'other': '$month',
    });
    return '$_temp0';
  }

  @override
  String phonesTabletsRemoveTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String phonesTabletsRemoveMessage(String name) {
    return '$name will no longer be able to watch away from home. It can be added again later.';
  }

  @override
  String get phonesTabletsStep1 =>
      '1. On the phone, open Moon TV, go to Settings, Connect to home.';

  @override
  String get phonesTabletsStep2 => '2. Point its camera at this code.';

  @override
  String get phonesTabletsOneUse =>
      'This code works for two minutes and for one phone.';

  @override
  String phonesTabletsAddressLine(String host) {
    return 'If the phone asks for the address, it is $host.';
  }

  @override
  String get phonesTabletsRanOut =>
      'The code ran out. Add the phone again for a new one.';

  @override
  String phonesTabletsAdded(String name) {
    return '$name can now watch away from home. It uses this house\'s accounts and remembers where everyone left off.';
  }

  @override
  String get phonesTabletsCodeForPhone =>
      'The square code for the phone to read';

  @override
  String get playbackControlsWhereRecord => 'Live TV, when you may record';

  @override
  String get playbackControlsWhereUpNext => 'When something comes next';

  @override
  String get playbackControlsWhereStartOver => 'Once you are past the start';

  @override
  String get playbackControlsWhereSubtitles => 'When there are subtitles';

  @override
  String get playbackControlsWhereAudio =>
      'When there is more than one soundtrack';

  @override
  String get playbackControlsWhereSeries => 'Episodes and recordings of a show';

  @override
  String get playbackControlsWhereFilm => 'Films';

  @override
  String get playbackControlsWhereEverything => 'Everything you watch';

  @override
  String get playbackControlsNoRemoteButton => 'No remote button does this';

  @override
  String get playbackControlsMoveHint => 'Up or Down to move. Press to let go.';

  @override
  String get playbackControlsIntro =>
      'The buttons under the progress bar while something plays. The top row comes first and has the first focus; the bottom row repeats what the remote already does, and each of those shows its remote shortcut. When they all fit, they share one row in this order. Press a control to pick it up, then Up or Down to move it, across the rows too.';

  @override
  String get playbackControlsTopRow => 'Top row';

  @override
  String get playbackControlsBottomRow => 'Bottom row';

  @override
  String get playbackControlsReset => 'Put back the standard order';

  @override
  String get playbackControlsResetSubtitle =>
      'Subtitles, Audio, Record and the others the remote has no button for on top; the play, skip and live controls below.';

  @override
  String get playbackControlsMove => 'Move';

  @override
  String get playbackControlsMoving => 'Moving';

  @override
  String playbackControlsMoveSpoken(String control) {
    return '$control, Move';
  }

  @override
  String get syncPlayWatchTogetherOptions => 'Watch Together Options';

  @override
  String get homeRowsRewatch => 'Rewatch';

  @override
  String get homeRowsRewatchSortByDescription =>
      'Choose sorting method for completed items';

  @override
  String get homeRowsRewatchIncludeMovies => 'Include Movies';

  @override
  String get homeRowsRewatchIncludeMoviesSubtitle =>
      'Show watched movies in the rewatch row';

  @override
  String get homeRowsRewatchIncludeShows => 'Include Shows';

  @override
  String get homeRowsRewatchIncludeShowsSubtitle =>
      'Show watched TV shows in the rewatch row';

  @override
  String get homeRowsRewatchIncludeCollections => 'Include Collections';

  @override
  String get homeRowsRewatchIncludeCollectionsSubtitle =>
      'Show watched collections in the rewatch row';

  @override
  String get homeRowsSinceYouWatched => 'Since You Watched';

  @override
  String get homeRowsSinceYouWatchedSourceDescription =>
      'Choose where recommendations come from: Moon TV\'s own pick from your library, or similar titles from TMDB. Online recommendations need Discover to be set up.';

  @override
  String get homeRowsSinceYouWatchedSourceType => 'Source Type';

  @override
  String get homeRowsSinceYouWatchedSourceTypeDescription =>
      'Choose type of items to recommend';

  @override
  String get homeRowsSinceYouWatchedSourceItem => 'Source Item';

  @override
  String get homeRowsSinceYouWatchedSourceItemDescription =>
      'Choose which source item to base recommendations on';

  @override
  String get homeRowsSinceYouWatchedNumRows => 'Number of Rows to Add';

  @override
  String get homeRowsSinceYouWatchedNumRowsDescription =>
      'Choose how many Since You Watched rows to display (1-5)';

  @override
  String get homeRowsSinceYouWatchedIncludeWatched =>
      'Include Previously Watched';

  @override
  String get homeRowsSinceYouWatchedIncludeWatchedSubtitle =>
      'Include watched items in recommendations';

  @override
  String get homeRowsStudiosLoadFailed =>
      'Couldn\'t load the studios in your library. Try again in a moment.';

  @override
  String get homeRowsStudiosNone => 'No studios found in library.';

  @override
  String homeRowsStudiosSelectedCount(int selected, int total, int visible) {
    return '$selected of $total selected ($visible visible)';
  }

  @override
  String extListsSourceAndType(String source, String type) {
    return 'Source: $source | Type: $type';
  }

  @override
  String get homeTonightLabel => 'Tonight for you';

  @override
  String homeTonightGameOnNow(String game) {
    return '$game, on now';
  }

  @override
  String homeTonightGameOnNowChannel(String game, String channel) {
    return '$game, on now ($channel)';
  }

  @override
  String homeTonightGameLater(String game, String time) {
    return '$game, at $time';
  }

  @override
  String homeTonightGameLaterChannel(String game, String time, String channel) {
    return '$game, at $time ($channel)';
  }

  @override
  String homeTonightNewRecordings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new recordings',
      one: '1 new recording',
    );
    return '$_temp0';
  }

  @override
  String homeTonightArrived(String title) {
    return '$title arrived';
  }

  @override
  String homeTonightRecording(String title) {
    return '$title is recording';
  }

  @override
  String homeTonightRecordingMore(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more',
      one: '1 more',
    );
    return '$title and $_temp0 are recording';
  }

  @override
  String get homeTonightSetting => 'Tonight for you';

  @override
  String get homeTonightSettingSubtitle =>
      'One line at the top of Home with what matters tonight';

  @override
  String get recordingManagerRemoveRequest => 'Remove request';

  @override
  String get recordingManagerUntitled => 'Untitled';

  @override
  String get recordingManagerSearchAgain => 'Search again now';

  @override
  String get recordingManagerChangeSettings => 'Change settings';

  @override
  String recordingManagerCancelRequestTitle(String title) {
    return 'Cancel the request for \"$title\"?';
  }

  @override
  String get recordingManagerNoLongerRequested =>
      'It will no longer be requested.';

  @override
  String get recordingManagerUnavailable =>
      'Watching for shows by name isn\'t set up here yet.';

  @override
  String get recordingManagerNothingToRecord => 'Nothing is set to record yet.';

  @override
  String get recordingManagerNothingToRecordGuide =>
      'Nothing is set to record yet. Choose a program in the Guide and press Record, or press Record while something is playing.';

  @override
  String get recordingManagerNothingWatchedFor =>
      'You\'re not watching for anything yet. Search for a show and choose \"Watch for this\", or press Record while something is playing.';

  @override
  String get recordingManagerNothingRequested =>
      'Nothing has been requested yet. To ask for a film or show that isn\'t here, find it in Search and choose Request.';

  @override
  String get recordingManagerRecordingHeading => 'Recording';

  @override
  String get recordingManagerRecordingSubtitle =>
      'In order. The top one wins when two of these want to record at the same time.';

  @override
  String get recordingManagerArrived => 'Arrived';

  @override
  String get recordingManagerArrivedSubtitle =>
      'Each one leaves this list once it has been played, or after a day.';

  @override
  String get recordingManagerOnTheWay => 'On the way';

  @override
  String get recordingManagerCancelRequest => 'Cancel request';

  @override
  String get recordingOptionsNewEpisodesOnly => 'New episodes only';

  @override
  String get recordingOptionsNewShowingsOnly => 'New showings only';

  @override
  String get recordingOptionsNewEpisodesAndRepeats =>
      'New episodes and repeats';

  @override
  String get recordingOptionsNewShowingsAndRepeats =>
      'New showings and repeats';

  @override
  String get recordingOptionsRecordFrom => 'Record from';

  @override
  String get recordingOptionsKeepLookingFor => 'Keep looking for';

  @override
  String get recordingOptionsKeepLookingForNote =>
      'How long to keep watching the guide for this before giving up. Nothing already set to record is affected.';

  @override
  String get recordingOptionsQualityFloorNote =>
      'A showing below this is left alone, even when it is the only one.';

  @override
  String get recordingOptionsOnlyWhenIts => 'Only when it\'s';

  @override
  String get recordingOptionsChannel => 'Channel';

  @override
  String get recordingOptionsAnyChannel => 'Any channel it airs on';

  @override
  String get recordingOptionsOneChannelOnly => 'One channel only';

  @override
  String recordingOptionsChannelOnly(String channel) {
    return '$channel only';
  }

  @override
  String get recordingOptionsKeepAtMost => 'Keep at most';

  @override
  String get recordingOptionsStartEarly => 'Start early';

  @override
  String get recordingOptionsStopLate => 'Keep recording after it ends';

  @override
  String get recordingOptionsPriority => 'Priority';

  @override
  String get recordingOptionsPriorityNote =>
      'When two recordings clash at the same time, the higher one wins.';

  @override
  String get recordingOptionsCancelThisRequest => 'Cancel this request';

  @override
  String get recordingOptionsStopThisShow => 'Stop recording this show';

  @override
  String get recordingOptionsManageAll => 'Manage all recordings';

  @override
  String get recordingOptionsManageAllValue =>
      'Everything being recorded, and the schedule';

  @override
  String get recordingOptionsRepeatsTitle => 'Record repeats too?';

  @override
  String recordingOptionsRepeatsKeeps(int keep) {
    return 'This records every showing, including reruns, so a marathon channel can fill the schedule fast. It will keep the $keep most recent and delete older ones.';
  }

  @override
  String get recordingOptionsRepeatsKeepsAll =>
      'This records every showing, including reruns, so a marathon channel can fill the disk. Nothing is deleted automatically, because you chose to keep them all.';

  @override
  String get recordingOptionsRecordRepeats => 'Record repeats';

  @override
  String recordingOptionsStopTitle(String title) {
    return 'Stop recording \"$title\"?';
  }

  @override
  String get recordingOptionsStopMessage =>
      'Nothing already recorded is deleted.';

  @override
  String get recordingOptionsStopRecording => 'Stop recording';

  @override
  String get recordingOptionsTitle => 'Recording options';

  @override
  String get recordSheetTonight => 'Tonight';

  @override
  String recordSheetWeekdayShort(String weekday) {
    String _temp0 = intl.Intl.selectLogic(weekday, {
      '1': 'Mon',
      '2': 'Tue',
      '3': 'Wed',
      '4': 'Thu',
      '5': 'Fri',
      '6': 'Sat',
      '7': 'Sun',
      'other': '$weekday',
    });
    return '$_temp0';
  }

  @override
  String recordSheetShowingThisChannel(String showing) {
    return '$showing · this channel';
  }

  @override
  String get recordSheetNothingChanges => 'Nothing changes';

  @override
  String get recordSheetFifteenMinutesMore => '15 minutes more';

  @override
  String get recordSheetStopEveryEpisode => 'Stop recording every episode';

  @override
  String get recordSheetKeepsRecorded => 'Keeps what has already been recorded';

  @override
  String get recordSheetSameName => 'More than one of these has this name';

  @override
  String get recordSheetWhereverBest => 'Wherever it airs best';

  @override
  String get programActionWatchInSmallPicture => 'Watch in the small picture';

  @override
  String get programActionAddToPictures => 'Add to the pictures';

  @override
  String get programActionWatchThisChannelNow => 'Watch this channel now';

  @override
  String programActionWatchChannelNow(String channel) {
    return 'Watch $channel now';
  }

  @override
  String get programActionThisChannel => 'this channel';

  @override
  String get programActionMoreOrLessLikeThis =>
      'More like this / Less like this';

  @override
  String get programActionGoToTheChannel => 'Go to channel';

  @override
  String programActionGoToChannel(String channel) {
    return 'Go to $channel';
  }

  @override
  String seriesRequestFinishTitle(String title) {
    return 'Finish $title';
  }

  @override
  String seriesRequestBetterQualityTitle(String title) {
    return 'Better quality for $title';
  }

  @override
  String seriesRequestForAllEpisodes(int episodes) {
    return 'For all $episodes episodes.';
  }

  @override
  String get seriesRequestGetMissing => 'Get the episodes I\'m missing';

  @override
  String get seriesRequestNothingMissing =>
      'Nothing is missing from the seasons this house has.';

  @override
  String get seriesRequestGetEvery => 'Get every episode';

  @override
  String get seriesRequestHasEvery => 'This house has every episode.';

  @override
  String get seriesRequestRequested => 'Requested.';

  @override
  String get seriesRequestNothingMore => 'Nothing more to ask for.';

  @override
  String get seriesRequestDidNotGoThrough =>
      'That didn\'t go through. Try again later.';

  @override
  String requestQualityTitle(String title) {
    return 'Request $title';
  }

  @override
  String get requestQualityFullCopy => 'Send the full-quality copy';

  @override
  String get requestQualityNotSetUp =>
      'Full quality isn\'t set up at this house yet.';

  @override
  String get requestQualityFitness => 'Put it in Fitness';

  @override
  String get requestQualityFitnessNote =>
      'It goes in Fitness, not Movies or Shows.';

  @override
  String get readerThemeOriginal => 'Original';

  @override
  String get readerThemePaper => 'Paper';

  @override
  String get readerThemeQuiet => 'Quiet';

  @override
  String get readerThemeCalm => 'Calm';

  @override
  String get readerThemeNight => 'Night';

  @override
  String get readerFontSystem => 'System';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Justify';

  @override
  String get readerBold => 'Bold';

  @override
  String get readerContents => 'Contents';

  @override
  String get readerReadingSettings => 'Reading settings';

  @override
  String get bookReaderHighlightSaved => 'Highlight saved';

  @override
  String get bookReaderNotOnAppleTv =>
      'Reading books is not supported on Apple TV.';

  @override
  String get bookReaderLayoutSingle => 'Single';

  @override
  String get bookReaderLayoutTwoPage => 'Two-page';

  @override
  String get bookReaderRightToLeft => 'Right to left (manga)';

  @override
  String get bookReaderLeftToRight => 'Left to right';

  @override
  String get bookReaderThumbnails => 'Thumbnails';

  @override
  String get bookReaderInvertColors => 'Invert colors';

  @override
  String bookReaderAboutMinutes(int minutes) {
    return '~$minutes min';
  }

  @override
  String get bookReaderSearchInDocument => 'Search in document';

  @override
  String get bookReaderHighlight => 'Highlight';

  @override
  String audiobookTimelineBookmark(int number, String label) {
    return 'Bookmark $number: $label';
  }

  @override
  String audiobookTimelineNote(String body) {
    return 'Note: $body';
  }

  @override
  String get controllerUnassigned => 'Unassigned';

  @override
  String get controllerTestAnalog => 'Analog';

  @override
  String get controllerTestDigital => 'Digital';

  @override
  String get controllerTestTitle => 'Controller test';

  @override
  String get controllerTestLeftStick => 'Left stick';

  @override
  String get controllerTestRightStick => 'Right stick';

  @override
  String get controllerTestLastButton => 'Last button';

  @override
  String get controllerTestKeepHolding => 'Keep holding B to go back...';

  @override
  String get controllerTestHoldToGoBack =>
      'Hold B to go back      [ no paddles or light guns ]';

  @override
  String get controllerTestDpad => 'D-pad';

  @override
  String get controllerTestReportedAsButtons => 'reported as buttons';

  @override
  String get controllerTestNoButtonYet => 'No button pressed yet.';

  @override
  String controllerTestButton(String button) {
    return 'Button $button';
  }

  @override
  String controllerTestButtonNamed(String button, String label) {
    return 'Button $button ($label)';
  }

  @override
  String controllerTestSnap(String position) {
    return 'snap $position';
  }

  @override
  String gamePlayerPlaybackError(String error) {
    return 'Playback error: $error';
  }

  @override
  String get gamePlayerRemoteIsController =>
      'No game controller connected, so the remote is the controller.';

  @override
  String get gamesNotOnThisServer => 'This server does not support games.';

  @override
  String get gamePlayerSystemNotYet => 'This system is not supported yet.';

  @override
  String get gamePlayerSystemNotOnDevice =>
      'This system is not supported on this device.';

  @override
  String get gamePlayerCoreNotInstalled =>
      'The core for this system is not installed. Add it in Settings > Playback > Emulator Cores.';

  @override
  String get gameNotFound => 'Game not found.';

  @override
  String get gamePlayerDownloading => 'Downloading...';

  @override
  String gamePlayerBadFileName(String detail) {
    return 'This game has an invalid file name and cannot be downloaded. ($detail)';
  }

  @override
  String gamePlayerBadBiosName(String detail) {
    return 'A required BIOS file has an invalid name and cannot be downloaded. ($detail)';
  }

  @override
  String get gamePlayerStarting => 'Starting...';

  @override
  String get gamePlayerArchiveNotSupported =>
      'This archive format is not supported.';

  @override
  String get gamePlayerInstallingSystemFiles => 'Installing system files...';

  @override
  String get gamePlayerSystemFilesFailed =>
      'The system files for this core could not be installed. Check your connection and try again.';

  @override
  String get gamePlayerCoreNotIncluded =>
      'The core for this system is not included in this build.';

  @override
  String get gamePlayerCoreNotStarting =>
      'The native emulator core for this game is not starting.';

  @override
  String gamePlayerCouldNotStart(String detail) {
    return 'Could not start this game. ($detail)';
  }

  @override
  String get gamePlayerArchiveBadName =>
      'The downloaded archive contains an unusable file name.';

  @override
  String get gamePlayerKeepPlaying => 'Keep playing';

  @override
  String get gamePlayerSaveAndExit => 'Save & exit';

  @override
  String get gamePlayerExitGame => 'Exit game';

  @override
  String get gamePlayerKeepEditing => 'Keep editing';

  @override
  String get gamePlayerPressStart => 'Press Start';

  @override
  String get gamePlayerPressSelect => 'Press Select';

  @override
  String get gamePlayerFastForwardOn => 'Fast-forward: On';

  @override
  String get gamePlayerFastForwardOff => 'Fast-forward: Off';

  @override
  String get gamePlayerControllerMapping => 'Controller mapping';

  @override
  String get gamePlayerResetEmulatorSettings => 'Reset emulator settings';

  @override
  String get gamePlayerSettingsUnreadable =>
      'Saved settings could not be read; not overwriting them.';

  @override
  String get gamePlayerSettingNotSaved =>
      'Setting applied for now, but not saved.';

  @override
  String get gamePlayerCouldNotSaveState => 'Could not save state.';

  @override
  String get gamePlayerSaveFailedStillPlaying =>
      'Could not save state. Still playing.';

  @override
  String get gamePlayerCouldNotLoadState => 'Could not load state.';

  @override
  String get gamePlayerRestartUnavailable =>
      'Restart is not available for this core.';

  @override
  String get gamePlayerCouldNotRestart => 'Could not restart.';

  @override
  String get gamePlayerCouldNotResetSettings =>
      'Could not reset emulator settings.';

  @override
  String get gamePlayerCouldNotLoadSettings =>
      'Could not load emulator settings.';

  @override
  String gamePlayerGamepad(String id) {
    return 'Gamepad $id';
  }

  @override
  String get gamePlayerAssignmentsUnreadable =>
      'Saved player assignments could not be read; not overwriting them.';

  @override
  String get gamePlayerAssignmentNotSaved =>
      'Player assignment applied for now, but not saved.';

  @override
  String get gamePlayerCouldNotVerifyPlayerOne =>
      'Could not verify whether Player 1 currently has a connected controller.';

  @override
  String get gamePlayerRemoteAsPlayerOne =>
      'The remote will play as Player 1, which is very limited.';

  @override
  String get gamePlayerKeyboardAsPlayerOne =>
      'The keyboard will play as Player 1, which is very limited.';

  @override
  String get gamePlayerNoInputForPlayerOne =>
      'Player 1 will have no input at all.';

  @override
  String get gamePlayerAssignedControllerMissing =>
      'Player 1\'s assigned controller is not connected, but another gamepad is.';

  @override
  String get gamePlayerGamepadNotAssigned =>
      'You have a gamepad connected, but none is assigned to Player 1.';

  @override
  String get gamePlayerUseRemote => 'Use the remote for Player 1';

  @override
  String get gamePlayerUseKeyboard => 'Use the keyboard for Player 1';

  @override
  String get gamePlayerLeaveVacant => 'Leave with Player 1 vacant';

  @override
  String get gamePlayerLeaveAnyway => 'Leave anyway';

  @override
  String get gamePlayerMappingUnreadable =>
      'Saved mapping could not be read; not overwriting it.';

  @override
  String get gamePlayerButtonNotSaved =>
      'Button saved for now, but not for next time.';

  @override
  String get gamePlayerControllerTypeUnsupported =>
      'Controller type not supported by this core.';

  @override
  String get gamePlayerControllerTypeNotSaved =>
      'Controller type applied for now, but not saved.';

  @override
  String get gamePlayerCopiedNotSaved => 'Copied for now, but not saved.';

  @override
  String gamePlayerCopiedSomeNotSaved(int failed, int total) {
    return 'Copied, but $failed of $total pads were not saved.';
  }

  @override
  String get gamePlayerSettingsAdvice =>
      'The emulator settings may be reached below. You can reset to defaults and/or change them to try and fix it (e.g. RDP Plugin setting).';

  @override
  String get gamePlayerSwitchIfNoHelp =>
      'If that does not help, open the game\'s details screen and switch it to \"EmulatorJS (WebView)\".';

  @override
  String get gamePlayerSettingsLockedSwitch =>
      'This core\'s settings cannot be changed on this device. Open the game\'s details screen and switch it to \"EmulatorJS (WebView)\".';

  @override
  String get gamePlayerSettingsLockedNoOther =>
      'This core\'s settings cannot be changed on this device, and this game has no other player here.';

  @override
  String get gamePlayerSwitchIfFailing =>
      'Open the game\'s details screen and switch it to \"EmulatorJS (WebView)\" if this keeps failing.';

  @override
  String get gamePlayerConnectController =>
      'Connect a Bluetooth game controller to play.';

  @override
  String get gamePlayerPlayerOneUnavailable => 'Player 1 unavailable';

  @override
  String get gamePlayerExitQuestion =>
      'Exit this game? Progress since the last save will be lost.';

  @override
  String get tryAgainButton => 'Try again';

  @override
  String controllerMappingPlayer(int number) {
    return 'Player $number';
  }

  @override
  String controllerMappingPlayerPinned(int number) {
    return 'Player $number · pinned';
  }

  @override
  String controllerMappingPlayerPinnedInTitle(int number) {
    return 'Player $number, pinned';
  }

  @override
  String get controllerMappingMenuAndNavigation => 'Menu & navigation';

  @override
  String get controllerMappingAndroidGamepad => 'Android gamepad';

  @override
  String get controllerMappingAutoType => 'Auto (Core default)';

  @override
  String get controllerMappingAutoTypeSubtitle =>
      'Let the core choose its default layout';

  @override
  String get controllerMappingSnapOff => 'Off (analog)';

  @override
  String get controllerMappingSnapEightWay => '8-way';

  @override
  String get controllerMappingSnapFourWay => '4-way';

  @override
  String controllerMappingSnapThisGame(String snap) {
    return '$snap - this game only';
  }

  @override
  String controllerMappingSnapThisGameAndController(String snap) {
    return '$snap - this game and controller';
  }

  @override
  String get controllerMappingDefaultLayout => 'Default layout';

  @override
  String get controllerMappingCustomisedThisGame => 'Customised for this game';

  @override
  String get controllerMappingCustomisedEveryGame =>
      'Customised for every game';

  @override
  String controllerMappingButtonLegend(String legend) {
    return 'Button $legend';
  }

  @override
  String get controllerMappingDpadUp => 'D-pad up';

  @override
  String get controllerMappingDpadDown => 'D-pad down';

  @override
  String get controllerMappingDpadLeft => 'D-pad left';

  @override
  String get controllerMappingDpadRight => 'D-pad right';

  @override
  String get controllerMappingDpadCentre => 'D-pad centre';

  @override
  String get controllerMappingEnter => 'Enter';

  @override
  String get controllerMappingEscape => 'Escape';

  @override
  String get controllerMappingCaptions => 'Captions';

  @override
  String get controllerMappingLeftTriggerL2 => 'Left trigger (L2)';

  @override
  String get controllerMappingRightTriggerR2 => 'Right trigger (R2)';

  @override
  String controllerMappingKeyCode(int code) {
    return 'Key code $code';
  }

  @override
  String get controllerMappingACross => 'A / Cross';

  @override
  String get controllerMappingBCircle => 'B / Circle';

  @override
  String get controllerMappingXSquare => 'X / Square';

  @override
  String get controllerMappingYTriangle => 'Y / Triangle';

  @override
  String get controllerMappingLeftBumper => 'Left bumper';

  @override
  String get controllerMappingRightBumper => 'Right bumper';

  @override
  String get controllerMappingLeftTrigger => 'Left trigger';

  @override
  String get controllerMappingRightTrigger => 'Right trigger';

  @override
  String get controllerMappingBackSelect => 'Back / Select';

  @override
  String get controllerMappingStartMenu => 'Start / Menu';

  @override
  String get controllerMappingLeftStickClick => 'Left stick click';

  @override
  String get controllerMappingRightStickClick => 'Right stick click';

  @override
  String get controllerMappingTouchpad => 'Touchpad';

  @override
  String get controllerMappingDisconnectedController =>
      'a disconnected controller';

  @override
  String get controllerMappingConnectController =>
      'Connect a physical controller to change its mapping.';

  @override
  String get controllerMappingSelectedController => 'selected controller';

  @override
  String controllerMappingCopyQuestion(String source, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Copy $source mapping and core controller type to $count other controller profiles?\n\nThis copies Android button keycodes and this core\'s selected layout. Use only with compatible controller layouts; analog axes are not copied.',
      one:
          'Copy $source mapping and core controller type to 1 other controller profile?\n\nThis copies Android button keycodes and this core\'s selected layout. Use only with compatible controller layouts; analog axes are not copied.',
    );
    return '$_temp0';
  }

  @override
  String get controllerMappingCopyMappings => 'Copy mappings';

  @override
  String get controllerMappingThisController => 'this controller';

  @override
  String controllerMappingResetQuestion(String device) {
    return 'Reset $device to the default button layout for this game?\n\nOnly this game and this controller change. Your other games keep their buttons, and this core\'s controller type and stick snap are not touched.';
  }

  @override
  String get controllerMappingResetButtons => 'Reset buttons';

  @override
  String controllerMappingPressToBind(String button) {
    return 'Press the physical button to bind to $button.';
  }

  @override
  String controllerMappingPressToBindNamed(String description, String button) {
    return 'Press the physical button to bind to $description ($button).';
  }

  @override
  String controllerMappingWillSwap(String name) {
    return 'Currently $name; they will swap';
  }

  @override
  String get controllerMappingPlayerAssignment => 'Player assignment';

  @override
  String get controllerMappingCoreControllerType => 'Core controller type';

  @override
  String get controllerMappingCopyToAllNone =>
      'Copy mapping to all controllers (none)';

  @override
  String get controllerMappingCopyToAll => 'Copy mapping to all controllers';

  @override
  String get controllerMappingCopyNeedsPlayer =>
      'Select a controller that holds a player slot';

  @override
  String controllerMappingOtherProfiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count other profiles',
      one: '1 other profile',
    );
    return '$_temp0';
  }

  @override
  String get controllerMappingTestController => 'Test controller';

  @override
  String get controllerMappingTestControllerSubtitle =>
      'Live axis and button readout';

  @override
  String get controllerMappingStickSnap => 'Stick snap';

  @override
  String get controllerMappingResetGame => 'Reset this game to defaults';

  @override
  String get gameDetailLoadFailed =>
      'This game couldn\'t be loaded. Try again in a moment.';

  @override
  String get gameDetailPlayerNotChanged =>
      'The player couldn\'t be changed. Try again in a moment.';

  @override
  String gameDetailMoreIn(String system) {
    return 'More in $system';
  }

  @override
  String gameDetailPlayers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count players',
      one: '1 player',
    );
    return '$_temp0';
  }

  @override
  String get gameDetailSaveFound => 'Save found';

  @override
  String get gameDetailBiosRequired => 'BIOS required';

  @override
  String gameDetailNativeCorePill(String core) {
    return 'Native core · $core';
  }

  @override
  String get gameDetailGenre => 'Genre';

  @override
  String get gameDetailDeveloper => 'Developer';

  @override
  String get gameDetailPublisher => 'Publisher';

  @override
  String get gameDetailFranchise => 'Franchise';

  @override
  String get gameDetailYear => 'Year';

  @override
  String get gameDetailRegion => 'Region';

  @override
  String get gameDetailRating => 'Rating';

  @override
  String get gameDetailFile => 'File';

  @override
  String get gameDetailSize => 'Size';

  @override
  String get gameDetailCore => 'Core';

  @override
  String get gameDetailSaveFoundShort => 'Found';

  @override
  String gameDetailRecommendedCore(String core) {
    return 'Recommended: $core';
  }

  @override
  String gameDetailCoreSpoken(String core) {
    return 'Core, $core';
  }

  @override
  String get gameDetailNativeCore => 'Native core';

  @override
  String gameDetailNotValidated(String core) {
    return 'This archive is not validated for $core and may not launch correctly.';
  }

  @override
  String get gameDetailChoosePlayer => 'Choose player';

  @override
  String gameDetailRecommendedTag(String core) {
    return '$core (Recommended)';
  }

  @override
  String get videoPlaybackDecodingRendering => 'Decoding & Rendering';

  @override
  String get recordActionRecordThisShowing => 'Record this showing';

  @override
  String get recordActionRecordThisGame => 'Record this game';

  @override
  String get recordActionKeepRecordingIfLong =>
      'Keep recording if it runs long';

  @override
  String recordActionWatchForEveryTime(String title) {
    return 'Watch for \"$title\" every time';
  }

  @override
  String recordActionWatchForTeam(String team) {
    return 'Watch for every $team game';
  }

  @override
  String recordActionWatchForTeamSport(String team, String sport) {
    return 'Watch for every $team $sport game';
  }

  @override
  String get recordActionMoreOptions => 'More options';

  @override
  String get recordActionMoreOptionsSubLabel => 'Change how this is recorded';

  @override
  String get recordActionManageInRecordingManager =>
      'Manage in Recording Manager';

  @override
  String get recordActionCalmNotRecorded => 'CALM! TV isn\'t recorded.';

  @override
  String get recordActionProfileCannotRecord =>
      'This profile can\'t set recordings.';

  @override
  String get homeRowMoviesComingSoon => 'Movies Coming Soon';

  @override
  String get homeRowShowsComingSoon => 'Shows Coming Soon';

  @override
  String get homeRowUpcomingReleases => 'Upcoming Releases';

  @override
  String get homeRowSinceYouWatched => 'Since you watched';

  @override
  String homeRowFavoriteKind(String kind) {
    return 'Favorite $kind';
  }

  @override
  String homeRowNextEpisodeDateAndNumber(
    String date,
    String season,
    String episode,
  ) {
    return 'Next Episode: $date (S$season:E$episode)';
  }

  @override
  String homeRowNextEpisodeDate(String date) {
    return 'Next Episode: $date';
  }

  @override
  String homeRowNextEpisodeNumber(String season, String episode) {
    return 'Next Episode: (S$season:E$episode)';
  }

  @override
  String homeRowMonthShort(String month) {
    String _temp0 = intl.Intl.selectLogic(month, {
      '1': 'Jan.',
      '2': 'Feb.',
      '3': 'Mar.',
      '4': 'Apr.',
      '5': 'May',
      '6': 'Jun.',
      '7': 'Jul.',
      '8': 'Aug.',
      '9': 'Sep.',
      '10': 'Oct.',
      '11': 'Nov.',
      '12': 'Dec.',
      'other': '$month',
    });
    return '$_temp0';
  }

  @override
  String homeRowDateOrdinal(String month, int day, String suffix) {
    String _temp0 = intl.Intl.selectLogic(suffix, {
      'st': 'st',
      'nd': 'nd',
      'rd': 'rd',
      'other': 'th',
    });
    return '$month $day$_temp0';
  }

  @override
  String get searchRecentSearches => 'Recent searches';

  @override
  String searchToRequestCount(int count) {
    return 'To request: $count';
  }

  @override
  String searchOnTvOrRequestCount(int count) {
    return 'On TV or to request: $count';
  }

  @override
  String get searchRequestsUnavailable =>
      'Couldn\'t check what can be requested just now.';

  @override
  String searchEverywhereFor(String query) {
    return 'Search everywhere for “$query”';
  }

  @override
  String searchOnTvCount(int count) {
    return 'On TV: $count';
  }

  @override
  String get searchTeamTakeOffInManager =>
      'You can take that off in the Recording Manager.';

  @override
  String get searchTeamCouldNotDo =>
      'Couldn\'t do that right now. Try again in a moment.';

  @override
  String searchTeamStopped(String team) {
    return 'Stopped watching for $team games.';
  }

  @override
  String get searchTeamCouldNotSetUp =>
      'Couldn\'t set that up right now. Try again in a moment.';

  @override
  String searchTeamWatching(String team) {
    return 'Watching for every $team game.';
  }

  @override
  String get guideCouldNotSave => 'Couldn\'t save that right now.';

  @override
  String guideMonthShort(String month) {
    String _temp0 = intl.Intl.selectLogic(month, {
      '1': 'Jan',
      '2': 'Feb',
      '3': 'Mar',
      '4': 'Apr',
      '5': 'May',
      '6': 'Jun',
      '7': 'Jul',
      '8': 'Aug',
      '9': 'Sep',
      '10': 'Oct',
      '11': 'Nov',
      '12': 'Dec',
      'other': '$month',
    });
    return '$_temp0';
  }

  @override
  String guideDateShort(String weekday, String month, int day) {
    return '$weekday, $month $day';
  }

  @override
  String get guideHighlightToPreview => 'Highlight a channel to preview it';

  @override
  String get guideNothingPlaying => 'Nothing playing';

  @override
  String guideNowWatching(String channel) {
    return 'Now watching $channel';
  }

  @override
  String guideNowWatchingProgram(String channel, String program, String time) {
    return 'Now watching $channel · $program · ends $time';
  }

  @override
  String guideFilterStillLooking(String filter) {
    return 'Still looking through the channels for $filter.';
  }

  @override
  String guideFilterNothingFits(String filter) {
    return 'Nothing in these hours fits $filter.';
  }

  @override
  String get guideShowAllChannels => 'Show all channels';

  @override
  String guideFilterChannelCount(String filter, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count channels',
      one: '1 channel',
    );
    return '$filter  ·  $_temp0';
  }

  @override
  String get streamInfoChannel => 'Channel';

  @override
  String get streamInfoProgram => 'Program';

  @override
  String get streamInfoQualityChanges => 'Quality changes';

  @override
  String get streamInfoSmoothQualityChanges => 'Smooth quality changes';

  @override
  String get streamInfoUsual => 'Usual';

  @override
  String get streamInfoPlaying => 'Playing';

  @override
  String get streamInfoBuffering => 'Buffering';

  @override
  String get streamInfoDuration => 'Duration';

  @override
  String liveRecordChipTooltip(String status) {
    return 'Record: $status';
  }

  @override
  String get liveTvCategorySubtitleTv =>
      'Guide video, channels, controls, status bar';

  @override
  String get liveTvCategorySubtitleTouch =>
      'Guide video, channels, Record button';

  @override
  String get playbackControlsShowHeading => 'Which controls show';

  @override
  String get playbackControlsSixNote =>
      'On the TV each row shows six. The rest are under More, at the end of the top row.';

  @override
  String get calmLiveStartBehindTitle => 'Stay 3 minutes behind live';

  @override
  String get calmLiveStartBehindDescription =>
      'After the first break, stay 3 minutes behind live so CALM! covers every break from its start. If you go back to live, the next break is like the first one, and CALM! moves you 3 minutes behind again. Off: you go back to live after each break, and each break starts with a minute or two of commercials.';

  @override
  String get extListsTileSubtitle =>
      'Choose lists from outside your library to show on Home.';

  @override
  String liveControlBackSeconds(int seconds) {
    return 'Back $seconds s';
  }

  @override
  String liveControlForwardSeconds(int seconds) {
    return 'Forward $seconds s';
  }

  @override
  String get settingsSkipBackLengthDescriptionTv =>
      'How far one skip back goes in films, shows, live TV, recordings and audiobooks: the Back button under the progress bar, a tap of Left over the picture and your remote\'s skip back.';

  @override
  String get settingsSkipForwardLengthDescriptionTv =>
      'How far one skip forward goes in films, shows, live TV, recordings and audiobooks: the Forward button under the progress bar, a tap of Right over the picture and your remote\'s skip forward.';

  @override
  String get episodeRatingsNeedsAdditional =>
      'Show ratings on individual episodes. This needs Additional Ratings to be on.';

  @override
  String get clockDisplaySubtitle => 'Show the time in the menu.';

  @override
  String get homeRowsSameShape => 'Same picture shape for every row';

  @override
  String get homeRowsSameShapeSubtitle =>
      'On: every row uses the shape below. Off: each row uses the shape you choose for it.';

  @override
  String get homeRowsSharedShape => 'Picture shape for every row';

  @override
  String get whosWatchingPinTitle => 'Ask for a Profile\'s PIN';

  @override
  String get whosWatchingPinDescription =>
      'When choosing who is watching asks for the PIN of the profile you open. Opening a grown-up\'s profile, the administrator\'s included, from a kids\' or guest profile always asks. A profile without a PIN never asks.';

  @override
  String get whosWatchingPinAlways => 'Always';

  @override
  String get whosWatchingPinLeavingKids => 'Only when leaving a kids\' profile';

  @override
  String get requestsScreenTitle => 'Requests';

  @override
  String get settingsSyncAlwaysTitle => 'Settings kept in step';

  @override
  String get settingsSyncAlwaysSubtitle =>
      'Your settings follow you to your other devices on this home\'s library. A change made while a device was away is sent when it is back.';

  @override
  String get requestsEnableTitle => 'Request Films and Shows';

  @override
  String get requestsEnableSubtitle =>
      'Ask for films and shows this home does not have yet, from a Requests button in the menu.';

  @override
  String get requestsUnavailable =>
      'Requesting films and shows is not switched on for this home.';

  @override
  String get osdButtonsTvNote =>
      'In every player, the buttons switched on here show under the progress bar, in the order set here once you change it. Chapters and Cast & Crew show when what is playing has them, Speed and Favorite for films, shows and recordings, Watch Together while you are in a group. Cast & Crew, Zoom, Info, Favorite and Watch Together start off.';

  @override
  String get playbackControlsWherePlayerButtons =>
      'Films, shows, recordings and live TV, when it is switched on in Player Buttons';

  @override
  String get liveControlSpeed => 'Speed';

  @override
  String get liveControlZoom => 'Zoom';

  @override
  String get liveControlInfo => 'Info';

  @override
  String get planeWatchTitle => 'Sky Watch';

  @override
  String get planeWatchRowSubtitle =>
      'What channel 1.3 shows first, its zoom, and the names on its map';

  @override
  String get planeWatchIntro =>
      'For everyone in the house. A change shows on the channel within a few seconds.';

  @override
  String get planeWatchEmergencies => 'Emergencies first';

  @override
  String get planeWatchEmergenciesSubtitle =>
      'An aircraft that says it is in trouble comes before every other';

  @override
  String get planeWatchFollow => 'Zoom in on what\'s near';

  @override
  String get planeWatchFollowSubtitle => 'Off shows the whole map all the time';

  @override
  String get planeWatchFewNames => 'Fewer names on the map';

  @override
  String get spaceWatchTitle => 'Space Watch';

  @override
  String get spaceWatchRowSubtitle =>
      'Tips for seeing and photographing the northern lights, and its quiet line';

  @override
  String get spaceWatchThisDevice => 'This device';

  @override
  String get spaceWatchLineTitle => 'Northern lights line';

  @override
  String get spaceWatchLineSubtitle =>
      'One quiet line here, once a night at most, when the lights are overhead and the sky is clear. Never during a weather alert.';

  @override
  String get spaceWatchForTheHouse => 'For everyone in the house';

  @override
  String get spaceWatchSatellites => 'Uncrewed satellites';

  @override
  String get spaceWatchFigures => 'Lines between the stars';

  @override
  String get spaceWatchHouseLine => 'Northern lights line, every device';

  @override
  String get spaceWatchHouseLineSubtitle =>
      'Off here turns it off on every device';

  @override
  String get spaceWatchNotSaved =>
      'That could not be saved. Try again in a moment.';

  @override
  String get spaceWatchSeeHeader => 'Seeing the northern lights';

  @override
  String get spaceWatchPhotoHeader => 'Photos with your iPhone';

  @override
  String get shipWatchTitle => 'Channel Watch';

  @override
  String get shipWatchRowSubtitle =>
      'Home, the points boats are timed to, and the ferry landings on channel 1.1';

  @override
  String get shipWatchIntro =>
      'Where Channel Watch draws home and the places it times boats to. A change shows on the channel within a few seconds, for everyone in the house.';

  @override
  String get shipWatchLoading => 'Loading the places';

  @override
  String get shipWatchCouldNotLoad =>
      'Channel Watch\'s places could not be read. Try again in a moment.';

  @override
  String get shipWatchTryAgain => 'Try again';

  @override
  String get shipWatchHomeHeader => 'Home';

  @override
  String get shipWatchHomeNote =>
      'Distances on the channel are measured from here, and the closest boats are listed first.';

  @override
  String get shipWatchSetHome => 'Set home';

  @override
  String get shipWatchTargetsHeader => 'Points boats are timed to';

  @override
  String shipWatchTargetsNote(int max) {
    return 'A boat heading for one shows \"Reaches the point in so many minutes\". Up to $max.';
  }

  @override
  String get shipWatchAddPoint => 'Add a point';

  @override
  String shipWatchPointsFull(int max) {
    return '$max points is the most. Remove one to add another.';
  }

  @override
  String shipWatchLandingsHeader(String ferry) {
    return '$ferry landings';
  }

  @override
  String get shipWatchLandingsHeaderPlain => 'Car ferry landings';

  @override
  String get shipWatchLandingsNote =>
      'Where the car ferry loads. They come from the map; move one only if the ramp is somewhere else.';

  @override
  String shipWatchReachedWithin(String point, String distance) {
    return '$point · reached within $distance';
  }

  @override
  String get shipWatchMovedHere => 'Moved or renamed here';

  @override
  String get shipWatchHelpRow => 'How to find coordinates';

  @override
  String get shipWatchHelpRowSubtitle =>
      'In Apple Maps or Google Maps, or where you are standing';

  @override
  String get shipWatchTvPhoneTip =>
      'Easier on a phone: open Moon TV on your iPhone, go to Settings, Live TV, Channel Watch, and paste the place from Maps.';

  @override
  String get shipWatchNewPoint => 'New point';

  @override
  String get shipWatchName => 'Name';

  @override
  String get shipWatchNameHint => 'For example, The dock';

  @override
  String shipWatchNameNote(String name, int max) {
    return 'Shown on the map and in \"Reaches $name in 6 min\". Up to $max characters.';
  }

  @override
  String get shipWatchWhere => 'Where';

  @override
  String get shipWatchCoordinates => 'Coordinates';

  @override
  String shipWatchCoordinatesHint(String example) {
    return '$example';
  }

  @override
  String shipWatchFormatHelp(String example) {
    return 'Latitude first, then longitude. North is positive, west is negative: this map is around $example.';
  }

  @override
  String shipWatchFormatsAccepted(
    String hemispheres,
    String degreesMinutesSeconds,
  ) {
    return 'You can also paste $hemispheres, or $degreesMinutesSeconds, or a link from Apple Maps or Google Maps.';
  }

  @override
  String shipWatchReadAs(String lat, String lon) {
    return 'Read as latitude $lat, longitude $lon';
  }

  @override
  String get shipWatchProblemNeedTwo =>
      'Two numbers are needed: latitude, then longitude.';

  @override
  String get shipWatchProblemShortLink =>
      'That short link has no coordinates in it. Open it in Maps, then copy the coordinates instead.';

  @override
  String shipWatchProblemNotUnderstood(String example) {
    return 'That doesn\'t look like coordinates. Try $example.';
  }

  @override
  String get shipWatchProblemBadMinutes => 'Minutes and seconds go up to 59.';

  @override
  String get shipWatchProblemOutOfRange =>
      'Latitude goes from -90 to 90, and longitude from -180 to 180.';

  @override
  String shipWatchAdviceMissingMinus(String lon) {
    return 'That is on the other side of the world. Did you mean $lon? A west longitude has a minus sign.';
  }

  @override
  String shipWatchAdviceMissingMinusLatitude(String lat) {
    return 'Did you mean $lat? A south latitude has a minus sign.';
  }

  @override
  String shipWatchAdviceSwapped(String point) {
    return 'Those look the wrong way round. Did you mean $point?';
  }

  @override
  String shipWatchAdviceOutside(String area) {
    return 'That place is outside the Channel Watch map ($area).';
  }

  @override
  String shipWatchUseSuggestion(String point) {
    return 'Use $point';
  }

  @override
  String get shipWatchShowOnMap => 'Show on the map';

  @override
  String get shipWatchPreviewFailed => 'The map could not be drawn just now.';

  @override
  String shipWatchPreviewLabel(String name) {
    return 'The Channel Watch map around $name';
  }

  @override
  String get shipWatchReachedHeader => 'Counts as reached within';

  @override
  String shipWatchMetersFeet(int meters, int feet) {
    return '$meters m (about $feet ft)';
  }

  @override
  String get shipWatchLatitude => 'Latitude';

  @override
  String get shipWatchLongitude => 'Longitude';

  @override
  String get shipWatchMinus => 'Minus';

  @override
  String get shipWatchDelete => 'Delete';

  @override
  String get shipWatchSave => 'Save';

  @override
  String get shipWatchSaved =>
      'Saved. Channel Watch shows it within a few seconds.';

  @override
  String get shipWatchRemove => 'Remove this point';

  @override
  String get shipWatchMoveUp => 'Move up';

  @override
  String get shipWatchMoveDown => 'Move down';

  @override
  String get shipWatchPutBack => 'Put back the original place';

  @override
  String get shipWatchNeedPlace => 'Enter where it is first.';

  @override
  String get shipWatchNeedFix => 'Fix the place first.';

  @override
  String get shipWatchCouldNotSave =>
      'Not saved: Channel Watch could not be reached. Try again in a moment.';

  @override
  String get shipWatchHelpTitle => 'How to find coordinates';

  @override
  String get shipWatchHelpAppleMaps =>
      'Apple Maps: touch and hold the spot to drop a pin, then swipe up on the pin\'s card. The coordinates are on it; touch them to copy.';

  @override
  String get shipWatchHelpGoogleMaps =>
      'Google Maps: touch and hold the spot to drop a pin. The coordinates show in the search box at the top; touch them to copy.';

  @override
  String get shipWatchHelpShare =>
      'Or share the place and copy the link: a link from Apple Maps or Google Maps works too. A short link (one that starts maps.app.goo.gl) has no coordinates in it.';

  @override
  String get shipWatchHelpPaste =>
      'Then paste here. Moon TV shows what it read, and the place on the map, before you save.';

  @override
  String get shipWatchHelpTv =>
      'On the Apple TV, type the two numbers with the number pad, or do it on your iPhone instead.';
}
