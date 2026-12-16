// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Latvian (`lv`).
class AppLocalizationsLv extends AppLocalizations {
  AppLocalizationsLv([String locale = 'lv']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'KONTA PREFERENCES';

  @override
  String get interfaceLanguage => 'Saskarnes valoda';

  @override
  String get systemLanguageDefault => 'Sistēmas noklusējums';

  @override
  String get signIn => 'Pierakstīties';

  @override
  String get empty => 'Tukšs';

  @override
  String connectingToServer(String serverName) {
    return 'Savienojuma izveide ar $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Parole';

  @override
  String get username => 'Lietotājvārds';

  @override
  String get email => 'E-pasts';

  @override
  String get quickConnectInstruction =>
      'Ievadiet šo kodu sava servera tīmekļa informācijas panelī:';

  @override
  String get waitingForAuthorization => 'Gaida autorizāciju...';

  @override
  String get back => 'Atpakaļ';

  @override
  String get serverUnavailable => 'Serveris nav pieejams';

  @override
  String get loginFailed => 'Pieteikšanās neizdevās';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect nav pieejams: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect nav pieejams ($status): $detail';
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
  String get whosWatching => 'Kurš skatās?';

  @override
  String get addUser => 'Pievienot lietotāju';

  @override
  String get selectServer => 'Izvēlieties Serveris';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV versija $version';
  }

  @override
  String get savedServers => 'Saglabātie serveri';

  @override
  String get discoveredServers => 'Atklātie serveri';

  @override
  String get noneFound => 'Nav atrasts neviens';

  @override
  String get unableToConnectToServer => 'Nevar izveidot savienojumu ar serveri';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Pievienot serveri';

  @override
  String get embyConnect => 'Emby Savienot';

  @override
  String get removeServer => 'Noņemt serveri';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Vai noņemt \"$serverName\" no saviem serveriem?';
  }

  @override
  String get cancel => 'Atcelt';

  @override
  String get remove => 'Noņemt';

  @override
  String get connectToServer => 'Izveidojiet savienojumu ar serveri';

  @override
  String get serverAddress => 'Servera adrese';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Savienot';

  @override
  String get secureStorageUnavailable => 'Droša krātuve nav pieejama';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV nevarēja piekļūt jūsu sistēmas atslēgu piekariņam. Pieteikšanos var turpināt, taču droša marķiera krātuve var nebūt pieejama, kamēr atslēgu piekariņš nav atbloķēts.';

  @override
  String get ok => 'Labi';

  @override
  String get settingsAppearanceTheme => 'Lietotnes motīvs';

  @override
  String get detailScreenStyle => 'Detaļu ekrāna stils';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasiskais ir oriģinālais centrētais Moon TV izkārtojums. Modernais ir adaptīvs kinematogrāfisks izkārtojums.';

  @override
  String get detailScreenStyleMoonfin => 'Klasiskais';

  @override
  String get detailScreenStyleModern => 'Modernais';

  @override
  String get expandedTabs => 'Izvērstas cilnes';

  @override
  String get expandedTabsSubtitle =>
      'Automātiski rādīt cilnes saturu, pārlūkojot cilnes. Izslēdziet, lai katru cilni atvērtu un aizvērtu manuāli.';

  @override
  String get showTechnicalDetails => 'Rādīt tehnisko informāciju?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Rādīt kodeka, izšķirtspējas un straumes informāciju bannera kopsavilkumā';

  @override
  String get recommendationSystem => 'Ieteikumu sistēma';

  @override
  String get recommendationSystemSubtitle =>
      'Izmantojiet Moon TV Recommends vietējās bibliotēkas algoritmu vai tiešsaistes TMDb līdzības rādītājus. Piezīme: tiešsaistes ieteikumiem ir jāiestata „Atklājiet“.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV Recommends';

  @override
  String get recommendationSystemTmdb => 'TMDb līdzība';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Piemērot vecuma ierobežojuma slieksni?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Ierobežot Moon TV Recommends ieteikumus atbilstoši izvēlētā satura vecuma ierobežojumam';

  @override
  String get interfaceStyle => 'Saskarnes stils';

  @override
  String get interfaceStyleSubtitle =>
      'Automātiskais pielāgojas jūsu ierīcei. Izvēlieties Apple vai Material, lai noteiktu konkrētu izskatu.';

  @override
  String get interfaceStyleAutomatic => 'Automātiskais';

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
  String get glassQuality => 'Stikla kvalitāte';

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
      'Automātiskais izvēlas šai ierīcei piemērotāko stikla efektu. Pilnais ieslēdz īstu izplūdumu; Samazinātais izmanto vieglu stiklu, kas taupa GPU jaudu.';

  @override
  String get glassQualityAuto => 'Automātiski';

  @override
  String get glassQualityFull => 'Pilns';

  @override
  String get glassQualityReduced => 'Samazināts';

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
      'Pārslēdzieties starp Moonfin un Neon Pulse, nerestartējot lietotni';

  @override
  String get customThemeTitle => 'Pielāgota tēma';

  @override
  String get customThemeSubtitle =>
      'Pielāgotas tēmas maina vizuālos elementus visā Moon TV lietotnē. Izvēlieties vienu no šīm iespējām atbilstoši savam stilam.';

  @override
  String get keyboardPreferSystemIme => 'Dod priekšroku sistēmas tastatūrai';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Teksta ievadei pēc noklusējuma izmantojiet ierīces ievades metodi';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Klasiskais';

  @override
  String get themeMoonfinSubtitle => 'Sākotnējais tīrais noklusējums.';

  @override
  String get themeNeonPulse => 'Neona pulss';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave stils ar fuksīna mirdzumu, ciāna tekstu un spēcīgāku hroma kontrastu';

  @override
  String get themeGlass => 'Stikls';

  @override
  String get themeGlassSubtitle =>
      'Šķidra stikla stils ar plūstošu gradienta fonu, matētām virsmām un Apple zilo akcentu';

  @override
  String get theme8BitHero => '8 bitu varonis';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pikseļu mākslas stils ar rupju paleti, kvadrātveida apmalēm, asām ēnām un pikseļu fontu';

  @override
  String get embyConnectSignInSubtitle =>
      'Pierakstieties ar savu Emby Connect kontu';

  @override
  String get emailOrUsername => 'E-pasts vai lietotājvārds';

  @override
  String get selectAServer => 'Izvēlieties serveri';

  @override
  String get tryAgain => 'Mēģiniet vēlreiz';

  @override
  String get noLinkedServers =>
      'Ar šo Emby Connect kontu nav saistīts neviens serveris';

  @override
  String get invalidEmbyConnectCredentials =>
      'Nederīgi Emby Connect akreditācijas dati';

  @override
  String get invalidEmbyConnectLogin =>
      'Nederīgs Emby Connect lietotājvārds vai parole';

  @override
  String get embyConnectExchangeNotSupported =>
      'Serveris neatbalsta Emby Connect apmaiņu';

  @override
  String get embyConnectNetworkError =>
      'Tīkla kļūda, sazinoties ar Emby Connect vai atlasīto serveri';

  @override
  String get loadingLinkedServers => 'Notiek saistīto serveru ielāde...';

  @override
  String get connectingToServerEllipsis =>
      'Notiek savienojuma izveide ar serveri...';

  @override
  String get noReachableAddress => 'Nav norādīta sasniedzama adrese';

  @override
  String get invalidServerExchangeResponse =>
      'Nederīga atbilde no servera apmaiņas galapunkta';

  @override
  String unableToConnectTo(String target) {
    return 'Nevar izveidot savienojumu ar $target';
  }

  @override
  String get exitApp => 'Vai iziet no Moon TV?';

  @override
  String get exitAppConfirmation => 'Vai tiešām vēlaties iziet?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Iziet';

  @override
  String get gameMenu => 'Izvēlne';

  @override
  String get gamePaused => 'Pauzēts';

  @override
  String get gameSaveState => 'Saglabāt stāvokli';

  @override
  String get games => 'Spēles';

  @override
  String get gameLoadState => 'Ielādēt stāvokli';

  @override
  String get gameFastForward => 'Paātrināt';

  @override
  String get gameEmulatorSettings => 'Emulatora iestatījumi';

  @override
  String get gameNoCoreOptions => 'Šim kodolam nav pielāgojamu opciju.';

  @override
  String get gameHoldToOpenMenu => 'Turiet, lai atvērtu izvēlni';

  @override
  String get gamePlaybackUnsupported =>
      'Spēles šajā ierīcē pagaidām netiek atbalstītas.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Nevarēja ielādēt nevienu sākuma rindu';

  @override
  String get noHomeRowsHint =>
      'Mēģiniet atsvaidzināt vai samazināt aktīvās mājas sadaļas.';

  @override
  String get retryHomeRows => 'Mēģiniet vēlreiz sākuma rindas';

  @override
  String get guide => 'Ceļvedis';

  @override
  String get recordings => 'Ieraksti';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Grafiks';

  @override
  String get noItemsFound => 'Nav atrasts neviens vienums';

  @override
  String get home => 'Sākums';

  @override
  String get browseAll => 'Pārlūkot visu';

  @override
  String get genres => 'Žanri';

  @override
  String get collectionPlaceholder => 'Šeit parādīsies kolekcijas vienumi';

  @override
  String get browseByLetter => 'Pārlūkot pēc burtiem';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Šeit tiks parādīta alfabētiskā pārlūkošana';

  @override
  String get suggestions => 'Ieteikumi';

  @override
  String get suggestionsPlaceholder => 'Šeit tiks parādīti ieteiktie vienumi';

  @override
  String get failedToLoadLibraries => 'Neizdevās ielādēt bibliotēkas';

  @override
  String get noLibrariesFound => 'Nav atrasta neviena bibliotēka';

  @override
  String get library => 'Bibliotēka';

  @override
  String get displaySettings => 'Displeja iestatījumi';

  @override
  String get allGenres => 'Visi žanri';

  @override
  String get noGenresFound => 'Nav atrasts neviens žanrs';

  @override
  String failedToLoadFolderError(String error) {
    return 'Neizdevās ielādēt mapi: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Šī mape ir tukša';

  @override
  String itemCountLabel(int count) {
    return '$count vienumus';
  }

  @override
  String get failedToLoadFavorites => 'Neizdevās ielādēt izlasi';

  @override
  String get retry => 'Mēģiniet vēlreiz';

  @override
  String get noFavoritesYet => 'Izlases vēl nav';

  @override
  String get favorites => 'Izlase';

  @override
  String totalCountItems(int count) {
    return '$count Vienumi';
  }

  @override
  String get continuing => 'Turpinot';

  @override
  String get ended => 'Beigās';

  @override
  String get sortAndFilter => 'Kārtot un filtrēt';

  @override
  String get sortBy => 'Kārtot pēc';

  @override
  String get display => 'Displejs';

  @override
  String get small => 'Mazs';

  @override
  String get medium => 'Vidēja';

  @override
  String get large => 'Liels';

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
  String get views => 'Skati';

  @override
  String get albums => 'Albumi';

  @override
  String get albumArtists => 'Albuma mākslinieki';

  @override
  String get artists => 'Izpildītāji';

  @override
  String get bookmarks => 'Grāmatzīmes';

  @override
  String get noSavedBookmarks =>
      'Šim nosaukumam vēl nav saglabātu grāmatzīmju.';

  @override
  String get openBook => 'Atvērt grāmatu';

  @override
  String get chapter => 'nodaļa';

  @override
  String get page => 'Lapa';

  @override
  String get bookmark => 'Grāmatzīme';

  @override
  String get justNow => 'Tikai tagad';

  @override
  String minutesAgo(int count) {
    return 'Pirms $count@min';
  }

  @override
  String hoursAgo(int count) {
    return 'Pirms $count@h';
  }

  @override
  String daysAgo(int count) {
    return '${count}d pirms';
  }

  @override
  String get discoverySubjects => 'Atklāšanas priekšmeti';

  @override
  String get pickDiscoverySubjects =>
      'Izvēlieties, kuras tēmu plūsmas rādīt programmā Discover.';

  @override
  String get apply => 'Lietot';

  @override
  String get openLink => 'Atveriet saiti';

  @override
  String get scanWithYourPhone => 'Skenējiet ar tālruni';

  @override
  String get audiobookGenres => 'Audiogrāmatu žanri';

  @override
  String get pickAudiobookGenres =>
      'Izvēlieties, kurus žanrus rādīt programmā Audiobook Discover.';

  @override
  String get discoverAudiobooks => 'Atklājiet audiogrāmatas';

  @override
  String get librivoxDescription =>
      'Populāri publiskā domēna nosaukumi no LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count virsraksti';
  }

  @override
  String get scrollLeft => 'Ritiniet pa kreisi';

  @override
  String get scrollRight => 'Ritiniet pa labi';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Pašlaik nevarēja ielādēt šo žanru.';

  @override
  String get continueReading => 'Turpināt lasīt';

  @override
  String get savedHighlights => 'Saglabātie svarīgākie punkti';

  @override
  String get continueListening => 'Turpināt Klausīties';

  @override
  String get listen => 'Klausies';

  @override
  String get resume => 'Turpināt';

  @override
  String get failedToLoadLibrary => 'Neizdevās ielādēt bibliotēku';

  @override
  String get popularNow => 'Šobrīd populārs';

  @override
  String get savedForLater => 'Saglabāts Vēlāk';

  @override
  String get topListens => 'Populārākie klausījumi';

  @override
  String get unreadDiscoveries => 'Nelasīti atklājumi';

  @override
  String get pickUpAgain => 'Paņemiet vēlreiz';

  @override
  String get bookHighlightsDescription =>
      'Jūsu grāmatas ar svarīgākajām vietām, izlasi vai lasīšanas progresu.';

  @override
  String get handPickedFromLibrary => 'Ar rokām izvēlēta no jūsu bibliotēkas.';

  @override
  String get handPickedFromListeningQueue =>
      'Ar rokām atlasīts no jūsu klausīšanās rindas.';

  @override
  String get booksWithHighlights =>
      'Grāmatas ar svarīgākajām vietām, izlasi vai lasīšanas progresu.';

  @override
  String get jumpBackNarration =>
      'Atgriezieties stāstījumā, nemeklējot savu vietu.';

  @override
  String get unreadBooksReady =>
      'Nelasītas grāmatas gatavas nākamajai klusajai stundai.';

  @override
  String get quickAccessFavorites =>
      'Ātra piekļuve grāmatām, pie kurām atgriežaties.';

  @override
  String get searchAudiobooks => 'Meklēt audiogrāmatas';

  @override
  String get searchYourLibrary => 'Meklējiet savā bibliotēkā';

  @override
  String get pickUpStory => 'Turpiniet stāstu no vietas, kur to pārtraucāt';

  @override
  String get savedPlacesChapters =>
      'Jūsu saglabātās vietas un nepabeigtās nodaļas';

  @override
  String authorsCount(int count) {
    return '$count autori';
  }

  @override
  String genresCount(int count) {
    return '$count žanri';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% pabeigts';
  }

  @override
  String get readyWhenYouAre => 'Gatavs, kad esi';

  @override
  String get details => 'Sīkāka informācija';

  @override
  String get listeningRoom => 'Klausīšanās telpa';

  @override
  String get bookmarksAndProgress => 'Grāmatzīmes un norise';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count virsraksti, kas sakārtoti lasīšanai vispirms.';
  }

  @override
  String get titles => 'Nosaukumi';

  @override
  String get allTitles => 'Visi nosaukumi';

  @override
  String get authors => 'Autori';

  @override
  String get browseByAuthor => 'Pārlūkot pēc autora';

  @override
  String get browseByGenre => 'Pārlūkot pēc žanra';

  @override
  String get discover => 'Atklājiet';

  @override
  String get trendingTitlesOpenLibrary =>
      'Populārākie nosaukumi pēc tēmas no Open Library.';

  @override
  String get noBookmarkedItems => 'Vēl nav grāmatzīmēs pievienotu vienumu';

  @override
  String get nothingMatchesSection =>
      'Šai sadaļai vēl nekas neatbilst. Izmēģiniet citu cilni vai atgriezieties pēc bibliotēkas sinhronizācijas pabeigšanas.';

  @override
  String noLabelFound(String label) {
    return 'Nav atrasts neviens $label';
  }

  @override
  String get folder => 'Mape';

  @override
  String get filters => 'Filtri';

  @override
  String get readingStatus => 'Lasīšanas statuss';

  @override
  String get playedStatus => 'Spēlēts statuss';

  @override
  String get readStatus => 'Lasīt';

  @override
  String get watched => 'Noskatīts';

  @override
  String get unwatched => 'Nenoskatīts';

  @override
  String get seriesStatus => 'Sērijas statuss';

  @override
  String get allLibraries => 'Visas bibliotēkas';

  @override
  String get books => 'Grāmatas';

  @override
  String get latestBooks => 'Jaunākās grāmatas';

  @override
  String get latestAudiobooks => 'Jaunākās audiogrāmatas';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grāmatas',
      one: '$count grāmata',
      zero: '$count grāmatu',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Grāmata';

  @override
  String get bookFormatAudiobook => 'Audiogrāmata';

  @override
  String bookPercentRead(int percent) {
    return 'Izlasīts $percent%';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Atlicis $time';
  }

  @override
  String get bookHeroRead => 'Lasīt';

  @override
  String get bookHeroListen => 'Klausīties';

  @override
  String get author => 'Autors';

  @override
  String get unknownAuthor => 'Nezināms autors';

  @override
  String get uncategorized => 'Bez kategorijas';

  @override
  String get overview => 'Pārskats';

  @override
  String get noLibrivoxDescription =>
      'LibriVox šim nosaukumam vēl nav sniedzis aprakstu.';

  @override
  String get readers => 'Lasītāji';

  @override
  String get openLinks => 'Atveriet saites';

  @override
  String get librivoxPage => 'LibriVox lapa';

  @override
  String get internetArchive => 'Interneta arhīvs';

  @override
  String get rssFeed => 'RSS plūsma';

  @override
  String get downloadZip => 'Lejupielādēt Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count sadaļas';
  }

  @override
  String get noOpenLibraryOverview =>
      'Par šo nosaukumu vēl nav pieejams pārskats no Open Library.';

  @override
  String get subjects => 'Priekšmeti';

  @override
  String get all => 'Visi';

  @override
  String booksCount(int count) {
    return '$count grāmatas';
  }

  @override
  String get couldNotLoadSubject => 'Pašlaik nevarēja ielādēt šo tēmu.';

  @override
  String get audiobookDetails => 'Sīkāka informācija par audiogrāmatu';

  @override
  String authorsCountTitle(int count) {
    return '$count Autori';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audiogrāmatas',
      one: '$count audiogrāmata',
      zero: '$count audiogrāmatu',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Dziesmu saraksts';

  @override
  String get itemListPlaceholder => 'Šeit parādīsies preču saraksts';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Dzēst';

  @override
  String get save => 'Saglabāt';

  @override
  String get moreLikeThis => 'Vairāk kā šis';

  @override
  String get castAndCrew => 'Aktieri un komanda';

  @override
  String get collection => 'Kolekcija';

  @override
  String get episodes => 'Epizodes';

  @override
  String get seasons => 'Sezonas';

  @override
  String get chapters => 'Nodaļas';

  @override
  String get features => 'Funkcijas';

  @override
  String get movies => 'Filmas';

  @override
  String get musicVideos => 'Mūzikas video';

  @override
  String get series => 'Seriāli';

  @override
  String get other => 'Cits';

  @override
  String get discography => 'Diskogrāfija';

  @override
  String get similarArtists => 'Līdzīgi mākslinieki';

  @override
  String get tableOfContents => 'Satura rādītājs';

  @override
  String get tracklist => 'Dziesmu saraksts';

  @override
  String discNumber(int number) {
    return 'Disks $number';
  }

  @override
  String get biography => 'Biogrāfija';

  @override
  String get authorDetails => 'Sīkāka informācija par autoru';

  @override
  String get noOverviewAvailable =>
      'Par šo nosaukumu vēl nav pieejams pārskats.';

  @override
  String get noBiographyAvailable => 'Šim autoram nav pieejama biogrāfija.';

  @override
  String get noBooksFound => 'Šim autoram nav atrasta neviena grāmata.';

  @override
  String get unableToLoadAuthorDetails =>
      'Pašlaik nevar ielādēt autora informāciju.';

  @override
  String firstPublished(int year) {
    return 'Pirmo reizi publicēts $year';
  }

  @override
  String published(int year) {
    return 'Publicēts $year';
  }

  @override
  String get publicationDateUnknown => 'Publicēšanas datums nav zināms';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sezonas',
      one: '$count sezona',
      zero: '$count sezonu',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Beidzas $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Vienumi';

  @override
  String get extras => 'Papildmateriāli';

  @override
  String get behindTheScenes => 'Aizkulises';

  @override
  String get deletedScenes => 'Izgrieztās ainas';

  @override
  String get featurettes => 'Sižeti par filmu';

  @override
  String get interviews => 'Intervijas';

  @override
  String get scenes => 'Ainas';

  @override
  String get shorts => 'Īsfilmas';

  @override
  String timeRemaining(String time) {
    return 'Atlicis $time';
  }

  @override
  String endsIn(String time) {
    return 'Beigsies pēc $time';
  }

  @override
  String get view => 'Skatīt';

  @override
  String get resumeReading => 'Atsākt lasīšanu';

  @override
  String get read => 'Lasīt';

  @override
  String resumeFrom(String position) {
    return 'Atsākt no $position';
  }

  @override
  String get startOver => 'Sāciet no jauna';

  @override
  String get restart => 'Restartēt';

  @override
  String get readOffline => 'Lasiet bezsaistē';

  @override
  String get playOffline => 'Spēlējiet bezsaistē';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'Subtitri';

  @override
  String get version => 'Versija';

  @override
  String get cast => 'Apraidīt';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Treileris';

  @override
  String get finished => 'Pabeigts';

  @override
  String get unread => 'Nelasīts';

  @override
  String get favorited => 'Pievienots izlasei';

  @override
  String get favorite => 'Mīļākais';

  @override
  String get playlist => 'Atskaņošanas saraksts';

  @override
  String get downloaded => 'Lejupielādēts';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Lejupielādēt visu';

  @override
  String get download => 'Lejupielādēt';

  @override
  String get deleteDownloaded => 'Dzēst lejupielādēto';

  @override
  String get goToSeries => 'Dodieties uz sēriju';

  @override
  String get editMetadata => 'Rediģēt metadatus';

  @override
  String get less => 'Mazāk';

  @override
  String get more => 'Vairāk';

  @override
  String get deleteItem => 'Dzēst vienumu';

  @override
  String get deletePlaylist => 'Dzēst atskaņošanas sarakstu';

  @override
  String get deletePlaylistMessage =>
      'Vai dzēst šo atskaņošanas sarakstu no servera?';

  @override
  String get deleteItemMessage => 'Vai dzēst šo vienumu no servera?';

  @override
  String get failedToDeletePlaylist =>
      'Neizdevās izdzēst atskaņošanas sarakstu';

  @override
  String get failedToDeleteItem => 'Neizdevās izdzēst vienumu';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Pārdēvēt atskaņošanas sarakstu';

  @override
  String get playlistName => 'Atskaņošanas saraksta nosaukums';

  @override
  String get deleteDownloadedAlbum => 'Dzēst lejupielādēto albumu';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Vai dzēst \"$title\" lejupielādētos ierakstus?';
  }

  @override
  String get downloadedTracksDeleted => 'Lejupielādētie ieraksti ir izdzēsti';

  @override
  String get downloadedTracksDeleteFailed =>
      'Dažus lejupielādētos ierakstus nevarēja izdzēst';

  @override
  String get noTracksLoaded => 'Nav ielādēts neviens ieraksts';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Nav ielādēts neviens $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Notiek $title ($count vienumu) lejupielāde...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Vai tiešām vēlaties dzēst \"$name\" no servera? Šo darbību nevar atsaukt.';
  }

  @override
  String get itemDeleted => 'Vienums izdzēsts';

  @override
  String get noPlayableTrailerFound =>
      'Nav atrasts neviens atskaņojams reklāmkadri.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Neatbalstīts grāmatas formāts: .$extension';
  }

  @override
  String get audioTrack => 'Audio celiņš';

  @override
  String get subtitleTrack => 'Subtitru celiņš';

  @override
  String get none => 'Nav';

  @override
  String get downloadSubtitlesLabel => 'Lejupielādēt subtitrus...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Meklējiet, izmantojot spraudni OpenSubtitles';

  @override
  String get downloadSubtitles => 'Lejupielādēt subtitrus';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Atlasītie subtitri nav derīgi.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Subtitri lejupielādēti un atlasīti: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Subtitri lejupielādēti. Var paiet kāds brīdis, līdz tas tiks parādīts, kamēr Jellyfin atsvaidzinās vienumu.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Nav atrasti attālināti subtitri vaicājumam $language.';
  }

  @override
  String get selectVersion => 'Atlasiet Versija';

  @override
  String versionNumber(int number) {
    return 'Versija $number';
  }

  @override
  String get downloadAllQuality => 'Lejupielādēt visu — kvalitāte';

  @override
  String get downloadQuality => 'Lejupielādes kvalitāte';

  @override
  String get originalFileNoReencoding =>
      'Oriģinālais fails, bez atkārtotas kodēšanas';

  @override
  String get originalFilesNoReencoding =>
      'Oriģinālie faili, bez atkārtotas kodēšanas';

  @override
  String get noEpisodesLoaded => 'Nav ielādēta neviena sērija';

  @override
  String downloadingItem(String name, String quality) {
    return 'Notiek lejupielāde $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Dzēst lejupielādētos failus';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Vai dzēst vietējos failus $typeLabel?\n\nTas atbrīvos vietu krātuvē. Vēlāk varat atkārtoti lejupielādēt.';
  }

  @override
  String get downloadedFilesDeleted => 'Lejupielādētie faili ir izdzēsti';

  @override
  String get failedToDeleteFiles => 'Neizdevās izdzēst failus';

  @override
  String get deleteFiles => 'Dzēst failus';

  @override
  String get director => 'DIREKTORS';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'REŽISORI';

  @override
  String get writer => 'SCENĀRISTS';

  @override
  String get writers => 'SCENĀRISTI';

  @override
  String get studio => 'STUDIJA';

  @override
  String studioMoreCount(int count) {
    return '+$count vairāk';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Epizodes';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Sērija $number';
  }

  @override
  String chapterNumber(int number) {
    return 'nodaļa $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count celiņi',
      one: '$count celiņš',
      zero: '$count celiņu',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodaļas',
      one: '$count nodaļa',
      zero: '$count nodaļu',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Dzimis $date';
  }

  @override
  String died(String date) {
    return 'Miris $date';
  }

  @override
  String age(int age) {
    return 'Vecums $age';
  }

  @override
  String get showLess => 'Rādīt mazāk';

  @override
  String get readMore => 'Lasīt vairāk';

  @override
  String get shuffle => 'Jaukt';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Jaukt visu mūziku';

  @override
  String get carSignInPrompt => 'Pierakstieties Moon TV savā tālrunī';

  @override
  String get carServerUnreachable => 'Nevar sasniegt serveri';

  @override
  String downloadsCount(int count) {
    return '$count lejupielādes';
  }

  @override
  String get perfectMatch => 'Perfekta sakritība';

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
    return 'Lai izmantotu attālo apakšvirsrakstu $action, šim lietotājam ir nepieciešama Jellyfin subtitru pārvaldības atļauja.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Subtitru darbība „$action“ neizdevās: šis vienums netika atrasts.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Tālvadības apakšvirsraksts $action neizdevās: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Subtitru darbība „$action“ pašlaik neizdevās. Mēģiniet vēlreiz pēc brīža.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Neizdevās izveidot $action attālos subtitrus.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'visas lejupielādētās sērijas \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'visas šīs sezonas lejupielādētās sērijas';

  @override
  String get stillWatching => 'Vai joprojām skatāties?';

  @override
  String get unableToLoadTrailerStream => 'Nevar ielādēt reklāmkadru straumi.';

  @override
  String get trailerTimedOut => 'Iekraušanas laikā piekabei iestājās noildze.';

  @override
  String get playbackFailedForTrailer =>
      'Šī reklāmkadru atskaņošana neizdevās.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Bezsaistes atskaņošanas laikā apraide nav pieejama.';

  @override
  String castActionFailed(String label, String error) {
    return '$label darbība neizdevās: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Neizdevās iestatīt apraides skaļumu: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label vadīklas';
  }

  @override
  String get deviceVolume => 'Ierīces skaļums';

  @override
  String get unavailable => 'Nav pieejams';

  @override
  String get syncPosition => 'Sinhronizācijas pozīcija';

  @override
  String stopCast(String label) {
    return 'Apturēt $label';
  }

  @override
  String get queueIsEmpty => 'Rinda ir tukša';

  @override
  String trackNumber(int number) {
    return 'Izsekot $number';
  }

  @override
  String get remotePlayback => 'Attālā atskaņošana';

  @override
  String get castingToGoogleCast => 'Notiek apraide uz Google Cast';

  @override
  String get castingViaAirPlay => 'Apraide, izmantojot AirPlay';

  @override
  String get castingViaDlna => 'Apraide, izmantojot DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekundes';
  }

  @override
  String get longPressToUnlock => 'Turiet nospiestu, lai atbloķētu';

  @override
  String get off => 'Izslēgts';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Automātiski';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mb/s';
  }

  @override
  String get bitrateOverride => 'Bitu pārraides ātruma ignorēšana';

  @override
  String get audioDelay => 'Audio aizkave';

  @override
  String delayMinusMs(int value) {
    return '-$value ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value ms';
  }

  @override
  String get subtitleDelay => 'Subtitru aizkave';

  @override
  String get reset => 'Atiestatīt';

  @override
  String get playbackInformation => 'Atskaņošanas informācija';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Atskaņošana';

  @override
  String get playMethod => 'Spēlēšanas metode';

  @override
  String get directPlay => 'Tiešā atskaņošana';

  @override
  String get transcoding => 'Pārkodēšana';

  @override
  String get transcodeReasons => 'Pārkodēšanas iemesli';

  @override
  String get player => 'Atskaņotājs';

  @override
  String get container => 'Konteiners';

  @override
  String get bitrate => 'Bitu pārraides ātrums';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Izšķirtspēja';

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
  String get codec => 'Kodeks';

  @override
  String get videoBitrate => 'Video bitu pārraides ātrums';

  @override
  String get track => 'Celiņš';

  @override
  String get channels => 'Kanāli';

  @override
  String get audioBitrate => 'Audio bitu pārraides ātrums';

  @override
  String get sampleRate => 'Izlases ātrums';

  @override
  String get format => 'Formāts';

  @override
  String get type => 'Tips';

  @override
  String get external => 'Ārējais';

  @override
  String get embedded => 'Iegults';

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
    return '$protocol sesijas kļūda';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Neizdevās ielādēt grāmatas informāciju: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB renderēšana lietotnē vēl nav pieejama šajā platformā.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Šo formātu (.$extension) vēl nevar renderēt lietotnē.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Iegultā dokumentu renderēšana šajā platformā nav pieejama.';

  @override
  String get couldNotOpenExternalViewer => 'Nevarēja atvērt ārējo skatītāju.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Neizdevās atvērt lietotnes lasītāju: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Grāmatzīme jau ir saglabāta $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Pievienota grāmatzīme: $label';
  }

  @override
  String get noBookmarksYet =>
      'Vēl nav nevienas grāmatzīmes.\nLasīšanas laikā pieskarieties grāmatzīmes ikonai, lai saglabātu savu pozīciju.';

  @override
  String get noTableOfContentsAvailable => 'Nav pieejams satura rādītājs';

  @override
  String pageLabel(int number) {
    return 'Lapa $number';
  }

  @override
  String get position => 'Pozīcija';

  @override
  String get bookReader => 'Grāmatu lasītājs';

  @override
  String formatExtension(String extension) {
    return 'Formāts: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% lasīts';
  }

  @override
  String get updating => 'Notiek atjaunināšana...';

  @override
  String get markUnread => 'Atzīmēt kā nelasītu';

  @override
  String get markAsRead => 'Atzīmēt kā lasītu';

  @override
  String get reloadReader => 'Pārlādēt lasītāju';

  @override
  String get noPagesFound => 'Nav atrasta neviena lapa.';

  @override
  String get failedToDecodePageImage => 'Neizdevās atšifrēt lapas attēlu.';

  @override
  String resetZoom(String zoom) {
    return 'Atiestatīt tālummaiņu (${zoom}x)';
  }

  @override
  String get singlePage => 'Viena lapa';

  @override
  String get twoPageSpread => 'Divu lappušu izkliede';

  @override
  String get addBookmark => 'Pievienot grāmatzīmi';

  @override
  String get bookmarksEllipsis => 'Grāmatzīmes...';

  @override
  String get markedAsRead => 'Atzīmēts kā izlasīts';

  @override
  String get markedAsUnread => 'Atzīmēts kā nelasīts';

  @override
  String failedToUpdateReadState(String error) {
    return 'Neizdevās atjaunināt lasīšanas stāvokli: $error';
  }

  @override
  String get themeSystem => 'Tēma: Sistēma';

  @override
  String get themeLight => 'Tēma: Gaisma';

  @override
  String get themeDark => 'Tēma: Tumšs';

  @override
  String get themeSepia => 'Tēma: Sēpija';

  @override
  String get invertColorsFixedLayout => 'Invertēt krāsas (fiksēts izkārtojums)';

  @override
  String get invertColorsPdf => 'Invertēt krāsas (PDF)';

  @override
  String get preparingInAppReader =>
      'Notiek lietotnes lasītāja sagatavošana...';

  @override
  String get pdfDataNotAvailable => 'PDF dati nav pieejami.';

  @override
  String get readerFallbackModeActive => 'Aktīvs lasītāja atkāpšanās režīms';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Šī platforma nevar mitināt iegulto dokumentu programmu $extension failiem.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Izmantojiet Reload Reader pēc pārslēgšanās uz atbalstītu platformas mērķi (Android, iOS, macOS).';

  @override
  String get openExternally => 'Atvērt ārēji';

  @override
  String get noEpubChaptersFound => 'Nav atrasta neviena EPUB nodaļa.';

  @override
  String get readerNotReady => 'Lasītājs nav gatavs.';

  @override
  String get seriesRecordings => 'Sērijas ieraksti';

  @override
  String get now => 'Tagad';

  @override
  String get sports => 'Sports';

  @override
  String get news => 'Jaunumi';

  @override
  String get kids => 'Bērni';

  @override
  String get premiere => 'Pirmizrāde';

  @override
  String get guideTimeline => 'Ceļvedis laika skala';

  @override
  String failedToLoadGuide(String error) {
    return 'Neizdevās ielādēt rokasgrāmatu: $error';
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
  String get noChannelsFound => 'Nav atrasts neviens kanāls';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'TIEŠRAIDĒ';

  @override
  String guideNextProgram(String time, String title) {
    return 'Nākamā: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'Atlicis $minutes min';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'Atlicis $hours h';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'Atlicis $hours h $minutes min';
  }

  @override
  String get movie => 'Filma';

  @override
  String get removedFromFavoriteChannels =>
      'Noņemts no iecienītākajiem kanāliem';

  @override
  String get addedToFavoriteChannels => 'Pievienots iecienītākajiem kanāliem';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Neizdevās atjaunināt iecienītāko kanālu';

  @override
  String get unfavoriteChannel => 'Neiecienīts kanāls';

  @override
  String get favoriteChannel => 'Mīļākais kanāls';

  @override
  String get record => 'Ierakstīt';

  @override
  String get cancelRecordingAction => 'Atcelt ierakstīšanu';

  @override
  String get programSetToRecord => 'Programma iestatīta ierakstīšanai';

  @override
  String get recordingCancelled => 'Ieraksts atcelts';

  @override
  String get unableToCreateRecording => 'Nevar izveidot ierakstu';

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
  String get watch => 'Skatīties';

  @override
  String get close => 'Aizvērt';

  @override
  String failedToPlayChannel(String name) {
    return 'Neizdevās atskaņot $name';
  }

  @override
  String get failedToLoadRecordings => 'Neizdevās ielādēt ierakstus';

  @override
  String get scheduledInNext24Hours => 'Plānots nākamo 24 stundu laikā';

  @override
  String get recentRecordings => 'Jaunākie ieraksti';

  @override
  String get tvSeries => 'TV seriāls';

  @override
  String get failedToLoadSchedule => 'Neizdevās ielādēt grafiku';

  @override
  String get noScheduledRecordings => 'Nav ieplānotu ierakstu';

  @override
  String get cancelRecording => 'Vai atcelt ierakstīšanu?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Vai atcelt ieplānoto \"$name\" ierakstīšanu?';
  }

  @override
  String get no => 'Nē';

  @override
  String get yesCancel => 'Jā, Atcelt';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Neizdevās atcelt ierakstīšanu';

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
      'Neizdevās ielādēt sērijas ierakstus';

  @override
  String get noSeriesRecordings => 'Nav sēriju ierakstu';

  @override
  String get cancelSeriesRecording => 'Atcelt sērijas ierakstīšanu';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Vai atcelt sērijas ierakstīšanu?';

  @override
  String stopRecordingName(String name) {
    return 'Vai pārtraukt ierakstīšanu \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Neizdevās atcelt sērijas ierakstīšanu';

  @override
  String get searchThisLibrary => 'Meklēt šajā bibliotēkā...';

  @override
  String get searchEllipsis => 'Meklēt...';

  @override
  String noResultsForQuery(String query) {
    return 'Nav rezultātu vaicājumam \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Meklēšana neizdevās: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => '„Atklājiet“ konta veids';

  @override
  String get jellyfinAccount => 'Servera konts';

  @override
  String get localAccount => 'Vietējais';

  @override
  String get savedMedia => 'Saglabātie multivides līdzekļi';

  @override
  String get tvShows => 'TV šovi';

  @override
  String get music => 'Mūzika';

  @override
  String get musicAlbums => 'Mūzikas albumi';

  @override
  String get noMediaInFilter => 'Šajā filtrā nav multivides';

  @override
  String get noDownloadedMediaYet => 'Vēl nav lejupielādēta multivide';

  @override
  String get browseLibrary => 'Pārlūkot bibliotēku';

  @override
  String get deleteDownload => 'Dzēst lejupielādi';

  @override
  String removeItemAndFiles(String name) {
    return 'Vai noņemt \"$name\" un tā failus?';
  }

  @override
  String tracksCount(int count) {
    return '$count dziesmas';
  }

  @override
  String get album => 'Albums';

  @override
  String get playAlbum => 'Atskaņot albumu';

  @override
  String failedToLoadAlbum(String error) {
    return 'Neizdevās ielādēt albumu: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name nav atrasts neviens lejupielādēts ieraksts.';
  }

  @override
  String get season => 'Sezona';

  @override
  String get errorLoadingEpisodes => 'Ielādējot sērijas, radās kļūda';

  @override
  String get noDownloadedEpisodes => 'Nav lejupielādētu sēriju';

  @override
  String get deleteEpisode => 'Dzēst sēriju';

  @override
  String removeName(String name) {
    return 'Vai noņemt \"$name\"?';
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
    return 'Sērija $number';
  }

  @override
  String get seriesNotFound => 'Sērija nav atrasta';

  @override
  String get errorLoadingSeries => 'Ielādējot sēriju, radās kļūda';

  @override
  String get downloadedEpisodes => 'Lejupielādētās sērijas';

  @override
  String seasonNumber(int number) {
    return 'Sezona $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Īpašie piedāvājumi';

  @override
  String get deleteSeason => 'Dzēst sezonu';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Vai dzēst visas lejupielādētās sērijas $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizodes',
      one: '$count epizode',
      zero: '$count epizožu',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Krātuves pārvaldība';

  @override
  String get storageBreakdown => 'Krātuves sadalījums';

  @override
  String get downloadedItems => 'Lejupielādētie vienumi';

  @override
  String get deleteAllDownloads => 'Dzēst visas lejupielādes';

  @override
  String get deleteAllDownloadsWarning =>
      'Tādējādi tiks noņemti visi lejupielādētie multivides faili, un darbību nevarēs atsaukt.';

  @override
  String get deleteAll => 'Dzēst visu';

  @override
  String get deleteSelected => 'Dzēst atlasītos';

  @override
  String deleteSelectedCount(int count) {
    return 'Vai dzēst $count lejupielādētos vienumus?';
  }

  @override
  String get musicAndAudiobooks => 'Mūzika un audiogrāmatas';

  @override
  String get images => 'Attēli';

  @override
  String get database => 'Datu bāze';

  @override
  String ofStorageLimit(String limit) {
    return 'no $limit ierobežojuma';
  }

  @override
  String get settings => 'Iestatījumi';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Autentifikācija';

  @override
  String get autoLoginServerManagement =>
      'Automātiska pieteikšanās, servera pārvaldība';

  @override
  String get pinCode => 'PIN kods';

  @override
  String get setUpPinCodeProtection => 'Iestatiet PIN koda aizsardzību';

  @override
  String get parentalControls => 'Vecāku kontrole';

  @override
  String get contentRatingRestrictions => 'Satura vērtējuma ierobežojumi';

  @override
  String get bitRateResolutionBehavior =>
      'Bitu pārraides ātrums, izšķirtspēja, uzvedība';

  @override
  String get languageSizeAppearance => 'Valoda, izmērs, izskats';

  @override
  String get qualityStorage => 'Kvalitāte, uzglabāšana';

  @override
  String get serverSyncAndPluginStatus =>
      'Servera sinhronizācija un spraudņa statuss';

  @override
  String get mediaRequestIntegration => 'Multivides pieprasījumu integrācija';

  @override
  String get switchServer => 'Pārslēgt serveri';

  @override
  String get signOut => 'Izrakstīties';

  @override
  String get versionLicenses => 'Versija, licences';

  @override
  String get account => 'Konts';

  @override
  String get signInAndSecurity => 'Pierakstīšanās un drošība';

  @override
  String get administration => 'Administrācija';

  @override
  String get serverSettingsUsersLibraries =>
      'Servera iestatījumi, lietotāji, bibliotēkas';

  @override
  String get customization => 'Pielāgošana';

  @override
  String get themeAndLayout => 'Tēma un izkārtojums';

  @override
  String get videoAndSubtitles => 'Video un subtitri';

  @override
  String get integrations => 'Integrācijas';

  @override
  String get pluginAndRequests => 'Spraudnis un pieprasījumi';

  @override
  String get customizeAccountPlaybackInterface =>
      'Pielāgojiet konta, atskaņošanas un saskarnes darbību';

  @override
  String optionsCount(int count) {
    return '$count opcijas';
  }

  @override
  String get themeAndAppearance => 'Tēma un izskats';

  @override
  String get focusBorderColor => 'Fokusa apmales krāsa';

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
  String get watchedIndicators => 'Noskatītie rādītāji';

  @override
  String get always => 'Vienmēr';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Paslēpt neskatītos';

  @override
  String get episodesOnly => 'Tikai epizodes';

  @override
  String get never => 'Nekad';

  @override
  String get focusExpansionAnimation => 'Fokusa paplašināšanas animācija';

  @override
  String get desktopUiScale => 'Darbvirsmas lietotāja interfeisa mērogs';

  @override
  String get scaleFocusedCards =>
      'Mērogojiet fokusētas vai kursora kārtis un flīzes';

  @override
  String get backgroundBackdrops => 'Fona foni';

  @override
  String get showBackdropImages => 'Rādīt fona kolāžas attēlus aiz satura';

  @override
  String get seriesThumbnails => 'Sērijas sīktēli';

  @override
  String get seriesThumbnailsDescription =>
      'Tikai epizodes: izmantojiet sērijas mākslas darbus, kas atbilst katram rindu attēla veidam';

  @override
  String get homeRowInfoOverlay => 'Sākuma rindas informācijas pārklājums';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Rādīt nosaukumu un metadatus, pārlūkojot sākuma rindas';

  @override
  String get clockDisplay => 'Pulksteņa displejs';

  @override
  String get inMenus => 'Izvēlnēs';

  @override
  String get inVideo => 'Videoklipā';

  @override
  String get seasonalEffects => 'Sezonas efekti';

  @override
  String get seasonalEffectsDescription =>
      'Vizuālie efekti un sezonas dekorācijas';

  @override
  String get snow => 'Sniegs';

  @override
  String get fireworks => 'Uguņošana';

  @override
  String get confetti => 'Konfeti';

  @override
  String get fallingLeaves => 'Krītošās lapas';

  @override
  String get themeMusic => 'Tēma Mūzika';

  @override
  String get playThemeMusicOnDetailPages =>
      'Atskaņojiet motīvu mūziku detalizētās informācijas lapās';

  @override
  String get themeMusicVolume => 'Tēma Mūzikas apjoms';

  @override
  String get themeMusicSettingsSubtitle =>
      'Detaļu lapas, sākuma ekrāna rindas un skaļums';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Motīvā mūzika sākuma rindās';

  @override
  String get playWhenBrowsingHomeScreen => 'Atskaņot, pārlūkojot sākuma ekrānu';

  @override
  String get loopThemeMusic => 'Atkārtot tēmas mūziku';

  @override
  String get loopThemeMusicSubtitle =>
      'Atkārtot celiņu, nevis atskaņot to vienu reizi';

  @override
  String get detailsBackgroundBlur => 'Sīkāka informācija Fona aizmiglojums';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '$value px';
  }

  @override
  String get browsingBackgroundBlur => 'Pārlūkošanas fona aizmiglojums';

  @override
  String get maxStreamingBitrate =>
      'Maksimālais straumēšanas bitu pārraides ātrums';

  @override
  String get maxResolution => 'Maksimālā izšķirtspēja';

  @override
  String get playerZoomMode => 'Spēlētāja tālummaiņas režīms';

  @override
  String get settingsScrollWheelAction => 'Peles ritenītis';

  @override
  String get settingsScrollWheelActionDescription =>
      'Izvēlieties, ko atskaņošanas laikā dara peles ritenīša ritināšana virs video.';

  @override
  String get scrollWheelActionOff => 'Izslēgts';

  @override
  String get scrollWheelActionSeek => 'Pārtīt (uz priekšu / atpakaļ)';

  @override
  String get scrollWheelActionVolume => 'Skaļums';

  @override
  String get playerTooltipVolume => 'Skaļums';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Automātiskā apgriešana';

  @override
  String get stretch => 'Izstiepties';

  @override
  String get refreshRateSwitching => 'Atsvaidzes intensitātes pārslēgšana';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Mērogs televizorā';

  @override
  String get scaleOnDevice => 'Mērogs ierīcē';

  @override
  String get trickPlay => 'Triku spēle';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Rādīt priekšskatījuma sīktēlus, kad meklējat';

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
  String get showDescriptionOnPause => 'Rādīt aprakstu pauzē';

  @override
  String get dimVideoShowOverview =>
      'Aptumšot video un rādīt kopsavilkuma tekstu, kamēr tas ir apturēts';

  @override
  String get osdLockButton => 'OSD bloķēšanas poga';

  @override
  String get osdLockButtonDescription =>
      'Rādīt bloķēšanas pogu, kas bloķē skāriena ievadi, līdz tiek ilgi nospiesta';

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
  String get audioBehavior => 'Audio uzvedība';

  @override
  String get directStream => 'Tiešā straume';

  @override
  String get downmixToStereo => 'Samaisa uz stereo';

  @override
  String get defaultAudioLanguage => 'Noklusējuma audio valoda';

  @override
  String get fallbackAudioLanguage => 'Rezerves audio valoda';

  @override
  String get preferDefaultAudioTrack => 'Priekšroka noklusējuma audio celiņam';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Dot priekšroku oriģinālajam audio celiņam, nevis lokalizētam dublējumam.';

  @override
  String get preferAudioDescription => 'Priekšroka audioaprakstu celiņiem';

  @override
  String get preferAudioDescriptionDescription =>
      'Dot priekšroku audioaprakstu celiņiem, nevis parastajiem celiņiem.';

  @override
  String get transcodingAudio => 'Pārkodēšana (audio)';

  @override
  String get directStreamRemux => 'Tiešā straume (Remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Pārkodēšana (bitu pārraides ātrums vai izšķirtspēja)';

  @override
  String get transcodingVideoAndAudio => 'Pārkodēšana (video un audio)';

  @override
  String get transcodingVideo => 'Pārkodēšana (video)';

  @override
  String get autoServerDefault => 'Automātiski (servera noklusējums)';

  @override
  String get english => 'angļu valoda';

  @override
  String get spanish => 'spāņu valoda';

  @override
  String get french => 'franču valoda';

  @override
  String get german => 'vācu';

  @override
  String get italian => 'itāļu valoda';

  @override
  String get portuguese => 'portugāļu';

  @override
  String get japanese => 'japāņi';

  @override
  String get korean => 'korejiešu';

  @override
  String get chinese => 'ķīniešu';

  @override
  String get russian => 'krievu valoda';

  @override
  String get arabic => 'arābu';

  @override
  String get hindi => 'hindi';

  @override
  String get dutch => 'holandiešu valoda';

  @override
  String get swedish => 'zviedru';

  @override
  String get norwegian => 'norvēģu';

  @override
  String get danish => 'dāņu';

  @override
  String get finnish => 'somu';

  @override
  String get polish => 'poļu';

  @override
  String get ac3Passthrough => 'AC3 caurlaide';

  @override
  String get dtsPassthrough => 'DTS caurlaide';

  @override
  String get trueHdSupport => 'TrueHD atbalsts';

  @override
  String get enableDtsPassthrough =>
      'Bitu plūsmas DTS audio tikai AVR; nepieciešams uztvērēja atbalsts un DTS avota celiņš';

  @override
  String get settingsAudioFallbackCodec => 'Audio atkāpšanās kodeks';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Izvēlieties formātu, uz kuru pārkodēt daudzkanālu audio, ja avota straumi nevar atskaņot tieši vai pārraidīt bez izmaiņām.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Automātiska noteikšana\n(ieteicams)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(noklusējums)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(tikai stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(efektīvs)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(bez zudumiem)';

  @override
  String get settingsMaxAudioChannels => 'Maksimālais audio kanālu skaits';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Norādiet savas audio sistēmas maksimālo kanālu skaitu. Saturs ar vairāk kanāliem tiek samiksēts vai konvertēts, lai ietilptu.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Automātiska noteikšana\n(aparatūras noklusējums)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 telpiskā skaņa';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 kvadrofoniskā';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 telpiskā skaņa';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 telpiskā skaņa';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 telpiskā skaņa';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 telpiskā skaņa';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (papildu)';

  @override
  String get settingsAudioCodecPassthrough => 'Kodeku caurlaide';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Iespējojiet tikai tos formātus, kurus atbalsta jūsu AVR vai HDMI izlietne.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 caurlaide';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core caurlaide';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA caurlaide';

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
  String get settingsAudioTrueHdPassthrough => 'TrueHD caurlaide';

  @override
  String get settingsDetectedAudioCapabilities => 'Atklātas audio iespējas';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Vēl nav pieejams izpildlaika iespēju momentuzņēmums.';

  @override
  String get settingsAudioRouteLabel => 'Maršruts';

  @override
  String get settingsAudioDecodeLabel => 'Atšifrēt';

  @override
  String get settingsAudioPassthroughLabel => 'Caurlaide';

  @override
  String get settingsAudioHdRoute => 'HD audio maršruts';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Skaļrunis';

  @override
  String get settingsAudioRouteHeadphones => 'Austiņas';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kan. PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Diagnostika';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Video līmenis';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Video diapazons';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Subtitru kodeks';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Atļautie audio kodeki';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'HLS MPEG-TS audio kodeki';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'HLS fMP4 audio kodeki';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'audio-spdif caurlaide';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute =>
      'Aktīvais audio maršruts';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Maršruta HD audio atbalsts';

  @override
  String get nightMode => 'Nakts režīms';

  @override
  String get compressDynamicRange => 'Saspiest dinamisko diapazonu';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'Uzlabots mpv';

  @override
  String get enableCustomMpvConf => 'Iespējot pielāgoto mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Pirms atskaņošanas sākuma lietojiet lietotāja norādītu mpv.conf';

  @override
  String get unsafeAdvancedMpvOptions => 'Nedrošas papildu mpv opcijas';

  @override
  String get unsafeMpvOptionsDescription =>
      'Atļaut plašāku mpv opciju kopu. Var traucēt atskaņošanas darbību.';

  @override
  String get hardwareDecoding => 'Aparatūras dekodēšana';

  @override
  String get hardwareDecodingSubtitle =>
      'Var uzlabot veiktspēju, taču dažās ierīcēs var rasties atskaņošanas problēmas.';

  @override
  String get nextUpAndQueuing => 'Nākamais augšā un rindā';

  @override
  String get nextUpDisplay => 'Nākamais displejs';

  @override
  String get extended => 'Pagarināts';

  @override
  String get minimal => 'Minimāli';

  @override
  String get nextUpTimeout => 'Nākamais Up Timeout';

  @override
  String secondsValue(int value) {
    return '$value s';
  }

  @override
  String get mediaQueuing => 'Multivides rinda';

  @override
  String get autoQueueNextEpisodes => 'Automātiski iestatīt nākamās sērijas';

  @override
  String get stillWatchingPrompt => 'Joprojām skatos uzvedni';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Pēc $episodes epizodēm / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Atsākt un izlaist';

  @override
  String get resumeRewind => 'Atsākt attīšanu';

  @override
  String get unpauseRewind => 'Attīt atpakaļ';

  @override
  String get fiveSeconds => '5 sekundes';

  @override
  String get tenSeconds => '10 sekundes';

  @override
  String get fifteenSeconds => '15 sekundes';

  @override
  String get thirtySeconds => '30 sekundes';

  @override
  String get skipBackLength => 'Izlaist atpakaļ garumu';

  @override
  String get skipForwardLength => 'Izlaist garumu uz priekšu';

  @override
  String get customMpvConfPath => 'Pielāgots mpv.conf ceļš';

  @override
  String get notSetMpvConf =>
      'Nav iestatīts. Moon TV izmēģinās noklusējuma mpv.conf lietotņu/datu mapēs.';

  @override
  String get selectMpvConf => 'Atlasiet mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Stila iestatījumi (izmērs, krāsa, nobīde) attiecas uz teksta subtitriem (SRT, VTT, TTML). ASS/SSA subtitriem tiek izmantots savs iegultais stils, ja vien nav izslēgta ASS/SSA tiešā atskaņošana. Bitkartes subtitrus (PGS, DVB, VobSub) nevar pārveidot.';

  @override
  String get defaultSubtitleLanguage => 'Noklusējuma subtitru valoda';

  @override
  String get defaultToNoSubtitles => 'Pēc noklusējuma nav subtitru';

  @override
  String get turnOffSubtitlesByDefault =>
      'Pēc noklusējuma izslēdziet subtitrus';

  @override
  String get subtitleSize => 'Subtitru lielums';

  @override
  String get textFillColor => 'Teksta aizpildījuma krāsa';

  @override
  String get backgroundColor => 'Fona krāsa';

  @override
  String get textStrokeColor => 'Teksta gājiena krāsa';

  @override
  String get subtitleCustomization => 'Subtitru pielāgošana';

  @override
  String get subtitleCustomizationDescription => 'Pielāgojiet subtitru izskatu';

  @override
  String get subtitleMode => 'Subtitru režīms';

  @override
  String get subtitleModeFlagged => 'Atzīmētie';

  @override
  String get subtitleModeAlways => 'Vienmēr';

  @override
  String get subtitleModeForeign => 'Svešvaloda';

  @override
  String get subtitleModeForced => 'Piespiedu';

  @override
  String get subtitleModeFlaggedDescription =>
      'Atskaņo celiņus, kas multivides faila metadatos atzīmēti kā „default“ vai „forced“.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Automātiski ielādē un rāda subtitrus katru reizi, kad sākas video.';

  @override
  String get subtitleModeForeignDescription =>
      'Automātiski ieslēdz subtitrus, ja noklusējuma audio celiņš ir svešvalodā.';

  @override
  String get subtitleModeForcedDescription =>
      'Ielādē tikai subtitrus, kas nepārprotami atzīmēti ar „forced“ metadatu karodziņu.';

  @override
  String get subtitleModeNoneDescription =>
      'Pilnībā atspējo automātisku subtitru ielādi.';

  @override
  String get fallbackSubtitleLanguage => 'Rezerves subtitru valoda';

  @override
  String get subtitleStream => 'Subtitru straume';

  @override
  String get subtitlePreviewText => 'Ātrā brūnā lapsa lec pāri slinkajam sunim';

  @override
  String get verticalOffset => 'Vertikālā nobīde';

  @override
  String get pgsDirectPlay => 'PGS tiešā spēle';

  @override
  String get directPlayPgsSubtitles => 'Tiešā atskaņošana PGS subtitriem';

  @override
  String get assSsaDirectPlay => 'ASS/SSA tiešā atskaņošana';

  @override
  String get directPlayAssSsaSubtitles =>
      'Tiešā atskaņošana ASS/SSA subtitriem';

  @override
  String get white => 'Balts';

  @override
  String get black => 'Melns';

  @override
  String get yellow => 'Dzeltens';

  @override
  String get green => 'Zaļš';

  @override
  String get cyan => 'Ciāna';

  @override
  String get red => 'Sarkans';

  @override
  String get transparent => 'Caurspīdīgs';

  @override
  String get semiTransparentBlack => 'Daļēji caurspīdīgs melns';

  @override
  String get global => 'Globāli';

  @override
  String get desktop => 'Darbvirsma';

  @override
  String get mobile => 'Mobilais';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Ielādēti $profile profila iestatījumi.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Neizdevās ielādēt $profile profila iestatījumus.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Vietējie iestatījumi sinhronizēti ar $profile profilu.';
  }

  @override
  String get customizationProfile => 'Pielāgošanas profils';

  @override
  String get customizationProfileDescription =>
      'Izvēlieties profilu, ko ielādēt, rediģēt un sinhronizēt. Globālais ir spēkā visur, ja vien ierīces profils to neaizstāda. Zaļais punkts apzīmē jūsu pašreizējo ierīces profilu.';

  @override
  String get loadProfile => 'Ielādēt profilu';

  @override
  String get syncing => 'Sinhronizē...';

  @override
  String get syncToProfile => 'Sinhronizēt ar profilu';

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
  String get profileSyncHidden => 'Profila sinhronizācija ir paslēpta';

  @override
  String get enablePluginSyncDescription =>
      'Iespējojiet servera spraudņa sinhronizāciju spraudņa iestatījumos, lai šeit rādītu profila vadīklas.';

  @override
  String get quality => 'Kvalitāte';

  @override
  String get defaultDownloadQuality => 'Noklusējuma lejupielādes kvalitāte';

  @override
  String get network => 'Tīkls';

  @override
  String get wifiOnlyDownloads => 'Tikai WiFi lejupielādes';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Rādīt lejupielādes serverī';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Ļaut servera administratoram redzēt jūsu pārkodētās lejupielādes vadības panelī';

  @override
  String get onlyDownloadOnWifi =>
      'Lejupielādējiet tikai tad, kad ir izveidots savienojums ar WiFi';

  @override
  String get storage => 'Uzglabāšana';

  @override
  String get storageUsed => 'Uzglabāšana Lietota';

  @override
  String get manage => 'Pārvaldīt';

  @override
  String get calculating => 'Notiek aprēķināšana...';

  @override
  String get downloadLocation => 'Lejupielādes atrašanās vieta';

  @override
  String get defaultLabel => 'Noklusējums';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Saglabāt mapē Lejupielādes';

  @override
  String get downloadsVisibleToOtherApps =>
      'Lejupielādes/MoonTV, redzams citām lietotnēm';

  @override
  String get dangerZone => 'Bīstamā zona';

  @override
  String get clearAllDownloads => 'Notīrīt visas lejupielādes';

  @override
  String get original => 'Oriģināls';

  @override
  String get changeDownloadLocation => 'Mainiet lejupielādes vietu';

  @override
  String get changeDownloadLocationDescription =>
      'Jaunās lejupielādes tiks saglabātas atlasītajā mapē. Esošās lejupielādes paliks to pašreizējā atrašanās vietā, un tās var pārvaldīt krātuves iestatījumos.';

  @override
  String get confirm => 'Apstiprināt';

  @override
  String get cannotWriteToFolder =>
      'Nevar rakstīt atlasītajā mapē. Lūdzu, izvēlieties citu atrašanās vietu vai piešķiriet krātuves atļaujas.';

  @override
  String get saveToDownloadsFolderQuestion => 'Vai saglabāt mapē Lejupielādes?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Lejupielādētie multivide tiks saglabāti jūsu ierīces mapē Lejupielādes/MoonTV. Šie faili būs redzami citām lietotnēm, piemēram, jūsu galerijai vai mūzikas atskaņotājam.\n\nEsošās lejupielādes paliks to pašreizējā atrašanās vietā.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Iespējot';

  @override
  String get clearAllDownloadsWarning =>
      'Tādējādi tiks dzēsti visi lejupielādētie multivides līdzekļi, un darbību nevarēs atsaukt.';

  @override
  String get clearAll => 'Notīrīt visu';

  @override
  String get navigationStyle => 'Navigācijas stils';

  @override
  String get topBar => 'Augšējā josla';

  @override
  String get leftSidebar => 'Kreisā sānjosla';

  @override
  String get showShuffleButton => 'Rādīt jaukšanas pogu';

  @override
  String get showGenresButton => 'Poga Rādīt žanrus';

  @override
  String get showFavoritesButton => 'Rādīt pogu Izlase';

  @override
  String get showLibrariesInToolbar => 'Rādīt bibliotēkas rīkjoslā';

  @override
  String get navbarAlwaysExpanded =>
      'Vienmēr rādīt navigācijas joslas nosaukumus';

  @override
  String get showSeerrButton => 'Rādīt „Atklājiet“ pogu';

  @override
  String get navbarOpacity => 'Navigācijas joslas necaurredzamība';

  @override
  String get navbarColor => 'Navigbar Krāsa';

  @override
  String get gray => 'Pelēks';

  @override
  String get darkBlue => 'Tumši zils';

  @override
  String get purple => 'Violeta';

  @override
  String get teal => 'Zilganzaļa';

  @override
  String get navy => 'Tumši zila';

  @override
  String get charcoal => 'Ogles';

  @override
  String get brown => 'Brūns';

  @override
  String get darkRed => 'Tumši Sarkans';

  @override
  String get darkGreen => 'Tumši zaļš';

  @override
  String get slate => 'Šīferis';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Bibliotēkas displejs';

  @override
  String get posterSize => 'Plakāta izmērs';

  @override
  String get extraLarge => 'Īpaši liels';

  @override
  String get imageType => 'Attēla veids';

  @override
  String get posterLabel => 'Plakāts';

  @override
  String get thumbnailLabel => 'Sīktēls';

  @override
  String get bannerLabel => 'Reklāmkarogs';

  @override
  String get overridePerLibrarySettings =>
      'Ignorēt katras bibliotēkas iestatījumus';

  @override
  String get applyImageTypeToAllLibraries =>
      'Lietojiet attēla veidu visām bibliotēkām';

  @override
  String get multiServerLibraries => 'Vairāku serveru bibliotēkas';

  @override
  String get showLibrariesFromAllServers =>
      'Rādīt bibliotēkas no visiem pievienotajiem serveriem';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Iespējot mapju skatu';

  @override
  String get showFolderBrowsingOption => 'Rādīt mapju pārlūkošanas opciju';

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
  String get groupItemsIntoCollections => 'Grupēt vienumus kolekcijās';

  @override
  String get hideCollectionAssociatedItems =>
      'Pārlūkojot bibliotēkas, slēpt ar kolekcijām saistītos bibliotēkas vienumus';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Paziņojums par bibliotēkas grupēšanu';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Lai izmantotu šo iestatījumu, serverī bibliotēkas attēlošanas iestatījumos iespējojiet bibliotēkas opciju „Grupēt filmas kolekcijās“ un/vai „Grupēt seriālus kolekcijās“.';

  @override
  String get libraryVisibility => 'Bibliotēkas redzamība';

  @override
  String get libraryVisibilityDescription =>
      'Pārslēgt mājas lapas redzamību katrai bibliotēkai. Restartējiet Moon TV, lai izmaiņas stātos spēkā.';

  @override
  String get showInNavigation => 'Rādīt navigācijā';

  @override
  String get showInLatestMedia => 'Rādīt jaunākajos medijos';

  @override
  String get sourceLibraries => 'Avotu bibliotēkas';

  @override
  String get unknown => 'Nezināms';

  @override
  String get sourceCollections => 'Avotu kolekcijas';

  @override
  String get excludedGenres => 'Izslēgtie žanri';

  @override
  String get selectAll => 'Atlasiet visu';

  @override
  String itemsSelected(int count) {
    return '$count atlasīts';
  }

  @override
  String get mediaBar => 'Multivides josla';

  @override
  String get mediaSources => 'Multivides avoti';

  @override
  String get behavior => 'Uzvedība';

  @override
  String get seconds => 'sekundes';

  @override
  String get localPreviews => 'Vietējie priekšskatījumi';

  @override
  String get localPreviewsDescription =>
      'Konfigurējiet reklāmkadrus, multivides un audio priekšskatījumus.';

  @override
  String get mediaBarMode => 'Multivides joslas stils';

  @override
  String get mediaBarModeDescription =>
      'Izvēlieties starp dažādiem multivides joslas stiliem vai izslēdziet multivides joslu';

  @override
  String get mediaBarModeMoonfin => 'Klasiskais';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Izslēgts';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Iespējot multivides joslu';

  @override
  String get showFeaturedContentSlideshow =>
      'Rādīt piedāvātā satura slaidrādi sākumlapā';

  @override
  String get contentType => 'Satura veids';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Filmas un TV šovi';

  @override
  String get moviesOnly => 'Tikai filmas';

  @override
  String get tvShowsOnly => 'Tikai TV pārraides';

  @override
  String get itemCount => 'Preču skaits';

  @override
  String get noneSelected => 'Nav atlasīts neviens';

  @override
  String get noneExcluded => 'Neviens nav izslēgts';

  @override
  String get autoAdvance => 'Automātiskā pāreja';

  @override
  String get autoAdvanceSlides => 'Automātiski pāriet uz nākamo slaidu';

  @override
  String get autoAdvanceInterval => 'Automātiskās pārejas intervāls';

  @override
  String get trailerPreview => 'Reklāmkadru priekšskatījums';

  @override
  String get autoPlayTrailers =>
      'Automātiski atskaņojiet reklāmkadrus multivides joslā pēc 3 sekundēm';

  @override
  String get trailerAudio => 'Treilera audio';

  @override
  String get enableTrailerAudio => 'Iespējot treileru audio multivides joslā';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'Sērijas priekšskatījums';

  @override
  String get mediaPreview => 'Multivides priekšskatījums';

  @override
  String get episodePreviewDescription =>
      'Atskaņojiet 30 sekunžu iekļautu priekšskatījumu fokusētās, kursoru novietotās vai ilgi nospiestās kartēs';

  @override
  String get mediaPreviewDescription =>
      'Atskaņojiet 30 sekunžu iekļauto priekšskatījumu fokusētās, kursoru novietotās vai ilgi nospiestās kartēs';

  @override
  String get previewAudio => 'Audio priekšskatījums';

  @override
  String get enablePreviewAudio =>
      'Iespējot audio reklāmkadru un sēriju priekšskatījumiem';

  @override
  String get latestMedia => 'Jaunākie mediji';

  @override
  String get recentlyReleased => 'Nesen Izlaists';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Mani mediji';

  @override
  String get myMediaSmall => 'Mani multivide (mazi)';

  @override
  String get continueWatching => 'Turpināt skatīties';

  @override
  String get resumeAudio => 'Atsākt audio';

  @override
  String get resumeBooks => 'Atsākt grāmatas';

  @override
  String get activeRecordings => 'Aktīvie ieraksti';

  @override
  String get nextUp => 'Nākamais Uz augšu';

  @override
  String get playlists => 'Atskaņošanas saraksti';

  @override
  String get liveTV => 'TV tiešraide';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Sākuma sadaļas';

  @override
  String get resetToDefaults => 'Atiestatīt uz noklusējuma iestatījumiem';

  @override
  String get homeRowPosterSize => 'Sākuma rindas plakāta izmērs';

  @override
  String get perRowImageTypeSelection => 'Katrai rindai attēla veida izvēle';

  @override
  String get configureImageTypeForEachRow =>
      'Konfigurējiet attēla veidu katrai iespējotajai sākuma rindai';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Apvienojiet Turpināt skatīšanos un Tālāk';

  @override
  String get combineBothRows => 'Apvienojiet abas rindas vienā sākuma sadaļā';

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
  String get fullScreenRows => 'Izvērstas sākuma ekrāna rindas';

  @override
  String get fullScreenRowsDescription =>
      'Rādīt tikai vienu sākuma ekrāna rindu';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Rindas attēla veids';

  @override
  String get perRowSettings => 'Iestatījumi katrā rindā';

  @override
  String get autoLogin => 'Automātiska pieteikšanās';

  @override
  String get lastUser => 'Pēdējais lietotājs';

  @override
  String get currentUser => 'Pašreizējais lietotājs';

  @override
  String get alwaysAuthenticate => 'Vienmēr autentificēt';

  @override
  String get requirePasswordWithToken =>
      'Pieprasīt paroli pat ar saglabātu marķieri';

  @override
  String get confirmExit => 'Apstipriniet izeju';

  @override
  String get showConfirmationBeforeExiting =>
      'Rādīt apstiprinājumu pirms iziešanas';

  @override
  String get blockContentWithRatings => 'Bloķēt saturu ar šādiem vērtējumiem:';

  @override
  String get noContentRatingsFound =>
      'Šajā serverī vēl nav atrasts neviens satura vērtējums.';

  @override
  String get couldNotLoadServerRatings =>
      'Nevarēja ielādēt servera vērtējumus. Tiek rādīti tikai saglabātie vērtējumi.';

  @override
  String get couldNotRefreshRatings =>
      'Nevarēja atsvaidzināt vērtējumus no servera. Tiek rādīti saglabātie vērtējumi.';

  @override
  String get enablePinCode => 'Iespējot PIN kodu';

  @override
  String get requirePinToAccess => 'Pieprasīt PIN, lai piekļūtu savam kontam';

  @override
  String get changePin => 'Mainīt PIN';

  @override
  String get setNewPinCode => 'Iestatiet jaunu PIN kodu';

  @override
  String get removePin => 'Noņemiet PIN';

  @override
  String get removePinProtection => 'Noņemiet PIN koda aizsardzību';

  @override
  String get screensaver => 'Ekrānsaudzētājs';

  @override
  String get inAppScreensaver => 'Lietotnē iebūvēts ekrānsaudzētājs';

  @override
  String get enableBuiltInScreensaver => 'Iespējojiet iebūvēto ekrānsaudzētāju';

  @override
  String get mode => 'Režīms';

  @override
  String get libraryArt => 'Bibliotēka Art';

  @override
  String get logo => 'Logotips';

  @override
  String get clock => 'Pulkstenis';

  @override
  String get timeout => 'Taimauts';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Aptumšošanas līmenis';

  @override
  String get maxAgeRating => 'Maksimālais vecuma ierobežojums';

  @override
  String get any => 'Jebkurš';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Nepieciešams vecuma ierobežojums';

  @override
  String get onlyShowRatedContent => 'Rādīt tikai novērtēto saturu';

  @override
  String get showClock => 'Rādīt pulksteni';

  @override
  String get displayClockDuringScreensaver =>
      'Parādīt pulksteni ekrānsaudzētāja laikā';

  @override
  String get clockModeStatic => 'Statisks';

  @override
  String get clockModeBouncing => 'Lecošs';

  @override
  String get rottenTomatoesCritics => 'Sapuvuši tomāti (kritiķi)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (auditorija)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakritisks';

  @override
  String get metacriticUser => 'Metacritic (lietotājs)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Pastkastīte';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Kopienas vērtējums';

  @override
  String get ratings => 'Vērtējumi';

  @override
  String get additionalRatings => 'Papildu vērtējumi';

  @override
  String get showMdbListAndTmdbRatings => 'Rādīt MDBList un TMDB vērtējumus';

  @override
  String get ratingLabels => 'Vērtējuma etiķetes';

  @override
  String get showLabelsNextToIcons => 'Rādīt iezīmes blakus vērtējuma ikonām';

  @override
  String get ratingBadges => 'Vērtējuma nozīmītes';

  @override
  String get showDecorativeBadges =>
      'Parādiet dekoratīvas emblēmas aiz vērtējumiem';

  @override
  String get episodeRatings => 'Sēriju vērtējumi';

  @override
  String get showRatingsOnEpisodes => 'Rādīt vērtējumus atsevišķām sērijām';

  @override
  String get ratingSources => 'Vērtējumu avoti';

  @override
  String get ratingSourcesDescription =>
      'Iespējojiet un pārkārtojiet visā lietotnē rādītos vērtēšanas avotus';

  @override
  String get pluginLabel => 'Moonbase spraudnis';

  @override
  String get pluginDetected => 'Spraudnis konstatēts';

  @override
  String get pluginNotDetected => 'Spraudnis nav noteikts';

  @override
  String get pluginDetectedDescription =>
      'Konstatēts servera spraudnis. Sinhronizācija tiek iespējota automātiski, kad spraudnis tiek atrasts pirmo reizi.';

  @override
  String get pluginNotDetectedDescription =>
      'Servera spraudnis pašlaik nav atklāts. Vietējie iestatījumi joprojām izmanto to saglabātās vērtības vai iebūvētos noklusējuma iestatījumus.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nVersija: $version';
  }

  @override
  String get availableServices => 'Pieejamie pakalpojumi';

  @override
  String get serverPluginSync => 'Servera spraudņa sinhronizācija';

  @override
  String get syncSettingsWithPlugin =>
      'Sinhronizējiet iestatījumus ar servera spraudni';

  @override
  String get whatSyncControls => 'Kādas sinhronizācijas vadīklas';

  @override
  String get syncControlsDescription =>
      'Sinhronizācija kontrolē tikai to, vai spraudņu atbalstītie iestatījumi tiek nosūtīti uz serveri un izņemti no tā. Profila atlase un profila sinhronizācijas darbības atrodas pielāgošanas iestatījumos, kad ir iespējota spraudņa sinhronizācija.';

  @override
  String get recentRequests => 'Jaunākie pieprasījumi';

  @override
  String get recentlyAdded => 'Nesen pievienots';

  @override
  String get trending => 'Tendences';

  @override
  String get popularMovies => 'Populāras filmas';

  @override
  String get movieGenres => 'Filmu žanri';

  @override
  String get upcomingMovies => 'Gaidāmās filmas';

  @override
  String get studios => 'Studijas';

  @override
  String get popularSeries => 'Populārs seriāls';

  @override
  String get seriesGenres => 'Sērijas žanri';

  @override
  String get upcomingSeries => 'Gaidāmā sērija';

  @override
  String get networks => 'Tīkli';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Atklājiet';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults =>
      'Atiestatīt rindas uz noklusējuma iestatījumiem';

  @override
  String get enableSeerr => 'Iespējot „Atklājiet“';

  @override
  String get showSeerrInNavigation =>
      'Rādīt „Atklājiet“ navigācijā (jābūt iestatītam serverī)';

  @override
  String get seerrUnavailable =>
      'Nav pieejams, jo „Atklājiet“ serverī ir izslēgts.';

  @override
  String get nsfwFilter => 'NSFW filtrs';

  @override
  String get hideAdultContent =>
      'Paslēpt rezultātos pieaugušajiem paredzētu saturu';

  @override
  String get seerrNotificationsSection => 'Paziņojumi';

  @override
  String get seerrNotifyNewRequestsTitle =>
      'Paziņojumi par jauniem pieprasījumiem';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Paziņot, kad kāds iesniedz pieprasījumu';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Pieprasījumu jaunumi';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Apstiprināts, noraidīts un pievienots jūsu bibliotēkai';

  @override
  String get seerrNotifyIssuesTitle => 'Problēmu jaunumi';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Jaunas problēmas, atbildes un risinājumi';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'Pieteicies kā: $username';
  }

  @override
  String get discoverRows => '„Atklājiet“ lapa';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Izvēlieties rindas, ko rādīt lapā „Atklājiet“. Velciet, lai pārkārtotu. Jūsu kārtība tiks izmantota arī citās jūsu ierīcēs.';

  @override
  String get discoverRowsDescription =>
      'Izvēlieties rindas, ko rādīt lapā „Atklājiet“. Velciet, lai pārkārtotu.';

  @override
  String get enabled => 'Iespējots';

  @override
  String get hidden => 'Slēpts';

  @override
  String get aboutTitle => 'Par';

  @override
  String versionValue(String version) {
    return 'Versija $version';
  }

  @override
  String get openSourceLicenses => 'Atvērtā pirmkoda licences';

  @override
  String get sourceCode => 'Avota kods';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Pārbaudiet atjauninājumus tūlīt';

  @override
  String get checksLatestDesktopRelease =>
      'Pārbauda šīs platformas jaunāko darbvirsmas versiju';

  @override
  String get youAreUpToDate => 'Jūs esat lietas kursā.';

  @override
  String get couldNotCheckForUpdates =>
      'Pašlaik nevarēja pārbaudīt atjauninājumus.';

  @override
  String get noCompatibleUpdate =>
      'Šai platformai nav atrasta saderīga atjauninājumu pakotne.';

  @override
  String get updateChecksNotSupported =>
      'Atjauninājumu pārbaudes šajā platformā netiek atbalstītas.';

  @override
  String get updateNotificationsDisabled =>
      'Atjaunināšanas paziņojumi ir atspējoti.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Lūdzu, uzgaidiet pirms atkārtotas pārbaudes.';

  @override
  String get latestUpdateAlreadyShown =>
      'Pēdējais atjauninājums jau tika parādīts.';

  @override
  String get updateAvailable => 'Pieejams atjauninājums.';

  @override
  String updateAvailableVersion(String version) {
    return 'Atjauninājums pieejams: v$version';
  }

  @override
  String get updateNotifications => 'Atjaunināt paziņojumus';

  @override
  String get showWhenUpdatesAvailable => 'Rādīt, kad ir pieejami atjauninājumi';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Pieejams';
  }

  @override
  String get readReleaseNotes => 'Izlasiet izlaiduma piezīmes';

  @override
  String get downloadingUpdate => 'Notiek atjauninājuma lejupielāde...';

  @override
  String get updateDownloadFailed =>
      'Atjaunināšanas lejupielāde neizdevās. Lūdzu, mēģiniet vēlreiz.';

  @override
  String get openReleasesPage => 'Atveriet laidienu lapu';

  @override
  String get navigation => 'Navigācija';

  @override
  String get watchedIndicatorsBackdrops => 'Noskatīti rādītāji, foni';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Fokusa krāsa, skatītie indikatori, foni';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navigācijas joslas stils, rīkjoslas pogas, izskats';

  @override
  String get reorderToggleHomeRows => 'Pārkārtot un pārslēgt sākuma rindas';

  @override
  String get featuredContentAppearance => 'Piedāvātais saturs, izskats';

  @override
  String get posterSizeImageTypeFolderView =>
      'Plakāta izmērs, attēla veids, mapes skats';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB un reitingu avoti';

  @override
  String get storageLimit => 'Krātuves ierobežojums';

  @override
  String get noLimit => 'Nav ierobežojumu';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Attēlu kešatmiņas ierobežojums';

  @override
  String get clearImageCache => 'Notīrīt attēlu kešatmiņu';

  @override
  String get imageCacheCleared => 'Attēlu kešatmiņa notīrīta';

  @override
  String get clear => 'Notīrīt';

  @override
  String get browse => 'Pārlūkot';

  @override
  String get seerr => 'Atklājiet';

  @override
  String get noResults => 'Nav rezultātu';

  @override
  String get seerrAvailableStatus => 'Pieejams';

  @override
  String get seerrRequestedStatus => 'Pieprasīts';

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
    return 'Lejupielādē · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importē';

  @override
  String itemsCount(int count) {
    return '$count Vienumi';
  }

  @override
  String get seerrSettings => '„Atklājiet“ iestatījumi';

  @override
  String get requestMore => 'Pieprasīt vairāk';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Pieprasīt';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Atcelt pieprasījumu';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Spēlē Moon TV';

  @override
  String requestedByName(String name) {
    return 'Pieprasīja $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Apstiprināt';

  @override
  String get declineAction => 'Noraidīt';

  @override
  String get similar => 'Līdzīgi';

  @override
  String get recommendations => 'Ieteikumi';

  @override
  String cancelRequestForTitle(String title) {
    return 'Vai atcelt pieprasījumu “$title”?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Vai atcelt $count pieprasījumus par \"$title\"?';
  }

  @override
  String get keep => 'Saglabāt';

  @override
  String get itemNotFoundInLibrary =>
      'Vienums nav atrasts jūsu Moon TV bibliotēkā';

  @override
  String get errorSearchingLibrary => 'Meklējot bibliotēku, radās kļūda';

  @override
  String budgetAmount(String amount) {
    return 'Budžets: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Ieņēmumi: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Pieprasīt $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Iesniedziet pieprasījumu';

  @override
  String get allSeasons => 'Visas sezonas';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Papildu opcijas';

  @override
  String get noServiceServersConfigured =>
      'Nav konfigurēts neviens pakalpojumu serveris';

  @override
  String get server => 'Serveris';

  @override
  String get qualityProfile => 'Kvalitātes profils';

  @override
  String get rootFolder => 'Saknes mape';

  @override
  String get showMore => 'Rādīt vairāk';

  @override
  String get appearances => 'Filmogrāfija';

  @override
  String get crewSection => 'Apkalpe';

  @override
  String ageValue(int age) {
    return 'vecums $age';
  }

  @override
  String get noRequests => 'Nav pieprasījumu';

  @override
  String get pendingStatus => 'Gaida';

  @override
  String get declinedStatus => 'Noraidīts';

  @override
  String get partiallyAvailable => 'Daļēji pieejams';

  @override
  String get downloadingStatus => 'Notiek lejupielāde';

  @override
  String get approvedStatus => 'Apstiprināts';

  @override
  String get notRequestedStatus => 'Nav pieprasīts';

  @override
  String get blocklistedStatus => 'Bloķēts sarakstā';

  @override
  String get deletedStatus => 'Izdzēsts';

  @override
  String get failedStatus => 'Neizdevās';

  @override
  String get processingStatus => 'Apstrādā';

  @override
  String modifiedByName(String name) {
    return 'Mainīja $name';
  }

  @override
  String get completedStatus => 'Pabeigts';

  @override
  String get requestErrorDuplicate => 'Šis nosaukums jau ir pieprasīts';

  @override
  String get requestErrorQuota => 'Sasniegts pieprasījumu ierobežojums';

  @override
  String get requestErrorBlocklisted => 'Šis nosaukums ir bloķēto sarakstā';

  @override
  String get requestErrorNoSeasons =>
      'Nav palikusi neviena sezona, ko pieprasīt';

  @override
  String get requestErrorPermission =>
      'Jums nav atļaujas veikt šo pieprasījumu';

  @override
  String get seerrRequestsTitle => 'Pieprasījumi';

  @override
  String get seerrIssuesTitle => 'Problēmas';

  @override
  String get sortNewest => 'Jaunākie';

  @override
  String get sortLastModified => 'Pēdējoreiz mainīts';

  @override
  String get noIssues => 'Nav problēmu';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Atlikuši $remaining no $limit filmu pieprasījumiem';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Atlikuši $remaining no $limit sezonu pieprasījumiem';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Pieder kolekcijai $name';
  }

  @override
  String get viewCollection => 'Skatīt kolekciju';

  @override
  String get requestCollection => 'Pieprasīt kolekciju';

  @override
  String collectionMoviesSummary(int total, int available) {
    return 'Filmas: $total · pieejamas: $available';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Pieprasīt filmas ($count)';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Pieprasa $current no $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Pieprasītas filmas ($count)';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Pieprasītas $ok no $total filmām';
  }

  @override
  String get collectionAllRequested =>
      'Visas filmas jau ir pieejamas vai pieprasītas';

  @override
  String get reportIssue => 'Ziņot par problēmu';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Audio';

  @override
  String get whatsWrong => 'Kas nav kārtībā?';

  @override
  String get allEpisodes => 'Visas epizodes';

  @override
  String get episode => 'Epizode';

  @override
  String get openStatus => 'Atvērta';

  @override
  String get resolvedStatus => 'Atrisināta';

  @override
  String get resolveAction => 'Atrisināt';

  @override
  String get reopenAction => 'Atvērt atkārtoti';

  @override
  String reportedByName(String name) {
    return 'Ziņoja $name';
  }

  @override
  String commentsCount(int count) {
    return 'Komentāri: $count';
  }

  @override
  String get addComment => 'Pievienot komentāru';

  @override
  String get deleteIssueConfirm => 'Dzēst šo problēmu?';

  @override
  String get submitReport => 'Iesniegt ziņojumu';

  @override
  String get tmdbScore => 'TMDB rezultāts';

  @override
  String get releaseDateLabel => 'Izdošanas datums';

  @override
  String get firstAirDateLabel => 'Pirmais ētera datums';

  @override
  String get revenueLabel => 'Ieņēmumi';

  @override
  String get runtimeLabel => 'Izpildes laiks';

  @override
  String get budgetLabel => 'Budžets';

  @override
  String get originalLanguageLabel => 'Oriģinālvaloda';

  @override
  String get seasonsLabel => 'Sezonas';

  @override
  String get episodesLabel => 'Epizodes';

  @override
  String get access => 'Piekļuve';

  @override
  String get add => 'Pievienot';

  @override
  String get address => 'Adrese';

  @override
  String get analytics => 'Analītika';

  @override
  String get catalog => 'Katalogs';

  @override
  String get content => 'Saturs';

  @override
  String get copy => 'Kopēt';

  @override
  String get create => 'Izveidot';

  @override
  String get disable => 'Atspējot';

  @override
  String get done => 'Gatavs';

  @override
  String get edit => 'Rediģēt';

  @override
  String get encoding => 'Kodēšana';

  @override
  String get error => 'Kļūda';

  @override
  String get forward => 'Uz priekšu';

  @override
  String get general => 'Vispārīgi';

  @override
  String get go => 'Aiziet';

  @override
  String get install => 'Instalējiet';

  @override
  String get installed => 'Uzstādīts';

  @override
  String get interval => 'Intervāls';

  @override
  String get name => 'Vārds';

  @override
  String get networking => 'Tīklošana';

  @override
  String get next => 'Tālāk';

  @override
  String get path => 'Ceļš';

  @override
  String get paused => 'Pauzēts';

  @override
  String get permissions => 'Atļaujas';

  @override
  String get play => 'Atskaņot';

  @override
  String get pause => 'Pauze';

  @override
  String get processing => 'Apstrāde';

  @override
  String get profile => 'Profils';

  @override
  String get provider => 'Pakalpojumu sniedzējs';

  @override
  String get refresh => 'Atsvaidzināt';

  @override
  String get remote => 'Attālināts';

  @override
  String get rename => 'Pārdēvēt';

  @override
  String get revoke => 'Atsaukt';

  @override
  String get role => 'Loma';

  @override
  String get root => 'Sakne';

  @override
  String get run => 'Skrien';

  @override
  String get search => 'Meklēt';

  @override
  String get select => 'Izvēlieties';

  @override
  String get send => 'Sūtīt';

  @override
  String get sessions => 'Sesijas';

  @override
  String get set => 'Iestatīt';

  @override
  String get status => 'Statuss';

  @override
  String get stop => 'Apturēt';

  @override
  String get streaming => 'Straumēšana';

  @override
  String get time => 'Laiks';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Atinstalēt';

  @override
  String get up => 'Uz augšu';

  @override
  String get update => 'Atjaunināt';

  @override
  String get upload => 'Augšupielādēt';

  @override
  String get unmute => 'Ieslēgt skaņu';

  @override
  String get mute => 'Izslēgt skaņu';

  @override
  String get branding => 'Brendings';

  @override
  String get adminDrawerDashboard => 'Informācijas panelis';

  @override
  String get adminDrawerAnalytics => 'Analītika';

  @override
  String get adminDrawerSettings => 'Iestatījumi';

  @override
  String get adminDrawerBranding => 'Brendings';

  @override
  String get adminDrawerUsers => 'Lietotāji';

  @override
  String get adminDrawerLibraries => 'Bibliotēkas';

  @override
  String get adminDrawerDisplay => 'Attēlošana';

  @override
  String get adminDrawerMetadata => 'Metadati';

  @override
  String get adminDrawerNfo => 'NFO iestatījumi';

  @override
  String get adminDrawerTranscoding => 'Pārkodēšana';

  @override
  String get adminDrawerResume => 'Turpināt';

  @override
  String get adminDrawerStreaming => 'Straumēšana';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Ierīces';

  @override
  String get adminDrawerActivity => 'Aktivitāte';

  @override
  String get adminDrawerNetworking => 'Tīklošana';

  @override
  String get adminDrawerApiKeys => 'API atslēgas';

  @override
  String get adminDrawerBackups => 'Dublējumkopijas';

  @override
  String get adminDrawerLogs => 'Baļķi';

  @override
  String get adminDrawerScheduledTasks => 'Plānotie uzdevumi';

  @override
  String get adminDrawerPlugins => 'Spraudņi';

  @override
  String get adminDrawerRepositories => 'Krātuves';

  @override
  String get adminDrawerLiveTv => 'TV tiešraide';

  @override
  String get adminExitTooltip => 'Iziet no Admin';

  @override
  String get adminDashboardLoadFailed =>
      'Neizdevās ielādēt informācijas paneli';

  @override
  String get adminMediaOverview => 'Plašsaziņas līdzekļu pārskats';

  @override
  String get adminMediaTotalsError =>
      'Nevarēja ielādēt servera multivides kopsummas.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Īsa informācija par to, cik daudz satura ir šajā serverī.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Pieejami spraudņa atjauninājumi: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Spraudņi, kuriem nepieciešama restartēšana: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Neizdevās ieplānotie uzdevumi: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Jaunākie brīdinājumu/kļūdu ieraksti: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Mediju izplatīšana';

  @override
  String get analyticsVideoCodecs => 'Video kodeki';

  @override
  String get analyticsAudioCodecs => 'Audio kodeki';

  @override
  String get analyticsContainers => 'Konteineri';

  @override
  String get analyticsTopGenres => 'Populārākie žanri';

  @override
  String get analyticsReleaseYears => 'Izlaiduma gadi';

  @override
  String get analyticsContentRatings => 'Satura vērtējumi';

  @override
  String get analyticsRuntimeBuckets => 'Izpildes laika segmenti';

  @override
  String get analyticsFileFormats => 'Failu formāti';

  @override
  String get analyticsNoData => 'Dati nav pieejami.';

  @override
  String get adminServerInfo => 'Servera informācija';

  @override
  String get adminRestartPending => 'Restartēšana gaida';

  @override
  String get adminServerPaths => 'Servera ceļi';

  @override
  String get adminServerActions => 'Servera darbības';

  @override
  String get adminRestartServer => 'Restartējiet serveri';

  @override
  String get adminShutdownServer => 'Izslēgšanas serveris';

  @override
  String get adminScanLibraries => 'Bibliotēku skenēšana';

  @override
  String get adminLibraryScanStarted => 'Sākta bibliotēkas skenēšana';

  @override
  String errorGeneric(String error) {
    return 'Kļūda: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Notiek servera atsāknēšana';

  @override
  String get adminServerRebootMessage =>
      'Notiek servera atsāknēšana, lūdzu, restartējiet Moon TV';

  @override
  String get adminActiveSessions => 'Aktīvās sesijas';

  @override
  String get adminSessionsLoadFailed => 'Neizdevās ielādēt sesijas';

  @override
  String get adminNoActiveSessions => 'Nav aktīvu sesiju';

  @override
  String get adminRecentActivity => 'Pēdējā darbība';

  @override
  String get adminNoRecentActivity => 'Nav pēdējo darbību';

  @override
  String adminCommandFailed(String error) {
    return 'Komanda neizdevās: $error';
  }

  @override
  String get adminSendMessage => 'Nosūtīt ziņu';

  @override
  String get adminMessageTextHint => 'Ziņas teksts';

  @override
  String get adminSetVolume => 'Iestatīt skaļumu';

  @override
  String get sessionPrev => 'Iepriekšējā';

  @override
  String get sessionRewind => 'Attīt atpakaļ';

  @override
  String get sessionForward => 'Patīt uz priekšu';

  @override
  String get sessionNext => 'Nākamais';

  @override
  String get sessionVolumeDown => 'Skaļ. –';

  @override
  String get sessionVolumeUp => 'Skaļ. +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Tagad spēlē';

  @override
  String get volume => 'Skaļums';

  @override
  String get actions => 'Darbības';

  @override
  String get videoCodec => 'Video kodeks';

  @override
  String get audioCodec => 'Audio kodeks';

  @override
  String get hwAccel => 'Aparat. paātrin.';

  @override
  String get completion => 'Pabeigšana';

  @override
  String get direct => 'Tieša';

  @override
  String get adminDisconnect => 'Atvienot';

  @override
  String get failedToLoad => 'Neizdevās ielādēt';

  @override
  String get adminClearDates => 'Skaidri datumi';

  @override
  String get adminActivitySeverityAll => 'Visi nopietnības līmeņi';

  @override
  String get adminActivityDateRange => 'Datumu diapazons';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Neizdevās ielādēt darbību žurnālu: $error';
  }

  @override
  String get adminNoActivityEntries => 'Nav darbību ierakstu';

  @override
  String get adminEditDeviceName => 'Rediģēt ierīces nosaukumu';

  @override
  String get adminCustomName => 'Pielāgots nosaukums';

  @override
  String get adminDeviceNameUpdated => 'Ierīces nosaukums ir atjaunināts';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Neizdevās atjaunināt ierīci: $error';
  }

  @override
  String get adminDeleteDevice => 'Dzēst ierīci';

  @override
  String get adminDeviceDeleted => 'Ierīce izdzēsta';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Neizdevās izdzēst ierīci: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Noņemt ierīci “$name”? Lietotājam būs atkārtoti jāpierakstās šajā ierīcē.';
  }

  @override
  String get adminDeleteAllDevices => 'Dzēst visas ierīces';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Noņemt ierīces ($count)? Skartajiem lietotājiem būs atkārtoti jāpierakstās. Jūsu pašreizējā ierīce netiks skarta.';
  }

  @override
  String get adminDevicesDeletedAll => 'Ierīces noņemtas';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Dažas ierīces noņemtas; $count nevarēja noņemt.';
  }

  @override
  String get adminDevicesLoadFailed => 'Neizdevās ielādēt ierīces';

  @override
  String get adminSearchDevices => 'Meklēt ierīces';

  @override
  String get adminThisDevice => 'Šī Ierīce';

  @override
  String get adminEditName => 'Rediģēt nosaukumu';

  @override
  String get adminLibrariesLoadFailed => 'Neizdevās ielādēt bibliotēkas';

  @override
  String get adminNoLibraries => 'Nav konfigurēta neviena bibliotēka';

  @override
  String get adminScanAllLibraries => 'Skenējiet visas bibliotēkas';

  @override
  String get adminAddLibrary => 'Pievienot bibliotēku';

  @override
  String adminScanFailed(String error) {
    return 'Neizdevās sākt skenēšanu: $error';
  }

  @override
  String get adminRenameLibrary => 'Pārdēvēt bibliotēku';

  @override
  String get adminNewName => 'Jauns nosaukums';

  @override
  String adminLibraryRenamed(String name) {
    return 'Bibliotēka pārdēvēta par $name';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Neizdevās pārdēvēt: $error';
  }

  @override
  String get adminDeleteLibrary => 'Dzēst bibliotēku';

  @override
  String adminLibraryDeleted(String name) {
    return 'Bibliotēka \"$name\" ir izdzēsta';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Neizdevās izdzēst bibliotēku: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Neizdevās pievienot ceļu: $error';
  }

  @override
  String get adminRemovePath => 'Noņemt ceļu';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Vai noņemt \"$path\" no šīs bibliotēkas?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Neizdevās noņemt ceļu: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Bibliotēkas opcijas ir saglabātas';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Neizdevās saglabāt opcijas: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Neizdevās ielādēt bibliotēku';

  @override
  String get adminNoMediaPaths => 'Nav konfigurēti multivides ceļi';

  @override
  String get adminAddPath => 'Pievienot ceļu';

  @override
  String get adminBrowseFilesystem => 'Pārlūkot servera failu sistēmu:';

  @override
  String get adminSaveOptions => 'Saglabāt opcijas';

  @override
  String get adminPreferredMetadataLanguage => 'Vēlamā metadatu valoda';

  @override
  String get adminMetadataLanguageHint => 'piem. lv, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metadatu valsts kods';

  @override
  String get adminMetadataCountryHint => 'piem. ASV, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Ceļi';

  @override
  String get adminLibraryTabOptions => 'Opcijas';

  @override
  String get adminLibraryTabDownloaders => 'Lejupielādes avoti';

  @override
  String get adminLibMetadataSavers => 'Metadatu saglabātāji';

  @override
  String get adminLibSubtitleDownloaders => 'Subtitru lejupielādes avoti';

  @override
  String get adminLibLyricDownloaders => 'Dziesmu tekstu lejupielādes avoti';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metadatu lejupielādes avoti: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Attēlu avoti: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Šis serveris nepiedāvā lejupielādes avotus šāda veida bibliotēkai.';

  @override
  String get adminLibrarySectionGeneral => 'Vispārīgi';

  @override
  String get adminLibrarySectionMetadata => 'Metadati';

  @override
  String get adminLibrarySectionEmbedded => 'Iegultā informācija';

  @override
  String get adminLibrarySectionSubtitles => 'Subtitri';

  @override
  String get adminLibrarySectionImages => 'Attēli';

  @override
  String get adminLibrarySectionSeries => 'Seriāli';

  @override
  String get adminLibrarySectionMusic => 'Mūzika';

  @override
  String get adminLibrarySectionMovies => 'Filmas';

  @override
  String get adminLibRealtimeMonitor => 'Iespējot uzraudzību reāllaikā';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Noteikt failu izmaiņas un apstrādāt tās automātiski.';

  @override
  String get adminLibArchiveMediaFiles =>
      'Uzskatīt arhīvus par multivides failiem';

  @override
  String get adminLibEnablePhotos => 'Rādīt fotoattēlus';

  @override
  String get adminLibSaveLocalMetadata =>
      'Saglabāt vāka attēlus multivides mapēs';

  @override
  String get adminLibRefreshInterval => 'Automātiska metadatu atsvaidzināšana';

  @override
  String get adminLibRefreshNever => 'Nekad';

  @override
  String get adminLibDefault => 'Noklusējums';

  @override
  String get adminLibDisplayTitle => 'Attēlošana';

  @override
  String get adminLibDisplaySection => 'Bibliotēkas attēlošana';

  @override
  String get adminLibFolderView =>
      'Rādīt mapju skatu ar vienkāršām multivides mapēm';

  @override
  String get adminLibSpecialsInSeasons =>
      'Rādīt speciālās epizodes tajās sezonās, kurās tās tika rādītas';

  @override
  String get adminLibGroupMovies => 'Grupēt filmas kolekcijās';

  @override
  String get adminLibGroupShows => 'Grupēt seriālus kolekcijās';

  @override
  String get adminLibExternalSuggestions => 'Rādīt ārējo saturu ieteikumos';

  @override
  String get adminLibDateAddedSection => 'Pievienošanas datuma darbība';

  @override
  String get adminLibDateAddedLabel => 'Pievienošanas datumu ņemt no';

  @override
  String get adminLibDateAddedImport => 'Bibliotēkā skenēšanas datums';

  @override
  String get adminLibDateAddedFile => 'Faila izveides datums';

  @override
  String get adminLibMetadataTitle => 'Metadati un attēli';

  @override
  String get adminLibMetadataLangSection => 'Vēlamā metadatu valoda';

  @override
  String get adminLibChaptersSection => 'Nodaļas';

  @override
  String get adminLibDummyChapterDuration => 'Fiktīvo nodaļu ilgums (sekundēs)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'To nodaļu ilgums, kas ģenerētas multividei bez nodaļām. Iestatiet 0, lai atspējotu.';

  @override
  String get adminLibChapterImageResolution => 'Nodaļu attēlu izšķirtspēja';

  @override
  String get adminLibNfoTitle => 'NFO iestatījumi';

  @override
  String get adminLibNfoHelp =>
      'NFO metadati ir saderīgi ar Kodi un līdzīgām lietotnēm. Iestatījumi attiecas uz visām bibliotēkām, kas saglabā NFO metadatus.';

  @override
  String get adminLibKodiUser =>
      'Lietotājs, kura skatīšanās dati tiks saglabāti NFO failos';

  @override
  String get adminLibSaveImagePaths => 'Saglabāt attēlu ceļus NFO failos';

  @override
  String get adminLibPathSubstitution =>
      'Iespējot ceļu aizstāšanu NFO attēlu ceļiem';

  @override
  String get adminLibExtraThumbs =>
      'Kopēt extrafanart attēlus mapē extrathumbs';

  @override
  String get adminLibNone => 'Nav';

  @override
  String adminLibRefreshDays(int days) {
    return '$days d.';
  }

  @override
  String get adminLibEmbeddedTitles => 'Izmantot iegultos nosaukumus';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Izmantot iegultos papildmateriālu nosaukumus';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Izmantot iegulto epizožu informāciju';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Atļaut iegultos subtitrus';

  @override
  String get adminLibEmbeddedAllowAll => 'Atļaut visus';

  @override
  String get adminLibEmbeddedAllowText => 'Tikai tekstu';

  @override
  String get adminLibEmbeddedAllowImage => 'Tikai attēlus';

  @override
  String get adminLibEmbeddedAllowNone => 'Nav';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Izlaist lejupielādi, ja ir iegultie subtitri';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Izlaist lejupielādi, ja audio celiņa valoda sakrīt ar lejupielādes valodu';

  @override
  String get adminLibRequirePerfectMatch =>
      'Pieprasīt precīzu subtitru atbilstību';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Saglabāt subtitrus multivides mapēs';

  @override
  String get adminLibChapterImageExtraction => 'Iegūt nodaļu attēlus';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Iegūt nodaļu attēlus bibliotēkas skenēšanas laikā';

  @override
  String get adminLibTrickplayExtraction =>
      'Iespējot Trickplay attēlu iegūšanu';

  @override
  String get adminLibTrickplayDuringScan =>
      'Iegūt Trickplay attēlus bibliotēkas skenēšanas laikā';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Saglabāt Trickplay attēlus multivides mapēs';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Automātiski apvienot seriālus, kas izvietoti vairākās mapēs';

  @override
  String get adminLibSeasonZeroName => 'Nulltās sezonas attēlojamais nosaukums';

  @override
  String get adminLibLufsScan => 'Iespējot LUFS skenēšanu audio normalizēšanai';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Dot priekšroku nestandarta izpildītāju tagam';

  @override
  String get adminLibAutoAddToCollection =>
      'Automātiski pievienot filmas kolekcijām';

  @override
  String get adminLibraryNameRequired => 'Jānorāda bibliotēkas nosaukums';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Neizdevās izveidot bibliotēku: $error';
  }

  @override
  String get adminLibraryName => 'Bibliotēkas nosaukums';

  @override
  String get adminSelectedPaths => 'Atlasītie ceļi:';

  @override
  String get adminNoPathsAdded =>
      'Nav pievienots neviens ceļš (var pievienot vēlāk)';

  @override
  String get adminCreateLibrary => 'Izveidot bibliotēku';

  @override
  String get paths => 'Ceļi:';

  @override
  String get adminDisableUser => 'Atspējot lietotāju';

  @override
  String get adminEnableUser => 'Iespējot lietotāju';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Vai atspējot $name? Viņi nevarēs pierakstīties.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Vai iespējot $name? Viņi varēs pierakstīties vēlreiz.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Lietotājs \"$name\" ir atspējots';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Lietotājs \"$name\" ir iespējots';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Neizdevās atjaunināt lietotāja politiku: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Neizdevās ielādēt lietotājus';

  @override
  String get adminSearchUsers => 'Meklēt lietotājus';

  @override
  String get adminEditUser => 'Rediģēt lietotāju';

  @override
  String get adminAddUser => 'Pievienot lietotāju';

  @override
  String adminUserCreateFailed(String error) {
    return 'Neizdevās izveidot lietotāju: $error';
  }

  @override
  String get adminCreateUser => 'Izveidot lietotāju';

  @override
  String get adminPasswordOptional => 'Parole (pēc izvēles)';

  @override
  String get adminUsernameRequired => 'Lietotājvārda lauks nedrīkst būt tukšs';

  @override
  String get adminNoProfileChanges => 'Nav saglabājamu profila izmaiņu';

  @override
  String get adminProfileSaved => 'Profils saglabāts';

  @override
  String adminSaveFailed(String error) {
    return 'Neizdevās saglabāt: $error';
  }

  @override
  String get adminPermissionsSaved => 'Atļaujas saglabātas';

  @override
  String get adminPasswordsMismatch => 'Paroles nesakrīt';

  @override
  String adminFailed(String error) {
    return 'Neizdevās: $error';
  }

  @override
  String get adminUserLoadFailed => 'Neizdevās ielādēt lietotāju';

  @override
  String get adminBackToUsers => 'Atpakaļ uz lietotājiem';

  @override
  String get adminSaveProfile => 'Saglabāt profilu';

  @override
  String get adminDeleteUser => 'Dzēst lietotāju';

  @override
  String get admin => 'Administrators';

  @override
  String get adminFullAccessWarning =>
      'Administratoriem ir pilnīga piekļuve serverim. Piešķiriet piesardzīgi.';

  @override
  String get administrator => 'Administrators';

  @override
  String get adminHiddenUser => 'Slēpts lietotājs';

  @override
  String get disabled => 'Atspējots';

  @override
  String get adminAllowMediaPlayback => 'Atļaut multivides atskaņošanu';

  @override
  String get adminAllowAudioTranscoding => 'Atļaut audio pārkodēšanu';

  @override
  String get adminAllowVideoTranscoding => 'Atļaut video pārkodēšanu';

  @override
  String get adminAllowRemuxing => 'Atļaut sajaukšanu';

  @override
  String get adminForceRemoteTranscoding =>
      'Piespiedu attālā avota pārkodēšana';

  @override
  String get adminAllowContentDeletion => 'Atļaut satura dzēšanu';

  @override
  String get adminAllowContentDownloading => 'Atļaut satura lejupielādi';

  @override
  String get adminAllowPublicSharing => 'Atļaut publisku kopīgošanu';

  @override
  String get adminAllowRemoteControl =>
      'Atļaut tālvadības pulti citiem lietotājiem';

  @override
  String get adminAllowSharedDeviceControl =>
      'Atļaut koplietotu ierīces vadību';

  @override
  String get adminAllowRemoteAccess => 'Atļaut attālo piekļuvi';

  @override
  String get adminRemoteBitrateLimit =>
      'Attālā klienta bitu pārraides ātruma ierobežojums (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Atstājiet tukšu bez ierobežojumiem';

  @override
  String get adminMaxActiveSessions => 'Maksimālais aktīvo sesiju skaits';

  @override
  String get adminAllowLiveTvAccess => 'Atļaut piekļuvi TV tiešraidei';

  @override
  String get adminAllowLiveTvManagement => 'Atļaut tiešraides pārvaldību';

  @override
  String get adminAllowCollectionManagement => 'Atļaut kolekcijas pārvaldību';

  @override
  String get adminAllowSubtitleManagement => 'Atļaut subtitru pārvaldību';

  @override
  String get adminAllowLyricManagement => 'Atļaut dziesmu tekstu pārvaldību';

  @override
  String get adminSavePermissions => 'Saglabāt atļaujas';

  @override
  String get adminEnableAllLibraryAccess =>
      'Iespējot piekļuvi visām bibliotēkām';

  @override
  String get adminSaveAccess => 'Saglabāt piekļuvi';

  @override
  String get adminChangePassword => 'Mainīt paroli';

  @override
  String get adminNewPassword => 'Jauna parole';

  @override
  String get adminConfirmPassword => 'Apstipriniet paroli';

  @override
  String get adminSetPassword => 'Iestatīt paroli';

  @override
  String get adminResetPassword => 'Atiestatīt paroli';

  @override
  String get adminPasswordReset => 'Paroles atiestatīšana';

  @override
  String get adminPasswordUpdated => 'Parole atjaunināta';

  @override
  String get adminUserSettings => 'Lietotāja iestatījumi';

  @override
  String get adminLibraryAccess => 'Piekļuve bibliotēkai';

  @override
  String get adminDeviceAndChannelAccess => 'Piekļuve ierīcei un kanālam';

  @override
  String get adminEnableAllDevices => 'Iespējot piekļuvi visām ierīcēm';

  @override
  String get adminEnableAllChannels => 'Iespējot piekļuvi visiem kanāliem';

  @override
  String get adminParentalControl => 'Vecāku kontrole';

  @override
  String get adminMaxParentalRating =>
      'Maksimālais atļautais vecuma ierobežojums';

  @override
  String get adminMaxParentalRatingHint =>
      'Saturs ar augstāku ierobežojumu šim lietotājam tiks paslēpts.';

  @override
  String get adminParentalRatingNone => 'Nav';

  @override
  String get adminBlockUnratedItems =>
      'Bloķēt vienumus bez vecuma ierobežojuma informācijas vai ar neatpazītu informāciju';

  @override
  String get adminUnratedBook => 'Grāmatas';

  @override
  String get adminUnratedChannelContent => 'Kanāli';

  @override
  String get adminUnratedLiveTvChannel => 'Tiešraides TV';

  @override
  String get adminUnratedMovie => 'Filmas';

  @override
  String get adminUnratedMusic => 'Mūzika';

  @override
  String get adminUnratedTrailer => 'Treileri';

  @override
  String get adminUnratedSeries => 'Seriāli';

  @override
  String get adminAccessSchedules => 'Piekļuves grafiki';

  @override
  String get adminAccessSchedulesHint =>
      'Atļaut piekļuvi tikai turpmāk norādītajos grafika laikos. Ja grafiks nav iestatīts, piekļuve ir atļauta visu diennakti.';

  @override
  String get adminAddSchedule => 'Pievienot grafiku';

  @override
  String get adminScheduleDay => 'Diena';

  @override
  String get adminScheduleStart => 'Sākums';

  @override
  String get adminScheduleEnd => 'Beigas';

  @override
  String get adminDayEveryday => 'Katru dienu';

  @override
  String get adminDayWeekday => 'Darba diena';

  @override
  String get adminDayWeekend => 'Nedēļas nogale';

  @override
  String get adminDaySunday => 'Svētdiena';

  @override
  String get adminDayMonday => 'Pirmdiena';

  @override
  String get adminDayTuesday => 'Otrdiena';

  @override
  String get adminDayWednesday => 'Trešdiena';

  @override
  String get adminDayThursday => 'Ceturtdiena';

  @override
  String get adminDayFriday => 'Piektdiena';

  @override
  String get adminDaySaturday => 'Sestdiena';

  @override
  String get adminAllowedTags => 'Atļautie tagi';

  @override
  String get adminAllowedTagsHint =>
      'Tiek rādīts tikai saturs ar šiem tagiem. Atstājiet tukšu, lai atļautu visu.';

  @override
  String get adminBlockedTags => 'Bloķētie tagi';

  @override
  String get adminBlockedTagsHint =>
      'Saturs ar šiem tagiem šim lietotājam tiek paslēpts.';

  @override
  String get adminAddTag => 'Pievienot tagu';

  @override
  String get adminEnabledDevices => 'Iespējotās ierīces';

  @override
  String get adminEnabledChannels => 'Iespējotie kanāli';

  @override
  String get adminAuthProvider => 'Autentifikācijas nodrošinātājs';

  @override
  String get adminPasswordResetProvider =>
      'Paroles atiestatīšanas nodrošinātājs';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Maksimālais neveiksmīgo pieteikšanās mēģinājumu skaits pirms bloķēšanas';

  @override
  String get adminLoginAttemptsHint =>
      'Iestatiet 0 noklusējuma vērtībai vai -1, lai atspējotu bloķēšanu.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay piekļuve';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Atļaut veidot grupas un tām pievienoties';

  @override
  String get adminSyncPlayJoin => 'Atļaut pievienoties grupām';

  @override
  String get adminSyncPlayNone => 'Nav piekļuves';

  @override
  String get adminContentDeletionFolders => 'Atļaut satura dzēšanu no';

  @override
  String get adminResetPasswordWarning =>
      'Tas noņems paroli. Lietotājs varēs pieteikties bez paroles.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Serveris atgrieza HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Vai tiešām vēlaties dzēst $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Lietotājs \"$name\" ir izdzēsts';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Neizdevās izdzēst lietotāju: $error';
  }

  @override
  String get adminCreateApiKey => 'Izveidojiet API atslēgu';

  @override
  String get adminAppName => 'Lietotnes nosaukums';

  @override
  String get adminApiKeyCreated => 'API atslēga ir izveidota';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Atslēga ir veiksmīgi izveidota. Serveris neatdeva marķieri. Pārbaudiet servera API atslēgas.';

  @override
  String get adminKeyCopied => 'Atslēga ir kopēta starpliktuvē';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Neizdevās izveidot atslēgu: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Servera atbildē trūkst atslēgas marķiera';

  @override
  String get adminRevokeApiKey => 'Atsaukt API atslēgu';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Vai atsaukt $name atslēgu?';
  }

  @override
  String get adminApiKeyRevoked => 'API atslēga atsaukta';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Neizdevās atsaukt atslēgu: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Neizdevās ielādēt API atslēgas';

  @override
  String get adminApiKeysTitle => 'API atslēgas';

  @override
  String get adminCreateKey => 'Izveidot atslēgu';

  @override
  String get adminNoApiKeys => 'Nav atrasta neviena API atslēga';

  @override
  String get adminUnknownApp => 'Nezināma lietotne';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Tokens: $token\\nIzveidots: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Izveidot dublējumu';

  @override
  String get adminBackupInclude => 'Izvēlieties, ko iekļaut dublējumā.';

  @override
  String get adminBackupDatabase => 'Datubāze';

  @override
  String get adminBackupDatabaseAlways => 'Vienmēr iekļauts';

  @override
  String get adminBackupMetadata => 'Metadati';

  @override
  String get adminBackupSubtitles => 'Subtitri';

  @override
  String get adminBackupTrickplay => 'Trickplay attēli';

  @override
  String get adminCreatingBackup => 'Notiek dublējuma izveide...';

  @override
  String get adminBackupCreated => 'Dublējums ir veiksmīgi izveidots';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Neizdevās izveidot dublējumu: $error';
  }

  @override
  String get adminBackupPathMissing => 'Servera atbildē trūkst rezerves ceļa';

  @override
  String adminBackupManifest(String name) {
    return 'Manifests: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Neizdevās ielādēt manifestu: $error';
  }

  @override
  String get adminConfirmRestore => 'Apstipriniet Atjaunot';

  @override
  String get adminRestoringBackup => 'Notiek dublējuma atjaunošana...';

  @override
  String adminRestoreFailed(String error) {
    return 'Neizdevās atjaunot dublējumu: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Neizdevās ielādēt dublējumus';

  @override
  String get adminCreateBackup => 'Izveidot dublējumu';

  @override
  String get adminNoBackups => 'Dublējumkopijas nav atrastas';

  @override
  String get adminViewDetails => 'Skatīt detaļas';

  @override
  String get restore => 'Atjaunot';

  @override
  String get adminLogsLoadFailed => 'Neizdevās ielādēt servera žurnālus';

  @override
  String get adminNoLogFiles => 'Nav atrasts neviens žurnālfails';

  @override
  String get adminLogCopied => 'Žurnāls ir kopēts starpliktuvē';

  @override
  String get adminSaveLogFile => 'Saglabājiet žurnāla failu';

  @override
  String adminSavedTo(String path) {
    return 'Saglabāts $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Neizdevās saglabāt failu: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Neizdevās ielādēt $fileName';
  }

  @override
  String get adminSearchInLog => 'Meklēt žurnālā';

  @override
  String get adminNoMatchingLines => 'Nav atbilstošu līniju';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Neizdevās ielādēt uzdevumus: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Nav atrasts neviens ieplānots uzdevums';

  @override
  String get adminNoTasksMatchFilter =>
      'Neviens uzdevums neatbilst pašreizējam filtram';

  @override
  String adminTaskStartFailed(String error) {
    return 'Neizdevās sākt uzdevumu: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Neizdevās apturēt uzdevumu: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Neizdevās ielādēt uzdevumu: $error';
  }

  @override
  String get adminRunNow => 'Skrien tūlīt';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Neizdevās noņemt aktivizētāju: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Neizdevās pievienot aktivizētāju: $error';
  }

  @override
  String get adminLastExecution => 'Pēdējā izpilde';

  @override
  String get adminTriggers => 'Trigeri';

  @override
  String get adminAddTrigger => 'Pievienot trigeri';

  @override
  String get adminNoTriggers => 'Nav konfigurēts neviens aktivizētājs';

  @override
  String get adminTriggerType => 'Trigera veids';

  @override
  String get adminTimeLimit => 'Laika ierobežojums (pēc izvēles)';

  @override
  String get adminNoLimit => 'Nav ierobežojumu';

  @override
  String adminHours(String hours) {
    return '$hours stunda(s)';
  }

  @override
  String get adminDayOfWeek => 'Nedēļas diena';

  @override
  String get adminSearchPlugins => 'Meklēt spraudņus...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Neizdevās pārslēgt spraudni: $error';
  }

  @override
  String get adminUninstallPlugin => 'Atinstalējiet spraudni';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Vai tiešām vēlaties atinstalēt \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Neizdevās atinstalēt spraudni: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Neizdevās instalēt pakotni: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Neizdevās instalēt atjauninājumu: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Neizdevās ielādēt spraudņus: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Neviens spraudnis neatbilst jūsu meklēšanas vaicājumam';

  @override
  String get adminNoPluginsInstalled => 'Nav instalēts neviens spraudnis';

  @override
  String adminInstallUpdate(String version) {
    return 'Instalējiet atjauninājumu (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Neizdevās ielādēt katalogu: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Neviena pakotne neatbilst jūsu meklēšanas vaicājumam';

  @override
  String get adminNoPackagesAvailable => 'Paciņas nav pieejamas';

  @override
  String get adminExperimentalIntegration => 'Eksperimentālā integrācija';

  @override
  String get adminExperimentalWarning =>
      'Spraudņa iestatījumu integrācija joprojām ir eksperimentāla. Dažas iestatījumu lapas var netikt renderētas pareizi.';

  @override
  String get continueAction => 'Turpināt';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" tiks noņemts pēc servera restartēšanas';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Neizdevās atinstalēt: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Notiek \"$name\" atjaunināšana uz v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'Nevar atvērt iestatījumus: trūkst autentifikācijas pilnvaras.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Neizdevās ielādēt spraudni: $error';
  }

  @override
  String get adminPluginNotFound => 'Spraudnis nav atrasts';

  @override
  String adminPluginVersion(String version) {
    return 'Versija $version';
  }

  @override
  String get adminEnablePlugin => 'Iespējot spraudni';

  @override
  String get adminPluginSettingsPage => 'Spraudņa iestatījumu lapa';

  @override
  String get adminRevisionHistory => 'Pārskatīšanas vēsture';

  @override
  String get adminNoChangelog => 'Nav pieejams izmaiņu žurnāls.';

  @override
  String get adminRemoveRepository => 'Noņemt repozitoriju';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Vai tiešām vēlaties noņemt \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Neizdevās saglabāt krātuves: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Neizdevās ielādēt krātuves: $error';
  }

  @override
  String get adminRepositoryNameHint => 'piem. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'Repozitorija URL';

  @override
  String get adminAddEntry => 'Pievienot ierakstu';

  @override
  String get adminInvalidUrl => 'Nederīgs URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Nevar ielādēt spraudņa iestatījumus: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Nevarēja atvērt $uri';
  }

  @override
  String get adminOpenInBrowser => 'Atvērt pārlūkprogrammā';

  @override
  String get adminOpenExternally => 'Atvērt ārēji';

  @override
  String get adminGeneralSettings => 'Vispārīgi iestatījumi';

  @override
  String get adminServerName => 'Servera nosaukums';

  @override
  String get adminPreferredMetadataCountry => 'Vēlamā metadatu valsts';

  @override
  String get adminCachePath => 'Kešatmiņas ceļš';

  @override
  String get adminMetadataPath => 'Metadatu ceļš';

  @override
  String get adminLibraryScanConcurrency =>
      'Bibliotēkas skenēšanas vienlaicīgums';

  @override
  String get adminParallelImageEncodingLimit =>
      'Paralēlā attēla kodēšanas ierobežojums';

  @override
  String get adminSlowResponseThreshold => 'Lēnas reakcijas slieksnis (ms)';

  @override
  String get adminBrandingSaved => 'Zīmola iestatījumi ir saglabāti';

  @override
  String get adminBrandingLoadFailed => 'Neizdevās ielādēt zīmola iestatījumus';

  @override
  String get adminLoginDisclaimer => 'Pieteikšanās atruna';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML tiek parādīts zem pieteikšanās veidlapas';

  @override
  String get adminCustomCss => 'Pielāgots CSS';

  @override
  String get adminCustomCssHint =>
      'Pielāgots CSS, kas tiek lietots tīmekļa saskarnē';

  @override
  String get adminEnableSplashScreen => 'Iespējot uzplaiksnījumu ekrānu';

  @override
  String get adminStreamingSaved => 'Straumēšanas iestatījumi ir saglabāti';

  @override
  String get adminStreamingLoadFailed =>
      'Neizdevās ielādēt straumēšanas iestatījumus';

  @override
  String get adminStreamingDescription =>
      'Iestatiet globālos straumēšanas bitu pārraides ātruma ierobežojumus attāliem savienojumiem.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Attālā klienta bitu pārraides ātruma ierobežojums (Mb/s)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Atstājiet tukšu vai 0, lai neierobežotu';

  @override
  String get adminPlaybackSaved => 'Atskaņošanas iestatījumi ir saglabāti';

  @override
  String get adminPlaybackLoadFailed =>
      'Neizdevās ielādēt atskaņošanas iestatījumus';

  @override
  String get adminPlaybackTranscoding => 'Atskaņošana / pārkodēšana';

  @override
  String get adminHardwareAcceleration => 'Aparatūras paātrinājums';

  @override
  String get adminVaapiDevice => 'VA-API ierīce';

  @override
  String get adminEnableHardwareEncoding => 'Iespējot aparatūras kodējumu';

  @override
  String get adminEnableHardwareDecoding => 'Iespējot aparatūras dekodēšanu:';

  @override
  String get adminEncodingThreads => 'Kodēšanas pavedieni';

  @override
  String get adminAutomatic => '0 = automātiski';

  @override
  String get adminTranscodingTempPath => 'Pārkodēšanas temp ceļš';

  @override
  String get adminEnableFallbackFont => 'Iespējot atkāpšanās fontu';

  @override
  String get adminFallbackFontPath => 'Atkāpšanās fonta ceļš';

  @override
  String get adminAllowSegmentDeletion => 'Atļaut segmenta dzēšanu';

  @override
  String get adminSegmentKeepSeconds => 'Segmenta saglabāšana (sekundēs)';

  @override
  String get adminThrottleBuffering => 'Droseles buferizācija';

  @override
  String get adminTrickplaySaved => 'Trickplay iestatījumi ir saglabāti';

  @override
  String get adminTrickplayLoadFailed =>
      'Neizdevās ielādēt Trickplay iestatījumus';

  @override
  String get adminEnableHardwareAcceleration =>
      'Iespējot aparatūras paātrinājumu';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Iespējot tikai atslēgas rāmja izvilkšanu';

  @override
  String get adminKeyFrameSubtitle => 'Ātrāka, bet zemāka precizitāte';

  @override
  String get adminScanBehavior => 'Skenēšanas uzvedība';

  @override
  String get adminProcessPriority => 'Procesa prioritāte';

  @override
  String get adminImageSettings => 'Attēla iestatījumi';

  @override
  String get adminIntervalMs => 'Intervāls (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Cik bieži uzņemt kadrus';

  @override
  String get adminWidthResolutions => 'Platuma izšķirtspējas';

  @override
  String get adminTileWidth => 'Flīžu platums';

  @override
  String get adminTileHeight => 'Flīžu augstums';

  @override
  String get adminQualitySubtitle =>
      'Zemākas vērtības = labāka kvalitāte, lielāki faili';

  @override
  String get adminProcessThreads => 'Apstrādājiet pavedienus';

  @override
  String get adminResumeSaved => 'Atsākšanas iestatījumi ir saglabāti';

  @override
  String get adminResumeLoadFailed =>
      'Neizdevās ielādēt atsākšanas iestatījumus';

  @override
  String get adminResumeDescription =>
      'Konfigurējiet, kad saturs ir jāatzīmē kā daļēji vai pilnībā atskaņots.';

  @override
  String get adminMinResumePercentage => 'Minimālais atsākšanas procents';

  @override
  String get adminMinResumeSubtitle =>
      'Lai saglabātu progresu, saturs ir jāatskaņo, pārsniedzot šo procentuālo daļu';

  @override
  String get adminMaxResumePercentage => 'Maksimālais atsākšanas procents';

  @override
  String get adminMaxResumeSubtitle =>
      'Pēc šī procentuālā daudzuma saturs tiek uzskatīts par pilnībā atskaņotu';

  @override
  String get adminMinResumeDuration =>
      'Minimālais atsākšanas ilgums (sekundēs)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Vienumus, kas ir īsāki par šo, nevar atsākt';

  @override
  String get audiobooks => 'Audiogrāmatas';

  @override
  String get adminMinAudiobookResume =>
      'Minimālais audiogrāmatas atsākšanas procents';

  @override
  String get adminMaxAudiobookResume =>
      'Maksimālais audiogrāmatas atsākšanas procents';

  @override
  String get adminNetworkingSaved =>
      'Tīkla iestatījumi ir saglabāti. Var būt nepieciešama servera restartēšana.';

  @override
  String get adminNetworkingLoadFailed =>
      'Neizdevās ielādēt tīkla iestatījumus';

  @override
  String get adminNetworkingWarning =>
      'Lai veiktu izmaiņas tīkla iestatījumos, var būt nepieciešama servera restartēšana.';

  @override
  String get adminEnableRemoteAccess => 'Iespējot attālo piekļuvi';

  @override
  String get ports => 'Ostas';

  @override
  String get adminHttpPort => 'HTTP ports';

  @override
  String get adminHttpsPort => 'HTTPS ports';

  @override
  String get adminPublicHttpsPort => 'Publisks HTTPS ports';

  @override
  String get adminBaseUrl => 'Pamata URL';

  @override
  String get adminBaseUrlHint => 'piem. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Iespējot HTTPS';

  @override
  String get adminLocalNetwork => 'Vietējais tīkls';

  @override
  String get adminLocalNetworkAddresses => 'Vietējā tīkla adreses';

  @override
  String get adminKnownProxies => 'Zināmi starpniekserveri';

  @override
  String get adminRemoteIpFilter => 'Attālais IP filtrs';

  @override
  String get adminRemoteIpFilterEntries => 'Attālais IP filtrs';

  @override
  String get adminCertificatePath => 'Sertifikāta ceļš';

  @override
  String get whitelist => 'Baltais saraksts';

  @override
  String get blacklist => 'Melnais saraksts';

  @override
  String get notSet => 'Nav iestatīts';

  @override
  String get adminMetadataSaved => 'Metadati saglabāti';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Neizdevās ielādēt metadatus: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Neizdevās saglabāt metadatus: $error';
  }

  @override
  String get adminRefreshMetadata => 'Atsvaidziniet metadatus';

  @override
  String get recursive => 'Rekursīvs';

  @override
  String get adminReplaceAllMetadata => 'Aizstāt visus metadatus';

  @override
  String get adminReplaceAllImages => 'Aizstāt visus attēlus';

  @override
  String get adminMetadataRefreshRequested =>
      'Pieprasīta metadatu atsvaidzināšana';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Neizdevās atsvaidzināt metadatus: $error';
  }

  @override
  String get adminNoRemoteMatches =>
      'Nav atrasta neviena attālināta atbilstība';

  @override
  String get adminRemoteResults => 'Attālinātie rezultāti';

  @override
  String get adminRemoteMetadataApplied => 'Lietoti attālie metadati';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Attālā meklēšana neizdevās: $error';
  }

  @override
  String get adminUpdateContentType => 'Atjaunināt satura veidu';

  @override
  String get adminContentType => 'Satura veids';

  @override
  String get adminContentTypeUpdated => 'Satura veids atjaunināts';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Neizdevās atjaunināt satura veidu: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Neizdevās ielādēt metadatu redaktoru';

  @override
  String get adminNoPeopleEntries => 'Nav personu ierakstu';

  @override
  String get adminNoExternalIds => 'Ārējie ID nav pieejami';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType attēls ir atjaunināts';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Neizdevās lejupielādēt attēlu: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Neatbalstīts attēla formāts';

  @override
  String get adminImageReadFailed => 'Neizdevās nolasīt atlasīto attēlu';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType attēls ir augšupielādēts';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Neizdevās augšupielādēt attēlu: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Dzēst $imageType attēlu';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType attēls ir izdzēsts';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Neizdevās izdzēst attēlu: $error';
  }

  @override
  String get adminAllProviders => 'Visi pakalpojumu sniedzēji';

  @override
  String get adminNoRemoteImages => 'Nav atrasts neviens attālais attēls';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Uztvērēja atklāšana neizdevās: $error';
  }

  @override
  String get adminAddTuner => 'Pievienojiet uztvērēju';

  @override
  String get adminEditTuner => 'Rediģēt uztvērēju';

  @override
  String get adminTunerTypeM3u => 'M3U uztvērējs';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Fails vai URL';

  @override
  String get adminTunerIpAddress => 'Uztvērēja IP adrese';

  @override
  String get adminTunerFriendlyName => 'Draudzīgais nosaukums';

  @override
  String get adminTunerUserAgent => 'Lietotāja aģents';

  @override
  String get adminTunerCount => 'Vienlaicīgo savienojumu ierobežojums';

  @override
  String get adminTunerCountHelp =>
      'Maksimālais straumju skaits, ko uztvērējs atļauj vienlaikus. Iestatiet 0, lai būtu neierobežots.';

  @override
  String get adminTunerFallbackBitrate =>
      'Rezerves maksimālais straumēšanas bitu ātrums';

  @override
  String get adminTunerImportFavoritesOnly => 'Importēt tikai izlases kanālus';

  @override
  String get adminTunerAllowHwTranscoding => 'Atļaut aparatūras pārkodēšanu';

  @override
  String get adminTunerAllowFmp4 => 'Atļaut fMP4 pārkodēšanas konteineru';

  @override
  String get adminTunerAllowStreamSharing => 'Atļaut straumes koplietošanu';

  @override
  String get adminTunerEnableStreamLooping => 'Iespējot straumes atkārtošanu';

  @override
  String get adminTunerIgnoreDts => 'Ignorēt DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Nolasīt ievadi ar dabisko kadru nomaiņas ātrumu';

  @override
  String get adminEditProvider => 'Rediģēt nodrošinātāju';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Fails vai URL';

  @override
  String get adminXmltvMoviePrefix => 'Filmu prefikss';

  @override
  String get adminXmltvMovieCategories => 'Filmu kategorijas';

  @override
  String get adminXmltvCategoriesHelp =>
      'Vairākas kategorijas atdaliet ar vertikālu svītru.';

  @override
  String get adminXmltvKidsCategories => 'Bērnu kategorijas';

  @override
  String get adminXmltvNewsCategories => 'Ziņu kategorijas';

  @override
  String get adminXmltvSportsCategories => 'Sporta kategorijas';

  @override
  String get adminSdUsername => 'Lietotājvārds';

  @override
  String get adminSdPassword => 'Parole';

  @override
  String get adminSdCountry => 'Valsts';

  @override
  String get adminSdCountrySelect => 'Izvēlieties valsti';

  @override
  String get adminSdPostalCode => 'Pasta indekss';

  @override
  String get adminSdGetListings => 'Iegūt sarakstus';

  @override
  String get adminSdListings => 'Saraksti';

  @override
  String get adminEnableAllTuners => 'Iespējot visus uztvērējus';

  @override
  String get adminTunerType => 'Uztvērēja tips';

  @override
  String get adminTunerAdded => 'Pievienots uztvērējs';

  @override
  String adminTunerAddFailed(String error) {
    return 'Neizdevās pievienot uztvērēju: $error';
  }

  @override
  String get adminAddGuideProvider => 'Pievienot ceļveža nodrošinātāju';

  @override
  String get adminProviderType => 'Pakalpojumu sniedzēja veids';

  @override
  String get adminProviderAdded => 'Pakalpojumu sniedzējs ir pievienots';

  @override
  String adminProviderAddFailed(String error) {
    return 'Neizdevās pievienot pakalpojumu sniedzēju: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Neizdevās noņemt uztvērēju: $error';
  }

  @override
  String get adminTunerResetRequested => 'Pieprasīta uztvērēja atiestatīšana';

  @override
  String adminTunerResetFailed(String error) {
    return 'Neizdevās atiestatīt uztvērēju: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Šāda veida uztvērējs neatbalsta atiestatīšanu.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Neizdevās noņemt pakalpojumu sniedzēju: $error';
  }

  @override
  String get adminRecordingSettings => 'Ierakstīšanas iestatījumi';

  @override
  String get adminPrePadding => 'Iepriekšējais polsterējums (minūtes)';

  @override
  String get adminPostPadding => 'Pēcaizpildīšana (minūtes)';

  @override
  String get adminRecordingPath => 'Ierakstīšanas ceļš';

  @override
  String get adminSeriesRecordingPath => 'Sērijas ierakstīšanas ceļš';

  @override
  String get adminMovieRecordingPath => 'Filmu ierakstīšanas ceļš';

  @override
  String get adminGuideDays => 'Programmas datu dienas';

  @override
  String get adminGuideDaysAuto => 'Automātiski';

  @override
  String adminGuideDaysValue(int days) {
    return '$days d.';
  }

  @override
  String get adminRecordingPostProcessor =>
      'Pēcapstrādes lietojumprogrammas ceļš';

  @override
  String get adminRecordingPostProcessorArgs => 'Pēcapstrādes argumenti';

  @override
  String get adminSaveRecordingNfo => 'Saglabāt ierakstu NFO metadatus';

  @override
  String get adminSaveRecordingImages => 'Saglabāt ierakstu attēlus';

  @override
  String get adminLiveTvSectionTiming => 'Laiks';

  @override
  String get adminLiveTvSectionPaths => 'Ierakstīšanas ceļi';

  @override
  String get adminLiveTvSectionPostProcessing => 'Pēcapstrāde';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Programmas dati: $value';
  }

  @override
  String get adminRecordingSettingsSaved =>
      'Ierakstīšanas iestatījumi saglabāti';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Neizdevās saglabāt iestatījumus: $error';
  }

  @override
  String get adminSetChannelMappings => 'Iestatiet kanālu kartējumus';

  @override
  String get adminMappingJson => 'JSON kartēšana';

  @override
  String get adminMappingJsonHint =>
      'Piemērs: JSON lietderīgās slodzes kartēšana';

  @override
  String get adminChannelMappingsUpdated => 'Kanālu kartējumi ir atjaunināti';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Neizdevās atjaunināt kartējumus: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Neizdevās ielādēt TV tiešraides administrāciju';

  @override
  String get adminTunerDevices => 'Uztvērēja ierīces';

  @override
  String get adminNoTunerHosts =>
      'Nav konfigurēts neviens uztvērēja saimniekdators';

  @override
  String get adminGuideProviders => 'Ceļvežu sniedzēji';

  @override
  String get adminRefreshGuideData => 'Atsvaidzināt programmas datus';

  @override
  String get adminGuideRefreshStarted =>
      'Uzsākta programmas datu atsvaidzināšana';

  @override
  String get adminGuideRefreshUnavailable =>
      'Programmas atsvaidzināšanas uzdevums šajā serverī nav pieejams.';

  @override
  String get adminAddProvider => 'Pievienot nodrošinātāju';

  @override
  String get adminNoListingProviders =>
      'Nav konfigurēts neviens ierakstu nodrošinātājs';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Ierakstīšanas ceļš: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Sērijas ceļš: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Iepriekšējais pildījums: $minutes min';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Pēcpildījums: $minutes min';
  }

  @override
  String get adminTunerDiscovery => 'Uztvērēja atklāšana';

  @override
  String get adminChannelMappings => 'Kanālu kartējumi';

  @override
  String get adminNoDiscoveredTuners => 'Vēl nav atklātu uztvērēju';

  @override
  String get adminSettingsSaved => 'Iestatījumi saglabāti';

  @override
  String get adminBackupsNotAvailable =>
      'Dublējumkopijas šajā servera versijā nav pieejamas.';

  @override
  String get adminRestoreWarning1 =>
      'Atjaunojot, VISI pašreizējie servera dati tiks aizstāti ar rezerves datiem.';

  @override
  String get adminRestoreWarning2 =>
      'Pašreizējie servera iestatījumi, lietotāji un bibliotēkas dati tiks pārrakstīti.';

  @override
  String get adminRestoreWarning3 =>
      'Pēc atjaunošanas serveris tiks restartēts.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Vai atjaunot dublējumu $name tūlīt?';
  }

  @override
  String get adminRestoreRequested =>
      'Pieprasīta atjaunošana. Servera restartēšana var atvienot šo sesiju.';

  @override
  String get adminBackupsTitle => 'Dublējumkopijas';

  @override
  String get adminUnknownDate => 'Nezināms datums';

  @override
  String get adminUnnamedBackup => 'Dublējums bez nosaukuma';

  @override
  String get adminLiveTvNotAvailable =>
      'TV tiešraides administrēšana šajā servera versijā nav pieejama.';

  @override
  String get adminLiveTvTitle => 'TV tiešraides administrācija';

  @override
  String get adminApply => 'Lietot';

  @override
  String get adminNotSet => 'Nav iestatīts';

  @override
  String get adminReset => 'Atiestatīt';

  @override
  String get adminLogsTitle => 'Servera žurnāli';

  @override
  String get adminLogsNewestFirst => 'Jaunākie vispirms';

  @override
  String get adminLogsOldestFirst => 'Vecākais pirmais';

  @override
  String get adminLogsJustNow => 'Tikai tagad';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'Pirms $minutes@min';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'Pirms $hours@h';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d pirms';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Neizdevās ielādēt $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count atbilst';
  }

  @override
  String get adminLogViewerNoMatches => 'Nav atbilstošu līniju';

  @override
  String get adminMetadataEditorTitle => 'Metadatu redaktors';

  @override
  String get adminMetadataIdentify => 'Identificēt';

  @override
  String get adminMetadataType => 'Tips';

  @override
  String get adminMetadataDetails => 'Sīkāka informācija';

  @override
  String get adminMetadataExternalIds => 'Ārējie ID';

  @override
  String get adminMetadataImages => 'Attēli';

  @override
  String get adminMetadataFieldTitle => 'Nosaukums';

  @override
  String get adminMetadataFieldSortTitle => 'Kārtot virsrakstu';

  @override
  String get adminMetadataFieldOriginalTitle => 'Oriģinālais nosaukums';

  @override
  String get adminMetadataFieldPremiereDate =>
      'Pirmizrādes datums (GGGG-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Beigu datums (GGGG-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Ražošanas gads';

  @override
  String get adminMetadataFieldOfficialRating => 'Oficiālais vērtējums';

  @override
  String get adminMetadataFieldCommunityRating => 'Kopienas vērtējums';

  @override
  String get adminMetadataFieldCriticRating => 'Kritiķu vērtējums';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Sauklis';

  @override
  String get adminMetadataFieldOverview => 'Pārskats';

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
  String get adminMetadataTags => 'Tagi';

  @override
  String get adminMetadataStudios => 'Studijas';

  @override
  String get adminMetadataPeople => 'Cilvēki';

  @override
  String get adminMetadataAddGenre => 'Pievienojiet žanru';

  @override
  String get adminMetadataAddTag => 'Pievienot tagu';

  @override
  String get adminMetadataAddStudio => 'Pievienojiet studiju';

  @override
  String get adminMetadataAddPerson => 'Pievienot personu';

  @override
  String get adminMetadataEditPerson => 'Rediģēt personu';

  @override
  String get adminMetadataRole => 'Loma';

  @override
  String get adminMetadataImagePrimary => 'Primārais';

  @override
  String get adminMetadataImageBackdrop => 'Fons';

  @override
  String get adminMetadataImageLogo => 'Logotips';

  @override
  String get adminMetadataImageBanner => 'Reklāmkarogs';

  @override
  String get adminMetadataImageThumb => 'Īkšķis';

  @override
  String get adminMetadataRecursive => 'Rekursīvs';

  @override
  String get adminMetadataProvider => 'Pakalpojumu sniedzējs';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType attēls ir atjaunināts';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType attēls ir augšupielādēts';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType attēls ir izdzēsts';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Neizdevās lejupielādēt attēlu: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Neizdevās nolasīt atlasīto attēlu';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Neizdevās augšupielādēt attēlu: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Dzēst $imageType attēlu';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Tādējādi no vienuma tiek noņemts pašreizējais attēls.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Neizdevās izdzēst attēlu: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Izvēlieties $imageType attēlu';
  }

  @override
  String get adminMetadataUpload => 'Augšupielādēt';

  @override
  String get adminMetadataUpdate => 'Atjaunināt';

  @override
  String get adminMetadataRemoteImage => 'Attālināts attēls';

  @override
  String get adminPluginsInstalled => 'Uzstādīts';

  @override
  String get adminPluginsCatalog => 'Katalogs';

  @override
  String get adminPluginsActive => 'Aktīvs';

  @override
  String get adminPluginsRestart => 'Restartēt';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Neviens spraudnis neatbilst jūsu meklēšanas vaicājumam';

  @override
  String get adminPluginsNoneInstalled => 'Nav instalēts neviens spraudnis';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Atjauninājums pieejams: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Pieejams atjauninājums';

  @override
  String get adminPluginsPendingRemoval => 'Gaida noņemšanu pēc restartēšanas';

  @override
  String get adminPluginsChangesPending => 'Izmaiņas gaida restartēšanu';

  @override
  String get adminPluginsEnable => 'Iespējot';

  @override
  String get adminPluginsDisable => 'Atspējot';

  @override
  String get adminPluginsInstallUpdate => 'Instalējiet atjauninājumu';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Instalējiet atjauninājumu (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Neviena pakotne neatbilst jūsu meklēšanas vaicājumam';

  @override
  String get adminPluginsCatalogEmpty => 'Paciņas nav pieejamas';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" tiek instalēts...';
  }

  @override
  String get adminPluginDetailExperimental => 'Eksperimentālā integrācija';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Spraudņa iestatījumu integrācija joprojām ir eksperimentāla. Daži lauki vai izkārtojumi vēl var netikt renderēti pareizi.';

  @override
  String get adminPluginDetailToggle404 =>
      'Neizdevās pārslēgt spraudni. Serveris nevarēja atrast šo spraudņa versiju. Mēģiniet atsvaidzināt spraudņus un pēc tam mēģiniet vēlreiz.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Neizdevās pārslēgt spraudni. Lūdzu, pārbaudiet servera žurnālus, lai iegūtu sīkāku informāciju.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Iestatījumi';
  }

  @override
  String get adminPluginDetailDetails => 'Sīkāka informācija';

  @override
  String get adminPluginDetailDeveloper => 'Izstrādātājs';

  @override
  String get adminPluginDetailRepository => 'Repozitorijs';

  @override
  String get adminPluginDetailBundled => 'Komplektā';

  @override
  String get adminPluginDetailEnablePlugin => 'Iespējot spraudni';

  @override
  String get adminPluginDetailRestartRequired =>
      'Lai izmaiņas stātos spēkā, ir jārestartē serveris.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Šis spraudnis tiks noņemts pēc servera restartēšanas.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Šis spraudnis ir nepareizi darbojies un var nedarboties pareizi.';

  @override
  String get adminPluginDetailNotSupported =>
      'Pašreizējā servera versija šo spraudni neatbalsta.';

  @override
  String get adminPluginDetailSuperseded =>
      'Šis spraudnis ir aizstāts ar jaunāku versiju.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Neizdevās ielādēt krātuves: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Noņemt repozitoriju';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Vai tiešām vēlaties noņemt \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Noņemt';

  @override
  String adminReposSaveFailed(String error) {
    return 'Neizdevās saglabāt krātuves: $error';
  }

  @override
  String get adminReposEmpty => 'Nav konfigurētu repozitoriju';

  @override
  String get adminReposEmptySubtitle =>
      'Pievienojiet repozitoriju, lai pārlūkotu pieejamos spraudņus';

  @override
  String get adminReposUnnamed => '(bez nosaukuma)';

  @override
  String get adminReposEditTitle => 'Rediģēt repozitoriju';

  @override
  String get adminReposAddTitle => 'Pievienot repozitoriju';

  @override
  String get adminReposUrl => 'Repozitorija URL';

  @override
  String get adminReposNameHint => 'piem. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'Nederīgs URL';

  @override
  String get adminGeneralSettingsTitle => 'Vispārīgi iestatījumi';

  @override
  String get adminGeneralMetadataLanguage => 'Vēlamā metadatu valoda';

  @override
  String get adminGeneralMetadataLanguageHint => 'piem. lv, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Vēlamā metadatu valsts';

  @override
  String get adminGeneralMetadataCountryHint => 'piem. ASV, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Bibliotēkas skenēšanas vienlaicīgums';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Paralēlā attēla kodēšanas ierobežojums';

  @override
  String get adminUnknownError => 'Nezināma kļūda';

  @override
  String get adminBrowse => 'Pārlūkot';

  @override
  String get adminCloseBrowser => 'Aizveriet pārlūkprogrammu';

  @override
  String get adminNetworkingTitle => 'Tīklošana';

  @override
  String get adminNetworkingRestartWarning =>
      'Lai veiktu izmaiņas tīkla iestatījumos, var būt nepieciešama servera restartēšana.';

  @override
  String get adminNetworkingRemoteAccess => 'Iespējot attālo piekļuvi';

  @override
  String get adminNetworkingPorts => 'Ostas';

  @override
  String get adminNetworkingHttpPort => 'HTTP ports';

  @override
  String get adminNetworkingHttpsPort => 'HTTPS ports';

  @override
  String get adminNetworkingEnableHttps => 'Iespējot HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Vietējais tīkls';

  @override
  String get adminNetworkingLocalAddresses => 'Vietējā tīkla adreses';

  @override
  String get adminNetworkingAddressHint => 'piem. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Zināmi starpniekserveri';

  @override
  String get adminNetworkingProxyHint => 'piem. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Baltais saraksts';

  @override
  String get adminNetworkingBlacklist => 'Melnais saraksts';

  @override
  String get adminNetworkingAddEntry => 'Pievienot ierakstu';

  @override
  String get adminBrandingTitle => 'Brendings';

  @override
  String get adminBrandingLoginDisclaimer => 'Pieteikšanās atruna';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML tiek parādīts zem pieteikšanās veidlapas';

  @override
  String get adminBrandingCustomCss => 'Pielāgots CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Pielāgots CSS, kas tiek lietots tīmekļa saskarnē';

  @override
  String get adminBrandingEnableSplash => 'Iespējot uzplaiksnījumu ekrānu';

  @override
  String get adminBrandingSplashUpload => 'Augšupielādēt attēlu';

  @override
  String get adminBrandingSplashUploaded => 'Sveiciena ekrāns atjaunināts';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Neizdevās augšupielādēt sveiciena ekrānu';

  @override
  String get adminBrandingSplashDeleted => 'Sveiciena ekrāns noņemts';

  @override
  String get adminBrandingNoSplash => 'Nav pielāgota sveiciena ekrāna';

  @override
  String get adminPlaybackHwAccel => 'Aparatūras paātrinājums';

  @override
  String get adminPlaybackHwAccelLabel => 'Aparatūras paātrinājums';

  @override
  String get adminPlaybackEnableHwEncoding => 'Iespējot aparatūras kodējumu';

  @override
  String get adminPlaybackEnableHwDecoding => 'Iespējot aparatūras dekodēšanu:';

  @override
  String get adminPlaybackQsvDevice => 'QSV ierīce';

  @override
  String get adminPlaybackEnhancedNvdec => 'Iespējot uzlaboto NVDEC dekodētāju';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Dot priekšroku sistēmas aparatūras dekodētājam';

  @override
  String get adminPlaybackColorDepth => 'Aparatūras dekodēšanas krāsu dziļums';

  @override
  String get adminPlaybackColorDepth10Hevc => '10 bitu HEVC dekodēšana';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10 bitu VP9 dekodēšana';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10 bitu dekodēšana';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12 bitu dekodēšana';

  @override
  String get adminPlaybackHwEncodingSection => 'Aparatūras kodēšana';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Atļaut HEVC kodēšanu';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Atļaut AV1 kodēšanu';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Iespējot Intel mazjaudas H.264 kodētāju';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Iespējot Intel mazjaudas HEVC kodētāju';

  @override
  String get adminPlaybackToneMapping => 'Toņu kartēšana';

  @override
  String get adminPlaybackEnableTonemapping => 'Iespējot toņu kartēšanu';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Iespējot VPP toņu kartēšanu';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Iespējot VideoToolbox toņu kartēšanu';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Toņu kartēšanas algoritms';

  @override
  String get adminPlaybackTonemappingMode => 'Toņu kartēšanas režīms';

  @override
  String get adminPlaybackTonemappingRange => 'Toņu kartēšanas diapazons';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Toņu kartēšanas piesātinājuma samazināšana';

  @override
  String get adminPlaybackTonemappingPeak => 'Toņu kartēšanas maksimums';

  @override
  String get adminPlaybackTonemappingParam => 'Toņu kartēšanas parametrs';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP toņu kartēšanas spilgtums';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP toņu kartēšanas kontrasts';

  @override
  String get adminPlaybackPresetsQuality => 'Sagataves un kvalitāte';

  @override
  String get adminPlaybackEncoderPreset => 'Kodētāja sagatave';

  @override
  String get adminPlaybackH264Crf => 'H.264 kodēšanas CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) kodēšanas CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Rindpārlēces novēršanas metode';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Dubultot kadru nomaiņas ātrumu, novēršot rindpārlēci';

  @override
  String get adminPlaybackAudioSection => 'Audio';

  @override
  String get adminPlaybackEnableAudioVbr => 'Iespējot audio VBR kodēšanu';

  @override
  String get adminPlaybackDownmixBoost => 'Audio samiksēšanas pastiprinājums';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Stereo samiksēšanas algoritms';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Maksimālais multipleksēšanas rindas izmērs';

  @override
  String get adminPlaybackAutoOption => 'Automātiski';

  @override
  String get adminPlaybackEncoding => 'Kodēšana';

  @override
  String get adminPlaybackEncodingThreads => 'Kodēšanas pavedieni';

  @override
  String get adminPlaybackFallbackFont => 'Iespējot atkāpšanās fontu';

  @override
  String get adminPlaybackFallbackFontPath => 'Atkāpšanās fonta ceļš';

  @override
  String get adminPlaybackStreaming => 'Straumēšana';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Audiogrāmatas';

  @override
  String get adminResumeMinAudiobookPct =>
      'Minimālais audiogrāmatas atsākšanas procents';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Maksimālais audiogrāmatas atsākšanas procents';

  @override
  String get adminStreamingBitrateLimit =>
      'Attālā klienta bitu pārraides ātruma ierobežojums (Mb/s)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Atstājiet tukšu vai 0, lai neierobežotu';

  @override
  String get adminTrickplayHwAccel => 'Iespējot aparatūras paātrinājumu';

  @override
  String get adminTrickplayHwEncoding => 'Iespējot aparatūras kodējumu';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Iespējot tikai atslēgas rāmja izvilkšanu';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Ātrāka, bet zemāka precizitāte';

  @override
  String get adminTrickplayNonBlocking => 'Nebloķējošs';

  @override
  String get adminTrickplayBlocking => 'Bloķēšana';

  @override
  String get adminTrickplayPriorityHigh => 'Augsts';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Virs parastā';

  @override
  String get adminTrickplayPriorityNormal => 'Normāls';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Zem normas';

  @override
  String get adminTrickplayPriorityIdle => 'Dīkstāvē';

  @override
  String get adminTrickplayImageSettings => 'Attēla iestatījumi';

  @override
  String get adminTrickplayInterval => 'Intervāls (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Cik bieži uzņemt kadrus';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Ar komatu atdalīti pikseļu platumi (piem., 320)';

  @override
  String get adminTrickplayQuality => 'Kvalitāte';

  @override
  String get adminTrickplayQScale => 'Kvalitātes skala';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Zemākas vērtības = labāka kvalitāte, lielāki faili';

  @override
  String get adminTrickplayJpegQuality => 'JPEG kvalitāte';

  @override
  String get adminTrickplayProcessing => 'Apstrāde';

  @override
  String get adminTasksEmpty => 'Nav atrasts neviens ieplānots uzdevums';

  @override
  String get adminTasksNoFilterMatch =>
      'Neviens uzdevums neatbilst pašreizējam filtram';

  @override
  String get adminTaskCancelling => 'Notiek atcelšana...';

  @override
  String get adminTaskRunning => 'Skriešana...';

  @override
  String get adminTaskNeverRun => 'Nekad neskrien';

  @override
  String get adminTaskStop => 'Apturēt';

  @override
  String get adminRunningTasks => 'Aktīvie uzdevumi';

  @override
  String get adminTaskRun => 'Skrien';

  @override
  String get adminTaskDetailLastExecution => 'Pēdējā izpilde';

  @override
  String get adminTaskDetailStarted => 'Sākts';

  @override
  String get adminTaskDetailEnded => 'Beigās';

  @override
  String get adminTaskDetailDuration => 'Ilgums';

  @override
  String get adminTaskDetailErrorLabel => 'Kļūda:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Katru dienu $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Ik pēc $day $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Katru $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'Lietojumprogrammas palaišanas laikā';

  @override
  String get adminTaskTriggerTypeDaily => 'Ikdienas';

  @override
  String get adminTaskTriggerTypeWeekly => 'Iknedēļas';

  @override
  String get adminTaskTriggerTypeInterval => 'Uz intervālu';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervāls';

  @override
  String get adminTaskTriggerEveryHour => 'Katru stundu';

  @override
  String get adminTaskTriggerEvery6Hours => 'Ik pēc 6 stundām';

  @override
  String get adminTaskTriggerEvery12Hours => 'Ik pēc 12 stundām';

  @override
  String get adminTaskTriggerEvery24Hours => 'Ik pēc 24 stundām';

  @override
  String get adminTaskTriggerEvery2Days => 'Ik pēc 2 dienām';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stundas',
      one: '$count stunda',
      zero: '$count stundu',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Laiks';

  @override
  String get adminTaskTriggerNoLimit => 'Nav ierobežojumu';

  @override
  String get adminActivityJustNow => 'Tikai tagad';

  @override
  String get adminActivityLastHour => 'Pēdējā stunda';

  @override
  String get adminActivityToday => 'Šodien';

  @override
  String get adminActivityYesterday => 'vakar';

  @override
  String get adminActivityOlder => 'Vecāks';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d pirms';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'Pirms $hours@h';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'Pirms $minutes@min';
  }

  @override
  String get adminActivityNow => 'tagad';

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
    return '$days d.';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month-$day';
  }

  @override
  String get adminTrickplayDescription =>
      'Konfigurējiet Trickplay attēlu ģenerēšanu pārtīšanas priekšskatījuma sīktēliem.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Publisks HTTPS ports';

  @override
  String get adminNetworkingBaseUrl => 'Pamata URL';

  @override
  String get adminNetworkingBaseUrlHint => 'piem. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Publiskais HTTP ports';

  @override
  String get adminNetworkingRequireHttps => 'Pieprasīt HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Novirzīt visus attālinātos pieprasījumus uz HTTPS. Nedarbojas, ja serverim nav derīga sertifikāta.';

  @override
  String get adminNetworkingCertPassword => 'Sertifikāta parole';

  @override
  String get adminNetworkingIpSettings => 'IP iestatījumi';

  @override
  String get adminNetworkingEnableIpv4 => 'Iespējot IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Iespējot IPv6';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Iespējot automātisku portu kartēšanu';

  @override
  String get adminNetworkingLocalSubnets => 'LAN tīkli';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Ar komatiem vai jaunām rindām atdalīts IP adrešu vai CIDR apakštīklu saraksts, ko uzskata par vietējo tīklu.';

  @override
  String get adminNetworkingPublishedUris => 'Publicētie servera URI';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Kartējiet apakštīklu vai adresi uz publicētu URL, piem. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Sertifikāta ceļš';

  @override
  String get adminNetworkingRemoteIpFilter => 'Attālais IP filtrs';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Attālais IP filtrs';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API ierīce';

  @override
  String get adminPlaybackAutomatic => '0 = automātiski';

  @override
  String get adminPlaybackTranscodeTempPath => 'Pārkodēšanas temp ceļš';

  @override
  String get adminPlaybackSegmentDeletion => 'Atļaut segmenta dzēšanu';

  @override
  String get adminPlaybackSegmentKeep => 'Segmenta saglabāšana (sekundēs)';

  @override
  String get adminPlaybackThrottleBuffering => 'Droseles buferizācija';

  @override
  String get adminPlaybackThrottleDelay => 'Ierobežošanas aizture (sekundēs)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Atļaut subtitru iegūšanu reāllaikā';

  @override
  String get adminResumeMinPct => 'Minimālais atsākšanas procents';

  @override
  String get adminResumeMinPctSubtitle =>
      'Lai saglabātu progresu, saturs ir jāatskaņo, pārsniedzot šo procentuālo daļu';

  @override
  String get adminResumeMaxPct => 'Maksimālais atsākšanas procents';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Pēc šī procentuālā daudzuma saturs tiek uzskatīts par pilnībā atskaņotu';

  @override
  String get adminResumeMinDuration =>
      'Minimālais atsākšanas ilgums (sekundēs)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Vienumus, kas ir īsāki par šo, nevar atsākt';

  @override
  String get adminTrickplayScanBehavior => 'Skenēšanas uzvedība';

  @override
  String get adminTrickplayProcessPriority => 'Procesa prioritāte';

  @override
  String get adminTrickplayTileWidth => 'Flīžu platums';

  @override
  String get adminTrickplayTileHeight => 'Flīžu augstums';

  @override
  String get adminTrickplayProcessThreads => 'Apstrādājiet pavedienus';

  @override
  String get adminTrickplayWidthResolutions => 'Platuma izšķirtspējas';

  @override
  String get adminMetadataDefault => 'Noklusējums';

  @override
  String get adminMetadataContentTypeUpdated => 'Satura veids atjaunināts';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Neizdevās atjaunināt satura veidu: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Lēnas reakcijas slieksnis (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Iespējot brīdinājumus par lēnu atbildi';

  @override
  String get adminGeneralQuickConnect => 'Iespējot Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Serveris';

  @override
  String get adminGeneralSectionMetadata => 'Metadati';

  @override
  String get adminGeneralSectionPaths => 'Ceļi';

  @override
  String get adminGeneralSectionPerformance => 'Veiktspēja';

  @override
  String get adminGeneralCachePath => 'Kešatmiņas ceļš';

  @override
  String get adminGeneralMetadataPath => 'Metadatu ceļš';

  @override
  String get adminGeneralServerName => 'Servera nosaukums';

  @override
  String get adminGeneralDisplayLanguage => 'Vēlamā attēlošanas valoda';

  @override
  String get adminSettingsLoadFailed => 'Neizdevās ielādēt iestatījumus';

  @override
  String get adminDiscover => 'Atklājiet';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Neizdevās atjaunināt kartējumus: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Laika ierobežojums: $duration';
  }

  @override
  String get folders => 'Mapes';

  @override
  String get libraries => 'Bibliotēkas';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay ir atspējota';

  @override
  String get syncPlayDisabledMessage =>
      'Iestatījumos iespējojiet SyncPlay, lai izmantotu sinhronizētu atskaņošanu.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Serveris netiek atbalstīts';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay ir nepieciešams Jellyfin serveris. Pašreizējais serveris to neatbalsta.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay grupa';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay grupa';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# dalībnieki',
      one: '# dalībnieks',
      zero: '# dalībnieku',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignorēt gaidīšanu';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Neturiet grupu augšā, kamēr šī ierīce veic buferizāciju';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Turpiniet lokāli, negaidot lēnos dalībniekus';

  @override
  String get syncPlayRepeat => 'Atkārtojiet';

  @override
  String get syncPlayRepeatOne => 'Viens';

  @override
  String get syncPlayShuffleModeShuffled => 'Sajaukts';

  @override
  String get syncPlayShuffleModeSorted => 'Sakārtots';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Sinhronizēt pašreizējo atskaņošanas rindu';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Aizstāt grupas rindu ar to, kas tiek atskaņots lokāli';

  @override
  String get syncPlayLeaveGroup => 'Pamest grupu';

  @override
  String get syncPlayGroupQueue => 'Grupas rinda';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Vienums $index';
  }

  @override
  String get syncPlayPlayNow => 'Spēlējiet tagad';

  @override
  String get syncPlayCreateNewGroup => 'Izveidojiet jaunu grupu';

  @override
  String get syncPlayGroupName => 'Grupas nosaukums';

  @override
  String get syncPlayDefaultGroupName => 'Mana SyncPlay grupa';

  @override
  String get syncPlayCreateGroup => 'Izveidot grupu';

  @override
  String get syncPlayAvailableGroups => 'Pieejamās grupas';

  @override
  String get syncPlayNoGroupsAvailable => 'Nav pieejama neviena grupa';

  @override
  String get syncPlayJoinGroupQuestion => 'Vai pievienoties SyncPlay grupai?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Pievienošanās SyncPlay grupai var aizstāt pašreizējo atskaņošanas rindu. Vai turpināt?';

  @override
  String get syncPlayJoin => 'Pievienojieties';

  @override
  String get syncPlayStateIdle => 'Dīkstāvē';

  @override
  String get syncPlayStateWaiting => 'Gaida';

  @override
  String get syncPlayStatePaused => 'Pauzēts';

  @override
  String get syncPlayStatePlaying => 'Spēlē';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName pievienojās SyncPlay grupai';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName pameta SyncPlay grupu';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay piekļuve liegta';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Jums nav piekļuves vienam vai vairākiem šīs SyncPlay grupas vienumiem. Lūdziet grupas īpašniekam pārbaudīt bibliotēkas atļaujas vai izvēlēties citu rindu.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Notiek atskaņošanas sinhronizēšana ar $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Balss meklēšana nav pieejama.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Šis video netika palaists';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Šis Dolby Vision video netika palaists šajā ierīcē. Vai mēģināt vēlreiz ar šai ierīcei sagatavotu versiju?';

  @override
  String get retryWithTranscode => 'Atskaņot saderīgu versiju';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision netiek atbalstīts';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Šī ierīce nevar tieši rādīt Dolby Vision. Tā vietā atskaņojiet to HDR10 formātā vai atskaņojiet šai ierīcei sagatavotu versiju.';

  @override
  String get rememberMyChoice => 'Atcerieties manu izvēli';

  @override
  String get playHdr10Fallback => 'Atskaņojiet HDR10 atkāpšanos';

  @override
  String get requestTranscode => 'Atskaņot saderīgu versiju';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'atrastas # rindas',
      one: 'atrasta # rinda',
      zero: 'atrasts # rindu',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Skatīt visu';

  @override
  String get noItems => 'Nav vienumu';

  @override
  String get switchUser => 'Pārslēgt lietotāju';

  @override
  String get remoteControl => 'Tālvadības pults';

  @override
  String get mediaBarLoading => 'Notiek multivides joslas ielāde...';

  @override
  String get mediaBarError => 'Multivides joslu neizdevās ielādēt';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Izveidots savienojums ar internetu, bet pašreizējais serveris nav pieejams.';

  @override
  String get offlineNoInternet =>
      'Jūs esat bezsaistē. Ir pieejams tikai lejupielādētais saturs.';

  @override
  String get offlineFileNotAvailable => 'Fails nav pieejams';

  @override
  String get offlineSwitchServer => 'Pārslēgt serveri';

  @override
  String get offlineSavedMedia => 'Saglabātie multivides līdzekļi';

  @override
  String get offlineBannerTitle => 'Jūs esat bezsaistē';

  @override
  String get offlineBannerSubtitle => 'Tiek rādītas jūsu lejupielādes';

  @override
  String get offlineBannerAction => 'Lejupielādes';

  @override
  String get serverUnreachableBannerTitle => 'Nevar sasniegt serveri';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Līdz servera atjaunošanai atskaņo no lejupielādēm';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Attālā atskaņošana';

  @override
  String castControlFailed(String error) {
    return 'Apraides vadība neizdevās: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind vadīklas';
  }

  @override
  String get castDeviceVolume => 'Ierīces skaļums';

  @override
  String get castVolumeUnavailable => 'Nav pieejams';

  @override
  String castStopKind(String kind) {
    return 'Apturēt $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'Subtitri';

  @override
  String get pinConfirmTitle => 'Apstipriniet PIN';

  @override
  String get pinSetTitle => 'Iestatiet PIN';

  @override
  String get pinEnterTitle => 'Ievadiet PIN';

  @override
  String get pinReenterToConfirm =>
      'Atkārtoti ievadiet savu PIN, lai apstiprinātu';

  @override
  String pinEnterNDigit(int length) {
    return 'Ievadiet $length ciparu PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Ievadiet savu $length ciparu PIN';
  }

  @override
  String get pinIncorrect => 'Nepareizs PIN';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'PIN kodi nesakrīt';

  @override
  String get pinForgot => 'Aizmirsāt PIN?';

  @override
  String get pinClear => 'Notīrīt';

  @override
  String get pinBackspace => 'Atpakaļatkāpe';

  @override
  String get quickConnectAuthorized =>
      'Quick Connect pieprasījums apstiprināts.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect kods nav derīgs vai tam beidzies termiņš.';

  @override
  String get quickConnectNotSupported =>
      'Šis serveris neatbalsta Quick Connect.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Neizdevās apstiprināt Quick Connect kodu.';

  @override
  String get quickConnectDisabled => 'Šajā serverī Quick Connect ir atspējots.';

  @override
  String get quickConnectForbidden =>
      'Jūsu konts nevar apstiprināt šo Quick Connect pieprasījumu.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect kods netika atrasts. Mēģiniet jaunu kodu.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect neizdevās: $message';
  }

  @override
  String get quickConnectEnterCode => 'Ievadiet kodu';

  @override
  String get quickConnectAuthorize => 'Autorizēt';

  @override
  String remoteCommandFailed(String error) {
    return 'Komanda neizdevās: $error';
  }

  @override
  String get remoteControlTitle => 'Tālvadības pults';

  @override
  String get remoteFailedToLoadSessions => 'Neizdevās ielādēt sesijas';

  @override
  String get remoteNoSessions => 'Nav kontrolējamu sesiju';

  @override
  String get remoteStartPlayback => 'Sāciet atskaņošanu citā ierīcē';

  @override
  String get unknownUser => 'Nezināms';

  @override
  String get unknownItem => 'Nezināms';

  @override
  String get remoteNothingPlaying => 'Šajā sesijā nekas netiek atskaņots';

  @override
  String get castingStarted => 'Apraide tika sākta atlasītajā ierīcē';

  @override
  String castingFailed(String error) {
    return 'Neizdevās sākt apraidi: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices => 'Nav pieejamas attālās atskaņošanas ierīces.';

  @override
  String get noRemoteDevicesIos =>
      'Nav pieejamas attālās atskaņošanas ierīces.\n\nOperētājsistēmā iOS simulatorā AirPlay mērķi var nebūt pieejami.';

  @override
  String get trackActionPlayNext => 'Spēlēt nākamo';

  @override
  String get trackActionAddToQueue => 'Pievienot rindai';

  @override
  String get trackActionAddToPlaylist => 'Pievienot atskaņošanas sarakstam';

  @override
  String get trackActionCancelDownload => 'Atcelt lejupielādi';

  @override
  String get trackActionDeleteFromPlaylist => 'Dzēst no atskaņošanas saraksta';

  @override
  String get trackActionMoveUp => 'Pārvietot uz augšu';

  @override
  String get trackActionMoveDown => 'Pārvietot uz leju';

  @override
  String get trackActionRemoveFromFavorites => 'Noņemt no izlases';

  @override
  String get trackActionAddToFavorites => 'Pievienot izlasei';

  @override
  String get trackActionGoToAlbum => 'Dodieties uz albumu';

  @override
  String get trackActionGoToArtist => 'Dodieties uz Mākslinieks';

  @override
  String trackActionDownloading(String name) {
    return 'Notiek lejupielāde $name...';
  }

  @override
  String get trackActionDeletedFile => 'Izdzēsts lejupielādētais fails';

  @override
  String get trackActionDeleteFileFailed =>
      'Nevarēja izdzēst lejupielādēto failu';

  @override
  String get shuffleBy => 'Jauktā secībā pēc';

  @override
  String get shuffleSelectLibrary => 'Atlasiet Bibliotēka';

  @override
  String get shuffleSelectGenre => 'Izvēlieties Žanrs';

  @override
  String get shuffleLibrary => 'Bibliotēka';

  @override
  String get shuffleGenre => 'Žanrs';

  @override
  String get shuffleNoLibraries => 'Nav pieejama neviena saderīga bibliotēka.';

  @override
  String get shuffleNoGenres =>
      'Šim jaukšanas režīmam netika atrasts neviens žanrs.';

  @override
  String get posterDisplayTitle => 'Displejs';

  @override
  String get posterImageType => 'Attēla veids';

  @override
  String get imageTypePoster => 'Plakāts';

  @override
  String get imageTypeThumbnail => 'Sīktēls';

  @override
  String get imageTypeBanner => 'Reklāmkarogs';

  @override
  String get playlistAddFailed => 'Neizdevās pievienot atskaņošanas sarakstam';

  @override
  String get playlistCreateFailed => 'Neizdevās izveidot atskaņošanas sarakstu';

  @override
  String get playlistNew => 'Jauns atskaņošanas saraksts';

  @override
  String get playlistCreate => 'Izveidot';

  @override
  String get playlistCreateNew => 'Izveidojiet jaunu atskaņošanas sarakstu';

  @override
  String get playlistNoneFound => 'Nav atrasts neviens atskaņošanas saraksts';

  @override
  String get addToPlaylist => 'Pievienot atskaņošanas sarakstam';

  @override
  String get lyricsNotAvailable => 'Dziesmu vārdi nav pieejami';

  @override
  String get upNext => 'Uz augšu Nākamais';

  @override
  String get playNext => 'Spēlēt nākamo';

  @override
  String get stillWatchingContent =>
      'Atskaņošana ir apturēta. Vai jūs joprojām skatāties?';

  @override
  String get stillWatchingStop => 'Apturēt';

  @override
  String get stillWatchingContinue => 'Turpināt';

  @override
  String skipSegment(String segment) {
    return 'Izlaist $segment';
  }

  @override
  String get liveTv => 'TV tiešraide';

  @override
  String get continueWatchingAndNextUp => 'Turpināt skatīties un nākamais';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Notiek lejupielāde $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Notiek lejupielāde $fileName';
  }

  @override
  String get nextEpisode => 'Nākamā sērija';

  @override
  String get moreFromThisSeason => 'Vairāk no šīs sezonas';

  @override
  String get playerTooltipPlaybackSpeed => 'Atskaņošanas ātrums';

  @override
  String get playerTooltipCastControls => 'Cast vadīklas';

  @override
  String get playerTooltipPlaybackQuality => 'Bitu pārraides ātrums';

  @override
  String get playerTooltipEnterFullscreen => 'Ieiet pilnekrāna režīmā';

  @override
  String get playerTooltipExitFullscreen => 'Iziet pilnekrāna režīmā';

  @override
  String get playerTooltipFloatOnTop => 'Uzpeld virsū';

  @override
  String get playerTooltipExitFloatOnTop => 'Atspējot pludiņu augšpusē';

  @override
  String get playerTooltipLockLandscape => 'Bloķēt ainavu';

  @override
  String get playerTooltipUnlockOrientation => 'Atļaut rotāciju';

  @override
  String get playerTooltipPrevious => 'Iepriekšējais';

  @override
  String get playerTooltipSeekBack => 'Meklējiet atpakaļ';

  @override
  String get playerTooltipSeekForward => 'Meklējiet uz priekšu';

  @override
  String get contextMenuMarkWatched => 'Atzīmēt kā skatītu';

  @override
  String get contextMenuMarkUnwatched => 'Atzīmēt kā neskatītu';

  @override
  String get contextMenuAddToFavorites => 'Pievienot izlasei';

  @override
  String get contextMenuRemoveFromFavorites => 'Noņemt no izlases';

  @override
  String get contextMenuGoToSeries => 'Dodieties uz sēriju';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Slēpt no “Turpināt skatīties”';

  @override
  String get contextMenuHideFromNextUp => 'Slēpt no “Nākamais”';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Pievienot kolekcijai';

  @override
  String get settingsAdministrationSubtitle =>
      'Piekļūstiet servera administrācijas panelim';

  @override
  String get settingsAccountSecurity => 'Konts un drošība';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Autentifikācija, PIN kods un vecāku kontrole';

  @override
  String get settingsPersonalization => 'Personalizēšana';

  @override
  String get settingsPersonalizationSubtitle =>
      'Motīvs, navigācija, sākuma rindas un bibliotēkas redzamība';

  @override
  String get settingsDynamicContent => 'Dinamisks saturs';

  @override
  String get settingsDynamicContentSubtitle =>
      'Multivides josla un vizuālie pārklājumi';

  @override
  String get settingsPlaybackSyncplay => 'Atskaņošana un SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Audio/video iestatījumi, subtitri, lejupielādes un SyncPlay vadīklas';

  @override
  String get settingsIntegrationsSubtitle =>
      'Iestatījumu sinhronizācija, „Atklājiet“, vērtējumi un citi';

  @override
  String get settingsAboutSubtitle =>
      'Lietotnes versija, juridiskā informācija un kredīti';

  @override
  String get settingsAuthenticationSection => 'AUTENTIKĀCIJA';

  @override
  String get settingsSortServersBy => 'Kārtot serverus pēc';

  @override
  String get settingsLastUsed => 'Pēdējo reizi lietots';

  @override
  String get settingsAlphabetical => 'Alfabētiskā secībā';

  @override
  String get settingsConnectionSection => 'SAVIENOJUMS';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Atļaut pašparakstītus sertifikātus';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Uzticēties serveriem, kas izmanto pašparakstītus vai privātas CA TLS sertifikātus. Iespējojiet tikai saviem serveriem. Tas atspējo sertifikātu pārbaudi visiem savienojumiem.';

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
  String get settingsPrivacyAndSafetySection => 'PRIVĀTUMS UN DROŠĪBA';

  @override
  String get settingsBlockedRatings => 'Bloķētie vērtējumi';

  @override
  String get settingsGeneralStyle => 'Vispārējais stils';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Motīvu akcenti, foni, skatītie indikatori un motīvu mūzika';

  @override
  String get settingsDetailsScreen => 'Detaļu ekrāns';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Stils, fona izplūdums un ciļņu darbība';

  @override
  String get settingsHomePage => 'Mājas lapa';

  @override
  String get settingsHomePageSubtitle =>
      'Sadaļas, attēlu veidi, pārklājumi un multivides priekšskatījumi';

  @override
  String get settingsLibrariesSubtitle =>
      'Bibliotēkas redzamība, mapju skats un vairāku serveru darbība';

  @override
  String get settingsTwentyFourHourClock => '24 stundu pulkstenis';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Izmantojiet 24 stundu laika formatējumu visur, kur tiek rādīts pulkstenis';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Parādiet jaukšanas pogu navigācijas joslā';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Rādīt žanru pogu navigācijas joslā';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Parādiet izlases pogu navigācijas joslā';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Parādiet bibliotēkas pogu navigācijas joslā';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Rādīt „Atklājiet“ pogu navigācijas joslā';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Vienmēr rādīt teksta nosaukumus augšējā navigācijas joslā';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Pārslēgt mājas lapas redzamību katrai bibliotēkai. Restartējiet Moon TV, lai izmaiņas stātos spēkā.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Multivides josla un vietējie priekšskatījumi';

  @override
  String get settingsVisualOverlays => 'Vizuālie pārklājumi';

  @override
  String get settingsSeasonalSurprise => 'Sezonas pārsteigums';

  @override
  String get settingsMetadataAndRatings => 'Metadati un vērtējumi';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase nodrošina servera puses integrāciju, tostarp papildu reitingu avotus, „Atklājiet“ pieprasījumus un sinhronizētās preferences.';

  @override
  String get settingsOfflineDownloads => 'Bezsaistes lejupielādes';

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
  String get settingsHigh => 'Augsts';

  @override
  String get settingsLow => 'Zems';

  @override
  String get settingsCustomPath => 'Pielāgots ceļš';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Ievadiet lejupielādes mapes ceļu';

  @override
  String get settingsConcurrentDownloads => 'Vienlaicīgas lejupielādes';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maksimālais vienlaikus lejupielādējamo vienumu skaits.';

  @override
  String get settingsAppInfo => 'LIETOTNES INFORMĀCIJA';

  @override
  String get settingsJoinDiscord => 'Pievienojieties Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Tērzējiet ar kopienu';

  @override
  String get settingsJoinTheDiscord => 'Pievienojieties Discord';

  @override
  String get settingsSupportMoonfin => 'Atbalstiet Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle => 'Uzsauciet izstrādātājam kafiju';

  @override
  String get settingsLegal => 'JURIDISKĀS';

  @override
  String get settingsLicenses => 'Licences';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Atvērtā koda licences paziņojumi';

  @override
  String get settingsPrivacyPolicy => 'Privātuma politika';

  @override
  String get settingsPrivacyPolicySubtitle => 'Kā Moon TV apstrādā jūsu datus';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Pārbaudiet atjauninājumus';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Pārbaudiet jaunāko Moon TV versiju';

  @override
  String get settingsPoweredByFlutter => 'Darbojas ar Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# licences paziņojumi',
      one: '# licences paziņojums',
      zero: '# licenču paziņojumu',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Satura tipa filtrs jauktā secībā';

  @override
  String get settingsVideoPlaybackPreferences =>
      'Video atskaņošanas preferences';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Pamata video dzinējs un straumēšanas kvalitātes iestatījumi';

  @override
  String get settingsAudioPreferences => 'Audio preferences';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Audio celiņi, apstrāde un caurlaides iespējas';

  @override
  String get settingsAutomationAndQueue => 'Automatizācija un rinda';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automatizēta atskaņošana un secība';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Lejupielādes kvalitāte, krātuves ierobežojumi un rindas lielums';

  @override
  String get settingsSyncplaySubtitle => 'Sinhronizācijas loģika grupu sesijām';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Specializētas atskaņotāja funkcijas. Izmantojiet piesardzīgi, jo dažas opcijas var izraisīt atskaņošanas problēmas';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Vai izlaist ievadus un noslēgumus?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Multivides segmenta atpakaļskaitīšana';

  @override
  String get settingsProgressBar => 'Progresa josla';

  @override
  String get settingsTimer => 'Taimeris';

  @override
  String get settingsBoth => 'Abi';

  @override
  String get settingsNone => 'Nav';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Pamudināt lietotāju';

  @override
  String get settingsSkip => 'Izlaist';

  @override
  String get settingsDoNothing => 'Nedariet neko';

  @override
  String get settingsMaxBitrateDescription =>
      'Ierobežojiet straumēšanas bitu pārraides ātrumu. Viss, kas to pārsniedz, tiek konvertēts, lai ietilptu.';

  @override
  String get settingsMaxResolutionDescription =>
      'Ierobežojiet maksimālo izšķirtspēju, ko atskaņotājs pieprasīs. Augstākas izšķirtspējas saturs tiek konvertēts uz šo izšķirtspēju.';

  @override
  String get settingsPlayerZoomDescription =>
      'Kā video mērogot, lai tas atbilstu ekrānam.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Playback Engine (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Izvēlieties noklusējuma atskaņošanas programmu Android TV ierīcēs. Izmaiņas attiecas uz nākamo atskaņošanas sesiju.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (ieteicams)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (mantots)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision atkāpšanās';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision nosaukumu darbība ierīcēs bez Dolby Vision dekodēšanas.';

  @override
  String get settingsAskEachTime => 'Jautājiet katru reizi';

  @override
  String get settingsPreferHdr10Fallback =>
      'Dodiet priekšroku HDR10 atkāpšanās režīmam';

  @override
  String get settingsPreferServerTranscode =>
      'Dot priekšroku saderīgai versijai';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 tiešā atskaņošana';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Kontrolē, vai Dolby Vision 7. profila uzlabošanas slāņa straumēm ir jāvirza atskaņošana.';

  @override
  String get settingsAutoAftkrtEnabled => 'Automātiski (AFTKRT iespējots)';

  @override
  String get settingsEnabledOnThisDevice => 'Iespējots šajā ierīcē';

  @override
  String get settingsDisabledPreferTranscode => 'Atspējots (vēlams pārkodēt)';

  @override
  String get settingsResumeRewindDescription =>
      'Cik sekundes vajadzētu attīt, atsākot atskaņošanu (no Turpināt skatīšanos vai multivides vienuma lapas)?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Cik sekundes vajadzētu attīt, atsākot atskaņošanu pēc pauzes pogas nospiešanas?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Cik sekundes pāriet atpakaļ pēc attīšanas pogas nospiešanas.';

  @override
  String get settingsOneSecond => '1 sekunde';

  @override
  String get settingsThreeSeconds => '3 sekundes';

  @override
  String get settingsFortyFiveSeconds => '45 sekundes';

  @override
  String get settingsSixtySeconds => '60 sekundes';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Cik sekundes, lai pārietu uz priekšu pēc pārtīšanas pogas nospiešanas.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitu plūsma AC3 ārējam dekodētājam';

  @override
  String get settingsCinemaMode => 'Kino režīms';

  @override
  String get settingsCinemaModeSubtitle =>
      'Pirms galvenās funkcijas atskaņojiet reklāmkadrus/prerolls';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Paplašinātajā versijā tiek rādīta pilna kartīte ar sērijas noformējumu un aprakstu. Minimāls parāda kompaktu atpakaļskaitīšanas pārklājumu. Atspējots, uzvedne tiek paslēpta pilnībā.';

  @override
  String get settingsShort => 'Īss';

  @override
  String get settingsLong => 'Garš';

  @override
  String get settingsVeryLong => 'Ļoti garš';

  @override
  String get settingsVideoStartDelay => 'Video sākuma aizkave';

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
  String get settingsLiveTvDirect => 'TV tiešraide';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Iespējot tiešo atskaņošanu TV tiešraidei';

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
  String get settingsOpenGroups => 'Atveriet Grupas';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Izveidojiet SyncPlay grupas, pievienojieties tām vai pārvaldiet tās';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay iespējots';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Iespējot grupas skatīšanās funkcijas';

  @override
  String get settingsSyncplayButton => 'SyncPlay poga';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Parādiet pogu SyncPlay navigācijas joslā';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Papildu korekcija';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Iespējot precīzas sinhronizācijas loģiku';

  @override
  String get settingsSyncplaySyncCorrection => 'Sinhronizācijas korekcija';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Automātiski pielāgojiet atskaņošanu, lai saglabātu sinhronizāciju';

  @override
  String get settingsSyncplaySpeedToSync => 'Sinhronizācijas ātrums';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Lai sinhronizētu, izmantojiet atskaņošanas ātruma regulēšanu';

  @override
  String get settingsSyncplaySkipToSync => 'Pāriet uz sinhronizāciju';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Izmantojiet meklēšanu, lai sinhronizētu';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Minimālā ātruma aizkave';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Maksimālā ātruma aizkave';

  @override
  String get settingsSyncplaySpeedDuration => 'Ātruma ilgums';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Minimālā izlaišanas aizkave';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay papildu nobīde';

  @override
  String get onNow => 'Ieslēgts Tagad';

  @override
  String get collections => 'Kolekcijas';

  @override
  String get lastPlayed => 'Pēdējo reizi spēlēts';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Jaunākais $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Nesen izdots: $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Automātiski atskaņot nākamo sēriju';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Automātiski atskaņot nākamo sēriju, kad tā ir pieejama.';

  @override
  String get skipSilenceTitle => 'Izlaist klusumu';

  @override
  String get skipSilenceSubtitle =>
      'Automātiski izlaist klusos audio segmentus, ja to atbalsta straume.';

  @override
  String get allowExternalAudioEffectsTitle => 'Atļaut ārējos audio efektus';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Atļaut ekvalaizera un efektu lietotnēm (piem., Wavelet) pievienoties Media3 atskaņošanas sesijām.';

  @override
  String get disableTunnelingTitle => 'Atspējot tunelēšanu';

  @override
  String get disableTunnelingSubtitle =>
      'Piespiedu atskaņošana bez tunelēšanas. Noderīga ierīcēm ar tunelēšanas audio/video pārtraukumiem.';

  @override
  String get enableTunnelingTitle => 'Iespējot tunelēšanu';

  @override
  String get enableTunnelingSubtitle =>
      'Paplašināts. Novirza audio un video caur saistītu aparatūras ceļu. Pēc noklusējuma izslēgts, jo dažās ierīcēs tas rada audio un video pārrāvumus.';

  @override
  String get mapDolbyVisionP7Title => 'Kartē Dolby Vision profilu 7 ar HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Atskaņojiet Dolby Vision profila 7 straumes kā ar HDR10 saderīgu HEVC ierīcēs, kas nav DV.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Izmantojiet iegultos subtitru stilus';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Lietojiet subtitru celiņā iegultās krāsas, fontus un novietojumu. Atspējojiet, lai tā vietā izmantotu subtitru stila preferences.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Izmantojiet iegultos subtitru fontu izmērus';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Lietojiet subtitru celiņā iegultos fonta lieluma ieteikumus. Atspējojiet, lai izmantotu subtitru izmēru no jūsu stila preferencēm.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Rādīt multivides informāciju';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Rādīt izvēlētā vienuma informāciju bibliotēkas lapu augšdaļā.';

  @override
  String get hideBackdropsInLibraries =>
      'Slēpt fona attēlus pārlūkošanas laikā?';

  @override
  String get useDetailedSubHeadings =>
      'Izmantojiet detalizētus apakšvirsrakstus';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Rādīt detalizētu vai minimālu apakšrindu bibliotēkas lapās.';

  @override
  String get savedThemesDeleteDialogTitle => 'Vai dzēst saglabāto motīvu?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Vai noņemt \"$themeName\" no šīs ierīces kešatmiņas?';
  }

  @override
  String get themeStore => 'Tēmu veikals';

  @override
  String get themeStoreSubtitle => 'Pārlūkojiet un saglabājiet kopienas tēmas';

  @override
  String get themeStoreDescription =>
      'Saglabājiet tēmu, lai to izmantotu tāpat kā citas saglabātās tēmas.';

  @override
  String get themeStoreEmpty => 'Pašlaik nav pieejama neviena tēma.';

  @override
  String get themeStoreLoadFailed =>
      'Neizdevās ielādēt tēmu veikalu. Pārbaudiet savienojumu un mēģiniet vēlreiz.';

  @override
  String get themeStoreSave => 'Saglabāt';

  @override
  String get themeStoreSaveAndApply => 'Saglabāt un lietot';

  @override
  String get themeStoreSaved => 'Saglabāts';

  @override
  String get themeStoreInvalidMessage => 'Šo tēmu neizdevās ielādēt.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Saglabāts “$themeName”.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Izdzēsts \"$themeName\" no šīs ierīces.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Nevarēja izdzēst \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Saglabātie motīvi';

  @override
  String get savedThemesDescription =>
      'Tie ir motīvi, kas lejupielādēti no pašreizējā servera. Dzēšot tiek noņemta tikai šī vietējā kopija.';

  @override
  String get savedThemesEmpty =>
      'Šim serverim netika atrasts neviens saglabāts motīvs.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Pašlaik aktīvs';
  }

  @override
  String get savedThemesDeleteTooltip => 'Dzēst saglabāto motīvu';

  @override
  String get savedThemesManageSubtitle =>
      'Pārvaldiet šajā ierīcē lejupielādētos motīvus';

  @override
  String get themeEditor => 'Tēmas redaktors';

  @override
  String get themeEditorSubtitle =>
      'Pārlūkprogrammā atveriet Moonfin motīvu redaktoru';

  @override
  String get homeScreen => 'Sākuma ekrāns';

  @override
  String get bottomBar => 'Apakšējā josla';

  @override
  String get homeRowsStyleClassic => 'Klasika';

  @override
  String get homeRowsStyleModern => 'Mūsdienīgs';

  @override
  String get homeRowsSection => 'Sākuma rindas';

  @override
  String get homeRowDisplay => 'Sākuma ekrāna rindu attēlošana';

  @override
  String get homeRowSections => 'Sākuma ekrāna rindu sadaļas';

  @override
  String get homeRowToggles => 'Sākuma ekrāna rindu slēdži';

  @override
  String get homeRowTogglesSubtitle =>
      'Iespējojiet vai atspējojiet uz bibliotēkām balstītas sākuma ekrāna rindu kategorijas';

  @override
  String get homeRowTogglesDescription =>
      'Iespējojiet turpmākos slēdžus, lai rindas tiktu rādītas sākuma ekrāna sadaļās.';

  @override
  String get rowsType => 'Rindu veids';

  @override
  String get rowsTypeDescription =>
      'Classic saglabā katras rindas attēla veidu un informācijas pārklājumu. Modern izmanto rindas no portreta uz fonu.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Parādīt izlases rindas';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Rādīt iecienītākās filmas, seriālus un citas iecienītākās rindas sākuma sadaļās.';

  @override
  String get favoritesRowSorting => 'Izlases rindu kārtošana';

  @override
  String get favoritesRowSortingDescription =>
      'Kārtot izlases rindas pēc pievienošanas datuma, izlaišanas datuma, alfabēta un daudz ko citu.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Parādīt kolekciju rindas';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Rādīt kolekciju rindas sākuma sadaļās.';

  @override
  String get collectionsRowSorting => 'Kolekciju rindu šķirošana';

  @override
  String get collectionsRowSortingDescription =>
      'Kārtot kolekciju rindas pēc pievienošanas datuma, izlaišanas datuma, alfabēta un daudz ko citu.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Rādīt žanru rindas';

  @override
  String get displayGenresRowsSubtitle => 'Rādīt Žanru rindas sākuma sadaļās.';

  @override
  String get genresRowSorting => 'Žanri rindu šķirošana';

  @override
  String get genresRowSortingDescription =>
      'Kārtot Žanru rindas pēc pievienošanas datuma, izlaišanas datuma, alfabēta un daudz ko citu.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Žanri Rindas vienumi';

  @override
  String get genresRowItemsDescription =>
      'Rādīt filmas, seriālus vai abus rindās Žanri.';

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
  String get displayPlaylistsRows => 'Rādīt atskaņošanas sarakstu rindas';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Rādīt atskaņošanas sarakstu rindas sākuma ekrāna sadaļās.';

  @override
  String get playlistsRowSorting => 'Atskaņošanas sarakstu rindu kārtošana';

  @override
  String get playlistsRowSortingDescription =>
      'Kārtojiet atskaņošanas sarakstu rindas pēc pievienošanas datuma, izdošanas datuma, alfabēta un citiem kritērijiem.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Rādīt audio rindas';

  @override
  String get displayAudioRowsSubtitle =>
      'Rādīt audio rindas sākuma ekrāna sadaļās.';

  @override
  String get audioRowsSorting => 'Audio rindu kārtošana';

  @override
  String get audioRowsSortingDescription =>
      'Kārtojiet audio rindas pēc pievienošanas datuma, izdošanas datuma, alfabēta un citiem kritērijiem.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Audio atskaņošanas saraksti';

  @override
  String get appearance => 'Izskats';

  @override
  String get layout => 'Izkārtojums';

  @override
  String get theme => 'Tēma';

  @override
  String get keyboard => 'Tastatūra';

  @override
  String get navButtons => 'Pogas';

  @override
  String get rendering => 'Renderēšana';

  @override
  String get mpvConfiguration => 'MPV konfigurācija';

  @override
  String get cardSize => 'Kartes izmērs';

  @override
  String get externalPlayerApp => 'Ārējā atskaņotāja lietotne';

  @override
  String get externalPlayerAppDescription =>
      'Iestatiet ārējo atskaņotāju, lai iespējotu atskaņošanu ar ilgu piespiešanu';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Rādīt lietotņu atlasītāju, kad sākas atskaņošana.';

  @override
  String get loadingInstalledPlayers =>
      'Notiek instalēto atskaņotāju ielāde...';

  @override
  String get connection => 'Savienojums';

  @override
  String get audioTranscodeTarget => 'Audio pārkodēšanas mērķis';

  @override
  String get passthrough => 'Caurlaide';

  @override
  String get supportedOnThisDevice => 'Atbalstīts šajā ierīcē';

  @override
  String get notSupportedOnThisDevice => 'Netiek atbalstīts šajā ierīcē';

  @override
  String get mediaPlayerBehavior => 'Multivides atskaņotāja uzvedība';

  @override
  String get playbackEnhancements => 'Atskaņošanas uzlabojumi';

  @override
  String get alwaysOn => 'Vienmēr ieslēgts.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Nomainiet Skip Outro ar nākamo displeju';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Rādīt pārklājumu Next Up, nevis pogu Izlaist Outro.';

  @override
  String get playerRouting => 'Spēlētāja maršrutēšana';

  @override
  String get preferSoftwareDecoders =>
      'Dodiet priekšroku programmatūras dekodētājiem';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Pirms aparatūras dekodētājiem izmantojiet FFmpeg (audio) un libgav1 (AV1). Atspējot, ja pārtrūkst HDMI audio caurlaide.';

  @override
  String get useExternalPlayer => 'Izmantojiet ārējo atskaņotāju';

  @override
  String get useExternalPlayerSubtitle =>
      'Atveriet video atskaņošanu Android TV atlasītajā ārējā lietotnē.';

  @override
  String get automaticQueuing => 'Automātiskā rindā';

  @override
  String get preferSdhSubtitles => 'Dodiet priekšroku SDH subtitriem';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Veicot automātisko atlasi, piešķiriet prioritāti SDH/CC subtitru celiņiem.';

  @override
  String get webDiagnostics => 'Web diagnostika';

  @override
  String get webDiagnosticsTitle => 'Moon TV Tīmekļa diagnostika';

  @override
  String get webDiagnosticsIntro =>
      'Izmantojiet šo lapu, lai diagnosticētu pārlūkprogrammas savienojamības problēmas (CORS, jaukts saturs un atklāšanas iestatījumi).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Konstatēta jaukta satura kļūme';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Konstatēta CORS/pirmslidojuma kļūme';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV atklāja HTTPS lapu, kas mēģina izsaukt HTTP servera URL. Pārlūkprogrammas bloķē šo pieprasījumu, pirms tas sasniedz jūsu serveri.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV atklāja pārlūkprogrammas līmeņa pieprasījuma kļūmi, ko parasti izraisa trūkstošas ​​CORS vai pirmspārbaudes galvenes multivides serverī.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Mērķa URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detalizēta informācija: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Pašreizējais izpildlaika konteksts';

  @override
  String get webDiagnosticsOrigin => 'Izcelsme';

  @override
  String get webDiagnosticsScheme => 'Shēma';

  @override
  String get webDiagnosticsPluginMode => 'Spraudņa režīms';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC skenēšana';

  @override
  String get webDiagnosticsForcedServerUrl => 'Piespiedu servera URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Noklusējuma servera URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'Atklāšanas starpniekservera URL';

  @override
  String get notConfigured => 'nav konfigurēts';

  @override
  String get webDiagnosticsMixedContent => 'Jaukts saturs';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Šī lapa tiek ielādēta, izmantojot HTTPS, bet viens vai vairāki konfigurētie URL ir HTTP. Pārlūkprogrammas neļauj HTTPS lapām izsaukt HTTP API.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Labojums: apkalpojiet multivides serveri vai starpniekservera galapunktu, izmantojot HTTPS, vai ielādējiet Moon TV, izmantojot HTTP, tikai uzticamos lokālos tīklos.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Pašreizējos izpildlaika iestatījumos nav konstatēta acīmredzama jaukta satura konfigurācija.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS kontrolsaraksts';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Atļaut pārlūkprogrammas izcelsmi sadaļā Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Sadaļā Access-Control-Allow-Headers iekļaujiet autorizāciju, X-Emby-Authorization un X-Emby-Token.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Atklājiet satura diapazonu un akceptēt diapazonus straumēšanai un meklēšanai.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Atgrieziet 204. pie OPTIONS pirmslidojuma pieprasījumiem.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Galvenes fragmenta piemērs (nginx stilā)';

  @override
  String get note => 'Piezīme';

  @override
  String get webDiagnosticsNonWebNote =>
      'Šis diagnostikas maršruts ir paredzēts tīmekļa būvēšanai. Ja to redzat citā platformā, šīs pārbaudes var nebūt spēkā.';

  @override
  String get backToServerSelect => 'Atpakaļ uz serveri Izvēlieties';

  @override
  String get signOutAllUsers => 'Izrakstīties no visiem lietotājiem';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Mikrofona atļauja ir neatgriezeniski liegta. Iespējojiet to sistēmas iestatījumos.';

  @override
  String get voiceSearchPermissionRequired =>
      'Balss meklēšanai ir nepieciešama mikrofona atļauja.';

  @override
  String get voiceSearchNoMatch => 'To nesapratu. Mēģiniet vēlreiz.';

  @override
  String get voiceSearchNoSpeechDetected => 'Runa nav konstatēta.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofona kļūda.';

  @override
  String get voiceSearchNeedsInternet =>
      'Balss meklēšanai nepieciešams internets.';

  @override
  String get voiceSearchServiceBusy =>
      'Balss pakalpojums ir aizņemts. Mēģiniet vēlreiz.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Mikrofona atļauja ir neatgriezeniski liegta.';

  @override
  String get microphonePermissionDenied => 'Mikrofona atļauja ir liegta.';

  @override
  String get speechRecognitionUnavailable =>
      'Runas atpazīšana šajā ierīcē nav pieejama.';

  @override
  String get openIosRoutePicker => 'Atveriet iOS maršruta atlasītāju';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay maršruta atlasītājs šajā ierīcē nav pieejams.';

  @override
  String get videos => 'Videoklipi';

  @override
  String get trailers => 'Treileri';

  @override
  String get programs => 'Programmas';

  @override
  String get songs => 'Dziesmas';

  @override
  String get photoAlbums => 'Fotoalbumi';

  @override
  String get photos => 'Fotogrāfijas';

  @override
  String get people => 'Cilvēki';

  @override
  String get recentlyReleasedEpisodes => 'Nesen iznākušās sērijas';

  @override
  String get watchAgain => 'Skatīties vēlreiz';

  @override
  String get guestAppearances => 'Viesu uzstāšanās';

  @override
  String get appearancesSeerr => 'Filmogrāfija';

  @override
  String get crewContributionsSeerr => 'Filmēšanas grupas darbi';

  @override
  String get watchWithGroup => 'Skatieties kopā ar grupu';

  @override
  String get errors => 'Kļūdas';

  @override
  String get warnings => 'Brīdinājumi';

  @override
  String get disk => 'Disks';

  @override
  String get openInBrowser => 'Atvērt pārlūkprogrammā';

  @override
  String get embeddedBrowserNotAvailable =>
      'Iegultā pārlūkprogramma šajā platformā nav pieejama.';

  @override
  String get adminRestartServerConfirmation =>
      'Vai tiešām vēlaties restartēt serveri?';

  @override
  String get adminShutdownServerConfirmation =>
      'Vai tiešām vēlaties izslēgt serveri? Jums tas būs jārestartē manuāli.';

  @override
  String get internal => 'Iekšējā';

  @override
  String get idle => 'Dīkstāvē';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Nav atrasts neviens lietotājs';

  @override
  String get adminNoUsersMatchSearch =>
      'Neviens lietotājs neatbilst jūsu meklēšanas vaicājumam';

  @override
  String get adminNoDevicesFound => 'Netika atrasta neviena ierīce';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Neviena ierīce neatbilst pašreizējiem filtriem';

  @override
  String get passwordSet => 'Parole iestatīta';

  @override
  String get noPasswordConfigured => 'Parole nav konfigurēta';

  @override
  String get remoteAccess => 'Attālā piekļuve';

  @override
  String get localOnly => 'Tikai vietējais';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Neizdevās ielādēt multivides analīzi';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Apvienotā analīze visās multivides bibliotēkās.';

  @override
  String get analyticsTopArtists => 'Labākie mākslinieki';

  @override
  String get analyticsTopAuthors => 'Populārākie autori';

  @override
  String get analyticsTopContributors => 'Aktīvākie līdzstrādnieki';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bibliotēkas',
      one: '$count bibliotēka',
      zero: '$count bibliotēku',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Šai atlasei vēl nav pieejama neviena indeksētā multivides kopsumma.';

  @override
  String get analyticsLibraryDetails => 'Bibliotēkas informācija';

  @override
  String get analyticsLibraryBreakdown => 'Bibliotēkas sadalījums';

  @override
  String get analyticsNoLibrariesAvailable => 'Bibliotēkas nav pieejamas.';

  @override
  String get adminServerAdministrationTitle => 'Servera administrēšana';

  @override
  String get adminServerPathData => 'Dati';

  @override
  String get adminServerPathImageCache => 'Attēlu kešatmiņa';

  @override
  String get adminServerPathCache => 'Kešatmiņa';

  @override
  String get adminServerPathLogs => 'Baļķi';

  @override
  String get adminServerPathMetadata => 'Metadati';

  @override
  String get adminServerPathTranscode => 'Pārkodēt';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Šis serveris neatgrieza nevienu servera ceļu.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% izmantoti';
  }

  @override
  String get userActivity => 'Lietotāja darbība';

  @override
  String get systemEvents => 'Sistēmas notikumi';

  @override
  String get needsAttention => 'Nepieciešama uzmanība';

  @override
  String get adminDrawerSectionServer => 'Serveris';

  @override
  String get adminDrawerSectionPlayback => 'Atskaņošana';

  @override
  String get adminDrawerSectionDevices => 'Ierīces';

  @override
  String get adminDrawerSectionAdvanced => 'Paplašināti';

  @override
  String get adminDrawerSectionPlugins => 'Spraudņi';

  @override
  String get adminDrawerSectionLiveTv => 'Tiešraides TV';

  @override
  String get homeVideos => 'Mājas video';

  @override
  String get mixedContent => 'Jaukts saturs';

  @override
  String get homeVideosAndPhotos => 'Mājas video un fotoattēli';

  @override
  String get mixedMoviesAndShows => 'Jauktas filmas un seriāli';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Ieraksti nav atrasti';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Arhīvā .$extension nav atrasta neviena attēla lappuse.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Iegultajam renderētājam radās kļūda ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB renderētājam radās kļūda ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Trūkst lokālā faila lasītājam: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status, atverot grāmatas datus no $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Nav pieejams neviens lasāms grāmatas galapunkts';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Neatbalstīts komiksu arhīva formāts: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR izpakošanas spraudnis šajā platformā nav pieejams.';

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
  String get failedToExtractCbrArchive => 'Neizdevās izpakot .cbr arhīvu.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7 izpakošana šajā platformā nav pieejama.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7 izpakošanas spraudnis šajā platformā nav pieejams.';

  @override
  String get closeGenrePanel => 'Aizvērt žanru paneli';

  @override
  String get loadingShuffle => 'Ielādē jaukšanu...';

  @override
  String get libraryShuffleLabel => 'BIBLIOTĒKAS JAUKŠANA';

  @override
  String get randomShuffleLabel => 'NEJAUŠA JAUKŠANA';

  @override
  String get genresShuffleLabel => 'ŽANRU JAUKŠANA';

  @override
  String get autoHdrSwitching => 'Automātiska HDR pārslēgšana';

  @override
  String get autoHdrSwitchingDescription =>
      'Automātiski ieslēgt HDR HDR video atskaņošanai un pēc iziešanas atjaunot ekrāna režīmu.';

  @override
  String get whenFullscreen => 'Pilnekrāna režīmā';

  @override
  String get changeArtwork => 'Mainīt vāka attēlu';

  @override
  String get missing => 'Trūkst';

  @override
  String get transcodingLimits => 'Pārkodēšanas ierobežojumi';

  @override
  String get clearAllArtworkButton => 'Notīrīt visus vāka attēlus?';

  @override
  String get clearAllArtworkWarning =>
      'Vai tiešām vēlaties notīrīt visus lejupielādētos vāka attēlus?';

  @override
  String get confirmClear => 'Apstiprināt notīrīšanu';

  @override
  String confirmClearMessage(String itemType) {
    return 'Vai tiešām vēlaties notīrīt šo vienumu: $itemType?';
  }

  @override
  String get uploadButton => 'Augšupielādēt?';

  @override
  String get resolutionLabel => 'Izšķirtspēja: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Rādīt tikai saskarnes valodas vāka attēlus';

  @override
  String get confirmClearAll => 'Apstiprināt visu notīrīšanu';

  @override
  String get imageUploadSuccess => 'Attēls veiksmīgi augšupielādēts!';

  @override
  String imageUploadFailed(String error) {
    return 'Neizdevās augšupielādēt attēlu: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Neizdevās iestatīt attēlu: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Neizdevās dzēst attēlu: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Neizdevās notīrīt visus vāka attēlus: $error';
  }

  @override
  String get yes => 'Jā';

  @override
  String get posterCategory => 'Plakāts';

  @override
  String get backdropsCategory => 'Fona attēli';

  @override
  String get bannerCategory => 'Baneris';

  @override
  String get logoCategory => 'Logotips';

  @override
  String get thumbnailCategory => 'Sīktēls';

  @override
  String get artCategory => 'Grafika';

  @override
  String get discArtCategory => 'Diska grafika';

  @override
  String get screenshotCategory => 'Ekrānuzņēmums';

  @override
  String get boxCoverCategory => 'Kastītes vāks';

  @override
  String get boxRearCoverCategory => 'Kastītes aizmugurējais vāks';

  @override
  String get menuArtCategory => 'Izvēlnes grafika';

  @override
  String get confirmItemPoster => 'plakāts';

  @override
  String get confirmItemBackdrop => 'fona attēls';

  @override
  String get confirmItemBanner => 'baneris';

  @override
  String get confirmItemLogo => 'logotips';

  @override
  String get confirmItemThumbnail => 'sīktēls';

  @override
  String get confirmItemArt => 'grafika';

  @override
  String get confirmItemDiscArt => 'diska grafika';

  @override
  String get confirmItemScreenshot => 'ekrānuzņēmums';

  @override
  String get confirmItemBoxCover => 'kastītes vāks';

  @override
  String get confirmItemBoxRearCover => 'kastītes aizmugurējais vāks';

  @override
  String get confirmItemMenuArt => 'izvēlnes grafika';

  @override
  String get resolutionAll => 'Visas';

  @override
  String get resolutionHigh => 'Augsta (1080p+)';

  @override
  String get resolutionMedium => 'Vidēja (720p)';

  @override
  String get resolutionLow => 'Zema (<720p)';

  @override
  String get sources => 'Avoti';

  @override
  String get audiobookChapters => 'Nodaļas';

  @override
  String get audiobookBookmarks => 'Grāmatzīmes';

  @override
  String get audiobookNotes => 'Piezīmes';

  @override
  String get audiobookQueue => 'Rinda';

  @override
  String get audiobookTimeline => 'Laika josla';

  @override
  String get audiobookTimelineEmpty => 'Laika josla ir tukša';

  @override
  String get audiobookFocusedTimeline => 'Fokusētā laika josla';

  @override
  String get audiobookExportBookmarks => 'Eksportēt grāmatzīmes';

  @override
  String get audiobookExportNotes => 'Eksportēt piezīmes';

  @override
  String get audiobookExportAll => 'Eksportēt visu';

  @override
  String audiobookExportSuccess(String path) {
    return 'Eksportēts uz $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Eksportēšana neizdevās: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Dziesmu teksti';

  @override
  String get audiobookAddBookmark => 'Pievienot grāmatzīmi';

  @override
  String get audiobookAddNote => 'Pievienot piezīmi';

  @override
  String get audiobookEditNote => 'Rediģēt piezīmi';

  @override
  String get audiobookNoteHint => 'Uzrakstiet piezīmi šim brīdim';

  @override
  String get audiobookSleepTimer => 'Miega taimeris';

  @override
  String get audiobookSleepOff => 'Izslēgts';

  @override
  String get audiobookSleepEndOfChapter => 'Nodaļas beigās';

  @override
  String get audiobookSleepCustom => 'Pielāgots';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Atlicis $remaining';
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
  String get audiobookPlaybackSpeed => 'Atskaņošanas ātrums';

  @override
  String get audiobookRemainingTime => 'Atlicis';

  @override
  String get audiobookElapsedTime => 'Pagājis';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Atpakaļ $seconds s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Uz priekšu $seconds s';
  }

  @override
  String get audiobookPreviousChapter => 'Iepriekšējā nodaļa';

  @override
  String get audiobookNextChapter => 'Nākamā nodaļa';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return '$current. nodaļa no $total';
  }

  @override
  String get audiobookNoChapters => 'Nav nodaļu';

  @override
  String get audiobookNoBookmarks => 'Vēl nav grāmatzīmju';

  @override
  String get audiobookNoNotes => 'Vēl nav piezīmju';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Grāmatzīme pievienota pie $position';
  }

  @override
  String get audiobookSpeedReset => 'Atiestatīt uz 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Saglabāt';

  @override
  String get audiobookCancel => 'Atcelt';

  @override
  String get audiobookDelete => 'Dzēst';

  @override
  String get subtitlePreferences => 'Subtitru preferences';

  @override
  String get subtitlePreferencesDescription =>
      'Mainiet subtitru režīmus, noklusējuma valodas, izskatu un renderēšanas opcijas.';

  @override
  String get subtitleRendering => 'Subtitru renderēšana';

  @override
  String get displayOptions => 'Attēlošanas opcijas';

  @override
  String get releaseDateAscending => 'Izdošanas datums (augoši)';

  @override
  String get releaseDateDescending => 'Izdošanas datums (dilstoši)';

  @override
  String get groupContributions => 'Grupēt darbus';

  @override
  String get groupMultipleRoles => 'Grupēt vairākas lomas';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Brīdinājums par bibliotēkas rakstīšanas piekļuvi';

  @override
  String get libraryWriteAccessHowToFix => 'Kā to novērst:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Piešķiriet Jellyfin pakalpojuma lietotājam (piem., jellyfin vai Docker PUID/PGID) rakstīšanas atļaujas serverī esošajām multivides bibliotēkas mapēm.\n\n2. Vai arī dodieties uz Jellyfin vadības paneli -> Bibliotēkas, rediģējiet šo bibliotēku un atspējojiet opciju “Saglabāt vāka attēlus multivides mapēs”, lai vāka attēli tiktu glabāti Jellyfin iekšējā datubāzē.';

  @override
  String get dismiss => 'Noraidīt';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Jūsu bibliotēka “$libraryName” ir konfigurēta saglabāt vāka attēlus tieši multivides mapēs (opcija “Saglabāt vāka attēlus multivides mapēs” ir iespējota). Tomēr Jellyfin pārbaudīja rakstīšanas piekļuvi un tam nav atļaujas rakstīt failus šajā direktorijā:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Šķiet, ka Jellyfin neizdevās atjaunināt vāka attēlu. Jūsu bibliotēka ir konfigurēta saglabāt vāka attēlus tieši multivides mapēs (opcija “Saglabāt vāka attēlus multivides mapēs” ir iespējota). Šī kļūda parasti rodas, kad Jellyfin servera procesam nav atļaujas rakstīt failus jūsu multivides direktorijās.';

  @override
  String get externalLists => 'Ārējie saraksti';

  @override
  String get replay => 'Atskaņot no jauna';

  @override
  String get fileInformation => 'Faila informācija';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Izmērs: $size  •  Formāts: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Rādīt visus audio celiņus ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Rādīt visus subtitru celiņus ($count)';
  }

  @override
  String get checkingDirectPlay => 'Pārbauda tiešās atskaņošanas iespēju...';

  @override
  String get directPlayCapabilityLabel => 'Tiešās atskaņošanas iespēja: ';

  @override
  String get forced => 'Piespiedu';

  @override
  String get transcodeContainerNotSupported =>
      'Atskaņotājs neatbalsta konteinera formātu.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'Video kodeks netiek atbalstīts.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Audio kodeks netiek atbalstīts.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Subtitru formāts netiek atbalstīts (nepieciešama iededzināšana).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Audio profils netiek atbalstīts.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Video profils netiek atbalstīts.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Video līmenis netiek atbalstīts.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Šī ierīce neatbalsta video izšķirtspēju.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Video bitu dziļums netiek atbalstīts.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Video kadru nomaiņas ātrums netiek atbalstīts.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Faila bitu ātrums pārsniedz atskaņotāja straumēšanas ierobežojumu.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Video bitu ātrums pārsniedz straumēšanas ierobežojumu.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Audio bitu ātrums pārsniedz straumēšanas ierobežojumu.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Audio kanālu skaits netiek atbalstīts.';

  @override
  String get sortAlphabetical => 'Pēc alfabēta';

  @override
  String get sortReleaseAscending => 'Izdošanas secība (augoši)';

  @override
  String get sortReleaseDescending => 'Izdošanas secība (dilstoši)';

  @override
  String get sortCustomDragDrop => 'Pielāgota (velkot un nometot)';

  @override
  String get playlistSortOptions => 'Atskaņošanas saraksta kārtošanas opcijas';

  @override
  String get resetSort => 'Atiestatīt kārtošanu';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Skatīties atkārtoti S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Skatīties atskaņošanas sarakstu atkārtoti';

  @override
  String get noSubtitlesFound => 'Subtitri nav atrasti.';

  @override
  String get adminControls => 'Administratora vadīklas';

  @override
  String get impellerRendering => 'Renderēšanas dzinējs (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller ir Flutter modernais GPU renderētājs, kas nodrošina plūstošākas animācijas un mazāku raustīšanos. Dažās TV pierīcēs un vecākos GPU tas var radīt traucējumus vai melnu attēlu; tādā gadījumā izslēdziet to. “Automātiski” izvēlas jūsu ierīcei piemērotāko noklusējumu. Lai lietotu izmaiņas, restartējiet Moon TV.';

  @override
  String get impellerAuto => 'Automātiski';

  @override
  String get impellerOn => 'Ieslēgts';

  @override
  String get impellerOff => 'Izslēgts';

  @override
  String get impellerRestartTitle => 'Nepieciešams restarts';

  @override
  String get impellerRestartMessage =>
      'Lai mainītu renderēšanas dzinēju, Moon TV ir jārestartē. Aizveriet lietotni tagad un atveriet to no jauna.';

  @override
  String get impellerCloseNow => 'Aizvērt lietotni tagad';

  @override
  String get adminRefreshLibrary => 'Atsvaidzināt bibliotēku';

  @override
  String get adminRefreshAllLibraries => 'Atsvaidzināt visas bibliotēkas';

  @override
  String get adminRepoSortDateOldest =>
      'Pievienošanas datums (vecākie vispirms)';

  @override
  String get adminRepoSortDateNewest =>
      'Pievienošanas datums (jaunākie vispirms)';

  @override
  String get adminRepoSortNameAsc => 'Pēc alfabēta (no A līdz Z)';

  @override
  String get adminRepoSortNameDesc => 'Pēc alfabēta (no Z līdz A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Ielādē servera analītiku... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Kā avotam';

  @override
  String get imdbTop250Movies => 'IMDb 250 labākās filmas';

  @override
  String get imdbTop250TvShows => 'IMDb 250 labākie seriāli';

  @override
  String get imdbMostPopularMovies => 'IMDb populārākās filmas';

  @override
  String get imdbMostPopularTvShows => 'IMDb populārākie seriāli';

  @override
  String get imdbLowestRatedMovies => 'IMDb zemāk novērtētās filmas';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb augstāk novērtētās filmas angļu valodā';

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
