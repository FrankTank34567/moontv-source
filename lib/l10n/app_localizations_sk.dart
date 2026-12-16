// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'PREDVOĽBY ÚČTU';

  @override
  String get interfaceLanguage => 'Jazyk rozhrania';

  @override
  String get systemLanguageDefault => 'Predvolené systémom';

  @override
  String get signIn => 'Prihlásiť sa';

  @override
  String get empty => 'Prázdne';

  @override
  String connectingToServer(String serverName) {
    return 'Pripájanie k serveru $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'heslo';

  @override
  String get username => 'Používateľské meno';

  @override
  String get email => 'E-mail';

  @override
  String get quickConnectInstruction =>
      'Zadajte tento kód na webovom paneli servera:';

  @override
  String get waitingForAuthorization => 'Čaká sa na autorizáciu...';

  @override
  String get back => 'Späť';

  @override
  String get serverUnavailable => 'Server je nedostupný';

  @override
  String get loginFailed => 'Prihlásenie zlyhalo';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect nie je dostupný: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect nie je dostupný ($status): $detail';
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
  String get whosWatching => 'kto sa pozerá?';

  @override
  String get addUser => 'Pridať používateľa';

  @override
  String get selectServer => 'Vyberte Server';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV verzia $version';
  }

  @override
  String get savedServers => 'Uložené servery';

  @override
  String get discoveredServers => 'Objavené servery';

  @override
  String get noneFound => 'Nenašli sa žiadne';

  @override
  String get unableToConnectToServer => 'Nedá sa pripojiť k serveru';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Pridať server';

  @override
  String get embyConnect => 'Emby Pripojte sa';

  @override
  String get removeServer => 'Odstrániť server';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Odstrániť „$serverName“ zo zoznamu serverov?';
  }

  @override
  String get cancel => 'Zrušiť';

  @override
  String get remove => 'Odstrániť';

  @override
  String get connectToServer => 'Pripojte sa k serveru';

  @override
  String get serverAddress => 'Adresa servera';

  @override
  String get serverAddressHint => 'https://vas-server.example.com';

  @override
  String get connect => 'Pripojte sa';

  @override
  String get secureStorageUnavailable =>
      'Zabezpečené úložisko nie je k dispozícii';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV nemá prístup k vášmu systémovému zväzku kľúčov. Prihlasovanie môže pokračovať, ale bezpečné úložisko tokenov môže byť nedostupné, kým sa kľúčenka neodomkne.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Téma aplikácie';

  @override
  String get detailScreenStyle => 'Štýl obrazovky s detailmi';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasický je pôvodné vycentrované rozloženie Moon TV. Moderný je responzívne filmové rozloženie.';

  @override
  String get detailScreenStyleMoonfin => 'Klasický';

  @override
  String get detailScreenStyleModern => 'Moderný';

  @override
  String get expandedTabs => 'Rozbalené karty';

  @override
  String get expandedTabsSubtitle =>
      'Automaticky zobrazovať obsah karty pri prechádzaní kartami. Vypnite, ak chcete karty otvárať a zatvárať ručne.';

  @override
  String get showTechnicalDetails => 'Zobraziť technické podrobnosti?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Zobraziť kodek, rozlíšenie a informácie o streame v súhrne bannera';

  @override
  String get recommendationSystem => 'Systém odporúčaní';

  @override
  String get recommendationSystemSubtitle =>
      'Použite algoritmus Moon TV odporúča pre lokálnu knižnicu alebo online metriky podobnosti TMDb. Poznámka: Online odporúčania vyžadujú nastavenú sekciu „Objavte“.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV odporúča';

  @override
  String get recommendationSystemTmdb => 'Podobnosť TMDb';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Použiť limit rodičovského hodnotenia?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Obmedziť návrhy funkcie Moon TV odporúča podľa rodičovského hodnotenia cieľového média';

  @override
  String get interfaceStyle => 'Štýl rozhrania';

  @override
  String get interfaceStyleSubtitle =>
      'Automatický sa prispôsobí vášmu zariadeniu. Vyberte Apple alebo Material, ak chcete vzhľad vynútiť.';

  @override
  String get interfaceStyleAutomatic => 'Automatický';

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
  String get glassQuality => 'Kvalita skla';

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
      'Automatická vyberie najlepší efekt skla pre toto zariadenie. Plná vynúti skutočné rozostrenie, Znížená použije odľahčené sklo, ktoré šetrí výkon GPU.';

  @override
  String get glassQualityAuto => 'Automatická';

  @override
  String get glassQualityFull => 'Plná';

  @override
  String get glassQualityReduced => 'Znížená';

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
      'Prepínajte medzi Moonfin a Neon Pulse bez reštartovania aplikácie';

  @override
  String get customThemeTitle => 'Vlastná téma';

  @override
  String get customThemeSubtitle =>
      'Vlastné témy menia vizuálne prvky v celej aplikácii Moon TV. Vyberte si možnosť, ktorá vyhovuje vášmu štýlu.';

  @override
  String get keyboardPreferSystemIme => 'Uprednostniť systémovú klávesnicu';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Na zadávanie textu predvolene používať metódu vstupu vášho zariadenia';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Klasický';

  @override
  String get themeMoonfinSubtitle => 'Pôvodný čistý predvolený vzhľad.';

  @override
  String get themeNeonPulse => 'Neónový pulz';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave štýl s purpurovou žiarou, azúrovým textom a silnejším chrómovým kontrastom';

  @override
  String get themeGlass => 'Sklo';

  @override
  String get themeGlassSubtitle =>
      'Štýl tekutého skla s plynúcim gradientovým pozadím, matnými povrchmi a modrým akcentom Apple';

  @override
  String get theme8BitHero => '8-bitový hrdina';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pixel-art štýl s výraznou paletou, hranatými okrajmi, ostrými tieňmi a pixelovým písmom';

  @override
  String get embyConnectSignInSubtitle =>
      'Prihláste sa pomocou svojho účtu Emby Connect';

  @override
  String get emailOrUsername => 'Email alebo Používateľské meno';

  @override
  String get selectAServer => 'Vyberte server';

  @override
  String get tryAgain => 'Skúste znova';

  @override
  String get noLinkedServers =>
      'S týmto účtom Emby Connect nie sú prepojené žiadne servery';

  @override
  String get invalidEmbyConnectCredentials => 'Neplatné poverenia Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Neplatné používateľské meno alebo heslo Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Server nepodporuje výmenu Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Chyba siete pri kontaktovaní Emby Connect alebo vybraného servera';

  @override
  String get loadingLinkedServers => 'Načítavam prepojené servery...';

  @override
  String get connectingToServerEllipsis => 'Pripája sa k serveru...';

  @override
  String get noReachableAddress => 'Nebola poskytnutá žiadna dostupná adresa';

  @override
  String get invalidServerExchangeResponse =>
      'Neplatná odpoveď z koncového bodu servera Exchange';

  @override
  String unableToConnectTo(String target) {
    return 'Nepodarilo sa pripojiť k $target';
  }

  @override
  String get exitApp => 'Odísť z Moon TV?';

  @override
  String get exitAppConfirmation => 'Naozaj chcete skončiť?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'VÝCHOD';

  @override
  String get gameMenu => 'Ponuka';

  @override
  String get gamePaused => 'Pozastavené';

  @override
  String get gameSaveState => 'Uložiť stav';

  @override
  String get games => 'Hry';

  @override
  String get gameLoadState => 'Načítať stav';

  @override
  String get gameFastForward => 'Zrýchlene vpred';

  @override
  String get gameEmulatorSettings => 'Nastavenia emulátora';

  @override
  String get gameNoCoreOptions =>
      'Toto jadro nemá žiadne nastaviteľné možnosti.';

  @override
  String get gameHoldToOpenMenu => 'Podržaním otvoríte ponuku';

  @override
  String get gamePlaybackUnsupported =>
      'Hranie hier zatiaľ nie je na tomto zariadení podporované.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Nepodarilo sa načítať žiadne domáce riadky';

  @override
  String get noHomeRowsHint =>
      'Skúste obnoviť alebo zredukovať aktívne domáce sekcie.';

  @override
  String get retryHomeRows => 'Opakovať domáce riadky';

  @override
  String get guide => 'Sprievodca';

  @override
  String get recordings => 'Nahrávky';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Rozvrh';

  @override
  String get noItemsFound => 'Nenašli sa žiadne položky';

  @override
  String get home => 'Domov';

  @override
  String get browseAll => 'Prehľadávať všetko';

  @override
  String get genres => 'Žánre';

  @override
  String get collectionPlaceholder => 'Tu sa zobrazia zbierkové predmety';

  @override
  String get browseByLetter => 'Prehľadávať podľa písmen';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Tu sa zobrazí abecedné prehľadávanie';

  @override
  String get suggestions => 'Návrhy';

  @override
  String get suggestionsPlaceholder => 'Tu sa zobrazia navrhované položky';

  @override
  String get failedToLoadLibraries => 'Nepodarilo sa načítať knižnice';

  @override
  String get noLibrariesFound => 'Nenašli sa žiadne knižnice';

  @override
  String get library => 'Knižnica';

  @override
  String get displaySettings => 'Nastavenia displeja';

  @override
  String get allGenres => 'Všetky žánre';

  @override
  String get noGenresFound => 'Nenašli sa žiadne žánre';

  @override
  String failedToLoadFolderError(String error) {
    return 'Priečinok sa nepodarilo načítať: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Tento priečinok je prázdny';

  @override
  String itemCountLabel(int count) {
    return '$count položiek';
  }

  @override
  String get failedToLoadFavorites => 'Obľúbené sa nepodarilo načítať';

  @override
  String get retry => 'Skúste to znova';

  @override
  String get noFavoritesYet => 'Zatiaľ žiadne obľúbené';

  @override
  String get favorites => 'Obľúbené';

  @override
  String totalCountItems(int count) {
    return '$count položiek';
  }

  @override
  String get continuing => 'Pokračovanie';

  @override
  String get ended => 'Ukončené';

  @override
  String get sortAndFilter => 'Triediť a filtrovať';

  @override
  String get sortBy => 'Zoradiť podľa';

  @override
  String get display => 'Displej';

  @override
  String get small => 'Malý';

  @override
  String get medium => 'Stredná';

  @override
  String get large => 'Veľký';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Žánre';
  }

  @override
  String get views => 'Zobrazenia';

  @override
  String get albums => 'Albumy';

  @override
  String get albumArtists => 'Umelci albumov';

  @override
  String get artists => 'Interpreti';

  @override
  String get bookmarks => 'Záložky';

  @override
  String get noSavedBookmarks =>
      'Pre tento titul zatiaľ nie sú uložené žiadne záložky.';

  @override
  String get openBook => 'Otvorená kniha';

  @override
  String get chapter => 'kapitola';

  @override
  String get page => 'Stránka';

  @override
  String get bookmark => 'Záložka';

  @override
  String get justNow => 'Práve teraz';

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
  String get discoverySubjects => 'Predmety objavovania';

  @override
  String get pickDiscoverySubjects =>
      'Vyberte, ktoré informačné kanály predmetov sa majú zobraziť v kanáli Objaviť.';

  @override
  String get apply => 'Použiť';

  @override
  String get openLink => 'Otvorte odkaz';

  @override
  String get scanWithYourPhone => 'Skenujte pomocou telefónu';

  @override
  String get audiobookGenres => 'Žánre audiokníh';

  @override
  String get pickAudiobookGenres =>
      'Vyberte žánre, ktoré sa majú zobraziť v Audioknihe Objaviť.';

  @override
  String get discoverAudiobooks => 'Objavte audioknihy';

  @override
  String get librivoxDescription =>
      'Populárne tituly vo verejnej doméne od LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count titulov';
  }

  @override
  String get scrollLeft => 'Prejdite doľava';

  @override
  String get scrollRight => 'Prejdite doprava';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre =>
      'Tento žáner sa momentálne nepodarilo načítať.';

  @override
  String get continueReading => 'Pokračovať v čítaní';

  @override
  String get savedHighlights => 'Uložené zvýraznenia';

  @override
  String get continueListening => 'Pokračovať v počúvaní';

  @override
  String get listen => 'Počúvaj';

  @override
  String get resume => 'Pokračovať';

  @override
  String get failedToLoadLibrary => 'Nepodarilo sa načítať knižnicu';

  @override
  String get popularNow => 'Populárne teraz';

  @override
  String get savedForLater => 'Uložené na neskôr';

  @override
  String get topListens => 'Najpočúvanejšie';

  @override
  String get unreadDiscoveries => 'Neprečítané objavy';

  @override
  String get pickUpAgain => 'Vyzdvihnúť znova';

  @override
  String get bookHighlightsDescription =>
      'Vaše knihy s najlepšími, obľúbenými alebo pokrokmi v čítaní.';

  @override
  String get handPickedFromLibrary => 'Ručne vybrané z vašej knižnice.';

  @override
  String get handPickedFromListeningQueue =>
      'Ručne vybrané z frontu na počúvanie.';

  @override
  String get booksWithHighlights =>
      'Knihy s najdôležitejšími bodmi, obľúbenými položkami alebo pokrokom v čítaní.';

  @override
  String get jumpBackNarration =>
      'Skočte späť do rozprávania bez toho, aby ste hľadali svoje miesto.';

  @override
  String get unreadBooksReady =>
      'Neprečítané knihy pripravené na ďalšiu pokojnú hodinu.';

  @override
  String get quickAccessFavorites =>
      'Rýchly prístup ku knihám, ku ktorým sa stále vraciate.';

  @override
  String get searchAudiobooks => 'Vyhľadajte audioknihy';

  @override
  String get searchYourLibrary => 'Vyhľadajte svoju knižnicu';

  @override
  String get pickUpStory => 'Pokračujte v príbehu tam, kde ste skončili';

  @override
  String get savedPlacesChapters =>
      'Vaše uložené miesta a nedokončené kapitoly';

  @override
  String authorsCount(int count) {
    return '$count autorov';
  }

  @override
  String genresCount(int count) {
    return '$count žánrov';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent % dokončené';
  }

  @override
  String get readyWhenYouAre => 'Pripravený, keď budeš';

  @override
  String get details => 'Podrobnosti';

  @override
  String get listeningRoom => 'Miestnosť na počúvanie';

  @override
  String get bookmarksAndProgress => 'Záložky a pokrok';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count titulov usporiadaných na prehliadanie so zameraním na čítanie.';
  }

  @override
  String get titles => 'Tituly';

  @override
  String get allTitles => 'Všetky tituly';

  @override
  String get authors => 'Autori';

  @override
  String get browseByAuthor => 'Prehľadávať podľa autora';

  @override
  String get browseByGenre => 'Prehľadávať podľa žánru';

  @override
  String get discover => 'Objavte';

  @override
  String get trendingTitlesOpenLibrary =>
      'Populárne tituly podľa témy od Open Library.';

  @override
  String get noBookmarkedItems => 'Zatiaľ žiadne záložky';

  @override
  String get nothingMatchesSection =>
      'Tejto sekcii zatiaľ nič nezodpovedá. Skúste inú kartu alebo sa vráťte po dokončení synchronizácie knižnice.';

  @override
  String noLabelFound(String label) {
    return 'Nenašli sa žiadne $label';
  }

  @override
  String get folder => 'Priečinok';

  @override
  String get filters => 'Filtre';

  @override
  String get readingStatus => 'Stav čítania';

  @override
  String get playedStatus => 'Stav hrania';

  @override
  String get readStatus => 'Prečítajte si';

  @override
  String get watched => 'Pozreté';

  @override
  String get unwatched => 'Nepozreté';

  @override
  String get seriesStatus => 'Stav série';

  @override
  String get allLibraries => 'Všetky knižnice';

  @override
  String get books => 'knihy';

  @override
  String get latestBooks => 'Najnovšie knihy';

  @override
  String get latestAudiobooks => 'Najnovšie audioknihy';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kníh',
      many: '$count knihy',
      few: '$count knihy',
      one: '1 kniha',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Kniha';

  @override
  String get bookFormatAudiobook => 'Audiokniha';

  @override
  String bookPercentRead(int percent) {
    return '$percent % prečítané';
  }

  @override
  String bookTimeLeft(String time) {
    return 'zostáva $time';
  }

  @override
  String get bookHeroRead => 'Čítať';

  @override
  String get bookHeroListen => 'Počúvať';

  @override
  String get author => 'Autor';

  @override
  String get unknownAuthor => 'Neznámy autor';

  @override
  String get uncategorized => 'Nezaradené do kategórie';

  @override
  String get overview => 'Prehľad';

  @override
  String get noLibrivoxDescription =>
      'LibriVox zatiaľ pre tento titul neposkytol žiadny popis.';

  @override
  String get readers => 'Čitatelia';

  @override
  String get openLinks => 'Otvorte Odkazy';

  @override
  String get librivoxPage => 'Stránka LibriVox';

  @override
  String get internetArchive => 'Internetový archív';

  @override
  String get rssFeed => 'RSS kanál';

  @override
  String get downloadZip => 'Stiahnite si Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count častí';
  }

  @override
  String get noOpenLibraryOverview =>
      'Pre tento titul zatiaľ nie je k dispozícii žiadny prehľad od Open Library.';

  @override
  String get subjects => 'Predmety';

  @override
  String get all => 'Všetky';

  @override
  String booksCount(int count) {
    return '$count kníh';
  }

  @override
  String get couldNotLoadSubject =>
      'Túto tému sa momentálne nepodarilo načítať.';

  @override
  String get audiobookDetails => 'Podrobnosti o audioknihe';

  @override
  String authorsCountTitle(int count) {
    return '$count autorov';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audiokníh',
      many: '$count audioknihy',
      few: '$count audioknihy',
      one: '1 audiokniha',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Zoznam skladieb';

  @override
  String get itemListPlaceholder => 'Tu sa zobrazí zoznam položiek';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Vymazať';

  @override
  String get save => 'Uložiť';

  @override
  String get moreLikeThis => 'Viac podobných';

  @override
  String get castAndCrew => 'Obsadenie a štáb';

  @override
  String get collection => 'Zbierka';

  @override
  String get episodes => 'Epizódy';

  @override
  String get seasons => 'Série';

  @override
  String get chapters => 'kapitoly';

  @override
  String get features => 'Vlastnosti';

  @override
  String get movies => 'Filmy';

  @override
  String get musicVideos => 'Hudobné videá';

  @override
  String get series => 'Seriály';

  @override
  String get other => 'Iné';

  @override
  String get discography => 'Diskografia';

  @override
  String get similarArtists => 'Podobní umelci';

  @override
  String get tableOfContents => 'Obsah';

  @override
  String get tracklist => 'Zoznam skladieb';

  @override
  String discNumber(int number) {
    return 'Disk $number';
  }

  @override
  String get biography => 'Životopis';

  @override
  String get authorDetails => 'Podrobnosti o autorovi';

  @override
  String get noOverviewAvailable =>
      'Pre tento titul zatiaľ nie je k dispozícii žiadny prehľad.';

  @override
  String get noBiographyAvailable =>
      'Pre tohto autora nie je k dispozícii žiadna biografia.';

  @override
  String get noBooksFound => 'Pre tohto autora sa nenašli žiadne knihy.';

  @override
  String get unableToLoadAuthorDetails =>
      'Momentálne nie je možné načítať podrobnosti o autorovi.';

  @override
  String firstPublished(int year) {
    return 'Prvé vydanie $year';
  }

  @override
  String published(int year) {
    return 'Vydané $year';
  }

  @override
  String get publicationDateUnknown => 'Dátum vydania neznámy';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sezón',
      many: '$count sezóny',
      few: '$count sezóny',
      one: '1 sezóna',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Skončí o $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Položky';

  @override
  String get extras => 'Bonusy';

  @override
  String get behindTheScenes => 'Zo zákulisia';

  @override
  String get deletedScenes => 'Vystrihnuté scény';

  @override
  String get featurettes => 'Krátke dokumenty';

  @override
  String get interviews => 'Rozhovory';

  @override
  String get scenes => 'Scény';

  @override
  String get shorts => 'Krátke filmy';

  @override
  String timeRemaining(String time) {
    return 'zostáva $time';
  }

  @override
  String endsIn(String time) {
    return 'Skončí za $time';
  }

  @override
  String get view => 'Zobraziť';

  @override
  String get resumeReading => 'Pokračovať v čítaní';

  @override
  String get read => 'Prečítajte si';

  @override
  String resumeFrom(String position) {
    return 'Pokračovať od $position';
  }

  @override
  String get startOver => 'Začať odznova';

  @override
  String get restart => 'Reštartujte';

  @override
  String get readOffline => 'Čítať offline';

  @override
  String get playOffline => 'Hrať offline';

  @override
  String get audio => 'Zvuk';

  @override
  String get subtitles => 'titulky';

  @override
  String get version => 'Verzia';

  @override
  String get cast => 'Preniesť';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Ukážka';

  @override
  String get finished => 'Dokončené';

  @override
  String get unread => 'Neprečítané';

  @override
  String get favorited => 'Obľúbené';

  @override
  String get favorite => 'Obľúbené';

  @override
  String get playlist => 'Zoznam skladieb';

  @override
  String get downloaded => 'Stiahnuté';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Stiahnuť všetko';

  @override
  String get download => 'Stiahnuť';

  @override
  String get deleteDownloaded => 'Odstrániť stiahnuté';

  @override
  String get goToSeries => 'Prejdite na Séria';

  @override
  String get editMetadata => 'Upraviť metadáta';

  @override
  String get less => 'Menej';

  @override
  String get more => 'Viac';

  @override
  String get deleteItem => 'Odstrániť položku';

  @override
  String get deletePlaylist => 'Odstrániť zoznam skladieb';

  @override
  String get deletePlaylistMessage =>
      'Odstrániť tento zoznam skladieb zo servera?';

  @override
  String get deleteItemMessage => 'Odstrániť túto položku zo servera?';

  @override
  String get failedToDeletePlaylist =>
      'Zoznam skladieb sa nepodarilo odstrániť';

  @override
  String get failedToDeleteItem => 'Položku sa nepodarilo odstrániť';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Premenovať zoznam skladieb';

  @override
  String get playlistName => 'Názov zoznamu skladieb';

  @override
  String get deleteDownloadedAlbum => 'Odstrániť stiahnutý album';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Odstrániť stiahnuté skladby pre „$title“?';
  }

  @override
  String get downloadedTracksDeleted => 'Stiahnuté skladby boli odstránené';

  @override
  String get downloadedTracksDeleteFailed =>
      'Niektoré stiahnuté skladby nebolo možné odstrániť';

  @override
  String get noTracksLoaded => 'Nie sú načítané žiadne stopy';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Nenačítali sa žiadne $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Sťahuje sa $title ($count položiek)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Naozaj chcete odstrániť „$name“ zo servera? Túto akciu nie je možné vrátiť späť.';
  }

  @override
  String get itemDeleted => 'Položka bola odstránená';

  @override
  String get noPlayableTrailerFound => 'Nenašla sa žiadna hrateľná upútavka.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Nepodporovaný formát knihy: .$extension';
  }

  @override
  String get audioTrack => 'Zvuková stopa';

  @override
  String get subtitleTrack => 'Titulková stopa';

  @override
  String get none => 'Žiadne';

  @override
  String get downloadSubtitlesLabel => 'Stiahnite si titulky...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Hľadajte pomocou doplnku OpenSubtitles';

  @override
  String get downloadSubtitles => 'Stiahnite si titulky';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Vybraté titulky sú neplatné.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Titulky stiahnuté a vybraté: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Titulky stiahnuté. Kým Jellyfin obnoví položku, môže chvíľu trvať, kým sa objaví.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Nenašli sa žiadne vzdialené titulky pre jazyk $language.';
  }

  @override
  String get selectVersion => 'Vyberte Verzia';

  @override
  String versionNumber(int number) {
    return 'Verzia $number';
  }

  @override
  String get downloadAllQuality => 'Stiahnuť všetko – kvalita';

  @override
  String get downloadQuality => 'Kvalita sťahovania';

  @override
  String get originalFileNoReencoding => 'Pôvodný súbor, žiadne prekódovanie';

  @override
  String get originalFilesNoReencoding => 'Pôvodné súbory, žiadne prekódovanie';

  @override
  String get noEpisodesLoaded => 'Neboli načítané žiadne epizódy';

  @override
  String downloadingItem(String name, String quality) {
    return 'Sťahuje sa $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Odstrániť stiahnuté súbory';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Odstrániť lokálne súbory pre $typeLabel?\n\nUvoľní sa tým miesto v úložisku. Neskôr ich môžete stiahnuť znova.';
  }

  @override
  String get downloadedFilesDeleted => 'Stiahnuté súbory boli odstránené';

  @override
  String get failedToDeleteFiles => 'Súbory sa nepodarilo odstrániť';

  @override
  String get deleteFiles => 'Odstrániť súbory';

  @override
  String get director => 'RIADITEĽ';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'REŽISÉRI';

  @override
  String get writer => 'SCENÁRISTA';

  @override
  String get writers => 'SCENÁRISTI';

  @override
  String get studio => 'ŠTÚDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count ďalších';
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
    return 'Epizóda $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Kapitola $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skladieb',
      many: '$count skladby',
      few: '$count skladby',
      one: '1 skladba',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapitol',
      many: '$count kapitoly',
      few: '$count kapitoly',
      one: '1 kapitola',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Narodenie $date';
  }

  @override
  String died(String date) {
    return 'Úmrtie $date';
  }

  @override
  String age(int age) {
    return 'Vek $age';
  }

  @override
  String get showLess => 'Zobraziť menej';

  @override
  String get readMore => 'Prečítajte si viac';

  @override
  String get shuffle => 'Náhodne';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Prehrať všetku hudbu náhodne';

  @override
  String get carSignInPrompt => 'Prihláste sa do Moon TV v telefóne';

  @override
  String get carServerUnreachable => 'Server je nedostupný';

  @override
  String downloadsCount(int count) {
    return '$count stiahnutí';
  }

  @override
  String get perfectMatch => 'Perfektná zhoda';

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
    return 'Akcia vzdialených titulkov ($action) vyžaduje pre tohto používateľa oprávnenie Jellyfin na správu titulkov.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Akcia s titulkami ($action) zlyhala: toto video sa nenašlo.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Akcia vzdialených titulkov ($action) zlyhala: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Akcia s titulkami ($action) sa práve nepodarila. Skúste to znova o chvíľu.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Nepodarilo sa vykonať akciu $action pre vzdialené titulky.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'všetky stiahnuté epizódy pre „$name“';
  }

  @override
  String get deleteSeasonFiles => 'všetky stiahnuté epizódy v tejto sezóne';

  @override
  String get stillWatching => 'Stále pozeráte?';

  @override
  String get unableToLoadTrailerStream =>
      'Nie je možné načítať stream upútavky.';

  @override
  String get trailerTimedOut =>
      'Časový limit upútavky vypršal počas načítavania.';

  @override
  String get playbackFailedForTrailer => 'Prehrávanie tejto upútavky zlyhalo.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Prenášanie nie je počas prehrávania offline k dispozícii.';

  @override
  String castActionFailed(String label, String error) {
    return 'Akcia $label zlyhala: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Nepodarilo sa nastaviť hlasitosť odosielania: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Ovládanie $label';
  }

  @override
  String get deviceVolume => 'Hlasitosť zariadenia';

  @override
  String get unavailable => 'nedostupné';

  @override
  String get syncPosition => 'Synchronizovať pozíciu';

  @override
  String stopCast(String label) {
    return 'Zastaviť $label';
  }

  @override
  String get queueIsEmpty => 'Poradie je prázdne';

  @override
  String trackNumber(int number) {
    return 'Skladba $number';
  }

  @override
  String get remotePlayback => 'Prehrávanie na diaľku';

  @override
  String get castingToGoogleCast => 'Prenáša sa do služby Google Cast';

  @override
  String get castingViaAirPlay => 'Prenášanie cez AirPlay';

  @override
  String get castingViaDlna => 'Casting cez DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekúnd';
  }

  @override
  String get longPressToUnlock => 'Dlhým stlačením odomknete';

  @override
  String get off => 'Vypnuté';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Automaticky';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mb/s';
  }

  @override
  String get bitrateOverride => 'Prepísanie bitovej rýchlosti';

  @override
  String get audioDelay => 'Oneskorenie zvuku';

  @override
  String delayMinusMs(int value) {
    return '-$value ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value ms';
  }

  @override
  String get subtitleDelay => 'Oneskorenie titulkov';

  @override
  String get reset => 'Resetovať';

  @override
  String get playbackInformation => 'Informácie o prehrávaní';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Prehrávanie';

  @override
  String get playMethod => 'Spôsob prehrávania';

  @override
  String get directPlay => 'Priame prehrávanie';

  @override
  String get transcoding => 'Prekódovanie';

  @override
  String get transcodeReasons => 'Dôvody transkódovania';

  @override
  String get player => 'Prehrávač';

  @override
  String get container => 'Kontajner';

  @override
  String get bitrate => 'Bitová rýchlosť';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Rozlíšenie';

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
  String get codec => 'kodek';

  @override
  String get videoBitrate => 'Bitová rýchlosť videa';

  @override
  String get track => 'Stopa';

  @override
  String get channels => 'Kanály';

  @override
  String get audioBitrate => 'Bitová rýchlosť zvuku';

  @override
  String get sampleRate => 'Vzorkovacia frekvencia';

  @override
  String get format => 'Formátovať';

  @override
  String get type => 'Typ';

  @override
  String get external => 'Vonkajšie';

  @override
  String get embedded => 'Vložené';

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
    return 'Chyba relácie $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Nepodarilo sa načítať podrobnosti o knihe: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Vykresľovanie EPUB v aplikácii zatiaľ nie je na tejto platforme dostupné.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Tento formát (.$extension) sa zatiaľ nedá zobraziť v aplikácii.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Na tejto platforme nie je k dispozícii vykresľovanie vstavaných dokumentov.';

  @override
  String get couldNotOpenExternalViewer =>
      'Nepodarilo sa otvoriť externý prehliadač.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Nepodarilo sa otvoriť čítačku v aplikácii: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Záložka je už uložená na $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Záložka pridaná: $label';
  }

  @override
  String get noBookmarksYet =>
      'Zatiaľ žiadne záložky.\nKlepnutím na ikonu záložky počas čítania uložíte svoju pozíciu.';

  @override
  String get noTableOfContentsAvailable => 'Nie je k dispozícii žiadny obsah';

  @override
  String pageLabel(int number) {
    return 'Strana $number';
  }

  @override
  String get position => 'pozícia';

  @override
  String get bookReader => 'Čítačka kníh';

  @override
  String formatExtension(String extension) {
    return 'Formát: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent % prečítané';
  }

  @override
  String get updating => 'Aktualizuje sa...';

  @override
  String get markUnread => 'Označiť ako neprečítané';

  @override
  String get markAsRead => 'Označiť ako prečítané';

  @override
  String get reloadReader => 'Znova načítať čítačku';

  @override
  String get noPagesFound => 'Nenašli sa žiadne stránky.';

  @override
  String get failedToDecodePageImage =>
      'Nepodarilo sa dekódovať obrázok stránky.';

  @override
  String resetZoom(String zoom) {
    return 'Obnoviť priblíženie (${zoom}x)';
  }

  @override
  String get singlePage => 'Jedna strana';

  @override
  String get twoPageSpread => 'Rozšírenie na dve strany';

  @override
  String get addBookmark => 'Pridať záložku';

  @override
  String get bookmarksEllipsis => 'Záložky...';

  @override
  String get markedAsRead => 'Označené ako prečítané';

  @override
  String get markedAsUnread => 'Označené ako neprečítané';

  @override
  String failedToUpdateReadState(String error) {
    return 'Nepodarilo sa aktualizovať stav prečítania: $error';
  }

  @override
  String get themeSystem => 'Téma: Systém';

  @override
  String get themeLight => 'Téma: Svetlo';

  @override
  String get themeDark => 'Téma: Tmavá';

  @override
  String get themeSepia => 'Téma: Sépia';

  @override
  String get invertColorsFixedLayout => 'Invertovať farby (pevné rozloženie)';

  @override
  String get invertColorsPdf => 'Invertovať farby (PDF)';

  @override
  String get preparingInAppReader => 'Pripravuje sa čítačka v aplikácii...';

  @override
  String get pdfDataNotAvailable => 'Údaje PDF nie sú k dispozícii.';

  @override
  String get readerFallbackModeActive => 'Záložný režim čítačky je aktívny';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Táto platforma nedokáže spustiť vstavaný dokumentový engine pre súbory $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Po prepnutí na podporovanú cieľovú platformu použite Reload Reader (Android, iOS, macOS).';

  @override
  String get openExternally => 'Otvoriť externe';

  @override
  String get noEpubChaptersFound => 'Nenašli sa žiadne kapitoly EPUB.';

  @override
  String get readerNotReady => 'Čitateľ nie je pripravený.';

  @override
  String get seriesRecordings => 'Nahrávky série';

  @override
  String get now => 'Teraz';

  @override
  String get sports => 'Šport';

  @override
  String get news => 'Správy';

  @override
  String get kids => 'deti';

  @override
  String get premiere => 'Premiéra';

  @override
  String get guideTimeline => 'Časová os sprievodcu';

  @override
  String failedToLoadGuide(String error) {
    return 'Nepodarilo sa načítať TV program: $error';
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
  String get noChannelsFound => 'Nenašli sa žiadne kanály';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'NAŽIVO';

  @override
  String guideNextProgram(String time, String title) {
    return 'Ďalej: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'zostáva $minutes min';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'zostáva $hours h';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'zostáva $hours h $minutes min';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Odstránené z obľúbených kanálov';

  @override
  String get addedToFavoriteChannels => 'Pridané medzi obľúbené kanály';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Aktualizácia obľúbeného kanála zlyhala';

  @override
  String get unfavoriteChannel => 'Neobľúbený kanál';

  @override
  String get favoriteChannel => 'Obľúbený kanál';

  @override
  String get record => 'Nahrať';

  @override
  String get cancelRecordingAction => 'Zrušiť nahrávanie';

  @override
  String get programSetToRecord => 'Nahrávanie programu je naplánované';

  @override
  String get recordingCancelled => 'Nahrávanie zrušené';

  @override
  String get unableToCreateRecording => 'Nepodarilo sa vytvoriť nahrávku';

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
  String get watch => 'Sledovať';

  @override
  String get close => 'Zavrieť';

  @override
  String failedToPlayChannel(String name) {
    return 'Nepodarilo sa prehrať $name';
  }

  @override
  String get failedToLoadRecordings => 'Nepodarilo sa načítať nahrávky';

  @override
  String get scheduledInNext24Hours => 'Naplánované na nasledujúcich 24 hodín';

  @override
  String get recentRecordings => 'Nedávne nahrávky';

  @override
  String get tvSeries => 'TV seriál';

  @override
  String get failedToLoadSchedule => 'Plán sa nepodarilo načítať';

  @override
  String get noScheduledRecordings => 'Žiadne plánované nahrávky';

  @override
  String get cancelRecording => 'Zrušiť nahrávanie?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Zrušiť naplánované nahrávanie „$name“?';
  }

  @override
  String get no => 'Nie';

  @override
  String get yesCancel => 'Áno, zrušiť';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Nepodarilo sa zrušiť nahrávanie';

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
      'Nepodarilo sa načítať nahrávky série';

  @override
  String get noSeriesRecordings => 'Žiadne nahrávky série';

  @override
  String get cancelSeriesRecording => 'Zrušiť nahrávanie série';

  @override
  String get cancelSeriesRecordingQuestion => 'Zrušiť nahrávanie seriálu?';

  @override
  String stopRecordingName(String name) {
    return 'Zastaviť nahrávanie „$name“?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Nepodarilo sa zrušiť nahrávanie série';

  @override
  String get searchThisLibrary => 'Hľadať v tejto knižnici...';

  @override
  String get searchEllipsis => 'Hľadať...';

  @override
  String noResultsForQuery(String query) {
    return 'Žiadne výsledky pre „$query“';
  }

  @override
  String searchFailedError(String error) {
    return 'Vyhľadávanie zlyhalo: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Typ účtu pre „Objavte“';

  @override
  String get jellyfinAccount => 'Účet servera';

  @override
  String get localAccount => 'Miestne';

  @override
  String get savedMedia => 'Uložené médiá';

  @override
  String get tvShows => 'Televízne relácie';

  @override
  String get music => 'Hudba';

  @override
  String get musicAlbums => 'Hudobné albumy';

  @override
  String get noMediaInFilter => 'V tomto filtri nie sú žiadne médiá';

  @override
  String get noDownloadedMediaYet => 'Zatiaľ žiadne stiahnuté médiá';

  @override
  String get browseLibrary => 'Prehľadávať knižnicu';

  @override
  String get deleteDownload => 'Odstrániť stiahnutie';

  @override
  String removeItemAndFiles(String name) {
    return 'Odstrániť „$name“ a súvisiace súbory?';
  }

  @override
  String tracksCount(int count) {
    return '$count skladieb';
  }

  @override
  String get album => 'album';

  @override
  String get playAlbum => 'Prehrať album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Nepodarilo sa načítať album: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Pre album $name sa nenašli žiadne stiahnuté skladby.';
  }

  @override
  String get season => 'Séria';

  @override
  String get errorLoadingEpisodes => 'Chyba pri načítavaní epizód';

  @override
  String get noDownloadedEpisodes => 'Žiadne stiahnuté epizódy';

  @override
  String get deleteEpisode => 'Odstrániť epizódu';

  @override
  String removeName(String name) {
    return 'Odstrániť „$name“?';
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
    return 'Epizóda $number';
  }

  @override
  String get seriesNotFound => 'Séria sa nenašla';

  @override
  String get errorLoadingSeries => 'Chyba pri načítavaní série';

  @override
  String get downloadedEpisodes => 'Stiahnuté epizódy';

  @override
  String seasonNumber(int number) {
    return 'Sezóna $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Špeciálne ponuky';

  @override
  String get deleteSeason => 'Odstrániť sezónu';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Odstrániť všetky stiahnuté epizódy v $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizód',
      many: '$count epizódy',
      few: '$count epizódy',
      one: '1 epizóda',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Správa úložiska';

  @override
  String get storageBreakdown => 'Rozdelenie úložiska';

  @override
  String get downloadedItems => 'Stiahnuté položky';

  @override
  String get deleteAllDownloads => 'Odstrániť všetky stiahnuté súbory';

  @override
  String get deleteAllDownloadsWarning =>
      'Týmto sa odstránia všetky stiahnuté mediálne súbory a nemožno to vrátiť späť.';

  @override
  String get deleteAll => 'Odstrániť všetko';

  @override
  String get deleteSelected => 'Odstrániť vybraté';

  @override
  String deleteSelectedCount(int count) {
    return 'Odstrániť $count stiahnutých položiek?';
  }

  @override
  String get musicAndAudiobooks => 'Hudba a audioknihy';

  @override
  String get images => 'Obrázky';

  @override
  String get database => 'Databáza';

  @override
  String ofStorageLimit(String limit) {
    return 'z limitu $limit';
  }

  @override
  String get settings => 'Nastavenia';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Autentifikácia';

  @override
  String get autoLoginServerManagement =>
      'Automatické prihlásenie, správa servera';

  @override
  String get pinCode => 'PIN kód';

  @override
  String get setUpPinCodeProtection => 'Nastavte ochranu PIN kódom';

  @override
  String get parentalControls => 'Rodičovská kontrola';

  @override
  String get contentRatingRestrictions => 'Obmedzenia hodnotenia obsahu';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, rozlíšenie, správanie';

  @override
  String get languageSizeAppearance => 'Jazyk, veľkosť, vzhľad';

  @override
  String get qualityStorage => 'Kvalita, skladnosť';

  @override
  String get serverSyncAndPluginStatus =>
      'Synchronizácia servera a stav pluginu';

  @override
  String get mediaRequestIntegration => 'Integrácia mediálnych požiadaviek';

  @override
  String get switchServer => 'Prepnúť server';

  @override
  String get signOut => 'Odhlásiť sa';

  @override
  String get versionLicenses => 'Verzia, licencie';

  @override
  String get account => 'účtu';

  @override
  String get signInAndSecurity => 'Prihlásenie a zabezpečenie';

  @override
  String get administration => 'Administrácia';

  @override
  String get serverSettingsUsersLibraries =>
      'Nastavenia servera, používatelia, knižnice';

  @override
  String get customization => 'Prispôsobenie';

  @override
  String get themeAndLayout => 'Téma a rozloženie';

  @override
  String get videoAndSubtitles => 'Video a titulky';

  @override
  String get integrations => 'integrácií';

  @override
  String get pluginAndRequests => 'Plugin a požiadavky';

  @override
  String get customizeAccountPlaybackInterface =>
      'Prispôsobte si účet, prehrávanie a správanie rozhrania';

  @override
  String optionsCount(int count) {
    return '$count možností';
  }

  @override
  String get themeAndAppearance => 'Téma a vzhľad';

  @override
  String get focusBorderColor => 'Farba okraja zaostrenia';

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
  String get watchedIndicators => 'Sledované indikátory';

  @override
  String get always => 'Vždy';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Skryť nepozerané';

  @override
  String get episodesOnly => 'Iba epizódy';

  @override
  String get never => 'Nikdy';

  @override
  String get focusExpansionAnimation => 'Animácia rozšírenia zaostrenia';

  @override
  String get desktopUiScale => 'Desktop UI Scale';

  @override
  String get scaleFocusedCards =>
      'Mierka zaostrených alebo vznášajúcich sa kariet a dlaždíc';

  @override
  String get backgroundBackdrops => 'Pozadie pozadia';

  @override
  String get showBackdropImages => 'Zobraziť obrázky pozadia za obsahom';

  @override
  String get seriesThumbnails => 'Miniatúry série';

  @override
  String get seriesThumbnailsDescription =>
      'Iba epizódy: použite kresbu série, ktorá sa zhoduje s každým typom obrázka v riadku';

  @override
  String get homeRowInfoOverlay => 'Prekrytie informácií o domovskom riadku';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Zobrazovať názov a metadáta pri prehliadaní domovských riadkov';

  @override
  String get clockDisplay => 'Zobrazenie hodín';

  @override
  String get inMenus => 'V Ponukách';

  @override
  String get inVideo => 'Vo videu';

  @override
  String get seasonalEffects => 'Sezónne efekty';

  @override
  String get seasonalEffectsDescription =>
      'Vizuálne efekty a sezónne dekorácie';

  @override
  String get snow => 'Sneh';

  @override
  String get fireworks => 'Ohňostroje';

  @override
  String get confetti => 'konfety';

  @override
  String get fallingLeaves => 'Padajúce lístie';

  @override
  String get themeMusic => 'Téma Hudba';

  @override
  String get playThemeMusicOnDetailPages =>
      'Prehrávajte tematickú hudbu na stránkach s podrobnosťami';

  @override
  String get themeMusicVolume => 'Hlasitosť témy hudby';

  @override
  String get themeMusicSettingsSubtitle =>
      'Stránky s detailmi, riadky na domovskej obrazovke a hlasitosť';

  @override
  String percentValue(int value) {
    return '$value %';
  }

  @override
  String get themeMusicOnHomeRows => 'Téma Hudba na Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Prehrať pri prehliadaní domovskej obrazovky';

  @override
  String get loopThemeMusic => 'Opakovať tematickú hudbu';

  @override
  String get loopThemeMusicSubtitle =>
      'Prehrávať skladbu dokola namiesto jedného prehratia';

  @override
  String get detailsBackgroundBlur => 'Podrobnosti rozostrenie pozadia';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '$value px';
  }

  @override
  String get browsingBackgroundBlur => 'Rozmazanie pozadia pri prehliadaní';

  @override
  String get maxStreamingBitrate => 'Maximálna prenosová rýchlosť streamovania';

  @override
  String get maxResolution => 'Maximálne rozlíšenie';

  @override
  String get playerZoomMode => 'Režim priblíženia prehrávača';

  @override
  String get settingsScrollWheelAction => 'Koliesko myši';

  @override
  String get settingsScrollWheelActionDescription =>
      'Vyberte, čo sa má diať pri rolovaní kolieskom myši nad videom počas prehrávania.';

  @override
  String get scrollWheelActionOff => 'Vypnuté';

  @override
  String get scrollWheelActionSeek => 'Posun (dopredu/dozadu)';

  @override
  String get scrollWheelActionVolume => 'Hlasitosť';

  @override
  String get playerTooltipVolume => 'Hlasitosť';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Automatické orezanie';

  @override
  String get stretch => 'Natiahnuť';

  @override
  String get refreshRateSwitching => 'Prepínanie obnovovacej frekvencie';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Mierka v televízii';

  @override
  String get scaleOnDevice => 'Mierka na zariadení';

  @override
  String get trickPlay => 'Triková hra';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Pri vyhľadávaní zobraziť miniatúry ukážky';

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
  String get showDescriptionOnPause => 'Zobraziť popis pri pozastavení';

  @override
  String get dimVideoShowOverview =>
      'Stlmiť video a počas pozastavenia zobraziť text prehľadu';

  @override
  String get osdLockButton => 'Tlačidlo uzamknutia OSD';

  @override
  String get osdLockButtonDescription =>
      'Ukážte tlačidlo zámku, ktoré blokuje dotykový vstup, kým ho dlho nestlačíte';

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
  String get audioBehavior => 'Zvukové správanie';

  @override
  String get directStream => 'Priamy stream';

  @override
  String get downmixToStereo => 'Downmix do Stereo';

  @override
  String get defaultAudioLanguage => 'Predvolený jazyk zvuku';

  @override
  String get fallbackAudioLanguage => 'Záložný jazyk zvuku';

  @override
  String get preferDefaultAudioTrack => 'Uprednostniť predvolenú zvukovú stopu';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Uprednostniť pôvodnú zvukovú stopu pred lokalizovaným dabingom.';

  @override
  String get preferAudioDescription => 'Uprednostniť stopy s audio popisom';

  @override
  String get preferAudioDescriptionDescription =>
      'Uprednostniť stopy s audio popisom pred bežnými stopami.';

  @override
  String get transcodingAudio => 'Prekódovanie (zvuk)';

  @override
  String get directStreamRemux => 'Priamy stream (remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Prekódovanie (bitový tok alebo rozlíšenie)';

  @override
  String get transcodingVideoAndAudio => 'Prekódovanie (video a zvuk)';

  @override
  String get transcodingVideo => 'Prekódovanie (video)';

  @override
  String get autoServerDefault => 'Auto (predvolené nastavenie servera)';

  @override
  String get english => 'angličtina';

  @override
  String get spanish => 'španielčina';

  @override
  String get french => 'francúzsky';

  @override
  String get german => 'nemecký';

  @override
  String get italian => 'taliansky';

  @override
  String get portuguese => 'portugalčina';

  @override
  String get japanese => 'japončina';

  @override
  String get korean => 'kórejský';

  @override
  String get chinese => 'čínsky';

  @override
  String get russian => 'ruský';

  @override
  String get arabic => 'arabčina';

  @override
  String get hindi => 'hindčina';

  @override
  String get dutch => 'holandský';

  @override
  String get swedish => 'švédsky';

  @override
  String get norwegian => 'nórsky';

  @override
  String get danish => 'dánčina';

  @override
  String get finnish => 'fínsky';

  @override
  String get polish => 'poľský';

  @override
  String get ac3Passthrough => 'Passthrough AC3';

  @override
  String get dtsPassthrough => 'Priechod DTS';

  @override
  String get trueHdSupport => 'Podpora TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS audio len do AVR; vyžaduje podporu prijímača a zdrojovú stopu DTS';

  @override
  String get settingsAudioFallbackCodec => 'Záložný zvukový kodek';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Vyberte cieľový formát na prekódovanie viackanálového zvuku, keď zdrojový stream nie je možné priamo prehrať ani preposlať.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Automaticky zistiť\n(odporúčané)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(predvolené)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(len stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(efektívny)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(bezstratový)';

  @override
  String get settingsMaxAudioChannels => 'Maximálny počet zvukových kanálov';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Nastavte maximálny počet kanálov vašej zvukovej zostavy. Zvuk s viacerými kanálmi sa zmixuje alebo prevedie tak, aby sa zmestil.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Automaticky zistiť\n(predvolené hardvérom)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Kvadrofónny';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (pokročilé)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough kodekov';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Povoľte iba formáty, ktoré podporuje váš AVR alebo HDMI zariadenie.';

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
  String get settingsDetectedAudioCapabilities => 'Zistené zvukové schopnosti';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Zatiaľ nie je k dispozícii žiadna snímka schopností za behu.';

  @override
  String get settingsAudioRouteLabel => 'Trasa';

  @override
  String get settingsAudioDecodeLabel => 'Dekódovanie';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'Trasa pre HD zvuk';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Reproduktor';

  @override
  String get settingsAudioRouteHeadphones => 'Slúchadlá';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kan. PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Diagnostika';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Úroveň videa';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Rozsah videa';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Kodek titulkov';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Povolené zvukové kodeky';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'Zvukové kodeky HLS MPEG-TS';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'Zvukové kodeky HLS fMP4';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'passthrough audio-spdif';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute =>
      'Aktívna zvuková trasa';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Podpora HD zvuku na trase';

  @override
  String get nightMode => 'Nočný režim';

  @override
  String get compressDynamicRange => 'Komprimujte dynamický rozsah';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'Pokročilé mpv';

  @override
  String get enableCustomMpvConf => 'Povoliť Custom mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Pred spustením prehrávania použite súbor mpv.conf určený používateľom';

  @override
  String get unsafeAdvancedMpvOptions => 'Nebezpečné pokročilé možnosti mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'Povoliť širšiu sadu možností mpv. Môže narušiť správanie prehrávania.';

  @override
  String get hardwareDecoding => 'Hardvérové ​​dekódovanie';

  @override
  String get hardwareDecodingSubtitle =>
      'Môže zlepšiť výkon, ale na niektorých zariadeniach môže spôsobiť problémy s prehrávaním.';

  @override
  String get nextUpAndQueuing => 'Ďalej a zaraďovanie do poradia';

  @override
  String get nextUpDisplay => 'Ďalej nahor Zobrazenie';

  @override
  String get extended => 'Rozšírené';

  @override
  String get minimal => 'Minimálne';

  @override
  String get nextUpTimeout => 'Časový limit nabudúce';

  @override
  String secondsValue(int value) {
    return '$value s';
  }

  @override
  String get mediaQueuing => 'Poradie médií';

  @override
  String get autoQueueNextEpisodes =>
      'Automaticky zaradiť ďalšie epizódy do poradia';

  @override
  String get stillWatchingPrompt => 'Výzva stále sleduje';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Po $episodes epizódach / $hours h';
  }

  @override
  String get resumeAndSkip => 'Obnoviť a preskočiť';

  @override
  String get resumeRewind => 'Pretočenie pri pokračovaní';

  @override
  String get unpauseRewind => 'Zrušiť pretáčanie dozadu';

  @override
  String get fiveSeconds => '5 sekúnd';

  @override
  String get tenSeconds => '10 sekúnd';

  @override
  String get fifteenSeconds => '15 sekúnd';

  @override
  String get thirtySeconds => '30 sekúnd';

  @override
  String get skipBackLength => 'Preskočiť späť dĺžku';

  @override
  String get skipForwardLength => 'Preskočiť dĺžku dopredu';

  @override
  String get customMpvConfPath => 'Vlastná cesta mpv.conf';

  @override
  String get notSetMpvConf =>
      'Nie je nastavené. Moon TV vyskúša predvolený súbor mpv.conf v priečinkoch aplikácií/údajov.';

  @override
  String get selectMpvConf => 'Vyberte mpv.conf';

  @override
  String get pathToMpvConf => '/cesta/k/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Nastavenia štýlu (veľkosť, farba, posun) platia pre textové titulky (SRT, VTT, TTML). Titulky ASS/SSA používajú svoj vlastný vložený štýl, pokiaľ nie je vypnuté „priame prehrávanie ASS/SSA“. Bitmapové titulky (PGS, DVB, VobSub) nie je možné preštylizovať.';

  @override
  String get defaultSubtitleLanguage => 'Predvolený jazyk titulkov';

  @override
  String get defaultToNoSubtitles => 'Predvolene sú žiadne titulky';

  @override
  String get turnOffSubtitlesByDefault => 'Predvolene vypnúť titulky';

  @override
  String get subtitleSize => 'Veľkosť titulkov';

  @override
  String get textFillColor => 'Farba výplne textu';

  @override
  String get backgroundColor => 'Farba pozadia';

  @override
  String get textStrokeColor => 'Farba ťahu textu';

  @override
  String get subtitleCustomization => 'Prispôsobenie titulkov';

  @override
  String get subtitleCustomizationDescription => 'Prispôsobte vzhľad titulkov';

  @override
  String get subtitleMode => 'Režim titulkov';

  @override
  String get subtitleModeFlagged => 'Označené';

  @override
  String get subtitleModeAlways => 'Vždy';

  @override
  String get subtitleModeForeign => 'Cudzojazyčné';

  @override
  String get subtitleModeForced => 'Vynútené';

  @override
  String get subtitleModeFlaggedDescription =>
      'Prehrá stopy, ktoré sú v metadátach mediálneho súboru interne označené ako „default“ alebo „forced“.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Automaticky načíta a zobrazí titulky pri každom spustení videa.';

  @override
  String get subtitleModeForeignDescription =>
      'Automaticky zapne titulky, ak je predvolená zvuková stopa v cudzom jazyku.';

  @override
  String get subtitleModeForcedDescription =>
      'Načíta iba titulky výslovne označené príznakom „forced“.';

  @override
  String get subtitleModeNoneDescription =>
      'Úplne vypne automatické načítanie titulkov.';

  @override
  String get fallbackSubtitleLanguage => 'Záložný jazyk titulkov';

  @override
  String get subtitleStream => 'Stream titulkov';

  @override
  String get subtitlePreviewText => 'Rýchla hnedá líška preskočí lenivého psa';

  @override
  String get verticalOffset => 'Vertikálny posun';

  @override
  String get pgsDirectPlay => 'Priame prehrávanie PGS';

  @override
  String get directPlayPgsSubtitles => 'Priame prehrávanie titulkov PGS';

  @override
  String get assSsaDirectPlay => 'Priame prehrávanie ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles => 'Priame prehrávanie titulkov ASS/SSA';

  @override
  String get white => 'Biela';

  @override
  String get black => 'Čierna';

  @override
  String get yellow => 'Žltá';

  @override
  String get green => 'Zelená';

  @override
  String get cyan => 'azúrová';

  @override
  String get red => 'Červená';

  @override
  String get transparent => 'Transparentné';

  @override
  String get semiTransparentBlack => 'Čierna polopriehľadná';

  @override
  String get global => 'globálne';

  @override
  String get desktop => 'Počítač';

  @override
  String get mobile => 'Mobil';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Načítali sa nastavenia profilu $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Nepodarilo sa načítať nastavenia profilu $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Lokálne nastavenia sa synchronizovali s profilom $profile.';
  }

  @override
  String get customizationProfile => 'Profil prispôsobenia';

  @override
  String get customizationProfileDescription =>
      'Vyberte profil, ktorý chcete načítať, upraviť a synchronizovať. Globálne platí všade, pokiaľ ho neprepíše profil zariadenia. Zelená bodka označuje váš aktuálny profil zariadenia.';

  @override
  String get loadProfile => 'Načítať profil';

  @override
  String get syncing => 'Prebieha synchronizácia...';

  @override
  String get syncToProfile => 'Synchronizovať s profilom';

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
  String get profileSyncHidden => 'Synchronizácia profilu je skrytá';

  @override
  String get enablePluginSyncDescription =>
      'Povoľte synchronizáciu doplnku servera v nastaveniach doplnku, aby sa tu zobrazovali ovládacie prvky profilu.';

  @override
  String get quality => 'Kvalita';

  @override
  String get defaultDownloadQuality => 'Predvolená kvalita sťahovania';

  @override
  String get network => 'sieť';

  @override
  String get wifiOnlyDownloads => 'Sťahovanie iba cez WiFi';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Zobrazovať sťahovania na serveri';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Umožniť správcovi servera vidieť vaše prekódované sťahovania na nástenke';

  @override
  String get onlyDownloadOnWifi => 'Sťahujte iba pri pripojení k sieti Wi-Fi';

  @override
  String get storage => 'Skladovanie';

  @override
  String get storageUsed => 'Použité úložisko';

  @override
  String get manage => 'Spravovať';

  @override
  String get calculating => 'Prebieha výpočet...';

  @override
  String get downloadLocation => 'Miesto sťahovania';

  @override
  String get defaultLabel => 'Predvolené';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Uložiť do priečinka Stiahnuté súbory';

  @override
  String get downloadsVisibleToOtherApps =>
      'Downloads/MoonTV, viditeľné pre ostatné aplikácie';

  @override
  String get dangerZone => 'Nebezpečná zóna';

  @override
  String get clearAllDownloads => 'Vymazať všetky stiahnuté súbory';

  @override
  String get original => 'Originál';

  @override
  String get changeDownloadLocation => 'Zmeniť umiestnenie sťahovania';

  @override
  String get changeDownloadLocationDescription =>
      'Nové stiahnuté súbory sa uložia do vybratého priečinka. Existujúce stiahnuté súbory zostanú na svojom aktuálnom mieste a možno ich spravovať v nastaveniach úložiska.';

  @override
  String get confirm => 'Potvrďte';

  @override
  String get cannotWriteToFolder =>
      'Nedá sa zapisovať do vybratého priečinka. Vyberte iné umiestnenie alebo udeľte povolenia na ukladanie.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Uložiť do priečinka Stiahnuté súbory?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Stiahnuté médiá sa uložia do priečinka Downloads/MoonTV na vašom zariadení. Tieto súbory budú viditeľné pre iné aplikácie, ako je vaša galéria alebo hudobný prehrávač.\n\nExistujúce stiahnuté súbory zostanú na svojom aktuálnom mieste.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Povoliť';

  @override
  String get clearAllDownloadsWarning =>
      'Týmto sa odstránia všetky stiahnuté médiá a nemožno to vrátiť späť.';

  @override
  String get clearAll => 'Vymazať všetko';

  @override
  String get navigationStyle => 'Štýl navigácie';

  @override
  String get topBar => 'Horná lišta';

  @override
  String get leftSidebar => 'Ľavý bočný panel';

  @override
  String get showShuffleButton => 'Zobraziť tlačidlo Shuffle';

  @override
  String get showGenresButton => 'Zobraziť tlačidlo žánrov';

  @override
  String get showFavoritesButton => 'Zobraziť tlačidlo Obľúbené';

  @override
  String get showLibrariesInToolbar =>
      'Zobraziť knižnice na paneli s nástrojmi';

  @override
  String get navbarAlwaysExpanded => 'Vždy zobrazovať popisy v navigácii';

  @override
  String get showSeerrButton => 'Zobraziť tlačidlo „Objavte“';

  @override
  String get navbarOpacity => 'Nepriehľadnosť navigačnej lišty';

  @override
  String get navbarColor => 'Farba navigačného panela';

  @override
  String get gray => 'Šedá';

  @override
  String get darkBlue => 'Tmavomodrá';

  @override
  String get purple => 'Fialová';

  @override
  String get teal => 'Modrozelená';

  @override
  String get navy => 'námorníctvo';

  @override
  String get charcoal => 'Drevené uhlie';

  @override
  String get brown => 'Hnedá';

  @override
  String get darkRed => 'Tmavo červená';

  @override
  String get darkGreen => 'Tmavo zelená';

  @override
  String get slate => 'Bridlica';

  @override
  String get indigo => 'Indigová';

  @override
  String get libraryDisplay => 'Zobrazenie knižnice';

  @override
  String get posterSize => 'Veľkosť plagátu';

  @override
  String get extraLarge => 'Extra veľké';

  @override
  String get imageType => 'Typ obrázka';

  @override
  String get posterLabel => 'plagát';

  @override
  String get thumbnailLabel => 'Miniatúra';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get overridePerLibrarySettings =>
      'Prepísať nastavenia jednotlivých knižníc';

  @override
  String get applyImageTypeToAllLibraries =>
      'Použiť typ obrázka na všetky knižnice';

  @override
  String get multiServerLibraries => 'Multiserverové knižnice';

  @override
  String get showLibrariesFromAllServers =>
      'Zobraziť knižnice zo všetkých pripojených serverov';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Povoliť zobrazenie priečinka';

  @override
  String get showFolderBrowsingOption =>
      'Zobraziť možnosť prehliadania priečinkov';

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
  String get groupItemsIntoCollections => 'Zoskupiť položky do kolekcií';

  @override
  String get hideCollectionAssociatedItems =>
      'Skryť položky knižnice patriace do kolekcie pri prehliadaní knižníc';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Upozornenie o zoskupovaní knižnice';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Ak chcete použiť toto nastavenie, uistite sa, že sú v nastaveniach zobrazenia vašej knižnice na serveri zapnuté možnosti „Group movies into collections“ alebo „Group shows into collections“.';

  @override
  String get libraryVisibility => 'Viditeľnosť knižnice';

  @override
  String get libraryVisibilityDescription =>
      'Prepnúť viditeľnosť domovskej stránky podľa knižnice. Reštartujte Moon TV, aby sa zmeny prejavili.';

  @override
  String get showInNavigation => 'Zobraziť v navigácii';

  @override
  String get showInLatestMedia => 'Zobraziť v najnovších médiách';

  @override
  String get sourceLibraries => 'Zdrojové knižnice';

  @override
  String get unknown => 'Neznámy';

  @override
  String get sourceCollections => 'Zdrojové zbierky';

  @override
  String get excludedGenres => 'Vylúčené žánre';

  @override
  String get selectAll => 'Vyberte možnosť Všetky';

  @override
  String itemsSelected(int count) {
    return '$count vybratých';
  }

  @override
  String get mediaBar => 'Panel médií';

  @override
  String get mediaSources => 'Zdroje médií';

  @override
  String get behavior => 'Správanie';

  @override
  String get seconds => 'sekúnd';

  @override
  String get localPreviews => 'Miestne ukážky';

  @override
  String get localPreviewsDescription =>
      'Nakonfigurujte ukážky upútavky, médií a zvuku.';

  @override
  String get mediaBarMode => 'Štýl mediálneho panela';

  @override
  String get mediaBarModeDescription =>
      'Vyberte si medzi rôznymi štýlmi mediálneho panela alebo mediálny panel vypnite';

  @override
  String get mediaBarModeMoonfin => 'Klasický';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Vypnuté';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Povoliť panel médií';

  @override
  String get showFeaturedContentSlideshow =>
      'Zobraziť prezentáciu odporúčaného obsahu doma';

  @override
  String get contentType => 'Typ obsahu';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Filmy a televízne relácie';

  @override
  String get moviesOnly => 'Iba filmy';

  @override
  String get tvShowsOnly => 'Len televízne relácie';

  @override
  String get itemCount => 'Počet položiek';

  @override
  String get noneSelected => 'Nie je vybratá žiadna';

  @override
  String get noneExcluded => 'Žiadne vylúčené';

  @override
  String get autoAdvance => 'Automatický posun';

  @override
  String get autoAdvanceSlides => 'Automaticky prejsť na ďalšiu snímku';

  @override
  String get autoAdvanceInterval => 'Interval automatického posunu';

  @override
  String get trailerPreview => 'Ukážka upútavky';

  @override
  String get autoPlayTrailers =>
      'Automatické prehrávanie upútavok na paneli médií po 3 sekundách';

  @override
  String get trailerAudio => 'Zvuk ukážok';

  @override
  String get enableTrailerAudio => 'Zapnúť zvuk ukážok v mediálnom paneli';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'Ukážka epizódy';

  @override
  String get mediaPreview => 'Ukážka médií';

  @override
  String get episodePreviewDescription =>
      'Zahrajte si 30-sekundovú ukážku na zaostrených, položených alebo dlho stlačených kartách';

  @override
  String get mediaPreviewDescription =>
      'Zahrajte si 30-sekundovú ukážku na zaostrených, položených alebo dlho stlačených kartách';

  @override
  String get previewAudio => 'Ukážka zvuku';

  @override
  String get enablePreviewAudio => 'Povoliť zvuk pre ukážky upútavky a epizódy';

  @override
  String get latestMedia => 'Najnovšie médiá';

  @override
  String get recentlyReleased => 'Nedávno vydané';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Moje médiá';

  @override
  String get myMediaSmall => 'Moje médiá (malé)';

  @override
  String get continueWatching => 'Pokračovať v sledovaní';

  @override
  String get resumeAudio => 'Obnoviť zvuk';

  @override
  String get resumeBooks => 'Pokračovať v knihách';

  @override
  String get activeRecordings => 'Aktívne nahrávky';

  @override
  String get nextUp => 'Ďalej nahor';

  @override
  String get playlists => 'Zoznamy skladieb';

  @override
  String get liveTV => 'Živá televízia';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Domáce Sekcie';

  @override
  String get resetToDefaults => 'Obnoviť predvolené nastavenia';

  @override
  String get homeRowPosterSize => 'Veľkosť plagátu Home Row';

  @override
  String get perRowImageTypeSelection => 'Výber typu obrázka na riadok';

  @override
  String get configureImageTypeForEachRow =>
      'Nakonfigurujte typ obrázka pre každý povolený domovský riadok';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Zlúčiť Pokračovať v pozeraní a Ďalej';

  @override
  String get combineBothRows =>
      'Skombinujte oba riadky do jednej domácej sekcie';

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
  String get fullScreenRows => 'Rozšírené riadky na domovskej obrazovke';

  @override
  String get fullScreenRowsDescription =>
      'Obmedziť domovskú obrazovku na 1 riadok naraz';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Typ obrázka na riadok';

  @override
  String get perRowSettings => 'Nastavenia po riadkoch';

  @override
  String get autoLogin => 'Automatické prihlásenie';

  @override
  String get lastUser => 'Posledný používateľ';

  @override
  String get currentUser => 'Aktuálny používateľ';

  @override
  String get alwaysAuthenticate => 'Vždy overiť';

  @override
  String get requirePasswordWithToken =>
      'Vyžadovať heslo aj s uloženým tokenom';

  @override
  String get confirmExit => 'Potvrďte Koniec';

  @override
  String get showConfirmationBeforeExiting =>
      'Pred opustením ukážte potvrdenie';

  @override
  String get blockContentWithRatings =>
      'Blokovať obsah s nasledujúcimi hodnoteniami:';

  @override
  String get noContentRatingsFound =>
      'Na tomto serveri sa zatiaľ nenašli žiadne hodnotenia obsahu.';

  @override
  String get couldNotLoadServerRatings =>
      'Hodnotenia servera sa nepodarilo načítať. Zobrazujú sa iba uložené hodnotenia.';

  @override
  String get couldNotRefreshRatings =>
      'Nepodarilo sa obnoviť hodnotenia zo servera. Zobrazujú sa uložené hodnotenia.';

  @override
  String get enablePinCode => 'Povoliť PIN kód';

  @override
  String get requirePinToAccess => 'Požadovať PIN na prístup k vášmu účtu';

  @override
  String get changePin => 'Zmeniť PIN';

  @override
  String get setNewPinCode => 'Nastavte nový PIN kód';

  @override
  String get removePin => 'Odstráňte PIN';

  @override
  String get removePinProtection => 'Odstráňte ochranu PIN kódom';

  @override
  String get screensaver => 'Šetrič obrazovky';

  @override
  String get inAppScreensaver => 'Šetrič obrazovky v aplikácii';

  @override
  String get enableBuiltInScreensaver => 'Povoliť vstavaný šetrič obrazovky';

  @override
  String get mode => 'Režim';

  @override
  String get libraryArt => 'Knižnica umenie';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Hodiny';

  @override
  String get timeout => 'Časový limit';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Úroveň stmievania';

  @override
  String get maxAgeRating => 'Maximálne vekové hodnotenie';

  @override
  String get any => 'Akékoľvek';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Vyžadovať vekové hodnotenie';

  @override
  String get onlyShowRatedContent => 'Zobraziť iba hodnotený obsah';

  @override
  String get showClock => 'Zobraziť hodiny';

  @override
  String get displayClockDuringScreensaver =>
      'Zobrazenie hodín počas šetriča obrazovky';

  @override
  String get clockModeStatic => 'Statické';

  @override
  String get clockModeBouncing => 'Poskakujúce';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Kritici)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (publikum)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakritický';

  @override
  String get metacriticUser => 'Metacritic (používateľ)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Hodnotenie komunity';

  @override
  String get ratings => 'hodnotenia';

  @override
  String get additionalRatings => 'Ďalšie hodnotenia';

  @override
  String get showMdbListAndTmdbRatings => 'Zobraziť hodnotenia MDBList a TMDB';

  @override
  String get ratingLabels => 'Hodnotiace štítky';

  @override
  String get showLabelsNextToIcons => 'Zobraziť štítky vedľa ikon hodnotenia';

  @override
  String get ratingBadges => 'Hodnotiace odznaky';

  @override
  String get showDecorativeBadges =>
      'Zobraziť dekoratívne odznaky za hodnoteniami';

  @override
  String get episodeRatings => 'Hodnotenie epizód';

  @override
  String get showRatingsOnEpisodes => 'Zobraziť hodnotenia jednotlivých epizód';

  @override
  String get ratingSources => 'Zdroje hodnotenia';

  @override
  String get ratingSourcesDescription =>
      'Povoľte a zmeňte poradie zdrojov hodnotení zobrazovaných v aplikácii';

  @override
  String get pluginLabel => 'Doplnok Moonbase';

  @override
  String get pluginDetected => 'Plugin zistený';

  @override
  String get pluginNotDetected => 'Plugin nebol zistený';

  @override
  String get pluginDetectedDescription =>
      'Zistil sa doplnok servera. Synchronizácia sa aktivuje automaticky pri prvom nájdení doplnku.';

  @override
  String get pluginNotDetectedDescription =>
      'Serverový plugin momentálne nie je zistený. Miestne nastavenia stále používajú svoje uložené hodnoty alebo vstavané predvolené hodnoty.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nVerzia: $version';
  }

  @override
  String get availableServices => 'Dostupné služby';

  @override
  String get serverPluginSync => 'Synchronizácia serverového pluginu';

  @override
  String get syncSettingsWithPlugin =>
      'Synchronizujte nastavenia s doplnkom servera';

  @override
  String get whatSyncControls => 'Čo ovláda synchronizáciu';

  @override
  String get syncControlsDescription =>
      'Synchronizácia kontroluje iba to, či sa nastavenia podporované doplnkami prenášajú na server a sťahujú zo servera. Výber profilu a akcie synchronizácie profilu sú v nastaveniach prispôsobenia, keď je povolená synchronizácia doplnkov.';

  @override
  String get recentRequests => 'Nedávne žiadosti';

  @override
  String get recentlyAdded => 'Nedávno pridané';

  @override
  String get trending => 'Trendy';

  @override
  String get popularMovies => 'Populárne filmy';

  @override
  String get movieGenres => 'Filmové žánre';

  @override
  String get upcomingMovies => 'Pripravované filmy';

  @override
  String get studios => 'Štúdiá';

  @override
  String get popularSeries => 'Populárna séria';

  @override
  String get seriesGenres => 'Žánre seriálov';

  @override
  String get upcomingSeries => 'Pripravovaná séria';

  @override
  String get networks => 'siete';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Objavte';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Obnovte predvolené hodnoty riadkov';

  @override
  String get enableSeerr => 'Povoliť „Objavte“';

  @override
  String get showSeerrInNavigation =>
      'Zobraziť „Objavte“ v navigácii (treba nastaviť na serveri)';

  @override
  String get seerrUnavailable =>
      'Nedostupné, pretože sekcia „Objavte“ je na serveri vypnutá.';

  @override
  String get nsfwFilter => 'Filter NSFW';

  @override
  String get hideAdultContent => 'Skryť obsah pre dospelých vo výsledkoch';

  @override
  String get seerrNotificationsSection => 'Upozornenia';

  @override
  String get seerrNotifyNewRequestsTitle => 'Upozornenia na nové žiadosti';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Upozorniť ma, keď niekto odošle žiadosť';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Aktualizácie žiadostí';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Schválené, zamietnuté a pridané do vašej knižnice';

  @override
  String get seerrNotifyIssuesTitle => 'Aktualizácie problémov';

  @override
  String get seerrNotifyIssuesSubtitle => 'Nové problémy, odpovede a riešenia';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'Prihlásený ako: $username';
  }

  @override
  String get discoverRows => 'Stránka „Objavte“';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Vyberte riadky, ktoré sa majú zobrazovať na stránke „Objavte“. Presunutím zmeníte poradie. Vaše poradie vás sprevádza aj na ostatných zariadeniach.';

  @override
  String get discoverRowsDescription =>
      'Vyberte riadky, ktoré sa majú zobrazovať na stránke „Objavte“. Presunutím zmeníte poradie.';

  @override
  String get enabled => 'Zapnuté';

  @override
  String get hidden => 'Skryté';

  @override
  String get aboutTitle => 'O';

  @override
  String versionValue(String version) {
    return 'Verzia $version';
  }

  @override
  String get openSourceLicenses => 'Licencie otvoreného zdroja';

  @override
  String get sourceCode => 'Zdrojový kód';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Skontrolujte aktualizácie';

  @override
  String get checksLatestDesktopRelease =>
      'Skontroluje najnovšie vydanie pre túto platformu pre počítače';

  @override
  String get youAreUpToDate => 'Ste aktuálny.';

  @override
  String get couldNotCheckForUpdates =>
      'Momentálne nie je možné skontrolovať aktualizácie.';

  @override
  String get noCompatibleUpdate =>
      'Pre túto platformu sa nenašiel žiadny kompatibilný aktualizačný balík.';

  @override
  String get updateChecksNotSupported =>
      'Na tejto platforme nie sú podporované kontroly aktualizácií.';

  @override
  String get updateNotificationsDisabled =>
      'Upozornenia na aktualizácie sú zakázané.';

  @override
  String get pleaseWaitBeforeChecking => 'Pred opätovnou kontrolou počkajte.';

  @override
  String get latestUpdateAlreadyShown =>
      'Najnovšia aktualizácia už bola zobrazená.';

  @override
  String get updateAvailable => 'K dispozícii je aktualizácia.';

  @override
  String updateAvailableVersion(String version) {
    return 'Dostupná aktualizácia: v$version';
  }

  @override
  String get updateNotifications => 'Aktualizovať upozornenia';

  @override
  String get showWhenUpdatesAvailable =>
      'Zobraziť, kedy sú dostupné aktualizácie';

  @override
  String updateAvailableTitle(String version) {
    return 'Verzia v$version je dostupná';
  }

  @override
  String get readReleaseNotes => 'Prečítajte si poznámky k vydaniu';

  @override
  String get downloadingUpdate => 'Sťahuje sa aktualizácia...';

  @override
  String get updateDownloadFailed =>
      'Sťahovanie aktualizácie zlyhalo. Skúste to znova.';

  @override
  String get openReleasesPage => 'Otvorte stránku vydaní';

  @override
  String get navigation => 'Navigácia';

  @override
  String get watchedIndicatorsBackdrops => 'Sledované ukazovatele, kulisy';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Farba zaostrenia, sledované indikátory, pozadia';

  @override
  String get navbarStyleToolbarAppearance =>
      'Štýl navigačného panela, tlačidlá na paneli nástrojov, vzhľad';

  @override
  String get reorderToggleHomeRows =>
      'Zmeňte poradie a prepínajte domovské riadky';

  @override
  String get featuredContentAppearance => 'Odporúčaný obsah, vzhľad';

  @override
  String get posterSizeImageTypeFolderView =>
      'Veľkosť plagátu, typ obrázka, zobrazenie priečinka';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB a zdroje hodnotenia';

  @override
  String get storageLimit => 'Limit úložiska';

  @override
  String get noLimit => 'Bez obmedzenia';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Limit vyrovnávacej pamäte obrázkov';

  @override
  String get clearImageCache => 'Vymazať vyrovnávaciu pamäť obrázkov';

  @override
  String get imageCacheCleared => 'Vyrovnávacia pamäť obrázkov je vymazaná';

  @override
  String get clear => 'Vymazať';

  @override
  String get browse => 'Prehľadávať';

  @override
  String get seerr => 'Objavte';

  @override
  String get noResults => 'Žiadne výsledky';

  @override
  String get seerrAvailableStatus => 'Dostupné';

  @override
  String get seerrRequestedStatus => 'Požadované';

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
    return 'Sťahuje sa · $percent %';
  }

  @override
  String get seerrImportingStatus => 'Importuje sa';

  @override
  String itemsCount(int count) {
    return '$count položiek';
  }

  @override
  String get seerrSettings => 'Nastavenia sekcie „Objavte“';

  @override
  String get requestMore => 'Vyžiadajte si viac';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Žiadosť';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Zrušiť žiadosť';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Hrajte v Moon TV';

  @override
  String requestedByName(String name) {
    return 'Požiadal $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'schváliť';

  @override
  String get declineAction => 'Odmietnuť';

  @override
  String get similar => 'Podobné';

  @override
  String get recommendations => 'Odporúčania';

  @override
  String cancelRequestForTitle(String title) {
    return 'Zrušiť žiadosť o „$title“?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Zrušiť $count žiadostí o „$title“?';
  }

  @override
  String get keep => 'Udržujte';

  @override
  String get itemNotFoundInLibrary =>
      'Položka sa nenašla vo vašej knižnici Moon TV';

  @override
  String get errorSearchingLibrary => 'Chyba pri vyhľadávaní knižnice';

  @override
  String budgetAmount(String amount) {
    return 'Rozpočet: $amount \$';
  }

  @override
  String revenueAmount(String amount) {
    return 'Tržby: $amount \$';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Požiadať o $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Odoslať žiadosť';

  @override
  String get allSeasons => 'Všetky ročné obdobia';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Rozšírené možnosti';

  @override
  String get noServiceServersConfigured =>
      'Nie sú nakonfigurované žiadne servisné servery';

  @override
  String get server => 'Server';

  @override
  String get qualityProfile => 'Profil kvality';

  @override
  String get rootFolder => 'Koreňový priečinok';

  @override
  String get showMore => 'Zobraziť viac';

  @override
  String get appearances => 'Účinkovanie';

  @override
  String get crewSection => 'Posádka';

  @override
  String ageValue(int age) {
    return 'vek $age';
  }

  @override
  String get noRequests => 'Žiadne žiadosti';

  @override
  String get pendingStatus => 'Čaká na spracovanie';

  @override
  String get declinedStatus => 'Odmietnuté';

  @override
  String get partiallyAvailable => 'Čiastočne k dispozícii';

  @override
  String get downloadingStatus => 'Sťahovanie';

  @override
  String get approvedStatus => 'Schválené';

  @override
  String get notRequestedStatus => 'Nevyžiadané';

  @override
  String get blocklistedStatus => 'Blokované';

  @override
  String get deletedStatus => 'Odstránené';

  @override
  String get failedStatus => 'Zlyhalo';

  @override
  String get processingStatus => 'Spracováva sa';

  @override
  String modifiedByName(String name) {
    return 'Upravil $name';
  }

  @override
  String get completedStatus => 'Dokončené';

  @override
  String get requestErrorDuplicate => 'O tento titul už bolo požiadané';

  @override
  String get requestErrorQuota => 'Dosiahli ste limit žiadostí';

  @override
  String get requestErrorBlocklisted => 'Tento titul je na zozname blokovaných';

  @override
  String get requestErrorNoSeasons =>
      'Nezostali žiadne sezóny, o ktoré možno požiadať';

  @override
  String get requestErrorPermission =>
      'Nemáte oprávnenie na vytvorenie tejto žiadosti';

  @override
  String get seerrRequestsTitle => 'Žiadosti';

  @override
  String get seerrIssuesTitle => 'Problémy';

  @override
  String get sortNewest => 'Najnovšie';

  @override
  String get sortLastModified => 'Naposledy upravené';

  @override
  String get noIssues => 'Žiadne problémy';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Zostáva $remaining z $limit žiadostí o filmy';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Zostáva $remaining z $limit žiadostí o sezóny';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Súčasť kolekcie $name';
  }

  @override
  String get viewCollection => 'Zobraziť kolekciu';

  @override
  String get requestCollection => 'Požiadať o kolekciu';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total filmov · $available dostupných';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Požiadať o $count filmov';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Odosiela sa žiadosť $current z $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Požiadané o $count filmov';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Požiadané o $ok z $total filmov';
  }

  @override
  String get collectionAllRequested =>
      'Všetky filmy sú už dostupné alebo požiadané';

  @override
  String get reportIssue => 'Nahlásiť problém';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Zvuk';

  @override
  String get whatsWrong => 'V čom je problém?';

  @override
  String get allEpisodes => 'Všetky epizódy';

  @override
  String get episode => 'Epizóda';

  @override
  String get openStatus => 'Otvorené';

  @override
  String get resolvedStatus => 'Vyriešené';

  @override
  String get resolveAction => 'Vyriešiť';

  @override
  String get reopenAction => 'Znova otvoriť';

  @override
  String reportedByName(String name) {
    return 'Nahlásil $name';
  }

  @override
  String commentsCount(int count) {
    return '$count komentárov';
  }

  @override
  String get addComment => 'Pridať komentár';

  @override
  String get deleteIssueConfirm => 'Odstrániť tento problém?';

  @override
  String get submitReport => 'Odoslať hlásenie';

  @override
  String get tmdbScore => 'Skóre TMDB';

  @override
  String get releaseDateLabel => 'Dátum vydania';

  @override
  String get firstAirDateLabel => 'Dátum prvého vysielania';

  @override
  String get revenueLabel => 'Výnosy';

  @override
  String get runtimeLabel => 'Dĺžka';

  @override
  String get budgetLabel => 'Rozpočet';

  @override
  String get originalLanguageLabel => 'Pôvodný jazyk';

  @override
  String get seasonsLabel => 'Série';

  @override
  String get episodesLabel => 'Epizódy';

  @override
  String get access => 'Prístup';

  @override
  String get add => 'Pridať';

  @override
  String get address => 'Adresa';

  @override
  String get analytics => 'Analytika';

  @override
  String get catalog => 'Katalóg';

  @override
  String get content => 'Obsah';

  @override
  String get copy => 'Kopírovať';

  @override
  String get create => 'Vytvorte';

  @override
  String get disable => 'Zakázať';

  @override
  String get done => 'Hotovo';

  @override
  String get edit => 'Upraviť';

  @override
  String get encoding => 'Kódovanie';

  @override
  String get error => 'Chyba';

  @override
  String get forward => 'Vpred';

  @override
  String get general => 'Všeobecné';

  @override
  String get go => 'Choď';

  @override
  String get install => 'Inštalovať';

  @override
  String get installed => 'Nainštalované';

  @override
  String get interval => 'Interval';

  @override
  String get name => 'Meno';

  @override
  String get networking => 'vytváranie sietí';

  @override
  String get next => 'Ďalej';

  @override
  String get path => 'Cesta';

  @override
  String get paused => 'Pozastavené';

  @override
  String get permissions => 'Povolenia';

  @override
  String get play => 'Prehrať';

  @override
  String get pause => 'Pozastaviť';

  @override
  String get processing => 'Spracovanie';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Poskytovateľ';

  @override
  String get refresh => 'Obnoviť';

  @override
  String get remote => 'Diaľkové ovládanie';

  @override
  String get rename => 'Premenovať';

  @override
  String get revoke => 'Odvolať';

  @override
  String get role => 'Rola';

  @override
  String get root => 'Koreň';

  @override
  String get run => 'Bežať';

  @override
  String get search => 'Hľadať';

  @override
  String get select => 'Vyberte';

  @override
  String get send => 'Odoslať';

  @override
  String get sessions => 'Relácie';

  @override
  String get set => 'Set';

  @override
  String get status => 'Stav';

  @override
  String get stop => 'Zastaviť';

  @override
  String get streaming => 'Streamovanie';

  @override
  String get time => 'Čas';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Odinštalovať';

  @override
  String get up => 'Hore';

  @override
  String get update => 'Aktualizovať';

  @override
  String get upload => 'Nahrať';

  @override
  String get unmute => 'Zapnúť zvuk';

  @override
  String get mute => 'Stlmiť';

  @override
  String get branding => 'Branding';

  @override
  String get adminDrawerDashboard => 'Nástenka';

  @override
  String get adminDrawerAnalytics => 'Analytika';

  @override
  String get adminDrawerSettings => 'Nastavenia';

  @override
  String get adminDrawerBranding => 'Branding';

  @override
  String get adminDrawerUsers => 'Používatelia';

  @override
  String get adminDrawerLibraries => 'Knižnice';

  @override
  String get adminDrawerDisplay => 'Zobrazenie';

  @override
  String get adminDrawerMetadata => 'Metadáta';

  @override
  String get adminDrawerNfo => 'Nastavenia NFO';

  @override
  String get adminDrawerTranscoding => 'Prekódovanie';

  @override
  String get adminDrawerResume => 'Pokračovať';

  @override
  String get adminDrawerStreaming => 'Streamovanie';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Zariadenia';

  @override
  String get adminDrawerActivity => 'Aktivita';

  @override
  String get adminDrawerNetworking => 'vytváranie sietí';

  @override
  String get adminDrawerApiKeys => 'API kľúče';

  @override
  String get adminDrawerBackups => 'Zálohy';

  @override
  String get adminDrawerLogs => 'Denníky';

  @override
  String get adminDrawerScheduledTasks => 'Naplánované úlohy';

  @override
  String get adminDrawerPlugins => 'Pluginy';

  @override
  String get adminDrawerRepositories => 'úložiská';

  @override
  String get adminDrawerLiveTv => 'Živá televízia';

  @override
  String get adminExitTooltip => 'Ukončiť správcu';

  @override
  String get adminDashboardLoadFailed =>
      'Nepodarilo sa načítať informačný panel';

  @override
  String get adminMediaOverview => 'Prehľad médií';

  @override
  String get adminMediaTotalsError =>
      'Nepodarilo sa načítať súčty médií servera.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Rýchle čítanie o tom, koľko obsahu je na tomto serveri.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Dostupné aktualizácie pluginov: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Pluginy vyžadujúce reštart: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Zlyhané naplánované úlohy: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Nedávne varovania/chyby: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Distribúcia médií';

  @override
  String get analyticsVideoCodecs => 'Video kodeky';

  @override
  String get analyticsAudioCodecs => 'Audio kodeky';

  @override
  String get analyticsContainers => 'Kontajnery';

  @override
  String get analyticsTopGenres => 'Najlepšie žánre';

  @override
  String get analyticsReleaseYears => 'Roky vydania';

  @override
  String get analyticsContentRatings => 'Hodnotenia obsahu';

  @override
  String get analyticsRuntimeBuckets => 'Runtime buckety';

  @override
  String get analyticsFileFormats => 'Formáty súborov';

  @override
  String get analyticsNoData => 'Nie sú k dispozícii žiadne údaje.';

  @override
  String get adminServerInfo => 'Informácie o serveri';

  @override
  String get adminRestartPending => 'Čaká sa na reštart';

  @override
  String get adminServerPaths => 'Serverové cesty';

  @override
  String get adminServerActions => 'Akcie servera';

  @override
  String get adminRestartServer => 'Reštartujte server';

  @override
  String get adminShutdownServer => 'Vypnutie servera';

  @override
  String get adminScanLibraries => 'Skenovať knižnice';

  @override
  String get adminLibraryScanStarted => 'Spustilo sa skenovanie knižnice';

  @override
  String errorGeneric(String error) {
    return 'Chyba: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Prebieha reštart servera';

  @override
  String get adminServerRebootMessage =>
      'Prebieha reštart servera, reštartujte prosím Moon TV';

  @override
  String get adminActiveSessions => 'Aktívne relácie';

  @override
  String get adminSessionsLoadFailed => 'Nepodarilo sa načítať relácie';

  @override
  String get adminNoActiveSessions => 'Žiadne aktívne relácie';

  @override
  String get adminRecentActivity => 'Nedávna aktivita';

  @override
  String get adminNoRecentActivity => 'Žiadna nedávna aktivita';

  @override
  String adminCommandFailed(String error) {
    return 'Príkaz zlyhal: $error';
  }

  @override
  String get adminSendMessage => 'Odoslať správu';

  @override
  String get adminMessageTextHint => 'Text správy';

  @override
  String get adminSetVolume => 'Nastavte hlasitosť';

  @override
  String get sessionPrev => 'Predch';

  @override
  String get sessionRewind => 'Pretočiť späť';

  @override
  String get sessionForward => 'Vpred';

  @override
  String get sessionNext => 'Ďalšie';

  @override
  String get sessionVolumeDown => 'Hlas. –';

  @override
  String get sessionVolumeUp => 'Hlas. +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Prehráva sa';

  @override
  String get volume => 'Hlasitosť';

  @override
  String get actions => 'Akcie';

  @override
  String get videoCodec => 'Video kodek';

  @override
  String get audioCodec => 'Audio kodek';

  @override
  String get hwAccel => 'HW akcelerácia';

  @override
  String get completion => 'Dokončenie';

  @override
  String get direct => 'Priame';

  @override
  String get adminDisconnect => 'Odpojiť';

  @override
  String get failedToLoad => 'Načítanie zlyhalo';

  @override
  String get adminClearDates => 'Vymazať dátumy';

  @override
  String get adminActivitySeverityAll => 'Všetky závažnosti';

  @override
  String get adminActivityDateRange => 'Rozsah dátumov';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Nepodarilo sa načítať denník aktivity: $error';
  }

  @override
  String get adminNoActivityEntries => 'Žiadne záznamy aktivity';

  @override
  String get adminEditDeviceName => 'Upravte názov zariadenia';

  @override
  String get adminCustomName => 'Vlastný názov';

  @override
  String get adminDeviceNameUpdated => 'Názov zariadenia bol aktualizovaný';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Nepodarilo sa aktualizovať zariadenie: $error';
  }

  @override
  String get adminDeleteDevice => 'Odstrániť zariadenie';

  @override
  String get adminDeviceDeleted => 'Zariadenie bolo odstránené';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Nepodarilo sa odstrániť zariadenie: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Odstrániť zariadenie „$name“? Používateľ sa bude musieť na tomto zariadení znova prihlásiť.';
  }

  @override
  String get adminDeleteAllDevices => 'Odstrániť všetky zariadenia';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Odstrániť $count zariadení? Dotknutí používatelia sa budú musieť znova prihlásiť. Vaše aktuálne zariadenie to neovplyvní.';
  }

  @override
  String get adminDevicesDeletedAll => 'Zariadenia odstránené';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Niektoré zariadenia boli odstránené, $count sa odstrániť nepodarilo.';
  }

  @override
  String get adminDevicesLoadFailed => 'Nepodarilo sa načítať zariadenia';

  @override
  String get adminSearchDevices => 'Vyhľadajte zariadenia';

  @override
  String get adminThisDevice => 'Toto zariadenie';

  @override
  String get adminEditName => 'Upraviť meno';

  @override
  String get adminLibrariesLoadFailed => 'Nepodarilo sa načítať knižnice';

  @override
  String get adminNoLibraries => 'Nie sú nakonfigurované žiadne knižnice';

  @override
  String get adminScanAllLibraries => 'Skenovať všetky knižnice';

  @override
  String get adminAddLibrary => 'Pridať knižnicu';

  @override
  String adminScanFailed(String error) {
    return 'Nepodarilo sa spustiť skenovanie: $error';
  }

  @override
  String get adminRenameLibrary => 'Premenovať knižnicu';

  @override
  String get adminNewName => 'Nové meno';

  @override
  String adminLibraryRenamed(String name) {
    return 'Knižnica bola premenovaná na „$name“';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Nepodarilo sa premenovať: $error';
  }

  @override
  String get adminDeleteLibrary => 'Odstrániť knižnicu';

  @override
  String adminLibraryDeleted(String name) {
    return 'Knižnica „$name“ bola odstránená';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Nepodarilo sa odstrániť knižnicu: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Nepodarilo sa pridať cestu: $error';
  }

  @override
  String get adminRemovePath => 'Odstrániť cestu';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Odstrániť „$path“ z tejto knižnice?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Nepodarilo sa odstrániť cestu: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Možnosti knižnice boli uložené';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Nepodarilo sa uložiť možnosti: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Nepodarilo sa načítať knižnicu';

  @override
  String get adminNoMediaPaths => 'Nie sú nakonfigurované žiadne cesty médií';

  @override
  String get adminAddPath => 'Pridať cestu';

  @override
  String get adminBrowseFilesystem => 'Prehľadávať súborový systém servera:';

  @override
  String get adminSaveOptions => 'Možnosti uloženia';

  @override
  String get adminPreferredMetadataLanguage => 'Preferovaný jazyk metadát';

  @override
  String get adminMetadataLanguageHint => 'napr. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Kód krajiny metadát';

  @override
  String get adminMetadataCountryHint => 'napr. USA, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Cesty';

  @override
  String get adminLibraryTabOptions => 'Možnosti';

  @override
  String get adminLibraryTabDownloaders => 'Sťahovače';

  @override
  String get adminLibMetadataSavers => 'Ukladače metadát';

  @override
  String get adminLibSubtitleDownloaders => 'Sťahovače titulkov';

  @override
  String get adminLibLyricDownloaders => 'Sťahovače textov piesní';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Sťahovače metadát: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Načítavače obrázkov: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Tento server neponúka žiadne sťahovače pre tento typ knižnice.';

  @override
  String get adminLibrarySectionGeneral => 'Všeobecné';

  @override
  String get adminLibrarySectionMetadata => 'Metadáta';

  @override
  String get adminLibrarySectionEmbedded => 'Vložené informácie';

  @override
  String get adminLibrarySectionSubtitles => 'Titulky';

  @override
  String get adminLibrarySectionImages => 'Obrázky';

  @override
  String get adminLibrarySectionSeries => 'Seriály';

  @override
  String get adminLibrarySectionMusic => 'Hudba';

  @override
  String get adminLibrarySectionMovies => 'Filmy';

  @override
  String get adminLibRealtimeMonitor => 'Zapnúť monitorovanie v reálnom čase';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Zisťovať zmeny súborov a automaticky ich spracovať.';

  @override
  String get adminLibArchiveMediaFiles =>
      'Považovať archívy za mediálne súbory';

  @override
  String get adminLibEnablePhotos => 'Zobrazovať fotografie';

  @override
  String get adminLibSaveLocalMetadata =>
      'Ukladať obrázky do mediálnych priečinkov';

  @override
  String get adminLibRefreshInterval => 'Automatická obnova metadát';

  @override
  String get adminLibRefreshNever => 'Nikdy';

  @override
  String get adminLibDefault => 'Predvolené';

  @override
  String get adminLibDisplayTitle => 'Zobrazenie';

  @override
  String get adminLibDisplaySection => 'Zobrazenie knižnice';

  @override
  String get adminLibFolderView =>
      'Zobraziť priečinkové zobrazenie s čistými mediálnymi priečinkami';

  @override
  String get adminLibSpecialsInSeasons =>
      'Zobrazovať špeciály v sezónach, v ktorých boli odvysielané';

  @override
  String get adminLibGroupMovies => 'Zoskupiť filmy do kolekcií';

  @override
  String get adminLibGroupShows => 'Zoskupiť seriály do kolekcií';

  @override
  String get adminLibExternalSuggestions =>
      'Zobrazovať externý obsah v návrhoch';

  @override
  String get adminLibDateAddedSection => 'Správanie dátumu pridania';

  @override
  String get adminLibDateAddedLabel => 'Použiť dátum pridania z';

  @override
  String get adminLibDateAddedImport => 'Dátum naskenovania do knižnice';

  @override
  String get adminLibDateAddedFile => 'Dátum vytvorenia súboru';

  @override
  String get adminLibMetadataTitle => 'Metadáta a obrázky';

  @override
  String get adminLibMetadataLangSection => 'Preferovaný jazyk metadát';

  @override
  String get adminLibChaptersSection => 'Kapitoly';

  @override
  String get adminLibDummyChapterDuration =>
      'Dĺžka zástupných kapitol (sekundy)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Dĺžka kapitol vygenerovaných pre médiá, ktoré žiadne nemajú. Nastavením na 0 túto možnosť vypnete.';

  @override
  String get adminLibChapterImageResolution => 'Rozlíšenie obrázkov kapitol';

  @override
  String get adminLibNfoTitle => 'Nastavenia NFO';

  @override
  String get adminLibNfoHelp =>
      'Metadáta NFO sú kompatibilné s Kodi a podobnými klientmi. Nastavenia platia pre všetky knižnice, ktoré ukladajú metadáta NFO.';

  @override
  String get adminLibKodiUser =>
      'Používateľ, pre ktorého sa v súboroch NFO ukladajú údaje o sledovaní';

  @override
  String get adminLibSaveImagePaths =>
      'Ukladať cesty k obrázkom do súborov NFO';

  @override
  String get adminLibPathSubstitution =>
      'Zapnúť náhradu ciest pre cesty k obrázkom v NFO';

  @override
  String get adminLibExtraThumbs =>
      'Kopírovať obrázky extrafanart do priečinka extrathumbs';

  @override
  String get adminLibNone => 'Žiadne';

  @override
  String adminLibRefreshDays(int days) {
    return '$days dní';
  }

  @override
  String get adminLibEmbeddedTitles => 'Použiť vložené názvy';

  @override
  String get adminLibEmbeddedExtrasTitles => 'Použiť vložené názvy pre bonusy';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Použiť vložené informácie o epizódach';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Povoliť vložené titulky';

  @override
  String get adminLibEmbeddedAllowAll => 'Povoliť všetky';

  @override
  String get adminLibEmbeddedAllowText => 'Len textové';

  @override
  String get adminLibEmbeddedAllowImage => 'Len obrázkové';

  @override
  String get adminLibEmbeddedAllowNone => 'Žiadne';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Preskočiť sťahovanie, ak sú prítomné vložené titulky';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Preskočiť sťahovanie, ak zvuková stopa zodpovedá jazyku sťahovania';

  @override
  String get adminLibRequirePerfectMatch => 'Vyžadovať presnú zhodu titulkov';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Ukladať titulky do mediálnych priečinkov';

  @override
  String get adminLibChapterImageExtraction => 'Extrahovať obrázky kapitol';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Extrahovať obrázky kapitol počas skenovania knižnice';

  @override
  String get adminLibTrickplayExtraction =>
      'Zapnúť extrakciu obrázkov trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Extrahovať obrázky trickplay počas skenovania knižnice';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Ukladať obrázky trickplay do mediálnych priečinkov';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Automaticky zlúčiť seriály rozdelené do viacerých priečinkov';

  @override
  String get adminLibSeasonZeroName => 'Zobrazovaný názov nultej sezóny';

  @override
  String get adminLibLufsScan =>
      'Zapnúť skenovanie LUFS na normalizáciu hlasitosti';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Uprednostniť neštandardnú značku interpretov';

  @override
  String get adminLibAutoAddToCollection =>
      'Automaticky pridávať filmy do kolekcií';

  @override
  String get adminLibraryNameRequired => 'Vyžaduje sa názov knižnice';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Nepodarilo sa vytvoriť knižnicu: $error';
  }

  @override
  String get adminLibraryName => 'Názov knižnice';

  @override
  String get adminSelectedPaths => 'Vybrané cesty:';

  @override
  String get adminNoPathsAdded =>
      'Nie sú pridané žiadne cesty (možno pridať neskôr)';

  @override
  String get adminCreateLibrary => 'Vytvoriť knižnicu';

  @override
  String get paths => 'Cesty:';

  @override
  String get adminDisableUser => 'Zakázať používateľa';

  @override
  String get adminEnableUser => 'Povoliť používateľa';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Zakázať používateľa $name? Nebude sa môcť prihlásiť.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Povoliť používateľa $name? Bude sa môcť znova prihlásiť.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Používateľ „$name“ bol zakázaný';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Používateľ „$name“ bol povolený';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Nepodarilo sa aktualizovať pravidlá používateľa: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Používateľov sa nepodarilo načítať';

  @override
  String get adminSearchUsers => 'Vyhľadajte používateľov';

  @override
  String get adminEditUser => 'Upraviť používateľa';

  @override
  String get adminAddUser => 'Pridať používateľa';

  @override
  String adminUserCreateFailed(String error) {
    return 'Nepodarilo sa vytvoriť používateľa: $error';
  }

  @override
  String get adminCreateUser => 'Vytvoriť používateľa';

  @override
  String get adminPasswordOptional => 'Heslo (voliteľné)';

  @override
  String get adminUsernameRequired => 'Používateľské meno nemôže byť prázdne';

  @override
  String get adminNoProfileChanges => 'Žiadne zmeny profilu na uloženie';

  @override
  String get adminProfileSaved => 'Profil bol uložený';

  @override
  String adminSaveFailed(String error) {
    return 'Nepodarilo sa uložiť: $error';
  }

  @override
  String get adminPermissionsSaved => 'Povolenia boli uložené';

  @override
  String get adminPasswordsMismatch => 'Heslá sa nezhodujú';

  @override
  String adminFailed(String error) {
    return 'Zlyhalo: $error';
  }

  @override
  String get adminUserLoadFailed => 'Používateľa sa nepodarilo načítať';

  @override
  String get adminBackToUsers => 'Späť na Používateľov';

  @override
  String get adminSaveProfile => 'Uložiť profil';

  @override
  String get adminDeleteUser => 'Odstrániť používateľa';

  @override
  String get admin => 'Správca';

  @override
  String get adminFullAccessWarning =>
      'Administrátori majú úplný prístup k serveru. Udeľujte opatrne.';

  @override
  String get administrator => 'správca';

  @override
  String get adminHiddenUser => 'Skrytý používateľ';

  @override
  String get disabled => 'Vypnuté';

  @override
  String get adminAllowMediaPlayback => 'Povoliť prehrávanie médií';

  @override
  String get adminAllowAudioTranscoding => 'Povoliť prekódovanie zvuku';

  @override
  String get adminAllowVideoTranscoding => 'Povoliť prekódovanie videa';

  @override
  String get adminAllowRemuxing => 'Povoliť remuxovanie';

  @override
  String get adminForceRemoteTranscoding =>
      'Vynútiť prekódovanie vzdialeného zdroja';

  @override
  String get adminAllowContentDeletion => 'Povoliť odstraňovanie obsahu';

  @override
  String get adminAllowContentDownloading => 'Povoliť sťahovanie obsahu';

  @override
  String get adminAllowPublicSharing => 'Povoliť verejné zdieľanie';

  @override
  String get adminAllowRemoteControl =>
      'Povoliť diaľkové ovládanie iných používateľov';

  @override
  String get adminAllowSharedDeviceControl =>
      'Povoliť ovládanie zdieľaného zariadenia';

  @override
  String get adminAllowRemoteAccess => 'Povoliť vzdialený prístup';

  @override
  String get adminRemoteBitrateLimit =>
      'Limit bitovej rýchlosti vzdialeného klienta (b/s)';

  @override
  String get adminLeaveEmptyNoLimit => 'Nechajte prázdne bez obmedzenia';

  @override
  String get adminMaxActiveSessions => 'Maximálny počet aktívnych relácií';

  @override
  String get adminAllowLiveTvAccess => 'Povoliť prístup k živej televízii';

  @override
  String get adminAllowLiveTvManagement =>
      'Povoliť správu živého televízneho vysielania';

  @override
  String get adminAllowCollectionManagement => 'Povoliť správu zbierky';

  @override
  String get adminAllowSubtitleManagement => 'Povoliť správu titulkov';

  @override
  String get adminAllowLyricManagement => 'Povoliť správu textov';

  @override
  String get adminSavePermissions => 'Uložiť povolenia';

  @override
  String get adminEnableAllLibraryAccess =>
      'Povoliť prístup do všetkých knižníc';

  @override
  String get adminSaveAccess => 'Uložiť prístup';

  @override
  String get adminChangePassword => 'Zmeniť heslo';

  @override
  String get adminNewPassword => 'Nové heslo';

  @override
  String get adminConfirmPassword => 'Potvrďte heslo';

  @override
  String get adminSetPassword => 'Nastaviť heslo';

  @override
  String get adminResetPassword => 'Obnoviť heslo';

  @override
  String get adminPasswordReset => 'Obnovenie hesla';

  @override
  String get adminPasswordUpdated => 'Heslo bolo aktualizované';

  @override
  String get adminUserSettings => 'Používateľské nastavenia';

  @override
  String get adminLibraryAccess => 'Prístup do knižnice';

  @override
  String get adminDeviceAndChannelAccess => 'Prístup k zariadeniam a kanálom';

  @override
  String get adminEnableAllDevices => 'Povoliť prístup ku všetkým zariadeniam';

  @override
  String get adminEnableAllChannels => 'Povoliť prístup ku všetkým kanálom';

  @override
  String get adminParentalControl => 'Rodičovská kontrola';

  @override
  String get adminMaxParentalRating =>
      'Maximálne povolené rodičovské hodnotenie';

  @override
  String get adminMaxParentalRatingHint =>
      'Obsah s vyšším hodnotením bude pred týmto používateľom skrytý.';

  @override
  String get adminParentalRatingNone => 'Žiadne';

  @override
  String get adminBlockUnratedItems =>
      'Blokovať položky bez hodnotenia alebo s nerozpoznaným hodnotením';

  @override
  String get adminUnratedBook => 'Knihy';

  @override
  String get adminUnratedChannelContent => 'Kanály';

  @override
  String get adminUnratedLiveTvChannel => 'Živá televízia';

  @override
  String get adminUnratedMovie => 'Filmy';

  @override
  String get adminUnratedMusic => 'Hudba';

  @override
  String get adminUnratedTrailer => 'Ukážky';

  @override
  String get adminUnratedSeries => 'Seriály';

  @override
  String get adminAccessSchedules => 'Plány prístupu';

  @override
  String get adminAccessSchedulesHint =>
      'Povoliť prístup len počas nižšie naplánovaných časov. Ak nie je nastavený žiadny plán, prístup je povolený celý deň.';

  @override
  String get adminAddSchedule => 'Pridať plán';

  @override
  String get adminScheduleDay => 'Deň';

  @override
  String get adminScheduleStart => 'Začiatok';

  @override
  String get adminScheduleEnd => 'Koniec';

  @override
  String get adminDayEveryday => 'Každý deň';

  @override
  String get adminDayWeekday => 'Pracovný deň';

  @override
  String get adminDayWeekend => 'Víkend';

  @override
  String get adminDaySunday => 'Nedeľa';

  @override
  String get adminDayMonday => 'Pondelok';

  @override
  String get adminDayTuesday => 'Utorok';

  @override
  String get adminDayWednesday => 'Streda';

  @override
  String get adminDayThursday => 'Štvrtok';

  @override
  String get adminDayFriday => 'Piatok';

  @override
  String get adminDaySaturday => 'Sobota';

  @override
  String get adminAllowedTags => 'Povolené značky';

  @override
  String get adminAllowedTagsHint =>
      'Zobrazí sa iba obsah s týmito značkami. Ak chcete povoliť všetko, nechajte pole prázdne.';

  @override
  String get adminBlockedTags => 'Blokované značky';

  @override
  String get adminBlockedTagsHint =>
      'Obsah s týmito značkami bude pred týmto používateľom skrytý.';

  @override
  String get adminAddTag => 'Pridať značku';

  @override
  String get adminEnabledDevices => 'Povolené zariadenia';

  @override
  String get adminEnabledChannels => 'Povolené kanály';

  @override
  String get adminAuthProvider => 'Poskytovateľ overenia';

  @override
  String get adminPasswordResetProvider => 'Poskytovateľ obnovenia hesla';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Maximálny počet neúspešných prihlásení pred zamknutím';

  @override
  String get adminLoginAttemptsHint =>
      'Nastavte 0 pre predvolenú hodnotu alebo -1 na vypnutie zamykania.';

  @override
  String get adminSyncPlayAccess => 'Prístup k SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Povoliť vytváranie skupín a pripájanie sa k nim';

  @override
  String get adminSyncPlayJoin => 'Povoliť pripájanie sa k skupinám';

  @override
  String get adminSyncPlayNone => 'Bez prístupu';

  @override
  String get adminContentDeletionFolders => 'Povoliť odstraňovanie obsahu z';

  @override
  String get adminResetPasswordWarning =>
      'Týmto sa heslo odstráni. Používateľ sa bude môcť prihlásiť bez hesla.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Server vrátil HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Naozaj chcete odstrániť používateľa $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Používateľ „$name“ bol odstránený';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Nepodarilo sa odstrániť používateľa: $error';
  }

  @override
  String get adminCreateApiKey => 'Vytvorte kľúč API';

  @override
  String get adminAppName => 'Názov aplikácie';

  @override
  String get adminApiKeyCreated => 'Kľúč API bol vytvorený';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Kľúč bol úspešne vytvorený. Server nevrátil token. Skontrolujte kľúče API servera.';

  @override
  String get adminKeyCopied => 'Kľúč bol skopírovaný do schránky';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Nepodarilo sa vytvoriť kľúč: $error';
  }

  @override
  String get adminKeyTokenMissing => 'V odpovedi servera chýba kľúčový token';

  @override
  String get adminRevokeApiKey => 'Odvolať kľúč API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Odvolať kľúč pre $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Kľúč API bol odvolaný';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Nepodarilo sa odvolať kľúč: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Nepodarilo sa načítať kľúče API';

  @override
  String get adminApiKeysTitle => 'API kľúče';

  @override
  String get adminCreateKey => 'Vytvoriť kľúč';

  @override
  String get adminNoApiKeys => 'Nenašli sa žiadne kľúče API';

  @override
  String get adminUnknownApp => 'Neznáma aplikácia';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nVytvorené: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Vytvoriť zálohu';

  @override
  String get adminBackupInclude => 'Vyberte, čo sa má do zálohy zahrnúť.';

  @override
  String get adminBackupDatabase => 'Databáza';

  @override
  String get adminBackupDatabaseAlways => 'Vždy zahrnuté';

  @override
  String get adminBackupMetadata => 'Metadáta';

  @override
  String get adminBackupSubtitles => 'Titulky';

  @override
  String get adminBackupTrickplay => 'Obrázky trickplay';

  @override
  String get adminCreatingBackup => 'Vytvára sa záloha...';

  @override
  String get adminBackupCreated => 'Záloha bola úspešne vytvorená';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Nepodarilo sa vytvoriť zálohu: $error';
  }

  @override
  String get adminBackupPathMissing => 'V odpovedi servera chýba záložná cesta';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Nepodarilo sa načítať manifest: $error';
  }

  @override
  String get adminConfirmRestore => 'Potvrďte obnovenie';

  @override
  String get adminRestoringBackup => 'Obnovuje sa záloha...';

  @override
  String adminRestoreFailed(String error) {
    return 'Nepodarilo sa obnoviť zálohu: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Nepodarilo sa načítať zálohy';

  @override
  String get adminCreateBackup => 'Vytvoriť zálohu';

  @override
  String get adminNoBackups => 'Nenašli sa žiadne zálohy';

  @override
  String get adminViewDetails => 'Zobraziť podrobnosti';

  @override
  String get restore => 'Obnoviť';

  @override
  String get adminLogsLoadFailed => 'Nepodarilo sa načítať denníky servera';

  @override
  String get adminNoLogFiles => 'Nenašli sa žiadne protokolové súbory';

  @override
  String get adminLogCopied => 'Denník bol skopírovaný do schránky';

  @override
  String get adminSaveLogFile => 'Uložiť súbor denníka';

  @override
  String adminSavedTo(String path) {
    return 'Uložené do $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Nepodarilo sa uložiť súbor: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Nepodarilo sa načítať $fileName';
  }

  @override
  String get adminSearchInLog => 'Hľadaj v denníku';

  @override
  String get adminNoMatchingLines => 'Žiadne zodpovedajúce riadky';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Nepodarilo sa načítať úlohy: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Nenašli sa žiadne naplánované úlohy';

  @override
  String get adminNoTasksMatchFilter =>
      'Aktuálnemu filtru nezodpovedajú žiadne úlohy';

  @override
  String adminTaskStartFailed(String error) {
    return 'Nepodarilo sa spustiť úlohu: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Nepodarilo sa zastaviť úlohu: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Nepodarilo sa načítať úlohu: $error';
  }

  @override
  String get adminRunNow => 'Spustiť teraz';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Nepodarilo sa odstrániť spúšťač: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Nepodarilo sa pridať spúšťač: $error';
  }

  @override
  String get adminLastExecution => 'Posledná poprava';

  @override
  String get adminTriggers => 'Spúšťače';

  @override
  String get adminAddTrigger => 'Pridať spúšťač';

  @override
  String get adminNoTriggers => 'Nie sú nakonfigurované žiadne spúšťače';

  @override
  String get adminTriggerType => 'Typ spúšťača';

  @override
  String get adminTimeLimit => 'Časový limit (voliteľné)';

  @override
  String get adminNoLimit => 'Bez obmedzenia';

  @override
  String adminHours(String hours) {
    return '$hours hod.';
  }

  @override
  String get adminDayOfWeek => 'Deň v týždni';

  @override
  String get adminSearchPlugins => 'Hľadať doplnky...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Nepodarilo sa prepnúť plugin: $error';
  }

  @override
  String get adminUninstallPlugin => 'Odinštalovať doplnok';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Naozaj chcete odinštalovať „$name“?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Nepodarilo sa odinštalovať plugin: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Nepodarilo sa nainštalovať balík: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Nepodarilo sa nainštalovať aktualizáciu: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Nepodarilo sa načítať pluginy: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Vášmu vyhľadávaniu nezodpovedajú žiadne doplnky';

  @override
  String get adminNoPluginsInstalled => 'Nie sú nainštalované žiadne doplnky';

  @override
  String adminInstallUpdate(String version) {
    return 'Nainštalovať aktualizáciu (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Nepodarilo sa načítať katalóg: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Vášmu vyhľadávaniu nezodpovedajú žiadne balíky';

  @override
  String get adminNoPackagesAvailable => 'Nie sú k dispozícii žiadne balíčky';

  @override
  String get adminExperimentalIntegration => 'Experimentálna integrácia';

  @override
  String get adminExperimentalWarning =>
      'Integrácia nastavení pluginu je stále experimentálna. Niektoré stránky s nastaveniami sa nemusia vykresliť správne.';

  @override
  String get continueAction => 'Pokračovať';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '„$name“ bude odstránený po reštarte servera';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Nepodarilo sa odinštalovať: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Aktualizuje sa „$name“ na v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'Nie je možné otvoriť nastavenia: chýba autorizačný token.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Nepodarilo sa načítať plugin: $error';
  }

  @override
  String get adminPluginNotFound => 'Doplnok sa nenašiel';

  @override
  String adminPluginVersion(String version) {
    return 'Verzia $version';
  }

  @override
  String get adminEnablePlugin => 'Povoliť doplnok';

  @override
  String get adminPluginSettingsPage => 'Stránka s nastaveniami pluginu';

  @override
  String get adminRevisionHistory => 'História revízií';

  @override
  String get adminNoChangelog => 'Nie je k dispozícii žiadny zoznam zmien.';

  @override
  String get adminRemoveRepository => 'Odstrániť úložisko';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Naozaj chcete odstrániť „$name“?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Nepodarilo sa uložiť repozitáre: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Nepodarilo sa načítať repozitáre: $error';
  }

  @override
  String get adminRepositoryNameHint => 'napr. Jellyfin Stabilné';

  @override
  String get adminRepositoryUrl => 'Adresa URL úložiska';

  @override
  String get adminAddEntry => 'Pridať záznam';

  @override
  String get adminInvalidUrl => 'Neplatná adresa URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Nepodarilo sa načítať nastavenia pluginu: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Nepodarilo sa otvoriť $uri';
  }

  @override
  String get adminOpenInBrowser => 'Otvoriť v prehliadači';

  @override
  String get adminOpenExternally => 'Otvorte zvonka';

  @override
  String get adminGeneralSettings => 'Všeobecné nastavenia';

  @override
  String get adminServerName => 'Názov servera';

  @override
  String get adminPreferredMetadataCountry => 'Preferovaná krajina metadát';

  @override
  String get adminCachePath => 'Cesta vyrovnávacej pamäte';

  @override
  String get adminMetadataPath => 'Cesta metadát';

  @override
  String get adminLibraryScanConcurrency => 'Súbežnosť skenovania knižnice';

  @override
  String get adminParallelImageEncodingLimit =>
      'Limit paralelného kódovania obrázkov';

  @override
  String get adminSlowResponseThreshold => 'Prah pomalej odozvy (ms)';

  @override
  String get adminBrandingSaved => 'Nastavenia budovania značky boli uložené';

  @override
  String get adminBrandingLoadFailed =>
      'Nepodarilo sa načítať nastavenia značky';

  @override
  String get adminLoginDisclaimer => 'Vylúčenie zodpovednosti pri prihlásení';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML zobrazené pod prihlasovacím formulárom';

  @override
  String get adminCustomCss => 'Vlastné CSS';

  @override
  String get adminCustomCssHint => 'Vlastné CSS aplikované na webové rozhranie';

  @override
  String get adminEnableSplashScreen => 'Povoliť úvodnú obrazovku';

  @override
  String get adminStreamingSaved => 'Nastavenia streamovania boli uložené';

  @override
  String get adminStreamingLoadFailed =>
      'Nepodarilo sa načítať nastavenia streamovania';

  @override
  String get adminStreamingDescription =>
      'Nastavte globálne limity prenosovej rýchlosti pre vzdialené pripojenia.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Limit bitovej rýchlosti vzdialeného klienta (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Nechajte prázdne alebo 0 pre neobmedzené';

  @override
  String get adminPlaybackSaved => 'Nastavenia prehrávania boli uložené';

  @override
  String get adminPlaybackLoadFailed =>
      'Nepodarilo sa načítať nastavenia prehrávania';

  @override
  String get adminPlaybackTranscoding => 'Prehrávanie / prekódovanie';

  @override
  String get adminHardwareAcceleration => 'Hardvérová akcelerácia';

  @override
  String get adminVaapiDevice => 'VA-API zariadenie';

  @override
  String get adminEnableHardwareEncoding => 'Povoliť hardvérové ​​kódovanie';

  @override
  String get adminEnableHardwareDecoding =>
      'Povoliť hardvérové ​​dekódovanie pre:';

  @override
  String get adminEncodingThreads => 'Kódovanie vlákien';

  @override
  String get adminAutomatic => '0 = automaticky';

  @override
  String get adminTranscodingTempPath => 'Tempová cesta prekódovania';

  @override
  String get adminEnableFallbackFont => 'Povoliť záložné písmo';

  @override
  String get adminFallbackFontPath => 'Cesta náhradného písma';

  @override
  String get adminAllowSegmentDeletion => 'Povoliť vymazanie segmentu';

  @override
  String get adminSegmentKeepSeconds => 'Zachovanie segmentu (v sekundách)';

  @override
  String get adminThrottleBuffering => 'Tlmenie škrtiacej klapky';

  @override
  String get adminTrickplaySaved => 'Nastavenia Trickplay boli uložené';

  @override
  String get adminTrickplayLoadFailed =>
      'Nepodarilo sa načítať nastavenia trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Povoliť hardvérovú akceleráciu';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Povoliť iba extrakciu kľúčového rámca';

  @override
  String get adminKeyFrameSubtitle => 'Rýchlejšie, ale s nižšou presnosťou';

  @override
  String get adminScanBehavior => 'Správanie pri skenovaní';

  @override
  String get adminProcessPriority => 'Priorita procesu';

  @override
  String get adminImageSettings => 'Nastavenia obrazu';

  @override
  String get adminIntervalMs => 'Interval (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Ako často snímať snímky';

  @override
  String get adminWidthResolutions => 'Rozlíšenia šírky';

  @override
  String get adminTileWidth => 'Šírka dlaždice';

  @override
  String get adminTileHeight => 'Výška dlaždice';

  @override
  String get adminQualitySubtitle =>
      'Nižšie hodnoty = lepšia kvalita, väčšie súbory';

  @override
  String get adminProcessThreads => 'Procesné vlákna';

  @override
  String get adminResumeSaved => 'Obnoviť uložené nastavenia';

  @override
  String get adminResumeLoadFailed =>
      'Nepodarilo sa načítať nastavenia obnovenia';

  @override
  String get adminResumeDescription =>
      'Nakonfigurujte, kedy má byť obsah označený ako čiastočne prehratý alebo úplne prehraný.';

  @override
  String get adminMinResumePercentage => 'Minimálne percento obnovenia';

  @override
  String get adminMinResumeSubtitle =>
      'Ak chcete uložiť postup, obsah sa musí prehrať po tomto percente';

  @override
  String get adminMaxResumePercentage => 'Maximálne percento obnovenia';

  @override
  String get adminMaxResumeSubtitle =>
      'Po tomto percente sa obsah považuje za úplne prehratý';

  @override
  String get adminMinResumeDuration => 'Minimálne trvanie obnovenia (sekundy)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Položky kratšie ako toto nie je možné obnoviť';

  @override
  String get audiobooks => 'Audioknihy';

  @override
  String get adminMinAudiobookResume =>
      'Minimálne percento obnovenia audioknihy';

  @override
  String get adminMaxAudiobookResume =>
      'Maximálne percento obnovenia audioknihy';

  @override
  String get adminNetworkingSaved =>
      'Nastavenia siete boli uložené. Môže sa vyžadovať reštart servera.';

  @override
  String get adminNetworkingLoadFailed =>
      'Nepodarilo sa načítať nastavenia siete';

  @override
  String get adminNetworkingWarning =>
      'Zmeny nastavení siete môžu vyžadovať reštart servera.';

  @override
  String get adminEnableRemoteAccess => 'Povoliť vzdialený prístup';

  @override
  String get ports => 'Porty';

  @override
  String get adminHttpPort => 'Port HTTP';

  @override
  String get adminHttpsPort => 'Port HTTPS';

  @override
  String get adminPublicHttpsPort => 'Verejný port HTTPS';

  @override
  String get adminBaseUrl => 'Základná adresa URL';

  @override
  String get adminBaseUrlHint => 'napr. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Povoliť HTTPS';

  @override
  String get adminLocalNetwork => 'Lokálna sieť';

  @override
  String get adminLocalNetworkAddresses => 'Lokálne sieťové adresy';

  @override
  String get adminKnownProxies => 'Známe proxy';

  @override
  String get adminRemoteIpFilter => 'Vzdialený filter IP';

  @override
  String get adminRemoteIpFilterEntries => 'Vzdialený IP filter';

  @override
  String get adminCertificatePath => 'Cesta k certifikátu';

  @override
  String get whitelist => 'Zoznam povolených';

  @override
  String get blacklist => 'Čierna listina';

  @override
  String get notSet => 'Nie je nastavené';

  @override
  String get adminMetadataSaved => 'Metadáta boli uložené';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Nepodarilo sa načítať metadáta: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Nepodarilo sa uložiť metadáta: $error';
  }

  @override
  String get adminRefreshMetadata => 'Obnoviť metadáta';

  @override
  String get recursive => 'Rekurzívne';

  @override
  String get adminReplaceAllMetadata => 'Nahradiť všetky metadáta';

  @override
  String get adminReplaceAllImages => 'Nahradiť všetky obrázky';

  @override
  String get adminMetadataRefreshRequested => 'Požaduje sa obnovenie metadát';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Nepodarilo sa obnoviť metadáta: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Nenašli sa žiadne vzdialené zhody';

  @override
  String get adminRemoteResults => 'Vzdialené výsledky';

  @override
  String get adminRemoteMetadataApplied => 'Použili sa vzdialené metadáta';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Vzdialené vyhľadávanie zlyhalo: $error';
  }

  @override
  String get adminUpdateContentType => 'Aktualizovať typ obsahu';

  @override
  String get adminContentType => 'Typ obsahu';

  @override
  String get adminContentTypeUpdated => 'Typ obsahu bol aktualizovaný';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Nepodarilo sa aktualizovať typ obsahu: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Nepodarilo sa načítať editor metadát';

  @override
  String get adminNoPeopleEntries => 'Žiadne záznamy ľudí';

  @override
  String get adminNoExternalIds =>
      'Nie sú k dispozícii žiadne externé identifikátory';

  @override
  String adminImageUpdated(String imageType) {
    return 'Obrázok $imageType bol aktualizovaný';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Nepodarilo sa stiahnuť obrázok: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Nepodporovaný formát obrázka';

  @override
  String get adminImageReadFailed => 'Nepodarilo sa prečítať vybratý obrázok';

  @override
  String adminImageUploaded(String imageType) {
    return 'Obrázok $imageType bol nahraný';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Nepodarilo sa nahrať obrázok: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Odstrániť obrázok $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Obrázok $imageType bol odstránený';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Nepodarilo sa odstrániť obrázok: $error';
  }

  @override
  String get adminAllProviders => 'Všetci poskytovatelia';

  @override
  String get adminNoRemoteImages => 'Nenašli sa žiadne vzdialené obrázky';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Vyhľadávanie tunerov zlyhalo: $error';
  }

  @override
  String get adminAddTuner => 'Pridať tuner';

  @override
  String get adminEditTuner => 'Upraviť tuner';

  @override
  String get adminTunerTypeM3u => 'Tuner M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Súbor alebo URL';

  @override
  String get adminTunerIpAddress => 'IP adresa tunera';

  @override
  String get adminTunerFriendlyName => 'Zrozumiteľný názov';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Limit súčasných pripojení';

  @override
  String get adminTunerCountHelp =>
      'Maximálny počet streamov, ktoré tuner naraz povolí. Nastavením na 0 zrušíte obmedzenie.';

  @override
  String get adminTunerFallbackBitrate =>
      'Záložný maximálny bitový tok streamovania';

  @override
  String get adminTunerImportFavoritesOnly => 'Importovať iba obľúbené kanály';

  @override
  String get adminTunerAllowHwTranscoding => 'Povoliť hardvérové prekódovanie';

  @override
  String get adminTunerAllowFmp4 => 'Povoliť prekódovací kontajner fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Povoliť zdieľanie streamov';

  @override
  String get adminTunerEnableStreamLooping => 'Zapnúť opakovanie streamu';

  @override
  String get adminTunerIgnoreDts => 'Ignorovať DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Čítať vstup v natívnej snímkovej frekvencii';

  @override
  String get adminEditProvider => 'Upraviť poskytovateľa';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Súbor alebo URL';

  @override
  String get adminXmltvMoviePrefix => 'Predpona filmov';

  @override
  String get adminXmltvMovieCategories => 'Kategórie filmov';

  @override
  String get adminXmltvCategoriesHelp =>
      'Viacero kategórií oddeľte zvislou čiarou.';

  @override
  String get adminXmltvKidsCategories => 'Kategórie pre deti';

  @override
  String get adminXmltvNewsCategories => 'Kategórie správ';

  @override
  String get adminXmltvSportsCategories => 'Kategórie športu';

  @override
  String get adminSdUsername => 'Používateľské meno';

  @override
  String get adminSdPassword => 'Heslo';

  @override
  String get adminSdCountry => 'Krajina';

  @override
  String get adminSdCountrySelect => 'Vyberte krajinu';

  @override
  String get adminSdPostalCode => 'PSČ';

  @override
  String get adminSdGetListings => 'Získať zoznamy';

  @override
  String get adminSdListings => 'Zoznamy';

  @override
  String get adminEnableAllTuners => 'Zapnúť všetky tunery';

  @override
  String get adminTunerType => 'Typ tunera';

  @override
  String get adminTunerAdded => 'Tuner dodal';

  @override
  String adminTunerAddFailed(String error) {
    return 'Nepodarilo sa pridať tuner: $error';
  }

  @override
  String get adminAddGuideProvider => 'Pridať poskytovateľa sprievodcov';

  @override
  String get adminProviderType => 'Typ poskytovateľa';

  @override
  String get adminProviderAdded => 'Poskytovateľ bol pridaný';

  @override
  String adminProviderAddFailed(String error) {
    return 'Nepodarilo sa pridať poskytovateľa: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Nepodarilo sa odstrániť tuner: $error';
  }

  @override
  String get adminTunerResetRequested => 'Vyžiadaný reset tunera';

  @override
  String adminTunerResetFailed(String error) {
    return 'Nepodarilo sa resetovať tuner: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Tento typ tunera nepodporuje resetovanie.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Nepodarilo sa odstrániť poskytovateľa: $error';
  }

  @override
  String get adminRecordingSettings => 'Nastavenia nahrávania';

  @override
  String get adminPrePadding => 'Predvyplnenie (minúty)';

  @override
  String get adminPostPadding => 'Po odsadení (minúty)';

  @override
  String get adminRecordingPath => 'Cesta záznamu';

  @override
  String get adminSeriesRecordingPath => 'Cesta záznamu série';

  @override
  String get adminMovieRecordingPath => 'Cesta na nahrávanie filmov';

  @override
  String get adminGuideDays => 'Počet dní údajov programu';

  @override
  String get adminGuideDaysAuto => 'Automaticky';

  @override
  String adminGuideDaysValue(int days) {
    return '$days dní';
  }

  @override
  String get adminRecordingPostProcessor =>
      'Cesta k aplikácii na dodatočné spracovanie';

  @override
  String get adminRecordingPostProcessorArgs =>
      'Argumenty dodatočného spracovania';

  @override
  String get adminSaveRecordingNfo => 'Ukladať metadáta NFO nahrávok';

  @override
  String get adminSaveRecordingImages => 'Ukladať obrázky nahrávok';

  @override
  String get adminLiveTvSectionTiming => 'Časovanie';

  @override
  String get adminLiveTvSectionPaths => 'Cesty nahrávok';

  @override
  String get adminLiveTvSectionPostProcessing => 'Dodatočné spracovanie';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Údaje programu: $value';
  }

  @override
  String get adminRecordingSettingsSaved =>
      'Nastavenia nahrávania boli uložené';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Nepodarilo sa uložiť nastavenia: $error';
  }

  @override
  String get adminSetChannelMappings => 'Nastavte mapovania kanálov';

  @override
  String get adminMappingJson => 'Mapovanie JSON';

  @override
  String get adminMappingJsonHint =>
      'Príklad: užitočné zaťaženie mapovania JSON';

  @override
  String get adminChannelMappingsUpdated =>
      'Mapovania kanálov boli aktualizované';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Nepodarilo sa aktualizovať mapovania: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'Nepodarilo sa načítať správu Live TV';

  @override
  String get adminTunerDevices => 'Tunerové zariadenia';

  @override
  String get adminNoTunerHosts =>
      'Nie sú nakonfigurovaní žiadni hostitelia tunera';

  @override
  String get adminGuideProviders => 'Poskytovatelia sprievodcov';

  @override
  String get adminRefreshGuideData => 'Obnoviť údaje programu';

  @override
  String get adminGuideRefreshStarted => 'Obnova údajov programu sa spustila';

  @override
  String get adminGuideRefreshUnavailable =>
      'Úloha obnovy programu nie je na tomto serveri dostupná.';

  @override
  String get adminAddProvider => 'Pridať poskytovateľa';

  @override
  String get adminNoListingProviders =>
      'Nie sú nakonfigurovaní žiadni poskytovatelia záznamov';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Cesta nahrávok: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Cesta seriálov: $path';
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
  String get adminTunerDiscovery => 'Vyhľadávanie tunerov';

  @override
  String get adminChannelMappings => 'Mapovania kanálov';

  @override
  String get adminNoDiscoveredTuners => 'Zatiaľ žiadne objavené tunery';

  @override
  String get adminSettingsSaved => 'Nastavenia boli uložené';

  @override
  String get adminBackupsNotAvailable =>
      'Na tejto zostave servera nie sú k dispozícii zálohy.';

  @override
  String get adminRestoreWarning1 =>
      'Obnovenie nahradí VŠETKY aktuálne údaje servera záložnými údajmi.';

  @override
  String get adminRestoreWarning2 =>
      'Aktuálne nastavenia servera, používatelia a údaje knižnice budú prepísané.';

  @override
  String get adminRestoreWarning3 => 'Server sa po obnovení reštartuje.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Obnoviť zálohu $name teraz?';
  }

  @override
  String get adminRestoreRequested =>
      'Požadované obnovenie. Reštartovanie servera môže túto reláciu prerušiť.';

  @override
  String get adminBackupsTitle => 'Zálohy';

  @override
  String get adminUnknownDate => 'Neznámy dátum';

  @override
  String get adminUnnamedBackup => 'Nepomenovaná záloha';

  @override
  String get adminLiveTvNotAvailable =>
      'Správa živého televízneho vysielania nie je na tejto zostave servera dostupná.';

  @override
  String get adminLiveTvTitle => 'Správa živej televízie';

  @override
  String get adminApply => 'Použiť';

  @override
  String get adminNotSet => 'Nie je nastavené';

  @override
  String get adminReset => 'Resetovať';

  @override
  String get adminLogsTitle => 'Denníky servera';

  @override
  String get adminLogsNewestFirst => 'Najnovšie prvé';

  @override
  String get adminLogsOldestFirst => 'Najstaršia prvá';

  @override
  String get adminLogsJustNow => 'Práve teraz';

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
    return 'Nepodarilo sa načítať $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count zhôd';
  }

  @override
  String get adminLogViewerNoMatches => 'Žiadne zodpovedajúce riadky';

  @override
  String get adminMetadataEditorTitle => 'Editor metadát';

  @override
  String get adminMetadataIdentify => 'Identifikovať';

  @override
  String get adminMetadataType => 'Typ';

  @override
  String get adminMetadataDetails => 'Podrobnosti';

  @override
  String get adminMetadataExternalIds => 'Externé ID';

  @override
  String get adminMetadataImages => 'Obrázky';

  @override
  String get adminMetadataFieldTitle => 'Názov';

  @override
  String get adminMetadataFieldSortTitle => 'Zoradiť názov';

  @override
  String get adminMetadataFieldOriginalTitle => 'Pôvodný názov';

  @override
  String get adminMetadataFieldPremiereDate => 'Dátum premiéry (RRRR-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Dátum ukončenia (RRRR-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Rok výroby';

  @override
  String get adminMetadataFieldOfficialRating => 'Oficiálne hodnotenie';

  @override
  String get adminMetadataFieldCommunityRating => 'Hodnotenie komunity';

  @override
  String get adminMetadataFieldCriticRating => 'Kritické hodnotenie';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'slogan';

  @override
  String get adminMetadataFieldOverview => 'Prehľad';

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
  String get adminMetadataGenres => 'Žánre';

  @override
  String get adminMetadataTags => 'Tagy';

  @override
  String get adminMetadataStudios => 'Štúdiá';

  @override
  String get adminMetadataPeople => 'Ľudia';

  @override
  String get adminMetadataAddGenre => 'Pridajte žáner';

  @override
  String get adminMetadataAddTag => 'Pridať značku';

  @override
  String get adminMetadataAddStudio => 'Pridať štúdio';

  @override
  String get adminMetadataAddPerson => 'Pridať osobu';

  @override
  String get adminMetadataEditPerson => 'Upraviť osobu';

  @override
  String get adminMetadataRole => 'Rola';

  @override
  String get adminMetadataImagePrimary => 'Primárne';

  @override
  String get adminMetadataImageBackdrop => 'Pozadie';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Banner';

  @override
  String get adminMetadataImageThumb => 'Palec';

  @override
  String get adminMetadataRecursive => 'Rekurzívne';

  @override
  String get adminMetadataProvider => 'Poskytovateľ';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Obrázok $imageType bol aktualizovaný';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Obrázok $imageType bol nahraný';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Obrázok $imageType bol odstránený';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Nepodarilo sa stiahnuť obrázok: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Nepodarilo sa prečítať vybratý obrázok';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Nepodarilo sa nahrať obrázok: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Odstrániť obrázok $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Týmto sa z položky odstráni aktuálny obrázok.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Nepodarilo sa odstrániť obrázok: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Vybrať obrázok $imageType';
  }

  @override
  String get adminMetadataUpload => 'Nahrať';

  @override
  String get adminMetadataUpdate => 'Aktualizovať';

  @override
  String get adminMetadataRemoteImage => 'Vzdialený obraz';

  @override
  String get adminPluginsInstalled => 'Nainštalované';

  @override
  String get adminPluginsCatalog => 'Katalóg';

  @override
  String get adminPluginsActive => 'Aktívne';

  @override
  String get adminPluginsRestart => 'Reštartujte';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Vášmu vyhľadávaniu nezodpovedajú žiadne doplnky';

  @override
  String get adminPluginsNoneInstalled => 'Nie sú nainštalované žiadne doplnky';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Dostupná aktualizácia: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric =>
      'K dispozícii je aktualizácia';

  @override
  String get adminPluginsPendingRemoval => 'Čaká sa na odstránenie po reštarte';

  @override
  String get adminPluginsChangesPending => 'Zmeny čakajúce na reštart';

  @override
  String get adminPluginsEnable => 'Povoliť';

  @override
  String get adminPluginsDisable => 'Zakázať';

  @override
  String get adminPluginsInstallUpdate => 'Nainštalujte aktualizáciu';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Nainštalovať aktualizáciu (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Vášmu vyhľadávaniu nezodpovedajú žiadne balíky';

  @override
  String get adminPluginsCatalogEmpty => 'Nie sú k dispozícii žiadne balíčky';

  @override
  String adminPluginsInstalling(String name) {
    return 'Inštaluje sa „$name“...';
  }

  @override
  String get adminPluginDetailExperimental => 'Experimentálna integrácia';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Integrácia nastavení pluginu je stále experimentálna. Niektoré polia alebo rozloženia sa ešte nemusia správne vykresliť.';

  @override
  String get adminPluginDetailToggle404 =>
      'Doplnok sa nepodarilo prepnúť. Server nemohol nájsť túto verziu doplnku. Skúste obnoviť doplnky a potom to skúste znova.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Doplnok sa nepodarilo prepnúť. Podrobnosti nájdete v protokoloch servera.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Nastavenia $name';
  }

  @override
  String get adminPluginDetailDetails => 'Podrobnosti';

  @override
  String get adminPluginDetailDeveloper => 'Vývojár';

  @override
  String get adminPluginDetailRepository => 'Úložisko';

  @override
  String get adminPluginDetailBundled => 'Zbalený';

  @override
  String get adminPluginDetailEnablePlugin => 'Povoliť doplnok';

  @override
  String get adminPluginDetailRestartRequired =>
      'Aby sa zmeny prejavili, je potrebný reštart servera.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Tento plugin bude odstránený po reštarte servera.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Tento doplnok nefunguje správne a nemusí fungovať správne.';

  @override
  String get adminPluginDetailNotSupported =>
      'Tento plugin nie je podporovaný aktuálnou verziou servera.';

  @override
  String get adminPluginDetailSuperseded =>
      'Tento doplnok bol nahradený novšou verziou.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Nepodarilo sa načítať repozitáre: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Odstrániť úložisko';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Naozaj chcete odstrániť „$name“?';
  }

  @override
  String get adminReposRemove => 'Odstrániť';

  @override
  String adminReposSaveFailed(String error) {
    return 'Nepodarilo sa uložiť repozitáre: $error';
  }

  @override
  String get adminReposEmpty => 'Nie sú nakonfigurované žiadne úložiská';

  @override
  String get adminReposEmptySubtitle =>
      'Pridajte úložisko na prehliadanie dostupných doplnkov';

  @override
  String get adminReposUnnamed => '(bez názvu)';

  @override
  String get adminReposEditTitle => 'Upraviť úložisko';

  @override
  String get adminReposAddTitle => 'Pridať úložisko';

  @override
  String get adminReposUrl => 'Adresa URL úložiska';

  @override
  String get adminReposNameHint => 'napr. Jellyfin Stabilné';

  @override
  String get adminPluginSettingsInvalidUrl => 'Neplatná adresa URL';

  @override
  String get adminGeneralSettingsTitle => 'Všeobecné nastavenia';

  @override
  String get adminGeneralMetadataLanguage => 'Preferovaný jazyk metadát';

  @override
  String get adminGeneralMetadataLanguageHint => 'napr. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Preferovaná krajina metadát';

  @override
  String get adminGeneralMetadataCountryHint => 'napr. USA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Súbežnosť skenovania knižnice';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Limit paralelného kódovania obrázkov';

  @override
  String get adminUnknownError => 'Neznáma chyba';

  @override
  String get adminBrowse => 'Prehľadávať';

  @override
  String get adminCloseBrowser => 'Zatvorte prehliadač';

  @override
  String get adminNetworkingTitle => 'vytváranie sietí';

  @override
  String get adminNetworkingRestartWarning =>
      'Zmeny nastavení siete môžu vyžadovať reštart servera.';

  @override
  String get adminNetworkingRemoteAccess => 'Povoliť vzdialený prístup';

  @override
  String get adminNetworkingPorts => 'Porty';

  @override
  String get adminNetworkingHttpPort => 'Port HTTP';

  @override
  String get adminNetworkingHttpsPort => 'Port HTTPS';

  @override
  String get adminNetworkingEnableHttps => 'Povoliť HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Lokálna sieť';

  @override
  String get adminNetworkingLocalAddresses => 'Lokálne sieťové adresy';

  @override
  String get adminNetworkingAddressHint => 'napr. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Známe proxy';

  @override
  String get adminNetworkingProxyHint => 'napr. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Zoznam povolených';

  @override
  String get adminNetworkingBlacklist => 'Čierna listina';

  @override
  String get adminNetworkingAddEntry => 'Pridať záznam';

  @override
  String get adminBrandingTitle => 'Branding';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Vylúčenie zodpovednosti pri prihlásení';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML zobrazené pod prihlasovacím formulárom';

  @override
  String get adminBrandingCustomCss => 'Vlastné CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Vlastné CSS aplikované na webové rozhranie';

  @override
  String get adminBrandingEnableSplash => 'Povoliť úvodnú obrazovku';

  @override
  String get adminBrandingSplashUpload => 'Nahrať obrázok';

  @override
  String get adminBrandingSplashUploaded =>
      'Úvodná obrazovka bola aktualizovaná';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Nepodarilo sa nahrať úvodnú obrazovku';

  @override
  String get adminBrandingSplashDeleted => 'Úvodná obrazovka bola odstránená';

  @override
  String get adminBrandingNoSplash => 'Žiadna vlastná úvodná obrazovka';

  @override
  String get adminPlaybackHwAccel => 'Hardvérová akcelerácia';

  @override
  String get adminPlaybackHwAccelLabel => 'Hardvérová akcelerácia';

  @override
  String get adminPlaybackEnableHwEncoding => 'Povoliť hardvérové ​​kódovanie';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Povoliť hardvérové ​​dekódovanie pre:';

  @override
  String get adminPlaybackQsvDevice => 'Zariadenie QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'Zapnúť vylepšený dekodér NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Uprednostniť natívny systémový hardvérový dekodér';

  @override
  String get adminPlaybackColorDepth =>
      'Farebná hĺbka hardvérového dekódovania';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bitové dekódovanie HEVC';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bitové dekódovanie VP9';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      '8/10-bitové dekódovanie HEVC RExt';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      '12-bitové dekódovanie HEVC RExt';

  @override
  String get adminPlaybackHwEncodingSection => 'Hardvérové kódovanie';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Povoliť kódovanie HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Povoliť kódovanie AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Zapnúť nízkoenergetický kodér Intel H.264';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Zapnúť nízkoenergetický kodér Intel HEVC';

  @override
  String get adminPlaybackToneMapping => 'Mapovanie tónov';

  @override
  String get adminPlaybackEnableTonemapping => 'Zapnúť mapovanie tónov';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Zapnúť mapovanie tónov VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Zapnúť mapovanie tónov VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algoritmus mapovania tónov';

  @override
  String get adminPlaybackTonemappingMode => 'Režim mapovania tónov';

  @override
  String get adminPlaybackTonemappingRange => 'Rozsah mapovania tónov';

  @override
  String get adminPlaybackTonemappingDesat => 'Desaturácia mapovania tónov';

  @override
  String get adminPlaybackTonemappingPeak => 'Špička mapovania tónov';

  @override
  String get adminPlaybackTonemappingParam => 'Parameter mapovania tónov';

  @override
  String get adminPlaybackVppTonemappingBrightness => 'Jas mapovania tónov VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Kontrast mapovania tónov VPP';

  @override
  String get adminPlaybackPresetsQuality => 'Predvoľby a kvalita';

  @override
  String get adminPlaybackEncoderPreset => 'Predvoľba kodéra';

  @override
  String get adminPlaybackH264Crf => 'CRF kódovania H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF kódovania H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Metóda odstránenia prekladania';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Zdvojnásobiť snímkovú frekvenciu pri odstraňovaní prekladania';

  @override
  String get adminPlaybackAudioSection => 'Zvuk';

  @override
  String get adminPlaybackEnableAudioVbr => 'Zapnúť kódovanie zvuku VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Zosilnenie zmiešaného zvuku';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algoritmus zmiešania do stereo';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Maximálna veľkosť fronty multiplexovania';

  @override
  String get adminPlaybackAutoOption => 'Automaticky';

  @override
  String get adminPlaybackEncoding => 'Kódovanie';

  @override
  String get adminPlaybackEncodingThreads => 'Kódovanie vlákien';

  @override
  String get adminPlaybackFallbackFont => 'Povoliť záložné písmo';

  @override
  String get adminPlaybackFallbackFontPath => 'Cesta náhradného písma';

  @override
  String get adminPlaybackStreaming => 'Streamovanie';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Audioknihy';

  @override
  String get adminResumeMinAudiobookPct =>
      'Minimálne percento obnovenia audioknihy';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Maximálne percento obnovenia audioknihy';

  @override
  String get adminStreamingBitrateLimit =>
      'Limit bitovej rýchlosti vzdialeného klienta (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Nechajte prázdne alebo 0 pre neobmedzené';

  @override
  String get adminTrickplayHwAccel => 'Povoliť hardvérovú akceleráciu';

  @override
  String get adminTrickplayHwEncoding => 'Povoliť hardvérové ​​kódovanie';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Povoliť iba extrakciu kľúčového rámca';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Rýchlejšie, ale s nižšou presnosťou';

  @override
  String get adminTrickplayNonBlocking => 'Neblokovanie';

  @override
  String get adminTrickplayBlocking => 'Blokovanie';

  @override
  String get adminTrickplayPriorityHigh => 'Vysoká';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Nad normálom';

  @override
  String get adminTrickplayPriorityNormal => 'Normálne';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Pod normálnou hodnotou';

  @override
  String get adminTrickplayPriorityIdle => 'Nečinný';

  @override
  String get adminTrickplayImageSettings => 'Nastavenia obrazu';

  @override
  String get adminTrickplayInterval => 'Interval (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Ako často snímať snímky';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Šírka pixelov oddelená čiarkami (napr. 320)';

  @override
  String get adminTrickplayQuality => 'Kvalita';

  @override
  String get adminTrickplayQScale => 'Stupnica kvality';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Nižšie hodnoty = lepšia kvalita, väčšie súbory';

  @override
  String get adminTrickplayJpegQuality => 'kvalita JPEG';

  @override
  String get adminTrickplayProcessing => 'Spracovanie';

  @override
  String get adminTasksEmpty => 'Nenašli sa žiadne naplánované úlohy';

  @override
  String get adminTasksNoFilterMatch =>
      'Aktuálnemu filtru nezodpovedajú žiadne úlohy';

  @override
  String get adminTaskCancelling => 'Prebieha rušenie...';

  @override
  String get adminTaskRunning => 'Beží...';

  @override
  String get adminTaskNeverRun => 'Nikdy neutekaj';

  @override
  String get adminTaskStop => 'Zastaviť';

  @override
  String get adminRunningTasks => 'Spustené úlohy';

  @override
  String get adminTaskRun => 'Bežať';

  @override
  String get adminTaskDetailLastExecution => 'Posledná poprava';

  @override
  String get adminTaskDetailStarted => 'Začaté';

  @override
  String get adminTaskDetailEnded => 'Ukončené';

  @override
  String get adminTaskDetailDuration => 'Trvanie';

  @override
  String get adminTaskDetailErrorLabel => 'Chyba:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Denne o $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Každý $day o $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Každých $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'Pri spustení aplikácie';

  @override
  String get adminTaskTriggerTypeDaily => 'Denne';

  @override
  String get adminTaskTriggerTypeWeekly => 'Týždenne';

  @override
  String get adminTaskTriggerTypeInterval => 'V intervale';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interval';

  @override
  String get adminTaskTriggerEveryHour => 'Každú hodinu';

  @override
  String get adminTaskTriggerEvery6Hours => 'Každých 6 hodín';

  @override
  String get adminTaskTriggerEvery12Hours => 'Každých 12 hodín';

  @override
  String get adminTaskTriggerEvery24Hours => 'Každých 24 hodín';

  @override
  String get adminTaskTriggerEvery2Days => 'Každé 2 dni';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hodín',
      many: '$count hodiny',
      few: '$count hodiny',
      one: '1 hodina',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Čas';

  @override
  String get adminTaskTriggerNoLimit => 'Bez obmedzenia';

  @override
  String get adminActivityJustNow => 'Práve teraz';

  @override
  String get adminActivityLastHour => 'Posledná hodina';

  @override
  String get adminActivityToday => 'Dnes';

  @override
  String get adminActivityYesterday => 'včera';

  @override
  String get adminActivityOlder => 'Starší';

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
  String get adminActivityNow => 'teraz';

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
      'Nakonfigurujte generovanie trickplay obrázkov pre vyhľadávanie náhľadov miniatúr.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Verejný port HTTPS';

  @override
  String get adminNetworkingBaseUrl => 'Základná adresa URL';

  @override
  String get adminNetworkingBaseUrlHint => 'napr. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Verejný port HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Vyžadovať HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Presmerovať všetky vzdialené požiadavky na HTTPS. Nemá účinok, ak server nemá platný certifikát.';

  @override
  String get adminNetworkingCertPassword => 'Heslo certifikátu';

  @override
  String get adminNetworkingIpSettings => 'Nastavenia IP';

  @override
  String get adminNetworkingEnableIpv4 => 'Zapnúť IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Zapnúť IPv6';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Zapnúť automatické mapovanie portov';

  @override
  String get adminNetworkingLocalSubnets => 'Siete LAN';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Zoznam IP adries alebo podsietí CIDR oddelených čiarkou alebo novým riadkom, ktoré sa považujú za lokálnu sieť.';

  @override
  String get adminNetworkingPublishedUris => 'Publikované URI servera';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Priraďte podsieť alebo adresu k publikovanej URL, napr. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Cesta k certifikátu';

  @override
  String get adminNetworkingRemoteIpFilter => 'Vzdialený filter IP';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Vzdialený IP filter';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API zariadenie';

  @override
  String get adminPlaybackAutomatic => '0 = automaticky';

  @override
  String get adminPlaybackTranscodeTempPath => 'Tempová cesta prekódovania';

  @override
  String get adminPlaybackSegmentDeletion => 'Povoliť vymazanie segmentu';

  @override
  String get adminPlaybackSegmentKeep => 'Zachovanie segmentu (v sekundách)';

  @override
  String get adminPlaybackThrottleBuffering => 'Tlmenie škrtiacej klapky';

  @override
  String get adminPlaybackThrottleDelay => 'Oneskorenie obmedzenia (sekundy)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Povoliť extrakciu titulkov za behu';

  @override
  String get adminResumeMinPct => 'Minimálne percento obnovenia';

  @override
  String get adminResumeMinPctSubtitle =>
      'Ak chcete uložiť postup, obsah sa musí prehrať po tomto percente';

  @override
  String get adminResumeMaxPct => 'Maximálne percento obnovenia';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Po tomto percente sa obsah považuje za úplne prehratý';

  @override
  String get adminResumeMinDuration => 'Minimálne trvanie obnovenia (sekundy)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Položky kratšie ako toto nie je možné obnoviť';

  @override
  String get adminTrickplayScanBehavior => 'Správanie pri skenovaní';

  @override
  String get adminTrickplayProcessPriority => 'Priorita procesu';

  @override
  String get adminTrickplayTileWidth => 'Šírka dlaždice';

  @override
  String get adminTrickplayTileHeight => 'Výška dlaždice';

  @override
  String get adminTrickplayProcessThreads => 'Procesné vlákna';

  @override
  String get adminTrickplayWidthResolutions => 'Rozlíšenia šírky';

  @override
  String get adminMetadataDefault => 'Predvolené';

  @override
  String get adminMetadataContentTypeUpdated => 'Typ obsahu bol aktualizovaný';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Nepodarilo sa aktualizovať typ obsahu: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Prah pomalej odozvy (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Zapnúť varovania o pomalej odozve';

  @override
  String get adminGeneralQuickConnect => 'Povoliť Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metadáta';

  @override
  String get adminGeneralSectionPaths => 'Cesty';

  @override
  String get adminGeneralSectionPerformance => 'Výkon';

  @override
  String get adminGeneralCachePath => 'Cesta vyrovnávacej pamäte';

  @override
  String get adminGeneralMetadataPath => 'Cesta metadát';

  @override
  String get adminGeneralServerName => 'Názov servera';

  @override
  String get adminGeneralDisplayLanguage => 'Preferovaný jazyk zobrazenia';

  @override
  String get adminSettingsLoadFailed => 'Nepodarilo sa načítať nastavenia';

  @override
  String get adminDiscover => 'Objavte';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Nepodarilo sa aktualizovať mapovania: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Časový limit: $duration';
  }

  @override
  String get folders => 'Priečinky';

  @override
  String get libraries => 'Knižnice';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay je vypnuté';

  @override
  String get syncPlayDisabledMessage =>
      'Ak chcete používať synchronizované prehrávanie, povoľte v Nastaveniach SyncPlay.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Server nie je podporovaný';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay vyžaduje server Jellyfin. Aktuálny server to nepodporuje.';

  @override
  String get syncPlayGroupFallbackName => 'Skupina SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'skupina SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# účastníkov',
      many: '# účastníka',
      few: '# účastníci',
      one: '# účastník',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignorovať čakanie';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Nezdržiavajte skupinu, kým sa toto zariadenie načítava do vyrovnávacej pamäte';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Pokračujte lokálne bez čakania na pomalých členov';

  @override
  String get syncPlayRepeat => 'Opakujte';

  @override
  String get syncPlayRepeatOne => 'Jeden';

  @override
  String get syncPlayShuffleModeShuffled => 'Zamiešané';

  @override
  String get syncPlayShuffleModeSorted => 'Zoradené';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Synchronizácia aktuálneho poradia prehrávania';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Nahraďte skupinový front tým, čo sa prehráva lokálne';

  @override
  String get syncPlayLeaveGroup => 'Opustiť skupinu';

  @override
  String get syncPlayGroupQueue => 'Skupinový rad';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Položka $index';
  }

  @override
  String get syncPlayPlayNow => 'Hrajte teraz';

  @override
  String get syncPlayCreateNewGroup => 'Vytvorte novú skupinu';

  @override
  String get syncPlayGroupName => 'Názov skupiny';

  @override
  String get syncPlayDefaultGroupName => 'Moja skupina SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Vytvoriť skupinu';

  @override
  String get syncPlayAvailableGroups => 'Dostupné skupiny';

  @override
  String get syncPlayNoGroupsAvailable => 'Nie sú dostupné žiadne skupiny';

  @override
  String get syncPlayJoinGroupQuestion => 'Pripojiť sa k skupine SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Pripojenie sa k skupine SyncPlay môže nahradiť váš aktuálny zoznam prehrávania. Pokračovať?';

  @override
  String get syncPlayJoin => 'Pripojte sa';

  @override
  String get syncPlayStateIdle => 'Nečinný';

  @override
  String get syncPlayStateWaiting => 'Čakanie';

  @override
  String get syncPlayStatePaused => 'Pozastavené';

  @override
  String get syncPlayStatePlaying => 'Prehrávanie';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName sa pripojil do skupiny SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName opustil skupinu SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle =>
      'Prístup k službe SyncPlay bol odmietnutý';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Nemáte prístup k jednej alebo viacerým položkám v tejto skupine SyncPlay. Požiadajte vlastníka skupiny, aby overil povolenia knižnice alebo si vybral iné poradie.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Synchronizuje sa prehrávanie so skupinou $groupName';
  }

  @override
  String get voiceSearchUnavailable =>
      'Hlasové vyhľadávanie nie je k dispozícii.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Video sa nespustilo';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Toto video Dolby Vision sa na tomto zariadení nespustilo. Skúsiť znova s verziou pripravenou pre toto zariadenie?';

  @override
  String get retryWithTranscode => 'Prehrať kompatibilnú verziu';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision nie je podporované';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Toto zariadenie nedokáže priamo zobraziť Dolby Vision. Prehrajte video v HDR10 alebo prehrajte verziu pripravenú pre toto zariadenie.';

  @override
  String get rememberMyChoice => 'Zapamätaj si moju voľbu';

  @override
  String get playHdr10Fallback => 'Prehrajte si záložnú verziu HDR10';

  @override
  String get requestTranscode => 'Prehrať kompatibilnú verziu';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nájdených # riadkov',
      many: 'nájdených # riadka',
      few: 'nájdené # riadky',
      one: 'nájdený # riadok',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Zobraziť všetko';

  @override
  String get noItems => 'Žiadne položky';

  @override
  String get switchUser => 'Prepnúť používateľa';

  @override
  String get remoteControl => 'Diaľkové ovládanie';

  @override
  String get mediaBarLoading => 'Načítava sa panel médií...';

  @override
  String get mediaBarError => 'Panel médií sa nepodarilo načítať';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Pripojené k internetu, ale aktuálny server je nedostupný.';

  @override
  String get offlineNoInternet =>
      'Ste offline. K dispozícii je iba stiahnutý obsah.';

  @override
  String get offlineFileNotAvailable => 'Súbor nie je k dispozícii';

  @override
  String get offlineSwitchServer => 'Prepnúť server';

  @override
  String get offlineSavedMedia => 'Uložené médiá';

  @override
  String get offlineBannerTitle => 'Ste offline';

  @override
  String get offlineBannerSubtitle => 'Zobrazujú sa vaše stiahnuté položky';

  @override
  String get offlineBannerAction => 'Stiahnuté';

  @override
  String get serverUnreachableBannerTitle => 'Server je nedostupný';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Prehráva sa zo stiahnutých položiek, kým sa server nevráti';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Prehrávanie na diaľku';

  @override
  String castControlFailed(String error) {
    return 'Ovládanie odosielania zlyhalo: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Ovládanie $kind';
  }

  @override
  String get castDeviceVolume => 'Hlasitosť zariadenia';

  @override
  String get castVolumeUnavailable => 'nedostupné';

  @override
  String castStopKind(String kind) {
    return 'Zastaviť $kind';
  }

  @override
  String get audioLabel => 'Zvuk';

  @override
  String get subtitlesLabel => 'titulky';

  @override
  String get pinConfirmTitle => 'Potvrďte PIN';

  @override
  String get pinSetTitle => 'Nastavte PIN';

  @override
  String get pinEnterTitle => 'Zadajte PIN';

  @override
  String get pinReenterToConfirm => 'Znova zadajte svoj PIN na potvrdenie';

  @override
  String pinEnterNDigit(int length) {
    return 'Zadajte $length-miestny PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Zadajte svoj $length-miestny PIN';
  }

  @override
  String get pinIncorrect => 'Nesprávny PIN';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'Kódy PIN sa nezhodujú';

  @override
  String get pinForgot => 'Zabudli ste PIN?';

  @override
  String get pinClear => 'Vymazať';

  @override
  String get pinBackspace => 'Vymazať';

  @override
  String get quickConnectAuthorized => 'Žiadosť Quick Connect bola schválená.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Kód Quick Connect je neplatný alebo jeho platnosť vypršala.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect nie je na tomto serveri podporovaný.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Nepodarilo sa autorizovať kód Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect je na tomto serveri zakázaný.';

  @override
  String get quickConnectForbidden =>
      'Váš účet nemôže autorizovať túto žiadosť Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Kód Quick Connect sa nenašiel. Skúste nový kód.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect zlyhal: $message';
  }

  @override
  String get quickConnectEnterCode => 'Zadajte kód';

  @override
  String get quickConnectAuthorize => 'Autorizovať';

  @override
  String remoteCommandFailed(String error) {
    return 'Príkaz zlyhal: $error';
  }

  @override
  String get remoteControlTitle => 'Diaľkové ovládanie';

  @override
  String get remoteFailedToLoadSessions => 'Nepodarilo sa načítať relácie';

  @override
  String get remoteNoSessions => 'Žiadne kontrolovateľné relácie';

  @override
  String get remoteStartPlayback => 'Spustite prehrávanie na inom zariadení';

  @override
  String get unknownUser => 'Neznámy';

  @override
  String get unknownItem => 'Neznámy';

  @override
  String get remoteNothingPlaying => 'V tejto relácii sa nič nehrá';

  @override
  String get castingStarted => 'Prenášanie sa začalo na vybranom zariadení';

  @override
  String castingFailed(String error) {
    return 'Nepodarilo sa spustiť odosielanie: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices =>
      'Nie sú k dispozícii žiadne zariadenia na vzdialené prehrávanie.';

  @override
  String get noRemoteDevicesIos =>
      'Nie sú k dispozícii žiadne zariadenia na vzdialené prehrávanie.\n\nV systéme iOS môžu byť ciele AirPlay v simulátore nedostupné.';

  @override
  String get trackActionPlayNext => 'Prehrať ako ďalšie';

  @override
  String get trackActionAddToQueue => 'Pridať do poradia';

  @override
  String get trackActionAddToPlaylist => 'Pridať do zoznamu skladieb';

  @override
  String get trackActionCancelDownload => 'Zrušiť sťahovanie';

  @override
  String get trackActionDeleteFromPlaylist => 'Odstrániť zo zoznamu skladieb';

  @override
  String get trackActionMoveUp => 'Posunúť nahor';

  @override
  String get trackActionMoveDown => 'Posunúť nadol';

  @override
  String get trackActionRemoveFromFavorites => 'Odstrániť z obľúbených';

  @override
  String get trackActionAddToFavorites => 'Pridať k obľúbeným';

  @override
  String get trackActionGoToAlbum => 'Prejdite do albumu';

  @override
  String get trackActionGoToArtist => 'Prejdite na položku Umelec';

  @override
  String trackActionDownloading(String name) {
    return 'Sťahuje sa $name...';
  }

  @override
  String get trackActionDeletedFile => 'Stiahnutý súbor bol odstránený';

  @override
  String get trackActionDeleteFileFailed =>
      'Nepodarilo sa odstrániť stiahnutý súbor';

  @override
  String get shuffleBy => 'Zamiešať podľa';

  @override
  String get shuffleSelectLibrary => 'Vyberte možnosť Knižnica';

  @override
  String get shuffleSelectGenre => 'Vyberte položku Žáner';

  @override
  String get shuffleLibrary => 'Knižnica';

  @override
  String get shuffleGenre => 'Žáner';

  @override
  String get shuffleNoLibraries =>
      'Nie sú k dispozícii žiadne kompatibilné knižnice.';

  @override
  String get shuffleNoGenres =>
      'Pre tento režim náhodného výberu sa nenašli žiadne žánre.';

  @override
  String get posterDisplayTitle => 'Displej';

  @override
  String get posterImageType => 'Typ obrázka';

  @override
  String get imageTypePoster => 'plagát';

  @override
  String get imageTypeThumbnail => 'Miniatúra';

  @override
  String get imageTypeBanner => 'Banner';

  @override
  String get playlistAddFailed => 'Pridanie do zoznamu videí zlyhalo';

  @override
  String get playlistCreateFailed => 'Nepodarilo sa vytvoriť zoznam skladieb';

  @override
  String get playlistNew => 'Nový zoznam skladieb';

  @override
  String get playlistCreate => 'Vytvorte';

  @override
  String get playlistCreateNew => 'Vytvoriť nový zoznam skladieb';

  @override
  String get playlistNoneFound => 'Nenašli sa žiadne zoznamy skladieb';

  @override
  String get addToPlaylist => 'Pridať do zoznamu skladieb';

  @override
  String get lyricsNotAvailable => 'Nie sú k dispozícii žiadne texty';

  @override
  String get upNext => 'Ďalej';

  @override
  String get playNext => 'Prehrať ako ďalšie';

  @override
  String get stillWatchingContent =>
      'Prehrávanie bolo pozastavené. ešte stále pozeráš?';

  @override
  String get stillWatchingStop => 'Zastaviť';

  @override
  String get stillWatchingContinue => 'Pokračovať';

  @override
  String skipSegment(String segment) {
    return 'Preskočiť $segment';
  }

  @override
  String get liveTv => 'Živá televízia';

  @override
  String get continueWatchingAndNextUp => 'Pokračovať v sledovaní a ďalej';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Sťahuje sa $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Sťahuje sa $fileName';
  }

  @override
  String get nextEpisode => 'Ďalšia epizóda';

  @override
  String get moreFromThisSeason => 'Viac z tejto sezóny';

  @override
  String get playerTooltipPlaybackSpeed => 'Rýchlosť prehrávania';

  @override
  String get playerTooltipCastControls => 'Ovládacie prvky Cast';

  @override
  String get playerTooltipPlaybackQuality => 'Bitová rýchlosť';

  @override
  String get playerTooltipEnterFullscreen => 'Vstúpiť na celú obrazovku';

  @override
  String get playerTooltipExitFullscreen => 'Ukončiť celú obrazovku';

  @override
  String get playerTooltipFloatOnTop => 'Plávať na vrchu';

  @override
  String get playerTooltipExitFloatOnTop => 'Zakázať plavák na vrchu';

  @override
  String get playerTooltipLockLandscape => 'Uzamknúť krajinu';

  @override
  String get playerTooltipUnlockOrientation => 'Povoliť otáčanie';

  @override
  String get playerTooltipPrevious => 'Predchádzajúce';

  @override
  String get playerTooltipSeekBack => 'Hľadajte späť';

  @override
  String get playerTooltipSeekForward => 'Hľadajte dopredu';

  @override
  String get contextMenuMarkWatched => 'Označiť ako sledované';

  @override
  String get contextMenuMarkUnwatched => 'Označiť ako nepozerané';

  @override
  String get contextMenuAddToFavorites => 'Pridať k obľúbeným';

  @override
  String get contextMenuRemoveFromFavorites => 'Odstrániť z obľúbených';

  @override
  String get contextMenuGoToSeries => 'Prejdite na Séria';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Skryť z Pokračovať v sledovaní';

  @override
  String get contextMenuHideFromNextUp => 'Skryť z Nasleduje';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Pridať do kolekcie';

  @override
  String get settingsAdministrationSubtitle =>
      'Prejdite na panel správy servera';

  @override
  String get settingsAccountSecurity => 'Účet a bezpečnosť';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Autentifikácia, PIN kód a rodičovská kontrola';

  @override
  String get settingsPersonalization => 'Personalizácia';

  @override
  String get settingsPersonalizationSubtitle =>
      'Téma, navigácia, domovské riadky a viditeľnosť knižnice';

  @override
  String get settingsDynamicContent => 'Dynamický obsah';

  @override
  String get settingsDynamicContentSubtitle =>
      'Panel médií a vizuálne prekrytia';

  @override
  String get settingsPlaybackSyncplay => 'Prehrávanie a SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Nastavenia zvuku/videa, titulky, sťahovanie a ovládacie prvky SyncPlay';

  @override
  String get settingsIntegrationsSubtitle =>
      'Synchronizácia nastavení, „Objavte“, hodnotenia a ďalšie';

  @override
  String get settingsAboutSubtitle =>
      'Verzia aplikácie, právne informácie a kredity';

  @override
  String get settingsAuthenticationSection => 'AUTENTIKÁCIA';

  @override
  String get settingsSortServersBy => 'Zoradiť servery podľa';

  @override
  String get settingsLastUsed => 'Naposledy použité';

  @override
  String get settingsAlphabetical => 'Abecedne';

  @override
  String get settingsConnectionSection => 'PRIPOJENIE';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Povoliť vlastnoručne podpísané certifikáty';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Dôverovať serverom s vlastnoručne podpísanými certifikátmi TLS alebo s certifikátmi zo súkromnej certifikačnej autority. Zapnite len pre servery, ktoré spravujete. Vypne sa tým overovanie certifikátov pre všetky pripojenia.';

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
  String get settingsPrivacyAndSafetySection => 'SÚKROMIE A BEZPEČNOSŤ';

  @override
  String get settingsBlockedRatings => 'Blokované hodnotenia';

  @override
  String get settingsGeneralStyle => 'Všeobecný štýl';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Akcenty tém, pozadia, ukazovatele sledovanosti a hudba tém';

  @override
  String get settingsDetailsScreen => 'Obrazovka s detailmi';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Štýl, rozostrenie pozadia a správanie kariet';

  @override
  String get settingsHomePage => 'Domovská stránka';

  @override
  String get settingsHomePageSubtitle =>
      'Sekcie, typy obrázkov, prekrytia a ukážky médií';

  @override
  String get settingsLibrariesSubtitle =>
      'Viditeľnosť knižnice, zobrazenie priečinkov a správanie na viacerých serveroch';

  @override
  String get settingsTwentyFourHourClock => '24-hodinové hodiny';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Používajte 24-hodinové formátovanie času všade tam, kde sú zobrazené hodiny';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Zobrazte tlačidlo náhodného výberu na navigačnom paneli';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Zobraziť tlačidlo žánrov na navigačnom paneli';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Zobraziť tlačidlo obľúbených na navigačnom paneli';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Zobraziť tlačidlo knižnice na navigačnom paneli';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Zobraziť tlačidlo „Objavte“ v navigačnom paneli';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Vždy zobrazovať textové popisy v hornom navigačnom paneli';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Prepnúť viditeľnosť domovskej stránky podľa knižnice. Reštartujte Moon TV, aby sa zmeny prejavili.';

  @override
  String get settingsMediaBarAndLocalPreviews => 'Panel médií a miestne ukážky';

  @override
  String get settingsVisualOverlays => 'Vizuálne prekrytia';

  @override
  String get settingsSeasonalSurprise => 'Sezónne prekvapenie';

  @override
  String get settingsMetadataAndRatings => 'Metadáta a hodnotenia';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase poháňa integrácie na strane servera vrátane dodatočných zdrojov hodnotenia, požiadaviek cez „Objavte“ a synchronizovaných preferencií.';

  @override
  String get settingsOfflineDownloads => 'Sťahovanie offline';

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
  String get settingsHigh => 'Vysoká';

  @override
  String get settingsLow => 'Nízka';

  @override
  String get settingsCustomPath => 'Vlastná cesta';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Zadajte cestu k priečinku na stiahnutie';

  @override
  String get settingsConcurrentDownloads => 'Súbežné sťahovanie';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maximálny počet položiek na stiahnutie naraz.';

  @override
  String get settingsAppInfo => 'INFO O APLIKÁCII';

  @override
  String get settingsJoinDiscord => 'Pripojte sa k Discordu';

  @override
  String get settingsJoinDiscordSubtitle => 'Chatujte s komunitou';

  @override
  String get settingsJoinTheDiscord => 'Pripojte sa k Discordu';

  @override
  String get settingsSupportMoonfin => 'Podporte Moon TVa';

  @override
  String get settingsSupportMoonfinSubtitle => 'Kúpte vývojárovi kávu';

  @override
  String get settingsLegal => 'PRÁVNE';

  @override
  String get settingsLicenses => 'Licencie';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Oznámenia o licencii s otvoreným zdrojom';

  @override
  String get settingsPrivacyPolicy => 'Zásady ochrany osobných údajov';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Ako Moon TV narába s vašimi údajmi';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Skontrolujte aktualizácie';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Pozrite si najnovšie vydanie Moon TV';

  @override
  String get settingsPoweredByFlutter => 'Beží na Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# licenčných oznámení',
      many: '# licenčného oznámenia',
      few: '# licenčné oznámenia',
      one: '# licenčné oznámenie',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter => 'Premiešať filter typu obsahu';

  @override
  String get settingsVideoPlaybackPreferences => 'Predvoľby prehrávania videa';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Základné video engine a nastavenia kvality streamovania';

  @override
  String get settingsAudioPreferences => 'Predvoľby zvuku';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Zvukové stopy, možnosti spracovania a prechodu';

  @override
  String get settingsAutomationAndQueue => 'Automatizácia a fronty';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automatické prehrávanie a sekvenovanie';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Kvalita sťahovania, limity úložiska a veľkosť frontu';

  @override
  String get settingsSyncplaySubtitle =>
      'Logika synchronizácie pre skupinové relácie';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Špecializované funkcie prehrávača. Používajte opatrne, pretože niektoré možnosti môžu spôsobiť problémy s prehrávaním';

  @override
  String get settingsSkipIntrosAndOutros => 'Preskočiť úvody a závery?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Odpočítavanie mediálnych segmentov';

  @override
  String get settingsProgressBar => 'Ukazovateľ priebehu';

  @override
  String get settingsTimer => 'Časovač';

  @override
  String get settingsBoth => 'Obaja';

  @override
  String get settingsNone => 'Žiadne';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Vyzvať používateľa';

  @override
  String get settingsSkip => 'Preskočiť';

  @override
  String get settingsDoNothing => 'Nerobte nič';

  @override
  String get settingsMaxBitrateDescription =>
      'Obmedzte bitovú rýchlosť streamovania. Všetko nad touto hranicou sa prevedie tak, aby sa zmestilo.';

  @override
  String get settingsMaxResolutionDescription =>
      'Obmedzte maximálne rozlíšenie, ktoré bude prehrávač požadovať. Všetko ostrejšie sa prevedie nadol na toto rozlíšenie.';

  @override
  String get settingsPlayerZoomDescription =>
      'Ako by sa malo video upraviť, aby sa zmestilo na obrazovku.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Prehrávací engine (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Vyberte predvolený mechanizmus prehrávania na zariadeniach Android TV. Zmeny sa aplikujú na nasledujúcu reláciu prehrávania.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (odporúčané)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (staršie)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Záložná';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Správanie pre tituly Dolby Vision na zariadeniach bez dekódovania Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Pýtajte sa zakaždým';

  @override
  String get settingsPreferHdr10Fallback =>
      'Uprednostnite záložnú verziu HDR10';

  @override
  String get settingsPreferServerTranscode =>
      'Uprednostniť kompatibilnú verziu';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Priame prehrávanie Dolby Vision Profile 7';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Určuje, či by streamy vrstvy vylepšenia Dolby Vision profilu 7 mali riadiť prehrávanie.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto (AFTKRT povolené)';

  @override
  String get settingsEnabledOnThisDevice => 'Povolené na tomto zariadení';

  @override
  String get settingsDisabledPreferTranscode =>
      'Zakázané (preferujem prekódovanie)';

  @override
  String get settingsResumeRewindDescription =>
      'Koľko sekúnd by sa malo pretočiť späť pri obnovení prehrávania (zo stránky Pokračovať v pozeraní alebo zo stránky mediálnej položky)?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Pri obnovení prehrávania po stlačení tlačidla pauzy, koľko sekúnd by sa malo previnúť späť?';

  @override
  String get settingsSkipBackLengthDescription =>
      'O koľko sekúnd skočiť späť po stlačení tlačidla prevíjania dozadu.';

  @override
  String get settingsOneSecond => '1 sekunda';

  @override
  String get settingsThreeSeconds => '3 sekundy';

  @override
  String get settingsFortyFiveSeconds => '45 sekúnd';

  @override
  String get settingsSixtySeconds => '60 sekúnd';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Koľko sekúnd preskočiť dopredu po stlačení tlačidla rýchleho posunu dopredu.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 do externého dekodéra';

  @override
  String get settingsCinemaMode => 'Režim Kino';

  @override
  String get settingsCinemaModeSubtitle =>
      'Prehrajte si upútavky/prerolly pred hlavnou funkciou';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Rozšírené zobrazuje celú kartu s obrázkom epizódy a popisom. Minimal zobrazuje kompaktné prekrytie odpočítavania. Zakázané úplne skryje výzvu.';

  @override
  String get settingsShort => 'Krátke';

  @override
  String get settingsLong => 'Dlhé';

  @override
  String get settingsVeryLong => 'Veľmi dlhé';

  @override
  String get settingsVideoStartDelay => 'Oneskorenie spustenia videa';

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
  String get settingsLiveTvDirect => 'Živá televízia priamo';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Povoliť priame prehrávanie pre živé televízne vysielanie';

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
  String get settingsOpenGroups => 'Otvoriť Skupiny';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Vytvárajte, pripájajte sa alebo spravujte skupiny SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay povolené';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Povoliť funkcie skupinového sledovania';

  @override
  String get settingsSyncplayButton => 'Tlačidlo SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Zobrazte tlačidlo SyncPlay na navigačnom paneli';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Pokročilá korekcia';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Povoliť jemnozrnnú logiku synchronizácie';

  @override
  String get settingsSyncplaySyncCorrection => 'Korekcia synchronizácie';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Automaticky upravte prehrávanie, aby zostalo synchronizované';

  @override
  String get settingsSyncplaySpeedToSync => 'Rýchlosť synchronizácie';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Na synchronizáciu použite nastavenie rýchlosti prehrávania';

  @override
  String get settingsSyncplaySkipToSync => 'Preskočiť na synchronizáciu';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Na synchronizáciu použite vyhľadávanie';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Oneskorenie minimálnej rýchlosti';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Oneskorenie maximálnej rýchlosti';

  @override
  String get settingsSyncplaySpeedDuration => 'Rýchlosť Trvanie';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Minimálne oneskorenie preskočenia';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Extra posun';

  @override
  String get onNow => 'Teraz';

  @override
  String get collections => 'zbierky';

  @override
  String get lastPlayed => 'Naposledy hrané';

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
    return 'Nedávno vydané – $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Automaticky prehrať ďalšiu epizódu';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Automaticky prehrať ďalšiu epizódu, keď je dostupná.';

  @override
  String get skipSilenceTitle => 'Preskakovať ticho';

  @override
  String get skipSilenceSubtitle =>
      'Automaticky preskakovať tiché zvukové úseky, ak to stream podporuje.';

  @override
  String get allowExternalAudioEffectsTitle => 'Povoliť externé zvukové efekty';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Umožniť aplikáciám s ekvalizérom a efektmi (napr. Wavelet) pripojiť sa k prehrávacím reláciám Media3.';

  @override
  String get disableTunnelingTitle => 'Vypnúť tunelovanie';

  @override
  String get disableTunnelingSubtitle =>
      'Vynútiť netunelované prehrávanie. Užitočné na zariadeniach s výpadkami zvuku a videa pri tunelovaní.';

  @override
  String get enableTunnelingTitle => 'Zapnúť tunelovanie';

  @override
  String get enableTunnelingSubtitle =>
      'Pokročilé. Smeruje zvuk a video cez prepojenú hardvérovú cestu. Predvolene vypnuté, pretože na niektorých zariadeniach spôsobuje výpadky zvuku a videa.';

  @override
  String get mapDolbyVisionP7Title => 'Mapovať Dolby Vision profil 7 na HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Prehrávať streamy Dolby Vision profil 7 ako HEVC kompatibilné s HDR10 na zariadeniach bez podpory Dolby Vision.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Použiť vložené štýly titulkov';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Použiť farby, písma a umiestnenie vložené v stope titulkov. Vypnutím sa použijú vaše predvoľby štýlu titulkov.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Použiť vložené veľkosti písma titulkov';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Použiť veľkosti písma vložené v stope titulkov. Vypnutím sa použije veľkosť titulkov z vašich predvolieb štýlu.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Zobraziť podrobnosti o médiu';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Zobraziť podrobnosti o vybratej položke v hornej časti stránok knižnice.';

  @override
  String get hideBackdropsInLibraries => 'Skryť pozadia pri prehliadaní?';

  @override
  String get useDetailedSubHeadings => 'Použiť podrobné podnadpisy';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Zobraziť podrobný alebo minimalistický podriadok na stránkach knižnice.';

  @override
  String get savedThemesDeleteDialogTitle => 'Odstrániť uloženú tému?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Odstrániť „$themeName“ z vyrovnávacej pamäte tohto zariadenia?';
  }

  @override
  String get themeStore => 'Obchod s témami';

  @override
  String get themeStoreSubtitle => 'Prehliadajte a ukladajte komunitné témy';

  @override
  String get themeStoreDescription =>
      'Uložte tému, aby ste ju mohli používať ako ostatné uložené témy.';

  @override
  String get themeStoreEmpty => 'Momentálne nie sú k dispozícii žiadne témy.';

  @override
  String get themeStoreLoadFailed =>
      'Obchod s témami sa nepodarilo načítať. Skontrolujte pripojenie a skúste to znova.';

  @override
  String get themeStoreSave => 'Uložiť';

  @override
  String get themeStoreSaveAndApply => 'Uložiť a použiť';

  @override
  String get themeStoreSaved => 'Uložené';

  @override
  String get themeStoreInvalidMessage => 'Túto tému sa nepodarilo načítať.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Téma „$themeName“ bola uložená.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Téma „$themeName“ bola odstránená z tohto zariadenia.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Tému „$themeName“ sa nepodarilo odstrániť.';
  }

  @override
  String get savedThemesTitle => 'Uložené témy';

  @override
  String get savedThemesDescription =>
      'Toto sú témy stiahnuté z aktuálneho servera. Odstránením sa zmaže len táto lokálna kópia.';

  @override
  String get savedThemesEmpty =>
      'Pre tento server sa nenašli žiadne uložené témy.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Aktuálne aktívna';
  }

  @override
  String get savedThemesDeleteTooltip => 'Odstrániť uloženú tému';

  @override
  String get savedThemesManageSubtitle =>
      'Spravujte témy stiahnuté do tohto zariadenia';

  @override
  String get themeEditor => 'Editor tém';

  @override
  String get themeEditorSubtitle => 'Otvoriť editor tém Moonfin v prehliadači';

  @override
  String get homeScreen => 'Domovská obrazovka';

  @override
  String get bottomBar => 'Dolný panel';

  @override
  String get homeRowsStyleClassic => 'Klasický';

  @override
  String get homeRowsStyleModern => 'Moderný';

  @override
  String get homeRowsSection => 'Domovské riadky';

  @override
  String get homeRowDisplay => 'Zobrazenie domovských riadkov';

  @override
  String get homeRowSections => 'Sekcie domovských riadkov';

  @override
  String get homeRowToggles => 'Prepínače domovských riadkov';

  @override
  String get homeRowTogglesSubtitle =>
      'Zapnite alebo vypnite kategórie domovských riadkov podľa knižníc';

  @override
  String get homeRowTogglesDescription =>
      'Zapnutím nasledujúcich prepínačov zobrazíte riadky v domovských sekciách.';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Klasický zachováva typ obrázka a informačnú vrstvu pre každý riadok. Moderný používa riadky s prechodom z portrétu na pozadie.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Zobraziť riadky obľúbených';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Zobraziť riadky Obľúbené filmy, Obľúbené seriály a ďalšie obľúbené v domovských sekciách.';

  @override
  String get favoritesRowSorting => 'Zoradenie riadkov obľúbených';

  @override
  String get favoritesRowSortingDescription =>
      'Zoraďte riadky obľúbených podľa dátumu pridania, dátumu vydania, abecedy a ďalších kritérií.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Zobraziť riadky kolekcií';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Zobraziť riadky kolekcií v domovských sekciách.';

  @override
  String get collectionsRowSorting => 'Zoradenie riadkov kolekcií';

  @override
  String get collectionsRowSortingDescription =>
      'Zoraďte riadky kolekcií podľa dátumu pridania, dátumu vydania, abecedy a ďalších kritérií.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Zobraziť riadky žánrov';

  @override
  String get displayGenresRowsSubtitle =>
      'Zobraziť riadky žánrov v domovských sekciách.';

  @override
  String get genresRowSorting => 'Zoradenie riadkov žánrov';

  @override
  String get genresRowSortingDescription =>
      'Zoraďte riadky žánrov podľa dátumu pridania, dátumu vydania, abecedy a ďalších kritérií.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Položky v riadkoch žánrov';

  @override
  String get genresRowItemsDescription =>
      'Zobraziť v riadkoch žánrov filmy, seriály alebo oboje.';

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
  String get displayPlaylistsRows => 'Zobraziť riadky playlistov';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Zobraziť riadky playlistov v domovských sekciách.';

  @override
  String get playlistsRowSorting => 'Zoradenie riadkov playlistov';

  @override
  String get playlistsRowSortingDescription =>
      'Zoraďte riadky playlistov podľa dátumu pridania, dátumu vydania, abecedy a ďalších kritérií.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Zobraziť zvukové riadky';

  @override
  String get displayAudioRowsSubtitle =>
      'Zobraziť zvukové riadky v domovských sekciách.';

  @override
  String get audioRowsSorting => 'Zoradenie zvukových riadkov';

  @override
  String get audioRowsSortingDescription =>
      'Zoraďte zvukové riadky podľa dátumu pridania, dátumu vydania, abecedy a ďalších kritérií.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Zvukové playlisty';

  @override
  String get appearance => 'Vzhľad';

  @override
  String get layout => 'Rozloženie';

  @override
  String get theme => 'Téma';

  @override
  String get keyboard => 'Klávesnica';

  @override
  String get navButtons => 'Tlačidlá';

  @override
  String get rendering => 'Vykresľovanie';

  @override
  String get mpvConfiguration => 'Konfigurácia MPV';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Externá prehrávacia aplikácia';

  @override
  String get externalPlayerAppDescription =>
      'Nastavením externého prehrávača povolíte možnosť prehrania dlhým stlačením';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Zobraziť výber aplikácie pri spustení prehrávania.';

  @override
  String get loadingInstalledPlayers =>
      'Načítavajú sa nainštalované prehrávače...';

  @override
  String get connection => 'Pripojenie';

  @override
  String get audioTranscodeTarget => 'Cieľ prekódovania zvuku';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Podporované na tomto zariadení';

  @override
  String get notSupportedOnThisDevice => 'Nepodporované na tomto zariadení';

  @override
  String get mediaPlayerBehavior => 'Správanie prehrávača médií';

  @override
  String get playbackEnhancements => 'Vylepšenia prehrávania';

  @override
  String get alwaysOn => 'Vždy zapnuté.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Nahradiť tlačidlo Preskočiť outro zobrazením Nasleduje';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Zobraziť vrstvu Nasleduje namiesto tlačidla Preskočiť outro.';

  @override
  String get playerRouting => 'Smerovanie prehrávača';

  @override
  String get preferSoftwareDecoders => 'Uprednostniť softvérové dekodéry';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Použiť FFmpeg (zvuk) a libgav1 (AV1) pred hardvérovými dekodérmi. Vypnite, ak prestane fungovať zvukový passthrough cez HDMI.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Otvárať prehrávanie videa vo vybratej externej aplikácii na Android TV.';

  @override
  String get automaticQueuing => 'Automatické radenie do fronty';

  @override
  String get preferSdhSubtitles => 'Uprednostniť titulky SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Pri automatickom výbere uprednostniť stopy titulkov SDH/CC.';

  @override
  String get webDiagnostics => 'Webová diagnostika';

  @override
  String get webDiagnosticsTitle => 'Webová diagnostika Moon TV';

  @override
  String get webDiagnosticsIntro =>
      'Na tejto stránke môžete diagnostikovať problémy s pripojením v prehliadači (CORS, zmiešaný obsah a nastavenia zisťovania).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Zistené zlyhanie pre zmiešaný obsah';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Zistené zlyhanie CORS/preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV zistil, že stránka HTTPS sa pokúša volať URL servera cez HTTP. Prehliadače túto požiadavku zablokujú skôr, než sa dostane na váš server.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV zistil zlyhanie požiadavky na úrovni prehliadača, ktoré býva spôsobené chýbajúcimi hlavičkami CORS alebo preflight na mediálnom serveri.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Cieľová URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Podrobnosti: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Aktuálny kontext behu';

  @override
  String get webDiagnosticsOrigin => 'Origin';

  @override
  String get webDiagnosticsScheme => 'Schéma';

  @override
  String get webDiagnosticsPluginMode => 'Režim pluginu';

  @override
  String get webDiagnosticsWebRtcScan => 'Skenovanie WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'Vynútená URL servera';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Predvolená URL servera';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL proxy na zisťovanie';

  @override
  String get notConfigured => 'nie je nakonfigurované';

  @override
  String get webDiagnosticsMixedContent => 'Zmiešaný obsah';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Táto stránka je načítaná cez HTTPS, ale jedna alebo viac nakonfigurovaných URL používa HTTP. Prehliadače blokujú volania z HTTPS stránok na HTTP API.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Riešenie: sprístupnite mediálny server alebo proxy koncový bod cez HTTPS, alebo načítavajte Moon TV cez HTTP len v dôveryhodných lokálnych sieťach.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'V aktuálnych nastaveniach behu sa nezistila žiadna zjavná konfigurácia so zmiešaným obsahom.';

  @override
  String get webDiagnosticsCorsChecklist => 'Kontrolný zoznam CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Povoľte origin prehliadača v Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Zahrňte Authorization, X-Emby-Authorization a X-Emby-Token do Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Sprístupnite Content-Range a Accept-Ranges pre streamovanie a posúvanie.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Na požiadavky OPTIONS preflight vracajte 204.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Ukážka hlavičiek (štýl nginx)';

  @override
  String get note => 'Poznámka';

  @override
  String get webDiagnosticsNonWebNote =>
      'Táto diagnostická trasa je určená pre webové zostavy. Ak ju vidíte na inej platforme, tieto kontroly nemusia platiť.';

  @override
  String get backToServerSelect => 'Späť na výber servera';

  @override
  String get signOutAllUsers => 'Odhlásiť všetkých používateľov';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Povolenie pre mikrofón je natrvalo zamietnuté. Zapnite ho v systémových nastaveniach.';

  @override
  String get voiceSearchPermissionRequired =>
      'Hlasové vyhľadávanie vyžaduje povolenie pre mikrofón.';

  @override
  String get voiceSearchNoMatch => 'Nerozumeli sme. Skúste to znova.';

  @override
  String get voiceSearchNoSpeechDetected => 'Nezistila sa žiadna reč.';

  @override
  String get voiceSearchMicrophoneError => 'Chyba mikrofónu.';

  @override
  String get voiceSearchNeedsInternet =>
      'Hlasové vyhľadávanie vyžaduje internet.';

  @override
  String get voiceSearchServiceBusy =>
      'Hlasová služba je zaneprázdnená. Skúste to znova.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Povolenie pre mikrofón je natrvalo zamietnuté.';

  @override
  String get microphonePermissionDenied =>
      'Povolenie pre mikrofón je zamietnuté.';

  @override
  String get speechRecognitionUnavailable =>
      'Rozpoznávanie reči nie je na tomto zariadení dostupné.';

  @override
  String get openIosRoutePicker => 'Otvoriť výber výstupu iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Výber výstupu AirPlay nie je na tomto zariadení dostupný.';

  @override
  String get videos => 'Videá';

  @override
  String get trailers => 'Ukážky';

  @override
  String get programs => 'Programy';

  @override
  String get songs => 'Skladby';

  @override
  String get photoAlbums => 'Fotoalbumy';

  @override
  String get photos => 'Fotografie';

  @override
  String get people => 'Osoby';

  @override
  String get recentlyReleasedEpisodes => 'Nedávno vydané epizódy';

  @override
  String get watchAgain => 'Pozrieť znova';

  @override
  String get guestAppearances => 'Hosťovské účinkovania';

  @override
  String get appearancesSeerr => 'Účinkovanie';

  @override
  String get crewContributionsSeerr => 'Podiel štábu';

  @override
  String get watchWithGroup => 'Pozerať so skupinou';

  @override
  String get errors => 'Chyby';

  @override
  String get warnings => 'Varovania';

  @override
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Otvoriť v prehliadači';

  @override
  String get embeddedBrowserNotAvailable =>
      'Vstavaný prehliadač nie je na tejto platforme dostupný.';

  @override
  String get adminRestartServerConfirmation =>
      'Naozaj chcete reštartovať server?';

  @override
  String get adminShutdownServerConfirmation =>
      'Naozaj chcete vypnúť server? Budete ho musieť spustiť ručne.';

  @override
  String get internal => 'Interné';

  @override
  String get idle => 'Nečinné';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Nenašli sa žiadni používatelia';

  @override
  String get adminNoUsersMatchSearch =>
      'Vášmu hľadaniu nezodpovedajú žiadni používatelia';

  @override
  String get adminNoDevicesFound => 'Nenašli sa žiadne zariadenia';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Aktuálnym filtrom nezodpovedajú žiadne zariadenia';

  @override
  String get passwordSet => 'Heslo je nastavené';

  @override
  String get noPasswordConfigured => 'Nie je nastavené žiadne heslo';

  @override
  String get remoteAccess => 'Vzdialený prístup';

  @override
  String get localOnly => 'Len lokálne';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Nepodarilo sa načítať analytiku médií';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Súhrnná analytika naprieč všetkými mediálnymi knižnicami.';

  @override
  String get analyticsTopArtists => 'Najlepší interpreti';

  @override
  String get analyticsTopAuthors => 'Najlepší autori';

  @override
  String get analyticsTopContributors => 'Najlepší prispievatelia';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count knižníc',
      many: '$count knižnice',
      few: '$count knižnice',
      one: '1 knižnica',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Pre tento výber zatiaľ nie sú k dispozícii žiadne súhrny indexovaných médií.';

  @override
  String get analyticsLibraryDetails => 'Podrobnosti o knižnici';

  @override
  String get analyticsLibraryBreakdown => 'Rozpis knižníc';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Nie sú k dispozícii žiadne knižnice.';

  @override
  String get adminServerAdministrationTitle => 'Správa servera';

  @override
  String get adminServerPathData => 'Údaje';

  @override
  String get adminServerPathImageCache => 'Vyrovnávacia pamäť obrázkov';

  @override
  String get adminServerPathCache => 'Vyrovnávacia pamäť';

  @override
  String get adminServerPathLogs => 'Denníky';

  @override
  String get adminServerPathMetadata => 'Metadáta';

  @override
  String get adminServerPathTranscode => 'Prekódovanie';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Tento server nevrátil žiadne cesty.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent % využité';
  }

  @override
  String get userActivity => 'Aktivita používateľov';

  @override
  String get systemEvents => 'Systémové udalosti';

  @override
  String get needsAttention => 'Vyžaduje pozornosť';

  @override
  String get adminDrawerSectionServer => 'Server';

  @override
  String get adminDrawerSectionPlayback => 'Prehrávanie';

  @override
  String get adminDrawerSectionDevices => 'Zariadenia';

  @override
  String get adminDrawerSectionAdvanced => 'Pokročilé';

  @override
  String get adminDrawerSectionPlugins => 'Pluginy';

  @override
  String get adminDrawerSectionLiveTv => 'Živá televízia';

  @override
  String get homeVideos => 'Domáce videá';

  @override
  String get mixedContent => 'Zmiešaný obsah';

  @override
  String get homeVideosAndPhotos => 'Domáce videá a fotografie';

  @override
  String get mixedMoviesAndShows => 'Zmiešané filmy a seriály';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Nenašli sa žiadne nahrávky';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'V archíve .$extension sa nenašli žiadne obrázkové strany.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Vstavané vykresľovanie zlyhalo ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Vykresľovanie EPUB zlyhalo ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Chýba lokálny súbor pre čítačku: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status pri otváraní údajov knihy z $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Nie je dostupný žiadny čitateľný koncový bod knihy';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Nepodporovaný formát komiksového archívu: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Plugin na rozbaľovanie CBR nie je na tejto platforme dostupný.';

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
  String get failedToExtractCbrArchive => 'Nepodarilo sa rozbaliť archív .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Rozbaľovanie CB7 nie je na tejto platforme dostupné.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Plugin na rozbaľovanie CB7 nie je na tejto platforme dostupný.';

  @override
  String get closeGenrePanel => 'Zavrieť panel žánrov';

  @override
  String get loadingShuffle => 'Načítava sa náhodný výber...';

  @override
  String get libraryShuffleLabel => 'NÁHODNE Z KNIŽNICE';

  @override
  String get randomShuffleLabel => 'NÁHODNÝ VÝBER';

  @override
  String get genresShuffleLabel => 'NÁHODNE PODĽA ŽÁNRU';

  @override
  String get autoHdrSwitching => 'Automatické prepínanie HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Automaticky zapnúť HDR pri prehrávaní HDR videa a po ukončení obnoviť režim zobrazenia.';

  @override
  String get whenFullscreen => 'Na celej obrazovke';

  @override
  String get changeArtwork => 'Zmeniť obrázok';

  @override
  String get missing => 'Chýba';

  @override
  String get transcodingLimits => 'Limity prekódovania';

  @override
  String get clearAllArtworkButton => 'Vymazať všetky obrázky?';

  @override
  String get clearAllArtworkWarning =>
      'Naozaj chcete vymazať všetky stiahnuté obrázky?';

  @override
  String get confirmClear => 'Potvrdiť vymazanie';

  @override
  String confirmClearMessage(String itemType) {
    return 'Naozaj chcete vymazať položku „$itemType“?';
  }

  @override
  String get uploadButton => 'Nahrať?';

  @override
  String get resolutionLabel => 'Rozlíšenie: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Zobrazovať len obrázky v jazyku rozhrania';

  @override
  String get confirmClearAll => 'Potvrdiť vymazanie všetkého';

  @override
  String get imageUploadSuccess => 'Obrázok bol úspešne nahraný!';

  @override
  String imageUploadFailed(String error) {
    return 'Nepodarilo sa nahrať obrázok: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Nepodarilo sa nastaviť obrázok: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Nepodarilo sa odstrániť obrázok: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Nepodarilo sa vymazať všetky obrázky: $error';
  }

  @override
  String get yes => 'Áno';

  @override
  String get posterCategory => 'Plagát';

  @override
  String get backdropsCategory => 'Pozadia';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Miniatúra';

  @override
  String get artCategory => 'Grafika';

  @override
  String get discArtCategory => 'Grafika disku';

  @override
  String get screenshotCategory => 'Snímka obrazovky';

  @override
  String get boxCoverCategory => 'Predná strana obalu';

  @override
  String get boxRearCoverCategory => 'Zadná strana obalu';

  @override
  String get menuArtCategory => 'Grafika ponuky';

  @override
  String get confirmItemPoster => 'plagát';

  @override
  String get confirmItemBackdrop => 'pozadie';

  @override
  String get confirmItemBanner => 'banner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'miniatúra';

  @override
  String get confirmItemArt => 'grafika';

  @override
  String get confirmItemDiscArt => 'grafika disku';

  @override
  String get confirmItemScreenshot => 'snímka obrazovky';

  @override
  String get confirmItemBoxCover => 'predná strana obalu';

  @override
  String get confirmItemBoxRearCover => 'zadná strana obalu';

  @override
  String get confirmItemMenuArt => 'grafika ponuky';

  @override
  String get resolutionAll => 'Všetky';

  @override
  String get resolutionHigh => 'Vysoké (1080p+)';

  @override
  String get resolutionMedium => 'Stredné (720p)';

  @override
  String get resolutionLow => 'Nízke (<720p)';

  @override
  String get sources => 'Zdroje';

  @override
  String get audiobookChapters => 'Kapitoly';

  @override
  String get audiobookBookmarks => 'Záložky';

  @override
  String get audiobookNotes => 'Poznámky';

  @override
  String get audiobookQueue => 'Fronta';

  @override
  String get audiobookTimeline => 'Časová os';

  @override
  String get audiobookTimelineEmpty => 'Časová os je prázdna';

  @override
  String get audiobookFocusedTimeline => 'Zameraná časová os';

  @override
  String get audiobookExportBookmarks => 'Exportovať záložky';

  @override
  String get audiobookExportNotes => 'Exportovať poznámky';

  @override
  String get audiobookExportAll => 'Exportovať všetko';

  @override
  String audiobookExportSuccess(String path) {
    return 'Exportované do $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Export zlyhal: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Text';

  @override
  String get audiobookAddBookmark => 'Pridať záložku';

  @override
  String get audiobookAddNote => 'Pridať poznámku';

  @override
  String get audiobookEditNote => 'Upraviť poznámku';

  @override
  String get audiobookNoteHint => 'Napíšte poznámku k tomuto momentu';

  @override
  String get audiobookSleepTimer => 'Časovač vypnutia';

  @override
  String get audiobookSleepOff => 'Vypnuté';

  @override
  String get audiobookSleepEndOfChapter => 'Koniec kapitoly';

  @override
  String get audiobookSleepCustom => 'Vlastné';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'zostáva $remaining';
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
  String get audiobookPlaybackSpeed => 'Rýchlosť prehrávania';

  @override
  String get audiobookRemainingTime => 'Zostáva';

  @override
  String get audiobookElapsedTime => 'Uplynulo';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Späť o $seconds s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Vpred o $seconds s';
  }

  @override
  String get audiobookPreviousChapter => 'Predchádzajúca kapitola';

  @override
  String get audiobookNextChapter => 'Ďalšia kapitola';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Kapitola $current z $total';
  }

  @override
  String get audiobookNoChapters => 'Žiadne kapitoly';

  @override
  String get audiobookNoBookmarks => 'Zatiaľ žiadne záložky';

  @override
  String get audiobookNoNotes => 'Zatiaľ žiadne poznámky';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Záložka pridaná na $position';
  }

  @override
  String get audiobookSpeedReset => 'Obnoviť na 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Uložiť';

  @override
  String get audiobookCancel => 'Zrušiť';

  @override
  String get audiobookDelete => 'Vymazať';

  @override
  String get subtitlePreferences => 'Predvoľby titulkov';

  @override
  String get subtitlePreferencesDescription =>
      'Zmeňte režimy titulkov, predvolené jazyky, vzhľad a možnosti vykresľovania.';

  @override
  String get subtitleRendering => 'Vykresľovanie titulkov';

  @override
  String get displayOptions => 'Možnosti zobrazenia';

  @override
  String get releaseDateAscending => 'Dátum vydania (vzostupne)';

  @override
  String get releaseDateDescending => 'Dátum vydania (zostupne)';

  @override
  String get groupContributions => 'Zoskupiť podiely';

  @override
  String get groupMultipleRoles => 'Zoskupiť viacero rolí';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Upozornenie na prístup na zápis do knižnice';

  @override
  String get libraryWriteAccessHowToFix => 'Ako to opraviť:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Udeľte servisnému používateľovi Jellyfin (napr. jellyfin alebo Docker PUID/PGID) oprávnenia na zápis do priečinkov vašej mediálnej knižnice na serveri.\n\n2. Alebo v nástenke Jellyfin prejdite do sekcie Libraries, upravte túto knižnicu a vypnite možnosť „Save artwork into media folders“, aby sa obrázky ukladali do internej databázy Jellyfin.';

  @override
  String get dismiss => 'Zavrieť';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Vaša knižnica „$libraryName“ je nastavená tak, aby ukladala obrázky priamo do mediálnych priečinkov (možnosť „Save artwork into media folders“ je zapnutá). Jellyfin však otestoval prístup na zápis a nemá oprávnenie zapisovať súbory do tohto adresára:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Zdá sa, že Jellyfin nedokázal aktualizovať obrázky. Vaša knižnica je nastavená tak, aby ukladala obrázky priamo do mediálnych priečinkov (možnosť „Save artwork into media folders“ je zapnutá). Táto chyba sa zvyčajne vyskytuje, keď serverový proces Jellyfin nemá oprávnenie zapisovať súbory do vašich mediálnych adresárov.';

  @override
  String get externalLists => 'Externé zoznamy';

  @override
  String get replay => 'Prehrať znova';

  @override
  String get fileInformation => 'Informácie o súbore';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Veľkosť: $size  •  Formát: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Zobraziť všetky zvukové stopy ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Zobraziť všetky stopy titulkov ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Kontroluje sa možnosť priameho prehrávania...';

  @override
  String get directPlayCapabilityLabel => 'Možnosť priameho prehrávania: ';

  @override
  String get forced => 'Vynútené';

  @override
  String get transcodeContainerNotSupported =>
      'Prehrávač nepodporuje formát kontajnera.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'Kodek videa nie je podporovaný.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Kodek zvuku nie je podporovaný.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Formát titulkov nie je podporovaný (vyžaduje vypálenie do obrazu).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Profil zvuku nie je podporovaný.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Profil videa nie je podporovaný.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Úroveň videa nie je podporovaná.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Toto zariadenie nepodporuje rozlíšenie videa.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Bitová hĺbka videa nie je podporovaná.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Snímková frekvencia videa nie je podporovaná.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Bitový tok súboru prekračuje limit streamovania prehrávača.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Bitový tok videa prekračuje limit streamovania.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Bitový tok zvuku prekračuje limit streamovania.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Počet zvukových kanálov nie je podporovaný.';

  @override
  String get sortAlphabetical => 'Abecedne';

  @override
  String get sortReleaseAscending => 'Poradie vydania (vzostupne)';

  @override
  String get sortReleaseDescending => 'Poradie vydania (zostupne)';

  @override
  String get sortCustomDragDrop => 'Vlastné (ťahaním myšou)';

  @override
  String get playlistSortOptions => 'Možnosti zoradenia playlistu';

  @override
  String get resetSort => 'Obnoviť zoradenie';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Pozrieť znova S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Pozrieť playlist znova';

  @override
  String get noSubtitlesFound => 'Nenašli sa žiadne titulky.';

  @override
  String get adminControls => 'Ovládanie správcu';

  @override
  String get impellerRendering => 'Vykresľovací engine (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller je moderný GPU renderer Flutteru pre plynulejšie animácie a menej trhania. Na niektorých TV boxoch a starších GPU môže spôsobovať chyby zobrazenia alebo čierne video; v takom prípade ho vypnite. Automatický vyberie najlepšiu predvoľbu pre vaše zariadenie. Zmena sa prejaví po reštarte Moon TV.';

  @override
  String get impellerAuto => 'Automatický';

  @override
  String get impellerOn => 'Zapnuté';

  @override
  String get impellerOff => 'Vypnuté';

  @override
  String get impellerRestartTitle => 'Vyžaduje sa reštart';

  @override
  String get impellerRestartMessage =>
      'Moon TV sa musí reštartovať, aby sa zmenil vykresľovací engine. Zatvorte teraz aplikáciu a znova ju otvorte.';

  @override
  String get impellerCloseNow => 'Zatvoriť aplikáciu';

  @override
  String get adminRefreshLibrary => 'Obnoviť knižnicu';

  @override
  String get adminRefreshAllLibraries => 'Obnoviť všetky knižnice';

  @override
  String get adminRepoSortDateOldest => 'Dátum pridania (najstaršie prvé)';

  @override
  String get adminRepoSortDateNewest => 'Dátum pridania (najnovšie prvé)';

  @override
  String get adminRepoSortNameAsc => 'Abecedne (A – Z)';

  @override
  String get adminRepoSortNameDesc => 'Abecedne (Z – A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Načítava sa analytika servera... $percentage %';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Podľa zdroja';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 filmov';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 seriálov';

  @override
  String get imdbMostPopularMovies => 'Najpopulárnejšie filmy na IMDb';

  @override
  String get imdbMostPopularTvShows => 'Najpopulárnejšie seriály na IMDb';

  @override
  String get imdbLowestRatedMovies => 'Najhoršie hodnotené filmy na IMDb';

  @override
  String get imdbTopEnglishMovies =>
      'Najlepšie hodnotené anglické filmy na IMDb';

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
