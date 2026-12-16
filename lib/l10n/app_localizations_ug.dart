// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uighur Uyghur (`ug`).
class AppLocalizationsUg extends AppLocalizations {
  AppLocalizationsUg([String locale = 'ug']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'ھېسابات مايىللىقلىرى';

  @override
  String get interfaceLanguage => 'كۆرۈنمە يۈز تىلى';

  @override
  String get systemLanguageDefault => 'سىستېما سۈكۈتتىكىسى';

  @override
  String get signIn => 'تىزىملىتىڭ';

  @override
  String get empty => 'قۇرۇق';

  @override
  String connectingToServer(String serverName) {
    return '$serverName غا ئۇلىنىۋاتىدۇ';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'پارول';

  @override
  String get username => 'ئىشلەتكۈچى ئىسمى';

  @override
  String get email => 'ئېلخەت';

  @override
  String get quickConnectInstruction =>
      'مۇلازىمېتىرنىڭ تور باشقۇرۇش سۇپىسىغا بۇ كودنى كىرگۈزۈڭ:';

  @override
  String get waitingForAuthorization => 'ھوقۇقنى ساقلاش ...';

  @override
  String get back => 'قايتىش';

  @override
  String get serverUnavailable => 'مۇلازىمېتىرنى ئىشلەتكىلى بولمايدۇ';

  @override
  String get loginFailed => 'كىرىش مەغلۇب بولدى';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect نى ئىشلەتكىلى بولمايدۇ: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect نى ئىشلەتكىلى بولمايدۇ ($status): $detail';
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
  String get whosWatching => 'كىم كۆرۈۋاتىدۇ؟';

  @override
  String get addUser => 'ئىشلەتكۈچى قوشۇڭ';

  @override
  String get selectServer => 'مۇلازىمېتىرنى تاللاڭ';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV نەشرى $version';
  }

  @override
  String get savedServers => 'ساقلانغان مۇلازىمېتىرلار';

  @override
  String get discoveredServers => 'مۇلازىمېتىرنى بايقىدى';

  @override
  String get noneFound => 'تېپىلمىدى';

  @override
  String get unableToConnectToServer => 'مۇلازىمېتىرغا ئۇلىنالمىدى';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'مۇلازىمېتىرنى قوشۇڭ';

  @override
  String get embyConnect => 'Emby ئۇلىنىش';

  @override
  String get removeServer => 'مۇلازىمېتىرنى ئۆچۈرۈڭ';

  @override
  String removeServerConfirmation(String serverName) {
    return '«$serverName» مۇلازىمېتىرلىرىڭىزدىن چىقىرىۋېتىلسۇنمۇ؟';
  }

  @override
  String get cancel => 'بىكار قىلىش';

  @override
  String get remove => 'چىقىرىۋېتىش';

  @override
  String get connectToServer => 'مۇلازىمېتىرغا ئۇلاڭ';

  @override
  String get serverAddress => 'مۇلازىمېتىر ئادرېسى';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'ئۇلاڭ';

  @override
  String get secureStorageUnavailable => 'بىخەتەر ساقلاشنى ئىشلەتكىلى بولمايدۇ';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV سىستېمىڭىزنىڭ ئاچقۇچلىرىنى زىيارەت قىلالمىدى. كىرىشنى داۋاملاشتۇرغىلى بولىدۇ ، ئەمما ئاچقۇچ ئېچىلمىغۇچە بىخەتەر بەلگە ساقلاشنى ئىشلەتكىلى بولمايدۇ.';

  @override
  String get ok => 'ماقۇل';

  @override
  String get settingsAppearanceTheme => 'ئەپ تېمىسى';

  @override
  String get detailScreenStyle => 'تەپسىلات ئېكرانى ئۇسلۇبى';

  @override
  String get detailScreenStyleSubtitle =>
      'كلاسسىك — Moon TV نىڭ ئەسلى ئوتتۇرىغا توغرىلانغان ئورۇنلاشتۇرۇلۇشى. زامانىۋى — ماسلىشىشچان كىنو ئۇسلۇبىدىكى ئورۇنلاشتۇرۇلۇش.';

  @override
  String get detailScreenStyleMoonfin => 'كلاسسىك';

  @override
  String get detailScreenStyleModern => 'زامانىۋى';

  @override
  String get expandedTabs => 'كېڭەيتىلگەن بەتكۈچلەر';

  @override
  String get expandedTabsSubtitle =>
      'بەتكۈچلەرنى كۆرگەندە مەزمۇنىنى ئۆزلۈكىدىن كۆرسىتىدۇ. تاقىۋەتسىڭىز، ھەر بىر بەتكۈچنى قولدا ئېچىپ-ياپىسىز.';

  @override
  String get showTechnicalDetails => 'تېخنىكىلىق تەپسىلاتلار كۆرسىتىلسۇنمۇ؟';

  @override
  String get showTechnicalDetailsSubtitle =>
      'لەۋھە خۇلاسىسىدە كودېك، ئېنىقلىق ۋە ئېقىم ئۇچۇرلىرىنى كۆرسىتىدۇ';

  @override
  String get recommendationSystem => 'تەۋسىيە سىستېمىسى';

  @override
  String get recommendationSystemSubtitle =>
      'Use the Moon TV Recommends local-library algorithm or the online TMDb\'s Similarity Metrics. Note: Online recommendations require Discover to be set up.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV Recommends';

  @override
  String get recommendationSystemTmdb => 'TMDb ئوخشاشلىقى';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'ياش چەكلىمىسى چېكى قوللىنىلسۇنمۇ؟';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Moon TV Recommends تەۋسىيەلىرىنى نىشان مېدىيانىڭ ياش چەكلىمىسى بويىچە چەكلەيدۇ';

  @override
  String get interfaceStyle => 'كۆرۈنمە يۈز ئۇسلۇبى';

  @override
  String get interfaceStyleSubtitle =>
      'ئاپتوماتىك ئۈسكۈنىڭىزگە ماسلىشىدۇ. مۇئەييەن كۆرۈنۈشنى تاللاش ئۈچۈن Apple ياكى Material نى تاللاڭ.';

  @override
  String get interfaceStyleAutomatic => 'ئاپتوماتىك';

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
  String get glassQuality => 'ئەينەك سۈپىتى';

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
      'ئاپتوماتىك بۇ ئۈسكۈنىگە ئەڭ ماس ئەينەك ئۈنۈمىنى تاللايدۇ. تولۇق ھەقىقىي گۇڭگالاشتۇرۇشنى ئىشلىتىدۇ؛ يېنىكلىتىلگەن GPU قۇۋۋىتىنى تېجەيدىغان يېنىك ئەينەكنى ئىشلىتىدۇ.';

  @override
  String get glassQualityAuto => 'ئاپتوماتىك';

  @override
  String get glassQualityFull => 'تولۇق';

  @override
  String get glassQualityReduced => 'يېنىكلىتىلگەن';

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
      'بۇ دېتالنى قايتا قوزغىماي Moonfin بىلەن Neon Pulse نى ئالماشتۇرۇڭ';

  @override
  String get customThemeTitle => 'ئىختىيارى تېما';

  @override
  String get customThemeSubtitle =>
      'ئىختىيارى تېمىلار Moon TV نىڭ كۆرۈنۈش ئېلېمېنتلىرىنى ئۆزگەرتىدۇ. ئۇسلۇبىڭىزغا ماس بىرىنى تاللاڭ.';

  @override
  String get keyboardPreferSystemIme => 'سىستېما ھەرپتاختىسىنى ئالدىن ئىشلىتىش';

  @override
  String get keyboardPreferSystemImeDescription =>
      'تېكىست كىرگۈزۈشتە سۈكۈتتە ئۈسكۈنىڭىزنىڭ كىرگۈزگۈچىنى ئىشلىتىدۇ';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'كلاسسىك';

  @override
  String get themeMoonfinSubtitle => 'ئەسلىدىكى ساددا كۆڭۈلدىكى كۆرۈنۈش.';

  @override
  String get themeNeonPulse => 'نېئون پۇلس';

  @override
  String get themeNeonPulseSubtitle =>
      'Magenta پارقىراقلىقى ، سىئەن تېكىستى ۋە تېخىمۇ كۈچلۈك خروم سېلىشتۇرمىسى بىلەن Synthwave ئۇسلۇبى';

  @override
  String get themeGlass => 'ئەينەك';

  @override
  String get themeGlassSubtitle =>
      'لەيلىمە گىرادىيېنت تەگلىك، تۇمانلاشقان يۈزلەر ۋە Apple كۆكى بېزىكى بار سۇيۇق ئەينەك ئۇسلۇبى';

  @override
  String get theme8BitHero => '8-بىت قەھرىمان';

  @override
  String get theme8BitHeroSubtitle =>
      'قويۇق رەڭ تاختىسى، بۆلەكسىمان گىرۋەكلەر، قاتتىق سايىلەر ۋە پىكسېل خەت نۇسخىسى بار رېترو پىكسېل ئۇسلۇبى';

  @override
  String get embyConnectSignInSubtitle =>
      'Emby ئۇلىنىش ھېساباتىڭىز بىلەن كىرىڭ';

  @override
  String get emailOrUsername => 'ئېلېكترونلۇق خەت ياكى ئىشلەتكۈچى ئىسمى';

  @override
  String get selectAServer => 'مۇلازىمېتىرنى تاللاڭ';

  @override
  String get tryAgain => 'قايتا سىناڭ';

  @override
  String get noLinkedServers =>
      'بۇ Emby ئۇلىنىش ھېساباتىغا ئۇلانغان مۇلازىمېتىر يوق';

  @override
  String get invalidEmbyConnectCredentials => 'ئىناۋەتسىز Emby كىنىشكىنى ئۇلاڭ';

  @override
  String get invalidEmbyConnectLogin =>
      'ئىناۋەتسىز Emby ئۇلىنىش ئىشلەتكۈچى ئىسمى ياكى پارولى';

  @override
  String get embyConnectExchangeNotSupported =>
      'مۇلازىمېتىر Emby Connect ئالماشتۇرۇشنى قوللىمايدۇ';

  @override
  String get embyConnectNetworkError =>
      'Emby Connect ياكى تاللانغان مۇلازىمېتىر بىلەن ئالاقىلاشقاندا تور خاتالىقى';

  @override
  String get loadingLinkedServers =>
      'ئۇلانغان مۇلازىمېتىرلارنى يۈكلەۋاتىدۇ ...';

  @override
  String get connectingToServerEllipsis => 'مۇلازىمېتىرغا ئۇلىنىش ...';

  @override
  String get noReachableAddress => 'يەتكىلى بولىدىغان ئادرېس تەمىنلەنمىدى';

  @override
  String get invalidServerExchangeResponse =>
      'مۇلازىمېتىر ئالماشتۇرۇش نۇقتىسىنىڭ ئىناۋەتسىز ئىنكاسى';

  @override
  String unableToConnectTo(String target) {
    return '$target غا ئۇلانغىلى بولمىدى';
  }

  @override
  String get exitApp => 'چىقىش Moon TV?';

  @override
  String get exitAppConfirmation => 'چېكىنىشنى خالامسىز؟';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'چىقىش';

  @override
  String get gameMenu => 'تىزىملىك';

  @override
  String get gamePaused => 'ۋاقىتلىق توختىتىلدى';

  @override
  String get gameSaveState => 'ھالەتنى ساقلاش';

  @override
  String get games => 'ئويۇنلار';

  @override
  String get gameLoadState => 'ھالەتنى يۈكلەش';

  @override
  String get gameFastForward => 'تېز ئالدىغا سۈرۈش';

  @override
  String get gameEmulatorSettings => 'ئېمۇلياتور تەڭشەكلىرى';

  @override
  String get gameNoCoreOptions =>
      'بۇ يادرونىڭ تەڭشىگىلى بولىدىغان تاللانمىلىرى يوق.';

  @override
  String get gameHoldToOpenMenu => 'تىزىملىكنى ئېچىش ئۈچۈن بېسىپ تۇرۇڭ';

  @override
  String get gamePlaybackUnsupported =>
      'بۇ ئۈسكۈنە ئويۇن ئوينىتىشنى تېخى قوللىمايدۇ.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'ھېچقانداق ئۆي قۇرلىرىنى يۈكلەشكە بولمايدۇ';

  @override
  String get noHomeRowsHint =>
      'ئاكتىپ ئائىلە بۆلەكلىرىنى يېڭىلاش ياكى ئازايتىشنى سىناپ بېقىڭ.';

  @override
  String get retryHomeRows => 'ئۆي قۇرلىرىنى قايتا سىناڭ';

  @override
  String get guide => 'يېتەكچى';

  @override
  String get recordings => 'خاتىرىلەنگەن پروگراممىلار';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'ۋاقىت جەدۋىلى';

  @override
  String get noItemsFound => 'ھېچقانداق نەرسە تېپىلمىدى';

  @override
  String get home => 'باش بەت';

  @override
  String get browseAll => 'ھەممىنى كۆرۈڭ';

  @override
  String get genres => 'ژانىرلار';

  @override
  String get collectionPlaceholder => 'يىغىش تۈرلىرى بۇ يەردە كۆرۈنىدۇ';

  @override
  String get browseByLetter => 'خەت ئارقىلىق كۆرۈڭ';

  @override
  String get alphabeticalBrowsePlaceholder => 'ئېلىپبە كۆرۈش بۇ يەردە كۆرۈنىدۇ';

  @override
  String get suggestions => 'تەكلىپ';

  @override
  String get suggestionsPlaceholder =>
      'تەكلىپ قىلىنغان تۈرلەر بۇ يەردە كۆرۈنىدۇ';

  @override
  String get failedToLoadLibraries => 'كۈتۈپخانىلارنى يۈكلىيەلمىدى';

  @override
  String get noLibrariesFound => 'كۈتۈپخانىلار تېپىلمىدى';

  @override
  String get library => 'مېدىيا ئامبىرى';

  @override
  String get displaySettings => 'تەڭشەكلەرنى كۆرسىتىش';

  @override
  String get allGenres => 'بارلىق ژانىرلار';

  @override
  String get noGenresFound => 'ھېچقانداق ژانىر تېپىلمىدى';

  @override
  String failedToLoadFolderError(String error) {
    return 'قىسقۇچ يۈكلىنەلمىدى: $error';
  }

  @override
  String get thisFolderIsEmpty => 'بۇ ھۆججەت قىسقۇچ قۇرۇق';

  @override
  String itemCountLabel(int count) {
    return '$count تۈر';
  }

  @override
  String get failedToLoadFavorites => 'ياقتۇرىدىغانلارنى يۈكلىيەلمىدى';

  @override
  String get retry => 'قايتا سىناڭ';

  @override
  String get noFavoritesYet => 'ياقتۇرىدىغانلار تېخى يوق';

  @override
  String get favorites => 'ياقتۇرىدىغانلار';

  @override
  String totalCountItems(int count) {
    return '$count تۈر';
  }

  @override
  String get continuing => 'داۋاملاشتۇرۇش';

  @override
  String get ended => 'ئاخىرلاشتى';

  @override
  String get sortAndFilter => 'تەرتىپلەش ۋە سۈزۈش';

  @override
  String get sortBy => 'تەرتىپلەش ئاساسى';

  @override
  String get display => 'كۆرسىتىش';

  @override
  String get small => 'كىچىك';

  @override
  String get medium => 'ئوتتۇراھال';

  @override
  String get large => 'چوڭ';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — ژانىرلار';
  }

  @override
  String get views => 'كۆرۈنۈشلەر';

  @override
  String get albums => 'Album';

  @override
  String get albumArtists => 'پىلاستىنكا سەنئەتكارلىرى';

  @override
  String get artists => 'سەنئەتكارلار';

  @override
  String get bookmarks => 'خەتكۈچلەر';

  @override
  String get noSavedBookmarks =>
      'بۇ ماۋزۇ ئۈچۈن ھازىرغىچە ساقلانغان خەتكۈچ يوق.';

  @override
  String get openBook => 'ئوچۇق كىتاب';

  @override
  String get chapter => 'باب';

  @override
  String get page => 'بەت';

  @override
  String get bookmark => 'خەتكۈچ';

  @override
  String get justNow => 'ھازىر';

  @override
  String minutesAgo(int count) {
    return '$count مىنۇت ئىلگىرى';
  }

  @override
  String hoursAgo(int count) {
    return '$count سائەت ئىلگىرى';
  }

  @override
  String daysAgo(int count) {
    return '$count كۈن ئىلگىرى';
  }

  @override
  String get discoverySubjects => 'بايقاش سۇبيېكتى';

  @override
  String get pickDiscoverySubjects =>
      '«بايقاش» تا قايسى مەزمۇننى كۆرسىتىدىغانلىقىنى تاللاڭ.';

  @override
  String get apply => 'قوللىنىش';

  @override
  String get openLink => 'ئۇلىنىشنى ئېچىڭ';

  @override
  String get scanWithYourPhone => 'تېلېفونىڭىز بىلەن سايىلەڭ';

  @override
  String get audiobookGenres => 'ئۈندىدار ژانىرى';

  @override
  String get pickAudiobookGenres =>
      'Audiobook بايقاشتا قايسى ژانىرلارنى كۆرسىتىشنى تاللاڭ.';

  @override
  String get discoverAudiobooks => 'ئۈندىدارنى بايقاش';

  @override
  String get librivoxDescription => 'LibriVox دىكى داڭلىق ئاممىۋى تور نامى.';

  @override
  String titlesCount(int count) {
    return '$count ئەسەر';
  }

  @override
  String get scrollLeft => 'سولغا يۆتكەڭ';

  @override
  String get scrollRight => 'ئوڭغا يۆتكەڭ';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'ھازىر بۇ ژانىرنى يۈكلىيەلمىدى.';

  @override
  String get continueReading => 'داۋاملىق ئوقۇش';

  @override
  String get savedHighlights => 'ساقلانغان يارقىن نۇقتىلار';

  @override
  String get continueListening => 'داۋاملىق ئاڭلاڭ';

  @override
  String get listen => 'ئاڭلاڭ';

  @override
  String get resume => 'داۋاملاشتۇرۇش';

  @override
  String get failedToLoadLibrary => 'كۈتۈپخانىنى يۈكلىيەلمىدى';

  @override
  String get popularNow => 'ھازىر مودا';

  @override
  String get savedForLater => 'كېيىن ساقلاندى';

  @override
  String get topListens => 'ئەڭ كۆپ ئاڭلانغانلار';

  @override
  String get unreadDiscoveries => 'ئوقۇلمىغان بايقاشلار';

  @override
  String get pickUpAgain => 'قايتا تاللاڭ';

  @override
  String get bookHighlightsDescription =>
      'كىتابلىرىڭىز يارقىن نۇقتىلار ، ياقتۇرىدىغان ياكى ئوقۇش ئىلگىرىلەشلىرى بار.';

  @override
  String get handPickedFromLibrary => 'كۈتۈپخانىڭىزدىن قولدا تاللانغان.';

  @override
  String get handPickedFromListeningQueue =>
      'ئاڭلاش سېپىڭىزدىن قولدا تاللانغان.';

  @override
  String get booksWithHighlights =>
      'يارقىن نۇقتىلار ، ياقتۇرىدىغانلار ياكى ئوقۇش ئىلگىرىلەشلىرى بار كىتابلار.';

  @override
  String get jumpBackNarration => 'ئورنىڭىزنى ئوۋلىماي بايانغا قايتىڭ.';

  @override
  String get unreadBooksReady =>
      'ئوقۇلمىغان كىتابلار كېيىنكى جىمجىت سائەت ئۈچۈن تەييار.';

  @override
  String get quickAccessFavorites =>
      'سىز قايتىپ كەلگەن كىتابلارنى تېز زىيارەت قىلىڭ.';

  @override
  String get searchAudiobooks => 'ئۈندىدارنى ئىزدەڭ';

  @override
  String get searchYourLibrary => 'كۈتۈپخانىڭىزنى ئىزدەڭ';

  @override
  String get pickUpStory => 'سىز قالدۇرغان ھېكايىنى ئېلىڭ';

  @override
  String get savedPlacesChapters =>
      'ساقلىغان جايلىرىڭىز ۋە تاماملانمىغان بابلىرىڭىز';

  @override
  String authorsCount(int count) {
    return '$count ئاپتور';
  }

  @override
  String genresCount(int count) {
    return '$count ژانىر';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% تاماملاندى';
  }

  @override
  String get readyWhenYouAre => 'تەييار بولغاندا تەييار';

  @override
  String get details => 'تەپسىلاتى';

  @override
  String get listeningRoom => 'ئاڭلاش ئۆيى';

  @override
  String get bookmarksAndProgress => 'خەتكۈچ ۋە ئىلگىرىلەش';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'ئوقۇشقا قولايلىق كۆرۈش ئۈچۈن $count ئەسەر تىزىلدى.';
  }

  @override
  String get titles => 'ماۋزۇلار';

  @override
  String get allTitles => 'بارلىق ماۋزۇلار';

  @override
  String get authors => 'ئاپتورلار';

  @override
  String get browseByAuthor => 'ئاپتور تەرىپىدىن كۆرۈڭ';

  @override
  String get browseByGenre => 'ژانىرغا قاراڭ';

  @override
  String get discover => 'بايقاش';

  @override
  String get trendingTitlesOpenLibrary =>
      'تېما Open Library دىن تېما بويىچە يۈزلىنىش.';

  @override
  String get noBookmarkedItems => 'تېخى خەتكۈچلەنمىگەن تۈرلەر يوق';

  @override
  String get nothingMatchesSection =>
      'بۇ بۆلەككە تېخى ماس كەلمەيدۇ. باشقا بەتكۈچنى سىناپ بېقىڭ ياكى كۈتۈپخانا ماسقەدەملەش ئاخىرلاشقاندىن كېيىن قايتىپ كېلىڭ.';

  @override
  String noLabelFound(String label) {
    return '$label تېپىلمىدى';
  }

  @override
  String get folder => 'ھۆججەت قىسقۇچ';

  @override
  String get filters => 'سۈزگۈچ';

  @override
  String get readingStatus => 'ئوقۇش ھالىتى';

  @override
  String get playedStatus => 'ئوينىغان ھالەت';

  @override
  String get readStatus => 'ئوقۇ';

  @override
  String get watched => 'كۆرۈلگەن';

  @override
  String get unwatched => 'كۆرۈلمىگەن';

  @override
  String get seriesStatus => 'يۈرۈشلۈك ھالىتى';

  @override
  String get allLibraries => 'بارلىق كۇتۇپخانىلار';

  @override
  String get books => 'كىتابلار';

  @override
  String get latestBooks => 'ئەڭ يېڭى كىتابلار';

  @override
  String get latestAudiobooks => 'ئەڭ يېڭى ئاۋازلىق كىتابلار';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كىتاب',
      one: '1 كىتاب',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'كىتاب';

  @override
  String get bookFormatAudiobook => 'ئاۋازلىق كىتاب';

  @override
  String bookPercentRead(int percent) {
    return '$percent% ئوقۇلدى';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time قالدى';
  }

  @override
  String get bookHeroRead => 'ئوقۇش';

  @override
  String get bookHeroListen => 'ئاڭلاش';

  @override
  String get author => 'ئاپتور';

  @override
  String get unknownAuthor => 'نامەلۇم ئاپتور';

  @override
  String get uncategorized => 'تۈرگە ئايرىلمىغان';

  @override
  String get overview => 'ئومۇمىي چۈشەنچە';

  @override
  String get noLibrivoxDescription =>
      'بۇ ماۋزۇ ئۈچۈن LibriVox تەمىنلىگەن ھېچقانداق چۈشەندۈرۈش يوق.';

  @override
  String get readers => 'ئوقۇرمەنلەر';

  @override
  String get openLinks => 'ئۇلىنىشلارنى ئېچىڭ';

  @override
  String get librivoxPage => 'LibriVox بېتى';

  @override
  String get internetArchive => 'Internet Archive';

  @override
  String get rssFeed => 'RSS قانىلى';

  @override
  String get downloadZip => 'Zip نى چۈشۈرۈڭ';

  @override
  String sectionCountLabel(int count) {
    return '$count بۆلەك';
  }

  @override
  String get noOpenLibraryOverview =>
      'بۇ ماۋزۇ ئۈچۈن Open Library دىن ئومۇمىي چۈشەنچە يوق.';

  @override
  String get subjects => 'تېما';

  @override
  String get all => 'ھەممىسى';

  @override
  String booksCount(int count) {
    return '$count كىتاب';
  }

  @override
  String get couldNotLoadSubject => 'بۇ تېمىنى ھازىرچە يۈكلىيەلمىدى.';

  @override
  String get audiobookDetails => 'ئۈندىدار تەپسىلاتى';

  @override
  String authorsCountTitle(int count) {
    return '$count ئاپتور';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ئاۋازلىق كىتاب',
      one: '1 ئاۋازلىق كىتاب',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'ئىز تىزىملىكى';

  @override
  String get itemListPlaceholder => 'تۈر تىزىملىكى بۇ يەردە كۆرۈنىدۇ';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'ئۆچۈرۈش';

  @override
  String get save => 'ساقلاش';

  @override
  String get moreLikeThis => 'بۇنىڭغا ئوخشاش';

  @override
  String get castAndCrew => 'ئارتىسلار ۋە خادىملار';

  @override
  String get collection => 'توپلام';

  @override
  String get episodes => 'بۆلۈملەر';

  @override
  String get seasons => 'پەسىللەر';

  @override
  String get chapters => 'باب';

  @override
  String get features => 'ئالاھىدە مەزمۇنلار';

  @override
  String get movies => 'كىنولار';

  @override
  String get musicVideos => 'مۇزىكا سىنلىرى';

  @override
  String get series => 'تېلېۋىزىيە تىياتىرلىرى';

  @override
  String get other => 'باشقىلىرى';

  @override
  String get discography => 'ئالبوملار';

  @override
  String get similarArtists => 'مۇشۇنىڭغا ئوخشاش سەنئەتكارلار';

  @override
  String get tableOfContents => 'مەزمۇن جەدۋىلى';

  @override
  String get tracklist => 'ئىز قوغلاش تىزىملىكى';

  @override
  String discNumber(int number) {
    return 'دىسكا $number';
  }

  @override
  String get biography => 'تەرجىمىھالى';

  @override
  String get authorDetails => 'ئاپتور تەپسىلاتلىرى';

  @override
  String get noOverviewAvailable => 'بۇ ماۋزۇغا ھازىرچە ئومۇمىي چۈشەنچە يوق.';

  @override
  String get noBiographyAvailable => 'بۇ ئاپتورنىڭ تەرجىمىھالى يوق.';

  @override
  String get noBooksFound => 'بۇ ئاپتور ئۈچۈن ھېچقانداق كىتاب تېپىلمىدى.';

  @override
  String get unableToLoadAuthorDetails =>
      'ئاپتور تەپسىلاتلىرىنى ھازىرچە يۈكلىيەلمىدى.';

  @override
  String firstPublished(int year) {
    return 'تۇنجى نەشرى $year';
  }

  @override
  String published(int year) {
    return 'نەشرى $year';
  }

  @override
  String get publicationDateUnknown => 'ئېلان قىلىنغان ۋاقتى نامەلۇم';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پەسىل',
      one: '1 پەسىل',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return '$time دە ئاخىرلىشىدۇ';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'تۈرلەر';

  @override
  String get extras => 'قوشۇمچىلار';

  @override
  String get behindTheScenes => 'سەھنە ئارقىسى';

  @override
  String get deletedScenes => 'ئۆچۈرۈلگەن كۆرۈنۈشلەر';

  @override
  String get featurettes => 'قىسقا تونۇشتۇرمىلار';

  @override
  String get interviews => 'سۆھبەتلەر';

  @override
  String get scenes => 'كۆرۈنۈشلەر';

  @override
  String get shorts => 'قىسقا فىلىملەر';

  @override
  String timeRemaining(String time) {
    return '$time قالدى';
  }

  @override
  String endsIn(String time) {
    return '$time دىن كېيىن ئاخىرلىشىدۇ';
  }

  @override
  String get view => 'كۆرۈش';

  @override
  String get resumeReading => 'ئوقۇشنى ئەسلىگە كەلتۈرۈش';

  @override
  String get read => 'ئوقۇ';

  @override
  String resumeFrom(String position) {
    return '$position دىن داۋاملاشتۇرۇش';
  }

  @override
  String get startOver => 'باشلاش';

  @override
  String get restart => 'قايتا قوزغىتىڭ';

  @override
  String get readOffline => 'تورسىز ئوقۇش';

  @override
  String get playOffline => 'Offline نى ئويناڭ';

  @override
  String get audio => 'ئاۋاز';

  @override
  String get subtitles => 'ئېكران خېتى';

  @override
  String get version => 'نەشرى';

  @override
  String get cast => 'ئېكرانغا چىقىرىش';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'ئالدىن كۆرۈنۈش';

  @override
  String get finished => 'تاماملاندى';

  @override
  String get unread => 'ئوقۇمىغان';

  @override
  String get favorited => 'ياقتۇرىدىغان';

  @override
  String get favorite => 'ئامراق';

  @override
  String get playlist => 'قويۇش تىزىملىكى';

  @override
  String get downloaded => 'چۈشۈرۈلدى';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'ھەممىنى چۈشۈرۈڭ';

  @override
  String get download => 'چۈشۈرۈش';

  @override
  String get deleteDownloaded => 'چۈشۈرۈشنى ئۆچۈرۈڭ';

  @override
  String get goToSeries => 'يۈرۈشلۈككە بېرىڭ';

  @override
  String get editMetadata => 'Metadata نى تەھرىرلەڭ';

  @override
  String get less => 'ئاز';

  @override
  String get more => 'تېخىمۇ كۆپ';

  @override
  String get deleteItem => 'تۈرنى ئۆچۈرۈڭ';

  @override
  String get deletePlaylist => 'Playlist نى ئۆچۈرۈڭ';

  @override
  String get deletePlaylistMessage =>
      'بۇ قويۇش تىزىملىكىنى مۇلازىمېتىردىن ئۆچۈرەمسىز؟';

  @override
  String get deleteItemMessage => 'بۇ تۈرنى مۇلازىمېتىردىن ئۆچۈرەمسىز؟';

  @override
  String get failedToDeletePlaylist => 'قويۇش تىزىملىكىنى ئۆچۈرەلمىدى';

  @override
  String get failedToDeleteItem => 'تۈرنى ئۆچۈرەلمىدى';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'قويۇش تىزىملىكىنىڭ نامىنى ئۆزگەرتىڭ';

  @override
  String get playlistName => 'قويۇش تىزىملىكى';

  @override
  String get deleteDownloadedAlbum => 'چۈشۈرۈلگەن پىلاستىنكىنى ئۆچۈرۈڭ';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '«$title» نىڭ چۈشۈرۈلگەن ناخشىلىرى ئۆچۈرۈلسۇنمۇ؟';
  }

  @override
  String get downloadedTracksDeleted => 'چۈشۈرۈلگەن ئىزلار ئۆچۈرۈلدى';

  @override
  String get downloadedTracksDeleteFailed =>
      'چۈشۈرۈلگەن بەزى ئىزلارنى ئۆچۈرگىلى بولمىدى';

  @override
  String get noTracksLoaded => 'ھېچقانداق يۈك يوق';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel يۈكلەنمىدى';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title چۈشۈرۈلۈۋاتىدۇ ($count تۈر)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return '«$name» مۇلازىمېتىردىن راستىنلا ئۆچۈرۈلسۇنمۇ؟ بۇ مەشغۇلاتنى ئەسلىگە قايتۇرغىلى بولمايدۇ.';
  }

  @override
  String get itemDeleted => 'تۈر ئۆچۈرۈلدى';

  @override
  String get noPlayableTrailerFound =>
      'قويغىلى بولىدىغان يۈك ماشىنىسى تېپىلمىدى.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'قوللىمايدىغان كىتاب فورماتى: .$extension';
  }

  @override
  String get audioTrack => 'ئاۋاز يولى';

  @override
  String get subtitleTrack => 'ئېكران خېتى يولى';

  @override
  String get none => 'يوق';

  @override
  String get downloadSubtitlesLabel => 'Subtitles نى چۈشۈرۈڭ ...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'OpenSubtitles قىستۇرمىسىنى ئىشلىتىپ ئىزدەڭ';

  @override
  String get downloadSubtitles => 'Subtitles نى چۈشۈرۈڭ';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'تاللانغان تارماق ئىناۋەتسىز.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'ئېكران خېتى چۈشۈرۈلۈپ تاللاندى: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Subtitle download. Jellyfin بۇ نەرسىنى يېڭىلىغاندا بىر ئاز ۋاقىت كېتىشى مۇمكىن.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language ئۈچۈن توردىن ئېكران خېتى تېپىلمىدى.';
  }

  @override
  String get selectVersion => 'نەشرىنى تاللاڭ';

  @override
  String versionNumber(int number) {
    return 'نەشر $number';
  }

  @override
  String get downloadAllQuality => 'ھەممىنى چۈشۈرۈش - سۈپەت';

  @override
  String get downloadQuality => 'سۈپەتنى چۈشۈرۈش';

  @override
  String get originalFileNoReencoding => 'ئەسلى ھۆججەت ، قايتا كودلاش يوق';

  @override
  String get originalFilesNoReencoding => 'ئەسلى ھۆججەتلەر ، قايتا كودلاش يوق';

  @override
  String get noEpisodesLoaded => 'ھېچقانداق بۆلەك يۈكلەنمىدى';

  @override
  String downloadingItem(String name, String quality) {
    return '$name چۈشۈرۈلۈۋاتىدۇ ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'چۈشۈرۈلگەن ھۆججەتلەرنى ئۆچۈرۈڭ';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabel نىڭ يەرلىك ھۆججەتلىرى ئۆچۈرۈلسۇنمۇ؟\n\nبۇ ساقلاش بوشلۇقىنى بىكارلايدۇ. كېيىن قايتا چۈشۈرەلەيسىز.';
  }

  @override
  String get downloadedFilesDeleted => 'چۈشۈرۈلگەن ھۆججەتلەر ئۆچۈرۈلدى';

  @override
  String get failedToDeleteFiles => 'ھۆججەتلەرنى ئۆچۈرەلمىدى';

  @override
  String get deleteFiles => 'ھۆججەتلەرنى ئۆچۈرۈڭ';

  @override
  String get director => 'رېژىسسور';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'رېژىسسورلار';

  @override
  String get writer => 'سىنارىيەچى';

  @override
  String get writers => 'يازغۇچىلار';

  @override
  String get studio => 'ئىستۇدىيە';

  @override
  String studioMoreCount(int count) {
    return 'يەنە +$count';
  }

  @override
  String totalEpisodes(int count) {
    return '$count بۆلۈم';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return '$number-بۆلۈم';
  }

  @override
  String chapterNumber(int number) {
    return '$number-باب';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ناخشا',
      one: '1 ناخشا',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count باب',
      one: '1 باب',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'تۇغۇلغان: $date';
  }

  @override
  String died(String date) {
    return 'ۋاپات بولغان: $date';
  }

  @override
  String age(int age) {
    return 'يېشى: $age';
  }

  @override
  String get showLess => 'ئازراق كۆرسەت';

  @override
  String get readMore => 'تېخىمۇ كۆپ ئوقۇڭ';

  @override
  String get shuffle => 'تەرتىپسىز قويۇش';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'بارلىق مۇزىكىنى تەرتىپسىز قويۇش';

  @override
  String get carSignInPrompt => 'تېلېفونىڭىزدا Moon TV غا كىرىڭ';

  @override
  String get carServerUnreachable => 'مۇلازىمېتىرىڭىزغا ئۇلانغىلى بولمىدى';

  @override
  String downloadsCount(int count) {
    return '$count قېتىم چۈشۈرۈلگەن';
  }

  @override
  String get perfectMatch => 'مۇكەممەل ماسلاشتۇرۇش';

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
    return '$count قانال';
  }

  @override
  String get mono => 'مونو';

  @override
  String get stereo => 'ستېرېئو';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'توردىن ئېكران خېتى $action مەشغۇلاتىغا بۇ ئىشلەتكۈچىنىڭ Jellyfin ئېكران خېتى باشقۇرۇش ھوقۇقى كېرەك.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Subtitle $action didn\'t work: this title wasn\'t found.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'توردىن ئېكران خېتى $action مەغلۇپ بولدى: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Subtitle $action didn\'t work just now. Try again in a moment.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'توردىكى ئېكران خېتىنى $action قىلىش مەغلۇپ بولدى.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '«$name» نىڭ بارلىق چۈشۈرۈلگەن بۆلۈملىرى';
  }

  @override
  String get deleteSeasonFiles => 'بۇ مەۋسۇمدىكى بارلىق چۈشۈرۈلگەن بۆلەكلەر';

  @override
  String get stillWatching => 'يەنىلا كۆرۈۋاتامسىز؟';

  @override
  String get unableToLoadTrailerStream => 'يول ئېقىمىنى يۈكلىيەلمىدى.';

  @override
  String get trailerTimedOut => 'يۈك ماشىنىسى يۈكلەۋاتقاندا ۋاقتى ئۆتۈپ كەتتى.';

  @override
  String get playbackFailedForTrailer => 'بۇ يولدا قويۇش مەغلۇب بولدى.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'تورسىز قويۇش جەريانىدا رول ئالغىلى بولمايدۇ.';

  @override
  String castActionFailed(String label, String error) {
    return '$label مەشغۇلاتى مەغلۇپ بولدى: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'ئېكرانغا يوللاش ئاۋاز مىقدارىنى تەڭشەش مەغلۇپ بولدى: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label كونتروللىرى';
  }

  @override
  String get deviceVolume => 'ئۈسكۈنىنىڭ ھەجىمى';

  @override
  String get unavailable => 'ئىشلەتكىلى بولمايدۇ';

  @override
  String get syncPosition => 'ماس قەدەم ئورنى';

  @override
  String stopCast(String label) {
    return '$label نى توختىتىش';
  }

  @override
  String get queueIsEmpty => 'ئۆچرەت قۇرۇق';

  @override
  String trackNumber(int number) {
    return '$number-ناخشا';
  }

  @override
  String get remotePlayback => 'يىراقتىن قويۇش';

  @override
  String get castingToGoogleCast => 'Google Cast غا قۇيۇش';

  @override
  String get castingViaAirPlay => 'AirPlay ئارقىلىق قۇيۇش';

  @override
  String get castingViaDlna => 'DLNA ئارقىلىق قۇيۇش';

  @override
  String secondsCount(int seconds) {
    return '$seconds سېكۇنت';
  }

  @override
  String get longPressToUnlock => 'قۇلۇپنى ئۇزۇن بېسىڭ';

  @override
  String get off => 'تاقاق';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'ئاپتوماتىك';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'بىت نىسبىتى قولدا بەلگىلەنگەن';

  @override
  String get audioDelay => 'ئاۋاز كېچىكتۈرۈش';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'ئېكران خېتى كېچىكتۈرۈش';

  @override
  String get reset => 'ئەسلىگە قايتۇرۇش';

  @override
  String get playbackInformation => 'قويۇش ئۇچۇرى';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'قويۇش';

  @override
  String get playMethod => 'ئويناش ئۇسۇلى';

  @override
  String get directPlay => 'بىۋاسىتە قويۇش';

  @override
  String get transcoding => 'كود ئۆزگەرتىش';

  @override
  String get transcodeReasons => 'Transcode سەۋەبلىرى';

  @override
  String get player => 'قويغۇچ';

  @override
  String get container => 'كونتېينېر';

  @override
  String get bitrate => 'بىت نىسبىتى';

  @override
  String get video => 'سىن';

  @override
  String get resolution => 'قارار';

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
  String get codec => 'كودېك';

  @override
  String get videoBitrate => 'سىن بىت نىسبىتى';

  @override
  String get track => 'ئاۋاز يولى';

  @override
  String get channels => 'قاناللار';

  @override
  String get audioBitrate => 'ئاۋاز بىت نىسبىتى';

  @override
  String get sampleRate => 'ئۈلگە نىسبىتى';

  @override
  String get format => 'فورماتى';

  @override
  String get type => 'تىپ';

  @override
  String get external => 'سىرتقى';

  @override
  String get embedded => 'قىستۇرما';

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
    return '$protocol سېئانس خاتالىقى';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'كىتاب تەپسىلاتلىرى يۈكلىنەلمىدى: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'بۇ سۇپىدا EPUB نى كۆرسىتىش تېخىچە يوق.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'بۇ فورماتنى (.$extension) ئەپ ئىچىدە تېخى كۆرسەتكىلى بولمايدۇ.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'قىستۇرما ھۆججەتلەرنى بۇ سۇپىدا ئىشلەتكىلى بولمايدۇ.';

  @override
  String get couldNotOpenExternalViewer => 'سىرتقى كۆرگۈچنى ئاچالمىدى.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'ئەپ ئىچىدىكى ئوقۇغۇچ ئېچىلمىدى: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return '$label دا خەتكۈش ئاللىبۇرۇن ساقلانغان.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'خەتكۈش قوشۇلدى: $label';
  }

  @override
  String get noBookmarksYet =>
      'خەتكۈچ يوق.\nئورنىڭىزنى ساقلاش ئۈچۈن ئوقۇۋاتقاندا خەتكۈچ سىنبەلگىسىنى چېكىڭ.';

  @override
  String get noTableOfContentsAvailable => 'جەدۋەل يوق';

  @override
  String pageLabel(int number) {
    return '$number-بەت';
  }

  @override
  String get position => 'ئورنى';

  @override
  String get bookReader => 'كىتاب ئوقۇغۇچ';

  @override
  String formatExtension(String extension) {
    return 'فورماتى: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% ئوقۇلدى';
  }

  @override
  String get updating => 'يېڭىلاش ...';

  @override
  String get markUnread => 'ئوقۇلمىغان بەلگە';

  @override
  String get markAsRead => 'ئوقۇش دەپ بەلگە قويۇڭ';

  @override
  String get reloadReader => 'Reader Reader';

  @override
  String get noPagesFound => 'ھېچقانداق بەت تېپىلمىدى.';

  @override
  String get failedToDecodePageImage => 'بەت رەسىمىنى يېشىش مەغلۇب بولدى.';

  @override
  String resetZoom(String zoom) {
    return 'چوڭايتىشنى ئەسلىگە قايتۇرۇش (${zoom}x)';
  }

  @override
  String get singlePage => 'يەككە بەت';

  @override
  String get twoPageSpread => 'ئىككى بەتلىك تارقىلىش';

  @override
  String get addBookmark => 'خەتكۈچ قوشۇڭ';

  @override
  String get bookmarksEllipsis => 'خەتكۈچلەر ...';

  @override
  String get markedAsRead => 'ئوقۇشقا بەلگە قويۇلغان';

  @override
  String get markedAsUnread => 'ئوقۇلمىغان دەپ بەلگە قويۇلغان';

  @override
  String failedToUpdateReadState(String error) {
    return 'ئوقۇلغان ھالەتنى يېڭىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get themeSystem => 'تېما: سىستېما';

  @override
  String get themeLight => 'تېما: نۇر';

  @override
  String get themeDark => 'تېما: قاراڭغۇ';

  @override
  String get themeSepia => 'تېما: سېپىيە';

  @override
  String get invertColorsFixedLayout =>
      'رەڭلەرنى ئۆزگەرتىش (مۇقىم ئورۇنلاشتۇرۇش)';

  @override
  String get invertColorsPdf => 'رەڭلەرنى ئۆزگەرتىش (PDF)';

  @override
  String get preparingInAppReader => 'ئەپ ئوقۇغۇچ تەييارلاش ...';

  @override
  String get pdfDataNotAvailable => 'PDF سانلىق مەلۇماتلىرى يوق.';

  @override
  String get readerFallbackModeActive => 'ئوقۇرمەنلەرنىڭ چېكىنىش ھالىتى ئاكتىپ';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'بۇ سۇپا $extension ھۆججەتلىرى ئۈچۈن قىستۇرما پۈتۈك ماتورىنى قوللىمايدۇ.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'قوللايدىغان سۇپا نىشانىغا (ئاندىرويىد ، iOS ، macOS) غا ئالماشتۇرغاندىن كېيىن قايتا يۈكلىگۈچنى ئىشلىتىڭ.';

  @override
  String get openExternally => 'سىرتقا ئېچىڭ';

  @override
  String get noEpubChaptersFound => 'EPUB بابى تېپىلمىدى.';

  @override
  String get readerNotReady => 'ئوقۇرمەن تەييار ئەمەس.';

  @override
  String get seriesRecordings => 'تىياتىر خاتىرىلەنمىلىرى';

  @override
  String get now => 'ھازىر';

  @override
  String get sports => 'تەنھەرىكەت';

  @override
  String get news => 'خەۋەرلەر';

  @override
  String get kids => 'بالىلار';

  @override
  String get premiere => 'تۇنجى قويۇلۇش';

  @override
  String get guideTimeline => 'يېتەكچى ۋاقىت';

  @override
  String failedToLoadGuide(String error) {
    return 'پروگرامما جەدۋىلى يۈكلىنەلمىدى: $error';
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
  String get noChannelsFound => 'ھېچقانداق قانال تېپىلمىدى';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'بىۋاسىتە';

  @override
  String guideNextProgram(String time, String title) {
    return 'كېيىنكىسى: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes مىنۇت قالدى';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours سائەت قالدى';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours سائەت $minutes مىنۇت قالدى';
  }

  @override
  String get movie => 'كىنو';

  @override
  String get removedFromFavoriteChannels =>
      'ياقتۇرىدىغان قاناللاردىن چىقىرىۋېتىلدى';

  @override
  String get addedToFavoriteChannels => 'ياقتۇرىدىغان قاناللارغا قوشۇلدى';

  @override
  String get failedToUpdateFavoriteChannel =>
      'ياقتۇرىدىغان قانالنى يېڭىلاش مەغلۇب بولدى';

  @override
  String get unfavoriteChannel => 'ياقتۇرمايدىغان قانال';

  @override
  String get favoriteChannel => 'ياقتۇرىدىغان قانال';

  @override
  String get record => 'خاتىرىلەش';

  @override
  String get cancelRecordingAction => 'خاتىرىلەشنى بىكار قىلىش';

  @override
  String get programSetToRecord => 'پروگرامما خاتىرىلەشكە بەلگىلەندى';

  @override
  String get recordingCancelled => 'خاتىرىلەش بىكار قىلىندى';

  @override
  String get unableToCreateRecording => 'خاتىرىلەش قۇرغىلى بولمىدى';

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
  String get watch => 'كۆرۈش';

  @override
  String get close => 'تاقاش';

  @override
  String failedToPlayChannel(String name) {
    return '$name نى قويغىلى بولمىدى';
  }

  @override
  String get failedToLoadRecordings => 'خاتىرىلەرنى يۈكلىيەلمىدى';

  @override
  String get scheduledInNext24Hours =>
      'كېيىنكى 24 سائەت ئىچىدە ئورۇنلاشتۇرۇلغان';

  @override
  String get recentRecordings => 'يېقىنقى خاتىرىلەر';

  @override
  String get tvSeries => 'تېلېۋىزىيە تىياتىرلىرى';

  @override
  String get failedToLoadSchedule => 'ۋاقىت جەدۋىلىنى يۈكلىيەلمىدى';

  @override
  String get noScheduledRecordings => 'پىلانلانغان خاتىرىلەر يوق';

  @override
  String get cancelRecording => 'خاتىرىلەشنى ئەمەلدىن قالدۇرامسىز؟';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '«$name» نىڭ پىلانلانغان خاتىرىلىشى بىكار قىلىنسۇنمۇ؟';
  }

  @override
  String get no => 'ياق';

  @override
  String get yesCancel => 'ھەئە ، بىكار قىلىڭ';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'خاتىرىلەشنى ئەمەلدىن قالدۇرمىدى';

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
      'يۈرۈشلۈك خاتىرىلەرنى يۈكلىيەلمىدى';

  @override
  String get noSeriesRecordings => 'يۈرۈشلۈك خاتىرىلەر يوق';

  @override
  String get cancelSeriesRecording => 'يۈرۈشلۈك خاتىرىلەرنى ئەمەلدىن قالدۇرۇڭ';

  @override
  String get cancelSeriesRecordingQuestion =>
      'يۈرۈشلۈك خاتىرىلەرنى بىكار قىلامسىز؟';

  @override
  String stopRecordingName(String name) {
    return '«$name» نى خاتىرىلەش توختىتىلسۇنمۇ؟';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'يۈرۈشلۈك خاتىرىلەرنى ئەمەلدىن قالدۇرمىدى';

  @override
  String get searchThisLibrary => 'بۇ كۇتۇپخانىنى ئىزدەڭ ...';

  @override
  String get searchEllipsis => 'ئىزدەش ...';

  @override
  String noResultsForQuery(String query) {
    return '«$query» ئۈچۈن نەتىجە يوق';
  }

  @override
  String searchFailedError(String error) {
    return 'ئىزدەش مەغلۇپ بولدى: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'بايقاش ھېسابات تىپى';

  @override
  String get jellyfinAccount => 'مۇلازىمېتىر ھېساباتى';

  @override
  String get localAccount => 'يەرلىك';

  @override
  String get savedMedia => 'ساقلانغان مېدىيا';

  @override
  String get tvShows => 'TV Show';

  @override
  String get music => 'مۇزىكا';

  @override
  String get musicAlbums => 'مۇزىكا پىلاستىنكىسى';

  @override
  String get noMediaInFilter => 'بۇ سۈزگۈچتە ھېچقانداق مېدىيا يوق';

  @override
  String get noDownloadedMediaYet => 'تېخى چۈشۈرۈلگەن مېدىيا يوق';

  @override
  String get browseLibrary => 'كۈتۈپخانىنى كۆرۈڭ';

  @override
  String get deleteDownload => 'چۈشۈرۈشنى ئۆچۈرۈڭ';

  @override
  String removeItemAndFiles(String name) {
    return '«$name» ۋە ھۆججەتلىرى چىقىرىۋېتىلسۇنمۇ؟';
  }

  @override
  String tracksCount(int count) {
    return '$count ناخشا';
  }

  @override
  String get album => 'ئالبوم';

  @override
  String get playAlbum => 'پىلاستىنكا قويۇڭ';

  @override
  String failedToLoadAlbum(String error) {
    return 'ئالبوم يۈكلىنەلمىدى: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name ئۈچۈن چۈشۈرۈلگەن ناخشا تېپىلمىدى.';
  }

  @override
  String get season => 'پەسىل';

  @override
  String get errorLoadingEpisodes => 'بۆلەكلەرنى يۈكلەشتە خاتالىق';

  @override
  String get noDownloadedEpisodes => 'چۈشۈرۈلگەن قىسىم يوق';

  @override
  String get deleteEpisode => 'بۆلەكنى ئۆچۈرۈڭ';

  @override
  String removeName(String name) {
    return '«$name» چىقىرىۋېتىلسۇنمۇ؟';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes مىنۇت';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'S$season E$episode';
  }

  @override
  String episodeNumber(int number) {
    return '$number-بۆلۈم';
  }

  @override
  String get seriesNotFound => 'يۈرۈشلۈك تېپىلمىدى';

  @override
  String get errorLoadingSeries => 'يۈكلەش يۈرۈشلۈكلىرى';

  @override
  String get downloadedEpisodes => 'چۈشۈرۈلگەن بۆلەكلەر';

  @override
  String seasonNumber(int number) {
    return '$number-پەسىل';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'ئالاھىدە';

  @override
  String get deleteSeason => 'مەۋسۇمنى ئۆچۈرۈڭ';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$season دىكى بارلىق چۈشۈرۈلگەن بۆلۈملەر ئۆچۈرۈلسۇنمۇ؟';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بۆلۈم',
      one: '1 بۆلۈم',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'ساقلاش باشقۇرۇش';

  @override
  String get storageBreakdown => 'ساقلاش بوشلۇقى تەپسىلاتى';

  @override
  String get downloadedItems => 'چۈشۈرۈلگەن تۈرلەر';

  @override
  String get deleteAllDownloads => 'بارلىق چۈشۈرۈشلەرنى ئۆچۈرۈڭ';

  @override
  String get deleteAllDownloadsWarning =>
      'بۇ چۈشۈرۈلگەن بارلىق مېدىيا ھۆججەتلىرىنى ئۆچۈرۈۋېتىدۇ ، ئەمەلدىن قالدۇرغىلى بولمايدۇ.';

  @override
  String get deleteAll => 'ھەممىنى ئۆچۈرۈڭ';

  @override
  String get deleteSelected => 'تاللانغاننى ئۆچۈرۈڭ';

  @override
  String deleteSelectedCount(int count) {
    return '$count چۈشۈرۈلگەن تۈر ئۆچۈرۈلسۇنمۇ؟';
  }

  @override
  String get musicAndAudiobooks => 'مۇزىكا ۋە ئاۋازلىق كىتاب';

  @override
  String get images => 'سۈرەتلەر';

  @override
  String get database => 'ساندان';

  @override
  String ofStorageLimit(String limit) {
    return '$limit چېكىدىن';
  }

  @override
  String get settings => 'تەڭشەك';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'دەلىللەش';

  @override
  String get autoLoginServerManagement =>
      'ئاپتوماتىك كىرىش ، مۇلازىمېتىر باشقۇرۇش';

  @override
  String get pinCode => 'PIN كودى';

  @override
  String get setUpPinCodeProtection => 'PIN كود قوغداشنى تەڭشەڭ';

  @override
  String get parentalControls => 'ئاتا-ئانىلارنىڭ كونتروللۇقى';

  @override
  String get contentRatingRestrictions => 'مەزمۇن دەرىجىسىنى چەكلەش';

  @override
  String get bitRateResolutionBehavior => 'بىت نىسبىتى، ئېنىقلىق، ھەرىكەت';

  @override
  String get languageSizeAppearance => 'تىل ، چوڭ-كىچىكلىكى ، كۆرۈنۈشى';

  @override
  String get qualityStorage => 'سۈپەت ، ساقلاش';

  @override
  String get serverSyncAndPluginStatus =>
      'مۇلازىمېتىر ماسقەدەملەش ۋە قىستۇرما ھالىتى';

  @override
  String get mediaRequestIntegration => 'مېدىيا بىر گەۋدىلىشىشنى تەلەپ قىلىدۇ';

  @override
  String get switchServer => 'مۇلازىمېتىرنى ئالماشتۇرۇش';

  @override
  String get signOut => 'چېكىنىش';

  @override
  String get versionLicenses => 'نەشرى ، ئىجازەتنامە';

  @override
  String get account => 'ھېسابات';

  @override
  String get signInAndSecurity => 'كىرىش ۋە بىخەتەرلىك';

  @override
  String get administration => 'باشقۇرۇش';

  @override
  String get serverSettingsUsersLibraries =>
      'مۇلازىمېتىر تەڭشىكى ، ئىشلەتكۈچى ، كۈتۈپخانىلار';

  @override
  String get customization => 'خاسلاشتۇرۇش';

  @override
  String get themeAndLayout => 'تېما ۋە ئورۇنلاشتۇرۇش';

  @override
  String get videoAndSubtitles => 'سىن ۋە ئېكران خېتى';

  @override
  String get integrations => 'بىرىكتۈرۈش';

  @override
  String get pluginAndRequests => 'قىستۇرما ۋە تەلەپلەر';

  @override
  String get customizeAccountPlaybackInterface =>
      'ھېسابات ، قويۇش ۋە كۆرۈنمە يۈز ھەرىكىتىنى خاسلاشتۇرۇڭ';

  @override
  String optionsCount(int count) {
    return '$count تاللانما';
  }

  @override
  String get themeAndAppearance => 'تېما ۋە كۆرۈنۈش';

  @override
  String get focusBorderColor => 'فوكۇس چېگرا رەڭگى';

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
  String get watchedIndicators => 'كۆزىتىلگەن كۆرسەتكۈچ';

  @override
  String get always => 'ھەمىشە';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'كۆزىتىلمىگەننى يوشۇر';

  @override
  String get episodesOnly => 'بۆلۈملەرلا';

  @override
  String get never => 'ھەرگىز بولمايدۇ';

  @override
  String get focusExpansionAnimation => 'فوكۇس كېڭەيتىش كارتون فىلىمى';

  @override
  String get desktopUiScale => 'ئۈستەل يۈزى UI ئۆلچىمى';

  @override
  String get scaleFocusedCards =>
      'تارازا فوكۇسلانغان ياكى يانتۇ كارتا ۋە كاھىش';

  @override
  String get backgroundBackdrops => 'تەگلىك ئارقا كۆرۈنۈش';

  @override
  String get showBackdropImages =>
      'ئارقا كۆرۈنۈشتىكى رەسىملەرنى مەزمۇننىڭ ئارقىسىدا كۆرسىتىڭ';

  @override
  String get seriesThumbnails => 'Series Thumbnails';

  @override
  String get seriesThumbnailsDescription =>
      'پەقەت بۆلەكلەر: ھەر بىر قۇر رەسىم تىپىغا ماس كېلىدىغان يۈرۈشلۈك سەنئەت ئەسەرلىرىنى ئىشلىتىڭ';

  @override
  String get homeRowInfoOverlay => 'باش بەت ئۇچۇرى';

  @override
  String get showTitleMetadataOnHomeRows =>
      'ئائىلە قۇرلىرىنى كۆرگەندە ماۋزۇ ۋە مېتا سانلىق مەلۇماتنى كۆرسىتىڭ';

  @override
  String get clockDisplay => 'سائەت كۆرسىتىش';

  @override
  String get inMenus => 'تىزىملىكلەردە';

  @override
  String get inVideo => 'سىندا';

  @override
  String get seasonalEffects => 'پەسىل خاراكتېرلىك ئۈنۈم';

  @override
  String get seasonalEffectsDescription =>
      'كۆرۈنۈش ئۈنۈمى ۋە پەسىللىك بېزەكلەر';

  @override
  String get snow => 'قار';

  @override
  String get fireworks => 'پوجاڭزا';

  @override
  String get confetti => 'رەڭلىك قەغەزلەر';

  @override
  String get fallingLeaves => 'يىقىلىپ چۈشۈش';

  @override
  String get themeMusic => 'تېما مۇزىكىسى';

  @override
  String get playThemeMusicOnDetailPages =>
      'باشتېما مۇزىكىسىنى تەپسىلىي بەتلەردە قويۇڭ';

  @override
  String get themeMusicVolume => 'تېما مۇزىكا ھەجىمى';

  @override
  String get themeMusicSettingsSubtitle =>
      'تەپسىلات بەتلىرى، باش بەت قۇرلىرى ۋە ئاۋاز مىقدارى';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'ئائىلە قۇرلىرىدىكى تېما مۇزىكىسى';

  @override
  String get playWhenBrowsingHomeScreen => 'ئائىلە ئېكرانىنى كۆرگەندە ئويناڭ';

  @override
  String get loopThemeMusic => 'تېما مۇزىكىسىنى تەكرارلاش';

  @override
  String get loopThemeMusicSubtitle =>
      'بىر قېتىملا قويماي، ناخشىنى تەكرار قويىدۇ';

  @override
  String get detailsBackgroundBlur => 'تەپسىلاتى ئارقا كۆرۈنۈش';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'ئارقا كۆرۈنۈشنى كۆرۈش';

  @override
  String get maxStreamingBitrate => 'ئەڭ يۇقىرى ئېقىم بىت نىسبىتى';

  @override
  String get maxResolution => 'ئەڭ يۇقىرى ئېنىقلىق';

  @override
  String get playerZoomMode => 'قويغۇچ چوڭايتىش ھالىتى';

  @override
  String get settingsScrollWheelAction => 'مائۇس سىيرىش چاقى';

  @override
  String get settingsScrollWheelActionDescription =>
      'قويۇش جەريانىدا مائۇس چاقىنى سىن ئۈستىدە سىيرىغاندا نېمە بولىدىغانلىقىنى تاللاڭ.';

  @override
  String get scrollWheelActionOff => 'تاقاق';

  @override
  String get scrollWheelActionSeek => 'ئاتلاش (ئالدىغا / كەينىگە)';

  @override
  String get scrollWheelActionVolume => 'ئاۋاز مىقدارى';

  @override
  String get playerTooltipVolume => 'ئاۋاز مىقدارى';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'ئاپتوماتىك كېسىش';

  @override
  String get stretch => 'سوزۇش';

  @override
  String get refreshRateSwitching => 'باھا ئالماشتۇرۇشنى يېڭىلاش';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'تېلېۋىزوردىكى كۆلەم';

  @override
  String get scaleOnDevice => 'ئۈسكۈنىدىكى كۆلەم';

  @override
  String get trickPlay => 'Trick Play';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'ئىزدىگەندە ئالدىن كۆرۈش كىچىك كۆرۈنۈشىنى كۆرسىتىڭ';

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
  String get showDescriptionOnPause => 'توختاپ قېلىشنى چۈشەندۈرۈڭ';

  @override
  String get dimVideoShowOverview =>
      'توختاپ قالغاندا سىننى كۆرسىتىش ۋە ئومۇمىي تېكىستنى كۆرسىتىش';

  @override
  String get osdLockButton => 'OSD قۇلۇپلاش كۇنۇپكىسى';

  @override
  String get osdLockButtonDescription =>
      'ئۇزۇن ۋاقىت بېسىلغۇچە چەكمە كىرگۈزۈشنى چەكلەيدىغان قۇلۇپ كۇنۇپكىسىنى كۆرسىتىڭ';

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
  String get audioBehavior => 'ئاۋاز ھەرىكىتى';

  @override
  String get directStream => 'بىۋاسىتە ئېقىم';

  @override
  String get downmixToStereo => 'ستېرېئوغا تۆۋەنلىتىش';

  @override
  String get defaultAudioLanguage => 'كۆڭۈلدىكى ئاۋاز تىلى';

  @override
  String get fallbackAudioLanguage => 'زاپاس ئاۋاز تىلى';

  @override
  String get preferDefaultAudioTrack => 'سۈكۈتتىكى ئاۋاز يولىنى ئالدىن تاللاش';

  @override
  String get preferDefaultAudioTrackDescription =>
      'يەرلىكلەشتۈرۈلگەن دۇبلياژدىن كۆرە ئەسلى ئاۋاز يولىنى ئالدىن تاللايدۇ.';

  @override
  String get preferAudioDescription =>
      'ئاۋازلىق چۈشەندۈرۈش يوللىرىنى ئالدىن تاللاش';

  @override
  String get preferAudioDescriptionDescription =>
      'نورمال يوللاردىن كۆرە ئاۋازلىق چۈشەندۈرۈش يوللىرىنى ئالدىن تاللايدۇ.';

  @override
  String get transcodingAudio => 'كود ئۆزگەرتىش (ئاۋاز)';

  @override
  String get directStreamRemux => 'بىۋاسىتە ئېقىم (Remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'كود ئۆزگەرتىش (بىت نىسبىتى ياكى ئېنىقلىق)';

  @override
  String get transcodingVideoAndAudio => 'كود ئۆزگەرتىش (سىن ۋە ئاۋاز)';

  @override
  String get transcodingVideo => 'كود ئۆزگەرتىش (سىن)';

  @override
  String get autoServerDefault => 'ئاپتوماتىك (مۇلازىمېتىر سۈكۈتتىكى)';

  @override
  String get english => 'ئىنگىلىزچە';

  @override
  String get spanish => 'ئىسپانچە';

  @override
  String get french => 'فىرانسۇزچە';

  @override
  String get german => 'گېرمانچە';

  @override
  String get italian => 'ئىتالىيانچە';

  @override
  String get portuguese => 'پورتۇگال تىلى';

  @override
  String get japanese => 'ياپون';

  @override
  String get korean => 'كورېيە';

  @override
  String get chinese => 'خەنزۇچە';

  @override
  String get russian => 'رۇسچە';

  @override
  String get arabic => 'ئەرەبچە';

  @override
  String get hindi => 'ھىندىچە';

  @override
  String get dutch => 'گوللاندىيە';

  @override
  String get swedish => 'شىۋىتسىيە';

  @override
  String get norwegian => 'نورۋېگچە';

  @override
  String get danish => 'دانىيەچە';

  @override
  String get finnish => 'فىنلاندىيە';

  @override
  String get polish => 'پولشا';

  @override
  String get ac3Passthrough => 'AC3 بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get dtsPassthrough => 'DTS بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get trueHdSupport => 'TrueHD قوللاش';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS ئاۋاز پەقەت AVR غا; قوبۇللىغۇچنى قوللاش ۋە DTS مەنبە يولىنى تەلەپ قىلىدۇ';

  @override
  String get settingsAudioFallbackCodec => 'زاپاس ئاۋاز كودېكى';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'مەنبە ئېقىمنى بىۋاسىتە قويغىلى ياكى بىۋاسىتە ئۆتكۈزگىلى بولمىغاندا، كۆپ قاناللىق ئاۋازنى كود ئۆزگەرتىدىغان نىشان فورماتنى تاللاڭ.';

  @override
  String get settingsAudioFallbackCodecAuto => 'ئاپتوماتىك تونۇش\n(تەۋسىيە)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(سۈكۈتتىكى)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(پەقەت ستېرېئو)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(ئۈنۈملۈك)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(يوقىتىشسىز)';

  @override
  String get settingsMaxAudioChannels => 'ئەڭ كۆپ ئاۋاز قاناللىرى';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Configure the maximum channels of your audio setup. Anything with more channels is mixed down or converted to fit.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'ئاپتوماتىك تونۇش\n(قاتتىق دېتال سۈكۈتتىكىسى)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 مونو';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 ستېرېئو';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 ئورام ئاۋاز';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 تۆت قاناللىق';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 ئورام ئاۋاز';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 ئورام ئاۋاز';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 ئورام ئاۋاز';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 ئورام ئاۋاز';

  @override
  String get settingsAudioPassthroughAdvanced => 'بىۋاسىتە ئۆتكۈزۈش (ئالىي)';

  @override
  String get settingsAudioCodecPassthrough => 'كودېك بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'پەقەت AVR ياكى HDMI ئۈسكۈنىڭىز قوللايدىغان فورماتلارنىلا قوزغىتىڭ.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS يادرو بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA بىۋاسىتە ئۆتكۈزۈش';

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
  String get settingsAudioTrueHdPassthrough => 'TrueHD بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get settingsDetectedAudioCapabilities => 'تونۇلغان ئاۋاز ئىقتىدارلىرى';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'ئىجرا ۋاقتى ئىقتىدار كۆرۈنۈشى تېخى يوق.';

  @override
  String get settingsAudioRouteLabel => 'يۆنىلىش';

  @override
  String get settingsAudioDecodeLabel => 'كودسىزلاش';

  @override
  String get settingsAudioPassthroughLabel => 'بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get settingsAudioHdRoute => 'HD ئاۋاز يۆنىلىشى';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'ياڭراتقۇ';

  @override
  String get settingsAudioRouteHeadphones => 'تىڭشىغۇچ';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count قانال PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'دىئاگنوز';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'سىن دەرىجىسى';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'سىن دائىرىسى';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'ئېكران خېتى كودېكى';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'رۇخسەت قىلىنغان ئاۋاز كودېكلىرى';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'HLS MPEG-TS ئاۋاز كودېكلىرى';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'HLS fMP4 ئاۋاز كودېكلىرى';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'audio-spdif بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute =>
      'ئاكتىپ ئاۋاز يۆنىلىشى';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'يۆنىلىشنىڭ HD ئاۋاز قوللىشى';

  @override
  String get nightMode => 'كېچە ھالىتى';

  @override
  String get compressDynamicRange => 'ھەرىكەتچان دائىرىنى پىرىسلاش';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'ئىلغار mpv';

  @override
  String get enableCustomMpvConf => 'Custom mpv.conf نى قوزغىتىڭ';

  @override
  String get applyMpvConfBeforePlayback =>
      'قويۇش باشلىنىشتىن بۇرۇن ئىشلەتكۈچى بەلگىلىگەن mpv.conf نى ئىشلىتىڭ';

  @override
  String get unsafeAdvancedMpvOptions => 'بىخەتەر ئىلغار mpv تاللانمىلىرى';

  @override
  String get unsafeMpvOptionsDescription =>
      'تېخىمۇ كەڭ بولغان mpv تاللانمىلىرىغا يول قويۇڭ. ئويناش ھەرىكىتىنى بۇزۇشى مۇمكىن.';

  @override
  String get hardwareDecoding => 'قاتتىق دېتال يېشىش';

  @override
  String get hardwareDecodingSubtitle =>
      'ئىقتىدارنى ئۆستۈرۈشى مۇمكىن ، ئەمما بەزى ئۈسكۈنىلەردە قويۇش مەسىلىسى كېلىپ چىقىشى مۇمكىن.';

  @override
  String get nextUpAndQueuing => 'كېيىنكى Up & ئۆچرەت';

  @override
  String get nextUpDisplay => 'كېيىنكىسى كۆرسىتىلىشى';

  @override
  String get extended => 'كېڭەيتىلگەن';

  @override
  String get minimal => 'ئاددىي';

  @override
  String get nextUpTimeout => 'كېيىنكىسى ۋاقىت چېكى';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'مېدىيا ئۆچرەت';

  @override
  String get autoQueueNextEpisodes => 'كېيىنكى بۆلەكلەر ئاپتوماتىك ئۆچرەت';

  @override
  String get stillWatchingPrompt => 'يەنىلا كۆزىتىۋاتىدۇ';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes بۆلۈم / $hours سائەتتىن كېيىن';
  }

  @override
  String get resumeAndSkip => 'ئەسلىگە كەلتۈرۈش ۋە ئاتلاش';

  @override
  String get resumeRewind => 'ئەسلىگە كەلتۈرۈش';

  @override
  String get unpauseRewind => 'Rewind نى توختىتىڭ';

  @override
  String get fiveSeconds => '5 سېكۇنت';

  @override
  String get tenSeconds => '10 سېكۇنت';

  @override
  String get fifteenSeconds => '15 سېكۇنت';

  @override
  String get thirtySeconds => '30 سېكۇنت';

  @override
  String get skipBackLength => 'كەينىگە قايتىش';

  @override
  String get skipForwardLength => 'ئالغا ئىلگىرىلەش ئۇزۇنلۇقىدىن ئاتلاڭ';

  @override
  String get customMpvConfPath => 'خاسلاشتۇرۇلغان mpv.conf يولى';

  @override
  String get notSetMpvConf =>
      'تەڭشەلمىدى. Moon TV ئەپ / سانلىق مەلۇمات قىسقۇچتا سۈكۈتتىكى mpv.conf نى سىنايدۇ.';

  @override
  String get selectMpvConf => 'mpv.conf نى تاللاڭ';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'ئۇسلۇب تەڭشىكى (چوڭ-كىچىكلىكى ، رەڭگى ، offset) تېكىستنى ئاساس قىلغان تارماق مەزمۇنلارغا ئىشلىتىلىدۇ (SRT, VTT, TTML). «ASS / SSA Direct Play» ئېتىۋېتىلمىسە ، ASS / SSA تارماق تېمىسى ئۆزىگە قىستۇرۇلغان ئۇسلۇبنى ئىشلىتىدۇ. Bitmap subtitles (PGS, DVB, VobSub) نى ئەسلىگە كەلتۈرگىلى بولمايدۇ.';

  @override
  String get defaultSubtitleLanguage => 'سۈكۈتتىكى تېما تىلى';

  @override
  String get defaultToNoSubtitles => 'سۈكۈتتىكى مەزمۇن يوق';

  @override
  String get turnOffSubtitlesByDefault => 'سۈكۈتتىكى مەزمۇنلارنى ئېتىۋېتىڭ';

  @override
  String get subtitleSize => 'ئېكران خېتى چوڭلۇقى';

  @override
  String get textFillColor => 'تېكىست تولدۇرۇش رەڭگى';

  @override
  String get backgroundColor => 'تەگلىك رەڭگى';

  @override
  String get textStrokeColor => 'خەت گىرۋەك رەڭگى';

  @override
  String get subtitleCustomization => 'ئېكران خېتىنى خاسلاشتۇرۇش';

  @override
  String get subtitleCustomizationDescription => 'تارماق كۆرۈنۈشنى خاسلاشتۇرۇڭ';

  @override
  String get subtitleMode => 'ئېكران خېتى ھالىتى';

  @override
  String get subtitleModeFlagged => 'بەلگىلەنگەن';

  @override
  String get subtitleModeAlways => 'ھەمىشە';

  @override
  String get subtitleModeForeign => 'چەت تىلى';

  @override
  String get subtitleModeForced => 'مەجبۇرىي';

  @override
  String get subtitleModeFlaggedDescription =>
      'مېدىيا ھۆججىتىنىڭ مېتا ئۇچۇرىدا «سۈكۈتتىكى» ياكى «مەجبۇرىي» دەپ بەلگىلەنگەن يوللارنى قويىدۇ.';

  @override
  String get subtitleModeAlwaysDescription =>
      'سىن ھەر قېتىم باشلانغاندا ئېكران خېتىنى ئۆزلۈكىدىن يۈكلەپ كۆرسىتىدۇ.';

  @override
  String get subtitleModeForeignDescription =>
      'سۈكۈتتىكى ئاۋاز يولى چەت تىلىدا بولسا، ئېكران خېتىنى ئۆزلۈكىدىن ئاچىدۇ.';

  @override
  String get subtitleModeForcedDescription =>
      'پەقەت مەجبۇرىي مېتا بەلگىسى قويۇلغان ئېكران خەتلىرىنىلا يۈكلەيدۇ.';

  @override
  String get subtitleModeNoneDescription =>
      'ئېكران خېتىنى ئۆزلۈكىدىن يۈكلەشنى پۈتۈنلەي تاقايدۇ.';

  @override
  String get fallbackSubtitleLanguage => 'زاپاس ئېكران خېتى تىلى';

  @override
  String get subtitleStream => 'ئېكران خېتى ئېقىمى';

  @override
  String get subtitlePreviewText =>
      'تېز قوڭۇر تۈلكە ھورۇن ئىتنىڭ ئۈستىگە سەكرىدى';

  @override
  String get verticalOffset => 'تىك يۆنىلىشتىكى ئېغىش';

  @override
  String get pgsDirectPlay => 'PGS بىۋاسىتە قويۇش';

  @override
  String get directPlayPgsSubtitles => 'بىۋاسىتە PGS تارماق تېمىسى';

  @override
  String get assSsaDirectPlay => 'ASS / SSA Direct Play';

  @override
  String get directPlayAssSsaSubtitles =>
      'بىۋاسىتە ئويناش ASS / SSA تارماق تېما';

  @override
  String get white => 'ئاق';

  @override
  String get black => 'قارا';

  @override
  String get yellow => 'سېرىق';

  @override
  String get green => 'يېشىل';

  @override
  String get cyan => 'يېشىل كۆك';

  @override
  String get red => 'قىزىل';

  @override
  String get transparent => 'سۈزۈك';

  @override
  String get semiTransparentBlack => 'يېرىم سۈزۈك قارا';

  @override
  String get global => 'ئومۇمىي';

  @override
  String get desktop => 'ئۈستەل يۈزى';

  @override
  String get mobile => 'كۆچمە';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile ئارخىپىنىڭ تەڭشەكلىرى يۈكلەندى.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile ئارخىپىنىڭ تەڭشەكلىرىنى يۈكلەش مەغلۇپ بولدى.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'يەرلىك تەڭشەكلەر $profile ئارخىپىغا ماسقەدەملەندى.';
  }

  @override
  String get customizationProfile => 'خاسلاشتۇرۇش ئارخىپى';

  @override
  String get customizationProfileDescription =>
      'يۈكلەش ، تەھرىرلەش ۋە ماسقەدەملەش ئۈچۈن ئارخىپنى تاللاڭ. ئۈسكۈنىنىڭ ئارخىپى ئۇنى بېسىپ قويمىسىلا يەرشارى ھەممە يەردە قوللىنىلىدۇ. يېشىل چېكىت نۆۋەتتىكى ئۈسكۈنىنىڭ ئارخىپىنى كۆرسىتىدۇ.';

  @override
  String get loadProfile => 'ئارخىپنى يۈكلەڭ';

  @override
  String get syncing => 'ماسقەدەملەش ...';

  @override
  String get syncToProfile => 'ئارخىپقا ماسقەدەملەش';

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
  String get profileSyncHidden => 'ئارخىپ ماسقەدەملەش يوشۇرۇنغان';

  @override
  String get enablePluginSyncDescription =>
      'قىستۇرما تەڭشەكلىرىدە مۇلازىمېتىر قىستۇرما ماسقەدەملەشنى قوزغىتىپ ، بۇ يەردىكى ئارخىپ كونتروللىرىنى كۆرسىتىدۇ.';

  @override
  String get quality => 'سۈپەت';

  @override
  String get defaultDownloadQuality => 'سۈكۈتتىكى چۈشۈرۈش سۈپىتى';

  @override
  String get network => 'تور';

  @override
  String get wifiOnlyDownloads => 'پەقەت WiFi نىلا چۈشۈرۈش';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'چۈشۈرۈشلەرنى مۇلازىمېتىردا كۆرسىتىش';

  @override
  String get reportDownloadsActivitySubtitle =>
      'مۇلازىمېتىر باشقۇرغۇچىسىنىڭ كود ئۆزگەرتىلگەن چۈشۈرۈشلىرىڭىزنى باشقۇرۇش تاختىسىدا كۆرۈشىگە يول قويىدۇ';

  @override
  String get onlyDownloadOnWifi => 'پەقەت WiFi غا ئۇلانغاندىلا چۈشۈرۈڭ';

  @override
  String get storage => 'ساقلاش';

  @override
  String get storageUsed => 'ساقلاش بوشلۇقى ئىشلىتىلىدۇ';

  @override
  String get manage => 'باشقۇرۇش';

  @override
  String get calculating => 'ھېسابلاش ...';

  @override
  String get downloadLocation => 'ئورنى چۈشۈرۈڭ';

  @override
  String get defaultLabel => 'سۈكۈتتىكى';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'چۈشۈرۈش قىسقۇچىغا ساقلاڭ';

  @override
  String get downloadsVisibleToOtherApps =>
      'چۈشۈرۈش / Moon TV - باشقا ئەپلەرگە كۆرۈنىدۇ';

  @override
  String get dangerZone => 'خەتەر رايونى';

  @override
  String get clearAllDownloads => 'بارلىق چۈشۈرۈشلەرنى تازىلاڭ';

  @override
  String get original => 'ئەسلى';

  @override
  String get changeDownloadLocation => 'چۈشۈرۈش ئورنىنى ئۆزگەرتىش';

  @override
  String get changeDownloadLocationDescription =>
      'يېڭى چۈشۈرۈشلەر تاللانغان ھۆججەت قىسقۇچقا ساقلىنىدۇ. ھازىر بار بولغان چۈشۈرۈشلەر ھازىرقى ئورنىدا ساقلىنىدۇ ، ساقلاش تەڭشىكىدىن باشقۇرغىلى بولىدۇ.';

  @override
  String get confirm => 'جەزملەشتۈرۈڭ';

  @override
  String get cannotWriteToFolder =>
      'تاللانغان قىسقۇچقا يازغىلى بولمايدۇ. باشقا ئورۇننى تاللاڭ ياكى ساقلاش ئىجازەتنامىسى بېرىڭ.';

  @override
  String get saveToDownloadsFolderQuestion => 'چۈشۈرۈش قىسقۇچىغا ساقلامسىز؟';

  @override
  String get saveToDownloadsFolderDescription =>
      'چۈشۈرۈلگەن مېدىيا ئۈسكۈنىڭىزدىكى چۈشۈرۈش / Moon TV غا ساقلىنىدۇ. بۇ ھۆججەتلەر سىزنىڭ رەسىم ئامبىرىڭىز ياكى مۇزىكا قويغۇچ قاتارلىق باشقا ئەپلەرگە كۆرۈنىدۇ.\n\nھازىر بار بولغان چۈشۈرۈشلەر ھازىرقى ئورنىدا قالىدۇ.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'قوزغىتىش';

  @override
  String get clearAllDownloadsWarning =>
      'بۇ چۈشۈرۈلگەن بارلىق مېدىيانى ئۆچۈرۈۋېتىدۇ ، ئەمەلدىن قالدۇرغىلى بولمايدۇ.';

  @override
  String get clearAll => 'ھەممىنى تازىلاش';

  @override
  String get navigationStyle => 'يول باشلاش ئۇسلۇبى';

  @override
  String get topBar => 'ئۈستى بالداق';

  @override
  String get leftSidebar => 'سول تەرەپ يانبالدىقى';

  @override
  String get showShuffleButton => 'Shuffle كۇنۇپكىسىنى كۆرسەت';

  @override
  String get showGenresButton => 'ژانىر كۇنۇپكىسىنى كۆرسەت';

  @override
  String get showFavoritesButton => 'ياقتۇرىدىغان كۇنۇپكىنى كۆرسەت';

  @override
  String get showLibrariesInToolbar => 'قورالبالدىقىدا كۈتۈپخانىلارنى كۆرسەت';

  @override
  String get navbarAlwaysExpanded =>
      'يولباشچى بالداق خەتلىرىنى ھەمىشە كۆرسىتىش';

  @override
  String get showSeerrButton => 'بايقاش كۇنۇپكىسىنى كۆرسىتىش';

  @override
  String get navbarOpacity => 'يولباشچى بالداق تۇتۇقلۇقى';

  @override
  String get navbarColor => 'Navbar رەڭ';

  @override
  String get gray => 'كۈلرەڭ';

  @override
  String get darkBlue => 'قېنىق كۆك';

  @override
  String get purple => 'بىنەپشە';

  @override
  String get teal => 'كۆكۈش يېشىل';

  @override
  String get navy => 'دېڭىز ئارمىيىسى';

  @override
  String get charcoal => 'كۆمۈر';

  @override
  String get brown => 'قوڭۇر';

  @override
  String get darkRed => 'قېنىق قىزىل';

  @override
  String get darkGreen => 'قېنىق يېشىل';

  @override
  String get slate => 'تاش كۈلرەڭ';

  @override
  String get indigo => 'كۆك بىنەپشە';

  @override
  String get libraryDisplay => 'كۈتۈپخانا كۆرسىتىش';

  @override
  String get posterSize => 'ئېلان چوڭلۇقى';

  @override
  String get extraLarge => 'قوشۇمچە چوڭ';

  @override
  String get imageType => 'رەسىم تىپى';

  @override
  String get posterLabel => 'پوستېر';

  @override
  String get thumbnailLabel => 'كىچىك كۆرۈنۈش';

  @override
  String get bannerLabel => 'بايراق';

  @override
  String get overridePerLibrarySettings =>
      'كۈتۈپخانىنىڭ تەڭشەكلىرىنى قاپلىۋېتىڭ';

  @override
  String get applyImageTypeToAllLibraries =>
      'رەسىم ئامبىرىنى بارلىق كۈتۈپخانىلارغا ئىشلىتىڭ';

  @override
  String get multiServerLibraries => 'كۆپ مۇلازىمېتىر كۈتۈپخانىلىرى';

  @override
  String get showLibrariesFromAllServers =>
      'بارلىق ئۇلانغان مۇلازىمېتىرلاردىكى كۈتۈپخانىلارنى كۆرسەت';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'ھۆججەت قىسقۇچنى قوزغىتىش';

  @override
  String get showFolderBrowsingOption =>
      'ھۆججەت قىسقۇچنى كۆرۈش تاللانمىسىنى كۆرسەت';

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
  String get groupItemsIntoCollections => 'تۈرلەرنى توپلاملارغا گۇرۇپپىلاش';

  @override
  String get hideCollectionAssociatedItems =>
      'ئامبارلارنى كۆرگەندە توپلامغا تەۋە تۈرلەرنى يوشۇرىدۇ';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'ئامبار گۇرۇپپىلاش ئەسكەرتىشى';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'بۇ تەڭشەكنى ئىشلىتىش ئۈچۈن، مۇلازىمېتىردىكى ئامبارنىڭ كۆرسىتىش تەڭشەكلىرىدە «كىنولارنى توپلاملارغا گۇرۇپپىلاش» ۋە/ياكى «تىياتىرلارنى توپلاملارغا گۇرۇپپىلاش» تاللانمىلىرىنىڭ قوزغىتىلغانلىقىنى جەزملەڭ.';

  @override
  String get libraryVisibility => 'كۈتۈپخانىنىڭ كۆرۈنۈشچانلىقى';

  @override
  String get libraryVisibilityDescription =>
      'ھەر بىر كۈتۈپخانىنىڭ باش بېتىنىڭ كۆرۈنۈشىنى توغرىلاڭ. ئۆزگەرتىشنىڭ كۈچكە ئىگە بولۇشى ئۈچۈن Moon TV نى قايتا قوزغىتىڭ.';

  @override
  String get showInNavigation => 'يول باشلاش';

  @override
  String get showInLatestMedia => 'ئەڭ يېڭى تاراتقۇلاردا كۆرسىتىڭ';

  @override
  String get sourceLibraries => 'مەنبە كۈتۈپخانىلار';

  @override
  String get unknown => 'نامەلۇم';

  @override
  String get sourceCollections => 'مەنبە توپلىمى';

  @override
  String get excludedGenres => 'چىقىرىۋېتىلگەن ژانىرلار';

  @override
  String get selectAll => 'ھەممىنى تاللاڭ';

  @override
  String itemsSelected(int count) {
    return '$count تاللاندى';
  }

  @override
  String get mediaBar => 'مېدىيا بالدىقى';

  @override
  String get mediaSources => 'Media Source';

  @override
  String get behavior => 'ھەرىكەت';

  @override
  String get seconds => 'سېكۇنت';

  @override
  String get localPreviews => 'يەرلىك ئالدىن كۆرۈش';

  @override
  String get localPreviewsDescription =>
      'يوللانما ، مېدىيا ۋە ئاۋازلىق ئالدىن كۆرۈشنى سەپلەڭ.';

  @override
  String get mediaBarMode => 'مېدىيا بالدىقى ئۇسلۇبى';

  @override
  String get mediaBarModeDescription =>
      'Moonfin ، MakD نى تاللاڭ ياكى مېدىيا بالدىقىنى ئېتىۋېتىڭ';

  @override
  String get mediaBarModeMoonfin => 'كلاسسىك';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'تاقاق';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Media Bar نى قوزغىتىڭ';

  @override
  String get showFeaturedContentSlideshow =>
      'ئۆيدە ئالاھىدە مەزمۇن تام تەسۋىرىنى كۆرسىتىڭ';

  @override
  String get contentType => 'مەزمۇن تىپى';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'كىنو ۋە تېلېۋىزىيە پروگراممىلىرى';

  @override
  String get moviesOnly => 'پەقەت كىنو';

  @override
  String get tvShowsOnly => 'پەقەت تېلېۋىزىيە پروگراممىلىرى';

  @override
  String get itemCount => 'تۈر سانى';

  @override
  String get noneSelected => 'ھېچقايسىسى تاللانمىدى';

  @override
  String get noneExcluded => 'ھېچكىم چىقىرىۋېتىلمىدى';

  @override
  String get autoAdvance => 'ئاپتوماتىك ئىلگىرىلەش';

  @override
  String get autoAdvanceSlides =>
      'كېيىنكى تام تەسۋىرگە ئاپتوماتىك ئىلگىرىلەيدۇ';

  @override
  String get autoAdvanceInterval => 'ئاپتوماتىك ئىلگىرىلەش ئارىلىقى';

  @override
  String get trailerPreview => 'ئالدىن كۆرسىتىلمە قويۇش';

  @override
  String get autoPlayTrailers =>
      'مېدىيا ستونىدا 3 سېكۇنتتىن كېيىن ئاپتوماتىك ئويناش';

  @override
  String get trailerAudio => 'ئالدىن كۆرسىتىلمە ئاۋازى';

  @override
  String get enableTrailerAudio =>
      'مېدىيا بالداقتىكى ئالدىن كۆرسىتىلمىلەرنىڭ ئاۋازىنى قوزغىتىدۇ';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'بۆلۈمنى ئالدىن كۆرۈش';

  @override
  String get mediaPreview => 'مېدىيا ئالدىن كورۇش';

  @override
  String get episodePreviewDescription =>
      'فوكۇسلانغان ، يانتۇ ياكى ئۇزۇن بېسىلغان كارتىلاردا 30 سېكۇنتلۇق ئالدىن كۆرۈشنى ئويناڭ';

  @override
  String get mediaPreviewDescription =>
      'فوكۇسلانغان ، يانتۇ ياكى ئۇزۇن بېسىلغان كارتىلاردا 30 سېكۇنتلۇق ئالدىن كۆرۈشنى ئويناڭ';

  @override
  String get previewAudio => 'ئالدىن كۆرۈش';

  @override
  String get enablePreviewAudio =>
      'يوللانما ۋە بۆلەكلەرنى ئالدىن كۆرۈش ئۈچۈن ئاۋاز قوزغىتىڭ';

  @override
  String get latestMedia => 'ئەڭ يېڭى مېدىيا';

  @override
  String get recentlyReleased => 'يېقىندا ئېلان قىلىندى';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'مېنىڭ مېدىيا';

  @override
  String get myMediaSmall => 'مېنىڭ مېدىيا (كىچىك)';

  @override
  String get continueWatching => 'داۋاملىق كۆزىتىڭ';

  @override
  String get resumeAudio => 'ئاۋازنى ئەسلىگە كەلتۈرۈش';

  @override
  String get resumeBooks => 'كىتابلارنى ئەسلىگە كەلتۈرۈش';

  @override
  String get activeRecordings => 'ئاكتىپ خاتىرىلەر';

  @override
  String get nextUp => 'كېيىنكىسى';

  @override
  String get playlists => 'قويۇش تىزىملىكى';

  @override
  String get liveTV => 'بىۋاسىتە تېلېۋىزىيە';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'ئائىلە بۆلەكلىرى';

  @override
  String get resetToDefaults => 'سۈكۈتتىكى ھالەتكە قايتىڭ';

  @override
  String get homeRowPosterSize => 'باش بەت قۇرى پوستېر چوڭلۇقى';

  @override
  String get perRowImageTypeSelection => 'ھەر بىر قۇر رەسىم تىپى تاللاش';

  @override
  String get configureImageTypeForEachRow =>
      'ھەر بىر قوزغىتىلغان ئائىلە قۇرنىڭ رەسىم تىپىنى سەپلەڭ';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'بىرلەشتۈرۈش داۋاملىق كۆزىتىش ۋە كېيىنكى باسقۇچ';

  @override
  String get combineBothRows => 'ھەر ئىككى قۇرنى بىر ئۆي بۆلىكىگە بىرلەشتۈرۈڭ';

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
  String get fullScreenRows => 'كېڭەيتىلگەن باش بەت قۇرلىرى';

  @override
  String get fullScreenRowsDescription =>
      'ھەر ئېكرانغا باش بەت قۇرىنى 1 قۇر بىلەن چەكلەيدۇ';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'ھەر بىر قۇر رەسىم تىپى';

  @override
  String get perRowSettings => 'ھەر بىر قۇر تەڭشىكى';

  @override
  String get autoLogin => 'ئاپتوماتىك كىرىش';

  @override
  String get lastUser => 'ئاخىرقى ئىشلەتكۈچى';

  @override
  String get currentUser => 'نۆۋەتتىكى ئىشلەتكۈچى';

  @override
  String get alwaysAuthenticate => 'ھەمىشە دەلىللەش';

  @override
  String get requirePasswordWithToken =>
      'ساقلانغان بەلگە بىلەنمۇ پارول تەلەپ قىلىڭ';

  @override
  String get confirmExit => 'چېكىنىشنى جەزملەشتۈرۈڭ';

  @override
  String get showConfirmationBeforeExiting =>
      'چىقىشتىن بۇرۇن جەزملەشتۈرۈشنى كۆرسىتىڭ';

  @override
  String get blockContentWithRatings => 'تۆۋەندىكى باھا بىلەن مەزمۇننى چەكلەڭ:';

  @override
  String get noContentRatingsFound =>
      'بۇ مۇلازىمېتىردا ھېچقانداق مەزمۇن دەرىجىسى تېپىلمىدى.';

  @override
  String get couldNotLoadServerRatings =>
      'مۇلازىمېتىر دەرىجىسىنى يۈكلىيەلمىدى. پەقەت ساقلانغان باھانىلا كۆرسىتىش.';

  @override
  String get couldNotRefreshRatings =>
      'مۇلازىمېتىرنىڭ باھاسىنى يېڭىلىيالمىدى. ساقلانغان باھانى كۆرسىتىش.';

  @override
  String get enablePinCode => 'PIN كودىنى قوزغىتىڭ';

  @override
  String get requirePinToAccess => 'ھېساباتىڭىزغا كىرىش ئۈچۈن PIN تەلەپ قىلىڭ';

  @override
  String get changePin => 'PIN نى ئۆزگەرتىڭ';

  @override
  String get setNewPinCode => 'يېڭى PIN كودى بەلگىلەڭ';

  @override
  String get removePin => 'PIN نى ئۆچۈرۈڭ';

  @override
  String get removePinProtection => 'PIN كود قوغداشنى ئۆچۈرۈڭ';

  @override
  String get screensaver => 'ئېكران ئېكرانى';

  @override
  String get inAppScreensaver => 'App-Screenaver';

  @override
  String get enableBuiltInScreensaver => 'قاچىلانغان ئېكراننى قوزغىتىڭ';

  @override
  String get mode => 'ھالەت';

  @override
  String get libraryArt => 'كۈتۈپخانا سەنئىتى';

  @override
  String get logo => 'لوگو';

  @override
  String get clock => 'سائەت';

  @override
  String get timeout => 'ۋاقىت';

  @override
  String minutesShort(int minutes) {
    return '$minutes مىنۇت';
  }

  @override
  String get dimmingLevel => 'غۇۋالاشتۇرۇش دەرىجىسى';

  @override
  String get maxAgeRating => 'ئەڭ يۇقىرى ياش چەكلىمىسى';

  @override
  String get any => 'ھەر قانداق';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'ياش دەرىجىسىنى تەلەپ قىلىڭ';

  @override
  String get onlyShowRatedContent => 'پەقەت باھالانغان مەزمۇننىلا كۆرسىتىدۇ';

  @override
  String get showClock => 'سائەتنى كۆرسىتىش';

  @override
  String get displayClockDuringScreensaver =>
      'ئېكران ئېكرانىدا سائەتنى كۆرسىتىش';

  @override
  String get clockModeStatic => 'مۇقىم';

  @override
  String get clockModeBouncing => 'سەكرەيدىغان';

  @override
  String get rottenTomatoesCritics => 'چىرىگەن پەمىدۇر (تەنقىدچىلەر)';

  @override
  String get rottenTomatoesAudience => 'چىرىگەن پەمىدۇر (تاماشىبىنلار)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (ئىشلەتكۈچى)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'خەت ساندۇقى';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'مەھەللە دەرىجىسى';

  @override
  String get ratings => 'باھالار';

  @override
  String get additionalRatings => 'قوشۇمچە باھا';

  @override
  String get showMdbListAndTmdbRatings => 'MDBList ۋە TMDB دەرىجىسىنى كۆرسەت';

  @override
  String get ratingLabels => 'باھا بەلگىسى';

  @override
  String get showLabelsNextToIcons =>
      'باھالاش سىنبەلگىسىنىڭ يېنىدىكى بەلگىلەرنى كۆرسەت';

  @override
  String get ratingBadges => 'باھا بەلگىسى';

  @override
  String get showDecorativeBadges =>
      'باھانىڭ ئارقىسىدىكى بېزەك بەلگىسىنى كۆرسىتىڭ';

  @override
  String get episodeRatings => 'بۆلۈم باھالىرى';

  @override
  String get showRatingsOnEpisodes => 'ئايرىم بۆلەكلەرگە باھا كۆرسەت';

  @override
  String get ratingSources => 'باھا مەنبەسى';

  @override
  String get ratingSourcesDescription =>
      'پۈتۈن دېتالدا كۆرسىتىلگەن باھالاش مەنبەلىرىنى قوزغىتىڭ ۋە رەتلەڭ';

  @override
  String get pluginLabel => 'Moonbase قىستۇرمىسى';

  @override
  String get pluginDetected => 'قىستۇرما بايقالدى';

  @override
  String get pluginNotDetected => 'قىستۇرما بايقالمىدى';

  @override
  String get pluginDetectedDescription =>
      'مۇلازىمېتىر قىستۇرمىسى بايقالدى. قىستۇرما تۇنجى قېتىم تېپىلغاندا ماسقەدەملەش ئاپتوماتىك قوزغىتىلىدۇ.';

  @override
  String get pluginNotDetectedDescription =>
      'مۇلازىمېتىر قىستۇرمىسى ھازىرچە بايقالمىدى. يەرلىك تەڭشەكلەر يەنىلا ساقلانغان قىممەتلىرىنى ياكى كۆڭۈلدىكى كۆڭۈلدىكى قىممەتنى ئىشلىتىدۇ.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nنەشرى: $version';
  }

  @override
  String get availableServices => 'ئىشلەتكىلى بولىدىغان مۇلازىمەتلەر';

  @override
  String get serverPluginSync => 'مۇلازىمېتىر قىستۇرمىسى ماسقەدەملەش';

  @override
  String get syncSettingsWithPlugin =>
      'مۇلازىمېتىر قىستۇرمىسى بىلەن تەڭشەكلەرنى ماسقەدەملەڭ';

  @override
  String get whatSyncControls => 'ماسقەدەملەشنى كونترول قىلىدۇ';

  @override
  String get syncControlsDescription =>
      'ماسقەدەملەش پەقەت قىستۇرما قوللايدىغان تەڭشەكلەرنىڭ مۇلازىمېتىرغا ئىتتىرىلىپ تارتىپ چىقىرىلىشىنى كونترول قىلىدۇ. قىستۇرما ماسقەدەملەش قوزغىتىلغاندا ئارخىپ تاللاش ۋە ئارخىپ ماسقەدەملەش ھەرىكىتى خاسلاشتۇرۇش تەڭشىكىدە بولىدۇ.';

  @override
  String get recentRequests => 'يېقىنقى تەلەپلەر';

  @override
  String get recentlyAdded => 'يېقىندا قوشۇلدى';

  @override
  String get trending => 'يۈزلىنىش';

  @override
  String get popularMovies => 'داڭلىق كىنولار';

  @override
  String get movieGenres => 'كىنو ژانىرلىرى';

  @override
  String get upcomingMovies => 'كەلگۈسىدىكى كىنولار';

  @override
  String get studios => 'ئىستۇدىيەلەر';

  @override
  String get popularSeries => 'ئاممىباب يۈرۈشلۈكلىرى';

  @override
  String get seriesGenres => 'تىياتىر ژانىرلىرى';

  @override
  String get upcomingSeries => 'كېلەچەك';

  @override
  String get networks => 'تور';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'بايقاش';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'قۇرلارنى سۈكۈتتىكى ھالەتكە قايتۇرۇش';

  @override
  String get enableSeerr => 'بايقاشنى قوزغىتىڭ';

  @override
  String get showSeerrInNavigation =>
      'يول باشلاشتا بايقاشنى كۆرسەت (مۇلازىمېتىردا تەڭشەش كېرەك)';

  @override
  String get seerrUnavailable =>
      'بايقاش مۇلازىمېتىردا تاقالغانلىقى ئۈچۈن ئىشلەتكىلى بولمايدۇ.';

  @override
  String get nsfwFilter => 'NSFW سۈزگۈچ';

  @override
  String get hideAdultContent => 'نەتىجىدە چوڭلارنىڭ مەزمۇنىنى يوشۇرۇش';

  @override
  String get seerrNotificationsSection => 'ئۇقتۇرۇشلار';

  @override
  String get seerrNotifyNewRequestsTitle => 'يېڭى ئىلتىماس ئۇقتۇرۇشلىرى';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'بىرسى ئىلتىماس يوللىغاندا ماڭا ئۇقتۇرسۇن';

  @override
  String get seerrNotifyLibraryAddedTitle => 'ئىلتىماس يېڭىلانمىلىرى';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'تەستىقلانغان، رەت قىلىنغان ۋە ئامبىرىڭىزغا قوشۇلغانلار';

  @override
  String get seerrNotifyIssuesTitle => 'مەسىلە يېڭىلانمىلىرى';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'يېڭى مەسىلىلەر، جاۋابلار ۋە ھەل قىلىنىشلار';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'كىرگەن ھېسابات: $username';
  }

  @override
  String get discoverRows => 'بايقاش بېتى';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Choose the rows to show on the Discover page. Drag to reorder. Your order follows you to your other devices.';

  @override
  String get discoverRowsDescription =>
      'بايقاش بېتىدە كۆرسىتىلىدىغان قۇرلارنى تاللاڭ. تەرتىپىنى سۆرەپ ئۆزگەرتىڭ.';

  @override
  String get enabled => 'قوزغىتىلغان';

  @override
  String get hidden => 'يۇشۇرۇن';

  @override
  String get aboutTitle => 'ھەققىدە';

  @override
  String versionValue(String version) {
    return 'نەشر $version';
  }

  @override
  String get openSourceLicenses => 'ئوچۇق كود ئىجازەتنامىسى';

  @override
  String get sourceCode => 'مەنبە كودى';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'يېڭىلانمىلارنى تەكشۈرۈڭ';

  @override
  String get checksLatestDesktopRelease =>
      'بۇ سۇپىنىڭ ئەڭ يېڭى ئۈستەل يۈزى ئېلان قىلىنىشىنى تەكشۈرىدۇ';

  @override
  String get youAreUpToDate => 'سىز ئەڭ يېڭى.';

  @override
  String get couldNotCheckForUpdates => 'ھازىر يېڭىلانمىلارنى تەكشۈرەلمىدىم.';

  @override
  String get noCompatibleUpdate =>
      'بۇ سۇپىغا ماس كېلىدىغان يېڭىلاش بولىقى تېپىلمىدى.';

  @override
  String get updateChecksNotSupported =>
      'يېڭىلاش تەكشۈرۈشى بۇ سۇپىدا قوللىمايدۇ.';

  @override
  String get updateNotificationsDisabled => 'يېڭىلاش ئۇقتۇرۇشى چەكلەنگەن.';

  @override
  String get pleaseWaitBeforeChecking =>
      'قايتا تەكشۈرۈشتىن بۇرۇن ساقلاپ تۇرۇڭ.';

  @override
  String get latestUpdateAlreadyShown =>
      'ئەڭ يېڭى يېڭىلاش ئاللىبۇرۇن كۆرسىتىلدى.';

  @override
  String get updateAvailable => 'يېڭىلاشنى ئىشلەتكىلى بولىدۇ.';

  @override
  String updateAvailableVersion(String version) {
    return 'يېڭىلانما بار: v$version';
  }

  @override
  String get updateNotifications => 'ئۇقتۇرۇشلارنى يېڭىلاش';

  @override
  String get showWhenUpdatesAvailable =>
      'يېڭىلانمىلارنىڭ قاچان بولىدىغانلىقىنى كۆرسىتىڭ';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version چىقتى';
  }

  @override
  String get readReleaseNotes => 'ئېلان قىلىش خاتىرىسىنى ئوقۇڭ';

  @override
  String get downloadingUpdate => 'يېڭىلاشنى چۈشۈرۈش ...';

  @override
  String get updateDownloadFailed =>
      'چۈشۈرۈش چۈشۈرۈش مەغلۇب بولدى. قايتا سىناڭ.';

  @override
  String get openReleasesPage => 'ئېلان قىلىش بېتى';

  @override
  String get navigation => 'يول باشلاش';

  @override
  String get watchedIndicatorsBackdrops =>
      'كۆزىتىلگەن كۆرسەتكۈچ ، ئارقا كۆرۈنۈش';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'فوكۇس رەڭ ، كۆزىتىلگەن كۆرسەتكۈچ ، ئارقا كۆرۈنۈش';

  @override
  String get navbarStyleToolbarAppearance =>
      'يولباشچى ئۇسلۇبى ، قورالبالدىقى كۇنۇپكىسى ، كۆرۈنۈشى';

  @override
  String get reorderToggleHomeRows => 'ئۆي قۇرلىرىنى رەتلەش ۋە ئالماشتۇرۇش';

  @override
  String get featuredContentAppearance => 'ئالاھىدە مەزمۇن ، كۆرۈنۈش';

  @override
  String get posterSizeImageTypeFolderView =>
      'ئېلاننىڭ چوڭلۇقى ، رەسىم تىپى ، ھۆججەت قىسقۇچ كۆرۈنۈشى';

  @override
  String get mdbListTmdbRatingSources => 'MDBList ، TMDB ۋە باھالاش مەنبەسى';

  @override
  String get storageLimit => 'ساقلاش چەكلىمىسى';

  @override
  String get noLimit => 'چەكلىمىسى يوق';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'رەسىم غەملەك چېكى';

  @override
  String get clearImageCache => 'رەسىم غەملىكىنى تازىلاش';

  @override
  String get imageCacheCleared => 'رەسىم غەملىكى تازىلاندى';

  @override
  String get clear => 'تازىلاش';

  @override
  String get browse => 'توركۆرگۈ';

  @override
  String get seerr => 'بايقاش';

  @override
  String get noResults => 'ھېچقانداق نەتىجە يوق';

  @override
  String get seerrAvailableStatus => 'ئىشلەتكىلى بولىدۇ';

  @override
  String get seerrRequestedStatus => 'تەلەپ قىلىندى';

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
    return 'چۈشۈرۈلۈۋاتىدۇ · $percent%';
  }

  @override
  String get seerrImportingStatus => 'ئەكىرىلىۋاتىدۇ';

  @override
  String itemsCount(int count) {
    return '$count تۈر';
  }

  @override
  String get seerrSettings => 'بايقاش تەڭشەكلىرى';

  @override
  String get requestMore => 'تېخىمۇ كۆپ تەلەپ';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'تەلەپ';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'تەلەپنى بىكار قىلىش';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Moon TV دە ئويناڭ';

  @override
  String requestedByName(String name) {
    return '$name ئىلتىماس قىلغان';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'تەستىق';

  @override
  String get declineAction => 'رەت قىلىش';

  @override
  String get similar => 'مۇشۇنىڭغا ئوخشاش';

  @override
  String get recommendations => 'تەۋسىيە';

  @override
  String cancelRequestForTitle(String title) {
    return '«$title» ئۈچۈن ئىلتىماس بىكار قىلىنسۇنمۇ؟';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '«$title» ئۈچۈن $count ئىلتىماس بىكار قىلىنسۇنمۇ؟';
  }

  @override
  String get keep => 'ساقلاڭ';

  @override
  String get itemNotFoundInLibrary => 'Moon TV كۈتۈپخانىسىدا تېپىلمىغان تۈر';

  @override
  String get errorSearchingLibrary => 'كۈتۈپخانىنى ئىزدەشتە خاتالىق';

  @override
  String budgetAmount(String amount) {
    return 'مەبلىغى: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'كىرىمى: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return '$type ئىلتىماس قىلىش';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'تەلەپنى يوللاش';

  @override
  String get allSeasons => 'بارلىق پەسىللەر';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'ئالىي تاللانمىلار';

  @override
  String get noServiceServersConfigured => 'ھېچقانداق مۇلازىمېتىر سەپلەنمىگەن';

  @override
  String get server => 'مۇلازىمېتىر';

  @override
  String get qualityProfile => 'سۈپەت ئارخىپى';

  @override
  String get rootFolder => 'غول قىسقۇچ';

  @override
  String get showMore => 'تېخىمۇ كۆپ كۆرسىتىش';

  @override
  String get appearances => 'قاتناشقان ئەسەرلەر';

  @override
  String get crewSection => 'خادىملار';

  @override
  String ageValue(int age) {
    return 'يېشى $age';
  }

  @override
  String get noRequests => 'تەلەپ يوق';

  @override
  String get pendingStatus => 'ساقلىنىۋاتىدۇ';

  @override
  String get declinedStatus => 'رەت قىلىندى';

  @override
  String get partiallyAvailable => 'قىسمەن ئىشلەتكىلى بولىدۇ';

  @override
  String get downloadingStatus => 'چۈشۈرۈش';

  @override
  String get approvedStatus => 'تەستىقلاندى';

  @override
  String get notRequestedStatus => 'تەلەپ قىلىنمايدۇ';

  @override
  String get blocklistedStatus => 'چەكلەنگەن';

  @override
  String get deletedStatus => 'ئۆچۈرۈلدى';

  @override
  String get failedStatus => 'مەغلۇپ بولدى';

  @override
  String get processingStatus => 'بىر تەرەپ قىلىنىۋاتىدۇ';

  @override
  String modifiedByName(String name) {
    return '$name ئۆزگەرتكەن';
  }

  @override
  String get completedStatus => 'تاماملاندى';

  @override
  String get requestErrorDuplicate => 'بۇ ئەسەر ئاللىبۇرۇن ئىلتىماس قىلىنغان';

  @override
  String get requestErrorQuota => 'ئىلتىماس چېكىگە يېتىلدى';

  @override
  String get requestErrorBlocklisted => 'بۇ ئەسەر قارا تىزىملىكتە';

  @override
  String get requestErrorNoSeasons => 'ئىلتىماس قىلغۇدەك پەسىل قالمىدى';

  @override
  String get requestErrorPermission => 'بۇ ئىلتىماسنى قىلىش ھوقۇقىڭىز يوق';

  @override
  String get seerrRequestsTitle => 'ئىلتىماسلار';

  @override
  String get seerrIssuesTitle => 'مەسىلىلەر';

  @override
  String get sortNewest => 'ئەڭ يېڭى';

  @override
  String get sortLastModified => 'ئەڭ يېڭى ئۆزگەرتىلگەن';

  @override
  String get noIssues => 'مەسىلە يوق';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$limit كىنو ئىلتىماسىدىن $remaining قالدى';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$limit پەسىل ئىلتىماسىدىن $remaining قالدى';
  }

  @override
  String partOfCollectionName(String name) {
    return '$name نىڭ بىر قىسمى';
  }

  @override
  String get viewCollection => 'توپلامنى كۆرۈش';

  @override
  String get requestCollection => 'توپلامنى ئىلتىماس قىلىش';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total كىنو · $available بار';
  }

  @override
  String requestMoviesCount(int count) {
    return '$count كىنونى ئىلتىماس قىلىش';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$total دىن $current ئىلتىماس قىلىنىۋاتىدۇ...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count كىنو ئىلتىماس قىلىندى';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$total كىنودىن $ok سى ئىلتىماس قىلىندى';
  }

  @override
  String get collectionAllRequested =>
      'بارلىق كىنولار ئاللىبۇرۇن بار ياكى ئىلتىماس قىلىنغان';

  @override
  String get reportIssue => 'مەسىلە مەلۇم قىلىش';

  @override
  String get issueTypeVideo => 'سىن';

  @override
  String get issueTypeAudio => 'ئاۋاز';

  @override
  String get whatsWrong => 'نېمە مەسىلە بار؟';

  @override
  String get allEpisodes => 'بارلىق بۆلۈملەر';

  @override
  String get episode => 'بۆلۈم';

  @override
  String get openStatus => 'ئوچۇق';

  @override
  String get resolvedStatus => 'ھەل قىلىندى';

  @override
  String get resolveAction => 'ھەل قىلىش';

  @override
  String get reopenAction => 'قايتا ئېچىش';

  @override
  String reportedByName(String name) {
    return '$name مەلۇم قىلغان';
  }

  @override
  String commentsCount(int count) {
    return '$count ئىنكاس';
  }

  @override
  String get addComment => 'ئىنكاس يېزىڭ';

  @override
  String get deleteIssueConfirm => 'بۇ مەسىلە ئۆچۈرۈلسۇنمۇ؟';

  @override
  String get submitReport => 'دوكلات يوللاش';

  @override
  String get tmdbScore => 'TMDB نومۇر';

  @override
  String get releaseDateLabel => 'ئېلان قىلىنغان ۋاقىت';

  @override
  String get firstAirDateLabel => 'تۇنجى ھاۋا ۋاقتى';

  @override
  String get revenueLabel => 'كىرىم';

  @override
  String get runtimeLabel => 'ئۇزۇنلۇقى';

  @override
  String get budgetLabel => 'خامچوت';

  @override
  String get originalLanguageLabel => 'ئەسلى تىل';

  @override
  String get seasonsLabel => 'پەسىللەر';

  @override
  String get episodesLabel => 'بۆلۈملەر';

  @override
  String get access => 'زىيارەت';

  @override
  String get add => 'قوشۇش';

  @override
  String get address => 'ئادرېس';

  @override
  String get analytics => 'ئىستاتىستىكا';

  @override
  String get catalog => 'مۇندەرىجە';

  @override
  String get content => 'مەزمۇن';

  @override
  String get copy => 'كۆچۈرۈڭ';

  @override
  String get create => 'قۇرۇش';

  @override
  String get disable => 'چەكلەش';

  @override
  String get done => 'تامام';

  @override
  String get edit => 'تەھرىرلەش';

  @override
  String get encoding => 'كودلاش';

  @override
  String get error => 'خاتالىق';

  @override
  String get forward => 'ئالغا سۈرۈش';

  @override
  String get general => 'ئادەتتىكى';

  @override
  String get go => 'كەت';

  @override
  String get install => 'قاچىلاش';

  @override
  String get installed => 'قاچىلاندى';

  @override
  String get interval => 'ئارىلىق';

  @override
  String get name => 'ئىسمى';

  @override
  String get networking => 'تور';

  @override
  String get next => 'كېيىنكى';

  @override
  String get path => 'يول';

  @override
  String get paused => 'توختاپ قالدى';

  @override
  String get permissions => 'ئىجازەت';

  @override
  String get play => 'قويۇش';

  @override
  String get pause => 'ۋاقىتلىق توختىتىش';

  @override
  String get processing => 'بىر تەرەپ قىلىش';

  @override
  String get profile => 'ئارخىپ';

  @override
  String get provider => 'تەمىنلىگۈچى';

  @override
  String get refresh => 'يېڭىلاش';

  @override
  String get remote => 'يىراقتىن باشقۇرۇش';

  @override
  String get rename => 'ئىسىم ئۆزگەرتىش';

  @override
  String get revoke => 'بىكار قىلىش';

  @override
  String get role => 'رولى';

  @override
  String get root => 'يىلتىز';

  @override
  String get run => 'ئىجرا';

  @override
  String get search => 'ئىزدەش';

  @override
  String get select => 'تاللاڭ';

  @override
  String get send => 'ئەۋەتىڭ';

  @override
  String get sessions => 'يىغىن';

  @override
  String get set => 'Set';

  @override
  String get status => 'ھالەت';

  @override
  String get stop => 'توختىتىش';

  @override
  String get streaming => 'ئېقىم قويۇش';

  @override
  String get time => 'ۋاقىت';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'ئۆچۈرۈۋېتىڭ';

  @override
  String get up => 'Up';

  @override
  String get update => 'يېڭىلاش';

  @override
  String get upload => 'يۈكلەش';

  @override
  String get unmute => 'ئاۋازنى ئېچىش';

  @override
  String get mute => 'ئۈنسىز';

  @override
  String get branding => 'ماركا';

  @override
  String get adminDrawerDashboard => 'باش تاختا';

  @override
  String get adminDrawerAnalytics => 'ئىستاتىستىكا';

  @override
  String get adminDrawerSettings => 'تەڭشەك';

  @override
  String get adminDrawerBranding => 'ماركا';

  @override
  String get adminDrawerUsers => 'ئىشلەتكۈچى';

  @override
  String get adminDrawerLibraries => 'مېدىيا ئامبارلىرى';

  @override
  String get adminDrawerDisplay => 'كۆرسىتىش';

  @override
  String get adminDrawerMetadata => 'مېتا ئۇچۇر';

  @override
  String get adminDrawerNfo => 'NFO تەڭشەكلىرى';

  @override
  String get adminDrawerTranscoding => 'كود ئۆزگەرتىش';

  @override
  String get adminDrawerResume => 'داۋاملاشتۇرۇش';

  @override
  String get adminDrawerStreaming => 'ئېقىم قويۇش';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'ئۈسكۈنىلەر';

  @override
  String get adminDrawerActivity => 'پائالىيەت';

  @override
  String get adminDrawerNetworking => 'تور';

  @override
  String get adminDrawerApiKeys => 'API ئاچقۇچ';

  @override
  String get adminDrawerBackups => 'زاپاسلاش';

  @override
  String get adminDrawerLogs => 'خاتىرە';

  @override
  String get adminDrawerScheduledTasks => 'پىلانلانغان ۋەزىپە';

  @override
  String get adminDrawerPlugins => 'قىستۇرمىلار';

  @override
  String get adminDrawerRepositories => 'ئامبار';

  @override
  String get adminDrawerLiveTv => 'بىۋاسىتە تېلېۋىزىيە';

  @override
  String get adminExitTooltip => 'باشقۇرغۇچىدىن چېكىنىش';

  @override
  String get adminDashboardLoadFailed => 'باشقۇرۇش تاختىسىنى يۈكلىيەلمىدى';

  @override
  String get adminMediaOverview => 'مېدىيا ئومۇمىي كۆرۈنۈشى';

  @override
  String get adminMediaTotalsError =>
      'مۇلازىمېتىر مېدىيا ئومۇمىي مىقدارىنى يۈكلىيەلمىدى.';

  @override
  String get adminMediaOverviewSubtitle =>
      'بۇ مۇلازىمېتىردا قانچىلىك مەزمۇن بارلىقىنى تېز ئوقۇڭ.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'يېڭىلانمىسى بار قىستۇرمىلار: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'قايتا قوزغىتىش كېرەك قىستۇرمىلار: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'مەغلۇپ بولغان پىلانلىق ۋەزىپىلەر: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'يېقىنقى ئاگاھلاندۇرۇش/خاتالىق خاتىرىلىرى: $count';
  }

  @override
  String get analyticsMediaDistribution => 'مېدىيا تەقسىماتى';

  @override
  String get analyticsVideoCodecs => 'سىن كودېكلىرى';

  @override
  String get analyticsAudioCodecs => 'ئاۋاز كودېكلىرى';

  @override
  String get analyticsContainers => 'كونتېينېر';

  @override
  String get analyticsTopGenres => 'ئالدىنقى ژانىرلار';

  @override
  String get analyticsReleaseYears => 'يىللارنى قويۇپ بېرىش';

  @override
  String get analyticsContentRatings => 'مەزمۇن دەرىجىسى';

  @override
  String get analyticsRuntimeBuckets => 'ئۇزۇنلۇق ئارىلىقلىرى';

  @override
  String get analyticsFileFormats => 'ھۆججەت فورماتى';

  @override
  String get analyticsNoData => 'سانلىق مەلۇمات يوق.';

  @override
  String get adminServerInfo => 'مۇلازىمېتىر ئۇچۇرى';

  @override
  String get adminRestartPending => 'ساقلىنىۋاتىدۇ';

  @override
  String get adminServerPaths => 'مۇلازىمېتىر يوللىرى';

  @override
  String get adminServerActions => 'مۇلازىمېتىر ھەرىكىتى';

  @override
  String get adminRestartServer => 'مۇلازىمېتىرنى قايتا قوزغىتىڭ';

  @override
  String get adminShutdownServer => 'مۇلازىمېتىرنى تاقاش';

  @override
  String get adminScanLibraries => 'كۈتۈپخانىلارنى سايىلەڭ';

  @override
  String get adminLibraryScanStarted => 'كۈتۈپخانىنى تەكشۈرۈش باشلاندى';

  @override
  String errorGeneric(String error) {
    return 'خاتالىق: $error';
  }

  @override
  String get adminServerRebootInProgress => 'مۇلازىمېتىر قايتا قوزغىتىلىۋاتىدۇ';

  @override
  String get adminServerRebootMessage =>
      'مۇلازىمېتىرنى قايتا قوزغىتىش باسقۇچىدا ، Moon TV نى قايتا قوزغىتىڭ';

  @override
  String get adminActiveSessions => 'ئاكتىپ يىغىن';

  @override
  String get adminSessionsLoadFailed => 'ئولتۇرۇشنى يۈكلىيەلمىدى';

  @override
  String get adminNoActiveSessions => 'ئاكتىپ يىغىن يوق';

  @override
  String get adminRecentActivity => 'يېقىنقى پائالىيەت';

  @override
  String get adminNoRecentActivity => 'يېقىنقى پائالىيەت يوق';

  @override
  String adminCommandFailed(String error) {
    return 'بۇيرۇق مەغلۇپ بولدى: $error';
  }

  @override
  String get adminSendMessage => 'ئۇچۇر ئەۋەتىش';

  @override
  String get adminMessageTextHint => 'ئۇچۇر تېكىستى';

  @override
  String get adminSetVolume => 'ھەجىمىنى تەڭشەش';

  @override
  String get sessionPrev => 'ئالدىنقى';

  @override
  String get sessionRewind => 'مۇكاپاتلاش';

  @override
  String get sessionForward => 'ئالغا سۈرۈش';

  @override
  String get sessionNext => 'كېيىنكى';

  @override
  String get sessionVolumeDown => 'Vol -';

  @override
  String get sessionVolumeUp => 'ئاۋاز +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'ھازىر ئويناۋاتىدۇ';

  @override
  String get volume => 'ئاۋاز مىقدارى';

  @override
  String get actions => 'ھەرىكەتلەر';

  @override
  String get videoCodec => 'سىن كودېكى';

  @override
  String get audioCodec => 'ئاۋاز كودېكى';

  @override
  String get hwAccel => 'قاتتىق دېتال تېزلىتىش';

  @override
  String get completion => 'تامام';

  @override
  String get direct => 'بىۋاسىتە';

  @override
  String get adminDisconnect => 'ئۈزۈڭ';

  @override
  String get failedToLoad => 'يۈكلەش مەغلۇپ بولدى';

  @override
  String get adminClearDates => 'چېسلانى ئېنىقلاش';

  @override
  String get adminActivitySeverityAll => 'بارلىق دەرىجىلەر';

  @override
  String get adminActivityDateRange => 'چېسلا دائىرىسى';

  @override
  String adminActivityLoadFailed(String error) {
    return 'پائالىيەت خاتىرىسى يۈكلىنەلمىدى: $error';
  }

  @override
  String get adminNoActivityEntries => 'ھېچقانداق پائالىيەت تۈرى يوق';

  @override
  String get adminEditDeviceName => 'ئۈسكۈنىنىڭ نامىنى تەھرىرلەش';

  @override
  String get adminCustomName => 'ئىختىيارى ئىسىم';

  @override
  String get adminDeviceNameUpdated => 'ئۈسكۈنىنىڭ ئىسمى يېڭىلاندى';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'ئۈسكۈنىنى يېڭىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminDeleteDevice => 'ئۈسكۈنىنى ئۆچۈرۈڭ';

  @override
  String get adminDeviceDeleted => 'ئۈسكۈنى ئۆچۈرۈلدى';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'ئۈسكۈنىنى ئۆچۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return '«$name» ئۈسكۈنىسى چىقىرىۋېتىلسۇنمۇ؟ ئىشلەتكۈچى بۇ ئۈسكۈنىدە قايتا كىرىشى كېرەك بولىدۇ.';
  }

  @override
  String get adminDeleteAllDevices => 'بارلىق ئۈسكۈنىلەرنى ئۆچۈرۈش';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count ئۈسكۈنە چىقىرىۋېتىلسۇنمۇ؟ مۇناسىۋەتلىك ئىشلەتكۈچىلەر قايتا كىرىشى كېرەك بولىدۇ. نۆۋەتتىكى ئۈسكۈنىڭىزگە تەسىر يەتمەيدۇ.';
  }

  @override
  String get adminDevicesDeletedAll => 'ئۈسكۈنىلەر چىقىرىۋېتىلدى';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'بىر قىسىم ئۈسكۈنىلەر چىقىرىۋېتىلدى؛ $count ئۈسكۈنىنى چىقىرىۋەتكىلى بولمىدى.';
  }

  @override
  String get adminDevicesLoadFailed => 'ئۈسكۈنىلەرنى يۈكلىيەلمىدى';

  @override
  String get adminSearchDevices => 'ئىزدەش ئۈسكۈنىلىرى';

  @override
  String get adminThisDevice => 'بۇ ئۈسكۈنە';

  @override
  String get adminEditName => 'ئىسىمنى تەھرىرلەش';

  @override
  String get adminLibrariesLoadFailed => 'كۈتۈپخانىلارنى يۈكلىيەلمىدى';

  @override
  String get adminNoLibraries => 'كۈتۈپخانىلار سەپلەنمىدى';

  @override
  String get adminScanAllLibraries => 'بارلىق كۈتۈپخانىلارنى سايىلەڭ';

  @override
  String get adminAddLibrary => 'كۈتۈپخانىنى قوشۇڭ';

  @override
  String adminScanFailed(String error) {
    return 'سايىلەشنى باشلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminRenameLibrary => 'كۈتۈپخانىنىڭ نامىنى ئۆزگەرتىڭ';

  @override
  String get adminNewName => 'يېڭى ئىسىم';

  @override
  String adminLibraryRenamed(String name) {
    return 'ئامبار ئىسمى «$name» غا ئۆزگەرتىلدى';
  }

  @override
  String adminRenameFailed(String error) {
    return 'ئىسىم ئۆزگەرتىش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminDeleteLibrary => 'كۈتۈپخانىنى ئۆچۈرۈڭ';

  @override
  String adminLibraryDeleted(String name) {
    return '«$name» ئامبىرى ئۆچۈرۈلدى';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'ئامبارنى ئۆچۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'يول قوشۇش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminRemovePath => 'يولنى ئۆچۈرۈڭ';

  @override
  String adminRemovePathConfirm(String path) {
    return '«$path» بۇ ئامباردىن چىقىرىۋېتىلسۇنمۇ؟';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'يولنى چىقىرىۋېتىش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'كۈتۈپخانىنىڭ تاللانمىلىرى ساقلاندى';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'تاللانمىلارنى ساقلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'كۈتۈپخانىنى يۈكلىيەلمىدى';

  @override
  String get adminNoMediaPaths => 'ھېچقانداق مېدىيا يولى سەپلەنمىدى';

  @override
  String get adminAddPath => 'يول قوشۇڭ';

  @override
  String get adminBrowseFilesystem => 'مۇلازىمېتىر ھۆججەت سىستېمىسىنى كۆرۈڭ:';

  @override
  String get adminSaveOptions => 'تاللانمىلارنى ساقلاش';

  @override
  String get adminPreferredMetadataLanguage =>
      'ياقتۇرىدىغان مېتا سانلىق مەلۇمات تىلى';

  @override
  String get adminMetadataLanguageHint => 'مەسىلەن en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metadata دۆلەت كودى';

  @override
  String get adminMetadataCountryHint => 'مەسىلەن US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'يوللار';

  @override
  String get adminLibraryTabOptions => 'تاللانمىلار';

  @override
  String get adminLibraryTabDownloaders => 'چۈشۈرگۈچلەر';

  @override
  String get adminLibMetadataSavers => 'مېتا ئۇچۇر ساقلىغۇچلار';

  @override
  String get adminLibSubtitleDownloaders => 'ئېكران خېتى چۈشۈرگۈچلەر';

  @override
  String get adminLibLyricDownloaders => 'ناخشا تېكىستى چۈشۈرگۈچلەر';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'مېتا ئۇچۇر چۈشۈرگۈچلەر: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'رەسىم ئالغۇچلار: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'بۇ مۇلازىمېتىر بۇ ئامبار تىپى ئۈچۈن چۈشۈرگۈچ تەمىنلىمەيدۇ.';

  @override
  String get adminLibrarySectionGeneral => 'ئادەتتىكى';

  @override
  String get adminLibrarySectionMetadata => 'مېتا ئۇچۇر';

  @override
  String get adminLibrarySectionEmbedded => 'سىڭدۈرۈلگەن ئۇچۇر';

  @override
  String get adminLibrarySectionSubtitles => 'ئېكران خېتى';

  @override
  String get adminLibrarySectionImages => 'رەسىملەر';

  @override
  String get adminLibrarySectionSeries => 'تېلېۋىزىيە تىياتىرلىرى';

  @override
  String get adminLibrarySectionMusic => 'مۇزىكا';

  @override
  String get adminLibrarySectionMovies => 'كىنولار';

  @override
  String get adminLibRealtimeMonitor => 'دەل ۋاقىتلىق كۆزىتىشنى قوزغىتىش';

  @override
  String get adminLibRealtimeMonitorHint =>
      'ھۆججەت ئۆزگىرىشلىرىنى بايقاپ ئۆزلۈكىدىن بىر تەرەپ قىلىدۇ.';

  @override
  String get adminLibArchiveMediaFiles =>
      'ئارخىپ ھۆججەتلىرىنى مېدىيا ھۆججىتى دەپ قاراش';

  @override
  String get adminLibEnablePhotos => 'سۈرەتلەرنى كۆرسىتىش';

  @override
  String get adminLibSaveLocalMetadata =>
      'بېزەك رەسىملىرىنى مېدىيا قىسقۇچلىرىغا ساقلاش';

  @override
  String get adminLibRefreshInterval => 'مېتا ئۇچۇرنى ئاپتوماتىك يېڭىلاش';

  @override
  String get adminLibRefreshNever => 'ھەرگىز';

  @override
  String get adminLibDefault => 'سۈكۈتتىكى';

  @override
  String get adminLibDisplayTitle => 'كۆرسىتىش';

  @override
  String get adminLibDisplaySection => 'ئامبار كۆرسىتىلىشى';

  @override
  String get adminLibFolderView =>
      'ئاددىي مېدىيا قىسقۇچلىرىنى كۆرسىتىدىغان قىسقۇچ كۆرۈنۈشىنى كۆرسىتىش';

  @override
  String get adminLibSpecialsInSeasons =>
      'ئالاھىدە بۆلۈملەرنى تارقىتىلغان پەسىللىرى ئىچىدە كۆرسىتىش';

  @override
  String get adminLibGroupMovies => 'كىنولارنى توپلاملارغا گۇرۇپپىلاش';

  @override
  String get adminLibGroupShows => 'تىياتىرلارنى توپلاملارغا گۇرۇپپىلاش';

  @override
  String get adminLibExternalSuggestions =>
      'تەۋسىيەلەردە سىرتقى مەزمۇنلارنى كۆرسىتىش';

  @override
  String get adminLibDateAddedSection => 'قوشۇلغان چېسلا ھەرىكىتى';

  @override
  String get adminLibDateAddedLabel => 'قوشۇلغان چېسلا مەنبەسى';

  @override
  String get adminLibDateAddedImport => 'ئامبارغا سايىلانغان چېسلا';

  @override
  String get adminLibDateAddedFile => 'ھۆججەت قۇرۇلغان چېسلا';

  @override
  String get adminLibMetadataTitle => 'مېتا ئۇچۇر ۋە رەسىملەر';

  @override
  String get adminLibMetadataLangSection => 'ئالدىن تاللانغان مېتا ئۇچۇر تىلى';

  @override
  String get adminLibChaptersSection => 'بابلار';

  @override
  String get adminLibDummyChapterDuration => 'ساختا باب ئۇزۇنلۇقى (سېكۇنت)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'بابى يوق مېدىيا ئۈچۈن ھاسىللىنىدىغان بابلارنىڭ ئۇزۇنلۇقى. تاقاش ئۈچۈن 0 قىلىڭ.';

  @override
  String get adminLibChapterImageResolution => 'باب رەسىمى ئېنىقلىقى';

  @override
  String get adminLibNfoTitle => 'NFO تەڭشەكلىرى';

  @override
  String get adminLibNfoHelp =>
      'NFO مېتا ئۇچۇرى Kodi ۋە شۇنىڭغا ئوخشاش خېرىدارلار بىلەن ماس كېلىدۇ. تەڭشەكلەر NFO مېتا ئۇچۇرى ساقلايدىغان بارلىق ئامبارلارغا قوللىنىلىدۇ.';

  @override
  String get adminLibKodiUser =>
      'NFO ھۆججەتلىرىدە كۆرۈش سانلىق مەلۇماتى ساقلىنىدىغان ئىشلەتكۈچى';

  @override
  String get adminLibSaveImagePaths =>
      'رەسىم يوللىرىنى NFO ھۆججەتلىرى ئىچىگە ساقلاش';

  @override
  String get adminLibPathSubstitution =>
      'NFO رەسىم يوللىرى ئۈچۈن يول ئالماشتۇرۇشنى قوزغىتىش';

  @override
  String get adminLibExtraThumbs =>
      'extrafanart رەسىملىرىنى extrathumbs قىسقۇچىغا كۆچۈرۈش';

  @override
  String get adminLibNone => 'يوق';

  @override
  String adminLibRefreshDays(int days) {
    return '$days كۈن';
  }

  @override
  String get adminLibEmbeddedTitles => 'سىڭدۈرۈلگەن ماۋزۇلارنى ئىشلىتىش';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'قوشۇمچىلار ئۈچۈن سىڭدۈرۈلگەن ماۋزۇلارنى ئىشلىتىش';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'سىڭدۈرۈلگەن بۆلۈم ئۇچۇرىنى ئىشلىتىش';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'سىڭدۈرۈلگەن ئېكران خېتىگە يول قويۇش';

  @override
  String get adminLibEmbeddedAllowAll => 'ھەممىسىگە يول قويۇش';

  @override
  String get adminLibEmbeddedAllowText => 'پەقەت تېكىست';

  @override
  String get adminLibEmbeddedAllowImage => 'پەقەت رەسىم';

  @override
  String get adminLibEmbeddedAllowNone => 'يوق';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'سىڭدۈرۈلگەن ئېكران خېتى بولسا چۈشۈرۈشتىن ئاتلاش';

  @override
  String get adminLibSkipIfAudioMatches =>
      'ئاۋاز يولى چۈشۈرۈش تىلىغا ماس كەلسە چۈشۈرۈشتىن ئاتلاش';

  @override
  String get adminLibRequirePerfectMatch =>
      'ئېكران خېتىنىڭ پۈتۈنلەي ماس كېلىشىنى تەلەپ قىلىش';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'ئېكران خېتىنى مېدىيا قىسقۇچلىرىغا ساقلاش';

  @override
  String get adminLibChapterImageExtraction => 'باب رەسىملىرىنى ئاجرىتىش';

  @override
  String get adminLibChapterImagesDuringScan =>
      'ئامبار سايىلەش جەريانىدا باب رەسىملىرىنى ئاجرىتىش';

  @override
  String get adminLibTrickplayExtraction =>
      'Trickplay رەسىم ئاجرىتىشنى قوزغىتىش';

  @override
  String get adminLibTrickplayDuringScan =>
      'ئامبار سايىلەش جەريانىدا trickplay رەسىملىرىنى ئاجرىتىش';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Trickplay رەسىملىرىنى مېدىيا قىسقۇچلىرىغا ساقلاش';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'كۆپ قىسقۇچقا تارقالغان تىياتىرلارنى ئاپتوماتىك بىرلەشتۈرۈش';

  @override
  String get adminLibSeasonZeroName => 'نۆل-پەسىل كۆرسىتىلىش ئىسمى';

  @override
  String get adminLibLufsScan => 'ئاۋاز نورمىلاش ئۈچۈن LUFS سايىلەشنى قوزغىتىش';

  @override
  String get adminLibPreferNonstandardArtist =>
      'ئۆلچەمدىن باشقا سەنئەتكار بەلگىسىنى ئالدىن تاللاش';

  @override
  String get adminLibAutoAddToCollection =>
      'كىنولارنى توپلاملارغا ئاپتوماتىك قوشۇش';

  @override
  String get adminLibraryNameRequired => 'كۈتۈپخانىنىڭ ئىسمى تەلەپ قىلىنىدۇ';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'ئامبار قۇرۇش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminLibraryName => 'كۈتۈپخانىنىڭ ئىسمى';

  @override
  String get adminSelectedPaths => 'تاللانغان يوللار:';

  @override
  String get adminNoPathsAdded =>
      'ھېچقانداق يول قوشۇلمىدى (كېيىن قوشقىلى بولىدۇ)';

  @override
  String get adminCreateLibrary => 'كۈتۈپخانا قۇرۇش';

  @override
  String get paths => 'يول:';

  @override
  String get adminDisableUser => 'ئىشلەتكۈچىنى چەكلەش';

  @override
  String get adminEnableUser => 'ئىشلەتكۈچىنى قوزغىتىش';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name چەكلەنسۇنمۇ؟ ئۇ كىرەلمەيدىغان بولىدۇ.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name قوزغىتىلسۇنمۇ؟ ئۇ قايتا كىرەلەيدىغان بولىدۇ.';
  }

  @override
  String adminUserDisabled(String name) {
    return '«$name» ئىشلەتكۈچى چەكلەندى';
  }

  @override
  String adminUserEnabled(String name) {
    return '«$name» ئىشلەتكۈچى قوزغىتىلدى';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'ئىشلەتكۈچى تۈزۈمىنى يېڭىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminUsersLoadFailed => 'ئىشلەتكۈچىنى يۈكلىيەلمىدى';

  @override
  String get adminSearchUsers => 'ئىشلەتكۈچىنى ئىزدە';

  @override
  String get adminEditUser => 'ئىشلەتكۈچىنى تەھرىرلەش';

  @override
  String get adminAddUser => 'ئىشلەتكۈچى قوشۇڭ';

  @override
  String adminUserCreateFailed(String error) {
    return 'ئىشلەتكۈچى قۇرۇش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminCreateUser => 'ئىشلەتكۈچى قۇرۇش';

  @override
  String get adminPasswordOptional => 'پارول (ئىختىيارى)';

  @override
  String get adminUsernameRequired => 'ئىشلەتكۈچى ئىسمى قۇرۇق بولمايدۇ';

  @override
  String get adminNoProfileChanges => 'ساقلاشقا ھېچقانداق ئارخىپ ئۆزگەرمەيدۇ';

  @override
  String get adminProfileSaved => 'ئارخىپ ساقلاندى';

  @override
  String adminSaveFailed(String error) {
    return 'ساقلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminPermissionsSaved => 'ئىجازەتلەر ساقلاندى';

  @override
  String get adminPasswordsMismatch => 'پارول ماس كەلمەيدۇ';

  @override
  String adminFailed(String error) {
    return 'مەغلۇپ بولدى: $error';
  }

  @override
  String get adminUserLoadFailed => 'ئىشلەتكۈچىنى يۈكلىيەلمىدى';

  @override
  String get adminBackToUsers => 'ئىشلەتكۈچىگە قايتىش';

  @override
  String get adminSaveProfile => 'ئارخىپنى ساقلاش';

  @override
  String get adminDeleteUser => 'ئىشلەتكۈچىنى ئۆچۈرۈڭ';

  @override
  String get admin => 'باشقۇرغۇچى';

  @override
  String get adminFullAccessWarning =>
      'باشقۇرغۇچى مۇلازىمېتىرنى تولۇق زىيارەت قىلالايدۇ. ئېھتىيات بىلەن بېرىڭ.';

  @override
  String get administrator => 'باشقۇرغۇچى';

  @override
  String get adminHiddenUser => 'يوشۇرۇن ئىشلەتكۈچى';

  @override
  String get disabled => 'تاقالغان';

  @override
  String get adminAllowMediaPlayback => 'مېدىيا قويۇشقا يول قويۇڭ';

  @override
  String get adminAllowAudioTranscoding => 'ئاۋازنىڭ كودلىنىشىغا يول قويۇڭ';

  @override
  String get adminAllowVideoTranscoding => 'سىننىڭ يۆتكىلىشىگە يول قويۇڭ';

  @override
  String get adminAllowRemuxing => 'قايتا ئىشلەشكە يول قويۇڭ';

  @override
  String get adminForceRemoteTranscoding =>
      'يىراق مۇساپىلىك مەنبەدىن ھالقىشنى زورلاش';

  @override
  String get adminAllowContentDeletion => 'مەزمۇننى ئۆچۈرۈشىگە يول قويۇڭ';

  @override
  String get adminAllowContentDownloading => 'مەزمۇن چۈشۈرۈشكە يول قويۇڭ';

  @override
  String get adminAllowPublicSharing => 'ئاممىۋى ئورتاقلىشىشقا يول قويۇڭ';

  @override
  String get adminAllowRemoteControl =>
      'باشقا ئىشلەتكۈچىلەرنىڭ يىراقتىن كونترول قىلىشىغا يول قويۇڭ';

  @override
  String get adminAllowSharedDeviceControl =>
      'ئورتاق ئۈسكۈنىنى كونترول قىلىشقا يول قويۇڭ';

  @override
  String get adminAllowRemoteAccess => 'يىراقتىن زىيارەت قىلىشقا يول قويۇڭ';

  @override
  String get adminRemoteBitrateLimit => 'يىراقتىكى خېرىدار بىت چەكلىمىسى (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'چەكسىز بوش قويۇڭ';

  @override
  String get adminMaxActiveSessions => 'ئاكتىپ يىغىنلار';

  @override
  String get adminAllowLiveTvAccess => 'Live TV زىيارەت قىلىشىغا يول قويۇڭ';

  @override
  String get adminAllowLiveTvManagement =>
      'نەق مەيدان تېلېۋىزىيە باشقۇرۇشىغا يول قويۇڭ';

  @override
  String get adminAllowCollectionManagement => 'يىغىپ باشقۇرۇشقا يول قويۇڭ';

  @override
  String get adminAllowSubtitleManagement => 'تېما باشقۇرۇشقا يول قويۇڭ';

  @override
  String get adminAllowLyricManagement => 'لىرىك باشقۇرۇشقا يول قويۇڭ';

  @override
  String get adminSavePermissions => 'ئىجازەتنى ساقلاش';

  @override
  String get adminEnableAllLibraryAccess =>
      'بارلىق كۈتۈپخانىلارنى زىيارەت قىلالايسىز';

  @override
  String get adminSaveAccess => 'زىيارەتنى ساقلاش';

  @override
  String get adminChangePassword => 'پارولنى ئۆزگەرتىش';

  @override
  String get adminNewPassword => 'يېڭى پارول';

  @override
  String get adminConfirmPassword => 'پارولنى جەزملەشتۈرۈڭ';

  @override
  String get adminSetPassword => 'پارول بەلگىلەڭ';

  @override
  String get adminResetPassword => 'پارولنى ئەسلىگە كەلتۈرۈش';

  @override
  String get adminPasswordReset => 'پارولنى ئەسلىگە كەلتۈرۈش';

  @override
  String get adminPasswordUpdated => 'پارول يېڭىلاندى';

  @override
  String get adminUserSettings => 'ئىشلەتكۈچى تەڭشەكلىرى';

  @override
  String get adminLibraryAccess => 'كۈتۈپخانىغا كىرىش';

  @override
  String get adminDeviceAndChannelAccess => 'ئۈسكۈنە ۋە قانال زىيارەت';

  @override
  String get adminEnableAllDevices => 'بارلىق ئۈسكۈنىلەرنى زىيارەت قىلالايسىز';

  @override
  String get adminEnableAllChannels => 'بارلىق قاناللارنى زىيارەت قىلىڭ';

  @override
  String get adminParentalControl => 'ئاتا-ئانا كونتروللۇقى';

  @override
  String get adminMaxParentalRating =>
      'يول قويۇلىدىغان ئەڭ يۇقىرى ياش چەكلىمىسى';

  @override
  String get adminMaxParentalRatingHint =>
      'بۇنىڭدىن يۇقىرى باھالانغان مەزمۇنلار بۇ ئىشلەتكۈچىدىن يوشۇرۇلىدۇ.';

  @override
  String get adminParentalRatingNone => 'يوق';

  @override
  String get adminBlockUnratedItems =>
      'باھا ئۇچۇرى يوق ياكى تونۇلمايدىغان تۈرلەرنى چەكلەش';

  @override
  String get adminUnratedBook => 'كىتابلار';

  @override
  String get adminUnratedChannelContent => 'قاناللار';

  @override
  String get adminUnratedLiveTvChannel => 'بىۋاسىتە تېلېۋىزىيە';

  @override
  String get adminUnratedMovie => 'كىنولار';

  @override
  String get adminUnratedMusic => 'مۇزىكا';

  @override
  String get adminUnratedTrailer => 'ئالدىن كۆرۈنۈشلەر';

  @override
  String get adminUnratedSeries => 'تىياتىرلار';

  @override
  String get adminAccessSchedules => 'زىيارەت ۋاقىت جەدۋەللىرى';

  @override
  String get adminAccessSchedulesHint =>
      'پەقەت تۆۋەندىكى بەلگىلەنگەن ۋاقىتلاردىلا زىيارەتكە يول قويىدۇ. جەدۋەل بەلگىلەنمىسە پۈتۈن كۈن زىيارەتكە يول قويۇلىدۇ.';

  @override
  String get adminAddSchedule => 'جەدۋەل قوشۇش';

  @override
  String get adminScheduleDay => 'كۈن';

  @override
  String get adminScheduleStart => 'باشلىنىش';

  @override
  String get adminScheduleEnd => 'ئاخىرلىشىش';

  @override
  String get adminDayEveryday => 'ھەر كۈنى';

  @override
  String get adminDayWeekday => 'خىزمەت كۈنلىرى';

  @override
  String get adminDayWeekend => 'ھەپتە ئاخىرى';

  @override
  String get adminDaySunday => 'يەكشەنبە';

  @override
  String get adminDayMonday => 'دۈشەنبە';

  @override
  String get adminDayTuesday => 'سەيشەنبە';

  @override
  String get adminDayWednesday => 'چارشەنبە';

  @override
  String get adminDayThursday => 'پەيشەنبە';

  @override
  String get adminDayFriday => 'جۈمە';

  @override
  String get adminDaySaturday => 'شەنبە';

  @override
  String get adminAllowedTags => 'يول قويۇلغان بەلگىلەر';

  @override
  String get adminAllowedTagsHint =>
      'پەقەت بۇ بەلگىلەر بار مەزمۇنلارلا كۆرسىتىلىدۇ. ھەممىسىگە يول قويۇش ئۈچۈن قۇرۇق قويۇڭ.';

  @override
  String get adminBlockedTags => 'چەكلەنگەن بەلگىلەر';

  @override
  String get adminBlockedTagsHint =>
      'بۇ بەلگىلەر بار مەزمۇنلار بۇ ئىشلەتكۈچىدىن يوشۇرۇلىدۇ.';

  @override
  String get adminAddTag => 'بەلگە قوشۇش';

  @override
  String get adminEnabledDevices => 'قوزغىتىلغان ئۈسكۈنىلەر';

  @override
  String get adminEnabledChannels => 'قوزغىتىلغان قاناللار';

  @override
  String get adminAuthProvider => 'كىملىك دەلىللەش تەمىنلىگۈچى';

  @override
  String get adminPasswordResetProvider => 'پارول ئەسلىگە قايتۇرۇش تەمىنلىگۈچى';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'قۇلۇپلىنىشتىن بۇرۇنقى ئەڭ كۆپ مەغلۇپ كىرىش سىنىقى';

  @override
  String get adminLoginAttemptsHint =>
      'سۈكۈتتىكى ئۈچۈن 0، قۇلۇپلاشنى تاقاش ئۈچۈن -1 قىلىڭ.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay زىيارىتى';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'گۇرۇپپا قۇرۇش ۋە قوشۇلۇشقا يول قويۇش';

  @override
  String get adminSyncPlayJoin => 'گۇرۇپپىغا قوشۇلۇشقا يول قويۇش';

  @override
  String get adminSyncPlayNone => 'زىيارەت يوق';

  @override
  String get adminContentDeletionFolders =>
      'مەزمۇن ئۆچۈرۈشكە يول قويۇلىدىغان جايلار';

  @override
  String get adminResetPasswordWarning =>
      'بۇ پارولنى ئۆچۈرۈۋېتىدۇ. ئىشلەتكۈچى پارولسىز كىرەلەيدۇ.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'مۇلازىمېتىر HTTP $status قايتۇردى';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return '$name نى راستىنلا ئۆچۈرەمسىز؟';
  }

  @override
  String adminUserDeleted(String name) {
    return '«$name» ئىشلەتكۈچى ئۆچۈرۈلدى';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'ئىشلەتكۈچىنى ئۆچۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminCreateApiKey => 'API ئاچقۇچى قۇرۇش';

  @override
  String get adminAppName => 'ئەپ ئىسمى';

  @override
  String get adminApiKeyCreated => 'API ئاچقۇچ قۇرۇلدى';

  @override
  String get adminApiKeyCreatedNoToken =>
      'ئاچقۇچ مۇۋەپپەقىيەتلىك قۇرۇلدى. مۇلازىمېتىر بەلگە قايتۇرمىدى. مۇلازىمېتىر API كۇنۇپكىسىنى تەكشۈرۈڭ.';

  @override
  String get adminKeyCopied => 'كۇنۇپكا تاختىسىغا كۆچۈرۈلگەن';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'ئاچقۇچ قۇرۇش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'مۇلازىمېتىرنىڭ ئىنكاسىدىن يوقاپ كەتكەن ئاچقۇچ بەلگىسى';

  @override
  String get adminRevokeApiKey => 'API ئاچقۇچىنى بىكار قىلىڭ';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name نىڭ ئاچقۇچى بىكار قىلىنسۇنمۇ؟';
  }

  @override
  String get adminApiKeyRevoked => 'API ئاچقۇچى بىكار قىلىندى';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'ئاچقۇچنى بىكار قىلىش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API كۇنۇپكىسىنى يۈكلىيەلمىدى';

  @override
  String get adminApiKeysTitle => 'API ئاچقۇچ';

  @override
  String get adminCreateKey => 'ئاچقۇچ قۇرۇش';

  @override
  String get adminNoApiKeys => 'API كۇنۇپكىسى تېپىلمىدى';

  @override
  String get adminUnknownApp => 'نامەلۇم ئەپ';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nقۇرۇلغان: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'زاپاس نۇسخا قۇرۇش';

  @override
  String get adminBackupInclude =>
      'زاپاس نۇسخىغا نېمىلەرنىڭ كىرىدىغانلىقىنى تاللاڭ.';

  @override
  String get adminBackupDatabase => 'ساندان';

  @override
  String get adminBackupDatabaseAlways => 'ھەمىشە كىرىدۇ';

  @override
  String get adminBackupMetadata => 'مېتا ئۇچۇر';

  @override
  String get adminBackupSubtitles => 'ئېكران خېتى';

  @override
  String get adminBackupTrickplay => 'Trickplay رەسىملىرى';

  @override
  String get adminCreatingBackup => 'زاپاسلاش ...';

  @override
  String get adminBackupCreated => 'زاپاسلاش مۇۋەپپەقىيەتلىك قۇرۇلدى';

  @override
  String adminBackupCreateFailed(String error) {
    return 'زاپاس نۇسخا قۇرۇش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'مۇلازىمېتىرنىڭ ئىنكاسىدا زاپاسلاش يولى يوقاپ كەتتى';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Manifest نى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminConfirmRestore => 'ئەسلىگە كەلتۈرۈشنى جەزملەشتۈرۈڭ';

  @override
  String get adminRestoringBackup => 'زاپاسلاشنى ئەسلىگە كەلتۈرۈش ...';

  @override
  String adminRestoreFailed(String error) {
    return 'زاپاس نۇسخىنى ئەسلىگە كەلتۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'زاپاسلاشنى يۈكلىيەلمىدى';

  @override
  String get adminCreateBackup => 'زاپاسلاش';

  @override
  String get adminNoBackups => 'زاپاسلاش تېپىلمىدى';

  @override
  String get adminViewDetails => 'تەپسىلاتلارنى كۆرۈش';

  @override
  String get restore => 'ئەسلىگە كەلتۈرۈش';

  @override
  String get adminLogsLoadFailed => 'مۇلازىمېتىر خاتىرىسىنى يۈكلىيەلمىدى';

  @override
  String get adminNoLogFiles => 'خاتىرە ھۆججەت تېپىلمىدى';

  @override
  String get adminLogCopied => 'چاپلاش تاختىسىغا كۆچۈرۈلدى';

  @override
  String get adminSaveLogFile => 'خاتىرە ھۆججىتىنى ساقلاڭ';

  @override
  String adminSavedTo(String path) {
    return '$path غا ساقلاندى';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'ھۆججەتنى ساقلاش مەغلۇپ بولدى: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName نى يۈكلەش مەغلۇپ بولدى';
  }

  @override
  String get adminSearchInLog => 'تىزىمدىن ئىزدەڭ';

  @override
  String get adminNoMatchingLines => 'ماس كېلىدىغان قۇر يوق';

  @override
  String adminTasksLoadFailed(String error) {
    return 'ۋەزىپىلەرنى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminNoScheduledTasks => 'پىلانلانغان ۋەزىپە تېپىلمىدى';

  @override
  String get adminNoTasksMatchFilter =>
      'نۆۋەتتىكى سۈزگۈچكە ھېچقانداق ۋەزىپە ماس كەلمەيدۇ';

  @override
  String adminTaskStartFailed(String error) {
    return 'ۋەزىپىنى باشلاش مەغلۇپ بولدى: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'ۋەزىپىنى توختىتىش مەغلۇپ بولدى: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'ۋەزىپىنى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminRunNow => 'ھازىر ئىجرا قىلىڭ';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'قوزغاتقۇچنى چىقىرىۋېتىش مەغلۇپ بولدى: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'قوزغاتقۇچ قوشۇش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminLastExecution => 'ئاخىرقى ئىجرا';

  @override
  String get adminTriggers => 'قوزغاتقۇچلار';

  @override
  String get adminAddTrigger => 'Trigger نى قوشۇڭ';

  @override
  String get adminNoTriggers => 'قوزغاتقۇچ سەپلەنمىدى';

  @override
  String get adminTriggerType => 'قوزغاتقۇچ تىپى';

  @override
  String get adminTimeLimit => 'ۋاقىت چەكلىمىسى (ئىختىيارى)';

  @override
  String get adminNoLimit => 'چەكلىمىسى يوق';

  @override
  String adminHours(String hours) {
    return '$hours سائەت';
  }

  @override
  String get adminDayOfWeek => 'ھەپتە';

  @override
  String get adminSearchPlugins => 'قىستۇرمىلارنى ئىزدەش ...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'قىستۇرمىنى ئالماشتۇرۇش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminUninstallPlugin => 'قىستۇرمىنى ئۆچۈرۈڭ';

  @override
  String adminUninstallPluginConfirm(String name) {
    return '«$name» راستىنلا قاچىلاشتىن چىقىرىۋېتىلسۇنمۇ؟';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'قىستۇرمىنى چىقىرىۋېتىش مەغلۇپ بولدى: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'بوغچىنى قاچىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'يېڭىلانمىنى قاچىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'قىستۇرمىلارنى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'ھېچقانداق قىستۇرما ئىزدىشىڭىزگە ماس كەلمەيدۇ';

  @override
  String get adminNoPluginsInstalled => 'قىستۇرما ئورنىتىلمىدى';

  @override
  String adminInstallUpdate(String version) {
    return 'يېڭىلانمىنى قاچىلاش (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'كاتالوگنى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'ھېچقانداق ئورالما سىزنىڭ ئىزدىشىڭىزگە ماس كەلمەيدۇ';

  @override
  String get adminNoPackagesAvailable => 'ئورالما يوق';

  @override
  String get adminExperimentalIntegration => 'تەجرىبە بىر گەۋدىلەشتۈرۈش';

  @override
  String get adminExperimentalWarning =>
      'قىستۇرما تەڭشەكلىرىنى بىرلەشتۈرۈش يەنىلا سىناق. بەزى تەڭشەك بەتلىرى توغرا كۆرسىتىلمەسلىكى مۇمكىن.';

  @override
  String get continueAction => 'داۋاملاشتۇر';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '«$name» مۇلازىمېتىر قايتا قوزغىتىلغاندىن كېيىن چىقىرىۋېتىلىدۇ';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'چىقىرىۋېتىش مەغلۇپ بولدى: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '«$name» v$version گە يېڭىلىنىۋاتىدۇ...';
  }

  @override
  String get adminMissingAuthToken =>
      'تەڭشەكلەرنى ئاچقىلى بولمايدۇ: ئاپتور بەلگىسى يوق.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'قىستۇرمىنى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminPluginNotFound => 'قىستۇرما تېپىلمىدى';

  @override
  String adminPluginVersion(String version) {
    return 'نەشر $version';
  }

  @override
  String get adminEnablePlugin => 'قىستۇرمىنى قوزغىتىڭ';

  @override
  String get adminPluginSettingsPage => 'قىستۇرما تەڭشەك بېتى';

  @override
  String get adminRevisionHistory => 'تۈزىتىش تارىخى';

  @override
  String get adminNoChangelog => 'ئۆزگەرتكىلى بولمايدۇ.';

  @override
  String get adminRemoveRepository => 'ئامبارنى ئۆچۈرۈڭ';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return '«$name» نى راستىنلا چىقىرىۋېتەمسىز؟';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'خەزىنىلەرنى ساقلاش مەغلۇپ بولدى: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'خەزىنىلەرنى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminRepositoryNameHint => 'مەسىلەن Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'ئامبار ئادرېسى';

  @override
  String get adminAddEntry => 'كىرگۈزۈش';

  @override
  String get adminInvalidUrl => 'ئىناۋەتسىز URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'قىستۇرما تەڭشەكلىرىنى يۈكلىگىلى بولمىدى: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri نى ئاچقىلى بولمىدى';
  }

  @override
  String get adminOpenInBrowser => 'توركۆرگۈدە ئېچىڭ';

  @override
  String get adminOpenExternally => 'سىرتقا ئېچىڭ';

  @override
  String get adminGeneralSettings => 'ئادەتتىكى تەڭشەكلەر';

  @override
  String get adminServerName => 'مۇلازىمېتىر ئىسمى';

  @override
  String get adminPreferredMetadataCountry =>
      'ياقتۇرىدىغان مېتا سانلىق مەلۇمات دۆلىتى';

  @override
  String get adminCachePath => 'كەش يولى';

  @override
  String get adminMetadataPath => 'مېتا ئۇچۇر يولى';

  @override
  String get adminLibraryScanConcurrency => 'كۈتۈپخانىنى سىكانىرلاش';

  @override
  String get adminParallelImageEncodingLimit => 'پاراللېل رەسىم كودلاش چېكى';

  @override
  String get adminSlowResponseThreshold => 'ئاستا جاۋاب قايتۇرۇش چېكى (ms)';

  @override
  String get adminBrandingSaved => 'ماركا تەڭشەكلىرى ساقلاندى';

  @override
  String get adminBrandingLoadFailed => 'ماركا تەڭشىكىنى يۈكلىيەلمىدى';

  @override
  String get adminLoginDisclaimer => 'كىرىشنى رەت قىلىش';

  @override
  String get adminLoginDisclaimerHint =>
      'كىرىش جەدۋىلىنىڭ ئاستىدا HTML كۆرسىتىلدى';

  @override
  String get adminCustomCss => 'ئىختىيارى CSS';

  @override
  String get adminCustomCssHint =>
      'ئىختىيارى CSS تور كۆرۈنمە يۈزىگە قوللىنىلدى';

  @override
  String get adminEnableSplashScreen => 'چاقماق ئېكرانىنى قوزغىتىڭ';

  @override
  String get adminStreamingSaved => 'ئاقما تەڭشەكلەر ساقلاندى';

  @override
  String get adminStreamingLoadFailed => 'ئېقىم تەڭشىكىنى يۈكلىيەلمىدى';

  @override
  String get adminStreamingDescription =>
      'يىراقتىن ئۇلىنىش ئۈچۈن يەرشارى ئېقىمى bitrate چەكلىمىسىنى بەلگىلەڭ.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'يىراقتىكى خېرىدار بىت چەكلىمىسى (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'بوش قالدۇرۇڭ ياكى 0 چەكسىز';

  @override
  String get adminPlaybackSaved => 'قويۇش تەڭشەكلىرى ساقلاندى';

  @override
  String get adminPlaybackLoadFailed => 'قويۇش تەڭشەكلىرىنى يۈكلىيەلمىدى';

  @override
  String get adminPlaybackTranscoding => 'قويۇش / Transcoding';

  @override
  String get adminHardwareAcceleration => 'قاتتىق دېتالنى تېزلىتىش';

  @override
  String get adminVaapiDevice => 'VA-API ئۈسكۈنىسى';

  @override
  String get adminEnableHardwareEncoding => 'قاتتىق دېتال كودلاشنى قوزغىتىڭ';

  @override
  String get adminEnableHardwareDecoding => 'قاتتىق دېتال يېشىشنى قوزغىتىڭ:';

  @override
  String get adminEncodingThreads => 'كودلاش';

  @override
  String get adminAutomatic => '0 = ئاپتوماتىك';

  @override
  String get adminTranscodingTempPath => 'Transpoding temp path';

  @override
  String get adminEnableFallbackFont => 'چۈشۈش خەت نۇسخىسىنى قوزغىتىڭ';

  @override
  String get adminFallbackFontPath => 'خاتالىق خەت شەكلى';

  @override
  String get adminAllowSegmentDeletion => 'بۆلەكنى ئۆچۈرۈشىگە يول قويۇڭ';

  @override
  String get adminSegmentKeepSeconds => 'بۆلەك ساقلاش (سېكۇنت)';

  @override
  String get adminThrottleBuffering => 'غەملەشنى چەكلەش';

  @override
  String get adminTrickplaySaved => 'Trickplay تەڭشەكلىرى ساقلاندى';

  @override
  String get adminTrickplayLoadFailed =>
      'Trickplay تەڭشەكلىرىنى يۈكلەش مەغلۇپ بولدى';

  @override
  String get adminEnableHardwareAcceleration => 'قاتتىق دېتالنى تېزلىتىش';

  @override
  String get adminEnableKeyFrameExtraction =>
      'ئاچقۇچ رامكىسىنىلا چىقىرىشنى قوزغىتىڭ';

  @override
  String get adminKeyFrameSubtitle =>
      'تېخىمۇ تېز ، ئەمما ئېنىقلىق دەرىجىسى تۆۋەن';

  @override
  String get adminScanBehavior => 'سىكانېرلاش ھەرىكىتى';

  @override
  String get adminProcessPriority => 'جەرياننىڭ مۇھىم نۇقتىسى';

  @override
  String get adminImageSettings => 'رەسىم تەڭشىكى';

  @override
  String get adminIntervalMs => 'ئارىلىق (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'رامكىنى قانچە قېتىم تۇتۇش';

  @override
  String get adminWidthResolutions => 'كەڭلىك ئېنىقلىق';

  @override
  String get adminTileWidth => 'كاھىش كەڭلىكى';

  @override
  String get adminTileHeight => 'كاھىش ئېگىزلىكى';

  @override
  String get adminQualitySubtitle =>
      'تۆۋەن قىممەت = تېخىمۇ سۈپەتلىك ، چوڭ ھۆججەتلەر';

  @override
  String get adminProcessThreads => 'تېما بىر تەرەپ قىلىش';

  @override
  String get adminResumeSaved => 'تەڭشەكلەرنى ئەسلىگە كەلتۈرۈڭ';

  @override
  String get adminResumeLoadFailed => 'ئەسلىگە كەلتۈرۈش تەڭشىكىنى يۈكلىيەلمىدى';

  @override
  String get adminResumeDescription =>
      'مەزمۇننى قىسمەن ئوينىغان ياكى تولۇق ئوينىغان دەپ بەلگىلەڭ.';

  @override
  String get adminMinResumePercentage => 'ئەڭ تۆۋەن ئەسلىگە كەلتۈرۈش نىسبىتى';

  @override
  String get adminMinResumeSubtitle =>
      'ئىلگىرىلەشنى تېجەش ئۈچۈن مەزمۇن چوقۇم بۇ پىرسەنتتىن ئېشىپ كېتىشى كېرەك';

  @override
  String get adminMaxResumePercentage => 'ئەڭ يۇقىرى ئەسلىگە كەلتۈرۈش نىسبىتى';

  @override
  String get adminMaxResumeSubtitle =>
      'بۇ نىسبەتتىن كېيىن مەزمۇن تولۇق ئوينىلىدۇ';

  @override
  String get adminMinResumeDuration =>
      'ئەڭ تۆۋەن ئەسلىگە كەلتۈرۈش ۋاقتى (سېكۇنت)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'بۇنىڭدىن قىسقا تۈرلەر ئەسلىگە كەلتۈرۈلمەيدۇ';

  @override
  String get audiobooks => 'ئۈندىدار';

  @override
  String get adminMinAudiobookResume =>
      'ئەڭ تۆۋەن ئاۋازلىق كىتابنىڭ ئەسلىگە كېلىش نىسبىتى';

  @override
  String get adminMaxAudiobookResume =>
      'ئەڭ يۇقىرى ئاۋازلىق كىتابنىڭ ئەسلىگە كېلىش نىسبىتى';

  @override
  String get adminNetworkingSaved =>
      'تور تەڭشىكى ساقلاندى. مۇلازىمېتىرنى قايتا قوزغىتىش تەلەپ قىلىنىدۇ.';

  @override
  String get adminNetworkingLoadFailed => 'تور تەڭشىكىنى يۈكلىيەلمىدى';

  @override
  String get adminNetworkingWarning =>
      'تور تەڭشىكىنى ئۆزگەرتىش مۇلازىمېتىرنى قايتا قوزغىتىشنى تەلەپ قىلىشى مۇمكىن.';

  @override
  String get adminEnableRemoteAccess => 'يىراقتىن زىيارەت قىلىشنى قوزغىتىڭ';

  @override
  String get ports => 'ئېغىزلار';

  @override
  String get adminHttpPort => 'HTTP ئېغىزى';

  @override
  String get adminHttpsPort => 'HTTPS ئېغىزى';

  @override
  String get adminPublicHttpsPort => 'ئاممىۋى HTTPS ئېغىزى';

  @override
  String get adminBaseUrl => 'ئاساسى URL';

  @override
  String get adminBaseUrlHint => 'مەسىلەن / jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS نى قوزغىتىڭ';

  @override
  String get adminLocalNetwork => 'يەرلىك تور';

  @override
  String get adminLocalNetworkAddresses => 'يەرلىك تور ئادرېسلىرى';

  @override
  String get adminKnownProxies => 'داڭلىق ۋاكالەتچىلەر';

  @override
  String get adminRemoteIpFilter => 'يىراقتىكى IP سۈزگۈچ';

  @override
  String get adminRemoteIpFilterEntries => 'يىراقتىكى IP سۈزگۈچ';

  @override
  String get adminCertificatePath => 'گۇۋاھنامە يولى';

  @override
  String get whitelist => 'ئاق تىزىملىك';

  @override
  String get blacklist => 'قارا تىزىملىك';

  @override
  String get notSet => 'تەڭشەلمىدى';

  @override
  String get adminMetadataSaved => 'Metadata ساقلاندى';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'مېتا ئۇچۇرنى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'مېتا ئۇچۇرنى ساقلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminRefreshMetadata => 'Metadata نى يېڭىلاڭ';

  @override
  String get recursive => 'تەكرار';

  @override
  String get adminReplaceAllMetadata =>
      'بارلىق مېتا سانلىق مەلۇماتلارنى ئالماشتۇرۇڭ';

  @override
  String get adminReplaceAllImages => 'بارلىق رەسىملەرنى ئالماشتۇرۇڭ';

  @override
  String get adminMetadataRefreshRequested => 'Metadata يېڭىلاش تەلەپ قىلىندى';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'مېتا ئۇچۇرنى يېڭىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminNoRemoteMatches => 'يىراقتىن ماس كېلىدىغان تېپىلمىدى';

  @override
  String get adminRemoteResults => 'يىراقتىن نەتىجە';

  @override
  String get adminRemoteMetadataApplied =>
      'يىراقتىكى مېتا سانلىق مەلۇمات قوللىنىلدى';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'يىراقتىن ئىزدەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminUpdateContentType => 'مەزمۇن تىپىنى يېڭىلاش';

  @override
  String get adminContentType => 'مەزمۇن تىپى';

  @override
  String get adminContentTypeUpdated => 'مەزمۇن تىپى يېڭىلاندى';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'مەزمۇن تىپىنى يېڭىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'مېتا سانلىق مەلۇمات تەھرىرلىگۈچنى يۈكلىيەلمىدى';

  @override
  String get adminNoPeopleEntries => 'ئادەم كىرگۈزمەيدۇ';

  @override
  String get adminNoExternalIds => 'سىرتقى كىملىك ​​يوق';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType رەسىمى يېڭىلاندى';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'رەسىم چۈشۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'قوللىمايدىغان رەسىم فورماتى';

  @override
  String get adminImageReadFailed => 'تاللانغان رەسىمنى ئوقۇش مەغلۇب بولدى';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType رەسىمى يوللاندى';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'رەسىم يوللاش مەغلۇپ بولدى: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType رەسىمىنى ئۆچۈرۈش';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType رەسىمى ئۆچۈرۈلدى';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'رەسىمنى ئۆچۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminAllProviders => 'بارلىق تەمىنلىگۈچىلەر';

  @override
  String get adminNoRemoteImages => 'يىراقتىن رەسىم تېپىلمىدى';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'تيۇنېر بايقاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminAddTuner => 'Tuner نى قوشۇڭ';

  @override
  String get adminEditTuner => 'تيۇنېرنى تەھرىرلەش';

  @override
  String get adminTunerTypeM3u => 'M3U تيۇنېرى';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'ھۆججەت ياكى URL';

  @override
  String get adminTunerIpAddress => 'تيۇنېر IP ئادرېسى';

  @override
  String get adminTunerFriendlyName => 'قولايلىق ئىسىم';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'بىرلا ۋاقىتتىكى ئۇلىنىش چېكى';

  @override
  String get adminTunerCountHelp =>
      'تيۇنېرنىڭ بىرلا ۋاقىتتا يول قويىدىغان ئەڭ كۆپ ئېقىم سانى. چەكسىز ئۈچۈن 0 قىلىڭ.';

  @override
  String get adminTunerFallbackBitrate => 'زاپاس ئەڭ يۇقىرى ئېقىم بىت نىسبىتى';

  @override
  String get adminTunerImportFavoritesOnly =>
      'پەقەت ئامراق قاناللارنىلا ئەكىرىش';

  @override
  String get adminTunerAllowHwTranscoding =>
      'قاتتىق دېتاللىق كود ئۆزگەرتىشكە يول قويۇش';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 كود ئۆزگەرتىش قاچىسىغا يول قويۇش';

  @override
  String get adminTunerAllowStreamSharing => 'ئېقىم ھەمبەھىرلەشكە يول قويۇش';

  @override
  String get adminTunerEnableStreamLooping => 'ئېقىم دەۋرىيلىكىنى قوزغىتىش';

  @override
  String get adminTunerIgnoreDts => 'DTS نى نەزەردىن ساقىت قىلىش';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'كىرگۈزۈشنى ئەسلى كادر تېزلىكىدە ئوقۇش';

  @override
  String get adminEditProvider => 'تەمىنلىگۈچىنى تەھرىرلەش';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'ھۆججەت ياكى URL';

  @override
  String get adminXmltvMoviePrefix => 'كىنو ئالدى قوشۇلغۇچىسى';

  @override
  String get adminXmltvMovieCategories => 'كىنو تۈرلىرى';

  @override
  String get adminXmltvCategoriesHelp => 'كۆپ تۈرنى تىك سىزىق بىلەن ئايرىڭ.';

  @override
  String get adminXmltvKidsCategories => 'بالىلار تۈرلىرى';

  @override
  String get adminXmltvNewsCategories => 'خەۋەر تۈرلىرى';

  @override
  String get adminXmltvSportsCategories => 'تەنتەربىيە تۈرلىرى';

  @override
  String get adminSdUsername => 'ئىشلەتكۈچى ئىسمى';

  @override
  String get adminSdPassword => 'پارول';

  @override
  String get adminSdCountry => 'دۆلەت';

  @override
  String get adminSdCountrySelect => 'دۆلەت تاللاڭ';

  @override
  String get adminSdPostalCode => 'پوچتا نومۇرى';

  @override
  String get adminSdGetListings => 'پروگرامما تىزىملىكىنى ئېلىش';

  @override
  String get adminSdListings => 'پروگرامما تىزىملىكلىرى';

  @override
  String get adminEnableAllTuners => 'بارلىق تيۇنېرلارنى قوزغىتىش';

  @override
  String get adminTunerType => 'تەڭشىگۈچ تىپى';

  @override
  String get adminTunerAdded => 'Tuner قوشۇلدى';

  @override
  String adminTunerAddFailed(String error) {
    return 'تيۇنېر قوشۇش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminAddGuideProvider => 'يېتەكچى تەمىنلىگۈچىنى قوشۇڭ';

  @override
  String get adminProviderType => 'تەمىنلىگۈچى تىپى';

  @override
  String get adminProviderAdded => 'تەمىنلىگۈچى قوشۇلدى';

  @override
  String adminProviderAddFailed(String error) {
    return 'تەمىنلىگۈچى قوشۇش مەغلۇپ بولدى: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'تيۇنېرنى چىقىرىۋېتىش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminTunerResetRequested =>
      'تەڭشىگۈچنى ئەسلىگە كەلتۈرۈش تەلەپ قىلىندى';

  @override
  String adminTunerResetFailed(String error) {
    return 'تيۇنېرنى ئەسلىگە قايتۇرۇش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'بۇ تيۇنېر تىپى ئەسلىگە قايتۇرۇشنى قوللىمايدۇ.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'تەمىنلىگۈچىنى چىقىرىۋېتىش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminRecordingSettings => 'خاتىرىلەش تەڭشەكلىرى';

  @override
  String get adminPrePadding => 'ئالدىن چاپلاش (مىنۇت)';

  @override
  String get adminPostPadding => 'چاپلاشتىن كېيىنكى (مىنۇت)';

  @override
  String get adminRecordingPath => 'خاتىرىلەش يولى';

  @override
  String get adminSeriesRecordingPath => 'يۈرۈشلۈك خاتىرىلەش يولى';

  @override
  String get adminMovieRecordingPath => 'كىنو خاتىرىلەش يولى';

  @override
  String get adminGuideDays => 'جەدۋەل سانلىق مەلۇمات كۈنلىرى';

  @override
  String get adminGuideDaysAuto => 'ئاپتوماتىك';

  @override
  String adminGuideDaysValue(int days) {
    return '$days كۈن';
  }

  @override
  String get adminRecordingPostProcessor =>
      'كېيىنكى بىر تەرەپ قىلىش پروگراممىسىنىڭ يولى';

  @override
  String get adminRecordingPostProcessorArgs =>
      'كېيىنكى بىر تەرەپ قىلغۇچ پارامېتىرلىرى';

  @override
  String get adminSaveRecordingNfo => 'خاتىرىلەنمە NFO مېتا ئۇچۇرىنى ساقلاش';

  @override
  String get adminSaveRecordingImages => 'خاتىرىلەنمە رەسىملىرىنى ساقلاش';

  @override
  String get adminLiveTvSectionTiming => 'ۋاقىت تەڭشىكى';

  @override
  String get adminLiveTvSectionPaths => 'خاتىرىلەش يوللىرى';

  @override
  String get adminLiveTvSectionPostProcessing => 'كېيىنكى بىر تەرەپ قىلىش';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'جەدۋەل سانلىق مەلۇماتى: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'خاتىرىلەش تەڭشەكلىرى ساقلاندى';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'تەڭشەكلەرنى ساقلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminSetChannelMappings => 'قانال خەرىتىسىنى بەلگىلەڭ';

  @override
  String get adminMappingJson => 'خەرىتە JSON';

  @override
  String get adminMappingJsonHint => 'مىسال: خەرىتە سىزىلغان JSON يۈك يۈكى';

  @override
  String get adminChannelMappingsUpdated => 'قانال خەرىتىسى يېڭىلاندى';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'ماسلاشتۇرۇشلارنى يېڭىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'نەق مەيدان تېلېۋىزىيە باشقۇرۇشنى يۈكلىيەلمىدى';

  @override
  String get adminTunerDevices => 'تەڭشىگۈچ ئۈسكۈنىلىرى';

  @override
  String get adminNoTunerHosts => 'ھېچقانداق تەڭشىگۈچ ئورۇنلاشتۇرۇلمىدى';

  @override
  String get adminGuideProviders => 'يېتەكچى تەمىنلىگۈچىلەر';

  @override
  String get adminRefreshGuideData => 'جەدۋەل سانلىق مەلۇماتىنى يېڭىلاش';

  @override
  String get adminGuideRefreshStarted =>
      'جەدۋەل سانلىق مەلۇماتىنى يېڭىلاش باشلاندى';

  @override
  String get adminGuideRefreshUnavailable =>
      'بۇ مۇلازىمېتىردا جەدۋەل يېڭىلاش ۋەزىپىسى يوق.';

  @override
  String get adminAddProvider => 'تەمىنلىگۈچىنى قوشۇڭ';

  @override
  String get adminNoListingProviders => 'تىزىملىك ​​تەمىنلىگۈچىلەر سەپلەنمىگەن';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'خاتىرىلەش يولى: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'تىياتىر يولى: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'ئالدى قوشۇمچە ۋاقىت: $minutes مىنۇت';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'ئارقا قوشۇمچە ۋاقىت: $minutes مىنۇت';
  }

  @override
  String get adminTunerDiscovery => 'تيۇنېر بايقاش';

  @override
  String get adminChannelMappings => 'قانال ماسلاشتۇرۇشلىرى';

  @override
  String get adminNoDiscoveredTuners => 'تېخى بايقالمىغان تەڭشىگۈچ يوق';

  @override
  String get adminSettingsSaved => 'تەڭشەكلەر ساقلاندى';

  @override
  String get adminBackupsNotAvailable =>
      'بۇ مۇلازىمېتىردا زاپاسلاشنى ئىشلەتكىلى بولمايدۇ.';

  @override
  String get adminRestoreWarning1 =>
      'ئەسلىگە كەلتۈرۈش نۆۋەتتىكى بارلىق مۇلازىمېتىر سانلىق مەلۇماتلىرىنى زاپاس سانلىق مەلۇمات بىلەن ئالماشتۇرىدۇ.';

  @override
  String get adminRestoreWarning2 =>
      'نۆۋەتتىكى مۇلازىمېتىر تەڭشىكى ، ئىشلەتكۈچى ۋە كۈتۈپخانا سانلىق مەلۇماتلىرى يېزىلىدۇ.';

  @override
  String get adminRestoreWarning3 =>
      'ئەسلىگە كەلگەندىن كېيىن مۇلازىمېتىر قايتا قوزغىلىدۇ.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return '$name زاپاس نۇسخىسى ھازىر ئەسلىگە كەلتۈرۈلسۇنمۇ؟';
  }

  @override
  String get adminRestoreRequested =>
      'تەلەپ قىلىنغان ئەسلىگە كەلتۈرۈش. مۇلازىمېتىرنى قايتا قوزغىتىش بۇ يىغىننى ئۈزۈۋېتىشى مۇمكىن.';

  @override
  String get adminBackupsTitle => 'زاپاسلاش';

  @override
  String get adminUnknownDate => 'نامەلۇم ۋاقىت';

  @override
  String get adminUnnamedBackup => 'نامسىز زاپاسلاش';

  @override
  String get adminLiveTvNotAvailable =>
      'بۇ مۇلازىمېتىردا نەق مەيدان تېلېۋىزىيە باشقۇرۇشنى ئىشلەتكىلى بولمايدۇ.';

  @override
  String get adminLiveTvTitle => 'نەق مەيدان تېلېۋىزىيە باشقۇرۇش';

  @override
  String get adminApply => 'قوللىنىش';

  @override
  String get adminNotSet => 'تەڭشەلمىدى';

  @override
  String get adminReset => 'ئەسلىگە قايتۇرۇش';

  @override
  String get adminLogsTitle => 'مۇلازىمېتىر خاتىرىسى';

  @override
  String get adminLogsNewestFirst => 'ئەڭ يېڭى بىرىنچى';

  @override
  String get adminLogsOldestFirst => 'كونىسى ئالدىدا';

  @override
  String get adminLogsJustNow => 'ھازىر';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes مىنۇت ئىلگىرى';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours سائەت ئىلگىرى';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days كۈن ئىلگىرى';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName نى يۈكلەش مەغلۇپ بولدى';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count نەتىجە';
  }

  @override
  String get adminLogViewerNoMatches => 'ماس كېلىدىغان قۇر يوق';

  @override
  String get adminMetadataEditorTitle => 'مېتا ئۇچۇر تەھرىرلىگۈچ';

  @override
  String get adminMetadataIdentify => 'تونۇش';

  @override
  String get adminMetadataType => 'تىپ';

  @override
  String get adminMetadataDetails => 'تەپسىلاتى';

  @override
  String get adminMetadataExternalIds => 'سىرتقى كىملىك';

  @override
  String get adminMetadataImages => 'سۈرەتلەر';

  @override
  String get adminMetadataFieldTitle => 'ماۋزۇ';

  @override
  String get adminMetadataFieldSortTitle => 'ماۋزۇ تىزىش';

  @override
  String get adminMetadataFieldOriginalTitle => 'ئەسلى ئىسمى';

  @override
  String get adminMetadataFieldPremiereDate => 'قويۇلۇش ۋاقتى (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'ئاخىرلىشىش ۋاقتى (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'ئىشلەپچىقىرىش يىلى';

  @override
  String get adminMetadataFieldOfficialRating => 'رەسمىي باھا';

  @override
  String get adminMetadataFieldCommunityRating => 'مەھەللە دەرىجىسى';

  @override
  String get adminMetadataFieldCriticRating => 'تەنقىد دەرىجىسى';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'خەتكۈچ';

  @override
  String get adminMetadataFieldOverview => 'ئومۇمىي چۈشەنچە';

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
  String get adminMetadataGenres => 'ژانىرلار';

  @override
  String get adminMetadataTags => 'خەتكۈچ';

  @override
  String get adminMetadataStudios => 'ئىستۇدىيەلەر';

  @override
  String get adminMetadataPeople => 'كىشىلەر';

  @override
  String get adminMetadataAddGenre => 'ژانىر قوشۇڭ';

  @override
  String get adminMetadataAddTag => 'خەتكۈچ قوشۇڭ';

  @override
  String get adminMetadataAddStudio => 'ستۇدېنت قوشۇڭ';

  @override
  String get adminMetadataAddPerson => 'ئادەم قوشۇڭ';

  @override
  String get adminMetadataEditPerson => 'تەھرىرلەش';

  @override
  String get adminMetadataRole => 'رولى';

  @override
  String get adminMetadataImagePrimary => 'ئاساسىي';

  @override
  String get adminMetadataImageBackdrop => 'ئارقا كۆرۈنۈش';

  @override
  String get adminMetadataImageLogo => 'لوگو';

  @override
  String get adminMetadataImageBanner => 'بايراق';

  @override
  String get adminMetadataImageThumb => 'كىچىك كۆرۈنۈش';

  @override
  String get adminMetadataRecursive => 'تەكرار';

  @override
  String get adminMetadataProvider => 'تەمىنلىگۈچى';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType رەسىمى يېڭىلاندى';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType رەسىمى يوللاندى';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType رەسىمى ئۆچۈرۈلدى';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'رەسىم چۈشۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'تاللانغان رەسىمنى ئوقۇش مەغلۇب بولدى';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'رەسىم يوللاش مەغلۇپ بولدى: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType رەسىمىنى ئۆچۈرۈش';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'بۇ نۆۋەتتىكى رەسىمنى تۈردىن چىقىرىپ تاشلايدۇ.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'رەسىمنى ئۆچۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType رەسىمى تاللاش';
  }

  @override
  String get adminMetadataUpload => 'يۈكلەش';

  @override
  String get adminMetadataUpdate => 'يېڭىلاش';

  @override
  String get adminMetadataRemoteImage => 'يىراقتىكى رەسىم';

  @override
  String get adminPluginsInstalled => 'قاچىلاندى';

  @override
  String get adminPluginsCatalog => 'مۇندەرىجە';

  @override
  String get adminPluginsActive => 'ئاكتىپ';

  @override
  String get adminPluginsRestart => 'قايتا قوزغىتىڭ';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'ھېچقانداق قىستۇرما ئىزدىشىڭىزگە ماس كەلمەيدۇ';

  @override
  String get adminPluginsNoneInstalled => 'قىستۇرما ئورنىتىلمىدى';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'يېڭىلانما بار: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric =>
      'يېڭىلاشنى ئىشلەتكىلى بولىدۇ';

  @override
  String get adminPluginsPendingRemoval =>
      'قايتا قوزغىتىلغاندىن كېيىن ئېلىۋېتىشنى ساقلاۋاتىدۇ';

  @override
  String get adminPluginsChangesPending => 'قايتا قوزغىتىشنى ساقلاۋاتىدۇ';

  @override
  String get adminPluginsEnable => 'قوزغىتىش';

  @override
  String get adminPluginsDisable => 'چەكلەش';

  @override
  String get adminPluginsInstallUpdate => 'يېڭىلاشنى قاچىلاڭ';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'يېڭىلانمىنى قاچىلاش (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'ھېچقانداق ئورالما سىزنىڭ ئىزدىشىڭىزگە ماس كەلمەيدۇ';

  @override
  String get adminPluginsCatalogEmpty => 'ئورالما يوق';

  @override
  String adminPluginsInstalling(String name) {
    return '«$name» قاچىلىنىۋاتىدۇ...';
  }

  @override
  String get adminPluginDetailExperimental => 'تەجرىبە بىر گەۋدىلەشتۈرۈش';

  @override
  String get adminPluginDetailExperimentalContent =>
      'قىستۇرما تەڭشەكلىرىنى بىرلەشتۈرۈش يەنىلا سىناق. بەزى ساھە ياكى ئورۇنلاشتۇرۇشلار تېخى توغرا كۆرسىتىلمەسلىكى مۇمكىن.';

  @override
  String get adminPluginDetailToggle404 =>
      'قىستۇرمىنى ئالماشتۇرۇش مەغلۇب بولدى. مۇلازىمېتىر بۇ قىستۇرما نۇسخىسىنى تاپالمىدى. قىستۇرمىلارنى يېڭىلاپ سىناپ بېقىڭ.';

  @override
  String get adminPluginDetailToggleDioError =>
      'قىستۇرمىنى ئالماشتۇرۇش مەغلۇب بولدى. تەپسىلاتلار ئۈچۈن مۇلازىمېتىر خاتىرىسىنى تەكشۈرۈپ بېقىڭ.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name تەڭشەكلىرى';
  }

  @override
  String get adminPluginDetailDetails => 'تەپسىلاتى';

  @override
  String get adminPluginDetailDeveloper => 'ئىجادىيەتچى';

  @override
  String get adminPluginDetailRepository => 'ئامبار';

  @override
  String get adminPluginDetailBundled => 'باغلاندى';

  @override
  String get adminPluginDetailEnablePlugin => 'قىستۇرمىنى قوزغىتىڭ';

  @override
  String get adminPluginDetailRestartRequired =>
      'ئۆزگەرتىشلەرنىڭ كۈچكە ئىگە بولۇشى ئۈچۈن مۇلازىمېتىرنى قايتا قوزغىتىش تەلەپ قىلىنىدۇ.';

  @override
  String get adminPluginDetailRemovalPending =>
      'مۇلازىمېتىر قايتا قوزغىتىلغاندىن كېيىن بۇ قىستۇرما ئۆچۈرۈلىدۇ.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'بۇ قىستۇرما كاشىلا كۆرۈلگەن بولۇپ ، نورمال ئىشلىمەسلىكى مۇمكىن.';

  @override
  String get adminPluginDetailNotSupported =>
      'بۇ قىستۇرمىنى نۆۋەتتىكى مۇلازىمېتىر نەشرى قوللىمايدۇ.';

  @override
  String get adminPluginDetailSuperseded =>
      'بۇ قىستۇرما يېڭى نەشرىگە ئالماشتۇرۇلدى.';

  @override
  String adminReposLoadFailed(String error) {
    return 'خەزىنىلەرنى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminReposRemoveTitle => 'ئامبارنى ئۆچۈرۈڭ';

  @override
  String adminReposRemoveConfirm(String name) {
    return '«$name» نى راستىنلا چىقىرىۋېتەمسىز؟';
  }

  @override
  String get adminReposRemove => 'چىقىرىۋېتىش';

  @override
  String adminReposSaveFailed(String error) {
    return 'خەزىنىلەرنى ساقلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminReposEmpty => 'ئامبار سەپلەنمىدى';

  @override
  String get adminReposEmptySubtitle =>
      'ئىشلەتكىلى بولىدىغان قىستۇرمىلارنى كۆرۈش ئۈچۈن ئامبار قوشۇڭ';

  @override
  String get adminReposUnnamed => '(نامسىز)';

  @override
  String get adminReposEditTitle => 'ئامبارنى تەھرىرلەش';

  @override
  String get adminReposAddTitle => 'ئامبار قوشۇڭ';

  @override
  String get adminReposUrl => 'ئامبار ئادرېسى';

  @override
  String get adminReposNameHint => 'مەسىلەن Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'ئىناۋەتسىز URL';

  @override
  String get adminGeneralSettingsTitle => 'ئادەتتىكى تەڭشەكلەر';

  @override
  String get adminGeneralMetadataLanguage =>
      'ياقتۇرىدىغان مېتا سانلىق مەلۇمات تىلى';

  @override
  String get adminGeneralMetadataLanguageHint => 'مەسىلەن en, de, fr';

  @override
  String get adminGeneralMetadataCountry =>
      'ياقتۇرىدىغان مېتا سانلىق مەلۇمات دۆلىتى';

  @override
  String get adminGeneralMetadataCountryHint => 'مەسىلەن US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency => 'كۈتۈپخانىنى سىكانىرلاش';

  @override
  String get adminGeneralImageEncodingLimit => 'پاراللېل رەسىم كودلاش چېكى';

  @override
  String get adminUnknownError => 'نامەلۇم خاتالىق';

  @override
  String get adminBrowse => 'توركۆرگۈ';

  @override
  String get adminCloseBrowser => 'توركۆرگۈنى تاقاڭ';

  @override
  String get adminNetworkingTitle => 'تور';

  @override
  String get adminNetworkingRestartWarning =>
      'تور تەڭشىكىنى ئۆزگەرتىش مۇلازىمېتىرنى قايتا قوزغىتىشنى تەلەپ قىلىشى مۇمكىن.';

  @override
  String get adminNetworkingRemoteAccess => 'يىراقتىن زىيارەت قىلىشنى قوزغىتىڭ';

  @override
  String get adminNetworkingPorts => 'ئېغىزلار';

  @override
  String get adminNetworkingHttpPort => 'HTTP ئېغىزى';

  @override
  String get adminNetworkingHttpsPort => 'HTTPS ئېغىزى';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS نى قوزغىتىڭ';

  @override
  String get adminNetworkingLocalNetwork => 'يەرلىك تور';

  @override
  String get adminNetworkingLocalAddresses => 'يەرلىك تور ئادرېسلىرى';

  @override
  String get adminNetworkingAddressHint => 'مەسىلەن 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'داڭلىق ۋاكالەتچىلەر';

  @override
  String get adminNetworkingProxyHint => 'مەسىلەن 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'ئاق تىزىملىك';

  @override
  String get adminNetworkingBlacklist => 'قارا تىزىملىك';

  @override
  String get adminNetworkingAddEntry => 'كىرگۈزۈش';

  @override
  String get adminBrandingTitle => 'ماركا';

  @override
  String get adminBrandingLoginDisclaimer => 'كىرىشنى رەت قىلىش';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'كىرىش جەدۋىلىنىڭ ئاستىدا HTML كۆرسىتىلدى';

  @override
  String get adminBrandingCustomCss => 'ئىختىيارى CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'ئىختىيارى CSS تور كۆرۈنمە يۈزىگە قوللىنىلدى';

  @override
  String get adminBrandingEnableSplash => 'چاقماق ئېكرانىنى قوزغىتىڭ';

  @override
  String get adminBrandingSplashUpload => 'رەسىم يوللاش';

  @override
  String get adminBrandingSplashUploaded => 'قوزغىلىش ئېكرانى يېڭىلاندى';

  @override
  String get adminBrandingSplashUploadFailed =>
      'قوزغىلىش ئېكرانىنى يوللاش مەغلۇپ بولدى';

  @override
  String get adminBrandingSplashDeleted => 'قوزغىلىش ئېكرانى چىقىرىۋېتىلدى';

  @override
  String get adminBrandingNoSplash => 'ئىختىيارى قوزغىلىش ئېكرانى يوق';

  @override
  String get adminPlaybackHwAccel => 'قاتتىق دېتالنى تېزلىتىش';

  @override
  String get adminPlaybackHwAccelLabel => 'قاتتىق دېتالنى تېزلىتىش';

  @override
  String get adminPlaybackEnableHwEncoding => 'قاتتىق دېتال كودلاشنى قوزغىتىڭ';

  @override
  String get adminPlaybackEnableHwDecoding => 'قاتتىق دېتال يېشىشنى قوزغىتىڭ:';

  @override
  String get adminPlaybackQsvDevice => 'QSV ئۈسكۈنىسى';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'كۈچەيتىلگەن NVDEC كودسىزلىغۇچنى قوزغىتىش';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'سىستېمىنىڭ ئۆز قاتتىق دېتال كودسىزلىغۇچىنى ئالدىن تاللاش';

  @override
  String get adminPlaybackColorDepth => 'قاتتىق دېتال كودسىزلاش رەڭ چوڭقۇرلۇقى';

  @override
  String get adminPlaybackColorDepth10Hevc => '10 بىتلىق HEVC كودسىزلاش';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10 بىتلىق VP9 كودسىزلاش';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10 بىتلىق كودسىزلاش';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12 بىتلىق كودسىزلاش';

  @override
  String get adminPlaybackHwEncodingSection => 'قاتتىق دېتال كودلاش';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC كودلاشقا يول قويۇش';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 كودلاشقا يول قويۇش';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel تۆۋەن قۇۋۋەتلىك H.264 كودلىغۇچنى قوزغىتىش';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel تۆۋەن قۇۋۋەتلىك HEVC كودلىغۇچنى قوزغىتىش';

  @override
  String get adminPlaybackToneMapping => 'رەڭ تونى خەرىتىلەش';

  @override
  String get adminPlaybackEnableTonemapping => 'رەڭ تونى خەرىتىلەشنى قوزغىتىش';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'VPP رەڭ تونى خەرىتىلەشنى قوزغىتىش';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox رەڭ تونى خەرىتىلەشنى قوزغىتىش';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'رەڭ تونى خەرىتىلەش ئالگورىتمى';

  @override
  String get adminPlaybackTonemappingMode => 'رەڭ تونى خەرىتىلەش ھالىتى';

  @override
  String get adminPlaybackTonemappingRange => 'رەڭ تونى خەرىتىلەش دائىرىسى';

  @override
  String get adminPlaybackTonemappingDesat =>
      'رەڭ تونى خەرىتىلەش رەڭسىزلەندۈرۈشى';

  @override
  String get adminPlaybackTonemappingPeak => 'رەڭ تونى خەرىتىلەش چوققىسى';

  @override
  String get adminPlaybackTonemappingParam => 'رەڭ تونى خەرىتىلەش پارامېتىرى';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP رەڭ تونى خەرىتىلەش يورۇقلۇقى';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP رەڭ تونى خەرىتىلەش سېلىشتۇرمىسى';

  @override
  String get adminPlaybackPresetsQuality => 'ئالدىن تەڭشەكلەر ۋە سۈپەت';

  @override
  String get adminPlaybackEncoderPreset => 'كودلىغۇچ ئالدىن تەڭشىكى';

  @override
  String get adminPlaybackH264Crf => 'H.264 كودلاش CRF قىممىتى';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) كودلاش CRF قىممىتى';

  @override
  String get adminPlaybackDeinterlaceMethod =>
      'ئارىلاشما سىزىقنى يوقىتىش ئۇسۇلى';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'ئارىلاشما سىزىقنى يوقىتىشتا كادر تېزلىكىنى ھەسسىلەش';

  @override
  String get adminPlaybackAudioSection => 'ئاۋاز';

  @override
  String get adminPlaybackEnableAudioVbr => 'ئاۋاز VBR كودلاشنى قوزغىتىش';

  @override
  String get adminPlaybackDownmixBoost => 'ئاۋاز تۆۋەنلىتىش كۈچەيتىشى';

  @override
  String get adminPlaybackDownmixAlgorithm => 'ستېرېئوغا تۆۋەنلىتىش ئالگورىتمى';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'ئەڭ چوڭ بىرلەشتۈرۈش ئۆچرىتىنىڭ چوڭلۇقى';

  @override
  String get adminPlaybackAutoOption => 'ئاپتوماتىك';

  @override
  String get adminPlaybackEncoding => 'كودلاش';

  @override
  String get adminPlaybackEncodingThreads => 'كودلاش';

  @override
  String get adminPlaybackFallbackFont => 'چۈشۈش خەت نۇسخىسىنى قوزغىتىڭ';

  @override
  String get adminPlaybackFallbackFontPath => 'خاتالىق خەت شەكلى';

  @override
  String get adminPlaybackStreaming => 'ئېقىم قويۇش';

  @override
  String get adminResumeVideo => 'سىن';

  @override
  String get adminResumeAudiobooks => 'ئۈندىدار';

  @override
  String get adminResumeMinAudiobookPct =>
      'ئەڭ تۆۋەن ئاۋازلىق كىتابنىڭ ئەسلىگە كېلىش نىسبىتى';

  @override
  String get adminResumeMaxAudiobookPct =>
      'ئەڭ يۇقىرى ئاۋازلىق كىتابنىڭ ئەسلىگە كېلىش نىسبىتى';

  @override
  String get adminStreamingBitrateLimit =>
      'يىراقتىكى خېرىدار بىت چەكلىمىسى (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'بوش قالدۇرۇڭ ياكى 0 چەكسىز';

  @override
  String get adminTrickplayHwAccel => 'قاتتىق دېتالنى تېزلىتىش';

  @override
  String get adminTrickplayHwEncoding => 'قاتتىق دېتال كودلاشنى قوزغىتىڭ';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'ئاچقۇچ رامكىسىنىلا چىقىرىشنى قوزغىتىڭ';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'تېخىمۇ تېز ، ئەمما ئېنىقلىق دەرىجىسى تۆۋەن';

  @override
  String get adminTrickplayNonBlocking => 'توسۇۋالماسلىق';

  @override
  String get adminTrickplayBlocking => 'توسۇش';

  @override
  String get adminTrickplayPriorityHigh => 'ئېگىز';

  @override
  String get adminTrickplayPriorityAboveNormal => 'ئۈستىدىكى نورمال';

  @override
  String get adminTrickplayPriorityNormal => 'نورمال';

  @override
  String get adminTrickplayPriorityBelowNormal => 'تۆۋەندە نورمال';

  @override
  String get adminTrickplayPriorityIdle => 'بىكار';

  @override
  String get adminTrickplayImageSettings => 'رەسىم تەڭشىكى';

  @override
  String get adminTrickplayInterval => 'ئارىلىق (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'رامكىنى قانچە قېتىم تۇتۇش';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'پەش بىلەن ئايرىلغان پېكسىل كەڭلىكى (مەسىلەن 320)';

  @override
  String get adminTrickplayQuality => 'سۈپەت';

  @override
  String get adminTrickplayQScale => 'سۈپەت ئۆلچىمى';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'تۆۋەن قىممەت = تېخىمۇ سۈپەتلىك ، چوڭ ھۆججەتلەر';

  @override
  String get adminTrickplayJpegQuality => 'JPEG سۈپىتى';

  @override
  String get adminTrickplayProcessing => 'بىر تەرەپ قىلىش';

  @override
  String get adminTasksEmpty => 'پىلانلانغان ۋەزىپە تېپىلمىدى';

  @override
  String get adminTasksNoFilterMatch =>
      'نۆۋەتتىكى سۈزگۈچكە ھېچقانداق ۋەزىپە ماس كەلمەيدۇ';

  @override
  String get adminTaskCancelling => 'بىكار قىلىش ...';

  @override
  String get adminTaskRunning => 'يۈگۈرۈش ...';

  @override
  String get adminTaskNeverRun => 'ھەرگىز يۈگۈرمەڭ';

  @override
  String get adminTaskStop => 'توختىتىش';

  @override
  String get adminRunningTasks => 'ئىجرا بولۇۋاتقان ۋەزىپىلەر';

  @override
  String get adminTaskRun => 'ئىجرا';

  @override
  String get adminTaskDetailLastExecution => 'ئاخىرقى ئىجرا';

  @override
  String get adminTaskDetailStarted => 'باشلاندى';

  @override
  String get adminTaskDetailEnded => 'ئاخىرلاشتى';

  @override
  String get adminTaskDetailDuration => 'داۋاملىشىش ۋاقتى';

  @override
  String get adminTaskDetailErrorLabel => 'خاتالىق:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'ھەر كۈنى $time دە';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'ھەر $day $time دە';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'ھەر $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'قوللىنىشچان پروگراممىدا';

  @override
  String get adminTaskTriggerTypeDaily => 'كۈندىلىك';

  @override
  String get adminTaskTriggerTypeWeekly => 'ھەپتىلىك';

  @override
  String get adminTaskTriggerTypeInterval => 'ئارىلىقتا';

  @override
  String get adminTaskTriggerIntervalLabel => 'ئارىلىق';

  @override
  String get adminTaskTriggerEveryHour => 'ھەر سائەت';

  @override
  String get adminTaskTriggerEvery6Hours => 'ھەر 6 سائەتتە';

  @override
  String get adminTaskTriggerEvery12Hours => 'ھەر 12 سائەتتە';

  @override
  String get adminTaskTriggerEvery24Hours => 'ھەر 24 سائەتتە';

  @override
  String get adminTaskTriggerEvery2Days => 'ھەر 2 كۈندە';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سائەت',
      one: '1 سائەت',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'ۋاقىت';

  @override
  String get adminTaskTriggerNoLimit => 'چەكلىمىسى يوق';

  @override
  String get adminActivityJustNow => 'ھازىر';

  @override
  String get adminActivityLastHour => 'ئالدىنقى سائەت';

  @override
  String get adminActivityToday => 'بۈگۈن';

  @override
  String get adminActivityYesterday => 'تۈنۈگۈن';

  @override
  String get adminActivityOlder => 'بۇرۇنقىلار';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days كۈن ئىلگىرى';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours سائەت ئىلگىرى';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes مىنۇت ئىلگىرى';
  }

  @override
  String get adminActivityNow => 'ھازىر';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes مىنۇت';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours سائەت';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days كۈن';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'ئاتلاپ كۆرۈشتىكى ئالدىن كۆرۈش كىچىك رەسىملىرى ئۈچۈن trickplay رەسىم ھاسىللاشنى تەڭشەڭ.';

  @override
  String get adminNetworkingPublicHttpsPort => 'ئاممىۋى HTTPS ئېغىزى';

  @override
  String get adminNetworkingBaseUrl => 'ئاساسى URL';

  @override
  String get adminNetworkingBaseUrlHint => 'مەسىلەن / jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'ئاممىۋى HTTP ئېغىزى';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS تەلەپ قىلىش';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'بارلىق يىراقتىن كەلگەن تەلەپلەرنى HTTPS قا يۆتكەيدۇ. مۇلازىمېتىردا ئىناۋەتلىك گۇۋاھنامە بولمىسا كۈچكە ئىگە ئەمەس.';

  @override
  String get adminNetworkingCertPassword => 'گۇۋاھنامە پارولى';

  @override
  String get adminNetworkingIpSettings => 'IP تەڭشەكلىرى';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 نى قوزغىتىش';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 نى قوزغىتىش';

  @override
  String get adminNetworkingAutoDiscovery =>
      'ئاپتوماتىك ئېغىز خەرىتىلەشنى قوزغىتىش';

  @override
  String get adminNetworkingLocalSubnets => 'LAN تورلىرى';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'يەرلىك توردا دەپ قارىلىدىغان IP ئادرېسلار ياكى CIDR تارماق تورلىرىنىڭ پەش ياكى قۇر بىلەن ئايرىلغان تىزىملىكى.';

  @override
  String get adminNetworkingPublishedUris =>
      'ئېلان قىلىنغان مۇلازىمېتىر URI لىرى';

  @override
  String get adminNetworkingPublishedUriHint =>
      'تارماق تور ياكى ئادرېسنى ئېلان قىلىنغان URL غا خەرىتىلەڭ، مەسىلەن all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'گۇۋاھنامە يولى';

  @override
  String get adminNetworkingRemoteIpFilter => 'يىراقتىكى IP سۈزگۈچ';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'يىراقتىكى IP سۈزگۈچ';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API ئۈسكۈنىسى';

  @override
  String get adminPlaybackAutomatic => '0 = ئاپتوماتىك';

  @override
  String get adminPlaybackTranscodeTempPath => 'Transpoding temp path';

  @override
  String get adminPlaybackSegmentDeletion => 'بۆلەكنى ئۆچۈرۈشىگە يول قويۇڭ';

  @override
  String get adminPlaybackSegmentKeep => 'بۆلەك ساقلاش (سېكۇنت)';

  @override
  String get adminPlaybackThrottleBuffering => 'غەملەشنى چەكلەش';

  @override
  String get adminPlaybackThrottleDelay => 'چەكلەش كېچىكتۈرۈشى (سېكۇنت)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'ئېكران خېتىنى شۇئان ئاجرىتىشقا يول قويۇش';

  @override
  String get adminResumeMinPct => 'ئەڭ تۆۋەن ئەسلىگە كەلتۈرۈش نىسبىتى';

  @override
  String get adminResumeMinPctSubtitle =>
      'ئىلگىرىلەشنى تېجەش ئۈچۈن مەزمۇن چوقۇم بۇ پىرسەنتتىن ئېشىپ كېتىشى كېرەك';

  @override
  String get adminResumeMaxPct => 'ئەڭ يۇقىرى ئەسلىگە كەلتۈرۈش نىسبىتى';

  @override
  String get adminResumeMaxPctSubtitle =>
      'بۇ نىسبەتتىن كېيىن مەزمۇن تولۇق ئوينىلىدۇ';

  @override
  String get adminResumeMinDuration =>
      'ئەڭ تۆۋەن ئەسلىگە كەلتۈرۈش ۋاقتى (سېكۇنت)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'بۇنىڭدىن قىسقا تۈرلەر ئەسلىگە كەلتۈرۈلمەيدۇ';

  @override
  String get adminTrickplayScanBehavior => 'سىكانېرلاش ھەرىكىتى';

  @override
  String get adminTrickplayProcessPriority => 'جەرياننىڭ مۇھىم نۇقتىسى';

  @override
  String get adminTrickplayTileWidth => 'كاھىش كەڭلىكى';

  @override
  String get adminTrickplayTileHeight => 'كاھىش ئېگىزلىكى';

  @override
  String get adminTrickplayProcessThreads => 'تېما بىر تەرەپ قىلىش';

  @override
  String get adminTrickplayWidthResolutions => 'كەڭلىك ئېنىقلىق';

  @override
  String get adminMetadataDefault => 'سۈكۈتتىكى';

  @override
  String get adminMetadataContentTypeUpdated => 'مەزمۇن تىپى يېڭىلاندى';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'مەزمۇن تىپىنى يېڭىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'ئاستا جاۋاب قايتۇرۇش چېكى (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'ئاستا ئىنكاس ئاگاھلاندۇرۇشلىرىنى قوزغىتىش';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect نى قوزغىتىش';

  @override
  String get adminGeneralSectionServer => 'مۇلازىمېتىر';

  @override
  String get adminGeneralSectionMetadata => 'مېتا ئۇچۇر';

  @override
  String get adminGeneralSectionPaths => 'يوللار';

  @override
  String get adminGeneralSectionPerformance => 'ئۈنۈم';

  @override
  String get adminGeneralCachePath => 'كەش يولى';

  @override
  String get adminGeneralMetadataPath => 'مېتا ئۇچۇر يولى';

  @override
  String get adminGeneralServerName => 'مۇلازىمېتىر ئىسمى';

  @override
  String get adminGeneralDisplayLanguage => 'ئالدىن تاللانغان كۆرسىتىش تىلى';

  @override
  String get adminSettingsLoadFailed => 'تەڭشەكلەرنى يۈكلىيەلمىدى';

  @override
  String get adminDiscover => 'بايقاش';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'ماسلاشتۇرۇشلارنى يېڭىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'ۋاقىت چېكى: $duration';
  }

  @override
  String get folders => 'ھۆججەت قىسقۇچ';

  @override
  String get libraries => 'مېدىيا ئامبارلىرى';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay چەكلەنگەن';

  @override
  String get syncPlayDisabledMessage =>
      'ماس قەدەملىك قويۇشنى ئىشلىتىش ئۈچۈن تەڭشەكتىكى SyncPlay نى قوزغىتىڭ.';

  @override
  String get syncPlayServerUnsupportedTitle => 'مۇلازىمېتىر قوللىمايدۇ';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay Jellyfin مۇلازىمېتىرىنى تەلەپ قىلىدۇ. نۆۋەتتىكى مۇلازىمېتىر ئۇنى قوللىمايدۇ.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay گۇرۇپپىسى';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay گۇرۇپپىسى';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# قاتناشقۇچى',
      one: '# قاتناشقۇچى',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'ساقلاشقا پەرۋا قىلماڭ';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'بۇ ئۈسكۈنىنى بۇففېر قىلغاندا گۇرۇپپىنى تۇتماڭ';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'ئاستا ئەزالارنى ساقلىماي يەرلىكنى داۋاملاشتۇرۇڭ';

  @override
  String get syncPlayRepeat => 'تەكرارلاڭ';

  @override
  String get syncPlayRepeatOne => 'بىرى';

  @override
  String get syncPlayShuffleModeShuffled => 'تەرتىپسىز';

  @override
  String get syncPlayShuffleModeSorted => 'تەرتىپلەنگەن';

  @override
  String get syncPlaySyncCurrentQueue =>
      'نۆۋەتتىكى قويۇش لىنىيىسىنى ماسقەدەملەڭ';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'گۇرۇپپا ئۆچرەتلىرىنى يەرلىكتە ئويناۋاتقان نەرسىگە ئالماشتۇرۇڭ';

  @override
  String get syncPlayLeaveGroup => 'گۇرۇپپىدىن ئايرىلىش';

  @override
  String get syncPlayGroupQueue => 'گۇرۇپپا ئۆچرەت';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'تۈر $index';
  }

  @override
  String get syncPlayPlayNow => 'ھازىر ئويناڭ';

  @override
  String get syncPlayCreateNewGroup => 'يېڭى گۇرۇپپا قۇرۇڭ';

  @override
  String get syncPlayGroupName => 'گۇرۇپپا ئىسمى';

  @override
  String get syncPlayDefaultGroupName => 'مېنىڭ SyncPlay گۇرۇپپىسى';

  @override
  String get syncPlayCreateGroup => 'گۇرۇپپا قۇرۇش';

  @override
  String get syncPlayAvailableGroups => 'ئىشلەتكىلى بولىدىغان گۇرۇپپىلار';

  @override
  String get syncPlayNoGroupsAvailable => 'گۇرۇپپا يوق';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay گۇرۇپپىسىغا قوشۇلۇڭ؟';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay گۇرۇپپىسىغا قوشۇلسىڭىز نۆۋەتتىكى قويۇش ئۆچرەتلىرىڭىزنىڭ ئورنىنى ئېلىشى مۇمكىن. داۋاملاشتۇرامسىز؟';

  @override
  String get syncPlayJoin => 'قوشۇلۇڭ';

  @override
  String get syncPlayStateIdle => 'بىكار';

  @override
  String get syncPlayStateWaiting => 'ساقلاش';

  @override
  String get syncPlayStatePaused => 'توختاپ قالدى';

  @override
  String get syncPlayStatePlaying => 'ئويناش';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName SyncPlay گۇرۇپپىسىغا قوشۇلدى';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName SyncPlay گۇرۇپپىسىدىن ئايرىلدى';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay زىيارەت قىلىش رەت قىلىندى';

  @override
  String get syncPlayAccessDeniedMessage =>
      'بۇ SyncPlay گۇرۇپپىسىدىكى بىر ياكى بىر نەچچە تۈرنى زىيارەت قىلالمايسىز. گۇرۇپپا ئىگىسىدىن كۈتۈپخانىنىڭ ئىجازىتىنى دەلىللەشنى ياكى باشقىچە ئۆچرەت تاللاشنى تەلەپ قىلىڭ.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'قويۇش $groupName بىلەن ماسقەدەملىنىۋاتىدۇ';
  }

  @override
  String get voiceSearchUnavailable => 'ئاۋازلىق ئىزدەش مۇمكىن ئەمەس.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'بۇ سىن باشلانمىدى';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'بۇ Dolby Vision سىن بۇ ئۈسكۈنىدە باشلانمىدى. بۇ ئۈسكۈنە ئۈچۈن تەييارلانغان نۇسخا بىلەن قايتا سىنامسىز؟';

  @override
  String get retryWithTranscode => 'ماس نۇسخىسىنى قويۇش';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision قوللىمايدۇ';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'This device can\'t show Dolby Vision directly. Play it in HDR10 instead, or play a version made for this device.';

  @override
  String get rememberMyChoice => 'مېنىڭ تاللىشىمنى ئېسىڭىزدە تۇتۇڭ';

  @override
  String get playHdr10Fallback => 'HDR10 چۈشۈشنى ئويناڭ';

  @override
  String get requestTranscode => 'ماس نۇسخىسىنى قويۇش';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# قۇر بايقالدى',
      one: '# قۇر بايقالدى',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'ھەممىنى كۆرۈڭ';

  @override
  String get noItems => 'ھېچقانداق نەرسە يوق';

  @override
  String get switchUser => 'ئىشلەتكۈچىنى ئالماشتۇرۇش';

  @override
  String get remoteControl => 'يىراقتىن كونترول قىلىش';

  @override
  String get mediaBarLoading => 'مېدىيا بالدىقىنى يۈكلەۋاتىدۇ ...';

  @override
  String get mediaBarError => 'مېدىيا بالدىقى يۈكلەنمىدى';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'تورغا ئۇلانغان ، ئەمما نۆۋەتتىكى مۇلازىمېتىرنى ئىشلەتكىلى بولمايدۇ.';

  @override
  String get offlineNoInternet =>
      'سىز تورسىز. پەقەت چۈشۈرۈلگەن مەزمۇنلارنىلا ئىشلەتكىلى بولىدۇ.';

  @override
  String get offlineFileNotAvailable => 'ھۆججەت يوق';

  @override
  String get offlineSwitchServer => 'مۇلازىمېتىرنى ئالماشتۇرۇش';

  @override
  String get offlineSavedMedia => 'ساقلانغان مېدىيا';

  @override
  String get offlineBannerTitle => 'توردا ئەمەسسىز';

  @override
  String get offlineBannerSubtitle => 'چۈشۈرۈلمىلىرىڭىز كۆرسىتىلىۋاتىدۇ';

  @override
  String get offlineBannerAction => 'چۈشۈرۈلمىلەر';

  @override
  String get serverUnreachableBannerTitle =>
      'مۇلازىمېتىرىڭىزغا ئۇلانغىلى بولمىدى';

  @override
  String get serverUnreachableBannerSubtitle =>
      'قايتا ئۇلانغۇچە چۈشۈرۈلمىلەردىن قويۇلىدۇ';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'يىراقتىن قويۇش';

  @override
  String castControlFailed(String error) {
    return 'ئېكرانغا يوللاش كونترولى مەغلۇپ بولدى: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind كونتروللىرى';
  }

  @override
  String get castDeviceVolume => 'ئۈسكۈنىنىڭ ھەجىمى';

  @override
  String get castVolumeUnavailable => 'ئىشلەتكىلى بولمايدۇ';

  @override
  String castStopKind(String kind) {
    return '$kind نى توختىتىش';
  }

  @override
  String get audioLabel => 'ئاۋاز';

  @override
  String get subtitlesLabel => 'ئېكران خېتى';

  @override
  String get pinConfirmTitle => 'PIN نى جەزملەشتۈرۈڭ';

  @override
  String get pinSetTitle => 'PIN نى تەڭشەڭ';

  @override
  String get pinEnterTitle => 'PIN نى كىرگۈزۈڭ';

  @override
  String get pinReenterToConfirm => 'جەزملەشتۈرۈش ئۈچۈن PIN نى قايتا كىرگۈزۈڭ';

  @override
  String pinEnterNDigit(int length) {
    return '$length خانىلىق PIN كىرگۈزۈڭ';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'ئۆزىڭىزنىڭ $length خانىلىق PIN كودىنى كىرگۈزۈڭ';
  }

  @override
  String get pinIncorrect => 'PIN خاتا';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'PIN ماس كەلمەيدۇ';

  @override
  String get pinForgot => 'PIN نى ئۇنتۇپ قالدىڭىزمۇ؟';

  @override
  String get pinClear => 'تازىلاش';

  @override
  String get pinBackspace => 'ئۆچۈرۈش كۇنۇپكىسى';

  @override
  String get quickConnectAuthorized => 'Quick Connect تەلىپى تەستىقلاندى.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect كودى ئىناۋەتسىز ياكى ۋاقتى ئۆتكەن.';

  @override
  String get quickConnectNotSupported =>
      'بۇ مۇلازىمېتىر Quick Connect نى قوللىمايدۇ.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect كودىنى تەستىقلاش مەغلۇپ بولدى.';

  @override
  String get quickConnectDisabled => 'بۇ مۇلازىمېتىردا Quick Connect تاقالغان.';

  @override
  String get quickConnectForbidden =>
      'ھېساباتىڭىز بۇ Quick Connect تەلىپىنى تەستىقلىيالمايدۇ.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect كودى تېپىلمىدى. يېڭى كود سىناڭ.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect مەغلۇپ بولدى: $message';
  }

  @override
  String get quickConnectEnterCode => 'كود كىرگۈزۈڭ';

  @override
  String get quickConnectAuthorize => 'ھوقۇق بېرىش';

  @override
  String remoteCommandFailed(String error) {
    return 'بۇيرۇق مەغلۇپ بولدى: $error';
  }

  @override
  String get remoteControlTitle => 'يىراقتىن كونترول قىلىش';

  @override
  String get remoteFailedToLoadSessions => 'ئولتۇرۇشنى يۈكلىيەلمىدى';

  @override
  String get remoteNoSessions => 'كونترول قىلغىلى بولىدىغان يىغىن يوق';

  @override
  String get remoteStartPlayback => 'باشقا ئۈسكۈنىدە قويۇشنى باشلاڭ';

  @override
  String get unknownUser => 'نامەلۇم';

  @override
  String get unknownItem => 'نامەلۇم';

  @override
  String get remoteNothingPlaying => 'بۇ ئولتۇرۇشتا ھېچ نەرسە ئوينىمايدۇ';

  @override
  String get castingStarted => 'تاللانغان ئۈسكۈنىدە قۇيۇش باشلاندى';

  @override
  String castingFailed(String error) {
    return 'ئېكرانغا يوللاشنى باشلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices => 'يىراقتىن قويۇش ئۈسكۈنىسى يوق.';

  @override
  String get noRemoteDevicesIos =>
      'يىراقتىن قويۇش ئۈسكۈنىسى يوق.\n\nIOS دا ، تەقلىدلىگۈچتە AirPlay نىشانلىرى يوق بولۇشى مۇمكىن.';

  @override
  String get trackActionPlayNext => 'كېيىنكى ئوينى';

  @override
  String get trackActionAddToQueue => 'ئۆچرەتكە قوشۇڭ';

  @override
  String get trackActionAddToPlaylist => 'قويۇش تىزىملىكىگە قوشۇڭ';

  @override
  String get trackActionCancelDownload => 'چۈشۈرۈشنى ئەمەلدىن قالدۇرۇڭ';

  @override
  String get trackActionDeleteFromPlaylist => 'قويۇش تىزىملىكىدىن ئۆچۈرۈڭ';

  @override
  String get trackActionMoveUp => 'يۆتكەڭ';

  @override
  String get trackActionMoveDown => 'تۆۋەنگە يۆتكەڭ';

  @override
  String get trackActionRemoveFromFavorites => 'ياقتۇرىدىغانلاردىن ئۆچۈرۈڭ';

  @override
  String get trackActionAddToFavorites => 'ياقتۇرىدىغانلارغا قوشۇڭ';

  @override
  String get trackActionGoToAlbum => 'ئالبۇمغا بېرىڭ';

  @override
  String get trackActionGoToArtist => 'سەنئەتكارغا بېرىڭ';

  @override
  String trackActionDownloading(String name) {
    return '$name چۈشۈرۈلۈۋاتىدۇ...';
  }

  @override
  String get trackActionDeletedFile => 'چۈشۈرۈلگەن ھۆججەت ئۆچۈرۈلدى';

  @override
  String get trackActionDeleteFileFailed => 'چۈشۈرۈلگەن ھۆججەتنى ئۆچۈرەلمىدى';

  @override
  String get shuffleBy => 'تەرتىپسىز قويۇش ئاساسى';

  @override
  String get shuffleSelectLibrary => 'كۈتۈپخانىنى تاللاڭ';

  @override
  String get shuffleSelectGenre => 'ژانىرنى تاللاڭ';

  @override
  String get shuffleLibrary => 'مېدىيا ئامبىرى';

  @override
  String get shuffleGenre => 'ژانىر';

  @override
  String get shuffleNoLibraries => 'ماس كېلىدىغان كۈتۈپخانىلار يوق.';

  @override
  String get shuffleNoGenres =>
      'بۇ تەۋرىنىش ھالىتى ئۈچۈن ھېچقانداق ژانىر تېپىلمىدى.';

  @override
  String get posterDisplayTitle => 'كۆرسىتىش';

  @override
  String get posterImageType => 'رەسىم تىپى';

  @override
  String get imageTypePoster => 'پوستېر';

  @override
  String get imageTypeThumbnail => 'كىچىك كۆرۈنۈش';

  @override
  String get imageTypeBanner => 'بايراق';

  @override
  String get playlistAddFailed => 'قويۇش تىزىملىكىگە قوشۇلمىدى';

  @override
  String get playlistCreateFailed => 'قويۇش تىزىملىكى قۇرالمىدى';

  @override
  String get playlistNew => 'يېڭى قويۇش تىزىملىكى';

  @override
  String get playlistCreate => 'قۇرۇش';

  @override
  String get playlistCreateNew => 'يېڭى قويۇش تىزىملىكى قۇرۇش';

  @override
  String get playlistNoneFound => 'قويغۇچ تىزىملىكى تېپىلمىدى';

  @override
  String get addToPlaylist => 'قويۇش تىزىملىكىگە قوشۇڭ';

  @override
  String get lyricsNotAvailable => 'تېكىست يوق';

  @override
  String get upNext => 'كېيىنكىسى';

  @override
  String get playNext => 'كېيىنكى ئوينى';

  @override
  String get stillWatchingContent => 'قويۇش توختىتىلدى. ھازىرمۇ كۆرۈۋاتامسىز؟';

  @override
  String get stillWatchingStop => 'توختىتىش';

  @override
  String get stillWatchingContinue => 'داۋاملاشتۇر';

  @override
  String skipSegment(String segment) {
    return '$segment دىن ئاتلاش';
  }

  @override
  String get liveTv => 'بىۋاسىتە تېلېۋىزىيە';

  @override
  String get continueWatchingAndNextUp => 'داۋاملىق كۆرۈش ۋە كېيىنكى باسقۇچ';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'چۈشۈرۈلۈۋاتىدۇ $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName چۈشۈرۈلۈۋاتىدۇ';
  }

  @override
  String get nextEpisode => 'كېيىنكى بۆلۈم';

  @override
  String get moreFromThisSeason => 'بۇ پەسىلدىن تېخىمۇ كۆپ';

  @override
  String get playerTooltipPlaybackSpeed => 'قويۇش سۈرئىتى';

  @override
  String get playerTooltipCastControls => 'كونترول كونتروللىرى';

  @override
  String get playerTooltipPlaybackQuality => 'بىت نىسبىتى';

  @override
  String get playerTooltipEnterFullscreen => 'پۈتۈن ئېكراننى كىرگۈزۈڭ';

  @override
  String get playerTooltipExitFullscreen => 'پۈتۈن ئېكراندىن چىقىڭ';

  @override
  String get playerTooltipFloatOnTop => 'ئۈستىدە لەيلەپ تۇرۇڭ';

  @override
  String get playerTooltipExitFloatOnTop => 'ئۈستىدىكى لەيلىمىنى چەكلەڭ';

  @override
  String get playerTooltipLockLandscape => 'قۇلۇپ مەنزىرىسى';

  @override
  String get playerTooltipUnlockOrientation => 'ئايلىنىشقا يول قويۇڭ';

  @override
  String get playerTooltipPrevious => 'ئالدىنقى';

  @override
  String get playerTooltipSeekBack => 'قايتا ئىزدەڭ';

  @override
  String get playerTooltipSeekForward => 'ئالدىغا قاراپ بېقىڭ';

  @override
  String get contextMenuMarkWatched => 'كۆزىتىلگەندەك بەلگە';

  @override
  String get contextMenuMarkUnwatched => 'كۆزىتىلمىگەن دەپ بەلگە قويۇڭ';

  @override
  String get contextMenuAddToFavorites => 'ياقتۇرىدىغانلارغا قوشۇڭ';

  @override
  String get contextMenuRemoveFromFavorites => 'ياقتۇرىدىغانلاردىن ئۆچۈرۈڭ';

  @override
  String get contextMenuGoToSeries => 'يۈرۈشلۈككە بېرىڭ';

  @override
  String get contextMenuHideFromContinueWatching =>
      'كۆرۈشنى داۋاملاشتۇرۇشتىن يوشۇرۇش';

  @override
  String get contextMenuHideFromNextUp => 'كېيىنكىسىدىن يوشۇرۇش';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'توپلامغا قوشۇش';

  @override
  String get settingsAdministrationSubtitle =>
      'مۇلازىمېتىر باشقۇرۇش تاختىسىغا كىرىڭ';

  @override
  String get settingsAccountSecurity => 'ھېسابات ۋە بىخەتەرلىك';

  @override
  String get settingsAccountSecuritySubtitle =>
      'دەلىللەش ، PIN كودى ۋە ئاتا-ئانىلارنىڭ كونتروللۇقى';

  @override
  String get settingsPersonalization => 'خاسلاشتۇرۇش';

  @override
  String get settingsPersonalizationSubtitle =>
      'تېما ، يول باشلاش ، ئائىلە قۇرلىرى ۋە كۈتۈپخانىنىڭ كۆرۈنۈشچانلىقى';

  @override
  String get settingsDynamicContent => 'ھەرىكەتچان مەزمۇن';

  @override
  String get settingsDynamicContentSubtitle => 'Media Bar ۋە كۆرۈنۈش قاپلاش';

  @override
  String get settingsPlaybackSyncplay => 'قويۇش ۋە SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'ئاۋاز / سىن تەڭشىكى ، تېما ، چۈشۈرۈش ۋە SyncPlay كونتروللىرى';

  @override
  String get settingsIntegrationsSubtitle =>
      'تەڭشەك ماسقەدەملەش، بايقاش، باھالاش ۋە باشقىلار';

  @override
  String get settingsAboutSubtitle =>
      'ئەپ نۇسخىسى ، قانۇنىي ئۇچۇرلار ۋە ئىناۋەت';

  @override
  String get settingsAuthenticationSection => 'كىملىك دەلىللەش';

  @override
  String get settingsSortServersBy => 'مۇلازىمېتىرلارنى تەرتىپلەش';

  @override
  String get settingsLastUsed => 'ئاخىرقى قېتىم ئىشلىتىلگەن';

  @override
  String get settingsAlphabetical => 'ئېلىپبە';

  @override
  String get settingsConnectionSection => 'ئۇلىنىش';

  @override
  String get settingsAllowSelfSignedCerts =>
      'ئۆزى ئىمزالانغان گۇۋاھنامىلەرگە يول قويۇش';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'ئۆزى ئىمزالانغان ياكى شەخسىي CA TLS گۇۋاھنامىسى ئىشلىتىدىغان مۇلازىمېتىرلارغا ئىشىنىدۇ. پەقەت ئۆزىڭىز باشقۇرىدىغان مۇلازىمېتىرلار ئۈچۈنلا قوزغىتىڭ. بۇ بارلىق ئۇلىنىشلاردا گۇۋاھنامە دەلىللەشنى تاقايدۇ.';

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
  String get settingsPrivacyAndSafetySection => 'شەخسىيەت ۋە بىخەتەرلىك';

  @override
  String get settingsBlockedRatings => 'چەكلەنگەن باھا';

  @override
  String get settingsGeneralStyle => 'ئادەتتىكى ئۇسلۇب';

  @override
  String get settingsGeneralStyleSubtitle =>
      'تېما تەلەپپۇزى ، ئارقا كۆرۈنۈش ، كۆرگەن كۆرسەتكۈچ ۋە تېما مۇزىكىسى';

  @override
  String get settingsDetailsScreen => 'تەپسىلات ئېكرانى';

  @override
  String get settingsDetailsScreenSubtitle =>
      'ئۇسلۇب، تەگلىك گۇڭگالاشتۇرۇش ۋە بەتكۈچ ھەرىكىتى';

  @override
  String get settingsHomePage => 'باش بەت';

  @override
  String get settingsHomePageSubtitle =>
      'بۆلەكلەر ، رەسىم تىپلىرى ، قاپلاش ۋە مېدىيا ئالدىن كۆرۈش';

  @override
  String get settingsLibrariesSubtitle =>
      'كۈتۈپخانىنىڭ كۆرۈنۈشچانلىقى ، ھۆججەت قىسقۇچ كۆرۈنۈشى ۋە كۆپ مۇلازىمېتىر ھەرىكىتى';

  @override
  String get settingsTwentyFourHourClock => '24 سائەتلىك سائەت';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'سائەت كۆرسىتىلگەن يەردە 24 سائەت ۋاقىت فورماتىنى ئىشلىتىڭ';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'يولباشچى ستونىدا ئالماشتۇرۇش كۇنۇپكىسىنى كۆرسىتىڭ';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'يولباشچى ستونىدا ژانىر كۇنۇپكىسىنى كۆرسىتىڭ';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'يولباشچى ستونىدا ياقتۇرىدىغان كۇنۇپكىنى كۆرسىتىڭ';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'يولباشچى ستونىدىكى كۈتۈپخانىلار كۇنۇپكىسىنى كۆرسەت';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'بايقاش كۇنۇپكىسىنى يولباشچى بالداقتا كۆرسىتىش';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'ئۈستى يولباشچى بالداقتا تېكىست خەتلىرىنى ھەمىشە كۆرسىتىش';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'ھەر بىر كۈتۈپخانىنىڭ باش بېتىنىڭ كۆرۈنۈشىنى توغرىلاڭ. ئۆزگەرتىشنىڭ كۈچكە ئىگە بولۇشى ئۈچۈن Moon TV نى قايتا قوزغىتىڭ.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'مېدىيا بالدىقى ۋە يەرلىك ئالدىن كۆرۈشلەر';

  @override
  String get settingsVisualOverlays => 'كۆرۈنۈش قاپلىمىلىرى';

  @override
  String get settingsSeasonalSurprise => 'پەسىل خاراكتېرلىك ھەيران قېلىش';

  @override
  String get settingsMetadataAndRatings => 'مېتا ئۇچۇر ۋە باھالار';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase powers server-side integrations including additional rating sources, Discover requests, and synced preferences.';

  @override
  String get settingsOfflineDownloads => 'تورسىز چۈشۈرۈش';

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
  String get settingsHigh => 'ئېگىز';

  @override
  String get settingsLow => 'تۆۋەن';

  @override
  String get settingsCustomPath => 'ئىختىيارى يول';

  @override
  String get settingsEnterDownloadFolderPath =>
      'چۈشۈرۈش قىسقۇچ يولىنى كىرگۈزۈڭ';

  @override
  String get settingsConcurrentDownloads => 'ماس قەدەملىك چۈشۈرۈش';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'بىراقلا چۈشۈرەلەيدىغان ئەڭ كۆپ تۈر.';

  @override
  String get settingsAppInfo => 'ئەپ ئۇچۇرى';

  @override
  String get settingsJoinDiscord => 'Discord غا قوشۇلۇڭ';

  @override
  String get settingsJoinDiscordSubtitle => 'مەھەللە بىلەن پاراڭلىشىڭ';

  @override
  String get settingsJoinTheDiscord => 'Discord غا قوشۇلۇڭ';

  @override
  String get settingsSupportMoonfin => 'Moon TV نى قوللاڭ';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'ئىجادىيەتچىگە بىر چىنە قەھۋە ئىئانە قىلىڭ';

  @override
  String get settingsLegal => 'قانۇنىي ئۇچۇرلار';

  @override
  String get settingsLicenses => 'ئىجازەتنامە';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'ئوچۇق كودلۇق ئىجازەتنامە ئۇقتۇرۇشى';

  @override
  String get settingsPrivacyPolicy => 'مەخپىيەتلىك تۈزۈمى';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Moon TV سانلىق مەلۇماتلىرىڭىزنى قانداق بىر تەرەپ قىلىدۇ';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'يېڭىلانمىلارنى تەكشۈرۈڭ';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Moon TV نىڭ ئەڭ يېڭى تارقىتىلغانلىقىنى تەكشۈرۈڭ';

  @override
  String get settingsPoweredByFlutter => 'Flutter تەرىپىدىن ئىشلەنگەن';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# ئىجازەتنامە ئۇقتۇرۇشى',
      one: '# ئىجازەتنامە ئۇقتۇرۇشى',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter => 'Shuffle مەزمۇن تىپى سۈزگۈچ';

  @override
  String get settingsVideoPlaybackPreferences => 'سىن قويۇش مايىللىقى';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'يادرولۇق سىن ماتورى ۋە ئاقما سۈپەت تەڭشىكى';

  @override
  String get settingsAudioPreferences => 'ئاۋازلىق مايىللىق';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'ئاۋاز يولى ، بىر تەرەپ قىلىش ۋە ئۆتكەلدىن ئۆتۈش تاللانمىلىرى';

  @override
  String get settingsAutomationAndQueue => 'ئاپتوماتلاشتۇرۇش ۋە ئۆچرەت';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'ئاپتوماتىك قويۇش ۋە تەرتىپلەش';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'سۈپەت ، ساقلاش چەكلىمىسى ۋە ئۆچرەت چوڭلۇقىنى چۈشۈرۈڭ';

  @override
  String get settingsSyncplaySubtitle =>
      'گۇرۇپپا يىغىنلىرىنىڭ ماس قەدەملىك لوگىكىسى';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'ئالاھىدە قويغۇچ ئىقتىدارلىرى. ئېھتىيات بىلەن ئىشلىتىڭ ، چۈنكى بەزى تاللاشلار قويۇش مەسىلىلىرىنى كەلتۈرۈپ چىقىرىشى مۇمكىن';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Intros ۋە Outros نى ئاتلاپ ئۆتۈپ كېتەمسىز؟';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'مېدىيا بۆلىكى تەتۈر ساناش';

  @override
  String get settingsProgressBar => 'ئىلگىرىلەش بالدىقى';

  @override
  String get settingsTimer => 'ۋاقىت ساناقچىسى';

  @override
  String get settingsBoth => 'ھەر ئىككىلىسى';

  @override
  String get settingsNone => 'يوق';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'تېز ئىشلەتكۈچى';

  @override
  String get settingsSkip => 'ئاتلاش';

  @override
  String get settingsDoNothing => 'ھېچ ئىش قىلماڭ';

  @override
  String get settingsMaxBitrateDescription =>
      'Cap the streaming bitrate. Anything above it is converted to fit.';

  @override
  String get settingsMaxResolutionDescription =>
      'Limit the maximum resolution the player will request. Anything sharper is converted down to it.';

  @override
  String get settingsPlayerZoomDescription =>
      'سىننى ئېكرانغا قانداق ماسلاشتۇرۇش كېرەك.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'قويۇش ماتورى (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'ئاندىرويىد تېلېۋىزور ئۈسكۈنىلىرىدە سۈكۈتتىكى قويۇش ماتورىنى تاللاڭ. كېيىنكى قېتىملىق قويۇش يىغىنىغا ئۆزگەرتىشلەر قوللىنىلىدۇ.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (تەۋسىيە قىلىنغان)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (مىراس)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision چۈشۈش';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision كودلاش ئۈسكۈنىسى بولمىغان ئۈسكۈنىلەردە Dolby Vision ماۋزۇسىنىڭ ھەرىكىتى.';

  @override
  String get settingsAskEachTime => 'ھەر قېتىم سوراڭ';

  @override
  String get settingsPreferHdr10Fallback => 'HDR10 چۈشۈشنى ياخشى كۆرۈڭ';

  @override
  String get settingsPreferServerTranscode => 'ماس نۇسخىنى ئالدىن تاللاش';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision ئارخىپى 7 بىۋاسىتە ئويۇن';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Dolby Vision ئارخىپى 7 كۈچەيتمە قەۋەت ئېقىمىنىڭ بىۋاسىتە ئوينىشى كېرەكلىكىنى كونترول قىلىدۇ.';

  @override
  String get settingsAutoAftkrtEnabled => 'ئاپتوماتىك (AFTKRT قوزغىتىلدى)';

  @override
  String get settingsEnabledOnThisDevice => 'بۇ ئۈسكۈنىدە قوزغىتىلدى';

  @override
  String get settingsDisabledPreferTranscode =>
      'چەكلەنگەن (transcode نى ياخشى كۆرۈڭ)';

  @override
  String get settingsResumeRewindDescription =>
      'قويۇشنى ئەسلىگە كەلتۈرگەندە (داۋاملىق كۆرۈشنى ياكى مېدىيا تۈر بېتىدىن) ، قانچە سېكۇنتنى قايتۇرۇش كېرەك؟';

  @override
  String get settingsUnpauseRewindDescription =>
      'ۋاقىتلىق توختىتىش كۇنۇپكىسىنى باسقاندىن كېيىن قايتا ئويناشنى ئەسلىگە كەلتۈرگەندە ، قانچە سېكۇنت قايتىشى كېرەك؟';

  @override
  String get settingsSkipBackLengthDescription =>
      'كەينىگە قايتۇرۇش كۇنۇپكىسىنى باسقاندىن كېيىن قانچە سېكۇنت كەينىگە سەكرىگىلى بولىدۇ.';

  @override
  String get settingsOneSecond => '1 سېكۇنت';

  @override
  String get settingsThreeSeconds => '3 سېكۇنت';

  @override
  String get settingsFortyFiveSeconds => '45 سېكۇنت';

  @override
  String get settingsSixtySeconds => '60 سېكۇنت';

  @override
  String get settingsSkipForwardLengthDescription =>
      'تېز ئىلگىرىلەش كۇنۇپكىسىنى باسقاندىن كېيىن قانچە سېكۇنت سەكرەش.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 دىن سىرتقى كود يەشكۈچ';

  @override
  String get settingsCinemaMode => 'كىنوخانا ھالىتى';

  @override
  String get settingsCinemaModeSubtitle =>
      'ئاساسلىق ئىقتىداردىن بۇرۇن يول باشلاش / ئالدىن ئويناش';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'كېڭەيتىلگەن بۆلەك سەنئەت ئەسەرلىرى ۋە تەسۋىرلىرى تولۇق كارتىنى كۆرسىتىدۇ. Minimal ئىخچام تەتۈر ساناقنى كۆرسىتىدۇ. چەكلەنگەنلەر ئەسكەرتىشنى پۈتۈنلەي يوشۇرىدۇ.';

  @override
  String get settingsShort => 'قىسقا';

  @override
  String get settingsLong => 'ئۇزۇن';

  @override
  String get settingsVeryLong => 'بەك ئۇزۇن';

  @override
  String get settingsVideoStartDelay => 'سىن باشلىنىش كېچىكتۈرۈشى';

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
  String get settingsLiveTvDirect => 'بىۋاسىتە تېلېۋىزىيەنى بىۋاسىتە قويۇش';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'نەق مەيدان تېلېۋىزىيە ئۈچۈن بىۋاسىتە قويۇشنى قوزغىتىڭ';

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
  String get settingsOpenGroups => 'گۇرۇپپىلارنى ئېچىڭ';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay گۇرۇپپىسىنى قۇرۇش ، قوشۇش ياكى باشقۇرۇش';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay قوزغىتىلدى';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'گۇرۇپپا كۆرۈش ئىقتىدارىنى قوزغىتىڭ';

  @override
  String get settingsSyncplayButton => 'SyncPlay كۇنۇپكىسى';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'يولباشچى ستونىدا SyncPlay كۇنۇپكىسىنى كۆرسەت';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'ئالىي تۈزىتىش';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'ئىنچىكە ماس قەدەملىك لوگىكىنى قوزغىتىڭ';

  @override
  String get settingsSyncplaySyncCorrection => 'ماسقەدەملەش';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'ماس قەدەمدە تۇرۇش ئۈچۈن قويۇشنى ئاپتوماتىك تەڭشەڭ';

  @override
  String get settingsSyncplaySpeedToSync => 'ماسقەدەملەش';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'ماس قەدەمدە قويۇش سۈرئىتىنى تەڭشەشنى ئىشلىتىڭ';

  @override
  String get settingsSyncplaySkipToSync => 'ماسقەدەملەش';

  @override
  String get settingsSyncplaySkipToSyncSubtitle => 'ماسقەدەملەشنى ئىزدەڭ';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'ئەڭ تۆۋەن سۈرئەت كېچىكىشى';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'ئەڭ تېز سۈرئەتنى كېچىكتۈرۈش';

  @override
  String get settingsSyncplaySpeedDuration => 'سۈرئەت ۋاقتى';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'ئەڭ تۆۋەن ئاتلاپ كېچىكىش';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay قوشۇمچە Offset';

  @override
  String get onNow => 'ھازىر';

  @override
  String get collections => 'توپلام';

  @override
  String get lastPlayed => 'ئەڭ ئاخىرقى قويۇلغان';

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
    return 'يېقىندا تارقىتىلغان $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'كېيىنكى بۆلۈمنى ئاپتوماتىك قويۇش';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'كېيىنكى بۆلۈم بار بولسا ئۆزلۈكىدىن قويىدۇ.';

  @override
  String get skipSilenceTitle => 'جىمجىتلىقتىن ئاتلاش';

  @override
  String get skipSilenceSubtitle =>
      'ئېقىم قوللىغاندا ئۈنسىز ئاۋاز بۆلەكلىرىدىن ئۆزلۈكىدىن ئاتلايدۇ.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'سىرتقى ئاۋاز ئۈنۈملىرىگە يول قويۇش';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'تەڭشىگۈچ ۋە ئۈنۈم ئەپلىرىنىڭ (مەسىلەن Wavelet) Media3 قويۇش سېئانسلىرىغا ئۇلىنىشىغا يول قويىدۇ.';

  @override
  String get disableTunnelingTitle => 'تونېللاشنى تاقاش';

  @override
  String get disableTunnelingSubtitle =>
      'تونېلسىز قويۇشقا زورلايدۇ. تونېللىق ئاۋاز/سىن ئۈزۈلۈشى بار ئۈسكۈنىلەردە پايدىلىق.';

  @override
  String get enableTunnelingTitle => 'تونېللاشنى قوزغىتىش';

  @override
  String get enableTunnelingSubtitle =>
      'ئالىي تەڭشەك. ئاۋاز ۋە سىننى ماسلاشقان قاتتىق دېتال يولى ئارقىلىق ئۆتكۈزىدۇ. بەزى ئۈسكۈنىلەردە ئاۋاز/سىن ئۈزۈلۈشى پەيدا قىلغاچقا، سۈكۈتتە تاقاق.';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision profile 7 نى HEVC قا خەرىتىلەش';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Dolby Vision profile 7 ئېقىملىرىنى DV يوق ئۈسكۈنىلەردە HDR10 غا ماس HEVC سۈپىتىدە قويىدۇ.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'سىڭدۈرۈلگەن ئېكران خېتى ئۇسلۇبلىرىنى ئىشلىتىش';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'ئېكران خېتى يولىغا سىڭدۈرۈلگەن رەڭ، خەت نۇسخىسى ۋە ئورۇنلاشتۇرۇشنى قوللىنىدۇ. ئۆزىڭىزنىڭ ئۇسلۇب مايىللىقلىرىنى ئىشلىتىش ئۈچۈن تاقاڭ.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'سىڭدۈرۈلگەن ئېكران خېتى خەت چوڭلۇقىنى ئىشلىتىش';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'ئېكران خېتى يولىغا سىڭدۈرۈلگەن خەت چوڭلۇقى ئۇچۇرلىرىنى قوللىنىدۇ. ئۇسلۇب مايىللىقىڭىزدىكى ئېكران خېتى چوڭلۇقىنى ئىشلىتىش ئۈچۈن تاقاڭ.';

  @override
  String get showMediaDetailsOnLibraryPage => 'مېدىيا تەپسىلاتلىرىنى كۆرسىتىش';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'ئامبار بەتلىرىنىڭ ئۈستىدە تاللانغان تۈرنىڭ تەپسىلاتلىرىنى كۆرسىتىدۇ.';

  @override
  String get hideBackdropsInLibraries =>
      'كۆرگەندە تەگلىك رەسىملىرى يوشۇرۇلسۇنمۇ؟';

  @override
  String get useDetailedSubHeadings => 'تەپسىلىي تارماق ماۋزۇلارنى ئىشلىتىش';

  @override
  String get useDetailedSubHeadingsDescription =>
      'ئامبار بەتلىرىدە تەپسىلىي ياكى ئاددىي تارماق قۇرنى كۆرسىتىدۇ.';

  @override
  String get savedThemesDeleteDialogTitle => 'ساقلانغان تېما ئۆچۈرۈلسۇنمۇ؟';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return '«$themeName» بۇ ئۈسكۈنىنىڭ غەملىكىدىن چىقىرىۋېتىلسۇنمۇ؟';
  }

  @override
  String get themeStore => 'تېما دۇكىنى';

  @override
  String get themeStoreSubtitle => 'جامائەت تېمىلىرىنى كۆرۈپ ساقلاڭ';

  @override
  String get themeStoreDescription =>
      'تېمىنى ساقلىسىڭىز، باشقا ساقلانغان تېمىلىرىڭىزدەك ئىشلىتەلەيسىز.';

  @override
  String get themeStoreEmpty => 'ھازىرچە تېما يوق.';

  @override
  String get themeStoreLoadFailed =>
      'تېما دۇكىنىنى يۈكلىگىلى بولمىدى. ئۇلىنىشىڭىزنى تەكشۈرۈپ قايتا سىناڭ.';

  @override
  String get themeStoreSave => 'ساقلاش';

  @override
  String get themeStoreSaveAndApply => 'ساقلاپ قوللىنىش';

  @override
  String get themeStoreSaved => 'ساقلاندى';

  @override
  String get themeStoreInvalidMessage => 'بۇ تېمىنى يۈكلىگىلى بولمىدى.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '«$themeName» ساقلاندى.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '«$themeName» بۇ ئۈسكۈنىدىن ئۆچۈرۈلدى.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '«$themeName» نى ئۆچۈرگىلى بولمىدى.';
  }

  @override
  String get savedThemesTitle => 'ساقلانغان تېمىلار';

  @override
  String get savedThemesDescription =>
      'بۇلار نۆۋەتتىكى مۇلازىمېتىردىن چۈشۈرۈلگەن تېمىلار. ئۆچۈرسىڭىز پەقەت بۇ يەرلىك نۇسخىلا چىقىرىۋېتىلىدۇ.';

  @override
  String get savedThemesEmpty =>
      'بۇ مۇلازىمېتىر ئۈچۈن ساقلانغان تېما تېپىلمىدى.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • ھازىر ئاكتىپ';
  }

  @override
  String get savedThemesDeleteTooltip => 'ساقلانغان تېمىنى ئۆچۈرۈش';

  @override
  String get savedThemesManageSubtitle =>
      'بۇ ئۈسكۈنىگە چۈشۈرۈلگەن تېمىلارنى باشقۇرۇش';

  @override
  String get themeEditor => 'تېما تەھرىرلىگۈچ';

  @override
  String get themeEditorSubtitle =>
      'Moonfin تېما تەھرىرلىگۈچىنى تور كۆرگۈچىڭىزدە ئېچىش';

  @override
  String get homeScreen => 'باش ئېكران';

  @override
  String get bottomBar => 'ئاستى بالداق';

  @override
  String get homeRowsStyleClassic => 'كلاسسىك';

  @override
  String get homeRowsStyleModern => 'زامانىۋى';

  @override
  String get homeRowsSection => 'باش بەت قۇرلىرى';

  @override
  String get homeRowDisplay => 'باش بەت قۇرى كۆرسىتىلىشى';

  @override
  String get homeRowSections => 'باش بەت قۇر بۆلەكلىرى';

  @override
  String get homeRowToggles => 'باش بەت قۇر ئۈزچاتلىرى';

  @override
  String get homeRowTogglesSubtitle =>
      'ئامبار ئاساسىدىكى باش بەت قۇر تۈرلىرىنى قوزغىتىڭ ياكى تاقاڭ';

  @override
  String get homeRowTogglesDescription =>
      'باش بەت بۆلەكلىرىدە قۇرلارنى كۆرسىتىش ئۈچۈن تۆۋەندىكى ئۈزچاتلارنى قوزغىتىڭ.';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'كلاسسىك ھەر قۇرنىڭ رەسىم تىپى ۋە ئۇچۇر قاپلىمىسىنى ساقلايدۇ. زامانىۋى بوي پوستېردىن تەگلىككە ئۆتىدىغان قۇرلارنى ئىشلىتىدۇ.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'ئامراقلار قۇرلىرىنى كۆرسىتىش';

  @override
  String get displayFavoritesRowsSubtitle =>
      'باش بەت بۆلەكلىرىدە ئامراق كىنولار، تىياتىرلار ۋە باشقا ئامراق قۇرلارنى كۆرسىتىدۇ.';

  @override
  String get favoritesRowSorting => 'ئامراقلار قۇرى تەرتىپلىنىشى';

  @override
  String get favoritesRowSortingDescription =>
      'ئامراقلار قۇرلىرىنى قوشۇلغان چېسلا، تارقىتىلغان چېسلا، ئېلىپبە تەرتىپى ۋە باشقىلار بويىچە تەرتىپلەيدۇ.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'توپلام قۇرلىرىنى كۆرسىتىش';

  @override
  String get displayCollectionsRowsSubtitle =>
      'باش بەت بۆلەكلىرىدە توپلام قۇرلىرىنى كۆرسىتىدۇ.';

  @override
  String get collectionsRowSorting => 'توپلام قۇرى تەرتىپلىنىشى';

  @override
  String get collectionsRowSortingDescription =>
      'توپلام قۇرلىرىنى قوشۇلغان چېسلا، تارقىتىلغان چېسلا، ئېلىپبە تەرتىپى ۋە باشقىلار بويىچە تەرتىپلەيدۇ.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'ژانىر قۇرلىرىنى كۆرسىتىش';

  @override
  String get displayGenresRowsSubtitle =>
      'باش بەت بۆلەكلىرىدە ژانىر قۇرلىرىنى كۆرسىتىدۇ.';

  @override
  String get genresRowSorting => 'ژانىر قۇرى تەرتىپلىنىشى';

  @override
  String get genresRowSortingDescription =>
      'ژانىر قۇرلىرىنى قوشۇلغان چېسلا، تارقىتىلغان چېسلا، ئېلىپبە تەرتىپى ۋە باشقىلار بويىچە تەرتىپلەيدۇ.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'ژانىر قۇرى تۈرلىرى';

  @override
  String get genresRowItemsDescription =>
      'ژانىر قۇرلىرىدا كىنو، تىياتىر ياكى ھەر ئىككىسىنى كۆرسىتىدۇ.';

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
  String get displayPlaylistsRows => 'قويۇش تىزىملىكى قۇرلىرىنى كۆرسىتىش';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'باش بەت بۆلەكلىرىدە قويۇش تىزىملىكى قۇرلىرىنى كۆرسىتىدۇ.';

  @override
  String get playlistsRowSorting => 'قويۇش تىزىملىكى قۇرى تەرتىپلىنىشى';

  @override
  String get playlistsRowSortingDescription =>
      'قويۇش تىزىملىكى قۇرلىرىنى قوشۇلغان چېسلا، تارقىتىلغان چېسلا، ئېلىپبە تەرتىپى ۋە باشقىلار بويىچە تەرتىپلەيدۇ.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'ئاۋاز قۇرلىرىنى كۆرسىتىش';

  @override
  String get displayAudioRowsSubtitle =>
      'باش بەت بۆلەكلىرىدە ئاۋاز قۇرلىرىنى كۆرسىتىدۇ.';

  @override
  String get audioRowsSorting => 'ئاۋاز قۇرلىرى تەرتىپلىنىشى';

  @override
  String get audioRowsSortingDescription =>
      'ئاۋاز قۇرلىرىنى قوشۇلغان چېسلا، تارقىتىلغان چېسلا، ئېلىپبە تەرتىپى ۋە باشقىلار بويىچە تەرتىپلەيدۇ.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'ئاۋاز قويۇش تىزىملىكلىرى';

  @override
  String get appearance => 'كۆرۈنۈش';

  @override
  String get layout => 'ئورۇنلاشتۇرۇش';

  @override
  String get theme => 'تېما';

  @override
  String get keyboard => 'ھەرپتاختا';

  @override
  String get navButtons => 'كۇنۇپكىلار';

  @override
  String get rendering => 'سىزىش';

  @override
  String get mpvConfiguration => 'MPV سەپلىمىسى';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'سىرتقى قويغۇچ ئەپ';

  @override
  String get externalPlayerAppDescription =>
      'ئۇزۇن بېسىپ قويۇش تاللانمىسىنى ئېچىش ئۈچۈن سىرتقى قويغۇچنى تەڭشەڭ';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'قويۇش باشلانغاندا ئەپ تاللىغۇچنى كۆرسىتىدۇ.';

  @override
  String get loadingInstalledPlayers => 'قاچىلانغان قويغۇچلار يۈكلىنىۋاتىدۇ...';

  @override
  String get connection => 'ئۇلىنىش';

  @override
  String get audioTranscodeTarget => 'ئاۋاز كود ئۆزگەرتىش نىشانى';

  @override
  String get passthrough => 'بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get supportedOnThisDevice => 'بۇ ئۈسكۈنە قوللايدۇ';

  @override
  String get notSupportedOnThisDevice => 'بۇ ئۈسكۈنە قوللىمايدۇ';

  @override
  String get mediaPlayerBehavior => 'مېدىيا قويغۇچ ھەرىكىتى';

  @override
  String get playbackEnhancements => 'قويۇش كۈچەيتمىلىرى';

  @override
  String get alwaysOn => 'ھەمىشە ئوچۇق.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'ئاخىرقى قىسىمدىن ئاتلاشنى كېيىنكىسى كۆرسىتىلىشىگە ئالماشتۇرۇش';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'ئاخىرقى قىسىمدىن ئاتلاش كۇنۇپكىسىنىڭ ئورنىغا كېيىنكىسى قاپلىمىسىنى كۆرسىتىدۇ.';

  @override
  String get playerRouting => 'قويغۇچ يۆنىلىشى';

  @override
  String get preferSoftwareDecoders =>
      'يۇمشاق دېتال كودسىزلىغۇچلارنى ئالدىن تاللاش';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'قاتتىق دېتال كودسىزلىغۇچتىن بۇرۇن FFmpeg (ئاۋاز) ۋە libgav1 (AV1) نى ئىشلىتىدۇ. HDMI ئاۋاز بىۋاسىتە ئۆتكۈزۈش بۇزۇلسا تاقاڭ.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV دا سىن قويۇشنى تاللانغان سىرتقى ئەپتە ئاچىدۇ.';

  @override
  String get automaticQueuing => 'ئاپتوماتىك ئۆچرەتكە قوشۇش';

  @override
  String get preferSdhSubtitles => 'SDH ئېكران خېتىنى ئالدىن تاللاش';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'ئۆزلۈكىدىن تاللىغاندا SDH/CC ئېكران خېتى يوللىرىنى ئالدىنقى ئورۇنغا قويىدۇ.';

  @override
  String get webDiagnostics => 'تور دىئاگنوزى';

  @override
  String get webDiagnosticsTitle => 'Moon TV تور دىئاگنوزى';

  @override
  String get webDiagnosticsIntro =>
      'بۇ بەتنى تور كۆرگۈچ ئۇلىنىش مەسىلىلىرىنى (CORS، ئارىلاش مەزمۇن ۋە بايقاش تەڭشەكلىرى) دىئاگنوز قىلىشقا ئىشلىتىڭ.';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'ئارىلاش مەزمۇن خاتالىقى بايقالدى';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS/Preflight خاتالىقى بايقالدى';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV بىر HTTPS بەتنىڭ HTTP مۇلازىمېتىر URL ئادرېسىنى چاقىرماقچى بولغانلىقىنى بايقىدى. تور كۆرگۈچلەر بۇ تەلەپنى مۇلازىمېتىرىڭىزغا يېتىشتىن بۇرۇن توسىدۇ.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV كۆپىنچە مېدىيا مۇلازىمېتىرىدا CORS ياكى preflight قېشى كەم بولغاندا كۆرۈلىدىغان تور كۆرگۈچ دەرىجىلىك تەلەپ خاتالىقىنى بايقىدى.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'نىشان URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'تەپسىلات: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'نۆۋەتتىكى ئىجرا مۇھىتى';

  @override
  String get webDiagnosticsOrigin => 'Origin';

  @override
  String get webDiagnosticsScheme => 'Scheme';

  @override
  String get webDiagnosticsPluginMode => 'قىستۇرما ھالىتى';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC سايىلەش';

  @override
  String get webDiagnosticsForcedServerUrl => 'مەجبۇرىي مۇلازىمېتىر URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'سۈكۈتتىكى مۇلازىمېتىر URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'بايقاش ۋاكالەتچى URL';

  @override
  String get notConfigured => 'سەپلەنمىگەن';

  @override
  String get webDiagnosticsMixedContent => 'ئارىلاش مەزمۇن';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'بۇ بەت HTTPS ئارقىلىق يۈكلەنگەن، ئەمما سەپلەنگەن بىر ياكى بىرنەچچە URL بولسا HTTP. تور كۆرگۈچلەر HTTPS بەتلەرنىڭ HTTP API چاقىرىشىنى توسىدۇ.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'ھەل قىلىش: مېدىيا مۇلازىمېتىرىڭىز ياكى ۋاكالەتچى ئېغىزىڭىزنى HTTPS ئارقىلىق تەمىنلەڭ، ياكى Moon TV نى پەقەت ئىشەنچلىك يەرلىك تورلاردىلا HTTP ئارقىلىق ئېچىڭ.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'نۆۋەتتىكى ئىجرا تەڭشەكلىرىدىن ئېنىق ئارىلاش مەزمۇن سەپلىمىسى بايقالمىدى.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS تەكشۈرۈش تىزىملىكى';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• تور كۆرگۈچ Origin نى Access-Control-Allow-Origin غا كىرگۈزۈڭ.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Authorization، X-Emby-Authorization ۋە X-Emby-Token نى Access-Control-Allow-Headers غا كىرگۈزۈڭ.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• ئېقىم قويۇش ۋە ئاتلاش ئۈچۈن Content-Range ۋە Accept-Ranges نى ئاشكارىلاڭ.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS preflight تەلەپلىرىگە 204 قايتۇرۇڭ.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'قاش مىسال پارچىسى (nginx ئۇسلۇبى)';

  @override
  String get note => 'ئەسكەرتىش';

  @override
  String get webDiagnosticsNonWebNote =>
      'بۇ دىئاگنوز بېتى تور نەشرى ئۈچۈن. باشقا سۇپىدا كۆرۈۋاتقان بولسىڭىز، بۇ تەكشۈرۈشلەر ماس كەلمەسلىكى مۇمكىن.';

  @override
  String get backToServerSelect => 'مۇلازىمېتىر تاللاشقا قايتىش';

  @override
  String get signOutAllUsers => 'بارلىق ئىشلەتكۈچىلەرنى چىقىرىش';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'مىكروفون ھوقۇقى مەڭگۈلۈك رەت قىلىنغان. سىستېما تەڭشەكلىرىدىن قوزغىتىڭ.';

  @override
  String get voiceSearchPermissionRequired =>
      'ئاۋازلىق ئىزدەشكە مىكروفون ھوقۇقى كېرەك.';

  @override
  String get voiceSearchNoMatch => 'ئېنىق ئاڭلانمىدى. قايتا سىناڭ.';

  @override
  String get voiceSearchNoSpeechDetected => 'سۆز بايقالمىدى.';

  @override
  String get voiceSearchMicrophoneError => 'مىكروفون خاتالىقى.';

  @override
  String get voiceSearchNeedsInternet => 'ئاۋازلىق ئىزدەشكە تور كېرەك.';

  @override
  String get voiceSearchServiceBusy =>
      'ئاۋاز مۇلازىمىتى ئالدىراش. قايتا سىناڭ.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'مىكروفون ھوقۇقى مەڭگۈلۈك رەت قىلىنغان.';

  @override
  String get microphonePermissionDenied => 'مىكروفون ھوقۇقى رەت قىلىندى.';

  @override
  String get speechRecognitionUnavailable =>
      'بۇ ئۈسكۈنىدە سۆز تونۇش ئىقتىدارى يوق.';

  @override
  String get openIosRoutePicker => 'iOS يۆنىلىش تاللىغۇچنى ئېچىش';

  @override
  String get airPlayRoutePickerUnavailable =>
      'بۇ ئۈسكۈنىدە AirPlay يۆنىلىش تاللىغۇچ يوق.';

  @override
  String get videos => 'سىنلار';

  @override
  String get trailers => 'ئالدىن كۆرۈنۈشلەر';

  @override
  String get programs => 'پروگراممىلار';

  @override
  String get songs => 'ناخشىلار';

  @override
  String get photoAlbums => 'سۈرەت ئالبوملىرى';

  @override
  String get photos => 'سۈرەتلەر';

  @override
  String get people => 'كىشىلەر';

  @override
  String get recentlyReleasedEpisodes => 'يېقىندا تارقىتىلغان بۆلۈملەر';

  @override
  String get watchAgain => 'قايتا كۆرۈش';

  @override
  String get guestAppearances => 'مېھمان روللىرى';

  @override
  String get appearancesSeerr => 'قاتناشقان ئەسەرلەر';

  @override
  String get crewContributionsSeerr => 'خادىم تۆھپىلىرى';

  @override
  String get watchWithGroup => 'گۇرۇپپا بىلەن كۆرۈش';

  @override
  String get errors => 'خاتالىقلار';

  @override
  String get warnings => 'ئاگاھلاندۇرۇشلار';

  @override
  String get disk => 'دىسكا';

  @override
  String get openInBrowser => 'تور كۆرگۈچتە ئېچىش';

  @override
  String get embeddedBrowserNotAvailable =>
      'بۇ سۇپىدا قىستۇرما تور كۆرگۈچ يوق.';

  @override
  String get adminRestartServerConfirmation =>
      'مۇلازىمېتىرنى راستىنلا قايتا قوزغىتامسىز؟';

  @override
  String get adminShutdownServerConfirmation =>
      'مۇلازىمېتىرنى راستىنلا تاقامسىز؟ ئۇنى قولدا قايتا قوزغىتىشىڭىز كېرەك بولىدۇ.';

  @override
  String get internal => 'ئىچكى';

  @override
  String get idle => 'بىكار';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'ئىشلەتكۈچى تېپىلمىدى';

  @override
  String get adminNoUsersMatchSearch => 'ئىزدىگىنىڭىزگە ماس ئىشلەتكۈچى يوق';

  @override
  String get adminNoDevicesFound => 'ئۈسكۈنە تېپىلمىدى';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'نۆۋەتتىكى سۈزگۈچلەرگە ماس ئۈسكۈنە يوق';

  @override
  String get passwordSet => 'پارول تەڭشەلگەن';

  @override
  String get noPasswordConfigured => 'پارول تەڭشەلمىگەن';

  @override
  String get remoteAccess => 'يىراقتىن زىيارەت';

  @override
  String get localOnly => 'پەقەت يەرلىك';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'مېدىيا ئىستاتىستىكىسىنى يۈكلەش مەغلۇپ بولدى';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'بارلىق مېدىيا ئامبارلىرىنىڭ بىرلەشتۈرۈلگەن ئىستاتىستىكىسى.';

  @override
  String get analyticsTopArtists => 'ئالدىنقى سەنئەتكارلار';

  @override
  String get analyticsTopAuthors => 'ئالدىنقى ئاپتورلار';

  @override
  String get analyticsTopContributors => 'ئالدىنقى تۆھپىكارلار';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ئامبار',
      one: '1 ئامبار',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'بۇ تاللاش ئۈچۈن ئىندېكسلانغان مېدىيا ئومۇمىي سانلىرى تېخى يوق.';

  @override
  String get analyticsLibraryDetails => 'ئامبار تەپسىلاتلىرى';

  @override
  String get analyticsLibraryBreakdown => 'ئامبار تەقسىماتى';

  @override
  String get analyticsNoLibrariesAvailable => 'ئامبار يوق.';

  @override
  String get adminServerAdministrationTitle => 'مۇلازىمېتىر باشقۇرۇش';

  @override
  String get adminServerPathData => 'سانلىق مەلۇمات';

  @override
  String get adminServerPathImageCache => 'رەسىم غەملىكى';

  @override
  String get adminServerPathCache => 'غەملەك';

  @override
  String get adminServerPathLogs => 'خاتىرىلەر';

  @override
  String get adminServerPathMetadata => 'مېتا ئۇچۇر';

  @override
  String get adminServerPathTranscode => 'كود ئۆزگەرتىش';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'بۇ مۇلازىمېتىر ھېچقانداق يول قايتۇرمىدى.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% ئىشلىتىلگەن';
  }

  @override
  String get userActivity => 'ئىشلەتكۈچى پائالىيىتى';

  @override
  String get systemEvents => 'سىستېما ھادىسىلىرى';

  @override
  String get needsAttention => 'دىققەت تەلەپ قىلىدۇ';

  @override
  String get adminDrawerSectionServer => 'مۇلازىمېتىر';

  @override
  String get adminDrawerSectionPlayback => 'قويۇش';

  @override
  String get adminDrawerSectionDevices => 'ئۈسكۈنىلەر';

  @override
  String get adminDrawerSectionAdvanced => 'ئالىي';

  @override
  String get adminDrawerSectionPlugins => 'قىستۇرمىلار';

  @override
  String get adminDrawerSectionLiveTv => 'بىۋاسىتە تېلېۋىزىيە';

  @override
  String get homeVideos => 'ئائىلە سىنلىرى';

  @override
  String get mixedContent => 'ئارىلاش مەزمۇن';

  @override
  String get homeVideosAndPhotos => 'ئائىلە سىنلىرى ۋە سۈرەتلەر';

  @override
  String get mixedMoviesAndShows => 'ئارىلاش كىنو ۋە تىياتىرلار';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'خاتىرىلەنمە تېپىلمىدى';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension ئارخىپىدىن رەسىم بەتلىرى تېپىلمىدى.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'قىستۇرما سىزغۇچ مەغلۇپ بولدى ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB سىزغۇچى مەغلۇپ بولدى ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'ئوقۇغۇچ ئۈچۈن يەرلىك ھۆججەت كەم: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return '$uri دىن كىتاب سانلىق مەلۇماتىنى ئېچىۋاتقاندا HTTP $status';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'ئوقۇغىلى بولىدىغان كىتاب ئېغىزى يوق';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'قوللىمايدىغان كومىكس ئارخىپى فورماتى: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'بۇ سۇپىدا CBR ئاجرىتىش قىستۇرمىسى يوق.';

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
      '.cbr ئارخىپىنى ئاجرىتىش مەغلۇپ بولدى.';

  @override
  String get cb7ExtractionUnavailable =>
      'بۇ سۇپىدا CB7 ئاجرىتىش ئىقتىدارى يوق.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'بۇ سۇپىدا CB7 ئاجرىتىش قىستۇرمىسى يوق.';

  @override
  String get closeGenrePanel => 'ژانىر تاختىسىنى تاقاش';

  @override
  String get loadingShuffle => 'تەرتىپسىز قويۇش يۈكلىنىۋاتىدۇ...';

  @override
  String get libraryShuffleLabel => 'ئامبار تەرتىپسىز قويۇش';

  @override
  String get randomShuffleLabel => 'خالىغانچە تەرتىپسىز قويۇش';

  @override
  String get genresShuffleLabel => 'ژانىر تەرتىپسىز قويۇش';

  @override
  String get autoHdrSwitching => 'ئاپتوماتىك HDR ئالماشتۇرۇش';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR سىن قويۇلغاندا HDR نى ئۆزلۈكىدىن قوزغىتىپ، چېكىنگەندە ئېكران ھالىتىنى ئەسلىگە قايتۇرىدۇ.';

  @override
  String get whenFullscreen => 'پۈتۈن ئېكران بولغاندا';

  @override
  String get changeArtwork => 'بېزەك رەسىمىنى ئۆزگەرتىش';

  @override
  String get missing => 'كەم';

  @override
  String get transcodingLimits => 'كود ئۆزگەرتىش چەكلىمىلىرى';

  @override
  String get clearAllArtworkButton => 'بارلىق بېزەك رەسىملىرى تازىلانسۇنمۇ؟';

  @override
  String get clearAllArtworkWarning =>
      'بارلىق چۈشۈرۈلگەن بېزەك رەسىملىرىنى راستىنلا تازىلامسىز؟';

  @override
  String get confirmClear => 'تازىلاشنى جەزملەش';

  @override
  String confirmClearMessage(String itemType) {
    return 'بۇ $itemType نى راستىنلا تازىلامسىز؟';
  }

  @override
  String get uploadButton => 'يوللامسىز؟';

  @override
  String get resolutionLabel => 'ئېنىقلىق: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'پەقەت كۆرۈنمە يۈز تىلىدىكى بېزەك رەسىملىرىنىلا كۆرسىتىش';

  @override
  String get confirmClearAll => 'ھەممىنى تازىلاشنى جەزملەش';

  @override
  String get imageUploadSuccess => 'رەسىم مۇۋەپپەقىيەتلىك يوللاندى!';

  @override
  String imageUploadFailed(String error) {
    return 'رەسىم يوللاش مەغلۇپ بولدى: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'رەسىمنى تەڭشەش مەغلۇپ بولدى: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'رەسىمنى ئۆچۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'بارلىق بېزەك رەسىملىرىنى تازىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get yes => 'ھەئە';

  @override
  String get posterCategory => 'پوستېر';

  @override
  String get backdropsCategory => 'تەگلىكلەر';

  @override
  String get bannerCategory => 'لەۋھە';

  @override
  String get logoCategory => 'لوگو';

  @override
  String get thumbnailCategory => 'كىچىك كۆرۈنۈش';

  @override
  String get artCategory => 'بېزەك';

  @override
  String get discArtCategory => 'دىسكا بېزىكى';

  @override
  String get screenshotCategory => 'ئېكران كۆرۈنۈشى';

  @override
  String get boxCoverCategory => 'قاپ مۇقاۋىسى';

  @override
  String get boxRearCoverCategory => 'قاپ ئارقا مۇقاۋىسى';

  @override
  String get menuArtCategory => 'تىزىملىك بېزىكى';

  @override
  String get confirmItemPoster => 'پوستېر';

  @override
  String get confirmItemBackdrop => 'تەگلىك';

  @override
  String get confirmItemBanner => 'لەۋھە';

  @override
  String get confirmItemLogo => 'لوگو';

  @override
  String get confirmItemThumbnail => 'كىچىك كۆرۈنۈش';

  @override
  String get confirmItemArt => 'بېزەك';

  @override
  String get confirmItemDiscArt => 'دىسكا بېزىكى';

  @override
  String get confirmItemScreenshot => 'ئېكران كۆرۈنۈشى';

  @override
  String get confirmItemBoxCover => 'قاپ مۇقاۋىسى';

  @override
  String get confirmItemBoxRearCover => 'قاپ ئارقا مۇقاۋىسى';

  @override
  String get confirmItemMenuArt => 'تىزىملىك بېزىكى';

  @override
  String get resolutionAll => 'ھەممىسى';

  @override
  String get resolutionHigh => 'يۇقىرى (1080p+)';

  @override
  String get resolutionMedium => 'ئوتتۇرا (720p)';

  @override
  String get resolutionLow => 'تۆۋەن (<720p)';

  @override
  String get sources => 'مەنبەلەر';

  @override
  String get audiobookChapters => 'بابلار';

  @override
  String get audiobookBookmarks => 'خەتكۈشلەر';

  @override
  String get audiobookNotes => 'ئىزاھاتلار';

  @override
  String get audiobookQueue => 'ئۆچرەت';

  @override
  String get audiobookTimeline => 'ۋاقىت ئوقى';

  @override
  String get audiobookTimelineEmpty => 'ۋاقىت ئوقى قۇرۇق';

  @override
  String get audiobookFocusedTimeline => 'مەركەزلەشكەن ۋاقىت ئوقى';

  @override
  String get audiobookExportBookmarks => 'خەتكۈشلەرنى چىقىرىش';

  @override
  String get audiobookExportNotes => 'ئىزاھاتلارنى چىقىرىش';

  @override
  String get audiobookExportAll => 'ھەممىنى چىقىرىش';

  @override
  String audiobookExportSuccess(String path) {
    return '$path غا چىقىرىلدى';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'چىقىرىش مەغلۇپ بولدى: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'ناخشا تېكىستى';

  @override
  String get audiobookAddBookmark => 'خەتكۈش قوشۇش';

  @override
  String get audiobookAddNote => 'ئىزاھات قوشۇش';

  @override
  String get audiobookEditNote => 'ئىزاھاتنى تەھرىرلەش';

  @override
  String get audiobookNoteHint => 'بۇ پەيت ئۈچۈن ئىزاھات يېزىڭ';

  @override
  String get audiobookSleepTimer => 'ئۇيقۇ ۋاقىت ساناقچىسى';

  @override
  String get audiobookSleepOff => 'تاقاق';

  @override
  String get audiobookSleepEndOfChapter => 'باب ئاخىرى';

  @override
  String get audiobookSleepCustom => 'ئىختىيارى';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining قالدى';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مىنۇت',
      one: '1 مىنۇت',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'قويۇش سۈرئىتى';

  @override
  String get audiobookRemainingTime => 'قالغىنى';

  @override
  String get audiobookElapsedTime => 'ئۆتكىنى';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return '$seconds سېكۇنت كەينىگە';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return '$seconds سېكۇنت ئالدىغا';
  }

  @override
  String get audiobookPreviousChapter => 'ئالدىنقى باب';

  @override
  String get audiobookNextChapter => 'كېيىنكى باب';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return '$total بابتىن $current-باب';
  }

  @override
  String get audiobookNoChapters => 'باب يوق';

  @override
  String get audiobookNoBookmarks => 'تېخى خەتكۈش يوق';

  @override
  String get audiobookNoNotes => 'تېخى ئىزاھات يوق';

  @override
  String audiobookBookmarkAdded(String position) {
    return '$position غا خەتكۈش قوشۇلدى';
  }

  @override
  String get audiobookSpeedReset => '1.0x قا قايتۇرۇش';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'ساقلاش';

  @override
  String get audiobookCancel => 'بىكار قىلىش';

  @override
  String get audiobookDelete => 'ئۆچۈرۈش';

  @override
  String get subtitlePreferences => 'ئېكران خېتى مايىللىقلىرى';

  @override
  String get subtitlePreferencesDescription =>
      'ئېكران خېتى ھالەتلىرى، سۈكۈتتىكى تىللار، كۆرۈنۈش ۋە سىزىش تاللانمىلىرىنى ئۆزگەرتىڭ.';

  @override
  String get subtitleRendering => 'ئېكران خېتى سىزىلىشى';

  @override
  String get displayOptions => 'كۆرسىتىش تاللانمىلىرى';

  @override
  String get releaseDateAscending => 'تارقىتىلغان چېسلا (ئۆسۈش تەرتىپى)';

  @override
  String get releaseDateDescending => 'تارقىتىلغان چېسلا (كېمىيىش تەرتىپى)';

  @override
  String get groupContributions => 'تۆھپىلەرنى گۇرۇپپىلاش';

  @override
  String get groupMultipleRoles => 'كۆپ روللارنى گۇرۇپپىلاش';

  @override
  String get libraryWriteAccessWarningTitle =>
      'ئامبارغا يېزىش ھوقۇقى ئاگاھلاندۇرۇشى';

  @override
  String get libraryWriteAccessHowToFix => 'ھەل قىلىش ئۇسۇلى:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. مۇلازىمېتىردىكى مېدىيا ئامبار قىسقۇچلىرىڭىز ئۈچۈن Jellyfin مۇلازىمەت ئىشلەتكۈچىسىگە (مەسىلەن jellyfin ياكى Docker PUID/PGID) يېزىش ھوقۇقى بېرىڭ.\n\n2. ياكى Jellyfin باشقۇرۇش تاختىسى -> ئامبارلار غا بېرىپ، بۇ ئامبارنى تەھرىرلەپ، بېزەك رەسىملىرىنى Jellyfin نىڭ ئىچكى ساندانىدا ساقلاش ئۈچۈن «بېزەك رەسىملىرىنى مېدىيا قىسقۇچلىرىغا ساقلاش» نى تاقاڭ.';

  @override
  String get dismiss => 'يېپىش';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return '«$libraryName» ئامبىرىڭىز بېزەك رەسىملىرىنى بىۋاسىتە مېدىيا قىسقۇچلىرىغا ساقلايدىغان قىلىپ سەپلەنگەن («بېزەك رەسىملىرىنى مېدىيا قىسقۇچلىرىغا ساقلاش» قوزغىتىلغان). ئەمما Jellyfin يېزىش ھوقۇقىنى سىناپ كۆردى ۋە بۇ مۇندەرىجىگە ھۆججەت يازالمايدۇ:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Jellyfin بېزەك رەسىمىنى يېڭىلىيالمىغاندەك قىلىدۇ. ئامبىرىڭىز بېزەك رەسىملىرىنى بىۋاسىتە مېدىيا قىسقۇچلىرىغا ساقلايدىغان قىلىپ سەپلەنگەن («بېزەك رەسىملىرىنى مېدىيا قىسقۇچلىرىغا ساقلاش» قوزغىتىلغان). بۇ خاتالىق ئادەتتە Jellyfin مۇلازىمېتىر جەريانىنىڭ مېدىيا مۇندەرىجىلىرىڭىزگە ھۆججەت يېزىش ھوقۇقى بولمىغاندا كۆرۈلىدۇ.';

  @override
  String get externalLists => 'سىرتقى تىزىملىكلەر';

  @override
  String get replay => 'قايتا قويۇش';

  @override
  String get fileInformation => 'ھۆججەت ئۇچۇرى';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'چوڭلۇقى: $size  •  فورماتى: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'بارلىق ($count) ئاۋاز يوللىرىنى كۆرسىتىش';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'بارلىق ($count) ئېكران خېتى يوللىرىنى كۆرسىتىش';
  }

  @override
  String get checkingDirectPlay =>
      'بىۋاسىتە قويۇش ئىقتىدارى تەكشۈرۈلۈۋاتىدۇ...';

  @override
  String get directPlayCapabilityLabel => 'بىۋاسىتە قويۇش ئىقتىدارى: ';

  @override
  String get forced => 'مەجبۇرىي';

  @override
  String get transcodeContainerNotSupported =>
      'قاچا فورماتىنى قويغۇچ قوللىمايدۇ.';

  @override
  String get transcodeVideoCodecNotSupported => 'سىن كودېكىنى قوللىمايدۇ.';

  @override
  String get transcodeAudioCodecNotSupported => 'ئاۋاز كودېكىنى قوللىمايدۇ.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'ئېكران خېتى فورماتىنى قوللىمايدۇ (كۆيدۈرۈش كېرەك).';

  @override
  String get transcodeAudioProfileNotSupported => 'ئاۋاز پروفىلىنى قوللىمايدۇ.';

  @override
  String get transcodeVideoProfileNotSupported => 'سىن پروفىلىنى قوللىمايدۇ.';

  @override
  String get transcodeVideoLevelNotSupported => 'سىن دەرىجىسىنى قوللىمايدۇ.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'بۇ ئۈسكۈنە سىن ئېنىقلىقىنى قوللىمايدۇ.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'سىن بىت چوڭقۇرلۇقىنى قوللىمايدۇ.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'سىن كادر تېزلىكىنى قوللىمايدۇ.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'ھۆججەت بىت نىسبىتى قويغۇچنىڭ ئېقىم چېكىدىن ئېشىپ كەتتى.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'سىن بىت نىسبىتى ئېقىم چېكىدىن ئېشىپ كەتتى.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'ئاۋاز بىت نىسبىتى ئېقىم چېكىدىن ئېشىپ كەتتى.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'ئاۋاز قاناللىرىنىڭ سانىنى قوللىمايدۇ.';

  @override
  String get sortAlphabetical => 'ئېلىپبە تەرتىپى';

  @override
  String get sortReleaseAscending => 'تارقىتىلىش تەرتىپى (ئۆسۈش)';

  @override
  String get sortReleaseDescending => 'تارقىتىلىش تەرتىپى (كېمىيىش)';

  @override
  String get sortCustomDragDrop => 'ئىختىيارى (سۆرەپ-تاشلاش)';

  @override
  String get playlistSortOptions => 'قويۇش تىزىملىكى تەرتىپلەش تاللانمىلىرى';

  @override
  String get resetSort => 'تەرتىپنى ئەسلىگە قايتۇرۇش';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode نى قايتا كۆرۈش';
  }

  @override
  String get rewatchPlaylist => 'قايتا كۆرۈش تىزىملىكى';

  @override
  String get noSubtitlesFound => 'ئېكران خېتى تېپىلمىدى.';

  @override
  String get adminControls => 'باشقۇرغۇچى كونتروللىرى';

  @override
  String get impellerRendering => 'سىزىش ماتورى (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller بولسا Flutter نىڭ زامانىۋى GPU سىزغۇچى بولۇپ، ھەرىكەتلەرنى تېخىمۇ سىلىق قىلىپ توختاپ قېلىشنى ئازايتىدۇ. بەزى TV قۇتىلىرى ۋە كونا GPU لاردا خاتالىق ياكى قارا سىن پەيدا قىلىشى مۇمكىن؛ شۇنداق ئەھۋال كۆرۈلسە ئۇنى تاقاق قىلىڭ. ئاپتوماتىك ئۈسكۈنىڭىزگە ئەڭ ماس سۈكۈتتىكىنى تاللايدۇ. قوللىنىش ئۈچۈن Moon TV نى قايتا قوزغىتىڭ.';

  @override
  String get impellerAuto => 'ئاپتوماتىك';

  @override
  String get impellerOn => 'ئوچۇق';

  @override
  String get impellerOff => 'تاقاق';

  @override
  String get impellerRestartTitle => 'قايتا قوزغىتىش كېرەك';

  @override
  String get impellerRestartMessage =>
      'سىزىش ماتورىنى ئۆزگەرتىش ئۈچۈن Moon TV قايتا قوزغىتىلىشى كېرەك. ئەپنى ھازىر تاقاپ، ئاندىن قايتا ئېچىڭ.';

  @override
  String get impellerCloseNow => 'ئەپنى ھازىر تاقاش';

  @override
  String get adminRefreshLibrary => 'ئامبارنى يېڭىلاش';

  @override
  String get adminRefreshAllLibraries => 'بارلىق ئامبارلارنى يېڭىلاش';

  @override
  String get adminRepoSortDateOldest => 'قوشۇلغان چېسلا (كونىسى ئالدىدا)';

  @override
  String get adminRepoSortDateNewest => 'قوشۇلغان چېسلا (يېڭىسى ئالدىدا)';

  @override
  String get adminRepoSortNameAsc => 'ئېلىپبە تەرتىپى (A دىن Z گە)';

  @override
  String get adminRepoSortNameDesc => 'ئېلىپبە تەرتىپى (Z دىن A غا)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'مۇلازىمېتىر ئىستاتىستىكىسى يۈكلىنىۋاتىدۇ... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'مەنبەگە ماسلاش';

  @override
  String get imdbTop250Movies => 'IMDb ئالدىنقى 250 كىنو';

  @override
  String get imdbTop250TvShows => 'IMDb ئالدىنقى 250 تېلېۋىزىيە تىياتىرى';

  @override
  String get imdbMostPopularMovies => 'IMDb ئەڭ ئالقىشلانغان كىنولار';

  @override
  String get imdbMostPopularTvShows =>
      'IMDb ئەڭ ئالقىشلانغان تېلېۋىزىيە تىياتىرلىرى';

  @override
  String get imdbLowestRatedMovies => 'IMDb ئەڭ تۆۋەن باھالانغان كىنولار';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb ئەڭ يۇقىرى باھالانغان ئىنگلىزچە كىنولار';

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
