// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'KONTO EELISTUSED';

  @override
  String get interfaceLanguage => 'Liidese keel';

  @override
  String get systemLanguageDefault => 'Süsteemi vaikimisi';

  @override
  String get signIn => 'Logi sisse';

  @override
  String get empty => 'Tühi';

  @override
  String connectingToServer(String serverName) {
    return 'Ühenduse loomine aadressiga $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Parool';

  @override
  String get username => 'Kasutajanimi';

  @override
  String get email => 'Meil';

  @override
  String get quickConnectInstruction =>
      'Sisestage see kood oma serveri veebi juhtpaneelile:';

  @override
  String get waitingForAuthorization => 'Autoriseerimise ootel...';

  @override
  String get back => 'Tagasi';

  @override
  String get serverUnavailable => 'Server pole saadaval';

  @override
  String get loginFailed => 'Sisselogimine ebaõnnestus';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect pole saadaval: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect pole saadaval ($status): $detail';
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
  String get whosWatching => 'Kes vaatab?';

  @override
  String get addUser => 'Lisa kasutaja';

  @override
  String get selectServer => 'Valige Server';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV versioon $version';
  }

  @override
  String get savedServers => 'Salvestatud serverid';

  @override
  String get discoveredServers => 'Avastatud serverid';

  @override
  String get noneFound => 'Ühtegi ei leitud';

  @override
  String get unableToConnectToServer => 'Serveriga ei saa ühendust luua';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Lisa server';

  @override
  String get embyConnect => 'Emby Ühendage';

  @override
  String get removeServer => 'Eemalda server';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Kas eemaldada \"$serverName\" oma serveritest?';
  }

  @override
  String get cancel => 'Tühista';

  @override
  String get remove => 'Eemalda';

  @override
  String get connectToServer => 'Ühendage serveriga';

  @override
  String get serverAddress => 'Serveri aadress';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Ühendage';

  @override
  String get secureStorageUnavailable =>
      'Turvaline salvestusruum pole saadaval';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV ei pääsenud teie süsteemi võtmehoidjale juurde. Sisselogimine võib jätkuda, kuid žetoonide turvaline salvestus ei pruugi olla saadaval enne, kui võtmehoidja on lukust avatud.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Rakenduse teema';

  @override
  String get detailScreenStyle => 'Detailivaate stiil';

  @override
  String get detailScreenStyleSubtitle =>
      'Klassikaline on algne keskjoondatud Moon TV paigutus. Moodne on kohanduv kinolik paigutus.';

  @override
  String get detailScreenStyleMoonfin => 'Klassikaline';

  @override
  String get detailScreenStyleModern => 'Moodne';

  @override
  String get expandedTabs => 'Laiendatud vahekaardid';

  @override
  String get expandedTabsSubtitle =>
      'Näita vahekaardi sisu automaatselt vahekaartide sirvimisel. Lülita välja, et avada ja sulgeda iga vahekaart käsitsi.';

  @override
  String get showTechnicalDetails => 'Kas näidata tehnilisi andmeid?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Näita bänneri kokkuvõttes koodeki, eraldusvõime ja voo teavet';

  @override
  String get recommendationSystem => 'Soovitussüsteem';

  @override
  String get recommendationSystemSubtitle =>
      'Kasuta kohalikul meediakogul põhinevat algoritmi „Moon TV soovitab“ või TMDb võrgupõhiseid sarnasusmõõdikuid. Märkus: võrgusoovitused eeldavad, et „Avastage“ on seadistatud.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV soovitab';

  @override
  String get recommendationSystemTmdb => 'TMDb sarnasus';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Kas piirata vanusepiiranguga?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Piira „Moon TV soovitab“ ettepanekuid sihtmeedia vanusepiirangu järgi';

  @override
  String get interfaceStyle => 'Liidese stiil';

  @override
  String get interfaceStyleSubtitle =>
      'Automaatne kohandub sinu seadmega. Vali Apple või Material, et sundida kindlat välimust.';

  @override
  String get interfaceStyleAutomatic => 'Automaatne';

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
  String get glassQuality => 'Klaasi kvaliteet';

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
      'Automaatne valib selle seadme jaoks parima klaasiefekti. Täielik sunnib päris hägustuse, Vähendatud kasutab kerget klaasi, mis säästab GPU jõudlust.';

  @override
  String get glassQualityAuto => 'Automaatne';

  @override
  String get glassQualityFull => 'Täielik';

  @override
  String get glassQualityReduced => 'Vähendatud';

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
      'Lülitage Moonfini ja Neon Pulse vahel ilma rakendust taaskäivitamata';

  @override
  String get customThemeTitle => 'Kohandatud teema';

  @override
  String get customThemeSubtitle =>
      'Kohandatud teemad muudavad Moon TV visuaalseid elemente kõikjal. Vali oma stiiliga sobiv variant.';

  @override
  String get keyboardPreferSystemIme => 'Eelista süsteemiklaviatuuri';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Kasutage teksti sisestamiseks vaikimisi seadme sisestusmeetodit';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Klassikaline';

  @override
  String get themeMoonfinSubtitle => 'Algne puhas vaikeilme.';

  @override
  String get themeNeonPulse => 'Neoonpulss';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave stiil magenta sära, tsüaani teksti ja tugevama kroomitud kontrastiga';

  @override
  String get themeGlass => 'Klaas';

  @override
  String get themeGlassSubtitle =>
      'Vedela klaasi stiil hõljuva üleminekuga taustal, härmatanud pinnad ja Apple’i sinine rõhuvärv';

  @override
  String get theme8BitHero => '8-bitine kangelane';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pikslikunsti stiil jämeda paleti, kandiliste äärte, teravate varjude ja pikslifondiga';

  @override
  String get embyConnectSignInSubtitle =>
      'Logige sisse oma Emby Connecti kontoga';

  @override
  String get emailOrUsername => 'E-post või kasutajanimi';

  @override
  String get selectAServer => 'Valige server';

  @override
  String get tryAgain => 'Proovige uuesti';

  @override
  String get noLinkedServers =>
      'Selle Emby Connecti kontoga pole lingitud ühtegi serverit';

  @override
  String get invalidEmbyConnectCredentials =>
      'Kehtetud Emby Connecti mandaadid';

  @override
  String get invalidEmbyConnectLogin =>
      'Kehtetu Emby Connecti kasutajanimi või parool';

  @override
  String get embyConnectExchangeNotSupported =>
      'Server ei toeta Emby Connecti vahetust';

  @override
  String get embyConnectNetworkError =>
      'Võrgutõrge Emby Connecti või valitud serveriga ühenduse võtmisel';

  @override
  String get loadingLinkedServers => 'Lingitud serverite laadimine...';

  @override
  String get connectingToServerEllipsis => 'Ühenduse loomine serveriga...';

  @override
  String get noReachableAddress => 'Kättesaadav aadress puudub';

  @override
  String get invalidServerExchangeResponse =>
      'Vale vastus serverivahetuse lõpp-punktist';

  @override
  String unableToConnectTo(String target) {
    return 'Ühendust ei saa luua $target';
  }

  @override
  String get exitApp => 'Kas lahkuda Moon TV?';

  @override
  String get exitAppConfirmation => 'Kas soovite kindlasti väljuda?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Välju';

  @override
  String get gameMenu => 'Menüü';

  @override
  String get gamePaused => 'Pausil';

  @override
  String get gameSaveState => 'Salvesta olek';

  @override
  String get games => 'Mängud';

  @override
  String get gameLoadState => 'Laadi olek';

  @override
  String get gameFastForward => 'Kiirkerimine';

  @override
  String get gameEmulatorSettings => 'Emulaatori seaded';

  @override
  String get gameNoCoreOptions =>
      'Sellel tuumal pole reguleeritavaid valikuid.';

  @override
  String get gameHoldToOpenMenu => 'Hoia all, et avada menüü';

  @override
  String get gamePlaybackUnsupported =>
      'See seade ei toeta veel mängude mängimist.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Ühtegi kodurida ei saanud laadida';

  @override
  String get noHomeRowsHint =>
      'Proovige aktiivseid koduosasid värskendada või vähendada.';

  @override
  String get retryHomeRows => 'Proovige koduridu uuesti';

  @override
  String get guide => 'Juhend';

  @override
  String get recordings => 'Salvestised';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Ajakava';

  @override
  String get noItemsFound => 'Üksusi ei leitud';

  @override
  String get home => 'Avaleht';

  @override
  String get browseAll => 'Sirvi kõiki';

  @override
  String get genres => 'Žanrid';

  @override
  String get collectionPlaceholder => 'Siin kuvatakse kollektsiooni üksused';

  @override
  String get browseByLetter => 'Sirvige kirjade kaupa';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Siin kuvatakse tähestikuline sirvimine';

  @override
  String get suggestions => 'Ettepanekud';

  @override
  String get suggestionsPlaceholder => 'Soovitatud üksused kuvatakse siin';

  @override
  String get failedToLoadLibraries => 'Teekide laadimine ebaõnnestus';

  @override
  String get noLibrariesFound => 'Ühtegi raamatukogu ei leitud';

  @override
  String get library => 'Meediakogu';

  @override
  String get displaySettings => 'Kuva seaded';

  @override
  String get allGenres => 'Kõik žanrid';

  @override
  String get noGenresFound => 'Žanreid ei leitud';

  @override
  String failedToLoadFolderError(String error) {
    return 'Kausta laadimine ebaõnnestus: $error';
  }

  @override
  String get thisFolderIsEmpty => 'See kaust on tühi';

  @override
  String itemCountLabel(int count) {
    return '$count üksused';
  }

  @override
  String get failedToLoadFavorites => 'Lemmikute laadimine ebaõnnestus';

  @override
  String get retry => 'Proovi uuesti';

  @override
  String get noFavoritesYet => 'Lemmikuid veel pole';

  @override
  String get favorites => 'Lemmikud';

  @override
  String totalCountItems(int count) {
    return '$count Üksused';
  }

  @override
  String get continuing => 'Jätkub';

  @override
  String get ended => 'Lõppenud';

  @override
  String get sortAndFilter => 'Sorteeri ja filtreeri';

  @override
  String get sortBy => 'Sorteeri';

  @override
  String get display => 'Ekraan';

  @override
  String get small => 'Väike';

  @override
  String get medium => 'Keskmine';

  @override
  String get large => 'Suur';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Žanrid';
  }

  @override
  String get views => 'Vaated';

  @override
  String get albums => 'Albumid';

  @override
  String get albumArtists => 'Albumi kunstnikud';

  @override
  String get artists => 'Esitajad';

  @override
  String get bookmarks => 'Järjehoidjad';

  @override
  String get noSavedBookmarks =>
      'Selle pealkirja jaoks pole veel salvestatud järjehoidjaid.';

  @override
  String get openBook => 'Ava raamat';

  @override
  String get chapter => 'Peatükk';

  @override
  String get page => 'Lehekülg';

  @override
  String get bookmark => 'Järjehoidja';

  @override
  String get justNow => 'Just praegu';

  @override
  String minutesAgo(int count) {
    return '${count}m tagasi';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h tagasi';
  }

  @override
  String daysAgo(int count) {
    return '${count}d tagasi';
  }

  @override
  String get discoverySubjects => 'Avastusobjektid';

  @override
  String get pickDiscoverySubjects =>
      'Valige, milliseid teemavooge Discoveris kuvada.';

  @override
  String get apply => 'Rakenda';

  @override
  String get openLink => 'Ava link';

  @override
  String get scanWithYourPhone => 'Skannige oma telefoniga';

  @override
  String get audiobookGenres => 'Audioraamatu žanrid';

  @override
  String get pickAudiobookGenres =>
      'Valige, milliseid žanre Audiobook Discoveris kuvada.';

  @override
  String get discoverAudiobooks => 'Avastage heliraamatuid';

  @override
  String get librivoxDescription =>
      'LibriVoxi populaarsed üldkasutatavad pealkirjad.';

  @override
  String titlesCount(int count) {
    return '$count pealkirjad';
  }

  @override
  String get scrollLeft => 'Kerige vasakule';

  @override
  String get scrollRight => 'Kerige paremale';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Seda žanrit ei saanud praegu laadida.';

  @override
  String get continueReading => 'Jätka lugemist';

  @override
  String get savedHighlights => 'Salvestatud esiletõstmised';

  @override
  String get continueListening => 'Jätka kuulamist';

  @override
  String get listen => 'Kuulake';

  @override
  String get resume => 'Jätka';

  @override
  String get failedToLoadLibrary => 'Teegi laadimine ebaõnnestus';

  @override
  String get popularNow => 'Praegu populaarne';

  @override
  String get savedForLater => 'Salvestatud hilisemaks';

  @override
  String get topListens => 'Parimad kuulamised';

  @override
  String get unreadDiscoveries => 'Lugemata avastused';

  @override
  String get pickUpAgain => 'Võtke uuesti üles';

  @override
  String get bookHighlightsDescription =>
      'Teie raamatud tipphetkede, lemmikute või lugemise edenemisega.';

  @override
  String get handPickedFromLibrary => 'Teie raamatukogust käsitsi valitud.';

  @override
  String get handPickedFromListeningQueue =>
      'Teie kuulamisjärjekorrast käsitsi valitud.';

  @override
  String get booksWithHighlights =>
      'Raamatud tipphetkede, lemmikute või lugemise edenemisega.';

  @override
  String get jumpBackNarration =>
      'Hüppa tagasi jutustamisse ilma oma kohta jahtimata.';

  @override
  String get unreadBooksReady =>
      'Lugemata raamatud on järgmiseks vaikseks tunniks valmis.';

  @override
  String get quickAccessFavorites =>
      'Kiire juurdepääs raamatutele, mille juurde naased.';

  @override
  String get searchAudiobooks => 'Otsige audioraamatuid';

  @override
  String get searchYourLibrary => 'Otsige oma raamatukogust';

  @override
  String get pickUpStory => 'Jätkake lugu sealt, kus pooleli jäite';

  @override
  String get savedPlacesChapters =>
      'Teie salvestatud kohad ja lõpetamata peatükid';

  @override
  String authorsCount(int count) {
    return '$count autorid';
  }

  @override
  String genresCount(int count) {
    return '$count žanrid';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% valmis';
  }

  @override
  String get readyWhenYouAre => 'Valmis, kui oled';

  @override
  String get details => 'Üksikasjad';

  @override
  String get listeningRoom => 'Kuulamistuba';

  @override
  String get bookmarksAndProgress => 'Järjehoidjad ja edenemine';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count pealkirjad, mis on seatud esmaseks lugemiseks sirvimiseks.';
  }

  @override
  String get titles => 'Pealkirjad';

  @override
  String get allTitles => 'Kõik pealkirjad';

  @override
  String get authors => 'Autorid';

  @override
  String get browseByAuthor => 'Sirvi autori järgi';

  @override
  String get browseByGenre => 'Sirvi žanri järgi';

  @override
  String get discover => 'Avastage';

  @override
  String get trendingTitlesOpenLibrary =>
      'Populaarsed pealkirjad teemade kaupa Open Libraryst.';

  @override
  String get noBookmarkedItems => 'Järjehoidjatesse lisatud üksusi pole veel';

  @override
  String get nothingMatchesSection =>
      'Sellele jaotisele ei vasta veel midagi. Proovige teist vahekaarti või tulge pärast teegi sünkroonimise lõppemist tagasi.';

  @override
  String noLabelFound(String label) {
    return '$label ei leitud';
  }

  @override
  String get folder => 'Kaust';

  @override
  String get filters => 'Filtrid';

  @override
  String get readingStatus => 'Lugemise olek';

  @override
  String get playedStatus => 'Mänginud olek';

  @override
  String get readStatus => 'Lugege';

  @override
  String get watched => 'Vaadatud';

  @override
  String get unwatched => 'Vaatamata';

  @override
  String get seriesStatus => 'Sarja olek';

  @override
  String get allLibraries => 'Kõik raamatukogud';

  @override
  String get books => 'Raamatud';

  @override
  String get latestBooks => 'Uusimad raamatud';

  @override
  String get latestAudiobooks => 'Uusimad audioraamatud';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count raamatut',
      one: '1 raamat',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Raamat';

  @override
  String get bookFormatAudiobook => 'Audioraamat';

  @override
  String bookPercentRead(int percent) {
    return '$percent% loetud';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time jäänud';
  }

  @override
  String get bookHeroRead => 'Loe';

  @override
  String get bookHeroListen => 'Kuula';

  @override
  String get author => 'Autor';

  @override
  String get unknownAuthor => 'Tundmatu autor';

  @override
  String get uncategorized => 'Kategooriata';

  @override
  String get overview => 'Ülevaade';

  @override
  String get noLibrivoxDescription =>
      'LibriVox pole selle pealkirja kohta veel kirjeldust esitanud.';

  @override
  String get readers => 'Lugejad';

  @override
  String get openLinks => 'Avage lingid';

  @override
  String get librivoxPage => 'LibriVoxi leht';

  @override
  String get internetArchive => 'Interneti-arhiiv';

  @override
  String get rssFeed => 'RSS-voog';

  @override
  String get downloadZip => 'Laadige alla Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count jaotised';
  }

  @override
  String get noOpenLibraryOverview =>
      'Selle pealkirja kohta pole Open Library ülevaadet veel saadaval.';

  @override
  String get subjects => 'Õppeained';

  @override
  String get all => 'Kõik';

  @override
  String booksCount(int count) {
    return '$count raamatud';
  }

  @override
  String get couldNotLoadSubject => 'Seda teemat ei saanud praegu laadida.';

  @override
  String get audiobookDetails => 'Audioraamatu üksikasjad';

  @override
  String authorsCountTitle(int count) {
    return '$count Autorid';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audioraamatut',
      one: '1 audioraamat',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Lugude loend';

  @override
  String get itemListPlaceholder => 'Siin kuvatakse üksuste loend';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Kustuta';

  @override
  String get save => 'Salvesta';

  @override
  String get moreLikeThis => 'Rohkem sellist';

  @override
  String get castAndCrew => 'Näitlejad ja meeskond';

  @override
  String get collection => 'Kollektsioon';

  @override
  String get episodes => 'Episoodid';

  @override
  String get seasons => 'Hooajad';

  @override
  String get chapters => 'Peatükid';

  @override
  String get features => 'Omadused';

  @override
  String get movies => 'Filmid';

  @override
  String get musicVideos => 'Muusikavideod';

  @override
  String get series => 'Sarjad';

  @override
  String get other => 'muud';

  @override
  String get discography => 'Diskograafia';

  @override
  String get similarArtists => 'Sarnased kunstnikud';

  @override
  String get tableOfContents => 'Sisukord';

  @override
  String get tracklist => 'Lugude nimekiri';

  @override
  String discNumber(int number) {
    return 'Plaat $number';
  }

  @override
  String get biography => 'Biograafia';

  @override
  String get authorDetails => 'Autori üksikasjad';

  @override
  String get noOverviewAvailable =>
      'Selle pealkirja kohta pole veel ülevaadet saadaval.';

  @override
  String get noBiographyAvailable => 'Selle autori elulugu pole saadaval.';

  @override
  String get noBooksFound => 'Selle autori jaoks ei leitud ühtegi raamatut.';

  @override
  String get unableToLoadAuthorDetails =>
      'Autori üksikasju ei saa praegu laadida.';

  @override
  String firstPublished(int year) {
    return 'Esmakordselt avaldatud $year';
  }

  @override
  String published(int year) {
    return 'Avaldatud $year';
  }

  @override
  String get publicationDateUnknown => 'Avaldamise kuupäev teadmata';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hooaega',
      one: '1 hooaeg',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Lõpeb $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Üksused';

  @override
  String get extras => 'Lisamaterjalid';

  @override
  String get behindTheScenes => 'Kaadri taga';

  @override
  String get deletedScenes => 'Väljajäetud stseenid';

  @override
  String get featurettes => 'Lühidokumentaalid';

  @override
  String get interviews => 'Intervjuud';

  @override
  String get scenes => 'Stseenid';

  @override
  String get shorts => 'Lühifilmid';

  @override
  String timeRemaining(String time) {
    return '$time jäänud';
  }

  @override
  String endsIn(String time) {
    return 'Lõpeb $time pärast';
  }

  @override
  String get view => 'Vaade';

  @override
  String get resumeReading => 'Jätka lugemist';

  @override
  String get read => 'Lugege';

  @override
  String resumeFrom(String position) {
    return 'Jätka $position';
  }

  @override
  String get startOver => 'Alusta otsast';

  @override
  String get restart => 'Taaskäivitage';

  @override
  String get readOffline => 'Lugege võrguühenduseta';

  @override
  String get playOffline => 'Mängige võrguühenduseta';

  @override
  String get audio => 'Heli';

  @override
  String get subtitles => 'Subtiitrid';

  @override
  String get version => 'Versioon';

  @override
  String get cast => 'Cast';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Treiler';

  @override
  String get finished => 'Valmis';

  @override
  String get unread => 'Lugemata';

  @override
  String get favorited => 'Lemmikus';

  @override
  String get favorite => 'Lemmik';

  @override
  String get playlist => 'Esitusloend';

  @override
  String get downloaded => 'Alla laaditud';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Laadige kõik alla';

  @override
  String get download => 'Laadi alla';

  @override
  String get deleteDownloaded => 'Kustuta allalaaditud';

  @override
  String get goToSeries => 'Minge seeriasse';

  @override
  String get editMetadata => 'Redigeeri metaandmeid';

  @override
  String get less => 'Vähem';

  @override
  String get more => 'Rohkem';

  @override
  String get deleteItem => 'Kustuta üksus';

  @override
  String get deletePlaylist => 'Kustuta esitusloend';

  @override
  String get deletePlaylistMessage =>
      'Kas kustutada see esitusloend serverist?';

  @override
  String get deleteItemMessage => 'Kas kustutada see üksus serverist?';

  @override
  String get failedToDeletePlaylist => 'Esitusloendi kustutamine ebaõnnestus';

  @override
  String get failedToDeleteItem => 'Üksuse kustutamine ebaõnnestus';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Esitusloendi ümbernimetamine';

  @override
  String get playlistName => 'Esitusloendi nimi';

  @override
  String get deleteDownloadedAlbum => 'Allalaaditud albumi kustutamine';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Kas kustutada „$title” allalaaditud lood?';
  }

  @override
  String get downloadedTracksDeleted => 'Allalaaditud lood on kustutatud';

  @override
  String get downloadedTracksDeleteFailed =>
      'Mõnda allalaaditud lugu ei saanud kustutada';

  @override
  String get noTracksLoaded => 'Lugusid pole laaditud';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel pole laaditud';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title ($count üksuste) allalaadimine...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Kas olete kindel, et soovite \"$name\" serverist kustutada? Seda toimingut ei saa tagasi võtta.';
  }

  @override
  String get itemDeleted => 'Üksus kustutatud';

  @override
  String get noPlayableTrailerFound => 'Esitatavat treilerit ei leitud.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Toetamata raamatuvorming: .$extension';
  }

  @override
  String get audioTrack => 'Helirada';

  @override
  String get subtitleTrack => 'Subtiitrirada';

  @override
  String get none => 'Puudub';

  @override
  String get downloadSubtitlesLabel => 'Laadi alla subtiitrid...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Otsige OpenSubtitlesi pistikprogrammi abil';

  @override
  String get downloadSubtitles => 'Laadige alla subtiitrid';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Valitud alapealkiri on kehtetu.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Subtiitrid alla laaditud ja valitud: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Subtiitrid alla laaditud. Jellyfini üksust värskendades võib kuvamiseks kuluda veidi aega.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Subtiitreid $language ei leitud.';
  }

  @override
  String get selectVersion => 'Valige Versioon';

  @override
  String versionNumber(int number) {
    return 'Versioon $number';
  }

  @override
  String get downloadAllQuality => 'Laadige kõik alla – kvaliteet';

  @override
  String get downloadQuality => 'Allalaadimise kvaliteet';

  @override
  String get originalFileNoReencoding =>
      'Originaalfail, uuesti kodeerimist pole';

  @override
  String get originalFilesNoReencoding =>
      'Originaalfailid, uuesti kodeerimist pole';

  @override
  String get noEpisodesLoaded => 'Ühtegi episoodi pole laaditud';

  @override
  String downloadingItem(String name, String quality) {
    return '$name ($quality) allalaadimine...';
  }

  @override
  String get deleteDownloadedFiles => 'Kustutage allalaaditud failid';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Kas kustutada $typeLabel kohalikud failid?\n\nSee vabastab salvestusruumi. Saate hiljem uuesti alla laadida.';
  }

  @override
  String get downloadedFilesDeleted => 'Allalaaditud failid on kustutatud';

  @override
  String get failedToDeleteFiles => 'Failide kustutamine ebaõnnestus';

  @override
  String get deleteFiles => 'Kustuta failid';

  @override
  String get director => 'DIREKTOR';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'REŽISSÖÖRID';

  @override
  String get writer => 'STSENARIST';

  @override
  String get writers => 'STSENARISTID';

  @override
  String get studio => 'STUUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count rohkem';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Episoodid';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Jagu $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Peatükk $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lugu',
      one: '1 lugu',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count peatükki',
      one: '1 peatükk',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Sündis $date';
  }

  @override
  String died(String date) {
    return 'Suri $date';
  }

  @override
  String age(int age) {
    return 'Vanus $age';
  }

  @override
  String get showLess => 'Näita vähem';

  @override
  String get readMore => 'Loe edasi';

  @override
  String get shuffle => 'Juhuesitus';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Esita kogu muusika juhuslikus järjekorras';

  @override
  String get carSignInPrompt => 'Logi telefonis Moon TV sisse';

  @override
  String get carServerUnreachable => 'Serveriga ei saa ühendust';

  @override
  String downloadsCount(int count) {
    return '$count allalaadimised';
  }

  @override
  String get perfectMatch => 'Ideaalne sobivus';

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
    return '$count kan.';
  }

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Stereo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Kaug-alapealkiri $action nõuab selle kasutaja jaoks Jellyfin subtiitrite haldusõigust.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Subtiitrite toiming „$action“ ebaõnnestus: seda üksust ei leitud.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Kaug-alapealkiri $action ebaõnnestus: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Subtiitrite toiming „$action“ ei õnnestunud praegu. Proovige mõne hetke pärast uuesti.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return '$action kaugsubtiitrite loomine ebaõnnestus.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'kõik allalaaditud jaod \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'kõik selle hooaja allalaaditud episoodid';

  @override
  String get stillWatching => 'Vaatad ikka veel?';

  @override
  String get unableToLoadTrailerStream => 'Treilerite voogu ei saa laadida.';

  @override
  String get trailerTimedOut => 'Haagis aegus laadimise ajal.';

  @override
  String get playbackFailedForTrailer =>
      'Selle treileri taasesitus ebaõnnestus.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Ülekandmine pole võrguühenduseta taasesituse ajal saadaval.';

  @override
  String castActionFailed(String label, String error) {
    return '$label toiming ebaõnnestus: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Ülekande helitugevuse määramine ebaõnnestus: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Juhtelemendid';
  }

  @override
  String get deviceVolume => 'Seadme helitugevus';

  @override
  String get unavailable => 'Pole saadaval';

  @override
  String get syncPosition => 'Sünkroonimispositsioon';

  @override
  String stopCast(String label) {
    return 'Peata $label';
  }

  @override
  String get queueIsEmpty => 'Järjekord on tühi';

  @override
  String trackNumber(int number) {
    return 'Jälgi $number';
  }

  @override
  String get remotePlayback => 'Kaugesitus';

  @override
  String get castingToGoogleCast => 'Ülekandmine Google Casti';

  @override
  String get castingViaAirPlay => 'Ülekandmine AirPlay kaudu';

  @override
  String get castingViaDlna => 'Ülekandmine DLNA kaudu';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekundit';
  }

  @override
  String get longPressToUnlock => 'Avamiseks vajutage pikalt';

  @override
  String get off => 'Väljas';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Automaatne';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'Bitikiiruse alistamine';

  @override
  String get audioDelay => 'Heli viivitus';

  @override
  String delayMinusMs(int value) {
    return '-$value ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value ms';
  }

  @override
  String get subtitleDelay => 'Subtiitrite viivitus';

  @override
  String get reset => 'Lähtesta';

  @override
  String get playbackInformation => 'Taasesituse teave';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Taasesitus';

  @override
  String get playMethod => 'Mängumeetod';

  @override
  String get directPlay => 'Otsene mängimine';

  @override
  String get transcoding => 'Ümberkodeerimine';

  @override
  String get transcodeReasons => 'Transkodeerimise põhjused';

  @override
  String get player => 'Pleier';

  @override
  String get container => 'Konteiner';

  @override
  String get bitrate => 'Bitikiirus';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Resolutsioon';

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
  String get codec => 'Kodek';

  @override
  String get videoBitrate => 'Video bitikiirus';

  @override
  String get track => 'Rada';

  @override
  String get channels => 'Kanalid';

  @override
  String get audioBitrate => 'Heli bitikiirus';

  @override
  String get sampleRate => 'Proovi sagedus';

  @override
  String get format => 'Vorming';

  @override
  String get type => 'Tüüp';

  @override
  String get external => 'Väline';

  @override
  String get embedded => 'Manustatud';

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
    return '$protocol seansi viga';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Raamatu üksikasjade laadimine ebaõnnestus: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Rakendusesisene EPUB-i renderdamine pole sellel platvormil veel saadaval.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Seda vormingut (.$extension) ei saa veel rakendusesiseselt renderdada.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Manustatud dokumendi renderdamine pole sellel platvormil saadaval.';

  @override
  String get couldNotOpenExternalViewer => 'Välist vaatajat ei saanud avada.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Rakendusesisese lugeja avamine nurjus: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Järjehoidja on juba salvestatud aadressil $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Järjehoidja lisatud: $label';
  }

  @override
  String get noBookmarksYet =>
      'Järjehoidjaid pole veel.\nOma asukoha salvestamiseks puudutage lugemise ajal järjehoidja ikooni.';

  @override
  String get noTableOfContentsAvailable => 'Sisukorda pole saadaval';

  @override
  String pageLabel(int number) {
    return 'Leht $number';
  }

  @override
  String get position => 'positsioon';

  @override
  String get bookReader => 'Raamatulugeja';

  @override
  String formatExtension(String extension) {
    return 'Vorming: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% loetud';
  }

  @override
  String get updating => 'Värskendamine...';

  @override
  String get markUnread => 'Märgi mitteloetuks';

  @override
  String get markAsRead => 'Märgi loetuks';

  @override
  String get reloadReader => 'Laadige lugeja uuesti';

  @override
  String get noPagesFound => 'Ühtegi lehte ei leitud.';

  @override
  String get failedToDecodePageImage => 'Lehepildi dekodeerimine ebaõnnestus.';

  @override
  String resetZoom(String zoom) {
    return 'Lähtesta suum (${zoom}x)';
  }

  @override
  String get singlePage => 'Üks leht';

  @override
  String get twoPageSpread => 'Kaheleheküljeline levi';

  @override
  String get addBookmark => 'Lisa järjehoidja';

  @override
  String get bookmarksEllipsis => 'Järjehoidjad...';

  @override
  String get markedAsRead => 'Märgitud loetuks';

  @override
  String get markedAsUnread => 'Märgitud lugemata';

  @override
  String failedToUpdateReadState(String error) {
    return 'Lugemisoleku värskendamine ebaõnnestus: $error';
  }

  @override
  String get themeSystem => 'Teema: Süsteem';

  @override
  String get themeLight => 'Teema: Valgus';

  @override
  String get themeDark => 'Teema: tume';

  @override
  String get themeSepia => 'Teema: Seepia';

  @override
  String get invertColorsFixedLayout =>
      'Inverteeri värvid (fikseeritud paigutus)';

  @override
  String get invertColorsPdf => 'Inverteeri värvid (PDF)';

  @override
  String get preparingInAppReader =>
      'Rakendusesisese lugeja ettevalmistamine...';

  @override
  String get pdfDataNotAvailable => 'PDF-andmed pole saadaval.';

  @override
  String get readerFallbackModeActive => 'Lugeja varurežiim aktiivne';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'See platvorm ei saa majutada $extension failide manustatud dokumendimootorit.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Kasutage Reload Readerit pärast toetatud platvormi sihtmärgile (Android, iOS, macOS) lülitumist.';

  @override
  String get openExternally => 'Avage väliselt';

  @override
  String get noEpubChaptersFound => 'EPUB-i peatükke ei leitud.';

  @override
  String get readerNotReady => 'Lugeja pole valmis.';

  @override
  String get seriesRecordings => 'Sarja salvestused';

  @override
  String get now => 'Nüüd';

  @override
  String get sports => 'Sport';

  @override
  String get news => 'Uudised';

  @override
  String get kids => 'Lapsed';

  @override
  String get premiere => 'Esietendus';

  @override
  String get guideTimeline => 'Juhend ajaskaala';

  @override
  String failedToLoadGuide(String error) {
    return 'Juhendi laadimine ebaõnnestus: $error';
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
  String get noChannelsFound => 'Ühtegi kanalit ei leitud';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'OTSE';

  @override
  String guideNextProgram(String time, String title) {
    return 'Järgmisena: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes min jäänud';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours t jäänud';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours t $minutes min jäänud';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Lemmikkanalitest eemaldatud';

  @override
  String get addedToFavoriteChannels => 'Lisatud lemmikkanalitesse';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Lemmikkanali värskendamine ebaõnnestus';

  @override
  String get unfavoriteChannel => 'Lemmik kanal';

  @override
  String get favoriteChannel => 'Lemmikkanal';

  @override
  String get record => 'Salvesta';

  @override
  String get cancelRecordingAction => 'Tühista salvestamine';

  @override
  String get programSetToRecord => 'Programm on seadistatud salvestama';

  @override
  String get recordingCancelled => 'Salvestamine tühistati';

  @override
  String get unableToCreateRecording => 'Salvestist ei saa luua';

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
  String get watch => 'Vaata';

  @override
  String get close => 'Sule';

  @override
  String failedToPlayChannel(String name) {
    return '$name esitamine nurjus';
  }

  @override
  String get failedToLoadRecordings => 'Salvestiste laadimine ebaõnnestus';

  @override
  String get scheduledInNext24Hours => 'Plaanitud järgmise 24 tunni jooksul';

  @override
  String get recentRecordings => 'Viimased salvestused';

  @override
  String get tvSeries => 'Telesari';

  @override
  String get failedToLoadSchedule => 'Ajakava laadimine ebaõnnestus';

  @override
  String get noScheduledRecordings => 'Ajastatud salvestusi pole';

  @override
  String get cancelRecording => 'Kas katkestada salvestamine?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Kas tühistada \"$name\" ajastatud salvestamine?';
  }

  @override
  String get no => 'Ei';

  @override
  String get yesCancel => 'Jah, tühista';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Salvestamise tühistamine ebaõnnestus';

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
      'Sarja salvestiste laadimine ebaõnnestus';

  @override
  String get noSeriesRecordings => 'Sarja salvestusi pole';

  @override
  String get cancelSeriesRecording => 'Tühista seeria salvestamine';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Kas katkestada seeria salvestamine?';

  @override
  String stopRecordingName(String name) {
    return 'Kas peatada \"$name\" salvestamine?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Sarja salvestamise tühistamine ebaõnnestus';

  @override
  String get searchThisLibrary => 'Otsi sellest raamatukogust...';

  @override
  String get searchEllipsis => 'Otsi...';

  @override
  String noResultsForQuery(String query) {
    return 'Päringule \"$query\" ei leitud tulemusi';
  }

  @override
  String searchFailedError(String error) {
    return 'Otsing ebaõnnestus: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => '„Avastage“ konto tüüp';

  @override
  String get jellyfinAccount => 'Serveri konto';

  @override
  String get localAccount => 'Kohalik';

  @override
  String get savedMedia => 'Salvestatud meedia';

  @override
  String get tvShows => 'Telesaated';

  @override
  String get music => 'Muusika';

  @override
  String get musicAlbums => 'Muusikaalbumid';

  @override
  String get noMediaInFilter => 'Selles filtris pole meediat';

  @override
  String get noDownloadedMediaYet => 'Allalaaditud meediat pole veel';

  @override
  String get browseLibrary => 'Sirvige raamatukogu';

  @override
  String get deleteDownload => 'Kustuta allalaadimine';

  @override
  String removeItemAndFiles(String name) {
    return 'Kas eemaldada \"$name\" ja selle failid?';
  }

  @override
  String tracksCount(int count) {
    return '$count lugusid';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Esita albumit';

  @override
  String failedToLoadAlbum(String error) {
    return 'Albumi laadimine ebaõnnestus: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name allalaaditud lugusid ei leitud.';
  }

  @override
  String get season => 'Hooaeg';

  @override
  String get errorLoadingEpisodes => 'Viga episoodide laadimisel';

  @override
  String get noDownloadedEpisodes => 'Allalaaditud episoode pole';

  @override
  String get deleteEpisode => 'Kustuta episood';

  @override
  String removeName(String name) {
    return 'Kas eemaldada \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'H$season E$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'Jagu $number';
  }

  @override
  String get seriesNotFound => 'Sarja ei leitud';

  @override
  String get errorLoadingSeries => 'Seeria laadimisel tekkis viga';

  @override
  String get downloadedEpisodes => 'Allalaaditud episoodid';

  @override
  String seasonNumber(int number) {
    return 'Hooaeg $number';
  }

  @override
  String seasonChip(int number) {
    return 'H$number';
  }

  @override
  String get specials => 'Eripakkumised';

  @override
  String get deleteSeason => 'Kustuta hooaeg';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Kas kustutada kõik allalaaditud jaod kaustas $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episoodi',
      one: '1 episood',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Salvestusruumi haldamine';

  @override
  String get storageBreakdown => 'Salvestusala jaotus';

  @override
  String get downloadedItems => 'Allalaaditud üksused';

  @override
  String get deleteAllDownloads => 'Kustuta kõik allalaadimised';

  @override
  String get deleteAllDownloadsWarning =>
      'See eemaldab kõik allalaaditud meediumifailid ja seda ei saa tagasi võtta.';

  @override
  String get deleteAll => 'Kustuta kõik';

  @override
  String get deleteSelected => 'Kustuta valitud';

  @override
  String deleteSelectedCount(int count) {
    return 'Kas kustutada $count allalaaditud üksused?';
  }

  @override
  String get musicAndAudiobooks => 'Muusika ja heliraamatud';

  @override
  String get images => 'Pildid';

  @override
  String get database => 'Andmebaas';

  @override
  String ofStorageLimit(String limit) {
    return '$limit piirangust';
  }

  @override
  String get settings => 'Seaded';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Autentimine';

  @override
  String get autoLoginServerManagement =>
      'Automaatne sisselogimine, serverihaldus';

  @override
  String get pinCode => 'PIN-kood';

  @override
  String get setUpPinCodeProtection => 'Seadistage PIN-koodi kaitse';

  @override
  String get parentalControls => 'Vanemlik kontroll';

  @override
  String get contentRatingRestrictions => 'Sisu reitingupiirangud';

  @override
  String get bitRateResolutionBehavior => 'Bitikiirus, eraldusvõime, käitumine';

  @override
  String get languageSizeAppearance => 'Keel, suurus, välimus';

  @override
  String get qualityStorage => 'Kvaliteet, ladustamine';

  @override
  String get serverSyncAndPluginStatus =>
      'Serveri sünkroonimine ja pistikprogrammi olek';

  @override
  String get mediaRequestIntegration => 'Meediumitaotluste integreerimine';

  @override
  String get switchServer => 'Vaheta serverit';

  @override
  String get signOut => 'Logi välja';

  @override
  String get versionLicenses => 'Versioon, litsentsid';

  @override
  String get account => 'konto';

  @override
  String get signInAndSecurity => 'Sisselogimine ja turvalisus';

  @override
  String get administration => 'Administreerimine';

  @override
  String get serverSettingsUsersLibraries =>
      'Serveri seaded, kasutajad, teegid';

  @override
  String get customization => 'Kohandamine';

  @override
  String get themeAndLayout => 'Teema ja paigutus';

  @override
  String get videoAndSubtitles => 'Video ja subtiitrid';

  @override
  String get integrations => 'Integratsioonid';

  @override
  String get pluginAndRequests => 'Plugin ja taotlused';

  @override
  String get customizeAccountPlaybackInterface =>
      'Kohandage konto, taasesituse ja liidese käitumist';

  @override
  String optionsCount(int count) {
    return '$count valikud';
  }

  @override
  String get themeAndAppearance => 'Teema ja välimus';

  @override
  String get focusBorderColor => 'Fookuse äärise värv';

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
  String get watchedIndicators => 'Vaadatud indikaatorid';

  @override
  String get always => 'Alati';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Peida jälgimata';

  @override
  String get episodesOnly => 'Ainult episoodid';

  @override
  String get never => 'Mitte kunagi';

  @override
  String get focusExpansionAnimation => 'Fookuse laiendamise animatsioon';

  @override
  String get desktopUiScale => 'Töölaua kasutajaliidese skaala';

  @override
  String get scaleFocusedCards =>
      'Skaalake fokuseeritud või hõljutatud kaarte ja paanid';

  @override
  String get backgroundBackdrops => 'Tausta taustad';

  @override
  String get showBackdropImages => 'Kuva sisu taga taustapildid';

  @override
  String get seriesThumbnails => 'Sarja pisipildid';

  @override
  String get seriesThumbnailsDescription =>
      'Ainult jaod: kasutage seeriakujundust, mis sobib iga rea ​​kujutise tüübiga';

  @override
  String get homeRowInfoOverlay => 'Avalehe rea teabe ülekate';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Kuva koduridade sirvimisel pealkiri ja metaandmed';

  @override
  String get clockDisplay => 'Kella ekraan';

  @override
  String get inMenus => 'Menüüdes';

  @override
  String get inVideo => 'Videos';

  @override
  String get seasonalEffects => 'Hooajalised efektid';

  @override
  String get seasonalEffectsDescription =>
      'Visuaalsed efektid ja hooajalised kaunistused';

  @override
  String get snow => 'Lumi';

  @override
  String get fireworks => 'Ilutulestik';

  @override
  String get confetti => 'Konfettid';

  @override
  String get fallingLeaves => 'Langevad lehed';

  @override
  String get themeMusic => 'Teema Muusika';

  @override
  String get playThemeMusicOnDetailPages =>
      'Esitage teemamuusikat üksikasjade lehtedel';

  @override
  String get themeMusicVolume => 'Teema muusika helitugevus';

  @override
  String get themeMusicSettingsSubtitle =>
      'Detailivaated, avaekraani read ja helitugevus';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Teemamuusika koduridadel';

  @override
  String get playWhenBrowsingHomeScreen => 'Esita avakuva sirvimisel';

  @override
  String get loopThemeMusic => 'Korda tunnusmuusikat';

  @override
  String get loopThemeMusicSubtitle => 'Korda lugu ühekordse esitamise asemel';

  @override
  String get detailsBackgroundBlur => 'Üksikasjad Tausta hägu';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '$value px';
  }

  @override
  String get browsingBackgroundBlur => 'Sirvimise taustahägu';

  @override
  String get maxStreamingBitrate => 'Maksimaalne voogesituse bitikiirus';

  @override
  String get maxResolution => 'Maksimaalne eraldusvõime';

  @override
  String get playerZoomMode => 'Mängija suumirežiim';

  @override
  String get settingsScrollWheelAction => 'Hiire kerimisratas';

  @override
  String get settingsScrollWheelActionDescription =>
      'Vali, mida hiireratta kerimine video kohal esituse ajal teeb.';

  @override
  String get scrollWheelActionOff => 'Väljas';

  @override
  String get scrollWheelActionSeek => 'Kerimine (edasi / tagasi)';

  @override
  String get scrollWheelActionVolume => 'Helitugevus';

  @override
  String get playerTooltipVolume => 'Helitugevus';

  @override
  String get fit => 'Sobivad';

  @override
  String get autoCrop => 'Automaatne kärpimine';

  @override
  String get stretch => 'Venitada';

  @override
  String get refreshRateSwitching => 'Värskendussageduse vahetamine';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Skaala teleris';

  @override
  String get scaleOnDevice => 'Skaala seadmel';

  @override
  String get trickPlay => 'Trikimäng';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Kuva otsimisel eelvaate pisipildid';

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
  String get showDescriptionOnPause => 'Kuva kirjeldus pausil';

  @override
  String get dimVideoShowOverview =>
      'Hämardage video ja kuvage ülevaateteksti peatamise ajal';

  @override
  String get osdLockButton => 'OSD lukustusnupp';

  @override
  String get osdLockButtonDescription =>
      'Kuva lukustusnupp, mis blokeerib puutesisendi, kuni seda pikalt vajutatakse';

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
  String get audioBehavior => 'Heli käitumine';

  @override
  String get directStream => 'Otsene voog';

  @override
  String get downmixToStereo => 'Mikserda alla stereoks';

  @override
  String get defaultAudioLanguage => 'Heli vaikekeel';

  @override
  String get fallbackAudioLanguage => 'Varuheli keel';

  @override
  String get preferDefaultAudioTrack => 'Eelista vaikimisi helirada';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Eelista originaalhelirada lokaliseeritud dublaažile.';

  @override
  String get preferAudioDescription => 'Eelista kirjeldustõlke radu';

  @override
  String get preferAudioDescriptionDescription =>
      'Eelista kirjeldustõlke radu tavaliste radade asemel.';

  @override
  String get transcodingAudio => 'Transkodeerimine (heli)';

  @override
  String get directStreamRemux => 'Otsevoog (remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Transkodeerimine (bitikiirus või eraldusvõime)';

  @override
  String get transcodingVideoAndAudio => 'Transkodeerimine (video ja heli)';

  @override
  String get transcodingVideo => 'Transkodeerimine (video)';

  @override
  String get autoServerDefault => 'Automaatne (serveri vaikeseade)';

  @override
  String get english => 'inglise keel';

  @override
  String get spanish => 'hispaania keel';

  @override
  String get french => 'prantsuse keel';

  @override
  String get german => 'saksa keel';

  @override
  String get italian => 'itaalia keel';

  @override
  String get portuguese => 'portugali keel';

  @override
  String get japanese => 'Jaapani';

  @override
  String get korean => 'korea keel';

  @override
  String get chinese => 'hiina keel';

  @override
  String get russian => 'vene keel';

  @override
  String get arabic => 'araabia keel';

  @override
  String get hindi => 'hindi';

  @override
  String get dutch => 'hollandi keel';

  @override
  String get swedish => 'rootsi keel';

  @override
  String get norwegian => 'norra keel';

  @override
  String get danish => 'taani keel';

  @override
  String get finnish => 'soome keel';

  @override
  String get polish => 'poola keel';

  @override
  String get ac3Passthrough => 'AC3 läbilaskevõime';

  @override
  String get dtsPassthrough => 'DTS läbipääs';

  @override
  String get trueHdSupport => 'TrueHD tugi';

  @override
  String get enableDtsPassthrough =>
      'Bitivoo DTS-heli ainult AVR-ile; nõuab vastuvõtja tuge ja DTS-i allika rada';

  @override
  String get settingsAudioFallbackCodec => 'Heli varukoodek';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Vali sihtvorming, millesse mitmekanaliline heli transkodeeritakse, kui lähtevoogu ei saa otse esitada ega läbi lasta.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Automaatne tuvastus\n(soovitatav)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(vaikimisi)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(ainult stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(tõhus)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(kadudeta)';

  @override
  String get settingsMaxAudioChannels => 'Helikanalite maksimum';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Määra oma helisüsteemi kanalite maksimum. Rohkemate kanalitega sisu miksitakse alla või teisendatakse sobivaks.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Automaatne tuvastus\n(riistvara vaikeväärtus)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 ruumiline heli';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 kvadrofooniline';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 ruumiline heli';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 ruumiline heli';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 ruumiline heli';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 ruumiline heli';

  @override
  String get settingsAudioPassthroughAdvanced => 'Läbimine (täpsem)';

  @override
  String get settingsAudioCodecPassthrough => 'Koodeki läbilase';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Lubage ainult vormingud, mida teie AVR- või HDMI-pistikupesa toetab.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 läbipääs';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core läbilase';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA läbilaskevõime';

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
  String get settingsAudioTrueHdPassthrough => 'TrueHD läbilase';

  @override
  String get settingsDetectedAudioCapabilities => 'Tuvastatud helivõimalused';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Käitusaja võimekuse hetktõmmis pole veel saadaval.';

  @override
  String get settingsAudioRouteLabel => 'Marsruut';

  @override
  String get settingsAudioDecodeLabel => 'Dekodeerida';

  @override
  String get settingsAudioPassthroughLabel => 'Läbipääs';

  @override
  String get settingsAudioHdRoute => 'HD heli marsruut';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Kõlar';

  @override
  String get settingsAudioRouteHeadphones => 'Kõrvaklapid';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kan. PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Diagnostika';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Video tase';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Videovahemik';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Subtiitrite kodek';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Lubatud helikoodekid';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'HLS MPEG-TS helikoodekid';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'HLS fMP4 helikoodekid';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'audio-spdif läbipääs';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute =>
      'Aktiivne heli marsruut';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Marsruudi HD-heli tugi';

  @override
  String get nightMode => 'Öörežiim';

  @override
  String get compressDynamicRange => 'Dünaamilise ulatuse tihendamine';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'Täiustatud mpv';

  @override
  String get enableCustomMpvConf => 'Luba kohandatud mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Enne taasesituse alustamist rakendage kasutaja määratud mpv.conf';

  @override
  String get unsafeAdvancedMpvOptions => 'Ebaturvalised mpv täpsemad valikud';

  @override
  String get unsafeMpvOptionsDescription =>
      'Lubage laiem mpv-valikute komplekt. Võib rikkuda taasesituskäitumist.';

  @override
  String get hardwareDecoding => 'Riistvara dekodeerimine';

  @override
  String get hardwareDecodingSubtitle =>
      'Võib parandada jõudlust, kuid võib mõnes seadmes põhjustada taasesitusprobleeme.';

  @override
  String get nextUpAndQueuing => 'Järgmine üles ja järjekord';

  @override
  String get nextUpDisplay => 'Järgmine ekraan';

  @override
  String get extended => 'Laiendatud';

  @override
  String get minimal => 'Minimaalne';

  @override
  String get nextUpTimeout => '„Järgmisena“ ooteaeg';

  @override
  String secondsValue(int value) {
    return '$value s';
  }

  @override
  String get mediaQueuing => 'Meedia järjekord';

  @override
  String get autoQueueNextEpisodes =>
      'Pange järgmised osad automaatselt järjekorda';

  @override
  String get stillWatchingPrompt => 'Vaatan endiselt viipa';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Pärast $episodes episoode / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Jätka ja jäta vahele';

  @override
  String get resumeRewind => 'Jätka tagasikerimist';

  @override
  String get unpauseRewind => 'Tühista tagasikerimise paus';

  @override
  String get fiveSeconds => '5 sekundit';

  @override
  String get tenSeconds => '10 sekundit';

  @override
  String get fifteenSeconds => '15 sekundit';

  @override
  String get thirtySeconds => '30 sekundit';

  @override
  String get skipBackLength => 'Jäta vahele pikkus';

  @override
  String get skipForwardLength => 'Jätke pikkus edasi';

  @override
  String get customMpvConfPath => 'Kohandatud mpv.conf tee';

  @override
  String get notSetMpvConf =>
      'Pole määratud. Moon TV proovib rakenduste/andmete kaustades vaikefaili mpv.conf.';

  @override
  String get selectMpvConf => 'Valige mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Stiiliseaded (suurus, värv, nihe) kehtivad tekstipõhistele subtiitritele (SRT, VTT, TTML). ASS/SSA subtiitrid kasutavad oma manustatud stiili, välja arvatud juhul, kui \"ASS/SSA Direct Play\" on välja lülitatud. Bitmap-subtiitreid (PGS, DVB, VobSub) ei saa ümber kujundada.';

  @override
  String get defaultSubtitleLanguage => 'Subtiitrite vaikekeel';

  @override
  String get defaultToNoSubtitles => 'Vaikimisi Subtiitreid pole';

  @override
  String get turnOffSubtitlesByDefault => 'Lülitage subtiitrid vaikimisi välja';

  @override
  String get subtitleSize => 'Subtiitrite suurus';

  @override
  String get textFillColor => 'Teksti täitevärv';

  @override
  String get backgroundColor => 'Taustavärv';

  @override
  String get textStrokeColor => 'Teksti joone värv';

  @override
  String get subtitleCustomization => 'Subtiitrite kohandamine';

  @override
  String get subtitleCustomizationDescription =>
      'Kohandage subtiitrite välimust';

  @override
  String get subtitleMode => 'Subtiitrite režiim';

  @override
  String get subtitleModeFlagged => 'Märgistatud';

  @override
  String get subtitleModeAlways => 'Alati';

  @override
  String get subtitleModeForeign => 'Võõrkeelsed';

  @override
  String get subtitleModeForced => 'Sunnitud';

  @override
  String get subtitleModeFlaggedDescription =>
      'Esitab rajad, mis on meediafaili metaandmetes märgitud „vaikimisi“ või „sunnitud“ radadeks.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Laadib ja kuvab subtiitrid automaatselt iga kord, kui video algab.';

  @override
  String get subtitleModeForeignDescription =>
      'Lülitab subtiitrid automaatselt sisse, kui vaikimisi helirada on võõrkeelne.';

  @override
  String get subtitleModeForcedDescription =>
      'Laadib ainult need subtiitrid, mis on selgesõnaliselt märgitud sunnitud lipuga.';

  @override
  String get subtitleModeNoneDescription =>
      'Keelab subtiitrite automaatse laadimise täielikult.';

  @override
  String get fallbackSubtitleLanguage => 'Varusubtiitrite keel';

  @override
  String get subtitleStream => 'Subtiitrivoog';

  @override
  String get subtitlePreviewText => 'Kiire pruunrebane hüppab üle laisa koera';

  @override
  String get verticalOffset => 'Vertikaalne nihe';

  @override
  String get pgsDirectPlay => 'PGS otsemäng';

  @override
  String get directPlayPgsSubtitles => 'Otsesesitus PGS-i subtiitritega';

  @override
  String get assSsaDirectPlay => 'ASS/SSA otsemäng';

  @override
  String get directPlayAssSsaSubtitles => 'Otsesesitus ASS/SSA subtiitritega';

  @override
  String get white => 'Valge';

  @override
  String get black => 'Must';

  @override
  String get yellow => 'Kollane';

  @override
  String get green => 'Roheline';

  @override
  String get cyan => 'Tsüaan';

  @override
  String get red => 'Punane';

  @override
  String get transparent => 'Läbipaistev';

  @override
  String get semiTransparentBlack => 'Poolläbipaistev must';

  @override
  String get global => 'Globaalne';

  @override
  String get desktop => 'Töölaud';

  @override
  String get mobile => 'Mobiilne';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Laaditi $profile profiili seaded.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile profiili seadete laadimine ebaõnnestus.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Kohalikud seaded sünkrooniti $profile profiiliga.';
  }

  @override
  String get customizationProfile => 'Kohandamise profiil';

  @override
  String get customizationProfileDescription =>
      'Valige laadimiseks, muutmiseks ja sünkroonimiseks profiil. Globaalne kehtib kõikjal, välja arvatud juhul, kui seadme profiil seda alistab. Roheline punkt tähistab teie praegust seadme profiili.';

  @override
  String get loadProfile => 'Laadi profiil';

  @override
  String get syncing => 'Sünkroonimine...';

  @override
  String get syncToProfile => 'Sünkrooni profiiliga';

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
  String get profileSyncHidden => 'Profiili sünkroonimine on peidetud';

  @override
  String get enablePluginSyncDescription =>
      'Profiili juhtelementide kuvamiseks lubage pistikprogrammi seadetes serveri pistikprogrammi sünkroonimine.';

  @override
  String get quality => 'Kvaliteet';

  @override
  String get defaultDownloadQuality => 'Allalaadimise vaikekvaliteet';

  @override
  String get network => 'Võrk';

  @override
  String get wifiOnlyDownloads => 'Allalaadimised ainult WiFi kaudu';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Näita allalaadimisi serveris';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Luba serveri administraatoril näha juhtpaneelil sinu transkodeeritud allalaadimisi';

  @override
  String get onlyDownloadOnWifi =>
      'Laadige alla ainult siis, kui see on ühendatud WiFi-ga';

  @override
  String get storage => 'Säilitamine';

  @override
  String get storageUsed => 'Ladustamine Kasutatud';

  @override
  String get manage => 'Halda';

  @override
  String get calculating => 'Arvutamine...';

  @override
  String get downloadLocation => 'Laadi alla asukoht';

  @override
  String get defaultLabel => 'Vaikimisi';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Salvestage kausta Allalaadimised';

  @override
  String get downloadsVisibleToOtherApps =>
      'Allalaadimised/MoonTV, nähtav teistele rakendustele';

  @override
  String get dangerZone => 'Ohutu tsoon';

  @override
  String get clearAllDownloads => 'Kustuta kõik allalaadimised';

  @override
  String get original => 'Originaal';

  @override
  String get changeDownloadLocation => 'Muutke allalaadimise asukohta';

  @override
  String get changeDownloadLocationDescription =>
      'Uued allalaadimised salvestatakse valitud kausta. Olemasolevad allalaadimised jäävad oma praegusesse asukohta ja neid saab hallata Salvestusruumi seadetes.';

  @override
  String get confirm => 'Kinnita';

  @override
  String get cannotWriteToFolder =>
      'Valitud kausta ei saa kirjutada. Valige mõni muu asukoht või andke talletusload.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Kas salvestada allalaadimiste kausta?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Allalaaditud meedium salvestatakse teie seadme kausta Allalaadimised/MoonTV. Need failid on nähtavad teistele rakendustele, nagu teie galerii või muusikapleier.\n\nOlemasolevad allalaadimised jäävad oma praegusesse asukohta.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Luba';

  @override
  String get clearAllDownloadsWarning =>
      'See kustutab kõik allalaaditud meediumid ja seda ei saa tagasi võtta.';

  @override
  String get clearAll => 'Kustuta kõik';

  @override
  String get navigationStyle => 'Navigeerimisstiil';

  @override
  String get topBar => 'Ülemine riba';

  @override
  String get leftSidebar => 'Vasak külgriba';

  @override
  String get showShuffleButton => 'Näita juhujuhtimisnuppu';

  @override
  String get showGenresButton => 'Žanrite kuvamise nupp';

  @override
  String get showFavoritesButton => 'Kuva lemmikute nupp';

  @override
  String get showLibrariesInToolbar => 'Näita teeke tööriistaribal';

  @override
  String get navbarAlwaysExpanded => 'Näita navigeerimisriba silte alati';

  @override
  String get showSeerrButton => 'Näita „Avastage“ nuppu';

  @override
  String get navbarOpacity => 'Navbari läbipaistmatus';

  @override
  String get navbarColor => 'Navbari värv';

  @override
  String get gray => 'Hall';

  @override
  String get darkBlue => 'Tumesinine';

  @override
  String get purple => 'Lilla';

  @override
  String get teal => 'Sinine';

  @override
  String get navy => 'Merevägi';

  @override
  String get charcoal => 'Süsi';

  @override
  String get brown => 'Pruun';

  @override
  String get darkRed => 'Tumepunane';

  @override
  String get darkGreen => 'Tumeroheline';

  @override
  String get slate => 'Kiltkivi';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Raamatukogu väljapanek';

  @override
  String get posterSize => 'Plakati suurus';

  @override
  String get extraLarge => 'Eriti suur';

  @override
  String get imageType => 'Pildi tüüp';

  @override
  String get posterLabel => 'Plakat';

  @override
  String get thumbnailLabel => 'Pisipilt';

  @override
  String get bannerLabel => 'Bänner';

  @override
  String get overridePerLibrarySettings => 'Alista raamatukogupõhised sätted';

  @override
  String get applyImageTypeToAllLibraries =>
      'Rakenda pilditüüp kõikidele teekidele';

  @override
  String get multiServerLibraries => 'Mitme serveriga raamatukogud';

  @override
  String get showLibrariesFromAllServers =>
      'Kuva kõigi ühendatud serverite teegid';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Luba kaustavaade';

  @override
  String get showFolderBrowsingOption => 'Kuva kaustade sirvimise valik';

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
  String get groupItemsIntoCollections => 'Rühmita üksused kollektsioonidesse';

  @override
  String get hideCollectionAssociatedItems =>
      'Peida kollektsiooniga seotud üksused kogude sirvimisel';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'Kogu rühmitamise teade';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Selle seade kasutamiseks veendu, et serveris on sinu kogu kuvamisseadetes lubatud „Rühmita filmid kollektsioonidesse“ ja/või „Rühmita saated kollektsioonidesse“.';

  @override
  String get libraryVisibility => 'Raamatukogu nähtavus';

  @override
  String get libraryVisibilityDescription =>
      'Avalehe nähtavuse sisse- ja väljalülitamine teegi kaupa. Muudatuste jõustumiseks taaskäivitage Moon TV.';

  @override
  String get showInNavigation => 'Kuva navigeerimisel';

  @override
  String get showInLatestMedia => 'Näita uusimas meedias';

  @override
  String get sourceLibraries => 'Allikate raamatukogud';

  @override
  String get unknown => 'Tundmatu';

  @override
  String get sourceCollections => 'Allikakogud';

  @override
  String get excludedGenres => 'Välistatud žanrid';

  @override
  String get selectAll => 'Valige Kõik';

  @override
  String itemsSelected(int count) {
    return '$count valitud';
  }

  @override
  String get mediaBar => 'Meediumiriba';

  @override
  String get mediaSources => 'Meedia allikad';

  @override
  String get behavior => 'Käitumine';

  @override
  String get seconds => 'sekundit';

  @override
  String get localPreviews => 'Kohalikud eelvaated';

  @override
  String get localPreviewsDescription =>
      'Treileri, meedia ja heli eelvaate seadistamine.';

  @override
  String get mediaBarMode => 'Meediumiriba stiil';

  @override
  String get mediaBarModeDescription =>
      'Valige erinevate meediariba stiilide vahel või lülitage meediariba välja';

  @override
  String get mediaBarModeMoonfin => 'Klassikaline';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Väljas';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Luba meediariba';

  @override
  String get showFeaturedContentSlideshow =>
      'Kuva esiletõstetud sisu slaidiseanss kodus';

  @override
  String get contentType => 'Sisu tüüp';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Filmid ja telesaated';

  @override
  String get moviesOnly => 'Ainult filmid';

  @override
  String get tvShowsOnly => 'Ainult telesaated';

  @override
  String get itemCount => 'Artiklite arv';

  @override
  String get noneSelected => 'Ühtegi pole valitud';

  @override
  String get noneExcluded => 'Pole välistatud';

  @override
  String get autoAdvance => 'Automaatne edasiliikumine';

  @override
  String get autoAdvanceSlides => 'Liikub automaatselt järgmisele slaidile';

  @override
  String get autoAdvanceInterval => 'Automaatse edasiliikumise intervall';

  @override
  String get trailerPreview => 'Treileri eelvaade';

  @override
  String get autoPlayTrailers =>
      'Esitage treilereid automaatselt meediaribal 3 sekundi pärast';

  @override
  String get trailerAudio => 'Treileri heli';

  @override
  String get enableTrailerAudio => 'Luba treilerite heli meediaribal';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'Episoodi eelvaade';

  @override
  String get mediaPreview => 'Meedia eelvaade';

  @override
  String get episodePreviewDescription =>
      'Esitage teravustatud, hõljutatud või pikalt vajutatud kaartidel 30-sekundiline rea eelvaade';

  @override
  String get mediaPreviewDescription =>
      'Esitage teravustatud, hõljutatud või pikalt vajutatud kaartidel 30-sekundiline rea eelvaade';

  @override
  String get previewAudio => 'Heli eelvaade';

  @override
  String get enablePreviewAudio => 'Lubage treileri ja jao eelvaate jaoks heli';

  @override
  String get latestMedia => 'Uusim meedia';

  @override
  String get recentlyReleased => 'Hiljuti välja antud';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Minu meedia';

  @override
  String get myMediaSmall => 'Minu meedia (väike)';

  @override
  String get continueWatching => 'Jätkake vaatamist';

  @override
  String get resumeAudio => 'Jätka heli';

  @override
  String get resumeBooks => 'Jätka raamatuid';

  @override
  String get activeRecordings => 'Aktiivsed salvestused';

  @override
  String get nextUp => 'Järgmine Üles';

  @override
  String get playlists => 'Esitusloendid';

  @override
  String get liveTV => 'Otse-TV';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Avaleht Sektsioonid';

  @override
  String get resetToDefaults => 'Lähtestage vaikeseadetele';

  @override
  String get homeRowPosterSize => 'Kodurea plakati suurus';

  @override
  String get perRowImageTypeSelection => 'Pilditüübi valik rea kohta';

  @override
  String get configureImageTypeForEachRow =>
      'Konfigureerige iga lubatud kodurea pilditüüp';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Ühendage Jätka vaatamist ja Edasi';

  @override
  String get combineBothRows => 'Ühendage mõlemad read üheks koduosaks';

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
  String get fullScreenRows => 'Laiendatud avaekraani read';

  @override
  String get fullScreenRowsDescription =>
      'Näita korraga ainult üht avaekraani rida';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Rea pilditüübi kohta';

  @override
  String get perRowSettings => 'Reapõhised sätted';

  @override
  String get autoLogin => 'Automaatne sisselogimine';

  @override
  String get lastUser => 'Viimane kasutaja';

  @override
  String get currentUser => 'Praegune kasutaja';

  @override
  String get alwaysAuthenticate => 'Autentige alati';

  @override
  String get requirePasswordWithToken =>
      'Nõua parooli isegi salvestatud märgiga';

  @override
  String get confirmExit => 'Kinnitage väljumine';

  @override
  String get showConfirmationBeforeExiting => 'Enne väljumist näita kinnitust';

  @override
  String get blockContentWithRatings => 'Blokeeri sisu järgmiste hinnangutega:';

  @override
  String get noContentRatingsFound =>
      'Sellest serverist ei leitud veel ühtegi sisu reitingut.';

  @override
  String get couldNotLoadServerRatings =>
      'Serveri hinnanguid ei saanud laadida. Kuvatakse ainult salvestatud hinnangud.';

  @override
  String get couldNotRefreshRatings =>
      'Hinnanguid serverist ei saanud värskendada. Kuvatakse salvestatud hinnangud.';

  @override
  String get enablePinCode => 'PIN-koodi lubamine';

  @override
  String get requirePinToAccess => 'Nõua oma kontole juurdepääsuks PIN-koodi';

  @override
  String get changePin => 'Muuda PIN-koodi';

  @override
  String get setNewPinCode => 'Määra uus PIN-kood';

  @override
  String get removePin => 'Eemaldage PIN-kood';

  @override
  String get removePinProtection => 'Eemaldage PIN-koodi kaitse';

  @override
  String get screensaver => 'Ekraanisäästja';

  @override
  String get inAppScreensaver => 'Rakendusesisene ekraanisäästja';

  @override
  String get enableBuiltInScreensaver => 'Lubage sisseehitatud ekraanisäästja';

  @override
  String get mode => 'Režiim';

  @override
  String get libraryArt => 'Raamatukogu Art';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Kell';

  @override
  String get timeout => 'Aegumine';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Hämardamise tase';

  @override
  String get maxAgeRating => 'Maksimaalne vanusepiirang';

  @override
  String get any => 'Ükskõik milline';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Nõua vanusepiirangut';

  @override
  String get onlyShowRatedContent => 'Kuva ainult hinnatud sisu';

  @override
  String get showClock => 'Näita kella';

  @override
  String get displayClockDuringScreensaver => 'Kuva kella ekraanisäästja ajal';

  @override
  String get clockModeStatic => 'Paigal';

  @override
  String get clockModeBouncing => 'Põrkuv';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (kriitikud)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (vaatajaskond)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakriitiline';

  @override
  String get metacriticUser => 'Metacritic (kasutaja)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Postkastd';

  @override
  String get myAnimeList => 'MinuAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Kogukonna hinnang';

  @override
  String get ratings => 'Hinnangud';

  @override
  String get additionalRatings => 'Täiendavad hinnangud';

  @override
  String get showMdbListAndTmdbRatings => 'Kuva MDBList ja TMDB reitingud';

  @override
  String get ratingLabels => 'Reitingusildid';

  @override
  String get showLabelsNextToIcons => 'Kuva sildid hinnanguikoonide kõrval';

  @override
  String get ratingBadges => 'Reitingumärgid';

  @override
  String get showDecorativeBadges =>
      'Kuvage hinnangute taga dekoratiivsed märgid';

  @override
  String get episodeRatings => 'Episoodide hinnangud';

  @override
  String get showRatingsOnEpisodes => 'Kuva üksikute osade hinnangud';

  @override
  String get ratingSources => 'Hinnanguallikad';

  @override
  String get ratingSourcesDescription =>
      'Lubage ja korraldage ümber kogu rakenduses kuvatavad reitinguallikad';

  @override
  String get pluginLabel => 'Moonbase\'i plugin';

  @override
  String get pluginDetected => 'Tuvastati plugin';

  @override
  String get pluginNotDetected => 'Pluginat ei tuvastatud';

  @override
  String get pluginDetectedDescription =>
      'Tuvastati serveri pistikprogramm. Sünkroonimine lubatakse pistikprogrammi esmakordsel leidmisel automaatselt.';

  @override
  String get pluginNotDetectedDescription =>
      'Serveri pistikprogrammi ei tuvastata praegu. Kohalikud seaded kasutavad endiselt oma salvestatud väärtusi või sisseehitatud vaikeseadeid.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nVersioon: $version';
  }

  @override
  String get availableServices => 'Saadaolevad teenused';

  @override
  String get serverPluginSync => 'Serveri pistikprogrammi sünkroonimine';

  @override
  String get syncSettingsWithPlugin =>
      'Sünkroonige seaded serveri pistikprogrammiga';

  @override
  String get whatSyncControls => 'Millised sünkroonimise juhised';

  @override
  String get syncControlsDescription =>
      'Sünkroonimine juhib ainult seda, kas pistikprogrammide tagatud seaded lükatakse serverisse ja tõmmatakse sealt. Kui pistikprogrammi sünkroonimine on lubatud, on profiili valik ja profiili sünkroonimistoimingud jaotises Kohandamise seaded.';

  @override
  String get recentRequests => 'Viimased taotlused';

  @override
  String get recentlyAdded => 'Hiljuti lisatud';

  @override
  String get trending => 'Trendikas';

  @override
  String get popularMovies => 'Populaarsed filmid';

  @override
  String get movieGenres => 'Filmižanrid';

  @override
  String get upcomingMovies => 'Tulevased filmid';

  @override
  String get studios => 'Stuudiokorterid';

  @override
  String get popularSeries => 'Populaarne sari';

  @override
  String get seriesGenres => 'Sarja žanrid';

  @override
  String get upcomingSeries => 'Tulevane seeria';

  @override
  String get networks => 'Võrgud';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Avastage';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Lähtestage read vaikeseadetele';

  @override
  String get enableSeerr => 'Luba „Avastage“';

  @override
  String get showSeerrInNavigation =>
      'Kuva „Avastage“ navigeerimisribal (peab olema serveris seadistatud)';

  @override
  String get seerrUnavailable =>
      'Pole saadaval, kuna „Avastage“ on serveris välja lülitatud.';

  @override
  String get nsfwFilter => 'NSFW filter';

  @override
  String get hideAdultContent =>
      'Peida tulemustes täiskasvanutele mõeldud sisu';

  @override
  String get seerrNotificationsSection => 'Teavitused';

  @override
  String get seerrNotifyNewRequestsTitle => 'Uute taotluste teavitused';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Teavita mind, kui keegi esitab taotluse';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Taotluste uuendused';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Heaks kiidetud, tagasi lükatud ja kogusse lisatud';

  @override
  String get seerrNotifyIssuesTitle => 'Probleemide uuendused';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Uued probleemid, vastused ja lahendused';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'Sisse logitud kui: $username';
  }

  @override
  String get discoverRows => 'Leht „Avastage“';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Valige read, mida lehel „Avastage“ kuvada. Lohistage ümberjärjestamiseks. Teie järjestus liigub kaasa teie teistesse seadmetesse.';

  @override
  String get discoverRowsDescription =>
      'Valige read, mida lehel „Avastage“ kuvada. Lohistage ümberjärjestamiseks.';

  @override
  String get enabled => 'Lubatud';

  @override
  String get hidden => 'Peidetud';

  @override
  String get aboutTitle => 'Umbes';

  @override
  String versionValue(String version) {
    return 'Versioon $version';
  }

  @override
  String get openSourceLicenses => 'Avatud lähtekoodiga litsentsid';

  @override
  String get sourceCode => 'Lähtekood';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Otsige värskendusi kohe';

  @override
  String get checksLatestDesktopRelease =>
      'Kontrollib selle platvormi uusimat töölauaversiooni';

  @override
  String get youAreUpToDate => 'Olete kursis.';

  @override
  String get couldNotCheckForUpdates =>
      'Värskendusi ei saanud praegu kontrollida.';

  @override
  String get noCompatibleUpdate =>
      'Selle platvormi jaoks ei leitud ühilduvat värskenduspaketti.';

  @override
  String get updateChecksNotSupported =>
      'Sellel platvormil värskenduste kontrollimist ei toetata.';

  @override
  String get updateNotificationsDisabled =>
      'Värskenduste märguanded on keelatud.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Palun oodake enne uuesti kontrollimist.';

  @override
  String get latestUpdateAlreadyShown => 'Viimane värskendus on juba näidatud.';

  @override
  String get updateAvailable => 'Värskendus saadaval.';

  @override
  String updateAvailableVersion(String version) {
    return 'Värskendus on saadaval: v$version';
  }

  @override
  String get updateNotifications => 'Teavituste värskendamine';

  @override
  String get showWhenUpdatesAvailable => 'Näita, kui värskendused on saadaval';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Saadaval';
  }

  @override
  String get readReleaseNotes => 'Lugege väljalaskemärkmeid';

  @override
  String get downloadingUpdate => 'Värskenduse allalaadimine...';

  @override
  String get updateDownloadFailed =>
      'Värskenduse allalaadimine ebaõnnestus. Palun proovi uuesti.';

  @override
  String get openReleasesPage => 'Avage väljaannete leht';

  @override
  String get navigation => 'Navigeerimine';

  @override
  String get watchedIndicatorsBackdrops => 'Vaadatud indikaatorid, taustad';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Fookuse värv, vaadatud indikaatorid, taustad';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navibari stiil, tööriistariba nupud, välimus';

  @override
  String get reorderToggleHomeRows =>
      'Koduridade ümberjärjestamine ja vahetamine';

  @override
  String get featuredContentAppearance => 'Esiletõstetud sisu, välimus';

  @override
  String get posterSizeImageTypeFolderView =>
      'Plakati suurus, pildi tüüp, kausta vaade';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB ja reitinguallikad';

  @override
  String get storageLimit => 'Salvestuspiirang';

  @override
  String get noLimit => 'Piiramata';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Pildipuhvri piirang';

  @override
  String get clearImageCache => 'Tühjenda pildipuhver';

  @override
  String get imageCacheCleared => 'Pildipuhver tühjendatud';

  @override
  String get clear => 'Tühjenda';

  @override
  String get browse => 'Sirvige';

  @override
  String get seerr => 'Avastage';

  @override
  String get noResults => 'Tulemusi pole';

  @override
  String get seerrAvailableStatus => 'Saadaval';

  @override
  String get seerrRequestedStatus => 'Soovitud';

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
    return 'Allalaadimine · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importimine';

  @override
  String itemsCount(int count) {
    return '$count Üksused';
  }

  @override
  String get seerrSettings => '„Avastage“ seaded';

  @override
  String get requestMore => 'Küsi lisa';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Taotlus';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Tühista taotlus';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Mängi Moon TV';

  @override
  String requestedByName(String name) {
    return 'Taotleja $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Kinnita';

  @override
  String get declineAction => 'Keeldumine';

  @override
  String get similar => 'Sarnased';

  @override
  String get recommendations => 'Soovitused';

  @override
  String cancelRequestForTitle(String title) {
    return 'Kas tühistada \"$title\" taotlus?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Kas tühistada $count päringud \"$title\"?';
  }

  @override
  String get keep => 'Hoidke';

  @override
  String get itemNotFoundInLibrary => 'Üksust ei leitud teie Moon TV teegist';

  @override
  String get errorSearchingLibrary => 'Viga raamatukogu otsimisel';

  @override
  String budgetAmount(String amount) {
    return 'Eelarve: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Tulu: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Taotlus $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Esitage taotlus';

  @override
  String get allSeasons => 'Kõik aastaajad';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Täpsemad suvandid';

  @override
  String get noServiceServersConfigured =>
      'Ühtegi teenindusserverit pole konfigureeritud';

  @override
  String get server => 'Server';

  @override
  String get qualityProfile => 'Kvaliteediprofiil';

  @override
  String get rootFolder => 'Juurkaust';

  @override
  String get showMore => 'Näita rohkem';

  @override
  String get appearances => 'Esinemised';

  @override
  String get crewSection => 'Meeskond';

  @override
  String ageValue(int age) {
    return 'vanus $age';
  }

  @override
  String get noRequests => 'Taotlusi pole';

  @override
  String get pendingStatus => 'Ootel';

  @override
  String get declinedStatus => 'Keeldutud';

  @override
  String get partiallyAvailable => 'Osaliselt saadaval';

  @override
  String get downloadingStatus => 'Allalaadimine';

  @override
  String get approvedStatus => 'Kinnitatud';

  @override
  String get notRequestedStatus => 'Pole nõutud';

  @override
  String get blocklistedStatus => 'Blokeeritud nimekirjas';

  @override
  String get deletedStatus => 'Kustutatud';

  @override
  String get failedStatus => 'Ebaõnnestus';

  @override
  String get processingStatus => 'Töötlemisel';

  @override
  String modifiedByName(String name) {
    return 'Muutja: $name';
  }

  @override
  String get completedStatus => 'Lõpetatud';

  @override
  String get requestErrorDuplicate => 'Seda pealkirja on juba taotletud';

  @override
  String get requestErrorQuota => 'Taotluste limiit on täis';

  @override
  String get requestErrorBlocklisted => 'See pealkiri on blokeerimisnimekirjas';

  @override
  String get requestErrorNoSeasons => 'Rohkem taotletavaid hooaegu pole';

  @override
  String get requestErrorPermission => 'Sul pole õigust seda taotlust esitada';

  @override
  String get seerrRequestsTitle => 'Taotlused';

  @override
  String get seerrIssuesTitle => 'Probleemid';

  @override
  String get sortNewest => 'Uusimad';

  @override
  String get sortLastModified => 'Viimati muudetud';

  @override
  String get noIssues => 'Probleeme pole';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Jäänud $remaining/$limit filmitaotlust';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Jäänud $remaining/$limit hooajataotlust';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Kuulub kollektsiooni: $name';
  }

  @override
  String get viewCollection => 'Vaata kollektsiooni';

  @override
  String get requestCollection => 'Taotle kollektsiooni';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total filmi · $available saadaval';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Taotle $count filmi';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Taotlemine $current/$total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Taotletud $count filmi';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Taotletud $ok/$total filmi';
  }

  @override
  String get collectionAllRequested =>
      'Kõik filmid on juba saadaval või taotletud';

  @override
  String get reportIssue => 'Teata probleemist';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Heli';

  @override
  String get whatsWrong => 'Mis on valesti?';

  @override
  String get allEpisodes => 'Kõik episoodid';

  @override
  String get episode => 'Episood';

  @override
  String get openStatus => 'Avatud';

  @override
  String get resolvedStatus => 'Lahendatud';

  @override
  String get resolveAction => 'Märgi lahendatuks';

  @override
  String get reopenAction => 'Ava uuesti';

  @override
  String reportedByName(String name) {
    return 'Teataja: $name';
  }

  @override
  String commentsCount(int count) {
    return '$count kommentaari';
  }

  @override
  String get addComment => 'Lisa kommentaar';

  @override
  String get deleteIssueConfirm => 'Kas kustutada see probleem?';

  @override
  String get submitReport => 'Esita teade';

  @override
  String get tmdbScore => 'TMDB skoor';

  @override
  String get releaseDateLabel => 'Väljalaske kuupäev';

  @override
  String get firstAirDateLabel => 'Esimene eetri kuupäev';

  @override
  String get revenueLabel => 'Tulu';

  @override
  String get runtimeLabel => 'Kestus';

  @override
  String get budgetLabel => 'Eelarve';

  @override
  String get originalLanguageLabel => 'Algkeel';

  @override
  String get seasonsLabel => 'Hooajad';

  @override
  String get episodesLabel => 'Episoodid';

  @override
  String get access => 'Juurdepääs';

  @override
  String get add => 'Lisa';

  @override
  String get address => 'Aadress';

  @override
  String get analytics => 'Analüütika';

  @override
  String get catalog => 'Kataloog';

  @override
  String get content => 'Sisu';

  @override
  String get copy => 'Kopeeri';

  @override
  String get create => 'Loo';

  @override
  String get disable => 'Keela';

  @override
  String get done => 'Valmis';

  @override
  String get edit => 'Muuda';

  @override
  String get encoding => 'Kodeerimine';

  @override
  String get error => 'Viga';

  @override
  String get forward => 'Edasi';

  @override
  String get general => 'Üldine';

  @override
  String get go => 'Mine';

  @override
  String get install => 'Installige';

  @override
  String get installed => 'Paigaldatud';

  @override
  String get interval => 'Intervall';

  @override
  String get name => 'Nimi';

  @override
  String get networking => 'Võrgustiku loomine';

  @override
  String get next => 'Järgmine';

  @override
  String get path => 'Tee';

  @override
  String get paused => 'Peatatud';

  @override
  String get permissions => 'load';

  @override
  String get play => 'Esita';

  @override
  String get pause => 'Paus';

  @override
  String get processing => 'Töötlemine';

  @override
  String get profile => 'Profiil';

  @override
  String get provider => 'Pakkuja';

  @override
  String get refresh => 'Värskenda';

  @override
  String get remote => 'Kaugjuhtimispult';

  @override
  String get rename => 'Nimeta ümber';

  @override
  String get revoke => 'Tühista';

  @override
  String get role => 'Roll';

  @override
  String get root => 'Juur';

  @override
  String get run => 'Jookse';

  @override
  String get search => 'Otsi';

  @override
  String get select => 'Valige';

  @override
  String get send => 'Saada';

  @override
  String get sessions => 'Seansid';

  @override
  String get set => 'Määra';

  @override
  String get status => 'Olek';

  @override
  String get stop => 'Peata';

  @override
  String get streaming => 'Voogesitus';

  @override
  String get time => 'Aeg';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Desinstalli';

  @override
  String get up => 'Üles';

  @override
  String get update => 'Värskenda';

  @override
  String get upload => 'Laadi üles';

  @override
  String get unmute => 'Tühista vaigistus';

  @override
  String get mute => 'Vaigista';

  @override
  String get branding => 'Bränding';

  @override
  String get adminDrawerDashboard => 'Armatuurlaud';

  @override
  String get adminDrawerAnalytics => 'Analüütika';

  @override
  String get adminDrawerSettings => 'Seaded';

  @override
  String get adminDrawerBranding => 'Bränding';

  @override
  String get adminDrawerUsers => 'Kasutajad';

  @override
  String get adminDrawerLibraries => 'Meediakogud';

  @override
  String get adminDrawerDisplay => 'Kuva';

  @override
  String get adminDrawerMetadata => 'Metaandmed';

  @override
  String get adminDrawerNfo => 'NFO seaded';

  @override
  String get adminDrawerTranscoding => 'Ümberkodeerimine';

  @override
  String get adminDrawerResume => 'Jätka';

  @override
  String get adminDrawerStreaming => 'Voogesitus';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Seadmed';

  @override
  String get adminDrawerActivity => 'Tegevus';

  @override
  String get adminDrawerNetworking => 'Võrgustiku loomine';

  @override
  String get adminDrawerApiKeys => 'API võtmed';

  @override
  String get adminDrawerBackups => 'Varukoopiad';

  @override
  String get adminDrawerLogs => 'Palgid';

  @override
  String get adminDrawerScheduledTasks => 'Plaanitud ülesanded';

  @override
  String get adminDrawerPlugins => 'Pluginad';

  @override
  String get adminDrawerRepositories => 'Hoidlad';

  @override
  String get adminDrawerLiveTv => 'Otse-TV';

  @override
  String get adminExitTooltip => 'Välju administraatorist';

  @override
  String get adminDashboardLoadFailed => 'Armatuurlaua laadimine ebaõnnestus';

  @override
  String get adminMediaOverview => 'Meedia ülevaade';

  @override
  String get adminMediaTotalsError =>
      'Serveri meediumikogumeid ei saanud laadida.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Kiire lugemine selle kohta, kui palju sisu selles serveris on.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Saadaval on pistikprogrammi värskendused: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Taaskäivitamist vajavad pistikprogrammid: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Ajastatud ülesanded ebaõnnestusid: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Viimased hoiatus-/veakirjed: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Meedia levitamine';

  @override
  String get analyticsVideoCodecs => 'Videokodekid';

  @override
  String get analyticsAudioCodecs => 'Heli kodekid';

  @override
  String get analyticsContainers => 'Konteinerid';

  @override
  String get analyticsTopGenres => 'Parimad žanrid';

  @override
  String get analyticsReleaseYears => 'Väljalaskeaastad';

  @override
  String get analyticsContentRatings => 'Sisu reitingud';

  @override
  String get analyticsRuntimeBuckets => 'Tööaja ämbrid';

  @override
  String get analyticsFileFormats => 'Failivormingud';

  @override
  String get analyticsNoData => 'Andmed pole saadaval.';

  @override
  String get adminServerInfo => 'Serveriteave';

  @override
  String get adminRestartPending => 'Taaskäivitamine Ootel';

  @override
  String get adminServerPaths => 'Serveriteed';

  @override
  String get adminServerActions => 'Serveri toimingud';

  @override
  String get adminRestartServer => 'Taaskäivitage server';

  @override
  String get adminShutdownServer => 'Serveri väljalülitamine';

  @override
  String get adminScanLibraries => 'Skanni raamatukogud';

  @override
  String get adminLibraryScanStarted => 'Teegi skannimine algas';

  @override
  String errorGeneric(String error) {
    return 'Viga: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Serveri taaskäivitamine on pooleli';

  @override
  String get adminServerRebootMessage =>
      'Serveri taaskäivitamine on pooleli, taaskäivitage Moon TV';

  @override
  String get adminActiveSessions => 'Aktiivsed seansid';

  @override
  String get adminSessionsLoadFailed => 'Seansside laadimine ebaõnnestus';

  @override
  String get adminNoActiveSessions => 'Aktiivseid seansse pole';

  @override
  String get adminRecentActivity => 'Hiljutine tegevus';

  @override
  String get adminNoRecentActivity => 'Hiljutine tegevus puudub';

  @override
  String adminCommandFailed(String error) {
    return 'Käsk ebaõnnestus: $error';
  }

  @override
  String get adminSendMessage => 'Saada sõnum';

  @override
  String get adminMessageTextHint => 'Sõnumi tekst';

  @override
  String get adminSetVolume => 'Helitugevuse määramine';

  @override
  String get sessionPrev => 'Eelmine';

  @override
  String get sessionRewind => 'Keri tagasi';

  @override
  String get sessionForward => 'Edasi';

  @override
  String get sessionNext => 'Järgmine';

  @override
  String get sessionVolumeDown => 'Heli –';

  @override
  String get sessionVolumeUp => 'Heli +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Mängib';

  @override
  String get volume => 'Helitugevus';

  @override
  String get actions => 'Tegevused';

  @override
  String get videoCodec => 'Videokodek';

  @override
  String get audioCodec => 'Heli koodek';

  @override
  String get hwAccel => 'Riistvarakiirendus';

  @override
  String get completion => 'Lõpetamine';

  @override
  String get direct => 'Otsene';

  @override
  String get adminDisconnect => 'Katkesta ühendus';

  @override
  String get failedToLoad => 'Laadimine ebaõnnestus';

  @override
  String get adminClearDates => 'Selged kuupäevad';

  @override
  String get adminActivitySeverityAll => 'Kõik raskusastmed';

  @override
  String get adminActivityDateRange => 'Ajavahemik';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Tegevuste logi laadimine ebaõnnestus: $error';
  }

  @override
  String get adminNoActivityEntries => 'Tegevuskirjeid pole';

  @override
  String get adminEditDeviceName => 'Redigeeri seadme nime';

  @override
  String get adminCustomName => 'Kohandatud nimi';

  @override
  String get adminDeviceNameUpdated => 'Seadme nime värskendati';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Seadme värskendamine ebaõnnestus: $error';
  }

  @override
  String get adminDeleteDevice => 'Kustuta seade';

  @override
  String get adminDeviceDeleted => 'Seade kustutatud';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Seadme kustutamine ebaõnnestus: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Kas eemaldada seade \'$name\'? Kasutaja peab selles seadmes uuesti sisse logima.';
  }

  @override
  String get adminDeleteAllDevices => 'Kustuta kõik seadmed';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Kas eemaldada $count seadet? Mõjutatud kasutajad peavad uuesti sisse logima. Sinu praegust seadet see ei puuduta.';
  }

  @override
  String get adminDevicesDeletedAll => 'Seadmed eemaldatud';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Osa seadmeid eemaldati, $count seadet ei õnnestunud eemaldada.';
  }

  @override
  String get adminDevicesLoadFailed => 'Seadmete laadimine ebaõnnestus';

  @override
  String get adminSearchDevices => 'Otsige seadmeid';

  @override
  String get adminThisDevice => 'See seade';

  @override
  String get adminEditName => 'Redigeeri nime';

  @override
  String get adminLibrariesLoadFailed => 'Teekide laadimine ebaõnnestus';

  @override
  String get adminNoLibraries => 'Ühtegi teeki pole konfigureeritud';

  @override
  String get adminScanAllLibraries => 'Kontrollige kõiki teeke';

  @override
  String get adminAddLibrary => 'Lisa raamatukogu';

  @override
  String adminScanFailed(String error) {
    return 'Skannimise käivitamine ebaõnnestus: $error';
  }

  @override
  String get adminRenameLibrary => 'Nimeta raamatukogu ümber';

  @override
  String get adminNewName => 'Uus nimi';

  @override
  String adminLibraryRenamed(String name) {
    return 'Teek nimetati ümber \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Ümbernimetamine ebaõnnestus: $error';
  }

  @override
  String get adminDeleteLibrary => 'Kustuta raamatukogu';

  @override
  String adminLibraryDeleted(String name) {
    return 'Teek \"$name\" on kustutatud';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Teegi kustutamine ebaõnnestus: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Tee lisamine nurjus: $error';
  }

  @override
  String get adminRemovePath => 'Eemalda tee';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Kas eemaldada \"$path\" sellest teegist?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Tee eemaldamine ebaõnnestus: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Teegi valikud on salvestatud';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Valikute salvestamine ebaõnnestus: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Teegi laadimine ebaõnnestus';

  @override
  String get adminNoMediaPaths => 'Meediumiteid pole konfigureeritud';

  @override
  String get adminAddPath => 'Lisa tee';

  @override
  String get adminBrowseFilesystem => 'Sirvige serveri failisüsteemi:';

  @override
  String get adminSaveOptions => 'Salvesta Valikud';

  @override
  String get adminPreferredMetadataLanguage => 'Eelistatud metaandmete keel';

  @override
  String get adminMetadataLanguageHint => 'nt. et, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metaandmete riigikood';

  @override
  String get adminMetadataCountryHint => 'nt. USA, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Teed';

  @override
  String get adminLibraryTabOptions => 'Valikud';

  @override
  String get adminLibraryTabDownloaders => 'Allalaadijad';

  @override
  String get adminLibMetadataSavers => 'Metaandmete salvestajad';

  @override
  String get adminLibSubtitleDownloaders => 'Subtiitrite allalaadijad';

  @override
  String get adminLibLyricDownloaders => 'Laulusõnade allalaadijad';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metaandmete allalaadijad: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Piltide hankijad: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'See server ei paku selle kogutüübi jaoks allalaadijaid.';

  @override
  String get adminLibrarySectionGeneral => 'Üldine';

  @override
  String get adminLibrarySectionMetadata => 'Metaandmed';

  @override
  String get adminLibrarySectionEmbedded => 'Manustatud teave';

  @override
  String get adminLibrarySectionSubtitles => 'Subtiitrid';

  @override
  String get adminLibrarySectionImages => 'Pildid';

  @override
  String get adminLibrarySectionSeries => 'Sarjad';

  @override
  String get adminLibrarySectionMusic => 'Muusika';

  @override
  String get adminLibrarySectionMovies => 'Filmid';

  @override
  String get adminLibRealtimeMonitor => 'Luba reaalajas jälgimine';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Tuvasta failimuudatused ja töötle need automaatselt.';

  @override
  String get adminLibArchiveMediaFiles => 'Käsitle arhiive meediafailidena';

  @override
  String get adminLibEnablePhotos => 'Näita fotosid';

  @override
  String get adminLibSaveLocalMetadata =>
      'Salvesta kujunduspildid meediakaustadesse';

  @override
  String get adminLibRefreshInterval => 'Metaandmete automaatne värskendamine';

  @override
  String get adminLibRefreshNever => 'Mitte kunagi';

  @override
  String get adminLibDefault => 'Vaikimisi';

  @override
  String get adminLibDisplayTitle => 'Kuva';

  @override
  String get adminLibDisplaySection => 'Kogu kuvamine';

  @override
  String get adminLibFolderView =>
      'Näita kaustavaadet tavaliste meediakaustade jaoks';

  @override
  String get adminLibSpecialsInSeasons =>
      'Näita eriosi nende hooaegade sees, kus need eetris olid';

  @override
  String get adminLibGroupMovies => 'Rühmita filmid kollektsioonidesse';

  @override
  String get adminLibGroupShows => 'Rühmita saated kollektsioonidesse';

  @override
  String get adminLibExternalSuggestions => 'Näita soovitustes välist sisu';

  @override
  String get adminLibDateAddedSection => 'Lisamiskuupäeva käitumine';

  @override
  String get adminLibDateAddedLabel => 'Kasuta lisamiskuupäevana';

  @override
  String get adminLibDateAddedImport => 'Kogusse skannimise kuupäev';

  @override
  String get adminLibDateAddedFile => 'Faili loomise kuupäev';

  @override
  String get adminLibMetadataTitle => 'Metaandmed ja pildid';

  @override
  String get adminLibMetadataLangSection => 'Eelistatud metaandmete keel';

  @override
  String get adminLibChaptersSection => 'Peatükid';

  @override
  String get adminLibDummyChapterDuration =>
      'Asenduspeatükkide kestus (sekundites)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Peatükkide pikkus meedia jaoks, millel neid pole. Keelamiseks määra 0.';

  @override
  String get adminLibChapterImageResolution => 'Peatükipiltide eraldusvõime';

  @override
  String get adminLibNfoTitle => 'NFO seaded';

  @override
  String get adminLibNfoHelp =>
      'NFO metaandmed ühilduvad Kodi ja sarnaste klientidega. Seaded kehtivad kõigile kogudele, mis salvestavad NFO metaandmeid.';

  @override
  String get adminLibKodiUser =>
      'Kasutaja, kelle vaatamisandmed NFO failidesse salvestatakse';

  @override
  String get adminLibSaveImagePaths => 'Salvesta pilditeed NFO failidesse';

  @override
  String get adminLibPathSubstitution =>
      'Luba teede asendamine NFO pilditeede jaoks';

  @override
  String get adminLibExtraThumbs =>
      'Kopeeri extrafanart-pildid kausta extrathumbs';

  @override
  String get adminLibNone => 'Puudub';

  @override
  String adminLibRefreshDays(int days) {
    return '$days päeva';
  }

  @override
  String get adminLibEmbeddedTitles => 'Kasuta manustatud pealkirju';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Kasuta manustatud pealkirju lisamaterjalide jaoks';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'Kasuta manustatud episooditeavet';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Luba manustatud subtiitrid';

  @override
  String get adminLibEmbeddedAllowAll => 'Luba kõik';

  @override
  String get adminLibEmbeddedAllowText => 'Ainult tekst';

  @override
  String get adminLibEmbeddedAllowImage => 'Ainult pilt';

  @override
  String get adminLibEmbeddedAllowNone => 'Puudub';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Jäta allalaadimine vahele, kui manustatud subtiitrid on olemas';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Jäta allalaadimine vahele, kui helirada vastab allalaadimise keelele';

  @override
  String get adminLibRequirePerfectMatch => 'Nõua täpset subtiitrite vastet';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Salvesta subtiitrid meediakaustadesse';

  @override
  String get adminLibChapterImageExtraction => 'Eralda peatükipildid';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Eralda peatükipildid kogu skannimise ajal';

  @override
  String get adminLibTrickplayExtraction => 'Luba Trickplay piltide eraldamine';

  @override
  String get adminLibTrickplayDuringScan =>
      'Eralda Trickplay pildid kogu skannimise ajal';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Salvesta Trickplay pildid meediakaustadesse';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Ühenda automaatselt sarjad, mis on jaotatud mitme kausta vahel';

  @override
  String get adminLibSeasonZeroName => 'Nullhooaja kuvatav nimi';

  @override
  String get adminLibLufsScan => 'Luba LUFS-skannimine heli normaliseerimiseks';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Eelista mittestandardset esitajasilti';

  @override
  String get adminLibAutoAddToCollection =>
      'Lisa filmid automaatselt kollektsioonidesse';

  @override
  String get adminLibraryNameRequired => 'Teegi nimi on kohustuslik';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Teegi loomine ebaõnnestus: $error';
  }

  @override
  String get adminLibraryName => 'Raamatukogu nimi';

  @override
  String get adminSelectedPaths => 'Valitud teed:';

  @override
  String get adminNoPathsAdded => 'Teed pole lisatud (saab hiljem lisada)';

  @override
  String get adminCreateLibrary => 'Loo raamatukogu';

  @override
  String get paths => 'Teed:';

  @override
  String get adminDisableUser => 'Kasutaja keelamine';

  @override
  String get adminEnableUser => 'Luba kasutaja';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Kas keelata $name? Nad ei saa sisse logida.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Kas lubada $name? Nad saavad uuesti sisse logida.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Kasutaja \"$name\" on keelatud';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Kasutaja \"$name\" on lubatud';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Kasutajapoliitika värskendamine ebaõnnestus: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Kasutajate laadimine ebaõnnestus';

  @override
  String get adminSearchUsers => 'Otsige kasutajaid';

  @override
  String get adminEditUser => 'Redigeeri kasutajat';

  @override
  String get adminAddUser => 'Lisa kasutaja';

  @override
  String adminUserCreateFailed(String error) {
    return 'Kasutaja loomine ebaõnnestus: $error';
  }

  @override
  String get adminCreateUser => 'Loo kasutaja';

  @override
  String get adminPasswordOptional => 'Parool (valikuline)';

  @override
  String get adminUsernameRequired => 'Kasutajanimi ei tohi olla tühi';

  @override
  String get adminNoProfileChanges => 'Salvestatavaid profiilimuudatusi pole';

  @override
  String get adminProfileSaved => 'Profiil salvestatud';

  @override
  String adminSaveFailed(String error) {
    return 'Salvestamine ebaõnnestus: $error';
  }

  @override
  String get adminPermissionsSaved => 'Load salvestatud';

  @override
  String get adminPasswordsMismatch => 'Paroolid ei ühti';

  @override
  String adminFailed(String error) {
    return 'Ebaõnnestunud: $error';
  }

  @override
  String get adminUserLoadFailed => 'Kasutaja laadimine ebaõnnestus';

  @override
  String get adminBackToUsers => 'Tagasi kasutajate juurde';

  @override
  String get adminSaveProfile => 'Salvesta profiil';

  @override
  String get adminDeleteUser => 'Kustuta kasutaja';

  @override
  String get admin => 'Logo';

  @override
  String get adminFullAccessWarning =>
      'Administraatoritel on täielik juurdepääs serverile. Andke ettevaatusega.';

  @override
  String get administrator => 'Administraator';

  @override
  String get adminHiddenUser => 'Varjatud kasutaja';

  @override
  String get disabled => 'Keelatud';

  @override
  String get adminAllowMediaPlayback => 'Luba meedia taasesitus';

  @override
  String get adminAllowAudioTranscoding => 'Luba heli ümberkodeerimine';

  @override
  String get adminAllowVideoTranscoding => 'Luba video ümberkodeerimine';

  @override
  String get adminAllowRemuxing => 'Luba uuesti segada';

  @override
  String get adminForceRemoteTranscoding =>
      'Kaugallika ümberkodeerimise sundimine';

  @override
  String get adminAllowContentDeletion => 'Luba sisu kustutamine';

  @override
  String get adminAllowContentDownloading => 'Luba sisu allalaadimine';

  @override
  String get adminAllowPublicSharing => 'Luba avalik jagamine';

  @override
  String get adminAllowRemoteControl =>
      'Lubage teiste kasutajate kaugjuhtimine';

  @override
  String get adminAllowSharedDeviceControl => 'Luba jagatud seadme juhtimine';

  @override
  String get adminAllowRemoteAccess => 'Luba kaugjuurdepääs';

  @override
  String get adminRemoteBitrateLimit => 'Kaugkliendi bitikiiruse limiit (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Jätke piiranguteta tühjaks';

  @override
  String get adminMaxActiveSessions => 'Aktiivsete seansside maksimaalne arv';

  @override
  String get adminAllowLiveTvAccess => 'Luba otsetelevisiooni juurdepääs';

  @override
  String get adminAllowLiveTvManagement => 'Luba otse-TV haldamine';

  @override
  String get adminAllowCollectionManagement => 'Luba kogude haldamine';

  @override
  String get adminAllowSubtitleManagement => 'Luba subtiitrite haldamine';

  @override
  String get adminAllowLyricManagement => 'Luba laulusõnade haldamine';

  @override
  String get adminSavePermissions => 'Salvesta load';

  @override
  String get adminEnableAllLibraryAccess =>
      'Luba juurdepääs kõikidele raamatukogudele';

  @override
  String get adminSaveAccess => 'Salvesta juurdepääs';

  @override
  String get adminChangePassword => 'Muuda parooli';

  @override
  String get adminNewPassword => 'Uus parool';

  @override
  String get adminConfirmPassword => 'Kinnitage parool';

  @override
  String get adminSetPassword => 'Määra parool';

  @override
  String get adminResetPassword => 'Lähtestage parool';

  @override
  String get adminPasswordReset => 'Parooli lähtestamine';

  @override
  String get adminPasswordUpdated => 'Parool uuendatud';

  @override
  String get adminUserSettings => 'Kasutaja seaded';

  @override
  String get adminLibraryAccess => 'Juurdepääs raamatukogule';

  @override
  String get adminDeviceAndChannelAccess => 'Juurdepääs seadmele ja kanalile';

  @override
  String get adminEnableAllDevices => 'Luba juurdepääs kõikidele seadmetele';

  @override
  String get adminEnableAllChannels => 'Luba juurdepääs kõikidele kanalitele';

  @override
  String get adminParentalControl => 'Vanemlik järelevalve';

  @override
  String get adminMaxParentalRating => 'Suurim lubatud vanusepiirang';

  @override
  String get adminMaxParentalRatingHint =>
      'Sellest kõrgema piiranguga sisu peidetakse selle kasutaja eest.';

  @override
  String get adminParentalRatingNone => 'Puudub';

  @override
  String get adminBlockUnratedItems =>
      'Blokeeri üksused, mille vanusepiirangu teave puudub või on tundmatu';

  @override
  String get adminUnratedBook => 'Raamatud';

  @override
  String get adminUnratedChannelContent => 'Kanalid';

  @override
  String get adminUnratedLiveTvChannel => 'Otse-TV';

  @override
  String get adminUnratedMovie => 'Filmid';

  @override
  String get adminUnratedMusic => 'Muusika';

  @override
  String get adminUnratedTrailer => 'Treilerid';

  @override
  String get adminUnratedSeries => 'Sarjad';

  @override
  String get adminAccessSchedules => 'Juurdepääsu ajakavad';

  @override
  String get adminAccessSchedulesHint =>
      'Luba juurdepääs ainult allpool määratud aegadel. Kui ajakava pole määratud, on juurdepääs lubatud kogu päeva.';

  @override
  String get adminAddSchedule => 'Lisa ajakava';

  @override
  String get adminScheduleDay => 'Päev';

  @override
  String get adminScheduleStart => 'Algus';

  @override
  String get adminScheduleEnd => 'Lõpp';

  @override
  String get adminDayEveryday => 'Iga päev';

  @override
  String get adminDayWeekday => 'Argipäev';

  @override
  String get adminDayWeekend => 'Nädalavahetus';

  @override
  String get adminDaySunday => 'Pühapäev';

  @override
  String get adminDayMonday => 'Esmaspäev';

  @override
  String get adminDayTuesday => 'Teisipäev';

  @override
  String get adminDayWednesday => 'Kolmapäev';

  @override
  String get adminDayThursday => 'Neljapäev';

  @override
  String get adminDayFriday => 'Reede';

  @override
  String get adminDaySaturday => 'Laupäev';

  @override
  String get adminAllowedTags => 'Lubatud sildid';

  @override
  String get adminAllowedTagsHint =>
      'Näidatakse ainult nende siltidega sisu. Kõige lubamiseks jäta tühjaks.';

  @override
  String get adminBlockedTags => 'Blokeeritud sildid';

  @override
  String get adminBlockedTagsHint =>
      'Nende siltidega sisu peidetakse selle kasutaja eest.';

  @override
  String get adminAddTag => 'Lisa silt';

  @override
  String get adminEnabledDevices => 'Lubatud seadmed';

  @override
  String get adminEnabledChannels => 'Lubatud kanalid';

  @override
  String get adminAuthProvider => 'Autentimisteenuse pakkuja';

  @override
  String get adminPasswordResetProvider => 'Parooli lähtestamise pakkuja';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Ebaõnnestunud sisselogimiskatsete maksimum enne lukustamist';

  @override
  String get adminLoginAttemptsHint =>
      'Vaikeväärtuse jaoks määra 0 või lukustamise keelamiseks -1.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay juurdepääs';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Luba rühmade loomine ja nendega liitumine';

  @override
  String get adminSyncPlayJoin => 'Luba rühmadega liitumine';

  @override
  String get adminSyncPlayNone => 'Juurdepääs puudub';

  @override
  String get adminContentDeletionFolders => 'Luba sisu kustutamine kaustadest';

  @override
  String get adminResetPasswordWarning =>
      'See eemaldab parooli. Kasutaja saab sisse logida ilma paroolita.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Server tagastas HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Kas olete kindel, et soovite kustutada $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Kasutaja \"$name\" on kustutatud';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Kasutaja kustutamine ebaõnnestus: $error';
  }

  @override
  String get adminCreateApiKey => 'Looge API võti';

  @override
  String get adminAppName => 'Rakenduse nimi';

  @override
  String get adminApiKeyCreated => 'API võti loodud';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Võtme loomine õnnestus. Server ei tagastanud luba. Kontrollige serveri API võtmeid.';

  @override
  String get adminKeyCopied => 'Võti kopeeriti lõikelauale';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Võtme loomine ebaõnnestus: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Serveri vastusest puudub võtmemärk';

  @override
  String get adminRevokeApiKey => 'Tühista API võti';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Kas tühistada $name võti?';
  }

  @override
  String get adminApiKeyRevoked => 'API võti tühistati';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Võtme tühistamine ebaõnnestus: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API võtmete laadimine ebaõnnestus';

  @override
  String get adminApiKeysTitle => 'API võtmed';

  @override
  String get adminCreateKey => 'Loo võti';

  @override
  String get adminNoApiKeys => 'API võtmeid ei leitud';

  @override
  String get adminUnknownApp => 'Tundmatu rakendus';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nLoodud: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Loo varukoopia';

  @override
  String get adminBackupInclude => 'Vali, mida varukoopiasse kaasata.';

  @override
  String get adminBackupDatabase => 'Andmebaas';

  @override
  String get adminBackupDatabaseAlways => 'Alati kaasatud';

  @override
  String get adminBackupMetadata => 'Metaandmed';

  @override
  String get adminBackupSubtitles => 'Subtiitrid';

  @override
  String get adminBackupTrickplay => 'Trickplay pildid';

  @override
  String get adminCreatingBackup => 'Varukoopia loomine...';

  @override
  String get adminBackupCreated => 'Varundamine õnnestus';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Varukoopia loomine ebaõnnestus: $error';
  }

  @override
  String get adminBackupPathMissing => 'Serveri vastuses puudub varutee';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Manifesti laadimine ebaõnnestus: $error';
  }

  @override
  String get adminConfirmRestore => 'Kinnitage taastamine';

  @override
  String get adminRestoringBackup => 'Varukoopia taastamine...';

  @override
  String adminRestoreFailed(String error) {
    return 'Varukoopia taastamine ebaõnnestus: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Varukoopiate laadimine ebaõnnestus';

  @override
  String get adminCreateBackup => 'Loo varukoopia';

  @override
  String get adminNoBackups => 'Varukoopiaid ei leitud';

  @override
  String get adminViewDetails => 'Kuva üksikasjad';

  @override
  String get restore => 'Taasta';

  @override
  String get adminLogsLoadFailed => 'Serveri logide laadimine ebaõnnestus';

  @override
  String get adminNoLogFiles => 'Logifaile ei leitud';

  @override
  String get adminLogCopied => 'Logi kopeeriti lõikelauale';

  @override
  String get adminSaveLogFile => 'Salvesta logifail';

  @override
  String adminSavedTo(String path) {
    return 'Salvestatud aadressile $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Faili salvestamine nurjus: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName laadimine nurjus';
  }

  @override
  String get adminSearchInLog => 'Otsi logist';

  @override
  String get adminNoMatchingLines => 'Ühtegi sobivat rida pole';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Ülesannete laadimine ebaõnnestus: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Ajastatud ülesandeid ei leitud';

  @override
  String get adminNoTasksMatchFilter =>
      'Praegusele filtrile ei vasta ükski ülesanne';

  @override
  String adminTaskStartFailed(String error) {
    return 'Ülesande käivitamine ebaõnnestus: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Ülesande peatamine ebaõnnestus: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Ülesande laadimine ebaõnnestus: $error';
  }

  @override
  String get adminRunNow => 'Jookse kohe';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Päästiku eemaldamine ebaõnnestus: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Päästiku lisamine nurjus: $error';
  }

  @override
  String get adminLastExecution => 'Viimane hukkamine';

  @override
  String get adminTriggers => 'Päästikud';

  @override
  String get adminAddTrigger => 'Lisa päästik';

  @override
  String get adminNoTriggers => 'Päästikuid pole konfigureeritud';

  @override
  String get adminTriggerType => 'Päästiku tüüp';

  @override
  String get adminTimeLimit => 'Ajapiirang (valikuline)';

  @override
  String get adminNoLimit => 'Piiramata';

  @override
  String adminHours(String hours) {
    return '$hours tund(a)';
  }

  @override
  String get adminDayOfWeek => 'Nädalapäev';

  @override
  String get adminSearchPlugins => 'Otsi pluginaid...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Plugina ümberlülitamine nurjus: $error';
  }

  @override
  String get adminUninstallPlugin => 'Desinstallige pistikprogramm';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Kas olete kindel, et soovite desinstallida \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Plugina desinstallimine ebaõnnestus: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Paketi installimine nurjus: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Värskenduse installimine ebaõnnestus: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Pluginate laadimine ebaõnnestus: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Ükski pistikprogramm ei vasta teie otsingule';

  @override
  String get adminNoPluginsInstalled => 'Pluginaid pole installitud';

  @override
  String adminInstallUpdate(String version) {
    return 'Installige värskendus (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Kataloogi laadimine ebaõnnestus: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Ükski pakend ei vasta teie otsingule';

  @override
  String get adminNoPackagesAvailable => 'Paketid pole saadaval';

  @override
  String get adminExperimentalIntegration => 'Eksperimentaalne integratsioon';

  @override
  String get adminExperimentalWarning =>
      'Pistikprogrammide seadete integreerimine on veel eksperimentaalne. Mõnda seadete lehte ei pruugita õigesti renderdada.';

  @override
  String get continueAction => 'Jätka';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" eemaldatakse pärast serveri taaskäivitamist';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Desinstallimine ebaõnnestus: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '\"$name\" värskendamine v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'Seadeid ei saa avada: autentimisluba puudub.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Plugina laadimine nurjus: $error';
  }

  @override
  String get adminPluginNotFound => 'Pluginat ei leitud';

  @override
  String adminPluginVersion(String version) {
    return 'Versioon $version';
  }

  @override
  String get adminEnablePlugin => 'Luba pistikprogramm';

  @override
  String get adminPluginSettingsPage => 'Pistikprogrammi seadete leht';

  @override
  String get adminRevisionHistory => 'Läbivaatamise ajalugu';

  @override
  String get adminNoChangelog => 'Muudatuste logi pole saadaval.';

  @override
  String get adminRemoveRepository => 'Eemalda hoidla';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Kas olete kindel, et soovite \"$name\" eemaldada?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Hoidlate salvestamine ebaõnnestus: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Hoidlate laadimine ebaõnnestus: $error';
  }

  @override
  String get adminRepositoryNameHint => 'nt. Jellyfin stabiilne';

  @override
  String get adminRepositoryUrl => 'Hoidla URL';

  @override
  String get adminAddEntry => 'Lisa kirje';

  @override
  String get adminInvalidUrl => 'Vigane URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Plugina seadeid ei saa laadida: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri ei saanud avada';
  }

  @override
  String get adminOpenInBrowser => 'Avage brauseris';

  @override
  String get adminOpenExternally => 'Avage väliselt';

  @override
  String get adminGeneralSettings => 'Üldsätted';

  @override
  String get adminServerName => 'Serveri nimi';

  @override
  String get adminPreferredMetadataCountry => 'Eelistatud metaandmete riik';

  @override
  String get adminCachePath => 'Vahemälu tee';

  @override
  String get adminMetadataPath => 'Metaandmete tee';

  @override
  String get adminLibraryScanConcurrency => 'Raamatukogu skannimise samaaegsus';

  @override
  String get adminParallelImageEncodingLimit =>
      'Kujutise paralleelse kodeerimise piirang';

  @override
  String get adminSlowResponseThreshold => 'Aeglase reageerimise lävi (ms)';

  @override
  String get adminBrandingSaved => 'Brändiseaded on salvestatud';

  @override
  String get adminBrandingLoadFailed => 'Brändiseadete laadimine ebaõnnestus';

  @override
  String get adminLoginDisclaimer => 'Sisselogimisest loobumine';

  @override
  String get adminLoginDisclaimerHint => 'HTML kuvatakse sisselogimisvormi all';

  @override
  String get adminCustomCss => 'Kohandatud CSS';

  @override
  String get adminCustomCssHint => 'Veebiliidesele rakendatud kohandatud CSS';

  @override
  String get adminEnableSplashScreen => 'Luba pritskuva';

  @override
  String get adminStreamingSaved => 'Voogesituse seaded on salvestatud';

  @override
  String get adminStreamingLoadFailed =>
      'Voogesituse seadete laadimine ebaõnnestus';

  @override
  String get adminStreamingDescription =>
      'Määrake kaugühenduste jaoks globaalsed voogesituse bitikiiruse piirangud.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Kaugkliendi bitikiiruse limiit (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Jätke tühjaks või 0 piiramatuks';

  @override
  String get adminPlaybackSaved => 'Taasesituse seaded on salvestatud';

  @override
  String get adminPlaybackLoadFailed =>
      'Taasesituse seadete laadimine ebaõnnestus';

  @override
  String get adminPlaybackTranscoding => 'Taasesitus / ümberkodeerimine';

  @override
  String get adminHardwareAcceleration => 'Riistvaraline kiirendus';

  @override
  String get adminVaapiDevice => 'VA-API seade';

  @override
  String get adminEnableHardwareEncoding => 'Luba riistvaraline kodeering';

  @override
  String get adminEnableHardwareDecoding => 'Riistvara dekodeerimise lubamine:';

  @override
  String get adminEncodingThreads => 'Kodeerimislõngad';

  @override
  String get adminAutomatic => '0 = automaatne';

  @override
  String get adminTranscodingTempPath => 'Transkodeerimise temp tee';

  @override
  String get adminEnableFallbackFont => 'Luba varufont';

  @override
  String get adminFallbackFontPath => 'Varufondi tee';

  @override
  String get adminAllowSegmentDeletion => 'Luba segmendi kustutamine';

  @override
  String get adminSegmentKeepSeconds => 'Segmendi säilitamine (sekundites)';

  @override
  String get adminThrottleBuffering => 'Drosselklapi puhverdus';

  @override
  String get adminTrickplaySaved => 'Trickplay seaded on salvestatud';

  @override
  String get adminTrickplayLoadFailed =>
      'Trickplay seadete laadimine ebaõnnestus';

  @override
  String get adminEnableHardwareAcceleration => 'Luba riistvaraline kiirendus';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Luba ainult võtmeraami ekstraheerimine';

  @override
  String get adminKeyFrameSubtitle => 'Kiirem, kuid väiksem täpsus';

  @override
  String get adminScanBehavior => 'Skaneerimise käitumine';

  @override
  String get adminProcessPriority => 'Protsessi prioriteet';

  @override
  String get adminImageSettings => 'Pildi seaded';

  @override
  String get adminIntervalMs => 'Intervall (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Kui sageli kaadreid jäädvustada';

  @override
  String get adminWidthResolutions => 'Laiuse eraldusvõimed';

  @override
  String get adminTileWidth => 'Plaatide laius';

  @override
  String get adminTileHeight => 'Plaatide kõrgus';

  @override
  String get adminQualitySubtitle =>
      'Madalamad väärtused = parem kvaliteet, suuremad failid';

  @override
  String get adminProcessThreads => 'Töötle niidid';

  @override
  String get adminResumeSaved => 'Jätkamisseaded on salvestatud';

  @override
  String get adminResumeLoadFailed => 'Jätkamisseadete laadimine ebaõnnestus';

  @override
  String get adminResumeDescription =>
      'Seadistage, millal tuleks sisu märkida osaliselt või täielikult esitatuks.';

  @override
  String get adminMinResumePercentage => 'Minimaalne jätkamise protsent';

  @override
  String get adminMinResumeSubtitle =>
      'Edenemise salvestamiseks tuleb sisu esitada sellest protsendist üle';

  @override
  String get adminMaxResumePercentage => 'Maksimaalne jätkamise protsent';

  @override
  String get adminMaxResumeSubtitle =>
      'Pärast seda protsenti loetakse sisu täielikult esitatuks';

  @override
  String get adminMinResumeDuration =>
      'Jätkamise minimaalne kestus (sekundites)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Sellest lühemaid esemeid ei saa jätkata';

  @override
  String get audiobooks => 'Audioraamatud';

  @override
  String get adminMinAudiobookResume =>
      'Audioraamatute jätkamise minimaalne protsent';

  @override
  String get adminMaxAudiobookResume =>
      'Maksimaalne audioraamatu jätkamise protsent';

  @override
  String get adminNetworkingSaved =>
      'Võrguseaded on salvestatud. Vajalik võib olla serveri taaskäivitamine.';

  @override
  String get adminNetworkingLoadFailed => 'Võrguseadete laadimine ebaõnnestus';

  @override
  String get adminNetworkingWarning =>
      'Võrguseadete muutmine võib nõuda serveri taaskäivitamist.';

  @override
  String get adminEnableRemoteAccess => 'Luba kaugjuurdepääs';

  @override
  String get ports => 'Sadamad';

  @override
  String get adminHttpPort => 'HTTP port';

  @override
  String get adminHttpsPort => 'HTTPS-port';

  @override
  String get adminPublicHttpsPort => 'Avalik HTTPS-port';

  @override
  String get adminBaseUrl => 'Baas-URL';

  @override
  String get adminBaseUrlHint => 'nt /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Luba HTTPS';

  @override
  String get adminLocalNetwork => 'Kohalik võrk';

  @override
  String get adminLocalNetworkAddresses => 'Kohaliku võrgu aadressid';

  @override
  String get adminKnownProxies => 'Tuntud puhverserverid';

  @override
  String get adminRemoteIpFilter => 'Kaug-IP-filter';

  @override
  String get adminRemoteIpFilterEntries => 'Kaug-IP-filter';

  @override
  String get adminCertificatePath => 'Sertifikaadi tee';

  @override
  String get whitelist => 'Valge nimekiri';

  @override
  String get blacklist => 'Must nimekiri';

  @override
  String get notSet => 'Pole määratud';

  @override
  String get adminMetadataSaved => 'Metaandmed salvestatud';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Metaandmete laadimine ebaõnnestus: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Metaandmete salvestamine ebaõnnestus: $error';
  }

  @override
  String get adminRefreshMetadata => 'Värskenda metaandmeid';

  @override
  String get recursive => 'Rekursiivne';

  @override
  String get adminReplaceAllMetadata => 'Asendage kõik metaandmed';

  @override
  String get adminReplaceAllImages => 'Asenda kõik pildid';

  @override
  String get adminMetadataRefreshRequested =>
      'Taotleti metaandmete värskendamist';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Metaandmete värskendamine ebaõnnestus: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Kaugvasteid ei leitud';

  @override
  String get adminRemoteResults => 'Kaugtulemused';

  @override
  String get adminRemoteMetadataApplied => 'Kaugmetaandmed on rakendatud';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Kaugotsing ebaõnnestus: $error';
  }

  @override
  String get adminUpdateContentType => 'Värskenda sisutüüpi';

  @override
  String get adminContentType => 'Sisu tüüp';

  @override
  String get adminContentTypeUpdated => 'Sisutüüp on värskendatud';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Sisutüübi värskendamine ebaõnnestus: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Metaandmete redaktori laadimine ebaõnnestus';

  @override
  String get adminNoPeopleEntries => 'Inimesi sissekandeid pole';

  @override
  String get adminNoExternalIds => 'Väliseid ID-sid pole saadaval';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType pilti värskendati';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Pildi allalaadimine ebaõnnestus: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Toetamata pildivorming';

  @override
  String get adminImageReadFailed => 'Valitud pildi lugemine ebaõnnestus';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType pilt on üles laaditud';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Pildi üleslaadimine ebaõnnestus: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Kustuta $imageType pilt';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType pilt kustutatud';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Pildi kustutamine ebaõnnestus: $error';
  }

  @override
  String get adminAllProviders => 'Kõik pakkujad';

  @override
  String get adminNoRemoteImages => 'Kaugpilte ei leitud';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Tuneri leidmine ebaõnnestus: $error';
  }

  @override
  String get adminAddTuner => 'Lisage tuuner';

  @override
  String get adminEditTuner => 'Muuda tuunerit';

  @override
  String get adminTunerTypeM3u => 'M3U tuuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Fail või URL';

  @override
  String get adminTunerIpAddress => 'Tuuneri IP-aadress';

  @override
  String get adminTunerFriendlyName => 'Kuvatav nimi';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Samaaegsete ühenduste piirang';

  @override
  String get adminTunerCountHelp =>
      'Voogude maksimaalne arv, mida tuuner korraga lubab. Piiramatu jaoks määra 0.';

  @override
  String get adminTunerFallbackBitrate =>
      'Voogedastuse varubitikiiruse ülempiir';

  @override
  String get adminTunerImportFavoritesOnly => 'Impordi ainult lemmikkanalid';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Luba riistvaraline transkodeerimine';

  @override
  String get adminTunerAllowFmp4 => 'Luba fMP4 transkodeerimiskonteiner';

  @override
  String get adminTunerAllowStreamSharing => 'Luba voo jagamine';

  @override
  String get adminTunerEnableStreamLooping => 'Luba voo kordamine';

  @override
  String get adminTunerIgnoreDts => 'Eira DTS-i';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Loe sisendit algsel kaadrisagedusel';

  @override
  String get adminEditProvider => 'Muuda pakkujat';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Fail või URL';

  @override
  String get adminXmltvMoviePrefix => 'Filmide eesliide';

  @override
  String get adminXmltvMovieCategories => 'Filmikategooriad';

  @override
  String get adminXmltvCategoriesHelp =>
      'Eralda mitu kategooriat püstkriipsuga.';

  @override
  String get adminXmltvKidsCategories => 'Lastesaadete kategooriad';

  @override
  String get adminXmltvNewsCategories => 'Uudistekategooriad';

  @override
  String get adminXmltvSportsCategories => 'Spordikategooriad';

  @override
  String get adminSdUsername => 'Kasutajanimi';

  @override
  String get adminSdPassword => 'Parool';

  @override
  String get adminSdCountry => 'Riik';

  @override
  String get adminSdCountrySelect => 'Vali riik';

  @override
  String get adminSdPostalCode => 'Postiindeks';

  @override
  String get adminSdGetListings => 'Hangi kavad';

  @override
  String get adminSdListings => 'Kavad';

  @override
  String get adminEnableAllTuners => 'Luba kõik tuunerid';

  @override
  String get adminTunerType => 'Tuneri tüüp';

  @override
  String get adminTunerAdded => 'Tuner lisatud';

  @override
  String adminTunerAddFailed(String error) {
    return 'Tuneri lisamine nurjus: $error';
  }

  @override
  String get adminAddGuideProvider => 'Lisage juhendi pakkuja';

  @override
  String get adminProviderType => 'Pakkuja tüüp';

  @override
  String get adminProviderAdded => 'Pakkuja lisatud';

  @override
  String adminProviderAddFailed(String error) {
    return 'Teenusepakkuja lisamine ebaõnnestus: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Tuneri eemaldamine ebaõnnestus: $error';
  }

  @override
  String get adminTunerResetRequested => 'Tuneri lähtestamist taotleti';

  @override
  String adminTunerResetFailed(String error) {
    return 'Tuneri lähtestamine ebaõnnestus: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'See tuuneritüüp ei toeta lähtestamist.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Teenusepakkuja eemaldamine ebaõnnestus: $error';
  }

  @override
  String get adminRecordingSettings => 'Salvestusseaded';

  @override
  String get adminPrePadding => 'Eelpolster (minutites)';

  @override
  String get adminPostPadding => 'Järeltäide (minutites)';

  @override
  String get adminRecordingPath => 'Salvestustee';

  @override
  String get adminSeriesRecordingPath => 'Sarja salvestustee';

  @override
  String get adminMovieRecordingPath => 'Filmisalvestiste tee';

  @override
  String get adminGuideDays => 'Kavaandmete päevade arv';

  @override
  String get adminGuideDaysAuto => 'Automaatne';

  @override
  String adminGuideDaysValue(int days) {
    return '$days päeva';
  }

  @override
  String get adminRecordingPostProcessor => 'Järeltöötlusrakenduse tee';

  @override
  String get adminRecordingPostProcessorArgs => 'Järeltöötleja argumendid';

  @override
  String get adminSaveRecordingNfo => 'Salvesta salvestise NFO metaandmed';

  @override
  String get adminSaveRecordingImages => 'Salvesta salvestise pildid';

  @override
  String get adminLiveTvSectionTiming => 'Ajastus';

  @override
  String get adminLiveTvSectionPaths => 'Salvestamise teed';

  @override
  String get adminLiveTvSectionPostProcessing => 'Järeltöötlus';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Kavaandmed: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'Salvestusseaded on salvestatud';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Seadete salvestamine ebaõnnestus: $error';
  }

  @override
  String get adminSetChannelMappings => 'Kanalite vastendamise määramine';

  @override
  String get adminMappingJson => 'JSON-i kaardistamine';

  @override
  String get adminMappingJsonHint =>
      'Näide: JSON-i kasuliku koormuse vastendamine';

  @override
  String get adminChannelMappingsUpdated => 'Kanalite vastendusi värskendati';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Vastendite värskendamine ebaõnnestus: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Otseülekande halduse laadimine ebaõnnestus';

  @override
  String get adminTunerDevices => 'Tuneri seadmed';

  @override
  String get adminNoTunerHosts => 'Ühtegi tuuneri hosti pole konfigureeritud';

  @override
  String get adminGuideProviders => 'Juhendi pakkujad';

  @override
  String get adminRefreshGuideData => 'Värskenda kavaandmeid';

  @override
  String get adminGuideRefreshStarted => 'Kavaandmete värskendamine alustatud';

  @override
  String get adminGuideRefreshUnavailable =>
      'Kava värskendamise ülesanne pole selles serveris saadaval.';

  @override
  String get adminAddProvider => 'Lisa teenusepakkuja';

  @override
  String get adminNoListingProviders =>
      'Ühtegi loendi pakkujat pole konfigureeritud';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Salvestustee: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Sarja tee: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Eeltäitmine: $minutes min';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Järeltäide: $minutes min';
  }

  @override
  String get adminTunerDiscovery => 'Tuneri avastus';

  @override
  String get adminChannelMappings => 'Kanalite kaardistused';

  @override
  String get adminNoDiscoveredTuners => 'Veel pole avastatud tuunereid';

  @override
  String get adminSettingsSaved => 'Seaded salvestatud';

  @override
  String get adminBackupsNotAvailable =>
      'Varukoopiad pole selles serverijärgus saadaval.';

  @override
  String get adminRestoreWarning1 =>
      'Taastamine asendab KÕIK praegused serveri andmed varuandmetega.';

  @override
  String get adminRestoreWarning2 =>
      'Praegused serveri seaded, kasutajad ja teegi andmed kirjutatakse üle.';

  @override
  String get adminRestoreWarning3 => 'Server taaskäivitub pärast taastamist.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Kas taastada varukoopia $name kohe?';
  }

  @override
  String get adminRestoreRequested =>
      'Taastamist taotleti. Serveri taaskäivitamine võib selle seansi katkestada.';

  @override
  String get adminBackupsTitle => 'Varukoopiad';

  @override
  String get adminUnknownDate => 'Tundmatu kuupäev';

  @override
  String get adminUnnamedBackup => 'Nimetu varukoopia';

  @override
  String get adminLiveTvNotAvailable =>
      'Otsetelevisiooni haldamine pole selles serverijärgus saadaval.';

  @override
  String get adminLiveTvTitle => 'Otseülekande administreerimine';

  @override
  String get adminApply => 'Rakenda';

  @override
  String get adminNotSet => 'Pole määratud';

  @override
  String get adminReset => 'Lähtesta';

  @override
  String get adminLogsTitle => 'Serveri logid';

  @override
  String get adminLogsNewestFirst => 'Kõige uuemad enne';

  @override
  String get adminLogsOldestFirst => 'Vanim esimene';

  @override
  String get adminLogsJustNow => 'Just praegu';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}m tagasi';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h tagasi';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d tagasi';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName laadimine nurjus';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count vasted';
  }

  @override
  String get adminLogViewerNoMatches => 'Ühtegi sobivat rida pole';

  @override
  String get adminMetadataEditorTitle => 'Metaandmete redaktor';

  @override
  String get adminMetadataIdentify => 'Tuvasta';

  @override
  String get adminMetadataType => 'Tüüp';

  @override
  String get adminMetadataDetails => 'Üksikasjad';

  @override
  String get adminMetadataExternalIds => 'Välised ID-d';

  @override
  String get adminMetadataImages => 'Pildid';

  @override
  String get adminMetadataFieldTitle => 'Pealkiri';

  @override
  String get adminMetadataFieldSortTitle => 'Sorteeri pealkiri';

  @override
  String get adminMetadataFieldOriginalTitle => 'Algne pealkiri';

  @override
  String get adminMetadataFieldPremiereDate =>
      'Esilinastuse kuupäev (AAAA-KK-PP)';

  @override
  String get adminMetadataFieldEndDate => 'Lõppkuupäev (AAAA-KK-PP)';

  @override
  String get adminMetadataFieldProductionYear => 'Tootmisaasta';

  @override
  String get adminMetadataFieldOfficialRating => 'Ametlik reiting';

  @override
  String get adminMetadataFieldCommunityRating => 'kogukonna reiting';

  @override
  String get adminMetadataFieldCriticRating => 'Kriitika hinnang';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Tunnuslause';

  @override
  String get adminMetadataFieldOverview => 'Ülevaade';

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
  String get adminMetadataGenres => 'Žanrid';

  @override
  String get adminMetadataTags => 'Sildid';

  @override
  String get adminMetadataStudios => 'Stuudiokorterid';

  @override
  String get adminMetadataPeople => 'Inimesed';

  @override
  String get adminMetadataAddGenre => 'Lisa žanr';

  @override
  String get adminMetadataAddTag => 'Lisa silt';

  @override
  String get adminMetadataAddStudio => 'Lisa stuudio';

  @override
  String get adminMetadataAddPerson => 'Lisa inimene';

  @override
  String get adminMetadataEditPerson => 'Muuda isikut';

  @override
  String get adminMetadataRole => 'Roll';

  @override
  String get adminMetadataImagePrimary => 'Esmane';

  @override
  String get adminMetadataImageBackdrop => 'Taust';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Bänner';

  @override
  String get adminMetadataImageThumb => 'Pöial';

  @override
  String get adminMetadataRecursive => 'Rekursiivne';

  @override
  String get adminMetadataProvider => 'Pakkuja';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType pilti värskendati';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType pilt on üles laaditud';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType pilt kustutatud';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Pildi allalaadimine ebaõnnestus: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Valitud pildi lugemine ebaõnnestus';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Pildi üleslaadimine ebaõnnestus: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Kustuta $imageType pilt';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'See eemaldab elemendist praeguse pildi.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Pildi kustutamine ebaõnnestus: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Valige $imageType pilt';
  }

  @override
  String get adminMetadataUpload => 'Laadi üles';

  @override
  String get adminMetadataUpdate => 'Värskenda';

  @override
  String get adminMetadataRemoteImage => 'Kaugpilt';

  @override
  String get adminPluginsInstalled => 'Paigaldatud';

  @override
  String get adminPluginsCatalog => 'Kataloog';

  @override
  String get adminPluginsActive => 'Aktiivne';

  @override
  String get adminPluginsRestart => 'Taaskäivitage';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Ükski pistikprogramm ei vasta teie otsingule';

  @override
  String get adminPluginsNoneInstalled => 'Pluginaid pole installitud';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Värskendus on saadaval: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Värskendus saadaval';

  @override
  String get adminPluginsPendingRemoval =>
      'Pärast taaskäivitamist ootel eemaldamine';

  @override
  String get adminPluginsChangesPending => 'Muudatused ootavad taaskäivitamist';

  @override
  String get adminPluginsEnable => 'Luba';

  @override
  String get adminPluginsDisable => 'Keela';

  @override
  String get adminPluginsInstallUpdate => 'Installige värskendus';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Installige värskendus (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Ükski pakend ei vasta teie otsingule';

  @override
  String get adminPluginsCatalogEmpty => 'Paketid pole saadaval';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" installitakse...';
  }

  @override
  String get adminPluginDetailExperimental => 'Eksperimentaalne integratsioon';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Pistikprogrammide seadete integreerimine on veel eksperimentaalne. Mõnda välja või paigutust ei pruugita veel õigesti renderdada.';

  @override
  String get adminPluginDetailToggle404 =>
      'Plugina sisse- ja väljalülitamine ebaõnnestus. Server ei leidnud seda pistikprogrammi versiooni. Proovige pistikprogramme värskendada ja seejärel uuesti.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Plugina sisse- ja väljalülitamine ebaõnnestus. Vaadake üksikasju serveri logidest.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Seaded';
  }

  @override
  String get adminPluginDetailDetails => 'Üksikasjad';

  @override
  String get adminPluginDetailDeveloper => 'Arendaja';

  @override
  String get adminPluginDetailRepository => 'Hoidla';

  @override
  String get adminPluginDetailBundled => 'Komplektis';

  @override
  String get adminPluginDetailEnablePlugin => 'Luba pistikprogramm';

  @override
  String get adminPluginDetailRestartRequired =>
      'Muudatuste jõustumiseks on vaja serveri taaskäivitamist.';

  @override
  String get adminPluginDetailRemovalPending =>
      'See pistikprogramm eemaldatakse pärast serveri taaskäivitamist.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Sellel pistikprogrammil on tõrge ja see ei pruugi korralikult töötada.';

  @override
  String get adminPluginDetailNotSupported =>
      'Seda pistikprogrammi praegune serveriversioon ei toeta.';

  @override
  String get adminPluginDetailSuperseded =>
      'See pistikprogramm on asendatud uuema versiooniga.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Hoidlate laadimine ebaõnnestus: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Eemalda hoidla';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Kas olete kindel, et soovite \"$name\" eemaldada?';
  }

  @override
  String get adminReposRemove => 'Eemalda';

  @override
  String adminReposSaveFailed(String error) {
    return 'Hoidlate salvestamine ebaõnnestus: $error';
  }

  @override
  String get adminReposEmpty => 'Hoidlaid pole konfigureeritud';

  @override
  String get adminReposEmptySubtitle =>
      'Saadaolevate pistikprogrammide sirvimiseks lisage hoidla';

  @override
  String get adminReposUnnamed => '(nimetu)';

  @override
  String get adminReposEditTitle => 'Redigeeri hoidlat';

  @override
  String get adminReposAddTitle => 'Lisa hoidla';

  @override
  String get adminReposUrl => 'Hoidla URL';

  @override
  String get adminReposNameHint => 'nt. Jellyfin stabiilne';

  @override
  String get adminPluginSettingsInvalidUrl => 'Vigane URL';

  @override
  String get adminGeneralSettingsTitle => 'Üldsätted';

  @override
  String get adminGeneralMetadataLanguage => 'Eelistatud metaandmete keel';

  @override
  String get adminGeneralMetadataLanguageHint => 'nt. et, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Eelistatud metaandmete riik';

  @override
  String get adminGeneralMetadataCountryHint => 'nt. USA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Raamatukogu skannimise samaaegsus';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Kujutise paralleelse kodeerimise piirang';

  @override
  String get adminUnknownError => 'Tundmatu viga';

  @override
  String get adminBrowse => 'Sirvige';

  @override
  String get adminCloseBrowser => 'Sulgege brauser';

  @override
  String get adminNetworkingTitle => 'Võrgustiku loomine';

  @override
  String get adminNetworkingRestartWarning =>
      'Võrguseadete muutmine võib nõuda serveri taaskäivitamist.';

  @override
  String get adminNetworkingRemoteAccess => 'Luba kaugjuurdepääs';

  @override
  String get adminNetworkingPorts => 'Sadamad';

  @override
  String get adminNetworkingHttpPort => 'HTTP port';

  @override
  String get adminNetworkingHttpsPort => 'HTTPS-port';

  @override
  String get adminNetworkingEnableHttps => 'Luba HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Kohalik võrk';

  @override
  String get adminNetworkingLocalAddresses => 'Kohaliku võrgu aadressid';

  @override
  String get adminNetworkingAddressHint => 'nt. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Tuntud puhverserverid';

  @override
  String get adminNetworkingProxyHint => 'nt. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Valge nimekiri';

  @override
  String get adminNetworkingBlacklist => 'Must nimekiri';

  @override
  String get adminNetworkingAddEntry => 'Lisa kirje';

  @override
  String get adminBrandingTitle => 'Bränding';

  @override
  String get adminBrandingLoginDisclaimer => 'Sisselogimisest loobumine';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML kuvatakse sisselogimisvormi all';

  @override
  String get adminBrandingCustomCss => 'Kohandatud CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Veebiliidesele rakendatud kohandatud CSS';

  @override
  String get adminBrandingEnableSplash => 'Luba pritskuva';

  @override
  String get adminBrandingSplashUpload => 'Laadi pilt üles';

  @override
  String get adminBrandingSplashUploaded => 'Avakuva uuendatud';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Avakuva üleslaadimine ebaõnnestus';

  @override
  String get adminBrandingSplashDeleted => 'Avakuva eemaldatud';

  @override
  String get adminBrandingNoSplash => 'Kohandatud avakuva puudub';

  @override
  String get adminPlaybackHwAccel => 'Riistvaraline kiirendus';

  @override
  String get adminPlaybackHwAccelLabel => 'Riistvaraline kiirendus';

  @override
  String get adminPlaybackEnableHwEncoding => 'Luba riistvaraline kodeering';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Riistvara dekodeerimise lubamine:';

  @override
  String get adminPlaybackQsvDevice => 'QSV seade';

  @override
  String get adminPlaybackEnhancedNvdec => 'Luba täiustatud NVDEC dekooder';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Eelista süsteemi algset riistvaralist dekooderit';

  @override
  String get adminPlaybackColorDepth =>
      'Riistvaralise dekodeerimise värvisügavus';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bitine HEVC dekodeerimine';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bitine VP9 dekodeerimine';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-bitine dekodeerimine';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12-bitine dekodeerimine';

  @override
  String get adminPlaybackHwEncodingSection => 'Riistvaraline kodeerimine';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Luba HEVC kodeerimine';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Luba AV1 kodeerimine';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Luba Inteli väikese energiatarbega H.264 kooder';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Luba Inteli väikese energiatarbega HEVC kooder';

  @override
  String get adminPlaybackToneMapping => 'Toonivastendus';

  @override
  String get adminPlaybackEnableTonemapping => 'Luba toonivastendus';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Luba VPP toonivastendus';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Luba VideoToolboxi toonivastendus';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Toonivastenduse algoritm';

  @override
  String get adminPlaybackTonemappingMode => 'Toonivastenduse režiim';

  @override
  String get adminPlaybackTonemappingRange => 'Toonivastenduse vahemik';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Toonivastenduse küllastuse vähendamine';

  @override
  String get adminPlaybackTonemappingPeak => 'Toonivastenduse tipptase';

  @override
  String get adminPlaybackTonemappingParam => 'Toonivastenduse parameeter';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP toonivastenduse heledus';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP toonivastenduse kontrastsus';

  @override
  String get adminPlaybackPresetsQuality => 'Eelseadistused ja kvaliteet';

  @override
  String get adminPlaybackEncoderPreset => 'Koodri eelseadistus';

  @override
  String get adminPlaybackH264Crf => 'H.264 kodeerimise CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) kodeerimise CRF';

  @override
  String get adminPlaybackDeinterlaceMethod =>
      'Ülerealaotuse eemaldamise meetod';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Kahekordista kaadrisagedus ülerealaotuse eemaldamisel';

  @override
  String get adminPlaybackAudioSection => 'Heli';

  @override
  String get adminPlaybackEnableAudioVbr => 'Luba heli VBR-kodeerimine';

  @override
  String get adminPlaybackDownmixBoost => 'Heli allamiksimise võimendus';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Stereo allamiksimise algoritm';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Multipleksimisjärjekorra maksimaalne suurus';

  @override
  String get adminPlaybackAutoOption => 'Automaatne';

  @override
  String get adminPlaybackEncoding => 'Kodeerimine';

  @override
  String get adminPlaybackEncodingThreads => 'Kodeerimislõngad';

  @override
  String get adminPlaybackFallbackFont => 'Luba varufont';

  @override
  String get adminPlaybackFallbackFontPath => 'Varufondi tee';

  @override
  String get adminPlaybackStreaming => 'Voogesitus';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Audioraamatud';

  @override
  String get adminResumeMinAudiobookPct =>
      'Audioraamatute jätkamise minimaalne protsent';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Maksimaalne audioraamatu jätkamise protsent';

  @override
  String get adminStreamingBitrateLimit =>
      'Kaugkliendi bitikiiruse limiit (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Jätke tühjaks või 0 piiramatuks';

  @override
  String get adminTrickplayHwAccel => 'Luba riistvaraline kiirendus';

  @override
  String get adminTrickplayHwEncoding => 'Luba riistvaraline kodeering';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Luba ainult võtmeraami ekstraheerimine';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Kiirem, kuid väiksem täpsus';

  @override
  String get adminTrickplayNonBlocking => 'Mitteblokeeriv';

  @override
  String get adminTrickplayBlocking => 'Blokeerimine';

  @override
  String get adminTrickplayPriorityHigh => 'Kõrge';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Üle normaalse';

  @override
  String get adminTrickplayPriorityNormal => 'Tavaline';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Alla normaalse';

  @override
  String get adminTrickplayPriorityIdle => 'Tühikäik';

  @override
  String get adminTrickplayImageSettings => 'Pildi seaded';

  @override
  String get adminTrickplayInterval => 'Intervall (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Kui sageli kaadreid jäädvustada';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Komaga eraldatud pikslilaiused (nt 320)';

  @override
  String get adminTrickplayQuality => 'Kvaliteet';

  @override
  String get adminTrickplayQScale => 'Kvaliteedi skaala';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Madalamad väärtused = parem kvaliteet, suuremad failid';

  @override
  String get adminTrickplayJpegQuality => 'JPEG kvaliteet';

  @override
  String get adminTrickplayProcessing => 'Töötlemine';

  @override
  String get adminTasksEmpty => 'Ajastatud ülesandeid ei leitud';

  @override
  String get adminTasksNoFilterMatch =>
      'Praegusele filtrile ei vasta ükski ülesanne';

  @override
  String get adminTaskCancelling => 'Tühistamine...';

  @override
  String get adminTaskRunning => 'Jooksmine...';

  @override
  String get adminTaskNeverRun => 'Ärge kunagi jookske';

  @override
  String get adminTaskStop => 'Peata';

  @override
  String get adminRunningTasks => 'Töötavad ülesanded';

  @override
  String get adminTaskRun => 'Jookse';

  @override
  String get adminTaskDetailLastExecution => 'Viimane hukkamine';

  @override
  String get adminTaskDetailStarted => 'Alustatud';

  @override
  String get adminTaskDetailEnded => 'Lõppenud';

  @override
  String get adminTaskDetailDuration => 'Kestus';

  @override
  String get adminTaskDetailErrorLabel => 'Viga:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Iga päev aadressil $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Iga $day kell $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Iga $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'Rakenduse käivitamisel';

  @override
  String get adminTaskTriggerTypeDaily => 'Igapäevane';

  @override
  String get adminTaskTriggerTypeWeekly => 'Iganädalane';

  @override
  String get adminTaskTriggerTypeInterval => 'Vahepeal';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervall';

  @override
  String get adminTaskTriggerEveryHour => 'Iga tund';

  @override
  String get adminTaskTriggerEvery6Hours => 'Iga 6 tunni järel';

  @override
  String get adminTaskTriggerEvery12Hours => 'Iga 12 tunni järel';

  @override
  String get adminTaskTriggerEvery24Hours => 'Iga 24 tunni järel';

  @override
  String get adminTaskTriggerEvery2Days => 'Iga 2 päeva järel';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tundi',
      one: '1 tund',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Aeg';

  @override
  String get adminTaskTriggerNoLimit => 'Piiramata';

  @override
  String get adminActivityJustNow => 'Just praegu';

  @override
  String get adminActivityLastHour => 'Viimane tund';

  @override
  String get adminActivityToday => 'Täna';

  @override
  String get adminActivityYesterday => 'eile';

  @override
  String get adminActivityOlder => 'Vanemad';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d tagasi';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h tagasi';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}m tagasi';
  }

  @override
  String get adminActivityNow => 'nüüd';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours t';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days p';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day.$month.';
  }

  @override
  String get adminTrickplayDescription =>
      'Konfigureerige eelvaate pisipiltide jaoks trickplay-piltide genereerimine.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Avalik HTTPS-port';

  @override
  String get adminNetworkingBaseUrl => 'Baas-URL';

  @override
  String get adminNetworkingBaseUrlHint => 'nt /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Avalik HTTP port';

  @override
  String get adminNetworkingRequireHttps => 'Nõua HTTPS-i';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Suuna kõik kaugpäringud HTTPS-ile. Ei avalda mõju, kui serveril pole kehtivat sertifikaati.';

  @override
  String get adminNetworkingCertPassword => 'Sertifikaadi parool';

  @override
  String get adminNetworkingIpSettings => 'IP-seaded';

  @override
  String get adminNetworkingEnableIpv4 => 'Luba IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Luba IPv6';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Luba automaatne portide suunamine';

  @override
  String get adminNetworkingLocalSubnets => 'Kohtvõrgud';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Komade või reavahetustega eraldatud loend IP-aadressidest või CIDR-alamvõrkudest, mida käsitletakse kohtvõrguna.';

  @override
  String get adminNetworkingPublishedUris => 'Avaldatud serveri URI-d';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Seosta alamvõrk või aadress avaldatud URL-iga, nt all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Sertifikaadi tee';

  @override
  String get adminNetworkingRemoteIpFilter => 'Kaug-IP-filter';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Kaug-IP-filter';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API seade';

  @override
  String get adminPlaybackAutomatic => '0 = automaatne';

  @override
  String get adminPlaybackTranscodeTempPath => 'Transkodeerimise temp tee';

  @override
  String get adminPlaybackSegmentDeletion => 'Luba segmendi kustutamine';

  @override
  String get adminPlaybackSegmentKeep => 'Segmendi säilitamine (sekundites)';

  @override
  String get adminPlaybackThrottleBuffering => 'Drosselklapi puhverdus';

  @override
  String get adminPlaybackThrottleDelay => 'Piiramise viivitus (sekundites)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Luba subtiitrite eraldamine lennult';

  @override
  String get adminResumeMinPct => 'Minimaalne jätkamise protsent';

  @override
  String get adminResumeMinPctSubtitle =>
      'Edenemise salvestamiseks tuleb sisu esitada sellest protsendist üle';

  @override
  String get adminResumeMaxPct => 'Maksimaalne jätkamise protsent';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Pärast seda protsenti loetakse sisu täielikult esitatuks';

  @override
  String get adminResumeMinDuration =>
      'Jätkamise minimaalne kestus (sekundites)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Sellest lühemaid esemeid ei saa jätkata';

  @override
  String get adminTrickplayScanBehavior => 'Skaneerimise käitumine';

  @override
  String get adminTrickplayProcessPriority => 'Protsessi prioriteet';

  @override
  String get adminTrickplayTileWidth => 'Plaatide laius';

  @override
  String get adminTrickplayTileHeight => 'Plaatide kõrgus';

  @override
  String get adminTrickplayProcessThreads => 'Töötle niidid';

  @override
  String get adminTrickplayWidthResolutions => 'Laiuse eraldusvõimed';

  @override
  String get adminMetadataDefault => 'Vaikimisi';

  @override
  String get adminMetadataContentTypeUpdated => 'Sisutüüp on värskendatud';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Sisutüübi värskendamine ebaõnnestus: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Aeglase reageerimise lävi (ms)';

  @override
  String get adminGeneralEnableSlowResponse => 'Luba aeglase vastuse hoiatused';

  @override
  String get adminGeneralQuickConnect => 'Luba Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metaandmed';

  @override
  String get adminGeneralSectionPaths => 'Teed';

  @override
  String get adminGeneralSectionPerformance => 'Jõudlus';

  @override
  String get adminGeneralCachePath => 'Vahemälu tee';

  @override
  String get adminGeneralMetadataPath => 'Metaandmete tee';

  @override
  String get adminGeneralServerName => 'Serveri nimi';

  @override
  String get adminGeneralDisplayLanguage => 'Eelistatud kuvakeel';

  @override
  String get adminSettingsLoadFailed => 'Seadete laadimine ebaõnnestus';

  @override
  String get adminDiscover => 'Avasta';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Vastendite värskendamine ebaõnnestus: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Ajapiirang: $duration';
  }

  @override
  String get folders => 'Kaustad';

  @override
  String get libraries => 'Meediakogud';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay on keelatud';

  @override
  String get syncPlayDisabledMessage =>
      'Sünkroonitud taasesituse kasutamiseks lubage seadetes SyncPlay.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Serverit ei toetata';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay nõuab Jellyfini serverit. Praegune server seda ei toeta.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay grupp';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay grupp';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# osalejat',
      one: '# osaleja',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignoreeri ootamist';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Ärge hoidke rühma üleval, kui seade puhverdab';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Jätkake kohapeal, ootamata aeglaseid liikmeid';

  @override
  String get syncPlayRepeat => 'Korda';

  @override
  String get syncPlayRepeatOne => 'Üks';

  @override
  String get syncPlayShuffleModeShuffled => 'Segatud';

  @override
  String get syncPlayShuffleModeSorted => 'Sorteeritud';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Sünkrooni praegune taasesitusjärjekord';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Asendage rühmajärjekord kohapeal esitatavaga';

  @override
  String get syncPlayLeaveGroup => 'Lahku rühmast';

  @override
  String get syncPlayGroupQueue => 'Grupi järjekord';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Üksus $index';
  }

  @override
  String get syncPlayPlayNow => 'Mängi nüüd';

  @override
  String get syncPlayCreateNewGroup => 'Looge uus grupp';

  @override
  String get syncPlayGroupName => 'Grupi nimi';

  @override
  String get syncPlayDefaultGroupName => 'Minu SyncPlay grupp';

  @override
  String get syncPlayCreateGroup => 'Loo grupp';

  @override
  String get syncPlayAvailableGroups => 'Saadaolevad rühmad';

  @override
  String get syncPlayNoGroupsAvailable => 'Ühtegi rühma pole saadaval';

  @override
  String get syncPlayJoinGroupQuestion => 'Kas liituda SyncPlay grupiga?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay grupiga liitumine võib teie praeguse taasesitusjärjekorra asendada. Kas jätkata?';

  @override
  String get syncPlayJoin => 'Liitu';

  @override
  String get syncPlayStateIdle => 'Tühikäik';

  @override
  String get syncPlayStateWaiting => 'Ootan';

  @override
  String get syncPlayStatePaused => 'Peatatud';

  @override
  String get syncPlayStatePlaying => 'Mängib';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName liitus SyncPlay grupiga';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName lahkus SyncPlay grupist';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay juurdepääs keelatud';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Teil pole juurdepääsu ühele või mitmele selle SyncPlay grupi üksusele. Paluge rühma omanikul kinnitada teegi õigused või valida mõni muu järjekord.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Taasesituse sünkroonimine $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Häälotsing pole saadaval.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'See video ei käivitunud';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'See Dolby Visioni video ei käivitunud selles seadmes. Kas proovida uuesti selle seadme jaoks tehtud versiooniga?';

  @override
  String get retryWithTranscode => 'Esita ühilduv versioon';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Visioni ei toetata';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'See seade ei saa Dolby Visionit otse näidata. Esitage see hoopis HDR10-vormingus või esitage selle seadme jaoks tehtud versioon.';

  @override
  String get rememberMyChoice => 'Pidage meeles minu valikut';

  @override
  String get playHdr10Fallback => 'Esitage HDR10 varuvarianti';

  @override
  String get requestTranscode => 'Esita ühilduv versioon';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'leitud # rida',
      one: 'leitud # rida',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Vaata kõiki';

  @override
  String get noItems => 'Üksusi pole';

  @override
  String get switchUser => 'Vaheta kasutajat';

  @override
  String get remoteControl => 'Kaugjuhtimispult';

  @override
  String get mediaBarLoading => 'Meediumiriba laadimine...';

  @override
  String get mediaBarError => 'Meediumiriba laadimine ebaõnnestus';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Internetiga ühendatud, kuid praegune server pole saadaval.';

  @override
  String get offlineNoInternet =>
      'Olete võrguühenduseta. Saadaval on ainult allalaaditud sisu.';

  @override
  String get offlineFileNotAvailable => 'Fail pole saadaval';

  @override
  String get offlineSwitchServer => 'Vaheta serverit';

  @override
  String get offlineSavedMedia => 'Salvestatud meedia';

  @override
  String get offlineBannerTitle => 'Oled võrguühenduseta';

  @override
  String get offlineBannerSubtitle => 'Näitame sinu allalaadimisi';

  @override
  String get offlineBannerAction => 'Allalaadimised';

  @override
  String get serverUnreachableBannerTitle => 'Serveriga ei saa ühendust';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Esitame allalaadimistest, kuni ühendus taastub';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Kaugesitus';

  @override
  String castControlFailed(String error) {
    return 'Ülekande juhtimine ebaõnnestus: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Juhtelemendid';
  }

  @override
  String get castDeviceVolume => 'Seadme helitugevus';

  @override
  String get castVolumeUnavailable => 'Pole saadaval';

  @override
  String castStopKind(String kind) {
    return 'Peata $kind';
  }

  @override
  String get audioLabel => 'Heli';

  @override
  String get subtitlesLabel => 'Subtiitrid';

  @override
  String get pinConfirmTitle => 'Kinnitage PIN-kood';

  @override
  String get pinSetTitle => 'Määra PIN';

  @override
  String get pinEnterTitle => 'Sisestage PIN-kood';

  @override
  String get pinReenterToConfirm => 'Kinnitamiseks sisestage PIN-kood uuesti';

  @override
  String pinEnterNDigit(int length) {
    return 'Sisestage $length-kohaline PIN-kood';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Sisestage oma $length-kohaline PIN-kood';
  }

  @override
  String get pinIncorrect => 'Vale PIN-kood';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'PIN-koodid ei ühti';

  @override
  String get pinForgot => 'Unustasite PIN-koodi?';

  @override
  String get pinClear => 'Tühjenda';

  @override
  String get pinBackspace => 'Tagasilükkeklahv';

  @override
  String get quickConnectAuthorized => 'Quick Connecti taotlus on lubatud.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connecti kood on kehtetu või aegunud.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connecti ei toetata selles serveris.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connecti koodi autoriseerimine ebaõnnestus.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect on selles serveris keelatud.';

  @override
  String get quickConnectForbidden =>
      'Teie konto ei saa seda Quick Connecti taotlust autoriseerida.';

  @override
  String get quickConnectNotFound =>
      'Quick Connecti koodi ei leitud. Proovige uut koodi.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect ebaõnnestus: $message';
  }

  @override
  String get quickConnectEnterCode => 'Sisestage kood';

  @override
  String get quickConnectAuthorize => 'Volita';

  @override
  String remoteCommandFailed(String error) {
    return 'Käsk ebaõnnestus: $error';
  }

  @override
  String get remoteControlTitle => 'Kaugjuhtimispult';

  @override
  String get remoteFailedToLoadSessions => 'Seansside laadimine ebaõnnestus';

  @override
  String get remoteNoSessions => 'Kontrollitavaid seansse pole';

  @override
  String get remoteStartPlayback => 'Alustage taasesitust teises seadmes';

  @override
  String get unknownUser => 'Tundmatu';

  @override
  String get unknownItem => 'Tundmatu';

  @override
  String get remoteNothingPlaying => 'Sellel seansil ei mängita midagi';

  @override
  String get castingStarted => 'Ülekandmine algas valitud seadmes';

  @override
  String castingFailed(String error) {
    return 'Ülekandmise alustamine ebaõnnestus: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices => 'Kaugesituse seadmeid pole saadaval.';

  @override
  String get noRemoteDevicesIos =>
      'Kaugesituse seadmeid pole saadaval.\n\niOS-is ei pruugi AirPlay sihtmärgid simulaatoris saadaval olla.';

  @override
  String get trackActionPlayNext => 'Mängi edasi';

  @override
  String get trackActionAddToQueue => 'Lisa järjekorda';

  @override
  String get trackActionAddToPlaylist => 'Lisa esitusloendisse';

  @override
  String get trackActionCancelDownload => 'Tühista allalaadimine';

  @override
  String get trackActionDeleteFromPlaylist => 'Kustuta esitusloendist';

  @override
  String get trackActionMoveUp => 'Liigu üles';

  @override
  String get trackActionMoveDown => 'Liigu alla';

  @override
  String get trackActionRemoveFromFavorites => 'Eemalda lemmikutest';

  @override
  String get trackActionAddToFavorites => 'Lisa lemmikute hulka';

  @override
  String get trackActionGoToAlbum => 'Minge albumisse';

  @override
  String get trackActionGoToArtist => 'Mine Artist';

  @override
  String trackActionDownloading(String name) {
    return '$name allalaadimine...';
  }

  @override
  String get trackActionDeletedFile => 'Allalaaditud fail on kustutatud';

  @override
  String get trackActionDeleteFileFailed =>
      'Allalaaditud faili ei saanud kustutada';

  @override
  String get shuffleBy => 'Juhuslikult';

  @override
  String get shuffleSelectLibrary => 'Valige Raamatukogu';

  @override
  String get shuffleSelectGenre => 'Valige Žanr';

  @override
  String get shuffleLibrary => 'Meediakogu';

  @override
  String get shuffleGenre => 'Žanr';

  @override
  String get shuffleNoLibraries => 'Ühilduvaid teeke pole saadaval.';

  @override
  String get shuffleNoGenres =>
      'Selle segamisrežiimi jaoks ei leitud ühtegi žanri.';

  @override
  String get posterDisplayTitle => 'Ekraan';

  @override
  String get posterImageType => 'Pildi tüüp';

  @override
  String get imageTypePoster => 'Plakat';

  @override
  String get imageTypeThumbnail => 'Pisipilt';

  @override
  String get imageTypeBanner => 'Bänner';

  @override
  String get playlistAddFailed => 'Esitusloendisse lisamine ebaõnnestus';

  @override
  String get playlistCreateFailed => 'Esitusloendi loomine ebaõnnestus';

  @override
  String get playlistNew => 'Uus esitusloend';

  @override
  String get playlistCreate => 'Loo';

  @override
  String get playlistCreateNew => 'Loo uus esitusloend';

  @override
  String get playlistNoneFound => 'Esitusloendeid ei leitud';

  @override
  String get addToPlaylist => 'Lisa esitusloendisse';

  @override
  String get lyricsNotAvailable => 'Laulusõnu pole saadaval';

  @override
  String get upNext => 'Üles Järgmine';

  @override
  String get playNext => 'Mängi edasi';

  @override
  String get stillWatchingContent =>
      'Taasesitus on peatatud. Kas sa ikka vaatad?';

  @override
  String get stillWatchingStop => 'Peata';

  @override
  String get stillWatchingContinue => 'Jätka';

  @override
  String skipSegment(String segment) {
    return 'Jäta vahele $segment';
  }

  @override
  String get liveTv => 'Otse-TV';

  @override
  String get continueWatchingAndNextUp => 'Jätkake vaatamist ja järgmist';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Allalaadimine $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Allalaadimine $fileName';
  }

  @override
  String get nextEpisode => 'Järgmine episood';

  @override
  String get moreFromThisSeason => 'Veel sellest hooajast';

  @override
  String get playerTooltipPlaybackSpeed => 'Taasesituse kiirus';

  @override
  String get playerTooltipCastControls => 'Cast juhtnupud';

  @override
  String get playerTooltipPlaybackQuality => 'Bitikiirus';

  @override
  String get playerTooltipEnterFullscreen => 'Sisenege täisekraanil';

  @override
  String get playerTooltipExitFullscreen => 'Välju täisekraanilt';

  @override
  String get playerTooltipFloatOnTop => 'Hõljuge peal';

  @override
  String get playerTooltipExitFloatOnTop => 'Keela ujuk peal';

  @override
  String get playerTooltipLockLandscape => 'Lukusta maastik';

  @override
  String get playerTooltipUnlockOrientation => 'Luba pöörlemine';

  @override
  String get playerTooltipPrevious => 'Eelmine';

  @override
  String get playerTooltipSeekBack => 'Otsige tagasi';

  @override
  String get playerTooltipSeekForward => 'Otsige edasi';

  @override
  String get contextMenuMarkWatched => 'Märgi vaadatuks';

  @override
  String get contextMenuMarkUnwatched => 'Märgi jälgimata';

  @override
  String get contextMenuAddToFavorites => 'Lisa lemmikute hulka';

  @override
  String get contextMenuRemoveFromFavorites => 'Eemalda lemmikutest';

  @override
  String get contextMenuGoToSeries => 'Minge seeriasse';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Peida jaotisest „Jätka vaatamist“';

  @override
  String get contextMenuHideFromNextUp => 'Peida jaotisest „Järgmisena“';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Lisa kollektsiooni';

  @override
  String get settingsAdministrationSubtitle =>
      'Juurdepääs serveri halduspaneelile';

  @override
  String get settingsAccountSecurity => 'Konto ja turvalisus';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Autentimine, PIN-kood ja vanemlik järelevalve';

  @override
  String get settingsPersonalization => 'Isikupärastamine';

  @override
  String get settingsPersonalizationSubtitle =>
      'Teema, navigeerimine, avaread ja teegi nähtavus';

  @override
  String get settingsDynamicContent => 'Dünaamiline sisu';

  @override
  String get settingsDynamicContentSubtitle =>
      'Meediumiriba ja visuaalsed ülekatted';

  @override
  String get settingsPlaybackSyncplay => 'Taasesitus ja SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Heli/video seaded, subtiitrid, allalaadimised ja SyncPlay juhtnupud';

  @override
  String get settingsIntegrationsSubtitle =>
      'Seadete sünkroonimine, „Avastage“, hinnangud ja palju muud';

  @override
  String get settingsAboutSubtitle =>
      'Rakenduse versioon, juriidiline teave ja krediidid';

  @override
  String get settingsAuthenticationSection => 'AUTENTISEERIMINE';

  @override
  String get settingsSortServersBy => 'Sorteeri serverid';

  @override
  String get settingsLastUsed => 'Viimati kasutatud';

  @override
  String get settingsAlphabetical => 'Tähestikuline';

  @override
  String get settingsConnectionSection => 'ÜHENDUS';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Luba ise allkirjastatud sertifikaadid';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Usalda servereid, mis kasutavad ise allkirjastatud või privaatse CA TLS-sertifikaate. Luba ainult enda hallatavate serverite puhul. See keelab sertifikaatide kontrolli kõigil ühendustel.';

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
  String get settingsPrivacyAndSafetySection => 'PRIVAATSUS JA OHUTUS';

  @override
  String get settingsBlockedRatings => 'Blokeeritud reitingud';

  @override
  String get settingsGeneralStyle => 'Üldine stiil';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Teema aktsendid, taustad, vaadatud indikaatorid ja teemamuusika';

  @override
  String get settingsDetailsScreen => 'Detailivaade';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Stiil, tausta hägustus ja vahekaartide käitumine';

  @override
  String get settingsHomePage => 'Avaleht';

  @override
  String get settingsHomePageSubtitle =>
      'Jaotised, pilditüübid, ülekatted ja meedia eelvaated';

  @override
  String get settingsLibrariesSubtitle =>
      'Teegi nähtavus, kaustavaade ja mitme serveri käitumine';

  @override
  String get settingsTwentyFourHourClock => '24-tunnine kell';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Kasutage 24-tunnise kellaaja vormindamist kõikjal, kus kella kuvatakse';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Kuvage navigeerimisribal juhuesitusnupp';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Kuvage navigeerimisribal žanrite nupp';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Kuvage navigeerimisribal lemmikute nupp';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Kuvage navigeerimisribal teekide nupp';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Näita „Avastage“ nuppu navigeerimisribal';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Näita ülemisel navigeerimisribal alati tekstisilte';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Avalehe nähtavuse sisse- ja väljalülitamine teegi kaupa. Muudatuste jõustumiseks taaskäivitage Moon TV.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Meediumiriba ja kohalikud eelvaated';

  @override
  String get settingsVisualOverlays => 'Visuaalsed ülekatted';

  @override
  String get settingsSeasonalSurprise => 'Hooajaline üllatus';

  @override
  String get settingsMetadataAndRatings => 'Metaandmed ja hinnangud';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase võimaldab serveripoolseid integratsioone, sealhulgas täiendavaid reitinguallikaid, „Avastage“ päringuid ja sünkroonitud eelistusi.';

  @override
  String get settingsOfflineDownloads => 'Võrguühenduseta allalaadimised';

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
  String get settingsHigh => 'Kõrge';

  @override
  String get settingsLow => 'Madal';

  @override
  String get settingsCustomPath => 'Kohandatud tee';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Sisestage allalaaditava kausta tee';

  @override
  String get settingsConcurrentDownloads => 'Samaaegsed allalaadimised';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maksimaalne korraga allalaaditavate üksuste arv.';

  @override
  String get settingsAppInfo => 'RAKENDUSE INFO';

  @override
  String get settingsJoinDiscord => 'Liituge Discordiga';

  @override
  String get settingsJoinDiscordSubtitle => 'Vestelge kogukonnaga';

  @override
  String get settingsJoinTheDiscord => 'Liituge Discordiga';

  @override
  String get settingsSupportMoonfin => 'Toetage Moon TVit';

  @override
  String get settingsSupportMoonfinSubtitle => 'Annetage arendajale kohv';

  @override
  String get settingsLegal => 'ÕIGUSLIK';

  @override
  String get settingsLicenses => 'Litsentsid';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Avatud lähtekoodiga litsentsi teatised';

  @override
  String get settingsPrivacyPolicy => 'Privaatsuspoliitika';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Kuidas Moon TV teie andmeid käsitleb';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Kontrollige värskendusi';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Kontrollige uusimat Moon TV väljaannet';

  @override
  String get settingsPoweredByFlutter => 'Töötab Flutteri baasil';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# litsentsiteadet',
      one: '# litsentsiteade',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter => 'Juhusliku sisutüübi filter';

  @override
  String get settingsVideoPlaybackPreferences => 'Video taasesituse eelistused';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Põhivideomootori ja voogesituse kvaliteedi seaded';

  @override
  String get settingsAudioPreferences => 'Heli eelistused';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Helirajad, töötlemine ja läbipääsuvalikud';

  @override
  String get settingsAutomationAndQueue => 'Automatiseerimine ja järjekord';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automaatne taasesitus ja järjestus';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Allalaadimise kvaliteet, salvestuspiirangud ja järjekorra suurus';

  @override
  String get settingsSyncplaySubtitle => 'Grupiseansside sünkroonimisloogika';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Spetsiaalsed mängija funktsioonid. Kasutage ettevaatlikult, kuna mõned valikud võivad põhjustada taasesitusprobleeme';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Kas jätta sissejuhatused ja välised vahele?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Meediasegmendi loendur';

  @override
  String get settingsProgressBar => 'Edenemisriba';

  @override
  String get settingsTimer => 'Taimer';

  @override
  String get settingsBoth => 'Mõlemad';

  @override
  String get settingsNone => 'Puudub';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Küsi kasutajat';

  @override
  String get settingsSkip => 'Jäta vahele';

  @override
  String get settingsDoNothing => 'Ära tee midagi';

  @override
  String get settingsMaxBitrateDescription =>
      'Piirake voogesituse bitikiirust. Sellest suurem sisu teisendatakse sobivaks.';

  @override
  String get settingsMaxResolutionDescription =>
      'Piirake maksimaalset eraldusvõimet, mida mängija taotleb. Kõrgema eraldusvõimega sisu teisendatakse sellele eraldusvõimele.';

  @override
  String get settingsPlayerZoomDescription =>
      'Kuidas tuleks videot ekraanile sobitamiseks skaleerida.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Taasesitusmootor (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Valige Android TV seadmete vaike taasesitusmootor. Muudatused rakenduvad järgmisele taasesitusseansile.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (soovitatav)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (pärand)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Visioni tagavara';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Visioni pealkirjade käitumine seadmetes, kus puudub Dolby Vision dekodeerimine.';

  @override
  String get settingsAskEachTime => 'Küsi iga kord';

  @override
  String get settingsPreferHdr10Fallback => 'Eelista HDR10 varu';

  @override
  String get settingsPreferServerTranscode => 'Eelista ühilduvat versiooni';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profiil 7 Otsesesitus';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Määrab, kas Dolby Vision 7. profiili täiustuskihi vood peaksid esitust suunama.';

  @override
  String get settingsAutoAftkrtEnabled => 'Automaatne (AFTKRT lubatud)';

  @override
  String get settingsEnabledOnThisDevice => 'Selles seadmes lubatud';

  @override
  String get settingsDisabledPreferTranscode =>
      'Keelatud (eelistage ümberkodeerimist)';

  @override
  String get settingsResumeRewindDescription =>
      'Mitu sekundit tuleks taasesituse jätkamisel (Jätka vaatamist või meediumiüksuse lehelt) tagasi kerida?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Mitu sekundit tuleks tagasi kerida, kui jätkate taasesitust pärast pausinupu vajutamist?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Mitu sekundit pärast tagasikerimise nupu vajutamist tagasi hüpata.';

  @override
  String get settingsOneSecond => '1 sekund';

  @override
  String get settingsThreeSeconds => '3 sekundit';

  @override
  String get settingsFortyFiveSeconds => '45 sekundit';

  @override
  String get settingsSixtySeconds => '60 sekundit';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Mitu sekundit pärast edasikerimise nupu vajutamist edasi hüpata.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitivoog AC3 välisele dekoodrile';

  @override
  String get settingsCinemaMode => 'Kinorežiim';

  @override
  String get settingsCinemaModeSubtitle =>
      'Enne põhifunktsiooni esitage treilereid/eelreklaame';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Laiendatud kuvab täieliku kaardi koos jaokujunduse ja kirjeldusega. Minimaalne näitab kompaktset loenduri ülekatet. Keelatud peidab viipa täielikult.';

  @override
  String get settingsShort => 'Lühike';

  @override
  String get settingsLong => 'Pikk';

  @override
  String get settingsVeryLong => 'Väga pikk';

  @override
  String get settingsVideoStartDelay => 'Video käivitamise viivitus';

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
  String get settingsLiveTvDirect => 'Otse-TV';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Luba otseesitus otsesaadete jaoks';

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
  String get settingsOpenGroups => 'Avage rühmad';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Looge, liituge või hallake SyncPlay gruppe';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay lubatud';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Lubage rühmavaatamise funktsioonid';

  @override
  String get settingsSyncplayButton => 'SyncPlay nupp';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Kuvage navigeerimisribal nuppu SyncPlay';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Täiustatud parandus';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Luba peeneteraline sünkroonimisloogika';

  @override
  String get settingsSyncplaySyncCorrection => 'Sünkroonimisparandus';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Reguleerige esitust automaatselt, et sünkroonis püsida';

  @override
  String get settingsSyncplaySpeedToSync => 'Sünkroonimise kiirus';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Kasutage sünkroonimiseks taasesituskiiruse reguleerimist';

  @override
  String get settingsSyncplaySkipToSync => 'Jätke sünkroonimise juurde';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Kasutage sünkroonimiseks otsimist';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Minimaalne kiiruse viivitus';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Maksimaalse kiiruse viivitus';

  @override
  String get settingsSyncplaySpeedDuration => 'Kiiruse kestus';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Minimaalne vahelejätmise viivitus';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Lisanihe';

  @override
  String get onNow => 'Sisse kohe';

  @override
  String get collections => 'Kollektsioonid';

  @override
  String get lastPlayed => 'Viimati mängitud';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Viimased $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Hiljuti ilmunud: $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Järgmise jao automaatne esitamine';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Esitage järgmine jagu automaatselt, kui see on saadaval.';

  @override
  String get skipSilenceTitle => 'Jäta vaikus vahele';

  @override
  String get skipSilenceSubtitle =>
      'Kui voog toetab, jätke vaiksed helisegmendid automaatselt vahele.';

  @override
  String get allowExternalAudioEffectsTitle => 'Luba välised heliefektid';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Lubage ekvalaiseri ja efektide rakendustel (nt Wavelet) lisada Media3 taasesitusseanssidele.';

  @override
  String get disableTunnelingTitle => 'Keela tunneldamine';

  @override
  String get disableTunnelingSubtitle =>
      'Sunnita tunneleerimata taasesitus. Kasulik heli/video katkestustega seadmetes.';

  @override
  String get enableTunnelingTitle => 'Luba tunneldamine';

  @override
  String get enableTunnelingSubtitle =>
      'Täpsem seade. Suunab heli ja video seotud riistvaratee kaudu. Vaikimisi väljas, kuna see põhjustab mõnes seadmes heli- ja pildikatkestusi.';

  @override
  String get mapDolbyVisionP7Title =>
      'Kaardistada Dolby Vision profiil 7 HEVC-ga';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Esitage Dolby Vision profiili 7 voogusid HDR10-ühilduva HEVC-na mitte-DV-seadmetes.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Kasutage manustatud subtiitrite stiile';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Kasutage subtiitrirajale manustatud värve, fonte ja paigutust. Keelake selle asemel oma subtiitrite stiili eelistuste kasutamine.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Kasutage manustatud subtiitrite fondi suurust';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Rakendage subtiitrite rajale manustatud fondisuuruse vihjeid. Keelake oma stiilieelistuste alusel subtiitrite suuruse kasutamine.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Näita meedia üksikasju';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Näita valitud üksuse üksikasju kogulehtede ülaosas.';

  @override
  String get hideBackdropsInLibraries => 'Kas peita taustapildid sirvimisel?';

  @override
  String get useDetailedSubHeadings => 'Kasutage üksikasjalikke alapealkirju';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Kuva üksikasjalikud või minimaalsed alamread raamatukogu lehtedel.';

  @override
  String get savedThemesDeleteDialogTitle => 'Kas kustutada salvestatud teema?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Kas eemaldada \"$themeName\" sellest seadme vahemälust?';
  }

  @override
  String get themeStore => 'Teemapood';

  @override
  String get themeStoreSubtitle => 'Sirvi ja salvesta kogukonna teemasid';

  @override
  String get themeStoreDescription =>
      'Salvesta teema, et kasutada seda nagu teisi salvestatud teemasid.';

  @override
  String get themeStoreEmpty => 'Praegu pole ühtegi teemat saadaval.';

  @override
  String get themeStoreLoadFailed =>
      'Teemapoodi ei õnnestunud laadida. Kontrolli ühendust ja proovi uuesti.';

  @override
  String get themeStoreSave => 'Salvesta';

  @override
  String get themeStoreSaveAndApply => 'Salvesta ja rakenda';

  @override
  String get themeStoreSaved => 'Salvestatud';

  @override
  String get themeStoreInvalidMessage => 'Seda teemat ei õnnestunud laadida.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Teema „$themeName“ salvestatud.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" on sellest seadmest kustutatud.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\" ei saanud kustutada.';
  }

  @override
  String get savedThemesTitle => 'Salvestatud teemad';

  @override
  String get savedThemesDescription =>
      'Need on praegusest serverist alla laaditud teemad. Kustutamine eemaldab ainult selle kohaliku koopia.';

  @override
  String get savedThemesEmpty =>
      'Selle serveri jaoks ei leitud ühtegi salvestatud teemat.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Hetkel aktiivne';
  }

  @override
  String get savedThemesDeleteTooltip => 'Kustutage salvestatud teema';

  @override
  String get savedThemesManageSubtitle =>
      'Hallake sellesse seadmesse alla laaditud teemasid';

  @override
  String get themeEditor => 'Teemaredaktor';

  @override
  String get themeEditorSubtitle => 'Avage brauseris Moonfin teemaredaktor';

  @override
  String get homeScreen => 'Avakuva';

  @override
  String get bottomBar => 'Alumine riba';

  @override
  String get homeRowsStyleClassic => 'Klassikaline';

  @override
  String get homeRowsStyleModern => 'Kaasaegne';

  @override
  String get homeRowsSection => 'Kodu read';

  @override
  String get homeRowDisplay => 'Avaekraani ridade kuvamine';

  @override
  String get homeRowSections => 'Avaekraani ridade jaotised';

  @override
  String get homeRowToggles => 'Avaekraani ridade lülitid';

  @override
  String get homeRowTogglesSubtitle =>
      'Luba või keela kogupõhised avaekraani ridade kategooriad';

  @override
  String get homeRowTogglesDescription =>
      'Luba järgmised lülitid, et read avaekraani jaotistes kuvataks.';

  @override
  String get rowsType => 'Ridade tüüp';

  @override
  String get rowsTypeDescription =>
      'Classic säilitab reapõhise pilditüübi ja teabe ülekatte. Modern kasutab portree-taustadekoratsiooni ridu.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Kuva lemmikute read';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Kuva lemmikfilmid, -sarjad ja muud lemmikridad avalehe jaotistes.';

  @override
  String get favoritesRowSorting => 'Lemmikute ridade sortimine';

  @override
  String get favoritesRowSortingDescription =>
      'Sorteerige lemmikute ridu lisamiskuupäeva, väljalaskekuupäeva, tähestiku ja muu järgi.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Kuva kogude read';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Kuva kogude read avalehe jaotistes.';

  @override
  String get collectionsRowSorting => 'Kogude ridade sortimine';

  @override
  String get collectionsRowSortingDescription =>
      'Sorteerige kogude ridu lisamiskuupäeva, väljalaskekuupäeva, tähestiku ja muu järgi.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Kuva Žanrid read';

  @override
  String get displayGenresRowsSubtitle =>
      'Kuva žanrite read avalehe jaotistes.';

  @override
  String get genresRowSorting => 'Žanrid ridade sorteerimine';

  @override
  String get genresRowSortingDescription =>
      'Sorteerige Žanrite ridu lisamiskuupäeva, väljalaskekuupäeva, tähestiku ja muu järgi.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Žanrid rea elemendid';

  @override
  String get genresRowItemsDescription =>
      'Kuva filmid, seriaalid või mõlemad žanrite ridadel.';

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
  String get displayPlaylistsRows => 'Näita esitusloendite ridu';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Näita esitusloendite ridu avaekraani jaotistes.';

  @override
  String get playlistsRowSorting => 'Esitusloendite ridade sortimine';

  @override
  String get playlistsRowSortingDescription =>
      'Sordi esitusloendite ridu lisamiskuupäeva, ilmumiskuupäeva, tähestiku ja muu järgi.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Näita heliridu';

  @override
  String get displayAudioRowsSubtitle => 'Näita heliridu avaekraani jaotistes.';

  @override
  String get audioRowsSorting => 'Heliridade sortimine';

  @override
  String get audioRowsSortingDescription =>
      'Sordi heliridu lisamiskuupäeva, ilmumiskuupäeva, tähestiku ja muu järgi.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Heliesitusloendid';

  @override
  String get appearance => 'Välimus';

  @override
  String get layout => 'Paigutus';

  @override
  String get theme => 'Teema';

  @override
  String get keyboard => 'Klaviatuur';

  @override
  String get navButtons => 'Nupud';

  @override
  String get rendering => 'Renderdamine';

  @override
  String get mpvConfiguration => 'MPV seadistus';

  @override
  String get cardSize => 'Kaardi suurus';

  @override
  String get externalPlayerApp => 'Väline mängija rakendus';

  @override
  String get externalPlayerAppDescription =>
      'Määra väline mängija, et lubada pika vajutuse esitusvalik';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Kuva rakenduse valija, kui taasesitus algab.';

  @override
  String get loadingInstalledPlayers => 'Installitud mängijate laadimine...';

  @override
  String get connection => 'Ühendus';

  @override
  String get audioTranscodeTarget => 'Heli ümberkodeerimise sihtmärk';

  @override
  String get passthrough => 'Läbipääs';

  @override
  String get supportedOnThisDevice => 'Selles seadmes toetatud';

  @override
  String get notSupportedOnThisDevice => 'Selles seadmes ei toetata';

  @override
  String get mediaPlayerBehavior => 'Meediumipleieri käitumine';

  @override
  String get playbackEnhancements => 'Taasesituse täiustused';

  @override
  String get alwaysOn => 'Alati sees.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Asendage Skip Outro järgmise ekraaniga';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Kuvage ülekate Next Up (Järgmine üles) nupu Skip Outro asemel.';

  @override
  String get playerRouting => 'Mängija marsruutimine';

  @override
  String get preferSoftwareDecoders => 'Eelista tarkvaradekoodereid';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Kasutage enne riistvaradekoodereid FFmpeg (heli) ja libgav1 (AV1). Keelake, kui HDMI-heli läbilaskevõime katkeb.';

  @override
  String get useExternalPlayer => 'Kasutage välist mängijat';

  @override
  String get useExternalPlayerSubtitle =>
      'Avage Android TV valitud välisrakenduses video taasesitus.';

  @override
  String get automaticQueuing => 'Automaatne järjekord';

  @override
  String get preferSdhSubtitles => 'Eelista SDH subtiitreid';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Seadistage automaatsel valimisel prioriteediks SDH/CC subtiitrirajad.';

  @override
  String get webDiagnostics => 'Veebi diagnostika';

  @override
  String get webDiagnosticsTitle => 'Moon TV Veebidiagnostika';

  @override
  String get webDiagnosticsIntro =>
      'Kasutage seda lehte brauseri ühenduvusprobleemide diagnoosimiseks (CORS, segasisu ja avastusseaded).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Tuvastatud segasisu tõrge';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Tuvastatud CORS-i/lennueelse rike';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV tuvastas HTTPS-i lehe, mis üritas helistada HTTP-serveri URL-ile. Brauserid blokeerivad selle päringu enne, kui see teie serverisse jõuab.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV tuvastas brauseri tasemel päringu tõrke, mille tavaliselt põhjustab meediumiserveris puuduv CORS või eelkontrolli päised.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Siht-URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Üksikasjad: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Praegune käitusaja kontekst';

  @override
  String get webDiagnosticsOrigin => 'Päritolu';

  @override
  String get webDiagnosticsScheme => 'Skeem';

  @override
  String get webDiagnosticsPluginMode => 'Plugina režiim';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC skannimine';

  @override
  String get webDiagnosticsForcedServerUrl => 'Sunnitud serveri URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Serveri vaike-URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'Discovery puhverserveri URL';

  @override
  String get notConfigured => 'pole konfigureeritud';

  @override
  String get webDiagnosticsMixedContent => 'Segatud sisu';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'See leht laaditakse HTTPS-i kaudu, kuid üks või mitu konfigureeritud URL-i on HTTP. Brauserid blokeerivad HTTPS-i lehtedel HTTP API-de kutsumise.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Parandus: teenindage oma meediumiserverit või puhverserveri lõpp-punkti HTTPS-i kaudu või laadige Moon TV HTTP kaudu ainult usaldusväärsetes kohalikes võrkudes.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Praeguste käitusaja seadete põhjal ei tuvastatud ilmset segasisu konfiguratsiooni.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORSi kontrollnimekiri';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Luba brauseri lähtekoht valikus Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Lisage jaotisesse Access-Control-Allow-Headers Autoriseerimine, X-Emby-Authorization ja X-Emby-Token.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Avaldage voogesituse ja otsingu käitumise jaoks sisuvahemikku ja aktsepteerimisvahemikku.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Naaske 204 OPTIONSi lennueelsete taotluste juurde.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Päise väljavõtte näide (nginxi stiilis)';

  @override
  String get note => 'Märkus';

  @override
  String get webDiagnosticsNonWebNote =>
      'See diagnostikamarsruut on mõeldud veebi koostamiseks. Kui näete seda mõnel teisel platvormil, ei pruugi need kontrollid kehtida.';

  @override
  String get backToServerSelect => 'Tagasi serverisse Valige';

  @override
  String get signOutAllUsers => 'Logi välja kõik kasutajad';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Mikrofoni luba on jäädavalt keelatud. Luba see süsteemiseadetes.';

  @override
  String get voiceSearchPermissionRequired =>
      'Häälotsingu jaoks on vaja mikrofoni luba.';

  @override
  String get voiceSearchNoMatch => 'Ei saanud sellest aru. Proovi uuesti.';

  @override
  String get voiceSearchNoSpeechDetected => 'Kõnet ei tuvastatud.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofoni viga.';

  @override
  String get voiceSearchNeedsInternet => 'Häälotsing vajab Internetti.';

  @override
  String get voiceSearchServiceBusy => 'Kõneteenus on hõivatud. Proovi uuesti.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Mikrofoni luba on jäädavalt keelatud.';

  @override
  String get microphonePermissionDenied => 'Mikrofoni luba on keelatud.';

  @override
  String get speechRecognitionUnavailable =>
      'Kõnetuvastus pole selles seadmes saadaval.';

  @override
  String get openIosRoutePicker => 'Avage iOS-i marsruudi valija';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay marsruudi valija pole selles seadmes saadaval.';

  @override
  String get videos => 'Videod';

  @override
  String get trailers => 'Treilerid';

  @override
  String get programs => 'Programmid';

  @override
  String get songs => 'Laulud';

  @override
  String get photoAlbums => 'Fotoalbumid';

  @override
  String get photos => 'Fotod';

  @override
  String get people => 'Inimesed';

  @override
  String get recentlyReleasedEpisodes => 'Hiljuti avaldatud episoodid';

  @override
  String get watchAgain => 'Vaata uuesti';

  @override
  String get guestAppearances => 'Külalisesinemised';

  @override
  String get appearancesSeerr => 'Esinemised';

  @override
  String get crewContributionsSeerr => 'Meeskonna panused';

  @override
  String get watchWithGroup => 'Vaadake koos rühmaga';

  @override
  String get errors => 'Vead';

  @override
  String get warnings => 'Hoiatused';

  @override
  String get disk => 'Ketas';

  @override
  String get openInBrowser => 'Avage brauseris';

  @override
  String get embeddedBrowserNotAvailable =>
      'Manustatud brauser pole sellel platvormil saadaval.';

  @override
  String get adminRestartServerConfirmation =>
      'Kas olete kindel, et soovite serveri taaskäivitada?';

  @override
  String get adminShutdownServerConfirmation =>
      'Kas olete kindel, et soovite serveri sulgeda? Peate selle käsitsi taaskäivitama.';

  @override
  String get internal => 'Sisemine';

  @override
  String get idle => 'Tühikäik';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Ühtegi kasutajat ei leitud';

  @override
  String get adminNoUsersMatchSearch =>
      'Teie otsingule ei vasta ükski kasutaja';

  @override
  String get adminNoDevicesFound => 'Ühtegi seadet ei leitud';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Ükski seade ei vasta praegustele filtritele';

  @override
  String get passwordSet => 'Parool määratud';

  @override
  String get noPasswordConfigured => 'Parool pole konfigureeritud';

  @override
  String get remoteAccess => 'Kaugjuurdepääs';

  @override
  String get localOnly => 'Ainult kohalik';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Meediaanalüüsi laadimine ebaõnnestus';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Kombineeritud analüüs kõigis meediumiteekides.';

  @override
  String get analyticsTopArtists => 'Tippkunstnikud';

  @override
  String get analyticsTopAuthors => 'Parimad autorid';

  @override
  String get analyticsTopContributors => 'Peamised panustajad';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kogu',
      one: '1 kogu',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Selle valiku jaoks pole veel ühtegi indekseeritud meedia kogusummat saadaval.';

  @override
  String get analyticsLibraryDetails => 'Raamatukogu üksikasjad';

  @override
  String get analyticsLibraryBreakdown => 'Raamatukogu jaotus';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Ühtegi raamatukogu pole saadaval.';

  @override
  String get adminServerAdministrationTitle => 'Serveri administreerimine';

  @override
  String get adminServerPathData => 'Andmed';

  @override
  String get adminServerPathImageCache => 'Pildi vahemälu';

  @override
  String get adminServerPathCache => 'Vahemälu';

  @override
  String get adminServerPathLogs => 'Palgid';

  @override
  String get adminServerPathMetadata => 'Metaandmed';

  @override
  String get adminServerPathTranscode => 'Ümberkodeerimine';

  @override
  String get adminServerPathWeb => 'Veeb';

  @override
  String get adminNoServerPathsReturned =>
      'See server ei tagastanud ühtegi serveriteed.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% kasutatud';
  }

  @override
  String get userActivity => 'Kasutaja tegevus';

  @override
  String get systemEvents => 'Süsteemi sündmused';

  @override
  String get needsAttention => 'Vajab Tähelepanu';

  @override
  String get adminDrawerSectionServer => 'Server';

  @override
  String get adminDrawerSectionPlayback => 'Taasesitus';

  @override
  String get adminDrawerSectionDevices => 'Seadmed';

  @override
  String get adminDrawerSectionAdvanced => 'Täiustatud';

  @override
  String get adminDrawerSectionPlugins => 'Pluginad';

  @override
  String get adminDrawerSectionLiveTv => 'Otse-TV';

  @override
  String get homeVideos => 'Koduvideod';

  @override
  String get mixedContent => 'Segatud sisu';

  @override
  String get homeVideosAndPhotos => 'Koduvideod ja fotod';

  @override
  String get mixedMoviesAndShows => 'Segafilmid ja -saated';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Salvestisi ei leitud';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension arhiivist ei leitud ühtegi pildilehte.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Manustatud renderdaja ebaõnnestus ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB-i renderdaja nurjus ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Lugeja jaoks puudub kohalik fail: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status raamatuandmete avamisel aadressilt $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Loetava raamatu lõpp-punkt pole saadaval';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Toetamata koomiksiarhiivi vorming: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR-i ekstraheerimise pistikprogramm pole sellel platvormil saadaval.';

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
  String get failedToExtractCbrArchive =>
      '.cbr arhiivi ekstraktimine ebaõnnestus.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7 ekstraheerimine pole sellel platvormil saadaval.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7 ekstraheerimise pistikprogramm pole sellel platvormil saadaval.';

  @override
  String get closeGenrePanel => 'Sule žanri paneel';

  @override
  String get loadingShuffle => 'Juhusliku esituse laadimine...';

  @override
  String get libraryShuffleLabel => 'KOGU SEGAMINE';

  @override
  String get randomShuffleLabel => 'JUHUSLIK SEGAMINE';

  @override
  String get genresShuffleLabel => 'ŽANRIDE SEGAMINE';

  @override
  String get autoHdrSwitching => 'Automaatne HDR-i vahetamine';

  @override
  String get autoHdrSwitchingDescription =>
      'Lubage HDR-i automaatselt HDR-video taasesitamiseks ja taastage väljumisel kuvarežiim.';

  @override
  String get whenFullscreen => 'Täisekraanil';

  @override
  String get changeArtwork => 'Muuda kujunduspilti';

  @override
  String get missing => 'Puudub';

  @override
  String get transcodingLimits => 'Ümberkodeerimise piirangud';

  @override
  String get clearAllArtworkButton => 'Kas tühjendada kõik kujunduspildid?';

  @override
  String get clearAllArtworkWarning =>
      'Kas oled kindel, et soovid kõik allalaaditud kujunduspildid tühjendada?';

  @override
  String get confirmClear => 'Kinnita tühjendamine';

  @override
  String confirmClearMessage(String itemType) {
    return 'Kas oled kindel, et soovid tühjendada selle: $itemType?';
  }

  @override
  String get uploadButton => 'Kas laadida üles?';

  @override
  String get resolutionLabel => 'Eraldusvõime: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Näita ainult liidese keeles kujunduspilte';

  @override
  String get confirmClearAll => 'Kinnita kõigi tühjendamine';

  @override
  String get imageUploadSuccess => 'Pilt laaditi edukalt üles!';

  @override
  String imageUploadFailed(String error) {
    return 'Pildi üleslaadimine ebaõnnestus: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Pildi määramine ebaõnnestus: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Pildi kustutamine ebaõnnestus: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Kõigi kujunduspiltide tühjendamine ebaõnnestus: $error';
  }

  @override
  String get yes => 'Jah';

  @override
  String get posterCategory => 'Plakat';

  @override
  String get backdropsCategory => 'Taustapildid';

  @override
  String get bannerCategory => 'Bänner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Pisipilt';

  @override
  String get artCategory => 'Kujunduspilt';

  @override
  String get discArtCategory => 'Plaadi kujundus';

  @override
  String get screenshotCategory => 'Ekraanipilt';

  @override
  String get boxCoverCategory => 'Karbi esikaas';

  @override
  String get boxRearCoverCategory => 'Karbi tagakaas';

  @override
  String get menuArtCategory => 'Menüü kujundus';

  @override
  String get confirmItemPoster => 'plakat';

  @override
  String get confirmItemBackdrop => 'taustapilt';

  @override
  String get confirmItemBanner => 'bänner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'pisipilt';

  @override
  String get confirmItemArt => 'kujunduspilt';

  @override
  String get confirmItemDiscArt => 'plaadi kujundus';

  @override
  String get confirmItemScreenshot => 'ekraanipilt';

  @override
  String get confirmItemBoxCover => 'karbi esikaas';

  @override
  String get confirmItemBoxRearCover => 'karbi tagakaas';

  @override
  String get confirmItemMenuArt => 'menüü kujundus';

  @override
  String get resolutionAll => 'Kõik';

  @override
  String get resolutionHigh => 'Kõrge (1080p+)';

  @override
  String get resolutionMedium => 'Keskmine (720p)';

  @override
  String get resolutionLow => 'Madal (<720p)';

  @override
  String get sources => 'Allikad';

  @override
  String get audiobookChapters => 'Peatükid';

  @override
  String get audiobookBookmarks => 'Järjehoidjad';

  @override
  String get audiobookNotes => 'Märkmed';

  @override
  String get audiobookQueue => 'Järjekord';

  @override
  String get audiobookTimeline => 'Ajajoon';

  @override
  String get audiobookTimelineEmpty => 'Ajajoon on tühi';

  @override
  String get audiobookFocusedTimeline => 'Kitsendatud ajajoon';

  @override
  String get audiobookExportBookmarks => 'Ekspordi järjehoidjad';

  @override
  String get audiobookExportNotes => 'Ekspordi märkmed';

  @override
  String get audiobookExportAll => 'Ekspordi kõik';

  @override
  String audiobookExportSuccess(String path) {
    return 'Eksporditud asukohta $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Eksportimine ebaõnnestus: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Laulusõnad';

  @override
  String get audiobookAddBookmark => 'Lisa järjehoidja';

  @override
  String get audiobookAddNote => 'Lisa märge';

  @override
  String get audiobookEditNote => 'Muuda märget';

  @override
  String get audiobookNoteHint => 'Kirjuta selle koha kohta märge';

  @override
  String get audiobookSleepTimer => 'Unetaimer';

  @override
  String get audiobookSleepOff => 'Väljas';

  @override
  String get audiobookSleepEndOfChapter => 'Peatüki lõpp';

  @override
  String get audiobookSleepCustom => 'Kohandatud';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining jäänud';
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
  String get audiobookPlaybackSpeed => 'Esituskiirus';

  @override
  String get audiobookRemainingTime => 'Jäänud';

  @override
  String get audiobookElapsedTime => 'Möödunud';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Tagasi $seconds s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Edasi $seconds s';
  }

  @override
  String get audiobookPreviousChapter => 'Eelmine peatükk';

  @override
  String get audiobookNextChapter => 'Järgmine peatükk';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Peatükk $current/$total';
  }

  @override
  String get audiobookNoChapters => 'Peatükke pole';

  @override
  String get audiobookNoBookmarks => 'Järjehoidjaid pole veel';

  @override
  String get audiobookNoNotes => 'Märkmeid pole veel';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Järjehoidja lisatud kohta $position';
  }

  @override
  String get audiobookSpeedReset => 'Lähtesta kiirusele 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Salvesta';

  @override
  String get audiobookCancel => 'Tühista';

  @override
  String get audiobookDelete => 'Kustuta';

  @override
  String get subtitlePreferences => 'Subtiitrite eelistused';

  @override
  String get subtitlePreferencesDescription =>
      'Muuda subtiitrite režiime, vaikekeeli, välimust ja renderdamisvalikuid.';

  @override
  String get subtitleRendering => 'Subtiitrite renderdamine';

  @override
  String get displayOptions => 'Kuvamisvalikud';

  @override
  String get releaseDateAscending => 'Ilmumiskuupäev (kasvav)';

  @override
  String get releaseDateDescending => 'Ilmumiskuupäev (kahanev)';

  @override
  String get groupContributions => 'Rühmita panused';

  @override
  String get groupMultipleRoles => 'Rühmita mitu rolli';

  @override
  String get libraryWriteAccessWarningTitle => 'Kogu kirjutusõiguse hoiatus';

  @override
  String get libraryWriteAccessHowToFix => 'Kuidas seda parandada:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Anna Jellyfini teenuse kasutajale (nt jellyfin või Dockeri PUID/PGID) kirjutusõigused serveris asuvatele meediakogu kaustadele.\n\n2. Või mine Jellyfini juhtpaneelile -> Kogud, muuda seda kogu ja keela „Salvesta kujunduspildid meediakaustadesse“, et kujunduspilte hoitaks Jellyfini sisemises andmebaasis.';

  @override
  String get dismiss => 'Sulge';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Sinu kogu \'$libraryName\' on seadistatud salvestama kujunduspilte otse meediakaustadesse (valik „Salvesta kujunduspildid meediakaustadesse“ on lubatud). Jellyfin kontrollis aga kirjutusõigust ja tal pole luba sellesse kataloogi faile kirjutada:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Näib, et Jellyfinil ei õnnestunud kujunduspilti uuendada. Sinu kogu on seadistatud salvestama kujunduspilte otse meediakaustadesse (valik „Salvesta kujunduspildid meediakaustadesse“ on lubatud). See viga tekib tavaliselt siis, kui Jellyfini serveriprotsessil pole luba sinu meediakataloogidesse faile kirjutada.';

  @override
  String get externalLists => 'Välised loendid';

  @override
  String get replay => 'Esita uuesti';

  @override
  String get fileInformation => 'Faili teave';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Suurus: $size  •  Vorming: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Näita kõiki ($count) helirada';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Näita kõiki ($count) subtiitrirada';
  }

  @override
  String get checkingDirectPlay => 'Otseesituse toe kontrollimine...';

  @override
  String get directPlayCapabilityLabel => 'Otseesituse tugi: ';

  @override
  String get forced => 'Sunnitud';

  @override
  String get transcodeContainerNotSupported =>
      'Mängija ei toeta konteinerivormingut.';

  @override
  String get transcodeVideoCodecNotSupported => 'Videokoodekit ei toetata.';

  @override
  String get transcodeAudioCodecNotSupported => 'Helikoodekit ei toetata.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Subtiitrivormingut ei toetata (nõuab pildile põletamist).';

  @override
  String get transcodeAudioProfileNotSupported => 'Heliprofiili ei toetata.';

  @override
  String get transcodeVideoProfileNotSupported => 'Videoprofiili ei toetata.';

  @override
  String get transcodeVideoLevelNotSupported => 'Videotaset ei toetata.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'See seade ei toeta video eraldusvõimet.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Video bitisügavust ei toetata.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Video kaadrisagedust ei toetata.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Faili bitikiirus ületab mängija voogedastuse piiri.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Video bitikiirus ületab voogedastuse piiri.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Heli bitikiirus ületab voogedastuse piiri.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Helikanalite arvu ei toetata.';

  @override
  String get sortAlphabetical => 'Tähestikuline';

  @override
  String get sortReleaseAscending => 'Ilmumisjärjekord (kasvav)';

  @override
  String get sortReleaseDescending => 'Ilmumisjärjekord (kahanev)';

  @override
  String get sortCustomDragDrop => 'Kohandatud (lohistamisega)';

  @override
  String get playlistSortOptions => 'Esitusloendi sortimisvalikud';

  @override
  String get resetSort => 'Lähtesta sortimine';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Vaata uuesti H$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Vaata esitusloendit uuesti';

  @override
  String get noSubtitlesFound => 'Subtiitreid ei leitud.';

  @override
  String get adminControls => 'Administraatori juhtnupud';

  @override
  String get impellerRendering => 'Renderdusmootor (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller on Flutteri moodne GPU-renderdaja, mis annab sujuvamad animatsioonid ja vähem tõrkeid. Mõnes TV-boksis ja vanemas GPU-s võib see põhjustada häireid või musta pilti; sel juhul lülita see välja. Automaatne valib sinu seadme jaoks parima vaikeväärtuse. Muudatuse rakendamiseks käivita Moon TV uuesti.';

  @override
  String get impellerAuto => 'Automaatne';

  @override
  String get impellerOn => 'Sees';

  @override
  String get impellerOff => 'Väljas';

  @override
  String get impellerRestartTitle => 'Vajalik on taaskäivitus';

  @override
  String get impellerRestartMessage =>
      'Renderdusmootori muutmiseks tuleb Moon TV taaskäivitada. Sulge rakendus nüüd ja ava see uuesti, et muudatus rakenduks.';

  @override
  String get impellerCloseNow => 'Sulge rakendus nüüd';

  @override
  String get adminRefreshLibrary => 'Värskenda kogu';

  @override
  String get adminRefreshAllLibraries => 'Värskenda kõiki kogusid';

  @override
  String get adminRepoSortDateOldest => 'Lisamiskuupäev (vanimad enne)';

  @override
  String get adminRepoSortDateNewest => 'Lisamiskuupäev (uusimad enne)';

  @override
  String get adminRepoSortNameAsc => 'Tähestikuline (A–Ü)';

  @override
  String get adminRepoSortNameDesc => 'Tähestikuline (Ü–A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Serveri analüütika laadimine... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource =>
      'Sama mis lähtefailil';

  @override
  String get imdbTop250Movies => 'IMDb 250 parimat filmi';

  @override
  String get imdbTop250TvShows => 'IMDb 250 parimat sarja';

  @override
  String get imdbMostPopularMovies => 'IMDb populaarseimad filmid';

  @override
  String get imdbMostPopularTvShows => 'IMDb populaarseimad sarjad';

  @override
  String get imdbLowestRatedMovies => 'IMDb madalaima hinnanguga filmid';

  @override
  String get imdbTopEnglishMovies => 'IMDb parimad ingliskeelsed filmid';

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
