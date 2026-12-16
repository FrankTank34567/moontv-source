// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'Fiókbeállítások';

  @override
  String get interfaceLanguage => 'Felület nyelve';

  @override
  String get systemLanguageDefault => 'Alapértelmezett';

  @override
  String get signIn => 'Bejelentkezés';

  @override
  String get empty => 'Üres';

  @override
  String connectingToServer(String serverName) {
    return 'Csatlakozás $serverName-hez';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Jelszó';

  @override
  String get username => 'Felhasználónév';

  @override
  String get email => 'E-mail';

  @override
  String get quickConnectInstruction =>
      'Írd be ezt a kódot a szervered webes irányítópultján:';

  @override
  String get waitingForAuthorization => 'Várakozás az engedélyezésre...';

  @override
  String get back => 'Vissza';

  @override
  String get serverUnavailable => 'A szerver nem elérhető';

  @override
  String get loginFailed => 'Nem sikerült bejelentkezni';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect nem érhető el: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect nem érhető el ($status): $detail';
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
  String get whosWatching => 'Ki nézi?';

  @override
  String get addUser => 'Felhasználó hozzáadása';

  @override
  String get selectServer => 'Szerver kiválasztása';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV verzió $version';
  }

  @override
  String get savedServers => 'Mentett szerverek';

  @override
  String get discoveredServers => 'Felfedezett szerverek';

  @override
  String get noneFound => 'Egyik sem található';

  @override
  String get unableToConnectToServer => 'Nem lehet csatlakozni a szerverhez';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Szerver hozzáadása';

  @override
  String get embyConnect => 'Emby Connect';

  @override
  String get removeServer => 'Szerver eltávolítása';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Eltávolítod a(z) „$serverName” szervert a szervereid közül?';
  }

  @override
  String get cancel => 'Mégse';

  @override
  String get remove => 'Eltávolítás';

  @override
  String get connectToServer => 'Csatlakozás a szerverhez';

  @override
  String get serverAddress => 'Szerver címe';

  @override
  String get serverAddressHint => 'https://te-szervered.pelda.com';

  @override
  String get connect => 'Csatlakozás';

  @override
  String get secureStorageUnavailable => 'Biztonságos tárhely nem érhető el';

  @override
  String get secureStorageUnavailableMessage =>
      'A Moon TV nem tudott hozzáférni a rendszer kulcstartójához. A bejelentkezés folytatódhat, de előfordulhat, hogy a biztonságos tokentároló nem érhető el, amíg a kulcstartót fel nem oldják.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Alkalmazástéma';

  @override
  String get detailScreenStyle => 'Részletképernyő stílusa';

  @override
  String get detailScreenStyleSubtitle =>
      'A klasszikus az eredeti, középre igazított Moon TV elrendezés. A modern egy reszponzív, moziszerű elrendezés.';

  @override
  String get detailScreenStyleMoonfin => 'Klasszikus';

  @override
  String get detailScreenStyleModern => 'Modern';

  @override
  String get expandedTabs => 'Kibontott lapok';

  @override
  String get expandedTabsSubtitle =>
      'Lapok tartalmának automatikus megjelenítése a lapok böngészése közben. Kapcsold ki az egyes lapok kézi megnyitásához és bezárásához.';

  @override
  String get showTechnicalDetails => 'Megjelenjenek a technikai részletek?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Kodek-, felbontás- és stream-információk megjelenítése a banner-összefoglalóban';

  @override
  String get recommendationSystem => 'Ajánlórendszer';

  @override
  String get recommendationSystemSubtitle =>
      'Használd a Moon TV ajánlásai helyi könyvtári algoritmust vagy az online TMDb hasonlósági mutatóit. Megjegyzés: Az online ajánlásokhoz be kell állítani a Felfedezést.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV ajánlásai';

  @override
  String get recommendationSystemTmdb => 'TMDb hasonlóság';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Alkalmazod a szülői korhatár-korlátot?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Korlátozd a „Moon TV ajánlásai” javaslatait a célmédia szülői korhatár-besorolása alapján';

  @override
  String get interfaceStyle => 'Felület stílusa';

  @override
  String get interfaceStyleSubtitle =>
      'Az automatikus igazodik az eszközödhöz. Válaszd az Apple vagy a Material stílust a kinézet rögzítéséhez.';

  @override
  String get interfaceStyleAutomatic => 'Automatikus';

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
  String get glassQuality => 'Üveghatás minősége';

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
      'Az Automatikus opció kiválasztja a legjobb üveghatást ehhez az eszközhöz. A Teljes opció valódi elmosódást kényszerít ki, a Csökkentett pedig egy könnyű üveget használ, amivel GPU-teljesítményt takaríthatsz meg.';

  @override
  String get glassQualityAuto => 'Automatikus';

  @override
  String get glassQualityFull => 'Teljes';

  @override
  String get glassQualityReduced => 'Csökkentett';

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
      'Alkalmazz egy teljesen egyedi témát, és válts az Apple vagy a Material által ihletett felhasználói felületre.';

  @override
  String get customThemeTitle => 'Egyedi téma';

  @override
  String get customThemeSubtitle =>
      'Az egyedi témák módosítják a Moon TV vizuális elemeit. Válassz egyet a stílusodhoz illő lehetőségek közül.';

  @override
  String get keyboardPreferSystemIme =>
      'Rendszerbillentyűzet előnyben részesítése';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Használd alapértelmezetten az eszközöd beviteli módját a szövegbevitelhez';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Klasszikus';

  @override
  String get themeMoonfinSubtitle => 'Az eredeti, letisztult alapértelmezés.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave stílus bíbor fénnyel, ciánkék szöveggel és erősebb króm kontraszttal';

  @override
  String get themeGlass => 'Üveg';

  @override
  String get themeGlassSubtitle =>
      'Folyékony üveg stílus színátmenetes háttérrel, jeges felülettel és Apple-kék kiemelő színnel';

  @override
  String get theme8BitHero => '8-bites hős';

  @override
  String get theme8BitHeroSubtitle =>
      'Retró pixel-art stílus egyedi színpalettával, szögletes szegélyekkel, éles vetett árnyékokkal és pixel betűtípussal';

  @override
  String get embyConnectSignInSubtitle =>
      'Jelentkezz be az Emby Connect fiókoddal';

  @override
  String get emailOrUsername => 'E-mail-cím vagy felhasználónév';

  @override
  String get selectAServer => 'Válassz ki egy szervert';

  @override
  String get tryAgain => 'Próbáld újra';

  @override
  String get noLinkedServers =>
      'Nincsenek szerverek társítva ehhez az Emby Connect fiókhoz';

  @override
  String get invalidEmbyConnectCredentials =>
      'Érvénytelen Emby Connect hitelesítési adatok';

  @override
  String get invalidEmbyConnectLogin =>
      'Érvénytelen Emby Connect felhasználónév vagy jelszó';

  @override
  String get embyConnectExchangeNotSupported =>
      'A szerver nem támogatja az Emby Connect cserét';

  @override
  String get embyConnectNetworkError =>
      'Hálózati hiba az Emby Connecttel vagy a kiválasztott szerverrel való kapcsolatfelvétel során';

  @override
  String get loadingLinkedServers => 'Összekapcsolt szerverek betöltése...';

  @override
  String get connectingToServerEllipsis => 'Csatlakozás a szerverhez...';

  @override
  String get noReachableAddress => 'Nincs megadva elérhető cím';

  @override
  String get invalidServerExchangeResponse =>
      'Érvénytelen válasz a szervercsere-végponttól';

  @override
  String unableToConnectTo(String target) {
    return 'Nem sikerült csatlakozni a következőhöz: $target';
  }

  @override
  String get exitApp => 'Kilépsz a Moon TV?';

  @override
  String get exitAppConfirmation => 'Biztosan ki szeretnél lépni?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Kilépés';

  @override
  String get gameMenu => 'Menü';

  @override
  String get gamePaused => 'Szüneteltetve';

  @override
  String get gameSaveState => 'Állás mentése';

  @override
  String get games => 'Játékok';

  @override
  String get gameLoadState => 'Állás betöltése';

  @override
  String get gameFastForward => 'Gyorstekerés';

  @override
  String get gameEmulatorSettings => 'Emulátor-beállítások';

  @override
  String get gameNoCoreOptions =>
      'Ez a mag nem rendelkezik módosítható beállításokkal.';

  @override
  String get gameHoldToOpenMenu => 'Tartsd lenyomva a menü megnyitásához';

  @override
  String get gamePlaybackUnsupported =>
      'A játékok lejátszása még nem támogatott ezen az eszközön.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Nem sikerült betölteni a kezdősorokat';

  @override
  String get noHomeRowsHint =>
      'Próbáld meg frissíteni vagy csökkenteni az aktív kezdőképernyő-szakaszokat.';

  @override
  String get retryHomeRows => 'Kezdősorok újrapróbálása';

  @override
  String get guide => 'Műsorújság';

  @override
  String get recordings => 'Felvételek';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Ütemezés';

  @override
  String get noItemsFound => 'Nem találhatók elemek';

  @override
  String get home => 'Kezdőlap';

  @override
  String get browseAll => 'Összes böngészése';

  @override
  String get genres => 'Műfajok';

  @override
  String get collectionPlaceholder => 'Itt jelennek meg a gyűjtemény elemei';

  @override
  String get browseByLetter => 'Böngészés betű szerint';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Itt jelenik meg az ábécé szerinti böngészés';

  @override
  String get suggestions => 'Javaslatok';

  @override
  String get suggestionsPlaceholder => 'A javasolt elemek itt jelennek meg';

  @override
  String get failedToLoadLibraries => 'Nem sikerült betölteni a könyvtárakat';

  @override
  String get noLibrariesFound => 'Nem található könyvtár';

  @override
  String get library => 'Könyvtár';

  @override
  String get displaySettings => 'Megjelenítési beállítások';

  @override
  String get allGenres => 'Minden műfaj';

  @override
  String get noGenresFound => 'Nem található műfaj';

  @override
  String failedToLoadFolderError(String error) {
    return 'Nem sikerült betölteni a mappát: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Ez a mappa üres';

  @override
  String itemCountLabel(int count) {
    return '$count elem';
  }

  @override
  String get failedToLoadFavorites => 'Nem sikerült betölteni a kedvenceket';

  @override
  String get retry => 'Próbáld újra';

  @override
  String get noFavoritesYet => 'Még nincs kedvenc';

  @override
  String get favorites => 'Kedvencek';

  @override
  String totalCountItems(int count) {
    return '$count elem';
  }

  @override
  String get continuing => 'Folyamatban';

  @override
  String get ended => 'Véget ért';

  @override
  String get sortAndFilter => 'Rendezés és szűrés';

  @override
  String get sortBy => 'Rendezés';

  @override
  String get display => 'Megjelenítés';

  @override
  String get small => 'Kicsi';

  @override
  String get medium => 'Közepes';

  @override
  String get large => 'Nagy';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — műfajok';
  }

  @override
  String get views => 'Nézetek';

  @override
  String get albums => 'Albumok';

  @override
  String get albumArtists => 'Album előadói';

  @override
  String get artists => 'Előadók';

  @override
  String get bookmarks => 'Könyvjelzők';

  @override
  String get noSavedBookmarks =>
      'Ehhez a címhez még nincsenek mentett könyvjelzők.';

  @override
  String get openBook => 'Könyv megnyitása';

  @override
  String get chapter => 'Fejezet';

  @override
  String get page => 'Oldal';

  @override
  String get bookmark => 'Könyvjelző';

  @override
  String get justNow => 'Éppen most';

  @override
  String minutesAgo(int count) {
    return '$count perce';
  }

  @override
  String hoursAgo(int count) {
    return '$count órája';
  }

  @override
  String daysAgo(int count) {
    return '$count napja';
  }

  @override
  String get discoverySubjects => 'Felfedezési témakörök';

  @override
  String get pickDiscoverySubjects =>
      'Válaszd ki, mely témacsatornák jelenjenek meg a Felfedezésben.';

  @override
  String get apply => 'Alkalmaz';

  @override
  String get openLink => 'Hivatkozás megnyitása';

  @override
  String get scanWithYourPhone => 'Olvasd be a telefonoddal';

  @override
  String get audiobookGenres => 'Hangoskönyv műfajok';

  @override
  String get pickAudiobookGenres =>
      'Válaszd ki, mely műfajokat szeretnéd megjeleníteni a Hangoskönyv-felfedezésben.';

  @override
  String get discoverAudiobooks => 'Fedezd fel a hangoskönyveket';

  @override
  String get librivoxDescription =>
      'Népszerű, szabadon hozzáférhető művek a LibriVoxtól.';

  @override
  String titlesCount(int count) {
    return '$count cím';
  }

  @override
  String get scrollLeft => 'Görgess balra';

  @override
  String get scrollRight => 'Görgess jobbra';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre =>
      'Jelenleg nem sikerült betölteni ezt a műfajt.';

  @override
  String get continueReading => 'Olvasás folytatása';

  @override
  String get savedHighlights => 'Mentett kiemelések';

  @override
  String get continueListening => 'Hallgatás folytatása';

  @override
  String get listen => 'Hallgatás';

  @override
  String get resume => 'Folytatás';

  @override
  String get failedToLoadLibrary => 'Nem sikerült betölteni a könyvtárat';

  @override
  String get popularNow => 'Most népszerű';

  @override
  String get savedForLater => 'Későbbre mentve';

  @override
  String get topListens => 'Legtöbbet hallgatott';

  @override
  String get unreadDiscoveries => 'Olvasatlan felfedezések';

  @override
  String get pickUpAgain => 'Vedd fel újra';

  @override
  String get bookHighlightsDescription =>
      'Könyveid kiemelésekkel, kedvencekkel vagy olvasási folyamattal.';

  @override
  String get handPickedFromLibrary => 'Kézzel válogatott a könyvtáradból.';

  @override
  String get handPickedFromListeningQueue =>
      'Kézzel válogatott a hallgatási sorodból.';

  @override
  String get booksWithHighlights =>
      'Könyvek kiemelésekkel, kedvencekkel vagy olvasási folyamattal.';

  @override
  String get jumpBackNarration =>
      'Ugorj vissza a narrációba anélkül, hogy keresgélnéd a helyed.';

  @override
  String get unreadBooksReady =>
      'Olvasatlan könyvek készen állnak a következő csendes órára.';

  @override
  String get quickAccessFavorites =>
      'Gyors hozzáférés a könyvekhez, amelyekhez folyamatosan visszatérsz.';

  @override
  String get searchAudiobooks => 'Hangoskönyvek keresése';

  @override
  String get searchYourLibrary => 'Keresés a könyvtáradban';

  @override
  String get pickUpStory => 'Folytasd a történetet ott, ahol abbahagytad';

  @override
  String get savedPlacesChapters =>
      'Mentett helyeid és befejezetlen fejezeteid';

  @override
  String authorsCount(int count) {
    return '$count szerző';
  }

  @override
  String genresCount(int count) {
    return '$count műfaj';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% kész';
  }

  @override
  String get readyWhenYouAre => 'Készen áll, ha te is.';

  @override
  String get details => 'Részletek';

  @override
  String get listeningRoom => 'Hallgatószoba';

  @override
  String get bookmarksAndProgress => 'Könyvjelzők és folyamat';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count cím olvasás-központú böngészésre rendezve.';
  }

  @override
  String get titles => 'Címek';

  @override
  String get allTitles => 'Minden cím';

  @override
  String get authors => 'Szerzők';

  @override
  String get browseByAuthor => 'Böngészés szerző szerint';

  @override
  String get browseByGenre => 'Böngészés műfaj szerint';

  @override
  String get discover => 'Felfedezés';

  @override
  String get trendingTitlesOpenLibrary =>
      'Felkapott címek témakör szerint az Open Libraryből.';

  @override
  String get noBookmarkedItems =>
      'Még nincsenek könyvjelzővel ellátott tételek';

  @override
  String get nothingMatchesSection =>
      'Ebben a szakaszban még nem szerepel semmi. Próbálj ki egy másik lapot, vagy térj vissza, miután befejeződött a könyvtár szinkronizálása.';

  @override
  String noLabelFound(String label) {
    return 'Nem található $label';
  }

  @override
  String get folder => 'Mappa';

  @override
  String get filters => 'Szűrők';

  @override
  String get readingStatus => 'Olvasási állapot';

  @override
  String get playedStatus => 'Lejátszott állapot';

  @override
  String get readStatus => 'Olvasott';

  @override
  String get watched => 'Megtekintett';

  @override
  String get unwatched => 'Nézetlen';

  @override
  String get seriesStatus => 'Sorozat állapota';

  @override
  String get allLibraries => 'Minden könyvtár';

  @override
  String get books => 'Könyvek';

  @override
  String get latestBooks => 'Legújabb könyvek';

  @override
  String get latestAudiobooks => 'Legújabb hangoskönyvek';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count könyv',
      one: '1 könyv',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Könyv';

  @override
  String get bookFormatAudiobook => 'Hangoskönyv';

  @override
  String bookPercentRead(int percent) {
    return '$percent% elolvasva';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time van hátra';
  }

  @override
  String get bookHeroRead => 'Olvasás';

  @override
  String get bookHeroListen => 'Hallgatás';

  @override
  String get author => 'Szerző';

  @override
  String get unknownAuthor => 'Ismeretlen szerző';

  @override
  String get uncategorized => 'Nincs kategorizálva';

  @override
  String get overview => 'Áttekintés';

  @override
  String get noLibrivoxDescription =>
      'Ehhez a műhöz még nincs leírás a LibriVoxtól.';

  @override
  String get readers => 'Felolvasók';

  @override
  String get openLinks => 'Hivatkozások megnyitása';

  @override
  String get librivoxPage => 'LibriVox oldal';

  @override
  String get internetArchive => 'Internet Archive';

  @override
  String get rssFeed => 'RSS-csatorna';

  @override
  String get downloadZip => 'ZIP letöltése';

  @override
  String sectionCountLabel(int count) {
    return '$count szakasz';
  }

  @override
  String get noOpenLibraryOverview =>
      'Ehhez a címhez még nem áll rendelkezésre áttekintés az Open Library-től.';

  @override
  String get subjects => 'Témakörök';

  @override
  String get all => 'Minden';

  @override
  String booksCount(int count) {
    return '$count könyv';
  }

  @override
  String get couldNotLoadSubject => 'Ez a téma jelenleg nem tölthető be.';

  @override
  String get audiobookDetails => 'Hangoskönyv részletei';

  @override
  String authorsCountTitle(int count) {
    return '$count szerző';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hangoskönyv',
      one: '1 hangoskönyv',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Dallista';

  @override
  String get itemListPlaceholder => 'Itt fog megjelenni a tétellista';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Törlés';

  @override
  String get save => 'Mentés';

  @override
  String get moreLikeThis => 'Még több ilyen';

  @override
  String get castAndCrew => 'Szereplők és stáb';

  @override
  String get collection => 'Gyűjtemény';

  @override
  String get episodes => 'Epizódok';

  @override
  String get seasons => 'Évadok';

  @override
  String get chapters => 'Fejezetek';

  @override
  String get features => 'Különlegességek';

  @override
  String get movies => 'Filmek';

  @override
  String get musicVideos => 'Zenei videók';

  @override
  String get series => 'Sorozatok';

  @override
  String get other => 'Egyéb';

  @override
  String get discography => 'Diszkográfia';

  @override
  String get similarArtists => 'Hasonló előadók';

  @override
  String get tableOfContents => 'Tartalomjegyzék';

  @override
  String get tracklist => 'Dallista';

  @override
  String discNumber(int number) {
    return '$number. lemez';
  }

  @override
  String get biography => 'Életrajz';

  @override
  String get authorDetails => 'Szerző adatai';

  @override
  String get noOverviewAvailable =>
      'Erről a címről még nem áll rendelkezésre áttekintés.';

  @override
  String get noBiographyAvailable => 'A szerző életrajza nem érhető el.';

  @override
  String get noBooksFound => 'Nem található könyv ehhez a szerzőhöz.';

  @override
  String get unableToLoadAuthorDetails =>
      'Jelenleg nem lehet betölteni a szerző adatait.';

  @override
  String firstPublished(int year) {
    return 'Első megjelenés: $year';
  }

  @override
  String published(int year) {
    return 'Megjelent: $year';
  }

  @override
  String get publicationDateUnknown => 'A megjelenés dátuma ismeretlen';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count évad',
      one: '1 évad',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Befejezés: $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Elemek';

  @override
  String get extras => 'Extrák';

  @override
  String get behindTheScenes => 'Kulisszák mögött';

  @override
  String get deletedScenes => 'Kivágott jelenetek';

  @override
  String get featurettes => 'Kisfilmek';

  @override
  String get interviews => 'Interjúk';

  @override
  String get scenes => 'Jelenetek';

  @override
  String get shorts => 'Rövidfilmek';

  @override
  String timeRemaining(String time) {
    return '$time van hátra';
  }

  @override
  String endsIn(String time) {
    return 'Befejezés $time múlva';
  }

  @override
  String get view => 'Megtekintés';

  @override
  String get resumeReading => 'Olvasás folytatása';

  @override
  String get read => 'Olvasás';

  @override
  String resumeFrom(String position) {
    return 'Folytatás innen: $position';
  }

  @override
  String get startOver => 'Kezdés elölről';

  @override
  String get restart => 'Újraindítás';

  @override
  String get readOffline => 'Offline olvasás';

  @override
  String get playOffline => 'Lejátszás offline';

  @override
  String get audio => 'Hangsáv';

  @override
  String get subtitles => 'Feliratok';

  @override
  String get version => 'Változat';

  @override
  String get cast => 'Átküldés';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Előzetes';

  @override
  String get finished => 'Befejezve';

  @override
  String get unread => 'Olvasatlan';

  @override
  String get favorited => 'Kedvenc';

  @override
  String get favorite => 'Kedvenc';

  @override
  String get playlist => 'Lejátszási listához adás';

  @override
  String get downloaded => 'Letöltve';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Az összes letöltése';

  @override
  String get download => 'Letöltés';

  @override
  String get deleteDownloaded => 'Letöltöttek törlése';

  @override
  String get goToSeries => 'Ugrás a sorozathoz';

  @override
  String get editMetadata => 'Metaadatok szerkesztése';

  @override
  String get less => 'Kevesebb';

  @override
  String get more => 'Több';

  @override
  String get deleteItem => 'Elem törlése';

  @override
  String get deletePlaylist => 'Lejátszási lista törlése';

  @override
  String get deletePlaylistMessage =>
      'Törlöd ezt a lejátszási listát a szerverről?';

  @override
  String get deleteItemMessage => 'Törlöd ezt az elemet a szerverről?';

  @override
  String get failedToDeletePlaylist =>
      'Nem sikerült törölni a lejátszási listát';

  @override
  String get failedToDeleteItem => 'Nem sikerült törölni az elemet';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Lejátszási lista átnevezése';

  @override
  String get playlistName => 'Lejátszási lista neve';

  @override
  String get deleteDownloadedAlbum => 'Letöltött album törlése';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Törlöd a(z) „$title” letöltött számait?';
  }

  @override
  String get downloadedTracksDeleted => 'A letöltött számok törölve';

  @override
  String get downloadedTracksDeleteFailed =>
      'Néhány letöltött zeneszámot nem sikerült törölni';

  @override
  String get noTracksLoaded => 'Nincsenek betöltve számok';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Nincs betöltött $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title letöltése ($count elem)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Biztosan törlöd a(z) „$name” elemet a szerverről? Ez a művelet nem vonható vissza.';
  }

  @override
  String get itemDeleted => 'Elem törölve';

  @override
  String get noPlayableTrailerFound => 'Nem található lejátszható előzetes.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Nem támogatott könyvformátum: .$extension';
  }

  @override
  String get audioTrack => 'Hangsáv';

  @override
  String get subtitleTrack => 'Feliratsáv';

  @override
  String get none => 'Nincs';

  @override
  String get downloadSubtitlesLabel => 'Feliratok letöltése...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Keresés az OpenSubtitles beépülő modul használatával';

  @override
  String get downloadSubtitles => 'Feliratok letöltése';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'A kiválasztott felirat érvénytelen.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Felirat letöltve és kiválasztva: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Felirat letöltve. A megjelenése eltarthat egy kis ideig, amíg a Jellyfin frissíti az elemet.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Nem találhatók távoli feliratok a(z) $language nyelvhez.';
  }

  @override
  String get selectVersion => 'Verzió kiválasztása';

  @override
  String versionNumber(int number) {
    return 'Verzió: $number';
  }

  @override
  String get downloadAllQuality => 'Az összes letöltése — minőség';

  @override
  String get downloadQuality => 'Letöltés minősége';

  @override
  String get originalFileNoReencoding => 'Eredeti fájl, nincs újrakódolás';

  @override
  String get originalFilesNoReencoding => 'Eredeti fájlok, nincs újrakódolás';

  @override
  String get noEpisodesLoaded => 'Nincsenek betöltve epizódok';

  @override
  String downloadingItem(String name, String quality) {
    return '$name letöltése ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Letöltött fájlok törlése';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Törlöd a(z) $typeLabel helyben tárolt fájljait?\n\nEzzel tárhelyet szabadítasz fel. Később újra letöltheted.';
  }

  @override
  String get downloadedFilesDeleted => 'A letöltött fájlok törölve';

  @override
  String get failedToDeleteFiles => 'Nem sikerült törölni a fájlokat';

  @override
  String get deleteFiles => 'Fájlok törlése';

  @override
  String get director => 'RENDEZŐ';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'RENDEZŐK';

  @override
  String get writer => 'ÍRÓ';

  @override
  String get writers => 'ÍRÓK';

  @override
  String get studio => 'STÚDIÓ';

  @override
  String studioMoreCount(int count) {
    return '+$count további';
  }

  @override
  String totalEpisodes(int count) {
    return '$count epizód';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return '$number. epizód';
  }

  @override
  String chapterNumber(int number) {
    return '$number. fejezet';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zeneszám',
      one: '1 zeneszám',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fejezet',
      one: '1 fejezet',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Született: $date';
  }

  @override
  String died(String date) {
    return 'Elhunyt: $date';
  }

  @override
  String age(int age) {
    return 'Életkor: $age';
  }

  @override
  String get showLess => 'Mutass kevesebbet';

  @override
  String get readMore => 'Olvass tovább';

  @override
  String get shuffle => 'Keverés';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Összes zene keverése';

  @override
  String get carSignInPrompt => 'Jelentkezz be a Moon TV a telefonodon';

  @override
  String get carServerUnreachable => 'A szervered nem érhető el';

  @override
  String downloadsCount(int count) {
    return '$count letöltés';
  }

  @override
  String get perfectMatch => 'Tökéletes párosítás';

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
    return '$count csatorna';
  }

  @override
  String get mono => 'Monó';

  @override
  String get stereo => 'Sztereó';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'A távoli felirat $action műveletéhez a felhasználónak Jellyfin feliratkezelési jogosultságra van szüksége.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Nem sikerült a feliratok „$action” művelete: ez az elem nem található.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Nem sikerült a távoli felirat $action művelete: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Most nem sikerült a feliratok „$action” művelete. Próbáld újra egy kis idő múlva.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Nem sikerült a távoli feliratok $action.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'a(z) „$name” összes letöltött epizódja';
  }

  @override
  String get deleteSeasonFiles => 'az összes letöltött epizód ebben az évadban';

  @override
  String get stillWatching => 'Még mindig nézed?';

  @override
  String get unableToLoadTrailerStream =>
      'Nem sikerült betölteni az előzetes adatfolyamot.';

  @override
  String get trailerTimedOut =>
      'Az előzetes betöltése közben időtúllépés történt.';

  @override
  String get playbackFailedForTrailer =>
      'Ennek az előzetesnek a lejátszása nem sikerült.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Az átküldés nem érhető el offline lejátszás közben.';

  @override
  String castActionFailed(String label, String error) {
    return 'Nem sikerült a(z) $label művelet: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Nem sikerült beállítani az átküldés hangerejét: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label vezérlése';
  }

  @override
  String get deviceVolume => 'Eszköz hangereje';

  @override
  String get unavailable => 'Nem elérhető';

  @override
  String get syncPosition => 'Szinkronizálási pozíció';

  @override
  String stopCast(String label) {
    return '$label leállítása';
  }

  @override
  String get queueIsEmpty => 'A sor üres';

  @override
  String trackNumber(int number) {
    return '$number. szám';
  }

  @override
  String get remotePlayback => 'Távoli lejátszás';

  @override
  String get castingToGoogleCast => 'Átküldés ide: Google Cast';

  @override
  String get castingViaAirPlay => 'Átküldés a következőn keresztül: AirPlay';

  @override
  String get castingViaDlna => 'Átküldés a következőn keresztül: DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds másodperc';
  }

  @override
  String get longPressToUnlock => 'Tartsd nyomva hosszan a feloldáshoz';

  @override
  String get off => 'Ki';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Automatikus';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'Bitráta felülírása';

  @override
  String get audioDelay => 'Hangkésleltetés';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Feliratkésleltetés';

  @override
  String get reset => 'Visszaállítás';

  @override
  String get playbackInformation => 'Lejátszási információk';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Lejátszás';

  @override
  String get playMethod => 'Lejátszás módja';

  @override
  String get directPlay => 'Közvetlen lejátszás';

  @override
  String get transcoding => 'Átkódolás';

  @override
  String get transcodeReasons => 'Átkódolási okok';

  @override
  String get player => 'Lejátszó';

  @override
  String get container => 'Konténer';

  @override
  String get bitrate => 'Bitráta';

  @override
  String get video => 'Videó';

  @override
  String get resolution => 'Felbontás';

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
  String get videoBitrate => 'Videó bitráta';

  @override
  String get track => 'Sáv';

  @override
  String get channels => 'Csatornák';

  @override
  String get audioBitrate => 'Audió bitráta';

  @override
  String get sampleRate => 'Mintavételi gyakoriság';

  @override
  String get format => 'Formátum';

  @override
  String get type => 'Típus';

  @override
  String get external => 'Külső';

  @override
  String get embedded => 'Beágyazott';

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
    return '$protocol munkamenet-hiba';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Nem sikerült betölteni a könyv részleteit: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Az alkalmazáson belüli EPUB-megjelenítés még nem érhető el ezen a platformon.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Ez a formátum (.$extension) még nem jeleníthető meg az alkalmazáson belül.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'A beágyazott dokumentum-megjelenítés nem érhető el ezen a platformon.';

  @override
  String get couldNotOpenExternalViewer =>
      'Nem sikerült megnyitni a külső megjelenítőt.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Nem sikerült megnyitni az alkalmazáson belüli olvasót: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Már van mentett könyvjelző a következő helyen: $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Könyvjelző hozzáadva: $label';
  }

  @override
  String get noBookmarksYet =>
      'Még nincsenek könyvjelzők.\nÉrintsd meg a könyvjelző ikont olvasás közben a pozíció mentéséhez.';

  @override
  String get noTableOfContentsAvailable => 'Nincs elérhető tartalomjegyzék';

  @override
  String pageLabel(int number) {
    return '$number. oldal';
  }

  @override
  String get position => 'Pozíció';

  @override
  String get bookReader => 'Könyvolvasó';

  @override
  String formatExtension(String extension) {
    return 'Formátum: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% elolvasva';
  }

  @override
  String get updating => 'Frissítés...';

  @override
  String get markUnread => 'Megjelölés olvasatlanként';

  @override
  String get markAsRead => 'Megjelölés olvasottként';

  @override
  String get reloadReader => 'Olvasó újratöltése';

  @override
  String get noPagesFound => 'Nem található oldal.';

  @override
  String get failedToDecodePageImage =>
      'Nem sikerült dekódolni az oldal képét.';

  @override
  String resetZoom(String zoom) {
    return 'Nagyítás alaphelyzetbe (${zoom}x)';
  }

  @override
  String get singlePage => 'Egyoldalas';

  @override
  String get twoPageSpread => 'Kétoldalas terítés';

  @override
  String get addBookmark => 'Könyvjelző hozzáadása';

  @override
  String get bookmarksEllipsis => 'Könyvjelzők...';

  @override
  String get markedAsRead => 'Olvasottként megjelölve';

  @override
  String get markedAsUnread => 'Olvasatlanként megjelölve';

  @override
  String failedToUpdateReadState(String error) {
    return 'Nem sikerült frissíteni az olvasási állapotot: $error';
  }

  @override
  String get themeSystem => 'Téma: Rendszer';

  @override
  String get themeLight => 'Téma: Világos';

  @override
  String get themeDark => 'Téma: Sötét';

  @override
  String get themeSepia => 'Téma: Szépia';

  @override
  String get invertColorsFixedLayout =>
      'Színek megfordítása (rögzített elrendezés)';

  @override
  String get invertColorsPdf => 'Színek megfordítása (PDF)';

  @override
  String get preparingInAppReader =>
      'Alkalmazáson belüli olvasó előkészítése...';

  @override
  String get pdfDataNotAvailable => 'PDF-adatok nem állnak rendelkezésre.';

  @override
  String get readerFallbackModeActive => 'Az olvasó tartalék üzemmódja aktív';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Ez a platform nem tudja futtatni a beágyazott dokumentum-megjelenítőt a(z) $extension fájlokhoz.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Használd az Olvasó újratöltése opciót, miután támogatott célplatformra váltottál (Android, iOS, macOS).';

  @override
  String get openExternally => 'Megnyitás külső alkalmazással';

  @override
  String get noEpubChaptersFound => 'Nem található EPUB-fejezet.';

  @override
  String get readerNotReady => 'Az olvasó nem áll készen.';

  @override
  String get seriesRecordings => 'Sorozatfelvételek';

  @override
  String get now => 'Most';

  @override
  String get sports => 'Sport';

  @override
  String get news => 'Hírek';

  @override
  String get kids => 'Gyerekek';

  @override
  String get premiere => 'Bemutató';

  @override
  String get guideTimeline => 'Műsorújság idővonala';

  @override
  String failedToLoadGuide(String error) {
    return 'Nem sikerült betölteni a műsorújságot: $error';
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
  String get noChannelsFound => 'Nem található csatorna';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'ÉLŐ';

  @override
  String guideNextProgram(String time, String title) {
    return 'Következő: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes perc van hátra';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours óra van hátra';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours óra $minutes perc van hátra';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels =>
      'Eltávolítva a kedvenc csatornák közül';

  @override
  String get addedToFavoriteChannels => 'Hozzáadva a kedvenc csatornákhoz';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Nem sikerült frissíteni a kedvenc csatornát';

  @override
  String get unfavoriteChannel => 'Kedvenc eltávolítása';

  @override
  String get favoriteChannel => 'Kedvenc csatorna';

  @override
  String get record => 'Felvétel';

  @override
  String get cancelRecordingAction => 'Felvétel megszakítása';

  @override
  String get programSetToRecord => 'Műsor felvételre beállítva';

  @override
  String get recordingCancelled => 'Felvétel megszakítva';

  @override
  String get unableToCreateRecording => 'Nem sikerült létrehozni a felvételt';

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
  String get watch => 'Megtekintés';

  @override
  String get close => 'Bezárás';

  @override
  String failedToPlayChannel(String name) {
    return 'Nem sikerült lejátszani: $name';
  }

  @override
  String get failedToLoadRecordings => 'Nem sikerült betölteni a felvételeket';

  @override
  String get scheduledInNext24Hours => 'Ütemezett a következő 24 órában';

  @override
  String get recentRecordings => 'Legutóbbi felvételek';

  @override
  String get tvSeries => 'TV-sorozat';

  @override
  String get failedToLoadSchedule => 'Nem sikerült betölteni az ütemezést';

  @override
  String get noScheduledRecordings => 'Nincsenek ütemezett felvételek';

  @override
  String get cancelRecording => 'Megszakítod a felvételt?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Megszakítod a(z) „$name” ütemezett felvételét?';
  }

  @override
  String get no => 'Nem';

  @override
  String get yesCancel => 'Igen, megszakítom';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Nem sikerült megszakítani a felvételt';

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
      'Nem sikerült betölteni a sorozatfelvételeket';

  @override
  String get noSeriesRecordings => 'Nincsenek sorozatfelvételek';

  @override
  String get cancelSeriesRecording => 'Sorozatfelvétel megszakítása';

  @override
  String get cancelSeriesRecordingQuestion => 'Megszakítod a sorozatfelvételt?';

  @override
  String stopRecordingName(String name) {
    return 'Leállítod a(z) „$name” felvételét?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Nem sikerült megszakítani a sorozatfelvételt';

  @override
  String get searchThisLibrary => 'Keresés ebben a könyvtárban...';

  @override
  String get searchEllipsis => 'Keresés...';

  @override
  String noResultsForQuery(String query) {
    return 'Nincs találat a következőre: „$query”';
  }

  @override
  String searchFailedError(String error) {
    return 'A keresés sikertelen: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Felfedezés fióktípusa';

  @override
  String get jellyfinAccount => 'Szerverfiók';

  @override
  String get localAccount => 'Helyi';

  @override
  String get savedMedia => 'Mentett média';

  @override
  String get tvShows => 'TV-műsorok';

  @override
  String get music => 'Zene';

  @override
  String get musicAlbums => 'Zenei albumok';

  @override
  String get noMediaInFilter => 'Nincs média ebben a szűrőben';

  @override
  String get noDownloadedMediaYet => 'Még nincs letöltött média';

  @override
  String get browseLibrary => 'Böngészés a könyvtárban';

  @override
  String get deleteDownload => 'Letöltés törlése';

  @override
  String removeItemAndFiles(String name) {
    return 'Eltávolítod a(z) „$name” elemet és a fájljait?';
  }

  @override
  String tracksCount(int count) {
    return '$count zeneszám';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Album lejátszása';

  @override
  String failedToLoadAlbum(String error) {
    return 'Nem sikerült betölteni az albumot: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Nem találhatók letöltött zeneszámok a(z) $name albumhoz.';
  }

  @override
  String get season => 'Évad';

  @override
  String get errorLoadingEpisodes => 'Hiba az epizódok betöltésekor';

  @override
  String get noDownloadedEpisodes => 'Nincsenek letöltött epizódok';

  @override
  String get deleteEpisode => 'Epizód törlése';

  @override
  String removeName(String name) {
    return 'Eltávolítod a(z) „$name” elemet?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes perc';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'S$season E$episode';
  }

  @override
  String episodeNumber(int number) {
    return '$number. epizód';
  }

  @override
  String get seriesNotFound => 'A sorozat nem található';

  @override
  String get errorLoadingSeries => 'Hiba a sorozat betöltésekor';

  @override
  String get downloadedEpisodes => 'Letöltött epizódok';

  @override
  String seasonNumber(int number) {
    return '$number. évad';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Különlegességek';

  @override
  String get deleteSeason => 'Évad törlése';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Törlöd a(z) $season összes letöltött epizódját?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizód',
      one: '1 epizód',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Tároláskezelés';

  @override
  String get storageBreakdown => 'Tárolási bontás';

  @override
  String get downloadedItems => 'Letöltött elemek';

  @override
  String get deleteAllDownloads => 'Az összes letöltés törlése';

  @override
  String get deleteAllDownloadsWarning =>
      'Ez eltávolítja az összes letöltött médiafájlt, és a művelet nem vonható vissza.';

  @override
  String get deleteAll => 'Összes törlése';

  @override
  String get deleteSelected => 'Kijelölt törlése';

  @override
  String deleteSelectedCount(int count) {
    return 'Törlöd a(z) $count letöltött elemet?';
  }

  @override
  String get musicAndAudiobooks => 'Zene és hangoskönyvek';

  @override
  String get images => 'Képek';

  @override
  String get database => 'Adatbázis';

  @override
  String ofStorageLimit(String limit) {
    return 'a(z) $limit limitből';
  }

  @override
  String get settings => 'Beállítások';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Hitelesítés';

  @override
  String get autoLoginServerManagement =>
      'Automatikus bejelentkezés, szerverkezelés';

  @override
  String get pinCode => 'PIN-kód';

  @override
  String get setUpPinCodeProtection => 'Állítsd be a PIN-kódos védelmet';

  @override
  String get parentalControls => 'Szülői felügyelet';

  @override
  String get contentRatingRestrictions => 'Tartalombesorolási korlátozások';

  @override
  String get bitRateResolutionBehavior => 'Bitráta, felbontás, viselkedés';

  @override
  String get languageSizeAppearance => 'Nyelv, méret, megjelenés';

  @override
  String get qualityStorage => 'Minőség, tárolás';

  @override
  String get serverSyncAndPluginStatus =>
      'Szerver szinkronizálása és beépülő modul állapota';

  @override
  String get mediaRequestIntegration => 'Médiakérelem-integráció';

  @override
  String get switchServer => 'Szerver váltása';

  @override
  String get signOut => 'Kijelentkezés';

  @override
  String get versionLicenses => 'Verzió, licencek';

  @override
  String get account => 'Fiók';

  @override
  String get signInAndSecurity => 'Bejelentkezés és biztonság';

  @override
  String get administration => 'Adminisztráció';

  @override
  String get serverSettingsUsersLibraries =>
      'Szerverbeállítások, felhasználók, könyvtárak';

  @override
  String get customization => 'Testreszabás';

  @override
  String get themeAndLayout => 'Téma és elrendezés';

  @override
  String get videoAndSubtitles => 'Videó és felirat';

  @override
  String get integrations => 'Integrációk';

  @override
  String get pluginAndRequests => 'Beépülő modulok és kérések';

  @override
  String get customizeAccountPlaybackInterface =>
      'A fiók, a lejátszás és a felület viselkedésének testreszabása';

  @override
  String optionsCount(int count) {
    return '$count opció';
  }

  @override
  String get themeAndAppearance => 'Téma és megjelenés';

  @override
  String get focusBorderColor => 'Fókuszkeret színe';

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
  String get watchedIndicators => 'Megtekintési jelölők';

  @override
  String get always => 'Mindig';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Nem megtekintettek elrejtése';

  @override
  String get episodesOnly => 'Csak epizódok';

  @override
  String get never => 'Soha';

  @override
  String get focusExpansionAnimation => 'Fókuszkiemelési animáció';

  @override
  String get desktopUiScale => 'Felület méretezése';

  @override
  String get scaleFocusedCards =>
      'Fókuszált vagy lebegtetett kártyák és lapkák skálázása';

  @override
  String get backgroundBackdrops => 'Háttérképek';

  @override
  String get showBackdropImages =>
      'Háttérképek megjelenítése a tartalom mögött';

  @override
  String get seriesThumbnails => 'Sorozatminiatűrök';

  @override
  String get seriesThumbnailsDescription =>
      'TV-sorozatok esetén használd a fő sorozatképet az epizód miniatűrje helyett.';

  @override
  String get homeRowInfoOverlay => 'Kezdősori információs fedvény';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Cím és metaadatok megjelenítése a kezdősorok böngészésekor';

  @override
  String get clockDisplay => 'Órakijelzés';

  @override
  String get inMenus => 'Menükben';

  @override
  String get inVideo => 'Videóban';

  @override
  String get seasonalEffects => 'Szezonális effektusok';

  @override
  String get seasonalEffectsDescription =>
      'Vizuális effektusok és szezonális dekorációk';

  @override
  String get snow => 'Hó';

  @override
  String get fireworks => 'Tűzijáték';

  @override
  String get confetti => 'Konfetti';

  @override
  String get fallingLeaves => 'Lehulló levelek';

  @override
  String get themeMusic => 'Témazene';

  @override
  String get playThemeMusicOnDetailPages =>
      'Témazene lejátszása a részletező oldalakon';

  @override
  String get themeMusicVolume => 'Témazene hangereje';

  @override
  String get themeMusicSettingsSubtitle =>
      'Részletező oldalak, kezdőképernyő-sorok és hangerő';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Témazene a kezdősorokon';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Lejátszás a kezdőképernyő böngészése közben';

  @override
  String get loopThemeMusic => 'Témazene ismétlése';

  @override
  String get loopThemeMusicSubtitle =>
      'A zeneszám ismétlése az egyszeri lejátszás helyett';

  @override
  String get detailsBackgroundBlur => 'Részletek hátterének elmosása';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Böngészőnézet háttérelmosása';

  @override
  String get maxStreamingBitrate => 'Maximális streamelési bitráta';

  @override
  String get maxResolution => 'Maximális felbontás';

  @override
  String get playerZoomMode => 'Lejátszó zoommódja';

  @override
  String get settingsScrollWheelAction => 'Egérgörgő';

  @override
  String get settingsScrollWheelActionDescription =>
      'Válaszd ki, mit tegyen az egér görgetése a videó lejátszása közben.';

  @override
  String get scrollWheelActionOff => 'Ki';

  @override
  String get scrollWheelActionSeek => 'Pörgetés (előre / hátra)';

  @override
  String get scrollWheelActionVolume => 'Hangerő';

  @override
  String get playerTooltipVolume => 'Hangerő';

  @override
  String get fit => 'Illesztés';

  @override
  String get autoCrop => 'Automatikus kivágás';

  @override
  String get stretch => 'Nyújtás';

  @override
  String get refreshRateSwitching => 'Frissítési gyakoriság váltása';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Skálázás a tévén';

  @override
  String get scaleOnDevice => 'Skálázás az eszközön';

  @override
  String get trickPlay => 'Trick Play';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Az előnézeti bélyegképek megjelenítése kereséskor';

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
  String get showDescriptionOnPause => 'Leírás megjelenítése szüneteltetéskor';

  @override
  String get dimVideoShowOverview =>
      'A videó halványítása és az áttekintő szöveg megjelenítése szüneteltetés közben';

  @override
  String get osdLockButton => 'OSD-zárgomb';

  @override
  String get osdLockButtonDescription =>
      'Egy olyan zárgomb megjelenítése, amely hosszan nyomva tartásig blokkolja az érintéses bevitelt.';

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
  String get audioBehavior => 'Hangviselkedés';

  @override
  String get directStream => 'Közvetlen adatfolyam';

  @override
  String get downmixToStereo => 'Lekeverés sztereóra';

  @override
  String get defaultAudioLanguage => 'Alapértelmezett hangnyelv';

  @override
  String get fallbackAudioLanguage => 'Tartalék hangnyelv';

  @override
  String get preferDefaultAudioTrack =>
      'Alapértelmezett hangsáv előnyben részesítése';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Eredeti hangsáv előnyben részesítése a szinkron helyett.';

  @override
  String get preferAudioDescription =>
      'Audionarrációs sávok előnyben részesítése';

  @override
  String get preferAudioDescriptionDescription =>
      'Az audionarrációs sávok előnyben részesítése a normál sávokkal szemben.';

  @override
  String get transcodingAudio => 'Átkódolás (hang)';

  @override
  String get directStreamRemux => 'Közvetlen adatfolyam (Remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Átkódolás (bitráta vagy felbontás)';

  @override
  String get transcodingVideoAndAudio => 'Átkódolás (videó és hang)';

  @override
  String get transcodingVideo => 'Átkódolás (videó)';

  @override
  String get autoServerDefault => 'Automatikus (szerver-alapértelmezés)';

  @override
  String get english => 'angol';

  @override
  String get spanish => 'spanyol';

  @override
  String get french => 'francia';

  @override
  String get german => 'német';

  @override
  String get italian => 'olasz';

  @override
  String get portuguese => 'portugál';

  @override
  String get japanese => 'japán';

  @override
  String get korean => 'koreai';

  @override
  String get chinese => 'kínai';

  @override
  String get russian => 'orosz';

  @override
  String get arabic => 'arab';

  @override
  String get hindi => 'hindi';

  @override
  String get dutch => 'holland';

  @override
  String get swedish => 'svéd';

  @override
  String get norwegian => 'norvég';

  @override
  String get danish => 'dán';

  @override
  String get finnish => 'finn';

  @override
  String get polish => 'lengyel';

  @override
  String get ac3Passthrough => 'AC3-átengedés';

  @override
  String get dtsPassthrough => 'DTS-átengedés';

  @override
  String get trueHdSupport => 'TrueHD támogatás';

  @override
  String get enableDtsPassthrough =>
      'DTS hang közvetlen átvitele az erősítőnek (bitstream); erősítő-támogatást és DTS hangsávot igényel';

  @override
  String get settingsAudioFallbackCodec => 'Tartalék hangkodek';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Válaszd ki a célformátumot a többcsatornás hang átkódolásához, ha a forrás-adatfolyam nem játszható le közvetlen lejátszással, vagy nem engedhető át.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Automatikus észlelés\n(Ajánlott)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Alapértelmezett)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Csak sztereó)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Hatékony)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Veszteségmentes)';

  @override
  String get settingsMaxAudioChannels => 'Maximális hangcsatornák';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Állítsd be a hangrendszered maximális csatornaszámát. Az ennél több csatornát használó hanganyag lekeverésre vagy átalakításra kerül, hogy beleférjen.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Automatikus észlelés\n(Hardveres alapértelmezés)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 sztereó';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 térhangzás';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 kvadrofón';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 térhangzás';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 térhangzás';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 térhangzás';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 térhangzás';

  @override
  String get settingsAudioPassthroughAdvanced => 'Hangátengedés (speciális)';

  @override
  String get settingsAudioCodecPassthrough => 'Kodek-átengedés';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Csak azokat a formátumokat engedélyezd, amelyeket az AVR-ed vagy a HDMI-fogadód támogat.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3-átengedés';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core-átengedés';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA-átengedés';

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
  String get settingsAudioTrueHdPassthrough => 'TrueHD-átengedés';

  @override
  String get settingsDetectedAudioCapabilities => 'Észlelt hangképességek';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Még nem érhető el futásidejű képességpillanatkép.';

  @override
  String get settingsAudioRouteLabel => 'Hangútvonal';

  @override
  String get settingsAudioDecodeLabel => 'Dekódolás';

  @override
  String get settingsAudioPassthroughLabel => 'Hangátengedés';

  @override
  String get settingsAudioHdRoute => 'HD hangútvonal';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Hangszóró';

  @override
  String get settingsAudioRouteHeadphones => 'Fejhallgató';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count csatornás PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Diagnosztika';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Videószint';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Videótartomány';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Feliratkodek';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Engedélyezett hangkodekek';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'HLS MPEG-TS hangkodekek';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'HLS fMP4 hangkodekek';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'audio-spdif átengedés';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute => 'Aktív hangútvonal';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Audioútvonal HD-audiotámogatása';

  @override
  String get nightMode => 'Éjszakai mód';

  @override
  String get compressDynamicRange => 'Dinamikus tartomány tömörítése';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'Haladó mpv';

  @override
  String get enableCustomMpvConf => 'Egyéni mpv.conf engedélyezése';

  @override
  String get applyMpvConfBeforePlayback =>
      'A felhasználó által megadott mpv.conf fájl alkalmazása a lejátszás megkezdése előtt';

  @override
  String get unsafeAdvancedMpvOptions =>
      'Nem biztonságos, speciális mpv-opciók';

  @override
  String get unsafeMpvOptionsDescription =>
      'Az mpv-opciók szélesebb körének engedélyezése. Megzavarhatja a lejátszás működését.';

  @override
  String get hardwareDecoding => 'Hardveres dekódolás';

  @override
  String get hardwareDecodingSubtitle =>
      'Javíthatja a teljesítményt, de bizonyos eszközökön lejátszási problémákat okozhat.';

  @override
  String get nextUpAndQueuing => 'Következő és sorba állítás';

  @override
  String get nextUpDisplay => '„Következő” megjelenítése';

  @override
  String get extended => 'Kiterjedt';

  @override
  String get minimal => 'Minimális';

  @override
  String get nextUpTimeout => '„Következő” időkorlátja';

  @override
  String secondsValue(int value) {
    return '$value mp';
  }

  @override
  String get mediaQueuing => 'Média sorba állítása';

  @override
  String get autoQueueNextEpisodes =>
      'A következő epizódok automatikus sorba állítása';

  @override
  String get stillWatchingPrompt => '„Még mindig nézed?” kérdés';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes epizód / $hours óra után';
  }

  @override
  String get resumeAndSkip => 'Folytatás és kihagyás';

  @override
  String get resumeRewind => 'Visszatekerés folytatáskor';

  @override
  String get unpauseRewind => 'Szünet utáni visszatekerés';

  @override
  String get fiveSeconds => '5 másodperc';

  @override
  String get tenSeconds => '10 másodperc';

  @override
  String get fifteenSeconds => '15 másodperc';

  @override
  String get thirtySeconds => '30 másodperc';

  @override
  String get skipBackLength => 'Visszaugrás hossza';

  @override
  String get skipForwardLength => 'Előreugrás hossza';

  @override
  String get customMpvConfPath => 'Egyéni mpv.conf elérési út';

  @override
  String get notSetMpvConf =>
      'Nincs beállítva. A Moon TV megpróbálja az alapértelmezett mpv.conf fájlt az alkalmazás/adat mappákban.';

  @override
  String get selectMpvConf => 'mpv.conf kiválasztása';

  @override
  String get pathToMpvConf => '/elérési/út/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'A stílusbeállítások (méret, szín, eltolás) a szöveges feliratokra vonatkoznak (SRT, VTT, TTML). Az ASS/SSA feliratok saját beágyazott stílusukat használják, kivéve, ha az „ASS/SSA Direct Play” ki van kapcsolva. A bittérképes feliratok (PGS, DVB, VobSub) stílusa nem módosítható.';

  @override
  String get defaultSubtitleLanguage => 'Alapértelmezett feliratnyelv';

  @override
  String get defaultToNoSubtitles => 'Alapértelmezés szerint nincs felirat';

  @override
  String get turnOffSubtitlesByDefault =>
      'Feliratok kikapcsolása alapértelmezés szerint';

  @override
  String get subtitleSize => 'Felirat mérete';

  @override
  String get textFillColor => 'Szöveg kitöltési színe';

  @override
  String get backgroundColor => 'Háttérszín';

  @override
  String get textStrokeColor => 'Szöveg körvonalszíne';

  @override
  String get subtitleCustomization => 'Felirat testreszabása';

  @override
  String get subtitleCustomizationDescription =>
      'A felirat megjelenésének testreszabása';

  @override
  String get subtitleMode => 'Feliratmód';

  @override
  String get subtitleModeFlagged => 'Megjelölt';

  @override
  String get subtitleModeAlways => 'Mindig';

  @override
  String get subtitleModeForeign => 'Idegen nyelvű';

  @override
  String get subtitleModeForced => 'Kényszerített';

  @override
  String get subtitleModeFlaggedDescription =>
      'Lejátssza a médiafájl metaadataiban belsőleg \"default\" (alapértelmezett) vagy \"forced\" (kényszerített) jelöléssel ellátott sávokat.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Automatikusan betölti és megjeleníti a feliratokat minden videó indításakor.';

  @override
  String get subtitleModeForeignDescription =>
      'Automatikusan bekapcsolja a feliratokat, ha az alapértelmezett hangsáv idegen nyelvű.';

  @override
  String get subtitleModeForcedDescription =>
      'Csak azokat a feliratokat tölti be, amelyek kifejezetten a kényszerített (forced) metaadat-jelölővel vannak ellátva.';

  @override
  String get subtitleModeNoneDescription =>
      'Teljesen letiltja az automatikus feliratbetöltést.';

  @override
  String get fallbackSubtitleLanguage => 'Tartalék feliratnyelv';

  @override
  String get subtitleStream => 'Felirat-adatfolyam';

  @override
  String get subtitlePreviewText => 'A gyors barna róka átugrik a lusta kutyán';

  @override
  String get verticalOffset => 'Függőleges eltolás';

  @override
  String get pgsDirectPlay => 'PGS közvetlen lejátszás';

  @override
  String get directPlayPgsSubtitles => 'PGS-feliratok közvetlen lejátszása';

  @override
  String get assSsaDirectPlay => 'ASS/SSA közvetlen lejátszás';

  @override
  String get directPlayAssSsaSubtitles =>
      'ASS/SSA-feliratok közvetlen lejátszása';

  @override
  String get white => 'Fehér';

  @override
  String get black => 'Fekete';

  @override
  String get yellow => 'Sárga';

  @override
  String get green => 'Zöld';

  @override
  String get cyan => 'Cián';

  @override
  String get red => 'Piros';

  @override
  String get transparent => 'Átlátszó';

  @override
  String get semiTransparentBlack => 'Félig átlátszó fekete';

  @override
  String get global => 'Globális';

  @override
  String get desktop => 'Asztali';

  @override
  String get mobile => 'Mobil';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'A(z) $profile profil beállításai betöltve.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Nem sikerült betölteni a(z) $profile profil beállításait.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Helyi beállítások szinkronizálva a(z) $profile profillal.';
  }

  @override
  String get customizationProfile => 'Testreszabási profil';

  @override
  String get customizationProfileDescription =>
      'Válaszd ki a betölteni, szerkeszteni és szinkronizálni kívánt profilt. A globális mindenhol érvényes, hacsak egy eszközprofil felül nem írja. A zöld pont az aktuális eszközprofilodat jelöli.';

  @override
  String get loadProfile => 'Profil betöltése';

  @override
  String get syncing => 'Szinkronizálás...';

  @override
  String get syncToProfile => 'Szinkronizálás profillal';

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
  String get profileSyncHidden => 'A profilszinkronizálás elrejtve';

  @override
  String get enablePluginSyncDescription =>
      'A profilvezérlők megjelenítéséhez engedélyezd a szerver beépülőmodul-szinkronizálását a beépülő modulok beállításaiban.';

  @override
  String get quality => 'Minőség';

  @override
  String get defaultDownloadQuality => 'Alapértelmezett letöltési minőség';

  @override
  String get network => 'Hálózat';

  @override
  String get wifiOnlyDownloads => 'Csak WiFi letöltések';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Letöltések megjelenítése a szerveren';

  @override
  String get reportDownloadsActivitySubtitle =>
      'A szerver adminisztrátora láthatja az átkódolt letöltéseidet az irányítópulton';

  @override
  String get onlyDownloadOnWifi => 'Csak Wi-Fi-hálózaton töltsd le';

  @override
  String get storage => 'Tárhely';

  @override
  String get storageUsed => 'Használt tárhely';

  @override
  String get manage => 'Kezelés';

  @override
  String get calculating => 'Számítás...';

  @override
  String get downloadLocation => 'Letöltés helye';

  @override
  String get defaultLabel => 'Alapértelmezett';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Mentés a Letöltések mappába';

  @override
  String get downloadsVisibleToOtherApps =>
      'Letöltések/MoonTV, más alkalmazások számára látható';

  @override
  String get dangerZone => 'Veszélyzóna';

  @override
  String get clearAllDownloads => 'Minden letöltés törlése';

  @override
  String get original => 'Eredeti';

  @override
  String get changeDownloadLocation => 'Letöltési hely módosítása';

  @override
  String get changeDownloadLocationDescription =>
      'Az új letöltések a kiválasztott mappába kerülnek. A meglévő letöltések a jelenlegi helyükön maradnak, és a Tárhely beállításai között kezelhetők.';

  @override
  String get confirm => 'Megerősítés';

  @override
  String get cannotWriteToFolder =>
      'Nem lehet írni a kiválasztott mappába. Kérlek, válassz másik helyet, vagy adj tárhely-engedélyeket.';

  @override
  String get saveToDownloadsFolderQuestion => 'Mentés a Letöltések mappába?';

  @override
  String get saveToDownloadsFolderDescription =>
      'A letöltött médiát a rendszer a Letöltések/MoonTV mappába menti az eszközödön. Ezeket a fájlokat más alkalmazások is láthatják, például a galéria vagy a zenelejátszó.\n\nA meglévő letöltések a jelenlegi helyükön maradnak.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Engedélyezés';

  @override
  String get clearAllDownloadsWarning =>
      'Ezzel törlöd az összes letöltött médiát, és a művelet nem vonható vissza.';

  @override
  String get clearAll => 'Összes törlése';

  @override
  String get navigationStyle => 'Navigációs stílus';

  @override
  String get topBar => 'Felső sáv';

  @override
  String get leftSidebar => 'Bal oldalsáv';

  @override
  String get showShuffleButton => 'Véletlenszerű lejátszás gomb megjelenítése';

  @override
  String get showGenresButton => 'Műfajok gomb megjelenítése';

  @override
  String get showFavoritesButton => 'Kedvencek gomb megjelenítése';

  @override
  String get showLibrariesInToolbar =>
      'Könyvtárak megjelenítése az eszköztárban';

  @override
  String get navbarAlwaysExpanded =>
      'Navigációs sáv címkéinek folyamatos kibontása';

  @override
  String get showSeerrButton => 'Felfedezés gomb megjelenítése';

  @override
  String get navbarOpacity => 'Navigációs sáv átlátszósága';

  @override
  String get navbarColor => 'Navigációs sáv színe';

  @override
  String get gray => 'Szürke';

  @override
  String get darkBlue => 'Sötétkék';

  @override
  String get purple => 'Lila';

  @override
  String get teal => 'Kékeszöld';

  @override
  String get navy => 'Tengerészkék';

  @override
  String get charcoal => 'Grafitszürke';

  @override
  String get brown => 'Barna';

  @override
  String get darkRed => 'Sötétvörös';

  @override
  String get darkGreen => 'Sötétzöld';

  @override
  String get slate => 'Palaszürke';

  @override
  String get indigo => 'Indigó';

  @override
  String get libraryDisplay => 'Könyvtári megjelenítés';

  @override
  String get posterSize => 'Poszter mérete';

  @override
  String get extraLarge => 'Extra nagy';

  @override
  String get imageType => 'Kép típusa';

  @override
  String get posterLabel => 'Poszter';

  @override
  String get thumbnailLabel => 'Miniatűr';

  @override
  String get bannerLabel => 'Bannerkép';

  @override
  String get overridePerLibrarySettings =>
      'Könyvtáronkénti beállítások felülbírálása';

  @override
  String get applyImageTypeToAllLibraries =>
      'Képtípus alkalmazása az összes könyvtárra';

  @override
  String get multiServerLibraries => 'Többszerveres könyvtárak';

  @override
  String get showLibrariesFromAllServers =>
      'Az összes csatlakoztatott szerver könyvtárainak megjelenítése';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Mappanézet engedélyezése';

  @override
  String get showFolderBrowsingOption => 'Mappaböngészési opció megjelenítése';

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
  String get groupItemsIntoCollections =>
      'Elemek csoportosítása gyűjteményekbe';

  @override
  String get hideCollectionAssociatedItems =>
      'Gyűjteményekhez társított könyvtári elemek elrejtése a könyvtárak böngészése közben';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Könyvtárcsoportosítási értesítés';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'A beállítás használatához győződj meg róla, hogy a „Filmek csoportosítása gyűjteményekbe” és/vagy „Sorozatok csoportosítása gyűjteményekbe” könyvtári beállítások engedélyezve vannak a könyvtárad megjelenítési beállításai között a szerveren.';

  @override
  String get libraryVisibility => 'Könyvtár láthatósága';

  @override
  String get libraryVisibilityDescription =>
      'A kezdőlap láthatóságának váltása könyvtáronként. A módosítások életbe lépéséhez indítsd újra a Moon TV alkalmazást.';

  @override
  String get showInNavigation => 'Megjelenítés a navigációban';

  @override
  String get showInLatestMedia =>
      'Megjelenítés a legutóbb hozzáadott/megjelent médiában';

  @override
  String get sourceLibraries => 'Forráskönyvtárak';

  @override
  String get unknown => 'Ismeretlen';

  @override
  String get sourceCollections => 'Forrásgyűjtemények';

  @override
  String get excludedGenres => 'Kizárt műfajok';

  @override
  String get selectAll => 'Összes kijelölése';

  @override
  String itemsSelected(int count) {
    return '$count kiválasztva';
  }

  @override
  String get mediaBar => 'Médiasáv';

  @override
  String get mediaSources => 'Médiaforrások';

  @override
  String get behavior => 'Viselkedés';

  @override
  String get seconds => 'másodperc';

  @override
  String get localPreviews => 'Helyi előnézetek';

  @override
  String get localPreviewsDescription =>
      'Előzetes-, média- és hangelőnézetek konfigurálása.';

  @override
  String get mediaBarMode => 'Médiasáv stílusa';

  @override
  String get mediaBarModeDescription =>
      'Válassz a különböző médiasáv-stílusok közül, vagy kapcsold ki a médiasávot';

  @override
  String get mediaBarModeMoonfin => 'Klasszikus';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Ki';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Médiasáv engedélyezése';

  @override
  String get showFeaturedContentSlideshow =>
      'Kiemelt tartalom diavetítésének megjelenítése a kezdőlapon';

  @override
  String get contentType => 'Tartalom típusa';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Filmek és tévéműsorok';

  @override
  String get moviesOnly => 'Csak filmek';

  @override
  String get tvShowsOnly => 'Csak tévéműsorok';

  @override
  String get itemCount => 'Tételszám';

  @override
  String get noneSelected => 'Nincs kiválasztva';

  @override
  String get noneExcluded => 'Egyik sem kizárt';

  @override
  String get autoAdvance => 'Automatikus előrelépés';

  @override
  String get autoAdvanceSlides => 'Automatikus ugrás a következő diára';

  @override
  String get autoAdvanceInterval => 'Automatikus előrelépés időköze';

  @override
  String get trailerPreview => 'Előzetes előnézet';

  @override
  String get autoPlayTrailers =>
      'Előzetesek automatikus lejátszása a médiasávon 3 másodperc után';

  @override
  String get trailerAudio => 'Előzetesek hangja';

  @override
  String get enableTrailerAudio =>
      'Előzetesek hangjának engedélyezése a médiasávban';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'Epizód-előnézet';

  @override
  String get mediaPreview => 'Média előnézet';

  @override
  String get episodePreviewDescription =>
      'Játssz le egy 30 másodperces beágyazott előnézetet fókuszált, lebegtetett vagy hosszan lenyomott kártyákon';

  @override
  String get mediaPreviewDescription =>
      'Játssz le egy 30 másodperces beágyazott előnézetet fókuszált, lebegtetett vagy hosszan lenyomott kártyákon';

  @override
  String get previewAudio => 'Hang előnézete';

  @override
  String get enablePreviewAudio =>
      'Hang engedélyezése az előzetes és az epizód előnézetéhez';

  @override
  String get latestMedia => 'Legutóbb hozzáadott média';

  @override
  String get recentlyReleased => 'Nemrég megjelent';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Saját médiám';

  @override
  String get myMediaSmall => 'Saját médiám (kicsi)';

  @override
  String get continueWatching => 'Folytatás';

  @override
  String get resumeAudio => 'Hang folytatása';

  @override
  String get resumeBooks => 'Könyvek folytatása';

  @override
  String get activeRecordings => 'Aktív felvételek';

  @override
  String get nextUp => 'Következő';

  @override
  String get playlists => 'Lejátszási listák';

  @override
  String get liveTV => 'Élő TV';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Kezdőlapszakaszok';

  @override
  String get resetToDefaults => 'Alapértelmezett értékek visszaállítása';

  @override
  String get homeRowPosterSize => 'Kezdősor posztermérete';

  @override
  String get perRowImageTypeSelection => 'Soronkénti képtípus kiválasztása';

  @override
  String get configureImageTypeForEachRow =>
      'Állítsd be a képtípust minden engedélyezett kezdősorhoz';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'A „Folytatás” és a „Következő” egyesítése';

  @override
  String get combineBothRows =>
      'Mindkét sor egyesítése egyetlen kezdőlapszakaszba';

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
  String get fullScreenRows => 'Kibontott kezdőképernyő-sorok';

  @override
  String get fullScreenRowsDescription =>
      'Korlátozd a kezdőképernyő sorait képernyőnként 1 sorra';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Soronkénti képtípus';

  @override
  String get perRowSettings => 'Soronkénti beállítások';

  @override
  String get autoLogin => 'Automatikus bejelentkezés';

  @override
  String get lastUser => 'Utolsó felhasználó';

  @override
  String get currentUser => 'Jelenlegi felhasználó';

  @override
  String get alwaysAuthenticate => 'Hitelesítés megkövetelése mindig';

  @override
  String get requirePasswordWithToken => 'Jelszó kérése tárolt token esetén is';

  @override
  String get confirmExit => 'Kilépés megerősítése';

  @override
  String get showConfirmationBeforeExiting =>
      'Megerősítés megjelenítése kilépés előtt';

  @override
  String get blockContentWithRatings =>
      'A következő besorolású tartalom letiltása:';

  @override
  String get noContentRatingsFound =>
      'Ezen a szerveren még nem található tartalombesorolás.';

  @override
  String get couldNotLoadServerRatings =>
      'Nem sikerült betölteni a szerver értékeléseit. Csak a mentett értékelések megjelenítése.';

  @override
  String get couldNotRefreshRatings =>
      'Nem sikerült frissíteni az értékeléseket a szerverről. Mentett értékelések megjelenítése.';

  @override
  String get enablePinCode => 'PIN-kód engedélyezése';

  @override
  String get requirePinToAccess => 'A fiók eléréséhez PIN-kód szükséges';

  @override
  String get changePin => 'PIN módosítása';

  @override
  String get setNewPinCode => 'Új PIN-kód beállítása';

  @override
  String get removePin => 'PIN-kód eltávolítása';

  @override
  String get removePinProtection => 'PIN-kódos védelem eltávolítása';

  @override
  String get screensaver => 'Képernyővédő';

  @override
  String get inAppScreensaver => 'Alkalmazáson belüli képernyővédő';

  @override
  String get enableBuiltInScreensaver =>
      'Engedélyezd a beépített képernyővédőt';

  @override
  String get mode => 'Mód';

  @override
  String get libraryArt => 'Könyvtári borítóképek';

  @override
  String get logo => 'Logó';

  @override
  String get clock => 'Óra';

  @override
  String get timeout => 'Időtúllépés';

  @override
  String minutesShort(int minutes) {
    return '$minutes perc';
  }

  @override
  String get dimmingLevel => 'Tompítási szint';

  @override
  String get maxAgeRating => 'Maximális korhatár';

  @override
  String get any => 'Bármilyen';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Korhatár-besorolás szükséges';

  @override
  String get onlyShowRatedContent =>
      'Csak a besorolással rendelkező tartalmak megjelenítése';

  @override
  String get showClock => 'Óra megjelenítése';

  @override
  String get displayClockDuringScreensaver =>
      'Óra megjelenítése képernyővédő közben';

  @override
  String get clockModeStatic => 'Statikus';

  @override
  String get clockModeBouncing => 'Pattogó';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (kritikusok)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (közönség)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (felhasználó)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Közösségi értékelés';

  @override
  String get ratings => 'Értékelések';

  @override
  String get additionalRatings => 'További értékelések';

  @override
  String get showMdbListAndTmdbRatings =>
      'MDBList és TMDB értékelések megjelenítése';

  @override
  String get ratingLabels => 'Értékelési címkék';

  @override
  String get showLabelsNextToIcons =>
      'Címkék megjelenítése az értékelési ikonok mellett';

  @override
  String get ratingBadges => 'Értékelési jelvények';

  @override
  String get showDecorativeBadges =>
      'Díszítő jelvények megjelenítése az értékelések mögött';

  @override
  String get episodeRatings => 'Az epizódok értékelései';

  @override
  String get showRatingsOnEpisodes =>
      'Az egyes epizódok értékeléseinek megjelenítése';

  @override
  String get ratingSources => 'Értékelési források';

  @override
  String get ratingSourcesDescription =>
      'Az alkalmazásban megjelenő értékelési források engedélyezése és átrendezése';

  @override
  String get pluginLabel => 'Moonbase beépülő modul';

  @override
  String get pluginDetected => 'Beépülő modul észlelve';

  @override
  String get pluginNotDetected => 'Beépülő modul nem észlelhető';

  @override
  String get pluginDetectedDescription =>
      'Szerver beépülő modul észlelve. A szinkronizálás automatikusan engedélyezve van a beépülő modul első megtalálásakor.';

  @override
  String get pluginNotDetectedDescription =>
      'A szerver beépülő modul jelenleg nem észlelhető. A helyi beállítások továbbra is a mentett értékeket vagy a beépített alapértelmezett értékeket használják.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nVerzió: $version';
  }

  @override
  String get availableServices => 'Elérhető szolgáltatások';

  @override
  String get serverPluginSync => 'Szerver beépülő modul szinkronizálása';

  @override
  String get syncSettingsWithPlugin =>
      'Beállítások szinkronizálása a szerver beépülő modullal';

  @override
  String get whatSyncControls => 'Mit szabályoz a szinkronizálás?';

  @override
  String get syncControlsDescription =>
      'A szinkronizálás csak azt szabályozza, hogy a beépülő modulok által támogatott beállítások elküldésre kerülnek-e a szerverre, illetve lekérhetők-e onnan. A profil kiválasztása és a profilszinkronizálási műveletek a testreszabási beállításokban találhatók, ha a beépülő modul szinkronizálása engedélyezett.';

  @override
  String get recentRequests => 'Legutóbbi kérések';

  @override
  String get recentlyAdded => 'Nemrég hozzáadva';

  @override
  String get trending => 'Felkapott';

  @override
  String get popularMovies => 'Népszerű filmek';

  @override
  String get movieGenres => 'Filmműfajok';

  @override
  String get upcomingMovies => 'Közelgő filmek';

  @override
  String get studios => 'Stúdiók';

  @override
  String get popularSeries => 'Népszerű sorozatok';

  @override
  String get seriesGenres => 'Sorozatműfajok';

  @override
  String get upcomingSeries => 'Közelgő sorozatok';

  @override
  String get networks => 'Tévéadók';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Felfedezés';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults =>
      'A sorok visszaállítása az alapértelmezett értékekre';

  @override
  String get enableSeerr => 'Felfedezés engedélyezése';

  @override
  String get showSeerrInNavigation =>
      'Felfedezés megjelenítése a navigációban (a szerveren kell beállítani)';

  @override
  String get seerrUnavailable =>
      'Nem érhető el, mert a Felfedezés ki van kapcsolva a szerveren.';

  @override
  String get nsfwFilter => 'NSFW-szűrő';

  @override
  String get hideAdultContent =>
      'A felnőtteknek szánt tartalom elrejtése a találatok között';

  @override
  String get seerrNotificationsSection => 'Értesítések';

  @override
  String get seerrNotifyNewRequestsTitle => 'Értesítések új kérésekről';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Értesíts, ha valaki kérést küld be';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Kérések frissítései';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Jóváhagyva, elutasítva és hozzáadva a könyvtáradhoz';

  @override
  String get seerrNotifyIssuesTitle => 'Problémafrissítések';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Új problémák, válaszok és megoldások';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'Bejelentkezve mint: $username';
  }

  @override
  String get discoverRows => 'Felfedezés oldal';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Válaszd ki, mely sorok jelenjenek meg a Felfedezés oldalon. Húzd őket az átrendezéshez. A sorrended a többi eszközödön is érvényes lesz.';

  @override
  String get discoverRowsDescription =>
      'Válaszd ki, mely sorok jelenjenek meg a Felfedezés oldalon. Húzd őket az átrendezéshez.';

  @override
  String get enabled => 'Engedélyezve';

  @override
  String get hidden => 'Rejtett';

  @override
  String get aboutTitle => 'Névjegy';

  @override
  String versionValue(String version) {
    return 'Verzió $version';
  }

  @override
  String get openSourceLicenses => 'Nyílt forráskódú licencek';

  @override
  String get sourceCode => 'Forráskód';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Frissítések keresése most';

  @override
  String get checksLatestDesktopRelease =>
      'Ellenőrzi a platform legújabb asztali kiadását';

  @override
  String get youAreUpToDate => 'Naprakész vagy.';

  @override
  String get couldNotCheckForUpdates =>
      'Jelenleg nem sikerült ellenőrizni a frissítéseket.';

  @override
  String get noCompatibleUpdate =>
      'Nem található kompatibilis frissítési csomag ehhez a platformhoz.';

  @override
  String get updateChecksNotSupported =>
      'A frissítések ellenőrzése nem támogatott ezen a platformon.';

  @override
  String get updateNotificationsDisabled =>
      'A frissítési értesítések le vannak tiltva.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Kérlek, várj, mielőtt újra ellenőriznéd.';

  @override
  String get latestUpdateAlreadyShown => 'A legutóbbi frissítés már megjelent.';

  @override
  String get updateAvailable => 'Frissítés elérhető.';

  @override
  String updateAvailableVersion(String version) {
    return 'Frissítés érhető el: v$version';
  }

  @override
  String get updateNotifications => 'Frissítési értesítések';

  @override
  String get showWhenUpdatesAvailable =>
      'Megjelenítés, ha van elérhető frissítés';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version elérhető';
  }

  @override
  String get readReleaseNotes => 'Kiadási megjegyzések megtekintése';

  @override
  String get downloadingUpdate => 'Frissítés letöltése...';

  @override
  String get updateDownloadFailed =>
      'Nem sikerült letölteni a frissítést. Kérlek, próbáld újra.';

  @override
  String get openReleasesPage => 'Kiadások oldalának megnyitása';

  @override
  String get navigation => 'Navigáció';

  @override
  String get watchedIndicatorsBackdrops => 'Megtekintett jelzők, hátterek';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Fókuszszín, megtekintett jelzők, hátterek';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navigációs stílus, eszköztár gombjai, megjelenés';

  @override
  String get reorderToggleHomeRows =>
      'Rendezd át és kapcsold ki-be mind a könyvtári, mind a külső alapú kezdőképernyő-sorokat';

  @override
  String get featuredContentAppearance => 'Kiemelt tartalom, megjelenés';

  @override
  String get posterSizeImageTypeFolderView =>
      'Poszter mérete, képtípus, mappanézet';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB és értékelési források';

  @override
  String get storageLimit => 'Tárolási korlát';

  @override
  String get noLimit => 'Nincs korlátozás';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Képgyorsítótár korlátja';

  @override
  String get clearImageCache => 'Képgyorsítótár törlése';

  @override
  String get imageCacheCleared => 'Képgyorsítótár törölve';

  @override
  String get clear => 'Törlés';

  @override
  String get browse => 'Tallózás';

  @override
  String get seerr => 'Felfedezés';

  @override
  String get noResults => 'Nincs eredmény';

  @override
  String get seerrAvailableStatus => 'Elérhető';

  @override
  String get seerrRequestedStatus => 'Kért';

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
    return 'Letöltés · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importálás';

  @override
  String itemsCount(int count) {
    return '$count elem';
  }

  @override
  String get seerrSettings => 'Felfedezés beállításai';

  @override
  String get requestMore => 'Továbbiak igénylése';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Igénylés';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Igénylés visszavonása';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Lejátszás a Moon TV';

  @override
  String requestedByName(String name) {
    return 'Igényelte: $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Jóváhagyás';

  @override
  String get declineAction => 'Elutasítás';

  @override
  String get similar => 'Hasonló';

  @override
  String get recommendations => 'Ajánlások';

  @override
  String cancelRequestForTitle(String title) {
    return 'Visszavonod a(z) „$title” igénylését?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Visszavonod a(z) „$title” $count igénylését?';
  }

  @override
  String get keep => 'Megtartás';

  @override
  String get itemNotFoundInLibrary =>
      'Az elem nem található a Moon TV-könyvtáradban';

  @override
  String get errorSearchingLibrary => 'Hiba a könyvtár keresése közben';

  @override
  String budgetAmount(String amount) {
    return 'Költségvetés: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Bevétel: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return '$type igénylése';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Igénylés elküldése';

  @override
  String get allSeasons => 'Minden évad';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Speciális beállítások';

  @override
  String get noServiceServersConfigured =>
      'Nincsenek konfigurálva szervizszerverek';

  @override
  String get server => 'Szerver';

  @override
  String get qualityProfile => 'Minőségi profil';

  @override
  String get rootFolder => 'Gyökérmappa';

  @override
  String get showMore => 'Továbbiak megjelenítése';

  @override
  String get appearances => 'Szereplések';

  @override
  String get crewSection => 'Stáb';

  @override
  String ageValue(int age) {
    return '$age éves';
  }

  @override
  String get noRequests => 'Nincsenek kérések';

  @override
  String get pendingStatus => 'Függőben lévő';

  @override
  String get declinedStatus => 'Elutasítva';

  @override
  String get partiallyAvailable => 'Részben elérhető';

  @override
  String get downloadingStatus => 'Letöltés';

  @override
  String get approvedStatus => 'Jóváhagyott';

  @override
  String get notRequestedStatus => 'Nem kért';

  @override
  String get blocklistedStatus => 'Blokklistán';

  @override
  String get deletedStatus => 'Törölve';

  @override
  String get failedStatus => 'Sikertelen';

  @override
  String get processingStatus => 'Feldolgozás';

  @override
  String modifiedByName(String name) {
    return 'Módosította: $name';
  }

  @override
  String get completedStatus => 'Elkészült';

  @override
  String get requestErrorDuplicate => 'Ezt a címet már igényelték';

  @override
  String get requestErrorQuota => 'Elérted az igénylési korlátot';

  @override
  String get requestErrorBlocklisted => 'Ez a cím tiltólistás';

  @override
  String get requestErrorNoSeasons => 'Nem maradt igényelhető évad';

  @override
  String get requestErrorPermission =>
      'Nincs jogosultságod ehhez az igényléshez';

  @override
  String get seerrRequestsTitle => 'Igénylések';

  @override
  String get seerrIssuesTitle => 'Problémák';

  @override
  String get sortNewest => 'Legújabb';

  @override
  String get sortLastModified => 'Legutóbbi módosítás';

  @override
  String get noIssues => 'Nincsenek problémák';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Még $remaining filmigénylés maradt a(z) $limit-ből';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Még $remaining évadigénylés maradt a(z) $limit-ből';
  }

  @override
  String partOfCollectionName(String name) {
    return 'A(z) $name része';
  }

  @override
  String get viewCollection => 'Gyűjtemény megtekintése';

  @override
  String get requestCollection => 'Gyűjtemény igénylése';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total film · $available elérhető';
  }

  @override
  String requestMoviesCount(int count) {
    return '$count film igénylése';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$current / $total igénylése...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Sikeresen igényeltél $count filmet';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Sikeresen igényeltél $ok filmet a(z) $total-ből';
  }

  @override
  String get collectionAllRequested =>
      'Minden film elérhető vagy igényelve van már';

  @override
  String get reportIssue => 'Probléma bejelentése';

  @override
  String get issueTypeVideo => 'Videó';

  @override
  String get issueTypeAudio => 'Hang';

  @override
  String get whatsWrong => 'Mi a probléma?';

  @override
  String get allEpisodes => 'Összes epizód';

  @override
  String get episode => 'Epizód';

  @override
  String get openStatus => 'Nyitott';

  @override
  String get resolvedStatus => 'Megoldott';

  @override
  String get resolveAction => 'Megoldás';

  @override
  String get reopenAction => 'Újranyitás';

  @override
  String reportedByName(String name) {
    return 'Bejelentette: $name';
  }

  @override
  String commentsCount(int count) {
    return '$count hozzászólás';
  }

  @override
  String get addComment => 'Hozzászólás hozzáadása';

  @override
  String get deleteIssueConfirm => 'Törlöd ezt a problémát?';

  @override
  String get submitReport => 'Jelentés elküldése';

  @override
  String get tmdbScore => 'TMDB pontszám';

  @override
  String get releaseDateLabel => 'Megjelenés dátuma';

  @override
  String get firstAirDateLabel => 'Első adás';

  @override
  String get revenueLabel => 'Bevétel';

  @override
  String get runtimeLabel => 'Futásidő';

  @override
  String get budgetLabel => 'Költségvetés';

  @override
  String get originalLanguageLabel => 'Eredeti nyelv';

  @override
  String get seasonsLabel => 'Évadok';

  @override
  String get episodesLabel => 'Epizódok';

  @override
  String get access => 'Hozzáférés';

  @override
  String get add => 'Hozzáadás';

  @override
  String get address => 'Cím';

  @override
  String get analytics => 'Analitika';

  @override
  String get catalog => 'Katalógus';

  @override
  String get content => 'Tartalom';

  @override
  String get copy => 'Másolás';

  @override
  String get create => 'Létrehozás';

  @override
  String get disable => 'Letiltás';

  @override
  String get done => 'Kész';

  @override
  String get edit => 'Szerkesztés';

  @override
  String get encoding => 'Kódolás';

  @override
  String get error => 'Hiba';

  @override
  String get forward => 'Előre';

  @override
  String get general => 'Általános';

  @override
  String get go => 'Mehet';

  @override
  String get install => 'Telepítés';

  @override
  String get installed => 'Telepítve';

  @override
  String get interval => 'Intervallum';

  @override
  String get name => 'Név';

  @override
  String get networking => 'Hálózat';

  @override
  String get next => 'Következő';

  @override
  String get path => 'Útvonal';

  @override
  String get paused => 'Szüneteltetve';

  @override
  String get permissions => 'Engedélyek';

  @override
  String get play => 'Lejátszás';

  @override
  String get pause => 'Szünet';

  @override
  String get processing => 'Feldolgozás';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Szolgáltató';

  @override
  String get refresh => 'Frissítés';

  @override
  String get remote => 'Távoli';

  @override
  String get rename => 'Átnevezés';

  @override
  String get revoke => 'Visszavonás';

  @override
  String get role => 'Szerep';

  @override
  String get root => 'Gyökér';

  @override
  String get run => 'Futtatás';

  @override
  String get search => 'Keresés';

  @override
  String get select => 'Kiválasztás';

  @override
  String get send => 'Elküld';

  @override
  String get sessions => 'Munkamenetek';

  @override
  String get set => 'Készlet';

  @override
  String get status => 'Állapot';

  @override
  String get stop => 'Leállítás';

  @override
  String get streaming => 'Streamelés';

  @override
  String get time => 'Idő';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Eltávolítás';

  @override
  String get up => 'Fel';

  @override
  String get update => 'Frissítés';

  @override
  String get upload => 'Feltöltés';

  @override
  String get unmute => 'Némítás feloldása';

  @override
  String get mute => 'Némítás';

  @override
  String get branding => 'Arculat';

  @override
  String get adminDrawerDashboard => 'Irányítópult';

  @override
  String get adminDrawerAnalytics => 'Analitika';

  @override
  String get adminDrawerSettings => 'Beállítások';

  @override
  String get adminDrawerBranding => 'Arculat';

  @override
  String get adminDrawerUsers => 'Felhasználók';

  @override
  String get adminDrawerLibraries => 'Könyvtárak';

  @override
  String get adminDrawerDisplay => 'Megjelenítés';

  @override
  String get adminDrawerMetadata => 'Metaadatok';

  @override
  String get adminDrawerNfo => 'NFO-beállítások';

  @override
  String get adminDrawerTranscoding => 'Átkódolás';

  @override
  String get adminDrawerResume => 'Folytatás';

  @override
  String get adminDrawerStreaming => 'Streamelés';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Eszközök';

  @override
  String get adminDrawerActivity => 'Tevékenység';

  @override
  String get adminDrawerNetworking => 'Hálózat';

  @override
  String get adminDrawerApiKeys => 'API-kulcsok';

  @override
  String get adminDrawerBackups => 'Biztonsági mentések';

  @override
  String get adminDrawerLogs => 'Naplók';

  @override
  String get adminDrawerScheduledTasks => 'Ütemezett feladatok';

  @override
  String get adminDrawerPlugins => 'Beépülő modulok';

  @override
  String get adminDrawerRepositories => 'Adattárak';

  @override
  String get adminDrawerLiveTv => 'Élő TV';

  @override
  String get adminExitTooltip => 'Kilépés az adminisztrációból';

  @override
  String get adminDashboardLoadFailed =>
      'Nem sikerült betölteni az irányítópultot';

  @override
  String get adminMediaOverview => 'Média áttekintése';

  @override
  String get adminMediaTotalsError =>
      'Nem sikerült betölteni a szerver média-összesítéseit.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Gyors áttekintés arról, hogy mennyi tartalom van ezen a szerveren.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Elérhető beépülőmodul-frissítések: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Újraindítást igénylő beépülő modulok: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Sikertelen ütemezett feladatok: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Legutóbbi figyelmeztetés- és hibabejegyzések: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Média megoszlása';

  @override
  String get analyticsVideoCodecs => 'Videókodekek';

  @override
  String get analyticsAudioCodecs => 'Audiokodekek';

  @override
  String get analyticsContainers => 'Konténerek';

  @override
  String get analyticsTopGenres => 'Legjobb műfajok';

  @override
  String get analyticsReleaseYears => 'Kiadási évek';

  @override
  String get analyticsContentRatings => 'Tartalomértékelések';

  @override
  String get analyticsRuntimeBuckets => 'Futásidő-tartományok';

  @override
  String get analyticsFileFormats => 'Fájlformátumok';

  @override
  String get analyticsNoData => 'Nincs elérhető adat.';

  @override
  String get adminServerInfo => 'Szerverinfó';

  @override
  String get adminRestartPending => 'Újraindítás függőben';

  @override
  String get adminServerPaths => 'Szerver útvonalai';

  @override
  String get adminServerActions => 'Szerverműveletek';

  @override
  String get adminRestartServer => 'Szerver újraindítása';

  @override
  String get adminShutdownServer => 'Szerver leállítása';

  @override
  String get adminScanLibraries => 'Könyvtárak beolvasása';

  @override
  String get adminLibraryScanStarted => 'Könyvtárbeolvasás elindult';

  @override
  String errorGeneric(String error) {
    return 'Hiba: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'A szerver újraindítása folyamatban van';

  @override
  String get adminServerRebootMessage =>
      'A szerver újraindítása folyamatban van, kérlek, indítsd újra a Moon TV';

  @override
  String get adminActiveSessions => 'Aktív munkamenetek';

  @override
  String get adminSessionsLoadFailed =>
      'Nem sikerült betölteni a munkameneteket';

  @override
  String get adminNoActiveSessions => 'Nincsenek aktív munkamenetek';

  @override
  String get adminRecentActivity => 'Legutóbbi tevékenység';

  @override
  String get adminNoRecentActivity => 'Nincs legutóbbi tevékenység';

  @override
  String adminCommandFailed(String error) {
    return 'A parancs nem sikerült: $error';
  }

  @override
  String get adminSendMessage => 'Üzenet küldése';

  @override
  String get adminMessageTextHint => 'Üzenet szövege';

  @override
  String get adminSetVolume => 'Hangerő beállítása';

  @override
  String get sessionPrev => 'Előző';

  @override
  String get sessionRewind => 'Visszatekerés';

  @override
  String get sessionForward => 'Előretekerés';

  @override
  String get sessionNext => 'Következő';

  @override
  String get sessionVolumeDown => 'Hangerő –';

  @override
  String get sessionVolumeUp => 'Hangerő +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Most játszott';

  @override
  String get volume => 'Hangerő';

  @override
  String get actions => 'Műveletek';

  @override
  String get videoCodec => 'Videókodek';

  @override
  String get audioCodec => 'Audiokodek';

  @override
  String get hwAccel => 'Hardveres gyorsítás';

  @override
  String get completion => 'Befejezés';

  @override
  String get direct => 'Közvetlen';

  @override
  String get adminDisconnect => 'Kapcsolat bontása';

  @override
  String get failedToLoad => 'Nem sikerült betölteni';

  @override
  String get adminClearDates => 'Dátumok törlése';

  @override
  String get adminActivitySeverityAll => 'Minden súlyosság';

  @override
  String get adminActivityDateRange => 'Dátumtartomány';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Nem sikerült betölteni a tevékenységnaplót: $error';
  }

  @override
  String get adminNoActivityEntries => 'Nincsenek tevékenységbejegyzések';

  @override
  String get adminEditDeviceName => 'Eszköznév szerkesztése';

  @override
  String get adminCustomName => 'Egyéni név';

  @override
  String get adminDeviceNameUpdated => 'Az eszköz neve frissítve';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Nem sikerült frissíteni az eszközt: $error';
  }

  @override
  String get adminDeleteDevice => 'Eszköz törlése';

  @override
  String get adminDeviceDeleted => 'Eszköz törölve';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Nem sikerült törölni az eszközt: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Eltávolítod a(z) „$name” eszközt? A felhasználónak újra be kell majd jelentkeznie ezen az eszközön.';
  }

  @override
  String get adminDeleteAllDevices => 'Minden eszköz törlése';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Eltávolítasz $count eszközt? Az érintett felhasználóknak újra be kell majd jelentkezniük. A jelenlegi eszközödet ez nem érinti.';
  }

  @override
  String get adminDevicesDeletedAll => 'Eszközök eltávolítva';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Néhány eszköz eltávolítva; $count eszközt nem sikerült eltávolítani.';
  }

  @override
  String get adminDevicesLoadFailed => 'Nem sikerült betölteni az eszközöket';

  @override
  String get adminSearchDevices => 'Eszközök keresése';

  @override
  String get adminThisDevice => 'Ez az eszköz';

  @override
  String get adminEditName => 'Név szerkesztése';

  @override
  String get adminLibrariesLoadFailed =>
      'Nem sikerült betölteni a könyvtárakat';

  @override
  String get adminNoLibraries => 'Nincsenek konfigurálva könyvtárak';

  @override
  String get adminScanAllLibraries => 'Az összes könyvtár beolvasása';

  @override
  String get adminAddLibrary => 'Könyvtár hozzáadása';

  @override
  String adminScanFailed(String error) {
    return 'Nem sikerült elindítani a beolvasást: $error';
  }

  @override
  String get adminRenameLibrary => 'Könyvtár átnevezése';

  @override
  String get adminNewName => 'Új név';

  @override
  String adminLibraryRenamed(String name) {
    return 'A könyvtár átnevezve erre: „$name”';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Nem sikerült az átnevezés: $error';
  }

  @override
  String get adminDeleteLibrary => 'Könyvtár törlése';

  @override
  String adminLibraryDeleted(String name) {
    return 'A(z) „$name” könyvtár törölve';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Nem sikerült törölni a könyvtárat: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Nem sikerült hozzáadni az elérési utat: $error';
  }

  @override
  String get adminRemovePath => 'Elérési út eltávolítása';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Eltávolítod a(z) „$path” elérési utat ebből a könyvtárból?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Nem sikerült eltávolítani az elérési utat: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Könyvtár beállításai elmentve';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Nem sikerült menteni a beállításokat: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Nem sikerült betölteni a könyvtárat';

  @override
  String get adminNoMediaPaths => 'Nincsenek konfigurálva médiaútvonalak';

  @override
  String get adminAddPath => 'Elérési út hozzáadása';

  @override
  String get adminBrowseFilesystem => 'Tallózás a szerver fájlrendszerében:';

  @override
  String get adminSaveOptions => 'Beállítások mentése';

  @override
  String get adminPreferredMetadataLanguage =>
      'Előnyben részesített metaadat-nyelv';

  @override
  String get adminMetadataLanguageHint => 'például en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metaadatok országkódja';

  @override
  String get adminMetadataCountryHint => 'pl. US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Elérési utak';

  @override
  String get adminLibraryTabOptions => 'Opciók';

  @override
  String get adminLibraryTabDownloaders => 'Letöltők';

  @override
  String get adminLibMetadataSavers => 'Metaadat-mentők';

  @override
  String get adminLibSubtitleDownloaders => 'Feliratletöltők';

  @override
  String get adminLibLyricDownloaders => 'Dalszövegletöltők';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metaadat-letöltők: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Képletöltők: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Ez a szerver nem kínál letöltőket ehhez a könyvtártípushoz.';

  @override
  String get adminLibrarySectionGeneral => 'Általános';

  @override
  String get adminLibrarySectionMetadata => 'Metaadatok';

  @override
  String get adminLibrarySectionEmbedded => 'Beágyazott információk';

  @override
  String get adminLibrarySectionSubtitles => 'Feliratok';

  @override
  String get adminLibrarySectionImages => 'Képek';

  @override
  String get adminLibrarySectionSeries => 'Sorozatok';

  @override
  String get adminLibrarySectionMusic => 'Zene';

  @override
  String get adminLibrarySectionMovies => 'Filmek';

  @override
  String get adminLibRealtimeMonitor => 'Valós idejű megfigyelés engedélyezése';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Fájlváltozások észlelése és automatikus feldolgozása.';

  @override
  String get adminLibArchiveMediaFiles => 'Archívumok kezelése médiafájlként';

  @override
  String get adminLibEnablePhotos => 'Fotók megjelenítése';

  @override
  String get adminLibSaveLocalMetadata => 'Borítóképek mentése a médiamappákba';

  @override
  String get adminLibRefreshInterval => 'Automatikus metaadat-frissítés';

  @override
  String get adminLibRefreshNever => 'Soha';

  @override
  String get adminLibDefault => 'Alapértelmezett';

  @override
  String get adminLibDisplayTitle => 'Megjelenítés';

  @override
  String get adminLibDisplaySection => 'Könyvtár megjelenítése';

  @override
  String get adminLibFolderView =>
      'Mappanézet megjelenítése az egyszerű médiamappákhoz';

  @override
  String get adminLibSpecialsInSeasons =>
      'Különleges epizódok megjelenítése a sugárzásuknak megfelelő évadokban';

  @override
  String get adminLibGroupMovies => 'Filmek csoportosítása gyűjteményekbe';

  @override
  String get adminLibGroupShows => 'Sorozatok csoportosítása gyűjteményekbe';

  @override
  String get adminLibExternalSuggestions =>
      'Külső tartalom megjelenítése a javaslatokban';

  @override
  String get adminLibDateAddedSection => 'Hozzáadás dátumának viselkedése';

  @override
  String get adminLibDateAddedLabel => 'Hozzáadás dátuma innen';

  @override
  String get adminLibDateAddedImport => 'A könyvtárba való beolvasás dátuma';

  @override
  String get adminLibDateAddedFile => 'A fájl létrehozásának dátuma';

  @override
  String get adminLibMetadataTitle => 'Metaadatok és képek';

  @override
  String get adminLibMetadataLangSection =>
      'Előnyben részesített metaadat-nyelv';

  @override
  String get adminLibChaptersSection => 'Fejezetek';

  @override
  String get adminLibDummyChapterDuration =>
      'Helykitöltő fejezetek hossza (másodperc)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'A fejezetek nélküli médiákhoz generált fejezetek hossza. Állítsd 0-ra a letiltáshoz.';

  @override
  String get adminLibChapterImageResolution => 'Fejezetképek felbontása';

  @override
  String get adminLibNfoTitle => 'NFO-beállítások';

  @override
  String get adminLibNfoHelp =>
      'Az NFO-metaadatok kompatibilisek a Kodi és hasonló kliensekkel. A beállítások minden olyan könyvtárra érvényesek, amely NFO-metaadatokat ment.';

  @override
  String get adminLibKodiUser =>
      'Felhasználó, akinek a megtekintési adatait az NFO-fájlokba menti';

  @override
  String get adminLibSaveImagePaths => 'Képútvonalak mentése az NFO-fájlokba';

  @override
  String get adminLibPathSubstitution =>
      'Útvonal-helyettesítés engedélyezése az NFO-képútvonalakhoz';

  @override
  String get adminLibExtraThumbs =>
      'Extrafanart képek másolása egy extrathumbs mappába';

  @override
  String get adminLibNone => 'Nincs';

  @override
  String adminLibRefreshDays(int days) {
    return '$days nap';
  }

  @override
  String get adminLibEmbeddedTitles => 'Beágyazott címek használata';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Beágyazott címek használata az extrákhoz';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Beágyazott epizódinformációk használata';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Beágyazott feliratok engedélyezése';

  @override
  String get adminLibEmbeddedAllowAll => 'Összes engedélyezése';

  @override
  String get adminLibEmbeddedAllowText => 'Csak szöveg';

  @override
  String get adminLibEmbeddedAllowImage => 'Csak kép';

  @override
  String get adminLibEmbeddedAllowNone => 'Nincs';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Letöltés kihagyása, ha vannak beágyazott feliratok';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Letöltés kihagyása, ha a hangsáv megegyezik a letöltési nyelvvel';

  @override
  String get adminLibRequirePerfectMatch =>
      'Pontos felirat-egyezőség megkövetelése';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Feliratok mentése a médiamappákba';

  @override
  String get adminLibChapterImageExtraction => 'Fejezetképek kinyerése';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Fejezetképek kinyerése a könyvtár beolvasása közben';

  @override
  String get adminLibTrickplayExtraction =>
      'Trickplay-képek kinyerésének engedélyezése';

  @override
  String get adminLibTrickplayDuringScan =>
      'Trickplay-képek kinyerése a könyvtár beolvasása közben';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Trickplay-képek mentése a médiamappákba';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Több mappában elszórt sorozatok automatikus összevonása';

  @override
  String get adminLibSeasonZeroName => 'Nulladik évad megjelenített neve';

  @override
  String get adminLibLufsScan =>
      'LUFS-beolvasás engedélyezése a hangnormalizáláshoz';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Nem szabványos előadócímkék előnyben részesítése';

  @override
  String get adminLibAutoAddToCollection =>
      'Filmek automatikus hozzáadása a gyűjteményekhez';

  @override
  String get adminLibraryNameRequired => 'A könyvtár neve kötelező';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Nem sikerült létrehozni a könyvtárat: $error';
  }

  @override
  String get adminLibraryName => 'Könyvtár neve';

  @override
  String get adminSelectedPaths => 'Kiválasztott útvonalak:';

  @override
  String get adminNoPathsAdded =>
      'Nincsenek hozzáadott útvonalak (később is hozzáadhatók)';

  @override
  String get adminCreateLibrary => 'Könyvtár létrehozása';

  @override
  String get paths => 'Elérési utak:';

  @override
  String get adminDisableUser => 'Felhasználó letiltása';

  @override
  String get adminEnableUser => 'Felhasználó engedélyezése';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Letiltod $name felhasználót? Nem fog tudni bejelentkezni.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Engedélyezed $name felhasználót? Újra be fog tudni jelentkezni.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'A(z) „$name” felhasználó letiltva';
  }

  @override
  String adminUserEnabled(String name) {
    return 'A(z) „$name” felhasználó engedélyezve';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Nem sikerült frissíteni a felhasználói szabályzatot: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Nem sikerült betölteni a felhasználókat';

  @override
  String get adminSearchUsers => 'Felhasználók keresése';

  @override
  String get adminEditUser => 'Felhasználó szerkesztése';

  @override
  String get adminAddUser => 'Felhasználó hozzáadása';

  @override
  String adminUserCreateFailed(String error) {
    return 'Nem sikerült létrehozni a felhasználót: $error';
  }

  @override
  String get adminCreateUser => 'Felhasználó létrehozása';

  @override
  String get adminPasswordOptional => 'Jelszó (nem kötelező)';

  @override
  String get adminUsernameRequired => 'A felhasználónév nem lehet üres';

  @override
  String get adminNoProfileChanges => 'Nincs mentendő profilmódosítás';

  @override
  String get adminProfileSaved => 'Profil mentve';

  @override
  String adminSaveFailed(String error) {
    return 'Nem sikerült menteni: $error';
  }

  @override
  String get adminPermissionsSaved => 'Engedélyek elmentve';

  @override
  String get adminPasswordsMismatch => 'A jelszavak nem egyeznek';

  @override
  String adminFailed(String error) {
    return 'Sikertelen: $error';
  }

  @override
  String get adminUserLoadFailed => 'Nem sikerült betölteni a felhasználót';

  @override
  String get adminBackToUsers => 'Vissza a felhasználókhoz';

  @override
  String get adminSaveProfile => 'Profil mentése';

  @override
  String get adminDeleteUser => 'Felhasználó törlése';

  @override
  String get admin => 'Adminisztrátor';

  @override
  String get adminFullAccessWarning =>
      'A rendszergazdák teljes hozzáféréssel rendelkeznek a szerverhez. Óvatosan add meg a hozzáférést.';

  @override
  String get administrator => 'Adminisztrátor';

  @override
  String get adminHiddenUser => 'Rejtett felhasználó';

  @override
  String get disabled => 'Letiltva';

  @override
  String get adminAllowMediaPlayback => 'Médialejátszás engedélyezése';

  @override
  String get adminAllowAudioTranscoding => 'Hangsáv-átkódolás engedélyezése';

  @override
  String get adminAllowVideoTranscoding => 'Videó-átkódolás engedélyezése';

  @override
  String get adminAllowRemuxing => 'Újrakeverés engedélyezése';

  @override
  String get adminForceRemoteTranscoding =>
      'A távoli forrás átkódolásának kényszerítése';

  @override
  String get adminAllowContentDeletion => 'Tartalomtörlés engedélyezése';

  @override
  String get adminAllowContentDownloading =>
      'Tartalom letöltésének engedélyezése';

  @override
  String get adminAllowPublicSharing => 'Nyilvános megosztás engedélyezése';

  @override
  String get adminAllowRemoteControl =>
      'Más felhasználók távvezérlésének engedélyezése';

  @override
  String get adminAllowSharedDeviceControl =>
      'Megosztott eszközvezérlés engedélyezése';

  @override
  String get adminAllowRemoteAccess => 'Távoli hozzáférés engedélyezése';

  @override
  String get adminRemoteBitrateLimit => 'Távoli kliens bitráta-korlátja (bps)';

  @override
  String get adminLeaveEmptyNoLimit =>
      'Hagyd üresen, ha nem szeretnél korlátozást';

  @override
  String get adminMaxActiveSessions => 'Maximális aktív munkamenet';

  @override
  String get adminAllowLiveTvAccess => 'Élő TV-hozzáférés engedélyezése';

  @override
  String get adminAllowLiveTvManagement => 'Élő TV-kezelés engedélyezése';

  @override
  String get adminAllowCollectionManagement =>
      'Gyűjteménykezelés engedélyezése';

  @override
  String get adminAllowSubtitleManagement => 'Feliratkezelés engedélyezése';

  @override
  String get adminAllowLyricManagement => 'Dalszövegkezelés engedélyezése';

  @override
  String get adminSavePermissions => 'Engedélyek mentése';

  @override
  String get adminEnableAllLibraryAccess =>
      'Hozzáférés engedélyezése az összes könyvtárhoz';

  @override
  String get adminSaveAccess => 'Hozzáférés mentése';

  @override
  String get adminChangePassword => 'Jelszó módosítása';

  @override
  String get adminNewPassword => 'Új jelszó';

  @override
  String get adminConfirmPassword => 'Jelszó megerősítése';

  @override
  String get adminSetPassword => 'Jelszó beállítása';

  @override
  String get adminResetPassword => 'Jelszó visszaállítása';

  @override
  String get adminPasswordReset => 'Jelszó-visszaállítás';

  @override
  String get adminPasswordUpdated => 'Jelszó frissítve';

  @override
  String get adminUserSettings => 'Felhasználói beállítások';

  @override
  String get adminLibraryAccess => 'Könyvtár-hozzáférés';

  @override
  String get adminDeviceAndChannelAccess => 'Eszköz- és csatornahozzáférés';

  @override
  String get adminEnableAllDevices =>
      'Hozzáférés engedélyezése az összes eszközhöz';

  @override
  String get adminEnableAllChannels =>
      'Hozzáférés engedélyezése az összes csatornához';

  @override
  String get adminParentalControl => 'Szülői felügyelet';

  @override
  String get adminMaxParentalRating =>
      'Maximálisan engedélyezett szülői értékelés';

  @override
  String get adminMaxParentalRatingHint =>
      'Az ennél magasabb szülői értékelésű tartalmak el lesznek rejtve a felhasználó elől.';

  @override
  String get adminParentalRatingNone => 'Nincs';

  @override
  String get adminBlockUnratedItems =>
      'Értékelés nélküli vagy ismeretlen értékelésű elemek blokkolása';

  @override
  String get adminUnratedBook => 'Könyvek';

  @override
  String get adminUnratedChannelContent => 'Csatornák';

  @override
  String get adminUnratedLiveTvChannel => 'Élő TV';

  @override
  String get adminUnratedMovie => 'Filmek';

  @override
  String get adminUnratedMusic => 'Zene';

  @override
  String get adminUnratedTrailer => 'Előzetesek';

  @override
  String get adminUnratedSeries => 'Sorozatok';

  @override
  String get adminAccessSchedules => 'Hozzáférési ütemezések';

  @override
  String get adminAccessSchedulesHint =>
      'A hozzáférés csak az alábbi ütemezett időszakokban engedélyezett. Ha nincs beállítva ütemezés, a hozzáférés egész nap megengedett.';

  @override
  String get adminAddSchedule => 'Ütemezés hozzáadása';

  @override
  String get adminScheduleDay => 'Nap';

  @override
  String get adminScheduleStart => 'Kezdés';

  @override
  String get adminScheduleEnd => 'Vége';

  @override
  String get adminDayEveryday => 'Minden nap';

  @override
  String get adminDayWeekday => 'Hétköznap';

  @override
  String get adminDayWeekend => 'Hétvége';

  @override
  String get adminDaySunday => 'Vasárnap';

  @override
  String get adminDayMonday => 'Hétfő';

  @override
  String get adminDayTuesday => 'Kedd';

  @override
  String get adminDayWednesday => 'Szerda';

  @override
  String get adminDayThursday => 'Csütörtök';

  @override
  String get adminDayFriday => 'Péntek';

  @override
  String get adminDaySaturday => 'Szombat';

  @override
  String get adminAllowedTags => 'Engedélyezett címkék';

  @override
  String get adminAllowedTagsHint =>
      'Csak az ezekkel a címkékkel rendelkező tartalom jelenik meg. Hagyd üresen az összes engedélyezéséhez.';

  @override
  String get adminBlockedTags => 'Tiltott címkék';

  @override
  String get adminBlockedTagsHint =>
      'Az ilyen címkékkel rendelkező tartalmak el lesznek rejtve a felhasználó elől.';

  @override
  String get adminAddTag => 'Címke hozzáadása';

  @override
  String get adminEnabledDevices => 'Engedélyezett eszközök';

  @override
  String get adminEnabledChannels => 'Engedélyezett csatornák';

  @override
  String get adminAuthProvider => 'Hitelesítési szolgáltató';

  @override
  String get adminPasswordResetProvider => 'Jelszó-visszaállítási szolgáltató';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Sikertelen bejelentkezési kísérletek maximális száma a kizárás előtt';

  @override
  String get adminLoginAttemptsHint =>
      'Állítsd 0-ra az alapértelmezetthez, vagy -1-re a kizárás letiltásához.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay-hozzáférés';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Csoportok létrehozásának és az azokhoz való csatlakozásnak az engedélyezése';

  @override
  String get adminSyncPlayJoin => 'Csoportokhoz való csatlakozás engedélyezése';

  @override
  String get adminSyncPlayNone => 'Nincs hozzáférés';

  @override
  String get adminContentDeletionFolders =>
      'Tartalomtörlés engedélyezése innen';

  @override
  String get adminResetPasswordWarning =>
      'Ez eltávolítja a jelszót. A felhasználó jelszó nélkül is be tud majd jelentkezni.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'A szerver HTTP $status kódot adott vissza';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Biztosan törölni szeretnéd $name felhasználót?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'A(z) „$name” felhasználó törölve';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Nem sikerült törölni a felhasználót: $error';
  }

  @override
  String get adminCreateApiKey => 'API-kulcs létrehozása';

  @override
  String get adminAppName => 'Alkalmazás neve';

  @override
  String get adminApiKeyCreated => 'API-kulcs létrehozva';

  @override
  String get adminApiKeyCreatedNoToken =>
      'A kulcs sikeresen létrehozva. A szerver nem küldte vissza a tokent. Ellenőrizd a szerver API-kulcsait.';

  @override
  String get adminKeyCopied => 'A kulcs vágólapra másolva';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Nem sikerült létrehozni a kulcsot: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'A kulcstoken hiányzik a szerver válaszából';

  @override
  String get adminRevokeApiKey => 'API-kulcs visszavonása';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Visszavonod $name kulcsát?';
  }

  @override
  String get adminApiKeyRevoked => 'API-kulcs visszavonva';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Nem sikerült visszavonni a kulcsot: $error';
  }

  @override
  String get adminApiKeysLoadFailed =>
      'Nem sikerült betölteni az API-kulcsokat';

  @override
  String get adminApiKeysTitle => 'API-kulcsok';

  @override
  String get adminCreateKey => 'Kulcs létrehozása';

  @override
  String get adminNoApiKeys => 'Nem található API-kulcs';

  @override
  String get adminUnknownApp => 'Ismeretlen alkalmazás';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nLétrehozva: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Biztonsági mentés készítése';

  @override
  String get adminBackupInclude =>
      'Válaszd ki, hogy mit tartalmazzon a biztonsági mentés.';

  @override
  String get adminBackupDatabase => 'Adatbázis';

  @override
  String get adminBackupDatabaseAlways => 'Mindig a mentés része';

  @override
  String get adminBackupMetadata => 'Metaadatok';

  @override
  String get adminBackupSubtitles => 'Feliratok';

  @override
  String get adminBackupTrickplay => 'Trickplay-képek';

  @override
  String get adminCreatingBackup => 'Biztonsági mentés készítése...';

  @override
  String get adminBackupCreated => 'Biztonsági mentés sikeresen létrehozva';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Nem sikerült létrehozni a biztonsági mentést: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'A szerver válaszában hiányzik a biztonsági mentési útvonal';

  @override
  String adminBackupManifest(String name) {
    return 'Manifesztum: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Nem sikerült betölteni a manifesztumot: $error';
  }

  @override
  String get adminConfirmRestore => 'Visszaállítás megerősítése';

  @override
  String get adminRestoringBackup => 'Biztonsági mentés visszaállítása...';

  @override
  String adminRestoreFailed(String error) {
    return 'Nem sikerült visszaállítani a biztonsági mentést: $error';
  }

  @override
  String get adminBackupsLoadFailed =>
      'Nem sikerült betölteni a biztonsági mentéseket';

  @override
  String get adminCreateBackup => 'Biztonsági mentés készítése';

  @override
  String get adminNoBackups => 'Nem található biztonsági mentés';

  @override
  String get adminViewDetails => 'Részletek megtekintése';

  @override
  String get restore => 'Visszaállítás';

  @override
  String get adminLogsLoadFailed => 'Nem sikerült betölteni a szervernaplókat';

  @override
  String get adminNoLogFiles => 'Nem található naplófájl';

  @override
  String get adminLogCopied => 'Napló a vágólapra másolva';

  @override
  String get adminSaveLogFile => 'Naplófájl mentése';

  @override
  String adminSavedTo(String path) {
    return 'Mentve ide: $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Nem sikerült menteni a fájlt: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Nem sikerült betölteni a(z) $fileName fájlt';
  }

  @override
  String get adminSearchInLog => 'Keresés a naplóban';

  @override
  String get adminNoMatchingLines => 'Nincsenek egyező sorok';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Nem sikerült betölteni a feladatokat: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Nem található ütemezett feladat';

  @override
  String get adminNoTasksMatchFilter =>
      'Egyetlen feladat sem felel meg az aktuális szűrőnek';

  @override
  String adminTaskStartFailed(String error) {
    return 'Nem sikerült elindítani a feladatot: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Nem sikerült leállítani a feladatot: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Nem sikerült betölteni a feladatot: $error';
  }

  @override
  String get adminRunNow => 'Futtatás most';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Nem sikerült eltávolítani az indítót: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Nem sikerült hozzáadni az indítót: $error';
  }

  @override
  String get adminLastExecution => 'Legutóbbi futtatás';

  @override
  String get adminTriggers => 'Indítók';

  @override
  String get adminAddTrigger => 'Indító hozzáadása';

  @override
  String get adminNoTriggers => 'Nincsenek konfigurálva indítók';

  @override
  String get adminTriggerType => 'Indító típusa';

  @override
  String get adminTimeLimit => 'Időkorlát (nem kötelező)';

  @override
  String get adminNoLimit => 'Nincs korlátozás';

  @override
  String adminHours(String hours) {
    return '$hours óra';
  }

  @override
  String get adminDayOfWeek => 'A hét napja';

  @override
  String get adminSearchPlugins => 'Beépülő modulok keresése...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Nem sikerült átváltani a beépülő modult: $error';
  }

  @override
  String get adminUninstallPlugin => 'Beépülő modul eltávolítása';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Biztosan el szeretnéd távolítani a(z) „$name” beépülő modult?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Nem sikerült eltávolítani a beépülő modult: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Nem sikerült telepíteni a csomagot: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Nem sikerült telepíteni a frissítést: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Nem sikerült betölteni a beépülő modulokat: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Egyetlen beépülő modul sem felel meg a keresésnek';

  @override
  String get adminNoPluginsInstalled => 'Nincsenek telepítve beépülő modulok';

  @override
  String adminInstallUpdate(String version) {
    return 'Frissítés telepítése (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Nem sikerült betölteni a katalógust: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Nincs a keresésnek megfelelő csomag';

  @override
  String get adminNoPackagesAvailable => 'Nincsenek elérhető csomagok';

  @override
  String get adminExperimentalIntegration => 'Kísérleti integráció';

  @override
  String get adminExperimentalWarning =>
      'A beépülő modulok beállításainak integrációja még kísérleti fázisban van. Előfordulhat, hogy egyes beállítási oldalak nem jelennek meg megfelelően.';

  @override
  String get continueAction => 'Folytatás';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'A(z) „$name” a szerver újraindítása után lesz eltávolítva';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Nem sikerült az eltávolítás: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'A(z) „$name” frissítése a(z) v$version verzióra...';
  }

  @override
  String get adminMissingAuthToken =>
      'Nem lehet megnyitni a beállításokat: hiányzik a hitelesítési token.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Nem sikerült betölteni a beépülő modult: $error';
  }

  @override
  String get adminPluginNotFound => 'A beépülő modul nem található';

  @override
  String adminPluginVersion(String version) {
    return 'Verzió: $version';
  }

  @override
  String get adminEnablePlugin => 'Beépülő modul engedélyezése';

  @override
  String get adminPluginSettingsPage => 'Beépülő modul beállítási oldala';

  @override
  String get adminRevisionHistory => 'Revíziótörténet';

  @override
  String get adminNoChangelog => 'Nem érhető el változásnapló.';

  @override
  String get adminRemoveRepository => 'Adattár eltávolítása';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Biztosan el szeretnéd távolítani a(z) „$name” adattárat?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Nem sikerült menteni az adattárakat: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Nem sikerült betölteni az adattárakat: $error';
  }

  @override
  String get adminRepositoryNameHint => 'például Jellyfin stabil';

  @override
  String get adminRepositoryUrl => 'Adattár URL-je';

  @override
  String get adminAddEntry => 'Bejegyzés hozzáadása';

  @override
  String get adminInvalidUrl => 'Érvénytelen URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Nem sikerült betölteni a beépülő modul beállításait: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Nem sikerült megnyitni a(z) $uri címet';
  }

  @override
  String get adminOpenInBrowser => 'Megnyitás böngészőben';

  @override
  String get adminOpenExternally => 'Megnyitás külső lejátszóval';

  @override
  String get adminGeneralSettings => 'Általános beállítások';

  @override
  String get adminServerName => 'Szerver neve';

  @override
  String get adminPreferredMetadataCountry =>
      'Előnyben részesített metaadatok országa';

  @override
  String get adminCachePath => 'Gyorsítótár elérési útja';

  @override
  String get adminMetadataPath => 'Metaadatok elérési útja';

  @override
  String get adminLibraryScanConcurrency =>
      'A könyvtári szkennelés párhuzamossága';

  @override
  String get adminParallelImageEncodingLimit => 'Párhuzamos képkódolási korlát';

  @override
  String get adminSlowResponseThreshold => 'Lassú válaszküszöb (ms)';

  @override
  String get adminBrandingSaved => 'A márkaépítési beállítások elmentve';

  @override
  String get adminBrandingLoadFailed =>
      'Nem sikerült betölteni a márkaépítési beállításokat';

  @override
  String get adminLoginDisclaimer => 'Bejelentkezési felelősség kizárása';

  @override
  String get adminLoginDisclaimerHint => 'HTML a bejelentkezési űrlap alatt';

  @override
  String get adminCustomCss => 'Egyedi CSS';

  @override
  String get adminCustomCssHint => 'A webes felületre alkalmazott egyedi CSS';

  @override
  String get adminEnableSplashScreen => 'Indítóképernyő engedélyezése';

  @override
  String get adminStreamingSaved => 'A streamelési beállítások elmentve';

  @override
  String get adminStreamingLoadFailed =>
      'Nem sikerült betölteni a streamelési beállításokat';

  @override
  String get adminStreamingDescription =>
      'Globális adatfolyam-bitráta-korlátok beállítása a távoli kapcsolatokhoz.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Távoli kliens bitráta-korlátja (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Hagyd üresen, vagy adj meg 0-t a korlátlanhoz';

  @override
  String get adminPlaybackSaved => 'A lejátszási beállítások elmentve';

  @override
  String get adminPlaybackLoadFailed =>
      'Nem sikerült betölteni a lejátszási beállításokat';

  @override
  String get adminPlaybackTranscoding => 'Lejátszás / átkódolás';

  @override
  String get adminHardwareAcceleration => 'Hardveres gyorsítás';

  @override
  String get adminVaapiDevice => 'VA-API eszköz';

  @override
  String get adminEnableHardwareEncoding => 'Hardveres kódolás engedélyezése';

  @override
  String get adminEnableHardwareDecoding =>
      'Hardveres dekódolás engedélyezése:';

  @override
  String get adminEncodingThreads => 'Kódolási szálak';

  @override
  String get adminAutomatic => '0 = automatikus';

  @override
  String get adminTranscodingTempPath => 'Ideiglenes átkódolási útvonal';

  @override
  String get adminEnableFallbackFont => 'Tartalék betűtípus engedélyezése';

  @override
  String get adminFallbackFontPath => 'Tartalék betűtípus elérési útja';

  @override
  String get adminAllowSegmentDeletion => 'Szegmens törlésének engedélyezése';

  @override
  String get adminSegmentKeepSeconds => 'Szegmens megtartása (másodperc)';

  @override
  String get adminThrottleBuffering => 'Pufferelés korlátozása';

  @override
  String get adminTrickplaySaved => 'A Trickplay-beállítások elmentve';

  @override
  String get adminTrickplayLoadFailed =>
      'Nem sikerült betölteni a Trickplay-beállításokat';

  @override
  String get adminEnableHardwareAcceleration =>
      'Hardveres gyorsítás engedélyezése';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Csak a kulcskockák kinyerésének engedélyezése';

  @override
  String get adminKeyFrameSubtitle => 'Gyorsabb, de kisebb pontosság';

  @override
  String get adminScanBehavior => 'Szkennelési viselkedés';

  @override
  String get adminProcessPriority => 'A folyamat prioritása';

  @override
  String get adminImageSettings => 'Képbeállítások';

  @override
  String get adminIntervalMs => 'Időköz (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Képkockák rögzítésének gyakorisága';

  @override
  String get adminWidthResolutions => 'Szélességi felbontások';

  @override
  String get adminTileWidth => 'Csempe szélessége';

  @override
  String get adminTileHeight => 'Csempe magassága';

  @override
  String get adminQualitySubtitle =>
      'Alacsonyabb érték = jobb minőség, nagyobb fájlok';

  @override
  String get adminProcessThreads => 'Folyamatszálak';

  @override
  String get adminResumeSaved => 'Folytatási beállítások mentve';

  @override
  String get adminResumeLoadFailed =>
      'Nem sikerült betölteni a folytatási beállításokat';

  @override
  String get adminResumeDescription =>
      'Konfiguráld, hogy a tartalom mikor legyen részben vagy teljesen lejátszottként megjelölve.';

  @override
  String get adminMinResumePercentage => 'Minimális folytatási százalék';

  @override
  String get adminMinResumeSubtitle =>
      'A haladás mentéséhez a tartalmat ezen a százalékon túl kell lejátszani';

  @override
  String get adminMaxResumePercentage => 'Maximális folytatási százalék';

  @override
  String get adminMaxResumeSubtitle =>
      'A tartalom e százalék után teljesen lejátszottnak minősül';

  @override
  String get adminMinResumeDuration =>
      'Minimális folytatási időtartam (másodperc)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Az ennél rövidebb elemek lejátszása nem folytatható';

  @override
  String get audiobooks => 'Hangoskönyvek';

  @override
  String get adminMinAudiobookResume =>
      'A hangoskönyv-folytatás minimális százaléka';

  @override
  String get adminMaxAudiobookResume =>
      'A hangoskönyv-folytatás maximális százaléka';

  @override
  String get adminNetworkingSaved =>
      'A hálózati beállítások elmentve. A szerver újraindítására lehet szükség.';

  @override
  String get adminNetworkingLoadFailed =>
      'Nem sikerült betölteni a hálózati beállításokat';

  @override
  String get adminNetworkingWarning =>
      'A hálózati beállítások módosítása a szerver újraindítását teheti szükségessé.';

  @override
  String get adminEnableRemoteAccess => 'Távoli hozzáférés engedélyezése';

  @override
  String get ports => 'Portok';

  @override
  String get adminHttpPort => 'HTTP-port';

  @override
  String get adminHttpsPort => 'HTTPS-port';

  @override
  String get adminPublicHttpsPort => 'Nyilvános HTTPS-port';

  @override
  String get adminBaseUrl => 'Alap URL';

  @override
  String get adminBaseUrlHint => 'például /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS engedélyezése';

  @override
  String get adminLocalNetwork => 'Helyi hálózat';

  @override
  String get adminLocalNetworkAddresses => 'Helyi hálózati címek';

  @override
  String get adminKnownProxies => 'Ismert proxyk';

  @override
  String get adminRemoteIpFilter => 'Távoli IP-szűrő';

  @override
  String get adminRemoteIpFilterEntries => 'Távoli IP-szűrő';

  @override
  String get adminCertificatePath => 'Tanúsítvány elérési útja';

  @override
  String get whitelist => 'Fehérlista';

  @override
  String get blacklist => 'Feketelista';

  @override
  String get notSet => 'Nincs beállítva';

  @override
  String get adminMetadataSaved => 'A metaadatok mentve';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Nem sikerült betölteni a metaadatokat: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Nem sikerült menteni a metaadatokat: $error';
  }

  @override
  String get adminRefreshMetadata => 'Metaadatok frissítése';

  @override
  String get recursive => 'Rekurzív';

  @override
  String get adminReplaceAllMetadata => 'Összes metaadat cseréje';

  @override
  String get adminReplaceAllImages => 'Összes kép cseréje';

  @override
  String get adminMetadataRefreshRequested => 'Metaadatok frissítése kérve';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Nem sikerült frissíteni a metaadatokat: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Nem található távoli egyezés';

  @override
  String get adminRemoteResults => 'Távoli eredmények';

  @override
  String get adminRemoteMetadataApplied => 'Távoli metaadatok alkalmazva';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Távoli keresés sikertelen: $error';
  }

  @override
  String get adminUpdateContentType => 'Tartalomtípus frissítése';

  @override
  String get adminContentType => 'Tartalomtípus';

  @override
  String get adminContentTypeUpdated => 'Tartalomtípus frissítve';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Nem sikerült frissíteni a tartalomtípust: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Nem sikerült betölteni a metaadatszerkesztőt';

  @override
  String get adminNoPeopleEntries => 'Nincsenek személybejegyzések';

  @override
  String get adminNoExternalIds => 'Nem állnak rendelkezésre külső azonosítók';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType kép frissítve';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Nem sikerült letölteni a képet: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Nem támogatott képformátum';

  @override
  String get adminImageReadFailed =>
      'Nem sikerült beolvasni a kiválasztott képet';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType kép feltöltve';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Nem sikerült feltölteni a képet: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType kép törlése';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType kép törölve';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Nem sikerült törölni a képet: $error';
  }

  @override
  String get adminAllProviders => 'Minden szolgáltató';

  @override
  String get adminNoRemoteImages => 'Nem találhatók távoli képek';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Tuner felderítése sikertelen: $error';
  }

  @override
  String get adminAddTuner => 'Hangoló hozzáadása';

  @override
  String get adminEditTuner => 'Tuner szerkesztése';

  @override
  String get adminTunerTypeM3u => 'M3U-tuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Fájl vagy URL';

  @override
  String get adminTunerIpAddress => 'Tuner IP-címe';

  @override
  String get adminTunerFriendlyName => 'Barátságos név';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Egyidejű kapcsolatok korlátja';

  @override
  String get adminTunerCountHelp =>
      'A tuner által egyidejűleg engedélyezett streamek maximális száma. Állítsd 0-ra a korlátlanhoz.';

  @override
  String get adminTunerFallbackBitrate =>
      'Tartalék maximális streamelési bitráta';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Csak a kedvenc csatornák importálása';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Hardveres átkódolás engedélyezése';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 átkódolási konténer engedélyezése';

  @override
  String get adminTunerAllowStreamSharing => 'Streammegosztás engedélyezése';

  @override
  String get adminTunerEnableStreamLooping => 'Streamismétlés engedélyezése';

  @override
  String get adminTunerIgnoreDts => 'DTS figyelmen kívül hagyása';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Bemenet olvasása natív képsebességgel';

  @override
  String get adminEditProvider => 'Szolgáltató szerkesztése';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Fájl vagy URL';

  @override
  String get adminXmltvMoviePrefix => 'Filmelőtag';

  @override
  String get adminXmltvMovieCategories => 'Filmkategóriák';

  @override
  String get adminXmltvCategoriesHelp =>
      'Több kategória elválasztásához használj függőleges vonalat.';

  @override
  String get adminXmltvKidsCategories => 'Gyerekkategóriák';

  @override
  String get adminXmltvNewsCategories => 'Hírkategóriák';

  @override
  String get adminXmltvSportsCategories => 'Sportkategóriák';

  @override
  String get adminSdUsername => 'Felhasználónév';

  @override
  String get adminSdPassword => 'Jelszó';

  @override
  String get adminSdCountry => 'Ország';

  @override
  String get adminSdCountrySelect => 'Válassz országot';

  @override
  String get adminSdPostalCode => 'Irányítószám';

  @override
  String get adminSdGetListings => 'Műsorlisták lekérése';

  @override
  String get adminSdListings => 'Műsorlisták';

  @override
  String get adminEnableAllTuners => 'Összes tuner engedélyezése';

  @override
  String get adminTunerType => 'Tuner típusa';

  @override
  String get adminTunerAdded => 'Tuner hozzáadva';

  @override
  String adminTunerAddFailed(String error) {
    return 'Nem sikerült hozzáadni a tunert: $error';
  }

  @override
  String get adminAddGuideProvider => 'Műsorújság-szolgáltató hozzáadása';

  @override
  String get adminProviderType => 'Szolgáltató típusa';

  @override
  String get adminProviderAdded => 'Szolgáltató hozzáadva';

  @override
  String adminProviderAddFailed(String error) {
    return 'Nem sikerült hozzáadni a szolgáltatót: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Nem sikerült eltávolítani a tunert: $error';
  }

  @override
  String get adminTunerResetRequested => 'Tuner alaphelyzetbe állítása kérve';

  @override
  String adminTunerResetFailed(String error) {
    return 'Nem sikerült alaphelyzetbe állítani a tunert: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Ez a tunertípus nem támogatja az alaphelyzetbe állítást.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Nem sikerült eltávolítani a szolgáltatót: $error';
  }

  @override
  String get adminRecordingSettings => 'Felvételi beállítások';

  @override
  String get adminPrePadding => 'Felvétel előtti ráhagyás (perc)';

  @override
  String get adminPostPadding => 'Felvétel utáni ráhagyás (perc)';

  @override
  String get adminRecordingPath => 'Felvételi útvonal';

  @override
  String get adminSeriesRecordingPath => 'Sorozatok felvételi útvonala';

  @override
  String get adminMovieRecordingPath => 'Filmek felvételi útvonala';

  @override
  String get adminGuideDays => 'Műsorújság-adatok napjai';

  @override
  String get adminGuideDaysAuto => 'Automatikus';

  @override
  String adminGuideDaysValue(int days) {
    return '$days nap';
  }

  @override
  String get adminRecordingPostProcessor => 'Utófeldolgozó alkalmazás útvonala';

  @override
  String get adminRecordingPostProcessorArgs => 'Utófeldolgozó argumentumai';

  @override
  String get adminSaveRecordingNfo => 'Felvétel NFO-metaadatainak mentése';

  @override
  String get adminSaveRecordingImages => 'Felvétel képeinek mentése';

  @override
  String get adminLiveTvSectionTiming => 'Időzítés';

  @override
  String get adminLiveTvSectionPaths => 'Felvételi útvonalak';

  @override
  String get adminLiveTvSectionPostProcessing => 'Utófeldolgozás';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Műsorújság-adatok: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'A felvételi beállítások elmentve';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Nem sikerült menteni a beállításokat: $error';
  }

  @override
  String get adminSetChannelMappings => 'Csatornaleképezések beállítása';

  @override
  String get adminMappingJson => 'Leképezési JSON';

  @override
  String get adminMappingJsonHint => 'Példa: leképezési JSON-adatok';

  @override
  String get adminChannelMappingsUpdated => 'A csatornaleképezések frissítve';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Nem sikerült frissíteni a leképezéseket: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Nem sikerült betölteni az élő tévéadás adminisztrációját';

  @override
  String get adminTunerDevices => 'Tuner eszközök';

  @override
  String get adminNoTunerHosts => 'Nincs beállítva tunergazda';

  @override
  String get adminGuideProviders => 'Műsorújság-szolgáltatók';

  @override
  String get adminRefreshGuideData => 'Műsorújság-adatok frissítése';

  @override
  String get adminGuideRefreshStarted =>
      'Műsorújság-adatok frissítése elindult';

  @override
  String get adminGuideRefreshUnavailable =>
      'A műsorújság-frissítési feladat nem érhető el ezen a szerveren.';

  @override
  String get adminAddProvider => 'Szolgáltató hozzáadása';

  @override
  String get adminNoListingProviders =>
      'Nincsenek beállítva műsorújság-szolgáltatók';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Felvételi útvonal: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Sorozat útvonala: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Felvétel előtti ráhagyás: $minutes perc';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Felvétel utáni ráhagyás: $minutes perc';
  }

  @override
  String get adminTunerDiscovery => 'Tuner felderítése';

  @override
  String get adminChannelMappings => 'Csatornaleképezések';

  @override
  String get adminNoDiscoveredTuners => 'Még nincsenek felfedezett tunerek';

  @override
  String get adminSettingsSaved => 'A beállítások elmentve';

  @override
  String get adminBackupsNotAvailable =>
      'Biztonsági másolatok nem érhetők el ezen a szerver builden.';

  @override
  String get adminRestoreWarning1 =>
      'A visszaállítás az ÖSSZES jelenlegi szerveradatot lecseréli a biztonsági mentési adatokra.';

  @override
  String get adminRestoreWarning2 =>
      'A jelenlegi szerverbeállítások, felhasználók és könyvtáradatok felülíródnak.';

  @override
  String get adminRestoreWarning3 =>
      'A szerver a visszaállítás után újraindul.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Visszaállítod a(z) $name biztonsági mentést most?';
  }

  @override
  String get adminRestoreRequested =>
      'Visszaállítás kérve. A szerver újraindítása megszakíthatja a munkamenetet.';

  @override
  String get adminBackupsTitle => 'Biztonsági mentések';

  @override
  String get adminUnknownDate => 'Ismeretlen dátum';

  @override
  String get adminUnnamedBackup => 'Névtelen biztonsági mentés';

  @override
  String get adminLiveTvNotAvailable =>
      'Élő TV adminisztráció nem érhető el ezen a szerver builden.';

  @override
  String get adminLiveTvTitle => 'Élő TV adminisztráció';

  @override
  String get adminApply => 'Alkalmaz';

  @override
  String get adminNotSet => 'Nincs beállítva';

  @override
  String get adminReset => 'Visszaállítás';

  @override
  String get adminLogsTitle => 'Szervernaplók';

  @override
  String get adminLogsNewestFirst => 'Legújabb első';

  @override
  String get adminLogsOldestFirst => 'Legrégebbi első';

  @override
  String get adminLogsJustNow => 'Éppen most';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes perce';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours órája';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days napja';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Nem sikerült betölteni a(z) $fileName fájlt';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count találat';
  }

  @override
  String get adminLogViewerNoMatches => 'Nincsenek egyező sorok';

  @override
  String get adminMetadataEditorTitle => 'Metaadat-szerkesztő';

  @override
  String get adminMetadataIdentify => 'Azonosítás';

  @override
  String get adminMetadataType => 'Típus';

  @override
  String get adminMetadataDetails => 'Részletek';

  @override
  String get adminMetadataExternalIds => 'Külső azonosítók';

  @override
  String get adminMetadataImages => 'Képek';

  @override
  String get adminMetadataFieldTitle => 'Cím';

  @override
  String get adminMetadataFieldSortTitle => 'Rendezési cím';

  @override
  String get adminMetadataFieldOriginalTitle => 'Eredeti cím';

  @override
  String get adminMetadataFieldPremiereDate => 'Premier dátuma (ÉÉÉÉ-HH-NN)';

  @override
  String get adminMetadataFieldEndDate => 'Befejezés dátuma (ÉÉÉÉ-HH-NN)';

  @override
  String get adminMetadataFieldProductionYear => 'Gyártási év';

  @override
  String get adminMetadataFieldOfficialRating => 'Hivatalos minősítés';

  @override
  String get adminMetadataFieldCommunityRating => 'Közösségi minősítés';

  @override
  String get adminMetadataFieldCriticRating => 'Kritikus értékelés';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Címsor';

  @override
  String get adminMetadataFieldOverview => 'Áttekintés';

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
  String get adminMetadataGenres => 'Műfajok';

  @override
  String get adminMetadataTags => 'Címkék';

  @override
  String get adminMetadataStudios => 'Stúdiók';

  @override
  String get adminMetadataPeople => 'Emberek';

  @override
  String get adminMetadataAddGenre => 'Műfaj hozzáadása';

  @override
  String get adminMetadataAddTag => 'Címke hozzáadása';

  @override
  String get adminMetadataAddStudio => 'Stúdió hozzáadása';

  @override
  String get adminMetadataAddPerson => 'Személy hozzáadása';

  @override
  String get adminMetadataEditPerson => 'Személy szerkesztése';

  @override
  String get adminMetadataRole => 'Szerep';

  @override
  String get adminMetadataImagePrimary => 'Elsődleges';

  @override
  String get adminMetadataImageBackdrop => 'Háttér';

  @override
  String get adminMetadataImageLogo => 'Logó';

  @override
  String get adminMetadataImageBanner => 'Bannerkép';

  @override
  String get adminMetadataImageThumb => 'Bélyegkép';

  @override
  String get adminMetadataRecursive => 'Rekurzív';

  @override
  String get adminMetadataProvider => 'Szolgáltató';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType kép frissítve';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType kép feltöltve';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType kép törölve';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Nem sikerült letölteni a képet: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Nem sikerült beolvasni a kiválasztott képet';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Nem sikerült feltölteni a képet: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType kép törlése';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Ezzel eltávolítod az aktuális képet az elemből.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Nem sikerült törölni a képet: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Válassz $imageType képet';
  }

  @override
  String get adminMetadataUpload => 'Feltöltés';

  @override
  String get adminMetadataUpdate => 'Frissítés';

  @override
  String get adminMetadataRemoteImage => 'Távoli kép';

  @override
  String get adminPluginsInstalled => 'Telepítve';

  @override
  String get adminPluginsCatalog => 'Katalógus';

  @override
  String get adminPluginsActive => 'Aktív';

  @override
  String get adminPluginsRestart => 'Újraindítás';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Egyetlen beépülő modul sem felel meg a keresésnek';

  @override
  String get adminPluginsNoneInstalled => 'Nincs telepítve beépülő modul';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Frissítés érhető el: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Frissítés elérhető';

  @override
  String get adminPluginsPendingRemoval =>
      'Újraindítás utáni eltávolításra vár';

  @override
  String get adminPluginsChangesPending =>
      'A változtatások újraindításra várnak';

  @override
  String get adminPluginsEnable => 'Engedélyezés';

  @override
  String get adminPluginsDisable => 'Letiltás';

  @override
  String get adminPluginsInstallUpdate => 'Frissítés telepítése';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Frissítés telepítése (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Nincs a keresésnek megfelelő csomag';

  @override
  String get adminPluginsCatalogEmpty => 'Nincsenek elérhető csomagok';

  @override
  String adminPluginsInstalling(String name) {
    return 'A(z) „$name” telepítése folyamatban van...';
  }

  @override
  String get adminPluginDetailExperimental => 'Kísérleti integráció';

  @override
  String get adminPluginDetailExperimentalContent =>
      'A beépülő modulok beállításainak integrációja még csak kísérleti jellegű. Előfordulhat, hogy egyes mezők vagy elrendezések még nem jelennek meg megfelelően.';

  @override
  String get adminPluginDetailToggle404 =>
      'Nem sikerült átkapcsolni a beépülő modult. A szerver nem találta a beépülő modul ezen verzióját. Próbáld meg frissíteni a beépülő modulokat, majd próbáld újra.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Nem sikerült átkapcsolni a beépülő modult. Kérlek, ellenőrizd a szervernaplókat a részletekért.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name beállítások';
  }

  @override
  String get adminPluginDetailDetails => 'Részletek';

  @override
  String get adminPluginDetailDeveloper => 'Fejlesztő';

  @override
  String get adminPluginDetailRepository => 'Adattár';

  @override
  String get adminPluginDetailBundled => 'Csomagban';

  @override
  String get adminPluginDetailEnablePlugin => 'Beépülő modul engedélyezése';

  @override
  String get adminPluginDetailRestartRequired =>
      'A változtatások életbe léptetéséhez a szerver újraindítása szükséges.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Ez a beépülő modul eltávolításra kerül a szerver újraindítása után.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Ez a beépülő modul meghibásodott, és előfordulhat, hogy nem működik megfelelően.';

  @override
  String get adminPluginDetailNotSupported =>
      'Ezt a beépülő modult a jelenlegi szerververzió nem támogatja.';

  @override
  String get adminPluginDetailSuperseded =>
      'Ezt a beépülő modult egy újabb verzió váltotta fel.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Nem sikerült betölteni a tárolókat: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Adattár eltávolítása';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Biztosan el akarod távolítani a(z) „$name” elemet?';
  }

  @override
  String get adminReposRemove => 'Eltávolítás';

  @override
  String adminReposSaveFailed(String error) {
    return 'Nem sikerült menteni a tárolókat: $error';
  }

  @override
  String get adminReposEmpty => 'Nincsenek beállítva tárolók';

  @override
  String get adminReposEmptySubtitle =>
      'Adj hozzá egy adattárat az elérhető beépülő modulok böngészéséhez';

  @override
  String get adminReposUnnamed => '(névtelen)';

  @override
  String get adminReposEditTitle => 'Adattár szerkesztése';

  @override
  String get adminReposAddTitle => 'Adattár hozzáadása';

  @override
  String get adminReposUrl => 'Adattár URL-je';

  @override
  String get adminReposNameHint => 'például Jellyfin stabil';

  @override
  String get adminPluginSettingsInvalidUrl => 'Érvénytelen URL';

  @override
  String get adminGeneralSettingsTitle => 'Általános beállítások';

  @override
  String get adminGeneralMetadataLanguage =>
      'Előnyben részesített metaadat-nyelv';

  @override
  String get adminGeneralMetadataLanguageHint => 'például en, de, fr';

  @override
  String get adminGeneralMetadataCountry =>
      'Előnyben részesített metaadatok országa';

  @override
  String get adminGeneralMetadataCountryHint => 'például USA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'A könyvtár-beolvasás párhuzamossága';

  @override
  String get adminGeneralImageEncodingLimit => 'Párhuzamos képkódolási korlát';

  @override
  String get adminUnknownError => 'Ismeretlen hiba';

  @override
  String get adminBrowse => 'Tallózás';

  @override
  String get adminCloseBrowser => 'Böngésző bezárása';

  @override
  String get adminNetworkingTitle => 'Hálózat';

  @override
  String get adminNetworkingRestartWarning =>
      'A hálózati beállítások módosítása a szerver újraindítását teheti szükségessé.';

  @override
  String get adminNetworkingRemoteAccess => 'Távoli hozzáférés engedélyezése';

  @override
  String get adminNetworkingPorts => 'Portok';

  @override
  String get adminNetworkingHttpPort => 'HTTP-port';

  @override
  String get adminNetworkingHttpsPort => 'HTTPS-port';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS engedélyezése';

  @override
  String get adminNetworkingLocalNetwork => 'Helyi hálózat';

  @override
  String get adminNetworkingLocalAddresses => 'Helyi hálózati címek';

  @override
  String get adminNetworkingAddressHint => 'például 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Ismert proxyk';

  @override
  String get adminNetworkingProxyHint => 'például 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Fehérlista';

  @override
  String get adminNetworkingBlacklist => 'Feketelista';

  @override
  String get adminNetworkingAddEntry => 'Bejegyzés hozzáadása';

  @override
  String get adminBrandingTitle => 'Márkaépítés';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Bejelentkezési felelősség kizárása';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'A bejelentkezési űrlap alatt megjelenő HTML';

  @override
  String get adminBrandingCustomCss => 'Egyedi CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'A webes felületre alkalmazott egyedi CSS';

  @override
  String get adminBrandingEnableSplash => 'Indítóképernyő engedélyezése';

  @override
  String get adminBrandingSplashUpload => 'Kép feltöltése';

  @override
  String get adminBrandingSplashUploaded => 'Indítóképernyő frissítve';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Nem sikerült feltölteni az indítóképernyőt';

  @override
  String get adminBrandingSplashDeleted => 'Indítóképernyő eltávolítva';

  @override
  String get adminBrandingNoSplash => 'Nincs egyéni indítóképernyő';

  @override
  String get adminPlaybackHwAccel => 'Hardveres gyorsítás';

  @override
  String get adminPlaybackHwAccelLabel => 'Hardveres gyorsítás';

  @override
  String get adminPlaybackEnableHwEncoding => 'Hardveres kódolás engedélyezése';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Hardveres dekódolás engedélyezése:';

  @override
  String get adminPlaybackQsvDevice => 'QSV-eszköz';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Speciális NVDEC dekóder engedélyezése';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'A rendszer saját hardveres dekóderének előnyben részesítése';

  @override
  String get adminPlaybackColorDepth => 'Hardveres dekódolás színmélysége';

  @override
  String get adminPlaybackColorDepth10Hevc => '10 bites HEVC dekódolás';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10 bites VP9 dekódolás';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10 bites dekódolás';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12 bites dekódolás';

  @override
  String get adminPlaybackHwEncodingSection => 'Hardveres kódolás';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC kódolás engedélyezése';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 kódolás engedélyezése';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Alacsony fogyasztású Intel H.264 kódoló engedélyezése';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Alacsony fogyasztású Intel HEVC kódoló engedélyezése';

  @override
  String get adminPlaybackToneMapping => 'Tónusleképezés';

  @override
  String get adminPlaybackEnableTonemapping => 'Tónusleképezés engedélyezése';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'VPP tónusleképezés engedélyezése';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox tónusleképezés engedélyezése';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Tónusleképezési algoritmus';

  @override
  String get adminPlaybackTonemappingMode => 'Tónusleképezési mód';

  @override
  String get adminPlaybackTonemappingRange => 'Tónusleképezési tartomány';

  @override
  String get adminPlaybackTonemappingDesat => 'Tónusleképezési deszaturáció';

  @override
  String get adminPlaybackTonemappingPeak => 'Tónusleképezési csúcsérték';

  @override
  String get adminPlaybackTonemappingParam => 'Tónusleképezési paraméter';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP-tónusleképezés fényereje';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP-tónusleképezés kontrasztja';

  @override
  String get adminPlaybackPresetsQuality => 'Előbeállítások és minőség';

  @override
  String get adminPlaybackEncoderPreset => 'Kódoló előbeállítása';

  @override
  String get adminPlaybackH264Crf => 'H.264 kódolás CRF értéke';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) kódolás CRF értéke';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Deinterlace-eljárás';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Képsebesség duplázása váltottsorosság megszüntetésekor';

  @override
  String get adminPlaybackAudioSection => 'Hang';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'Változó bitsebességű (VBR) hangkódolás engedélyezése';

  @override
  String get adminPlaybackDownmixBoost => 'Hanglekeverés erősítése';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Sztereó lekeverési algoritmus';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Maximális muxolási sor mérete';

  @override
  String get adminPlaybackAutoOption => 'Automatikus';

  @override
  String get adminPlaybackEncoding => 'Kódolás';

  @override
  String get adminPlaybackEncodingThreads => 'Kódolási szálak';

  @override
  String get adminPlaybackFallbackFont => 'Tartalék betűtípus engedélyezése';

  @override
  String get adminPlaybackFallbackFontPath => 'Tartalék betűtípus elérési útja';

  @override
  String get adminPlaybackStreaming => 'Streamelés';

  @override
  String get adminResumeVideo => 'Videó';

  @override
  String get adminResumeAudiobooks => 'Hangoskönyvek';

  @override
  String get adminResumeMinAudiobookPct =>
      'A hangoskönyv-folytatás minimális százaléka';

  @override
  String get adminResumeMaxAudiobookPct =>
      'A hangoskönyv-folytatás maximális százaléka';

  @override
  String get adminStreamingBitrateLimit =>
      'Távoli kliens bitsebesség-korlátja (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Hagyd üresen, vagy adj meg 0-t a korlátlanhoz';

  @override
  String get adminTrickplayHwAccel => 'Hardveres gyorsítás engedélyezése';

  @override
  String get adminTrickplayHwEncoding => 'Hardveres kódolás engedélyezése';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Csak kulcskockák kinyerésének engedélyezése';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Gyorsabb, de kisebb pontosság';

  @override
  String get adminTrickplayNonBlocking => 'Nem blokkoló';

  @override
  String get adminTrickplayBlocking => 'Blokkoló';

  @override
  String get adminTrickplayPriorityHigh => 'Magas';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Normál felett';

  @override
  String get adminTrickplayPriorityNormal => 'Normál';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Normál alatt';

  @override
  String get adminTrickplayPriorityIdle => 'Tétlen';

  @override
  String get adminTrickplayImageSettings => 'Képbeállítások';

  @override
  String get adminTrickplayInterval => 'Időköz (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Milyen gyakran rögzítse a képkockákat';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Vesszővel elválasztott képpontszélességek (pl. 320)';

  @override
  String get adminTrickplayQuality => 'Minőség';

  @override
  String get adminTrickplayQScale => 'Minőségi skála';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Alacsonyabb értékek = jobb minőség, nagyobb fájlok';

  @override
  String get adminTrickplayJpegQuality => 'JPEG-minőség';

  @override
  String get adminTrickplayProcessing => 'Feldolgozás';

  @override
  String get adminTasksEmpty => 'Nem található ütemezett feladat';

  @override
  String get adminTasksNoFilterMatch =>
      'Egyetlen feladat sem felel meg az aktuális szűrőnek';

  @override
  String get adminTaskCancelling => 'Megszakítás...';

  @override
  String get adminTaskRunning => 'Fut...';

  @override
  String get adminTaskNeverRun => 'Soha nem futott';

  @override
  String get adminTaskStop => 'Leállítás';

  @override
  String get adminRunningTasks => 'Futó feladatok';

  @override
  String get adminTaskRun => 'Futtatás';

  @override
  String get adminTaskDetailLastExecution => 'Legutóbbi futtatás';

  @override
  String get adminTaskDetailStarted => 'Elindult';

  @override
  String get adminTaskDetailEnded => 'Véget ért';

  @override
  String get adminTaskDetailDuration => 'Időtartam';

  @override
  String get adminTaskDetailErrorLabel => 'Hiba:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Naponta $time-kor';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Minden $day $time-kor';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Minden $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'Az alkalmazás indításakor';

  @override
  String get adminTaskTriggerTypeDaily => 'Napi';

  @override
  String get adminTaskTriggerTypeWeekly => 'Heti';

  @override
  String get adminTaskTriggerTypeInterval => 'Időközönként';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervallum';

  @override
  String get adminTaskTriggerEveryHour => 'Minden órában';

  @override
  String get adminTaskTriggerEvery6Hours => '6 óránként';

  @override
  String get adminTaskTriggerEvery12Hours => '12 óránként';

  @override
  String get adminTaskTriggerEvery24Hours => '24 óránként';

  @override
  String get adminTaskTriggerEvery2Days => '2 naponta';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count óra',
      one: '1 óra',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Idő';

  @override
  String get adminTaskTriggerNoLimit => 'Nincs korlátozás';

  @override
  String get adminActivityJustNow => 'Éppen most';

  @override
  String get adminActivityLastHour => 'Elmúlt óra';

  @override
  String get adminActivityToday => 'Ma';

  @override
  String get adminActivityYesterday => 'Tegnap';

  @override
  String get adminActivityOlder => 'Régebbi';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days napja';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours órája';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes perce';
  }

  @override
  String get adminActivityNow => 'most';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes p';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours ó';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days n';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month. $day.';
  }

  @override
  String get adminTrickplayDescription =>
      'Állítsd be a gyorstekerési (trickplay) képek generálását az előnézeti képekhez.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Nyilvános HTTPS-port';

  @override
  String get adminNetworkingBaseUrl => 'Alap URL';

  @override
  String get adminNetworkingBaseUrlHint => 'például /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Nyilvános HTTP-port';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS megkövetelése';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Minden távoli kérést irányíts át HTTPS-re. Nincs hatása, ha a szervernek nincs érvényes tanúsítványa.';

  @override
  String get adminNetworkingCertPassword => 'Tanúsítvány jelszava';

  @override
  String get adminNetworkingIpSettings => 'IP-beállítások';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 engedélyezése';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 engedélyezése';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Automatikus portleképzés engedélyezése';

  @override
  String get adminNetworkingLocalSubnets => 'Helyi hálózatok (LAN)';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Helyi hálózatnak tekintett IP-címek vagy CIDR-alhálózatok vesszővel vagy új sorral elválasztott listája.';

  @override
  String get adminNetworkingPublishedUris => 'Közzétett szerver-URI-k';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Alhálózat vagy cím hozzárendelése egy közzétett URL-hez, pl. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Tanúsítvány elérési útja';

  @override
  String get adminNetworkingRemoteIpFilter => 'Távoli IP-szűrő';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Távoli IP-szűrő';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API eszköz';

  @override
  String get adminPlaybackAutomatic => '0 = automatikus';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Átkódolás ideiglenes elérési útja';

  @override
  String get adminPlaybackSegmentDeletion =>
      'Szegmensek törlésének engedélyezése';

  @override
  String get adminPlaybackSegmentKeep => 'Szegmensek megőrzése (másodperc)';

  @override
  String get adminPlaybackThrottleBuffering => 'Pufferelés korlátozása';

  @override
  String get adminPlaybackThrottleDelay =>
      'Visszafogási késleltetés (másodperc)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Feliratok menet közbeni kinyerésének engedélyezése';

  @override
  String get adminResumeMinPct => 'Minimális folytatási százalék';

  @override
  String get adminResumeMinPctSubtitle =>
      'A haladás mentéséhez a tartalmat ezen a százalékon túl kell lejátszani';

  @override
  String get adminResumeMaxPct => 'Maximális folytatási százalék';

  @override
  String get adminResumeMaxPctSubtitle =>
      'A tartalom e százalék után teljesen lejátszottnak minősül';

  @override
  String get adminResumeMinDuration =>
      'Folytatás minimális időtartama (másodperc)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Az ennél rövidebb elemek lejátszása nem folytatható';

  @override
  String get adminTrickplayScanBehavior => 'Szkennelési viselkedés';

  @override
  String get adminTrickplayProcessPriority => 'Folyamat prioritása';

  @override
  String get adminTrickplayTileWidth => 'Csempe szélessége';

  @override
  String get adminTrickplayTileHeight => 'Csempe magassága';

  @override
  String get adminTrickplayProcessThreads => 'Feldolgozási szálak';

  @override
  String get adminTrickplayWidthResolutions => 'Szélességi felbontások';

  @override
  String get adminMetadataDefault => 'Alapértelmezett';

  @override
  String get adminMetadataContentTypeUpdated => 'Tartalomtípus frissítve';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Nem sikerült frissíteni a tartalomtípust: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Lassú válaszküszöb (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Lassú válaszokra vonatkozó figyelmeztetések engedélyezése';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect engedélyezése';

  @override
  String get adminGeneralSectionServer => 'Szerver';

  @override
  String get adminGeneralSectionMetadata => 'Metaadatok';

  @override
  String get adminGeneralSectionPaths => 'Útvonalak';

  @override
  String get adminGeneralSectionPerformance => 'Teljesítmény';

  @override
  String get adminGeneralCachePath => 'Gyorsítótár elérési útja';

  @override
  String get adminGeneralMetadataPath => 'Metaadatok elérési útja';

  @override
  String get adminGeneralServerName => 'Szerver neve';

  @override
  String get adminGeneralDisplayLanguage =>
      'Előnyben részesített megjelenítési nyelv';

  @override
  String get adminSettingsLoadFailed =>
      'Nem sikerült betölteni a beállításokat';

  @override
  String get adminDiscover => 'Felfedezés';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Nem sikerült frissíteni a leképezéseket: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Időkorlát: $duration';
  }

  @override
  String get folders => 'Mappák';

  @override
  String get libraries => 'Könyvtárak';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay letiltva';

  @override
  String get syncPlayDisabledMessage =>
      'A szinkronizált lejátszás használatához engedélyezd a SyncPlay-t a Beállításokban.';

  @override
  String get syncPlayServerUnsupportedTitle => 'A szerver nem támogatott';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'A SyncPlay Jellyfin-szervert igényel. A jelenlegi szerver nem támogatja.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay-csoport';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay-csoport';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# résztvevő',
      one: '# résztvevő',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Várakozás figyelmen kívül hagyása';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Ne tartsd fel a csoportot, amíg ez az eszköz pufferel';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Folytasd helyben, anélkül, hogy a lassú tagokra várnál';

  @override
  String get syncPlayRepeat => 'Ismétlés';

  @override
  String get syncPlayRepeatOne => 'Egy';

  @override
  String get syncPlayShuffleModeShuffled => 'Megkeverve';

  @override
  String get syncPlayShuffleModeSorted => 'Rendezett';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Az aktuális lejátszási sor szinkronizálása';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Cseréld le a csoport lejátszási sorát a helyben lejátszottra';

  @override
  String get syncPlayLeaveGroup => 'Csoport elhagyása';

  @override
  String get syncPlayGroupQueue => 'Csoportos lejátszási sor';

  @override
  String syncPlayQueueItemFallback(int index) {
    return '$index. elem';
  }

  @override
  String get syncPlayPlayNow => 'Lejátszás most';

  @override
  String get syncPlayCreateNewGroup => 'Új csoport létrehozása';

  @override
  String get syncPlayGroupName => 'Csoport neve';

  @override
  String get syncPlayDefaultGroupName => 'Saját SyncPlay-csoportom';

  @override
  String get syncPlayCreateGroup => 'Csoport létrehozása';

  @override
  String get syncPlayAvailableGroups => 'Elérhető csoportok';

  @override
  String get syncPlayNoGroupsAvailable => 'Nincsenek elérhető csoportok';

  @override
  String get syncPlayJoinGroupQuestion => 'Csatlakozol a SyncPlay-csoporthoz?';

  @override
  String get syncPlayJoinGroupWarning =>
      'A SyncPlay-csoporthoz való csatlakozás lecserélheti a jelenlegi lejátszási sorodat. Folytatod?';

  @override
  String get syncPlayJoin => 'Csatlakozás';

  @override
  String get syncPlayStateIdle => 'Tétlen';

  @override
  String get syncPlayStateWaiting => 'Várakozás';

  @override
  String get syncPlayStatePaused => 'Szüneteltetve';

  @override
  String get syncPlayStatePlaying => 'Lejátszás';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName csatlakozott a SyncPlay-csoporthoz';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName elhagyta a SyncPlay-csoportot';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay-hozzáférés megtagadva';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Nincs hozzáférésed egy vagy több elemhez ebben a SyncPlay-csoportban. Kérd meg a csoport tulajdonosát, hogy ellenőrizze a könyvtárengedélyeket, vagy válassz másik lejátszási sort.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Lejátszás szinkronizálása a(z) $groupName csoporttal';
  }

  @override
  String get voiceSearchUnavailable => 'A hangalapú keresés nem érhető el.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Ez a videó nem indult el';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Ez a Dolby Vision-videó nem indult el ezen az eszközön. Újrapróbálod egy ehhez az eszközhöz készült változattal?';

  @override
  String get retryWithTranscode => 'Kompatibilis változat lejátszása';

  @override
  String get dolbyVisionNotSupportedTitle => 'A Dolby Vision nem támogatott';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Ez az eszköz nem tudja közvetlenül megjeleníteni a Dolby Visiont. Játszd le inkább HDR10-ben, vagy játssz le egy ehhez az eszközhöz készült változatot.';

  @override
  String get rememberMyChoice => 'Választás megjegyzése';

  @override
  String get playHdr10Fallback => 'HDR10-tartalék lejátszása';

  @override
  String get requestTranscode => 'Kompatibilis változat lejátszása';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# felfedezett sor',
      one: '# felfedezett sor',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Összes megtekintése';

  @override
  String get noItems => 'Nincsenek tételek';

  @override
  String get switchUser => 'Felhasználóváltás';

  @override
  String get remoteControl => 'Távirányító';

  @override
  String get mediaBarLoading => 'Médiasáv betöltése...';

  @override
  String get mediaBarError => 'A médiasáv betöltése nem sikerült';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Csatlakozva az internethez, de a jelenlegi szerver nem elérhető.';

  @override
  String get offlineNoInternet =>
      'Offline vagy. Csak a letöltött tartalom érhető el.';

  @override
  String get offlineFileNotAvailable => 'A fájl nem érhető el';

  @override
  String get offlineSwitchServer => 'Szerverváltás';

  @override
  String get offlineSavedMedia => 'Mentett média';

  @override
  String get offlineBannerTitle => 'Offline vagy';

  @override
  String get offlineBannerSubtitle => 'A letöltéseid megjelenítése';

  @override
  String get offlineBannerAction => 'Letöltések';

  @override
  String get serverUnreachableBannerTitle => 'A szervered nem érhető el';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Lejátszás a letöltésekből, amíg újra elérhető nem lesz';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Távoli lejátszás';

  @override
  String castControlFailed(String error) {
    return 'Nem sikerült az átküldés vezérlése: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind vezérlők';
  }

  @override
  String get castDeviceVolume => 'Eszköz hangereje';

  @override
  String get castVolumeUnavailable => 'Nem elérhető';

  @override
  String castStopKind(String kind) {
    return '$kind leállítása';
  }

  @override
  String get audioLabel => 'Hang';

  @override
  String get subtitlesLabel => 'Feliratok';

  @override
  String get pinConfirmTitle => 'Erősítsd meg a PIN-kódot';

  @override
  String get pinSetTitle => 'PIN-kód beállítása';

  @override
  String get pinEnterTitle => 'Írd be a PIN-kódot';

  @override
  String get pinReenterToConfirm => 'A megerősítéshez add meg újra a PIN-kódot';

  @override
  String pinEnterNDigit(int length) {
    return 'Adj meg egy $length jegyű PIN-kódot';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Add meg a(z) $length jegyű PIN-kódodat';
  }

  @override
  String get pinIncorrect => 'Helytelen PIN-kód';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'A PIN-kódok nem egyeznek';

  @override
  String get pinForgot => 'Elfelejtetted a PIN-kódot?';

  @override
  String get pinClear => 'Törlés';

  @override
  String get pinBackspace => 'Visszatörlés';

  @override
  String get quickConnectAuthorized => 'A Quick Connect-kérés jóváhagyva.';

  @override
  String get quickConnectInvalidOrExpired =>
      'A Quick Connect-kód érvénytelen vagy lejárt.';

  @override
  String get quickConnectNotSupported =>
      'A Quick Connect nem támogatott ezen a szerveren.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Nem sikerült jóváhagyni a Quick Connect-kódot.';

  @override
  String get quickConnectDisabled =>
      'A Quick Connect le van tiltva ezen a szerveren.';

  @override
  String get quickConnectForbidden =>
      'A fiókod nem tudja jóváhagyni ezt a Quick Connect-kérést.';

  @override
  String get quickConnectNotFound =>
      'A Quick Connect-kód nem található. Próbálj ki egy új kódot.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'A Quick Connect sikertelen: $message';
  }

  @override
  String get quickConnectEnterCode => 'Írd be a kódot';

  @override
  String get quickConnectAuthorize => 'Jóváhagyás';

  @override
  String remoteCommandFailed(String error) {
    return 'Nem sikerült a parancs: $error';
  }

  @override
  String get remoteControlTitle => 'Távirányító';

  @override
  String get remoteFailedToLoadSessions =>
      'Nem sikerült betölteni a munkameneteket';

  @override
  String get remoteNoSessions => 'Nincsenek vezérelhető munkamenetek';

  @override
  String get remoteStartPlayback => 'Lejátszás indítása egy másik eszközön';

  @override
  String get unknownUser => 'Ismeretlen';

  @override
  String get unknownItem => 'Ismeretlen';

  @override
  String get remoteNothingPlaying => 'Nincs lejátszás ezen a munkameneten';

  @override
  String get castingStarted =>
      'Az átküldés megkezdődött a kiválasztott eszközön';

  @override
  String castingFailed(String error) {
    return 'Nem sikerült elindítani az átküldést: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices =>
      'Nem állnak rendelkezésre távoli lejátszóeszközök.';

  @override
  String get noRemoteDevicesIos =>
      'Nem állnak rendelkezésre távoli lejátszóeszközök.\n\niOS rendszeren előfordulhat, hogy az AirPlay-célpontok nem érhetők el a szimulátorban.';

  @override
  String get trackActionPlayNext => 'Lejátszás következőként';

  @override
  String get trackActionAddToQueue => 'Hozzáadás a lejátszási sorhoz';

  @override
  String get trackActionAddToPlaylist => 'Lejátszási listához adás';

  @override
  String get trackActionCancelDownload => 'Letöltés megszakítása';

  @override
  String get trackActionDeleteFromPlaylist =>
      'Eltávolítás a lejátszási listáról';

  @override
  String get trackActionMoveUp => 'Mozgatás fel';

  @override
  String get trackActionMoveDown => 'Mozgatás le';

  @override
  String get trackActionRemoveFromFavorites => 'Eltávolítás a kedvencekből';

  @override
  String get trackActionAddToFavorites => 'Hozzáadás a kedvencekhez';

  @override
  String get trackActionGoToAlbum => 'Ugrás az albumhoz';

  @override
  String get trackActionGoToArtist => 'Ugrás az előadóhoz';

  @override
  String trackActionDownloading(String name) {
    return '$name letöltése...';
  }

  @override
  String get trackActionDeletedFile => 'A letöltött fájl törölve';

  @override
  String get trackActionDeleteFileFailed =>
      'Nem sikerült törölni a letöltött fájlt';

  @override
  String get shuffleBy => 'Keverés alapja';

  @override
  String get shuffleSelectLibrary => 'Könyvtár kiválasztása';

  @override
  String get shuffleSelectGenre => 'Műfaj kiválasztása';

  @override
  String get shuffleLibrary => 'Könyvtár';

  @override
  String get shuffleGenre => 'Műfaj';

  @override
  String get shuffleNoLibraries =>
      'Nem állnak rendelkezésre kompatibilis könyvtárak.';

  @override
  String get shuffleNoGenres =>
      'Nem találhatók műfajok ehhez a keverési módhoz.';

  @override
  String get posterDisplayTitle => 'Megjelenítés';

  @override
  String get posterImageType => 'Képtípus';

  @override
  String get imageTypePoster => 'Poszter';

  @override
  String get imageTypeThumbnail => 'Miniatűr';

  @override
  String get imageTypeBanner => 'Bannerkép';

  @override
  String get playlistAddFailed =>
      'Nem sikerült hozzáadni a lejátszási listához';

  @override
  String get playlistCreateFailed =>
      'Nem sikerült létrehozni a lejátszási listát';

  @override
  String get playlistNew => 'Új lejátszási lista';

  @override
  String get playlistCreate => 'Létrehozás';

  @override
  String get playlistCreateNew => 'Új lejátszási lista létrehozása';

  @override
  String get playlistNoneFound => 'Nem található lejátszási lista';

  @override
  String get addToPlaylist => 'Lejátszási listához adás';

  @override
  String get lyricsNotAvailable => 'Nincs elérhető dalszöveg';

  @override
  String get upNext => 'Következő';

  @override
  String get playNext => 'Lejátszás következőként';

  @override
  String get stillWatchingContent => 'A lejátszás szünetel. Még mindig nézed?';

  @override
  String get stillWatchingStop => 'Leállítás';

  @override
  String get stillWatchingContinue => 'Folytatás';

  @override
  String skipSegment(String segment) {
    return '$segment kihagyása';
  }

  @override
  String get liveTv => 'Élő TV';

  @override
  String get continueWatchingAndNextUp => 'Megtekintés folytatása és következő';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return '$current/$total letöltése — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName letöltése';
  }

  @override
  String get nextEpisode => 'Következő epizód';

  @override
  String get moreFromThisSeason => 'Még több ebből az évadból';

  @override
  String get playerTooltipPlaybackSpeed => 'Lejátszási sebesség';

  @override
  String get playerTooltipCastControls => 'Cast vezérlők';

  @override
  String get playerTooltipPlaybackQuality => 'Bitráta';

  @override
  String get playerTooltipEnterFullscreen => 'Belépés teljes képernyőre';

  @override
  String get playerTooltipExitFullscreen => 'Kilépés teljes képernyőből';

  @override
  String get playerTooltipFloatOnTop => 'Lebegtetés felül';

  @override
  String get playerTooltipExitFloatOnTop => 'Lebegtetés felül kikapcsolása';

  @override
  String get playerTooltipLockLandscape => 'Fekvő tájolás rögzítése';

  @override
  String get playerTooltipUnlockOrientation => 'Forgatás engedélyezése';

  @override
  String get playerTooltipPrevious => 'Előző';

  @override
  String get playerTooltipSeekBack => 'Visszatekerés';

  @override
  String get playerTooltipSeekForward => 'Előretekerés';

  @override
  String get contextMenuMarkWatched => 'Megjelölés megtekintettként';

  @override
  String get contextMenuMarkUnwatched => 'Megjelölés megtekintetlenként';

  @override
  String get contextMenuAddToFavorites => 'Hozzáadás a kedvencekhez';

  @override
  String get contextMenuRemoveFromFavorites => 'Eltávolítás a kedvencek közül';

  @override
  String get contextMenuGoToSeries => 'Ugrás a sorozathoz';

  @override
  String get contextMenuHideFromContinueWatching => 'Elrejtés a Folytatásból';

  @override
  String get contextMenuHideFromNextUp => 'Elrejtés a Következőből';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Hozzáadás gyűjteményhez';

  @override
  String get settingsAdministrationSubtitle =>
      'A szerveradminisztrációs panel megnyitása';

  @override
  String get settingsAccountSecurity => 'Fiók és biztonság';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Hitelesítés, PIN-kód és szülői felügyelet';

  @override
  String get settingsPersonalization => 'Személyre szabás';

  @override
  String get settingsPersonalizationSubtitle =>
      'Téma, navigáció, kezdősorok és könyvtár láthatósága';

  @override
  String get settingsDynamicContent => 'Dinamikus tartalom';

  @override
  String get settingsDynamicContentSubtitle => 'Médiasáv és vizuális fedvények';

  @override
  String get settingsPlaybackSyncplay => 'Lejátszás és SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Audio/video beállítások, feliratok, letöltések és SyncPlay vezérlők';

  @override
  String get settingsIntegrationsSubtitle =>
      'Beállítások szinkronizálása, Felfedezés, értékelések és egyebek';

  @override
  String get settingsAboutSubtitle =>
      'Az alkalmazás verziója, jogi információk és közreműködők';

  @override
  String get settingsAuthenticationSection => 'HITELESÍTÉS';

  @override
  String get settingsSortServersBy => 'Szerverek rendezése szerint';

  @override
  String get settingsLastUsed => 'Utoljára használt';

  @override
  String get settingsAlphabetical => 'Betűrendes';

  @override
  String get settingsConnectionSection => 'KAPCSOLAT';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Önaláírt tanúsítványok engedélyezése';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Bízz meg az önaláírt vagy privát hitelesítésszolgáltatótól (CA) származó TLS-tanúsítványokat használó szerverekben. Csak az általad felügyelt szervereknél engedélyezd. Ez letiltja a tanúsítványok ellenőrzését minden kapcsolatnál.';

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
  String get settingsPrivacyAndSafetySection => 'ADATVÉDELEM ÉS BIZTONSÁG';

  @override
  String get settingsBlockedRatings => 'Blokkolt értékelések';

  @override
  String get settingsGeneralStyle => 'Általános stílus';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Témaszínek, hátterek, megtekintettség-jelzők és témazene';

  @override
  String get settingsDetailsScreen => 'Részletképernyő';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Stílus, háttérelmosás és lapok viselkedése';

  @override
  String get settingsHomePage => 'Kezdőképernyő';

  @override
  String get settingsHomePageSubtitle =>
      'Szakaszok, képtípusok, fedvények és média-előnézetek';

  @override
  String get settingsLibrariesSubtitle =>
      'Könyvtár láthatósága, mappanézet és többszerveres viselkedés';

  @override
  String get settingsTwentyFourHourClock => '24 órás formátum';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      '24 órás időformátum használata, ahol az óra látható';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Keverés gomb megjelenítése a navigációs sávban';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Műfajok gomb megjelenítése a navigációs sávban';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Kedvencek gomb megjelenítése a navigációs sávban';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Könyvtárak gomb megjelenítése a navigációs sávban';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Felfedezés gomb megjelenítése a navigációs sávban';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Mindig jelenjenek meg a szöveges címkék a felső navigációs sávban';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'A kezdőlap láthatóságának váltása könyvtáronként. Indítsd újra a Moon TV alkalmazást, hogy a változtatások életbe lépjenek.';

  @override
  String get settingsMediaBarAndLocalPreviews => 'Médiasáv és helyi előnézetek';

  @override
  String get settingsVisualOverlays => 'Vizuális fedvények';

  @override
  String get settingsSeasonalSurprise => 'Szezonális meglepetés';

  @override
  String get settingsMetadataAndRatings => 'Metaadatok és értékelések';

  @override
  String get settingsPluginScreenDescription =>
      'A Moonbase a szerveroldali integrációkat segíti elő, beleértve a további értékelési forrásokat, a Felfedezés kéréseit és a szinkronizált beállításokat.';

  @override
  String get settingsOfflineDownloads => 'Offline letöltések';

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
  String get settingsHigh => 'Magas';

  @override
  String get settingsLow => 'Alacsony';

  @override
  String get settingsCustomPath => 'Egyéni elérési út';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Add meg a letöltési mappa elérési útját';

  @override
  String get settingsConcurrentDownloads => 'Egyidejű letöltések';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Az egyszerre letölthető elemek maximális száma.';

  @override
  String get settingsAppInfo => 'ALKALMAZÁS-INFORMÁCIÓ';

  @override
  String get settingsJoinDiscord => 'Csatlakozz a Discordhoz';

  @override
  String get settingsJoinDiscordSubtitle => 'Csevegés a közösséggel';

  @override
  String get settingsJoinTheDiscord => 'Csatlakozz a Discordhoz';

  @override
  String get settingsSupportMoonfin => 'Moon TV támogatása';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Hívd meg a fejlesztőt egy kávéra';

  @override
  String get settingsLegal => 'JOGI';

  @override
  String get settingsLicenses => 'Licencek';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Nyílt forráskódú licencnyilatkozatok';

  @override
  String get settingsPrivacyPolicy => 'Adatvédelmi szabályzat';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Hogyan kezeli a Moon TV az adataidat';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Frissítések ellenőrzése';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'A legújabb Moon TV kiadás ellenőrzése';

  @override
  String get settingsPoweredByFlutter => 'Flutterrel készült';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# licencnyilatkozat',
      one: '# licencnyilatkozat',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Véletlenszerű tartalomtípus-szűrő';

  @override
  String get settingsVideoPlaybackPreferences => 'Videólejátszási beállítások';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Alapvető videómotor és streamelési minőségbeállítások';

  @override
  String get settingsAudioPreferences => 'Hangbeállítások';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Hangsávok, feldolgozás és átengedési lehetőségek';

  @override
  String get settingsAutomationAndQueue => 'Automatizálás és sor';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automatikus lejátszás és szekvenálás';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Letöltési minőség, tárhelykorlátok és a letöltési sor mérete';

  @override
  String get settingsSyncplaySubtitle =>
      'Szinkronizálási logika a csoportos munkamenetekhez';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Speciális lejátszófunkciók. Óvatosan használd, mivel egyes beállítások lejátszási problémákat okozhatnak';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Kihagyod a bevezetőket és a stáblistákat?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Médiaszegmens visszaszámlálása';

  @override
  String get settingsProgressBar => 'Folyamatjelző sáv';

  @override
  String get settingsTimer => 'Időzítő';

  @override
  String get settingsBoth => 'Mindkettő';

  @override
  String get settingsNone => 'Nincs';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Felhasználó megkérdezése';

  @override
  String get settingsSkip => 'Kihagyás';

  @override
  String get settingsDoNothing => 'Nincs művelet';

  @override
  String get settingsMaxBitrateDescription =>
      'A streamelési bitráta korlátozása. Az e feletti tartalom átalakításra kerül, hogy beleférjen.';

  @override
  String get settingsMaxResolutionDescription =>
      'A lejátszó által kért maximális felbontás korlátozása. A nagyobb felbontású tartalom erre a felbontásra lesz átalakítva.';

  @override
  String get settingsPlayerZoomDescription =>
      'Hogyan kell a videót a képernyőhöz igazítani.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Lejátszómotor (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Válaszd ki az alapértelmezett lejátszási motort Android TV-eszközökön. A változtatások a következő lejátszási munkamenetre vonatkoznak.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (ajánlott)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (korábbi)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision-tartalék';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'A Dolby Vision-tartalmak lejátszási viselkedése olyan eszközökön, amelyek nem támogatják a Dolby Vision dekódolást.';

  @override
  String get settingsAskEachTime => 'Kérdezd meg minden alkalommal';

  @override
  String get settingsPreferHdr10Fallback =>
      'HDR10-tartalék előnyben részesítése';

  @override
  String get settingsPreferServerTranscode =>
      'Kompatibilis változat előnyben részesítése';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision 7. profil közvetlen lejátszás';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Azt szabályozza, hogy a Dolby Vision 7. profil bővítőrétegű adatfolyamai közvetlenül lejátszhatók-e.';

  @override
  String get settingsAutoAftkrtEnabled => 'Automatikus (AFTKRT engedélyezve)';

  @override
  String get settingsEnabledOnThisDevice => 'Engedélyezve ezen az eszközön';

  @override
  String get settingsDisabledPreferTranscode => 'Letiltva (inkább átkódolás)';

  @override
  String get settingsResumeRewindDescription =>
      'A lejátszás folytatásakor (a „Megtekintés folytatása” szakaszból vagy egy médiaelem oldaláról) hány másodpercet tekerjen vissza a lejátszó?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Hány másodperccel tekerjen vissza a rendszer a szüneteltetés feloldásakor?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Hány másodpercet ugorjon vissza a lejátszó a visszatekerés gomb megnyomása után.';

  @override
  String get settingsOneSecond => '1 másodperc';

  @override
  String get settingsThreeSeconds => '3 másodperc';

  @override
  String get settingsFortyFiveSeconds => '45 másodperc';

  @override
  String get settingsSixtySeconds => '60 másodperc';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Hány másodpercet ugorjon előre a lejátszó a gyors előretekerés gomb megnyomása után.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'AC3-bitfolyam külső dekóderre';

  @override
  String get settingsCinemaMode => 'Mozi mód';

  @override
  String get settingsCinemaModeSubtitle =>
      'Előzetesek és bevezetők lejátszása a főfilm előtt';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'A „Bővített” egy teljes kártyát jelenít meg az epizód képével és leírásával. A „Minimális” egy kompakt visszaszámláló fedvényt mutat. A „Letiltva” teljesen elrejti a panelt.';

  @override
  String get settingsShort => 'Rövid';

  @override
  String get settingsLong => 'Hosszú';

  @override
  String get settingsVeryLong => 'Nagyon hosszú';

  @override
  String get settingsVideoStartDelay => 'Videó indítási késleltetése';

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
  String get settingsLiveTvDirect => 'Élő TV közvetlen';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Közvetlen lejátszás engedélyezése az élő tévéadáshoz';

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
  String get settingsOpenGroups => 'Csoportok megnyitása';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay csoport létrehozása, csatlakozás vagy kezelés';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay engedélyezve';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Csoportos megtekintési funkciók engedélyezése';

  @override
  String get settingsSyncplayButton => 'SyncPlay gomb';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'SyncPlay gomb megjelenítése a navigációs sávban';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Speciális javítás';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Finomszemcsés szinkronizálási logika engedélyezése';

  @override
  String get settingsSyncplaySyncCorrection => 'Szinkronizálás korrekciója';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'A lejátszás automatikus beállítása, hogy szinkronban maradjon';

  @override
  String get settingsSyncplaySpeedToSync => 'Szinkronizálási sebesség';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'A szinkronizáláshoz használd a lejátszási sebesség beállítását';

  @override
  String get settingsSyncplaySkipToSync => 'Ugrás a szinkronizáláshoz';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Használd a tekerést a szinkronizáláshoz';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Minimális sebességkésleltetés';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Maximális sebességkésleltetés';

  @override
  String get settingsSyncplaySpeedDuration => 'Sebesség időtartama';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Minimális kihagyási késleltetés';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay extra eltolás';

  @override
  String get onNow => 'Most műsoron';

  @override
  String get collections => 'Gyűjtemények';

  @override
  String get lastPlayed => 'Utoljára játszott';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Legutóbb hozzáadott $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Legutóbb megjelent $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Következő epizód automatikus lejátszása';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'A következő epizód automatikus lejátszása, ha elérhető.';

  @override
  String get skipSilenceTitle => 'Csend átugrása';

  @override
  String get skipSilenceSubtitle =>
      'A csendes hangrészletek automatikus átugrása, ha a stream támogatja.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Külső hangeffektusok engedélyezése';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Hangszínszabályzó és effektusalkalmazások (pl. Wavelet) engedélyezése a Media3 lejátszási munkamenetekhez való kapcsolódásra.';

  @override
  String get disableTunnelingTitle => 'Alagútkezelés letiltása';

  @override
  String get disableTunnelingSubtitle =>
      'Nem alagútkezelt lejátszás kényszerítése. Olyan eszközökön hasznos, ahol az alagútkezelt hang/videó szétesik.';

  @override
  String get enableTunnelingTitle => 'Alagútkezelés engedélyezése';

  @override
  String get enableTunnelingSubtitle =>
      'Speciális. A hangot és a videót egy összekapcsolt hardveres útvonalon keresztül irányítja. Alapértelmezés szerint ki van kapcsolva, mivel egyes eszközökön hang- vagy videókiesést okoz.';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision 7-es profil leképezése HEVC-re';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Dolby Vision profile 7 streamek lejátszása HDR10-kompatibilis HEVC-ként a Dolby Visiont nem támogató eszközökön.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Beágyazott feliratstílusok használata';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'A feliratsávba beágyazott színek, betűtípusok és elhelyezések alkalmazása. Tiltsd le, ha inkább a saját feliratstílus-beállításaidat használnád.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Beágyazott felirat-betűméretek használata';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'A feliratsávba beágyazott betűméret-javaslatok alkalmazása. Tiltsd le, ha a saját stílusbeállításaid szerinti feliratméretet használnád.';

  @override
  String get showMediaDetailsOnLibraryPage =>
      'Média részleteinek megjelenítése';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'A kijelölt elem részleteinek megjelenítése a könyvtároldalak tetején.';

  @override
  String get hideBackdropsInLibraries =>
      'Elrejted a háttérképeket böngészés közben?';

  @override
  String get useDetailedSubHeadings => 'Részletes alcímek használata';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Részletes vagy minimális alsó sor megjelenítése a könyvtároldalakon.';

  @override
  String get savedThemesDeleteDialogTitle => 'Mentett téma törlése?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Eltávolítod a(z) „$themeName” témát az eszköz gyorsítótárából?';
  }

  @override
  String get themeStore => 'Témaáruház';

  @override
  String get themeStoreSubtitle => 'Közösségi témák böngészése és mentése';

  @override
  String get themeStoreDescription =>
      'Ments el egy témát, hogy úgy használhasd, mint a többi elmentett témádat.';

  @override
  String get themeStoreEmpty => 'Jelenleg nem érhetők el témák.';

  @override
  String get themeStoreLoadFailed =>
      'Nem sikerült betölteni a témaáruházat. Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String get themeStoreSave => 'Mentés';

  @override
  String get themeStoreSaveAndApply => 'Mentés és alkalmazás';

  @override
  String get themeStoreSaved => 'Mentve';

  @override
  String get themeStoreInvalidMessage => 'Nem sikerült betölteni ezt a témát.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '„$themeName” mentve.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'A(z) „$themeName” törölve erről az eszközről.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Nem sikerült törölni a(z) „$themeName” témát.';
  }

  @override
  String get savedThemesTitle => 'Mentett témák';

  @override
  String get savedThemesDescription =>
      'Ezek a jelenlegi szerverről letöltött témák. A törlés csak ezt a helyi másolatot távolítja el.';

  @override
  String get savedThemesEmpty =>
      'Nem találhatók mentett témák ehhez a szerverhez.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Jelenleg aktív';
  }

  @override
  String get savedThemesDeleteTooltip => 'Mentett téma törlése';

  @override
  String get savedThemesManageSubtitle =>
      'Az erre az eszközre letöltött témák kezelése';

  @override
  String get themeEditor => 'Témaszerkesztő';

  @override
  String get themeEditorSubtitle =>
      'Nyisd meg a Moonfin témaszerkesztőt a böngésződben';

  @override
  String get homeScreen => 'Kezdőképernyő';

  @override
  String get bottomBar => 'Alsó sáv';

  @override
  String get homeRowsStyleClassic => 'Klasszikus';

  @override
  String get homeRowsStyleModern => 'Modern';

  @override
  String get homeRowsSection => 'Kezdőképernyő sorai';

  @override
  String get homeRowDisplay => 'Kezdőképernyő sorainak megjelenítése';

  @override
  String get homeRowSections => 'Kezdőképernyő sorainak szakaszai';

  @override
  String get homeRowToggles => 'Kezdőképernyő sorainak kapcsolói';

  @override
  String get homeRowTogglesSubtitle =>
      'Könyvtáralapú kezdőképernyő-kategóriák engedélyezése vagy letiltása';

  @override
  String get homeRowTogglesDescription =>
      'Engedélyezd a következő kapcsolókat a sorok megjelenítéséhez a kezdőképernyő szakaszaiban.';

  @override
  String get rowsType => 'Sor típusa';

  @override
  String get rowsTypeDescription =>
      'A klasszikus megtartja a soronkénti képtípust és az információs fedvényt. A modern állóképről háttérképre váltó sorokat használ.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Kedvencek sorainak megjelenítése';

  @override
  String get displayFavoritesRowsSubtitle =>
      'A kedvenc filmek, sorozatok és más kedvenc sorok megjelenítése a kezdőképernyő szakaszaiban.';

  @override
  String get favoritesRowSorting => 'Kedvencek sorainak rendezése';

  @override
  String get favoritesRowSortingDescription =>
      'A kedvencek sorainak rendezése a hozzáadás dátuma, a megjelenés dátuma, ábécérend vagy egyebek szerint.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Gyűjtemények sorainak megjelenítése';

  @override
  String get displayCollectionsRowsSubtitle =>
      'A gyűjtemények sorainak megjelenítése a kezdőképernyő szakaszaiban.';

  @override
  String get collectionsRowSorting => 'Gyűjtemények sorainak rendezése';

  @override
  String get collectionsRowSortingDescription =>
      'A gyűjtemények sorainak rendezése a hozzáadás dátuma, a megjelenés dátuma, ábécérend vagy egyebek szerint.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Műfajok sorainak megjelenítése';

  @override
  String get displayGenresRowsSubtitle =>
      'A műfajok sorainak megjelenítése a kezdőképernyő szakaszaiban.';

  @override
  String get genresRowSorting => 'Műfajok sorainak rendezése';

  @override
  String get genresRowSortingDescription =>
      'A műfajok sorainak rendezése a hozzáadás dátuma, a megjelenés dátuma, ábécérend vagy egyebek szerint.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Műfajsorok elemei';

  @override
  String get genresRowItemsDescription =>
      'Filmek, sorozatok vagy mindkettő megjelenítése a műfajsorokban.';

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
  String get displayPlaylistsRows => 'Lejátszási listák sorainak megjelenítése';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Lejátszási listák sorainak megjelenítése a kezdőképernyő szakaszaiban.';

  @override
  String get playlistsRowSorting => 'Lejátszási listák sorainak rendezése';

  @override
  String get playlistsRowSortingDescription =>
      'Lejátszási listák sorainak rendezése a hozzáadás dátuma, a megjelenés dátuma, ábécérend vagy egyéb szempontok szerint.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Audiósorok megjelenítése';

  @override
  String get displayAudioRowsSubtitle =>
      'Audiósorok megjelenítése a kezdőképernyő szakaszaiban.';

  @override
  String get audioRowsSorting => 'Audiósorok rendezése';

  @override
  String get audioRowsSortingDescription =>
      'Audiósorok rendezése a hozzáadás dátuma, a megjelenés dátuma, ábécérend vagy egyéb szempontok szerint.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Audió lejátszási listák';

  @override
  String get appearance => 'Megjelenés';

  @override
  String get layout => 'Elrendezés';

  @override
  String get theme => 'Téma';

  @override
  String get keyboard => 'Billentyűzet';

  @override
  String get navButtons => 'Gombok';

  @override
  String get rendering => 'Renderelés';

  @override
  String get mpvConfiguration => 'MPV-konfiguráció';

  @override
  String get cardSize => 'Kártyaméret a kezdőképernyő sorain';

  @override
  String get externalPlayerApp => 'Külső lejátszóalkalmazás';

  @override
  String get externalPlayerAppDescription =>
      'Állíts be külső lejátszót a hosszan történő lenyomásra aktiválódó lejátszás opció engedélyezéséhez';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Alkalmazásválasztó megjelenítése a lejátszás indításakor.';

  @override
  String get loadingInstalledPlayers => 'Telepített lejátszók betöltése...';

  @override
  String get connection => 'Kapcsolat';

  @override
  String get audioTranscodeTarget => 'Audió-átkódolás célja';

  @override
  String get passthrough => 'Átengedés';

  @override
  String get supportedOnThisDevice => 'Támogatott ezen az eszközön';

  @override
  String get notSupportedOnThisDevice => 'Nem támogatott ezen az eszközön';

  @override
  String get mediaPlayerBehavior => 'Médialejátszó viselkedése';

  @override
  String get playbackEnhancements => 'Lejátszási fejlesztések';

  @override
  String get alwaysOn => 'Mindig bekapcsolva.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Stáblista kihagyása gomb lecserélése a Következő elem megjelenítésére';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'A Következő elem fedvény megjelenítése a Stáblista kihagyása gomb helyett.';

  @override
  String get playerRouting => 'Lejátszó-útvonalválasztás';

  @override
  String get preferSoftwareDecoders =>
      'Szoftveres dekódolók előnyben részesítése';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Használd az FFmpeg-et (audió) és a libgav1-et (AV1) a hardveres dekódolók előtt. Tiltsd le, ha a HDMI-hangátengedés elromlik.';

  @override
  String get useExternalPlayer => 'Mindig külső lejátszó használata';

  @override
  String get useExternalPlayerSubtitle =>
      'Nyisd meg a videólejátszást a kiválasztott külső alkalmazásban Android TV-n.';

  @override
  String get automaticQueuing => 'Automatikus sorba állítás';

  @override
  String get preferSdhSubtitles => 'SDH feliratok előnyben részesítése';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Sorold előre az SDH/CC feliratsávokat az automatikus kiválasztás során.';

  @override
  String get webDiagnostics => 'Webes diagnosztika';

  @override
  String get webDiagnosticsTitle => 'Moon TV webes diagnosztika';

  @override
  String get webDiagnosticsIntro =>
      'Használd ezt az oldalt a böngésző csatlakozási problémáinak diagnosztizálására (CORS, vegyes tartalom és felderítési beállítások).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Vegyes tartalom miatti hiba észlelve';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS/Preflight hiba észlelve';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'A Moon TV észlelte, hogy egy HTTPS-oldal próbál hívni egy HTTP-szerver URL-t. A böngészők blokkolják ezt a kérést, mielőtt az elérné a szerveredet.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'A Moon TV böngészőszintű kéréshibát észlelt, amelyet általában a CORS- vagy preflight-fejlécek hiánya okoz a médiaszerveren.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Cél-URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Részletek: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Jelenlegi futtatókörnyezet';

  @override
  String get webDiagnosticsOrigin => 'Eredet';

  @override
  String get webDiagnosticsScheme => 'Séma';

  @override
  String get webDiagnosticsPluginMode => 'Beépülő modul mód';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC-vizsgálat';

  @override
  String get webDiagnosticsForcedServerUrl => 'Kényszerített szerver-URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Alapértelmezett szerver-URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'Felderítési proxy-URL';

  @override
  String get notConfigured => 'nincs beállítva';

  @override
  String get webDiagnosticsMixedContent => 'Vegyes tartalom';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Ez az oldal HTTPS-en keresztül van betöltve, de egy vagy több beállított URL HTTP-s. A böngészők blokkolják a HTTPS-oldalakról indított HTTP API-hívásokat.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Megoldás: szolgáld ki a médiaszerveredet vagy a proxyvégpontodat HTTPS-en keresztül, vagy a Moon TV csak megbízható helyi hálózatokon töltsd be HTTP-n.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'A jelenlegi futási beállítások alapján nem észlelhető egyértelmű vegyes tartalmú konfiguráció.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS-ellenőrzőlista';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Engedélyezd a böngésző eredetét (origin) az Access-Control-Allow-Origin fejlécben.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Vedd fel az Authorization, X-Emby-Authorization és X-Emby-Token fejléceket az Access-Control-Allow-Headers listába.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Tedd elérhetővé (expose) a Content-Range és Accept-Ranges fejléceket a streameléshez és a tekeréshez.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Adj vissza 204-es kódot az OPTIONS preflight kérésekre.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Példa fejlécrészlet (nginx-stílusú)';

  @override
  String get note => 'Megjegyzés';

  @override
  String get webDiagnosticsNonWebNote =>
      'Ez a diagnosztikai útvonal webes buildekhez készült. Ha ezt egy másik platformon látod, előfordulhat, hogy ezek az ellenőrzések nem érvényesek.';

  @override
  String get backToServerSelect => 'Vissza a szerverválasztáshoz';

  @override
  String get signOutAllUsers => 'Minden felhasználó kijelentkeztetése';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'A mikrofon-hozzáférés véglegesen meg van tagadva. Engedélyezd a rendszerbeállításokban.';

  @override
  String get voiceSearchPermissionRequired =>
      'A hangalapú kereséshez mikrofon-hozzáférés szükséges.';

  @override
  String get voiceSearchNoMatch => 'Nem értettem. Próbáld újra.';

  @override
  String get voiceSearchNoSpeechDetected => 'Nem észlelhető beszéd.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofonhiba.';

  @override
  String get voiceSearchNeedsInternet =>
      'A hangalapú kereséshez internetkapcsolat szükséges.';

  @override
  String get voiceSearchServiceBusy =>
      'A hangalapú szolgáltatás elfoglalt. Próbáld újra.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'A mikrofon-hozzáférés véglegesen meg van tagadva.';

  @override
  String get microphonePermissionDenied =>
      'A mikrofon-hozzáférés meg van tagadva.';

  @override
  String get speechRecognitionUnavailable =>
      'A beszédfelismerés nem érhető el ezen az eszközön.';

  @override
  String get openIosRoutePicker => 'iOS útvonalválasztó megnyitása';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Az AirPlay útvonalválasztó nem érhető el ezen az eszközön.';

  @override
  String get videos => 'Videók';

  @override
  String get trailers => 'Előzetesek';

  @override
  String get programs => 'Programok';

  @override
  String get songs => 'Dalok';

  @override
  String get photoAlbums => 'Fotóalbumok';

  @override
  String get photos => 'Fotók';

  @override
  String get people => 'Személyek';

  @override
  String get recentlyReleasedEpisodes => 'Nemrég megjelent epizódok';

  @override
  String get watchAgain => 'Nézd újra';

  @override
  String get guestAppearances => 'Vendégszereplések';

  @override
  String get appearancesSeerr => 'Szereplések';

  @override
  String get crewContributionsSeerr => 'Stábtagi közreműködések';

  @override
  String get watchWithGroup => 'Nézés csoporttal';

  @override
  String get errors => 'Hibák';

  @override
  String get warnings => 'Figyelmeztetések';

  @override
  String get disk => 'Lemez';

  @override
  String get openInBrowser => 'Megnyitás böngészőben';

  @override
  String get embeddedBrowserNotAvailable =>
      'A beágyazott böngésző nem érhető el ezen a platformon.';

  @override
  String get adminRestartServerConfirmation =>
      'Biztosan újra akarod indítani a szervert?';

  @override
  String get adminShutdownServerConfirmation =>
      'Biztosan le akarod állítani a szervert? Manuálisan kell majd újraindítanod.';

  @override
  String get internal => 'Belső';

  @override
  String get idle => 'Tétlen';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Nem találhatók felhasználók';

  @override
  String get adminNoUsersMatchSearch =>
      'Nincs a keresésednek megfelelő felhasználó';

  @override
  String get adminNoDevicesFound => 'Nem találhatók eszközök';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Nincs a jelenlegi szűrőknek megfelelő eszköz';

  @override
  String get passwordSet => 'Jelszó beállítva';

  @override
  String get noPasswordConfigured => 'Nincs jelszó beállítva';

  @override
  String get remoteAccess => 'Távoli hozzáférés';

  @override
  String get localOnly => 'Csak helyi';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Nem sikerült betölteni a médiaelemzéseket';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Kombinált elemzések az összes médiakönyvtárra vonatkozóan.';

  @override
  String get analyticsTopArtists => 'Legnépszerűbb előadók';

  @override
  String get analyticsTopAuthors => 'Legnépszerűbb szerzők';

  @override
  String get analyticsTopContributors => 'Legaktívabb közreműködők';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count könyvtár',
      one: '1 könyvtár',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Ehhez a kiválasztáshoz még nem érhetők el indexelt médiaösszesítések.';

  @override
  String get analyticsLibraryDetails => 'Könyvtár részletei';

  @override
  String get analyticsLibraryBreakdown => 'Könyvtár részletezése';

  @override
  String get analyticsNoLibrariesAvailable => 'Nem érhetők el könyvtárak.';

  @override
  String get adminServerAdministrationTitle => 'Szerveradminisztráció';

  @override
  String get adminServerPathData => 'Adat';

  @override
  String get adminServerPathImageCache => 'Képgyorsítótár';

  @override
  String get adminServerPathCache => 'Gyorsítótár';

  @override
  String get adminServerPathLogs => 'Naplók';

  @override
  String get adminServerPathMetadata => 'Metaadatok';

  @override
  String get adminServerPathTranscode => 'Átkódolás';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Ez a szerver nem adott vissza szerverútvonalakat.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% használatban';
  }

  @override
  String get userActivity => 'Felhasználói tevékenység';

  @override
  String get systemEvents => 'Rendszeresemények';

  @override
  String get needsAttention => 'Figyelmet igényel';

  @override
  String get adminDrawerSectionServer => 'Szerver';

  @override
  String get adminDrawerSectionPlayback => 'Lejátszás';

  @override
  String get adminDrawerSectionDevices => 'Eszközök';

  @override
  String get adminDrawerSectionAdvanced => 'Speciális';

  @override
  String get adminDrawerSectionPlugins => 'Beépülő modulok';

  @override
  String get adminDrawerSectionLiveTv => 'Élő TV';

  @override
  String get homeVideos => 'Saját videók';

  @override
  String get mixedContent => 'Vegyes tartalom';

  @override
  String get homeVideosAndPhotos => 'Saját videók és fotók';

  @override
  String get mixedMoviesAndShows => 'Vegyes filmek és sorozatok';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Nem találhatók felvételek';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Nem találhatók képoldalak a(z) .$extension archívumban.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'A beágyazott renderelő meghibásodott ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Az EPUB renderelő meghibásodott ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Hiányzó helyi fájl az olvasóhoz: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status a könyvadatok megnyitásakor innen: $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Nincs elérhető olvasható könyv-végpont';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Nem támogatott képregény-archívum formátum: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'A CBR-kicsomagoló beépülő modul nem érhető el ezen a platformon.';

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
      'Nem sikerült kicsomagolni a .cbr archívumot.';

  @override
  String get cb7ExtractionUnavailable =>
      'A CB7-kicsomagolás nem érhető el ezen a platformon.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'A CB7-kicsomagoló beépülő modul nem érhető el ezen a platformon.';

  @override
  String get closeGenrePanel => 'Műfajpanel bezárása';

  @override
  String get loadingShuffle => 'Keverés betöltése...';

  @override
  String get libraryShuffleLabel => 'Könyvtár keverése';

  @override
  String get randomShuffleLabel => 'Véletlenszerű keverés';

  @override
  String get genresShuffleLabel => 'Műfajok keverése';

  @override
  String get autoHdrSwitching => 'Automatikus HDR-váltás';

  @override
  String get autoHdrSwitchingDescription =>
      'Automatikusan engedélyezd a HDR-t HDR-videó lejátszásakor, és állítsd vissza a megjelenítési módot kilépéskor.';

  @override
  String get whenFullscreen => 'Teljes képernyőn';

  @override
  String get changeArtwork => 'Borítókép módosítása';

  @override
  String get missing => 'Hiányzik';

  @override
  String get transcodingLimits => 'Átkódolási korlátok';

  @override
  String get clearAllArtworkButton => 'Törlöd az összes borítóképet?';

  @override
  String get clearAllArtworkWarning =>
      'Biztosan törölni szeretnéd az összes letöltött borítóképet?';

  @override
  String get confirmClear => 'Törlés megerősítése';

  @override
  String confirmClearMessage(String itemType) {
    return 'Biztosan törölni szeretnéd ezt a(z) $itemType elemet?';
  }

  @override
  String get uploadButton => 'Feltöltés?';

  @override
  String get resolutionLabel => 'Felbontás: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Borítóképek megjelenítése csak a felület nyelvén';

  @override
  String get confirmClearAll => 'Összes törlésének megerősítése';

  @override
  String get imageUploadSuccess => 'Kép sikeresen feltöltve!';

  @override
  String imageUploadFailed(String error) {
    return 'Nem sikerült a kép feltöltése: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Nem sikerült a kép beállítása: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Nem sikerült a kép törlése: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Nem sikerült az összes borítókép törlése: $error';
  }

  @override
  String get yes => 'Igen';

  @override
  String get posterCategory => 'Plakát';

  @override
  String get backdropsCategory => 'Háttérképek';

  @override
  String get bannerCategory => 'Bannerkép';

  @override
  String get logoCategory => 'Logó';

  @override
  String get thumbnailCategory => 'Bélyegkép';

  @override
  String get artCategory => 'Illusztráció';

  @override
  String get discArtCategory => 'Lemezkép';

  @override
  String get screenshotCategory => 'Képernyőkép';

  @override
  String get boxCoverCategory => 'Dobozborító';

  @override
  String get boxRearCoverCategory => 'Hátoldali dobozborító';

  @override
  String get menuArtCategory => 'Menüháttér';

  @override
  String get confirmItemPoster => 'plakát';

  @override
  String get confirmItemBackdrop => 'háttérkép';

  @override
  String get confirmItemBanner => 'bannerkép';

  @override
  String get confirmItemLogo => 'logó';

  @override
  String get confirmItemThumbnail => 'bélyegkép';

  @override
  String get confirmItemArt => 'illusztráció';

  @override
  String get confirmItemDiscArt => 'lemezkép';

  @override
  String get confirmItemScreenshot => 'képernyőkép';

  @override
  String get confirmItemBoxCover => 'dobozborító';

  @override
  String get confirmItemBoxRearCover => 'hátoldali dobozborító';

  @override
  String get confirmItemMenuArt => 'menüháttér';

  @override
  String get resolutionAll => 'Összes';

  @override
  String get resolutionHigh => 'Magas (1080p+)';

  @override
  String get resolutionMedium => 'Közepes (720p)';

  @override
  String get resolutionLow => 'Alacsony (<720p)';

  @override
  String get sources => 'Források';

  @override
  String get audiobookChapters => 'Fejezetek';

  @override
  String get audiobookBookmarks => 'Könyvjelzők';

  @override
  String get audiobookNotes => 'Jegyzetek';

  @override
  String get audiobookQueue => 'Sor';

  @override
  String get audiobookTimeline => 'Idővonal';

  @override
  String get audiobookTimelineEmpty => 'Az idővonal üres';

  @override
  String get audiobookFocusedTimeline => 'Fókuszált idővonal';

  @override
  String get audiobookExportBookmarks => 'Könyvjelzők exportálása';

  @override
  String get audiobookExportNotes => 'Jegyzetek exportálása';

  @override
  String get audiobookExportAll => 'Összes exportálása';

  @override
  String audiobookExportSuccess(String path) {
    return 'Sikeresen exportálva ide: $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Az exportálás sikertelen: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Dalszöveg';

  @override
  String get audiobookAddBookmark => 'Könyvjelző hozzáadása';

  @override
  String get audiobookAddNote => 'Jegyzet hozzáadása';

  @override
  String get audiobookEditNote => 'Jegyzet szerkesztése';

  @override
  String get audiobookNoteHint => 'Írj jegyzetet ehhez a pillanathoz';

  @override
  String get audiobookSleepTimer => 'Elalváskapcsoló';

  @override
  String get audiobookSleepOff => 'Ki';

  @override
  String get audiobookSleepEndOfChapter => 'Fejezet vége';

  @override
  String get audiobookSleepCustom => 'Egyéni';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining van hátra';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perc',
      one: '1 perc',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Lejátszási sebesség';

  @override
  String get audiobookRemainingTime => 'Hátralévő';

  @override
  String get audiobookElapsedTime => 'Eltelt';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Vissza $seconds mp';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Előre $seconds mp';
  }

  @override
  String get audiobookPreviousChapter => 'Előző fejezet';

  @override
  String get audiobookNextChapter => 'Következő fejezet';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return '$current / $total. fejezet';
  }

  @override
  String get audiobookNoChapters => 'Nincsenek fejezetek';

  @override
  String get audiobookNoBookmarks => 'Még nincsenek könyvjelzők';

  @override
  String get audiobookNoNotes => 'Még nincsenek jegyzetek';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Könyvjelző hozzáadva itt: $position';
  }

  @override
  String get audiobookSpeedReset => 'Visszaállítás 1.0x-re';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Mentés';

  @override
  String get audiobookCancel => 'Mégse';

  @override
  String get audiobookDelete => 'Törlés';

  @override
  String get subtitlePreferences => 'Feliratbeállítások';

  @override
  String get subtitlePreferencesDescription =>
      'Módosítsd a feliratmódokat, az alapértelmezett nyelveket, a megjelenést és a renderelési opciókat.';

  @override
  String get subtitleRendering => 'Feliratrenderelés';

  @override
  String get displayOptions => 'Megjelenítési beállítások';

  @override
  String get releaseDateAscending => 'Megjelenési dátum (növekvő)';

  @override
  String get releaseDateDescending => 'Megjelenési dátum (csökkenő)';

  @override
  String get groupContributions => 'Közreműködések csoportosítása';

  @override
  String get groupMultipleRoles => 'Több szerepkör csoportosítása';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Figyelmeztetés a könyvtár írási jogosultságára';

  @override
  String get libraryWriteAccessHowToFix => 'Hogyan javíthatod ezt:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Adj írási jogosultságot a Jellyfin szolgáltatásfelhasználónak (pl. jellyfin vagy Docker PUID/PGID) a szerveren lévő médiakönyvtár-mappáidhoz.\n\n2. Vagy lépj a Jellyfin irányítópult -> Könyvtárak lapra, szerkeszd ezt a könyvtárat, és tiltsd le a „Borítóképek mentése a médiamappákba” opciót, hogy a borítóképek a Jellyfin belső adatbázisába kerüljenek.';

  @override
  String get dismiss => 'Elvetés';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'A(z) „$libraryName” könyvtárad úgy van konfigurálva, hogy a borítóképeket közvetlenül a médiamappákba mentse (a „Borítóképek mentése a médiamappákba” opció engedélyezve van). A Jellyfin azonban tesztelte az írási hozzáférést, és nincs jogosultsága fájlokat írni ebbe a mappába:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Úgy tűnik, a Jellyfinnek nem sikerült frissítenie a borítóképeket. A könyvtárad úgy van konfigurálva, hogy a borítóképeket közvetlenül a médiamappákba mentse (a „Borítóképek mentése a médiamappákba” opció engedélyezve van). Ez a hiba általában akkor fordul elő, ha a Jellyfin szerverfolyamatnak nincs jogosultsága fájlokat írni a médiamappáidba.';

  @override
  String get externalLists => 'Külső listák';

  @override
  String get replay => 'Újrajátszás';

  @override
  String get fileInformation => 'Fájlinformációk';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Méret: $size  •  Formátum: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Összes ($count) hangsáv megjelenítése';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Összes ($count) feliratsáv megjelenítése';
  }

  @override
  String get checkingDirectPlay =>
      'Közvetlen lejátszási képesség ellenőrzése...';

  @override
  String get directPlayCapabilityLabel => 'Közvetlen lejátszási képesség: ';

  @override
  String get forced => 'Kényszerített';

  @override
  String get transcodeContainerNotSupported =>
      'A lejátszó nem támogatja a konténerformátumot.';

  @override
  String get transcodeVideoCodecNotSupported => 'A videókodek nem támogatott.';

  @override
  String get transcodeAudioCodecNotSupported => 'A hangkodek nem támogatott.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'A feliratformátum nem támogatott (beégetést igényel).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'A hangprofil nem támogatott.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'A videoprofil nem támogatott.';

  @override
  String get transcodeVideoLevelNotSupported => 'A videószint nem támogatott.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Ez az eszköz nem támogatja a videófelbontást.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'A videó színmélysége nem támogatott.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'A videó képkockasebessége nem támogatott.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'A fájl bitsebessége meghaladja a lejátszó adatfolyam-korlátját.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'A videó bitsebessége meghaladja az adatfolyam-korlátot.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'A hang bitsebessége meghaladja az adatfolyam-korlátot.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'A hangcsatornák száma nem támogatott.';

  @override
  String get sortAlphabetical => 'Betűrendben';

  @override
  String get sortReleaseAscending => 'Megjelenés sorrendje (növekvő)';

  @override
  String get sortReleaseDescending => 'Megjelenés sorrendje (csökkenő)';

  @override
  String get sortCustomDragDrop => 'Egyéni (fogd és vidd)';

  @override
  String get playlistSortOptions => 'Lejátszási lista rendezési opciói';

  @override
  String get resetSort => 'Rendezés visszaállítása';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode újranézése';
  }

  @override
  String get rewatchPlaylist => 'Lejátszási lista újranézése';

  @override
  String get noSubtitlesFound => 'Nem találhatók feliratok.';

  @override
  String get adminControls => 'Adminisztrátori vezérlők';

  @override
  String get impellerRendering => 'Megjelenítő motor (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Az Impeller a Flutter modern GPU-megjelenítője a simább animációkért és a kevesebb akadozásért. Néhány TV-boxon és régebbi GPU-n képhibákat vagy fekete videót okozhat; ha ezeket tapasztalod, kapcsold ki. Az Automatikus a legmegfelelőbb alapértelmezést választja ki az eszközödhöz. Indítsd újra a Moon TV a beállítások érvényesítéséhez.';

  @override
  String get impellerAuto => 'Automatikus';

  @override
  String get impellerOn => 'Be';

  @override
  String get impellerOff => 'Ki';

  @override
  String get impellerRestartTitle => 'Újraindítás szükséges';

  @override
  String get impellerRestartMessage =>
      'A Moon TV újra kell indulnia a megjelenítő motor megváltoztatásához. Zárd be most az alkalmazást, majd nyisd meg újra a beállítások érvényesítéséhez.';

  @override
  String get impellerCloseNow => 'Alkalmazás bezárása most';

  @override
  String get adminRefreshLibrary => 'Könyvtár frissítése';

  @override
  String get adminRefreshAllLibraries => 'Összes könyvtár frissítése';

  @override
  String get adminRepoSortDateOldest => 'Hozzáadás dátuma (legrégebbi elöl)';

  @override
  String get adminRepoSortDateNewest => 'Hozzáadás dátuma (legújabb elöl)';

  @override
  String get adminRepoSortNameAsc => 'Betűrendben (A-tól Z-ig)';

  @override
  String get adminRepoSortNameDesc => 'Betűrendben (Z-től A-ig)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Szerveranalitika betöltése... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Forrással megegyező';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 film';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 sorozat';

  @override
  String get imdbMostPopularMovies => 'IMDb legnépszerűbb filmek';

  @override
  String get imdbMostPopularTvShows => 'IMDb legnépszerűbb sorozatok';

  @override
  String get imdbLowestRatedMovies => 'IMDb legalacsonyabb értékelésű filmek';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb legjobb értékelésű angol nyelvű filmek';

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
