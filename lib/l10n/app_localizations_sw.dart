// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swahili (`sw`).
class AppLocalizationsSw extends AppLocalizations {
  AppLocalizationsSw([String locale = 'sw']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'MAPENDELEO YA AKAUNTI';

  @override
  String get interfaceLanguage => 'Lugha ya Kiolesura';

  @override
  String get systemLanguageDefault => 'Chaguo-msingi la Mfumo';

  @override
  String get signIn => 'Ingia';

  @override
  String get empty => 'Tupu';

  @override
  String connectingToServer(String serverName) {
    return 'Inaunganisha kwenye $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Nenosiri';

  @override
  String get username => 'Jina la mtumiaji';

  @override
  String get email => 'Barua pepe';

  @override
  String get quickConnectInstruction =>
      'Ingiza msimbo huu kwenye dashibodi ya wavuti ya seva yako:';

  @override
  String get waitingForAuthorization => 'Inasubiri idhini...';

  @override
  String get back => 'Nyuma';

  @override
  String get serverUnavailable => 'Seva haipatikani';

  @override
  String get loginFailed => 'Kuingia kumeshindwa';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect haipatikani: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect haipatikani ($status): $detail';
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
  String get whosWatching => 'Nani anatazama?';

  @override
  String get addUser => 'Ongeza Mtumiaji';

  @override
  String get selectServer => 'Chagua Seva';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV toleo $version';
  }

  @override
  String get savedServers => 'Seva Zilizohifadhiwa';

  @override
  String get discoveredServers => 'Seva Zilizogunduliwa';

  @override
  String get noneFound => 'Hakuna iliyopatikana';

  @override
  String get unableToConnectToServer => 'Imeshindwa kuunganisha kwenye seva';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Ongeza Seva';

  @override
  String get embyConnect => 'Emby Unganisha';

  @override
  String get removeServer => 'Ondoa Seva';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Ondoa \"$serverName\" kutoka kwa seva zako?';
  }

  @override
  String get cancel => 'Ghairi';

  @override
  String get remove => 'Ondoa';

  @override
  String get connectToServer => 'Unganisha kwa Seva';

  @override
  String get serverAddress => 'Anwani ya Seva';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Unganisha';

  @override
  String get secureStorageUnavailable => 'Hifadhi Salama Haipatikani';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV haikuweza kufikia ufunguo wa mfumo wako. Kuingia kunaweza kuendelea, lakini hifadhi salama ya tokeni huenda isipatikane hadi ufunguo ufunguliwe.';

  @override
  String get ok => 'Sawa';

  @override
  String get settingsAppearanceTheme => 'Mandhari ya Programu';

  @override
  String get detailScreenStyle => 'Mtindo wa skrini ya maelezo';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasiki ni mpangilio asili wa Moon TV ulio katikati. Kisasa ni mpangilio wa kisinema unaojirekebisha.';

  @override
  String get detailScreenStyleMoonfin => 'Klasiki';

  @override
  String get detailScreenStyleModern => 'Kisasa';

  @override
  String get expandedTabs => 'Vichupo Vilivyopanuliwa';

  @override
  String get expandedTabsSubtitle =>
      'Onyesha maudhui ya kichupo kiotomatiki unapovinjari vichupo. Zima ili kufungua na kufunga kila kichupo mwenyewe.';

  @override
  String get showTechnicalDetails => 'Onyesha Maelezo ya Kiufundi?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Onyesha maelezo ya kodeki, mwonekano, na mtiririko katika muhtasari wa bango';

  @override
  String get recommendationSystem => 'Mfumo wa Mapendekezo';

  @override
  String get recommendationSystemSubtitle =>
      'Tumia algoriti ya maktaba ya ndani ya Moon TV Recommends au Vipimo vya Ufanano vya TMDb mtandaoni. Kumbuka: Mapendekezo ya mtandaoni yanahitaji Gundua iwe imewekwa.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV Recommends';

  @override
  String get recommendationSystemTmdb => 'Ufanano wa TMDb';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Tumia Kikomo cha Ukadiriaji wa Wazazi?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Punguza mapendekezo ya Moon TV Recommends kulingana na ukadiriaji wa wazazi wa maudhui lengwa';

  @override
  String get interfaceStyle => 'Mtindo wa Kiolesura';

  @override
  String get interfaceStyleSubtitle =>
      'Kiotomatiki hulingana na kifaa chako. Chagua Apple au Material ili kulazimisha muonekano.';

  @override
  String get interfaceStyleAutomatic => 'Kiotomatiki';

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
  String get glassQuality => 'Ubora wa Glass';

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
      'Otomatiki huchagua athari bora ya glass kwa kifaa hiki. Kamili hulazimisha ukungu halisi; Iliyopunguzwa hutumia glass nyepesi inayookoa nguvu ya GPU.';

  @override
  String get glassQualityAuto => 'Otomatiki';

  @override
  String get glassQualityFull => 'Kamili';

  @override
  String get glassQualityReduced => 'Iliyopunguzwa';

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
      'Badili kati ya Moonfin na Neon Pulse bila kuanzisha upya programu';

  @override
  String get customThemeTitle => 'Mandhari Maalum';

  @override
  String get customThemeSubtitle =>
      'Mandhari maalum hubadilisha vipengele vya kuonekana katika Moon TV nzima. Chagua mojawapo ya chaguo hizi ili kuendana na mtindo wako.';

  @override
  String get keyboardPreferSystemIme => 'Pendelea kibodi ya mfumo';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Tumia mbinu ya kuingiza maandishi ya kifaa chako kama chaguo-msingi';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Klasiki';

  @override
  String get themeMoonfinSubtitle => 'Mwonekano chaguo-msingi asili na safi.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Mtindo wa Synthwave wenye mng\'ao wa magenta, maandishi ya samawati na utofautishaji thabiti wa chrome';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Mtindo wa glasi-tiririka wenye mandharinyuma ya rangi inayosogea, nyuso zenye ukungu, na rangi ya samawati ya Apple';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Mtindo wa sanaa ya pikseli wa zamani wenye rangi nzito, mipaka ya vitalu, vivuli vikali, na fonti ya pikseli';

  @override
  String get embyConnectSignInSubtitle =>
      'Ingia ukitumia akaunti yako ya Emby Connect';

  @override
  String get emailOrUsername => 'Barua pepe au Jina la mtumiaji';

  @override
  String get selectAServer => 'Chagua Seva';

  @override
  String get tryAgain => 'Jaribu Tena';

  @override
  String get noLinkedServers =>
      'Hakuna seva zilizounganishwa kwenye akaunti hii ya Emby Connect';

  @override
  String get invalidEmbyConnectCredentials =>
      'Kitambulisho batili cha Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Emby batili Unganisha jina la mtumiaji au nenosiri';

  @override
  String get embyConnectExchangeNotSupported =>
      'Seva haitumii ubadilishaji wa Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Hitilafu ya mtandao wakati unawasiliana na Emby Connect au seva iliyochaguliwa';

  @override
  String get loadingLinkedServers => 'Inapakia seva zilizounganishwa...';

  @override
  String get connectingToServerEllipsis => 'Inaunganisha kwenye seva...';

  @override
  String get noReachableAddress =>
      'Hakuna anwani inayoweza kufikiwa iliyotolewa';

  @override
  String get invalidServerExchangeResponse =>
      'Jibu batili kutoka kwa sehemu ya mwisho ya ubadilishaji wa seva';

  @override
  String unableToConnectTo(String target) {
    return 'Imeshindwa kuunganisha kwenye $target';
  }

  @override
  String get exitApp => 'Ungependa kufunga Moon TV?';

  @override
  String get exitAppConfirmation => 'Je, una uhakika unataka kuondoka?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Utgång';

  @override
  String get gameMenu => 'Menyu';

  @override
  String get gamePaused => 'Imesitishwa';

  @override
  String get gameSaveState => 'Hifadhi hali';

  @override
  String get games => 'Michezo';

  @override
  String get gameLoadState => 'Pakia hali';

  @override
  String get gameFastForward => 'Sogeza mbele haraka';

  @override
  String get gameEmulatorSettings => 'Mipangilio ya emulator';

  @override
  String get gameNoCoreOptions =>
      'Kiini hiki hakina chaguo zinazoweza kurekebishwa.';

  @override
  String get gameHoldToOpenMenu => 'Shikilia ili kufungua menyu';

  @override
  String get gamePlaybackUnsupported =>
      'Kucheza michezo hakutumiki kwenye kifaa hiki bado.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded =>
      'Hakuna safu mlalo za mwanzo zilizoweza kupakiwa';

  @override
  String get noHomeRowsHint =>
      'Jaribu kuonyesha upya au kupunguza sehemu za nyumbani zinazotumika.';

  @override
  String get retryHomeRows => 'Jaribu tena Safu Mlalo za Nyumbani';

  @override
  String get guide => 'Mwongozo';

  @override
  String get recordings => 'Rekodi';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Ratiba';

  @override
  String get noItemsFound => 'Hakuna vipengee vilivyopatikana';

  @override
  String get home => 'Mwanzo';

  @override
  String get browseAll => 'Vinjari Vyote';

  @override
  String get genres => 'Aina';

  @override
  String get collectionPlaceholder =>
      'Vipengee vya mkusanyiko vitaonekana hapa';

  @override
  String get browseByLetter => 'Vinjari kwa Barua';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Kuvinjari kwa alfabeti kutaonekana hapa';

  @override
  String get suggestions => 'Mapendekezo';

  @override
  String get suggestionsPlaceholder =>
      'Vipengee vilivyopendekezwa vitaonekana hapa';

  @override
  String get failedToLoadLibraries => 'Imeshindwa kupakia maktaba';

  @override
  String get noLibrariesFound => 'Hakuna maktaba zilizopatikana';

  @override
  String get library => 'Maktaba';

  @override
  String get displaySettings => 'Mipangilio ya Maonyesho';

  @override
  String get allGenres => 'Aina Zote';

  @override
  String get noGenresFound => 'Hakuna aina zilizopatikana';

  @override
  String failedToLoadFolderError(String error) {
    return 'Imeshindwa kupakia folda: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Folda hii haina chochote';

  @override
  String itemCountLabel(int count) {
    return 'vipengee $count';
  }

  @override
  String get failedToLoadFavorites => 'Imeshindwa kupakia vipendwa';

  @override
  String get retry => 'Jaribu tena';

  @override
  String get noFavoritesYet => 'Bado hakuna vipendwa';

  @override
  String get favorites => 'Vipendwa';

  @override
  String totalCountItems(int count) {
    return 'Vipengee $count';
  }

  @override
  String get continuing => 'Kuendelea';

  @override
  String get ended => 'Imeisha';

  @override
  String get sortAndFilter => 'Panga & Chuja';

  @override
  String get sortBy => 'Panga Kwa';

  @override
  String get display => 'Onyesho';

  @override
  String get small => 'Ndogo';

  @override
  String get medium => 'Kati';

  @override
  String get large => 'Kubwa';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Aina';
  }

  @override
  String get views => 'Maoni';

  @override
  String get albums => 'Albamu';

  @override
  String get albumArtists => 'Wasanii wa Albamu';

  @override
  String get artists => 'Wasanii';

  @override
  String get bookmarks => 'Alamisho';

  @override
  String get noSavedBookmarks =>
      'Bado hakuna alamisho zilizohifadhiwa za kichwa hiki.';

  @override
  String get openBook => 'Fungua Kitabu';

  @override
  String get chapter => 'Sura';

  @override
  String get page => 'Ukurasa';

  @override
  String get bookmark => 'Alamisho';

  @override
  String get justNow => 'Sasa hivi';

  @override
  String minutesAgo(int count) {
    return 'dk $count zilizopita';
  }

  @override
  String hoursAgo(int count) {
    return 'saa $count zilizopita';
  }

  @override
  String daysAgo(int count) {
    return 'siku $count zilizopita';
  }

  @override
  String get discoverySubjects => 'Masomo ya Ugunduzi';

  @override
  String get pickDiscoverySubjects =>
      'Chagua milisho ya mada ya kuonyesha katika Dokezo.';

  @override
  String get apply => 'Tumia';

  @override
  String get openLink => 'Fungua Kiungo';

  @override
  String get scanWithYourPhone => 'Changanua kwa simu yako';

  @override
  String get audiobookGenres => 'Aina za vitabu vya sauti';

  @override
  String get pickAudiobookGenres =>
      'Chagua aina za muziki za kuonyesha katika Gundua Kitabu cha Sauti.';

  @override
  String get discoverAudiobooks => 'Gundua Vitabu vya Sauti';

  @override
  String get librivoxDescription =>
      'Majina maarufu ya kikoa cha umma kutoka LibriVox.';

  @override
  String titlesCount(int count) {
    return 'vichwa $count';
  }

  @override
  String get scrollLeft => 'Sogeza kushoto';

  @override
  String get scrollRight => 'Sogeza kulia';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Haikuweza kupakia aina hii kwa sasa.';

  @override
  String get continueReading => 'Endelea Kusoma';

  @override
  String get savedHighlights => 'Vivutio Vilivyohifadhiwa';

  @override
  String get continueListening => 'Endelea Kusikiliza';

  @override
  String get listen => 'Sikiliza';

  @override
  String get resume => 'Endelea';

  @override
  String get failedToLoadLibrary => 'Imeshindwa kupakia maktaba';

  @override
  String get popularNow => 'Maarufu Sasa';

  @override
  String get savedForLater => 'Imehifadhiwa Baadaye';

  @override
  String get topListens => 'Usikilizaji wa Juu';

  @override
  String get unreadDiscoveries => 'Uvumbuzi ambao haujasomwa';

  @override
  String get pickUpAgain => 'Chukua Tena';

  @override
  String get bookHighlightsDescription =>
      'Vitabu vyako vilivyo na vivutio, vipendwa au maendeleo ya usomaji.';

  @override
  String get handPickedFromLibrary =>
      'Imechaguliwa kwa mkono kutoka kwa maktaba yako.';

  @override
  String get handPickedFromListeningQueue =>
      'Imechaguliwa kwa mkono kutoka kwenye foleni yako ya kusikiliza.';

  @override
  String get booksWithHighlights =>
      'Vitabu vilivyo na vivutio, vipendwa au maendeleo ya usomaji.';

  @override
  String get jumpBackNarration =>
      'Rudi kwenye simulizi bila kuwinda eneo lako.';

  @override
  String get unreadBooksReady =>
      'Vitabu ambavyo havijasomwa tayari kwa saa inayofuata ya utulivu.';

  @override
  String get quickAccessFavorites =>
      'Ufikiaji wa haraka wa vitabu unavyoendelea kurejea.';

  @override
  String get searchAudiobooks => 'Tafuta vitabu vya sauti';

  @override
  String get searchYourLibrary => 'Tafuta maktaba yako';

  @override
  String get pickUpStory => 'Endelea hadithi pale ulipoishia';

  @override
  String get savedPlacesChapters =>
      'Maeneo uliyohifadhi na sura ambazo hazijakamilika';

  @override
  String authorsCount(int count) {
    return 'waandishi $count';
  }

  @override
  String genresCount(int count) {
    return 'aina $count';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% imekamilika';
  }

  @override
  String get readyWhenYouAre => 'Tayari wakati wewe ni';

  @override
  String get details => 'Maelezo';

  @override
  String get listeningRoom => 'Chumba cha Kusikiliza';

  @override
  String get bookmarksAndProgress => 'Alamisho na Maendeleo';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'Vichwa $count vimepangwa kwa uvinjari unaotanguliza usomaji.';
  }

  @override
  String get titles => 'Vichwa';

  @override
  String get allTitles => 'Majina Yote';

  @override
  String get authors => 'Waandishi';

  @override
  String get browseByAuthor => 'Vinjari Kwa Mwandishi';

  @override
  String get browseByGenre => 'Vinjari Kwa Aina';

  @override
  String get discover => 'Gundua';

  @override
  String get trendingTitlesOpenLibrary =>
      'Vichwa vinavyovuma kulingana na mada kutoka Open Library.';

  @override
  String get noBookmarkedItems => 'Bado hakuna vipengee vilivyoalamishwa';

  @override
  String get nothingMatchesSection =>
      'Bado hakuna kinacholingana na sehemu hii. Jaribu kichupo kingine au urudi baada ya kusawazisha maktaba kukamilika.';

  @override
  String noLabelFound(String label) {
    return 'Hakuna $label';
  }

  @override
  String get folder => 'Folda';

  @override
  String get filters => 'Vichujio';

  @override
  String get readingStatus => 'Hali ya Kusoma';

  @override
  String get playedStatus => 'Hali Iliyochezwa';

  @override
  String get readStatus => 'Soma';

  @override
  String get watched => 'Zilizotazamwa';

  @override
  String get unwatched => 'Zisizotazamwa';

  @override
  String get seriesStatus => 'Hali ya Mfululizo';

  @override
  String get allLibraries => 'Maktaba Zote';

  @override
  String get books => 'Vitabu';

  @override
  String get latestBooks => 'Vitabu vya Hivi Punde';

  @override
  String get latestAudiobooks => 'Vitabu vya Sauti vya Hivi Punde';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vitabu $count',
      one: 'kitabu 1',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Kitabu';

  @override
  String get bookFormatAudiobook => 'Kitabu cha Sauti';

  @override
  String bookPercentRead(int percent) {
    return '$percent% kimesomwa';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time zimesalia';
  }

  @override
  String get bookHeroRead => 'Soma';

  @override
  String get bookHeroListen => 'Sikiliza';

  @override
  String get author => 'Mwandishi';

  @override
  String get unknownAuthor => 'Mwandishi asiyejulikana';

  @override
  String get uncategorized => 'Isiyowekwa katika kundi';

  @override
  String get overview => 'Muhtasari';

  @override
  String get noLibrivoxDescription =>
      'Bado hakuna maelezo yaliyotolewa na LibriVox kwa jina hili.';

  @override
  String get readers => 'Wasomaji';

  @override
  String get openLinks => 'Fungua Viungo';

  @override
  String get librivoxPage => 'Ukurasa wa LibriVox';

  @override
  String get internetArchive => 'Hifadhi ya Mtandao';

  @override
  String get rssFeed => 'Mlisho wa RSS';

  @override
  String get downloadZip => 'Pakua Zip';

  @override
  String sectionCountLabel(int count) {
    return 'sehemu $count';
  }

  @override
  String get noOpenLibraryOverview =>
      'Bado hakuna muhtasari unaopatikana kutoka Open Library wa mada hii.';

  @override
  String get subjects => 'Masomo';

  @override
  String get all => 'Wote';

  @override
  String booksCount(int count) {
    return 'vitabu $count';
  }

  @override
  String get couldNotLoadSubject => 'Haikuweza kupakia mada hii sasa hivi.';

  @override
  String get audiobookDetails => 'Maelezo ya Kitabu cha Sauti';

  @override
  String authorsCountTitle(int count) {
    return 'Waandishi $count';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vitabu $count vya sauti',
      one: 'kitabu 1 cha sauti',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Orodha ya Orodha';

  @override
  String get itemListPlaceholder => 'Orodha ya bidhaa itaonekana hapa';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Futa';

  @override
  String get save => 'Hifadhi';

  @override
  String get moreLikeThis => 'Zaidi Kama Hii';

  @override
  String get castAndCrew => 'Waigizaji na Wafanyakazi';

  @override
  String get collection => 'Mkusanyiko';

  @override
  String get episodes => 'Vipindi';

  @override
  String get seasons => 'Misimu';

  @override
  String get chapters => 'Sura';

  @override
  String get features => 'Vipengele';

  @override
  String get movies => 'Filamu';

  @override
  String get musicVideos => 'Video za Muziki';

  @override
  String get series => 'Mifululizo';

  @override
  String get other => 'Nyingine';

  @override
  String get discography => 'Diskografia';

  @override
  String get similarArtists => 'Wasanii Wanaofanana';

  @override
  String get tableOfContents => 'Jedwali la Yaliyomo';

  @override
  String get tracklist => 'Orodha ya nyimbo';

  @override
  String discNumber(int number) {
    return 'Diski $number';
  }

  @override
  String get biography => 'Wasifu';

  @override
  String get authorDetails => 'Maelezo ya Mwandishi';

  @override
  String get noOverviewAvailable => 'Bado hakuna muhtasari wa mada hii.';

  @override
  String get noBiographyAvailable =>
      'Hakuna wasifu unaopatikana kwa mwandishi huyu.';

  @override
  String get noBooksFound =>
      'Hakuna vitabu vilivyopatikana vya mwandishi huyu.';

  @override
  String get unableToLoadAuthorDetails =>
      'Imeshindwa kupakia maelezo ya mwandishi kwa sasa.';

  @override
  String firstPublished(int year) {
    return 'Ilichapishwa kwa mara ya kwanza $year';
  }

  @override
  String published(int year) {
    return 'Ilichapishwa $year';
  }

  @override
  String get publicationDateUnknown => 'Tarehe ya kuchapishwa haijulikani';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Misimu $count',
      one: 'Msimu 1',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Inaisha $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Vipengee';

  @override
  String get extras => 'Nyongeza';

  @override
  String get behindTheScenes => 'Nyuma ya Pazia';

  @override
  String get deletedScenes => 'Matukio Yaliyofutwa';

  @override
  String get featurettes => 'Vipengele Vifupi';

  @override
  String get interviews => 'Mahojiano';

  @override
  String get scenes => 'Matukio';

  @override
  String get shorts => 'Filamu Fupi';

  @override
  String timeRemaining(String time) {
    return '$time zimesalia';
  }

  @override
  String endsIn(String time) {
    return 'Inaisha baada ya $time';
  }

  @override
  String get view => 'Tazama';

  @override
  String get resumeReading => 'Endelea Kusoma';

  @override
  String get read => 'Soma';

  @override
  String resumeFrom(String position) {
    return 'Endelea kutoka $position';
  }

  @override
  String get startOver => 'Anza upya';

  @override
  String get restart => 'Anzisha upya';

  @override
  String get readOffline => 'Soma Nje ya Mtandao';

  @override
  String get playOffline => 'Cheza Nje ya Mtandao';

  @override
  String get audio => 'Sauti';

  @override
  String get subtitles => 'Manukuu';

  @override
  String get version => 'Toleo';

  @override
  String get cast => 'Tuma';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Trela';

  @override
  String get finished => 'Imekamilika';

  @override
  String get unread => 'Haijasomwa';

  @override
  String get favorited => 'Imependekezwa';

  @override
  String get favorite => 'Kipendwa';

  @override
  String get playlist => 'Orodha ya kucheza';

  @override
  String get downloaded => 'Imepakuliwa';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Pakua Zote';

  @override
  String get download => 'Pakua';

  @override
  String get deleteDownloaded => 'Futa Iliyopakuliwa';

  @override
  String get goToSeries => 'Nenda kwenye Series';

  @override
  String get editMetadata => 'Hariri Metadata';

  @override
  String get less => 'Chini';

  @override
  String get more => 'Zaidi';

  @override
  String get deleteItem => 'Futa Kipengee';

  @override
  String get deletePlaylist => 'Futa Orodha ya Kucheza';

  @override
  String get deletePlaylistMessage =>
      'Je, ungependa kufuta orodha hii ya kucheza kutoka kwa seva?';

  @override
  String get deleteItemMessage =>
      'Ungependa kufuta kipengee hiki kutoka kwa seva?';

  @override
  String get failedToDeletePlaylist => 'Imeshindwa kufuta orodha ya kucheza';

  @override
  String get failedToDeleteItem => 'Imeshindwa kufuta kipengee';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Badilisha Jina la Orodha ya Kucheza';

  @override
  String get playlistName => 'Jina la orodha ya kucheza';

  @override
  String get deleteDownloadedAlbum => 'Futa Albamu Iliyopakuliwa';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Futa nyimbo zilizopakuliwa za \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Nyimbo zilizopakuliwa zimefutwa';

  @override
  String get downloadedTracksDeleteFailed =>
      'Baadhi ya nyimbo zilizopakuliwa hazikuweza kufutwa';

  @override
  String get noTracksLoaded => 'Hakuna nyimbo zilizopakiwa';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Hakuna $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Inapakua $title (vipengee $count)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Una uhakika unataka kufuta \"$name\" kutoka kwa seva? Kitendo hiki hakiwezi kutenduliwa.';
  }

  @override
  String get itemDeleted => 'Kipengee kimefutwa';

  @override
  String get noPlayableTrailerFound =>
      'Hakuna trela inayoweza kucheza iliyopatikana.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Muundo wa kitabu hauhimiliwi: .$extension';
  }

  @override
  String get audioTrack => 'Wimbo wa Sauti';

  @override
  String get subtitleTrack => 'Wimbo wa Manukuu';

  @override
  String get none => 'Hakuna';

  @override
  String get downloadSubtitlesLabel => 'Pakua manukuu...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Tafuta kwa kutumia programu-jalizi ya OpenSubtitles';

  @override
  String get downloadSubtitles => 'Pakua Manukuu';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Manukuu yaliyochaguliwa ni batili.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Manukuu yamepakuliwa na kuchaguliwa: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Manukuu yamepakuliwa. Inaweza kuchukua muda kuonekana Jellyfin inapoonyesha upya kipengee.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Hakuna manukuu ya mbali yaliyopatikana kwa $language.';
  }

  @override
  String get selectVersion => 'Chagua Toleo';

  @override
  String versionNumber(int number) {
    return 'Toleo $number';
  }

  @override
  String get downloadAllQuality => 'Pakua Zote - Ubora';

  @override
  String get downloadQuality => 'Ubora wa Kupakua';

  @override
  String get originalFileNoReencoding => 'Faili asili, hakuna usimbaji upya';

  @override
  String get originalFilesNoReencoding => 'Faili asili, hakuna usimbaji upya';

  @override
  String get noEpisodesLoaded => 'Hakuna vipindi vilivyopakiwa';

  @override
  String downloadingItem(String name, String quality) {
    return 'Inapakua $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Futa Faili Zilizopakuliwa';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Futa faili za ndani za $typeLabel?\n\nHii itaachilia nafasi ya hifadhi. Unaweza kupakua tena baadaye.';
  }

  @override
  String get downloadedFilesDeleted => 'Faili zilizopakuliwa zimefutwa';

  @override
  String get failedToDeleteFiles => 'Imeshindwa kufuta faili';

  @override
  String get deleteFiles => 'Futa Faili';

  @override
  String get director => 'MKURUGENZI';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'WAKURUGENZI';

  @override
  String get writer => 'MWANDISHI';

  @override
  String get writers => 'WAANDISHI';

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count zaidi';
  }

  @override
  String totalEpisodes(int count) {
    return 'Vipindi $count';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Kipindi $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Sura $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nyimbo $count',
      one: 'wimbo 1',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sura $count',
      one: 'sura 1',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Alizaliwa $date';
  }

  @override
  String died(String date) {
    return 'Alifariki $date';
  }

  @override
  String age(int age) {
    return 'Umri $age';
  }

  @override
  String get showLess => 'Onyesha Chini';

  @override
  String get readMore => 'Soma Zaidi';

  @override
  String get shuffle => 'Changanya';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Changanya muziki wote';

  @override
  String get carSignInPrompt => 'Ingia kwenye Moon TV kwenye simu yako';

  @override
  String get carServerUnreachable => 'Haiwezi kufikia seva yako';

  @override
  String downloadsCount(int count) {
    return 'vipakuliwa $count';
  }

  @override
  String get perfectMatch => 'Mechi kamili';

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
    return '$action ya manukuu ya mbali inahitaji ruhusa ya usimamizi wa manukuu ya Jellyfin kwa mtumiaji huyu.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Imeshindwa $action manukuu: kipengee hiki hakikupatikana.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return '$action ya manukuu ya mbali imeshindwa: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Imeshindwa $action manukuu kwa sasa. Jaribu tena baada ya muda mfupi.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Imeshindwa kufanya $action ya manukuu ya mbali.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'vipindi vyote vilivyopakuliwa vya \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'vipindi vyote vilivyopakuliwa katika msimu huu';

  @override
  String get stillWatching => 'Bado Unatazama?';

  @override
  String get unableToLoadTrailerStream =>
      'Imeshindwa kupakia mtiririko wa trela.';

  @override
  String get trailerTimedOut => 'Muda wa trela umeisha wakati wa kupakia.';

  @override
  String get playbackFailedForTrailer => 'Uchezaji haujafaulu kwa trela hii.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Kutuma hakupatikani wakati wa kucheza nje ya mtandao.';

  @override
  String castActionFailed(String label, String error) {
    return 'Kitendo cha $label kimeshindwa: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Imeshindwa kuweka sauti ya utumaji: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Vidhibiti vya $label';
  }

  @override
  String get deviceVolume => 'Kiasi cha Kifaa';

  @override
  String get unavailable => 'Haipatikani';

  @override
  String get syncPosition => 'Nafasi ya Usawazishaji';

  @override
  String stopCast(String label) {
    return 'Simamisha $label';
  }

  @override
  String get queueIsEmpty => 'Foleni ni tupu';

  @override
  String trackNumber(int number) {
    return 'Wimbo $number';
  }

  @override
  String get remotePlayback => 'Uchezaji wa Mbali';

  @override
  String get castingToGoogleCast => 'Inatuma kwenye Google Cast';

  @override
  String get castingViaAirPlay => 'Inatuma kupitia AirPlay';

  @override
  String get castingViaDlna => 'Inatuma kupitia DLNA';

  @override
  String secondsCount(int seconds) {
    return 'sekunde $seconds';
  }

  @override
  String get longPressToUnlock => 'Bonyeza kwa muda mrefu ili kufungua';

  @override
  String get off => 'Imezimwa';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Otomatiki';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'Ubatilishaji wa Bitrate';

  @override
  String get audioDelay => 'Kuchelewa kwa Sauti';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Ucheleweshaji wa Manukuu';

  @override
  String get reset => 'Weka upya';

  @override
  String get playbackInformation => 'Maelezo ya Uchezaji';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Uchezaji';

  @override
  String get playMethod => 'Mbinu ya Kucheza';

  @override
  String get directPlay => 'Kucheza moja kwa moja';

  @override
  String get transcoding => 'Kubadilisha msimbo';

  @override
  String get transcodeReasons => 'Sababu za Transcode';

  @override
  String get player => 'Kichezaji';

  @override
  String get container => 'Chombo';

  @override
  String get bitrate => 'Kasi ya biti';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Azimio';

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
  String get codec => 'Kodeki';

  @override
  String get videoBitrate => 'Bitrate ya Video';

  @override
  String get track => 'Wimbo';

  @override
  String get channels => 'Vituo';

  @override
  String get audioBitrate => 'Bitrate ya Sauti';

  @override
  String get sampleRate => 'Kiwango cha Sampuli';

  @override
  String get format => 'Umbizo';

  @override
  String get type => 'Aina';

  @override
  String get external => 'Nje';

  @override
  String get embedded => 'Imepachikwa';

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
    return 'Hitilafu ya kipindi cha $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Imeshindwa kupakia maelezo ya kitabu: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Utoaji wa EPUB ndani ya programu bado haupatikani kwenye mfumo huu.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Muundo huu (.$extension) hauwezi kuonyeshwa ndani ya programu bado.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Utoaji wa hati iliyopachikwa haupatikani kwenye jukwaa hili.';

  @override
  String get couldNotOpenExternalViewer =>
      'Haikuweza kufungua kitazamaji cha nje.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Imeshindwa kufungua kisomaji cha ndani ya programu: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Alamisho tayari limehifadhiwa kwenye $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Alamisho limeongezwa: $label';
  }

  @override
  String get noBookmarksYet =>
      'Bado hakuna alamisho.\nGusa aikoni ya alamisho unaposoma ili kuhifadhi nafasi yako.';

  @override
  String get noTableOfContentsAvailable =>
      'Hakuna jedwali la yaliyomo linalopatikana';

  @override
  String pageLabel(int number) {
    return 'Ukurasa $number';
  }

  @override
  String get position => 'Nafasi';

  @override
  String get bookReader => 'Msomaji wa Kitabu';

  @override
  String formatExtension(String extension) {
    return 'Muundo: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% kimesomwa';
  }

  @override
  String get updating => 'Inasasisha...';

  @override
  String get markUnread => 'Weka alama kuwa haijasomwa';

  @override
  String get markAsRead => 'Weka alama kama Imesomwa';

  @override
  String get reloadReader => 'Pakia upya Kisomaji';

  @override
  String get noPagesFound => 'Hakuna kurasa zilizopatikana.';

  @override
  String get failedToDecodePageImage => 'Imeshindwa kusimbua picha ya ukurasa.';

  @override
  String resetZoom(String zoom) {
    return 'Weka Upya Ukuzaji (${zoom}x)';
  }

  @override
  String get singlePage => 'Ukurasa Mmoja';

  @override
  String get twoPageSpread => 'Kuenea kwa Kurasa Mbili';

  @override
  String get addBookmark => 'Ongeza Alamisho';

  @override
  String get bookmarksEllipsis => 'Alamisho...';

  @override
  String get markedAsRead => 'Imetiwa alama kuwa imesomwa';

  @override
  String get markedAsUnread => 'Imetiwa alama kuwa haijasomwa';

  @override
  String failedToUpdateReadState(String error) {
    return 'Imeshindwa kusasisha hali ya kusoma: $error';
  }

  @override
  String get themeSystem => 'Mada: Mfumo';

  @override
  String get themeLight => 'Mandhari: Mwanga';

  @override
  String get themeDark => 'Mandhari: Giza';

  @override
  String get themeSepia => 'Mandhari: Sepia';

  @override
  String get invertColorsFixedLayout => 'Geuza Rangi (mpangilio thabiti)';

  @override
  String get invertColorsPdf => 'Geuza Rangi (PDF)';

  @override
  String get preparingInAppReader =>
      'Inatayarisha kisomaji cha ndani ya programu...';

  @override
  String get pdfDataNotAvailable => 'Data ya PDF haipatikani.';

  @override
  String get readerFallbackModeActive => 'Hali mbadala ya kisomaji imewashwa';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Jukwaa hili haliwezi kuendesha injini ya hati iliyopachikwa kwa faili za $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Tumia Kisomaji Upya baada ya kuhamia lengwa la jukwaa linalotumika (Android, iOS, macOS).';

  @override
  String get openExternally => 'Fungua Nje';

  @override
  String get noEpubChaptersFound => 'Hakuna sura za EPUB zilizopatikana.';

  @override
  String get readerNotReady => 'Msomaji hayuko tayari.';

  @override
  String get seriesRecordings => 'Rekodi za Mfululizo';

  @override
  String get now => 'Sasa';

  @override
  String get sports => 'Michezo';

  @override
  String get news => 'Habari';

  @override
  String get kids => 'Watoto';

  @override
  String get premiere => 'Onyesho la kwanza';

  @override
  String get guideTimeline => 'Mwongozo wa kalenda';

  @override
  String failedToLoadGuide(String error) {
    return 'Imeshindwa kupakia mwongozo: $error';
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
  String get noChannelsFound => 'Hakuna vituo vilivyopatikana';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'MUBASHARA';

  @override
  String guideNextProgram(String time, String title) {
    return 'Inayofuata: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'dk $minutes zimesalia';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'saa $hours zimesalia';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'saa $hours dk $minutes zimesalia';
  }

  @override
  String get movie => 'Filamu';

  @override
  String get removedFromFavoriteChannels =>
      'Imeondolewa kwenye vituo unavyopenda';

  @override
  String get addedToFavoriteChannels => 'Imeongezwa kwa vituo unavyopenda';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Imeshindwa kusasisha kituo unachokipenda';

  @override
  String get unfavoriteChannel => 'Chaneli Usiyoipenda';

  @override
  String get favoriteChannel => 'Idhaa Unayoipenda';

  @override
  String get record => 'Rekodi';

  @override
  String get cancelRecordingAction => 'Ghairi Kurekodi';

  @override
  String get programSetToRecord => 'Kipindi kimewekwa kurekodiwa';

  @override
  String get recordingCancelled => 'Kurekodi kumeghairiwa';

  @override
  String get unableToCreateRecording => 'Imeshindwa kuunda rekodi';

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
  String get watch => 'Tazama';

  @override
  String get close => 'Funga';

  @override
  String failedToPlayChannel(String name) {
    return 'Imeshindwa kucheza $name';
  }

  @override
  String get failedToLoadRecordings => 'Imeshindwa kupakia rekodi';

  @override
  String get scheduledInNext24Hours => 'Imepangwa katika Saa 24 Zinazofuata';

  @override
  String get recentRecordings => 'Rekodi za Hivi Punde';

  @override
  String get tvSeries => 'Mfululizo wa TV';

  @override
  String get failedToLoadSchedule => 'Imeshindwa kupakia ratiba';

  @override
  String get noScheduledRecordings => 'Hakuna rekodi zilizoratibiwa';

  @override
  String get cancelRecording => 'Ungependa Kughairi Kurekodi?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Ghairi kurekodi kulikopangwa kwa \"$name\"?';
  }

  @override
  String get no => 'Hapana';

  @override
  String get yesCancel => 'Ndiyo, Ghairi';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Imeshindwa kughairi kurekodi';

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
      'Imeshindwa kupakia rekodi za mfululizo';

  @override
  String get noSeriesRecordings => 'Hakuna rekodi za mfululizo';

  @override
  String get cancelSeriesRecording => 'Ghairi Kurekodi Mfululizo';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Ungependa Kughairi Kurekodi Mfululizo?';

  @override
  String stopRecordingName(String name) {
    return 'Simamisha kurekodi \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Imeshindwa kughairi kurekodi mfululizo';

  @override
  String get searchThisLibrary => 'Tafuta maktaba hii...';

  @override
  String get searchEllipsis => 'Tafuta...';

  @override
  String noResultsForQuery(String query) {
    return 'Hakuna matokeo ya \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Utafutaji umeshindwa: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Aina ya Akaunti ya Gundua';

  @override
  String get jellyfinAccount => 'Akaunti ya seva';

  @override
  String get localAccount => 'Ndani';

  @override
  String get savedMedia => 'Media Iliyohifadhiwa';

  @override
  String get tvShows => 'Vipindi vya Televisheni';

  @override
  String get music => 'Muziki';

  @override
  String get musicAlbums => 'Albamu za Muziki';

  @override
  String get noMediaInFilter => 'Hakuna midia katika kichujio hiki';

  @override
  String get noDownloadedMediaYet => 'Bado hakuna media iliyopakuliwa';

  @override
  String get browseLibrary => 'Vinjari Maktaba';

  @override
  String get deleteDownload => 'Futa Upakuaji';

  @override
  String removeItemAndFiles(String name) {
    return 'Ondoa \"$name\" na faili zake?';
  }

  @override
  String tracksCount(int count) {
    return 'nyimbo $count';
  }

  @override
  String get album => 'Albamu';

  @override
  String get playAlbum => 'Cheza Albamu';

  @override
  String failedToLoadAlbum(String error) {
    return 'Imeshindwa kupakia albamu: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Hakuna nyimbo zilizopakuliwa zilizopatikana za $name.';
  }

  @override
  String get season => 'Msimu';

  @override
  String get errorLoadingEpisodes => 'Hitilafu katika kupakia vipindi';

  @override
  String get noDownloadedEpisodes => 'Hakuna vipindi vilivyopakuliwa';

  @override
  String get deleteEpisode => 'Futa Kipindi';

  @override
  String removeName(String name) {
    return 'Ondoa \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return 'dk $minutes';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'M$season K$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'Kipindi $number';
  }

  @override
  String get seriesNotFound => 'Mfululizo haujapatikana';

  @override
  String get errorLoadingSeries => 'Hitilafu katika kupakia mfululizo';

  @override
  String get downloadedEpisodes => 'Vipindi Vilivyopakuliwa';

  @override
  String seasonNumber(int number) {
    return 'Msimu $number';
  }

  @override
  String seasonChip(int number) {
    return 'M$number';
  }

  @override
  String get specials => 'Maalum';

  @override
  String get deleteSeason => 'Futa Msimu';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Futa vipindi vyote vilivyopakuliwa katika $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vipindi $count',
      one: 'kipindi 1',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Usimamizi wa Hifadhi';

  @override
  String get storageBreakdown => 'Uchanganuzi wa Hifadhi';

  @override
  String get downloadedItems => 'Vipengee Vilivyopakuliwa';

  @override
  String get deleteAllDownloads => 'Futa Vipakuliwa Vyote';

  @override
  String get deleteAllDownloadsWarning =>
      'Hii itaondoa faili zote za midia zilizopakuliwa na haiwezi kutenduliwa.';

  @override
  String get deleteAll => 'Futa Zote';

  @override
  String get deleteSelected => 'Futa Uliochaguliwa';

  @override
  String deleteSelectedCount(int count) {
    return 'Futa vipengee $count vilivyopakuliwa?';
  }

  @override
  String get musicAndAudiobooks => 'Vitabu vya Muziki na Sikizi';

  @override
  String get images => 'Picha';

  @override
  String get database => 'Hifadhidata';

  @override
  String ofStorageLimit(String limit) {
    return 'kati ya kikomo cha $limit';
  }

  @override
  String get settings => 'Mipangilio';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Uthibitishaji';

  @override
  String get autoLoginServerManagement =>
      'Kuingia kiotomatiki, usimamizi wa seva';

  @override
  String get pinCode => 'Msimbo wa PIN';

  @override
  String get setUpPinCodeProtection => 'Weka ulinzi wa msimbo wa PIN';

  @override
  String get parentalControls => 'Udhibiti wa Wazazi';

  @override
  String get contentRatingRestrictions => 'Vikwazo vya ukadiriaji wa maudhui';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, azimio, tabia';

  @override
  String get languageSizeAppearance => 'Lugha, ukubwa, muonekano';

  @override
  String get qualityStorage => 'Ubora, uhifadhi';

  @override
  String get serverSyncAndPluginStatus =>
      'Usawazishaji wa seva na hali ya programu-jalizi';

  @override
  String get mediaRequestIntegration => 'Ujumuishaji wa ombi la media';

  @override
  String get switchServer => 'Badilisha Seva';

  @override
  String get signOut => 'Ondoka';

  @override
  String get versionLicenses => 'Toleo, leseni';

  @override
  String get account => 'Akaunti';

  @override
  String get signInAndSecurity => 'Ingia na usalama';

  @override
  String get administration => 'Utawala';

  @override
  String get serverSettingsUsersLibraries =>
      'Mipangilio ya seva, watumiaji, maktaba';

  @override
  String get customization => 'Kubinafsisha';

  @override
  String get themeAndLayout => 'Mandhari na mpangilio';

  @override
  String get videoAndSubtitles => 'Video na manukuu';

  @override
  String get integrations => 'Ushirikiano';

  @override
  String get pluginAndRequests => 'Programu-jalizi na maombi';

  @override
  String get customizeAccountPlaybackInterface =>
      'Geuza kukufaa akaunti, uchezaji na tabia ya kiolesura';

  @override
  String optionsCount(int count) {
    return 'chaguo $count';
  }

  @override
  String get themeAndAppearance => 'Mandhari na Mwonekano';

  @override
  String get focusBorderColor => 'Lenga Rangi ya Mpaka';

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
  String get watchedIndicators => 'Viashiria Vilivyotazamwa';

  @override
  String get always => 'Daima';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Ficha Isiyotazamwa';

  @override
  String get episodesOnly => 'Vipindi Pekee';

  @override
  String get never => 'Kamwe';

  @override
  String get focusExpansionAnimation => 'Lenga Upanuzi Uhuishaji';

  @override
  String get desktopUiScale => 'Kiwango cha UI cha Kompyuta ya Mezani';

  @override
  String get scaleFocusedCards => 'Kadi na vigae vilivyolengwa au kuelea juu';

  @override
  String get backgroundBackdrops => 'Mandharinyuma';

  @override
  String get showBackdropImages => 'Onyesha picha za mandhari nyuma ya maudhui';

  @override
  String get seriesThumbnails => 'Vijipicha vya mfululizo';

  @override
  String get seriesThumbnailsDescription =>
      'Vipindi pekee: tumia mchoro wa mfululizo unaolingana na kila aina ya picha ya safu mlalo';

  @override
  String get homeRowInfoOverlay => 'Uwekeleaji wa Taarifa za Safu ya Nyumbani';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Onyesha kichwa na metadata unapovinjari safu mlalo za mwanzo';

  @override
  String get clockDisplay => 'Onyesho la Saa';

  @override
  String get inMenus => 'Katika Menyu';

  @override
  String get inVideo => 'Katika Video';

  @override
  String get seasonalEffects => 'Athari za Msimu';

  @override
  String get seasonalEffectsDescription =>
      'Athari za kuona na mapambo ya msimu';

  @override
  String get snow => 'Theluji';

  @override
  String get fireworks => 'Fataki';

  @override
  String get confetti => 'Konfeti';

  @override
  String get fallingLeaves => 'Kuanguka Majani';

  @override
  String get themeMusic => 'Muziki wa Mandhari';

  @override
  String get playThemeMusicOnDetailPages =>
      'Cheza muziki wa mandhari kwenye kurasa za maelezo';

  @override
  String get themeMusicVolume => 'Sauti ya Muziki wa Mandhari';

  @override
  String get themeMusicSettingsSubtitle =>
      'Kurasa za maelezo, safu za nyumbani, na sauti';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows =>
      'Muziki wa Mandhari kwenye Safu Mlalo za Nyumbani';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Cheza unapovinjari skrini ya nyumbani';

  @override
  String get loopThemeMusic => 'Rudia Muziki wa Mandhari';

  @override
  String get loopThemeMusicSubtitle =>
      'Rudia wimbo badala ya kuucheza mara moja';

  @override
  String get detailsBackgroundBlur => 'Ukungu wa Mandharinyuma ya Maelezo';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Ukungu wa Mandharinyuma ya Kuvinjari';

  @override
  String get maxStreamingBitrate => 'Upeo wa Bitrate ya Utiririshaji';

  @override
  String get maxResolution => 'Azimio la Juu';

  @override
  String get playerZoomMode => 'Modi ya Kukuza Mchezaji';

  @override
  String get settingsScrollWheelAction => 'Gurudumu la kusogeza la kipanya';

  @override
  String get settingsScrollWheelActionDescription =>
      'Chagua kitendo cha kusogeza gurudumu la kipanya juu ya video wakati wa uchezaji.';

  @override
  String get scrollWheelActionOff => 'Imezimwa';

  @override
  String get scrollWheelActionSeek => 'Sogeza (mbele / nyuma)';

  @override
  String get scrollWheelActionVolume => 'Sauti';

  @override
  String get playerTooltipVolume => 'Sauti';

  @override
  String get fit => 'Inafaa';

  @override
  String get autoCrop => 'Mazao ya Kiotomatiki';

  @override
  String get stretch => 'Nyosha';

  @override
  String get refreshRateSwitching => 'Onyesha upya Kiwango cha Kubadilisha';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Kiwango kwenye TV';

  @override
  String get scaleOnDevice => 'Kupima kwenye Kifaa';

  @override
  String get trickPlay => 'Mchezo wa hila';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Onyesha vijipicha vya kukagua unapotafuta';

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
  String get showDescriptionOnPause => 'Onyesha Maelezo kuhusu Kusitisha';

  @override
  String get dimVideoShowOverview =>
      'Fifisha video na uonyeshe maandishi ya muhtasari huku umesitishwa';

  @override
  String get osdLockButton => 'Kitufe cha Kufunga OSD';

  @override
  String get osdLockButtonDescription =>
      'Onyesha kitufe cha kufunga kinachozuia ingizo la mguso hadi kibonyezwe kwa muda mrefu';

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
  String get audioBehavior => 'Tabia ya Sauti';

  @override
  String get directStream => 'Mtiririko wa moja kwa moja';

  @override
  String get downmixToStereo => 'Mchanganyiko wa chini hadi Stereo';

  @override
  String get defaultAudioLanguage => 'Lugha Chaguomsingi ya Sauti';

  @override
  String get fallbackAudioLanguage => 'Lugha Mbadala ya Sauti';

  @override
  String get preferDefaultAudioTrack =>
      'Pendelea Mkondo Chaguo-msingi wa Sauti';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Pendelea mkondo asili wa sauti kuliko udubu uliotafsiriwa.';

  @override
  String get preferAudioDescription => 'Pendelea Mikondo ya Maelezo ya Sauti';

  @override
  String get preferAudioDescriptionDescription =>
      'Pendelea mikondo ya maelezo ya sauti kuliko mikondo ya kawaida.';

  @override
  String get transcodingAudio => 'Kubadilisha Msimbo (Sauti)';

  @override
  String get directStreamRemux => 'Mtiririko wa Moja kwa Moja (Remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Kubadilisha Msimbo (Kasi ya Biti au Mwonekano)';

  @override
  String get transcodingVideoAndAudio => 'Kubadilisha Msimbo (Video na Sauti)';

  @override
  String get transcodingVideo => 'Kubadilisha Msimbo (Video)';

  @override
  String get autoServerDefault => 'Otomatiki (Chaguomsingi ya Seva)';

  @override
  String get english => 'Kiingereza';

  @override
  String get spanish => 'Kihispania';

  @override
  String get french => 'Kifaransa';

  @override
  String get german => 'Kijerumani';

  @override
  String get italian => 'Kiitaliano';

  @override
  String get portuguese => 'Kireno';

  @override
  String get japanese => 'Kijapani';

  @override
  String get korean => 'Kikorea';

  @override
  String get chinese => 'Kichina';

  @override
  String get russian => 'Kirusi';

  @override
  String get arabic => 'Kiarabu';

  @override
  String get hindi => 'Kihindi';

  @override
  String get dutch => 'Kiholanzi';

  @override
  String get swedish => 'Kiswidi';

  @override
  String get norwegian => 'Kinorwe';

  @override
  String get danish => 'Kideni';

  @override
  String get finnish => 'Kifini';

  @override
  String get polish => 'Kipolandi';

  @override
  String get ac3Passthrough => 'Njia ya AC3';

  @override
  String get dtsPassthrough => 'Njia ya DTS';

  @override
  String get trueHdSupport => 'Msaada wa TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Sauti ya Bitstream DTS kwa AVR pekee; inahitaji usaidizi wa mpokeaji na wimbo wa chanzo wa DTS';

  @override
  String get settingsAudioFallbackCodec => 'Kodeki Mbadala ya Sauti';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Chagua muundo lengwa wa kubadilisha msimbo wa sauti ya chaneli nyingi wakati mkondo asili hauwezi kuchezwa moja kwa moja au kupitishwa.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Tambua Kiotomatiki\n(Inapendekezwa)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Chaguo-msingi)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Stereo Pekee)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Yenye Ufanisi)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Bila Hasara)';

  @override
  String get settingsMaxAudioChannels => 'Chaneli za Juu za Sauti';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Sanidi idadi ya juu ya chaneli za mfumo wako wa sauti. Chochote chenye chaneli zaidi kitapunguzwa au kubadilishwa ili kitoshee.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Tambua Kiotomatiki\n(Chaguo-msingi la Maunzi)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Quadraphonic';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (Ya Kina)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough ya Kodeki';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Washa miundo ambayo AVR au kifaa chako cha HDMI kinaunga mkono pekee.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 Passthrough';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core Passthrough';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA Passthrough';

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
  String get settingsAudioTrueHdPassthrough => 'TrueHD Passthrough';

  @override
  String get settingsDetectedAudioCapabilities =>
      'Uwezo wa Sauti Uliotambuliwa';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Hakuna muhtasari wa uwezo wa wakati wa utekelezaji unaopatikana bado.';

  @override
  String get settingsAudioRouteLabel => 'Njia';

  @override
  String get settingsAudioDecodeLabel => 'Usimbuaji';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'Njia ya sauti ya HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Spika';

  @override
  String get settingsAudioRouteHeadphones => 'Vipokea sauti';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Uchunguzi';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Kiwango cha Video';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Masafa ya Video';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Kodeki ya Manukuu';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Kodeki za Sauti Zinazoruhusiwa';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'Kodeki za Sauti za HLS MPEG-TS';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'Kodeki za Sauti za HLS fMP4';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'audio-spdif passthrough';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute =>
      'Njia ya Sauti Inayotumika';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Uwezo wa Njia Kutumia Sauti ya HD';

  @override
  String get nightMode => 'Hali ya Usiku';

  @override
  String get compressDynamicRange => 'Finyaza masafa yanayobadilika';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'mpv ya hali ya juu';

  @override
  String get enableCustomMpvConf => 'Washa Custom mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Tumia mpv.conf iliyoainishwa na mtumiaji kabla ya uchezaji kuanza';

  @override
  String get unsafeAdvancedMpvOptions => 'Chaguo za Kina za mpv zisizo salama';

  @override
  String get unsafeMpvOptionsDescription =>
      'Ruhusu seti pana ya chaguzi za mpv. Inaweza kuvunja tabia ya kucheza tena.';

  @override
  String get hardwareDecoding => 'Usimbuaji wa maunzi';

  @override
  String get hardwareDecodingSubtitle =>
      'Inaweza kuboresha utendakazi lakini inaweza kusababisha matatizo ya kucheza kwenye baadhi ya vifaa.';

  @override
  String get nextUpAndQueuing => 'Inayofuata na Kuweka Foleni';

  @override
  String get nextUpDisplay => 'Onyesho linalofuata';

  @override
  String get extended => 'Imepanuliwa';

  @override
  String get minimal => 'Ndogo';

  @override
  String get nextUpTimeout => 'Muda Unaofuata Umekwisha';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Kuweka Foleni kwa Vyombo vya Habari';

  @override
  String get autoQueueNextEpisodes => 'Panga vipindi vifuatavyo';

  @override
  String get stillWatchingPrompt => 'Bado Unatazama Uhakika';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Baada ya vipindi $episodes / saa $hours';
  }

  @override
  String get resumeAndSkip => 'Endelea na Uruke';

  @override
  String get resumeRewind => 'Endelea Kurudisha nyuma';

  @override
  String get unpauseRewind => 'Acha Kurejesha nyuma';

  @override
  String get fiveSeconds => '5 sekunde';

  @override
  String get tenSeconds => 'Sekunde 10';

  @override
  String get fifteenSeconds => 'Sekunde 15';

  @override
  String get thirtySeconds => 'Sekunde 30';

  @override
  String get skipBackLength => 'Ruka Urefu wa Nyuma';

  @override
  String get skipForwardLength => 'Ruka Urefu wa Mbele';

  @override
  String get customMpvConfPath => 'Njia maalum ya mpv.conf';

  @override
  String get notSetMpvConf =>
      'Haijawekwa. Moon TV itajaribu mpv.conf chaguo-msingi katika folda za programu/data.';

  @override
  String get selectMpvConf => 'Chagua mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Mipangilio ya mtindo (ukubwa, rangi, mkato) inatumika kwa manukuu yanayotegemea maandishi (SRT, VTT, TTML). Manukuu ya ASS/SSA hutumia mtindo wao wenyewe uliopachikwa isipokuwa \"ASS/SSA Direct Play\" imezimwa. Manukuu ya Bitmap (PGS, DVB, VobSub) hayawezi kubadilishwa mtindo.';

  @override
  String get defaultSubtitleLanguage => 'Lugha Chaguomsingi ya Manukuu';

  @override
  String get defaultToNoSubtitles => 'Chaguomsingi kwa Hakuna Manukuu';

  @override
  String get turnOffSubtitlesByDefault => 'Zima manukuu kwa chaguomsingi';

  @override
  String get subtitleSize => 'Ukubwa wa Manukuu';

  @override
  String get textFillColor => 'Rangi ya Kujaza Maandishi';

  @override
  String get backgroundColor => 'Rangi ya Mandharinyuma';

  @override
  String get textStrokeColor => 'Rangi ya Kiharusi cha Maandishi';

  @override
  String get subtitleCustomization => 'Kubinafsisha Manukuu';

  @override
  String get subtitleCustomizationDescription =>
      'Badilisha mwonekano wa manukuu kukufaa';

  @override
  String get subtitleMode => 'Modi ya Manukuu';

  @override
  String get subtitleModeFlagged => 'Yaliyoalamishwa';

  @override
  String get subtitleModeAlways => 'Kila Wakati';

  @override
  String get subtitleModeForeign => 'Lugha ya Kigeni';

  @override
  String get subtitleModeForced => 'Yaliyolazimishwa';

  @override
  String get subtitleModeFlaggedDescription =>
      'Hucheza mikondo iliyoalamishwa katika metadata ya faili la maudhui kama \"default\" au \"forced\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Hupakia na kuonyesha manukuu kiotomatiki kila video inapoanza.';

  @override
  String get subtitleModeForeignDescription =>
      'Huwasha manukuu kiotomatiki ikiwa mkondo chaguo-msingi wa sauti uko katika lugha ya kigeni.';

  @override
  String get subtitleModeForcedDescription =>
      'Hupakia manukuu yaliyowekwa alama ya \"forced\" pekee.';

  @override
  String get subtitleModeNoneDescription =>
      'Huzima kabisa upakiaji wa manukuu wa kiotomatiki.';

  @override
  String get fallbackSubtitleLanguage => 'Lugha Mbadala ya Manukuu';

  @override
  String get subtitleStream => 'Mkondo wa Manukuu';

  @override
  String get subtitlePreviewText =>
      'Mbweha wa kahawia haraka anaruka juu ya mbwa mvivu';

  @override
  String get verticalOffset => 'Wima Offset';

  @override
  String get pgsDirectPlay => 'Uchezaji wa moja kwa moja wa PGS';

  @override
  String get directPlayPgsSubtitles => 'Cheza manukuu ya PGS moja kwa moja';

  @override
  String get assSsaDirectPlay => 'Uchezaji wa moja kwa moja wa ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Cheza manukuu ya ASS/SSA moja kwa moja';

  @override
  String get white => 'Nyeupe';

  @override
  String get black => 'Nyeusi';

  @override
  String get yellow => 'Njano';

  @override
  String get green => 'Kijani';

  @override
  String get cyan => 'Samawati';

  @override
  String get red => 'Nyekundu';

  @override
  String get transparent => 'Uwazi';

  @override
  String get semiTransparentBlack => 'Nusu-wazi Nyeusi';

  @override
  String get global => 'Ulimwenguni';

  @override
  String get desktop => 'Eneo-kazi';

  @override
  String get mobile => 'Simu ya Mkononi';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Mipangilio ya wasifu wa $profile imepakiwa.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Imeshindwa kupakia mipangilio ya wasifu wa $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Mipangilio ya ndani imesawazishwa na wasifu wa $profile.';
  }

  @override
  String get customizationProfile => 'Wasifu wa Kubinafsisha';

  @override
  String get customizationProfileDescription =>
      'Chagua wasifu wa kupakia, kuhariri na kusawazisha. Global inatumika kila mahali isipokuwa wasifu wa kifaa uubatilishe. Kitone cha kijani kinaonyesha wasifu wako wa sasa wa kifaa.';

  @override
  String get loadProfile => 'Pakia Wasifu';

  @override
  String get syncing => 'Inasawazisha...';

  @override
  String get syncToProfile => 'Sawazisha kwa Wasifu';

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
  String get profileSyncHidden => 'Usawazishaji wa Wasifu Umefichwa';

  @override
  String get enablePluginSyncDescription =>
      'Washa Usawazishaji wa Programu-jalizi ya Seva katika mipangilio ya Programu-jalizi ili kuonyesha vidhibiti vya wasifu hapa.';

  @override
  String get quality => 'Ubora';

  @override
  String get defaultDownloadQuality => 'Ubora Chaguomsingi wa Upakuaji';

  @override
  String get network => 'Mtandao';

  @override
  String get wifiOnlyDownloads => 'Vipakuliwa vya WiFi Pekee';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Onyesha vipakuliwa kwenye seva';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Ruhusu msimamizi wa seva aone vipakuliwa vyako vilivyobadilishwa msimbo kwenye dashibodi';

  @override
  String get onlyDownloadOnWifi => 'Pakua tu wakati umeunganishwa kwenye WiFi';

  @override
  String get storage => 'Hifadhi';

  @override
  String get storageUsed => 'Hifadhi Imetumika';

  @override
  String get manage => 'Dhibiti';

  @override
  String get calculating => 'Inakokotoa...';

  @override
  String get downloadLocation => 'Pakua Mahali';

  @override
  String get defaultLabel => 'Chaguomsingi';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Hifadhi kwenye folda ya Vipakuliwa';

  @override
  String get downloadsVisibleToOtherApps =>
      'Vipakuliwa/MoonTV, inaonekana kwa programu zingine';

  @override
  String get dangerZone => 'Eneo la Hatari';

  @override
  String get clearAllDownloads => 'Futa Vipakuliwa Vyote';

  @override
  String get original => 'Asili';

  @override
  String get changeDownloadLocation => 'Badilisha Mahali pa Kupakua';

  @override
  String get changeDownloadLocationDescription =>
      'Vipakuliwa vipya vitahifadhiwa kwenye folda iliyochaguliwa. Vipakuliwa vilivyopo vitasalia katika eneo vilipo sasa na vinaweza kudhibitiwa kutoka kwa mipangilio ya Hifadhi.';

  @override
  String get confirm => 'Thibitisha';

  @override
  String get cannotWriteToFolder =>
      'Haiwezi kuandika kwa folda iliyochaguliwa. Tafadhali chagua eneo tofauti au toa vibali vya kuhifadhi.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Ungependa kuhifadhi kwenye folda ya Vipakuliwa?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Midia iliyopakuliwa itahifadhiwa kwenye Vipakuliwa/MoonTV kwenye kifaa chako. Faili hizi zitaonekana kwa programu zingine kama vile ghala yako au kicheza muziki.\n\nVipakuliwa vilivyopo vitasalia katika eneo vilipo sasa.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Wezesha';

  @override
  String get clearAllDownloadsWarning =>
      'Hii itafuta midia yote iliyopakuliwa na haiwezi kutenduliwa.';

  @override
  String get clearAll => 'Futa Zote';

  @override
  String get navigationStyle => 'Mtindo wa Urambazaji';

  @override
  String get topBar => 'Upau wa Juu';

  @override
  String get leftSidebar => 'Utepe wa Kushoto';

  @override
  String get showShuffleButton => 'Onyesha Kitufe cha Changanya';

  @override
  String get showGenresButton => 'Onyesha Kitufe cha Aina';

  @override
  String get showFavoritesButton => 'Onyesha Kitufe cha Vipendwa';

  @override
  String get showLibrariesInToolbar => 'Onyesha Maktaba kwenye Upauzana';

  @override
  String get navbarAlwaysExpanded =>
      'Panua Lebo za Upau wa Urambazaji Kila Wakati';

  @override
  String get showSeerrButton => 'Onyesha Kitufe cha Gundua';

  @override
  String get navbarOpacity => 'Uwazi wa Upau wa Urambazaji';

  @override
  String get navbarColor => 'Rangi ya Upau wa Urambazaji';

  @override
  String get gray => 'Kijivu';

  @override
  String get darkBlue => 'Bluu iliyokolea';

  @override
  String get purple => 'Zambarau';

  @override
  String get teal => 'Kijani-buluu';

  @override
  String get navy => 'Buluu Nyeusi';

  @override
  String get charcoal => 'Mkaa';

  @override
  String get brown => 'Kahawia';

  @override
  String get darkRed => 'Nyekundu Iliyokolea';

  @override
  String get darkGreen => 'Kijani Kijani';

  @override
  String get slate => 'Kijivu-buluu';

  @override
  String get indigo => 'Kihindi';

  @override
  String get libraryDisplay => 'Onyesho la Maktaba';

  @override
  String get posterSize => 'Ukubwa wa Bango';

  @override
  String get extraLarge => 'Kubwa Zaidi';

  @override
  String get imageType => 'Aina ya Picha';

  @override
  String get posterLabel => 'Bango';

  @override
  String get thumbnailLabel => 'Kijipicha';

  @override
  String get bannerLabel => 'Bango';

  @override
  String get overridePerLibrarySettings =>
      'Batilisha Mipangilio ya Kila Maktaba';

  @override
  String get applyImageTypeToAllLibraries =>
      'Tumia aina ya picha kwenye maktaba zote';

  @override
  String get multiServerLibraries => 'Maktaba za Seva nyingi';

  @override
  String get showLibrariesFromAllServers =>
      'Onyesha maktaba kutoka kwa seva zote zilizounganishwa';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Washa Mwonekano wa Folda';

  @override
  String get showFolderBrowsingOption =>
      'Onyesha chaguo la kuvinjari kwenye folda';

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
  String get groupItemsIntoCollections => 'Panga Vipengee katika Makusanyo';

  @override
  String get hideCollectionAssociatedItems =>
      'Ficha vipengee vya maktaba vinavyohusiana na Mkusanyo unapovinjari maktaba';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'Ilani ya Kupanga Maktaba';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Ili kutumia mpangilio huu, tafadhali hakikisha mipangilio ya maktaba ya \"Panga filamu katika makusanyo\" na/au \"Panga vipindi katika makusanyo\" imewashwa chini ya mipangilio ya Onyesho ya maktaba yako kwenye seva.';

  @override
  String get libraryVisibility => 'Mwonekano wa Maktaba';

  @override
  String get libraryVisibilityDescription =>
      'Geuza mwonekano wa ukurasa wa nyumbani kwa kila maktaba. Anzisha tena Moon TV ili mabadiliko yaanze kutumika.';

  @override
  String get showInNavigation => 'Onyesha katika urambazaji';

  @override
  String get showInLatestMedia => 'Onyesha kwenye media za hivi punde';

  @override
  String get sourceLibraries => 'Maktaba za Chanzo';

  @override
  String get unknown => 'Haijulikani';

  @override
  String get sourceCollections => 'Makusanyo ya Chanzo';

  @override
  String get excludedGenres => 'Aina Zisizojumuishwa';

  @override
  String get selectAll => 'Chagua Zote';

  @override
  String itemsSelected(int count) {
    return '$count vimechaguliwa';
  }

  @override
  String get mediaBar => 'Upau wa Vyombo vya habari';

  @override
  String get mediaSources => 'Vyanzo vya Vyombo vya Habari';

  @override
  String get behavior => 'Tabia';

  @override
  String get seconds => 'sekunde';

  @override
  String get localPreviews => 'Muhtasari wa Karibu Nawe';

  @override
  String get localPreviewsDescription =>
      'Sanidi trela, midia na onyesho la kukagua sauti.';

  @override
  String get mediaBarMode => 'Mtindo wa Baa ya Vyombo vya habari';

  @override
  String get mediaBarModeDescription =>
      'Chagua kati ya mitindo mbalimbali ya upau wa midia, au zima upau wa midia';

  @override
  String get mediaBarModeMoonfin => 'Klasiki';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Imezimwa';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Washa Upau wa Midia';

  @override
  String get showFeaturedContentSlideshow =>
      'Onyesha onyesho la slaidi la maudhui yaliyoangaziwa nyumbani';

  @override
  String get contentType => 'Aina ya Maudhui';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Filamu na Vipindi vya Televisheni';

  @override
  String get moviesOnly => 'Filamu Pekee';

  @override
  String get tvShowsOnly => 'Vipindi vya Televisheni Pekee';

  @override
  String get itemCount => 'Hesabu ya Bidhaa';

  @override
  String get noneSelected => 'Hakuna iliyochaguliwa';

  @override
  String get noneExcluded => 'Hakuna iliyotengwa';

  @override
  String get autoAdvance => 'Maendeleo ya Kiotomatiki';

  @override
  String get autoAdvanceSlides =>
      'Sogeza kiotomatiki hadi kwenye slaidi inayofuata';

  @override
  String get autoAdvanceInterval => 'Muda wa Mapema Otomatiki';

  @override
  String get trailerPreview => 'Onyesho la Kuchungulia Trela';

  @override
  String get autoPlayTrailers =>
      'Cheza trela kiotomatiki kwenye upau wa midia baada ya sekunde 3';

  @override
  String get trailerAudio => 'Sauti ya Trela';

  @override
  String get enableTrailerAudio =>
      'Washa sauti ya trela kwenye upau wa maudhui';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'Muhtasari wa Kipindi';

  @override
  String get mediaPreview => 'Hakiki ya Vyombo vya Habari';

  @override
  String get episodePreviewDescription =>
      'Cheza onyesho la kuchungulia la ndani la sekunde 30 kwenye kadi zilizolengwa, zinazoelea au zilizobonyezwa kwa muda mrefu';

  @override
  String get mediaPreviewDescription =>
      'Cheza onyesho la kuchungulia la ndani la sekunde 30 kwenye kadi zilizolengwa, zinazoelea au zilizobonyezwa kwa muda mrefu';

  @override
  String get previewAudio => 'Hakiki Sauti';

  @override
  String get enablePreviewAudio =>
      'Washa sauti kwa maonyesho ya trela na vipindi';

  @override
  String get latestMedia => 'Vyombo vya Habari vya Hivi Punde';

  @override
  String get recentlyReleased => 'Iliyotolewa Hivi Karibuni';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Vyombo vya Habari Vyangu';

  @override
  String get myMediaSmall => 'Vyombo vya Habari Vyangu (Ndogo)';

  @override
  String get continueWatching => 'Endelea Kutazama';

  @override
  String get resumeAudio => 'Rejesha Sauti';

  @override
  String get resumeBooks => 'Rejesha Vitabu';

  @override
  String get activeRecordings => 'Rekodi Zinazotumika';

  @override
  String get nextUp => 'Inayofuata';

  @override
  String get playlists => 'Orodha za kucheza';

  @override
  String get liveTV => 'TV ya moja kwa moja';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Sehemu za Nyumbani';

  @override
  String get resetToDefaults => 'Weka upya kwa chaguomsingi';

  @override
  String get homeRowPosterSize => 'Ukubwa wa Bango la Safu ya Nyumbani';

  @override
  String get perRowImageTypeSelection =>
      'Uteuzi wa Aina ya Picha kwa Safu Mlalo';

  @override
  String get configureImageTypeForEachRow =>
      'Sanidi aina ya picha kwa kila safu mlalo ya nyumbani iliyowezeshwa';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Unganisha Endelea Kutazama na Inayofuata';

  @override
  String get combineBothRows =>
      'Changanya safu zote mbili kwenye sehemu moja ya nyumbani';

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
  String get fullScreenRows => 'Safu za Nyumbani Zilizopanuliwa';

  @override
  String get fullScreenRowsDescription =>
      'Punguza safu za nyumbani hadi safu 1 kwa kila skrini';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Aina ya Picha kwa Safu Mlalo';

  @override
  String get perRowSettings => 'Mipangilio ya Kila Safu';

  @override
  String get autoLogin => 'Ingia kiotomatiki';

  @override
  String get lastUser => 'Mtumiaji wa Mwisho';

  @override
  String get currentUser => 'Mtumiaji wa Sasa';

  @override
  String get alwaysAuthenticate => 'Thibitisha kila wakati';

  @override
  String get requirePasswordWithToken =>
      'Inahitaji nenosiri hata kwa tokeni iliyohifadhiwa';

  @override
  String get confirmExit => 'Thibitisha Toka';

  @override
  String get showConfirmationBeforeExiting =>
      'Onyesha uthibitisho kabla ya kuondoka';

  @override
  String get blockContentWithRatings => 'Zuia maudhui kwa ukadiriaji ufuatao:';

  @override
  String get noContentRatingsFound =>
      'Bado hakuna ukadiriaji wa maudhui uliopatikana kwenye seva hii.';

  @override
  String get couldNotLoadServerRatings =>
      'Haikuweza kupakia ukadiriaji wa seva. Inaonyesha ukadiriaji uliohifadhiwa pekee.';

  @override
  String get couldNotRefreshRatings =>
      'Haikuweza kuonyesha upya ukadiriaji kutoka kwa seva. Inaonyesha ukadiriaji uliohifadhiwa.';

  @override
  String get enablePinCode => 'Washa Msimbo wa PIN';

  @override
  String get requirePinToAccess => 'Inahitaji PIN ili kufikia akaunti yako';

  @override
  String get changePin => 'Badilisha PIN';

  @override
  String get setNewPinCode => 'Weka msimbo mpya wa PIN';

  @override
  String get removePin => 'Ondoa PIN';

  @override
  String get removePinProtection => 'Ondoa ulinzi wa msimbo wa PIN';

  @override
  String get screensaver => 'Bongo';

  @override
  String get inAppScreensaver => 'Kiokoa skrini cha Ndani ya Programu';

  @override
  String get enableBuiltInScreensaver =>
      'Washa kihifadhi skrini kilichojengewa ndani';

  @override
  String get mode => 'Modi';

  @override
  String get libraryArt => 'Sanaa ya Maktaba';

  @override
  String get logo => 'Nembo';

  @override
  String get clock => 'Saa';

  @override
  String get timeout => 'Muda umekwisha';

  @override
  String minutesShort(int minutes) {
    return 'dk $minutes';
  }

  @override
  String get dimmingLevel => 'Kiwango cha Kufifia';

  @override
  String get maxAgeRating => 'Ukadiriaji wa Umri wa Juu';

  @override
  String get any => 'Yoyote';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Inahitaji Ukadiriaji wa Umri';

  @override
  String get onlyShowRatedContent => 'Onyesha maudhui yaliyokadiriwa pekee';

  @override
  String get showClock => 'Onyesha Saa';

  @override
  String get displayClockDuringScreensaver => 'Onyesha saa wakati wa skrini';

  @override
  String get clockModeStatic => 'Tuli';

  @override
  String get clockModeBouncing => 'Inayoruka';

  @override
  String get rottenTomatoesCritics => 'Nyanya zilizooza (Wakosoaji)';

  @override
  String get rottenTomatoesAudience => 'Nyanya zilizooza (Hadhira)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (Mtumiaji)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Ukadiriaji wa Jumuiya';

  @override
  String get ratings => 'Ukadiriaji';

  @override
  String get additionalRatings => 'Ukadiriaji wa Ziada';

  @override
  String get showMdbListAndTmdbRatings =>
      'Onyesha ukadiriaji wa MDBList na TMDB';

  @override
  String get ratingLabels => 'Lebo za Ukadiriaji';

  @override
  String get showLabelsNextToIcons =>
      'Onyesha lebo karibu na aikoni za ukadiriaji';

  @override
  String get ratingBadges => 'Beji za Ukadiriaji';

  @override
  String get showDecorativeBadges =>
      'Onyesha beji za mapambo nyuma ya ukadiriaji';

  @override
  String get episodeRatings => 'Ukadiriaji wa Vipindi';

  @override
  String get showRatingsOnEpisodes =>
      'Onyesha ukadiriaji kwenye vipindi mahususi';

  @override
  String get ratingSources => 'Vyanzo vya Ukadiriaji';

  @override
  String get ratingSourcesDescription =>
      'Washa na upange upya vyanzo vya ukadiriaji vinavyoonyeshwa kwenye programu nzima';

  @override
  String get pluginLabel => 'Programu-jalizi ya Moonbase';

  @override
  String get pluginDetected => 'Programu-jalizi Imegunduliwa';

  @override
  String get pluginNotDetected => 'Programu-jalizi Haijagunduliwa';

  @override
  String get pluginDetectedDescription =>
      'Programu-jalizi ya seva imegunduliwa. Usawazishaji umewashwa kiotomatiki mara ya kwanza programu-jalizi inapopatikana.';

  @override
  String get pluginNotDetectedDescription =>
      'Programu-jalizi ya seva haijatambuliwa kwa sasa. Mipangilio ya ndani bado inatumia thamani zilizohifadhiwa au chaguomsingi zilizojumuishwa.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nToleo: $version';
  }

  @override
  String get availableServices => 'Huduma Zinazopatikana';

  @override
  String get serverPluginSync => 'Usawazishaji wa Programu-jalizi ya Seva';

  @override
  String get syncSettingsWithPlugin =>
      'Sawazisha mipangilio na programu-jalizi ya seva';

  @override
  String get whatSyncControls => 'Vidhibiti vipi vya kusawazisha';

  @override
  String get syncControlsDescription =>
      'Usawazishaji hudhibiti tu ikiwa mipangilio inayoungwa mkono na programu-jalizi inasukumwa hadi na kuvutwa kutoka kwa seva. Uteuzi wa wasifu na vitendo vya kusawazisha wasifu viko katika mipangilio ya Kubinafsisha wakati usawazishaji wa programu-jalizi umewashwa.';

  @override
  String get recentRequests => 'Maombi ya Hivi Karibuni';

  @override
  String get recentlyAdded => 'Iliyoongezwa Hivi Karibuni';

  @override
  String get trending => 'Zinazovuma';

  @override
  String get popularMovies => 'Filamu Maarufu';

  @override
  String get movieGenres => 'Aina za Filamu';

  @override
  String get upcomingMovies => 'Filamu Zinazokuja';

  @override
  String get studios => 'Studio';

  @override
  String get popularSeries => 'Mfululizo Maarufu';

  @override
  String get seriesGenres => 'Aina za Msururu';

  @override
  String get upcomingSeries => 'Msururu Ujao';

  @override
  String get networks => 'Mitandao';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Gundua';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Weka upya safu mlalo ziwe chaguomsingi';

  @override
  String get enableSeerr => 'Washa Gundua';

  @override
  String get showSeerrInNavigation =>
      'Onyesha Gundua katika urambazaji (inahitaji kuwekwa kwenye seva)';

  @override
  String get seerrUnavailable =>
      'Haipatikani kwa sababu Gundua imezimwa kwenye seva.';

  @override
  String get nsfwFilter => 'Kichujio cha NSFW';

  @override
  String get hideAdultContent => 'Ficha maudhui ya watu wazima katika matokeo';

  @override
  String get seerrNotificationsSection => 'Arifa';

  @override
  String get seerrNotifyNewRequestsTitle => 'Arifa za maombi mapya';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Nijulishe mtu anapowasilisha ombi';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Masasisho ya maombi';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Yaliyoidhinishwa, yaliyokataliwa, na yaliyoongezwa kwenye maktaba yako';

  @override
  String get seerrNotifyIssuesTitle => 'Masasisho ya matatizo';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Matatizo mapya, majibu, na masuluhisho';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'Umeingia kama: $username';
  }

  @override
  String get discoverRows => 'Ukurasa wa Gundua';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Chagua safu za kuonyesha kwenye ukurasa wa Gundua. Buruta ili kupanga upya. Mpangilio wako utatumika pia kwenye vifaa vyako vingine.';

  @override
  String get discoverRowsDescription =>
      'Chagua safu za kuonyesha kwenye ukurasa wa Gundua. Buruta ili kupanga upya.';

  @override
  String get enabled => 'Imewashwa';

  @override
  String get hidden => 'Imefichwa';

  @override
  String get aboutTitle => 'Kuhusu';

  @override
  String versionValue(String version) {
    return 'Toleo $version';
  }

  @override
  String get openSourceLicenses => 'Leseni za Chanzo Huria';

  @override
  String get sourceCode => 'Msimbo wa Chanzo';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Angalia Sasisho Sasa';

  @override
  String get checksLatestDesktopRelease =>
      'Huangalia toleo jipya zaidi la eneo-kazi la jukwaa hili';

  @override
  String get youAreUpToDate => 'Umesasishwa.';

  @override
  String get couldNotCheckForUpdates =>
      'Haikuweza kuangalia masasisho kwa sasa.';

  @override
  String get noCompatibleUpdate =>
      'Hakuna kifurushi kinachooana cha sasisho kilichopatikana kwa mfumo huu.';

  @override
  String get updateChecksNotSupported =>
      'Ukaguzi wa sasisho hautumiki kwenye mfumo huu.';

  @override
  String get updateNotificationsDisabled => 'Arifa za sasisho zimezimwa.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Tafadhali subiri kabla ya kuangalia tena.';

  @override
  String get latestUpdateAlreadyShown =>
      'Sasisho la hivi punde tayari limeonyeshwa.';

  @override
  String get updateAvailable => 'Sasisho linapatikana.';

  @override
  String updateAvailableVersion(String version) {
    return 'Sasisho linapatikana: v$version';
  }

  @override
  String get updateNotifications => 'Sasisha Arifa';

  @override
  String get showWhenUpdatesAvailable =>
      'Onyesha wakati masasisho yanapatikana';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Inapatikana';
  }

  @override
  String get readReleaseNotes => 'Soma Vidokezo vya Kutolewa';

  @override
  String get downloadingUpdate => 'Inapakua sasisho...';

  @override
  String get updateDownloadFailed =>
      'Imeshindwa kupakua. Tafadhali jaribu tena.';

  @override
  String get openReleasesPage => 'Fungua Ukurasa wa Matoleo';

  @override
  String get navigation => 'Urambazaji';

  @override
  String get watchedIndicatorsBackdrops => 'Viashiria vilivyotazamwa, mandhari';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Rangi ya kuzingatia, viashiria vilivyotazamwa, mandhari';

  @override
  String get navbarStyleToolbarAppearance =>
      'Mtindo wa Upau wa Uelekezaji, vifungo vya upau wa vidhibiti, mwonekano';

  @override
  String get reorderToggleHomeRows =>
      'Panga upya na ugeuze safu mlalo za nyumbani';

  @override
  String get featuredContentAppearance => 'Maudhui yaliyoangaziwa, mwonekano';

  @override
  String get posterSizeImageTypeFolderView =>
      'Saizi ya bango, aina ya picha, mwonekano wa folda';

  @override
  String get mdbListTmdbRatingSources =>
      'MDBList, TMDB, na vyanzo vya ukadiriaji';

  @override
  String get storageLimit => 'Kikomo cha Hifadhi';

  @override
  String get noLimit => 'Hakuna kikomo';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Kikomo cha akiba ya picha';

  @override
  String get clearImageCache => 'Futa akiba ya picha';

  @override
  String get imageCacheCleared => 'Akiba ya picha imefutwa';

  @override
  String get clear => 'Futa';

  @override
  String get browse => 'Vinjari';

  @override
  String get seerr => 'Gundua';

  @override
  String get noResults => 'Hakuna matokeo';

  @override
  String get seerrAvailableStatus => 'Inapatikana';

  @override
  String get seerrRequestedStatus => 'Umeomba';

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
    return 'Inapakua · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Inaingiza';

  @override
  String itemsCount(int count) {
    return 'Vipengee $count';
  }

  @override
  String get seerrSettings => 'Mipangilio ya Gundua';

  @override
  String get requestMore => 'Omba Zaidi';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Ombi';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Ghairi Ombi';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Cheza katika Moon TV';

  @override
  String requestedByName(String name) {
    return 'Imeombwa na $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Idhinisha';

  @override
  String get declineAction => 'Kataa';

  @override
  String get similar => 'Sawa';

  @override
  String get recommendations => 'Mapendekezo';

  @override
  String cancelRequestForTitle(String title) {
    return 'Ghairi ombi la \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Ghairi maombi $count ya \"$title\"?';
  }

  @override
  String get keep => 'Weka';

  @override
  String get itemNotFoundInLibrary =>
      'Kipengee hakipatikani kwenye maktaba yako ya Moon TV';

  @override
  String get errorSearchingLibrary => 'Hitilafu katika kutafuta maktaba';

  @override
  String budgetAmount(String amount) {
    return 'Bajeti: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Mapato: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$label $count';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Omba $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Wasilisha Ombi';

  @override
  String get allSeasons => 'Misimu Yote';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Chaguzi za Juu';

  @override
  String get noServiceServersConfigured =>
      'Hakuna seva za huduma zilizosanidiwa';

  @override
  String get server => 'Seva';

  @override
  String get qualityProfile => 'Wasifu wa Ubora';

  @override
  String get rootFolder => 'Folda ya Mizizi';

  @override
  String get showMore => 'Onyesha Zaidi';

  @override
  String get appearances => 'Mionekano';

  @override
  String get crewSection => 'Wafanyakazi';

  @override
  String ageValue(int age) {
    return 'umri $age';
  }

  @override
  String get noRequests => 'Hakuna maombi';

  @override
  String get pendingStatus => 'Inasubiri';

  @override
  String get declinedStatus => 'Imekataliwa';

  @override
  String get partiallyAvailable => 'Inapatikana kwa Kiasi';

  @override
  String get downloadingStatus => 'Inapakua';

  @override
  String get approvedStatus => 'Imeidhinishwa';

  @override
  String get notRequestedStatus => 'Haijaombwa';

  @override
  String get blocklistedStatus => 'Imezuiwa';

  @override
  String get deletedStatus => 'Imefutwa';

  @override
  String get failedStatus => 'Imeshindwa';

  @override
  String get processingStatus => 'Inachakatwa';

  @override
  String modifiedByName(String name) {
    return 'Imebadilishwa na $name';
  }

  @override
  String get completedStatus => 'Imekamilika';

  @override
  String get requestErrorDuplicate => 'Kichwa hiki tayari kimeombwa';

  @override
  String get requestErrorQuota => 'Umefikia kikomo cha maombi';

  @override
  String get requestErrorBlocklisted => 'Kichwa hiki kimezuiwa';

  @override
  String get requestErrorNoSeasons => 'Hakuna misimu iliyosalia ya kuomba';

  @override
  String get requestErrorPermission => 'Huna ruhusa ya kufanya ombi hili';

  @override
  String get seerrRequestsTitle => 'Maombi';

  @override
  String get seerrIssuesTitle => 'Matatizo';

  @override
  String get sortNewest => 'Mapya Zaidi';

  @override
  String get sortLastModified => 'Yaliyobadilishwa Mwisho';

  @override
  String get noIssues => 'Hakuna matatizo';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Maombi $remaining kati ya $limit ya filamu yamesalia';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Maombi $remaining kati ya $limit ya misimu yamesalia';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Sehemu ya $name';
  }

  @override
  String get viewCollection => 'Angalia Mkusanyo';

  @override
  String get requestCollection => 'Omba Mkusanyo';

  @override
  String collectionMoviesSummary(int total, int available) {
    return 'Filamu $total · $available zinapatikana';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Omba filamu $count';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Inaomba $current kati ya $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Filamu $count zimeombwa';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Filamu $ok kati ya $total zimeombwa';
  }

  @override
  String get collectionAllRequested =>
      'Filamu zote tayari zinapatikana au zimeombwa';

  @override
  String get reportIssue => 'Ripoti Tatizo';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Sauti';

  @override
  String get whatsWrong => 'Kuna tatizo gani?';

  @override
  String get allEpisodes => 'Vipindi Vyote';

  @override
  String get episode => 'Kipindi';

  @override
  String get openStatus => 'Imefunguliwa';

  @override
  String get resolvedStatus => 'Limetatuliwa';

  @override
  String get resolveAction => 'Tatua';

  @override
  String get reopenAction => 'Fungua Tena';

  @override
  String reportedByName(String name) {
    return 'Imeripotiwa na $name';
  }

  @override
  String commentsCount(int count) {
    return 'maoni $count';
  }

  @override
  String get addComment => 'Ongeza maoni';

  @override
  String get deleteIssueConfirm => 'Futa tatizo hili?';

  @override
  String get submitReport => 'Wasilisha Ripoti';

  @override
  String get tmdbScore => 'Alama ya TMDB';

  @override
  String get releaseDateLabel => 'Tarehe ya Kutolewa';

  @override
  String get firstAirDateLabel => 'Tarehe ya Kwanza ya Hewa';

  @override
  String get revenueLabel => 'Mapato';

  @override
  String get runtimeLabel => 'Muda wa kukimbia';

  @override
  String get budgetLabel => 'Bajeti';

  @override
  String get originalLanguageLabel => 'Lugha Asilia';

  @override
  String get seasonsLabel => 'Misimu';

  @override
  String get episodesLabel => 'Vipindi';

  @override
  String get access => 'Ufikiaji';

  @override
  String get add => 'Ongeza';

  @override
  String get address => 'Anwani';

  @override
  String get analytics => 'Uchanganuzi';

  @override
  String get catalog => 'Katalogi';

  @override
  String get content => 'Maudhui';

  @override
  String get copy => 'Nakili';

  @override
  String get create => 'Unda';

  @override
  String get disable => 'Zima';

  @override
  String get done => 'Imekamilika';

  @override
  String get edit => 'Hariri';

  @override
  String get encoding => 'Usimbaji';

  @override
  String get error => 'Hitilafu';

  @override
  String get forward => 'Mbele';

  @override
  String get general => 'Jumla';

  @override
  String get go => 'Nenda';

  @override
  String get install => 'Sakinisha';

  @override
  String get installed => 'Imesakinishwa';

  @override
  String get interval => 'Muda';

  @override
  String get name => 'Jina';

  @override
  String get networking => 'Mtandao';

  @override
  String get next => 'Inayofuata';

  @override
  String get path => 'Njia';

  @override
  String get paused => 'Imesitishwa';

  @override
  String get permissions => 'Ruhusa';

  @override
  String get play => 'Cheza';

  @override
  String get pause => 'Sitisha';

  @override
  String get processing => 'Inachakata';

  @override
  String get profile => 'Wasifu';

  @override
  String get provider => 'Mtoa huduma';

  @override
  String get refresh => 'Onyesha upya';

  @override
  String get remote => 'Rimoti';

  @override
  String get rename => 'Badilisha jina';

  @override
  String get revoke => 'Batilisha';

  @override
  String get role => 'Jukumu';

  @override
  String get root => 'Mzizi';

  @override
  String get run => 'Kimbia';

  @override
  String get search => 'Tafuta';

  @override
  String get select => 'Chagua';

  @override
  String get send => 'Tuma';

  @override
  String get sessions => 'Vikao';

  @override
  String get set => 'Weka';

  @override
  String get status => 'Hali';

  @override
  String get stop => 'Simamisha';

  @override
  String get streaming => 'Kutiririsha';

  @override
  String get time => 'Muda';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Sanidua';

  @override
  String get up => 'Juu';

  @override
  String get update => 'Sasisha';

  @override
  String get upload => 'Pakia';

  @override
  String get unmute => 'Rejesha sauti';

  @override
  String get mute => 'Zima sauti';

  @override
  String get branding => 'Kuweka chapa';

  @override
  String get adminDrawerDashboard => 'Dashibodi';

  @override
  String get adminDrawerAnalytics => 'Uchanganuzi';

  @override
  String get adminDrawerSettings => 'Mipangilio';

  @override
  String get adminDrawerBranding => 'Kuweka chapa';

  @override
  String get adminDrawerUsers => 'Watumiaji';

  @override
  String get adminDrawerLibraries => 'Maktaba';

  @override
  String get adminDrawerDisplay => 'Onyesho';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'Mipangilio ya NFO';

  @override
  String get adminDrawerTranscoding => 'Kubadilisha msimbo';

  @override
  String get adminDrawerResume => 'Endelea';

  @override
  String get adminDrawerStreaming => 'Kutiririsha';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Vifaa';

  @override
  String get adminDrawerActivity => 'Shughuli';

  @override
  String get adminDrawerNetworking => 'Mtandao';

  @override
  String get adminDrawerApiKeys => 'Vifunguo vya API';

  @override
  String get adminDrawerBackups => 'Hifadhi rudufu';

  @override
  String get adminDrawerLogs => 'Kumbukumbu';

  @override
  String get adminDrawerScheduledTasks => 'Kazi Zilizoratibiwa';

  @override
  String get adminDrawerPlugins => 'Programu-jalizi';

  @override
  String get adminDrawerRepositories => 'hazina';

  @override
  String get adminDrawerLiveTv => 'TV ya moja kwa moja';

  @override
  String get adminExitTooltip => 'Ondoka kwa Msimamizi';

  @override
  String get adminDashboardLoadFailed => 'Imeshindwa kupakia dashibodi';

  @override
  String get adminMediaOverview => 'Muhtasari wa Vyombo vya Habari';

  @override
  String get adminMediaTotalsError =>
      'Haikuweza kupakia jumla ya midia ya seva.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Usomaji wa haraka wa ni kiasi gani cha maudhui kwenye seva hii.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Masasisho ya programu-jalizi yanayopatikana: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Programu-jalizi zinazohitaji kuanzishwa upya: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Kazi zilizoratibiwa zilizoshindwa: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Maingizo ya hivi karibuni ya onyo/hitilafu: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Usambazaji wa Vyombo vya Habari';

  @override
  String get analyticsVideoCodecs => 'Codecs za Video';

  @override
  String get analyticsAudioCodecs => 'Kodeki za Sauti';

  @override
  String get analyticsContainers => 'Vyombo';

  @override
  String get analyticsTopGenres => 'Aina za Juu';

  @override
  String get analyticsReleaseYears => 'Miaka ya Kutolewa';

  @override
  String get analyticsContentRatings => 'Ukadiriaji wa Maudhui';

  @override
  String get analyticsRuntimeBuckets => 'Ndoo za Runtime';

  @override
  String get analyticsFileFormats => 'Miundo ya Faili';

  @override
  String get analyticsNoData => 'Hakuna Data Inayopatikana.';

  @override
  String get adminServerInfo => 'Taarifa za Seva';

  @override
  String get adminRestartPending => 'Anzisha tena Inasubiri';

  @override
  String get adminServerPaths => 'Njia za seva';

  @override
  String get adminServerActions => 'Vitendo vya Seva';

  @override
  String get adminRestartServer => 'Anzisha tena Seva';

  @override
  String get adminShutdownServer => 'Zima Seva';

  @override
  String get adminScanLibraries => 'Changanua Maktaba';

  @override
  String get adminLibraryScanStarted => 'Uchanganuzi wa maktaba umeanza';

  @override
  String errorGeneric(String error) {
    return 'Hitilafu: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Kuwasha upya seva kunaendelea';

  @override
  String get adminServerRebootMessage =>
      'Kuwasha upya seva kunaendelea, tafadhali anzisha upya Moon TV';

  @override
  String get adminActiveSessions => 'Vipindi Amilifu';

  @override
  String get adminSessionsLoadFailed => 'Imeshindwa kupakia vipindi';

  @override
  String get adminNoActiveSessions => 'Hakuna vipindi vinavyotumika';

  @override
  String get adminRecentActivity => 'Shughuli ya Hivi Karibuni';

  @override
  String get adminNoRecentActivity => 'Hakuna shughuli za hivi majuzi';

  @override
  String adminCommandFailed(String error) {
    return 'Amri imeshindwa: $error';
  }

  @override
  String get adminSendMessage => 'Tuma Ujumbe';

  @override
  String get adminMessageTextHint => 'Nakala ya ujumbe';

  @override
  String get adminSetVolume => 'Weka Kiasi';

  @override
  String get sessionPrev => 'Iliyotangulia';

  @override
  String get sessionRewind => 'Rudisha nyuma';

  @override
  String get sessionForward => 'Mbele';

  @override
  String get sessionNext => 'Inayofuata';

  @override
  String get sessionVolumeDown => 'Volu -';

  @override
  String get sessionVolumeUp => 'Juzuu +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Sasa Inacheza';

  @override
  String get volume => 'Sauti';

  @override
  String get actions => 'Vitendo';

  @override
  String get videoCodec => 'Kodeki ya Video';

  @override
  String get audioCodec => 'Kodeki ya Sauti';

  @override
  String get hwAccel => 'Kasi ya Maunzi';

  @override
  String get completion => 'Kukamilika';

  @override
  String get direct => 'Moja kwa moja';

  @override
  String get adminDisconnect => 'Tenganisha';

  @override
  String get failedToLoad => 'Imeshindwa kupakia';

  @override
  String get adminClearDates => 'Tarehe wazi';

  @override
  String get adminActivitySeverityAll => 'Viwango vyote vya ukali';

  @override
  String get adminActivityDateRange => 'Kipindi cha tarehe';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Imeshindwa kupakia kumbukumbu ya shughuli: $error';
  }

  @override
  String get adminNoActivityEntries => 'Hakuna maingizo ya shughuli';

  @override
  String get adminEditDeviceName => 'Hariri Jina la Kifaa';

  @override
  String get adminCustomName => 'Jina Maalum';

  @override
  String get adminDeviceNameUpdated => 'Jina la kifaa limesasishwa';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Imeshindwa kusasisha kifaa: $error';
  }

  @override
  String get adminDeleteDevice => 'Futa Kifaa';

  @override
  String get adminDeviceDeleted => 'Kifaa kimefutwa';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Imeshindwa kufuta kifaa: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Ondoa kifaa \'$name\'? Mtumiaji atahitaji kuingia tena kwenye kifaa hiki.';
  }

  @override
  String get adminDeleteAllDevices => 'Futa vifaa vyote';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Ondoa vifaa $count? Watumiaji walioathirika watahitaji kuingia tena. Kifaa chako cha sasa hakiathiriwi.';
  }

  @override
  String get adminDevicesDeletedAll => 'Vifaa vimeondolewa';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Baadhi ya vifaa vimeondolewa; $count havikuweza kuondolewa.';
  }

  @override
  String get adminDevicesLoadFailed => 'Imeshindwa kupakia vifaa';

  @override
  String get adminSearchDevices => 'Tafuta vifaa';

  @override
  String get adminThisDevice => 'Kifaa hiki';

  @override
  String get adminEditName => 'Hariri Jina';

  @override
  String get adminLibrariesLoadFailed => 'Imeshindwa kupakia maktaba';

  @override
  String get adminNoLibraries => 'Hakuna maktaba zilizosanidiwa';

  @override
  String get adminScanAllLibraries => 'Changanua Maktaba Zote';

  @override
  String get adminAddLibrary => 'Ongeza Maktaba';

  @override
  String adminScanFailed(String error) {
    return 'Imeshindwa kuanza kuchanganua: $error';
  }

  @override
  String get adminRenameLibrary => 'Badilisha jina la Maktaba';

  @override
  String get adminNewName => 'Jina jipya';

  @override
  String adminLibraryRenamed(String name) {
    return 'Maktaba imepewa jina jipya \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Imeshindwa kubadilisha jina: $error';
  }

  @override
  String get adminDeleteLibrary => 'Futa Maktaba';

  @override
  String adminLibraryDeleted(String name) {
    return 'Maktaba \"$name\" imefutwa';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Imeshindwa kufuta maktaba: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Imeshindwa kuongeza njia: $error';
  }

  @override
  String get adminRemovePath => 'Ondoa Njia';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Ondoa \"$path\" kutoka kwa maktaba hii?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Imeshindwa kuondoa njia: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Chaguo za maktaba zimehifadhiwa';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Imeshindwa kuhifadhi chaguo: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Imeshindwa kupakia maktaba';

  @override
  String get adminNoMediaPaths => 'Hakuna njia za midia zilizosanidiwa';

  @override
  String get adminAddPath => 'Ongeza Njia';

  @override
  String get adminBrowseFilesystem => 'Vinjari mfumo wa faili wa seva:';

  @override
  String get adminSaveOptions => 'Hifadhi Chaguo';

  @override
  String get adminPreferredMetadataLanguage =>
      'Lugha ya metadata inayopendekezwa';

  @override
  String get adminMetadataLanguageHint => 'k.m. sw, de, fr';

  @override
  String get adminMetadataCountryCode => 'Msimbo wa nchi wa metadata';

  @override
  String get adminMetadataCountryHint => 'k.m. Marekani, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Njia';

  @override
  String get adminLibraryTabOptions => 'Chaguo';

  @override
  String get adminLibraryTabDownloaders => 'Vipakuzi';

  @override
  String get adminLibMetadataSavers => 'Vihifadhi vya metadata';

  @override
  String get adminLibSubtitleDownloaders => 'Vipakuzi vya manukuu';

  @override
  String get adminLibLyricDownloaders => 'Vipakuzi vya maneno ya nyimbo';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Vipakuzi vya metadata: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Vichukuzi vya picha: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Seva hii haitoi vipakuzi vyovyote kwa aina hii ya maktaba.';

  @override
  String get adminLibrarySectionGeneral => 'Jumla';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Maelezo Yaliyopachikwa';

  @override
  String get adminLibrarySectionSubtitles => 'Manukuu';

  @override
  String get adminLibrarySectionImages => 'Picha';

  @override
  String get adminLibrarySectionSeries => 'Mifululizo';

  @override
  String get adminLibrarySectionMusic => 'Muziki';

  @override
  String get adminLibrarySectionMovies => 'Filamu';

  @override
  String get adminLibRealtimeMonitor => 'Washa ufuatiliaji wa wakati halisi';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Tambua mabadiliko ya faili na uyachakate kiotomatiki.';

  @override
  String get adminLibArchiveMediaFiles =>
      'Chukulia kumbukumbu kama faili za maudhui';

  @override
  String get adminLibEnablePhotos => 'Onyesha picha';

  @override
  String get adminLibSaveLocalMetadata =>
      'Hifadhi sanaa katika folda za maudhui';

  @override
  String get adminLibRefreshInterval => 'Kuonyesha upya metadata kiotomatiki';

  @override
  String get adminLibRefreshNever => 'Kamwe';

  @override
  String get adminLibDefault => 'Chaguo-msingi';

  @override
  String get adminLibDisplayTitle => 'Onyesho';

  @override
  String get adminLibDisplaySection => 'Onyesho la maktaba';

  @override
  String get adminLibFolderView =>
      'Onyesha mwonekano wa folda ili kuonyesha folda za maudhui za kawaida';

  @override
  String get adminLibSpecialsInSeasons =>
      'Onyesha vipindi maalum ndani ya misimu vilivyorushwa';

  @override
  String get adminLibGroupMovies => 'Panga filamu katika makusanyo';

  @override
  String get adminLibGroupShows => 'Panga vipindi katika makusanyo';

  @override
  String get adminLibExternalSuggestions =>
      'Onyesha maudhui ya nje katika mapendekezo';

  @override
  String get adminLibDateAddedSection => 'Tabia ya tarehe ya kuongezwa';

  @override
  String get adminLibDateAddedLabel => 'Tumia tarehe ya kuongezwa kutoka';

  @override
  String get adminLibDateAddedImport =>
      'Tarehe iliyochanganuliwa kwenye maktaba';

  @override
  String get adminLibDateAddedFile => 'Tarehe faili lilipoundwa';

  @override
  String get adminLibMetadataTitle => 'Metadata na Picha';

  @override
  String get adminLibMetadataLangSection => 'Lugha inayopendelewa ya metadata';

  @override
  String get adminLibChaptersSection => 'Sura';

  @override
  String get adminLibDummyChapterDuration => 'Muda wa sura bandia (sekunde)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Urefu wa sura zinazotengenezwa kwa maudhui yasiyo na sura. Weka 0 ili kuzima.';

  @override
  String get adminLibChapterImageResolution => 'Mwonekano wa picha za sura';

  @override
  String get adminLibNfoTitle => 'Mipangilio ya NFO';

  @override
  String get adminLibNfoHelp =>
      'Metadata ya NFO inaoana na Kodi na programu-mteja zinazofanana. Mipangilio hutumika kwa maktaba zote zinazohifadhi metadata ya NFO.';

  @override
  String get adminLibKodiUser =>
      'Mtumiaji wa kuhifadhia data ya utazamaji katika faili za NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Hifadhi njia za picha ndani ya faili za NFO';

  @override
  String get adminLibPathSubstitution =>
      'Washa ubadilishaji wa njia kwa njia za picha za NFO';

  @override
  String get adminLibExtraThumbs =>
      'Nakili picha za extrafanart kwenye folda ya extrathumbs';

  @override
  String get adminLibNone => 'Hakuna';

  @override
  String adminLibRefreshDays(int days) {
    return 'siku $days';
  }

  @override
  String get adminLibEmbeddedTitles => 'Tumia vichwa vilivyopachikwa';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Tumia vichwa vilivyopachikwa kwa nyongeza';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Tumia maelezo ya kipindi yaliyopachikwa';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Ruhusu manukuu yaliyopachikwa';

  @override
  String get adminLibEmbeddedAllowAll => 'Ruhusu yote';

  @override
  String get adminLibEmbeddedAllowText => 'Maandishi pekee';

  @override
  String get adminLibEmbeddedAllowImage => 'Picha pekee';

  @override
  String get adminLibEmbeddedAllowNone => 'Hakuna';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Ruka upakuaji ikiwa manukuu yaliyopachikwa yapo';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Ruka upakuaji ikiwa mkondo wa sauti unalingana na lugha ya upakuaji';

  @override
  String get adminLibRequirePerfectMatch =>
      'Hitaji ulinganifu kamili wa manukuu';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Hifadhi manukuu katika folda za maudhui';

  @override
  String get adminLibChapterImageExtraction => 'Toa picha za sura';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Toa picha za sura wakati wa kuchanganua maktaba';

  @override
  String get adminLibTrickplayExtraction =>
      'Washa utoaji wa picha za Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Toa picha za Trickplay wakati wa kuchanganua maktaba';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Hifadhi picha za Trickplay katika folda za maudhui';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Unganisha kiotomatiki mifululizo iliyosambaa katika folda nyingi';

  @override
  String get adminLibSeasonZeroName => 'Jina la kuonyesha la msimu sifuri';

  @override
  String get adminLibLufsScan =>
      'Washa uchanganuzi wa LUFS kwa usawazishaji wa sauti';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Pendelea lebo isiyo ya kawaida ya wasanii';

  @override
  String get adminLibAutoAddToCollection =>
      'Ongeza filamu kwenye makusanyo kiotomatiki';

  @override
  String get adminLibraryNameRequired => 'Jina la maktaba linahitajika';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Imeshindwa kuunda maktaba: $error';
  }

  @override
  String get adminLibraryName => 'Jina la Maktaba';

  @override
  String get adminSelectedPaths => 'Njia Zilizochaguliwa:';

  @override
  String get adminNoPathsAdded =>
      'Hakuna njia zilizoongezwa (zinaweza kuongezwa baadaye)';

  @override
  String get adminCreateLibrary => 'Unda Maktaba';

  @override
  String get paths => 'Njia:';

  @override
  String get adminDisableUser => 'Zima Mtumiaji';

  @override
  String get adminEnableUser => 'Wezesha Mtumiaji';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Zima $name? Hataweza kuingia.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Washa $name? Ataweza kuingia tena.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Mtumiaji \"$name\" amezimwa';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Mtumiaji \"$name\" amewashwa';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Imeshindwa kusasisha sera ya mtumiaji: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Imeshindwa kupakia watumiaji';

  @override
  String get adminSearchUsers => 'Tafuta watumiaji';

  @override
  String get adminEditUser => 'Badilisha Mtumiaji';

  @override
  String get adminAddUser => 'Ongeza Mtumiaji';

  @override
  String adminUserCreateFailed(String error) {
    return 'Imeshindwa kuunda mtumiaji: $error';
  }

  @override
  String get adminCreateUser => 'Unda Mtumiaji';

  @override
  String get adminPasswordOptional => 'Nenosiri (si lazima)';

  @override
  String get adminUsernameRequired => 'Jina la mtumiaji haliwezi kuwa tupu';

  @override
  String get adminNoProfileChanges =>
      'Hakuna mabadiliko ya wasifu ya kuhifadhi';

  @override
  String get adminProfileSaved => 'Wasifu umehifadhiwa';

  @override
  String adminSaveFailed(String error) {
    return 'Imeshindwa kuhifadhi: $error';
  }

  @override
  String get adminPermissionsSaved => 'Ruhusa zimehifadhiwa';

  @override
  String get adminPasswordsMismatch => 'Manenosiri hayalingani';

  @override
  String adminFailed(String error) {
    return 'Imeshindwa: $error';
  }

  @override
  String get adminUserLoadFailed => 'Imeshindwa kupakia mtumiaji';

  @override
  String get adminBackToUsers => 'Rudi kwa Watumiaji';

  @override
  String get adminSaveProfile => 'Hifadhi Wasifu';

  @override
  String get adminDeleteUser => 'Futa Mtumiaji';

  @override
  String get admin => 'Msimamizi';

  @override
  String get adminFullAccessWarning =>
      'Wasimamizi wana ufikiaji kamili kwa seva. Toa kwa tahadhari.';

  @override
  String get administrator => 'Msimamizi';

  @override
  String get adminHiddenUser => 'Mtumiaji aliyefichwa';

  @override
  String get disabled => 'Imezimwa';

  @override
  String get adminAllowMediaPlayback => 'Ruhusu uchezaji wa maudhui';

  @override
  String get adminAllowAudioTranscoding => 'Ruhusu upitishaji wa sauti';

  @override
  String get adminAllowVideoTranscoding => 'Ruhusu upitishaji msimbo wa video';

  @override
  String get adminAllowRemuxing => 'Ruhusu remuxing';

  @override
  String get adminForceRemoteTranscoding =>
      'Lazimisha upitishaji wa chanzo cha mbali';

  @override
  String get adminAllowContentDeletion => 'Ruhusu ufutaji wa maudhui';

  @override
  String get adminAllowContentDownloading => 'Ruhusu upakuaji wa maudhui';

  @override
  String get adminAllowPublicSharing => 'Ruhusu kushiriki kwa umma';

  @override
  String get adminAllowRemoteControl =>
      'Ruhusu udhibiti wa mbali wa watumiaji wengine';

  @override
  String get adminAllowSharedDeviceControl =>
      'Ruhusu udhibiti wa kifaa kilichoshirikiwa';

  @override
  String get adminAllowRemoteAccess => 'Ruhusu ufikiaji wa mbali';

  @override
  String get adminRemoteBitrateLimit =>
      'Kikomo cha kasi ya biti ya mteja wa mbali (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Acha tupu bila kikomo';

  @override
  String get adminMaxActiveSessions => 'Upeo wa vipindi vinavyotumika';

  @override
  String get adminAllowLiveTvAccess => 'Ruhusu ufikiaji wa TV ya Moja kwa Moja';

  @override
  String get adminAllowLiveTvManagement =>
      'Ruhusu udhibiti wa TV ya Moja kwa Moja';

  @override
  String get adminAllowCollectionManagement => 'Ruhusu usimamizi wa mkusanyiko';

  @override
  String get adminAllowSubtitleManagement => 'Ruhusu usimamizi wa manukuu';

  @override
  String get adminAllowLyricManagement => 'Ruhusu usimamizi wa sauti';

  @override
  String get adminSavePermissions => 'Hifadhi Ruhusa';

  @override
  String get adminEnableAllLibraryAccess => 'Washa ufikiaji wa maktaba zote';

  @override
  String get adminSaveAccess => 'Hifadhi Ufikiaji';

  @override
  String get adminChangePassword => 'Badilisha Nenosiri';

  @override
  String get adminNewPassword => 'Nenosiri Mpya';

  @override
  String get adminConfirmPassword => 'Thibitisha Nenosiri';

  @override
  String get adminSetPassword => 'Weka Nenosiri';

  @override
  String get adminResetPassword => 'Weka upya Nenosiri';

  @override
  String get adminPasswordReset => 'Weka upya nenosiri';

  @override
  String get adminPasswordUpdated => 'Nenosiri limesasishwa';

  @override
  String get adminUserSettings => 'Mipangilio ya Mtumiaji';

  @override
  String get adminLibraryAccess => 'Ufikiaji wa Maktaba';

  @override
  String get adminDeviceAndChannelAccess => 'Ufikiaji wa Kifaa na Kituo';

  @override
  String get adminEnableAllDevices => 'Washa ufikiaji wa vifaa vyote';

  @override
  String get adminEnableAllChannels => 'Washa ufikiaji wa vituo vyote';

  @override
  String get adminParentalControl => 'Udhibiti wa Wazazi';

  @override
  String get adminMaxParentalRating =>
      'Ukadiriaji wa juu wa wazazi unaoruhusiwa';

  @override
  String get adminMaxParentalRatingHint =>
      'Maudhui yenye ukadiriaji wa juu zaidi yatafichwa kwa mtumiaji huyu.';

  @override
  String get adminParentalRatingNone => 'Hakuna';

  @override
  String get adminBlockUnratedItems =>
      'Zuia vipengee visivyo na maelezo ya ukadiriaji au visivyotambulika';

  @override
  String get adminUnratedBook => 'Vitabu';

  @override
  String get adminUnratedChannelContent => 'Chaneli';

  @override
  String get adminUnratedLiveTvChannel => 'TV ya moja kwa moja';

  @override
  String get adminUnratedMovie => 'Filamu';

  @override
  String get adminUnratedMusic => 'Muziki';

  @override
  String get adminUnratedTrailer => 'Trela';

  @override
  String get adminUnratedSeries => 'Vipindi';

  @override
  String get adminAccessSchedules => 'Ratiba za Ufikiaji';

  @override
  String get adminAccessSchedulesHint =>
      'Ruhusu ufikiaji wakati wa nyakati zilizoratibiwa hapa chini pekee. Ufikiaji unaruhusiwa siku nzima wakati hakuna ratiba iliyowekwa.';

  @override
  String get adminAddSchedule => 'Ongeza Ratiba';

  @override
  String get adminScheduleDay => 'Siku';

  @override
  String get adminScheduleStart => 'Mwanzo';

  @override
  String get adminScheduleEnd => 'Mwisho';

  @override
  String get adminDayEveryday => 'Kila siku';

  @override
  String get adminDayWeekday => 'Siku ya kazi';

  @override
  String get adminDayWeekend => 'Wikendi';

  @override
  String get adminDaySunday => 'Jumapili';

  @override
  String get adminDayMonday => 'Jumatatu';

  @override
  String get adminDayTuesday => 'Jumanne';

  @override
  String get adminDayWednesday => 'Jumatano';

  @override
  String get adminDayThursday => 'Alhamisi';

  @override
  String get adminDayFriday => 'Ijumaa';

  @override
  String get adminDaySaturday => 'Jumamosi';

  @override
  String get adminAllowedTags => 'Lebo zinazoruhusiwa';

  @override
  String get adminAllowedTagsHint =>
      'Maudhui yenye lebo hizi pekee ndiyo yanaonyeshwa. Acha wazi ili kuruhusu yote.';

  @override
  String get adminBlockedTags => 'Lebo zilizozuiwa';

  @override
  String get adminBlockedTagsHint =>
      'Maudhui yenye lebo hizi yamefichwa kwa mtumiaji huyu.';

  @override
  String get adminAddTag => 'Ongeza lebo';

  @override
  String get adminEnabledDevices => 'Vifaa vilivyowashwa';

  @override
  String get adminEnabledChannels => 'Chaneli zilizowashwa';

  @override
  String get adminAuthProvider => 'Mtoa huduma wa uthibitishaji';

  @override
  String get adminPasswordResetProvider =>
      'Mtoa huduma wa kuweka upya nenosiri';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Idadi ya juu ya majaribio ya kuingia yaliyoshindwa kabla ya kufungiwa';

  @override
  String get adminLoginAttemptsHint =>
      'Weka 0 kwa chaguo-msingi, au -1 ili kuzima kufungiwa.';

  @override
  String get adminSyncPlayAccess => 'Ufikiaji wa SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Ruhusu kuunda na kujiunga na vikundi';

  @override
  String get adminSyncPlayJoin => 'Ruhusu kujiunga na vikundi';

  @override
  String get adminSyncPlayNone => 'Hakuna ufikiaji';

  @override
  String get adminContentDeletionFolders => 'Ruhusu kufuta maudhui kutoka';

  @override
  String get adminResetPasswordWarning =>
      'Hii itaondoa nenosiri. Mtumiaji ataweza kuingia bila nenosiri.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Seva imerudisha HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Una uhakika unataka kufuta $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Mtumiaji \"$name\" amefutwa';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Imeshindwa kufuta mtumiaji: $error';
  }

  @override
  String get adminCreateApiKey => 'Unda Ufunguo wa API';

  @override
  String get adminAppName => 'Jina la programu';

  @override
  String get adminApiKeyCreated => 'Ufunguo wa API Umeundwa';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Ufunguo umeundwa. Seva haikurudisha tokeni. Angalia funguo za API za seva.';

  @override
  String get adminKeyCopied => 'Ufunguo umenakiliwa kwenye ubao wa kunakili';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Imeshindwa kuunda ufunguo: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Tokeni muhimu haipo kwenye jibu la seva';

  @override
  String get adminRevokeApiKey => 'Batilisha Ufunguo wa API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Batilisha ufunguo wa $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Kitufe cha API kimebatilishwa';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Imeshindwa kubatilisha ufunguo: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Imeshindwa kupakia vitufe vya API';

  @override
  String get adminApiKeysTitle => 'Vifunguo vya API';

  @override
  String get adminCreateKey => 'Unda Ufunguo';

  @override
  String get adminNoApiKeys => 'Hakuna funguo za API zilizopatikana';

  @override
  String get adminUnknownApp => 'Programu Isiyojulikana';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Tokeni: $token\\nImeundwa: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Unda Nakala Rudufu';

  @override
  String get adminBackupInclude =>
      'Chagua cha kujumuisha katika nakala rudufu.';

  @override
  String get adminBackupDatabase => 'Hifadhidata';

  @override
  String get adminBackupDatabaseAlways => 'Hujumuishwa kila wakati';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Manukuu';

  @override
  String get adminBackupTrickplay => 'Picha za Trickplay';

  @override
  String get adminCreatingBackup => 'Inaunda nakala rudufu...';

  @override
  String get adminBackupCreated => 'Hifadhi rudufu imeundwa';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Imeshindwa kuunda nakala rudufu: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Njia mbadala haipo katika majibu ya seva';

  @override
  String adminBackupManifest(String name) {
    return 'Manifesti: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Imeshindwa kupakia manifesti: $error';
  }

  @override
  String get adminConfirmRestore => 'Thibitisha Kurejesha';

  @override
  String get adminRestoringBackup => 'Inarejesha nakala rudufu...';

  @override
  String adminRestoreFailed(String error) {
    return 'Imeshindwa kurejesha nakala rudufu: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Imeshindwa kupakia nakala rudufu';

  @override
  String get adminCreateBackup => 'Unda Hifadhi Nakala';

  @override
  String get adminNoBackups => 'Hakuna chelezo zilizopatikana';

  @override
  String get adminViewDetails => 'Tazama Maelezo';

  @override
  String get restore => 'Rejesha';

  @override
  String get adminLogsLoadFailed => 'Imeshindwa kupakia kumbukumbu za seva';

  @override
  String get adminNoLogFiles => 'Hakuna faili za kumbukumbu zilizopatikana';

  @override
  String get adminLogCopied => 'Kumbukumbu imenakiliwa kwenye ubao wa kunakili';

  @override
  String get adminSaveLogFile => 'Hifadhi faili ya kumbukumbu';

  @override
  String adminSavedTo(String path) {
    return 'Imehifadhiwa kwenye $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Imeshindwa kuhifadhi faili: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Imeshindwa kupakia $fileName';
  }

  @override
  String get adminSearchInLog => 'Tafuta kwenye logi';

  @override
  String get adminNoMatchingLines => 'Hakuna mistari inayolingana';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Imeshindwa kupakia kazi: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Hakuna kazi zilizoratibiwa kupatikana';

  @override
  String get adminNoTasksMatchFilter =>
      'Hakuna kazi zinazolingana na kichujio cha sasa';

  @override
  String adminTaskStartFailed(String error) {
    return 'Imeshindwa kuanzisha kazi: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Imeshindwa kusimamisha kazi: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Imeshindwa kupakia kazi: $error';
  }

  @override
  String get adminRunNow => 'Endesha Sasa';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Imeshindwa kuondoa kichochezi: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Imeshindwa kuongeza kichochezi: $error';
  }

  @override
  String get adminLastExecution => 'Utekelezaji wa Mwisho';

  @override
  String get adminTriggers => 'Vichochezi';

  @override
  String get adminAddTrigger => 'Ongeza Kichochezi';

  @override
  String get adminNoTriggers => 'Hakuna vichochezi vilivyosanidiwa';

  @override
  String get adminTriggerType => 'Anzisha Aina';

  @override
  String get adminTimeLimit => 'Kikomo cha muda (si lazima)';

  @override
  String get adminNoLimit => 'Hakuna kikomo';

  @override
  String adminHours(String hours) {
    return 'saa $hours';
  }

  @override
  String get adminDayOfWeek => 'Siku ya wiki';

  @override
  String get adminSearchPlugins => 'Tafuta programu jalizi...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Imeshindwa kubadilisha programu-jalizi: $error';
  }

  @override
  String get adminUninstallPlugin => 'Sanidua programu-jalizi';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Una uhakika unataka kuondoa \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Imeshindwa kuondoa programu-jalizi: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Imeshindwa kusakinisha kifurushi: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Imeshindwa kusakinisha sasisho: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Imeshindwa kupakia programu-jalizi: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Hakuna programu-jalizi zinazolingana na utafutaji wako';

  @override
  String get adminNoPluginsInstalled =>
      'Hakuna programu-jalizi zilizosakinishwa';

  @override
  String adminInstallUpdate(String version) {
    return 'Sakinisha sasisho (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Imeshindwa kupakia katalogi: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Hakuna vifurushi vinavyolingana na utafutaji wako';

  @override
  String get adminNoPackagesAvailable => 'Hakuna vifurushi vinavyopatikana';

  @override
  String get adminExperimentalIntegration => 'Ujumuishaji wa Majaribio';

  @override
  String get adminExperimentalWarning =>
      'Muunganisho wa mipangilio ya programu-jalizi bado ni wa majaribio. Baadhi ya kurasa za mipangilio haziwezi kutoa ipasavyo.';

  @override
  String get continueAction => 'Endelea';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" itaondolewa baada ya seva kuanzishwa upya';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Imeshindwa kuondoa: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Inasasisha \"$name\" hadi v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'Haiwezi kufungua mipangilio: tokeni ya uthibitishaji inakosa.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Imeshindwa kupakia programu-jalizi: $error';
  }

  @override
  String get adminPluginNotFound => 'Programu-jalizi haijapatikana';

  @override
  String adminPluginVersion(String version) {
    return 'Toleo $version';
  }

  @override
  String get adminEnablePlugin => 'Washa Programu-jalizi';

  @override
  String get adminPluginSettingsPage =>
      'Ukurasa wa mipangilio ya programu-jalizi';

  @override
  String get adminRevisionHistory => 'Historia ya Marekebisho';

  @override
  String get adminNoChangelog => 'Hakuna logi inayopatikana.';

  @override
  String get adminRemoveRepository => 'Ondoa Hifadhi';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Una uhakika unataka kuondoa \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Imeshindwa kuhifadhi hazina: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Imeshindwa kupakia hazina: $error';
  }

  @override
  String get adminRepositoryNameHint => 'k.m. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'URL ya hifadhi';

  @override
  String get adminAddEntry => 'Ongeza kiingilio';

  @override
  String get adminInvalidUrl => 'URL batili';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Imeshindwa kupakia mipangilio ya programu-jalizi: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Imeshindwa kufungua $uri';
  }

  @override
  String get adminOpenInBrowser => 'Fungua katika Kivinjari';

  @override
  String get adminOpenExternally => 'Fungua nje';

  @override
  String get adminGeneralSettings => 'Mipangilio ya Jumla';

  @override
  String get adminServerName => 'Jina la seva';

  @override
  String get adminPreferredMetadataCountry => 'Nchi ya metadata inayopendelewa';

  @override
  String get adminCachePath => 'Njia ya akiba';

  @override
  String get adminMetadataPath => 'Njia ya metadata';

  @override
  String get adminLibraryScanConcurrency => 'Uchanganuzi wa sarafu ya maktaba';

  @override
  String get adminParallelImageEncodingLimit =>
      'Kikomo cha usimbaji wa picha sambamba';

  @override
  String get adminSlowResponseThreshold => 'Kiwango cha chini cha majibu (ms)';

  @override
  String get adminBrandingSaved => 'Mipangilio ya chapa imehifadhiwa';

  @override
  String get adminBrandingLoadFailed =>
      'Imeshindwa kupakia mipangilio ya chapa';

  @override
  String get adminLoginDisclaimer => 'Kanusho la kuingia';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML iliyoonyeshwa chini ya fomu ya kuingia';

  @override
  String get adminCustomCss => 'CSS maalum';

  @override
  String get adminCustomCssHint =>
      'CSS maalum inatumika kwenye kiolesura cha wavuti';

  @override
  String get adminEnableSplashScreen => 'Washa skrini ya Splash';

  @override
  String get adminStreamingSaved => 'Mipangilio ya utiririshaji imehifadhiwa';

  @override
  String get adminStreamingLoadFailed =>
      'Imeshindwa kupakia mipangilio ya utiririshaji';

  @override
  String get adminStreamingDescription =>
      'Weka vikomo vya kasi biti ya utiririshaji ulimwenguni kwa miunganisho ya mbali.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Kikomo cha kasi ya biti ya mteja wa mbali (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Acha tupu au 0 kwa ukomo';

  @override
  String get adminPlaybackSaved => 'Mipangilio ya kucheza imehifadhiwa';

  @override
  String get adminPlaybackLoadFailed =>
      'Imeshindwa kupakia mipangilio ya kucheza tena';

  @override
  String get adminPlaybackTranscoding => 'Uchezaji / Ubadilishaji msimbo';

  @override
  String get adminHardwareAcceleration => 'Kuongeza kasi ya vifaa';

  @override
  String get adminVaapiDevice => 'Kifaa cha VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Washa usimbaji maunzi';

  @override
  String get adminEnableHardwareDecoding => 'Washa usimbaji maunzi kwa:';

  @override
  String get adminEncodingThreads => 'Usimbaji nyuzi';

  @override
  String get adminAutomatic => '0 = moja kwa moja';

  @override
  String get adminTranscodingTempPath => 'Njia ya joto ya kubadilisha msimbo';

  @override
  String get adminEnableFallbackFont => 'Washa fonti mbadala';

  @override
  String get adminFallbackFontPath => 'Njia ya fonti ya kurudi nyuma';

  @override
  String get adminAllowSegmentDeletion => 'Ruhusu kufutwa kwa sehemu';

  @override
  String get adminSegmentKeepSeconds => 'Weka sehemu (sekunde)';

  @override
  String get adminThrottleBuffering => 'Kuakibisha kaba';

  @override
  String get adminTrickplaySaved => 'Mipangilio ya Trickplay imehifadhiwa';

  @override
  String get adminTrickplayLoadFailed =>
      'Imeshindwa kupakia mipangilio ya Trickplay';

  @override
  String get adminEnableHardwareAcceleration => 'Washa kuongeza kasi ya maunzi';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Washa uchimbaji wa fremu muhimu pekee';

  @override
  String get adminKeyFrameSubtitle => 'Usahihi wa haraka lakini wa chini';

  @override
  String get adminScanBehavior => 'Skena tabia';

  @override
  String get adminProcessPriority => 'Kipaumbele cha mchakato';

  @override
  String get adminImageSettings => 'Mipangilio ya Picha';

  @override
  String get adminIntervalMs => 'Muda (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Ni mara ngapi kunasa fremu';

  @override
  String get adminWidthResolutions => 'Maamuzi ya upana';

  @override
  String get adminTileWidth => 'Upana wa tile';

  @override
  String get adminTileHeight => 'Urefu wa tile';

  @override
  String get adminQualitySubtitle =>
      'Thamani za chini = ubora bora, faili kubwa';

  @override
  String get adminProcessThreads => 'Mchakato wa nyuzi';

  @override
  String get adminResumeSaved => 'Mipangilio ya kuendelea imehifadhiwa';

  @override
  String get adminResumeLoadFailed =>
      'Imeshindwa kupakia mipangilio ya kuendelea';

  @override
  String get adminResumeDescription =>
      'Sanidi wakati maudhui yanapaswa kutiwa alama kuwa yamechezwa kwa kiasi au kuchezwa kikamilifu.';

  @override
  String get adminMinResumePercentage => 'Asilimia ya chini ya wasifu';

  @override
  String get adminMinResumeSubtitle =>
      'Ni lazima maudhui yachezwe kupita asilimia hii ili kuokoa maendeleo';

  @override
  String get adminMaxResumePercentage => 'Asilimia ya juu zaidi ya wasifu';

  @override
  String get adminMaxResumeSubtitle =>
      'Maudhui yanazingatiwa kuchezwa kikamilifu baada ya asilimia hii';

  @override
  String get adminMinResumeDuration => 'Muda wa chini wa kuendelea (sekunde)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Vipengee vifupi kuliko hivi havitumiki tena';

  @override
  String get audiobooks => 'Vitabu vya sauti';

  @override
  String get adminMinAudiobookResume =>
      'Asilimia ya chini ya urejeshaji wa kitabu cha kusikiliza';

  @override
  String get adminMaxAudiobookResume =>
      'Upeo wa asilimia ya urejeshaji wa kitabu cha kusikiliza';

  @override
  String get adminNetworkingSaved =>
      'Mipangilio ya mtandao imehifadhiwa. Kuanzisha upya seva kunaweza kuhitajika.';

  @override
  String get adminNetworkingLoadFailed =>
      'Imeshindwa kupakia mipangilio ya mtandao';

  @override
  String get adminNetworkingWarning =>
      'Mabadiliko ya mipangilio ya mtandao yanaweza kuhitaji kuanzishwa upya kwa seva.';

  @override
  String get adminEnableRemoteAccess => 'Washa ufikiaji wa mbali';

  @override
  String get ports => 'Bandari';

  @override
  String get adminHttpPort => 'Mlango wa HTTP';

  @override
  String get adminHttpsPort => 'Mlango wa HTTPS';

  @override
  String get adminPublicHttpsPort => 'Mlango wa HTTPS wa umma';

  @override
  String get adminBaseUrl => 'URL ya msingi';

  @override
  String get adminBaseUrlHint => 'k.m. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Washa HTTPS';

  @override
  String get adminLocalNetwork => 'Mtandao wa Ndani';

  @override
  String get adminLocalNetworkAddresses => 'Anwani za mtandao wa ndani';

  @override
  String get adminKnownProxies => 'Wawakilishi wanaojulikana';

  @override
  String get adminRemoteIpFilter => 'Kichujio cha IP cha mbali';

  @override
  String get adminRemoteIpFilterEntries => 'Kichujio cha IP cha mbali';

  @override
  String get adminCertificatePath => 'Njia ya cheti';

  @override
  String get whitelist => 'Orodha iliyoidhinishwa';

  @override
  String get blacklist => 'Orodha nyeusi';

  @override
  String get notSet => 'Haijawekwa';

  @override
  String get adminMetadataSaved => 'Metadata imehifadhiwa';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Imeshindwa kupakia metadata: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Imeshindwa kuhifadhi metadata: $error';
  }

  @override
  String get adminRefreshMetadata => 'Onyesha upya Metadata';

  @override
  String get recursive => 'Inajirudia';

  @override
  String get adminReplaceAllMetadata => 'Badilisha metadata zote';

  @override
  String get adminReplaceAllImages => 'Badilisha picha zote';

  @override
  String get adminMetadataRefreshRequested => 'Ombi la kuonyesha upya metadata';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Imeshindwa kuonyesha upya metadata: $error';
  }

  @override
  String get adminNoRemoteMatches =>
      'Hakuna zinazolingana za mbali zilizopatikana';

  @override
  String get adminRemoteResults => 'Matokeo ya Mbali';

  @override
  String get adminRemoteMetadataApplied => 'Metadata ya mbali imetumika';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Utafutaji wa mbali umeshindwa: $error';
  }

  @override
  String get adminUpdateContentType => 'Sasisha Aina ya Maudhui';

  @override
  String get adminContentType => 'Aina ya maudhui';

  @override
  String get adminContentTypeUpdated => 'Aina ya maudhui imesasishwa';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Imeshindwa kusasisha aina ya maudhui: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Imeshindwa kupakia kihariri cha metadata';

  @override
  String get adminNoPeopleEntries => 'Hakuna maingizo ya watu';

  @override
  String get adminNoExternalIds =>
      'Hakuna vitambulisho vya nje vinavyopatikana';

  @override
  String adminImageUpdated(String imageType) {
    return 'Picha ya $imageType imesasishwa';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Imeshindwa kupakua picha: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Umbizo la picha lisilotumika';

  @override
  String get adminImageReadFailed => 'Imeshindwa kusoma picha iliyochaguliwa';

  @override
  String adminImageUploaded(String imageType) {
    return 'Picha ya $imageType imepakiwa';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Imeshindwa kupakia picha: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Futa picha ya $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Picha ya $imageType imefutwa';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Imeshindwa kufuta picha: $error';
  }

  @override
  String get adminAllProviders => 'Watoa huduma wote';

  @override
  String get adminNoRemoteImages => 'Hakuna picha za mbali zilizopatikana';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Ugunduzi wa Tuner umeshindwa: $error';
  }

  @override
  String get adminAddTuner => 'Ongeza Tuner';

  @override
  String get adminEditTuner => 'Hariri Tuner';

  @override
  String get adminTunerTypeM3u => 'Tuner ya M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Faili au URL';

  @override
  String get adminTunerIpAddress => 'Anwani ya IP ya Tuner';

  @override
  String get adminTunerFriendlyName => 'Jina rafiki';

  @override
  String get adminTunerUserAgent => 'Wakala wa mtumiaji';

  @override
  String get adminTunerCount => 'Kikomo cha miunganisho ya wakati mmoja';

  @override
  String get adminTunerCountHelp =>
      'Idadi ya juu ya mitiririko ambayo Tuner huruhusu kwa wakati mmoja. Weka 0 kwa isiyo na kikomo.';

  @override
  String get adminTunerFallbackBitrate =>
      'Kasi ya juu mbadala ya biti ya utiririshaji';

  @override
  String get adminTunerImportFavoritesOnly => 'Ingiza chaneli vipendwa pekee';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Ruhusu kubadilisha msimbo kwa maunzi';

  @override
  String get adminTunerAllowFmp4 =>
      'Ruhusu kontena la kubadilisha msimbo la fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Ruhusu kushiriki mtiririko';

  @override
  String get adminTunerEnableStreamLooping => 'Washa kurudia mtiririko';

  @override
  String get adminTunerIgnoreDts => 'Puuza DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Soma ingizo kwa kasi asili ya fremu';

  @override
  String get adminEditProvider => 'Hariri Mtoa Huduma';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Faili au URL';

  @override
  String get adminXmltvMoviePrefix => 'Kiambishi awali cha filamu';

  @override
  String get adminXmltvMovieCategories => 'Kategoria za filamu';

  @override
  String get adminXmltvCategoriesHelp =>
      'Tenganisha kategoria nyingi kwa mstari wima.';

  @override
  String get adminXmltvKidsCategories => 'Kategoria za watoto';

  @override
  String get adminXmltvNewsCategories => 'Kategoria za habari';

  @override
  String get adminXmltvSportsCategories => 'Kategoria za michezo';

  @override
  String get adminSdUsername => 'Jina la mtumiaji';

  @override
  String get adminSdPassword => 'Nenosiri';

  @override
  String get adminSdCountry => 'Nchi';

  @override
  String get adminSdCountrySelect => 'Chagua nchi';

  @override
  String get adminSdPostalCode => 'Msimbo wa posta';

  @override
  String get adminSdGetListings => 'Pata orodha';

  @override
  String get adminSdListings => 'Orodha';

  @override
  String get adminEnableAllTuners => 'Washa Tuner zote';

  @override
  String get adminTunerType => 'Aina ya Kitafuta njia';

  @override
  String get adminTunerAdded => 'Kitafuta sauti kimeongezwa';

  @override
  String adminTunerAddFailed(String error) {
    return 'Imeshindwa kuongeza Tuner: $error';
  }

  @override
  String get adminAddGuideProvider => 'Ongeza Mtoa Mwongozo';

  @override
  String get adminProviderType => 'Aina ya Mtoa huduma';

  @override
  String get adminProviderAdded => 'Mtoa huduma ameongezwa';

  @override
  String adminProviderAddFailed(String error) {
    return 'Imeshindwa kuongeza mtoa huduma: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Imeshindwa kuondoa Tuner: $error';
  }

  @override
  String get adminTunerResetRequested => 'Umeomba kuweka upya kitafuta njia';

  @override
  String adminTunerResetFailed(String error) {
    return 'Imeshindwa kuweka upya Tuner: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Aina hii ya Tuner haitumii kuweka upya.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Imeshindwa kuondoa mtoa huduma: $error';
  }

  @override
  String get adminRecordingSettings => 'Mipangilio ya Kurekodi';

  @override
  String get adminPrePadding => 'Kuweka pedi mapema (dakika)';

  @override
  String get adminPostPadding => 'Ufungaji wa posta (dakika)';

  @override
  String get adminRecordingPath => 'Njia ya kurekodi';

  @override
  String get adminSeriesRecordingPath => 'Njia ya kurekodi mfululizo';

  @override
  String get adminMovieRecordingPath => 'Njia ya kurekodi filamu';

  @override
  String get adminGuideDays => 'Siku za data ya mwongozo';

  @override
  String get adminGuideDaysAuto => 'Kiotomatiki';

  @override
  String adminGuideDaysValue(int days) {
    return 'siku $days';
  }

  @override
  String get adminRecordingPostProcessor =>
      'Njia ya programu ya uchakataji-baadaye';

  @override
  String get adminRecordingPostProcessorArgs => 'Hoja za kichakataji-baadaye';

  @override
  String get adminSaveRecordingNfo => 'Hifadhi metadata ya NFO ya rekodi';

  @override
  String get adminSaveRecordingImages => 'Hifadhi picha za rekodi';

  @override
  String get adminLiveTvSectionTiming => 'Muda';

  @override
  String get adminLiveTvSectionPaths => 'Njia za kurekodi';

  @override
  String get adminLiveTvSectionPostProcessing => 'Uchakataji-baadaye';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Data ya mwongozo: $value';
  }

  @override
  String get adminRecordingSettingsSaved =>
      'Mipangilio ya kurekodi imehifadhiwa';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Imeshindwa kuhifadhi mipangilio: $error';
  }

  @override
  String get adminSetChannelMappings => 'Weka Ramani za Kituo';

  @override
  String get adminMappingJson => 'Kuchora ramani ya JSON';

  @override
  String get adminMappingJsonHint => 'Mfano: upangaji wa malipo ya JSON';

  @override
  String get adminChannelMappingsUpdated => 'Mipangilio ya vituo imesasishwa';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Imeshindwa kusasisha ulinganishaji: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Imeshindwa kupakia usimamizi wa TV ya Moja kwa Moja';

  @override
  String get adminTunerDevices => 'Vifaa vya Kitafuta sauti';

  @override
  String get adminNoTunerHosts =>
      'Hakuna seva pangishi za kitafuta njia zilizosanidiwa';

  @override
  String get adminGuideProviders => 'Watoa Mwongozo';

  @override
  String get adminRefreshGuideData => 'Onyesha Upya Data ya Mwongozo';

  @override
  String get adminGuideRefreshStarted =>
      'Kuonyesha upya data ya mwongozo kumeanza';

  @override
  String get adminGuideRefreshUnavailable =>
      'Kazi ya kuonyesha upya mwongozo haipatikani kwenye seva hii.';

  @override
  String get adminAddProvider => 'Ongeza Mtoa Huduma';

  @override
  String get adminNoListingProviders =>
      'Hakuna watoa huduma za uorodheshaji waliosanidiwa';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Njia ya kurekodi: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Njia ya mfululizo: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Muda wa ziada kabla: dk $minutes';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Muda wa ziada baada: dk $minutes';
  }

  @override
  String get adminTunerDiscovery => 'Ugunduzi wa Tuner';

  @override
  String get adminChannelMappings => 'Ramani za Kituo';

  @override
  String get adminNoDiscoveredTuners =>
      'Bado hakuna vitafuta vituo vilivyogunduliwa';

  @override
  String get adminSettingsSaved => 'Mipangilio imehifadhiwa';

  @override
  String get adminBackupsNotAvailable =>
      'Hifadhi rudufu hazipatikani kwenye muundo huu wa seva.';

  @override
  String get adminRestoreWarning1 =>
      'Kurejesha kutabadilisha data YOTE ya sasa ya seva na data mbadala.';

  @override
  String get adminRestoreWarning2 =>
      'Mipangilio ya sasa ya seva, watumiaji, na data ya maktaba itafutwa.';

  @override
  String get adminRestoreWarning3 => 'Seva itaanza upya baada ya kurejeshwa.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Rejesha nakala rudufu $name sasa?';
  }

  @override
  String get adminRestoreRequested =>
      'Rejesha ombi. Kuanzisha tena seva kunaweza kutenganisha kipindi hiki.';

  @override
  String get adminBackupsTitle => 'Hifadhi rudufu';

  @override
  String get adminUnknownDate => 'Tarehe isiyojulikana';

  @override
  String get adminUnnamedBackup => 'Hifadhi Nakala Isiyo na Jina';

  @override
  String get adminLiveTvNotAvailable =>
      'Udhibiti wa TV ya moja kwa moja haupatikani kwenye muundo huu wa seva.';

  @override
  String get adminLiveTvTitle => 'Utawala wa TV ya moja kwa moja';

  @override
  String get adminApply => 'Tumia';

  @override
  String get adminNotSet => 'Haijawekwa';

  @override
  String get adminReset => 'Weka upya';

  @override
  String get adminLogsTitle => 'Kumbukumbu za Seva';

  @override
  String get adminLogsNewestFirst => 'Mpya Zaidi Kwanza';

  @override
  String get adminLogsOldestFirst => 'Mzee Kwanza';

  @override
  String get adminLogsJustNow => 'Sasa hivi';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'dk $minutes zilizopita';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'saa $hours zilizopita';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'siku $days zilizopita';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Imeshindwa kupakia $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return 'matokeo $count';
  }

  @override
  String get adminLogViewerNoMatches => 'Hakuna mistari inayolingana';

  @override
  String get adminMetadataEditorTitle => 'Mhariri wa Metadata';

  @override
  String get adminMetadataIdentify => 'Tambua';

  @override
  String get adminMetadataType => 'Aina';

  @override
  String get adminMetadataDetails => 'Maelezo';

  @override
  String get adminMetadataExternalIds => 'Vitambulisho vya nje';

  @override
  String get adminMetadataImages => 'Picha';

  @override
  String get adminMetadataFieldTitle => 'Kichwa';

  @override
  String get adminMetadataFieldSortTitle => 'Panga kichwa';

  @override
  String get adminMetadataFieldOriginalTitle => 'Kichwa asili';

  @override
  String get adminMetadataFieldPremiereDate =>
      'Tarehe ya onyesho la kwanza (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Tarehe ya mwisho (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Mwaka wa uzalishaji';

  @override
  String get adminMetadataFieldOfficialRating => 'Ukadiriaji rasmi';

  @override
  String get adminMetadataFieldCommunityRating => 'Ukadiriaji wa jumuiya';

  @override
  String get adminMetadataFieldCriticRating => 'Ukadiriaji mkosoaji';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Mstari wa tagi';

  @override
  String get adminMetadataFieldOverview => 'Muhtasari';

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
  String get adminMetadataGenres => 'Aina';

  @override
  String get adminMetadataTags => 'Lebo';

  @override
  String get adminMetadataStudios => 'Studio';

  @override
  String get adminMetadataPeople => 'Watu';

  @override
  String get adminMetadataAddGenre => 'Ongeza aina';

  @override
  String get adminMetadataAddTag => 'Ongeza lebo';

  @override
  String get adminMetadataAddStudio => 'Ongeza studio';

  @override
  String get adminMetadataAddPerson => 'Ongeza Mtu';

  @override
  String get adminMetadataEditPerson => 'Hariri Mtu';

  @override
  String get adminMetadataRole => 'Jukumu';

  @override
  String get adminMetadataImagePrimary => 'Msingi';

  @override
  String get adminMetadataImageBackdrop => 'Mandhari';

  @override
  String get adminMetadataImageLogo => 'Nembo';

  @override
  String get adminMetadataImageBanner => 'Bango';

  @override
  String get adminMetadataImageThumb => 'Kidole gumba';

  @override
  String get adminMetadataRecursive => 'Inajirudia';

  @override
  String get adminMetadataProvider => 'Mtoa huduma';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Picha ya $imageType imesasishwa';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Picha ya $imageType imepakiwa';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Picha ya $imageType imefutwa';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Imeshindwa kupakua picha: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Imeshindwa kusoma picha iliyochaguliwa';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Imeshindwa kupakia picha: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Futa picha ya $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Hii huondoa picha ya sasa kutoka kwa kipengee.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Imeshindwa kufuta picha: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Chagua picha ya $imageType';
  }

  @override
  String get adminMetadataUpload => 'Pakia';

  @override
  String get adminMetadataUpdate => 'Sasisha';

  @override
  String get adminMetadataRemoteImage => 'Picha ya mbali';

  @override
  String get adminPluginsInstalled => 'Imesakinishwa';

  @override
  String get adminPluginsCatalog => 'Katalogi';

  @override
  String get adminPluginsActive => 'Inayotumika';

  @override
  String get adminPluginsRestart => 'Anzisha upya';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Hakuna programu-jalizi zinazolingana na utafutaji wako';

  @override
  String get adminPluginsNoneInstalled =>
      'Hakuna programu-jalizi zilizosakinishwa';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Sasisho linapatikana: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Sasisho linapatikana';

  @override
  String get adminPluginsPendingRemoval =>
      'Inasubiri kuondolewa baada ya kuanza upya';

  @override
  String get adminPluginsChangesPending =>
      'Mabadiliko yanasubiri kuanzishwa upya';

  @override
  String get adminPluginsEnable => 'Wezesha';

  @override
  String get adminPluginsDisable => 'Zima';

  @override
  String get adminPluginsInstallUpdate => 'Sakinisha sasisho';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Sakinisha sasisho (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Hakuna vifurushi vinavyolingana na utafutaji wako';

  @override
  String get adminPluginsCatalogEmpty => 'Hakuna vifurushi vinavyopatikana';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" inasakinishwa...';
  }

  @override
  String get adminPluginDetailExperimental => 'Ujumuishaji wa Majaribio';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Muunganisho wa mipangilio ya programu-jalizi bado ni wa majaribio. Baadhi ya sehemu au miundo huenda isitoe ipasavyo bado.';

  @override
  String get adminPluginDetailToggle404 =>
      'Imeshindwa kugeuza programu-jalizi. Seva haikuweza kupata toleo hili la programu-jalizi. Jaribu kuonyesha upya programu-jalizi, kisha ujaribu tena.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Imeshindwa kugeuza programu-jalizi. Tafadhali angalia kumbukumbu za seva kwa maelezo.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Mipangilio ya $name';
  }

  @override
  String get adminPluginDetailDetails => 'Maelezo';

  @override
  String get adminPluginDetailDeveloper => 'Msanidi';

  @override
  String get adminPluginDetailRepository => 'Hifadhi';

  @override
  String get adminPluginDetailBundled => 'Imeunganishwa';

  @override
  String get adminPluginDetailEnablePlugin => 'Washa Programu-jalizi';

  @override
  String get adminPluginDetailRestartRequired =>
      'Kuanzisha upya seva kunahitajika ili mabadiliko yaanze kutumika.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Programu-jalizi hii itaondolewa baada ya seva kuwasha upya.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Programu-jalizi hii imeharibika na huenda isifanye kazi ipasavyo.';

  @override
  String get adminPluginDetailNotSupported =>
      'Programu-jalizi hii haitumiki na toleo la sasa la seva.';

  @override
  String get adminPluginDetailSuperseded =>
      'Programu-jalizi hii imebadilishwa na toleo jipya zaidi.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Imeshindwa kupakia hazina: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Ondoa Hifadhi';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Una uhakika unataka kuondoa \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Ondoa';

  @override
  String adminReposSaveFailed(String error) {
    return 'Imeshindwa kuhifadhi hazina: $error';
  }

  @override
  String get adminReposEmpty => 'Hakuna hazina zilizosanidiwa';

  @override
  String get adminReposEmptySubtitle =>
      'Ongeza hazina ili kuvinjari programu-jalizi zinazopatikana';

  @override
  String get adminReposUnnamed => '(bila jina)';

  @override
  String get adminReposEditTitle => 'Hariri Hifadhi';

  @override
  String get adminReposAddTitle => 'Ongeza Hifadhi';

  @override
  String get adminReposUrl => 'URL ya hifadhi';

  @override
  String get adminReposNameHint => 'k.m. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL batili';

  @override
  String get adminGeneralSettingsTitle => 'Mipangilio ya Jumla';

  @override
  String get adminGeneralMetadataLanguage =>
      'Lugha ya metadata inayopendekezwa';

  @override
  String get adminGeneralMetadataLanguageHint => 'k.m. sw, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Nchi ya metadata inayopendelewa';

  @override
  String get adminGeneralMetadataCountryHint => 'k.m. Marekani, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Uchanganuzi wa sarafu ya maktaba';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Kikomo cha usimbaji wa picha sambamba';

  @override
  String get adminUnknownError => 'Hitilafu isiyojulikana';

  @override
  String get adminBrowse => 'Vinjari';

  @override
  String get adminCloseBrowser => 'Funga kivinjari';

  @override
  String get adminNetworkingTitle => 'Mtandao';

  @override
  String get adminNetworkingRestartWarning =>
      'Mabadiliko ya mipangilio ya mtandao yanaweza kuhitaji kuanzisha upya seva.';

  @override
  String get adminNetworkingRemoteAccess => 'Washa ufikiaji wa mbali';

  @override
  String get adminNetworkingPorts => 'Bandari';

  @override
  String get adminNetworkingHttpPort => 'Mlango wa HTTP';

  @override
  String get adminNetworkingHttpsPort => 'Mlango wa HTTPS';

  @override
  String get adminNetworkingEnableHttps => 'Washa HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Mtandao wa Ndani';

  @override
  String get adminNetworkingLocalAddresses => 'Anwani za mtandao wa ndani';

  @override
  String get adminNetworkingAddressHint => 'k.m. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Wawakilishi wanaojulikana';

  @override
  String get adminNetworkingProxyHint => 'k.m. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Orodha iliyoidhinishwa';

  @override
  String get adminNetworkingBlacklist => 'Orodha nyeusi';

  @override
  String get adminNetworkingAddEntry => 'Ongeza kiingilio';

  @override
  String get adminBrandingTitle => 'Kuweka chapa';

  @override
  String get adminBrandingLoginDisclaimer => 'Kanusho la kuingia';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML iliyoonyeshwa chini ya fomu ya kuingia';

  @override
  String get adminBrandingCustomCss => 'CSS maalum';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS maalum inatumika kwenye kiolesura cha wavuti';

  @override
  String get adminBrandingEnableSplash => 'Washa skrini ya Splash';

  @override
  String get adminBrandingSplashUpload => 'Pakia picha';

  @override
  String get adminBrandingSplashUploaded => 'Skrini ya utangulizi imesasishwa';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Imeshindwa kupakia skrini ya utangulizi';

  @override
  String get adminBrandingSplashDeleted => 'Skrini ya utangulizi imeondolewa';

  @override
  String get adminBrandingNoSplash => 'Hakuna skrini maalum ya utangulizi';

  @override
  String get adminPlaybackHwAccel => 'Kuongeza kasi ya vifaa';

  @override
  String get adminPlaybackHwAccelLabel => 'Kuongeza kasi ya vifaa';

  @override
  String get adminPlaybackEnableHwEncoding => 'Washa usimbaji maunzi';

  @override
  String get adminPlaybackEnableHwDecoding => 'Washa usimbaji maunzi kwa:';

  @override
  String get adminPlaybackQsvDevice => 'Kifaa cha QSV';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Washa kisimbuzi cha NVDEC kilichoboreshwa';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Pendelea kisimbuzi asili cha maunzi cha mfumo';

  @override
  String get adminPlaybackColorDepth =>
      'Kina cha rangi cha usimbuaji wa maunzi';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Usimbuaji wa HEVC wa biti 10';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Usimbuaji wa VP9 wa biti 10';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'Usimbuaji wa HEVC RExt wa biti 8/10';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'Usimbuaji wa HEVC RExt wa biti 12';

  @override
  String get adminPlaybackHwEncodingSection => 'Usimbaji wa maunzi';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Ruhusu usimbaji wa HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Ruhusu usimbaji wa AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Washa kisimbaji cha Intel cha nguvu ndogo cha H.264';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Washa kisimbaji cha Intel cha nguvu ndogo cha HEVC';

  @override
  String get adminPlaybackToneMapping => 'Uchoraji wa Toni';

  @override
  String get adminPlaybackEnableTonemapping => 'Washa uchoraji wa toni';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Washa uchoraji wa toni wa VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Washa uchoraji wa toni wa VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Algoriti ya uchoraji wa toni';

  @override
  String get adminPlaybackTonemappingMode => 'Modi ya uchoraji wa toni';

  @override
  String get adminPlaybackTonemappingRange => 'Masafa ya uchoraji wa toni';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Upunguzaji wa ukolezi wa uchoraji wa toni';

  @override
  String get adminPlaybackTonemappingPeak => 'Kilele cha uchoraji wa toni';

  @override
  String get adminPlaybackTonemappingParam => 'Kigezo cha uchoraji wa toni';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Mwangaza wa uchoraji wa toni wa VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Utofautishaji wa uchoraji wa toni wa VPP';

  @override
  String get adminPlaybackPresetsQuality =>
      'Mipangilio Iliyowekwa Awali na Ubora';

  @override
  String get adminPlaybackEncoderPreset => 'Mpangilio wa awali wa kisimbaji';

  @override
  String get adminPlaybackH264Crf => 'CRF ya usimbaji wa H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF ya usimbaji wa H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Mbinu ya kuondoa mwingiliano';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Maradufu kasi ya fremu wakati wa kuondoa mwingiliano';

  @override
  String get adminPlaybackAudioSection => 'Sauti';

  @override
  String get adminPlaybackEnableAudioVbr => 'Washa usimbaji wa VBR wa sauti';

  @override
  String get adminPlaybackDownmixBoost =>
      'Nyongeza ya upunguzaji wa chaneli za sauti';

  @override
  String get adminPlaybackDownmixAlgorithm =>
      'Algoriti ya upunguzaji hadi stereo';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Ukubwa wa juu wa foleni ya muxing';

  @override
  String get adminPlaybackAutoOption => 'Otomatiki';

  @override
  String get adminPlaybackEncoding => 'Usimbaji';

  @override
  String get adminPlaybackEncodingThreads => 'Usimbaji nyuzi';

  @override
  String get adminPlaybackFallbackFont => 'Washa fonti mbadala';

  @override
  String get adminPlaybackFallbackFontPath => 'Njia ya fonti ya kurudi nyuma';

  @override
  String get adminPlaybackStreaming => 'Kutiririsha';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Vitabu vya sauti';

  @override
  String get adminResumeMinAudiobookPct =>
      'Asilimia ya chini ya urejeshaji wa kitabu cha kusikiliza';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Upeo wa asilimia ya urejeshaji wa kitabu cha kusikiliza';

  @override
  String get adminStreamingBitrateLimit =>
      'Kikomo cha kasi ya biti ya mteja wa mbali (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'Acha tupu au 0 kwa ukomo';

  @override
  String get adminTrickplayHwAccel => 'Washa kuongeza kasi ya maunzi';

  @override
  String get adminTrickplayHwEncoding => 'Washa usimbaji maunzi';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Washa uchimbaji wa fremu muhimu pekee';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Usahihi wa haraka lakini wa chini';

  @override
  String get adminTrickplayNonBlocking => 'Isiyo ya Kuzuia';

  @override
  String get adminTrickplayBlocking => 'Kuzuia';

  @override
  String get adminTrickplayPriorityHigh => 'Juu';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Juu ya Kawaida';

  @override
  String get adminTrickplayPriorityNormal => 'Kawaida';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Chini ya Kawaida';

  @override
  String get adminTrickplayPriorityIdle => 'Bila kufanya kitu';

  @override
  String get adminTrickplayImageSettings => 'Mipangilio ya Picha';

  @override
  String get adminTrickplayInterval => 'Muda (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Ni mara ngapi kunasa fremu';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Upana wa pikseli uliotenganishwa kwa koma (k.m. 320)';

  @override
  String get adminTrickplayQuality => 'Ubora';

  @override
  String get adminTrickplayQScale => 'Kiwango cha ubora';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Thamani za chini = ubora bora, faili kubwa';

  @override
  String get adminTrickplayJpegQuality => 'Ubora wa JPEG';

  @override
  String get adminTrickplayProcessing => 'Inachakata';

  @override
  String get adminTasksEmpty => 'Hakuna kazi zilizoratibiwa kupatikana';

  @override
  String get adminTasksNoFilterMatch =>
      'Hakuna kazi zinazolingana na kichujio cha sasa';

  @override
  String get adminTaskCancelling => 'Inaghairi...';

  @override
  String get adminTaskRunning => 'Inakimbia...';

  @override
  String get adminTaskNeverRun => 'Usiwahi kukimbia';

  @override
  String get adminTaskStop => 'Simamisha';

  @override
  String get adminRunningTasks => 'Kazi Zinazoendelea';

  @override
  String get adminTaskRun => 'Kimbia';

  @override
  String get adminTaskDetailLastExecution => 'Utekelezaji wa Mwisho';

  @override
  String get adminTaskDetailStarted => 'Imeanza';

  @override
  String get adminTaskDetailEnded => 'Imeisha';

  @override
  String get adminTaskDetailDuration => 'Muda';

  @override
  String get adminTaskDetailErrorLabel => 'Hitilafu:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Kila siku saa $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Kila $day saa $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Kila $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'Wakati wa kuanza maombi';

  @override
  String get adminTaskTriggerTypeDaily => 'Kila siku';

  @override
  String get adminTaskTriggerTypeWeekly => 'Kila wiki';

  @override
  String get adminTaskTriggerTypeInterval => 'Kwa muda';

  @override
  String get adminTaskTriggerIntervalLabel => 'Muda';

  @override
  String get adminTaskTriggerEveryHour => 'Kila saa';

  @override
  String get adminTaskTriggerEvery6Hours => 'Kila masaa 6';

  @override
  String get adminTaskTriggerEvery12Hours => 'Kila masaa 12';

  @override
  String get adminTaskTriggerEvery24Hours => 'Kila masaa 24';

  @override
  String get adminTaskTriggerEvery2Days => 'Kila siku 2';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'saa $count',
      one: 'saa 1',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Muda';

  @override
  String get adminTaskTriggerNoLimit => 'Hakuna kikomo';

  @override
  String get adminActivityJustNow => 'Sasa hivi';

  @override
  String get adminActivityLastHour => 'Saa iliyopita';

  @override
  String get adminActivityToday => 'Leo';

  @override
  String get adminActivityYesterday => 'Jana';

  @override
  String get adminActivityOlder => 'Mzee';

  @override
  String adminActivityDaysAgo(int days) {
    return 'siku $days zilizopita';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'saa $hours zilizopita';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'dk $minutes zilizopita';
  }

  @override
  String get adminActivityNow => 'sasa';

  @override
  String adminActivityMinutesShort(int minutes) {
    return 'dk $minutes';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return 'saa $hours';
  }

  @override
  String adminActivityDaysShort(int days) {
    return 'siku $days';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Sanidi utengenezaji wa picha za Trickplay kwa vijipicha vya onyesho la kutafuta.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Mlango wa HTTPS wa umma';

  @override
  String get adminNetworkingBaseUrl => 'URL ya msingi';

  @override
  String get adminNetworkingBaseUrlHint => 'k.m. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Mlango wa umma wa HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Hitaji HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Elekeza maombi yote ya mbali kwa HTTPS. Haina athari ikiwa seva haina cheti halali.';

  @override
  String get adminNetworkingCertPassword => 'Nenosiri la cheti';

  @override
  String get adminNetworkingIpSettings => 'Mipangilio ya IP';

  @override
  String get adminNetworkingEnableIpv4 => 'Washa IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Washa IPv6';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Washa uchoraji wa milango wa kiotomatiki';

  @override
  String get adminNetworkingLocalSubnets => 'Mitandao ya LAN';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Orodha ya anwani za IP au subneti za CIDR zilizotenganishwa kwa koma au mstari, zinazochukuliwa kuwa kwenye mtandao wa ndani.';

  @override
  String get adminNetworkingPublishedUris => 'URI za seva zilizochapishwa';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Unganisha subneti au anwani na URL iliyochapishwa, k.m. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Njia ya cheti';

  @override
  String get adminNetworkingRemoteIpFilter => 'Kichujio cha IP cha mbali';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Kichujio cha IP cha mbali';

  @override
  String get adminPlaybackVaapiDevice => 'Kifaa cha VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = moja kwa moja';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Njia ya joto ya kubadilisha msimbo';

  @override
  String get adminPlaybackSegmentDeletion => 'Ruhusu kufutwa kwa sehemu';

  @override
  String get adminPlaybackSegmentKeep => 'Weka sehemu (sekunde)';

  @override
  String get adminPlaybackThrottleBuffering => 'Kuakibisha kaba';

  @override
  String get adminPlaybackThrottleDelay =>
      'Ucheleweshaji wa kupunguza kasi (sekunde)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Ruhusu utoaji wa manukuu papo hapo';

  @override
  String get adminResumeMinPct => 'Asilimia ya chini ya wasifu';

  @override
  String get adminResumeMinPctSubtitle =>
      'Ni lazima maudhui yachezwe kupita asilimia hii ili kuokoa maendeleo';

  @override
  String get adminResumeMaxPct => 'Asilimia ya juu zaidi ya wasifu';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Maudhui yanazingatiwa kuchezwa kikamilifu baada ya asilimia hii';

  @override
  String get adminResumeMinDuration => 'Muda wa chini wa kuendelea (sekunde)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Vipengee vifupi kuliko hivi havitumiki tena';

  @override
  String get adminTrickplayScanBehavior => 'Skena tabia';

  @override
  String get adminTrickplayProcessPriority => 'Kipaumbele cha mchakato';

  @override
  String get adminTrickplayTileWidth => 'Upana wa tile';

  @override
  String get adminTrickplayTileHeight => 'Urefu wa tile';

  @override
  String get adminTrickplayProcessThreads => 'Mchakato wa nyuzi';

  @override
  String get adminTrickplayWidthResolutions => 'Maamuzi ya upana';

  @override
  String get adminMetadataDefault => 'Chaguomsingi';

  @override
  String get adminMetadataContentTypeUpdated => 'Aina ya maudhui imesasishwa';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Imeshindwa kusasisha aina ya maudhui: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Kiwango cha chini cha majibu (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Washa maonyo ya majibu ya polepole';

  @override
  String get adminGeneralQuickConnect => 'Washa Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Seva';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Njia';

  @override
  String get adminGeneralSectionPerformance => 'Utendaji';

  @override
  String get adminGeneralCachePath => 'Njia ya akiba';

  @override
  String get adminGeneralMetadataPath => 'Njia ya metadata';

  @override
  String get adminGeneralServerName => 'Jina la seva';

  @override
  String get adminGeneralDisplayLanguage => 'Lugha inayopendelewa ya kuonyesha';

  @override
  String get adminSettingsLoadFailed => 'Imeshindwa kupakia mipangilio';

  @override
  String get adminDiscover => 'Gundua';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Imeshindwa kusasisha ulinganishaji: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Kikomo cha muda: $duration';
  }

  @override
  String get folders => 'Folda';

  @override
  String get libraries => 'Maktaba';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay imezimwa';

  @override
  String get syncPlayDisabledMessage =>
      'Washa SyncPlay katika Mipangilio ili kutumia uchezaji uliosawazishwa.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Seva haitumiki';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay inahitaji seva ya Jellyfin. Seva ya sasa haiauni.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Kikundi';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay kikundi';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'washiriki #',
      one: 'mshiriki #',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Puuza kusubiri';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Usisimamishe kikundi wakati kifaa hiki kinaakibishwa';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Endelea ndani ya nchi bila kusubiri wanachama wa polepole';

  @override
  String get syncPlayRepeat => 'Rudia';

  @override
  String get syncPlayRepeatOne => 'Moja';

  @override
  String get syncPlayShuffleModeShuffled => 'Imechanganyikiwa';

  @override
  String get syncPlayShuffleModeSorted => 'Imepangwa';

  @override
  String get syncPlaySyncCurrentQueue => 'Sawazisha foleni ya kucheza ya sasa';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Badilisha foleni ya kikundi na kile kinachocheza ndani ya nchi';

  @override
  String get syncPlayLeaveGroup => 'Ondoka kwenye kikundi';

  @override
  String get syncPlayGroupQueue => 'Foleni ya kikundi';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Kipengee $index';
  }

  @override
  String get syncPlayPlayNow => 'Cheza sasa';

  @override
  String get syncPlayCreateNewGroup => 'Unda kikundi kipya';

  @override
  String get syncPlayGroupName => 'Jina la kikundi';

  @override
  String get syncPlayDefaultGroupName => 'Kikundi changu cha SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Unda kikundi';

  @override
  String get syncPlayAvailableGroups => 'Vikundi vinavyopatikana';

  @override
  String get syncPlayNoGroupsAvailable => 'Hakuna vikundi vinavyopatikana';

  @override
  String get syncPlayJoinGroupQuestion =>
      'Je, ungependa kujiunga na kikundi cha SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Kujiunga na kikundi cha SyncPlay kunaweza kuchukua nafasi ya foleni yako ya uchezaji ya sasa. Ungependa kuendelea?';

  @override
  String get syncPlayJoin => 'Jiunge';

  @override
  String get syncPlayStateIdle => 'Bila kufanya kitu';

  @override
  String get syncPlayStateWaiting => 'Kusubiri';

  @override
  String get syncPlayStatePaused => 'Imesitishwa';

  @override
  String get syncPlayStatePlaying => 'Inacheza';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName amejiunga na kikundi cha SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName ameondoka kwenye kikundi cha SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Ufikiaji wa SyncPlay umekataliwa';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Huna ufikiaji wa kipengee kimoja au zaidi katika kikundi hiki cha SyncPlay. Uliza mmiliki wa kikundi athibitishe ruhusa za maktaba au achague foleni tofauti.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Inasawazisha uchezaji na $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Utafutaji wa sauti haupatikani.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Video Hii Haikuanza';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Video hii ya Dolby Vision haikuanza kwenye kifaa hiki. Ungependa kujaribu tena kwa toleo lililotengenezwa kwa ajili ya kifaa hiki?';

  @override
  String get retryWithTranscode => 'Cheza toleo linalooana';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Haitumiki';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Kifaa hiki hakiwezi kuonyesha Dolby Vision moja kwa moja. Icheze kwa HDR10 badala yake, au cheza toleo lililotengenezwa kwa ajili ya kifaa hiki.';

  @override
  String get rememberMyChoice => 'Kumbuka chaguo langu';

  @override
  String get playHdr10Fallback => 'Cheza njia mbadala ya HDR10';

  @override
  String get requestTranscode => 'Cheza toleo linalooana';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'safu # zimegunduliwa',
      one: 'safu # imegunduliwa',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Tazama Yote';

  @override
  String get noItems => 'Hakuna vitu';

  @override
  String get switchUser => 'Badilisha Mtumiaji';

  @override
  String get remoteControl => 'Udhibiti wa Kijijini';

  @override
  String get mediaBarLoading => 'Inapakia upau wa midia...';

  @override
  String get mediaBarError => 'Upau wa midia imeshindwa kupakia';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Imeunganishwa kwenye mtandao, lakini seva ya sasa haipatikani.';

  @override
  String get offlineNoInternet =>
      'Hauko mtandaoni. Maudhui yaliyopakuliwa pekee yanapatikana.';

  @override
  String get offlineFileNotAvailable => 'Faili haipatikani';

  @override
  String get offlineSwitchServer => 'Badilisha Seva';

  @override
  String get offlineSavedMedia => 'Media Iliyohifadhiwa';

  @override
  String get offlineBannerTitle => 'Uko nje ya mtandao';

  @override
  String get offlineBannerSubtitle => 'Inaonyesha vipakuliwa vyako';

  @override
  String get offlineBannerAction => 'Vipakuliwa';

  @override
  String get serverUnreachableBannerTitle => 'Haiwezi kufikia seva yako';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Inacheza kutoka kwa vipakuliwa hadi itakaporejea';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Uchezaji wa Mbali';

  @override
  String castControlFailed(String error) {
    return 'Udhibiti wa utumaji umeshindwa: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Vidhibiti vya $kind';
  }

  @override
  String get castDeviceVolume => 'Kiasi cha Kifaa';

  @override
  String get castVolumeUnavailable => 'Haipatikani';

  @override
  String castStopKind(String kind) {
    return 'Simamisha $kind';
  }

  @override
  String get audioLabel => 'Sauti';

  @override
  String get subtitlesLabel => 'Manukuu';

  @override
  String get pinConfirmTitle => 'Thibitisha PIN';

  @override
  String get pinSetTitle => 'Weka PIN';

  @override
  String get pinEnterTitle => 'Weka PIN';

  @override
  String get pinReenterToConfirm => 'Weka tena PIN yako ili kuthibitisha';

  @override
  String pinEnterNDigit(int length) {
    return 'Weka PIN ya tarakimu $length';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Weka PIN yako ya tarakimu $length';
  }

  @override
  String get pinIncorrect => 'PIN si sahihi';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'PIN hazilingani';

  @override
  String get pinForgot => 'Je, umesahau PIN?';

  @override
  String get pinClear => 'Futa';

  @override
  String get pinBackspace => 'Futa nyuma';

  @override
  String get quickConnectAuthorized => 'Ombi la Quick Connect limeidhinishwa.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Msimbo wa Quick Connect ni batili au muda wake umeisha.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect haitumiki kwenye seva hii.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Imeshindwa kuidhinisha msimbo wa Quick Connect.';

  @override
  String get quickConnectDisabled => 'Quick Connect imezimwa kwenye seva hii.';

  @override
  String get quickConnectForbidden =>
      'Akaunti yako haiwezi kuidhinisha ombi hili la Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Msimbo wa Quick Connect haukupatikana. Jaribu nambari mpya ya kuthibitisha.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect imeshindwa: $message';
  }

  @override
  String get quickConnectEnterCode => 'Weka msimbo';

  @override
  String get quickConnectAuthorize => 'Kuidhinisha';

  @override
  String remoteCommandFailed(String error) {
    return 'Amri imeshindwa: $error';
  }

  @override
  String get remoteControlTitle => 'Udhibiti wa Kijijini';

  @override
  String get remoteFailedToLoadSessions => 'Imeshindwa kupakia vipindi';

  @override
  String get remoteNoSessions => 'Hakuna vipindi vinavyoweza kudhibitiwa';

  @override
  String get remoteStartPlayback => 'Anza kucheza kwenye kifaa kingine';

  @override
  String get unknownUser => 'Haijulikani';

  @override
  String get unknownItem => 'Haijulikani';

  @override
  String get remoteNothingPlaying => 'Hakuna kinachocheza kwenye kipindi hiki';

  @override
  String get castingStarted => 'Utumaji umeanza kwenye kifaa ulichochagua';

  @override
  String castingFailed(String error) {
    return 'Imeshindwa kuanza kutuma: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices =>
      'Hakuna vifaa vya kucheza kwa mbali vinavyopatikana.';

  @override
  String get noRemoteDevicesIos =>
      'Hakuna vifaa vya kucheza kwa mbali vinavyopatikana.\n\nKwenye iOS, malengo ya AirPlay yanaweza yasipatikane kwenye kiigaji.';

  @override
  String get trackActionPlayNext => 'Cheza Inayofuata';

  @override
  String get trackActionAddToQueue => 'Ongeza kwenye Foleni';

  @override
  String get trackActionAddToPlaylist => 'Ongeza kwenye Orodha ya kucheza';

  @override
  String get trackActionCancelDownload => 'Ghairi Upakuaji';

  @override
  String get trackActionDeleteFromPlaylist => 'Futa kwenye Orodha ya kucheza';

  @override
  String get trackActionMoveUp => 'Sogeza Juu';

  @override
  String get trackActionMoveDown => 'Sogeza Chini';

  @override
  String get trackActionRemoveFromFavorites => 'Ondoa kutoka kwa Vipendwa';

  @override
  String get trackActionAddToFavorites => 'Ongeza kwa Vipendwa';

  @override
  String get trackActionGoToAlbum => 'Nenda kwa Albamu';

  @override
  String get trackActionGoToArtist => 'Nenda kwa Msanii';

  @override
  String trackActionDownloading(String name) {
    return 'Inapakua $name...';
  }

  @override
  String get trackActionDeletedFile => 'Faili iliyopakuliwa imefutwa';

  @override
  String get trackActionDeleteFileFailed =>
      'Haikuweza kufuta faili iliyopakuliwa';

  @override
  String get shuffleBy => 'Changanya Kwa';

  @override
  String get shuffleSelectLibrary => 'Chagua Maktaba';

  @override
  String get shuffleSelectGenre => 'Chagua Aina';

  @override
  String get shuffleLibrary => 'Maktaba';

  @override
  String get shuffleGenre => 'Aina';

  @override
  String get shuffleNoLibraries => 'Hakuna maktaba sambamba zinazopatikana.';

  @override
  String get shuffleNoGenres =>
      'Hakuna aina zilizopatikana kwa modi hii ya kuchanganua.';

  @override
  String get posterDisplayTitle => 'Onyesho';

  @override
  String get posterImageType => 'Aina ya Picha';

  @override
  String get imageTypePoster => 'Bango';

  @override
  String get imageTypeThumbnail => 'Kijipicha';

  @override
  String get imageTypeBanner => 'Bango';

  @override
  String get playlistAddFailed =>
      'Imeshindwa kuongeza kwenye orodha ya kucheza';

  @override
  String get playlistCreateFailed => 'Imeshindwa kuunda orodha ya kucheza';

  @override
  String get playlistNew => 'Orodha Mpya ya Kucheza';

  @override
  String get playlistCreate => 'Unda';

  @override
  String get playlistCreateNew => 'Unda Orodha Mpya ya Kucheza';

  @override
  String get playlistNoneFound => 'Hakuna orodha za kucheza zilizopatikana';

  @override
  String get addToPlaylist => 'Ongeza kwenye Orodha ya kucheza';

  @override
  String get lyricsNotAvailable => 'Hakuna maneno yanayopatikana';

  @override
  String get upNext => 'Juu Inayofuata';

  @override
  String get playNext => 'Cheza Inayofuata';

  @override
  String get stillWatchingContent =>
      'Uchezaji umesitishwa. Je, bado unatazama?';

  @override
  String get stillWatchingStop => 'Simamisha';

  @override
  String get stillWatchingContinue => 'Endelea';

  @override
  String skipSegment(String segment) {
    return 'Ruka $segment';
  }

  @override
  String get liveTv => 'TV ya moja kwa moja';

  @override
  String get continueWatchingAndNextUp => 'Endelea Kutazama & Inayofuata';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Inapakua $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Inapakua $fileName';
  }

  @override
  String get nextEpisode => 'Kipindi Kinachofuata';

  @override
  String get moreFromThisSeason => 'Zaidi Kutoka Msimu Huu';

  @override
  String get playerTooltipPlaybackSpeed => 'Kasi ya uchezaji';

  @override
  String get playerTooltipCastControls => 'Vidhibiti vya kutuma';

  @override
  String get playerTooltipPlaybackQuality => 'Kasi ya biti';

  @override
  String get playerTooltipEnterFullscreen => 'Ingiza skrini nzima';

  @override
  String get playerTooltipExitFullscreen => 'Ondoka kwenye skrini nzima';

  @override
  String get playerTooltipFloatOnTop => 'Kuelea juu';

  @override
  String get playerTooltipExitFloatOnTop => 'Lemaza kuelea juu';

  @override
  String get playerTooltipLockLandscape => 'Funga mandhari';

  @override
  String get playerTooltipUnlockOrientation => 'Ruhusu mzunguko';

  @override
  String get playerTooltipPrevious => 'Iliyotangulia';

  @override
  String get playerTooltipSeekBack => 'Tafuta nyuma';

  @override
  String get playerTooltipSeekForward => 'Tafuta mbele';

  @override
  String get contextMenuMarkWatched => 'Weka alama kama Imetazamwa';

  @override
  String get contextMenuMarkUnwatched => 'Weka alama kuwa haijatazamwa';

  @override
  String get contextMenuAddToFavorites => 'Ongeza kwa Vipendwa';

  @override
  String get contextMenuRemoveFromFavorites => 'Ondoa kutoka kwa Vipendwa';

  @override
  String get contextMenuGoToSeries => 'Nenda kwenye Series';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Ficha kutoka Endelea Kutazama';

  @override
  String get contextMenuHideFromNextUp => 'Ficha kutoka Inayofuata';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Ongeza kwenye Mkusanyo';

  @override
  String get settingsAdministrationSubtitle =>
      'Fikia paneli ya usimamizi wa seva';

  @override
  String get settingsAccountSecurity => 'Akaunti na Usalama';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Uthibitishaji, msimbo wa PIN na vidhibiti vya wazazi';

  @override
  String get settingsPersonalization => 'Ubinafsishaji';

  @override
  String get settingsPersonalizationSubtitle =>
      'Mandhari, urambazaji, safu mlalo za nyumbani na mwonekano wa maktaba';

  @override
  String get settingsDynamicContent => 'Maudhui Yanayobadilika';

  @override
  String get settingsDynamicContentSubtitle =>
      'Upau wa Midia na viwekeleo vya kuona';

  @override
  String get settingsPlaybackSyncplay => 'Uchezaji & SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Mipangilio ya sauti/video, manukuu, vipakuliwa na vidhibiti vya SyncPlay';

  @override
  String get settingsIntegrationsSubtitle =>
      'Usawazishaji wa mipangilio, Gundua, ukadiriaji, na zaidi';

  @override
  String get settingsAboutSubtitle =>
      'Toleo la programu, maelezo ya kisheria na mikopo';

  @override
  String get settingsAuthenticationSection => 'UTHIBITISHO';

  @override
  String get settingsSortServersBy => 'Panga Seva Kwa';

  @override
  String get settingsLastUsed => 'Iliyotumika Mwisho';

  @override
  String get settingsAlphabetical => 'Kialfabeti';

  @override
  String get settingsConnectionSection => 'MUUNGANISHO';

  @override
  String get settingsAllowSelfSignedCerts => 'Ruhusu vyeti vilivyojitia saini';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Amini seva zinazotumia vyeti vya TLS vilivyojitia saini au vya CA binafsi. Washa kwa seva unazodhibiti pekee. Hii huzima uthibitishaji wa vyeti kwa miunganisho yote.';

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
  String get settingsPrivacyAndSafetySection => 'FARAGHA NA USALAMA';

  @override
  String get settingsBlockedRatings => 'Ukadiriaji Umezuiwa';

  @override
  String get settingsGeneralStyle => 'Mtindo wa Jumla';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Lafudhi za mandhari, mandhari, viashirio vilivyotazamwa na muziki wa mandhari';

  @override
  String get settingsDetailsScreen => 'Skrini ya Maelezo';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Mtindo, ukungu wa mandharinyuma, na tabia ya vichupo';

  @override
  String get settingsHomePage => 'Ukurasa wa Nyumbani';

  @override
  String get settingsHomePageSubtitle =>
      'Sehemu, aina za picha, viwekeleo, na muhtasari wa midia';

  @override
  String get settingsLibrariesSubtitle =>
      'Mwonekano wa maktaba, mwonekano wa folda, na tabia ya seva nyingi';

  @override
  String get settingsTwentyFourHourClock => 'Saa ya Saa 24';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Tumia uumbizaji wa muda wa saa 24 popote saa inapoonyeshwa';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Onyesha kitufe cha kuchanganya kwenye upau wa kusogeza';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Onyesha kitufe cha aina kwenye upau wa kusogeza';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Onyesha kitufe cha vipendwa kwenye upau wa kusogeza';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Onyesha kitufe cha maktaba kwenye upau wa kusogeza';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Onyesha kitufe cha Gundua kwenye upau wa urambazaji';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Onyesha lebo za maandishi kwenye upau wa juu wa urambazaji kila wakati';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Geuza mwonekano wa ukurasa wa nyumbani kwa kila maktaba. Anzisha tena Moon TV ili mabadiliko yaanze kutumika.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Upau wa Midia na Uhakiki wa Karibu Nawe';

  @override
  String get settingsVisualOverlays => 'Viwekeleo vya Kuonekana';

  @override
  String get settingsSeasonalSurprise => 'Mshangao wa Msimu';

  @override
  String get settingsMetadataAndRatings => 'Metadata na Ukadiriaji';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase huwezesha miunganisho ya upande wa seva ikijumuisha vyanzo vya ziada vya ukadiriaji, maombi kupitia Gundua na mapendeleo yaliyosawazishwa.';

  @override
  String get settingsOfflineDownloads => 'Vipakuliwa vya Nje ya Mtandao';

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
  String get settingsHigh => 'Juu';

  @override
  String get settingsLow => 'Chini';

  @override
  String get settingsCustomPath => 'Njia Maalum';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Ingiza njia ya folda ya kupakua';

  @override
  String get settingsConcurrentDownloads => 'Vipakuliwa kwa Pamoja';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Idadi ya juu zaidi ya vipengee vya kupakua mara moja.';

  @override
  String get settingsAppInfo => 'MAELEZO YA APP';

  @override
  String get settingsJoinDiscord => 'Jiunge na Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Piga gumzo na jumuiya';

  @override
  String get settingsJoinTheDiscord => 'Jiunge na Discord';

  @override
  String get settingsSupportMoonfin => 'Msaada Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle => 'Mchangie msanidi kahawa';

  @override
  String get settingsLegal => 'KISHERIA';

  @override
  String get settingsLicenses => 'Leseni';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Notisi za leseni ya chanzo huria';

  @override
  String get settingsPrivacyPolicy => 'Sera ya Faragha';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Jinsi Moon TV hushughulikia data yako';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Angalia Usasisho';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Angalia toleo jipya zaidi la Moon TV';

  @override
  String get settingsPoweredByFlutter => 'Inaendeshwa na Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ilani # za leseni',
      one: 'ilani # ya leseni',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Changanya Kichujio cha Aina ya Maudhui';

  @override
  String get settingsVideoPlaybackPreferences =>
      'Mapendeleo ya Uchezaji wa Video';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Injini kuu ya video na mipangilio ya ubora wa utiririshaji';

  @override
  String get settingsAudioPreferences => 'Mapendeleo ya Sauti';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Nyimbo za sauti, kuchakata na chaguzi za upitishaji';

  @override
  String get settingsAutomationAndQueue => 'Otomatiki & Foleni';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Uchezaji na mpangilio wa kiotomatiki';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Ubora wa upakuaji, vikomo vya hifadhi, na ukubwa wa foleni';

  @override
  String get settingsSyncplaySubtitle =>
      'Mantiki ya ulandanishi kwa vikao vya kikundi';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Vipengele maalum vya mchezaji. Tumia kwa tahadhari, kwani baadhi ya chaguo zinaweza kusababisha matatizo ya kucheza tena';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Ungependa Kuruka Utambulisho na Outros?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Hesabu ya Kurudi Nyuma ya Sehemu ya Maudhui';

  @override
  String get settingsProgressBar => 'Upau wa Maendeleo';

  @override
  String get settingsTimer => 'Kipima Muda';

  @override
  String get settingsBoth => 'Zote mbili';

  @override
  String get settingsNone => 'Hakuna';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Mtumiaji wa haraka';

  @override
  String get settingsSkip => 'Ruka';

  @override
  String get settingsDoNothing => 'Usifanye Chochote';

  @override
  String get settingsMaxBitrateDescription =>
      'Weka kikomo cha kasi ya utiririshaji. Chochote kinachozidi kikomo hiki kitabadilishwa ili kitoshee.';

  @override
  String get settingsMaxResolutionDescription =>
      'Weka kikomo cha juu cha ubora wa picha ambao kichezaji kitaomba. Chochote chenye ubora zaidi kitabadilishwa kushuka hadi kiwango hiki.';

  @override
  String get settingsPlayerZoomDescription =>
      'Jinsi video inapaswa kuongezwa ili kutoshea skrini.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Injini ya Uchezaji (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Chagua injini chaguo-msingi ya kucheza kwenye vifaa vya Android TV. Mabadiliko yatatumika kwa kipindi kijacho cha kucheza tena.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (inapendekezwa)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (urithi)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Njia mbadala';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Tabia ya mada za Dolby Vision kwenye vifaa visivyo na usimbaji wa Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Uliza kila wakati';

  @override
  String get settingsPreferHdr10Fallback => 'Pendelea njia mbadala ya HDR10';

  @override
  String get settingsPreferServerTranscode => 'Pendelea toleo linalooana';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Wasifu 7 Uchezaji wa Moja kwa Moja';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Hudhibiti ikiwa mitiririko ya safu 7 ya uboreshaji wa wasifu wa Dolby Vision inapaswa kuelekeza kucheza.';

  @override
  String get settingsAutoAftkrtEnabled => 'Otomatiki (AFTKRT imewezeshwa)';

  @override
  String get settingsEnabledOnThisDevice => 'Imewashwa kwenye kifaa hiki';

  @override
  String get settingsDisabledPreferTranscode => 'Imezimwa (pendelea transcode)';

  @override
  String get settingsResumeRewindDescription =>
      'Unaporejesha uchezaji (kutoka Endelea Kutazama au ukurasa wa kipengee cha maudhui), ni sekunde ngapi zinapaswa kurejeshwa?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Unapoanza kucheza tena baada ya kubofya kitufe cha kusitisha, ni sekunde ngapi zinapaswa kurejeshwa?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Sekunde ngapi za kuruka nyuma baada ya kubonyeza kitufe cha kurejesha nyuma.';

  @override
  String get settingsOneSecond => 'Sekunde 1';

  @override
  String get settingsThreeSeconds => '3 sekunde';

  @override
  String get settingsFortyFiveSeconds => 'Sekunde 45';

  @override
  String get settingsSixtySeconds => 'Sekunde 60';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Sekunde ngapi za kuruka mbele baada ya kubonyeza kitufe cha kusonga mbele kwa haraka.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 hadi avkodare ya nje';

  @override
  String get settingsCinemaMode => 'Njia ya Sinema';

  @override
  String get settingsCinemaModeSubtitle =>
      'Cheza vionjo/vionjo kabla ya kipengele kikuu';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Iliyopanuliwa inaonyesha kadi kamili iliyo na mchoro wa kipindi na maelezo. Ndogo inaonyesha kuwekelea kwa kuhesabu kurudi nyuma. Imezimwa huficha kidokezo kabisa.';

  @override
  String get settingsShort => 'Mfupi';

  @override
  String get settingsLong => 'Muda mrefu';

  @override
  String get settingsVeryLong => 'Mrefu Sana';

  @override
  String get settingsVideoStartDelay => 'Kuchelewa Kuanza kwa Video';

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
  String get settingsLiveTvDirect => 'TV ya moja kwa moja';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Washa uchezaji wa moja kwa moja kwa Live TV';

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
  String get settingsOpenGroups => 'Fungua Vikundi';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Unda, jiunge au udhibiti vikundi vya SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Imewashwa';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Washa vipengele vya kutazama kikundi';

  @override
  String get settingsSyncplayButton => 'Kitufe cha SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Onyesha kitufe cha SyncPlay kwenye upau wa kusogeza';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection =>
      'Urekebishaji wa hali ya juu';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Washa mantiki ya usawazishaji iliyoboreshwa';

  @override
  String get settingsSyncplaySyncCorrection => 'Usahihishaji wa Usawazishaji';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Rekebisha uchezaji kiotomatiki ili uendelee kusawazisha';

  @override
  String get settingsSyncplaySpeedToSync => 'Kasi ya Kusawazisha';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Tumia marekebisho ya kasi ya uchezaji kusawazisha';

  @override
  String get settingsSyncplaySkipToSync => 'Ruka hadi Usawazishaji';

  @override
  String get settingsSyncplaySkipToSyncSubtitle => 'Tumia kutafuta kusawazisha';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Kiwango cha Chini cha Kuchelewa kwa Kasi';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Ucheleweshaji wa Kasi ya Juu';

  @override
  String get settingsSyncplaySpeedDuration => 'Muda wa Kasi';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Kiwango cha Chini cha Kuchelewa Kuruka';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Upungufu wa Ziada';

  @override
  String get onNow => 'Ipo Sasa';

  @override
  String get collections => 'Mikusanyiko';

  @override
  String get lastPlayed => 'Iliyochezwa Mwisho';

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
    return 'Zilizotolewa Hivi Karibuni katika $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Cheza Kipindi Kinachofuata Kiotomatiki';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Cheza kipindi kinachofuata kiotomatiki kinapopatikana.';

  @override
  String get skipSilenceTitle => 'Ruka ukimya';

  @override
  String get skipSilenceSubtitle =>
      'Ruka kiotomatiki sehemu za sauti zenye ukimya inapotumika na mtiririko.';

  @override
  String get allowExternalAudioEffectsTitle => 'Ruhusu athari za sauti za nje';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Ruhusu programu za kisawazishi na athari (k.m. Wavelet) zijiunganishe na vipindi vya uchezaji vya Media3.';

  @override
  String get disableTunnelingTitle => 'Zima tunneling';

  @override
  String get disableTunnelingSubtitle =>
      'Lazimisha uchezaji usio wa tunneling. Ni muhimu kwenye vifaa vyenye mikatizo ya sauti/video ya tunneling.';

  @override
  String get enableTunnelingTitle => 'Washa tunneling';

  @override
  String get enableTunnelingSubtitle =>
      'Ya kina. Huelekeza sauti na video kupitia njia ya maunzi iliyounganishwa. Imezimwa kwa chaguo-msingi kwa sababu husababisha mikatizo ya sauti/video kwenye baadhi ya vifaa.';

  @override
  String get mapDolbyVisionP7Title => 'Unganisha Dolby Vision wasifu 7 na HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Cheza mitiririko ya Dolby Vision wasifu 7 kama HEVC inayooana na HDR10 kwenye vifaa visivyo vya DV.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Tumia mitindo ya manukuu iliyopachikwa';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Tumia rangi, fonti, na uwekaji vilivyopachikwa katika mkondo wa manukuu. Zima ili kutumia mapendeleo yako ya mtindo wa manukuu badala yake.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Tumia saizi za fonti za manukuu zilizopachikwa';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Tumia vidokezo vya saizi ya fonti vilivyopachikwa katika mkondo wa manukuu. Zima ili kutumia saizi ya manukuu kutoka kwa mapendeleo yako ya mtindo.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Onyesha Maelezo ya Maudhui';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Onyesha maelezo ya kipengee kilichochaguliwa juu ya kurasa za Maktaba.';

  @override
  String get hideBackdropsInLibraries => 'Ficha Mandharinyuma Unapovinjari?';

  @override
  String get useDetailedSubHeadings => 'Tumia Vichwa Vidogo vya Kina';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Onyesha safu ndogo ya kina au ya kawaida kwenye kurasa za Maktaba.';

  @override
  String get savedThemesDeleteDialogTitle => 'Futa mandhari iliyohifadhiwa?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Ondoa \"$themeName\" kutoka kwa akiba ya kifaa hiki?';
  }

  @override
  String get themeStore => 'Duka la Mandhari';

  @override
  String get themeStoreSubtitle => 'Vinjari na uhifadhi mandhari za jamii';

  @override
  String get themeStoreDescription =>
      'Hifadhi mandhari ili kuitumia kama mandhari zako nyingine zilizohifadhiwa.';

  @override
  String get themeStoreEmpty => 'Hakuna mandhari zinazopatikana kwa sasa.';

  @override
  String get themeStoreLoadFailed =>
      'Imeshindwa kupakia Duka la Mandhari. Angalia muunganisho wako na ujaribu tena.';

  @override
  String get themeStoreSave => 'Hifadhi';

  @override
  String get themeStoreSaveAndApply => 'Hifadhi na utumie';

  @override
  String get themeStoreSaved => 'Imehifadhiwa';

  @override
  String get themeStoreInvalidMessage => 'Mandhari hii haikuweza kupakiwa.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" imehifadhiwa.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" imefutwa kutoka kwa kifaa hiki.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Imeshindwa kufuta \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Mandhari zilizohifadhiwa';

  @override
  String get savedThemesDescription =>
      'Hizi ni mandhari zilizopakuliwa kutoka kwa seva ya sasa. Kufuta huondoa nakala hii ya ndani pekee.';

  @override
  String get savedThemesEmpty =>
      'Hakuna mandhari zilizohifadhiwa zilizopatikana kwa seva hii.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Inatumika sasa';
  }

  @override
  String get savedThemesDeleteTooltip => 'Futa mandhari iliyohifadhiwa';

  @override
  String get savedThemesManageSubtitle =>
      'Dhibiti mandhari zilizopakuliwa kwenye kifaa hiki';

  @override
  String get themeEditor => 'Kihariri cha Mandhari';

  @override
  String get themeEditorSubtitle =>
      'Fungua Kihariri cha Mandhari cha Moonfin kwenye kivinjari chako';

  @override
  String get homeScreen => 'Skrini ya Nyumbani';

  @override
  String get bottomBar => 'Upau wa Chini';

  @override
  String get homeRowsStyleClassic => 'Klasiki';

  @override
  String get homeRowsStyleModern => 'Kisasa';

  @override
  String get homeRowsSection => 'Safu za Nyumbani';

  @override
  String get homeRowDisplay => 'Onyesho la Safu za Nyumbani';

  @override
  String get homeRowSections => 'Sehemu za Safu za Nyumbani';

  @override
  String get homeRowToggles => 'Vibadilishi vya Safu za Nyumbani';

  @override
  String get homeRowTogglesSubtitle =>
      'Washa au zima kategoria za safu za nyumbani zinazotegemea maktaba';

  @override
  String get homeRowTogglesDescription =>
      'Washa vibadilishi vifuatavyo ili kuonyesha safu katika Sehemu za Nyumbani.';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Klasiki huhifadhi aina ya picha ya kila safu na kifuniko cha maelezo. Kisasa hutumia safu za wima hadi mandharinyuma.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Onyesha Safu za Vipendwa';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Onyesha Filamu Vipendwa, Mifululizo, na safu nyingine za vipendwa katika Sehemu za Nyumbani.';

  @override
  String get favoritesRowSorting => 'Upangaji wa Safu za Vipendwa';

  @override
  String get favoritesRowSortingDescription =>
      'Panga safu za Vipendwa kwa tarehe ya kuongezwa, tarehe ya kutolewa, kialfabeti, na zaidi.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Onyesha Safu za Makusanyo';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Onyesha safu za Makusanyo katika Sehemu za Nyumbani.';

  @override
  String get collectionsRowSorting => 'Upangaji wa Safu za Makusanyo';

  @override
  String get collectionsRowSortingDescription =>
      'Panga safu za Makusanyo kwa tarehe ya kuongezwa, tarehe ya kutolewa, kialfabeti, na zaidi.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Onyesha Safu za Aina';

  @override
  String get displayGenresRowsSubtitle =>
      'Onyesha safu za Aina katika Sehemu za Nyumbani.';

  @override
  String get genresRowSorting => 'Upangaji wa Safu za Aina';

  @override
  String get genresRowSortingDescription =>
      'Panga safu za Aina kwa tarehe ya kuongezwa, tarehe ya kutolewa, kialfabeti, na zaidi.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Vipengee vya Safu za Aina';

  @override
  String get genresRowItemsDescription =>
      'Onyesha Filamu, Mifululizo, au vyote viwili katika safu za Aina.';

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
  String get displayPlaylistsRows => 'Onyesha Safu za Orodha za Kucheza';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Onyesha safu za Orodha za Kucheza katika Sehemu za Nyumbani.';

  @override
  String get playlistsRowSorting => 'Upangaji wa Safu za Orodha za Kucheza';

  @override
  String get playlistsRowSortingDescription =>
      'Panga safu za Orodha za Kucheza kwa tarehe ya kuongezwa, tarehe ya kutolewa, kialfabeti, na zaidi.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Onyesha Safu za Sauti';

  @override
  String get displayAudioRowsSubtitle =>
      'Onyesha safu za Sauti katika Sehemu za Nyumbani.';

  @override
  String get audioRowsSorting => 'Upangaji wa Safu za Sauti';

  @override
  String get audioRowsSortingDescription =>
      'Panga safu za Sauti kwa tarehe ya kuongezwa, tarehe ya kutolewa, kialfabeti, na zaidi.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Orodha za Kucheza za Sauti';

  @override
  String get appearance => 'Mwonekano';

  @override
  String get layout => 'Mpangilio';

  @override
  String get theme => 'Mandhari';

  @override
  String get keyboard => 'Kibodi';

  @override
  String get navButtons => 'Vitufe';

  @override
  String get rendering => 'Uonyeshaji';

  @override
  String get mpvConfiguration => 'Usanidi wa MPV';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Programu ya kicheza cha nje';

  @override
  String get externalPlayerAppDescription =>
      'Weka kicheza cha nje ili kuwezesha chaguo la kucheza kwa kubonyeza kwa muda mrefu';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Onyesha kichagua programu uchezaji unapoanza.';

  @override
  String get loadingInstalledPlayers => 'Inapakia vicheza vilivyosakinishwa...';

  @override
  String get connection => 'Muunganisho';

  @override
  String get audioTranscodeTarget => 'Lengo la Kubadilisha Msimbo wa Sauti';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Inatumika kwenye kifaa hiki';

  @override
  String get notSupportedOnThisDevice => 'Haitumiki kwenye kifaa hiki';

  @override
  String get mediaPlayerBehavior => 'Tabia ya Kicheza Maudhui';

  @override
  String get playbackEnhancements => 'Maboresho ya Uchezaji';

  @override
  String get alwaysOn => 'Imewashwa kila wakati.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Badilisha Ruka Hitimisho na Onyesho la Inayofuata';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Onyesha kifuniko cha Inayofuata badala ya kitufe cha Ruka Hitimisho.';

  @override
  String get playerRouting => 'Uelekezaji wa Kicheza';

  @override
  String get preferSoftwareDecoders => 'Pendelea visimbuzi vya programu';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Tumia FFmpeg (sauti) na libgav1 (AV1) kabla ya visimbuzi vya maunzi. Zima ikiwa passthrough ya sauti ya HDMI inaharibika.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Fungua uchezaji wa video katika programu ya nje uliyochagua kwenye Android TV.';

  @override
  String get automaticQueuing => 'Upangaji Foleni wa Kiotomatiki';

  @override
  String get preferSdhSubtitles => 'Pendelea manukuu ya SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Tanguliza mikondo ya manukuu ya SDH/CC wakati wa kuchagua kiotomatiki.';

  @override
  String get webDiagnostics => 'Uchunguzi wa wavuti';

  @override
  String get webDiagnosticsTitle => 'Uchunguzi wa Wavuti wa Moon TV';

  @override
  String get webDiagnosticsIntro =>
      'Tumia ukurasa huu kuchunguza matatizo ya muunganisho wa kivinjari (CORS, maudhui mchanganyiko, na mipangilio ya ugunduzi).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Hitilafu ya Maudhui Mchanganyiko Imetambuliwa';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Hitilafu ya CORS/Preflight Imetambuliwa';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV imetambua ukurasa wa HTTPS unaojaribu kupiga simu kwa URL ya seva ya HTTP. Vivinjari huzuia ombi hili kabla halijafika kwenye seva yako.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV imetambua hitilafu ya ombi katika kiwango cha kivinjari ambayo mara nyingi husababishwa na vichwa vya CORS au preflight vinavyokosekana kwenye seva ya maudhui.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL lengwa: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Maelezo: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Muktadha wa Sasa wa Utekelezaji';

  @override
  String get webDiagnosticsOrigin => 'Asili';

  @override
  String get webDiagnosticsScheme => 'Skimu';

  @override
  String get webDiagnosticsPluginMode => 'Modi ya Programu-jalizi';

  @override
  String get webDiagnosticsWebRtcScan => 'Uchanganuzi wa WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL ya Seva Iliyolazimishwa';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL Chaguo-msingi ya Seva';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL ya Proksi ya Ugunduzi';

  @override
  String get notConfigured => 'haijasanidiwa';

  @override
  String get webDiagnosticsMixedContent => 'Maudhui Mchanganyiko';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Ukurasa huu umepakiwa kupitia HTTPS, lakini URL moja au zaidi zilizosanidiwa ni za HTTP. Vivinjari huzuia kurasa za HTTPS kupiga simu kwa API za HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Suluhisho: toa seva yako ya maudhui au ncha ya proksi kupitia HTTPS, au pakia Moon TV kupitia HTTP kwenye mitandao ya ndani inayoaminika pekee.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Hakuna usanidi dhahiri wa maudhui mchanganyiko uliotambuliwa kutoka kwa mipangilio ya sasa ya utekelezaji.';

  @override
  String get webDiagnosticsCorsChecklist => 'Orodha ya Kukagua ya CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Ruhusu asili ya kivinjari katika Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Jumuisha Authorization, X-Emby-Authorization, na X-Emby-Token katika Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Fichua Content-Range na Accept-Ranges kwa utiririshaji na tabia ya kutafuta.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Rudisha 204 kwa maombi ya preflight ya OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Mfano wa Kijisehemu cha Kichwa (mtindo wa nginx)';

  @override
  String get note => 'Kumbuka';

  @override
  String get webDiagnosticsNonWebNote =>
      'Njia hii ya uchunguzi imekusudiwa kwa ujenzi wa wavuti. Ikiwa unaiona kwenye jukwaa lingine, ukaguzi huu huenda usitumike.';

  @override
  String get backToServerSelect => 'Rudi kwa Uteuzi wa Seva';

  @override
  String get signOutAllUsers => 'Toa Watumiaji Wote';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Ruhusa ya maikrofoni imekataliwa kabisa. Iwashe katika mipangilio ya mfumo.';

  @override
  String get voiceSearchPermissionRequired =>
      'Ruhusa ya maikrofoni inahitajika kwa utafutaji wa sauti.';

  @override
  String get voiceSearchNoMatch => 'Sikuelewa. Jaribu tena.';

  @override
  String get voiceSearchNoSpeechDetected => 'Hakuna usemi uliotambuliwa.';

  @override
  String get voiceSearchMicrophoneError => 'Hitilafu ya maikrofoni.';

  @override
  String get voiceSearchNeedsInternet =>
      'Utafutaji wa sauti unahitaji intaneti.';

  @override
  String get voiceSearchServiceBusy =>
      'Huduma ya sauti ina shughuli nyingi. Jaribu tena.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Ruhusa ya maikrofoni imekataliwa kabisa.';

  @override
  String get microphonePermissionDenied => 'Ruhusa ya maikrofoni imekataliwa.';

  @override
  String get speechRecognitionUnavailable =>
      'Utambuzi wa usemi haupatikani kwenye kifaa hiki.';

  @override
  String get openIosRoutePicker => 'Fungua kichagua njia cha iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Kichagua njia cha AirPlay hakipatikani kwenye kifaa hiki.';

  @override
  String get videos => 'Video';

  @override
  String get trailers => 'Trela';

  @override
  String get programs => 'Vipindi';

  @override
  String get songs => 'Nyimbo';

  @override
  String get photoAlbums => 'Albamu za Picha';

  @override
  String get photos => 'Picha';

  @override
  String get people => 'Watu';

  @override
  String get recentlyReleasedEpisodes => 'Vipindi Vilivyotolewa Hivi Karibuni';

  @override
  String get watchAgain => 'Tazama Tena';

  @override
  String get guestAppearances => 'Kujitokeza kwa Wageni';

  @override
  String get appearancesSeerr => 'Mionekano';

  @override
  String get crewContributionsSeerr => 'Michango ya Wafanyakazi';

  @override
  String get watchWithGroup => 'Tazama na kikundi';

  @override
  String get errors => 'Hitilafu';

  @override
  String get warnings => 'Maonyo';

  @override
  String get disk => 'Diski';

  @override
  String get openInBrowser => 'Fungua kwenye Kivinjari';

  @override
  String get embeddedBrowserNotAvailable =>
      'Kivinjari kilichopachikwa hakipatikani kwenye jukwaa hili.';

  @override
  String get adminRestartServerConfirmation =>
      'Una uhakika unataka kuanzisha upya seva?';

  @override
  String get adminShutdownServerConfirmation =>
      'Una uhakika unataka kuzima seva? Utahitaji kuianzisha upya mwenyewe.';

  @override
  String get internal => 'Ya ndani';

  @override
  String get idle => 'Haifanyi kazi';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Hakuna watumiaji waliopatikana';

  @override
  String get adminNoUsersMatchSearch =>
      'Hakuna watumiaji wanaolingana na utafutaji wako';

  @override
  String get adminNoDevicesFound => 'Hakuna vifaa vilivyopatikana';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Hakuna vifaa vinavyolingana na vichujio vya sasa';

  @override
  String get passwordSet => 'Nenosiri limewekwa';

  @override
  String get noPasswordConfigured => 'Hakuna nenosiri lililosanidiwa';

  @override
  String get remoteAccess => 'Ufikiaji wa Mbali';

  @override
  String get localOnly => 'Ya Ndani Pekee';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Imeshindwa kupakia takwimu za maudhui';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Takwimu zilizounganishwa katika maktaba zote za maudhui.';

  @override
  String get analyticsTopArtists => 'Wasanii Bora';

  @override
  String get analyticsTopAuthors => 'Waandishi Bora';

  @override
  String get analyticsTopContributors => 'Wachangiaji Bora';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Maktaba $count',
      one: 'Maktaba 1',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Hakuna jumla za maudhui yaliyoorodheshwa zinazopatikana kwa uteuzi huu bado.';

  @override
  String get analyticsLibraryDetails => 'Maelezo ya Maktaba';

  @override
  String get analyticsLibraryBreakdown => 'Mchanganuo wa Maktaba';

  @override
  String get analyticsNoLibrariesAvailable => 'Hakuna maktaba zinazopatikana.';

  @override
  String get adminServerAdministrationTitle => 'Usimamizi wa Seva';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Akiba ya Picha';

  @override
  String get adminServerPathCache => 'Akiba';

  @override
  String get adminServerPathLogs => 'Kumbukumbu';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Kubadilisha Msimbo';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Hakuna njia za seva zilizorudishwa na seva hii.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% imetumika';
  }

  @override
  String get userActivity => 'Shughuli za Mtumiaji';

  @override
  String get systemEvents => 'Matukio ya Mfumo';

  @override
  String get needsAttention => 'Inahitaji Uangalizi';

  @override
  String get adminDrawerSectionServer => 'Seva';

  @override
  String get adminDrawerSectionPlayback => 'Uchezaji';

  @override
  String get adminDrawerSectionDevices => 'Vifaa';

  @override
  String get adminDrawerSectionAdvanced => 'Ya Kina';

  @override
  String get adminDrawerSectionPlugins => 'Programu-jalizi';

  @override
  String get adminDrawerSectionLiveTv => 'TV ya moja kwa moja';

  @override
  String get homeVideos => 'Video za Nyumbani';

  @override
  String get mixedContent => 'Maudhui Mchanganyiko';

  @override
  String get homeVideosAndPhotos => 'Video na Picha za Nyumbani';

  @override
  String get mixedMoviesAndShows => 'Filamu na Vipindi Mchanganyiko';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Hakuna rekodi zilizopatikana';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Hakuna kurasa za picha zilizopatikana ndani ya kumbukumbu ya .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Kionyeshi kilichopachikwa kimeshindwa ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Kionyeshi cha EPUB kimeshindwa ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Faili la ndani la kisomaji halipo: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status wakati wa kufungua data ya kitabu kutoka $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Hakuna ncha ya kitabu inayoweza kusomwa inayopatikana';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Muundo wa kumbukumbu ya katuni hauhimiliwi: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Programu-jalizi ya kutoa CBR haipatikani kwenye jukwaa hili.';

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
      'Imeshindwa kutoa kumbukumbu ya .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Utoaji wa CB7 haupatikani kwenye jukwaa hili.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Programu-jalizi ya kutoa CB7 haipatikani kwenye jukwaa hili.';

  @override
  String get closeGenrePanel => 'Funga paneli ya aina';

  @override
  String get loadingShuffle => 'Inapakia mchanganyiko...';

  @override
  String get libraryShuffleLabel => 'MCHANGANYIKO WA MAKTABA';

  @override
  String get randomShuffleLabel => 'MCHANGANYIKO NASIBU';

  @override
  String get genresShuffleLabel => 'MCHANGANYIKO WA AINA';

  @override
  String get autoHdrSwitching => 'Kubadilisha HDR Kiotomatiki';

  @override
  String get autoHdrSwitchingDescription =>
      'Washa HDR kiotomatiki kwa uchezaji wa video ya HDR na urejeshe modi ya onyesho unapotoka.';

  @override
  String get whenFullscreen => 'Wakati wa skrini nzima';

  @override
  String get changeArtwork => 'Badilisha Sanaa';

  @override
  String get missing => 'Haipo';

  @override
  String get transcodingLimits => 'Vikomo vya Kubadilisha Msimbo';

  @override
  String get clearAllArtworkButton => 'Futa sanaa yote?';

  @override
  String get clearAllArtworkWarning =>
      'Una uhakika unataka kufuta sanaa yote iliyopakuliwa?';

  @override
  String get confirmClear => 'Thibitisha Kufuta';

  @override
  String confirmClearMessage(String itemType) {
    return 'Una uhakika ungependa kufuta $itemType?';
  }

  @override
  String get uploadButton => 'Pakia?';

  @override
  String get resolutionLabel => 'Mwonekano: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Onyesha sanaa katika lugha ya kiolesura pekee';

  @override
  String get confirmClearAll => 'Thibitisha Kufuta Yote';

  @override
  String get imageUploadSuccess => 'Picha imepakiwa kwa mafanikio!';

  @override
  String imageUploadFailed(String error) {
    return 'Imeshindwa kupakia picha: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Imeshindwa kuweka picha: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Imeshindwa kufuta picha: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Imeshindwa kufuta sanaa yote: $error';
  }

  @override
  String get yes => 'Ndiyo';

  @override
  String get posterCategory => 'Bango';

  @override
  String get backdropsCategory => 'Mandharinyuma';

  @override
  String get bannerCategory => 'Utepe';

  @override
  String get logoCategory => 'Nembo';

  @override
  String get thumbnailCategory => 'Kijipicha';

  @override
  String get artCategory => 'Sanaa';

  @override
  String get discArtCategory => 'Sanaa ya Diski';

  @override
  String get screenshotCategory => 'Picha ya Skrini';

  @override
  String get boxCoverCategory => 'Jalada la Kisanduku';

  @override
  String get boxRearCoverCategory => 'Jalada la Nyuma la Kisanduku';

  @override
  String get menuArtCategory => 'Sanaa ya Menyu';

  @override
  String get confirmItemPoster => 'bango';

  @override
  String get confirmItemBackdrop => 'mandharinyuma';

  @override
  String get confirmItemBanner => 'utepe';

  @override
  String get confirmItemLogo => 'nembo';

  @override
  String get confirmItemThumbnail => 'kijipicha';

  @override
  String get confirmItemArt => 'sanaa';

  @override
  String get confirmItemDiscArt => 'sanaa ya diski';

  @override
  String get confirmItemScreenshot => 'picha ya skrini';

  @override
  String get confirmItemBoxCover => 'jalada la kisanduku';

  @override
  String get confirmItemBoxRearCover => 'jalada la nyuma la kisanduku';

  @override
  String get confirmItemMenuArt => 'sanaa ya menyu';

  @override
  String get resolutionAll => 'Zote';

  @override
  String get resolutionHigh => 'Juu (1080p+)';

  @override
  String get resolutionMedium => 'Wastani (720p)';

  @override
  String get resolutionLow => 'Chini (<720p)';

  @override
  String get sources => 'Vyanzo';

  @override
  String get audiobookChapters => 'Sura';

  @override
  String get audiobookBookmarks => 'Alamisho';

  @override
  String get audiobookNotes => 'Vidokezo';

  @override
  String get audiobookQueue => 'Foleni';

  @override
  String get audiobookTimeline => 'Ratiba ya Muda';

  @override
  String get audiobookTimelineEmpty => 'Ratiba ya muda ni tupu';

  @override
  String get audiobookFocusedTimeline => 'Ratiba ya Muda Iliyolengwa';

  @override
  String get audiobookExportBookmarks => 'Hamisha Alamisho';

  @override
  String get audiobookExportNotes => 'Hamisha Vidokezo';

  @override
  String get audiobookExportAll => 'Hamisha Yote';

  @override
  String audiobookExportSuccess(String path) {
    return 'Imehamishiwa $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Kuhamisha kumeshindwa: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Maneno ya Wimbo';

  @override
  String get audiobookAddBookmark => 'Ongeza alamisho';

  @override
  String get audiobookAddNote => 'Ongeza kidokezo';

  @override
  String get audiobookEditNote => 'Hariri kidokezo';

  @override
  String get audiobookNoteHint => 'Andika kidokezo cha wakati huu';

  @override
  String get audiobookSleepTimer => 'Kipima muda cha kulala';

  @override
  String get audiobookSleepOff => 'Imezimwa';

  @override
  String get audiobookSleepEndOfChapter => 'Mwisho wa sura';

  @override
  String get audiobookSleepCustom => 'Maalum';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining zimesalia';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dk $count',
      one: 'dk 1',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Kasi ya uchezaji';

  @override
  String get audiobookRemainingTime => 'Zilizosalia';

  @override
  String get audiobookElapsedTime => 'Zilizopita';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Nyuma ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Mbele ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Sura iliyotangulia';

  @override
  String get audiobookNextChapter => 'Sura inayofuata';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Sura $current kati ya $total';
  }

  @override
  String get audiobookNoChapters => 'Hakuna sura';

  @override
  String get audiobookNoBookmarks => 'Hakuna alamisho bado';

  @override
  String get audiobookNoNotes => 'Hakuna vidokezo bado';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Alamisho limeongezwa kwenye $position';
  }

  @override
  String get audiobookSpeedReset => 'Weka upya hadi 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Hifadhi';

  @override
  String get audiobookCancel => 'Ghairi';

  @override
  String get audiobookDelete => 'Futa';

  @override
  String get subtitlePreferences => 'Mapendeleo ya Manukuu';

  @override
  String get subtitlePreferencesDescription =>
      'Badilisha modi za manukuu, lugha chaguo-msingi, muonekano, na chaguo za uonyeshaji.';

  @override
  String get subtitleRendering => 'Uonyeshaji wa Manukuu';

  @override
  String get displayOptions => 'Chaguo za Onyesho';

  @override
  String get releaseDateAscending => 'Tarehe ya Kutolewa (Kupanda)';

  @override
  String get releaseDateDescending => 'Tarehe ya Kutolewa (Kushuka)';

  @override
  String get groupContributions => 'Panga Michango';

  @override
  String get groupMultipleRoles => 'Panga majukumu mengi pamoja';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Onyo la Ufikiaji wa Kuandika kwenye Maktaba';

  @override
  String get libraryWriteAccessHowToFix => 'Jinsi ya kurekebisha hili:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Mpe mtumiaji wa huduma ya Jellyfin (k.m. jellyfin au PUID/PGID ya Docker) ruhusa za kuandika kwenye folda za maktaba yako ya maudhui kwenye seva.\n\n2. Au, nenda kwenye Dashibodi yako ya Jellyfin -> Maktaba, hariri maktaba hii, na uzime \'Hifadhi sanaa katika folda za maudhui\' ili kuhifadhi sanaa katika hifadhidata ya ndani ya Jellyfin.';

  @override
  String get dismiss => 'Ondoa';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Maktaba yako ya \'$libraryName\' imesanidiwa kuhifadhi sanaa moja kwa moja katika folda za maudhui (\'Hifadhi sanaa katika folda za maudhui\' imewashwa). Hata hivyo, Jellyfin imejaribu ufikiaji wa kuandika na haina ruhusa ya kuandika faili katika saraka hii:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Inaonekana Jellyfin imeshindwa kusasisha sanaa. Maktaba yako imesanidiwa kuhifadhi sanaa moja kwa moja katika folda za maudhui (\'Hifadhi sanaa katika folda za maudhui\' imewashwa). Hitilafu hii hutokea mara nyingi wakati mchakato wa seva ya Jellyfin hauna ruhusa ya kuandika faili katika saraka zako za maudhui.';

  @override
  String get externalLists => 'Orodha za Nje';

  @override
  String get replay => 'Cheza Tena';

  @override
  String get fileInformation => 'Maelezo ya Faili';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Ukubwa: $size  •  Muundo: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Onyesha Mikondo Yote ($count) ya Sauti';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Onyesha Mikondo Yote ($count) ya Manukuu';
  }

  @override
  String get checkingDirectPlay =>
      'Inakagua uwezo wa Uchezaji wa Moja kwa Moja...';

  @override
  String get directPlayCapabilityLabel =>
      'Uwezo wa Uchezaji wa Moja kwa Moja: ';

  @override
  String get forced => 'Yaliyolazimishwa';

  @override
  String get transcodeContainerNotSupported =>
      'Muundo wa kontena hauhimiliwi na kicheza.';

  @override
  String get transcodeVideoCodecNotSupported => 'Kodeki ya video haihimiliwi.';

  @override
  String get transcodeAudioCodecNotSupported => 'Kodeki ya sauti haihimiliwi.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Muundo wa manukuu hauhimiliwi (unahitaji kuchomwa).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Wasifu wa sauti hauhimiliwi.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Wasifu wa video hauhimiliwi.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Kiwango cha video hakihimiliwi.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Mwonekano wa video hauhimiliwi na kifaa hiki.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Kina cha biti cha video hakihimiliwi.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Kasi ya fremu ya video haihimiliwi.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Kasi ya biti ya faili inazidi kikomo cha utiririshaji cha kicheza.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Kasi ya biti ya video inazidi kikomo cha utiririshaji.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Kasi ya biti ya sauti inazidi kikomo cha utiririshaji.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Idadi ya chaneli za sauti haihimiliwi.';

  @override
  String get sortAlphabetical => 'Kialfabeti';

  @override
  String get sortReleaseAscending => 'Mpangilio wa Kutolewa (Kupanda)';

  @override
  String get sortReleaseDescending => 'Mpangilio wa Kutolewa (Kushuka)';

  @override
  String get sortCustomDragDrop => 'Maalum (Buruta-na-Dondosha)';

  @override
  String get playlistSortOptions => 'Chaguo za Kupanga Orodha ya Kucheza';

  @override
  String get resetSort => 'Weka Upya Upangaji';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Tazama Tena M$season:K$episode';
  }

  @override
  String get rewatchPlaylist => 'Tazama Tena Orodha ya Kucheza';

  @override
  String get noSubtitlesFound => 'Hakuna manukuu yaliyopatikana.';

  @override
  String get adminControls => 'Vidhibiti vya Msimamizi';

  @override
  String get impellerRendering => 'Injini ya uonyeshaji (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller ni kionyeshi cha kisasa cha GPU cha Flutter kwa uhuishaji laini na mkwaruzo mdogo. Kwenye baadhi ya visanduku vya TV na GPU za zamani inaweza kusababisha hitilafu au video nyeusi; izime ikiwa unaona hayo. Kiotomatiki huchagua chaguo-msingi bora kwa kifaa chako. Anzisha upya Moon TV ili kutumia.';

  @override
  String get impellerAuto => 'Kiotomatiki';

  @override
  String get impellerOn => 'Imewashwa';

  @override
  String get impellerOff => 'Imezimwa';

  @override
  String get impellerRestartTitle => 'Kuanzisha upya kunahitajika';

  @override
  String get impellerRestartMessage =>
      'Moon TV inahitaji kuanzishwa upya ili kubadilisha injini ya uonyeshaji. Funga programu sasa, kisha uifungue tena ili kutumia.';

  @override
  String get impellerCloseNow => 'Funga programu sasa';

  @override
  String get adminRefreshLibrary => 'Onyesha Upya Maktaba';

  @override
  String get adminRefreshAllLibraries => 'Onyesha Upya Maktaba Zote';

  @override
  String get adminRepoSortDateOldest =>
      'Tarehe ya Kuongezwa (Za Zamani Kwanza)';

  @override
  String get adminRepoSortDateNewest => 'Tarehe ya Kuongezwa (Mpya Kwanza)';

  @override
  String get adminRepoSortNameAsc => 'Kialfabeti (A hadi Z)';

  @override
  String get adminRepoSortNameDesc => 'Kialfabeti (Z hadi A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Inapakia Takwimu za Seva... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource =>
      'Linganisha na chanzo';

  @override
  String get imdbTop250Movies => 'Filamu 250 Bora za IMDb';

  @override
  String get imdbTop250TvShows => 'Vipindi 250 Bora vya TV vya IMDb';

  @override
  String get imdbMostPopularMovies => 'Filamu Maarufu Zaidi za IMDb';

  @override
  String get imdbMostPopularTvShows => 'Vipindi Maarufu Zaidi vya TV vya IMDb';

  @override
  String get imdbLowestRatedMovies =>
      'Filamu Zenye Ukadiriaji wa Chini Zaidi za IMDb';

  @override
  String get imdbTopEnglishMovies => 'Filamu Bora za Kiingereza za IMDb';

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
