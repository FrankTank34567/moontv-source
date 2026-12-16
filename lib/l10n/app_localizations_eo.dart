// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Esperanto (`eo`).
class AppLocalizationsEo extends AppLocalizations {
  AppLocalizationsEo([String locale = 'eo']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'KONTAJ PREFEROJ';

  @override
  String get interfaceLanguage => 'Interfaca lingvo';

  @override
  String get systemLanguageDefault => 'Sistema defaŭlto';

  @override
  String get signIn => 'Ensalutu';

  @override
  String get empty => 'Malplena';

  @override
  String connectingToServer(String serverName) {
    return 'Konektante al $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Pasvorto';

  @override
  String get username => 'Uzantnomo';

  @override
  String get email => 'Retpoŝto';

  @override
  String get quickConnectInstruction =>
      'Enigu ĉi tiun kodon en la retpanelo de via servilo:';

  @override
  String get waitingForAuthorization => 'Atendante rajtigon...';

  @override
  String get back => 'Reen';

  @override
  String get serverUnavailable => 'Servilo estas nedisponebla';

  @override
  String get loginFailed => 'Ensaluto malsukcesis';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect nedisponebla: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect nedisponebla ($status): $detail';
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
  String get whosWatching => 'Kiu rigardas?';

  @override
  String get addUser => 'Aldoni Uzanton';

  @override
  String get selectServer => 'Elektu Servilon';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV versio $version';
  }

  @override
  String get savedServers => 'Savitaj Serviloj';

  @override
  String get discoveredServers => 'Malkovritaj Serviloj';

  @override
  String get noneFound => 'Neniu trovita';

  @override
  String get unableToConnectToServer => 'Ne eblas konektiĝi al servilo';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Aldonu Servilon';

  @override
  String get embyConnect => 'Emby Konekti';

  @override
  String get removeServer => 'Forigi Servilon';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Ĉu forigi \"$serverName\" de viaj serviloj?';
  }

  @override
  String get cancel => 'Nuligi';

  @override
  String get remove => 'Forigi';

  @override
  String get connectToServer => 'Konekti al Servilo';

  @override
  String get serverAddress => 'Servilo Adreso';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Konekti';

  @override
  String get secureStorageUnavailable => 'Sekura Stokado Ne Disponebla';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV ne povis aliri vian sisteman ŝlosilringon. Ensaluto povas daŭri, sed sekura ĵetono-stokado eble estos nedisponebla ĝis la ŝlosilringo estas malŝlosita.';

  @override
  String get ok => 'Bone';

  @override
  String get settingsAppearanceTheme => 'Aplika Temo';

  @override
  String get detailScreenStyle => 'Stilo de detala ekrano';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasika estas la origina centrigita aranĝo de Moon TV. Moderna estas respondema kinema aranĝo.';

  @override
  String get detailScreenStyleMoonfin => 'Klasika';

  @override
  String get detailScreenStyleModern => 'Moderna';

  @override
  String get expandedTabs => 'Etenditaj langetoj';

  @override
  String get expandedTabsSubtitle =>
      'Aŭtomate montri la enhavon de la langetoj dum vi trarigardas ilin. Malŝaltu por malfermi kaj fermi ĉiun langeton permane.';

  @override
  String get showTechnicalDetails => 'Ĉu montri teknikajn detalojn?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Montri informojn pri kodeko, distingivo kaj fluo en la resumo de la banero';

  @override
  String get recommendationSystem => 'Rekomenda sistemo';

  @override
  String get recommendationSystemSubtitle =>
      'Uzi la lok-bibliotekan algoritmon de Moon TV Recommends aŭ la retajn similecajn metrikojn de TMDb. Noto: retaj rekomendoj bezonas, ke Malkovru estu agordita.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV Recommends';

  @override
  String get recommendationSystemTmdb => 'TMDb-simileco';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Ĉu apliki limon de aĝoklasifiko?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Limigi la sugestojn de Moon TV Recommends laŭ la aĝoklasifiko de la celata aŭdvidaĵo';

  @override
  String get interfaceStyle => 'Interfaca stilo';

  @override
  String get interfaceStyleSubtitle =>
      'Aŭtomata adaptiĝas al via aparato. Elektu Apple aŭ Material por devigi aspekton.';

  @override
  String get interfaceStyleAutomatic => 'Aŭtomata';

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
  String get glassQuality => 'Kvalito de vitro';

  @override
  String get oledMode => 'OLED Mode';

  @override
  String get oledModeSubtitle =>
      'Deepen blacks and enrich artwork. Best on OLED displays.';

  @override
  String get oledModeSubtle => 'Subtle';

  @override
  String get oledModeVivid => 'Vivid';

  @override
  String get glassQualitySubtitle =>
      'Aŭtomata elektas la plej bonan vitran efekton por ĉi tiu aparato. Plena devigas veran malfokusigon; Reduktita uzas malpezan vitron, kiu ŝparas GPU-energion.';

  @override
  String get glassQualityAuto => 'Aŭtomata';

  @override
  String get glassQualityFull => 'Plena';

  @override
  String get glassQualityReduced => 'Reduktita';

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
      'Ŝanĝu inter Moonfin kaj Neon Pulse sen rekomenci la apon';

  @override
  String get customThemeTitle => 'Propra temo';

  @override
  String get customThemeSubtitle =>
      'Propraj temoj ŝanĝas vidajn elementojn tra Moon TV. Elektu unu el ĉi tiuj ebloj laŭ via stilo.';

  @override
  String get keyboardPreferSystemIme => 'Preferas sisteman klavaron';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Uzu vian aparatan enigmetodon defaŭlte por tekstoenigo';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Klasika';

  @override
  String get themeMoonfinSubtitle => 'La originala pura defaŭlto.';

  @override
  String get themeNeonPulse => 'Neona Pulso';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave-stilado kun magenta brilo, cejana teksto kaj pli forta kroma kontrasto';

  @override
  String get themeGlass => 'Vitro';

  @override
  String get themeGlassSubtitle =>
      'Likva-vitra stilo kun drivanta gradienta fono, prujnaj surfacoj kaj Apple-blua akcento';

  @override
  String get theme8BitHero => '8-bita Heroo';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro piksel-arta stilo kun dika paletro, blokecaj borderoj, akraj falombroj kaj piksela tiparo';

  @override
  String get embyConnectSignInSubtitle => 'Ensalutu per via Emby Connect-konto';

  @override
  String get emailOrUsername => 'Retpoŝto aŭ Uzantnomo';

  @override
  String get selectAServer => 'Elektu Servilon';

  @override
  String get tryAgain => 'Provu Denove';

  @override
  String get noLinkedServers =>
      'Neniuj serviloj ligitaj al ĉi tiu Emby Connect-konto';

  @override
  String get invalidEmbyConnectCredentials =>
      'Nevalidaj akreditaĵoj de Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Nevalida uzantnomo aŭ pasvorto de Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Servilo ne subtenas Emby Connect-interŝanĝon';

  @override
  String get embyConnectNetworkError =>
      'Reta eraro dum kontakto kun Emby Connect aŭ la elektita servilo';

  @override
  String get loadingLinkedServers => 'Ŝargante ligitajn servilojn...';

  @override
  String get connectingToServerEllipsis => 'Konektante al servilo...';

  @override
  String get noReachableAddress => 'Neniu atingebla adreso provizita';

  @override
  String get invalidServerExchangeResponse =>
      'Nevalida respondo de servila interŝanĝo finpunkto';

  @override
  String unableToConnectTo(String target) {
    return 'Ne eblas konekti al $target';
  }

  @override
  String get exitApp => 'Eliri Moon TV?';

  @override
  String get exitAppConfirmation => 'Ĉu vi certas, ke vi volas eliri?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Eliro';

  @override
  String get gameMenu => 'Menuo';

  @override
  String get gamePaused => 'Paŭzita';

  @override
  String get gameSaveState => 'Konservi staton';

  @override
  String get games => 'Ludoj';

  @override
  String get gameLoadState => 'Ŝargi staton';

  @override
  String get gameFastForward => 'Rapide antaŭen';

  @override
  String get gameEmulatorSettings => 'Agordoj de emulilo';

  @override
  String get gameNoCoreOptions =>
      'Ĉi tiu kerno havas neniujn agordeblajn opciojn.';

  @override
  String get gameHoldToOpenMenu => 'Tenu por malfermi la menuon';

  @override
  String get gamePlaybackUnsupported =>
      'Ludado ankoraŭ ne estas subtenata sur ĉi tiu aparato.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Neniuj hejmaj vicoj povus esti ŝarĝitaj';

  @override
  String get noHomeRowsHint =>
      'Provu refreŝigi aŭ redukti aktivajn hejmajn sekciojn.';

  @override
  String get retryHomeRows => 'Reprovi Hejmajn Vicojn';

  @override
  String get guide => 'Gvidilo';

  @override
  String get recordings => 'Registraĵoj';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Horaro';

  @override
  String get noItemsFound => 'Neniuj eroj trovitaj';

  @override
  String get home => 'Hejmo';

  @override
  String get browseAll => 'Foliumi Ĉiujn';

  @override
  String get genres => 'Ĝenroj';

  @override
  String get collectionPlaceholder => 'Kolektaĵoj aperos ĉi tie';

  @override
  String get browseByLetter => 'Foliumi per Litero';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Alfabeta foliumado aperos ĉi tie';

  @override
  String get suggestions => 'Sugestoj';

  @override
  String get suggestionsPlaceholder => 'Proponitaj eroj aperos ĉi tie';

  @override
  String get failedToLoadLibraries => 'Malsukcesis ŝargi bibliotekojn';

  @override
  String get noLibrariesFound => 'Neniuj bibliotekoj trovitaj';

  @override
  String get library => 'Biblioteko';

  @override
  String get displaySettings => 'Montraj Agordoj';

  @override
  String get allGenres => 'Ĉiuj Ĝenroj';

  @override
  String get noGenresFound => 'Neniuj ĝenroj trovitaj';

  @override
  String failedToLoadFolderError(String error) {
    return 'Malsukcesis ŝargi dosierujon: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Ĉi tiu dosierujo estas malplena';

  @override
  String itemCountLabel(int count) {
    return '$count eroj';
  }

  @override
  String get failedToLoadFavorites => 'Malsukcesis ŝargi favoratojn';

  @override
  String get retry => 'Reprovi';

  @override
  String get noFavoritesYet => 'Ankoraŭ neniuj ŝatatoj';

  @override
  String get favorites => 'Plej ŝatataj';

  @override
  String totalCountItems(int count) {
    return '$count Eroj';
  }

  @override
  String get continuing => 'Daŭrigante';

  @override
  String get ended => 'Finiĝis';

  @override
  String get sortAndFilter => 'Ordigi & Filtrilo';

  @override
  String get sortBy => 'Ordigi Laŭ';

  @override
  String get display => 'Montru';

  @override
  String get small => 'Malgranda';

  @override
  String get medium => 'Meza';

  @override
  String get large => 'Granda';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Ĝenroj';
  }

  @override
  String get views => 'Vidoj';

  @override
  String get albums => 'Albumoj';

  @override
  String get albumArtists => 'Albumaj Artistoj';

  @override
  String get artists => 'Artistoj';

  @override
  String get bookmarks => 'Legosignoj';

  @override
  String get noSavedBookmarks =>
      'Ankoraŭ neniuj konservitaj legosignoj por ĉi tiu titolo.';

  @override
  String get openBook => 'Malferma Libro';

  @override
  String get chapter => 'Ĉapitro';

  @override
  String get page => 'Paĝo';

  @override
  String get bookmark => 'Legomarko';

  @override
  String get justNow => 'Ĝuste nun';

  @override
  String minutesAgo(int count) {
    return 'antaŭ ${count}m';
  }

  @override
  String hoursAgo(int count) {
    return 'antaŭ ${count}h';
  }

  @override
  String daysAgo(int count) {
    return '${count}d antaŭ';
  }

  @override
  String get discoverySubjects => 'Malkovraj Temoj';

  @override
  String get pickDiscoverySubjects =>
      'Elektu kiajn temajn fontojn montri en Discover.';

  @override
  String get apply => 'Apliki';

  @override
  String get openLink => 'Malfermu Ligon';

  @override
  String get scanWithYourPhone => 'Skanu per via telefono';

  @override
  String get audiobookGenres => 'Aŭdlibroj Ĝenroj';

  @override
  String get pickAudiobookGenres =>
      'Elektu kiajn ĝenrojn montri en Aŭdlibro Discover.';

  @override
  String get discoverAudiobooks => 'Malkovru Aŭdlibrojn';

  @override
  String get librivoxDescription => 'Popularaj publikaj titoloj de LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count titoloj';
  }

  @override
  String get scrollLeft => 'Rulumu maldekstren';

  @override
  String get scrollRight => 'Rulumu dekstren';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Ne eblis ŝargi ĉi tiun ĝenron nun.';

  @override
  String get continueReading => 'Daŭre Legado';

  @override
  String get savedHighlights => 'Konservitaj Kulminaĵoj';

  @override
  String get continueListening => 'Daŭre Aŭskulti';

  @override
  String get listen => 'Aŭskultu';

  @override
  String get resume => 'Daŭrigi';

  @override
  String get failedToLoadLibrary => 'Malsukcesis ŝargi bibliotekon';

  @override
  String get popularNow => 'Populara Nun';

  @override
  String get savedForLater => 'Konservite por Poste';

  @override
  String get topListens => 'Supraj Aŭskultoj';

  @override
  String get unreadDiscoveries => 'Nelegitaj Malkovroj';

  @override
  String get pickUpAgain => 'Elektu Denove';

  @override
  String get bookHighlightsDescription =>
      'Viaj libroj kun elstaraj, plej ŝatataj aŭ legado-progreso.';

  @override
  String get handPickedFromLibrary => 'Manele elektitaj el via biblioteko.';

  @override
  String get handPickedFromListeningQueue =>
      'Manele elektitaj el via aŭskulta vico.';

  @override
  String get booksWithHighlights =>
      'Libroj kun kulminaĵoj, ŝatatoj aŭ legado-progreso.';

  @override
  String get jumpBackNarration => 'Resaltu en rakonton sen ĉasi vian lokon.';

  @override
  String get unreadBooksReady =>
      'Nelegitaj libroj pretaj por la sekva trankvila horo.';

  @override
  String get quickAccessFavorites =>
      'Rapida aliro al la libroj, al kiuj vi daŭre revenas.';

  @override
  String get searchAudiobooks => 'Serĉu aŭdlibrojn';

  @override
  String get searchYourLibrary => 'Serĉu vian bibliotekon';

  @override
  String get pickUpStory => 'Reprenu la rakonton kie vi ĉesis';

  @override
  String get savedPlacesChapters =>
      'Viaj konservitaj lokoj kaj nefinitaj ĉapitroj';

  @override
  String authorsCount(int count) {
    return '$count aŭtoroj';
  }

  @override
  String genresCount(int count) {
    return '$count ĝenroj';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% kompletigita';
  }

  @override
  String get readyWhenYouAre => 'Preta kiam vi estos';

  @override
  String get details => 'Detaloj';

  @override
  String get listeningRoom => 'Aŭskultejo';

  @override
  String get bookmarksAndProgress => 'Legosignoj & Progreso';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count titoloj aranĝitaj por legi unue foliumi.';
  }

  @override
  String get titles => 'Titoloj';

  @override
  String get allTitles => 'Ĉiuj Titoloj';

  @override
  String get authors => 'Aŭtoroj';

  @override
  String get browseByAuthor => 'Foliumi Laŭ Aŭtoro';

  @override
  String get browseByGenre => 'Foliumi Laŭ Ĝenro';

  @override
  String get discover => 'Malkovru';

  @override
  String get trendingTitlesOpenLibrary =>
      'Tendencaj titoloj laŭ temo de Open Library.';

  @override
  String get noBookmarkedItems => 'Ankoraŭ neniuj legosignitaj eroj';

  @override
  String get nothingMatchesSection =>
      'Nenio ankoraŭ kongruas kun ĉi tiu sekcio. Provu alian langeton aŭ revenu post kiam la biblioteksinkroniĝo finiĝos.';

  @override
  String noLabelFound(String label) {
    return 'Neniu $label trovita';
  }

  @override
  String get folder => 'Dosierujo';

  @override
  String get filters => 'Filtriloj';

  @override
  String get readingStatus => 'Statuso de Legado';

  @override
  String get playedStatus => 'Ludita Statuso';

  @override
  String get readStatus => 'Legu';

  @override
  String get watched => 'Spektitaj';

  @override
  String get unwatched => 'Nespektitaj';

  @override
  String get seriesStatus => 'Serio Statuso';

  @override
  String get allLibraries => 'Ĉiuj Bibliotekoj';

  @override
  String get books => 'Libroj';

  @override
  String get latestBooks => 'Plej novaj libroj';

  @override
  String get latestAudiobooks => 'Plej novaj aŭdlibroj';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libroj',
      one: '1 libro',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Libro';

  @override
  String get bookFormatAudiobook => 'Aŭdlibro';

  @override
  String bookPercentRead(int percent) {
    return '$percent% legita';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time restas';
  }

  @override
  String get bookHeroRead => 'Legi';

  @override
  String get bookHeroListen => 'Aŭskulti';

  @override
  String get author => 'Aŭtoro';

  @override
  String get unknownAuthor => 'Nekonata Aŭtoro';

  @override
  String get uncategorized => 'Nekategoriita';

  @override
  String get overview => 'Superrigardo';

  @override
  String get noLibrivoxDescription =>
      'Ankoraŭ neniu priskribo disponigita de LibriVox por ĉi tiu titolo.';

  @override
  String get readers => 'Legantoj';

  @override
  String get openLinks => 'Malfermu Ligilojn';

  @override
  String get librivoxPage => 'LibriVox Paĝo';

  @override
  String get internetArchive => 'Interreta Arkivo';

  @override
  String get rssFeed => 'RSS Fluo';

  @override
  String get downloadZip => 'Elŝutu Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count sekcioj';
  }

  @override
  String get noOpenLibraryOverview =>
      'Ankoraŭ neniu superrigardo havebla de Open Library por ĉi tiu titolo.';

  @override
  String get subjects => 'Temoj';

  @override
  String get all => 'Ĉiuj';

  @override
  String booksCount(int count) {
    return '$count libroj';
  }

  @override
  String get couldNotLoadSubject => 'Ne eblis ŝargi ĉi tiun temon nun.';

  @override
  String get audiobookDetails => 'Detaloj de Aŭdlibro';

  @override
  String authorsCountTitle(int count) {
    return '$count Aŭtoroj';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aŭdlibroj',
      one: '1 aŭdlibro',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Trako Listo';

  @override
  String get itemListPlaceholder => 'Listo de eroj aperos ĉi tie';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Forigi';

  @override
  String get save => 'Konservi';

  @override
  String get moreLikeThis => 'Pli Kiel Ĉi tio';

  @override
  String get castAndCrew => 'Rolantaro & Skipo';

  @override
  String get collection => 'Kolekto';

  @override
  String get episodes => 'Epizodoj';

  @override
  String get seasons => 'Sezonoj';

  @override
  String get chapters => 'Ĉapitroj';

  @override
  String get features => 'Karakterizaĵoj';

  @override
  String get movies => 'Filmoj';

  @override
  String get musicVideos => 'Muzikaj Videoj';

  @override
  String get series => 'Serioj';

  @override
  String get other => 'Aliaj';

  @override
  String get discography => 'Diskografio';

  @override
  String get similarArtists => 'Similaj Artistoj';

  @override
  String get tableOfContents => 'Enhavo';

  @override
  String get tracklist => 'Traklisto';

  @override
  String discNumber(int number) {
    return 'Disko $number';
  }

  @override
  String get biography => 'Biografio';

  @override
  String get authorDetails => 'Detaloj de Aŭtoro';

  @override
  String get noOverviewAvailable =>
      'Ankoraŭ neniu superrigardo disponebla por ĉi tiu titolo.';

  @override
  String get noBiographyAvailable =>
      'Neniu biografio disponebla por ĉi tiu aŭtoro.';

  @override
  String get noBooksFound => 'Neniuj libroj trovitaj por ĉi tiu aŭtoro.';

  @override
  String get unableToLoadAuthorDetails =>
      'Ne eblas ŝargi detalojn pri aŭtoro nun.';

  @override
  String firstPublished(int year) {
    return 'Unue eldonita $year';
  }

  @override
  String published(int year) {
    return 'Publikigite $year';
  }

  @override
  String get publicationDateUnknown => 'Dato de publikigo nekonata';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sezonoj',
      one: '1 Sezono',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Finiĝas ĉe $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Eroj';

  @override
  String get extras => 'Ekstraĵoj';

  @override
  String get behindTheScenes => 'Malantaŭ la scenejo';

  @override
  String get deletedScenes => 'Forigitaj scenoj';

  @override
  String get featurettes => 'Dokumentetoj';

  @override
  String get interviews => 'Intervjuoj';

  @override
  String get scenes => 'Scenoj';

  @override
  String get shorts => 'Mallongaj filmoj';

  @override
  String timeRemaining(String time) {
    return '$time restas';
  }

  @override
  String endsIn(String time) {
    return 'Finiĝas post $time';
  }

  @override
  String get view => 'Vido';

  @override
  String get resumeReading => 'Rekomencu Legado';

  @override
  String get read => 'Legu';

  @override
  String resumeFrom(String position) {
    return 'Rekomencu de $position';
  }

  @override
  String get startOver => 'Rekomencu';

  @override
  String get restart => 'Rekomencu';

  @override
  String get readOffline => 'Legu Senrete';

  @override
  String get playOffline => 'Ludu eksterrete';

  @override
  String get audio => 'Aŭdio';

  @override
  String get subtitles => 'Subtekstoj';

  @override
  String get version => 'Versio';

  @override
  String get cast => 'Elsendi';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Antaŭfilmo';

  @override
  String get finished => 'Finita';

  @override
  String get unread => 'Nelegita';

  @override
  String get favorited => 'Favoritita';

  @override
  String get favorite => 'Plej ŝatata';

  @override
  String get playlist => 'Ludlisto';

  @override
  String get downloaded => 'Elŝutite';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Elŝutu Ĉion';

  @override
  String get download => 'Elŝutu';

  @override
  String get deleteDownloaded => 'Forigi Elŝutitan';

  @override
  String get goToSeries => 'Iru al Serio';

  @override
  String get editMetadata => 'Redaktu metadatumojn';

  @override
  String get less => 'Malpli';

  @override
  String get more => 'Pli';

  @override
  String get deleteItem => 'Forigi Eron';

  @override
  String get deletePlaylist => 'Forigi Ludliston';

  @override
  String get deletePlaylistMessage =>
      'Ĉu forigi ĉi tiun ludliston de la servilo?';

  @override
  String get deleteItemMessage => 'Ĉu forigi ĉi tiun eron de la servilo?';

  @override
  String get failedToDeletePlaylist => 'Malsukcesis forigi ludliston';

  @override
  String get failedToDeleteItem => 'Malsukcesis forigi eron';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Alinomi Ludliston';

  @override
  String get playlistName => 'Nomo de ludlisto';

  @override
  String get deleteDownloadedAlbum => 'Forigi Elŝutitan Albumon';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Ĉu forigi elŝutitajn spurojn por \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Elŝutitaj trakoj forigitaj';

  @override
  String get downloadedTracksDeleteFailed =>
      'Kelkaj elŝutitaj trakoj ne povis esti forigitaj';

  @override
  String get noTracksLoaded => 'Neniuj trakoj ŝarĝitaj';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Ne $itemLabel ŝarĝita';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Elŝutante $title ($count erojn)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Ĉu vi certas, ke vi volas forigi \"$name\" de la servilo? Ĉi tiu ago ne povas esti malfarita.';
  }

  @override
  String get itemDeleted => 'Ero forigita';

  @override
  String get noPlayableTrailerFound => 'Neniu ludebla antaŭfilmo trovita.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Nesubtenata libroformato: .$extension';
  }

  @override
  String get audioTrack => 'Sontrako';

  @override
  String get subtitleTrack => 'Subtitola Trako';

  @override
  String get none => 'Neniu';

  @override
  String get downloadSubtitlesLabel => 'Elŝutu subtekstojn...';

  @override
  String get searchOpenSubtitlesPlugin => 'Serĉu per la OpenSubtitles kromaĵo';

  @override
  String get downloadSubtitles => 'Elŝutu Subtekstojn';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid =>
      'La elektita subteksto estas malvalida.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Subtitolo elŝutita kaj elektita: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Subtitolo elŝutita. Povas preni momenton por aperi dum Jellyfin refreŝigas la objekton.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Neniuj foraj subtekstoj trovitaj por $language.';
  }

  @override
  String get selectVersion => 'Elektu Version';

  @override
  String versionNumber(int number) {
    return 'Versio $number';
  }

  @override
  String get downloadAllQuality => 'Elŝutu Ĉion - Kvalito';

  @override
  String get downloadQuality => 'Elŝutu Kvaliton';

  @override
  String get originalFileNoReencoding => 'Originala dosiero, sen rekodigo';

  @override
  String get originalFilesNoReencoding => 'Originalaj dosieroj, sen rekodigo';

  @override
  String get noEpisodesLoaded => 'Neniuj epizodoj ŝarĝitaj';

  @override
  String downloadingItem(String name, String quality) {
    return 'Elŝutante $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Forigu elŝutitajn dosierojn';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Ĉu forigi lokajn dosierojn por $typeLabel?\n\nĈi tio liberigos stokan spacon. Vi povas re-elŝuti poste.';
  }

  @override
  String get downloadedFilesDeleted => 'Elŝutitaj dosieroj forigitaj';

  @override
  String get failedToDeleteFiles => 'Malsukcesis forigi dosierojn';

  @override
  String get deleteFiles => 'Forigi dosierojn';

  @override
  String get director => 'DIRECTORO';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'REĜISOROJ';

  @override
  String get writer => 'VERKISTO';

  @override
  String get writers => 'SCENARISTOJ';

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count pli';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Epizodoj';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Epizodo $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Ĉapitro $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trakoj',
      one: '1 trako',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ĉapitroj',
      one: '1 ĉapitro',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Naskita $date';
  }

  @override
  String died(String date) {
    return 'Mortis $date';
  }

  @override
  String age(int age) {
    return 'Aĝo $age';
  }

  @override
  String get showLess => 'Montru Malpli';

  @override
  String get readMore => 'Legu Pli';

  @override
  String get shuffle => 'Miksi';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Miksi la tutan muzikon';

  @override
  String get carSignInPrompt => 'Ensalutu al Moon TV per via telefono';

  @override
  String get carServerUnreachable => 'Ne eblas atingi vian servilon';

  @override
  String downloadsCount(int count) {
    return '$count elŝutas';
  }

  @override
  String get perfectMatch => 'Perfekta matĉo';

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
    return '$count kanaloj';
  }

  @override
  String get mono => 'Monofonia';

  @override
  String get stereo => 'Stereofonia';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Fora subtitolo $action postulas la Jellyfin subtitolan permeson por ĉi tiu uzanto.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return '\"$action\" por subtitoloj malsukcesis: ĉi tiu titolo ne troviĝis.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Fora subtitolo $action malsukcesis: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return '\"$action\" por subtitoloj ne funkciis nun. Reprovu post momento.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Malsukcesis $action foraj subtekstoj.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'ĉiuj elŝutitaj epizodoj por \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'ĉiuj elŝutitaj epizodoj en ĉi tiu sezono';

  @override
  String get stillWatching => 'Ankoraŭ Rigardas?';

  @override
  String get unableToLoadTrailerStream => 'Ne eblas ŝargi antaŭfilman fluon.';

  @override
  String get trailerTimedOut => 'Antaŭfilmo elĉerpita dum ŝarĝo.';

  @override
  String get playbackFailedForTrailer =>
      'Reproduktado malsukcesis por ĉi tiu antaŭfilmo.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Casting estas neatingebla dum eksterreta reproduktado.';

  @override
  String castActionFailed(String label, String error) {
    return '$label ago malsukcesis: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Malsukcesis agordi la volumon: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Kontroloj';
  }

  @override
  String get deviceVolume => 'Aparato Volumo';

  @override
  String get unavailable => 'Nedisponebla';

  @override
  String get syncPosition => 'Sinkronigi Pozicion';

  @override
  String stopCast(String label) {
    return 'Ĉesu $label';
  }

  @override
  String get queueIsEmpty => 'Vico estas malplena';

  @override
  String trackNumber(int number) {
    return 'Spuri $number';
  }

  @override
  String get remotePlayback => 'Fora Reproduktado';

  @override
  String get castingToGoogleCast => 'Elsendo al Google Cast';

  @override
  String get castingViaAirPlay => 'Casting per AirPlay';

  @override
  String get castingViaDlna => 'Elĵeto per DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekundoj';
  }

  @override
  String get longPressToUnlock => 'Longe premu por malŝlosi';

  @override
  String get off => 'Malŝaltita';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Aŭtomate';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'Anstataŭigita bitrapido';

  @override
  String get audioDelay => 'Audio Prokrasto';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Subtitolo Prokrasto';

  @override
  String get reset => 'Restarigi';

  @override
  String get playbackInformation => 'Informoj pri Ludado';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Reproduktado';

  @override
  String get playMethod => 'Ludu Metodon';

  @override
  String get directPlay => 'Rekta Ludado';

  @override
  String get transcoding => 'Transkodigo';

  @override
  String get transcodeReasons => 'Transkodi Kialoj';

  @override
  String get player => 'Medialudilo';

  @override
  String get container => 'Ujo';

  @override
  String get bitrate => 'Bitrapido';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Rezolucio';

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
  String get codec => 'Kodeko';

  @override
  String get videoBitrate => 'Videa bitrapido';

  @override
  String get track => 'Trako';

  @override
  String get channels => 'Kanaloj';

  @override
  String get audioBitrate => 'Aŭdia bitrapido';

  @override
  String get sampleRate => 'Ekzempla indico';

  @override
  String get format => 'Formato';

  @override
  String get type => 'Tajpu';

  @override
  String get external => 'Ekstera';

  @override
  String get embedded => 'Enigita';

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
    return '$protocol seanca eraro';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Malsukcesis ŝargi librodetalojn: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB-bildado en-apo ankoraŭ ne haveblas sur ĉi tiu platformo.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Ĉi tiu formato (.$extension) ankoraŭ ne povas esti prezentita en la aplikaĵo.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Enigita dokumentoprezento ne haveblas sur ĉi tiu platformo.';

  @override
  String get couldNotOpenExternalViewer =>
      'Ne eblis malfermi eksteran rigardilon.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Malsukcesis malfermi en-apan legilon: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Legomarko jam konservita ĉe $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Legomarko aldonita: $label';
  }

  @override
  String get noBookmarksYet =>
      'Ankoraŭ neniuj legosignoj.\nFrapu la legosignikon dum legado por konservi vian pozicion.';

  @override
  String get noTableOfContentsAvailable => 'Neniu enhavtabelo havebla';

  @override
  String pageLabel(int number) {
    return 'Paĝo $number';
  }

  @override
  String get position => 'Pozicio';

  @override
  String get bookReader => 'Libroleganto';

  @override
  String formatExtension(String extension) {
    return 'Formato: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% legis';
  }

  @override
  String get updating => 'Ĝisdatigante...';

  @override
  String get markUnread => 'Marki Nelegita';

  @override
  String get markAsRead => 'Marku kiel Legita';

  @override
  String get reloadReader => 'Reŝargi Leganton';

  @override
  String get noPagesFound => 'Neniuj paĝoj trovitaj.';

  @override
  String get failedToDecodePageImage => 'Malsukcesis malkodi paĝan bildon.';

  @override
  String resetZoom(String zoom) {
    return 'Restarigi Zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'Ununura Paĝo';

  @override
  String get twoPageSpread => 'Du-Paĝa Disvastigo';

  @override
  String get addBookmark => 'Aldonu legosignon';

  @override
  String get bookmarksEllipsis => 'Legosignoj...';

  @override
  String get markedAsRead => 'Markite kiel legita';

  @override
  String get markedAsUnread => 'Markite kiel nelegita';

  @override
  String failedToUpdateReadState(String error) {
    return 'Malsukcesis ĝisdatigi legan staton: $error';
  }

  @override
  String get themeSystem => 'Temo: Sistemo';

  @override
  String get themeLight => 'Temo: Lumo';

  @override
  String get themeDark => 'Temo: Mallumo';

  @override
  String get themeSepia => 'Temo: Sepio';

  @override
  String get invertColorsFixedLayout => 'Inversigi Kolorojn (fiksita aranĝo)';

  @override
  String get invertColorsPdf => 'Inversu Kolorojn (PDF)';

  @override
  String get preparingInAppReader => 'Preparante en-apan legilon...';

  @override
  String get pdfDataNotAvailable => 'PDF-datumoj ne haveblaj.';

  @override
  String get readerFallbackModeActive => 'Aktiva reĝimo de falo de leganto';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Ĉi tiu platformo ne povas gastigi la enigitan dokumentmotoron por $extension dosieroj.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Uzu Reload Reader post ŝanĝado al subtenata platforma celo (Android, iOS, macOS).';

  @override
  String get openExternally => 'Malfermu Ekstere';

  @override
  String get noEpubChaptersFound => 'Neniuj EPUB-ĉapitroj trovitaj.';

  @override
  String get readerNotReady => 'Leganto ne preta.';

  @override
  String get seriesRecordings => 'Serioregistradoj';

  @override
  String get now => 'Nun';

  @override
  String get sports => 'Sportoj';

  @override
  String get news => 'Novaĵoj';

  @override
  String get kids => 'Infanoj';

  @override
  String get premiere => 'Premiero';

  @override
  String get guideTimeline => 'Gvida Kronologio';

  @override
  String failedToLoadGuide(String error) {
    return 'Malsukcesis ŝargi gvidilon: $error';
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
  String get noChannelsFound => 'Neniuj kanaloj trovitaj';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'VIVU';

  @override
  String guideNextProgram(String time, String title) {
    return 'Sekva: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '${minutes}min restas';
  }

  @override
  String guideHoursLeft(int hours) {
    return '${hours}h restas';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '${hours}h ${minutes}min restas';
  }

  @override
  String get movie => 'Filmo';

  @override
  String get removedFromFavoriteChannels => 'Forigita de plej ŝatataj kanaloj';

  @override
  String get addedToFavoriteChannels => 'Aldonita al plej ŝatataj kanaloj';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Malsukcesis ĝisdatigi preferatan kanalon';

  @override
  String get unfavoriteChannel => 'Malfavorata Kanalo';

  @override
  String get favoriteChannel => 'Ŝatata Kanalo';

  @override
  String get record => 'Registri';

  @override
  String get cancelRecordingAction => 'Nuligi Registradon';

  @override
  String get programSetToRecord => 'Programo agordita por registri';

  @override
  String get recordingCancelled => 'Registrado nuligita';

  @override
  String get unableToCreateRecording => 'Ne eblas krei registradon';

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
  String get watch => 'Spekti';

  @override
  String get close => 'Fermi';

  @override
  String failedToPlayChannel(String name) {
    return 'Malsukcesis ludi $name';
  }

  @override
  String get failedToLoadRecordings => 'Malsukcesis ŝargi registradojn';

  @override
  String get scheduledInNext24Hours => 'Planita en Venontaj 24 Horoj';

  @override
  String get recentRecordings => 'Lastatempaj Registradoj';

  @override
  String get tvSeries => 'Televidserio';

  @override
  String get failedToLoadSchedule => 'Malsukcesis ŝargi horaron';

  @override
  String get noScheduledRecordings => 'Neniuj planitaj registradoj';

  @override
  String get cancelRecording => 'Ĉu nuligi registradon?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Ĉu nuligi planitan registradon de \"$name\"?';
  }

  @override
  String get no => 'Ne';

  @override
  String get yesCancel => 'Jes, Nuligi';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Malsukcesis nuligi registradon';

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
      'Malsukcesis ŝargi serioregistraĵojn';

  @override
  String get noSeriesRecordings => 'Neniuj serioregistraĵoj';

  @override
  String get cancelSeriesRecording => 'Nuligi Serioregistradon';

  @override
  String get cancelSeriesRecordingQuestion => 'Ĉu nuligi serioregistradon?';

  @override
  String stopRecordingName(String name) {
    return 'Ĉu ĉesi registri \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Malsukcesis nuligi serioregistradon';

  @override
  String get searchThisLibrary => 'Serĉu ĉi tiun bibliotekon...';

  @override
  String get searchEllipsis => 'Serĉu...';

  @override
  String noResultsForQuery(String query) {
    return 'Neniuj rezultoj por \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Serĉo malsukcesis: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Konto-Tipo de Malkovru';

  @override
  String get jellyfinAccount => 'Servila konto';

  @override
  String get localAccount => 'Loka';

  @override
  String get savedMedia => 'Savita Amaskomunikilaro';

  @override
  String get tvShows => 'Televidprogramoj';

  @override
  String get music => 'Muziko';

  @override
  String get musicAlbums => 'Muzikaj Albumoj';

  @override
  String get noMediaInFilter => 'Neniu amaskomunikilaro en ĉi tiu filtrilo';

  @override
  String get noDownloadedMediaYet => 'Ankoraŭ neniu elŝutita amaskomunikilaro';

  @override
  String get browseLibrary => 'Foliumi Bibliotekon';

  @override
  String get deleteDownload => 'Forigi Elŝuton';

  @override
  String removeItemAndFiles(String name) {
    return 'Ĉu forigi \"$name\" kaj ĝiajn dosierojn?';
  }

  @override
  String tracksCount(int count) {
    return '$count spuroj';
  }

  @override
  String get album => 'Albumo';

  @override
  String get playAlbum => 'Ludu Albumon';

  @override
  String failedToLoadAlbum(String error) {
    return 'Malsukcesis ŝargi albumon: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Neniuj elŝutitaj trakoj trovitaj por $name.';
  }

  @override
  String get season => 'Sezono';

  @override
  String get errorLoadingEpisodes => 'Eraro dum ŝarĝo de epizodoj';

  @override
  String get noDownloadedEpisodes => 'Neniuj elŝutitaj epizodoj';

  @override
  String get deleteEpisode => 'Forigi Epizodon';

  @override
  String removeName(String name) {
    return 'Ĉu forigi \"$name\"?';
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
    return 'Epizodo $number';
  }

  @override
  String get seriesNotFound => 'Serio ne trovita';

  @override
  String get errorLoadingSeries => 'Eraro dum ŝarĝo de serio';

  @override
  String get downloadedEpisodes => 'Elŝutitaj Epizodoj';

  @override
  String seasonNumber(int number) {
    return 'Sezono $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Specialaĵoj';

  @override
  String get deleteSeason => 'Forigi Sezonon';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Ĉu forigi ĉiujn elŝutitajn epizodojn en $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizodoj',
      one: '1 epizodo',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Stokado-Administrado';

  @override
  String get storageBreakdown => 'Stokado Panas';

  @override
  String get downloadedItems => 'Elŝutitaj Eroj';

  @override
  String get deleteAllDownloads => 'Forigi Ĉiuj Elŝutoj';

  @override
  String get deleteAllDownloadsWarning =>
      'Ĉi tio forigos ĉiujn elŝutitajn amaskomunikilajn dosierojn kaj ne povas esti malfarita.';

  @override
  String get deleteAll => 'Forigi Ĉion';

  @override
  String get deleteSelected => 'Forigi Elektitajn';

  @override
  String deleteSelectedCount(int count) {
    return 'Ĉu forigi $count elŝutitajn erojn?';
  }

  @override
  String get musicAndAudiobooks => 'Muziko kaj Aŭdlibroj';

  @override
  String get images => 'Bildoj';

  @override
  String get database => 'Datumbazo';

  @override
  String ofStorageLimit(String limit) {
    return 'de $limit limo';
  }

  @override
  String get settings => 'Agordoj';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Aŭtentikigo';

  @override
  String get autoLoginServerManagement =>
      'Aŭtomata ensaluto, servila administrado';

  @override
  String get pinCode => 'PIN Kodo';

  @override
  String get setUpPinCodeProtection => 'Agordu PIN-kodan protekton';

  @override
  String get parentalControls => 'Gepatraj Kontroloj';

  @override
  String get contentRatingRestrictions => 'Limigoj pri enhavo-taksado';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, rezolucio, konduto';

  @override
  String get languageSizeAppearance => 'Lingvo, grandeco, aspekto';

  @override
  String get qualityStorage => 'Kvalito, stokado';

  @override
  String get serverSyncAndPluginStatus => 'Servilo-sinkronigo kaj kromprogramo';

  @override
  String get mediaRequestIntegration => 'Amaskomunikilaro petas integriĝon';

  @override
  String get switchServer => 'Ŝanĝi Servilon';

  @override
  String get signOut => 'Elsaluti';

  @override
  String get versionLicenses => 'Versio, permesiloj';

  @override
  String get account => 'Konto';

  @override
  String get signInAndSecurity => 'Ensalutu kaj sekureco';

  @override
  String get administration => 'Administrado';

  @override
  String get serverSettingsUsersLibraries =>
      'Servilaj agordoj, uzantoj, bibliotekoj';

  @override
  String get customization => 'Personigo';

  @override
  String get themeAndLayout => 'Temo kaj aranĝo';

  @override
  String get videoAndSubtitles => 'Video kaj subtekstoj';

  @override
  String get integrations => 'Integriĝoj';

  @override
  String get pluginAndRequests => 'Kromaĵo kaj petoj';

  @override
  String get customizeAccountPlaybackInterface =>
      'Agordu konton, reproduktadon kaj interfacan konduton';

  @override
  String optionsCount(int count) {
    return '$count opcioj';
  }

  @override
  String get themeAndAppearance => 'Temo & Apero';

  @override
  String get focusBorderColor => 'Fokuso Bordo Koloro';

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
  String get watchedIndicators => 'Rigardis Indikilojn';

  @override
  String get always => 'Ĉiam';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Kaŝi Nerigardita';

  @override
  String get episodesOnly => 'Nur Epizodoj';

  @override
  String get never => 'Neniam';

  @override
  String get focusExpansionAnimation => 'Fokusa Vastiga Animacio';

  @override
  String get desktopUiScale => 'Labortabla UI-Skalo';

  @override
  String get scaleFocusedCards =>
      'Skalu fokusitajn aŭ ŝvebitajn kartojn kaj kahelojn';

  @override
  String get backgroundBackdrops => 'Fonaj Fonoj';

  @override
  String get showBackdropImages => 'Montru fonbildojn malantaŭ enhavo';

  @override
  String get seriesThumbnails => 'Seriobildetoj';

  @override
  String get seriesThumbnailsDescription =>
      'Nur epizodoj: uzu serio-artaĵojn, kiuj kongruas kun ĉiu vica bildspeco';

  @override
  String get homeRowInfoOverlay => 'Hejma Vico Info Overlay';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Montru titolon kaj metadatumojn dum foliumado de hejmaj vicoj';

  @override
  String get clockDisplay => 'Horloĝo Display';

  @override
  String get inMenus => 'En Menuoj';

  @override
  String get inVideo => 'En Video';

  @override
  String get seasonalEffects => 'Sezonaj Efektoj';

  @override
  String get seasonalEffectsDescription =>
      'Vidaj efikoj kaj laŭsezonaj dekoracioj';

  @override
  String get snow => 'Neĝo';

  @override
  String get fireworks => 'Artfajraĵo';

  @override
  String get confetti => 'Konfetoj';

  @override
  String get fallingLeaves => 'Falantaj Folioj';

  @override
  String get themeMusic => 'Temo Muziko';

  @override
  String get playThemeMusicOnDetailPages => 'Ludu temomuzikon sur detalpaĝoj';

  @override
  String get themeMusicVolume => 'Temo Muzika Volumo';

  @override
  String get themeMusicSettingsSubtitle =>
      'Detalaj paĝoj, hejmaj vicoj kaj laŭteco';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Temo Muziko sur Hejmaj Vicoj';

  @override
  String get playWhenBrowsingHomeScreen => 'Ludu dum foliumas hejman ekranon';

  @override
  String get loopThemeMusic => 'Ripetigi teman muzikon';

  @override
  String get loopThemeMusicSubtitle =>
      'Ripeti la trakon anstataŭ ludi ĝin unufoje';

  @override
  String get detailsBackgroundBlur => 'Detaloj Fona Blur';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Foliumanta Fona Blur';

  @override
  String get maxStreamingBitrate => 'Maksimuma Streaming Bitrate';

  @override
  String get maxResolution => 'Maksimuma Rezolucio';

  @override
  String get playerZoomMode => 'Ludanta Zoom-Reĝimo';

  @override
  String get settingsScrollWheelAction => 'Musa rulumrado';

  @override
  String get settingsScrollWheelActionDescription =>
      'Elektu kion faras rulumado de la musrado super la video dum ludado.';

  @override
  String get scrollWheelActionOff => 'Malŝaltita';

  @override
  String get scrollWheelActionSeek => 'Serĉi (antaŭen / malantaŭen)';

  @override
  String get scrollWheelActionVolume => 'Laŭteco';

  @override
  String get playerTooltipVolume => 'Laŭteco';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Aŭtomata Tondado';

  @override
  String get stretch => 'Streĉi';

  @override
  String get refreshRateSwitching => 'Refreŝiga Indice Ŝanĝado';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Skalo en televido';

  @override
  String get scaleOnDevice => 'Skali sur Aparato';

  @override
  String get trickPlay => 'Truka Ludo';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Montru antaŭrigardajn bildetojn dum serĉado';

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
  String get showDescriptionOnPause => 'Montri Priskribon ĉe Paŭzo';

  @override
  String get dimVideoShowOverview =>
      'Malklarigu videon kaj montru superrigardan tekston dum paŭzo';

  @override
  String get osdLockButton => 'OSD Ŝlosa Butono';

  @override
  String get osdLockButtonDescription =>
      'Montru ŝlosilbutonon, kiu blokas tuŝan enigon ĝis longe premata';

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
  String get audioBehavior => 'Aŭdio-Konduto';

  @override
  String get directStream => 'Rekta Rojo';

  @override
  String get downmixToStereo => 'Downmix al Stereo';

  @override
  String get defaultAudioLanguage => 'Defaŭlta Audio Lingvo';

  @override
  String get fallbackAudioLanguage => 'Rezerva aŭdia lingvo';

  @override
  String get preferDefaultAudioTrack => 'Preferi defaŭltan aŭdian trakon';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Preferi la originalan aŭdian trakon anstataŭ lokalizitan sinkronigadon.';

  @override
  String get preferAudioDescription => 'Preferi aŭdpriskribajn trakojn';

  @override
  String get preferAudioDescriptionDescription =>
      'Preferi aŭdpriskribajn trakojn anstataŭ normalajn trakojn.';

  @override
  String get transcodingAudio => 'Transkodado (Aŭdio)';

  @override
  String get directStreamRemux => 'Rekta fluo (Remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Transkodado (Bitrapido aŭ Distingivo)';

  @override
  String get transcodingVideoAndAudio => 'Transkodado (Video kaj Aŭdio)';

  @override
  String get transcodingVideo => 'Transkodado (Video)';

  @override
  String get autoServerDefault => 'Aŭtomata (Servilo defaŭlta)';

  @override
  String get english => 'la angla';

  @override
  String get spanish => 'hispana';

  @override
  String get french => 'franca';

  @override
  String get german => 'germana';

  @override
  String get italian => 'itala';

  @override
  String get portuguese => 'portugala';

  @override
  String get japanese => 'Japanoj';

  @override
  String get korean => 'korea';

  @override
  String get chinese => 'ĉinoj';

  @override
  String get russian => 'rusa';

  @override
  String get arabic => 'araba';

  @override
  String get hindi => 'Hindia';

  @override
  String get dutch => 'nederlanda';

  @override
  String get swedish => 'sveda';

  @override
  String get norwegian => 'norvega';

  @override
  String get danish => 'dana';

  @override
  String get finnish => 'finna';

  @override
  String get polish => 'pola';

  @override
  String get ac3Passthrough => 'AC3 Trapaso';

  @override
  String get dtsPassthrough => 'DTS Trapaso';

  @override
  String get trueHdSupport => 'Subteno TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS audio nur al AVR; postulas ricevan subtenon kaj DTS-fontan trakon';

  @override
  String get settingsAudioFallbackCodec => 'Rezerva aŭdia kodeko';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Elektu la celan formaton por transkodi plurkanalan aŭdion kiam la fontfluo ne povas esti rekte ludata aŭ trapasata.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Aŭtomata detekto\n(Rekomendita)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Defaŭlta)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Nur stereofonia)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Efika)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Senperda)';

  @override
  String get settingsMaxAudioChannels => 'Maksimumaj aŭdiaj kanaloj';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Agordu la maksimuman nombron da kanaloj de via sonsistemo. Ĉio kun pli da kanaloj estos miksita malsupren aŭ konvertita por konveni.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Aŭtomata detekto\n(Aparatara defaŭlto)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Monofonia';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereofonia';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Ĉirkaŭsono';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Kvarfonia';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Ĉirkaŭsono';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Ĉirkaŭsono';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Ĉirkaŭsono';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Ĉirkaŭsono';

  @override
  String get settingsAudioPassthroughAdvanced => 'Trapaso (Altnivela)';

  @override
  String get settingsAudioCodecPassthrough => 'Kodeka trapaso';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Ebligu nur formatojn, kiujn via AVR aŭ HDMI-lavujo subtenas.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 Trapaso';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core trapaso';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA trapaso';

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
  String get settingsAudioTrueHdPassthrough => 'TrueHD trapaso';

  @override
  String get settingsDetectedAudioCapabilities => 'Detektitaj Aŭdaj Kapabloj';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Ankoraŭ neniu rultempa kapablo momentfoto havebla.';

  @override
  String get settingsAudioRouteLabel => 'Itinero';

  @override
  String get settingsAudioDecodeLabel => 'Malkodi';

  @override
  String get settingsAudioPassthroughLabel => 'Trapaso';

  @override
  String get settingsAudioHdRoute => 'HD audio itinero';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Parolanto';

  @override
  String get settingsAudioRouteHeadphones => 'Kapaŭskultiloj';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kanaloj PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Diagnozo';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Video Nivelo';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Video Gamo';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Subtitolo Kodeko';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Permesitaj Aŭdiokodekoj';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'HLS MPEG-TS Aŭdiokodekoj';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'HLS fMP4 Aŭdiokodekoj';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'audio-spdif trapaso';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute => 'Aktiva Aŭdio-Itinero';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Voja HD Audio-Subteno';

  @override
  String get nightMode => 'Nokta Reĝimo';

  @override
  String get compressDynamicRange => 'Kunpremi dinamikan gamon';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'Altnivela mpv';

  @override
  String get enableCustomMpvConf => 'Ebligu Propra mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Apliki mpv.conf specifitan de uzanto antaŭ ol la reproduktado komenciĝas';

  @override
  String get unsafeAdvancedMpvOptions => 'Nesekuraj Altnivelaj mpv-Ebloj';

  @override
  String get unsafeMpvOptionsDescription =>
      'Permesu pli larĝan aron de mpv-opcioj. Povas rompi reproduktan konduton.';

  @override
  String get hardwareDecoding => 'Malkodado de aparataro';

  @override
  String get hardwareDecodingSubtitle =>
      'Povas plibonigi rendimenton sed povas kaŭzi problemojn pri reprodukto ĉe iuj aparatoj.';

  @override
  String get nextUpAndQueuing => 'Sekva Supre & Vico';

  @override
  String get nextUpDisplay => 'Sekva Supre Montru';

  @override
  String get extended => 'Etendita';

  @override
  String get minimal => 'Minimuma';

  @override
  String get nextUpTimeout => 'Sekva Up Timeout';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Vicigo de aŭdvidaĵoj';

  @override
  String get autoQueueNextEpisodes => 'Aŭtovigu sekvajn epizodojn';

  @override
  String get stillWatchingPrompt => 'Ankoraŭ Rigardas Prompton';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Post $episodes epizodoj / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Rekomenci & Salti';

  @override
  String get resumeRewind => 'Rekomencu Rebobenadon';

  @override
  String get unpauseRewind => 'Malŝaltu Rebobenadon';

  @override
  String get fiveSeconds => '5 sekundoj';

  @override
  String get tenSeconds => '10 sekundoj';

  @override
  String get fifteenSeconds => '15 sekundoj';

  @override
  String get thirtySeconds => '30 sekundoj';

  @override
  String get skipBackLength => 'Saltu Malantaŭen Longon';

  @override
  String get skipForwardLength => 'Saltu Antaŭen Longon';

  @override
  String get customMpvConfPath => 'Propra mpv.conf Vojo';

  @override
  String get notSetMpvConf =>
      'Ne fiksita. Moon TV provos defaŭltan mpv.conf en dosierujoj de aplikaĵoj/datumoj.';

  @override
  String get selectMpvConf => 'Elektu mpv.conf';

  @override
  String get pathToMpvConf => '/vojo/al/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Stilaj agordoj (grandeco, koloro, ofseto) validas por tekst-bazitaj subtekstoj (SRT, VTT, TTML). ASS/SSA-subtekstoj uzas sian propran enigitan stilon krom se \"ASS/SSA Direct Play\" estas malŝaltita. Bitmapaj subtekstoj (PGS, DVB, VobSub) ne povas esti restiligitaj.';

  @override
  String get defaultSubtitleLanguage => 'Defaŭlta Subtitola Lingvo';

  @override
  String get defaultToNoSubtitles => 'Defaŭlte al Neniuj Subtekstoj';

  @override
  String get turnOffSubtitlesByDefault => 'Malŝaltu subtekstojn defaŭlte';

  @override
  String get subtitleSize => 'Subtitolo Grandeco';

  @override
  String get textFillColor => 'Teksto Plenigkoloro';

  @override
  String get backgroundColor => 'Fona Koloro';

  @override
  String get textStrokeColor => 'Teksta Stroke Koloro';

  @override
  String get subtitleCustomization => 'Subtitolo Personigo';

  @override
  String get subtitleCustomizationDescription => 'Agordu subtitolan aspekton';

  @override
  String get subtitleMode => 'Subteksta reĝimo';

  @override
  String get subtitleModeFlagged => 'Markita';

  @override
  String get subtitleModeAlways => 'Ĉiam';

  @override
  String get subtitleModeForeign => 'Fremda';

  @override
  String get subtitleModeForced => 'Devigita';

  @override
  String get subtitleModeFlaggedDescription =>
      'Ludas trakojn interne markitajn en la metadatumoj de la dosiero kiel \"default\" aŭ \"forced\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Aŭtomate ŝargas kaj montras subtekstojn ĉiufoje kiam video komenciĝas.';

  @override
  String get subtitleModeForeignDescription =>
      'Aŭtomate ŝaltas subtekstojn se la defaŭlta aŭdia trako estas en fremda lingvo.';

  @override
  String get subtitleModeForcedDescription =>
      'Ŝargas nur subtekstojn eksplicite markitajn per la marko \"forced\".';

  @override
  String get subtitleModeNoneDescription =>
      'Tute malŝaltas aŭtomatan ŝargon de subtekstoj.';

  @override
  String get fallbackSubtitleLanguage => 'Rezerva subteksta lingvo';

  @override
  String get subtitleStream => 'Subteksta fluo';

  @override
  String get subtitlePreviewText =>
      'La rapida bruna vulpo saltas super la maldiligentan hundon';

  @override
  String get verticalOffset => 'Vertikala Ofseto';

  @override
  String get pgsDirectPlay => 'PGS Rekta Ludado';

  @override
  String get directPlayPgsSubtitles => 'Rekta ludado PGS-subtekstoj';

  @override
  String get assSsaDirectPlay => 'ASS/SSA Rekta Ludado';

  @override
  String get directPlayAssSsaSubtitles => 'Rekta ludado ASS/SSA-subtekstoj';

  @override
  String get white => 'Blanka';

  @override
  String get black => 'Nigra';

  @override
  String get yellow => 'Flava';

  @override
  String get green => 'Verda';

  @override
  String get cyan => 'Cejana';

  @override
  String get red => 'Ruĝa';

  @override
  String get transparent => 'Travidebla';

  @override
  String get semiTransparentBlack => 'Duontravidebla Nigra';

  @override
  String get global => 'Tutmonda';

  @override
  String get desktop => 'Labortablo';

  @override
  String get mobile => 'Poŝtelefono';

  @override
  String get tv => 'televido';

  @override
  String loadedProfileSettings(String profile) {
    return 'Ŝargitaj $profile profilaj agordoj.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Malsukcesis ŝargi $profile profilagordojn.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Sinkronigitaj lokaj agordoj al $profile profilo.';
  }

  @override
  String get customizationProfile => 'Personigo Profilo';

  @override
  String get customizationProfileDescription =>
      'Elektu la profilon por ŝargi, redakti kaj sinkronigi. Tutmonda validas ĉie krom se aparata profilo superregas ĝin. La verda punkto markas vian nunan aparatan profilon.';

  @override
  String get loadProfile => 'Ŝargi Profilon';

  @override
  String get syncing => 'Sinkronigante...';

  @override
  String get syncToProfile => 'Sinkronigi al Profilo';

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
  String get profileSyncHidden => 'Profila Sinkronigo Kaŝita';

  @override
  String get enablePluginSyncDescription =>
      'Ebligu Servil-Aldonaĵan Sinkronigon en Aldonaĵagordoj por montri profilkontrolojn ĉi tie.';

  @override
  String get quality => 'Kvalito';

  @override
  String get defaultDownloadQuality => 'Defaŭlta Elŝuta Kvalito';

  @override
  String get network => 'Reto';

  @override
  String get wifiOnlyDownloads => 'Nur WiFi-Elŝutoj';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Montri elŝutojn sur la servilo';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Permesi al la servila administranto vidi viajn transkoditajn elŝutojn en la panelo';

  @override
  String get onlyDownloadOnWifi => 'Elŝutu nur kiam konektite al WiFi';

  @override
  String get storage => 'Stokado';

  @override
  String get storageUsed => 'Stokado Uzita';

  @override
  String get manage => 'Administri';

  @override
  String get calculating => 'Kalkulante...';

  @override
  String get downloadLocation => 'Elŝutu Loko';

  @override
  String get defaultLabel => 'Defaŭlte';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Konservu al dosierujo de Elŝutoj';

  @override
  String get downloadsVisibleToOtherApps =>
      'Elŝutoj/MoonTV - videbla por aliaj programoj';

  @override
  String get dangerZone => 'Danĝera Zono';

  @override
  String get clearAllDownloads => 'Forigi Ĉiuj Elŝutoj';

  @override
  String get original => 'Originala';

  @override
  String get changeDownloadLocation => 'Ŝanĝi Elŝutan Lokon';

  @override
  String get changeDownloadLocationDescription =>
      'Novaj elŝutoj estos konservitaj en la elektita dosierujo. Ekzistantaj elŝutoj restos en sia nuna loko kaj povas esti administritaj de Stokado-agordoj.';

  @override
  String get confirm => 'Konfirmu';

  @override
  String get cannotWriteToFolder =>
      'Ne povas skribi al elektita dosierujo. Bonvolu elekti alian lokon aŭ doni konservajn permesojn.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Ĉu konservi en dosierujo de Elŝutoj?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Elŝutitaj amaskomunikiloj estos konservitaj al Elŝutoj/MoonTV en via aparato. Ĉi tiuj dosieroj estos videblaj por aliaj programoj kiel via galerio aŭ muzikludanto.\n\nEkzistantaj elŝutoj restos en sia nuna loko.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Ebligu';

  @override
  String get clearAllDownloadsWarning =>
      'Ĉi tio forigos ĉiujn elŝutitajn komunikilojn kaj ne povas esti malfarita.';

  @override
  String get clearAll => 'Forigi Ĉion';

  @override
  String get navigationStyle => 'Stilo de Navigado';

  @override
  String get topBar => 'Supra Trinkejo';

  @override
  String get leftSidebar => 'Maldekstra Flankmenuo';

  @override
  String get showShuffleButton => 'Montri Shuffle Butonon';

  @override
  String get showGenresButton => 'Montri Ĝenrojn Butonon';

  @override
  String get showFavoritesButton => 'Montri Preferatajn Butonon';

  @override
  String get showLibrariesInToolbar => 'Montru Bibliotekojn en Ilobreto';

  @override
  String get navbarAlwaysExpanded => 'Ĉiam etendi etikedojn de la navigbreto';

  @override
  String get showSeerrButton => 'Montri butonon de Malkovru';

  @override
  String get navbarOpacity => 'Navbar Opakeco';

  @override
  String get navbarColor => 'Navbar Koloro';

  @override
  String get gray => 'Griza';

  @override
  String get darkBlue => 'Malhela Bluo';

  @override
  String get purple => 'Purpuro';

  @override
  String get teal => 'Kreko';

  @override
  String get navy => 'Mararmeo';

  @override
  String get charcoal => 'Lignokarbo';

  @override
  String get brown => 'Bruna';

  @override
  String get darkRed => 'Malhela Ruĝa';

  @override
  String get darkGreen => 'Malhela Verdo';

  @override
  String get slate => 'Ardezo';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Biblioteko Display';

  @override
  String get posterSize => 'Afiŝo Grandeco';

  @override
  String get extraLarge => 'Ekstra Granda';

  @override
  String get imageType => 'Bilda Tipo';

  @override
  String get posterLabel => 'Afiŝo';

  @override
  String get thumbnailLabel => 'Bildeto';

  @override
  String get bannerLabel => 'Standardo';

  @override
  String get overridePerLibrarySettings =>
      'Anstataŭigi per-bibliotekaj agordoj';

  @override
  String get applyImageTypeToAllLibraries =>
      'Apliki bildspecon al ĉiuj bibliotekoj';

  @override
  String get multiServerLibraries => 'Plurservilaj Bibliotekoj';

  @override
  String get showLibrariesFromAllServers =>
      'Montru bibliotekojn de ĉiuj konektitaj serviloj';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Ebligu Dosierujon';

  @override
  String get showFolderBrowsingOption => 'Montru dosierujan foliumadan opcion';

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
  String get groupItemsIntoCollections => 'Grupigi erojn en kolektojn';

  @override
  String get hideCollectionAssociatedItems =>
      'Kaŝi bibliotekajn erojn asociitajn kun kolektoj dum foliumado de bibliotekoj';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Avizo pri bibliotekgrupigo';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Por uzi ĉi tiun agordon, bonvolu certigi ke la bibliotekaj agordoj \"Grupigi filmojn en kolektojn\" kaj/aŭ \"Grupigi seriojn en kolektojn\" estas ebligitaj sub la Montroagordoj de via biblioteko en la servilo.';

  @override
  String get libraryVisibility => 'Biblioteko Videbleco';

  @override
  String get libraryVisibilityDescription =>
      'Ŝaltu hejmpaĝan videblecon per biblioteko. Rekomencu Moon TV por ke ŝanĝoj efektiviĝu.';

  @override
  String get showInNavigation => 'Montru en navigado';

  @override
  String get showInLatestMedia => 'Montru en plej novaj amaskomunikiloj';

  @override
  String get sourceLibraries => 'Fontaj Bibliotekoj';

  @override
  String get unknown => 'Nekonata';

  @override
  String get sourceCollections => 'Fontaj Kolektoj';

  @override
  String get excludedGenres => 'Ekskluditaj Ĝenroj';

  @override
  String get selectAll => 'Elektu Ĉiujn';

  @override
  String itemsSelected(int count) {
    return '$count elektita';
  }

  @override
  String get mediaBar => 'Media Trinkejo';

  @override
  String get mediaSources => 'Media Fontoj';

  @override
  String get behavior => 'Konduto';

  @override
  String get seconds => 'sekundoj';

  @override
  String get localPreviews => 'Lokaj Antaŭrigardoj';

  @override
  String get localPreviewsDescription =>
      'Agordu antaŭfilmojn, amaskomunikilarojn kaj aŭdajn antaŭprezentojn.';

  @override
  String get mediaBarMode => 'Media Bar Stilo';

  @override
  String get mediaBarModeDescription =>
      'Elektu inter diversaj stiloj de amaskomunikila breto, aŭ malŝaltu la amaskomunikilan breton';

  @override
  String get mediaBarModeMoonfin => 'Klasika';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Malŝaltita';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Ebligu Media Bar';

  @override
  String get showFeaturedContentSlideshow =>
      'Montru elstaran enhavo-bildaron hejme';

  @override
  String get contentType => 'Enhavo Tipo';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Filmoj kaj Televidprogramoj';

  @override
  String get moviesOnly => 'Nur Filmoj';

  @override
  String get tvShowsOnly => 'Nur Televidprogramoj';

  @override
  String get itemCount => 'Item Nombro';

  @override
  String get noneSelected => 'Neniu elektita';

  @override
  String get noneExcluded => 'Neniu ekskludita';

  @override
  String get autoAdvance => 'Aŭtomata Antaŭeniĝo';

  @override
  String get autoAdvanceSlides => 'Aŭtomate antaŭeniru al la sekva glitado';

  @override
  String get autoAdvanceInterval => 'Aŭtomata Antaŭa Intervalo';

  @override
  String get trailerPreview => 'Antaŭrigardo';

  @override
  String get autoPlayTrailers =>
      'Aŭtomate ludu antaŭfilmojn en la amaskomunikila trinkejo post 3 sekundoj';

  @override
  String get trailerAudio => 'Aŭdio de antaŭfilmoj';

  @override
  String get enableTrailerAudio =>
      'Ebligi aŭdion por antaŭfilmoj en la aŭdvida breto';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'Epizoda Antaŭrigardo';

  @override
  String get mediaPreview => 'Amaskomunikilaro Antaŭrigardo';

  @override
  String get episodePreviewDescription =>
      'Ludu 30-sekundan enlinian antaŭrigardon sur fokusitaj, ŝvebitaj aŭ longe premitaj kartoj';

  @override
  String get mediaPreviewDescription =>
      'Ludu 30-sekundan enlinian antaŭrigardon sur fokusitaj, ŝvebitaj aŭ longe premitaj kartoj';

  @override
  String get previewAudio => 'Antaŭrigardu Aŭdio';

  @override
  String get enablePreviewAudio =>
      'Ebligu aŭdion por antaŭprezentoj de antaŭfilmoj kaj epizodoj';

  @override
  String get latestMedia => 'Plej novaj Amaskomunikiloj';

  @override
  String get recentlyReleased => 'Lastatempe Liberigita';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Mia Amaskomunikilaro';

  @override
  String get myMediaSmall => 'Mia Amaskomunikilaro (Malgranda)';

  @override
  String get continueWatching => 'Daŭre Rigardi';

  @override
  String get resumeAudio => 'Rekomencu Aŭdion';

  @override
  String get resumeBooks => 'Resume Libroj';

  @override
  String get activeRecordings => 'Aktivaj Registradoj';

  @override
  String get nextUp => 'Sekva Supre';

  @override
  String get playlists => 'Ludlistoj';

  @override
  String get liveTV => 'Viva televido';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Hejmaj Sekcioj';

  @override
  String get resetToDefaults => 'Restarigi al defaŭltoj';

  @override
  String get homeRowPosterSize => 'Hejma Vico Afiŝo Grandeco';

  @override
  String get perRowImageTypeSelection => 'Per Vico Bilda Tipo Elekto';

  @override
  String get configureImageTypeForEachRow =>
      'Agordu bildspecon por ĉiu ebligita hejma vico';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Kunfandi Daŭrigu Rigardadon kaj Sekvantan';

  @override
  String get combineBothRows =>
      'Kombinu ambaŭ vicojn en ununuran hejman sekcion';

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
  String get fullScreenRows => 'Etenditaj hejmaj vicoj';

  @override
  String get fullScreenRowsDescription =>
      'Limigi hejmajn vicojn al 1 vico po ekrano';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Per Vico Bilda Tipo';

  @override
  String get perRowSettings => 'Agordoj por vico';

  @override
  String get autoLogin => 'Aŭtomata Ensaluto';

  @override
  String get lastUser => 'Lasta Uzanto';

  @override
  String get currentUser => 'Nuna uzanto';

  @override
  String get alwaysAuthenticate => 'Ĉiam Aŭtentikigi';

  @override
  String get requirePasswordWithToken =>
      'Postulu pasvorton eĉ kun stokita ĵetono';

  @override
  String get confirmExit => 'Konfirmu Eliron';

  @override
  String get showConfirmationBeforeExiting => 'Montru konfirmon antaŭ ol eliri';

  @override
  String get blockContentWithRatings => 'Bloki enhavon kun la sekvaj taksoj:';

  @override
  String get noContentRatingsFound =>
      'Neniuj enhavtaksoj ankoraŭ estis trovitaj sur ĉi tiu servilo.';

  @override
  String get couldNotLoadServerRatings =>
      'Ne eblis ŝargi servilojn. Montrante nur konservitajn taksojn.';

  @override
  String get couldNotRefreshRatings =>
      'Ne eblis refreŝigi taksojn de servilo. Montrante konservitajn taksojn.';

  @override
  String get enablePinCode => 'Ebligu PIN-kodon';

  @override
  String get requirePinToAccess => 'Postuli PIN por aliri vian konton';

  @override
  String get changePin => 'Ŝanĝu PIN';

  @override
  String get setNewPinCode => 'Agordu novan PIN-kodon';

  @override
  String get removePin => 'Forigi PIN';

  @override
  String get removePinProtection => 'Forigu PIN-kodan protekton';

  @override
  String get screensaver => 'Ekranŝirmilo';

  @override
  String get inAppScreensaver => 'En-apa Ekranŝirmilo';

  @override
  String get enableBuiltInScreensaver =>
      'Ebligu la enkonstruitan ekranŝirmilon';

  @override
  String get mode => 'Reĝimo';

  @override
  String get libraryArt => 'Biblioteko Arto';

  @override
  String get logo => 'Emblemo';

  @override
  String get clock => 'Horloĝo';

  @override
  String get timeout => 'Tempolimo';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Malfortiga Nivelo';

  @override
  String get maxAgeRating => 'Maksimuma Aĝa Taksado';

  @override
  String get any => 'Ajna';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Postula Aĝa Taksado';

  @override
  String get onlyShowRatedContent => 'Montru nur taksitan enhavon';

  @override
  String get showClock => 'Montru Horloĝon';

  @override
  String get displayClockDuringScreensaver => 'Montru horloĝon dum ekranŝparo';

  @override
  String get clockModeStatic => 'Statika';

  @override
  String get clockModeBouncing => 'Resaltanta';

  @override
  String get rottenTomatoesCritics => 'Putraj Tomatoj (kritikistoj)';

  @override
  String get rottenTomatoesAudience => 'Putraj Tomatoj (spektantaro)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakrita';

  @override
  String get metacriticUser => 'Metakrita (uzanto)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Leterkestod';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Komunuma Takso';

  @override
  String get ratings => 'Taksoj';

  @override
  String get additionalRatings => 'Pliaj Taksoj';

  @override
  String get showMdbListAndTmdbRatings => 'Montru MDBList kaj TMDB-taksojn';

  @override
  String get ratingLabels => 'Taksaj Etikedoj';

  @override
  String get showLabelsNextToIcons => 'Montru etikedojn apud taksaj ikonoj';

  @override
  String get ratingBadges => 'Taksaj Insignoj';

  @override
  String get showDecorativeBadges =>
      'Montru dekoraciajn insignojn malantaŭ taksoj';

  @override
  String get episodeRatings => 'Epizodaj Taksoj';

  @override
  String get showRatingsOnEpisodes => 'Montru taksojn pri individuaj epizodoj';

  @override
  String get ratingSources => 'Taksaj Fontoj';

  @override
  String get ratingSourcesDescription =>
      'Ebligu kaj reordigu la taksofontojn montritajn tra la aplikaĵo';

  @override
  String get pluginLabel => 'Moonbase-kromaĵo';

  @override
  String get pluginDetected => 'Kromaĵo Detektita';

  @override
  String get pluginNotDetected => 'Kromaĵo Ne Detektita';

  @override
  String get pluginDetectedDescription =>
      'Serla kromaĵo detektita. Sinkronigo estas ebligita aŭtomate la unuan fojon kiam la kromprogramo estas trovita.';

  @override
  String get pluginNotDetectedDescription =>
      'Servila kromaĵo ne estas nuntempe detektita. Lokaj agordoj ankoraŭ uzas siajn konservitajn valorojn aŭ enkonstruitajn defaŭltojn.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nVersio: $version';
  }

  @override
  String get availableServices => 'Disponeblaj Servoj';

  @override
  String get serverPluginSync => 'Servila Kromaĵo Sync';

  @override
  String get syncSettingsWithPlugin =>
      'Sinkronigi agordojn kun la servila kromaĵo';

  @override
  String get whatSyncControls => 'Kio sinkronigas kontrolojn';

  @override
  String get syncControlsDescription =>
      'Sinkronigi nur kontrolas ĉu kromprogramoj apogitaj agordoj estas puŝitaj al kaj tiritaj de la servilo. Profilelekto kaj profilsinkronigaj agoj estas en Personigo-agordoj kiam kromprogramo sinkronigas estas ebligita.';

  @override
  String get recentRequests => 'Lastatempaj Petoj';

  @override
  String get recentlyAdded => 'Lastatempe Aldonita';

  @override
  String get trending => 'Tendenco';

  @override
  String get popularMovies => 'Popularaj Filmoj';

  @override
  String get movieGenres => 'Filmaj Ĝenroj';

  @override
  String get upcomingMovies => 'Venontaj Filmoj';

  @override
  String get studios => 'Studioj';

  @override
  String get popularSeries => 'Populara Serio';

  @override
  String get seriesGenres => 'Serio Ĝenroj';

  @override
  String get upcomingSeries => 'Venonta Serio';

  @override
  String get networks => 'Retoj';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Malkovru';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Restarigu vicojn al defaŭltoj';

  @override
  String get enableSeerr => 'Ebligu Malkovru';

  @override
  String get showSeerrInNavigation =>
      'Montru Malkovru en navigado (devas esti agordita en la servilo)';

  @override
  String get seerrUnavailable =>
      'Nehavebla ĉar Malkovru estas malŝaltita en la servilo.';

  @override
  String get nsfwFilter => 'NSFW Filtrilo';

  @override
  String get hideAdultContent => 'Kaŝi plenkreskan enhavon en rezultoj';

  @override
  String get seerrNotificationsSection => 'Sciigoj';

  @override
  String get seerrNotifyNewRequestsTitle => 'Sciigoj pri novaj petoj';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Averti min kiam iu sendas peton';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Ĝisdatigoj pri petoj';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Aprobita, malaprobita kaj aldonita al via biblioteko';

  @override
  String get seerrNotifyIssuesTitle => 'Ĝisdatigoj pri problemoj';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Novaj problemoj, respondoj kaj solvoj';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'Ensalutinta kiel: $username';
  }

  @override
  String get discoverRows => 'Paĝo Malkovru';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Elektu la vicojn montrotajn sur la paĝo Malkovru. Trenu por reordigi. Via ordo sekvas vin al viaj aliaj aparatoj.';

  @override
  String get discoverRowsDescription =>
      'Elektu la vicojn montrotajn sur la paĝo Malkovru. Trenu por reordigi.';

  @override
  String get enabled => 'Ebligita';

  @override
  String get hidden => 'Kaŝita';

  @override
  String get aboutTitle => 'Pri';

  @override
  String versionValue(String version) {
    return 'Versio $version';
  }

  @override
  String get openSourceLicenses => 'Malfermfontaj Licencoj';

  @override
  String get sourceCode => 'Fontkodo';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Kontrolu ĝisdatigojn Nun';

  @override
  String get checksLatestDesktopRelease =>
      'Kontrolas la plej novan labortablan eldonon por ĉi tiu platformo';

  @override
  String get youAreUpToDate => 'Vi estas ĝisdatigita.';

  @override
  String get couldNotCheckForUpdates => 'Ne eblis kontroli ĝisdatigojn nun.';

  @override
  String get noCompatibleUpdate =>
      'Neniu kongrua ĝisdatiga pako trovita por ĉi tiu platformo.';

  @override
  String get updateChecksNotSupported =>
      'Ĝisdatigkontroloj ne estas subtenataj sur ĉi tiu platformo.';

  @override
  String get updateNotificationsDisabled =>
      'Ĝisdatigaj sciigoj estas malŝaltitaj.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Bonvolu atendi antaŭ kontroli denove.';

  @override
  String get latestUpdateAlreadyShown =>
      'La lasta ĝisdatigo jam estis montrita.';

  @override
  String get updateAvailable => 'Ĝisdatigo disponebla.';

  @override
  String updateAvailableVersion(String version) {
    return 'Disponebla ĝisdatigo: v$version';
  }

  @override
  String get updateNotifications => 'Ĝisdatigi Sciigojn';

  @override
  String get showWhenUpdatesAvailable => 'Montru kiam ĝisdatigoj disponeblas';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Disponebla';
  }

  @override
  String get readReleaseNotes => 'Legu Eldonajn Notojn';

  @override
  String get downloadingUpdate => 'Elŝutante ĝisdatigon...';

  @override
  String get updateDownloadFailed =>
      'Elŝuto de ĝisdatigo malsukcesis. Bonvolu provi denove.';

  @override
  String get openReleasesPage => 'Malfermu Paĝon pri Eldonaĵoj';

  @override
  String get navigation => 'Navigado';

  @override
  String get watchedIndicatorsBackdrops => 'Rigardataj indikiloj, fonoj';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Fokusokoloro, rigardataj indikiloj, fonoj';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar stilo, ilobreto butonoj, aspekto';

  @override
  String get reorderToggleHomeRows => 'Reordu kaj ŝanĝu hejmajn vicojn';

  @override
  String get featuredContentAppearance => 'Elstara enhavo, aspekto';

  @override
  String get posterSizeImageTypeFolderView =>
      'Afiŝo grandeco, bildtipo, dosierujo vido';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB, kaj taksaj fontoj';

  @override
  String get storageLimit => 'Limo de Stokado';

  @override
  String get noLimit => 'Neniu limo';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Limo de bildkaŝmemoro';

  @override
  String get clearImageCache => 'Vakigi bildkaŝmemoron';

  @override
  String get imageCacheCleared => 'Bildkaŝmemoro vakigita';

  @override
  String get clear => 'Vakigi';

  @override
  String get browse => 'Foliumi';

  @override
  String get seerr => 'Malkovru';

  @override
  String get noResults => 'Neniuj rezultoj';

  @override
  String get seerrAvailableStatus => 'Disponebla';

  @override
  String get seerrRequestedStatus => 'Petita';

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
    return 'Elŝutante · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importante';

  @override
  String itemsCount(int count) {
    return '$count Eroj';
  }

  @override
  String get seerrSettings => 'Agordoj de Malkovru';

  @override
  String get requestMore => 'Petu Pli';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Peto';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Nuligi Peton';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Ludu en Moon TV';

  @override
  String requestedByName(String name) {
    return 'Petite de $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Aprobi';

  @override
  String get declineAction => 'Malkresko';

  @override
  String get similar => 'Simile';

  @override
  String get recommendations => 'Rekomendoj';

  @override
  String cancelRequestForTitle(String title) {
    return 'Ĉu nuligi peton por \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Ĉu nuligi $count petojn por \"$title\"?';
  }

  @override
  String get keep => 'Konservu';

  @override
  String get itemNotFoundInLibrary =>
      'Ero ne trovita en via Moon TV-biblioteko';

  @override
  String get errorSearchingLibrary => 'Eraro serĉante bibliotekon';

  @override
  String budgetAmount(String amount) {
    return 'Buĝeto: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Enspezo: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Petu $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Sendu Peton';

  @override
  String get allSeasons => 'Ĉiuj Sezonoj';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Altnivelaj Opcioj';

  @override
  String get noServiceServersConfigured => 'Neniuj servoserviloj agordis';

  @override
  String get server => 'Servilo';

  @override
  String get qualityProfile => 'Kvalita Profilo';

  @override
  String get rootFolder => 'Radika Dosierujo';

  @override
  String get showMore => 'Montri Pli';

  @override
  String get appearances => 'Aperoj';

  @override
  String get crewSection => 'Ŝipano';

  @override
  String ageValue(int age) {
    return 'aĝo $age';
  }

  @override
  String get noRequests => 'Neniuj petoj';

  @override
  String get pendingStatus => 'Pritraktata';

  @override
  String get declinedStatus => 'Malakceptis';

  @override
  String get partiallyAvailable => 'Parte Havebla';

  @override
  String get downloadingStatus => 'Elŝutante';

  @override
  String get approvedStatus => 'Aprobita';

  @override
  String get notRequestedStatus => 'Ne Petita';

  @override
  String get blocklistedStatus => 'Bloklistigita';

  @override
  String get deletedStatus => 'Forigita';

  @override
  String get failedStatus => 'Malsukcesis';

  @override
  String get processingStatus => 'Traktante';

  @override
  String modifiedByName(String name) {
    return 'Modifita de $name';
  }

  @override
  String get completedStatus => 'Finita';

  @override
  String get requestErrorDuplicate => 'Ĉi tiu titolo jam estis petita';

  @override
  String get requestErrorQuota => 'Limo de petoj atingita';

  @override
  String get requestErrorBlocklisted => 'Ĉi tiu titolo estas en la bloklisto';

  @override
  String get requestErrorNoSeasons => 'Neniuj sezonoj restas por peti';

  @override
  String get requestErrorPermission =>
      'Vi ne havas permeson fari ĉi tiun peton';

  @override
  String get seerrRequestsTitle => 'Petoj';

  @override
  String get seerrIssuesTitle => 'Problemoj';

  @override
  String get sortNewest => 'Plej novaj';

  @override
  String get sortLastModified => 'Laste modifita';

  @override
  String get noIssues => 'Neniuj problemoj';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining el $limit filmpetoj restas';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining el $limit sezonpetoj restas';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Parto de $name';
  }

  @override
  String get viewCollection => 'Vidi kolekton';

  @override
  String get requestCollection => 'Peti kolekton';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total filmoj · $available disponeblaj';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Peti $count filmojn';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Petante $current el $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Petis $count filmojn';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Petis $ok el $total filmoj';
  }

  @override
  String get collectionAllRequested =>
      'Ĉiuj filmoj jam estas disponeblaj aŭ petitaj';

  @override
  String get reportIssue => 'Raporti problemon';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Aŭdio';

  @override
  String get whatsWrong => 'Kio malas?';

  @override
  String get allEpisodes => 'Ĉiuj epizodoj';

  @override
  String get episode => 'Epizodo';

  @override
  String get openStatus => 'Malfermita';

  @override
  String get resolvedStatus => 'Solvita';

  @override
  String get resolveAction => 'Solvi';

  @override
  String get reopenAction => 'Remalfermi';

  @override
  String reportedByName(String name) {
    return 'Raportita de $name';
  }

  @override
  String commentsCount(int count) {
    return '$count komentoj';
  }

  @override
  String get addComment => 'Aldoni komenton';

  @override
  String get deleteIssueConfirm => 'Ĉu forigi ĉi tiun problemon?';

  @override
  String get submitReport => 'Sendi raporton';

  @override
  String get tmdbScore => 'TMDB-Poentaro';

  @override
  String get releaseDateLabel => 'Eldondato';

  @override
  String get firstAirDateLabel => 'Unua Aera Dato';

  @override
  String get revenueLabel => 'Enspezo';

  @override
  String get runtimeLabel => 'Daŭro';

  @override
  String get budgetLabel => 'Buĝeto';

  @override
  String get originalLanguageLabel => 'Originala Lingvo';

  @override
  String get seasonsLabel => 'Sezonoj';

  @override
  String get episodesLabel => 'Epizodoj';

  @override
  String get access => 'Aliro';

  @override
  String get add => 'Aldoni';

  @override
  String get address => 'Adreso';

  @override
  String get analytics => 'Analitiko';

  @override
  String get catalog => 'Katalogo';

  @override
  String get content => 'Enhavo';

  @override
  String get copy => 'Kopiu';

  @override
  String get create => 'Krei';

  @override
  String get disable => 'Malebligu';

  @override
  String get done => 'Farita';

  @override
  String get edit => 'Redakti';

  @override
  String get encoding => 'Kodigado';

  @override
  String get error => 'Eraro';

  @override
  String get forward => 'Antaŭen';

  @override
  String get general => 'Ĝenerala';

  @override
  String get go => 'Iru';

  @override
  String get install => 'Instali';

  @override
  String get installed => 'Instalita';

  @override
  String get interval => 'Intervalo';

  @override
  String get name => 'Nomo';

  @override
  String get networking => 'Retoj';

  @override
  String get next => 'Sekva';

  @override
  String get path => 'Vojo';

  @override
  String get paused => 'Paŭzita';

  @override
  String get permissions => 'Permesoj';

  @override
  String get play => 'Ludi';

  @override
  String get pause => 'Paŭzo';

  @override
  String get processing => 'Prilaborado';

  @override
  String get profile => 'Profilo';

  @override
  String get provider => 'Provizanto';

  @override
  String get refresh => 'Refreŝigi';

  @override
  String get remote => 'Teleregilo';

  @override
  String get rename => 'Alinomi';

  @override
  String get revoke => 'Revoki';

  @override
  String get role => 'Rolo';

  @override
  String get root => 'Radiko';

  @override
  String get run => 'Kuru';

  @override
  String get search => 'Serĉi';

  @override
  String get select => 'Elektu';

  @override
  String get send => 'Sendu';

  @override
  String get sessions => 'Sesioj';

  @override
  String get set => 'Agordu';

  @override
  String get status => 'Statuso';

  @override
  String get stop => 'Haltigi';

  @override
  String get streaming => 'Elsendfluado';

  @override
  String get time => 'Tempo';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Malinstali';

  @override
  String get up => 'Supren';

  @override
  String get update => 'Ĝisdatigo';

  @override
  String get upload => 'Alŝutu';

  @override
  String get unmute => 'Malŝaltu';

  @override
  String get mute => 'Silentigi';

  @override
  String get branding => 'Markado';

  @override
  String get adminDrawerDashboard => 'Panelo';

  @override
  String get adminDrawerAnalytics => 'Analitiko';

  @override
  String get adminDrawerSettings => 'Agordoj';

  @override
  String get adminDrawerBranding => 'Markado';

  @override
  String get adminDrawerUsers => 'Uzantoj';

  @override
  String get adminDrawerLibraries => 'Bibliotekoj';

  @override
  String get adminDrawerDisplay => 'Montro';

  @override
  String get adminDrawerMetadata => 'Metadatumoj';

  @override
  String get adminDrawerNfo => 'NFO-agordoj';

  @override
  String get adminDrawerTranscoding => 'Transkodigo';

  @override
  String get adminDrawerResume => 'Daŭrigi';

  @override
  String get adminDrawerStreaming => 'Elsendfluado';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Aparatoj';

  @override
  String get adminDrawerActivity => 'Aktiveco';

  @override
  String get adminDrawerNetworking => 'Retoj';

  @override
  String get adminDrawerApiKeys => 'API-Ŝlosiloj';

  @override
  String get adminDrawerBackups => 'Rezervoj';

  @override
  String get adminDrawerLogs => 'Ŝtipoj';

  @override
  String get adminDrawerScheduledTasks => 'Planitaj Taskoj';

  @override
  String get adminDrawerPlugins => 'Kromaĵoj';

  @override
  String get adminDrawerRepositories => 'Deponejoj';

  @override
  String get adminDrawerLiveTv => 'Viva televido';

  @override
  String get adminExitTooltip => 'Eliru Admin';

  @override
  String get adminDashboardLoadFailed => 'Malsukcesis ŝarĝi panelon';

  @override
  String get adminMediaOverview => 'Media Superrigardo';

  @override
  String get adminMediaTotalsError =>
      'Ne eblis ŝargi servilajn amaskomunikilajn totalojn.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Rapida legado pri kiom da enhavo estas sur ĉi tiu servilo.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Aldonaĵĝisdatigoj haveblaj: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Kromaĵoj postulantaj rekomencon: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Malsukcesaj planitaj taskoj: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Lastatempaj avertaj/eraraj enskriboj: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Media Distribuo';

  @override
  String get analyticsVideoCodecs => 'Videokodekoj';

  @override
  String get analyticsAudioCodecs => 'Aŭdiokodekoj';

  @override
  String get analyticsContainers => 'Ujoj';

  @override
  String get analyticsTopGenres => 'Ĉefaj Ĝenroj';

  @override
  String get analyticsReleaseYears => 'Eldonjaroj';

  @override
  String get analyticsContentRatings => 'Enhavaj Taksoj';

  @override
  String get analyticsRuntimeBuckets => 'Runtime Siteloj';

  @override
  String get analyticsFileFormats => 'Dosieraj Formatoj';

  @override
  String get analyticsNoData => 'Neniuj Datumoj Disponeblaj.';

  @override
  String get adminServerInfo => 'Servilo Informoj';

  @override
  String get adminRestartPending => 'Rekomenco Atendante';

  @override
  String get adminServerPaths => 'Servilaj Vojetoj';

  @override
  String get adminServerActions => 'Servilaj Agoj';

  @override
  String get adminRestartServer => 'Rekomencu Servilon';

  @override
  String get adminShutdownServer => 'Malŝaltu Servilon';

  @override
  String get adminScanLibraries => 'Skanaj Bibliotekoj';

  @override
  String get adminLibraryScanStarted => 'Biblioteko-skanado komenciĝis';

  @override
  String errorGeneric(String error) {
    return 'Eraro: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Servilo rekomencas en progreso';

  @override
  String get adminServerRebootMessage =>
      'Servilo rekomencas, bonvolu rekomenci Moon TV';

  @override
  String get adminActiveSessions => 'Aktivaj Sesioj';

  @override
  String get adminSessionsLoadFailed => 'Malsukcesis ŝargi kunsidojn';

  @override
  String get adminNoActiveSessions => 'Neniuj aktivaj sesioj';

  @override
  String get adminRecentActivity => 'Lastatempa Agado';

  @override
  String get adminNoRecentActivity => 'Neniu lastatempa agado';

  @override
  String adminCommandFailed(String error) {
    return 'Komando malsukcesis: $error';
  }

  @override
  String get adminSendMessage => 'Sendu Mesaĝon';

  @override
  String get adminMessageTextHint => 'Mesaĝa teksto';

  @override
  String get adminSetVolume => 'Agordu Volumon';

  @override
  String get sessionPrev => 'Antaŭa';

  @override
  String get sessionRewind => 'Rebobenu';

  @override
  String get sessionForward => 'Antaŭen';

  @override
  String get sessionNext => 'Sekva';

  @override
  String get sessionVolumeDown => 'Vol -';

  @override
  String get sessionVolumeUp => 'Laŭt. +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Nun Ludante';

  @override
  String get volume => 'Laŭteco';

  @override
  String get actions => 'Agoj';

  @override
  String get videoCodec => 'Videa kodeko';

  @override
  String get audioCodec => 'Aŭdiokodeko';

  @override
  String get hwAccel => 'Aparatara akcelo';

  @override
  String get completion => 'Kompletigo';

  @override
  String get direct => 'Rekta';

  @override
  String get adminDisconnect => 'Malkonekti';

  @override
  String get failedToLoad => 'Malsukcesis ŝargi';

  @override
  String get adminClearDates => 'Klaraj datoj';

  @override
  String get adminActivitySeverityAll => 'Ĉiuj gravecoj';

  @override
  String get adminActivityDateRange => 'Datintervalo';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Malsukcesis ŝargi agadprotokolo: $error';
  }

  @override
  String get adminNoActivityEntries => 'Neniuj aktivaj enskriboj';

  @override
  String get adminEditDeviceName => 'Redaktu Apalan Nomon';

  @override
  String get adminCustomName => 'Propra Nomo';

  @override
  String get adminDeviceNameUpdated => 'Aparatonomo ĝisdatigita';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Malsukcesis ĝisdatigi aparaton: $error';
  }

  @override
  String get adminDeleteDevice => 'Forigi aparaton';

  @override
  String get adminDeviceDeleted => 'Aparato forigita';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Malsukcesis forigi aparaton: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Ĉu forigi aparaton \'$name\'? La uzanto devos denove ensaluti sur ĉi tiu aparato.';
  }

  @override
  String get adminDeleteAllDevices => 'Forigi ĉiujn aparatojn';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Ĉu forigi $count aparatojn? La koncernaj uzantoj devos denove ensaluti. Via nuna aparato ne estas tuŝita.';
  }

  @override
  String get adminDevicesDeletedAll => 'Aparatoj forigitaj';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Forigis kelkajn aparatojn; $count ne povis esti forigitaj.';
  }

  @override
  String get adminDevicesLoadFailed => 'Malsukcesis ŝargi aparatojn';

  @override
  String get adminSearchDevices => 'Serĉu aparatojn';

  @override
  String get adminThisDevice => 'Ĉi tiu Aparato';

  @override
  String get adminEditName => 'Redakti Nomon';

  @override
  String get adminLibrariesLoadFailed => 'Malsukcesis ŝargi bibliotekojn';

  @override
  String get adminNoLibraries => 'Neniuj bibliotekoj agordis';

  @override
  String get adminScanAllLibraries => 'Skanu Ĉiujn Bibliotekojn';

  @override
  String get adminAddLibrary => 'Aldonu Bibliotekon';

  @override
  String adminScanFailed(String error) {
    return 'Malsukcesis komenci skanadon: $error';
  }

  @override
  String get adminRenameLibrary => 'Alinomi Biblioteko';

  @override
  String get adminNewName => 'Nova nomo';

  @override
  String adminLibraryRenamed(String name) {
    return 'Biblioteko renomita al \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Malsukcesis renomi: $error';
  }

  @override
  String get adminDeleteLibrary => 'Forigi Bibliotekon';

  @override
  String adminLibraryDeleted(String name) {
    return 'Biblioteko \"$name\" forigita';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Malsukcesis forigi bibliotekon: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Malsukcesis aldoni vojon: $error';
  }

  @override
  String get adminRemovePath => 'Forigi Vojon';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Ĉu forigi \"$path\" de ĉi tiu biblioteko?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Malsukcesis forigi vojon: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Biblioteko-opcioj konservitaj';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Malsukcesis konservi opciojn: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Malsukcesis ŝargi bibliotekon';

  @override
  String get adminNoMediaPaths => 'Neniuj amaskomunikilaj vojoj agordis';

  @override
  String get adminAddPath => 'Aldonu Vojon';

  @override
  String get adminBrowseFilesystem => 'Foliumi servilan dosiersistemon:';

  @override
  String get adminSaveOptions => 'Konservi Opciojn';

  @override
  String get adminPreferredMetadataLanguage => 'Preferata metadatuma lingvo';

  @override
  String get adminMetadataLanguageHint => 'ekz. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Landkodo de metadatumoj';

  @override
  String get adminMetadataCountryHint => 'ekz. Usono, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Vojoj';

  @override
  String get adminLibraryTabOptions => 'Opcioj';

  @override
  String get adminLibraryTabDownloaders => 'Elŝutiloj';

  @override
  String get adminLibMetadataSavers => 'Konservantoj de metadatumoj';

  @override
  String get adminLibSubtitleDownloaders => 'Elŝutiloj de subtekstoj';

  @override
  String get adminLibLyricDownloaders => 'Elŝutiloj de kantotekstoj';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Elŝutiloj de metadatumoj: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Alportiloj de bildoj: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Ĉi tiu servilo prezentas neniujn elŝutilojn por ĉi tiu bibliotektipo.';

  @override
  String get adminLibrarySectionGeneral => 'Ĝenerala';

  @override
  String get adminLibrarySectionMetadata => 'Metadatumoj';

  @override
  String get adminLibrarySectionEmbedded => 'Enigita informo';

  @override
  String get adminLibrarySectionSubtitles => 'Subtekstoj';

  @override
  String get adminLibrarySectionImages => 'Bildoj';

  @override
  String get adminLibrarySectionSeries => 'Serioj';

  @override
  String get adminLibrarySectionMusic => 'Muziko';

  @override
  String get adminLibrarySectionMovies => 'Filmoj';

  @override
  String get adminLibRealtimeMonitor => 'Ebligi realtempan monitoradon';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Detekti dosierŝanĝojn kaj trakti ilin aŭtomate.';

  @override
  String get adminLibArchiveMediaFiles =>
      'Trakti arkivojn kiel aŭdvidajn dosierojn';

  @override
  String get adminLibEnablePhotos => 'Montri fotojn';

  @override
  String get adminLibSaveLocalMetadata =>
      'Konservi bildojn en aŭdvidajn dosierujojn';

  @override
  String get adminLibRefreshInterval => 'Aŭtomata refreŝigo de metadatumoj';

  @override
  String get adminLibRefreshNever => 'Neniam';

  @override
  String get adminLibDefault => 'Defaŭlta';

  @override
  String get adminLibDisplayTitle => 'Montro';

  @override
  String get adminLibDisplaySection => 'Bibliotekmontro';

  @override
  String get adminLibFolderView =>
      'Montri dosierujan vidon por prezenti simplajn aŭdvidajn dosierujojn';

  @override
  String get adminLibSpecialsInSeasons =>
      'Montri specialaĵojn ene de la sezonoj en kiuj ili elsendiĝis';

  @override
  String get adminLibGroupMovies => 'Grupigi filmojn en kolektojn';

  @override
  String get adminLibGroupShows => 'Grupigi seriojn en kolektojn';

  @override
  String get adminLibExternalSuggestions =>
      'Montri eksteran enhavon en sugestoj';

  @override
  String get adminLibDateAddedSection => 'Konduto de aldondato';

  @override
  String get adminLibDateAddedLabel => 'Uzi aldondaton el';

  @override
  String get adminLibDateAddedImport => 'Dato skanita en la bibliotekon';

  @override
  String get adminLibDateAddedFile => 'Dato kiam la dosiero estis kreita';

  @override
  String get adminLibMetadataTitle => 'Metadatumoj kaj bildoj';

  @override
  String get adminLibMetadataLangSection => 'Preferata lingvo de metadatumoj';

  @override
  String get adminLibChaptersSection => 'Ĉapitroj';

  @override
  String get adminLibDummyChapterDuration =>
      'Daŭro de fikcia ĉapitro (sekundoj)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Longeco de ĉapitroj generitaj por aŭdvidaĵoj kiuj havas neniujn. Agordu al 0 por malŝalti.';

  @override
  String get adminLibChapterImageResolution => 'Distingivo de ĉapitraj bildoj';

  @override
  String get adminLibNfoTitle => 'NFO-agordoj';

  @override
  String get adminLibNfoHelp =>
      'NFO-metadatumoj kongruas kun Kodi kaj similaj klientoj. La agordoj validas por ĉiuj bibliotekoj kiuj konservas NFO-metadatumojn.';

  @override
  String get adminLibKodiUser =>
      'Uzanto por kiu konservi spektadan datumon en NFO-dosieroj';

  @override
  String get adminLibSaveImagePaths =>
      'Konservi bildvojojn ene de NFO-dosieroj';

  @override
  String get adminLibPathSubstitution =>
      'Ebligi vojanstataŭigon por NFO-bildvojoj';

  @override
  String get adminLibExtraThumbs =>
      'Kopii extrafanart-bildojn en extrathumbs-dosierujon';

  @override
  String get adminLibNone => 'Neniu';

  @override
  String adminLibRefreshDays(int days) {
    return '$days tagoj';
  }

  @override
  String get adminLibEmbeddedTitles => 'Uzi enigitajn titolojn';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Uzi enigitajn titolojn por ekstraĵoj';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'Uzi enigitajn epizodinformojn';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Permesi enigitajn subtekstojn';

  @override
  String get adminLibEmbeddedAllowAll => 'Permesi ĉiujn';

  @override
  String get adminLibEmbeddedAllowText => 'Nur teksto';

  @override
  String get adminLibEmbeddedAllowImage => 'Nur bildo';

  @override
  String get adminLibEmbeddedAllowNone => 'Neniu';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Preterlasi elŝuton se enigitaj subtekstoj ĉeestas';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Preterlasi elŝuton se la aŭdia trako kongruas kun la elŝutlingvo';

  @override
  String get adminLibRequirePerfectMatch =>
      'Postuli perfektan subtekstan kongruon';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Konservi subtekstojn en aŭdvidajn dosierujojn';

  @override
  String get adminLibChapterImageExtraction => 'Ekstrakti ĉapitrajn bildojn';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Ekstrakti ĉapitrajn bildojn dum la bibliotekskano';

  @override
  String get adminLibTrickplayExtraction =>
      'Ebligi ekstraktadon de Trickplay-bildoj';

  @override
  String get adminLibTrickplayDuringScan =>
      'Ekstrakti Trickplay-bildojn dum la bibliotekskano';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Konservi Trickplay-bildojn en aŭdvidajn dosierujojn';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Aŭtomate kunfandi seriojn disigitajn tra pluraj dosierujoj';

  @override
  String get adminLibSeasonZeroName => 'Montronomo de sezono nul';

  @override
  String get adminLibLufsScan => 'Ebligi LUFS-skanon por aŭdia normaligo';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Preferi nenorman artistetikedon';

  @override
  String get adminLibAutoAddToCollection =>
      'Aŭtomate aldoni filmojn al kolektoj';

  @override
  String get adminLibraryNameRequired => 'Biblioteko nomo estas postulata';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Malsukcesis krei bibliotekon: $error';
  }

  @override
  String get adminLibraryName => 'Biblioteko Nomo';

  @override
  String get adminSelectedPaths => 'Elektitaj Vojetoj:';

  @override
  String get adminNoPathsAdded =>
      'Neniuj vojoj aldonitaj (povas esti aldonitaj poste)';

  @override
  String get adminCreateLibrary => 'Krei Bibliotekon';

  @override
  String get paths => 'Vojetoj:';

  @override
  String get adminDisableUser => 'Malebligu Uzanton';

  @override
  String get adminEnableUser => 'Ebligu Uzanton';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Malŝalti $name? Ili ne povos ensaluti.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Ebligi $name? Ili denove povos ensaluti.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Uzanto \"$name\" malŝaltita';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Uzanto \"$name\" ebligita';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Malsukcesis ĝisdatigi uzantpolitikon: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Malsukcesis ŝargi uzantojn';

  @override
  String get adminSearchUsers => 'Serĉu uzantojn';

  @override
  String get adminEditUser => 'Redaktu Uzanton';

  @override
  String get adminAddUser => 'Aldoni Uzanton';

  @override
  String adminUserCreateFailed(String error) {
    return 'Malsukcesis krei uzanton: $error';
  }

  @override
  String get adminCreateUser => 'Krei Uzanton';

  @override
  String get adminPasswordOptional => 'Pasvorto (laŭvola)';

  @override
  String get adminUsernameRequired => 'Uzantnomo ne povas esti malplena';

  @override
  String get adminNoProfileChanges => 'Neniuj profilŝanĝoj por konservi';

  @override
  String get adminProfileSaved => 'Profilo konservita';

  @override
  String adminSaveFailed(String error) {
    return 'Malsukcesis konservi: $error';
  }

  @override
  String get adminPermissionsSaved => 'Permesoj konservitaj';

  @override
  String get adminPasswordsMismatch => 'Pasvortoj ne kongruas';

  @override
  String adminFailed(String error) {
    return 'Malsukcesis: $error';
  }

  @override
  String get adminUserLoadFailed => 'Malsukcesis ŝargi uzanton';

  @override
  String get adminBackToUsers => 'Reen al Uzantoj';

  @override
  String get adminSaveProfile => 'Konservi Profilon';

  @override
  String get adminDeleteUser => 'Forigi Uzanton';

  @override
  String get admin => 'Administranto';

  @override
  String get adminFullAccessWarning =>
      'Administrantoj havas kompletan aliron al la servilo. Donu kun singardemo.';

  @override
  String get administrator => 'Administranto';

  @override
  String get adminHiddenUser => 'Kaŝita uzanto';

  @override
  String get disabled => 'Malebligita';

  @override
  String get adminAllowMediaPlayback =>
      'Permesu reproduktadon de amaskomunikiloj';

  @override
  String get adminAllowAudioTranscoding => 'Permesu son-transkodigon';

  @override
  String get adminAllowVideoTranscoding => 'Permesu video-transkodigon';

  @override
  String get adminAllowRemuxing => 'Permesu remiksadon';

  @override
  String get adminForceRemoteTranscoding => 'Devigi foran fontan transkodigon';

  @override
  String get adminAllowContentDeletion => 'Permesu forigon de enhavo';

  @override
  String get adminAllowContentDownloading => 'Permesu elŝuton de enhavo';

  @override
  String get adminAllowPublicSharing => 'Permesu publikan kundividon';

  @override
  String get adminAllowRemoteControl =>
      'Permesu malproksiman kontrolon de aliaj uzantoj';

  @override
  String get adminAllowSharedDeviceControl =>
      'Permesu komunan aparaton kontrolon';

  @override
  String get adminAllowRemoteAccess => 'Permesu malproksiman aliron';

  @override
  String get adminRemoteBitrateLimit => 'Fora klienta bitrapida limo (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Lasu malplena sen limo';

  @override
  String get adminMaxActiveSessions => 'Maksimumaj aktivaj sesioj';

  @override
  String get adminAllowLiveTvAccess => 'Permesu Live TV-aliron';

  @override
  String get adminAllowLiveTvManagement => 'Permesu Live TV-administradon';

  @override
  String get adminAllowCollectionManagement => 'Permesu kolekto-administradon';

  @override
  String get adminAllowSubtitleManagement =>
      'Permesu administradon de subtitoloj';

  @override
  String get adminAllowLyricManagement => 'Permesu lirikan administradon';

  @override
  String get adminSavePermissions => 'Konservi Permesojn';

  @override
  String get adminEnableAllLibraryAccess => 'Ebligu aliron al ĉiuj bibliotekoj';

  @override
  String get adminSaveAccess => 'Konservu Aliron';

  @override
  String get adminChangePassword => 'Ŝanĝi Pasvorton';

  @override
  String get adminNewPassword => 'Nova Pasvorto';

  @override
  String get adminConfirmPassword => 'Konfirmu Pasvorton';

  @override
  String get adminSetPassword => 'Agordu Pasvorton';

  @override
  String get adminResetPassword => 'Restarigi Pasvorton';

  @override
  String get adminPasswordReset => 'Pasvorto rekomencigita';

  @override
  String get adminPasswordUpdated => 'Pasvorto ĝisdatigita';

  @override
  String get adminUserSettings => 'Uzanto-Agordoj';

  @override
  String get adminLibraryAccess => 'Biblioteko Aliro';

  @override
  String get adminDeviceAndChannelAccess => 'Aparato & Kanala Aliro';

  @override
  String get adminEnableAllDevices => 'Ebligu aliron al ĉiuj aparatoj';

  @override
  String get adminEnableAllChannels => 'Ebligu aliron al ĉiuj kanaloj';

  @override
  String get adminParentalControl => 'Gepatra kontrolo';

  @override
  String get adminMaxParentalRating => 'Maksimuma permesita aĝoklasifiko';

  @override
  String get adminMaxParentalRatingHint =>
      'Enhavo kun pli alta klasifiko estos kaŝita de ĉi tiu uzanto.';

  @override
  String get adminParentalRatingNone => 'Neniu';

  @override
  String get adminBlockUnratedItems =>
      'Bloki erojn kun neniu aŭ nerekonata klasifika informo';

  @override
  String get adminUnratedBook => 'Libroj';

  @override
  String get adminUnratedChannelContent => 'Kanaloj';

  @override
  String get adminUnratedLiveTvChannel => 'Viva televido';

  @override
  String get adminUnratedMovie => 'Filmoj';

  @override
  String get adminUnratedMusic => 'Muziko';

  @override
  String get adminUnratedTrailer => 'Antaŭfilmoj';

  @override
  String get adminUnratedSeries => 'Serioj';

  @override
  String get adminAccessSchedules => 'Alirhoraroj';

  @override
  String get adminAccessSchedulesHint =>
      'Permesi aliron nur dum la suba horaro. Aliro estas permesita la tutan tagon kiam neniu horaro estas agordita.';

  @override
  String get adminAddSchedule => 'Aldoni horaron';

  @override
  String get adminScheduleDay => 'Tago';

  @override
  String get adminScheduleStart => 'Komenco';

  @override
  String get adminScheduleEnd => 'Fino';

  @override
  String get adminDayEveryday => 'Ĉiutage';

  @override
  String get adminDayWeekday => 'Labortago';

  @override
  String get adminDayWeekend => 'Semajnfino';

  @override
  String get adminDaySunday => 'Dimanĉo';

  @override
  String get adminDayMonday => 'Lundo';

  @override
  String get adminDayTuesday => 'Mardo';

  @override
  String get adminDayWednesday => 'Merkredo';

  @override
  String get adminDayThursday => 'Ĵaŭdo';

  @override
  String get adminDayFriday => 'Vendredo';

  @override
  String get adminDaySaturday => 'Sabato';

  @override
  String get adminAllowedTags => 'Permesitaj etikedoj';

  @override
  String get adminAllowedTagsHint =>
      'Nur enhavo kun ĉi tiuj etikedoj estas montrata. Lasu malplena por permesi ĉiujn.';

  @override
  String get adminBlockedTags => 'Blokitaj etikedoj';

  @override
  String get adminBlockedTagsHint =>
      'Enhavo kun ĉi tiuj etikedoj estas kaŝita de ĉi tiu uzanto.';

  @override
  String get adminAddTag => 'Aldoni etikedon';

  @override
  String get adminEnabledDevices => 'Ebligitaj aparatoj';

  @override
  String get adminEnabledChannels => 'Ebligitaj kanaloj';

  @override
  String get adminAuthProvider => 'Aŭtentiga provizanto';

  @override
  String get adminPasswordResetProvider => 'Provizanto de pasvortrestarigo';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Maksimumaj malsukcesaj ensalutprovoj antaŭ ŝloso';

  @override
  String get adminLoginAttemptsHint =>
      'Agordu al 0 por la defaŭlto, aŭ al -1 por malŝalti ŝloson.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay-aliro';

  @override
  String get adminSyncPlayCreateAndJoin => 'Permesi krei kaj aliĝi al grupoj';

  @override
  String get adminSyncPlayJoin => 'Permesi aliĝi al grupoj';

  @override
  String get adminSyncPlayNone => 'Neniu aliro';

  @override
  String get adminContentDeletionFolders => 'Permesi forigon de enhavo el';

  @override
  String get adminResetPasswordWarning =>
      'Ĉi tio forigos la pasvorton. La uzanto povos ensaluti sen pasvorto.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Servilo resendis HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Ĉu vi certas, ke vi volas forigi $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Uzanto \"$name\" forigita';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Malsukcesis forigi uzanton: $error';
  }

  @override
  String get adminCreateApiKey => 'Kreu API-Ŝlosilon';

  @override
  String get adminAppName => 'Nomo de la aplikaĵo';

  @override
  String get adminApiKeyCreated => 'API Ŝlosilo Kreita';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Ŝlosilo kreita sukcese. La servilo ne resendis la ĵetonon. Kontrolu servilajn API-ŝlosilojn.';

  @override
  String get adminKeyCopied => 'Ŝlosilo kopiita al tondujo';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Malsukcesis krei ŝlosilon: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Ŝlosilĵetono mankas de servila respondo';

  @override
  String get adminRevokeApiKey => 'Revoki API-Ŝlosilon';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Ĉu revoki ŝlosilon por $name?';
  }

  @override
  String get adminApiKeyRevoked => 'API-ŝlosilo revokita';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Malsukcesis revoki ŝlosilon: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Malsukcesis ŝargi API-ŝlosilojn';

  @override
  String get adminApiKeysTitle => 'API-Ŝlosiloj';

  @override
  String get adminCreateKey => 'Krei Ŝlosilon';

  @override
  String get adminNoApiKeys => 'Neniuj API-ŝlosiloj trovitaj';

  @override
  String get adminUnknownApp => 'Nekonata Apo';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Ĵetono: $token\\nKreita: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Krei sekurkopion';

  @override
  String get adminBackupInclude => 'Elektu kion inkluzivi en la sekurkopio.';

  @override
  String get adminBackupDatabase => 'Datumbazo';

  @override
  String get adminBackupDatabaseAlways => 'Ĉiam inkluzivita';

  @override
  String get adminBackupMetadata => 'Metadatumoj';

  @override
  String get adminBackupSubtitles => 'Subtekstoj';

  @override
  String get adminBackupTrickplay => 'Trickplay-bildoj';

  @override
  String get adminCreatingBackup => 'Kreante sekurkopion...';

  @override
  String get adminBackupCreated => 'Rezervo kreita sukcese';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Malsukcesis krei sekurkopion: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Rezerva vojo mankas en servila respondo';

  @override
  String adminBackupManifest(String name) {
    return 'Manifesto: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Malsukcesis ŝargi manifeston: $error';
  }

  @override
  String get adminConfirmRestore => 'Konfirmu Restarigon';

  @override
  String get adminRestoringBackup => 'Restarigante sekurkopion...';

  @override
  String adminRestoreFailed(String error) {
    return 'Malsukcesis restarigi sekurkopion: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Malsukcesis ŝargi sekurkopiojn';

  @override
  String get adminCreateBackup => 'Krei Rezervon';

  @override
  String get adminNoBackups => 'Neniuj sekurkopioj trovitaj';

  @override
  String get adminViewDetails => 'Rigardu Detalojn';

  @override
  String get restore => 'Restarigi';

  @override
  String get adminLogsLoadFailed => 'Malsukcesis ŝargi servilaj protokoloj';

  @override
  String get adminNoLogFiles => 'Neniuj protokoldosieroj trovitaj';

  @override
  String get adminLogCopied => 'Registro kopiita al tondujo';

  @override
  String get adminSaveLogFile => 'Konservu protokoldosieron';

  @override
  String adminSavedTo(String path) {
    return 'Konservite al $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Malsukcesis konservi dosieron: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Malsukcesis ŝargi $fileName';
  }

  @override
  String get adminSearchInLog => 'Serĉu en protokolo';

  @override
  String get adminNoMatchingLines => 'Neniuj kongruaj linioj';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Malsukcesis ŝargi taskojn: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Neniuj planitaj taskoj trovitaj';

  @override
  String get adminNoTasksMatchFilter =>
      'Neniuj taskoj kongruas kun la nuna filtrilo';

  @override
  String adminTaskStartFailed(String error) {
    return 'Malsukcesis komenci taskon: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Malsukcesis ĉesigi taskon: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Malsukcesis ŝargi taskon: $error';
  }

  @override
  String get adminRunNow => 'Kuru Nun';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Malsukcesis forigi ellasilon: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Malsukcesis aldoni ellasilon: $error';
  }

  @override
  String get adminLastExecution => 'Lasta Ekzekuto';

  @override
  String get adminTriggers => 'Ellasiloj';

  @override
  String get adminAddTrigger => 'Aldonu ellasilon';

  @override
  String get adminNoTriggers => 'Neniu ellasilo agordita';

  @override
  String get adminTriggerType => 'Trigger Tipo';

  @override
  String get adminTimeLimit => 'Tempolimo (laŭvola)';

  @override
  String get adminNoLimit => 'Neniu limo';

  @override
  String adminHours(String hours) {
    return '$hours horo(j)';
  }

  @override
  String get adminDayOfWeek => 'Tago de semajno';

  @override
  String get adminSearchPlugins => 'Serĉu kromaĵojn...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Malsukcesis ŝanĝi kromprogramon: $error';
  }

  @override
  String get adminUninstallPlugin => 'Malinstali kromprogramon';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Ĉu vi certas, ke vi volas malinstali \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Malsukcesis malinstali kromprogramon: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Malsukcesis instali pakon: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Malsukcesis instali ĝisdatigon: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Malsukcesis ŝargi kromaĵojn: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Neniuj kromprogramoj kongruas kun via serĉo';

  @override
  String get adminNoPluginsInstalled => 'Neniuj kromprogramoj instalitaj';

  @override
  String adminInstallUpdate(String version) {
    return 'Instali ĝisdatigon (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Malsukcesis ŝargi katalogon: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Neniuj pakoj kongruas kun via serĉo';

  @override
  String get adminNoPackagesAvailable => 'Neniuj pakoj haveblaj';

  @override
  String get adminExperimentalIntegration => 'Eksperimenta Integriĝo';

  @override
  String get adminExperimentalWarning =>
      'La integriĝo de kromprogramoj ankoraŭ estas eksperimenta. Iuj agordaj paĝoj eble ne bildigas ĝuste.';

  @override
  String get continueAction => 'Daŭrigu';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" estos forigita post rekomenco de servilo';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Malsukcesis malinstali: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Ĝisdatigante \"$name\" al v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'Ne eblas malfermi agordojn: mankas aŭth-signon.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Malsukcesis ŝargi kromprogramon: $error';
  }

  @override
  String get adminPluginNotFound => 'Kromaĵo ne trovita';

  @override
  String adminPluginVersion(String version) {
    return 'Versio $version';
  }

  @override
  String get adminEnablePlugin => 'Ebligu Kromprogramon';

  @override
  String get adminPluginSettingsPage => 'Paĝo de agordoj de kromprogramoj';

  @override
  String get adminRevisionHistory => 'Historio de Revizio';

  @override
  String get adminNoChangelog => 'Neniu ŝanĝprotokolo havebla.';

  @override
  String get adminRemoveRepository => 'Forigi Deponejon';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Ĉu vi certas, ke vi volas forigi \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Malsukcesis konservi deponejojn: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Malsukcesis ŝargi deponejojn: $error';
  }

  @override
  String get adminRepositoryNameHint => 'ekz. Jellyfin Stalo';

  @override
  String get adminRepositoryUrl => 'Deponejo URL';

  @override
  String get adminAddEntry => 'Aldonu eniron';

  @override
  String get adminInvalidUrl => 'Nevalida URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Ne eblas ŝargi kromprogramojn: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Ne eblis malfermi $uri';
  }

  @override
  String get adminOpenInBrowser => 'Malfermu en Retumilo';

  @override
  String get adminOpenExternally => 'Malfermu ekstere';

  @override
  String get adminGeneralSettings => 'Ĝeneralaj Agordoj';

  @override
  String get adminServerName => 'Servilonomo';

  @override
  String get adminPreferredMetadataCountry => 'Preferata metadatuma lando';

  @override
  String get adminCachePath => 'Cache vojo';

  @override
  String get adminMetadataPath => 'Metadatuma vojo';

  @override
  String get adminLibraryScanConcurrency => 'Biblioteko skanado samtempeco';

  @override
  String get adminParallelImageEncodingLimit => 'Paralela bildo-koda limo';

  @override
  String get adminSlowResponseThreshold => 'Malrapida responda sojlo (ms)';

  @override
  String get adminBrandingSaved => 'Markaj agordoj konservitaj';

  @override
  String get adminBrandingLoadFailed => 'Malsukcesis ŝargi markajn agordojn';

  @override
  String get adminLoginDisclaimer => 'Ensalutu malgarantio';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML montrata sub la ensaluta formularo';

  @override
  String get adminCustomCss => 'Propra CSS';

  @override
  String get adminCustomCssHint => 'Propra CSS aplikita al la retinterfaco';

  @override
  String get adminEnableSplashScreen => 'Ebligu plaŭdan ekranon';

  @override
  String get adminStreamingSaved => 'Elfluaj agordoj konservitaj';

  @override
  String get adminStreamingLoadFailed => 'Malsukcesis ŝargi streaming-agordojn';

  @override
  String get adminStreamingDescription =>
      'Agordu tutmondajn fluajn bitrapidajn limojn por foraj konektoj.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Malproksima klienta bitrapida limo (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Lasu malplena aŭ 0 por senlima';

  @override
  String get adminPlaybackSaved => 'Reproduktaj agordoj konservitaj';

  @override
  String get adminPlaybackLoadFailed =>
      'Malsukcesis ŝargi reproduktajn agordojn';

  @override
  String get adminPlaybackTranscoding => 'Reproduktado / Transkodigo';

  @override
  String get adminHardwareAcceleration => 'Akcelado de aparataro';

  @override
  String get adminVaapiDevice => 'VA-API-aparato';

  @override
  String get adminEnableHardwareEncoding => 'Ebligu aparatan kodigon';

  @override
  String get adminEnableHardwareDecoding => 'Ebligu aparatan malkodigon por:';

  @override
  String get adminEncodingThreads => 'Kodi fadenojn';

  @override
  String get adminAutomatic => '0 = aŭtomata';

  @override
  String get adminTranscodingTempPath => 'Transkodiga tempvojo';

  @override
  String get adminEnableFallbackFont => 'Ebligu rezervan tiparon';

  @override
  String get adminFallbackFontPath => 'Retipara vojo';

  @override
  String get adminAllowSegmentDeletion => 'Permesu forigon de segmento';

  @override
  String get adminSegmentKeepSeconds => 'Segmento konservi (sekundoj)';

  @override
  String get adminThrottleBuffering => 'Akcelila bufro';

  @override
  String get adminTrickplaySaved => 'Trickplay-agordoj konservitaj';

  @override
  String get adminTrickplayLoadFailed => 'Malsukcesis ŝargi Trickplay-agordojn';

  @override
  String get adminEnableHardwareAcceleration => 'Ebligu aparatan akcelon';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Ebligu eltiron de nur ŝlosila kadro';

  @override
  String get adminKeyFrameSubtitle => 'Pli rapida sed pli malalta precizeco';

  @override
  String get adminScanBehavior => 'Skanado konduto';

  @override
  String get adminProcessPriority => 'Proceza prioritato';

  @override
  String get adminImageSettings => 'Bildaj Agordoj';

  @override
  String get adminIntervalMs => 'Intervalo (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Kiom ofte kapti kadrojn';

  @override
  String get adminWidthResolutions => 'Larĝrezolucioj';

  @override
  String get adminTileWidth => 'Kahelo larĝa';

  @override
  String get adminTileHeight => 'Kahela alteco';

  @override
  String get adminQualitySubtitle =>
      'Pli malaltaj valoroj = pli bona kvalito, pli grandaj dosieroj';

  @override
  String get adminProcessThreads => 'Procezi fadenojn';

  @override
  String get adminResumeSaved => 'Rekomencu agordojn konservitajn';

  @override
  String get adminResumeLoadFailed => 'Malsukcesis ŝargi rekomencajn agordojn';

  @override
  String get adminResumeDescription =>
      'Agordu kiam enhavo devus esti markita kiel parte ludita aŭ plene ludita.';

  @override
  String get adminMinResumePercentage => 'Minimuma resumprocento';

  @override
  String get adminMinResumeSubtitle =>
      'Enhavo devas esti ludita preter ĉi tiu procento por konservi progreson';

  @override
  String get adminMaxResumePercentage => 'Maksimuma resuma procento';

  @override
  String get adminMaxResumeSubtitle =>
      'Enhavo estas konsiderata plene ludita post ĉi tiu procento';

  @override
  String get adminMinResumeDuration => 'Minimuma vivdaŭro (sekundoj)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Eroj pli mallongaj ol ĉi tio ne estas rekomenceblaj';

  @override
  String get audiobooks => 'Aŭdlibroj';

  @override
  String get adminMinAudiobookResume => 'Minimuma aŭdlibro-rekomenca procento';

  @override
  String get adminMaxAudiobookResume => 'Maksimuma aŭdlibro-rekomencprocento';

  @override
  String get adminNetworkingSaved =>
      'Retaj agordoj konservitaj. Eble necesas rekomenco de servilo.';

  @override
  String get adminNetworkingLoadFailed =>
      'Malsukcesis ŝargi interretajn agordojn';

  @override
  String get adminNetworkingWarning =>
      'Ŝanĝoj al interkonektaj agordoj eble postulas rekomencon de servilo.';

  @override
  String get adminEnableRemoteAccess => 'Ebligu foran aliron';

  @override
  String get ports => 'Havenoj';

  @override
  String get adminHttpPort => 'HTTP-haveno';

  @override
  String get adminHttpsPort => 'HTTPS-haveno';

  @override
  String get adminPublicHttpsPort => 'Publika HTTPS-haveno';

  @override
  String get adminBaseUrl => 'Baza URL';

  @override
  String get adminBaseUrlHint => 'ekz. /jellyfin';

  @override
  String get https => 'HW Accel';

  @override
  String get adminEnableHttps => 'Ebligu HTTPS';

  @override
  String get adminLocalNetwork => 'Loka Reto';

  @override
  String get adminLocalNetworkAddresses => 'Lokaj retaj adresoj';

  @override
  String get adminKnownProxies => 'Konataj prokuriloj';

  @override
  String get adminRemoteIpFilter => 'Fora IP-Filtrilo';

  @override
  String get adminRemoteIpFilterEntries => 'Fora IP-filtrilo';

  @override
  String get adminCertificatePath => 'Vojo de atestilo';

  @override
  String get whitelist => 'Blanka listo';

  @override
  String get blacklist => 'Nigra listo';

  @override
  String get notSet => 'Ne fiksita';

  @override
  String get adminMetadataSaved => 'Metadatumoj konservitaj';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Malsukcesis ŝargi metadatenojn: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Malsukcesis konservi metadatenojn: $error';
  }

  @override
  String get adminRefreshMetadata => 'Refreŝigi Metadatumojn';

  @override
  String get recursive => 'Rekursiva';

  @override
  String get adminReplaceAllMetadata => 'Anstataŭigi ĉiujn metadatumojn';

  @override
  String get adminReplaceAllImages => 'Anstataŭigu ĉiujn bildojn';

  @override
  String get adminMetadataRefreshRequested => 'Refreŝigo de metadatumoj petis';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Malsukcesis refreŝigi metadatenojn: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Neniuj foraj kongruoj trovitaj';

  @override
  String get adminRemoteResults => 'Foraj Rezultoj';

  @override
  String get adminRemoteMetadataApplied => 'Foraj metadatenoj aplikitaj';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Fora serĉo malsukcesis: $error';
  }

  @override
  String get adminUpdateContentType => 'Ĝisdatigu Enhavan Tipon';

  @override
  String get adminContentType => 'Enhavo tipo';

  @override
  String get adminContentTypeUpdated => 'Enhavo-tipo ĝisdatigita';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Malsukcesis ĝisdatigi enhavtipon: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Malsukcesis ŝargi metadatuman redaktilon';

  @override
  String get adminNoPeopleEntries => 'Neniuj enskriboj de homoj';

  @override
  String get adminNoExternalIds => 'Neniuj eksteraj identigiloj haveblaj';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType bildo ĝisdatigita';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Malsukcesis elŝuti bildon: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Nesubtenata bildformato';

  @override
  String get adminImageReadFailed => 'Malsukcesis legi elektitan bildon';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType bildo alŝutita';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Malsukcesis alŝuti bildon: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Forigu $imageType bildon';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType bildo forigita';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Malsukcesis forigi bildon: $error';
  }

  @override
  String get adminAllProviders => 'Ĉiuj provizantoj';

  @override
  String get adminNoRemoteImages => 'Neniuj malproksimaj bildoj trovitaj';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Malkovro de agordiloj malsukcesis: $error';
  }

  @override
  String get adminAddTuner => 'Aldonu Agordilon';

  @override
  String get adminEditTuner => 'Redakti agordilon';

  @override
  String get adminTunerTypeM3u => 'M3U-agordilo';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Dosiero aŭ URL';

  @override
  String get adminTunerIpAddress => 'IP-adreso de la agordilo';

  @override
  String get adminTunerFriendlyName => 'Amika nomo';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Limo de samtempaj konektoj';

  @override
  String get adminTunerCountHelp =>
      'La maksimuma nombro da fluoj kiujn la agordilo permesas samtempe. Agordu al 0 por senlima.';

  @override
  String get adminTunerFallbackBitrate => 'Rezerva maksimuma elsenda bitrapido';

  @override
  String get adminTunerImportFavoritesOnly => 'Importi nur ŝatatajn kanalojn';

  @override
  String get adminTunerAllowHwTranscoding => 'Permesi aparataran transkodadon';

  @override
  String get adminTunerAllowFmp4 => 'Permesi fMP4-transkodan ujon';

  @override
  String get adminTunerAllowStreamSharing => 'Permesi fludividon';

  @override
  String get adminTunerEnableStreamLooping => 'Ebligi fluripetadon';

  @override
  String get adminTunerIgnoreDts => 'Ignori DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Legi enigon je la denaska kadrofrekvenco';

  @override
  String get adminEditProvider => 'Redakti provizanton';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Dosiero aŭ URL';

  @override
  String get adminXmltvMoviePrefix => 'Filmoprefikso';

  @override
  String get adminXmltvMovieCategories => 'Filmkategorioj';

  @override
  String get adminXmltvCategoriesHelp =>
      'Apartigu plurajn kategoriojn per vertikala streko.';

  @override
  String get adminXmltvKidsCategories => 'Infankategorioj';

  @override
  String get adminXmltvNewsCategories => 'Novaĵkategorioj';

  @override
  String get adminXmltvSportsCategories => 'Sportkategorioj';

  @override
  String get adminSdUsername => 'Uzantnomo';

  @override
  String get adminSdPassword => 'Pasvorto';

  @override
  String get adminSdCountry => 'Lando';

  @override
  String get adminSdCountrySelect => 'Elektu landon';

  @override
  String get adminSdPostalCode => 'Poŝtkodo';

  @override
  String get adminSdGetListings => 'Akiri listojn';

  @override
  String get adminSdListings => 'Listoj';

  @override
  String get adminEnableAllTuners => 'Ebligi ĉiujn agordilojn';

  @override
  String get adminTunerType => 'Tuner Tipo';

  @override
  String get adminTunerAdded => 'Tuner aldonis';

  @override
  String adminTunerAddFailed(String error) {
    return 'Malsukcesis aldoni agordilon: $error';
  }

  @override
  String get adminAddGuideProvider => 'Aldonu Gvidprovizanton';

  @override
  String get adminProviderType => 'Tipo de provizanto';

  @override
  String get adminProviderAdded => 'Provizanto aldonis';

  @override
  String adminProviderAddFailed(String error) {
    return 'Malsukcesis aldoni provizanton: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Malsukcesis forigi agordilon: $error';
  }

  @override
  String get adminTunerResetRequested => 'Agordilo estas petita';

  @override
  String adminTunerResetFailed(String error) {
    return 'Malsukcesis restarigi agordilon: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Ĉi tiu agordiltipo ne subtenas restarigon.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Malsukcesis forigi provizanton: $error';
  }

  @override
  String get adminRecordingSettings => 'Registradaj Agordoj';

  @override
  String get adminPrePadding => 'Antaŭplenigo (minutoj)';

  @override
  String get adminPostPadding => 'Postplenigo (minutoj)';

  @override
  String get adminRecordingPath => 'Vojo de registrado';

  @override
  String get adminSeriesRecordingPath => 'Seria registra vojo';

  @override
  String get adminMovieRecordingPath => 'Vojo de filmregistrado';

  @override
  String get adminGuideDays => 'Tagoj da programdatumoj';

  @override
  String get adminGuideDaysAuto => 'Aŭtomata';

  @override
  String adminGuideDaysValue(int days) {
    return '$days tagoj';
  }

  @override
  String get adminRecordingPostProcessor => 'Vojo de posttrakta aplikaĵo';

  @override
  String get adminRecordingPostProcessorArgs => 'Argumentoj de posttraktilo';

  @override
  String get adminSaveRecordingNfo => 'Konservi NFO-metadatumojn de registrado';

  @override
  String get adminSaveRecordingImages => 'Konservi bildojn de registrado';

  @override
  String get adminLiveTvSectionTiming => 'Tempigo';

  @override
  String get adminLiveTvSectionPaths => 'Registradvojoj';

  @override
  String get adminLiveTvSectionPostProcessing => 'Posttraktado';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Programdatumoj: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'Registradaj agordoj konservitaj';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Malsukcesis konservi agordojn: $error';
  }

  @override
  String get adminSetChannelMappings => 'Agordu Kanalajn Mapojn';

  @override
  String get adminMappingJson => 'Mapado de JSON';

  @override
  String get adminMappingJsonHint => 'Ekzemplo: mapadoj JSON utila ŝarĝo';

  @override
  String get adminChannelMappingsUpdated => 'Kanalaj mapadoj ĝisdatigitaj';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Malsukcesis ĝisdatigi mapadojn: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Malsukcesis ŝargi administradon de Live TV';

  @override
  String get adminTunerDevices => 'Agordaj aparatoj';

  @override
  String get adminNoTunerHosts => 'Neniuj agordaj gastigantoj agordis';

  @override
  String get adminGuideProviders => 'Gvidprovizantoj';

  @override
  String get adminRefreshGuideData => 'Refreŝigi programdatumojn';

  @override
  String get adminGuideRefreshStarted =>
      'Refreŝigo de programdatumoj komenciĝis';

  @override
  String get adminGuideRefreshUnavailable =>
      'Tasko de programrefreŝigo ne estas disponebla sur ĉi tiu servilo.';

  @override
  String get adminAddProvider => 'Aldoni Provizanto';

  @override
  String get adminNoListingProviders => 'Neniuj listigitaj provizantoj agordis';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Registradvojo: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Seria vojo: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Antaŭplenigo: $minutes min';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Postplenigo: $minutes min';
  }

  @override
  String get adminTunerDiscovery => 'Malkovro de agordiloj';

  @override
  String get adminChannelMappings => 'Kanalaj Mapoj';

  @override
  String get adminNoDiscoveredTuners => 'Ankoraŭ neniuj malkovritaj agordiloj';

  @override
  String get adminSettingsSaved => 'Agordoj konservitaj';

  @override
  String get adminBackupsNotAvailable =>
      'Sekurkopioj ne estas disponeblaj en ĉi tiu servila konstruo.';

  @override
  String get adminRestoreWarning1 =>
      'Restarigo anstataŭigos ĈIUJN nunajn servildatumojn per la rezervaj datumoj.';

  @override
  String get adminRestoreWarning2 =>
      'Nunaj servilaj agordoj, uzantoj kaj bibliotekaj datumoj estos anstataŭitaj.';

  @override
  String get adminRestoreWarning3 => 'La servilo rekomencos post restarigo.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Ĉu restarigi sekurkopion $name nun?';
  }

  @override
  String get adminRestoreRequested =>
      'Restarigo petita. Servila rekomenco povas malkonekti ĉi tiun seancon.';

  @override
  String get adminBackupsTitle => 'Rezervoj';

  @override
  String get adminUnknownDate => 'Nekonata dato';

  @override
  String get adminUnnamedBackup => 'Nenomita Rezervo';

  @override
  String get adminLiveTvNotAvailable =>
      'Viva TV-administrado ne disponeblas en ĉi tiu servila konstruo.';

  @override
  String get adminLiveTvTitle => 'Live TV Administrado';

  @override
  String get adminApply => 'Apliki';

  @override
  String get adminNotSet => 'Ne fiksita';

  @override
  String get adminReset => 'Restarigi';

  @override
  String get adminLogsTitle => 'Servilaj Registroj';

  @override
  String get adminLogsNewestFirst => 'Plej Nova Unue';

  @override
  String get adminLogsOldestFirst => 'Plej malnova Unue';

  @override
  String get adminLogsJustNow => 'Ĝuste nun';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'antaŭ ${minutes}m';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'antaŭ ${hours}h';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d antaŭ';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Malsukcesis ŝargi $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count kongruas';
  }

  @override
  String get adminLogViewerNoMatches => 'Neniuj kongruaj linioj';

  @override
  String get adminMetadataEditorTitle => 'Redaktilo de metadatumoj';

  @override
  String get adminMetadataIdentify => 'Identigi';

  @override
  String get adminMetadataType => 'Tajpu';

  @override
  String get adminMetadataDetails => 'Detaloj';

  @override
  String get adminMetadataExternalIds => 'Eksteraj identigiloj';

  @override
  String get adminMetadataImages => 'Bildoj';

  @override
  String get adminMetadataFieldTitle => 'Titolo';

  @override
  String get adminMetadataFieldSortTitle => 'Ordigi titolon';

  @override
  String get adminMetadataFieldOriginalTitle => 'Originala titolo';

  @override
  String get adminMetadataFieldPremiereDate => 'Premiera dato (JJAA-MM-JJ)';

  @override
  String get adminMetadataFieldEndDate => 'Findato (JJAA-MM-JJ)';

  @override
  String get adminMetadataFieldProductionYear => 'Jaro de produktado';

  @override
  String get adminMetadataFieldOfficialRating => 'Oficiala takso';

  @override
  String get adminMetadataFieldCommunityRating => 'Komunuma takso';

  @override
  String get adminMetadataFieldCriticRating => 'Kritika takso';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Slogano';

  @override
  String get adminMetadataFieldOverview => 'Superrigardo';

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
  String get adminMetadataGenres => 'Ĝenroj';

  @override
  String get adminMetadataTags => 'Etikedoj';

  @override
  String get adminMetadataStudios => 'Studioj';

  @override
  String get adminMetadataPeople => 'Homoj';

  @override
  String get adminMetadataAddGenre => 'Aldonu ĝenron';

  @override
  String get adminMetadataAddTag => 'Aldonu etikedon';

  @override
  String get adminMetadataAddStudio => 'Aldonu studion';

  @override
  String get adminMetadataAddPerson => 'Aldoni Personon';

  @override
  String get adminMetadataEditPerson => 'Redakti Person';

  @override
  String get adminMetadataRole => 'Rolo';

  @override
  String get adminMetadataImagePrimary => 'Primara';

  @override
  String get adminMetadataImageBackdrop => 'Fono';

  @override
  String get adminMetadataImageLogo => 'Emblemo';

  @override
  String get adminMetadataImageBanner => 'Standardo';

  @override
  String get adminMetadataImageThumb => 'Dikfingro';

  @override
  String get adminMetadataRecursive => 'Rekursiva';

  @override
  String get adminMetadataProvider => 'Provizanto';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType bildo ĝisdatigita';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType bildo alŝutita';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType bildo forigita';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Malsukcesis elŝuti bildon: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Malsukcesis legi elektitan bildon';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Malsukcesis alŝuti bildon: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Forigu $imageType bildon';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Ĉi tio forigas la nunan bildon de la ero.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Malsukcesis forigi bildon: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Elektu $imageType bildon';
  }

  @override
  String get adminMetadataUpload => 'Alŝutu';

  @override
  String get adminMetadataUpdate => 'Ĝisdatigo';

  @override
  String get adminMetadataRemoteImage => 'Fora bildo';

  @override
  String get adminPluginsInstalled => 'Instalita';

  @override
  String get adminPluginsCatalog => 'Katalogo';

  @override
  String get adminPluginsActive => 'Aktiva';

  @override
  String get adminPluginsRestart => 'Rekomencu';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Neniuj kromprogramoj kongruas kun via serĉo';

  @override
  String get adminPluginsNoneInstalled => 'Neniuj kromprogramoj instalitaj';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Disponebla ĝisdatigo: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Ĝisdatigo disponebla';

  @override
  String get adminPluginsPendingRemoval => 'Atendante forigon post rekomenco';

  @override
  String get adminPluginsChangesPending => 'Ŝanĝoj atendante rekomencon';

  @override
  String get adminPluginsEnable => 'Ebligu';

  @override
  String get adminPluginsDisable => 'Malebligu';

  @override
  String get adminPluginsInstallUpdate => 'Instalu ĝisdatigon';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Instali ĝisdatigon (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Neniuj pakoj kongruas kun via serĉo';

  @override
  String get adminPluginsCatalogEmpty => 'Neniuj pakoj haveblaj';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" estas instalita...';
  }

  @override
  String get adminPluginDetailExperimental => 'Eksperimenta Integriĝo';

  @override
  String get adminPluginDetailExperimentalContent =>
      'La integriĝo de kromprogramoj ankoraŭ estas eksperimenta. Iuj kampoj aŭ aranĝoj eble ankoraŭ ne korekte bildigas.';

  @override
  String get adminPluginDetailToggle404 =>
      'Malsukcesis ŝanĝi aldonaĵon. La servilo ne povis trovi ĉi tiun kromprogramon. Provu refreŝigi kromaĵojn, poste reprovu.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Malsukcesis ŝanĝi aldonaĵon. Bonvolu kontroli servilojn por detaloj.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Agordoj';
  }

  @override
  String get adminPluginDetailDetails => 'Detaloj';

  @override
  String get adminPluginDetailDeveloper => 'Ellaboranto';

  @override
  String get adminPluginDetailRepository => 'Deponejo';

  @override
  String get adminPluginDetailBundled => 'Pakigita';

  @override
  String get adminPluginDetailEnablePlugin => 'Ebligu Kromprogramon';

  @override
  String get adminPluginDetailRestartRequired =>
      'Rekomenco de servilo estas necesa por ke ŝanĝoj efektiviĝu.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Ĉi tiu kromaĵo estos forigita post rekomenco de la servilo.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Ĉi tiu kromaĵo misfunkciis kaj eble ne funkcias ĝuste.';

  @override
  String get adminPluginDetailNotSupported =>
      'Ĉi tiu kromaĵo ne estas subtenata de la nuna servila versio.';

  @override
  String get adminPluginDetailSuperseded =>
      'Ĉi tiu kromaĵo estis anstataŭita de pli nova versio.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Malsukcesis ŝargi deponejojn: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Forigi Deponejon';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Ĉu vi certas, ke vi volas forigi \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Forigi';

  @override
  String adminReposSaveFailed(String error) {
    return 'Malsukcesis konservi deponejojn: $error';
  }

  @override
  String get adminReposEmpty => 'Neniuj deponejoj agordis';

  @override
  String get adminReposEmptySubtitle =>
      'Aldonu deponejon por foliumi disponeblajn kromaĵojn';

  @override
  String get adminReposUnnamed => '(nenomita)';

  @override
  String get adminReposEditTitle => 'Redakti Deponejon';

  @override
  String get adminReposAddTitle => 'Aldonu Deponejon';

  @override
  String get adminReposUrl => 'Deponejo URL';

  @override
  String get adminReposNameHint => 'ekz. Jellyfin Stalo';

  @override
  String get adminPluginSettingsInvalidUrl => 'Nevalida URL';

  @override
  String get adminGeneralSettingsTitle => 'Ĝeneralaj Agordoj';

  @override
  String get adminGeneralMetadataLanguage => 'Preferata metadatuma lingvo';

  @override
  String get adminGeneralMetadataLanguageHint => 'ekz. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Preferata metadatuma lando';

  @override
  String get adminGeneralMetadataCountryHint => 'ekz. Usono, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Biblioteko skanado samtempeco';

  @override
  String get adminGeneralImageEncodingLimit => 'Paralela bildo-koda limo';

  @override
  String get adminUnknownError => 'Nekonata eraro';

  @override
  String get adminBrowse => 'Foliumi';

  @override
  String get adminCloseBrowser => 'Fermu retumilon';

  @override
  String get adminNetworkingTitle => 'Retoj';

  @override
  String get adminNetworkingRestartWarning =>
      'Ŝanĝoj al interkonektaj agordoj eble postulas rekomencon de servilo.';

  @override
  String get adminNetworkingRemoteAccess => 'Ebligu foran aliron';

  @override
  String get adminNetworkingPorts => 'Havenoj';

  @override
  String get adminNetworkingHttpPort => 'HTTP-haveno';

  @override
  String get adminNetworkingHttpsPort => 'HTTPS-haveno';

  @override
  String get adminNetworkingEnableHttps => 'Ebligu HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Loka Reto';

  @override
  String get adminNetworkingLocalAddresses => 'Lokaj retaj adresoj';

  @override
  String get adminNetworkingAddressHint => 'ekz. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Konataj prokuriloj';

  @override
  String get adminNetworkingProxyHint => 'ekz. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Blanka listo';

  @override
  String get adminNetworkingBlacklist => 'Nigra listo';

  @override
  String get adminNetworkingAddEntry => 'Aldonu eniron';

  @override
  String get adminBrandingTitle => 'Markado';

  @override
  String get adminBrandingLoginDisclaimer => 'Ensalutu malgarantio';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML montrata sub la ensaluta formularo';

  @override
  String get adminBrandingCustomCss => 'Propra CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Propra CSS aplikita al la retinterfaco';

  @override
  String get adminBrandingEnableSplash => 'Ebligu plaŭdan ekranon';

  @override
  String get adminBrandingSplashUpload => 'Alŝuti bildon';

  @override
  String get adminBrandingSplashUploaded => 'Ekranŝprucaĵo ĝisdatigita';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Malsukcesis alŝuti ekranŝprucaĵon';

  @override
  String get adminBrandingSplashDeleted => 'Ekranŝprucaĵo forigita';

  @override
  String get adminBrandingNoSplash => 'Neniu propra ekranŝprucaĵo';

  @override
  String get adminPlaybackHwAccel => 'Aparataro Akcelo';

  @override
  String get adminPlaybackHwAccelLabel => 'Akcelado de aparataro';

  @override
  String get adminPlaybackEnableHwEncoding => 'Ebligu aparatan kodigon';

  @override
  String get adminPlaybackEnableHwDecoding => 'Ebligu aparatan malkodigon por:';

  @override
  String get adminPlaybackQsvDevice => 'QSV-aparato';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Ebligi plibonigitan NVDEC-dekodilon';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Preferi la denaskan aparataran dekodilon de la sistemo';

  @override
  String get adminPlaybackColorDepth => 'Kolorprofundo de aparatara dekodado';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bita HEVC-dekodado';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bita VP9-dekodado';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-bita dekodado';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-bita dekodado';

  @override
  String get adminPlaybackHwEncodingSection => 'Aparatara kodado';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Permesi HEVC-kodadon';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Permesi AV1-kodadon';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Ebligi Intel malaltenergian H.264-kodilon';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Ebligi Intel malaltenergian HEVC-kodilon';

  @override
  String get adminPlaybackToneMapping => 'Tonmapado';

  @override
  String get adminPlaybackEnableTonemapping => 'Ebligi tonmapadon';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Ebligi VPP-tonmapadon';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Ebligi VideoToolbox-tonmapadon';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algoritmo de tonmapado';

  @override
  String get adminPlaybackTonemappingMode => 'Reĝimo de tonmapado';

  @override
  String get adminPlaybackTonemappingRange => 'Amplekso de tonmapado';

  @override
  String get adminPlaybackTonemappingDesat => 'Malsaturigo de tonmapado';

  @override
  String get adminPlaybackTonemappingPeak => 'Pinto de tonmapado';

  @override
  String get adminPlaybackTonemappingParam => 'Parametro de tonmapado';

  @override
  String get adminPlaybackVppTonemappingBrightness => 'Heleco de VPP-tonmapado';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Kontrasto de VPP-tonmapado';

  @override
  String get adminPlaybackPresetsQuality => 'Antaŭagordoj kaj kvalito';

  @override
  String get adminPlaybackEncoderPreset => 'Antaŭagordo de kodilo';

  @override
  String get adminPlaybackH264Crf => 'H.264-koda CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC)-koda CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Metodo de malenteksado';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Duobligi la kadrofrekvencon dum malenteksado';

  @override
  String get adminPlaybackAudioSection => 'Aŭdio';

  @override
  String get adminPlaybackEnableAudioVbr => 'Ebligi aŭdian VBR-kodadon';

  @override
  String get adminPlaybackDownmixBoost => 'Plifortigo de aŭdia downmix';

  @override
  String get adminPlaybackDownmixAlgorithm =>
      'Algoritmo de stereofonia downmix';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Maksimuma grandeco de miksvico';

  @override
  String get adminPlaybackAutoOption => 'Aŭtomata';

  @override
  String get adminPlaybackEncoding => 'Kodigado';

  @override
  String get adminPlaybackEncodingThreads => 'Kodi fadenojn';

  @override
  String get adminPlaybackFallbackFont => 'Ebligu rezervan tiparon';

  @override
  String get adminPlaybackFallbackFontPath => 'Retipara vojo';

  @override
  String get adminPlaybackStreaming => 'Elsendfluado';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Aŭdlibroj';

  @override
  String get adminResumeMinAudiobookPct =>
      'Minimuma aŭdlibro-rekomenca procento';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Maksimuma aŭdlibro-rekomencprocento';

  @override
  String get adminStreamingBitrateLimit =>
      'Malproksima klienta bitrapida limo (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'Lasu malplena aŭ 0 por senlima';

  @override
  String get adminTrickplayHwAccel => 'Ebligu aparatan akcelon';

  @override
  String get adminTrickplayHwEncoding => 'Ebligu aparatan kodigon';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Ebligu eltiron de nur ŝlosila kadro';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Pli rapida sed pli malalta precizeco';

  @override
  String get adminTrickplayNonBlocking => 'Ne-Blokado';

  @override
  String get adminTrickplayBlocking => 'Blokado';

  @override
  String get adminTrickplayPriorityHigh => 'Alta';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Super Normala';

  @override
  String get adminTrickplayPriorityNormal => 'Normala';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Sub Normala';

  @override
  String get adminTrickplayPriorityIdle => 'Senlabore';

  @override
  String get adminTrickplayImageSettings => 'Bildaj Agordoj';

  @override
  String get adminTrickplayInterval => 'Intervalo (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Kiom ofte kapti kadrojn';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Komo-separataj pikselaj larĝoj (ekz. 320)';

  @override
  String get adminTrickplayQuality => 'Kvalito';

  @override
  String get adminTrickplayQScale => 'Kvalita skalo';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Pli malaltaj valoroj = pli bona kvalito, pli grandaj dosieroj';

  @override
  String get adminTrickplayJpegQuality => 'JPEG-kvalito';

  @override
  String get adminTrickplayProcessing => 'Prilaborado';

  @override
  String get adminTasksEmpty => 'Neniuj planitaj taskoj trovitaj';

  @override
  String get adminTasksNoFilterMatch =>
      'Neniuj taskoj kongruas kun la nuna filtrilo';

  @override
  String get adminTaskCancelling => 'Nuligo...';

  @override
  String get adminTaskRunning => 'Kurante...';

  @override
  String get adminTaskNeverRun => 'Neniam kuru';

  @override
  String get adminTaskStop => 'Haltigi';

  @override
  String get adminRunningTasks => 'Aktivaj taskoj';

  @override
  String get adminTaskRun => 'Kuru';

  @override
  String get adminTaskDetailLastExecution => 'Lasta Ekzekuto';

  @override
  String get adminTaskDetailStarted => 'Komencis';

  @override
  String get adminTaskDetailEnded => 'Finiĝis';

  @override
  String get adminTaskDetailDuration => 'Daŭro';

  @override
  String get adminTaskDetailErrorLabel => 'Eraro:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Ĉiutage ĉe $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Ĉiu $day ĉe $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Ĉiu $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'Dum aplikaĵo ekfunkciigas';

  @override
  String get adminTaskTriggerTypeDaily => 'Ĉiutage';

  @override
  String get adminTaskTriggerTypeWeekly => 'Ĉiusemajne';

  @override
  String get adminTaskTriggerTypeInterval => 'Je intervalo';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervalo';

  @override
  String get adminTaskTriggerEveryHour => 'Ĉiuhore';

  @override
  String get adminTaskTriggerEvery6Hours => 'Ĉiujn 6 horojn';

  @override
  String get adminTaskTriggerEvery12Hours => 'Ĉiujn 12 horojn';

  @override
  String get adminTaskTriggerEvery24Hours => 'Ĉiujn 24 horojn';

  @override
  String get adminTaskTriggerEvery2Days => 'Ĉiujn 2 tagojn';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count horoj',
      one: '1 horo',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Tempo';

  @override
  String get adminTaskTriggerNoLimit => 'Neniu limo';

  @override
  String get adminActivityJustNow => 'Ĝuste nun';

  @override
  String get adminActivityLastHour => 'Lasta horo';

  @override
  String get adminActivityToday => 'Hodiaŭ';

  @override
  String get adminActivityYesterday => 'Hieraŭ';

  @override
  String get adminActivityOlder => 'Pli maljuna';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d antaŭ';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'antaŭ ${hours}h';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'antaŭ ${minutes}m';
  }

  @override
  String get adminActivityNow => 'nun';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '${hours}h';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '${days}t';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'Agordu trickplay bildgeneracion por serĉi antaŭrigardajn bildetojn.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Publika HTTPS-haveno';

  @override
  String get adminNetworkingBaseUrl => 'Baza URL';

  @override
  String get adminNetworkingBaseUrlHint => 'ekz. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Publika HTTP-pordo';

  @override
  String get adminNetworkingRequireHttps => 'Postuli HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Alidirekti ĉiujn forajn petojn al HTTPS. Havas neniun efikon se la servilo ne havas validan atestilon.';

  @override
  String get adminNetworkingCertPassword => 'Pasvorto de atestilo';

  @override
  String get adminNetworkingIpSettings => 'IP-agordoj';

  @override
  String get adminNetworkingEnableIpv4 => 'Ebligi IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Ebligi IPv6';

  @override
  String get adminNetworkingAutoDiscovery => 'Ebligi aŭtomatan pordomapadon';

  @override
  String get adminNetworkingLocalSubnets => 'LAN-retoj';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Listo de IP-adresoj aŭ CIDR-subretoj, apartigitaj per komo aŭ linio, traktataj kiel estantaj en la loka reto.';

  @override
  String get adminNetworkingPublishedUris => 'Publikigitaj servilaj URI-oj';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Mapi subreton aŭ adreson al publikigita URL, ekz. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Vojo de atestilo';

  @override
  String get adminNetworkingRemoteIpFilter => 'Fora IP-Filtrilo';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Fora IP-filtrilo';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API-aparato';

  @override
  String get adminPlaybackAutomatic => '0 = aŭtomata';

  @override
  String get adminPlaybackTranscodeTempPath => 'Transkodiga tempvojo';

  @override
  String get adminPlaybackSegmentDeletion => 'Permesu forigon de segmento';

  @override
  String get adminPlaybackSegmentKeep => 'Segmento konservi (sekundoj)';

  @override
  String get adminPlaybackThrottleBuffering => 'Akcelila bufro';

  @override
  String get adminPlaybackThrottleDelay => 'Bremsa prokrasto (sekundoj)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Permesi ekstraktadon de subtekstoj dum ludado';

  @override
  String get adminResumeMinPct => 'Minimuma resumprocento';

  @override
  String get adminResumeMinPctSubtitle =>
      'Enhavo devas esti ludita preter ĉi tiu procento por konservi progreson';

  @override
  String get adminResumeMaxPct => 'Maksimuma resuma procento';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Enhavo estas konsiderata plene ludita post ĉi tiu procento';

  @override
  String get adminResumeMinDuration => 'Minimuma vivdaŭro (sekundoj)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Eroj pli mallongaj ol ĉi tio ne estas rekomenceblaj';

  @override
  String get adminTrickplayScanBehavior => 'Skanado konduto';

  @override
  String get adminTrickplayProcessPriority => 'Proceza prioritato';

  @override
  String get adminTrickplayTileWidth => 'Kahelo larĝa';

  @override
  String get adminTrickplayTileHeight => 'Kahela alteco';

  @override
  String get adminTrickplayProcessThreads => 'Procezi fadenojn';

  @override
  String get adminTrickplayWidthResolutions => 'Larĝrezolucioj';

  @override
  String get adminMetadataDefault => 'Defaŭlte';

  @override
  String get adminMetadataContentTypeUpdated => 'Enhavo-tipo ĝisdatigita';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Malsukcesis ĝisdatigi enhavtipon: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Malrapida responda sojlo (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Ebligi avertojn pri malrapida respondo';

  @override
  String get adminGeneralQuickConnect => 'Ebligi Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Servilo';

  @override
  String get adminGeneralSectionMetadata => 'Metadatumoj';

  @override
  String get adminGeneralSectionPaths => 'Vojoj';

  @override
  String get adminGeneralSectionPerformance => 'Rendimento';

  @override
  String get adminGeneralCachePath => 'Cache vojo';

  @override
  String get adminGeneralMetadataPath => 'Metadatuma vojo';

  @override
  String get adminGeneralServerName => 'Servilonomo';

  @override
  String get adminGeneralDisplayLanguage => 'Preferata montrolingvo';

  @override
  String get adminSettingsLoadFailed => 'Malsukcesis ŝargi agordojn';

  @override
  String get adminDiscover => 'Malkovru';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Malsukcesis ĝisdatigi mapadojn: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Tempolimo: $duration';
  }

  @override
  String get folders => 'Dosierujoj';

  @override
  String get libraries => 'Bibliotekoj';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay malŝaltita';

  @override
  String get syncPlayDisabledMessage =>
      'Ebligu SyncPlay en Agordoj por uzi sinkronigitan reproduktadon.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Servilo nesubtenata';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay postulas Jellyfin-servilon. La nuna servilo ne subtenas ĝin.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Grupo';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay grupo';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# partoprenantoj',
      one: '# partoprenanto',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignoru atendu';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Ne teni la grupon dum ĉi tiu aparato bufras';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Daŭrigu loke sen atendi malrapidajn membrojn';

  @override
  String get syncPlayRepeat => 'Ripeti';

  @override
  String get syncPlayRepeatOne => 'Unu';

  @override
  String get syncPlayShuffleModeShuffled => 'Miksita';

  @override
  String get syncPlayShuffleModeSorted => 'Ordigita';

  @override
  String get syncPlaySyncCurrentQueue => 'Sinkronigi nunan reproduktan vicon';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Anstataŭigu la grupvicon kun tio, kio ludas loke';

  @override
  String get syncPlayLeaveGroup => 'Forlasu grupon';

  @override
  String get syncPlayGroupQueue => 'Grupo vico';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Ero $index';
  }

  @override
  String get syncPlayPlayNow => 'Ludu nun';

  @override
  String get syncPlayCreateNewGroup => 'Kreu novan grupon';

  @override
  String get syncPlayGroupName => 'Grupnomo';

  @override
  String get syncPlayDefaultGroupName => 'Mia SyncPlay Grupo';

  @override
  String get syncPlayCreateGroup => 'Krei grupon';

  @override
  String get syncPlayAvailableGroups => 'Disponeblaj grupoj';

  @override
  String get syncPlayNoGroupsAvailable => 'Neniuj grupoj disponeblaj';

  @override
  String get syncPlayJoinGroupQuestion => 'Ĉu aliĝi al SyncPlay-grupo?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Aliĝi al SyncPlay-grupo povas anstataŭigi vian nunan reproduktan vicon. Ĉu daŭrigi?';

  @override
  String get syncPlayJoin => 'Aliĝu';

  @override
  String get syncPlayStateIdle => 'Senlabore';

  @override
  String get syncPlayStateWaiting => 'Atendante';

  @override
  String get syncPlayStatePaused => 'Paŭzita';

  @override
  String get syncPlayStatePlaying => 'Ludante';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName aliĝis al SyncPlay grupo';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName forlasis SyncPlay grupon';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay-aliro malakceptita';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Vi ne havas aliron al unu aŭ pluraj eroj en ĉi tiu SyncPlay-grupo. Petu al la grupposedanto kontroli bibliotekajn permesojn aŭ elekti alian vicon.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Sinkronigante reproduktadon al $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Voĉa serĉo ne disponeblas.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Ĉi tiu video ne ekis';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Ĉi tiu Dolby Vision-video ne ekis en ĉi tiu aparato. Ĉu reprovi per versio farita por ĉi tiu aparato?';

  @override
  String get retryWithTranscode => 'Ludi kongruan version';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Ne Subtenata';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Ĉi tiu aparato ne povas rekte montri Dolby Vision. Ludu ĝin anstataŭe en HDR10, aŭ ludu version faritan por ĉi tiu aparato.';

  @override
  String get rememberMyChoice => 'Memoru mian elekton';

  @override
  String get playHdr10Fallback => 'Ludu HDR10-riparon';

  @override
  String get requestTranscode => 'Ludi kongruan version';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# vicoj malkovritaj',
      one: '# vico malkovrita',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Vidu Ĉion';

  @override
  String get noItems => 'Neniuj eroj';

  @override
  String get switchUser => 'Ŝanĝi Uzanton';

  @override
  String get remoteControl => 'Teleregilo';

  @override
  String get mediaBarLoading => 'Ŝarĝante amaskomunikila trinkejo...';

  @override
  String get mediaBarError => 'Media trinkejo malsukcesis ŝargi';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Konektita al la interreto, sed la nuna servilo ne disponeblas.';

  @override
  String get offlineNoInternet =>
      'Vi estas eksterrete. Nur elŝutita enhavo disponeblas.';

  @override
  String get offlineFileNotAvailable => 'Dosiero ne havebla';

  @override
  String get offlineSwitchServer => 'Ŝanĝi Servilon';

  @override
  String get offlineSavedMedia => 'Savita Amaskomunikilaro';

  @override
  String get offlineBannerTitle => 'Vi estas eksterrete';

  @override
  String get offlineBannerSubtitle => 'Montrante viajn elŝutojn';

  @override
  String get offlineBannerAction => 'Elŝutoj';

  @override
  String get serverUnreachableBannerTitle => 'Ne eblas atingi vian servilon';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Ludante el elŝutoj ĝis ĝi revenos';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Fora Reproduktado';

  @override
  String castControlFailed(String error) {
    return 'Giskontrolo malsukcesis: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Kontroloj';
  }

  @override
  String get castDeviceVolume => 'Aparato Volumo';

  @override
  String get castVolumeUnavailable => 'Nedisponebla';

  @override
  String castStopKind(String kind) {
    return 'Ĉesu $kind';
  }

  @override
  String get audioLabel => 'Aŭdio';

  @override
  String get subtitlesLabel => 'Subtekstoj';

  @override
  String get pinConfirmTitle => 'Konfirmu PIN';

  @override
  String get pinSetTitle => 'Agordu PIN';

  @override
  String get pinEnterTitle => 'Enigu PIN';

  @override
  String get pinReenterToConfirm => 'Reenigu vian PIN por konfirmi';

  @override
  String pinEnterNDigit(int length) {
    return 'Enigu $length-ciferan PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Enigu vian $length-ciferan PIN';
  }

  @override
  String get pinIncorrect => 'Malĝusta PIN';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'PIN-oj ne kongruas';

  @override
  String get pinForgot => 'Ĉu vi forgesis PIN?';

  @override
  String get pinClear => 'Vakigi';

  @override
  String get pinBackspace => 'Retropaŝo';

  @override
  String get quickConnectAuthorized => 'Peto de Quick Connect rajtigita.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Kodo de Quick Connect estas nevalida aŭ eksvalidiĝinta.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect ne estas subtenata sur ĉi tiu servilo.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Malsukcesis rajtigi Quick Connect-kodon.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect estas malŝaltita sur ĉi tiu servilo.';

  @override
  String get quickConnectForbidden =>
      'Via konto ne povas rajtigi ĉi tiun peton de Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Kodo de Quick Connect ne estis trovita. Provu novan kodon.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect malsukcesis: $message';
  }

  @override
  String get quickConnectEnterCode => 'Enigu kodon';

  @override
  String get quickConnectAuthorize => 'Rajtigi';

  @override
  String remoteCommandFailed(String error) {
    return 'Komando malsukcesis: $error';
  }

  @override
  String get remoteControlTitle => 'Teleregilo';

  @override
  String get remoteFailedToLoadSessions => 'Malsukcesis ŝargi kunsidojn';

  @override
  String get remoteNoSessions => 'Neniuj kontroleblaj kunsidoj';

  @override
  String get remoteStartPlayback => 'Komencu reproduktadon sur alia aparato';

  @override
  String get unknownUser => 'Nekonata';

  @override
  String get unknownItem => 'Nekonata';

  @override
  String get remoteNothingPlaying => 'Nenio ludas en ĉi tiu sesio';

  @override
  String get castingStarted => 'Ĵetado komenciĝis sur elektita aparato';

  @override
  String castingFailed(String error) {
    return 'Malsukcesis komenci gisi: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices => 'Neniuj foraj reproduktaj aparatoj haveblaj.';

  @override
  String get noRemoteDevicesIos =>
      'Neniuj foraj reproduktaj aparatoj haveblaj.\n\nEn iOS, AirPlay-celoj povas esti neatingeblaj en la simulilo.';

  @override
  String get trackActionPlayNext => 'Ludu Poste';

  @override
  String get trackActionAddToQueue => 'Aldoni al Vico';

  @override
  String get trackActionAddToPlaylist => 'Aldoni al Ludlisto';

  @override
  String get trackActionCancelDownload => 'Nuligi Elŝuton';

  @override
  String get trackActionDeleteFromPlaylist => 'Forigi el Ludlisto';

  @override
  String get trackActionMoveUp => 'Movu Supren';

  @override
  String get trackActionMoveDown => 'Movu Malsupren';

  @override
  String get trackActionRemoveFromFavorites => 'Forigi el Favoritoj';

  @override
  String get trackActionAddToFavorites => 'Aldoni al Favoritoj';

  @override
  String get trackActionGoToAlbum => 'Iru al Albumo';

  @override
  String get trackActionGoToArtist => 'Iru al Artisto';

  @override
  String trackActionDownloading(String name) {
    return 'Elŝutante $name...';
  }

  @override
  String get trackActionDeletedFile => 'Forigita elŝutita dosiero';

  @override
  String get trackActionDeleteFileFailed =>
      'Ne eblis forigi elŝutitan dosieron';

  @override
  String get shuffleBy => 'Miksi Per';

  @override
  String get shuffleSelectLibrary => 'Elektu Bibliotekon';

  @override
  String get shuffleSelectGenre => 'Elektu Ĝenron';

  @override
  String get shuffleLibrary => 'Biblioteko';

  @override
  String get shuffleGenre => 'Ĝenro';

  @override
  String get shuffleNoLibraries => 'Neniuj kongruaj bibliotekoj haveblaj.';

  @override
  String get shuffleNoGenres =>
      'Neniuj ĝenroj trovitaj por ĉi tiu miksa reĝimo.';

  @override
  String get posterDisplayTitle => 'Montru';

  @override
  String get posterImageType => 'Bilda Tipo';

  @override
  String get imageTypePoster => 'Afiŝo';

  @override
  String get imageTypeThumbnail => 'Bildeto';

  @override
  String get imageTypeBanner => 'Standardo';

  @override
  String get playlistAddFailed => 'Malsukcesis aldoni al ludlisto';

  @override
  String get playlistCreateFailed => 'Malsukcesis krei ludliston';

  @override
  String get playlistNew => 'Nova Ludlisto';

  @override
  String get playlistCreate => 'Krei';

  @override
  String get playlistCreateNew => 'Krei Novan Ludliston';

  @override
  String get playlistNoneFound => 'Neniuj ludlistoj trovitaj';

  @override
  String get addToPlaylist => 'Aldoni al Ludlisto';

  @override
  String get lyricsNotAvailable => 'Neniu kantoteksto haveblaj';

  @override
  String get upNext => 'Sekva';

  @override
  String get playNext => 'Ludu Poste';

  @override
  String get stillWatchingContent =>
      'La reprodukto estas paŭzita. Ĉu vi ankoraŭ rigardas?';

  @override
  String get stillWatchingStop => 'Haltigi';

  @override
  String get stillWatchingContinue => 'Daŭrigu';

  @override
  String skipSegment(String segment) {
    return 'Preterpasi $segment';
  }

  @override
  String get liveTv => 'Viva televido';

  @override
  String get continueWatchingAndNextUp => 'Daŭrigu Rigardi kaj Poste';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Elŝutante $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Elŝutante $fileName';
  }

  @override
  String get nextEpisode => 'Sekva Epizodo';

  @override
  String get moreFromThisSeason => 'Pli De Ĉi tiu Sezono';

  @override
  String get playerTooltipPlaybackSpeed => 'Rapido de reprodukto';

  @override
  String get playerTooltipCastControls => 'Rolitaj kontroloj';

  @override
  String get playerTooltipPlaybackQuality => 'Bitrapido';

  @override
  String get playerTooltipEnterFullscreen => 'Enigu plenan ekranon';

  @override
  String get playerTooltipExitFullscreen => 'Eliru plenekranan';

  @override
  String get playerTooltipFloatOnTop => 'Flosu supre';

  @override
  String get playerTooltipExitFloatOnTop => 'Malebligu flosilon supre';

  @override
  String get playerTooltipLockLandscape => 'Ŝlosu pejzaĝon';

  @override
  String get playerTooltipUnlockOrientation => 'Permesu rotacion';

  @override
  String get playerTooltipPrevious => 'Antaŭa';

  @override
  String get playerTooltipSeekBack => 'Serĉu reen';

  @override
  String get playerTooltipSeekForward => 'Serĉu antaŭen';

  @override
  String get contextMenuMarkWatched => 'Marki kiel Rigardita';

  @override
  String get contextMenuMarkUnwatched => 'Marki kiel Nerigardita';

  @override
  String get contextMenuAddToFavorites => 'Aldoni al Favoritoj';

  @override
  String get contextMenuRemoveFromFavorites => 'Forigi el Favoritoj';

  @override
  String get contextMenuGoToSeries => 'Iru al Serio';

  @override
  String get contextMenuHideFromContinueWatching => 'Kaŝi el Daŭre Rigardi';

  @override
  String get contextMenuHideFromNextUp => 'Kaŝi el Sekva';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Aldoni al kolekto';

  @override
  String get settingsAdministrationSubtitle =>
      'Aliru la servilan administradan panelon';

  @override
  String get settingsAccountSecurity => 'Konto kaj Sekureco';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Aŭtentigo, PIN-kodo kaj gepatra kontrolo';

  @override
  String get settingsPersonalization => 'Personigo';

  @override
  String get settingsPersonalizationSubtitle =>
      'Temo, navigado, hejmaj vicoj kaj bibliotekvidebleco';

  @override
  String get settingsDynamicContent => 'Dinamika Enhavo';

  @override
  String get settingsDynamicContentSubtitle =>
      'Media Trinkejo kaj vidaj supermetaĵoj';

  @override
  String get settingsPlaybackSyncplay => 'Reproduktado & SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Aŭdio/video agordoj, subtekstoj, elŝutoj, kaj SyncPlay kontroloj';

  @override
  String get settingsIntegrationsSubtitle =>
      'Sinkronigo de agordoj, Malkovru, taksoj kaj pli';

  @override
  String get settingsAboutSubtitle => 'App-versio, juraj informoj kaj kreditoj';

  @override
  String get settingsAuthenticationSection => 'AUTENTICO';

  @override
  String get settingsSortServersBy => 'Ordigi Servilojn Laŭ';

  @override
  String get settingsLastUsed => 'Laste Uzita';

  @override
  String get settingsAlphabetical => 'Alfabeta';

  @override
  String get settingsConnectionSection => 'KONEKTO';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Permesi memsubskribitajn atestilojn';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Fidi servilojn uzantajn memsubskribitajn aŭ privat-CA TLS-atestilojn. Ebligu nur por serviloj kiujn vi regas. Ĉi tio malŝaltas atestilvalidigon por ĉiuj konektoj.';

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
  String get settingsPrivacyAndSafetySection => 'PRIVATECO & SEKURECO';

  @override
  String get settingsBlockedRatings => 'Blokitaj Taksoj';

  @override
  String get settingsGeneralStyle => 'Ĝenerala Stilo';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Temaj akĉentoj, fonoj, spektitaj indikiloj kaj temomuziko';

  @override
  String get settingsDetailsScreen => 'Detala ekrano';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Stilo, fona malfokusigo kaj langeta konduto';

  @override
  String get settingsHomePage => 'Hejmpaĝo';

  @override
  String get settingsHomePageSubtitle =>
      'Sekcioj, bildspecoj, supermetaĵoj kaj amaskomunikilaj antaŭrigardoj';

  @override
  String get settingsLibrariesSubtitle =>
      'Biblioteko videbleco, dosierujo vido, kaj plur-servila konduto';

  @override
  String get settingsTwentyFourHourClock => '24-Hora Horloĝo';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Uzu 24-horan formatadon kie ajn la horloĝo montriĝas';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Montru la miksbutonon en la navigadbreto';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Montru la ĝenrojn-butonon en la navigadbreto';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Montru la plej ŝatatajn butonon en la navigadbreto';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Montru la butonon de bibliotekoj en la navigadbreto';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Montri la butonon de Malkovru en la navigbreto';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Ĉiam montri tekstajn etikedojn en la supra navigbreto';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Ŝaltu hejmpaĝan videblecon per biblioteko. Rekomencu Moon TV por ke ŝanĝoj efektiviĝu.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Media Trinkejo & Lokaj Antaŭrigardoj';

  @override
  String get settingsVisualOverlays => 'Vidaj Supermetaĵoj';

  @override
  String get settingsSeasonalSurprise => 'Sezona Surprizo';

  @override
  String get settingsMetadataAndRatings => 'Metadatumoj kaj Taksoj';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase funkciigas servilflankajn integriĝojn inkluzive de kromaj taksaj fontoj, petoj per Malkovru kaj sinkronigitaj preferoj.';

  @override
  String get settingsOfflineDownloads => 'Senkonektaj Elŝutoj';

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
  String get settingsHigh => 'Alta';

  @override
  String get settingsLow => 'Malalta';

  @override
  String get settingsCustomPath => 'Propra Vojo';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Enigu la vojon de elŝuta dosierujo';

  @override
  String get settingsConcurrentDownloads => 'Samtempaj Elŝutoj';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maksimuma nombro da eroj por elŝuti samtempe.';

  @override
  String get settingsAppInfo => 'INFORMOJ DE APLIKAĴO';

  @override
  String get settingsJoinDiscord => 'Aliĝu al Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Babilu kun la komunumo';

  @override
  String get settingsJoinTheDiscord => 'Aliĝu al la Discord';

  @override
  String get settingsSupportMoonfin => 'Subtenu Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle => 'Donacu kafon al la programisto';

  @override
  String get settingsLegal => 'LEGALE';

  @override
  String get settingsLicenses => 'Licencoj';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Malfermfontaj licencaj avizoj';

  @override
  String get settingsPrivacyPolicy => 'Privateca Politiko';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Kiel Moon TV pritraktas viajn datumojn';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Kontrolu ĝisdatigojn';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Kontrolu la plej novan eldonon de Moon TV';

  @override
  String get settingsPoweredByFlutter => 'Funkciigita de Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# licencavizoj',
      one: '# licencavizo',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Miksi Enhavan Tipon Filtrilon';

  @override
  String get settingsVideoPlaybackPreferences => 'Preferoj de Videoludado';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Kerna videomotoro kaj streaming-kvalitaj agordoj';

  @override
  String get settingsAudioPreferences => 'Sonaj Preferoj';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Sondaj spuroj, prilaborado kaj trapasaj elektoj';

  @override
  String get settingsAutomationAndQueue => 'Aŭtomatigo & Vico';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Aŭtomatigita reproduktado kaj sinsekvo';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Kvalito de elŝutoj, limoj de konservado kaj grandeco de vosto';

  @override
  String get settingsSyncplaySubtitle =>
      'Sinkroniga logiko por grupaj kunsidoj';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Specialaj ludantaj trajtoj. Uzu singarde, ĉar iuj opcioj povas kaŭzi problemojn pri reprodukto';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Ĉu preterpasi enkondukojn kaj aliajn?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Antaŭnombrado de aŭdvida segmento';

  @override
  String get settingsProgressBar => 'Progresbreto';

  @override
  String get settingsTimer => 'Tempigilo';

  @override
  String get settingsBoth => 'Ambaŭ';

  @override
  String get settingsNone => 'Neniu';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Prompta Uzanto';

  @override
  String get settingsSkip => 'Saltu';

  @override
  String get settingsDoNothing => 'Faru Nenion';

  @override
  String get settingsMaxBitrateDescription =>
      'Limigu la fluan bitrapidecon. Ĉio super ĝi estos konvertita por konveni.';

  @override
  String get settingsMaxResolutionDescription =>
      'Limigu la maksimuman rezolucion, kiun la ludilo petos. Ĉio kun pli alta rezolucio estos konvertita malsupren al ĝi.';

  @override
  String get settingsPlayerZoomDescription =>
      'Kiel video devus esti skalita por konveni la ekranon.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Ludmotoro (Androida televido)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Elektu la defaŭltan reproduktan motoron ĉe Android TV-aparatoj. Ŝanĝoj validas por la sekva reprodukta sesio.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (rekomendita)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (heredaĵo)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Refalo';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Konduto por Dolby Vision-titoloj sur aparatoj sen Dolby Vision-malkodado.';

  @override
  String get settingsAskEachTime => 'Demandu ĉiufoje';

  @override
  String get settingsPreferHdr10Fallback => 'Preferu HDR10-riparon';

  @override
  String get settingsPreferServerTranscode => 'Preferi kongruan version';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 Rekta Ludado';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Kontrolas ĉu Dolby Vision-profilo 7 plibonig-tavolaj fluoj devus direkti ludadon.';

  @override
  String get settingsAutoAftkrtEnabled => 'Aŭtomata (AFTKRT ebligita)';

  @override
  String get settingsEnabledOnThisDevice => 'Ebligita sur ĉi tiu aparato';

  @override
  String get settingsDisabledPreferTranscode =>
      'Malŝaltita (preferas transkodon)';

  @override
  String get settingsResumeRewindDescription =>
      'Kiam oni rekomencas la reproduktadon (de Daŭrigi Rigardadon aŭ paĝon pri amaskomunikilaro), kiom da sekundoj estu rebobenitaj?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Kiam oni rekomencas la reproduktadon post premado de la paŭzobutono, kiom da sekundoj estu rebobenitaj?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Kiom da sekundoj por salti reen post premado de la rebobenbutono.';

  @override
  String get settingsOneSecond => '1 sekundo';

  @override
  String get settingsThreeSeconds => '3 sekundoj';

  @override
  String get settingsFortyFiveSeconds => '45 sekundoj';

  @override
  String get settingsSixtySeconds => '60 sekundoj';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Kiom da sekundoj salti antaŭen post premado de la rapida antaŭen-butono.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 al ekstera malĉifrilo';

  @override
  String get settingsCinemaMode => 'Kina Reĝimo';

  @override
  String get settingsCinemaModeSubtitle =>
      'Ludu antaŭfilmojn/antaŭrulojn antaŭ ĉefa funkcio';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Plilongigita montras plenan karton kun epizoda arto kaj priskribo. Minimumo montras kompaktan retronombradon. Malŝaltita tute kaŝas la promptilon.';

  @override
  String get settingsShort => 'Mallonga';

  @override
  String get settingsLong => 'Longe';

  @override
  String get settingsVeryLong => 'Tre Longa';

  @override
  String get settingsVideoStartDelay => 'Video Komenco Prokrasto';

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
  String get settingsLiveTvDirect => 'Viva Televido Rekta';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Ebligu rektan ludadon por Live TV';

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
  String get settingsOpenGroups => 'Malfermu Grupojn';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Kreu, aliĝu aŭ administru grupojn de SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Ebligita';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Ebligu funkciojn por gruprigardado';

  @override
  String get settingsSyncplayButton => 'SyncPlay Butono';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Montru la butonon SyncPlay sur la navigadbreto';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Altnivela Korekto';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Ebligu fajnan sinkronigan logikon';

  @override
  String get settingsSyncplaySyncCorrection => 'Sinkronigi Korekton';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Aŭtomate ĝustigu reproduktadon por resti sinkronigita';

  @override
  String get settingsSyncplaySpeedToSync => 'Rapido por Sinkronigi';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Uzu reproduktadrapidecon por sinkronigi';

  @override
  String get settingsSyncplaySkipToSync => 'Saltu al Sinkronigi';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Uzu serĉadon por sinkronigi';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Minimuma Rapida Prokrasto';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Maksimuma Rapida Prokrasto';

  @override
  String get settingsSyncplaySpeedDuration => 'Rapida Daŭro';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Minimuma Skip Prokrasto';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Ekstra Offset';

  @override
  String get onNow => 'Sur Nun';

  @override
  String get collections => 'Kolektoj';

  @override
  String get lastPlayed => 'Laste Ludita';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Plej nova $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Lastatempe eldonita $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Aŭtomate Ludo Sekva Epizodo';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Aŭtomate ludu la sekvan epizodon kiam disponebla.';

  @override
  String get skipSilenceTitle => 'Saltu silenton';

  @override
  String get skipSilenceSubtitle =>
      'Aŭtomate preterlasu silentajn aŭdsegmentojn kiam subtenata de la fluo.';

  @override
  String get allowExternalAudioEffectsTitle => 'Permesu eksterajn sonefikojn';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Permesu al aplikaĵoj de ekvalizilo kaj efektoj (ekz. Wavelet) alligi al Media3 reproduktaj sesioj.';

  @override
  String get disableTunnelingTitle => 'Malebligu tuneladon';

  @override
  String get disableTunnelingSubtitle =>
      'Devigi ne-tunelitan reproduktadon. Utila sur aparatoj kun tunelaj audio/video malkontinuecoj.';

  @override
  String get enableTunnelingTitle => 'Ebligi tunuladon';

  @override
  String get enableTunnelingSubtitle =>
      'Altnivela. Direktas aŭdion kaj videon tra kunligita aparatara vojo. Malŝaltita defaŭlte ĉar ĝi kaŭzas aŭdiajn/videajn interrompojn sur kelkaj aparatoj.';

  @override
  String get mapDolbyVisionP7Title => 'Mapu Dolby Vision profilon 7 al HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Ludu Dolby Vision profilon 7 fluojn kiel HDR10-kongrua HEVC sur ne-DV-aparatoj.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Uzu enigitajn subtitolojn';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Apliki kolorojn, tiparojn kaj poziciigon enigitan en la subtitolon. Malebligu uzi viajn subtitolajn stilpreferojn anstataŭe.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Uzu enkorpigitajn subtitolaj tiparoj';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Apliku tipargrandajn sugestojn enkonstruitajn en la subtitola trako. Malebligu uzi la subtitolon de viaj stilaj preferoj.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Montri aŭdvidajn detalojn';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Montri detalojn de la elektita ero ĉe la supro de bibliotekaj paĝoj.';

  @override
  String get hideBackdropsInLibraries => 'Ĉu kaŝi fonbildojn dum foliumado?';

  @override
  String get useDetailedSubHeadings => 'Uzu Detalaj Sub-Titoloj';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Montru detalan aŭ minimuman subvicon sur Bibliotekaj paĝoj.';

  @override
  String get savedThemesDeleteDialogTitle => 'Ĉu forigi konservitan temon?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Ĉu forigi \"$themeName\" el ĉi tiu aparatkaŝmemoro?';
  }

  @override
  String get themeStore => 'Temvendejo';

  @override
  String get themeStoreSubtitle => 'Foliumi kaj konservi komunumajn temojn';

  @override
  String get themeStoreDescription =>
      'Konservu temon por uzi ĝin kiel viajn aliajn konservitajn temojn.';

  @override
  String get themeStoreEmpty => 'Neniuj temoj estas disponeblaj nun.';

  @override
  String get themeStoreLoadFailed =>
      'Ne eblis ŝargi la Temvendejon. Kontrolu vian konekton kaj reprovu.';

  @override
  String get themeStoreSave => 'Konservi';

  @override
  String get themeStoreSaveAndApply => 'Konservi kaj apliki';

  @override
  String get themeStoreSaved => 'Konservita';

  @override
  String get themeStoreInvalidMessage => 'Ĉi tiu temo ne povis esti ŝargita.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Konservis \"$themeName\".';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Forigita \"$themeName\" de ĉi tiu aparato.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Ne eblis forigi \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Konservitaj temoj';

  @override
  String get savedThemesDescription =>
      'Ĉi tiuj estas temoj elŝutitaj de la nuna servilo. Forigo forigas nur ĉi tiun lokan kopion.';

  @override
  String get savedThemesEmpty =>
      'Neniuj konservitaj temoj estis trovitaj por ĉi tiu servilo.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Nuntempe aktiva';
  }

  @override
  String get savedThemesDeleteTooltip => 'Forigu konservitan temon';

  @override
  String get savedThemesManageSubtitle =>
      'Administru la temojn elŝutitajn al ĉi tiu aparato';

  @override
  String get themeEditor => 'Temo-Redaktilo';

  @override
  String get themeEditorSubtitle =>
      'Malfermu la Moonfin Temo-Redaktilon en via retumilo';

  @override
  String get homeScreen => 'Hejma Ekrano';

  @override
  String get bottomBar => 'Malsupra Trinkejo';

  @override
  String get homeRowsStyleClassic => 'Klasika';

  @override
  String get homeRowsStyleModern => 'Moderna';

  @override
  String get homeRowsSection => 'Hejmaj Vicoj';

  @override
  String get homeRowDisplay => 'Montro de hejmaj vicoj';

  @override
  String get homeRowSections => 'Sekcioj de hejmaj vicoj';

  @override
  String get homeRowToggles => 'Ŝaltiloj de hejmaj vicoj';

  @override
  String get homeRowTogglesSubtitle =>
      'Ebligi aŭ malŝalti bibliotek-bazitajn kategoriojn de hejmaj vicoj';

  @override
  String get homeRowTogglesDescription =>
      'Ebligu la sekvajn ŝaltilojn por montri la vicojn en Hejmaj Sekcioj.';

  @override
  String get rowsType => 'Vicoj Tipo';

  @override
  String get rowsTypeDescription =>
      'Klasika konservas po-vican bildspecon kaj informan tegmenton. Modernaj uzoj portret-al-fono vicoj.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Montru Favoritajn Vicojn';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Montru Ŝatatajn Filmojn, Seriojn kaj aliajn ŝatatajn vicojn en Hejmaj Sekcioj.';

  @override
  String get favoritesRowSorting => 'Ŝtata Ordigo de Vico';

  @override
  String get favoritesRowSortingDescription =>
      'Ordigu la Vicojn de Ŝtatatoj laŭ dato de aldonita, eldondato, alfabete kaj pli.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Vidigu Kolektoj Vicoj';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Montru vicojn de Kolektoj en Hejmaj Sekcioj.';

  @override
  String get collectionsRowSorting => 'Kolektoj Vico Ordigo';

  @override
  String get collectionsRowSortingDescription =>
      'Ordigi la vicojn de Kolektoj laŭ dato de aldonita, eldondato, alfabete kaj pli.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Montru Ĝenrojn Vicoj';

  @override
  String get displayGenresRowsSubtitle =>
      'Montru Ĝenrajn vicojn en Hejmaj Sekcioj.';

  @override
  String get genresRowSorting => 'Ĝenroj Vico Ordigo';

  @override
  String get genresRowSortingDescription =>
      'Ordigu Ĝenrajn vicojn laŭ dato de aldonita, eldondato, alfabete kaj pli.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Ĝenroj Vico Eroj';

  @override
  String get genresRowItemsDescription =>
      'Montru Filmojn, Seriojn aŭ ambaŭ en Ĝenraj vicoj.';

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
  String get displayPlaylistsRows => 'Montri vicojn de ludlistoj';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Montri vicojn de ludlistoj en Hejmaj Sekcioj.';

  @override
  String get playlistsRowSorting => 'Ordigo de vicoj de ludlistoj';

  @override
  String get playlistsRowSortingDescription =>
      'Ordigi vicojn de ludlistoj laŭ aldondato, eldondato, alfabete kaj pli.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Montri aŭdiajn vicojn';

  @override
  String get displayAudioRowsSubtitle =>
      'Montri aŭdiajn vicojn en Hejmaj Sekcioj.';

  @override
  String get audioRowsSorting => 'Ordigo de aŭdiaj vicoj';

  @override
  String get audioRowsSortingDescription =>
      'Ordigi aŭdiajn vicojn laŭ aldondato, eldondato, alfabete kaj pli.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Aŭdiaj ludlistoj';

  @override
  String get appearance => 'Aspekto';

  @override
  String get layout => 'Aranĝo';

  @override
  String get theme => 'Temo';

  @override
  String get keyboard => 'Klavaro';

  @override
  String get navButtons => 'Butonoj';

  @override
  String get rendering => 'Bildigado';

  @override
  String get mpvConfiguration => 'MPV-agordo';

  @override
  String get cardSize => 'Karto Grandeco';

  @override
  String get externalPlayerApp => 'Ekstera ludanta aplikaĵo';

  @override
  String get externalPlayerAppDescription =>
      'Agordu eksteran ludilon por ebligi la eblon ludi per longa premo';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Montru aplikan elektilon kiam reproduktado komenciĝas.';

  @override
  String get loadingInstalledPlayers => 'Ŝargante instalitajn ludantojn...';

  @override
  String get connection => 'Konekto';

  @override
  String get audioTranscodeTarget => 'Aŭdio Transkoda Celo';

  @override
  String get passthrough => 'Trapaso';

  @override
  String get supportedOnThisDevice => 'Subtenata sur ĉi tiu aparato';

  @override
  String get notSupportedOnThisDevice => 'Ne Subtenata sur ĉi tiu aparato';

  @override
  String get mediaPlayerBehavior => 'Media Player Konduto';

  @override
  String get playbackEnhancements => 'Plibonigoj de Ludado';

  @override
  String get alwaysOn => 'Ĉiam ŝaltita.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Anstataŭigi Skip Outro per Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Montru la kovraĵon Sekva Supre anstataŭ la butonon Saltu Outro.';

  @override
  String get playerRouting => 'Ludanta Vokado';

  @override
  String get preferSoftwareDecoders => 'Preferas programajn malĉifrilojn';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Uzu FFmpeg (audio) kaj libgav1 (AV1) antaŭ aparataj malĉifriloj. Malebligu se HDMI-aŭdio-transpaso rompas.';

  @override
  String get useExternalPlayer => 'Uzu eksteran ludilon';

  @override
  String get useExternalPlayerSubtitle =>
      'Malfermu videoludadon en via elektita ekstera programo en Android TV.';

  @override
  String get automaticQueuing => 'Aŭtomata Vidovico';

  @override
  String get preferSdhSubtitles => 'Preferu SDH-subtekstojn';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Priorigu SDH/CC-subtitolojn dum aŭtomata elekto.';

  @override
  String get webDiagnostics => 'Reta diagnozo';

  @override
  String get webDiagnosticsTitle => 'Moon TV Reteja Diagnozo';

  @override
  String get webDiagnosticsIntro =>
      'Uzu ĉi tiun paĝon por diagnozi problemojn pri retumila konektebleco (CORS, miksita enhavo kaj malkovraj agordoj).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Detektita Miksenhava Fiasko';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Detektita CORS/Preflight Fiasko';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV detektis HTTPS-paĝon provantan voki HTTP-servilan URL. Retumiloj blokas ĉi tiun peton antaŭ ol ĝi atingas vian servilon.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV detektis fiaskon de peto-nivela foliumilo, kiu estas kutime kaŭzita de mankantaj CORS aŭ antaŭflugaj kaplinioj sur la amaskomunikila servilo.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Cela URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detalo: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Nuna Rultempa Kunteksto';

  @override
  String get webDiagnosticsOrigin => 'Origino';

  @override
  String get webDiagnosticsScheme => 'Skemo';

  @override
  String get webDiagnosticsPluginMode => 'Kromprogramo-Reĝimo';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC-Skanado';

  @override
  String get webDiagnosticsForcedServerUrl => 'Devigita Servilo URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Defaŭlta Servila URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'Malkovra Prokura URL';

  @override
  String get notConfigured => 'ne agordita';

  @override
  String get webDiagnosticsMixedContent => 'Miksita Enhavo';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Ĉi tiu paĝo estas ŝarĝita per HTTPS, sed unu aŭ pluraj agorditaj URL-oj estas HTTP. Retumiloj blokas HTTPS-paĝojn de voki HTTP-APIojn.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Ripari: servu vian amaskomunikilaron aŭ prokuran finpunkton per HTTPS, aŭ ŝarĝu Moon TV per HTTP nur en fidindaj lokaj retoj.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Neniu evidenta miksenhava agordo detektita de nunaj rultempaj agordoj.';

  @override
  String get webDiagnosticsCorsChecklist => 'Kontrollisto de CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Permesu la retumilon originon en Aliro-Kontrolo-Allow-Origino.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Inkluzivi Rajtigon, X-Emby-Ratorigo, kaj X-Emby-Token en Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Ekspozi Enhavo-Gamoj kaj Akceptu-Gamoj por streaming kaj serĉi konduton.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Resendu 204 al OPCIOJ antaŭflugpetoj.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Ekzempla Kapa Fragmento (nginx-stila)';

  @override
  String get note => 'Notu';

  @override
  String get webDiagnosticsNonWebNote =>
      'Ĉi tiu diagnoza vojo estas destinita por TTT-konstruaĵoj. Se vi vidas ĉi tion sur alia platformo, ĉi tiuj ĉekoj eble ne aplikiĝas.';

  @override
  String get backToServerSelect => 'Reen Al Servilo Elektu';

  @override
  String get signOutAllUsers => 'Elsaluti Ĉiuj Uzantoj';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Mikrofonpermeso estas konstante malakceptita. Ebligu ĝin en sistemaj agordoj.';

  @override
  String get voiceSearchPermissionRequired =>
      'Mikrofona permeso estas bezonata por voĉa serĉo.';

  @override
  String get voiceSearchNoMatch => 'Ne kaptis tion. Provu denove.';

  @override
  String get voiceSearchNoSpeechDetected => 'Neniu parolado detektita.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofono eraro.';

  @override
  String get voiceSearchNeedsInternet => 'Voĉa serĉo bezonas interreton.';

  @override
  String get voiceSearchServiceBusy =>
      'Voĉa servo estas okupata. Provu denove.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Mikrofonpermeso estas konstante malakceptita.';

  @override
  String get microphonePermissionDenied =>
      'Mikrofonpermeso estas malakceptita.';

  @override
  String get speechRecognitionUnavailable =>
      'Parola rekono ne disponeblas en ĉi tiu aparato.';

  @override
  String get openIosRoutePicker => 'Malfermu iOS-itineran elektilon';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay itinero-elektilo ne estas disponebla en ĉi tiu aparato.';

  @override
  String get videos => 'Videoj';

  @override
  String get trailers => 'Antaŭfilmoj';

  @override
  String get programs => 'Programoj';

  @override
  String get songs => 'Kantoj';

  @override
  String get photoAlbums => 'Fotoalbumoj';

  @override
  String get photos => 'Fotoj';

  @override
  String get people => 'Homoj';

  @override
  String get recentlyReleasedEpisodes => 'Lastatempe Eldonitaj Epizodoj';

  @override
  String get watchAgain => 'Spektu Denove';

  @override
  String get guestAppearances => 'Gastaj Aperoj';

  @override
  String get appearancesSeerr => 'Aperoj';

  @override
  String get crewContributionsSeerr => 'Kontribuoj de teamo';

  @override
  String get watchWithGroup => 'Rigardu kun grupo';

  @override
  String get errors => 'Eraroj';

  @override
  String get warnings => 'Avertoj';

  @override
  String get disk => 'Disko';

  @override
  String get openInBrowser => 'Malfermu en Retumilo';

  @override
  String get embeddedBrowserNotAvailable =>
      'Enigita retumilo ne haveblas sur ĉi tiu platformo.';

  @override
  String get adminRestartServerConfirmation =>
      'Ĉu vi certas, ke vi volas rekomenci la servilon?';

  @override
  String get adminShutdownServerConfirmation =>
      'Ĉu vi certas, ke vi volas malŝalti la servilon? Vi devos rekomenci ĝin permane.';

  @override
  String get internal => 'Interna';

  @override
  String get idle => 'Senlabore';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Neniuj uzantoj trovitaj';

  @override
  String get adminNoUsersMatchSearch => 'Neniuj uzantoj kongruas kun via serĉo';

  @override
  String get adminNoDevicesFound => 'Neniuj aparatoj trovitaj';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Neniuj aparatoj kongruas kun la nunaj filtriloj';

  @override
  String get passwordSet => 'Pasvorto fiksita';

  @override
  String get noPasswordConfigured => 'Neniu pasvorto agordita';

  @override
  String get remoteAccess => 'Fora Aliro';

  @override
  String get localOnly => 'Loka Nur';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Malsukcesis ŝargi amaskomunikilaran analizon';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Kombinita analizo tra ĉiuj amaskomunikilaj bibliotekoj.';

  @override
  String get analyticsTopArtists => 'Plej bonaj Artistoj';

  @override
  String get analyticsTopAuthors => 'Ĉefaj Aŭtoroj';

  @override
  String get analyticsTopContributors => 'Ĉefaj Kontribuantoj';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bibliotekoj',
      one: '1 Biblioteko',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Neniuj indeksitaj amaskomunikiloj ankoraŭ disponeblas por ĉi tiu elekto.';

  @override
  String get analyticsLibraryDetails => 'Biblioteko Detaloj';

  @override
  String get analyticsLibraryBreakdown => 'Bibliotekrompo';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Neniuj bibliotekoj estas haveblaj.';

  @override
  String get adminServerAdministrationTitle => 'Servila Administrado';

  @override
  String get adminServerPathData => 'Datumoj';

  @override
  String get adminServerPathImageCache => 'Bilda kaŝmemoro';

  @override
  String get adminServerPathCache => 'Deponejo';

  @override
  String get adminServerPathLogs => 'Ŝtipoj';

  @override
  String get adminServerPathMetadata => 'Metadatenoj';

  @override
  String get adminServerPathTranscode => 'Transkodigo';

  @override
  String get adminServerPathWeb => 'Retejo';

  @override
  String get adminNoServerPathsReturned =>
      'Neniuj servilaj vojoj revenis de ĉi tiu servilo.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% uzata';
  }

  @override
  String get userActivity => 'Uzanto-Agado';

  @override
  String get systemEvents => 'Sistema Eventoj';

  @override
  String get needsAttention => 'Bezonas Atenton';

  @override
  String get adminDrawerSectionServer => 'Servilo';

  @override
  String get adminDrawerSectionPlayback => 'Reproduktado';

  @override
  String get adminDrawerSectionDevices => 'Aparatoj';

  @override
  String get adminDrawerSectionAdvanced => 'Altnivela';

  @override
  String get adminDrawerSectionPlugins => 'Kromaĵoj';

  @override
  String get adminDrawerSectionLiveTv => 'Viva televido';

  @override
  String get homeVideos => 'Hejmaj Videoj';

  @override
  String get mixedContent => 'Miksita Enhavo';

  @override
  String get homeVideosAndPhotos => 'Hejmaj Videoj kaj Fotoj';

  @override
  String get mixedMoviesAndShows => 'Miksitaj Filmoj kaj Spektakloj';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Neniuj registradoj trovitaj';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Neniuj bildaj paĝoj trovitaj ene de .$extension-arkivo.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Enigita bildilo malsukcesis ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB-bildilo malsukcesis ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Mankas loka dosiero por leganto: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status dum malfermado de librodatenoj de $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Neniu legebla librofinpunkto havebla';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Nesubtenata komika arkivformato: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR-eltira kromaĵo ne haveblas sur ĉi tiu platformo.';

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
  String get failedToExtractCbrArchive => 'Malsukcesis ĉerpi .cbr-arkivon.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7-ekstraktado ne haveblas sur ĉi tiu platformo.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7-eltira kromaĵo ne haveblas sur ĉi tiu platformo.';

  @override
  String get closeGenrePanel => 'Fermu ĝenran panelon';

  @override
  String get loadingShuffle => 'Ŝargante miksadon...';

  @override
  String get libraryShuffleLabel => 'BIBLIOTEKA MIKSADO';

  @override
  String get randomShuffleLabel => 'HAZARDA MIKSADO';

  @override
  String get genresShuffleLabel => 'ĜENRA MIKSADO';

  @override
  String get autoHdrSwitching => 'Aŭtomata HDR Ŝanĝo';

  @override
  String get autoHdrSwitchingDescription =>
      'Aŭtomate ebligu HDR por HDR-video-reproduktado kaj restarigu ekranreĝimon ĉe eliro.';

  @override
  String get whenFullscreen => 'Kiam plenekrana';

  @override
  String get changeArtwork => 'Ŝanĝi bildaĵon';

  @override
  String get missing => 'Mankanta';

  @override
  String get transcodingLimits => 'Transkodigaj Limoj';

  @override
  String get clearAllArtworkButton => 'Ĉu vakigi ĉiujn bildaĵojn?';

  @override
  String get clearAllArtworkWarning =>
      'Ĉu vi certas ke vi volas vakigi ĉiujn elŝutitajn bildaĵojn?';

  @override
  String get confirmClear => 'Konfirmi vakigon';

  @override
  String confirmClearMessage(String itemType) {
    return 'Ĉu vi certas ke vi volas vakigi ĉi tiun $itemType?';
  }

  @override
  String get uploadButton => 'Ĉu alŝuti?';

  @override
  String get resolutionLabel => 'Distingivo: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Montri bildaĵojn nur en la interfaca lingvo';

  @override
  String get confirmClearAll => 'Konfirmi vakigon de ĉiuj';

  @override
  String get imageUploadSuccess => 'Bildo alŝutita sukcese!';

  @override
  String imageUploadFailed(String error) {
    return 'Malsukcesis alŝuti bildon: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Malsukcesis agordi bildon: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Malsukcesis forigi bildon: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Malsukcesis vakigi ĉiujn bildaĵojn: $error';
  }

  @override
  String get yes => 'Jes';

  @override
  String get posterCategory => 'Afiŝo';

  @override
  String get backdropsCategory => 'Fonbildoj';

  @override
  String get bannerCategory => 'Standardo';

  @override
  String get logoCategory => 'Emblemo';

  @override
  String get thumbnailCategory => 'Bildeto';

  @override
  String get artCategory => 'Arto';

  @override
  String get discArtCategory => 'Diskarto';

  @override
  String get screenshotCategory => 'Ekrankopio';

  @override
  String get boxCoverCategory => 'Skatolkovrilo';

  @override
  String get boxRearCoverCategory => 'Malantaŭa skatolkovrilo';

  @override
  String get menuArtCategory => 'Menuarto';

  @override
  String get confirmItemPoster => 'afiŝon';

  @override
  String get confirmItemBackdrop => 'fonbildon';

  @override
  String get confirmItemBanner => 'standardon';

  @override
  String get confirmItemLogo => 'emblemon';

  @override
  String get confirmItemThumbnail => 'bildeton';

  @override
  String get confirmItemArt => 'arton';

  @override
  String get confirmItemDiscArt => 'diskarton';

  @override
  String get confirmItemScreenshot => 'ekrankopion';

  @override
  String get confirmItemBoxCover => 'skatolkovrilon';

  @override
  String get confirmItemBoxRearCover => 'malantaŭan skatolkovrilon';

  @override
  String get confirmItemMenuArt => 'menuarton';

  @override
  String get resolutionAll => 'Ĉiuj';

  @override
  String get resolutionHigh => 'Alta (1080p+)';

  @override
  String get resolutionMedium => 'Meza (720p)';

  @override
  String get resolutionLow => 'Malalta (<720p)';

  @override
  String get sources => 'Fontoj';

  @override
  String get audiobookChapters => 'Ĉapitroj';

  @override
  String get audiobookBookmarks => 'Legosignoj';

  @override
  String get audiobookNotes => 'Notoj';

  @override
  String get audiobookQueue => 'Vico';

  @override
  String get audiobookTimeline => 'Templinio';

  @override
  String get audiobookTimelineEmpty => 'Templinio estas malplena';

  @override
  String get audiobookFocusedTimeline => 'Fokusita templinio';

  @override
  String get audiobookExportBookmarks => 'Eksporti legosignojn';

  @override
  String get audiobookExportNotes => 'Eksporti notojn';

  @override
  String get audiobookExportAll => 'Eksporti ĉion';

  @override
  String audiobookExportSuccess(String path) {
    return 'Eksportita al $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Eksporto malsukcesis: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Kantoteksto';

  @override
  String get audiobookAddBookmark => 'Aldoni legosignon';

  @override
  String get audiobookAddNote => 'Aldoni noton';

  @override
  String get audiobookEditNote => 'Redakti noton';

  @override
  String get audiobookNoteHint => 'Skribu noton por ĉi tiu momento';

  @override
  String get audiobookSleepTimer => 'Dormtempigilo';

  @override
  String get audiobookSleepOff => 'Malŝaltita';

  @override
  String get audiobookSleepEndOfChapter => 'Fino de ĉapitro';

  @override
  String get audiobookSleepCustom => 'Propra';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining restas';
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
  String get audiobookPlaybackSpeed => 'Ludrapido';

  @override
  String get audiobookRemainingTime => 'Restanta';

  @override
  String get audiobookElapsedTime => 'Pasinta';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Reen ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Antaŭen ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Antaŭa ĉapitro';

  @override
  String get audiobookNextChapter => 'Sekva ĉapitro';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Ĉapitro $current el $total';
  }

  @override
  String get audiobookNoChapters => 'Neniuj ĉapitroj';

  @override
  String get audiobookNoBookmarks => 'Ankoraŭ neniuj legosignoj';

  @override
  String get audiobookNoNotes => 'Ankoraŭ neniuj notoj';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Legosigno aldonita ĉe $position';
  }

  @override
  String get audiobookSpeedReset => 'Restarigi al 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Konservi';

  @override
  String get audiobookCancel => 'Nuligi';

  @override
  String get audiobookDelete => 'Forigi';

  @override
  String get subtitlePreferences => 'Preferoj de subtekstoj';

  @override
  String get subtitlePreferencesDescription =>
      'Ŝanĝi subtekstajn reĝimojn, defaŭltajn lingvojn, aspekton kaj bildigajn opciojn.';

  @override
  String get subtitleRendering => 'Bildigado de subtekstoj';

  @override
  String get displayOptions => 'Montroopcioj';

  @override
  String get releaseDateAscending => 'Eldondato (kreskanta)';

  @override
  String get releaseDateDescending => 'Eldondato (malkreskanta)';

  @override
  String get groupContributions => 'Grupigi kontribuojn';

  @override
  String get groupMultipleRoles => 'Grupigi plurajn rolojn';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Averto pri skribaliro al biblioteko';

  @override
  String get libraryWriteAccessHowToFix => 'Kiel ripari ĉi tion:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Donu skribpermesojn al la Jellyfin-serva uzanto (ekz. jellyfin aŭ Docker PUID/PGID) por viaj aŭdvidaj bibliotekaj dosierujoj sur la servilo.\n\n2. Aŭ, iru al via Jellyfin-panelo -> Bibliotekoj, redaktu ĉi tiun bibliotekon, kaj malŝaltu \'Konservi bildojn en aŭdvidajn dosierujojn\' por konservi bildaĵojn en la interna datumbazo de Jellyfin.';

  @override
  String get dismiss => 'Forĵeti';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Via biblioteko \'$libraryName\' estas agordita por konservi bildaĵojn rekte en la aŭdvidajn dosierujojn (\'Konservi bildojn en aŭdvidajn dosierujojn\' estas ebligita). Tamen Jellyfin testis skribaliron kaj ne havas permeson skribi dosierojn en ĉi tiun dosierujon:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Ŝajnas ke Jellyfin malsukcesis ĝisdatigi la bildaĵon. Via biblioteko estas agordita por konservi bildaĵojn rekte en la aŭdvidajn dosierujojn (\'Konservi bildojn en aŭdvidajn dosierujojn\' estas ebligita). Ĉi tiu eraro tipe okazas kiam la Jellyfin-servila procezo ne havas permeson skribi dosierojn en viajn aŭdvidajn dosierujojn.';

  @override
  String get externalLists => 'Eksteraj listoj';

  @override
  String get replay => 'Reludi';

  @override
  String get fileInformation => 'Dosierinformo';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Grandeco: $size  •  Formato: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Montri ĉiujn ($count) aŭdiajn trakojn';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Montri ĉiujn ($count) subtekstajn trakojn';
  }

  @override
  String get checkingDirectPlay => 'Kontrolante la kapablon de Rekta Ludado...';

  @override
  String get directPlayCapabilityLabel => 'Kapablo de Rekta Ludado: ';

  @override
  String get forced => 'Devigita';

  @override
  String get transcodeContainerNotSupported =>
      'La ujformato ne estas subtenata de la ludilo.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'La videa kodeko ne estas subtenata.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'La aŭdia kodeko ne estas subtenata.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'La subteksta formato ne estas subtenata (postulas enbruligon).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'La aŭdia profilo ne estas subtenata.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'La videa profilo ne estas subtenata.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'La videa nivelo ne estas subtenata.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'La videa distingivo ne estas subtenata de ĉi tiu aparato.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'La videa bitprofundo ne estas subtenata.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'La videa kadrofrekvenco ne estas subtenata.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'La dosiera bitrapido superas la elsendan limon de la ludilo.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'La videa bitrapido superas la elsendan limon.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'La aŭdia bitrapido superas la elsendan limon.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'La nombro da aŭdiaj kanaloj ne estas subtenata.';

  @override
  String get sortAlphabetical => 'Alfabete';

  @override
  String get sortReleaseAscending => 'Eldonordo (kreskanta)';

  @override
  String get sortReleaseDescending => 'Eldonordo (malkreskanta)';

  @override
  String get sortCustomDragDrop => 'Propra (treni kaj demeti)';

  @override
  String get playlistSortOptions => 'Ordigopcioj de ludlisto';

  @override
  String get resetSort => 'Restarigi ordigon';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Rerigardi S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Rerigardi ludliston';

  @override
  String get noSubtitlesFound => 'Neniuj subtekstoj trovitaj.';

  @override
  String get adminControls => 'Administraj regiloj';

  @override
  String get impellerRendering => 'Bildiga maŝino (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller estas la moderna GPU-bildigilo de Flutter por pli glataj animacioj kaj malpli da ŝutriĝo. Sur kelkaj TV-skatoloj kaj pli malnovaj GPU-oj ĝi povas kaŭzi difektojn aŭ nigran videon; malŝaltu ĝin se vi vidas tiajn. Aŭtomata elektas la plej bonan defaŭlton por via aparato. Restartigu Moon TV por apliki.';

  @override
  String get impellerAuto => 'Aŭtomata';

  @override
  String get impellerOn => 'Ŝaltita';

  @override
  String get impellerOff => 'Malŝaltita';

  @override
  String get impellerRestartTitle => 'Restarto necesa';

  @override
  String get impellerRestartMessage =>
      'Moon TV devas restarti por ŝanĝi la bildigan maŝinon. Fermu la aplikaĵon nun, poste remalfermu ĝin por apliki.';

  @override
  String get impellerCloseNow => 'Fermi la aplikaĵon nun';

  @override
  String get adminRefreshLibrary => 'Refreŝigi bibliotekon';

  @override
  String get adminRefreshAllLibraries => 'Refreŝigi ĉiujn bibliotekojn';

  @override
  String get adminRepoSortDateOldest => 'Aldondato (plej malnovaj unue)';

  @override
  String get adminRepoSortDateNewest => 'Aldondato (plej novaj unue)';

  @override
  String get adminRepoSortNameAsc => 'Alfabete (A al Z)';

  @override
  String get adminRepoSortNameDesc => 'Alfabete (Z al A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Ŝargante servilan analitikon... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Kongrui kun fonto';

  @override
  String get imdbTop250Movies => 'IMDb Plej Bonaj 250 Filmoj';

  @override
  String get imdbTop250TvShows => 'IMDb Plej Bonaj 250 TV-Serioj';

  @override
  String get imdbMostPopularMovies => 'IMDb Plej Popularaj Filmoj';

  @override
  String get imdbMostPopularTvShows => 'IMDb Plej Popularaj TV-Serioj';

  @override
  String get imdbLowestRatedMovies => 'IMDb Plej Malalte Taksitaj Filmoj';

  @override
  String get imdbTopEnglishMovies => 'IMDb Plej Bone Taksitaj Anglaj Filmoj';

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
