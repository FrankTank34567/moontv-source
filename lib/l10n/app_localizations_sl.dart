// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'NASTAVITVE RAČUNA';

  @override
  String get interfaceLanguage => 'Jezik vmesnika';

  @override
  String get systemLanguageDefault => 'Privzeto sistemsko';

  @override
  String get signIn => 'Prijavite se';

  @override
  String get empty => 'Prazno';

  @override
  String connectingToServer(String serverName) {
    return 'Povezovanje s strežnikom $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Geslo';

  @override
  String get username => 'Uporabniško ime';

  @override
  String get email => 'E-pošta';

  @override
  String get quickConnectInstruction =>
      'Vnesite to kodo na spletno nadzorno ploščo vašega strežnika:';

  @override
  String get waitingForAuthorization => 'Čakanje na avtorizacijo ...';

  @override
  String get back => 'Nazaj';

  @override
  String get serverUnavailable => 'Strežnik ni na voljo';

  @override
  String get loginFailed => 'Prijava ni uspela';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect ni na voljo: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect ni na voljo ($status): $detail';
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
  String get whosWatching => 'Kdo gleda?';

  @override
  String get addUser => 'Dodaj uporabnika';

  @override
  String get selectServer => 'Izberite Strežnik';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV različica $version';
  }

  @override
  String get savedServers => 'Shranjeni strežniki';

  @override
  String get discoveredServers => 'Odkriti strežniki';

  @override
  String get noneFound => 'Noben najden';

  @override
  String get unableToConnectToServer =>
      'Ni mogoče vzpostaviti povezave s strežnikom';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Dodaj strežnik';

  @override
  String get embyConnect => 'Emby Povežite se';

  @override
  String get removeServer => 'Odstrani strežnik';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Ali želite odstraniti »$serverName« s seznama strežnikov?';
  }

  @override
  String get cancel => 'Prekliči';

  @override
  String get remove => 'Odstrani';

  @override
  String get connectToServer => 'Povežite se s strežnikom';

  @override
  String get serverAddress => 'Naslov strežnika';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Povežite se';

  @override
  String get secureStorageUnavailable => 'Varna shramba ni na voljo';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV ni mogel dostopati do vašega sistemskega obeska za ključe. Prijava se lahko nadaljuje, vendar varno shranjevanje žetonov morda ne bo na voljo, dokler se obesek za ključe ne odklene.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Tema aplikacije';

  @override
  String get detailScreenStyle => 'Slog zaslona s podrobnostmi';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasični je izvirna sredinska postavitev Moon TV. Sodobni je odzivna filmska postavitev.';

  @override
  String get detailScreenStyleMoonfin => 'Klasični';

  @override
  String get detailScreenStyleModern => 'Sodobni';

  @override
  String get expandedTabs => 'Razširjeni zavihki';

  @override
  String get expandedTabsSubtitle =>
      'Samodejno prikaži vsebino zavihka med brskanjem po zavihkih. Izklopite, če želite zavihke odpirati in zapirati ročno.';

  @override
  String get showTechnicalDetails => 'Prikaz tehničnih podrobnosti?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Prikaži kodek, ločljivost in podatke o pretoku v povzetku pasice';

  @override
  String get recommendationSystem => 'Sistem priporočil';

  @override
  String get recommendationSystemSubtitle =>
      'Uporabite algoritem Moon TV priporoča za lokalno knjižnico ali spletne metrike podobnosti TMDb. Opomba: za spletna priporočila mora biti nastavljen razdelek „Odkrij“.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV priporoča';

  @override
  String get recommendationSystemTmdb => 'Podobnost TMDb';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Uporaba omejitve starševske ocene?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Omeji predloge funkcije Moon TV priporoča glede na starševsko oceno ciljne vsebine';

  @override
  String get interfaceStyle => 'Slog vmesnika';

  @override
  String get interfaceStyleSubtitle =>
      'Samodejni se prilagodi vaši napravi. Izberite Apple ali Material, če želite vsiliti videz.';

  @override
  String get interfaceStyleAutomatic => 'Samodejni';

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
  String get glassQuality => 'Kakovost stekla';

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
      'Samodejna izbere najboljši učinek stekla za to napravo. Polna vsili pravo zabrisanost, Zmanjšana uporabi lahko steklo, ki varčuje z močjo GPU.';

  @override
  String get glassQualityAuto => 'Samodejna';

  @override
  String get glassQualityFull => 'Polna';

  @override
  String get glassQualityReduced => 'Zmanjšana';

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
      'Preklapljajte med Moonfin in Neon Pulse brez ponovnega zagona aplikacije';

  @override
  String get customThemeTitle => 'Tema po meri';

  @override
  String get customThemeSubtitle =>
      'Teme po meri spremenijo vizualne elemente po celotnem Moon TV. Izberite možnost, ki ustreza vašemu slogu.';

  @override
  String get keyboardPreferSystemIme =>
      'Prednostno uporabi sistemsko tipkovnico';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Za vnos besedila privzeto uporabi način vnosa vaše naprave';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Klasični';

  @override
  String get themeMoonfinSubtitle => 'Izvirni čisti privzeti videz.';

  @override
  String get themeNeonPulse => 'Neonski utrip';

  @override
  String get themeNeonPulseSubtitle =>
      'Oblikovanje Synthwave z magenta sijajem, cian besedilom in močnejšim kromiranim kontrastom';

  @override
  String get themeGlass => 'Steklo';

  @override
  String get themeGlassSubtitle =>
      'Slog tekočega stekla z drsečim gradientnim ozadjem, motnimi površinami in modrim poudarkom Apple';

  @override
  String get theme8BitHero => '8-bitni junak';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro slog pikselske grafike z izrazito paleto, oglatimi robovi, ostrimi sencami in pikselsko pisavo';

  @override
  String get embyConnectSignInSubtitle =>
      'Prijavite se s svojim računom Emby Connect';

  @override
  String get emailOrUsername => 'E-pošta ali uporabniško ime';

  @override
  String get selectAServer => 'Izberite strežnik';

  @override
  String get tryAgain => 'Poskusi znova';

  @override
  String get noLinkedServers =>
      'S tem računom Emby Connect ni povezan noben strežnik';

  @override
  String get invalidEmbyConnectCredentials =>
      'Neveljavne poverilnice Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Neveljavno uporabniško ime ali geslo Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Strežnik ne podpira izmenjave Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Omrežna napaka med vzpostavljanjem stika z Emby Connect ali izbranim strežnikom';

  @override
  String get loadingLinkedServers => 'Nalaganje povezanih strežnikov ...';

  @override
  String get connectingToServerEllipsis => 'Povezovanje s strežnikom ...';

  @override
  String get noReachableAddress => 'Ni dosegljivega naslova';

  @override
  String get invalidServerExchangeResponse =>
      'Neveljaven odgovor končne točke izmenjave strežnika';

  @override
  String unableToConnectTo(String target) {
    return 'Povezava z $target ni mogoča';
  }

  @override
  String get exitApp => 'Želite zapustiti Moon TV?';

  @override
  String get exitAppConfirmation => 'Ste prepričani, da želite zapustiti?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Izhod';

  @override
  String get gameMenu => 'Meni';

  @override
  String get gamePaused => 'Zaustavljeno';

  @override
  String get gameSaveState => 'Shrani stanje';

  @override
  String get games => 'Igre';

  @override
  String get gameLoadState => 'Naloži stanje';

  @override
  String get gameFastForward => 'Hitro naprej';

  @override
  String get gameEmulatorSettings => 'Nastavitve emulatorja';

  @override
  String get gameNoCoreOptions => 'To jedro nima nastavljivih možnosti.';

  @override
  String get gameHoldToOpenMenu => 'Pridržite za odpiranje menija';

  @override
  String get gamePlaybackUnsupported =>
      'Igranje iger na tej napravi še ni podprto.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded =>
      'Nobene domače vrstice ni bilo mogoče naložiti';

  @override
  String get noHomeRowsHint =>
      'Poskusite osvežiti ali zmanjšati aktivne domače razdelke.';

  @override
  String get retryHomeRows => 'Poskusite znova domače vrstice';

  @override
  String get guide => 'Vodnik';

  @override
  String get recordings => 'Posnetki';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Urnik';

  @override
  String get noItemsFound => 'Ni elementov';

  @override
  String get home => 'Domov';

  @override
  String get browseAll => 'Prebrskaj vse';

  @override
  String get genres => 'Žanri';

  @override
  String get collectionPlaceholder => 'Tukaj bodo prikazani elementi zbirke';

  @override
  String get browseByLetter => 'Prebrskaj po črki';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Tukaj se prikaže abecedno brskanje';

  @override
  String get suggestions => 'Predlogi';

  @override
  String get suggestionsPlaceholder =>
      'Predlagani elementi bodo prikazani tukaj';

  @override
  String get failedToLoadLibraries => 'Nalaganje knjižnic ni uspelo';

  @override
  String get noLibrariesFound => 'Ni knjižnic';

  @override
  String get library => 'Knjižnica';

  @override
  String get displaySettings => 'Nastavitve zaslona';

  @override
  String get allGenres => 'Vsi žanri';

  @override
  String get noGenresFound => 'Ni najdenih žanrov';

  @override
  String failedToLoadFolderError(String error) {
    return 'Mape ni bilo mogoče naložiti: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Ta mapa je prazna';

  @override
  String itemCountLabel(int count) {
    return '$count elementov';
  }

  @override
  String get failedToLoadFavorites => 'Nalaganje priljubljenih ni uspelo';

  @override
  String get retry => 'Poskusite znova';

  @override
  String get noFavoritesYet => 'Ni še priljubljenih';

  @override
  String get favorites => 'Priljubljene';

  @override
  String totalCountItems(int count) {
    return '$count elementov';
  }

  @override
  String get continuing => 'Nadaljevanje';

  @override
  String get ended => 'Končano';

  @override
  String get sortAndFilter => 'Razvrsti in filtriraj';

  @override
  String get sortBy => 'Razvrsti po';

  @override
  String get display => 'Zaslon';

  @override
  String get small => 'majhna';

  @override
  String get medium => 'Srednje';

  @override
  String get large => 'Velik';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Žanri';
  }

  @override
  String get views => 'Pogledi';

  @override
  String get albums => 'Albumi';

  @override
  String get albumArtists => 'Izvajalci albuma';

  @override
  String get artists => 'Izvajalci';

  @override
  String get bookmarks => 'Zaznamki';

  @override
  String get noSavedBookmarks => 'Za ta naslov še ni shranjenih zaznamkov.';

  @override
  String get openBook => 'Odpri knjigo';

  @override
  String get chapter => 'poglavje';

  @override
  String get page => 'Stran';

  @override
  String get bookmark => 'Zaznamek';

  @override
  String get justNow => 'Pravkar';

  @override
  String minutesAgo(int count) {
    return 'pred $count min';
  }

  @override
  String hoursAgo(int count) {
    return 'pred $count h';
  }

  @override
  String daysAgo(int count) {
    return 'pred $count d';
  }

  @override
  String get discoverySubjects => 'Predmeti odkrivanja';

  @override
  String get pickDiscoverySubjects =>
      'Izberite, katere vsebinske vire želite prikazati v Odkrivanju.';

  @override
  String get apply => 'Uporabi';

  @override
  String get openLink => 'Odprite povezavo';

  @override
  String get scanWithYourPhone => 'Skenirajte s telefonom';

  @override
  String get audiobookGenres => 'Zvrsti zvočnih knjig';

  @override
  String get pickAudiobookGenres =>
      'Izberite, katere zvrsti želite prikazati v Odkrivanju zvočnih knjig.';

  @override
  String get discoverAudiobooks => 'Odkrijte zvočne knjige';

  @override
  String get librivoxDescription =>
      'Priljubljeni naslovi javne domene LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count naslovov';
  }

  @override
  String get scrollLeft => 'Pomaknite se levo';

  @override
  String get scrollRight => 'Pomaknite se desno';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Te zvrsti trenutno ni bilo mogoče naložiti.';

  @override
  String get continueReading => 'Nadaljujte z branjem';

  @override
  String get savedHighlights => 'Shranjeni poudarki';

  @override
  String get continueListening => 'Nadaljujte s poslušanjem';

  @override
  String get listen => 'poslušaj';

  @override
  String get resume => 'Nadaljuj';

  @override
  String get failedToLoadLibrary => 'Nalaganje knjižnice ni uspelo';

  @override
  String get popularNow => 'Priljubljeno zdaj';

  @override
  String get savedForLater => 'Shranjeno za pozneje';

  @override
  String get topListens => 'Najboljše poslušanje';

  @override
  String get unreadDiscoveries => 'Neprebrana odkritja';

  @override
  String get pickUpAgain => 'Poberi znova';

  @override
  String get bookHighlightsDescription =>
      'Vaše knjige z vrhunci, priljubljenimi ali napredkom pri branju.';

  @override
  String get handPickedFromLibrary => 'Ročno izbrano iz vaše knjižnice.';

  @override
  String get handPickedFromListeningQueue =>
      'Ročno izbrano iz vaše čakalne vrste za poslušanje.';

  @override
  String get booksWithHighlights =>
      'Knjige z vrhunci, priljubljenimi ali napredkom pri branju.';

  @override
  String get jumpBackNarration =>
      'Skočite nazaj v pripoved, ne da bi iskali svoje mesto.';

  @override
  String get unreadBooksReady =>
      'Neprebrane knjige pripravljene za naslednjo tiho uro.';

  @override
  String get quickAccessFavorites =>
      'Hiter dostop do knjig, h katerim se vedno znova vračate.';

  @override
  String get searchAudiobooks => 'Iskanje zvočnih knjig';

  @override
  String get searchYourLibrary => 'Poiščite svojo knjižnico';

  @override
  String get pickUpStory => 'Nadaljujte zgodbo tam, kjer ste jo končali';

  @override
  String get savedPlacesChapters =>
      'Vaša shranjena mesta in nedokončana poglavja';

  @override
  String authorsCount(int count) {
    return '$count avtorjev';
  }

  @override
  String genresCount(int count) {
    return '$count žanrov';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent % dokončano';
  }

  @override
  String get readyWhenYouAre => 'Pripravljeni, ko ste';

  @override
  String get details => 'Podrobnosti';

  @override
  String get listeningRoom => 'Soba za poslušanje';

  @override
  String get bookmarksAndProgress => 'Zaznamki in napredek';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count naslovov, urejenih za brskanje s poudarkom na branju.';
  }

  @override
  String get titles => 'Naslovi';

  @override
  String get allTitles => 'Vsi naslovi';

  @override
  String get authors => 'Avtorji';

  @override
  String get browseByAuthor => 'Brskaj po avtorju';

  @override
  String get browseByGenre => 'Brskanje po zvrsti';

  @override
  String get discover => 'Odkrij';

  @override
  String get trendingTitlesOpenLibrary =>
      'Priljubljeni naslovi po temah iz Open Library.';

  @override
  String get noBookmarkedItems => 'Zaznamkov še ni';

  @override
  String get nothingMatchesSection =>
      'Nič se še ne ujema s tem razdelkom. Poskusite z drugim zavihkom ali se vrnite, ko se sinhronizacija knjižnice konča.';

  @override
  String noLabelFound(String label) {
    return 'Ni rezultatov: $label';
  }

  @override
  String get folder => 'Mapa';

  @override
  String get filters => 'Filtri';

  @override
  String get readingStatus => 'Stanje branja';

  @override
  String get playedStatus => 'Igrano stanje';

  @override
  String get readStatus => 'Preberi';

  @override
  String get watched => 'Ogledano';

  @override
  String get unwatched => 'Neogledano';

  @override
  String get seriesStatus => 'Stanje serije';

  @override
  String get allLibraries => 'Vse knjižnice';

  @override
  String get books => 'knjige';

  @override
  String get latestBooks => 'Najnovejše knjige';

  @override
  String get latestAudiobooks => 'Najnovejše zvočne knjige';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count knjig',
      few: '$count knjige',
      two: '$count knjigi',
      one: '1 knjiga',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Knjiga';

  @override
  String get bookFormatAudiobook => 'Zvočna knjiga';

  @override
  String bookPercentRead(int percent) {
    return '$percent % prebrano';
  }

  @override
  String bookTimeLeft(String time) {
    return 'še $time';
  }

  @override
  String get bookHeroRead => 'Beri';

  @override
  String get bookHeroListen => 'Poslušaj';

  @override
  String get author => 'Avtor';

  @override
  String get unknownAuthor => 'Neznani avtor';

  @override
  String get uncategorized => 'Nekategorizirano';

  @override
  String get overview => 'Pregled';

  @override
  String get noLibrivoxDescription =>
      'LibriVox še ni zagotovil opisa za ta naslov.';

  @override
  String get readers => 'Bralci';

  @override
  String get openLinks => 'Odprite povezave';

  @override
  String get librivoxPage => 'Stran LibriVox';

  @override
  String get internetArchive => 'Internetni arhiv';

  @override
  String get rssFeed => 'Vir RSS';

  @override
  String get downloadZip => 'Prenesite Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count razdelkov';
  }

  @override
  String get noOpenLibraryOverview =>
      'Za ta naslov v Open Library še ni na voljo pregleda.';

  @override
  String get subjects => 'Predmeti';

  @override
  String get all => 'Vse';

  @override
  String booksCount(int count) {
    return '$count knjig';
  }

  @override
  String get couldNotLoadSubject => 'Te teme trenutno ni bilo mogoče naložiti.';

  @override
  String get audiobookDetails => 'Podrobnosti zvočne knjige';

  @override
  String authorsCountTitle(int count) {
    return '$count avtorjev';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zvočnih knjig',
      few: '$count zvočne knjige',
      two: '$count zvočni knjigi',
      one: '1 zvočna knjiga',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Seznam skladb';

  @override
  String get itemListPlaceholder => 'Tukaj se prikaže seznam predmetov';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Izbriši';

  @override
  String get save => 'Shrani';

  @override
  String get moreLikeThis => 'Več podobnih';

  @override
  String get castAndCrew => 'Igralci in ekipa';

  @override
  String get collection => 'Zbirka';

  @override
  String get episodes => 'Epizode';

  @override
  String get seasons => 'Sezone';

  @override
  String get chapters => 'Poglavja';

  @override
  String get features => 'Lastnosti';

  @override
  String get movies => 'Filmi';

  @override
  String get musicVideos => 'Glasbeni videi';

  @override
  String get series => 'Serije';

  @override
  String get other => 'drugo';

  @override
  String get discography => 'Diskografija';

  @override
  String get similarArtists => 'Podobni izvajalci';

  @override
  String get tableOfContents => 'Kazalo';

  @override
  String get tracklist => 'Seznam skladb';

  @override
  String discNumber(int number) {
    return 'Disk $number';
  }

  @override
  String get biography => 'Biografija';

  @override
  String get authorDetails => 'Podrobnosti avtorja';

  @override
  String get noOverviewAvailable => 'Za ta naslov še ni na voljo pregleda.';

  @override
  String get noBiographyAvailable => 'Za tega avtorja ni na voljo biografije.';

  @override
  String get noBooksFound => 'Za tega avtorja ni bilo najdenih knjig.';

  @override
  String get unableToLoadAuthorDetails =>
      'Podatkov o avtorju trenutno ni mogoče naložiti.';

  @override
  String firstPublished(int year) {
    return 'Prva izdaja $year';
  }

  @override
  String published(int year) {
    return 'Izdano $year';
  }

  @override
  String get publicationDateUnknown => 'Datum objave neznan';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sezon',
      few: '$count sezone',
      two: '$count sezoni',
      one: '1 sezona',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Konec ob $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Elementi';

  @override
  String get extras => 'Dodatki';

  @override
  String get behindTheScenes => 'Izza kulis';

  @override
  String get deletedScenes => 'Izbrisani prizori';

  @override
  String get featurettes => 'Kratki dokumentarci';

  @override
  String get interviews => 'Intervjuji';

  @override
  String get scenes => 'Prizori';

  @override
  String get shorts => 'Kratki filmi';

  @override
  String timeRemaining(String time) {
    return 'še $time';
  }

  @override
  String endsIn(String time) {
    return 'Konec čez $time';
  }

  @override
  String get view => 'Pogled';

  @override
  String get resumeReading => 'Nadaljujte z branjem';

  @override
  String get read => 'Preberi';

  @override
  String resumeFrom(String position) {
    return 'Nadaljuj od $position';
  }

  @override
  String get startOver => 'Začni znova';

  @override
  String get restart => 'Znova zaženite';

  @override
  String get readOffline => 'Preberite brez povezave';

  @override
  String get playOffline => 'Igrajte brez povezave';

  @override
  String get audio => 'Avdio';

  @override
  String get subtitles => 'Podnapisi';

  @override
  String get version => 'Različica';

  @override
  String get cast => 'Predvajaj v napravi';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Napovednik';

  @override
  String get finished => 'Končano';

  @override
  String get unread => 'Neprebrano';

  @override
  String get favorited => 'Med priljubljene';

  @override
  String get favorite => 'Najljubša';

  @override
  String get playlist => 'Seznam predvajanja';

  @override
  String get downloaded => 'Preneseno';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Prenesi vse';

  @override
  String get download => 'Prenos';

  @override
  String get deleteDownloaded => 'Izbriši preneseno';

  @override
  String get goToSeries => 'Pojdite na Serije';

  @override
  String get editMetadata => 'Uredi metapodatke';

  @override
  String get less => 'Manj';

  @override
  String get more => 'več';

  @override
  String get deleteItem => 'Izbriši predmet';

  @override
  String get deletePlaylist => 'Izbriši seznam predvajanja';

  @override
  String get deletePlaylistMessage =>
      'Želite ta seznam predvajanja izbrisati iz strežnika?';

  @override
  String get deleteItemMessage => 'Želite izbrisati ta element iz strežnika?';

  @override
  String get failedToDeletePlaylist =>
      'Seznama predvajanja ni bilo mogoče izbrisati';

  @override
  String get failedToDeleteItem => 'Elementa ni bilo mogoče izbrisati';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Preimenuj seznam predvajanja';

  @override
  String get playlistName => 'Ime seznama predvajanja';

  @override
  String get deleteDownloadedAlbum => 'Izbriši preneseni album';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Ali želite izbrisati prenesene skladbe za »$title«?';
  }

  @override
  String get downloadedTracksDeleted => 'Prenesene skladbe izbrisane';

  @override
  String get downloadedTracksDeleteFailed =>
      'Nekaterih prenesenih skladb ni bilo mogoče izbrisati';

  @override
  String get noTracksLoaded => 'Ni naloženih skladb';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Ni naloženih elementov: $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Prenašanje $title ($count elementov)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Ali ste prepričani, da želite izbrisati »$name« s strežnika? Tega dejanja ni mogoče razveljaviti.';
  }

  @override
  String get itemDeleted => 'Element izbrisan';

  @override
  String get noPlayableTrailerFound => 'Najden ni bil predvajan napovednik.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Nepodprta oblika knjige: .$extension';
  }

  @override
  String get audioTrack => 'Zvočni posnetek';

  @override
  String get subtitleTrack => 'Skladba s podnapisi';

  @override
  String get none => 'Brez';

  @override
  String get downloadSubtitlesLabel => 'Prenesi podnapise ...';

  @override
  String get searchOpenSubtitlesPlugin => 'Iščite z vtičnikom OpenSubtitles';

  @override
  String get downloadSubtitles => 'Prenesi podnapise';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Izbrani podnaslov je neveljaven.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Podnapisi preneseni in izbrani: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Podnaslov prenesen. Morda bo trajalo nekaj trenutkov, da se prikaže, medtem ko Jellyfin osveži element.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Za jezik $language ni najdenih oddaljenih podnapisov.';
  }

  @override
  String get selectVersion => 'Izberite različico';

  @override
  String versionNumber(int number) {
    return 'Različica $number';
  }

  @override
  String get downloadAllQuality => 'Prenesite vse — kakovost';

  @override
  String get downloadQuality => 'Kakovost prenosa';

  @override
  String get originalFileNoReencoding =>
      'Izvirna datoteka, brez ponovnega kodiranja';

  @override
  String get originalFilesNoReencoding =>
      'Izvirne datoteke, brez ponovnega kodiranja';

  @override
  String get noEpisodesLoaded => 'Ni naloženih epizod';

  @override
  String downloadingItem(String name, String quality) {
    return 'Prenašanje $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Izbriši prenesene datoteke';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Ali želite izbrisati lokalne datoteke za $typeLabel?\n\nS tem boste sprostili prostor v shrambi. Pozneje jih lahko znova prenesete.';
  }

  @override
  String get downloadedFilesDeleted => 'Prenesene datoteke izbrisane';

  @override
  String get failedToDeleteFiles => 'Brisanje datotek ni uspelo';

  @override
  String get deleteFiles => 'Izbriši datoteke';

  @override
  String get director => 'DIREKTOR';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'REŽISERJI';

  @override
  String get writer => 'SCENARIST';

  @override
  String get writers => 'SCENARISTI';

  @override
  String get studio => 'GARSONJERA';

  @override
  String studioMoreCount(int count) {
    return '+$count več';
  }

  @override
  String totalEpisodes(int count) {
    return '$count epizod';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Epizoda $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Poglavje $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skladb',
      few: '$count skladbe',
      two: '$count skladbi',
      one: '1 skladba',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poglavij',
      few: '$count poglavja',
      two: '$count poglavji',
      one: '1 poglavje',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Rojstvo $date';
  }

  @override
  String died(String date) {
    return 'Smrt $date';
  }

  @override
  String age(int age) {
    return 'Starost $age';
  }

  @override
  String get showLess => 'Pokaži manj';

  @override
  String get readMore => 'Preberi več';

  @override
  String get shuffle => 'Naključno';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Naključno predvajaj vso glasbo';

  @override
  String get carSignInPrompt => 'Prijavite se v Moon TV na telefonu';

  @override
  String get carServerUnreachable => 'Strežnik ni dosegljiv';

  @override
  String downloadsCount(int count) {
    return '$count prenosov';
  }

  @override
  String get perfectMatch => 'Popolno ujemanje';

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
    return 'Dejanje oddaljenih podnapisov ($action) za tega uporabnika zahteva dovoljenje Jellyfin za upravljanje podnapisov.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Dejanje za podnapise ($action) ni uspelo: tega videoposnetka ni bilo mogoče najti.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Dejanje oddaljenih podnapisov ($action) ni uspelo: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Dejanje za podnapise ($action) trenutno ni uspelo. Poskusite znova čez trenutek.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Dejanja $action za oddaljene podnapise ni bilo mogoče izvesti.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'vse prenesene epizode za »$name«';
  }

  @override
  String get deleteSeasonFiles => 'vse prenesene epizode v tej sezoni';

  @override
  String get stillWatching => 'Še gledate?';

  @override
  String get unableToLoadTrailerStream =>
      'Ni mogoče naložiti toka napovednika.';

  @override
  String get trailerTimedOut =>
      'Časovna omejitev napovednika med nalaganjem je potekla.';

  @override
  String get playbackFailedForTrailer =>
      'Predvajanje tega napovednika ni uspelo.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Predvajanje med predvajanjem brez povezave ni na voljo.';

  @override
  String castActionFailed(String label, String error) {
    return 'Dejanje $label ni uspelo: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Glasnosti predvajanja na napravi ni bilo mogoče nastaviti: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Upravljanje $label';
  }

  @override
  String get deviceVolume => 'Glasnost naprave';

  @override
  String get unavailable => 'Ni na voljo';

  @override
  String get syncPosition => 'Položaj sinhronizacije';

  @override
  String stopCast(String label) {
    return 'Ustavi $label';
  }

  @override
  String get queueIsEmpty => 'Čakalna vrsta je prazna';

  @override
  String trackNumber(int number) {
    return 'Skladba $number';
  }

  @override
  String get remotePlayback => 'Oddaljeno predvajanje';

  @override
  String get castingToGoogleCast => 'Predvajanje v Google Cast';

  @override
  String get castingViaAirPlay => 'Predvajanje prek AirPlay';

  @override
  String get castingViaDlna => 'Predvajanje prek DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekund';
  }

  @override
  String get longPressToUnlock => 'Dolgo pritisnite za odklepanje';

  @override
  String get off => 'Izklopljeno';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Avto';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mb/s';
  }

  @override
  String get bitrateOverride => 'Preglasitev bitne hitrosti';

  @override
  String get audioDelay => 'Zakasnitev zvoka';

  @override
  String delayMinusMs(int value) {
    return '-$value ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value ms';
  }

  @override
  String get subtitleDelay => 'Zakasnitev podnapisov';

  @override
  String get reset => 'Ponastavi';

  @override
  String get playbackInformation => 'Informacije o predvajanju';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Predvajanje';

  @override
  String get playMethod => 'Igralna metoda';

  @override
  String get directPlay => 'Neposredno predvajanje';

  @override
  String get transcoding => 'Prekodiranje';

  @override
  String get transcodeReasons => 'Razlogi za prekodiranje';

  @override
  String get player => 'Predvajalnik';

  @override
  String get container => 'Posoda';

  @override
  String get bitrate => 'Bitna hitrost';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Resolucija';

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
  String get videoBitrate => 'Bitna hitrost videa';

  @override
  String get track => 'Skladba';

  @override
  String get channels => 'Kanali';

  @override
  String get audioBitrate => 'Zvočna bitna hitrost';

  @override
  String get sampleRate => 'Stopnja vzorčenja';

  @override
  String get format => 'Oblika';

  @override
  String get type => 'Vrsta';

  @override
  String get external => 'Zunanji';

  @override
  String get embedded => 'Vdelano';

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
    return 'Napaka seje $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Podrobnosti knjige ni bilo mogoče naložiti: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Upodabljanje EPUB v aplikaciji še ni na voljo na tej platformi.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Te oblike (.$extension) še ni mogoče prikazati v aplikaciji.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Vdelano upodabljanje dokumentov na tej platformi ni na voljo.';

  @override
  String get couldNotOpenExternalViewer =>
      'Zunanjega pregledovalnika ni bilo mogoče odpreti.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Bralnika v aplikaciji ni bilo mogoče odpreti: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Zaznamek je na mestu $label že shranjen.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Zaznamek dodan: $label';
  }

  @override
  String get noBookmarksYet =>
      'Zaznamkov še ni.\nMed branjem tapnite ikono zaznamka, da shranite svoj položaj.';

  @override
  String get noTableOfContentsAvailable => 'Kazalo ni na voljo';

  @override
  String pageLabel(int number) {
    return 'Stran $number';
  }

  @override
  String get position => 'Položaj';

  @override
  String get bookReader => 'Bralec knjig';

  @override
  String formatExtension(String extension) {
    return 'Oblika: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent % prebrano';
  }

  @override
  String get updating => 'Posodabljanje ...';

  @override
  String get markUnread => 'Označi neprebrano';

  @override
  String get markAsRead => 'Označi kot prebrano';

  @override
  String get reloadReader => 'Ponovno naloži bralnik';

  @override
  String get noPagesFound => 'Ni najdenih strani.';

  @override
  String get failedToDecodePageImage => 'Dekodiranje slike strani ni uspelo.';

  @override
  String resetZoom(String zoom) {
    return 'Ponastavi povečavo (${zoom}x)';
  }

  @override
  String get singlePage => 'Ena stran';

  @override
  String get twoPageSpread => 'Dvostranski razpon';

  @override
  String get addBookmark => 'Dodaj zaznamek';

  @override
  String get bookmarksEllipsis => 'Zaznamki ...';

  @override
  String get markedAsRead => 'Označeno kot prebrano';

  @override
  String get markedAsUnread => 'Označeno kot neprebrano';

  @override
  String failedToUpdateReadState(String error) {
    return 'Stanja branja ni bilo mogoče posodobiti: $error';
  }

  @override
  String get themeSystem => 'Tema: Sistem';

  @override
  String get themeLight => 'Tema: Svetloba';

  @override
  String get themeDark => 'Tema: temno';

  @override
  String get themeSepia => 'Tema: Sepia';

  @override
  String get invertColorsFixedLayout => 'Obrni barve (fiksna postavitev)';

  @override
  String get invertColorsPdf => 'Obrni barve (PDF)';

  @override
  String get preparingInAppReader => 'Priprava bralnika v aplikaciji ...';

  @override
  String get pdfDataNotAvailable => 'Podatki PDF niso na voljo.';

  @override
  String get readerFallbackModeActive => 'Nadomestni način bralnika je aktiven';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Ta platforma ne podpira vgrajenega pogona za dokumente za datoteke $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Uporabite Reload Reader po preklopu na podprto ciljno platformo (Android, iOS, macOS).';

  @override
  String get openExternally => 'Odprto navzven';

  @override
  String get noEpubChaptersFound => 'Ni poglavij EPUB.';

  @override
  String get readerNotReady => 'Bralec ni pripravljen.';

  @override
  String get seriesRecordings => 'Posnetki serije';

  @override
  String get now => 'zdaj';

  @override
  String get sports => 'Šport';

  @override
  String get news => 'Novice';

  @override
  String get kids => 'Otroci';

  @override
  String get premiere => 'Premiera';

  @override
  String get guideTimeline => 'Vodnik Časovnica';

  @override
  String failedToLoadGuide(String error) {
    return 'Sporeda ni bilo mogoče naložiti: $error';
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
  String get noChannelsFound => 'Ni kanalov';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'V ŽIVO';

  @override
  String guideNextProgram(String time, String title) {
    return 'Sledi: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'še $minutes min';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'še $hours h';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'še $hours h $minutes min';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels =>
      'Odstranjeno iz priljubljenih kanalov';

  @override
  String get addedToFavoriteChannels => 'Dodano med priljubljene kanale';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Priljubljenega kanala ni bilo mogoče posodobiti';

  @override
  String get unfavoriteChannel => 'Nepriljubljeni kanal';

  @override
  String get favoriteChannel => 'Najljubši kanal';

  @override
  String get record => 'Snemaj';

  @override
  String get cancelRecordingAction => 'Prekliči snemanje';

  @override
  String get programSetToRecord => 'Snemanje oddaje je načrtovano';

  @override
  String get recordingCancelled => 'Snemanje preklicano';

  @override
  String get unableToCreateRecording => 'Posnetka ni mogoče ustvariti';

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
  String get watch => 'Glej';

  @override
  String get close => 'Zapri';

  @override
  String failedToPlayChannel(String name) {
    return 'Predvajanje $name ni uspelo';
  }

  @override
  String get failedToLoadRecordings => 'Nalaganje posnetkov ni uspelo';

  @override
  String get scheduledInNext24Hours => 'Načrtovano v naslednjih 24 urah';

  @override
  String get recentRecordings => 'Nedavni posnetki';

  @override
  String get tvSeries => 'TV serija';

  @override
  String get failedToLoadSchedule => 'Razporeda ni bilo mogoče naložiti';

  @override
  String get noScheduledRecordings => 'Ni predvidenih snemanj';

  @override
  String get cancelRecording => 'Preklic snemanja?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Ali želite preklicati načrtovano snemanje »$name«?';
  }

  @override
  String get no => 'Ne';

  @override
  String get yesCancel => 'Da, Prekliči';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Snemanja ni bilo mogoče preklicati';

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
      'Posnetkov serije ni bilo mogoče naložiti';

  @override
  String get noSeriesRecordings => 'Ni posnetkov serije';

  @override
  String get cancelSeriesRecording => 'Prekliči snemanje serije';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Želite preklicati snemanje serije?';

  @override
  String stopRecordingName(String name) {
    return 'Ali želite ustaviti snemanje »$name«?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Snemanja serije ni bilo mogoče preklicati';

  @override
  String get searchThisLibrary => 'Išči v tej knjižnici ...';

  @override
  String get searchEllipsis => 'Iskanje ...';

  @override
  String noResultsForQuery(String query) {
    return 'Ni rezultatov za »$query«';
  }

  @override
  String searchFailedError(String error) {
    return 'Iskanje ni uspelo: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Vrsta računa za „Odkrij“';

  @override
  String get jellyfinAccount => 'Račun strežnika';

  @override
  String get localAccount => 'Lokalno';

  @override
  String get savedMedia => 'Shranjeni mediji';

  @override
  String get tvShows => 'TV oddaje';

  @override
  String get music => 'Glasba';

  @override
  String get musicAlbums => 'Glasbeni albumi';

  @override
  String get noMediaInFilter => 'V tem filtru ni medijev';

  @override
  String get noDownloadedMediaYet => 'Prenesenih medijev še ni';

  @override
  String get browseLibrary => 'Brskanje po knjižnici';

  @override
  String get deleteDownload => 'Izbriši prenos';

  @override
  String removeItemAndFiles(String name) {
    return 'Ali želite odstraniti »$name« in pripadajoče datoteke?';
  }

  @override
  String tracksCount(int count) {
    return '$count skladb';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Predvajaj album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Albuma ni bilo mogoče naložiti: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Za album $name ni najdenih prenesenih skladb.';
  }

  @override
  String get season => 'Sezona';

  @override
  String get errorLoadingEpisodes => 'Napaka pri nalaganju epizod';

  @override
  String get noDownloadedEpisodes => 'Ni prenesenih epizod';

  @override
  String get deleteEpisode => 'Izbriši epizodo';

  @override
  String removeName(String name) {
    return 'Ali želite odstraniti »$name«?';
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
    return 'Epizoda $number';
  }

  @override
  String get seriesNotFound => 'Serije ni mogoče najti';

  @override
  String get errorLoadingSeries => 'Napaka pri nalaganju serije';

  @override
  String get downloadedEpisodes => 'Prenesene epizode';

  @override
  String seasonNumber(int number) {
    return 'Sezona $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Posebne ponudbe';

  @override
  String get deleteSeason => 'Izbriši sezono';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Ali želite izbrisati vse prenesene epizode v $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizod',
      few: '$count epizode',
      two: '$count epizodi',
      one: '1 epizoda',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Upravljanje shranjevanja';

  @override
  String get storageBreakdown => 'Razčlenitev shranjevanja';

  @override
  String get downloadedItems => 'Preneseni predmeti';

  @override
  String get deleteAllDownloads => 'Izbriši vse prenose';

  @override
  String get deleteAllDownloadsWarning =>
      'S tem boste odstranili vse prenesene medijske datoteke in tega ni mogoče razveljaviti.';

  @override
  String get deleteAll => 'Izbriši vse';

  @override
  String get deleteSelected => 'Izbriši izbrano';

  @override
  String deleteSelectedCount(int count) {
    return 'Ali želite izbrisati $count prenesenih elementov?';
  }

  @override
  String get musicAndAudiobooks => 'Glasba in zvočne knjige';

  @override
  String get images => 'Slike';

  @override
  String get database => 'Baza podatkov';

  @override
  String ofStorageLimit(String limit) {
    return 'od omejitve $limit';
  }

  @override
  String get settings => 'nastavitve';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Preverjanje pristnosti';

  @override
  String get autoLoginServerManagement =>
      'Samodejna prijava, upravljanje strežnika';

  @override
  String get pinCode => 'koda PIN';

  @override
  String get setUpPinCodeProtection => 'Nastavite zaščito s PIN kodo';

  @override
  String get parentalControls => 'Starševski nadzor';

  @override
  String get contentRatingRestrictions => 'Omejitve ocenjevanja vsebine';

  @override
  String get bitRateResolutionBehavior =>
      'Bitna hitrost, ločljivost, obnašanje';

  @override
  String get languageSizeAppearance => 'Jezik, velikost, videz';

  @override
  String get qualityStorage => 'Kakovost, skladiščenje';

  @override
  String get serverSyncAndPluginStatus =>
      'Sinhronizacija strežnika in status vtičnika';

  @override
  String get mediaRequestIntegration => 'Integracija medijske zahteve';

  @override
  String get switchServer => 'Zamenjaj strežnik';

  @override
  String get signOut => 'Odjava';

  @override
  String get versionLicenses => 'Različica, licence';

  @override
  String get account => 'Račun';

  @override
  String get signInAndSecurity => 'Prijava in varnost';

  @override
  String get administration => 'Administracija';

  @override
  String get serverSettingsUsersLibraries =>
      'Nastavitve strežnika, uporabniki, knjižnice';

  @override
  String get customization => 'Prilagajanje';

  @override
  String get themeAndLayout => 'Tema in postavitev';

  @override
  String get videoAndSubtitles => 'Video in podnapisi';

  @override
  String get integrations => 'Integracije';

  @override
  String get pluginAndRequests => 'Vtičnik in zahteve';

  @override
  String get customizeAccountPlaybackInterface =>
      'Prilagodite račun, predvajanje in vedenje vmesnika';

  @override
  String optionsCount(int count) {
    return '$count možnosti';
  }

  @override
  String get themeAndAppearance => 'Tema in videz';

  @override
  String get focusBorderColor => 'Barva obrobe fokusa';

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
  String get watchedIndicators => 'Gledani kazalniki';

  @override
  String get always => 'Vedno';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Skrij neogledano';

  @override
  String get episodesOnly => 'Samo epizode';

  @override
  String get never => 'Nikoli';

  @override
  String get focusExpansionAnimation => 'Animacija za razširitev fokusa';

  @override
  String get desktopUiScale => 'Lestvica uporabniškega vmesnika namizja';

  @override
  String get scaleFocusedCards =>
      'Prilagodite fokusirane ali lebdeče kartice in ploščice';

  @override
  String get backgroundBackdrops => 'Ozadja za ozadje';

  @override
  String get showBackdropImages => 'Pokaži slike ozadja za vsebino';

  @override
  String get seriesThumbnails => 'Sličice serije';

  @override
  String get seriesThumbnailsDescription =>
      'Samo epizode: uporabite sliko serije, ki se ujema z vsako vrsto slike vrstice';

  @override
  String get homeRowInfoOverlay => 'Prekrivanje informacij domače vrstice';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Pokaži naslov in metapodatke med brskanjem po domačih vrsticah';

  @override
  String get clockDisplay => 'Zaslon ure';

  @override
  String get inMenus => 'V menijih';

  @override
  String get inVideo => 'V videu';

  @override
  String get seasonalEffects => 'Sezonski učinki';

  @override
  String get seasonalEffectsDescription =>
      'Vizualni učinki in sezonski okraski';

  @override
  String get snow => 'sneg';

  @override
  String get fireworks => 'Ognjemet';

  @override
  String get confetti => 'Konfeti';

  @override
  String get fallingLeaves => 'Padajoče listje';

  @override
  String get themeMusic => 'Tematska glasba';

  @override
  String get playThemeMusicOnDetailPages =>
      'Predvajajte tematsko glasbo na straneh s podrobnostmi';

  @override
  String get themeMusicVolume => 'Glasnost tematske glasbe';

  @override
  String get themeMusicSettingsSubtitle =>
      'Strani s podrobnostmi, vrstice na domači strani in glasnost';

  @override
  String percentValue(int value) {
    return '$value %';
  }

  @override
  String get themeMusicOnHomeRows => 'Tematska glasba na Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Igrajte med brskanjem po začetnem zaslonu';

  @override
  String get loopThemeMusic => 'Ponavljaj tematsko glasbo';

  @override
  String get loopThemeMusicSubtitle =>
      'Skladbo predvajaj v zanki namesto enkrat';

  @override
  String get detailsBackgroundBlur => 'Zameglitev ozadja podrobnosti';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '$value px';
  }

  @override
  String get browsingBackgroundBlur => 'Brskanje po zameglitvi ozadja';

  @override
  String get maxStreamingBitrate => 'Največja bitna hitrost pretakanja';

  @override
  String get maxResolution => 'Največja ločljivost';

  @override
  String get playerZoomMode => 'Način povečave predvajalnika';

  @override
  String get settingsScrollWheelAction => 'Kolesce miške';

  @override
  String get settingsScrollWheelActionDescription =>
      'Izberite, kaj se zgodi ob drsenju s kolescem miške nad videom med predvajanjem.';

  @override
  String get scrollWheelActionOff => 'Izklopljeno';

  @override
  String get scrollWheelActionSeek => 'Iskanje (naprej/nazaj)';

  @override
  String get scrollWheelActionVolume => 'Glasnost';

  @override
  String get playerTooltipVolume => 'Glasnost';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Samodejno obrezovanje';

  @override
  String get stretch => 'Raztegni';

  @override
  String get refreshRateSwitching => 'Preklop hitrosti osveževanja';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Lestvica na TV';

  @override
  String get scaleOnDevice => 'Merilo na napravi';

  @override
  String get trickPlay => 'Igra trikov';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Pri iskanju prikaži predogled sličic';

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
  String get showDescriptionOnPause => 'Prikaži opis ob premoru';

  @override
  String get dimVideoShowOverview =>
      'Zatemni videoposnetek in prikaži besedilo pregleda med začasno ustavitvijo';

  @override
  String get osdLockButton => 'Gumb za zaklepanje OSD';

  @override
  String get osdLockButtonDescription =>
      'Prikaži gumb za zaklepanje, ki blokira vnos na dotik, dokler ga ne pritisnete dolgo';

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
  String get audioBehavior => 'Zvočno vedenje';

  @override
  String get directStream => 'Neposredni tok';

  @override
  String get downmixToStereo => 'Pretvori v stereo';

  @override
  String get defaultAudioLanguage => 'Privzeti jezik zvoka';

  @override
  String get fallbackAudioLanguage => 'Nadomestni jezik zvoka';

  @override
  String get preferDefaultAudioTrack =>
      'Prednostno uporabi privzeto zvočno sled';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Prednostno uporabi izvirno zvočno sled namesto lokalizirane sinhronizacije.';

  @override
  String get preferAudioDescription =>
      'Prednostno uporabi sledi z zvočnim opisom';

  @override
  String get preferAudioDescriptionDescription =>
      'Prednostno uporabi sledi z zvočnim opisom namesto običajnih sledi.';

  @override
  String get transcodingAudio => 'Prekodiranje (zvok)';

  @override
  String get directStreamRemux => 'Neposredni pretok (remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Prekodiranje (bitna hitrost ali ločljivost)';

  @override
  String get transcodingVideoAndAudio => 'Prekodiranje (video in zvok)';

  @override
  String get transcodingVideo => 'Prekodiranje (video)';

  @override
  String get autoServerDefault => 'Samodejno (privzeto za strežnik)';

  @override
  String get english => 'angleščina';

  @override
  String get spanish => 'španščina';

  @override
  String get french => 'francosko';

  @override
  String get german => 'nemški';

  @override
  String get italian => 'italijanščina';

  @override
  String get portuguese => 'portugalščina';

  @override
  String get japanese => 'japonska';

  @override
  String get korean => 'korejščina';

  @override
  String get chinese => 'kitajski';

  @override
  String get russian => 'ruski';

  @override
  String get arabic => 'arabščina';

  @override
  String get hindi => 'Hindijščina';

  @override
  String get dutch => 'nizozemščina';

  @override
  String get swedish => 'švedščina';

  @override
  String get norwegian => 'norveški';

  @override
  String get danish => 'danščina';

  @override
  String get finnish => 'finščina';

  @override
  String get polish => 'poljski';

  @override
  String get ac3Passthrough => 'Prehod AC3';

  @override
  String get dtsPassthrough => 'Prehod DTS';

  @override
  String get trueHdSupport => 'Podpora za TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS zvok samo v AVR; zahteva podporo za sprejemnik in izvorno sled DTS';

  @override
  String get settingsAudioFallbackCodec => 'Nadomestni zvočni kodek';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Izberite ciljno obliko za prekodiranje večkanalnega zvoka, kadar izvornega pretoka ni mogoče predvajati neposredno ali posredovati naprej.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Samodejno zaznaj\n(priporočeno)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(privzeto)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(samo stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(učinkovit)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(brez izgub)';

  @override
  String get settingsMaxAudioChannels => 'Največje število zvočnih kanalov';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Nastavite največje število kanalov vaše zvočne postavitve. Zvok z več kanali bo zmiksan ali pretvorjen, da bo ustrezal.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Samodejno zaznaj\n(privzeto za strojno opremo)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Kvadrofonija';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (napredno)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough kodekov';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Omogočite samo oblike, ki jih podpira vaš AVR ali naprava HDMI.';

  @override
  String get settingsAudioEac3Passthrough => 'Passthrough EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'Passthrough DTS Core';

  @override
  String get settingsAudioDtsHdPassthrough => 'Passthrough DTS-HD MA';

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
  String get settingsAudioTrueHdPassthrough => 'Passthrough TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'Zaznane zvočne zmožnosti';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Posnetek zmožnosti med izvajanjem še ni na voljo.';

  @override
  String get settingsAudioRouteLabel => 'Pot';

  @override
  String get settingsAudioDecodeLabel => 'Dekodiranje';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'Pot za zvok HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Zvočnik';

  @override
  String get settingsAudioRouteHeadphones => 'Slušalke';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kan. PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Diagnostika';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Raven videa';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Obseg videa';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Kodek podnapisov';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Dovoljeni zvočni kodeki';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'Zvočni kodeki HLS MPEG-TS';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'Zvočni kodeki HLS fMP4';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'passthrough audio-spdif';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute => 'Aktivna zvočna pot';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Podpora za zvok HD na poti';

  @override
  String get nightMode => 'Nočni način';

  @override
  String get compressDynamicRange => 'Stisnite dinamični razpon';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'Napredni mpv';

  @override
  String get enableCustomMpvConf => 'Omogoči Custom mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Uporabite uporabniško določen mpv.conf pred začetkom predvajanja';

  @override
  String get unsafeAdvancedMpvOptions => 'Nevarne napredne mpv možnosti';

  @override
  String get unsafeMpvOptionsDescription =>
      'Dovolite širši nabor možnosti mpv. Lahko prekine vedenje predvajanja.';

  @override
  String get hardwareDecoding => 'Strojno dekodiranje';

  @override
  String get hardwareDecodingSubtitle =>
      'Lahko izboljša delovanje, vendar lahko povzroči težave pri predvajanju v nekaterih napravah.';

  @override
  String get nextUpAndQueuing => 'Naprej in čakalna vrsta';

  @override
  String get nextUpDisplay => 'Naslednji zaslon';

  @override
  String get extended => 'Razširjeno';

  @override
  String get minimal => 'Minimalno';

  @override
  String get nextUpTimeout => 'Časovna omejitev Next Up';

  @override
  String secondsValue(int value) {
    return '$value s';
  }

  @override
  String get mediaQueuing => 'Medijska čakalna vrsta';

  @override
  String get autoQueueNextEpisodes =>
      'Samodejno postavi v čakalno vrsto naslednje epizode';

  @override
  String get stillWatchingPrompt => 'Še vedno gledam poziv';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Po $episodes epizodah / $hours h';
  }

  @override
  String get resumeAndSkip => 'Nadaljuj in preskoči';

  @override
  String get resumeRewind => 'Nadaljuj Previjanje nazaj';

  @override
  String get unpauseRewind => 'Prekliči previjanje nazaj';

  @override
  String get fiveSeconds => '5 sekund';

  @override
  String get tenSeconds => '10 sekund';

  @override
  String get fifteenSeconds => '15 sekund';

  @override
  String get thirtySeconds => '30 sekund';

  @override
  String get skipBackLength => 'Preskoči nazaj dolžino';

  @override
  String get skipForwardLength => 'Preskoči dolžino naprej';

  @override
  String get customMpvConfPath => 'Pot po meri mpv.conf';

  @override
  String get notSetMpvConf =>
      'Ni nastavljeno. Moon TV bo poskusil privzeti mpv.conf v mapah app/data.';

  @override
  String get selectMpvConf => 'Izberite mpv.conf';

  @override
  String get pathToMpvConf => '/pot/do/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Nastavitve sloga (velikost, barva, odmik) veljajo za besedilne podnapise (SRT, VTT, TTML). Podnapisi ASS/SSA uporabljajo lasten vdelan slog, razen če je \"ASS/SSA Direct Play\" izklopljen. Bitnih podnapisov (PGS, DVB, VobSub) ni mogoče spremeniti.';

  @override
  String get defaultSubtitleLanguage => 'Privzeti jezik podnapisov';

  @override
  String get defaultToNoSubtitles => 'Privzeto je Brez podnapisov';

  @override
  String get turnOffSubtitlesByDefault => 'Privzeto izklopite podnapise';

  @override
  String get subtitleSize => 'Velikost podnapisov';

  @override
  String get textFillColor => 'Barva polnila besedila';

  @override
  String get backgroundColor => 'Barva ozadja';

  @override
  String get textStrokeColor => 'Barva črte besedila';

  @override
  String get subtitleCustomization => 'Prilagajanje podnapisov';

  @override
  String get subtitleCustomizationDescription => 'Prilagodite videz podnapisov';

  @override
  String get subtitleMode => 'Način podnapisov';

  @override
  String get subtitleModeFlagged => 'Označeni';

  @override
  String get subtitleModeAlways => 'Vedno';

  @override
  String get subtitleModeForeign => 'Tujejezični';

  @override
  String get subtitleModeForced => 'Vsiljeni';

  @override
  String get subtitleModeFlaggedDescription =>
      'Predvaja sledi, ki so v metapodatkih predstavnostne datoteke interno označene kot »default« ali »forced«.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Samodejno naloži in prikaže podnapise ob vsakem zagonu videa.';

  @override
  String get subtitleModeForeignDescription =>
      'Samodejno vklopi podnapise, če je privzeta zvočna sled v tujem jeziku.';

  @override
  String get subtitleModeForcedDescription =>
      'Naloži samo podnapise, ki so izrecno označeni z zastavico »forced«.';

  @override
  String get subtitleModeNoneDescription =>
      'Popolnoma onemogoči samodejno nalaganje podnapisov.';

  @override
  String get fallbackSubtitleLanguage => 'Nadomestni jezik podnapisov';

  @override
  String get subtitleStream => 'Pretok podnapisov';

  @override
  String get subtitlePreviewText => 'Hitra rjava lisica skoči čez lenega psa';

  @override
  String get verticalOffset => 'Navpični odmik';

  @override
  String get pgsDirectPlay => 'Neposredna igra PGS';

  @override
  String get directPlayPgsSubtitles => 'Neposredno predvajanje podnapisov PGS';

  @override
  String get assSsaDirectPlay => 'Neposredna igra ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Neposredno predvajanje podnapisov ASS/SSA';

  @override
  String get white => 'Bela';

  @override
  String get black => 'Črna';

  @override
  String get yellow => 'Rumena';

  @override
  String get green => 'zelena';

  @override
  String get cyan => 'Cian';

  @override
  String get red => 'Rdeča';

  @override
  String get transparent => 'Transparentna';

  @override
  String get semiTransparentBlack => 'Polprozorna črna';

  @override
  String get global => 'Globalno';

  @override
  String get desktop => 'Namizje';

  @override
  String get mobile => 'Mobilni';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Nastavitve profila $profile so naložene.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Nastavitev profila $profile ni bilo mogoče naložiti.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Lokalne nastavitve so sinhronizirane s profilom $profile.';
  }

  @override
  String get customizationProfile => 'Prilagajanje profila';

  @override
  String get customizationProfileDescription =>
      'Izberite profil za nalaganje, urejanje in sinhronizacijo. Globalno velja povsod, razen če ga preglasi profil naprave. Zelena pika označuje vaš trenutni profil naprave.';

  @override
  String get loadProfile => 'Naloži profil';

  @override
  String get syncing => 'Sinhronizacija ...';

  @override
  String get syncToProfile => 'Sinhroniziraj s profilom';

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
  String get profileSyncHidden => 'Sinhronizacija profila je skrita';

  @override
  String get enablePluginSyncDescription =>
      'Omogočite strežniško sinhronizacijo vtičnika v nastavitvah vtičnika, da tukaj prikažete kontrolnike profila.';

  @override
  String get quality => 'Kakovost';

  @override
  String get defaultDownloadQuality => 'Privzeta kakovost prenosa';

  @override
  String get network => 'Omrežje';

  @override
  String get wifiOnlyDownloads => 'Prenosi samo za WiFi';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Prikaži prenose na strežniku';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Skrbniku strežnika omogoči, da v nadzorni plošči vidi vaše prekodirane prenose';

  @override
  String get onlyDownloadOnWifi => 'Prenesite samo, ko ste povezani z WiFi';

  @override
  String get storage => 'Shranjevanje';

  @override
  String get storageUsed => 'Uporabljen prostor za shranjevanje';

  @override
  String get manage => 'Upravljaj';

  @override
  String get calculating => 'Izračun ...';

  @override
  String get downloadLocation => 'Lokacija prenosa';

  @override
  String get defaultLabel => 'Privzeto';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Shrani v mapo Prenosi';

  @override
  String get downloadsVisibleToOtherApps =>
      'Prenosi/MoonTV, vidno drugim aplikacijam';

  @override
  String get dangerZone => 'Nevarno območje';

  @override
  String get clearAllDownloads => 'Počisti vse prenose';

  @override
  String get original => 'Izvirna';

  @override
  String get changeDownloadLocation => 'Spremenite lokacijo prenosa';

  @override
  String get changeDownloadLocationDescription =>
      'Novi prenosi bodo shranjeni v izbrano mapo. Obstoječi prenosi bodo ostali na trenutni lokaciji in jih je mogoče upravljati v nastavitvah za shranjevanje.';

  @override
  String get confirm => 'Potrdi';

  @override
  String get cannotWriteToFolder =>
      'V izbrano mapo ni mogoče pisati. Izberite drugo lokacijo ali podelite dovoljenja za shranjevanje.';

  @override
  String get saveToDownloadsFolderQuestion => 'Shrani v mapo Prenosi?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Prenesena predstavnost bo shranjena v Prenosi/MoonTV v vaši napravi. Te datoteke bodo vidne drugim aplikacijam, kot je vaša galerija ali predvajalnik glasbe.\n\nObstoječi prenosi bodo ostali na trenutni lokaciji.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Omogoči';

  @override
  String get clearAllDownloadsWarning =>
      'S tem boste izbrisali vse prenesene medije in tega ni mogoče razveljaviti.';

  @override
  String get clearAll => 'Počisti vse';

  @override
  String get navigationStyle => 'Slog krmarjenja';

  @override
  String get topBar => 'Zgornja vrstica';

  @override
  String get leftSidebar => 'Leva stranska vrstica';

  @override
  String get showShuffleButton => 'Pokaži gumb za naključno predvajanje';

  @override
  String get showGenresButton => 'Pokaži gumb zvrsti';

  @override
  String get showFavoritesButton => 'Prikaži gumb za priljubljene';

  @override
  String get showLibrariesInToolbar => 'Prikaži knjižnice v orodni vrstici';

  @override
  String get navbarAlwaysExpanded =>
      'Vedno prikaži oznake v navigacijski vrstici';

  @override
  String get showSeerrButton => 'Prikaži gumb „Odkrij“';

  @override
  String get navbarOpacity => 'Neprosojnost krmarne vrstice';

  @override
  String get navbarColor => 'Barva navigacijske vrstice';

  @override
  String get gray => 'siva';

  @override
  String get darkBlue => 'Temno modra';

  @override
  String get purple => 'Vijolična';

  @override
  String get teal => 'Modrozelena';

  @override
  String get navy => 'Mornarica';

  @override
  String get charcoal => 'Oglje';

  @override
  String get brown => 'Rjava';

  @override
  String get darkRed => 'Temno rdeča';

  @override
  String get darkGreen => 'Temno zelena';

  @override
  String get slate => 'Skrilavec';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Prikaz knjižnice';

  @override
  String get posterSize => 'Velikost plakata';

  @override
  String get extraLarge => 'Zelo velik';

  @override
  String get imageType => 'Vrsta slike';

  @override
  String get posterLabel => 'Plakat';

  @override
  String get thumbnailLabel => 'Sličica';

  @override
  String get bannerLabel => 'Pasica';

  @override
  String get overridePerLibrarySettings =>
      'Preglasi nastavitve posamezne knjižnice';

  @override
  String get applyImageTypeToAllLibraries =>
      'Uporabi vrsto slike za vse knjižnice';

  @override
  String get multiServerLibraries => 'Večstrežniške knjižnice';

  @override
  String get showLibrariesFromAllServers =>
      'Prikaži knjižnice iz vseh povezanih strežnikov';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Omogoči pogled mape';

  @override
  String get showFolderBrowsingOption => 'Pokaži možnost brskanja po mapah';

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
  String get groupItemsIntoCollections => 'Združi elemente v zbirke';

  @override
  String get hideCollectionAssociatedItems =>
      'Med brskanjem po knjižnicah skrij elemente, ki pripadajo zbirki';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Obvestilo o združevanju knjižnice';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Za uporabo te nastavitve poskrbite, da sta v nastavitvah prikaza vaše knjižnice na strežniku omogočeni možnosti »Group movies into collections« in/ali »Group shows into collections«.';

  @override
  String get libraryVisibility => 'Vidnost knjižnice';

  @override
  String get libraryVisibilityDescription =>
      'Preklopi vidnost domače strani na knjižnico. Znova zaženite Moon TV, da spremembe začnejo veljati.';

  @override
  String get showInNavigation => 'Prikaži v navigaciji';

  @override
  String get showInLatestMedia => 'Prikaži v najnovejših medijih';

  @override
  String get sourceLibraries => 'Izvorne knjižnice';

  @override
  String get unknown => 'Neznano';

  @override
  String get sourceCollections => 'Izvorne zbirke';

  @override
  String get excludedGenres => 'Izključeni žanri';

  @override
  String get selectAll => 'Izberite Vse';

  @override
  String itemsSelected(int count) {
    return '$count izbranih';
  }

  @override
  String get mediaBar => 'Medijska vrstica';

  @override
  String get mediaSources => 'Medijski viri';

  @override
  String get behavior => 'Vedenje';

  @override
  String get seconds => 'sekund';

  @override
  String get localPreviews => 'Lokalni predogledi';

  @override
  String get localPreviewsDescription =>
      'Konfigurirajte predogled napovednika, medijev in zvoka.';

  @override
  String get mediaBarMode => 'Slog medijske vrstice';

  @override
  String get mediaBarModeDescription =>
      'Izbirajte med različnimi slogi medijske vrstice ali pa medijsko vrstico izklopite';

  @override
  String get mediaBarModeMoonfin => 'Klasični';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Izklopljeno';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Omogoči vrstico z mediji';

  @override
  String get showFeaturedContentSlideshow =>
      'Prikaži diaprojekcijo predstavljene vsebine na domači strani';

  @override
  String get contentType => 'Vrsta vsebine';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Filmi in TV-oddaje';

  @override
  String get moviesOnly => 'Samo filmi';

  @override
  String get tvShowsOnly => 'Samo TV oddaje';

  @override
  String get itemCount => 'Število predmetov';

  @override
  String get noneSelected => 'Noben izbran';

  @override
  String get noneExcluded => 'Nobena ni izključena';

  @override
  String get autoAdvance => 'Samodejni napredek';

  @override
  String get autoAdvanceSlides =>
      'Samodejno napredovanje na naslednji diapozitiv';

  @override
  String get autoAdvanceInterval => 'Interval samodejnega napredovanja';

  @override
  String get trailerPreview => 'Predogled napovednika';

  @override
  String get autoPlayTrailers =>
      'Samodejno predvajanje napovednikov v medijski vrstici po 3 sekundah';

  @override
  String get trailerAudio => 'Zvok napovednikov';

  @override
  String get enableTrailerAudio =>
      'Omogoči zvok napovednikov v predstavnostni vrstici';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'Predogled epizode';

  @override
  String get mediaPreview => 'Predogled medijev';

  @override
  String get episodePreviewDescription =>
      'Predvajanje 30-sekundnega vgrajenega predogleda na karticah, ki so v fokusu, na katerih lebdi lebdeč ali dolgo pritisnete';

  @override
  String get mediaPreviewDescription =>
      'Predvajanje 30-sekundnega vgrajenega predogleda na karticah, ki so v fokusu, na katerih lebdi lebdeč ali dolgo pritisnete';

  @override
  String get previewAudio => 'Predogled zvoka';

  @override
  String get enablePreviewAudio =>
      'Omogoči zvok za napovednike in predoglede epizod';

  @override
  String get latestMedia => 'Najnovejši mediji';

  @override
  String get recentlyReleased => 'Pred kratkim izdano';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Moji mediji';

  @override
  String get myMediaSmall => 'Moji mediji (majhen)';

  @override
  String get continueWatching => 'Nadaljujte z gledanjem';

  @override
  String get resumeAudio => 'Nadaljevanje zvoka';

  @override
  String get resumeBooks => 'Življenjepis knjig';

  @override
  String get activeRecordings => 'Aktivni posnetki';

  @override
  String get nextUp => 'Naprej';

  @override
  String get playlists => 'Seznami predvajanja';

  @override
  String get liveTV => 'TV v živo';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Domači razdelki';

  @override
  String get resetToDefaults => 'Ponastavi na privzete nastavitve';

  @override
  String get homeRowPosterSize => 'Velikost plakata domače vrste';

  @override
  String get perRowImageTypeSelection => 'Izbira vrste slike na vrstico';

  @override
  String get configureImageTypeForEachRow =>
      'Konfigurirajte vrsto slike za vsako omogočeno domačo vrstico';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Združi Nadaljuj z gledanjem in Naprej';

  @override
  String get combineBothRows => 'Združite obe vrstici v en sam domači del';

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
  String get fullScreenRows => 'Razširjene vrstice na domači strani';

  @override
  String get fullScreenRowsDescription =>
      'Omeji domačo stran na 1 vrstico naenkrat';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Vrsta slike na vrstico';

  @override
  String get perRowSettings => 'Nastavitve po vrsticah';

  @override
  String get autoLogin => 'Samodejna prijava';

  @override
  String get lastUser => 'Zadnji uporabnik';

  @override
  String get currentUser => 'Trenutni uporabnik';

  @override
  String get alwaysAuthenticate => 'Vedno preveri pristnost';

  @override
  String get requirePasswordWithToken =>
      'Zahtevaj geslo tudi s shranjenim žetonom';

  @override
  String get confirmExit => 'Potrdite izhod';

  @override
  String get showConfirmationBeforeExiting => 'Prikaži potrditev pred izhodom';

  @override
  String get blockContentWithRatings =>
      'Blokiraj vsebino z naslednjimi ocenami:';

  @override
  String get noContentRatingsFound =>
      'Na tem strežniku še ni bilo najdenih ocen vsebine.';

  @override
  String get couldNotLoadServerRatings =>
      'Ni bilo mogoče naložiti ocen strežnika. Prikazane so samo shranjene ocene.';

  @override
  String get couldNotRefreshRatings =>
      'Ni bilo mogoče osvežiti ocen s strežnika. Prikaz shranjenih ocen.';

  @override
  String get enablePinCode => 'Omogoči kodo PIN';

  @override
  String get requirePinToAccess => 'Za dostop do računa zahtevajte PIN';

  @override
  String get changePin => 'Spremeni PIN';

  @override
  String get setNewPinCode => 'Nastavite novo kodo PIN';

  @override
  String get removePin => 'Odstrani PIN';

  @override
  String get removePinProtection => 'Odstranite zaščito s PIN kodo';

  @override
  String get screensaver => 'Ohranjevalnik zaslona';

  @override
  String get inAppScreensaver => 'Ohranjevalnik zaslona v aplikaciji';

  @override
  String get enableBuiltInScreensaver =>
      'Omogoči vgrajeni ohranjevalnik zaslona';

  @override
  String get mode => 'Način';

  @override
  String get libraryArt => 'Knjižnična umetnost';

  @override
  String get logo => 'Logotip';

  @override
  String get clock => 'Ura';

  @override
  String get timeout => 'Časovna omejitev';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Stopnja zatemnitve';

  @override
  String get maxAgeRating => 'Največja starostna ocena';

  @override
  String get any => 'katera koli';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Zahtevaj starostno oceno';

  @override
  String get onlyShowRatedContent => 'Pokaži samo ocenjeno vsebino';

  @override
  String get showClock => 'Prikaži uro';

  @override
  String get displayClockDuringScreensaver =>
      'Prikaz ure med ohranjevalnikom zaslona';

  @override
  String get clockModeStatic => 'Statična';

  @override
  String get clockModeBouncing => 'Odbijajoča se';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Kritiki)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Občinstvo)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakritično';

  @override
  String get metacriticUser => 'Metacritic (uporabnik)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Ocena skupnosti';

  @override
  String get ratings => 'Ocene';

  @override
  String get additionalRatings => 'Dodatne ocene';

  @override
  String get showMdbListAndTmdbRatings => 'Prikaži ocene MDBList in TMDB';

  @override
  String get ratingLabels => 'Ocenjevalne oznake';

  @override
  String get showLabelsNextToIcons => 'Pokaži oznake poleg ikon za ocenjevanje';

  @override
  String get ratingBadges => 'Ocenjevalne značke';

  @override
  String get showDecorativeBadges => 'Pokaži okrasne značke za ocenami';

  @override
  String get episodeRatings => 'Ocene epizod';

  @override
  String get showRatingsOnEpisodes => 'Prikaži ocene posameznih epizod';

  @override
  String get ratingSources => 'Viri ocen';

  @override
  String get ratingSourcesDescription =>
      'Omogočite in preuredite vire ocen, prikazane v celotni aplikaciji';

  @override
  String get pluginLabel => 'Vtičnik Moonbase';

  @override
  String get pluginDetected => 'Vtičnik zaznan';

  @override
  String get pluginNotDetected => 'Vtičnik ni zaznan';

  @override
  String get pluginDetectedDescription =>
      'Zaznan strežniški vtičnik. Sinhronizacija se samodejno omogoči, ko je vtičnik prvič najden.';

  @override
  String get pluginNotDetectedDescription =>
      'Strežniški vtičnik trenutno ni zaznan. Lokalne nastavitve še vedno uporabljajo svoje shranjene vrednosti ali vgrajene privzete nastavitve.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nRazličica: $version';
  }

  @override
  String get availableServices => 'Razpoložljive storitve';

  @override
  String get serverPluginSync => 'Sinhronizacija vtičnika strežnika';

  @override
  String get syncSettingsWithPlugin =>
      'Sinhronizirajte nastavitve s strežniškim vtičnikom';

  @override
  String get whatSyncControls => 'Kaj krmili sinhronizacija';

  @override
  String get syncControlsDescription =>
      'Sinhronizacija samo nadzira, ali so nastavitve, podprte z vtičniki, potisnjene v strežnik in potegnjene iz njega. Izbira profila in dejanja sinhronizacije profila so v nastavitvah prilagajanja, ko je omogočena sinhronizacija vtičnika.';

  @override
  String get recentRequests => 'Nedavne zahteve';

  @override
  String get recentlyAdded => 'Nedavno dodano';

  @override
  String get trending => 'V trendu';

  @override
  String get popularMovies => 'Priljubljeni filmi';

  @override
  String get movieGenres => 'Filmski žanri';

  @override
  String get upcomingMovies => 'Prihajajoči filmi';

  @override
  String get studios => 'Garsonjere';

  @override
  String get popularSeries => 'Priljubljene serije';

  @override
  String get seriesGenres => 'Zvrsti serij';

  @override
  String get upcomingSeries => 'Prihajajoče serije';

  @override
  String get networks => 'Omrežja';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Odkrij';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Ponastavi vrstice na privzete';

  @override
  String get enableSeerr => 'Omogoči „Odkrij“';

  @override
  String get showSeerrInNavigation =>
      'Prikaži „Odkrij“ v navigaciji (treba nastaviti na strežniku)';

  @override
  String get seerrUnavailable =>
      'Ni na voljo, ker je razdelek „Odkrij“ na strežniku izklopljen.';

  @override
  String get nsfwFilter => 'Filter NSFW';

  @override
  String get hideAdultContent => 'Skrij vsebino za odrasle v rezultatih';

  @override
  String get seerrNotificationsSection => 'Obvestila';

  @override
  String get seerrNotifyNewRequestsTitle => 'Obvestila o novih zahtevah';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Obvesti me, ko nekdo odda zahtevo';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Posodobitve zahtev';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Odobreno, zavrnjeno in dodano v vašo knjižnico';

  @override
  String get seerrNotifyIssuesTitle => 'Posodobitve težav';

  @override
  String get seerrNotifyIssuesSubtitle => 'Nove težave, odgovori in rešitve';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'Prijavljeni kot: $username';
  }

  @override
  String get discoverRows => 'Stran „Odkrij“';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Izberite vrstice, ki naj bodo prikazane na strani „Odkrij“. Povlecite za prerazporeditev. Vaš vrstni red vas spremlja tudi na drugih napravah.';

  @override
  String get discoverRowsDescription =>
      'Izberite vrstice, ki naj bodo prikazane na strani „Odkrij“. Povlecite za prerazporeditev.';

  @override
  String get enabled => 'Omogočeno';

  @override
  String get hidden => 'Skrito';

  @override
  String get aboutTitle => 'O tem';

  @override
  String versionValue(String version) {
    return 'Različica $version';
  }

  @override
  String get openSourceLicenses => 'Odprtokodne licence';

  @override
  String get sourceCode => 'Izvorna koda';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Preverite posodobitve zdaj';

  @override
  String get checksLatestDesktopRelease =>
      'Preveri najnovejšo izdajo namizja za to platformo';

  @override
  String get youAreUpToDate => 'Ste na tekočem.';

  @override
  String get couldNotCheckForUpdates =>
      'Trenutno ni bilo mogoče preveriti posodobitev.';

  @override
  String get noCompatibleUpdate =>
      'Za to platformo ni bil najden združljiv paket posodobitev.';

  @override
  String get updateChecksNotSupported =>
      'Preverjanja posodobitev na tej platformi niso podprta.';

  @override
  String get updateNotificationsDisabled =>
      'Obvestila o posodobitvah so onemogočena.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Pred ponovnim preverjanjem počakajte.';

  @override
  String get latestUpdateAlreadyShown =>
      'Zadnja posodobitev je bila že prikazana.';

  @override
  String get updateAvailable => 'Na voljo je posodobitev.';

  @override
  String updateAvailableVersion(String version) {
    return 'Na voljo je posodobitev: v$version';
  }

  @override
  String get updateNotifications => 'Posodobite obvestila';

  @override
  String get showWhenUpdatesAvailable =>
      'Prikaži, kdaj so na voljo posodobitve';

  @override
  String updateAvailableTitle(String version) {
    return 'Različica v$version je na voljo';
  }

  @override
  String get readReleaseNotes => 'Preberite opombe ob izdaji';

  @override
  String get downloadingUpdate => 'Prenos posodobitve ...';

  @override
  String get updateDownloadFailed =>
      'Prenos posodobitve ni uspel. prosim poskusite znova';

  @override
  String get openReleasesPage => 'Odpri stran z izdajami';

  @override
  String get navigation => 'Navigacija';

  @override
  String get watchedIndicatorsBackdrops => 'Gledani indikatorji, kulise';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Barva izostritve, opazovani indikatorji, ozadja';

  @override
  String get navbarStyleToolbarAppearance =>
      'Slog vrstice za krmarjenje, gumbi orodne vrstice, videz';

  @override
  String get reorderToggleHomeRows => 'Preurejanje in preklop domačih vrstic';

  @override
  String get featuredContentAppearance => 'Predstavljena vsebina, videz';

  @override
  String get posterSizeImageTypeFolderView =>
      'Velikost plakata, vrsta slike, pogled mape';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB in viri ocen';

  @override
  String get storageLimit => 'Omejitev shranjevanja';

  @override
  String get noLimit => 'Brez omejitev';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Omejitev predpomnilnika slik';

  @override
  String get clearImageCache => 'Počisti predpomnilnik slik';

  @override
  String get imageCacheCleared => 'Predpomnilnik slik je počiščen';

  @override
  String get clear => 'Počisti';

  @override
  String get browse => 'Prebrskaj';

  @override
  String get seerr => 'Odkrij';

  @override
  String get noResults => 'Brez rezultatov';

  @override
  String get seerrAvailableStatus => 'Na voljo';

  @override
  String get seerrRequestedStatus => 'Zahtevano';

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
    return 'Prenašanje · $percent %';
  }

  @override
  String get seerrImportingStatus => 'Uvažanje';

  @override
  String itemsCount(int count) {
    return '$count elementov';
  }

  @override
  String get seerrSettings => 'Nastavitve za „Odkrij“';

  @override
  String get requestMore => 'Zahtevaj več';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Zahteva';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Prekliči zahtevo';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Igrajte v Moon TV';

  @override
  String requestedByName(String name) {
    return 'Zahteval $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'odobri';

  @override
  String get declineAction => 'Zavrni';

  @override
  String get similar => 'Podobno';

  @override
  String get recommendations => 'Priporočila';

  @override
  String cancelRequestForTitle(String title) {
    return 'Ali želite preklicati zahtevo za »$title«?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Ali želite preklicati $count zahtev za »$title«?';
  }

  @override
  String get keep => 'obdrži';

  @override
  String get itemNotFoundInLibrary =>
      'Predmeta ni bilo mogoče najti v vaši knjižnici Moon TV';

  @override
  String get errorSearchingLibrary => 'Napaka pri iskanju knjižnice';

  @override
  String budgetAmount(String amount) {
    return 'Proračun: $amount \$';
  }

  @override
  String revenueAmount(String amount) {
    return 'Prihodek: $amount \$';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Zahtevaj $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Oddaj zahtevo';

  @override
  String get allSeasons => 'Vsi letni časi';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Napredne možnosti';

  @override
  String get noServiceServersConfigured =>
      'Konfiguriran ni noben servisni strežnik';

  @override
  String get server => 'Strežnik';

  @override
  String get qualityProfile => 'Profil kakovosti';

  @override
  String get rootFolder => 'Korenska mapa';

  @override
  String get showMore => 'Pokaži več';

  @override
  String get appearances => 'Nastopi';

  @override
  String get crewSection => 'Posadka';

  @override
  String ageValue(int age) {
    return 'starost $age';
  }

  @override
  String get noRequests => 'Brez zahtev';

  @override
  String get pendingStatus => 'V teku';

  @override
  String get declinedStatus => 'Zavrnjeno';

  @override
  String get partiallyAvailable => 'Delno na voljo';

  @override
  String get downloadingStatus => 'Prenašanje';

  @override
  String get approvedStatus => 'Odobreno';

  @override
  String get notRequestedStatus => 'Ni zahtevano';

  @override
  String get blocklistedStatus => 'Na seznamu blokiranih';

  @override
  String get deletedStatus => 'Izbrisano';

  @override
  String get failedStatus => 'Neuspešno';

  @override
  String get processingStatus => 'V obdelavi';

  @override
  String modifiedByName(String name) {
    return 'Spremenil $name';
  }

  @override
  String get completedStatus => 'Zaključeno';

  @override
  String get requestErrorDuplicate => 'Ta naslov je bil že zahtevan';

  @override
  String get requestErrorQuota => 'Dosežena je omejitev zahtev';

  @override
  String get requestErrorBlocklisted => 'Ta naslov je na seznamu blokiranih';

  @override
  String get requestErrorNoSeasons => 'Ni več sezon, ki bi jih lahko zahtevali';

  @override
  String get requestErrorPermission => 'Nimate dovoljenja za to zahtevo';

  @override
  String get seerrRequestsTitle => 'Zahteve';

  @override
  String get seerrIssuesTitle => 'Težave';

  @override
  String get sortNewest => 'Najnovejše';

  @override
  String get sortLastModified => 'Nazadnje spremenjeno';

  @override
  String get noIssues => 'Ni težav';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Na voljo je še $remaining od $limit zahtev za filme';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Na voljo je še $remaining od $limit zahtev za sezone';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Del zbirke $name';
  }

  @override
  String get viewCollection => 'Prikaži zbirko';

  @override
  String get requestCollection => 'Zahtevaj zbirko';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total filmov · $available na voljo';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Zahtevaj $count filmov';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Pošiljanje zahteve $current od $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Zahtevanih $count filmov';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Zahtevanih $ok od $total filmov';
  }

  @override
  String get collectionAllRequested => 'Vsi filmi so že na voljo ali zahtevani';

  @override
  String get reportIssue => 'Prijavi težavo';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Zvok';

  @override
  String get whatsWrong => 'V čem je težava?';

  @override
  String get allEpisodes => 'Vse epizode';

  @override
  String get episode => 'Epizoda';

  @override
  String get openStatus => 'Odprto';

  @override
  String get resolvedStatus => 'Rešeno';

  @override
  String get resolveAction => 'Reši';

  @override
  String get reopenAction => 'Znova odpri';

  @override
  String reportedByName(String name) {
    return 'Prijavil $name';
  }

  @override
  String commentsCount(int count) {
    return '$count komentarjev';
  }

  @override
  String get addComment => 'Dodaj komentar';

  @override
  String get deleteIssueConfirm => 'Ali želite izbrisati to težavo?';

  @override
  String get submitReport => 'Pošlji prijavo';

  @override
  String get tmdbScore => 'Rezultat TMDB';

  @override
  String get releaseDateLabel => 'Datum izdaje';

  @override
  String get firstAirDateLabel => 'Datum prvega predvajanja';

  @override
  String get revenueLabel => 'Prihodki';

  @override
  String get runtimeLabel => 'Trajanje';

  @override
  String get budgetLabel => 'Proračun';

  @override
  String get originalLanguageLabel => 'Izvirni jezik';

  @override
  String get seasonsLabel => 'Sezone';

  @override
  String get episodesLabel => 'Epizode';

  @override
  String get access => 'Dostop';

  @override
  String get add => 'Dodaj';

  @override
  String get address => 'Naslov';

  @override
  String get analytics => 'analitika';

  @override
  String get catalog => 'Katalog';

  @override
  String get content => 'Vsebina';

  @override
  String get copy => 'Kopiraj';

  @override
  String get create => 'Ustvari';

  @override
  String get disable => 'Onemogoči';

  @override
  String get done => 'Končano';

  @override
  String get edit => 'Uredi';

  @override
  String get encoding => 'Kodiranje';

  @override
  String get error => 'Napaka';

  @override
  String get forward => 'Naprej';

  @override
  String get general => 'Splošno';

  @override
  String get go => 'pojdi';

  @override
  String get install => 'Namestite';

  @override
  String get installed => 'Nameščeno';

  @override
  String get interval => 'Interval';

  @override
  String get name => 'Ime';

  @override
  String get networking => 'Mreženje';

  @override
  String get next => 'Naslednji';

  @override
  String get path => 'Pot';

  @override
  String get paused => 'Zaustavljeno';

  @override
  String get permissions => 'Dovoljenja';

  @override
  String get play => 'Predvajaj';

  @override
  String get pause => 'Premor';

  @override
  String get processing => 'Obdelava';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Ponudnik';

  @override
  String get refresh => 'Osveži';

  @override
  String get remote => 'Daljinski upravljalnik';

  @override
  String get rename => 'Preimenuj';

  @override
  String get revoke => 'Prekliči';

  @override
  String get role => 'Vloga';

  @override
  String get root => 'Koren';

  @override
  String get run => 'Teči';

  @override
  String get search => 'Išči';

  @override
  String get select => 'Izberite';

  @override
  String get send => 'Pošlji';

  @override
  String get sessions => 'Seje';

  @override
  String get set => 'Set';

  @override
  String get status => 'Stanje';

  @override
  String get stop => 'Ustavi';

  @override
  String get streaming => 'Pretakanje';

  @override
  String get time => 'Čas';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Odstrani';

  @override
  String get up => 'Gor';

  @override
  String get update => 'posodobitev';

  @override
  String get upload => 'Naloži';

  @override
  String get unmute => 'Vklop zvoka';

  @override
  String get mute => 'Izklopi zvok';

  @override
  String get branding => 'Znamčenje';

  @override
  String get adminDrawerDashboard => 'Nadzorna plošča';

  @override
  String get adminDrawerAnalytics => 'analitika';

  @override
  String get adminDrawerSettings => 'nastavitve';

  @override
  String get adminDrawerBranding => 'Znamčenje';

  @override
  String get adminDrawerUsers => 'Uporabniki';

  @override
  String get adminDrawerLibraries => 'Knjižnice';

  @override
  String get adminDrawerDisplay => 'Prikaz';

  @override
  String get adminDrawerMetadata => 'Metapodatki';

  @override
  String get adminDrawerNfo => 'Nastavitve NFO';

  @override
  String get adminDrawerTranscoding => 'Prekodiranje';

  @override
  String get adminDrawerResume => 'Nadaljuj';

  @override
  String get adminDrawerStreaming => 'Pretakanje';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Naprave';

  @override
  String get adminDrawerActivity => 'dejavnost';

  @override
  String get adminDrawerNetworking => 'Mreženje';

  @override
  String get adminDrawerApiKeys => 'API ključi';

  @override
  String get adminDrawerBackups => 'Varnostne kopije';

  @override
  String get adminDrawerLogs => 'Dnevniki';

  @override
  String get adminDrawerScheduledTasks => 'Načrtovana opravila';

  @override
  String get adminDrawerPlugins => 'Vtičniki';

  @override
  String get adminDrawerRepositories => 'Repozitoriji';

  @override
  String get adminDrawerLiveTv => 'TV v živo';

  @override
  String get adminExitTooltip => 'Izhod iz skrbnika';

  @override
  String get adminDashboardLoadFailed =>
      'Nadzorne plošče ni bilo mogoče naložiti';

  @override
  String get adminMediaOverview => 'Pregled medijev';

  @override
  String get adminMediaTotalsError =>
      'Skupnih vrednosti predstavnosti strežnika ni bilo mogoče naložiti.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Hitro branje o tem, koliko vsebine je na tem strežniku.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Na voljo posodobitve vtičnikov: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Vtičniki, ki zahtevajo ponovni zagon: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Neuspešna načrtovana opravila: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Nedavna opozorila/napake: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Distribucija medijev';

  @override
  String get analyticsVideoCodecs => 'Video kodeki';

  @override
  String get analyticsAudioCodecs => 'Avdio kodeki';

  @override
  String get analyticsContainers => 'Zabojniki';

  @override
  String get analyticsTopGenres => 'Najboljši žanri';

  @override
  String get analyticsReleaseYears => 'Leta izdaje';

  @override
  String get analyticsContentRatings => 'Ocene vsebine';

  @override
  String get analyticsRuntimeBuckets => 'Vedra izvajalnega časa';

  @override
  String get analyticsFileFormats => 'Formati datotek';

  @override
  String get analyticsNoData => 'Podatki niso na voljo.';

  @override
  String get adminServerInfo => 'Informacije o strežniku';

  @override
  String get adminRestartPending => 'Ponovni zagon čaka';

  @override
  String get adminServerPaths => 'Poti strežnika';

  @override
  String get adminServerActions => 'Dejanja strežnika';

  @override
  String get adminRestartServer => 'Ponovno zaženite strežnik';

  @override
  String get adminShutdownServer => 'Zaustavitev strežnika';

  @override
  String get adminScanLibraries => 'Skenirajte knjižnice';

  @override
  String get adminLibraryScanStarted => 'Skeniranje knjižnice se je začelo';

  @override
  String errorGeneric(String error) {
    return 'Napaka: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Poteka ponovni zagon strežnika';

  @override
  String get adminServerRebootMessage =>
      'Poteka ponovni zagon strežnika, znova zaženite Moon TV';

  @override
  String get adminActiveSessions => 'Aktivne seje';

  @override
  String get adminSessionsLoadFailed => 'Nalaganje sej ni uspelo';

  @override
  String get adminNoActiveSessions => 'Ni aktivnih sej';

  @override
  String get adminRecentActivity => 'Nedavna dejavnost';

  @override
  String get adminNoRecentActivity => 'Ni nedavne dejavnosti';

  @override
  String adminCommandFailed(String error) {
    return 'Ukaz ni uspel: $error';
  }

  @override
  String get adminSendMessage => 'Pošlji sporočilo';

  @override
  String get adminMessageTextHint => 'Besedilo sporočila';

  @override
  String get adminSetVolume => 'Nastavite glasnost';

  @override
  String get sessionPrev => 'Prejšnji';

  @override
  String get sessionRewind => 'Previjanje nazaj';

  @override
  String get sessionForward => 'Naprej';

  @override
  String get sessionNext => 'Naslednji';

  @override
  String get sessionVolumeDown => 'Glas. –';

  @override
  String get sessionVolumeUp => 'Glas. +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Zdaj se predvaja';

  @override
  String get volume => 'Glasnost';

  @override
  String get actions => 'Dejanja';

  @override
  String get videoCodec => 'Video kodek';

  @override
  String get audioCodec => 'Avdio kodek';

  @override
  String get hwAccel => 'Strojno pospeševanje';

  @override
  String get completion => 'Dokončanje';

  @override
  String get direct => 'Neposredno';

  @override
  String get adminDisconnect => 'Prekini povezavo';

  @override
  String get failedToLoad => 'Nalaganje ni uspelo';

  @override
  String get adminClearDates => 'Jasni datumi';

  @override
  String get adminActivitySeverityAll => 'Vse stopnje resnosti';

  @override
  String get adminActivityDateRange => 'Časovno obdobje';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Dnevnika dejavnosti ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminNoActivityEntries => 'Ni vnosov dejavnosti';

  @override
  String get adminEditDeviceName => 'Uredi ime naprave';

  @override
  String get adminCustomName => 'Ime po meri';

  @override
  String get adminDeviceNameUpdated => 'Ime naprave posodobljeno';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Naprave ni bilo mogoče posodobiti: $error';
  }

  @override
  String get adminDeleteDevice => 'Izbriši napravo';

  @override
  String get adminDeviceDeleted => 'Naprava izbrisana';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Naprave ni bilo mogoče izbrisati: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Ali želite odstraniti napravo »$name«? Uporabnik se bo moral na tej napravi znova prijaviti.';
  }

  @override
  String get adminDeleteAllDevices => 'Izbriši vse naprave';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Ali želite odstraniti $count naprav? Prizadeti uporabniki se bodo morali znova prijaviti. To ne vpliva na vašo trenutno napravo.';
  }

  @override
  String get adminDevicesDeletedAll => 'Naprave odstranjene';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Nekatere naprave so odstranjene, $count jih ni bilo mogoče odstraniti.';
  }

  @override
  String get adminDevicesLoadFailed => 'Nalaganje naprav ni uspelo';

  @override
  String get adminSearchDevices => 'Iskanje naprav';

  @override
  String get adminThisDevice => 'Ta naprava';

  @override
  String get adminEditName => 'Uredi ime';

  @override
  String get adminLibrariesLoadFailed => 'Nalaganje knjižnic ni uspelo';

  @override
  String get adminNoLibraries => 'Nobena knjižnica ni konfigurirana';

  @override
  String get adminScanAllLibraries => 'Preglej vse knjižnice';

  @override
  String get adminAddLibrary => 'Dodaj knjižnico';

  @override
  String adminScanFailed(String error) {
    return 'Pregleda ni bilo mogoče zagnati: $error';
  }

  @override
  String get adminRenameLibrary => 'Preimenuj knjižnico';

  @override
  String get adminNewName => 'Novo ime';

  @override
  String adminLibraryRenamed(String name) {
    return 'Knjižnica je preimenovana v »$name«';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Preimenovanje ni uspelo: $error';
  }

  @override
  String get adminDeleteLibrary => 'Izbriši knjižnico';

  @override
  String adminLibraryDeleted(String name) {
    return 'Knjižnica »$name« je izbrisana';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Knjižnice ni bilo mogoče izbrisati: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Poti ni bilo mogoče dodati: $error';
  }

  @override
  String get adminRemovePath => 'Odstrani pot';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Ali želite odstraniti »$path« iz te knjižnice?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Poti ni bilo mogoče odstraniti: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Možnosti knjižnice so shranjene';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Možnosti ni bilo mogoče shraniti: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Nalaganje knjižnice ni uspelo';

  @override
  String get adminNoMediaPaths => 'Nobena konfigurirana pot medija';

  @override
  String get adminAddPath => 'Dodaj pot';

  @override
  String get adminBrowseFilesystem =>
      'Brskanje po datotečnem sistemu strežnika:';

  @override
  String get adminSaveOptions => 'Možnosti shranjevanja';

  @override
  String get adminPreferredMetadataLanguage => 'Prednostni jezik metapodatkov';

  @override
  String get adminMetadataLanguageHint => 'npr. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Koda države metapodatkov';

  @override
  String get adminMetadataCountryHint => 'npr. ZDA, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Poti';

  @override
  String get adminLibraryTabOptions => 'Možnosti';

  @override
  String get adminLibraryTabDownloaders => 'Prenosniki';

  @override
  String get adminLibMetadataSavers => 'Shranjevalniki metapodatkov';

  @override
  String get adminLibSubtitleDownloaders => 'Prenosniki podnapisov';

  @override
  String get adminLibLyricDownloaders => 'Prenosniki besedil';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Prenosniki metapodatkov: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Pridobivalniki slik: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Ta strežnik za to vrsto knjižnice ne ponuja nobenih prenosnikov.';

  @override
  String get adminLibrarySectionGeneral => 'Splošno';

  @override
  String get adminLibrarySectionMetadata => 'Metapodatki';

  @override
  String get adminLibrarySectionEmbedded => 'Vgrajeni podatki';

  @override
  String get adminLibrarySectionSubtitles => 'Podnapisi';

  @override
  String get adminLibrarySectionImages => 'Slike';

  @override
  String get adminLibrarySectionSeries => 'Serije';

  @override
  String get adminLibrarySectionMusic => 'Glasba';

  @override
  String get adminLibrarySectionMovies => 'Filmi';

  @override
  String get adminLibRealtimeMonitor => 'Omogoči spremljanje v realnem času';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Zaznaj spremembe datotek in jih samodejno obdelaj.';

  @override
  String get adminLibArchiveMediaFiles =>
      'Obravnavaj arhive kot predstavnostne datoteke';

  @override
  String get adminLibEnablePhotos => 'Prikaži fotografije';

  @override
  String get adminLibSaveLocalMetadata =>
      'Shrani slikovno gradivo v predstavnostne mape';

  @override
  String get adminLibRefreshInterval => 'Samodejno osveževanje metapodatkov';

  @override
  String get adminLibRefreshNever => 'Nikoli';

  @override
  String get adminLibDefault => 'Privzeto';

  @override
  String get adminLibDisplayTitle => 'Prikaz';

  @override
  String get adminLibDisplaySection => 'Prikaz knjižnice';

  @override
  String get adminLibFolderView =>
      'Prikaži pogled map z navadnimi predstavnostnimi mapami';

  @override
  String get adminLibSpecialsInSeasons =>
      'Prikaži posebne epizode v sezonah, v katerih so bile predvajane';

  @override
  String get adminLibGroupMovies => 'Združi filme v zbirke';

  @override
  String get adminLibGroupShows => 'Združi serije v zbirke';

  @override
  String get adminLibExternalSuggestions =>
      'Prikaži zunanjo vsebino med predlogi';

  @override
  String get adminLibDateAddedSection => 'Ravnanje z datumom dodajanja';

  @override
  String get adminLibDateAddedLabel => 'Uporabi datum dodajanja iz';

  @override
  String get adminLibDateAddedImport => 'Datum pregleda v knjižnico';

  @override
  String get adminLibDateAddedFile => 'Datum nastanka datoteke';

  @override
  String get adminLibMetadataTitle => 'Metapodatki in slike';

  @override
  String get adminLibMetadataLangSection => 'Prednostni jezik metapodatkov';

  @override
  String get adminLibChaptersSection => 'Poglavja';

  @override
  String get adminLibDummyChapterDuration =>
      'Trajanje nadomestnih poglavij (sekunde)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Dolžina poglavij, ustvarjenih za vsebine, ki jih nimajo. Nastavite na 0, da to onemogočite.';

  @override
  String get adminLibChapterImageResolution => 'Ločljivost slik poglavij';

  @override
  String get adminLibNfoTitle => 'Nastavitve NFO';

  @override
  String get adminLibNfoHelp =>
      'Metapodatki NFO so združljivi s Kodi in podobnimi odjemalci. Nastavitve veljajo za vse knjižnice, ki shranjujejo metapodatke NFO.';

  @override
  String get adminLibKodiUser =>
      'Uporabnik, za katerega se v datotekah NFO shranjujejo podatki o gledanju';

  @override
  String get adminLibSaveImagePaths => 'Shrani poti do slik v datoteke NFO';

  @override
  String get adminLibPathSubstitution =>
      'Omogoči zamenjavo poti za poti do slik v NFO';

  @override
  String get adminLibExtraThumbs =>
      'Kopiraj slike extrafanart v mapo extrathumbs';

  @override
  String get adminLibNone => 'Brez';

  @override
  String adminLibRefreshDays(int days) {
    return '$days dni';
  }

  @override
  String get adminLibEmbeddedTitles => 'Uporabi vgrajene naslove';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Uporabi vgrajene naslove za dodatke';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Uporabi vgrajene podatke o epizodah';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Dovoli vgrajene podnapise';

  @override
  String get adminLibEmbeddedAllowAll => 'Dovoli vse';

  @override
  String get adminLibEmbeddedAllowText => 'Samo besedilne';

  @override
  String get adminLibEmbeddedAllowImage => 'Samo slikovne';

  @override
  String get adminLibEmbeddedAllowNone => 'Brez';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Preskoči prenos, če so prisotni vgrajeni podnapisi';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Preskoči prenos, če se zvočna sled ujema z jezikom prenosa';

  @override
  String get adminLibRequirePerfectMatch =>
      'Zahtevaj popolno ujemanje podnapisov';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Shrani podnapise v predstavnostne mape';

  @override
  String get adminLibChapterImageExtraction => 'Izlušči slike poglavij';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Izlušči slike poglavij med pregledom knjižnice';

  @override
  String get adminLibTrickplayExtraction => 'Omogoči luščenje slik trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Izlušči slike trickplay med pregledom knjižnice';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Shrani slike trickplay v predstavnostne mape';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Samodejno združi serije, ki so razpršene po več mapah';

  @override
  String get adminLibSeasonZeroName => 'Prikazano ime ničte sezone';

  @override
  String get adminLibLufsScan =>
      'Omogoči pregled LUFS za normalizacijo glasnosti';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Prednostno uporabi nestandardno oznako izvajalcev';

  @override
  String get adminLibAutoAddToCollection => 'Samodejno dodajaj filme v zbirke';

  @override
  String get adminLibraryNameRequired => 'Zahtevano je ime knjižnice';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Knjižnice ni bilo mogoče ustvariti: $error';
  }

  @override
  String get adminLibraryName => 'Ime knjižnice';

  @override
  String get adminSelectedPaths => 'Izbrane poti:';

  @override
  String get adminNoPathsAdded => 'Ni dodanih poti (lahko jih dodate pozneje)';

  @override
  String get adminCreateLibrary => 'Ustvari knjižnico';

  @override
  String get paths => 'Poti:';

  @override
  String get adminDisableUser => 'Onemogoči uporabnika';

  @override
  String get adminEnableUser => 'Omogoči uporabnika';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Ali želite onemogočiti uporabnika $name? Ne bo se mogel prijaviti.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Ali želite omogočiti uporabnika $name? Znova se bo lahko prijavil.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Uporabnik »$name« je onemogočen';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Uporabnik »$name« je omogočen';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Pravilnika uporabnika ni bilo mogoče posodobiti: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Uporabnikov ni bilo mogoče naložiti';

  @override
  String get adminSearchUsers => 'Iskanje uporabnikov';

  @override
  String get adminEditUser => 'Uredi uporabnika';

  @override
  String get adminAddUser => 'Dodaj uporabnika';

  @override
  String adminUserCreateFailed(String error) {
    return 'Uporabnika ni bilo mogoče ustvariti: $error';
  }

  @override
  String get adminCreateUser => 'Ustvari uporabnika';

  @override
  String get adminPasswordOptional => 'Geslo (neobvezno)';

  @override
  String get adminUsernameRequired => 'Uporabniško ime ne sme biti prazno';

  @override
  String get adminNoProfileChanges => 'Ni sprememb profila za shranjevanje';

  @override
  String get adminProfileSaved => 'Profil shranjen';

  @override
  String adminSaveFailed(String error) {
    return 'Shranjevanje ni uspelo: $error';
  }

  @override
  String get adminPermissionsSaved => 'Dovoljenja shranjena';

  @override
  String get adminPasswordsMismatch => 'Gesli se ne ujemata';

  @override
  String adminFailed(String error) {
    return 'Ni uspelo: $error';
  }

  @override
  String get adminUserLoadFailed => 'Uporabnika ni bilo mogoče naložiti';

  @override
  String get adminBackToUsers => 'Nazaj na Uporabniki';

  @override
  String get adminSaveProfile => 'Shrani profil';

  @override
  String get adminDeleteUser => 'Izbriši uporabnika';

  @override
  String get admin => 'skrbnik';

  @override
  String get adminFullAccessWarning =>
      'Administratorji imajo popoln dostop do strežnika. Dodelite previdno.';

  @override
  String get administrator => 'Skrbnik';

  @override
  String get adminHiddenUser => 'Skrit uporabnik';

  @override
  String get disabled => 'Onemogočeno';

  @override
  String get adminAllowMediaPlayback => 'Dovoli predvajanje medijev';

  @override
  String get adminAllowAudioTranscoding => 'Dovoli prekodiranje zvoka';

  @override
  String get adminAllowVideoTranscoding => 'Dovoli video prekodiranje';

  @override
  String get adminAllowRemuxing => 'Dovoli ponovno muksiranje';

  @override
  String get adminForceRemoteTranscoding =>
      'Vsili prekodiranje oddaljenega vira';

  @override
  String get adminAllowContentDeletion => 'Dovoli brisanje vsebine';

  @override
  String get adminAllowContentDownloading => 'Dovoli prenos vsebine';

  @override
  String get adminAllowPublicSharing => 'Dovoli javno skupno rabo';

  @override
  String get adminAllowRemoteControl =>
      'Dovoli daljinsko upravljanje drugih uporabnikov';

  @override
  String get adminAllowSharedDeviceControl => 'Dovoli skupni nadzor naprave';

  @override
  String get adminAllowRemoteAccess => 'Dovoli oddaljeni dostop';

  @override
  String get adminRemoteBitrateLimit =>
      'Omejitev bitne hitrosti oddaljenega odjemalca (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Pustite prazno, če ni omejitve';

  @override
  String get adminMaxActiveSessions => 'Največ aktivnih sej';

  @override
  String get adminAllowLiveTvAccess => 'Dovoli dostop do TV v živo';

  @override
  String get adminAllowLiveTvManagement => 'Dovoli upravljanje TV v živo';

  @override
  String get adminAllowCollectionManagement => 'Dovoli upravljanje zbirke';

  @override
  String get adminAllowSubtitleManagement => 'Dovoli upravljanje podnapisov';

  @override
  String get adminAllowLyricManagement => 'Dovoli upravljanje besedil';

  @override
  String get adminSavePermissions => 'Shrani dovoljenja';

  @override
  String get adminEnableAllLibraryAccess => 'Omogoči dostop do vseh knjižnic';

  @override
  String get adminSaveAccess => 'Shrani dostop';

  @override
  String get adminChangePassword => 'Spremeni geslo';

  @override
  String get adminNewPassword => 'Novo geslo';

  @override
  String get adminConfirmPassword => 'Potrdite geslo';

  @override
  String get adminSetPassword => 'Nastavite geslo';

  @override
  String get adminResetPassword => 'Ponastavi geslo';

  @override
  String get adminPasswordReset => 'Ponastavitev gesla';

  @override
  String get adminPasswordUpdated => 'Geslo posodobljeno';

  @override
  String get adminUserSettings => 'Uporabniške nastavitve';

  @override
  String get adminLibraryAccess => 'Dostop do knjižnice';

  @override
  String get adminDeviceAndChannelAccess => 'Dostop do naprave in kanala';

  @override
  String get adminEnableAllDevices => 'Omogoči dostop do vseh naprav';

  @override
  String get adminEnableAllChannels => 'Omogoči dostop do vseh kanalov';

  @override
  String get adminParentalControl => 'Starševski nadzor';

  @override
  String get adminMaxParentalRating => 'Najvišja dovoljena starševska ocena';

  @override
  String get adminMaxParentalRatingHint =>
      'Vsebina z višjo oceno bo temu uporabniku skrita.';

  @override
  String get adminParentalRatingNone => 'Brez';

  @override
  String get adminBlockUnratedItems =>
      'Blokiraj elemente brez ocene ali z neprepoznano oceno';

  @override
  String get adminUnratedBook => 'Knjige';

  @override
  String get adminUnratedChannelContent => 'Kanali';

  @override
  String get adminUnratedLiveTvChannel => 'TV v živo';

  @override
  String get adminUnratedMovie => 'Filmi';

  @override
  String get adminUnratedMusic => 'Glasba';

  @override
  String get adminUnratedTrailer => 'Napovedniki';

  @override
  String get adminUnratedSeries => 'Serije';

  @override
  String get adminAccessSchedules => 'Urniki dostopa';

  @override
  String get adminAccessSchedulesHint =>
      'Dovoli dostop samo med spodaj načrtovanimi časi. Če urnik ni nastavljen, je dostop dovoljen ves dan.';

  @override
  String get adminAddSchedule => 'Dodaj urnik';

  @override
  String get adminScheduleDay => 'Dan';

  @override
  String get adminScheduleStart => 'Začetek';

  @override
  String get adminScheduleEnd => 'Konec';

  @override
  String get adminDayEveryday => 'Vsak dan';

  @override
  String get adminDayWeekday => 'Delovnik';

  @override
  String get adminDayWeekend => 'Vikend';

  @override
  String get adminDaySunday => 'Nedelja';

  @override
  String get adminDayMonday => 'Ponedeljek';

  @override
  String get adminDayTuesday => 'Torek';

  @override
  String get adminDayWednesday => 'Sreda';

  @override
  String get adminDayThursday => 'Četrtek';

  @override
  String get adminDayFriday => 'Petek';

  @override
  String get adminDaySaturday => 'Sobota';

  @override
  String get adminAllowedTags => 'Dovoljene oznake';

  @override
  String get adminAllowedTagsHint =>
      'Prikazana je samo vsebina s temi oznakami. Pustite prazno, če želite dovoliti vse.';

  @override
  String get adminBlockedTags => 'Blokirane oznake';

  @override
  String get adminBlockedTagsHint =>
      'Vsebina s temi oznakami bo temu uporabniku skrita.';

  @override
  String get adminAddTag => 'Dodaj oznako';

  @override
  String get adminEnabledDevices => 'Omogočene naprave';

  @override
  String get adminEnabledChannels => 'Omogočeni kanali';

  @override
  String get adminAuthProvider => 'Ponudnik overjanja';

  @override
  String get adminPasswordResetProvider => 'Ponudnik ponastavitve gesla';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Največje število neuspelih prijav pred zaklepom';

  @override
  String get adminLoginAttemptsHint =>
      'Nastavite 0 za privzeto vrednost ali -1, da zaklep onemogočite.';

  @override
  String get adminSyncPlayAccess => 'Dostop do SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Dovoli ustvarjanje skupin in pridruževanje';

  @override
  String get adminSyncPlayJoin => 'Dovoli pridruževanje skupinam';

  @override
  String get adminSyncPlayNone => 'Brez dostopa';

  @override
  String get adminContentDeletionFolders => 'Dovoli brisanje vsebine iz';

  @override
  String get adminResetPasswordWarning =>
      'To bo odstranilo geslo. Uporabnik se bo lahko prijavil brez gesla.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Strežnik je vrnil HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Ali ste prepričani, da želite izbrisati uporabnika $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Uporabnik »$name« je izbrisan';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Uporabnika ni bilo mogoče izbrisati: $error';
  }

  @override
  String get adminCreateApiKey => 'Ustvari ključ API';

  @override
  String get adminAppName => 'Ime aplikacije';

  @override
  String get adminApiKeyCreated => 'API ključ ustvarjen';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Ključ je bil uspešno ustvarjen. Strežnik ni vrnil žetona. Preverite ključe API strežnika.';

  @override
  String get adminKeyCopied => 'Ključ je kopiran v odložišče';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Ključa ni bilo mogoče ustvariti: $error';
  }

  @override
  String get adminKeyTokenMissing => 'V odgovoru strežnika manjka žeton ključa';

  @override
  String get adminRevokeApiKey => 'Prekliči ključ API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Ali želite preklicati ključ za $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Ključ API preklican';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Ključa ni bilo mogoče preklicati: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Ključev API ni bilo mogoče naložiti';

  @override
  String get adminApiKeysTitle => 'API ključi';

  @override
  String get adminCreateKey => 'Ustvari ključ';

  @override
  String get adminNoApiKeys => 'Ni ključev API-ja';

  @override
  String get adminUnknownApp => 'Neznana aplikacija';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Žeton: $token\\nUstvarjeno: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Ustvari varnostno kopijo';

  @override
  String get adminBackupInclude =>
      'Izberite, kaj naj vsebuje varnostna kopija.';

  @override
  String get adminBackupDatabase => 'Zbirka podatkov';

  @override
  String get adminBackupDatabaseAlways => 'Vedno vključeno';

  @override
  String get adminBackupMetadata => 'Metapodatki';

  @override
  String get adminBackupSubtitles => 'Podnapisi';

  @override
  String get adminBackupTrickplay => 'Slike trickplay';

  @override
  String get adminCreatingBackup => 'Ustvarjanje varnostne kopije ...';

  @override
  String get adminBackupCreated =>
      'Varnostna kopija je bila uspešno ustvarjena';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Varnostne kopije ni bilo mogoče ustvariti: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'V odgovoru strežnika manjka varnostna pot';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Manifesta ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminConfirmRestore => 'Potrdite obnovitev';

  @override
  String get adminRestoringBackup => 'Obnavljanje varnostne kopije ...';

  @override
  String adminRestoreFailed(String error) {
    return 'Varnostne kopije ni bilo mogoče obnoviti: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Nalaganje varnostnih kopij ni uspelo';

  @override
  String get adminCreateBackup => 'Ustvari varnostno kopijo';

  @override
  String get adminNoBackups => 'Ni varnostnih kopij';

  @override
  String get adminViewDetails => 'Poglej podrobnosti';

  @override
  String get restore => 'Obnovi';

  @override
  String get adminLogsLoadFailed =>
      'Dnevnikov strežnika ni bilo mogoče naložiti';

  @override
  String get adminNoLogFiles => 'Ni najdenih dnevniških datotek';

  @override
  String get adminLogCopied => 'Dnevnik kopiran v odložišče';

  @override
  String get adminSaveLogFile => 'Shrani dnevniško datoteko';

  @override
  String adminSavedTo(String path) {
    return 'Shranjeno v $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Datoteke ni bilo mogoče shraniti: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Ni bilo mogoče naložiti $fileName';
  }

  @override
  String get adminSearchInLog => 'Iskanje v dnevniku';

  @override
  String get adminNoMatchingLines => 'Ni ustreznih vrstic';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Opravil ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Ni načrtovanih opravil';

  @override
  String get adminNoTasksMatchFilter =>
      'Nobeno opravilo se ne ujema s trenutnim filtrom';

  @override
  String adminTaskStartFailed(String error) {
    return 'Opravila ni bilo mogoče zagnati: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Opravila ni bilo mogoče ustaviti: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Opravila ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminRunNow => 'Zaženi zdaj';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Sprožilca ni bilo mogoče odstraniti: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Sprožilca ni bilo mogoče dodati: $error';
  }

  @override
  String get adminLastExecution => 'Zadnja usmrtitev';

  @override
  String get adminTriggers => 'Sprožilci';

  @override
  String get adminAddTrigger => 'Dodaj sprožilec';

  @override
  String get adminNoTriggers => 'Ni konfiguriranih sprožilcev';

  @override
  String get adminTriggerType => 'Vrsta sprožilca';

  @override
  String get adminTimeLimit => 'Časovna omejitev (neobvezno)';

  @override
  String get adminNoLimit => 'Brez omejitev';

  @override
  String adminHours(String hours) {
    return '$hours ur';
  }

  @override
  String get adminDayOfWeek => 'Dan v tednu';

  @override
  String get adminSearchPlugins => 'Iskanje vtičnikov ...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Vtičnika ni bilo mogoče preklopiti: $error';
  }

  @override
  String get adminUninstallPlugin => 'Odstrani vtičnik';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Ali ste prepričani, da želite odstraniti »$name«?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Vtičnika ni bilo mogoče odstraniti: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Paketa ni bilo mogoče namestiti: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Posodobitve ni bilo mogoče namestiti: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Vtičnikov ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Noben vtičnik ne ustreza vašemu iskanju';

  @override
  String get adminNoPluginsInstalled => 'Ni nameščenih vtičnikov';

  @override
  String adminInstallUpdate(String version) {
    return 'Namesti posodobitev (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Kataloga ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Noben paket ne ustreza vašemu iskanju';

  @override
  String get adminNoPackagesAvailable => 'Na voljo ni nobenih paketov';

  @override
  String get adminExperimentalIntegration => 'Eksperimentalna integracija';

  @override
  String get adminExperimentalWarning =>
      'Integracija nastavitev vtičnika je še poskusna. Nekatere strani z nastavitvami morda ne bodo pravilno upodobljene.';

  @override
  String get continueAction => 'Nadaljuj';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '»$name« bo odstranjen po ponovnem zagonu strežnika';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Odstranitev ni uspela: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Posodabljanje »$name« na v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'Ni mogoče odpreti nastavitev: manjka žeton za preverjanje avtorizacije.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Vtičnika ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminPluginNotFound => 'Vtičnika ni bilo mogoče najti';

  @override
  String adminPluginVersion(String version) {
    return 'Različica $version';
  }

  @override
  String get adminEnablePlugin => 'Omogoči vtičnik';

  @override
  String get adminPluginSettingsPage => 'Stran z nastavitvami vtičnika';

  @override
  String get adminRevisionHistory => 'Zgodovina revizij';

  @override
  String get adminNoChangelog => 'Dnevnik sprememb ni na voljo.';

  @override
  String get adminRemoveRepository => 'Odstrani repozitorij';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Ali ste prepričani, da želite odstraniti »$name«?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Repozitorijev ni bilo mogoče shraniti: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Repozitorijev ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminRepositoryNameHint => 'npr. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'URL skladišča';

  @override
  String get adminAddEntry => 'Dodaj vnos';

  @override
  String get adminInvalidUrl => 'Neveljaven URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Nastavitev vtičnika ni mogoče naložiti: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Ni bilo mogoče odpreti $uri';
  }

  @override
  String get adminOpenInBrowser => 'Odpri v brskalniku';

  @override
  String get adminOpenExternally => 'Odprto navzven';

  @override
  String get adminGeneralSettings => 'Splošne nastavitve';

  @override
  String get adminServerName => 'Ime strežnika';

  @override
  String get adminPreferredMetadataCountry => 'Prednostna država metapodatkov';

  @override
  String get adminCachePath => 'Pot predpomnilnika';

  @override
  String get adminMetadataPath => 'Pot do metapodatkov';

  @override
  String get adminLibraryScanConcurrency => 'Sočasnost skeniranja knjižnice';

  @override
  String get adminParallelImageEncodingLimit =>
      'Omejitev vzporednega kodiranja slike';

  @override
  String get adminSlowResponseThreshold => 'Prag počasnega odziva (ms)';

  @override
  String get adminBrandingSaved => 'Nastavitve blagovne znamke so shranjene';

  @override
  String get adminBrandingLoadFailed =>
      'Nastavitev blagovne znamke ni bilo mogoče naložiti';

  @override
  String get adminLoginDisclaimer => 'Zavrnitev odgovornosti za prijavo';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML prikazan pod obrazcem za prijavo';

  @override
  String get adminCustomCss => 'CSS po meri';

  @override
  String get adminCustomCssHint => 'CSS po meri, uporabljen za spletni vmesnik';

  @override
  String get adminEnableSplashScreen => 'Omogoči začetni zaslon';

  @override
  String get adminStreamingSaved => 'Nastavitve pretakanja so shranjene';

  @override
  String get adminStreamingLoadFailed =>
      'Nastavitev pretakanja ni bilo mogoče naložiti';

  @override
  String get adminStreamingDescription =>
      'Nastavite globalne omejitve bitne hitrosti pretakanja za oddaljene povezave.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Omejitev bitne hitrosti oddaljenega odjemalca (Mb/s)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Pustite prazno ali 0 za neomejeno';

  @override
  String get adminPlaybackSaved => 'Nastavitve predvajanja so shranjene';

  @override
  String get adminPlaybackLoadFailed =>
      'Nalaganje nastavitev predvajanja ni uspelo';

  @override
  String get adminPlaybackTranscoding => 'Predvajanje/prekodiranje';

  @override
  String get adminHardwareAcceleration => 'Strojno pospeševanje';

  @override
  String get adminVaapiDevice => 'Naprava VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Omogoči strojno kodiranje';

  @override
  String get adminEnableHardwareDecoding =>
      'Omogoči dekodiranje strojne opreme za:';

  @override
  String get adminEncodingThreads => 'Kodiranje niti';

  @override
  String get adminAutomatic => '0 = samodejno';

  @override
  String get adminTranscodingTempPath => 'Začasna pot prekodiranja';

  @override
  String get adminEnableFallbackFont => 'Omogoči nadomestno pisavo';

  @override
  String get adminFallbackFontPath => 'Nadomestna pot pisave';

  @override
  String get adminAllowSegmentDeletion => 'Dovoli brisanje segmenta';

  @override
  String get adminSegmentKeepSeconds => 'Ohranjanje segmenta (sekunde)';

  @override
  String get adminThrottleBuffering => 'Medpomnilnik plina';

  @override
  String get adminTrickplaySaved => 'Nastavitve Trickplay so shranjene';

  @override
  String get adminTrickplayLoadFailed =>
      'Nastavitev trickplaya ni bilo mogoče naložiti';

  @override
  String get adminEnableHardwareAcceleration => 'Omogoči strojno pospeševanje';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Omogoči ekstrakcijo samo ključnih okvirjev';

  @override
  String get adminKeyFrameSubtitle => 'Hitrejši, vendar nižja natančnost';

  @override
  String get adminScanBehavior => 'Vedenje skeniranja';

  @override
  String get adminProcessPriority => 'Prednost postopka';

  @override
  String get adminImageSettings => 'Nastavitve slike';

  @override
  String get adminIntervalMs => 'Interval (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Kako pogosto zajemati okvirje';

  @override
  String get adminWidthResolutions => 'Ločljivosti širine';

  @override
  String get adminTileWidth => 'Širina ploščice';

  @override
  String get adminTileHeight => 'Višina ploščice';

  @override
  String get adminQualitySubtitle =>
      'Nižje vrednosti = boljša kakovost, večje datoteke';

  @override
  String get adminProcessThreads => 'Obdelajte niti';

  @override
  String get adminResumeSaved => 'Nastavitve nadaljevanja so shranjene';

  @override
  String get adminResumeLoadFailed =>
      'Nalaganje nastavitev nadaljevanja ni uspelo';

  @override
  String get adminResumeDescription =>
      'Konfigurirajte, kdaj naj bo vsebina označena kot delno ali v celoti predvajana.';

  @override
  String get adminMinResumePercentage => 'Najmanjši odstotek nadaljevanja';

  @override
  String get adminMinResumeSubtitle =>
      'Vsebino je treba predvajati nad tem odstotkom, da shranite napredek';

  @override
  String get adminMaxResumePercentage => 'Največji odstotek nadaljevanja';

  @override
  String get adminMaxResumeSubtitle =>
      'Vsebina se po tem odstotku šteje za v celoti predvajano';

  @override
  String get adminMinResumeDuration =>
      'Minimalno trajanje nadaljevanja (sekunde)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Elementov, krajših od tega, ni mogoče nadaljevati';

  @override
  String get audiobooks => 'Zvočne knjige';

  @override
  String get adminMinAudiobookResume =>
      'Najmanjši odstotek nadaljevanja zvočne knjige';

  @override
  String get adminMaxAudiobookResume =>
      'Največji odstotek nadaljevanja zvočne knjige';

  @override
  String get adminNetworkingSaved =>
      'Omrežne nastavitve so shranjene. Morda bo potreben ponovni zagon strežnika.';

  @override
  String get adminNetworkingLoadFailed =>
      'Omrežnih nastavitev ni bilo mogoče naložiti';

  @override
  String get adminNetworkingWarning =>
      'Spremembe omrežnih nastavitev bodo morda zahtevale ponovni zagon strežnika.';

  @override
  String get adminEnableRemoteAccess => 'Omogoči oddaljeni dostop';

  @override
  String get ports => 'Pristanišča';

  @override
  String get adminHttpPort => 'HTTP vrata';

  @override
  String get adminHttpsPort => 'vrata HTTPS';

  @override
  String get adminPublicHttpsPort => 'Javna vrata HTTPS';

  @override
  String get adminBaseUrl => 'Osnovni URL';

  @override
  String get adminBaseUrlHint => 'npr. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Omogoči HTTPS';

  @override
  String get adminLocalNetwork => 'Lokalno omrežje';

  @override
  String get adminLocalNetworkAddresses => 'Naslovi lokalnega omrežja';

  @override
  String get adminKnownProxies => 'Znani posredniki';

  @override
  String get adminRemoteIpFilter => 'Oddaljeni IP filter';

  @override
  String get adminRemoteIpFilterEntries => 'Oddaljeni IP filter';

  @override
  String get adminCertificatePath => 'Pot potrdila';

  @override
  String get whitelist => 'Seznam dovoljenih';

  @override
  String get blacklist => 'Črni seznam';

  @override
  String get notSet => 'Ni nastavljeno';

  @override
  String get adminMetadataSaved => 'Metapodatki shranjeni';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Metapodatkov ni bilo mogoče naložiti: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Metapodatkov ni bilo mogoče shraniti: $error';
  }

  @override
  String get adminRefreshMetadata => 'Osveži metapodatke';

  @override
  String get recursive => 'Rekurzivno';

  @override
  String get adminReplaceAllMetadata => 'Zamenjaj vse metapodatke';

  @override
  String get adminReplaceAllImages => 'Zamenjaj vse slike';

  @override
  String get adminMetadataRefreshRequested =>
      'Zahtevana je osvežitev metapodatkov';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Metapodatkov ni bilo mogoče osvežiti: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Ni oddaljenih ujemanj';

  @override
  String get adminRemoteResults => 'Rezultati na daljavo';

  @override
  String get adminRemoteMetadataApplied =>
      'Uporabljeni so oddaljeni metapodatki';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Oddaljeno iskanje ni uspelo: $error';
  }

  @override
  String get adminUpdateContentType => 'Posodobi vrsto vsebine';

  @override
  String get adminContentType => 'Vrsta vsebine';

  @override
  String get adminContentTypeUpdated => 'Vrsta vsebine posodobljena';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Vrste vsebine ni bilo mogoče posodobiti: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Urejevalnika metapodatkov ni bilo mogoče naložiti';

  @override
  String get adminNoPeopleEntries => 'Ni vnosov oseb';

  @override
  String get adminNoExternalIds => 'Zunanji ID-ji niso na voljo';

  @override
  String adminImageUpdated(String imageType) {
    return 'Slika $imageType je posodobljena';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Slike ni bilo mogoče prenesti: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Nepodprt format slike';

  @override
  String get adminImageReadFailed => 'Izbrane slike ni bilo mogoče prebrati';

  @override
  String adminImageUploaded(String imageType) {
    return 'Slika $imageType je naložena';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Slike ni bilo mogoče naložiti: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Izbriši sliko $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Slika $imageType je izbrisana';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Slike ni bilo mogoče izbrisati: $error';
  }

  @override
  String get adminAllProviders => 'Vsi ponudniki';

  @override
  String get adminNoRemoteImages => 'Ni oddaljenih slik';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Iskanje sprejemnikov ni uspelo: $error';
  }

  @override
  String get adminAddTuner => 'Dodaj sprejemnik';

  @override
  String get adminEditTuner => 'Uredi sprejemnik';

  @override
  String get adminTunerTypeM3u => 'Sprejemnik M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Datoteka ali URL';

  @override
  String get adminTunerIpAddress => 'IP naslov sprejemnika';

  @override
  String get adminTunerFriendlyName => 'Razumljivo ime';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Omejitev hkratnih povezav';

  @override
  String get adminTunerCountHelp =>
      'Največje število pretokov, ki jih sprejemnik dovoli hkrati. Nastavite na 0 za neomejeno.';

  @override
  String get adminTunerFallbackBitrate =>
      'Nadomestna največja bitna hitrost pretakanja';

  @override
  String get adminTunerImportFavoritesOnly => 'Uvozi samo priljubljene kanale';

  @override
  String get adminTunerAllowHwTranscoding => 'Dovoli strojno prekodiranje';

  @override
  String get adminTunerAllowFmp4 => 'Dovoli vsebnik za prekodiranje fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Dovoli deljenje pretokov';

  @override
  String get adminTunerEnableStreamLooping => 'Omogoči ponavljanje pretoka';

  @override
  String get adminTunerIgnoreDts => 'Prezri DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Beri vhod z izvorno hitrostjo sličic';

  @override
  String get adminEditProvider => 'Uredi ponudnika';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Datoteka ali URL';

  @override
  String get adminXmltvMoviePrefix => 'Predpona filmov';

  @override
  String get adminXmltvMovieCategories => 'Kategorije filmov';

  @override
  String get adminXmltvCategoriesHelp => 'Več kategorij ločite z navpičnico.';

  @override
  String get adminXmltvKidsCategories => 'Kategorije za otroke';

  @override
  String get adminXmltvNewsCategories => 'Kategorije novic';

  @override
  String get adminXmltvSportsCategories => 'Kategorije športa';

  @override
  String get adminSdUsername => 'Uporabniško ime';

  @override
  String get adminSdPassword => 'Geslo';

  @override
  String get adminSdCountry => 'Država';

  @override
  String get adminSdCountrySelect => 'Izberite državo';

  @override
  String get adminSdPostalCode => 'Poštna številka';

  @override
  String get adminSdGetListings => 'Pridobi sporede';

  @override
  String get adminSdListings => 'Sporedi';

  @override
  String get adminEnableAllTuners => 'Omogoči vse sprejemnike';

  @override
  String get adminTunerType => 'Vrsta sprejemnika';

  @override
  String get adminTunerAdded => 'Sprejemnik dodan';

  @override
  String adminTunerAddFailed(String error) {
    return 'Sprejemnika ni bilo mogoče dodati: $error';
  }

  @override
  String get adminAddGuideProvider => 'Dodaj ponudnika vodnika';

  @override
  String get adminProviderType => 'Vrsta ponudnika';

  @override
  String get adminProviderAdded => 'Ponudnik dodan';

  @override
  String adminProviderAddFailed(String error) {
    return 'Ponudnika ni bilo mogoče dodati: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Sprejemnika ni bilo mogoče odstraniti: $error';
  }

  @override
  String get adminTunerResetRequested => 'Zahtevana ponastavitev sprejemnika';

  @override
  String adminTunerResetFailed(String error) {
    return 'Sprejemnika ni bilo mogoče ponastaviti: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Ta vrsta sprejemnika ne podpira ponastavitve.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Ponudnika ni bilo mogoče odstraniti: $error';
  }

  @override
  String get adminRecordingSettings => 'Nastavitve snemanja';

  @override
  String get adminPrePadding => 'Predhodno oblazinjenje (minute)';

  @override
  String get adminPostPadding => 'Naknadno polnjenje (minute)';

  @override
  String get adminRecordingPath => 'Snemalna pot';

  @override
  String get adminSeriesRecordingPath => 'Pot snemanja serije';

  @override
  String get adminMovieRecordingPath => 'Pot za snemanje filmov';

  @override
  String get adminGuideDays => 'Število dni podatkov sporeda';

  @override
  String get adminGuideDaysAuto => 'Samodejno';

  @override
  String adminGuideDaysValue(int days) {
    return '$days dni';
  }

  @override
  String get adminRecordingPostProcessor =>
      'Pot do aplikacije za naknadno obdelavo';

  @override
  String get adminRecordingPostProcessorArgs => 'Argumenti naknadne obdelave';

  @override
  String get adminSaveRecordingNfo => 'Shrani metapodatke NFO posnetkov';

  @override
  String get adminSaveRecordingImages => 'Shrani slike posnetkov';

  @override
  String get adminLiveTvSectionTiming => 'Časovna uskladitev';

  @override
  String get adminLiveTvSectionPaths => 'Poti posnetkov';

  @override
  String get adminLiveTvSectionPostProcessing => 'Naknadna obdelava';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Podatki sporeda: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'Nastavitve snemanja so shranjene';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Nastavitev ni bilo mogoče shraniti: $error';
  }

  @override
  String get adminSetChannelMappings => 'Nastavite preslikave kanalov';

  @override
  String get adminMappingJson => 'Preslikava JSON';

  @override
  String get adminMappingJsonHint =>
      'Primer: preslikave koristnega tovora JSON';

  @override
  String get adminChannelMappingsUpdated => 'Preslikave kanalov posodobljene';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Preslikav ni bilo mogoče posodobiti: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Nalaganje administracije TV v živo ni uspelo';

  @override
  String get adminTunerDevices => 'Uglaševalne naprave';

  @override
  String get adminNoTunerHosts => 'Konfiguriran ni noben sprejemnik';

  @override
  String get adminGuideProviders => 'Ponudniki vodnikov';

  @override
  String get adminRefreshGuideData => 'Osveži podatke sporeda';

  @override
  String get adminGuideRefreshStarted =>
      'Osveževanje podatkov sporeda se je začelo';

  @override
  String get adminGuideRefreshUnavailable =>
      'Opravilo za osveževanje sporeda na tem strežniku ni na voljo.';

  @override
  String get adminAddProvider => 'Dodaj ponudnika';

  @override
  String get adminNoListingProviders => 'Konfiguriran ni noben ponudnik vnosov';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Pot posnetkov: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Pot serij: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Rezerva pred: $minutes min';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Rezerva po: $minutes min';
  }

  @override
  String get adminTunerDiscovery => 'Iskanje sprejemnikov';

  @override
  String get adminChannelMappings => 'Preslikave kanalov';

  @override
  String get adminNoDiscoveredTuners => 'Ni še nobenega odkritega sprejemnika';

  @override
  String get adminSettingsSaved => 'Nastavitve shranjene';

  @override
  String get adminBackupsNotAvailable =>
      'Varnostne kopije niso na voljo v tej različici strežnika.';

  @override
  String get adminRestoreWarning1 =>
      'Obnovitev bo zamenjala VSE trenutne podatke strežnika s podatki varnostne kopije.';

  @override
  String get adminRestoreWarning2 =>
      'Trenutne nastavitve strežnika, uporabniki in podatki knjižnice bodo prepisani.';

  @override
  String get adminRestoreWarning3 =>
      'Strežnik se bo po obnovitvi znova zagnal.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Ali želite zdaj obnoviti varnostno kopijo $name?';
  }

  @override
  String get adminRestoreRequested =>
      'Zahtevana je obnovitev. Ponovni zagon strežnika lahko prekine to sejo.';

  @override
  String get adminBackupsTitle => 'Varnostne kopije';

  @override
  String get adminUnknownDate => 'Neznan datum';

  @override
  String get adminUnnamedBackup => 'Neimenovana varnostna kopija';

  @override
  String get adminLiveTvNotAvailable =>
      'Skrbništvo TV v živo ni na voljo v tej zgradbi strežnika.';

  @override
  String get adminLiveTvTitle => 'Administracija televizije v živo';

  @override
  String get adminApply => 'Uporabi';

  @override
  String get adminNotSet => 'Ni nastavljeno';

  @override
  String get adminReset => 'Ponastavi';

  @override
  String get adminLogsTitle => 'Dnevniki strežnika';

  @override
  String get adminLogsNewestFirst => 'Najprej najnovejše';

  @override
  String get adminLogsOldestFirst => 'Najprej najstarejši';

  @override
  String get adminLogsJustNow => 'Pravkar';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'pred $minutes min';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'pred $hours h';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'pred $days d';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Ni bilo mogoče naložiti $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count zadetkov';
  }

  @override
  String get adminLogViewerNoMatches => 'Ni ustreznih vrstic';

  @override
  String get adminMetadataEditorTitle => 'Urejevalnik metapodatkov';

  @override
  String get adminMetadataIdentify => 'Prepoznaj';

  @override
  String get adminMetadataType => 'Vrsta';

  @override
  String get adminMetadataDetails => 'Podrobnosti';

  @override
  String get adminMetadataExternalIds => 'Zunanji ID-ji';

  @override
  String get adminMetadataImages => 'Slike';

  @override
  String get adminMetadataFieldTitle => 'Naslov';

  @override
  String get adminMetadataFieldSortTitle => 'Razvrsti naslov';

  @override
  String get adminMetadataFieldOriginalTitle => 'Izvirni naslov';

  @override
  String get adminMetadataFieldPremiereDate => 'Datum premiere (LLLL-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Končni datum (LLLL-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Leto proizvodnje';

  @override
  String get adminMetadataFieldOfficialRating => 'Uradna ocena';

  @override
  String get adminMetadataFieldCommunityRating => 'Ocena skupnosti';

  @override
  String get adminMetadataFieldCriticRating => 'Kritična ocena';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Slogan';

  @override
  String get adminMetadataFieldOverview => 'Pregled';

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
  String get adminMetadataGenres => 'Žanri';

  @override
  String get adminMetadataTags => 'Oznake';

  @override
  String get adminMetadataStudios => 'Garsonjere';

  @override
  String get adminMetadataPeople => 'Ljudje';

  @override
  String get adminMetadataAddGenre => 'Dodajte zvrst';

  @override
  String get adminMetadataAddTag => 'Dodaj oznako';

  @override
  String get adminMetadataAddStudio => 'Dodaj studio';

  @override
  String get adminMetadataAddPerson => 'Dodaj osebo';

  @override
  String get adminMetadataEditPerson => 'Uredi osebo';

  @override
  String get adminMetadataRole => 'Vloga';

  @override
  String get adminMetadataImagePrimary => 'Primarni';

  @override
  String get adminMetadataImageBackdrop => 'Ozadje';

  @override
  String get adminMetadataImageLogo => 'Logotip';

  @override
  String get adminMetadataImageBanner => 'Pasica';

  @override
  String get adminMetadataImageThumb => 'Palec';

  @override
  String get adminMetadataRecursive => 'Rekurzivno';

  @override
  String get adminMetadataProvider => 'Ponudnik';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Slika $imageType je posodobljena';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Slika $imageType je naložena';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Slika $imageType je izbrisana';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Slike ni bilo mogoče prenesti: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Izbrane slike ni bilo mogoče prebrati';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Slike ni bilo mogoče naložiti: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Izbriši sliko $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'S tem odstranite trenutno sliko iz predmeta.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Slike ni bilo mogoče izbrisati: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Izberi sliko $imageType';
  }

  @override
  String get adminMetadataUpload => 'Naloži';

  @override
  String get adminMetadataUpdate => 'posodobitev';

  @override
  String get adminMetadataRemoteImage => 'Slika na daljavo';

  @override
  String get adminPluginsInstalled => 'Nameščeno';

  @override
  String get adminPluginsCatalog => 'Katalog';

  @override
  String get adminPluginsActive => 'Aktiven';

  @override
  String get adminPluginsRestart => 'Znova zaženite';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Noben vtičnik ne ustreza vašemu iskanju';

  @override
  String get adminPluginsNoneInstalled => 'Ni nameščenih vtičnikov';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Na voljo je posodobitev: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Na voljo je posodobitev';

  @override
  String get adminPluginsPendingRemoval =>
      'Čaka na odstranitev po ponovnem zagonu';

  @override
  String get adminPluginsChangesPending => 'Spremembe čakajo na ponovni zagon';

  @override
  String get adminPluginsEnable => 'Omogoči';

  @override
  String get adminPluginsDisable => 'Onemogoči';

  @override
  String get adminPluginsInstallUpdate => 'Namestite posodobitev';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Namesti posodobitev (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Noben paket ne ustreza vašemu iskanju';

  @override
  String get adminPluginsCatalogEmpty => 'Na voljo ni nobenih paketov';

  @override
  String adminPluginsInstalling(String name) {
    return '»$name« se namešča...';
  }

  @override
  String get adminPluginDetailExperimental => 'Eksperimentalna integracija';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Integracija nastavitev vtičnika je še poskusna. Nekatera polja ali postavitve morda še niso pravilno upodobljene.';

  @override
  String get adminPluginDetailToggle404 =>
      'Vtičnika ni bilo mogoče preklopiti. Strežnik ni mogel najti te različice vtičnika. Poskusite osvežiti vtičnike in poskusite znova.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Vtičnika ni bilo mogoče preklopiti. Za podrobnosti preverite dnevnike strežnika.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Nastavitve $name';
  }

  @override
  String get adminPluginDetailDetails => 'Podrobnosti';

  @override
  String get adminPluginDetailDeveloper => 'Razvijalec';

  @override
  String get adminPluginDetailRepository => 'Repozitorij';

  @override
  String get adminPluginDetailBundled => 'V paketu';

  @override
  String get adminPluginDetailEnablePlugin => 'Omogoči vtičnik';

  @override
  String get adminPluginDetailRestartRequired =>
      'Za uveljavitev sprememb je potreben ponovni zagon strežnika.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Ta vtičnik bo odstranjen po ponovnem zagonu strežnika.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Ta vtičnik ni deloval pravilno in morda ne bo deloval pravilno.';

  @override
  String get adminPluginDetailNotSupported =>
      'Trenutna različica strežnika ne podpira tega vtičnika.';

  @override
  String get adminPluginDetailSuperseded =>
      'Ta vtičnik je nadomestila novejša različica.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Repozitorijev ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Odstrani repozitorij';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Ali ste prepričani, da želite odstraniti »$name«?';
  }

  @override
  String get adminReposRemove => 'Odstrani';

  @override
  String adminReposSaveFailed(String error) {
    return 'Repozitorijev ni bilo mogoče shraniti: $error';
  }

  @override
  String get adminReposEmpty => 'Ni konfiguriranih repozitorijev';

  @override
  String get adminReposEmptySubtitle =>
      'Dodajte repozitorij za brskanje po razpoložljivih vtičnikih';

  @override
  String get adminReposUnnamed => '(neimenovano)';

  @override
  String get adminReposEditTitle => 'Uredi repozitorij';

  @override
  String get adminReposAddTitle => 'Dodaj repozitorij';

  @override
  String get adminReposUrl => 'URL skladišča';

  @override
  String get adminReposNameHint => 'npr. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'Neveljaven URL';

  @override
  String get adminGeneralSettingsTitle => 'Splošne nastavitve';

  @override
  String get adminGeneralMetadataLanguage => 'Prednostni jezik metapodatkov';

  @override
  String get adminGeneralMetadataLanguageHint => 'npr. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Prednostna država metapodatkov';

  @override
  String get adminGeneralMetadataCountryHint => 'npr. ZDA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Sočasnost skeniranja knjižnice';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Omejitev vzporednega kodiranja slike';

  @override
  String get adminUnknownError => 'Neznana napaka';

  @override
  String get adminBrowse => 'Prebrskaj';

  @override
  String get adminCloseBrowser => 'Zapri brskalnik';

  @override
  String get adminNetworkingTitle => 'Mreženje';

  @override
  String get adminNetworkingRestartWarning =>
      'Spremembe omrežnih nastavitev bodo morda zahtevale ponovni zagon strežnika.';

  @override
  String get adminNetworkingRemoteAccess => 'Omogoči oddaljeni dostop';

  @override
  String get adminNetworkingPorts => 'Pristanišča';

  @override
  String get adminNetworkingHttpPort => 'HTTP vrata';

  @override
  String get adminNetworkingHttpsPort => 'vrata HTTPS';

  @override
  String get adminNetworkingEnableHttps => 'Omogoči HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Lokalno omrežje';

  @override
  String get adminNetworkingLocalAddresses => 'Naslovi lokalnega omrežja';

  @override
  String get adminNetworkingAddressHint => 'npr. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Znani posredniki';

  @override
  String get adminNetworkingProxyHint => 'npr. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Seznam dovoljenih';

  @override
  String get adminNetworkingBlacklist => 'Črni seznam';

  @override
  String get adminNetworkingAddEntry => 'Dodaj vnos';

  @override
  String get adminBrandingTitle => 'Znamčenje';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Zavrnitev odgovornosti za prijavo';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML prikazan pod obrazcem za prijavo';

  @override
  String get adminBrandingCustomCss => 'CSS po meri';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS po meri, uporabljen za spletni vmesnik';

  @override
  String get adminBrandingEnableSplash => 'Omogoči začetni zaslon';

  @override
  String get adminBrandingSplashUpload => 'Naloži sliko';

  @override
  String get adminBrandingSplashUploaded => 'Uvodni zaslon je posodobljen';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Uvodnega zaslona ni bilo mogoče naložiti';

  @override
  String get adminBrandingSplashDeleted => 'Uvodni zaslon je odstranjen';

  @override
  String get adminBrandingNoSplash => 'Ni uvodnega zaslona po meri';

  @override
  String get adminPlaybackHwAccel => 'Strojni pospešek';

  @override
  String get adminPlaybackHwAccelLabel => 'Strojno pospeševanje';

  @override
  String get adminPlaybackEnableHwEncoding => 'Omogoči strojno kodiranje';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Omogoči dekodiranje strojne opreme za:';

  @override
  String get adminPlaybackQsvDevice => 'Naprava QSV';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Omogoči izboljšani dekodirnik NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Prednostno uporabi izvorni sistemski strojni dekodirnik';

  @override
  String get adminPlaybackColorDepth => 'Barvna globina strojnega dekodiranja';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bitno dekodiranje HEVC';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bitno dekodiranje VP9';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      '8/10-bitno dekodiranje HEVC RExt';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      '12-bitno dekodiranje HEVC RExt';

  @override
  String get adminPlaybackHwEncodingSection => 'Strojno kodiranje';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Dovoli kodiranje HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Dovoli kodiranje AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Omogoči Intelov nizkoenergijski kodirnik H.264';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Omogoči Intelov nizkoenergijski kodirnik HEVC';

  @override
  String get adminPlaybackToneMapping => 'Preslikava tonov';

  @override
  String get adminPlaybackEnableTonemapping => 'Omogoči preslikavo tonov';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Omogoči preslikavo tonov VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Omogoči preslikavo tonov VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algoritem preslikave tonov';

  @override
  String get adminPlaybackTonemappingMode => 'Način preslikave tonov';

  @override
  String get adminPlaybackTonemappingRange => 'Obseg preslikave tonov';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Zmanjšanje nasičenosti pri preslikavi tonov';

  @override
  String get adminPlaybackTonemappingPeak => 'Vrh preslikave tonov';

  @override
  String get adminPlaybackTonemappingParam => 'Parameter preslikave tonov';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Svetlost preslikave tonov VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Kontrast preslikave tonov VPP';

  @override
  String get adminPlaybackPresetsQuality => 'Prednastavitve in kakovost';

  @override
  String get adminPlaybackEncoderPreset => 'Prednastavitev kodirnika';

  @override
  String get adminPlaybackH264Crf => 'CRF kodiranja H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF kodiranja H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Način razpletanja';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Podvoji hitrost sličic pri razpletanju';

  @override
  String get adminPlaybackAudioSection => 'Zvok';

  @override
  String get adminPlaybackEnableAudioVbr => 'Omogoči zvočno kodiranje VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Ojačitev zmiksanega zvoka';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algoritem zmiksanja v stereo';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Največja velikost vrste za multipleksiranje';

  @override
  String get adminPlaybackAutoOption => 'Samodejno';

  @override
  String get adminPlaybackEncoding => 'Kodiranje';

  @override
  String get adminPlaybackEncodingThreads => 'Kodiranje niti';

  @override
  String get adminPlaybackFallbackFont => 'Omogoči nadomestno pisavo';

  @override
  String get adminPlaybackFallbackFontPath => 'Nadomestna pot pisave';

  @override
  String get adminPlaybackStreaming => 'Pretakanje';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Zvočne knjige';

  @override
  String get adminResumeMinAudiobookPct =>
      'Najmanjši odstotek nadaljevanja zvočne knjige';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Največji odstotek nadaljevanja zvočne knjige';

  @override
  String get adminStreamingBitrateLimit =>
      'Omejitev bitne hitrosti oddaljenega odjemalca (Mb/s)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Pustite prazno ali 0 za neomejeno';

  @override
  String get adminTrickplayHwAccel => 'Omogoči strojno pospeševanje';

  @override
  String get adminTrickplayHwEncoding => 'Omogoči strojno kodiranje';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Omogoči ekstrakcijo samo ključnih okvirjev';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Hitrejši, vendar nižja natančnost';

  @override
  String get adminTrickplayNonBlocking => 'Brez blokiranja';

  @override
  String get adminTrickplayBlocking => 'Blokiranje';

  @override
  String get adminTrickplayPriorityHigh => 'visoko';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Nad normalno';

  @override
  String get adminTrickplayPriorityNormal => 'normalno';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Pod normalno';

  @override
  String get adminTrickplayPriorityIdle => 'nedejaven';

  @override
  String get adminTrickplayImageSettings => 'Nastavitve slike';

  @override
  String get adminTrickplayInterval => 'Interval (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Kako pogosto zajemati okvirje';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Širine slikovnih pik, ločenih z vejico (npr. 320)';

  @override
  String get adminTrickplayQuality => 'Kakovost';

  @override
  String get adminTrickplayQScale => 'Lestvica kakovosti';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Nižje vrednosti = boljša kakovost, večje datoteke';

  @override
  String get adminTrickplayJpegQuality => 'Kakovost JPEG';

  @override
  String get adminTrickplayProcessing => 'Obdelava';

  @override
  String get adminTasksEmpty => 'Ni načrtovanih opravil';

  @override
  String get adminTasksNoFilterMatch =>
      'Nobeno opravilo se ne ujema s trenutnim filtrom';

  @override
  String get adminTaskCancelling => 'Preklic...';

  @override
  String get adminTaskRunning => 'Teče ...';

  @override
  String get adminTaskNeverRun => 'Nikoli ne teci';

  @override
  String get adminTaskStop => 'Ustavi';

  @override
  String get adminRunningTasks => 'Opravila v teku';

  @override
  String get adminTaskRun => 'Teči';

  @override
  String get adminTaskDetailLastExecution => 'Zadnja usmrtitev';

  @override
  String get adminTaskDetailStarted => 'Začelo';

  @override
  String get adminTaskDetailEnded => 'Končano';

  @override
  String get adminTaskDetailDuration => 'Trajanje';

  @override
  String get adminTaskDetailErrorLabel => 'Napaka:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Dnevno ob $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Vsak $day ob $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Vsakih $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'Ob zagonu aplikacije';

  @override
  String get adminTaskTriggerTypeDaily => 'Dnevno';

  @override
  String get adminTaskTriggerTypeWeekly => 'Tedensko';

  @override
  String get adminTaskTriggerTypeInterval => 'V intervalu';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interval';

  @override
  String get adminTaskTriggerEveryHour => 'Vsako uro';

  @override
  String get adminTaskTriggerEvery6Hours => 'Vsakih 6 ur';

  @override
  String get adminTaskTriggerEvery12Hours => 'Vsakih 12 ur';

  @override
  String get adminTaskTriggerEvery24Hours => 'Vsakih 24 ur';

  @override
  String get adminTaskTriggerEvery2Days => 'Vsaka 2 dni';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ur',
      few: '$count ure',
      two: '$count uri',
      one: '1 ura',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Čas';

  @override
  String get adminTaskTriggerNoLimit => 'Brez omejitev';

  @override
  String get adminActivityJustNow => 'Pravkar';

  @override
  String get adminActivityLastHour => 'Zadnja ura';

  @override
  String get adminActivityToday => 'Danes';

  @override
  String get adminActivityYesterday => 'včeraj';

  @override
  String get adminActivityOlder => 'Starejši';

  @override
  String adminActivityDaysAgo(int days) {
    return 'pred $days d';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'pred $hours h';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'pred $minutes min';
  }

  @override
  String get adminActivityNow => 'zdaj';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours h';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days d';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day. $month.';
  }

  @override
  String get adminTrickplayDescription =>
      'Konfigurirajte generiranje slike trickplay za sličice predogleda iskanja.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Javna vrata HTTPS';

  @override
  String get adminNetworkingBaseUrl => 'Osnovni URL';

  @override
  String get adminNetworkingBaseUrlHint => 'npr. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Javna vrata HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Zahtevaj HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Preusmeri vse oddaljene zahteve na HTTPS. Nima učinka, če strežnik nima veljavnega potrdila.';

  @override
  String get adminNetworkingCertPassword => 'Geslo potrdila';

  @override
  String get adminNetworkingIpSettings => 'Nastavitve IP';

  @override
  String get adminNetworkingEnableIpv4 => 'Omogoči IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Omogoči IPv6';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Omogoči samodejno preslikavo vrat';

  @override
  String get adminNetworkingLocalSubnets => 'Omrežja LAN';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Z vejico ali novo vrstico ločen seznam IP naslovov ali podomrežij CIDR, ki se obravnavajo kot lokalno omrežje.';

  @override
  String get adminNetworkingPublishedUris => 'Objavljeni URI-ji strežnika';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Preslikajte podomrežje ali naslov na objavljen URL, npr. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Pot potrdila';

  @override
  String get adminNetworkingRemoteIpFilter => 'Oddaljeni IP filter';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Oddaljeni IP filter';

  @override
  String get adminPlaybackVaapiDevice => 'Naprava VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = samodejno';

  @override
  String get adminPlaybackTranscodeTempPath => 'Začasna pot prekodiranja';

  @override
  String get adminPlaybackSegmentDeletion => 'Dovoli brisanje segmenta';

  @override
  String get adminPlaybackSegmentKeep => 'Ohranjanje segmenta (sekunde)';

  @override
  String get adminPlaybackThrottleBuffering => 'Medpomnilnik plina';

  @override
  String get adminPlaybackThrottleDelay => 'Zakasnitev omejevanja (sekunde)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Dovoli sprotno luščenje podnapisov';

  @override
  String get adminResumeMinPct => 'Najmanjši odstotek nadaljevanja';

  @override
  String get adminResumeMinPctSubtitle =>
      'Vsebino je treba predvajati nad tem odstotkom, da shranite napredek';

  @override
  String get adminResumeMaxPct => 'Največji odstotek nadaljevanja';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Vsebina se po tem odstotku šteje za v celoti predvajano';

  @override
  String get adminResumeMinDuration =>
      'Minimalno trajanje nadaljevanja (sekunde)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Elementov, krajših od tega, ni mogoče nadaljevati';

  @override
  String get adminTrickplayScanBehavior => 'Vedenje skeniranja';

  @override
  String get adminTrickplayProcessPriority => 'Prednost postopka';

  @override
  String get adminTrickplayTileWidth => 'Širina ploščice';

  @override
  String get adminTrickplayTileHeight => 'Višina ploščice';

  @override
  String get adminTrickplayProcessThreads => 'Obdelajte niti';

  @override
  String get adminTrickplayWidthResolutions => 'Ločljivosti širine';

  @override
  String get adminMetadataDefault => 'Privzeto';

  @override
  String get adminMetadataContentTypeUpdated => 'Vrsta vsebine posodobljena';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Vrste vsebine ni bilo mogoče posodobiti: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Prag počasnega odziva (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Omogoči opozorila o počasnem odzivu';

  @override
  String get adminGeneralQuickConnect => 'Omogoči Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Strežnik';

  @override
  String get adminGeneralSectionMetadata => 'Metapodatki';

  @override
  String get adminGeneralSectionPaths => 'Poti';

  @override
  String get adminGeneralSectionPerformance => 'Zmogljivost';

  @override
  String get adminGeneralCachePath => 'Pot predpomnilnika';

  @override
  String get adminGeneralMetadataPath => 'Pot do metapodatkov';

  @override
  String get adminGeneralServerName => 'Ime strežnika';

  @override
  String get adminGeneralDisplayLanguage => 'Prednostni jezik prikaza';

  @override
  String get adminSettingsLoadFailed => 'Nastavitev ni bilo mogoče naložiti';

  @override
  String get adminDiscover => 'Odkrij';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Preslikav ni bilo mogoče posodobiti: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Časovna omejitev: $duration';
  }

  @override
  String get folders => 'Mape';

  @override
  String get libraries => 'Knjižnice';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay onemogočen';

  @override
  String get syncPlayDisabledMessage =>
      'Omogočite SyncPlay v nastavitvah za uporabo sinhroniziranega predvajanja.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Strežnik ni podprt';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay zahteva strežnik Jellyfin. Trenutni strežnik tega ne podpira.';

  @override
  String get syncPlayGroupFallbackName => 'Skupina SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'Skupina SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# udeležencev',
      few: '# udeleženci',
      two: '# udeleženca',
      one: '# udeleženec',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignoriraj čakanje';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Ne zadržujte skupine, medtem ko ta naprava medpomnilnik';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Nadaljujte lokalno, ne da bi čakali na počasne člane';

  @override
  String get syncPlayRepeat => 'ponovi';

  @override
  String get syncPlayRepeatOne => 'ena';

  @override
  String get syncPlayShuffleModeShuffled => 'Premešano';

  @override
  String get syncPlayShuffleModeSorted => 'Razvrščeno';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Sinhroniziraj trenutno čakalno vrsto predvajanja';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Zamenjajte skupinsko čakalno vrsto s tem, kar se predvaja lokalno';

  @override
  String get syncPlayLeaveGroup => 'Zapusti skupino';

  @override
  String get syncPlayGroupQueue => 'Skupinska čakalna vrsta';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Element $index';
  }

  @override
  String get syncPlayPlayNow => 'Igraj zdaj';

  @override
  String get syncPlayCreateNewGroup => 'Ustvarite novo skupino';

  @override
  String get syncPlayGroupName => 'Ime skupine';

  @override
  String get syncPlayDefaultGroupName => 'Moja skupina SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Ustvari skupino';

  @override
  String get syncPlayAvailableGroups => 'Razpoložljive skupine';

  @override
  String get syncPlayNoGroupsAvailable => 'Ni na voljo nobene skupine';

  @override
  String get syncPlayJoinGroupQuestion => 'Se pridružite skupini SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Če se pridružite skupini SyncPlay, lahko zamenjate trenutno čakalno vrsto predvajanja. Nadaljevati?';

  @override
  String get syncPlayJoin => 'Pridruži se';

  @override
  String get syncPlayStateIdle => 'nedejaven';

  @override
  String get syncPlayStateWaiting => 'Čakanje';

  @override
  String get syncPlayStatePaused => 'Zaustavljeno';

  @override
  String get syncPlayStatePlaying => 'Igranje';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName se je pridružil skupini SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName je zapustil skupino SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Dostop do SyncPlay zavrnjen';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Nimate dostopa do enega ali več elementov v tej skupini SyncPlay. Prosite lastnika skupine, da preveri dovoljenja za knjižnico, ali izberite drugo čakalno vrsto.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Sinhroniziranje predvajanja s skupino $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Glasovno iskanje ni na voljo.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Videoposnetek se ni zagnal';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Ta videoposnetek Dolby Vision se ni zagnal v tej napravi. Želite poskusiti znova z različico, pripravljeno za to napravo?';

  @override
  String get retryWithTranscode => 'Predvajaj združljivo različico';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision ni podprt';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Ta naprava ne more neposredno prikazati Dolby Vision. Predvajajte videoposnetek v HDR10 ali predvajajte različico, pripravljeno za to napravo.';

  @override
  String get rememberMyChoice => 'Zapomni si mojo izbiro';

  @override
  String get playHdr10Fallback => 'Predvajajte nadomestni HDR10';

  @override
  String get requestTranscode => 'Predvajaj združljivo različico';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'odkritih # vrstic',
      few: 'odkrite # vrstice',
      two: 'odkriti # vrstici',
      one: 'odkrita # vrstica',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Poglej vse';

  @override
  String get noItems => 'Ni predmetov';

  @override
  String get switchUser => 'Preklopi uporabnika';

  @override
  String get remoteControl => 'Daljinski upravljalnik';

  @override
  String get mediaBarLoading => 'Nalaganje medijske vrstice ...';

  @override
  String get mediaBarError => 'Medijske vrstice ni bilo mogoče naložiti';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Povezan z internetom, vendar trenutni strežnik ni na voljo.';

  @override
  String get offlineNoInternet =>
      'Ste brez povezave. Na voljo je samo prenesena vsebina.';

  @override
  String get offlineFileNotAvailable => 'Datoteka ni na voljo';

  @override
  String get offlineSwitchServer => 'Zamenjaj strežnik';

  @override
  String get offlineSavedMedia => 'Shranjeni mediji';

  @override
  String get offlineBannerTitle => 'Niste povezani';

  @override
  String get offlineBannerSubtitle => 'Prikazani so vaši prenosi';

  @override
  String get offlineBannerAction => 'Prenosi';

  @override
  String get serverUnreachableBannerTitle => 'Strežnik ni dosegljiv';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Predvajanje iz prenosov, dokler se ne vrne';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Oddaljeno predvajanje';

  @override
  String castControlFailed(String error) {
    return 'Upravljanje predvajanja na napravi ni uspelo: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Upravljanje $kind';
  }

  @override
  String get castDeviceVolume => 'Glasnost naprave';

  @override
  String get castVolumeUnavailable => 'Ni na voljo';

  @override
  String castStopKind(String kind) {
    return 'Ustavi $kind';
  }

  @override
  String get audioLabel => 'Avdio';

  @override
  String get subtitlesLabel => 'Podnapisi';

  @override
  String get pinConfirmTitle => 'Potrdite PIN';

  @override
  String get pinSetTitle => 'Nastavite PIN';

  @override
  String get pinEnterTitle => 'Vnesite PIN';

  @override
  String get pinReenterToConfirm => 'Za potrditev znova vnesite PIN';

  @override
  String pinEnterNDigit(int length) {
    return 'Vnesite $length-mestno kodo PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Vnesite svojo $length-mestno kodo PIN';
  }

  @override
  String get pinIncorrect => 'Napačen PIN';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'PIN-a se ne ujemata';

  @override
  String get pinForgot => 'Ste pozabili PIN?';

  @override
  String get pinClear => 'Počisti';

  @override
  String get pinBackspace => 'vračalka';

  @override
  String get quickConnectAuthorized => 'Zahteva Quick Connect je odobrena.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Koda Quick Connect je neveljavna ali potekla.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect ni podprt na tem strežniku.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Kode Quick Connect ni bilo mogoče avtorizirati.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect je na tem strežniku onemogočen.';

  @override
  String get quickConnectForbidden =>
      'Vaš račun ne more odobriti te zahteve Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Kode Quick Connect ni bilo mogoče najti. Poskusite z novo kodo.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect ni uspel: $message';
  }

  @override
  String get quickConnectEnterCode => 'Vnesite kodo';

  @override
  String get quickConnectAuthorize => 'Pooblasti';

  @override
  String remoteCommandFailed(String error) {
    return 'Ukaz ni uspel: $error';
  }

  @override
  String get remoteControlTitle => 'Daljinski upravljalnik';

  @override
  String get remoteFailedToLoadSessions => 'Nalaganje sej ni uspelo';

  @override
  String get remoteNoSessions => 'Ni nadzorovanih sej';

  @override
  String get remoteStartPlayback => 'Začnite predvajanje na drugi napravi';

  @override
  String get unknownUser => 'Neznano';

  @override
  String get unknownItem => 'Neznano';

  @override
  String get remoteNothingPlaying => 'Na tej seji se nič ne predvaja';

  @override
  String get castingStarted => 'Predvajanje se je začelo v izbrani napravi';

  @override
  String castingFailed(String error) {
    return 'Predvajanja na napravi ni bilo mogoče začeti: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices =>
      'Na voljo ni nobena naprava za oddaljeno predvajanje.';

  @override
  String get noRemoteDevicesIos =>
      'Na voljo ni nobena naprava za oddaljeno predvajanje.\n\nV sistemu iOS cilji AirPlay morda niso na voljo v simulatorju.';

  @override
  String get trackActionPlayNext => 'Predvajaj naprej';

  @override
  String get trackActionAddToQueue => 'Dodaj v čakalno vrsto';

  @override
  String get trackActionAddToPlaylist => 'Dodaj na seznam predvajanja';

  @override
  String get trackActionCancelDownload => 'Prekliči prenos';

  @override
  String get trackActionDeleteFromPlaylist => 'Izbriši s seznama predvajanja';

  @override
  String get trackActionMoveUp => 'Premakni gor';

  @override
  String get trackActionMoveDown => 'Premakni navzdol';

  @override
  String get trackActionRemoveFromFavorites => 'Odstrani iz priljubljenih';

  @override
  String get trackActionAddToFavorites => 'Dodaj med priljubljene';

  @override
  String get trackActionGoToAlbum => 'Pojdite na Album';

  @override
  String get trackActionGoToArtist => 'Pojdite na Umetnik';

  @override
  String trackActionDownloading(String name) {
    return 'Prenašanje $name...';
  }

  @override
  String get trackActionDeletedFile => 'Izbrisana prenesena datoteka';

  @override
  String get trackActionDeleteFileFailed =>
      'Prenesene datoteke ni bilo mogoče izbrisati';

  @override
  String get shuffleBy => 'Premešaj po';

  @override
  String get shuffleSelectLibrary => 'Izberite Knjižnica';

  @override
  String get shuffleSelectGenre => 'Izberite žanr';

  @override
  String get shuffleLibrary => 'Knjižnica';

  @override
  String get shuffleGenre => 'Žanr';

  @override
  String get shuffleNoLibraries => 'Na voljo ni združljivih knjižnic.';

  @override
  String get shuffleNoGenres =>
      'Za ta način naključnega predvajanja ni bilo mogoče najti zvrsti.';

  @override
  String get posterDisplayTitle => 'Zaslon';

  @override
  String get posterImageType => 'Vrsta slike';

  @override
  String get imageTypePoster => 'Plakat';

  @override
  String get imageTypeThumbnail => 'Sličica';

  @override
  String get imageTypeBanner => 'Pasica';

  @override
  String get playlistAddFailed => 'Ni bilo mogoče dodati na seznam predvajanja';

  @override
  String get playlistCreateFailed =>
      'Seznama predvajanja ni bilo mogoče ustvariti';

  @override
  String get playlistNew => 'Nov seznam predvajanja';

  @override
  String get playlistCreate => 'Ustvari';

  @override
  String get playlistCreateNew => 'Ustvari nov seznam predvajanja';

  @override
  String get playlistNoneFound => 'Ni seznamov predvajanja';

  @override
  String get addToPlaylist => 'Dodaj na seznam predvajanja';

  @override
  String get lyricsNotAvailable => 'Na voljo ni nobenega besedila';

  @override
  String get upNext => 'Naprej';

  @override
  String get playNext => 'Predvajaj naprej';

  @override
  String get stillWatchingContent => 'Predvajanje je zaustavljeno. še gledaš?';

  @override
  String get stillWatchingStop => 'Ustavi';

  @override
  String get stillWatchingContinue => 'Nadaljuj';

  @override
  String skipSegment(String segment) {
    return 'Preskoči $segment';
  }

  @override
  String get liveTv => 'TV v živo';

  @override
  String get continueWatchingAndNextUp => 'Nadaljuj z ogledom in naprej';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Prenašanje $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Prenašanje $fileName';
  }

  @override
  String get nextEpisode => 'Naslednja epizoda';

  @override
  String get moreFromThisSeason => 'Več iz te sezone';

  @override
  String get playerTooltipPlaybackSpeed => 'Hitrost predvajanja';

  @override
  String get playerTooltipCastControls => 'Cast kontrole';

  @override
  String get playerTooltipPlaybackQuality => 'Bitna hitrost';

  @override
  String get playerTooltipEnterFullscreen => 'Vnesite celozaslonski način';

  @override
  String get playerTooltipExitFullscreen => 'Izhod iz celozaslonskega načina';

  @override
  String get playerTooltipFloatOnTop => 'Lebdi na vrhu';

  @override
  String get playerTooltipExitFloatOnTop => 'Onemogoči lebdenje na vrhu';

  @override
  String get playerTooltipLockLandscape => 'Zakleni pokrajino';

  @override
  String get playerTooltipUnlockOrientation => 'Dovoli vrtenje';

  @override
  String get playerTooltipPrevious => 'Prejšnji';

  @override
  String get playerTooltipSeekBack => 'Išči nazaj';

  @override
  String get playerTooltipSeekForward => 'Išči naprej';

  @override
  String get contextMenuMarkWatched => 'Označi kot gledano';

  @override
  String get contextMenuMarkUnwatched => 'Označi kot neogledano';

  @override
  String get contextMenuAddToFavorites => 'Dodaj med priljubljene';

  @override
  String get contextMenuRemoveFromFavorites => 'Odstrani iz priljubljenih';

  @override
  String get contextMenuGoToSeries => 'Pojdite na Serije';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Skrij iz Nadaljuj z gledanjem';

  @override
  String get contextMenuHideFromNextUp => 'Skrij iz Sledi';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Dodaj v zbirko';

  @override
  String get settingsAdministrationSubtitle =>
      'Dostop do skrbniške plošče strežnika';

  @override
  String get settingsAccountSecurity => 'Račun in varnost';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Preverjanje pristnosti, koda PIN in starševski nadzor';

  @override
  String get settingsPersonalization => 'Personalizacija';

  @override
  String get settingsPersonalizationSubtitle =>
      'Tema, navigacija, domače vrstice in vidnost knjižnice';

  @override
  String get settingsDynamicContent => 'Dinamična vsebina';

  @override
  String get settingsDynamicContentSubtitle =>
      'Medijska vrstica in vizualni prekrivki';

  @override
  String get settingsPlaybackSyncplay => 'Predvajanje in SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Avdio/video nastavitve, podnapisi, prenosi in kontrolniki SyncPlay';

  @override
  String get settingsIntegrationsSubtitle =>
      'Sinhronizacija nastavitev, „Odkrij“, ocene in drugo';

  @override
  String get settingsAboutSubtitle =>
      'Različica aplikacije, pravne informacije in krediti';

  @override
  String get settingsAuthenticationSection => 'AVTENTIKACIJA';

  @override
  String get settingsSortServersBy => 'Razvrsti strežnike po';

  @override
  String get settingsLastUsed => 'Nazadnje uporabljeno';

  @override
  String get settingsAlphabetical => 'Abecedno';

  @override
  String get settingsConnectionSection => 'POVEZAVA';

  @override
  String get settingsAllowSelfSignedCerts => 'Dovoli samopodpisana potrdila';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Zaupaj strežnikom s samopodpisanimi potrdili TLS ali potrdili zasebnega overitelja. Omogočite samo za strežnike, ki jih upravljate sami. S tem onemogočite preverjanje potrdil za vse povezave.';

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
  String get settingsPrivacyAndSafetySection => 'ZASEBNOST IN VARNOST';

  @override
  String get settingsBlockedRatings => 'Blokirane ocene';

  @override
  String get settingsGeneralStyle => 'Splošni slog';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Tematski poudarki, ozadja, indikatorji gledanja in tematska glasba';

  @override
  String get settingsDetailsScreen => 'Zaslon s podrobnostmi';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Slog, zabrisanost ozadja in vedenje zavihkov';

  @override
  String get settingsHomePage => 'Domača stran';

  @override
  String get settingsHomePageSubtitle =>
      'Razdelki, vrste slik, prekrivni elementi in predogledi medijev';

  @override
  String get settingsLibrariesSubtitle =>
      'Vidnost knjižnice, pogled mape in večstrežniško delovanje';

  @override
  String get settingsTwentyFourHourClock => '24-urna ura';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Uporabite 24-urno oblikovanje časa, kjer koli je prikazana ura';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Pokaži gumb za naključno predvajanje v navigacijski vrstici';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Pokaži gumb zvrsti v navigacijski vrstici';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Pokažite gumb priljubljenih v navigacijski vrstici';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Prikažite gumb za knjižnice v navigacijski vrstici';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Prikaži gumb „Odkrij“ v navigacijski vrstici';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Vedno prikaži besedilne oznake v zgornji navigacijski vrstici';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Preklopi vidnost domače strani na knjižnico. Znova zaženite Moon TV, da spremembe začnejo veljati.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Medijska vrstica in lokalni predogledi';

  @override
  String get settingsVisualOverlays => 'Vizualne prekrivke';

  @override
  String get settingsSeasonalSurprise => 'Sezonsko presenečenje';

  @override
  String get settingsMetadataAndRatings => 'Metapodatki in ocene';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase omogoča integracije na strani strežnika, vključno z dodatnimi viri ocen, zahtevami prek „Odkrij“ in sinhroniziranimi nastavitvami.';

  @override
  String get settingsOfflineDownloads => 'Prenosi brez povezave';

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
  String get settingsHigh => 'visoko';

  @override
  String get settingsLow => 'Nizka';

  @override
  String get settingsCustomPath => 'Pot po meri';

  @override
  String get settingsEnterDownloadFolderPath => 'Vnesite pot do mape za prenos';

  @override
  String get settingsConcurrentDownloads => 'Sočasni prenosi';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Največje število elementov za prenos hkrati.';

  @override
  String get settingsAppInfo => 'INFORMACIJE O APLIKACIJI';

  @override
  String get settingsJoinDiscord => 'Pridružite se Discordu';

  @override
  String get settingsJoinDiscordSubtitle => 'Klepetajte s skupnostjo';

  @override
  String get settingsJoinTheDiscord => 'Pridružite se Discordu';

  @override
  String get settingsSupportMoonfin => 'Podprite Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle => 'Kupite razvijalcu kavo';

  @override
  String get settingsLegal => 'PRAVNO';

  @override
  String get settingsLicenses => 'Licence';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Obvestila o odprtokodnih licencah';

  @override
  String get settingsPrivacyPolicy => 'Politika zasebnosti';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Kako Moon TV ravna z vašimi podatki';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Preverite posodobitve';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Preverite najnovejšo izdajo Moon TV';

  @override
  String get settingsPoweredByFlutter => 'Poganja Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# licenčnih obvestil',
      few: '# licenčna obvestila',
      two: '# licenčni obvestili',
      one: '# licenčno obvestilo',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Filter vrste vsebine naključno';

  @override
  String get settingsVideoPlaybackPreferences => 'Nastavitve predvajanja videa';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Osnovni video motor in nastavitve kakovosti pretakanja';

  @override
  String get settingsAudioPreferences => 'Nastavitve zvoka';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Možnosti zvočnih posnetkov, obdelave in prehoda';

  @override
  String get settingsAutomationAndQueue => 'Avtomatizacija in čakalna vrsta';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Avtomatizirano predvajanje in zaporedje';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Kakovost prenosa, omejitve prostora za shranjevanje in velikost čakalne vrste';

  @override
  String get settingsSyncplaySubtitle =>
      'Logika sinhronizacije za skupinske seje';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Posebne funkcije predvajalnika. Uporabljajte previdno, saj lahko nekatere možnosti povzročijo težave pri predvajanju';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Preskočiti uvodne in končne elemente?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Odštevanje predstavnostnih odsekov';

  @override
  String get settingsProgressBar => 'Vrstica napredka';

  @override
  String get settingsTimer => 'Časovnik';

  @override
  String get settingsBoth => 'Oba';

  @override
  String get settingsNone => 'Brez';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Poziv uporabniku';

  @override
  String get settingsSkip => 'Preskoči';

  @override
  String get settingsDoNothing => 'Naredi nič';

  @override
  String get settingsMaxBitrateDescription =>
      'Omejite bitno hitrost pretakanja. Vse nad to mejo bo pretvorjeno, da bo ustrezalo.';

  @override
  String get settingsMaxResolutionDescription =>
      'Omejite največjo ločljivost, ki jo bo zahteval predvajalnik. Vse z višjo ločljivostjo bo pretvorjeno navzdol nanjo.';

  @override
  String get settingsPlayerZoomDescription =>
      'Kako naj se videoposnetek prilagodi velikosti zaslona.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Mehanizem predvajanja (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Izberite privzeti mehanizem predvajanja v napravah Android TV. Spremembe veljajo za naslednjo sejo predvajanja.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (priporočeno)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (podedovano)';

  @override
  String get settingsDolbyVisionFallback => 'Nadomestni Dolby Vision';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Obnašanje naslovov Dolby Vision v napravah brez dekodiranja Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Vsakič vprašaj';

  @override
  String get settingsPreferHdr10Fallback => 'Raje nadomestni HDR10';

  @override
  String get settingsPreferServerTranscode => 'Prednostno združljiva različica';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profil 7 Neposredna igra';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Nadzira, ali naj tokovi sloja izboljšave profila Dolby Vision 7 usmerjajo predvajanje.';

  @override
  String get settingsAutoAftkrtEnabled => 'Samodejno (omogočeno AFTKRT)';

  @override
  String get settingsEnabledOnThisDevice => 'Omogočeno v tej napravi';

  @override
  String get settingsDisabledPreferTranscode => 'Onemogočeno (raje prekodiraj)';

  @override
  String get settingsResumeRewindDescription =>
      'Za koliko sekund je treba previti nazaj pri nadaljevanju predvajanja (iz možnosti Nadaljuj z gledanjem ali strani z medijskim elementom)?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Za koliko sekund je treba previti nazaj, ko nadaljujete s predvajanjem po pritisku na gumb za premor?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Koliko sekund za skok nazaj po pritisku gumba za previjanje nazaj.';

  @override
  String get settingsOneSecond => '1 sekundo';

  @override
  String get settingsThreeSeconds => '3 sekunde';

  @override
  String get settingsFortyFiveSeconds => '45 sekund';

  @override
  String get settingsSixtySeconds => '60 sekund';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Za koliko sekund skočiti naprej po pritisku gumba za hitro premikanje naprej.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 na zunanji dekoder';

  @override
  String get settingsCinemaMode => 'Kinodvorana';

  @override
  String get settingsCinemaModeSubtitle =>
      'Predvajajte napovednike/predstave pred glavno funkcijo';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Razširjeno prikazuje celotno kartico z ilustracijo in opisom epizode. Minimalno prikazuje kompaktno prekrivno odštevanje. Onemogočeno v celoti skrije poziv.';

  @override
  String get settingsShort => 'Kratek';

  @override
  String get settingsLong => 'dolgo';

  @override
  String get settingsVeryLong => 'Zelo dolgo';

  @override
  String get settingsVideoStartDelay => 'Zakasnitev začetka videa';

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
  String get settingsLiveTvDirect => 'TV v živo neposredno';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Omogoči neposredno predvajanje za TV v živo';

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
  String get settingsOpenGroups => 'Odprite Skupine';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Ustvarite, pridružite se ali upravljajte skupine SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay omogočen';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Omogoči funkcije skupinskega gledanja';

  @override
  String get settingsSyncplayButton => 'Gumb SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Pokažite gumb SyncPlay v navigacijski vrstici';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Napredni popravek';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Omogoči natančno logiko sinhronizacije';

  @override
  String get settingsSyncplaySyncCorrection => 'Popravek sinhronizacije';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Samodejno prilagodite predvajanje, da ostanete sinhronizirani';

  @override
  String get settingsSyncplaySpeedToSync => 'Hitrost sinhronizacije';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Za sinhronizacijo uporabite prilagoditev hitrosti predvajanja';

  @override
  String get settingsSyncplaySkipToSync => 'Preskoči na sinhronizacijo';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Za sinhronizacijo uporabite iskanje';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Najmanjša zakasnitev hitrosti';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Zakasnitev največje hitrosti';

  @override
  String get settingsSyncplaySpeedDuration => 'Hitrost Trajanje';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Najmanjša zakasnitev preskoka';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Dodatni odmik';

  @override
  String get onNow => 'Vklopljeno zdaj';

  @override
  String get collections => 'Zbirke';

  @override
  String get lastPlayed => 'Nazadnje predvajano';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Latest $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Nedavno izdano – $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Samodejno predvajaj naslednjo epizodo';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Samodejno predvajaj naslednjo epizodo, ko je na voljo.';

  @override
  String get skipSilenceTitle => 'Preskakuj tišino';

  @override
  String get skipSilenceSubtitle =>
      'Samodejno preskoči tihe zvočne odseke, kadar to pretok podpira.';

  @override
  String get allowExternalAudioEffectsTitle => 'Dovoli zunanje zvočne učinke';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Aplikacijam z izenačevalnikom in učinki (npr. Wavelet) dovoli povezavo s predvajalnimi sejami Media3.';

  @override
  String get disableTunnelingTitle => 'Onemogoči tuneliranje';

  @override
  String get disableTunnelingSubtitle =>
      'Vsili predvajanje brez tuneliranja. Uporabno na napravah s prekinitvami zvoka in slike pri tuneliranju.';

  @override
  String get enableTunnelingTitle => 'Omogoči tuneliranje';

  @override
  String get enableTunnelingSubtitle =>
      'Napredno. Zvok in sliko usmeri po povezani strojni poti. Privzeto izklopljeno, ker na nekaterih napravah povzroča izpade zvoka in slike.';

  @override
  String get mapDolbyVisionP7Title => 'Preslikaj Dolby Vision profil 7 v HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Pretoke Dolby Vision profil 7 predvajaj kot HEVC, združljiv s HDR10, na napravah brez podpore za Dolby Vision.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Uporabi vgrajene sloge podnapisov';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Uporabi barve, pisave in postavitev, vgrajene v sled podnapisov. Onemogočite, če želite uporabiti svoje nastavitve sloga podnapisov.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Uporabi vgrajene velikosti pisave podnapisov';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Uporabi namige o velikosti pisave, vgrajene v sled podnapisov. Onemogočite, če želite uporabiti velikost podnapisov iz svojih nastavitev sloga.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Prikaži podrobnosti vsebine';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Prikaži podrobnosti izbranega elementa na vrhu strani knjižnice.';

  @override
  String get hideBackdropsInLibraries => 'Skrij ozadja med brskanjem?';

  @override
  String get useDetailedSubHeadings => 'Uporabi podrobne podnaslove';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Prikaži podrobno ali minimalno podvrstico na straneh knjižnice.';

  @override
  String get savedThemesDeleteDialogTitle =>
      'Ali želite izbrisati shranjeno temo?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Ali želite odstraniti »$themeName« iz predpomnilnika te naprave?';
  }

  @override
  String get themeStore => 'Trgovina s temami';

  @override
  String get themeStoreSubtitle =>
      'Brskajte po temah skupnosti in jih shranjujte';

  @override
  String get themeStoreDescription =>
      'Shranite temo, da jo boste lahko uporabljali kot druge shranjene teme.';

  @override
  String get themeStoreEmpty => 'Trenutno ni na voljo nobene teme.';

  @override
  String get themeStoreLoadFailed =>
      'Trgovine s temami ni bilo mogoče naložiti. Preverite povezavo in poskusite znova.';

  @override
  String get themeStoreSave => 'Shrani';

  @override
  String get themeStoreSaveAndApply => 'Shrani in uporabi';

  @override
  String get themeStoreSaved => 'Shranjeno';

  @override
  String get themeStoreInvalidMessage => 'Te teme ni bilo mogoče naložiti.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Tema »$themeName« je shranjena.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Tema »$themeName« je izbrisana iz te naprave.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Teme »$themeName« ni bilo mogoče izbrisati.';
  }

  @override
  String get savedThemesTitle => 'Shranjene teme';

  @override
  String get savedThemesDescription =>
      'To so teme, prenesene s trenutnega strežnika. Z brisanjem odstranite samo to lokalno kopijo.';

  @override
  String get savedThemesEmpty =>
      'Za ta strežnik ni bilo najdenih shranjenih tem.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Trenutno aktivna';
  }

  @override
  String get savedThemesDeleteTooltip => 'Izbriši shranjeno temo';

  @override
  String get savedThemesManageSubtitle =>
      'Upravljajte teme, prenesene v to napravo';

  @override
  String get themeEditor => 'Urejevalnik tem';

  @override
  String get themeEditorSubtitle =>
      'Odprite urejevalnik tem Moonfin v brskalniku';

  @override
  String get homeScreen => 'Domači zaslon';

  @override
  String get bottomBar => 'Spodnja vrstica';

  @override
  String get homeRowsStyleClassic => 'Klasični';

  @override
  String get homeRowsStyleModern => 'Sodobni';

  @override
  String get homeRowsSection => 'Vrstice na domači strani';

  @override
  String get homeRowDisplay => 'Prikaz vrstic na domači strani';

  @override
  String get homeRowSections => 'Razdelki vrstic na domači strani';

  @override
  String get homeRowToggles => 'Stikala vrstic na domači strani';

  @override
  String get homeRowTogglesSubtitle =>
      'Omogočite ali onemogočite kategorije vrstic na domači strani glede na knjižnice';

  @override
  String get homeRowTogglesDescription =>
      'Z vklopom spodnjih stikal prikažete vrstice v razdelkih domače strani.';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Klasični ohrani vrsto slike in informacijsko prekrivko za vsako vrstico. Sodobni uporablja vrstice s prehodom iz pokončne slike v ozadje.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Prikaži vrstice priljubljenih';

  @override
  String get displayFavoritesRowsSubtitle =>
      'V razdelkih domače strani prikaži vrstice Priljubljeni filmi, Priljubljene serije in druge priljubljene.';

  @override
  String get favoritesRowSorting => 'Razvrščanje vrstic priljubljenih';

  @override
  String get favoritesRowSortingDescription =>
      'Vrstice priljubljenih razvrstite po datumu dodajanja, datumu izida, po abecedi in drugih merilih.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Prikaži vrstice zbirk';

  @override
  String get displayCollectionsRowsSubtitle =>
      'V razdelkih domače strani prikaži vrstice zbirk.';

  @override
  String get collectionsRowSorting => 'Razvrščanje vrstic zbirk';

  @override
  String get collectionsRowSortingDescription =>
      'Vrstice zbirk razvrstite po datumu dodajanja, datumu izida, po abecedi in drugih merilih.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Prikaži vrstice žanrov';

  @override
  String get displayGenresRowsSubtitle =>
      'V razdelkih domače strani prikaži vrstice žanrov.';

  @override
  String get genresRowSorting => 'Razvrščanje vrstic žanrov';

  @override
  String get genresRowSortingDescription =>
      'Vrstice žanrov razvrstite po datumu dodajanja, datumu izida, po abecedi in drugih merilih.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Elementi v vrsticah žanrov';

  @override
  String get genresRowItemsDescription =>
      'V vrsticah žanrov prikaži filme, serije ali oboje.';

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
  String get displayPlaylistsRows => 'Prikaži vrstice seznamov predvajanja';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'V razdelkih domače strani prikaži vrstice seznamov predvajanja.';

  @override
  String get playlistsRowSorting => 'Razvrščanje vrstic seznamov predvajanja';

  @override
  String get playlistsRowSortingDescription =>
      'Vrstice seznamov predvajanja razvrstite po datumu dodajanja, datumu izida, po abecedi in drugih merilih.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Prikaži zvočne vrstice';

  @override
  String get displayAudioRowsSubtitle =>
      'V razdelkih domače strani prikaži zvočne vrstice.';

  @override
  String get audioRowsSorting => 'Razvrščanje zvočnih vrstic';

  @override
  String get audioRowsSortingDescription =>
      'Zvočne vrstice razvrstite po datumu dodajanja, datumu izida, po abecedi in drugih merilih.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Zvočni seznami predvajanja';

  @override
  String get appearance => 'Videz';

  @override
  String get layout => 'Postavitev';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Tipkovnica';

  @override
  String get navButtons => 'Gumbi';

  @override
  String get rendering => 'Izrisovanje';

  @override
  String get mpvConfiguration => 'Konfiguracija MPV';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Zunanja aplikacija za predvajanje';

  @override
  String get externalPlayerAppDescription =>
      'Nastavite zunanji predvajalnik, da omogočite možnost predvajanja z dolgim pritiskom';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Ob začetku predvajanja prikaži izbirnik aplikacij.';

  @override
  String get loadingInstalledPlayers =>
      'Nalaganje nameščenih predvajalnikov...';

  @override
  String get connection => 'Povezava';

  @override
  String get audioTranscodeTarget => 'Cilj prekodiranja zvoka';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Podprto na tej napravi';

  @override
  String get notSupportedOnThisDevice => 'Ni podprto na tej napravi';

  @override
  String get mediaPlayerBehavior => 'Vedenje predvajalnika';

  @override
  String get playbackEnhancements => 'Izboljšave predvajanja';

  @override
  String get alwaysOn => 'Vedno vklopljeno.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Zamenjaj gumb Preskoči odjavno špico s prikazom Sledi';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Namesto gumba Preskoči odjavno špico prikaži prekrivko Sledi.';

  @override
  String get playerRouting => 'Usmerjanje predvajalnika';

  @override
  String get preferSoftwareDecoders =>
      'Prednostno uporabi programske dekodirnike';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Uporabi FFmpeg (zvok) in libgav1 (AV1) pred strojnimi dekodirniki. Onemogočite, če preneha delovati zvočni passthrough prek HDMI.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Predvajanje videa odpri v izbrani zunanji aplikaciji na Android TV.';

  @override
  String get automaticQueuing => 'Samodejno uvrščanje v vrsto';

  @override
  String get preferSdhSubtitles => 'Prednostno uporabi podnapise SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Pri samodejni izbiri daj prednost sledem podnapisov SDH/CC.';

  @override
  String get webDiagnostics => 'Spletna diagnostika';

  @override
  String get webDiagnosticsTitle => 'Spletna diagnostika Moon TV';

  @override
  String get webDiagnosticsIntro =>
      'Na tej strani lahko diagnosticirate težave s povezljivostjo v brskalniku (CORS, mešana vsebina in nastavitve odkrivanja).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Zaznana napaka zaradi mešane vsebine';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Zaznana napaka CORS/preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV je zaznal, da stran HTTPS poskuša klicati URL strežnika prek HTTP. Brskalniki to zahtevo blokirajo, preden doseže vaš strežnik.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV je zaznal napako zahteve na ravni brskalnika, ki jo običajno povzročijo manjkajoče glave CORS ali preflight na predstavnostnem strežniku.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Ciljni URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Podrobnosti: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Trenutni kontekst izvajanja';

  @override
  String get webDiagnosticsOrigin => 'Origin';

  @override
  String get webDiagnosticsScheme => 'Shema';

  @override
  String get webDiagnosticsPluginMode => 'Način vtičnika';

  @override
  String get webDiagnosticsWebRtcScan => 'Pregled WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'Vsiljeni URL strežnika';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Privzeti URL strežnika';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'URL posredniškega strežnika za odkrivanje';

  @override
  String get notConfigured => 'ni nastavljeno';

  @override
  String get webDiagnosticsMixedContent => 'Mešana vsebina';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Ta stran je naložena prek HTTPS, vendar en ali več nastavljenih URL-jev uporablja HTTP. Brskalniki stranem HTTPS preprečujejo klice na vmesnike API prek HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Rešitev: predstavnostni strežnik ali posredniško končno točko ponudite prek HTTPS ali pa Moon TV nalagajte prek HTTP samo v zaupanja vrednih lokalnih omrežjih.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'V trenutnih nastavitvah izvajanja ni zaznane očitne konfiguracije z mešano vsebino.';

  @override
  String get webDiagnosticsCorsChecklist => 'Kontrolni seznam CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Dovolite origin brskalnika v Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• V Access-Control-Allow-Headers vključite Authorization, X-Emby-Authorization in X-Emby-Token.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Izpostavite Content-Range in Accept-Ranges za pretakanje in iskanje po posnetku.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Na zahteve OPTIONS preflight odgovarjajte s 204.';

  @override
  String get webDiagnosticsHeaderSnippetTitle => 'Primer glav (slog nginx)';

  @override
  String get note => 'Opomba';

  @override
  String get webDiagnosticsNonWebNote =>
      'Ta diagnostična pot je namenjena spletnim gradnjam. Če to vidite na drugi platformi, ta preverjanja morda ne veljajo.';

  @override
  String get backToServerSelect => 'Nazaj na izbiro strežnika';

  @override
  String get signOutAllUsers => 'Odjavi vse uporabnike';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Dovoljenje za mikrofon je trajno zavrnjeno. Omogočite ga v sistemskih nastavitvah.';

  @override
  String get voiceSearchPermissionRequired =>
      'Glasovno iskanje zahteva dovoljenje za mikrofon.';

  @override
  String get voiceSearchNoMatch => 'Nismo razumeli. Poskusite znova.';

  @override
  String get voiceSearchNoSpeechDetected =>
      'Zaznanega ni bilo nobenega govora.';

  @override
  String get voiceSearchMicrophoneError => 'Napaka mikrofona.';

  @override
  String get voiceSearchNeedsInternet => 'Glasovno iskanje potrebuje internet.';

  @override
  String get voiceSearchServiceBusy =>
      'Glasovna storitev je zasedena. Poskusite znova.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Dovoljenje za mikrofon je trajno zavrnjeno.';

  @override
  String get microphonePermissionDenied =>
      'Dovoljenje za mikrofon je zavrnjeno.';

  @override
  String get speechRecognitionUnavailable =>
      'Prepoznavanje govora na tej napravi ni na voljo.';

  @override
  String get openIosRoutePicker => 'Odpri izbirnik izhoda iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Izbirnik izhoda AirPlay na tej napravi ni na voljo.';

  @override
  String get videos => 'Videi';

  @override
  String get trailers => 'Napovedniki';

  @override
  String get programs => 'Oddaje';

  @override
  String get songs => 'Skladbe';

  @override
  String get photoAlbums => 'Foto albumi';

  @override
  String get photos => 'Fotografije';

  @override
  String get people => 'Osebe';

  @override
  String get recentlyReleasedEpisodes => 'Nedavno izdane epizode';

  @override
  String get watchAgain => 'Poglej znova';

  @override
  String get guestAppearances => 'Gostujoči nastopi';

  @override
  String get appearancesSeerr => 'Nastopi';

  @override
  String get crewContributionsSeerr => 'Prispevki ekipe';

  @override
  String get watchWithGroup => 'Glej s skupino';

  @override
  String get errors => 'Napake';

  @override
  String get warnings => 'Opozorila';

  @override
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Odpri v brskalniku';

  @override
  String get embeddedBrowserNotAvailable =>
      'Vgrajeni brskalnik na tej platformi ni na voljo.';

  @override
  String get adminRestartServerConfirmation =>
      'Ali ste prepričani, da želite znova zagnati strežnik?';

  @override
  String get adminShutdownServerConfirmation =>
      'Ali ste prepričani, da želite zaustaviti strežnik? Znova ga boste morali zagnati ročno.';

  @override
  String get internal => 'Notranje';

  @override
  String get idle => 'Nedejavno';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Ni najdenih uporabnikov';

  @override
  String get adminNoUsersMatchSearch =>
      'Vašemu iskanju ne ustreza noben uporabnik';

  @override
  String get adminNoDevicesFound => 'Ni najdenih naprav';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Trenutnim filtrom ne ustreza nobena naprava';

  @override
  String get passwordSet => 'Geslo je nastavljeno';

  @override
  String get noPasswordConfigured => 'Nastavljenega ni nobenega gesla';

  @override
  String get remoteAccess => 'Oddaljeni dostop';

  @override
  String get localOnly => 'Samo lokalno';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Analitike vsebin ni bilo mogoče naložiti';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Združena analitika po vseh predstavnostnih knjižnicah.';

  @override
  String get analyticsTopArtists => 'Najboljši izvajalci';

  @override
  String get analyticsTopAuthors => 'Najboljši avtorji';

  @override
  String get analyticsTopContributors => 'Najboljši sodelujoči';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count knjižnic',
      few: '$count knjižnice',
      two: '$count knjižnici',
      one: '1 knjižnica',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Za to izbiro še ni na voljo nobenih seštevkov indeksiranih vsebin.';

  @override
  String get analyticsLibraryDetails => 'Podrobnosti knjižnice';

  @override
  String get analyticsLibraryBreakdown => 'Razčlenitev knjižnic';

  @override
  String get analyticsNoLibrariesAvailable => 'Na voljo ni nobene knjižnice.';

  @override
  String get adminServerAdministrationTitle => 'Upravljanje strežnika';

  @override
  String get adminServerPathData => 'Podatki';

  @override
  String get adminServerPathImageCache => 'Predpomnilnik slik';

  @override
  String get adminServerPathCache => 'Predpomnilnik';

  @override
  String get adminServerPathLogs => 'Dnevniki';

  @override
  String get adminServerPathMetadata => 'Metapodatki';

  @override
  String get adminServerPathTranscode => 'Prekodiranje';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned => 'Ta strežnik ni vrnil nobenih poti.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent % porabljeno';
  }

  @override
  String get userActivity => 'Dejavnost uporabnikov';

  @override
  String get systemEvents => 'Sistemski dogodki';

  @override
  String get needsAttention => 'Zahteva pozornost';

  @override
  String get adminDrawerSectionServer => 'Strežnik';

  @override
  String get adminDrawerSectionPlayback => 'Predvajanje';

  @override
  String get adminDrawerSectionDevices => 'Naprave';

  @override
  String get adminDrawerSectionAdvanced => 'Napredno';

  @override
  String get adminDrawerSectionPlugins => 'Vtičniki';

  @override
  String get adminDrawerSectionLiveTv => 'TV v živo';

  @override
  String get homeVideos => 'Domači videi';

  @override
  String get mixedContent => 'Mešana vsebina';

  @override
  String get homeVideosAndPhotos => 'Domači videi in fotografije';

  @override
  String get mixedMoviesAndShows => 'Mešani filmi in serije';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Ni najdenih posnetkov';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'V arhivu .$extension ni najdenih slikovnih strani.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Vgrajeno izrisovanje ni uspelo ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Izrisovanje EPUB ni uspelo ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Manjka lokalna datoteka za bralnik: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status pri odpiranju podatkov knjige iz $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Na voljo ni nobene berljive končne točke knjige';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Nepodprta oblika stripovskega arhiva: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Vtičnik za razširjanje CBR na tej platformi ni na voljo.';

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
      'Arhiva .cbr ni bilo mogoče razširiti.';

  @override
  String get cb7ExtractionUnavailable =>
      'Razširjanje CB7 na tej platformi ni na voljo.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Vtičnik za razširjanje CB7 na tej platformi ni na voljo.';

  @override
  String get closeGenrePanel => 'Zapri ploščo žanrov';

  @override
  String get loadingShuffle => 'Nalaganje naključnega izbora...';

  @override
  String get libraryShuffleLabel => 'NAKLJUČNO IZ KNJIŽNICE';

  @override
  String get randomShuffleLabel => 'NAKLJUČNI IZBOR';

  @override
  String get genresShuffleLabel => 'NAKLJUČNO PO ŽANRU';

  @override
  String get autoHdrSwitching => 'Samodejno preklapljanje HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Samodejno omogoči HDR pri predvajanju videa HDR in ob izhodu obnovi način prikaza.';

  @override
  String get whenFullscreen => 'Na celotnem zaslonu';

  @override
  String get changeArtwork => 'Zamenjaj slikovno gradivo';

  @override
  String get missing => 'Manjka';

  @override
  String get transcodingLimits => 'Omejitve prekodiranja';

  @override
  String get clearAllArtworkButton =>
      'Ali želite počistiti vse slikovno gradivo?';

  @override
  String get clearAllArtworkWarning =>
      'Ali ste prepričani, da želite počistiti vse preneseno slikovno gradivo?';

  @override
  String get confirmClear => 'Potrdi čiščenje';

  @override
  String confirmClearMessage(String itemType) {
    return 'Ali ste prepričani, da želite počistiti element »$itemType«?';
  }

  @override
  String get uploadButton => 'Naložiti?';

  @override
  String get resolutionLabel => 'Ločljivost: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Prikaži samo slikovno gradivo v jeziku vmesnika';

  @override
  String get confirmClearAll => 'Potrdi čiščenje vsega';

  @override
  String get imageUploadSuccess => 'Slika je bila uspešno naložena!';

  @override
  String imageUploadFailed(String error) {
    return 'Slike ni bilo mogoče naložiti: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Slike ni bilo mogoče nastaviti: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Slike ni bilo mogoče izbrisati: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Vsega slikovnega gradiva ni bilo mogoče počistiti: $error';
  }

  @override
  String get yes => 'Da';

  @override
  String get posterCategory => 'Plakat';

  @override
  String get backdropsCategory => 'Ozadja';

  @override
  String get bannerCategory => 'Pasica';

  @override
  String get logoCategory => 'Logotip';

  @override
  String get thumbnailCategory => 'Sličica';

  @override
  String get artCategory => 'Grafika';

  @override
  String get discArtCategory => 'Grafika diska';

  @override
  String get screenshotCategory => 'Zaslonska slika';

  @override
  String get boxCoverCategory => 'Sprednja stran ovitka';

  @override
  String get boxRearCoverCategory => 'Zadnja stran ovitka';

  @override
  String get menuArtCategory => 'Grafika menija';

  @override
  String get confirmItemPoster => 'plakat';

  @override
  String get confirmItemBackdrop => 'ozadje';

  @override
  String get confirmItemBanner => 'pasica';

  @override
  String get confirmItemLogo => 'logotip';

  @override
  String get confirmItemThumbnail => 'sličica';

  @override
  String get confirmItemArt => 'grafika';

  @override
  String get confirmItemDiscArt => 'grafika diska';

  @override
  String get confirmItemScreenshot => 'zaslonska slika';

  @override
  String get confirmItemBoxCover => 'sprednja stran ovitka';

  @override
  String get confirmItemBoxRearCover => 'zadnja stran ovitka';

  @override
  String get confirmItemMenuArt => 'grafika menija';

  @override
  String get resolutionAll => 'Vse';

  @override
  String get resolutionHigh => 'Visoka (1080p+)';

  @override
  String get resolutionMedium => 'Srednja (720p)';

  @override
  String get resolutionLow => 'Nizka (<720p)';

  @override
  String get sources => 'Viri';

  @override
  String get audiobookChapters => 'Poglavja';

  @override
  String get audiobookBookmarks => 'Zaznamki';

  @override
  String get audiobookNotes => 'Zapiski';

  @override
  String get audiobookQueue => 'Vrsta';

  @override
  String get audiobookTimeline => 'Časovnica';

  @override
  String get audiobookTimelineEmpty => 'Časovnica je prazna';

  @override
  String get audiobookFocusedTimeline => 'Osredotočena časovnica';

  @override
  String get audiobookExportBookmarks => 'Izvozi zaznamke';

  @override
  String get audiobookExportNotes => 'Izvozi zapiske';

  @override
  String get audiobookExportAll => 'Izvozi vse';

  @override
  String audiobookExportSuccess(String path) {
    return 'Izvoženo v $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Izvoz ni uspel: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Besedilo';

  @override
  String get audiobookAddBookmark => 'Dodaj zaznamek';

  @override
  String get audiobookAddNote => 'Dodaj zapisek';

  @override
  String get audiobookEditNote => 'Uredi zapisek';

  @override
  String get audiobookNoteHint => 'Zapišite zapisek za ta trenutek';

  @override
  String get audiobookSleepTimer => 'Časovnik spanja';

  @override
  String get audiobookSleepOff => 'Izklopljeno';

  @override
  String get audiobookSleepEndOfChapter => 'Konec poglavja';

  @override
  String get audiobookSleepCustom => 'Po meri';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'še $remaining';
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
  String get audiobookPlaybackSpeed => 'Hitrost predvajanja';

  @override
  String get audiobookRemainingTime => 'Preostalo';

  @override
  String get audiobookElapsedTime => 'Preteklo';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Nazaj za $seconds s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Naprej za $seconds s';
  }

  @override
  String get audiobookPreviousChapter => 'Prejšnje poglavje';

  @override
  String get audiobookNextChapter => 'Naslednje poglavje';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Poglavje $current od $total';
  }

  @override
  String get audiobookNoChapters => 'Ni poglavij';

  @override
  String get audiobookNoBookmarks => 'Zaenkrat ni zaznamkov';

  @override
  String get audiobookNoNotes => 'Zaenkrat ni zapiskov';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Zaznamek dodan na $position';
  }

  @override
  String get audiobookSpeedReset => 'Ponastavi na 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Shrani';

  @override
  String get audiobookCancel => 'Prekliči';

  @override
  String get audiobookDelete => 'Izbriši';

  @override
  String get subtitlePreferences => 'Nastavitve podnapisov';

  @override
  String get subtitlePreferencesDescription =>
      'Spremenite načine podnapisov, privzete jezike, videz in možnosti izrisovanja.';

  @override
  String get subtitleRendering => 'Izrisovanje podnapisov';

  @override
  String get displayOptions => 'Možnosti prikaza';

  @override
  String get releaseDateAscending => 'Datum izida (naraščajoče)';

  @override
  String get releaseDateDescending => 'Datum izida (padajoče)';

  @override
  String get groupContributions => 'Združi prispevke';

  @override
  String get groupMultipleRoles => 'Združi več vlog';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Opozorilo o pisalnem dostopu do knjižnice';

  @override
  String get libraryWriteAccessHowToFix => 'Kako to odpraviti:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Storitvenemu uporabniku Jellyfin (npr. jellyfin ali Docker PUID/PGID) dodelite pravice za pisanje v mape vaše predstavnostne knjižnice na strežniku.\n\n2. Ali pa v nadzorni plošči Jellyfin pojdite v razdelek Libraries, uredite to knjižnico in onemogočite možnost »Save artwork into media folders«, da se slikovno gradivo shranjuje v notranjo zbirko podatkov Jellyfin.';

  @override
  String get dismiss => 'Opusti';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Vaša knjižnica »$libraryName« je nastavljena tako, da shranjuje slikovno gradivo neposredno v predstavnostne mape (možnost »Save artwork into media folders« je omogočena). Vendar je Jellyfin preizkusil pisalni dostop in nima dovoljenja za pisanje datotek v ta imenik:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Videti je, da Jellyfin ni uspel posodobiti slikovnega gradiva. Vaša knjižnica je nastavljena tako, da shranjuje slikovno gradivo neposredno v predstavnostne mape (možnost »Save artwork into media folders« je omogočena). Ta napaka se običajno pojavi, kadar strežniški proces Jellyfin nima dovoljenja za pisanje datotek v vaše predstavnostne imenike.';

  @override
  String get externalLists => 'Zunanji seznami';

  @override
  String get replay => 'Predvajaj znova';

  @override
  String get fileInformation => 'Podatki o datoteki';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Velikost: $size  •  Oblika: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Prikaži vse zvočne sledi ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Prikaži vse sledi podnapisov ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Preverjanje zmožnosti neposrednega predvajanja...';

  @override
  String get directPlayCapabilityLabel => 'Zmožnost neposrednega predvajanja: ';

  @override
  String get forced => 'Vsiljeno';

  @override
  String get transcodeContainerNotSupported =>
      'Predvajalnik ne podpira oblike vsebnika.';

  @override
  String get transcodeVideoCodecNotSupported => 'Video kodek ni podprt.';

  @override
  String get transcodeAudioCodecNotSupported => 'Zvočni kodek ni podprt.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Oblika podnapisov ni podprta (zahteva vžig v sliko).';

  @override
  String get transcodeAudioProfileNotSupported => 'Zvočni profil ni podprt.';

  @override
  String get transcodeVideoProfileNotSupported => 'Video profil ni podprt.';

  @override
  String get transcodeVideoLevelNotSupported => 'Raven videa ni podprta.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Ta naprava ne podpira ločljivosti videa.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Bitna globina videa ni podprta.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Hitrost sličic videa ni podprta.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Bitna hitrost datoteke presega omejitev pretakanja predvajalnika.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Bitna hitrost videa presega omejitev pretakanja.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Bitna hitrost zvoka presega omejitev pretakanja.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Število zvočnih kanalov ni podprto.';

  @override
  String get sortAlphabetical => 'Po abecedi';

  @override
  String get sortReleaseAscending => 'Vrstni red izida (naraščajoče)';

  @override
  String get sortReleaseDescending => 'Vrstni red izida (padajoče)';

  @override
  String get sortCustomDragDrop => 'Po meri (povleci in spusti)';

  @override
  String get playlistSortOptions => 'Možnosti razvrščanja seznama predvajanja';

  @override
  String get resetSort => 'Ponastavi razvrščanje';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Poglej znova S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Znova predvajaj seznam predvajanja';

  @override
  String get noSubtitlesFound => 'Ni najdenih podnapisov.';

  @override
  String get adminControls => 'Skrbniško upravljanje';

  @override
  String get impellerRendering => 'Pogon za izrisovanje (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller je sodobni GPU-izrisovalnik Flutterja za tekočejše animacije in manj zatikanja. Na nekaterih TV-škatlah in starejših grafičnih karticah lahko povzroči napake v prikazu ali črno sliko; v tem primeru ga izklopite. Samodejno izbere najboljšo privzeto nastavitev za vašo napravo. Za uveljavitev znova zaženite Moon TV.';

  @override
  String get impellerAuto => 'Samodejno';

  @override
  String get impellerOn => 'Vklopljeno';

  @override
  String get impellerOff => 'Izklopljeno';

  @override
  String get impellerRestartTitle => 'Zahtevan je ponovni zagon';

  @override
  String get impellerRestartMessage =>
      'Moon TV se mora znova zagnati, da spremeni pogon za izrisovanje. Zaprite aplikacijo in jo znova odprite.';

  @override
  String get impellerCloseNow => 'Zapri aplikacijo';

  @override
  String get adminRefreshLibrary => 'Osveži knjižnico';

  @override
  String get adminRefreshAllLibraries => 'Osveži vse knjižnice';

  @override
  String get adminRepoSortDateOldest => 'Datum dodajanja (najprej najstarejši)';

  @override
  String get adminRepoSortDateNewest => 'Datum dodajanja (najprej najnovejši)';

  @override
  String get adminRepoSortNameAsc => 'Po abecedi (A do Ž)';

  @override
  String get adminRepoSortNameDesc => 'Po abecedi (Ž do A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Nalaganje analitike strežnika... $percentage %';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Ujemaj z virom';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 filmov';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 serij';

  @override
  String get imdbMostPopularMovies => 'Najbolj priljubljeni filmi na IMDb';

  @override
  String get imdbMostPopularTvShows => 'Najbolj priljubljene serije na IMDb';

  @override
  String get imdbLowestRatedMovies => 'Najslabše ocenjeni filmi na IMDb';

  @override
  String get imdbTopEnglishMovies => 'Najbolje ocenjeni angleški filmi na IMDb';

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
