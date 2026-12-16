// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Sinhala Sinhalese (`si`).
class AppLocalizationsSi extends AppLocalizations {
  AppLocalizationsSi([String locale = 'si']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'ගිණුම් මනාප';

  @override
  String get interfaceLanguage => 'අතුරුමුහුණතේ භාෂාව';

  @override
  String get systemLanguageDefault => 'පද්ධතියේ පෙරනිමිය';

  @override
  String get signIn => 'පුරන්න';

  @override
  String get empty => 'හිස්';

  @override
  String connectingToServer(String serverName) {
    return '$serverName වෙත සම්බන්ධ වෙමින්';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'මුරපදය';

  @override
  String get username => 'පරිශීලක නාමය';

  @override
  String get email => 'ඊමේල් කරන්න';

  @override
  String get quickConnectInstruction =>
      'ඔබගේ සේවාදායකයේ වෙබ් උපකරණ පුවරුවේ මෙම කේතය ඇතුලත් කරන්න:';

  @override
  String get waitingForAuthorization => 'අවසරය සඳහා රැඳී සිටිමින්...';

  @override
  String get back => 'ආපසු';

  @override
  String get serverUnavailable => 'සේවාදායකය නොමැත';

  @override
  String get loginFailed => 'ඇතුළු වීම අසාර්ථක විය';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect ලබා ගත නොහැක: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect ලබා ගත නොහැක ($status): $detail';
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
  String get whosWatching => 'කවුද බලන්නේ?';

  @override
  String get addUser => 'පරිශීලක එකතු කරන්න';

  @override
  String get selectServer => 'සේවාදායකය තෝරන්න';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV අනුවාදය $version';
  }

  @override
  String get savedServers => 'සුරකින ලද සේවාදායකයන්';

  @override
  String get discoveredServers => 'සොයාගත් සේවාදායකයන්';

  @override
  String get noneFound => 'කිසිවක් හමු නොවීය';

  @override
  String get unableToConnectToServer => 'සේවාදායකයට සම්බන්ධ වීමට නොහැකි විය';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'සේවාදායකය එක් කරන්න';

  @override
  String get embyConnect => 'Emby සම්බන්ධ කරන්න';

  @override
  String get removeServer => 'සේවාදායකය ඉවත් කරන්න';

  @override
  String removeServerConfirmation(String serverName) {
    return 'ඔබේ සේවාදායක අතරින් \"$serverName\" ඉවත් කරන්නද?';
  }

  @override
  String get cancel => 'අවලංගු කරන්න';

  @override
  String get remove => 'ඉවත් කරන්න';

  @override
  String get connectToServer => 'සේවාදායකයට සම්බන්ධ කරන්න';

  @override
  String get serverAddress => 'සේවාදායක ලිපිනය';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'සම්බන්ධ කරන්න';

  @override
  String get secureStorageUnavailable => 'ආරක්ෂිත ගබඩාව නොමැත';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV හට ඔබගේ පද්ධති යතුරුකරණයට ප්‍රවේශ විය නොහැක. පුරනය දිගටම කරගෙන යා හැක, නමුත් යතුර අගුලු හරින තෙක් ආරක්ෂිත ටෝකන ගබඩාව නොතිබිය හැක.';

  @override
  String get ok => 'හරි';

  @override
  String get settingsAppearanceTheme => 'යෙදුම් තේමාව';

  @override
  String get detailScreenStyle => 'විස්තර තිරයේ විලාසය';

  @override
  String get detailScreenStyleSubtitle =>
      'සම්භාව්‍ය යනු Moon TV හි මුල් මධ්‍යගත සැකැස්මයි. නවීන යනු ප්‍රතිචාරාත්මක සිනමාත්මක සැකැස්මකි.';

  @override
  String get detailScreenStyleMoonfin => 'සම්භාව්‍ය';

  @override
  String get detailScreenStyleModern => 'නවීන';

  @override
  String get expandedTabs => 'විස්තීරණ ටැබ';

  @override
  String get expandedTabsSubtitle =>
      'ටැබ පිරික්සන විට ටැබයේ අන්තර්ගතය ස්වයංක්‍රීයව පෙන්වයි. එක් එක් ටැබය අතින් විවෘත කර වැසීමට මෙය ක්‍රියාවිරහිත කරන්න.';

  @override
  String get showTechnicalDetails => 'තාක්ෂණික විස්තර පෙන්වන්නද?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'බැනර සාරාංශයේ කෝඩෙක්, විභේදනය සහ ප්‍රවාහ තොරතුරු පෙන්වන්න';

  @override
  String get recommendationSystem => 'නිර්දේශ පද්ධතිය';

  @override
  String get recommendationSystemSubtitle =>
      'Use the Moon TV Recommends local-library algorithm or the online TMDb\'s Similarity Metrics. Note: Online recommendations require Discover to be set up.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV නිර්දේශ';

  @override
  String get recommendationSystemTmdb => 'TMDb සමානතාව';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'මාපිය ශ්‍රේණිගත සීමාව යොදන්නද?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'ඉලක්ක මාධ්‍යයේ මාපිය ශ්‍රේණිගත කිරීම අනුව Moon TV නිර්දේශ යෝජනා සීමා කරන්න';

  @override
  String get interfaceStyle => 'අතුරුමුහුණතේ විලාසය';

  @override
  String get interfaceStyleSubtitle =>
      'ස්වයංක්‍රීය යනු ඔබේ උපාංගයට ගැළපෙන පෙනුමයි. නිශ්චිත පෙනුමක් බලාත්මක කිරීමට Apple හෝ Material තෝරන්න.';

  @override
  String get interfaceStyleAutomatic => 'ස්වයංක්‍රීය';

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
  String get glassQuality => 'වීදුරු ගුණාත්මකභාවය';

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
      'ස්වයංක්‍රීය මඟින් මෙම උපාංගයට හොඳම වීදුරු ප්‍රයෝගය තෝරයි. සම්පූර්ණ මඟින් සැබෑ බොඳ කිරීම බලාත්මක කරයි; අඩු කළ මඟින් GPU බලය ඉතිරි කරන සැහැල්ලු වීදුරුවක් භාවිත කරයි.';

  @override
  String get glassQualityAuto => 'ස්වයංක්‍රීය';

  @override
  String get glassQualityFull => 'සම්පූර්ණ';

  @override
  String get glassQualityReduced => 'අඩු කළ';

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
      'යෙදුම නැවත ආරම්භ නොකර Moonfin සහ Neon Pulse අතර මාරු වන්න';

  @override
  String get customThemeTitle => 'අභිරුචි තේමාව';

  @override
  String get customThemeSubtitle =>
      'අභිරුචි තේමා Moon TV පුරා දෘශ්‍ය අංග වෙනස් කරයි. ඔබේ විලාසයට ගැළපෙන විකල්පයක් තෝරන්න.';

  @override
  String get keyboardPreferSystemIme => 'පද්ධති යතුරුපුවරුවට මුල් තැන දෙන්න';

  @override
  String get keyboardPreferSystemImeDescription =>
      'පෙළ ඇතුළත් කිරීම සඳහා පෙරනිමියෙන් ඔබේ උපාංගයේ ආදාන ක්‍රමය භාවිත කරන්න';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'සම්භාව්‍ය';

  @override
  String get themeMoonfinSubtitle => 'මුල් පිරිසිදු පෙරනිමිය.';

  @override
  String get themeNeonPulse => 'නියොන් ස්පන්දනය';

  @override
  String get themeNeonPulseSubtitle =>
      'මැජෙන්ටා දිලිසීම, සයන් පෙළ සහ ශක්තිමත් ක්‍රෝම් ප්‍රතිවිරෝධය සහිත සින්ත්වේව් මෝස්තරය';

  @override
  String get themeGlass => 'වීදුරු';

  @override
  String get themeGlassSubtitle =>
      'ගලා යන අනුක්‍රමික පසුබිමක්, තුහින තලයන් සහ Apple-නිල් අවධාරකයක් සහිත ද්‍රව-වීදුරු විලාසය';

  @override
  String get theme8BitHero => '8-bit වීරයා';

  @override
  String get theme8BitHeroSubtitle =>
      'ඝන වර්ණාවලියක්, කොටස්-හැඩැති මායිම්, තද සෙවනැලි සහ පික්සල අකුරු සහිත රෙට්‍රෝ පික්සල-කලා විලාසය';

  @override
  String get embyConnectSignInSubtitle => 'ඔබගේ Emby Connect ගිණුමෙන් පුරන්න';

  @override
  String get emailOrUsername => 'ඊමේල් හෝ පරිශීලක නාමය';

  @override
  String get selectAServer => 'සේවාදායකයක් තෝරන්න';

  @override
  String get tryAgain => 'නැවත උත්සාහ කරන්න';

  @override
  String get noLinkedServers =>
      'මෙම Emby Connect ගිණුමට කිසිදු සේවාදායකයක් සම්බන්ධ කර නොමැත';

  @override
  String get invalidEmbyConnectCredentials =>
      'වලංගු නොවන Emby Connect අක්තපත්‍ර';

  @override
  String get invalidEmbyConnectLogin =>
      'වලංගු නොවන Emby Connect පරිශීලක නාමය හෝ මුරපදය';

  @override
  String get embyConnectExchangeNotSupported =>
      'සේවාදායකය Emby Connect හුවමාරුවට සහය නොදක්වයි';

  @override
  String get embyConnectNetworkError =>
      'Emby Connect හෝ තෝරාගත් සේවාදායකය සම්බන්ධ කර ගැනීමේදී ජාල දෝෂයකි';

  @override
  String get loadingLinkedServers => 'සම්බන්ධිත සේවාදායකයන් පූරණය කරමින්...';

  @override
  String get connectingToServerEllipsis => 'සේවාදායකයට සම්බන්ධ වෙමින්...';

  @override
  String get noReachableAddress => 'ළඟා විය හැකි ලිපිනයක් සපයා නැත';

  @override
  String get invalidServerExchangeResponse =>
      'සේවාදායක හුවමාරු අන්ත ලක්ෂ්‍යයෙන් වලංගු නොවන ප්‍රතිචාරයක්';

  @override
  String unableToConnectTo(String target) {
    return '$target වෙත සම්බන්ධ විය නොහැක';
  }

  @override
  String get exitApp => 'Moon TV වෙතින් පිටවන්නද?';

  @override
  String get exitAppConfirmation => 'ඔබට පිටවීමට අවශ්‍ය බව විශ්වාසද?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'පිටවෙන්න';

  @override
  String get gameMenu => 'මෙනුව';

  @override
  String get gamePaused => 'විරාම කර ඇත';

  @override
  String get gameSaveState => 'තත්ත්වය සුරකින්න';

  @override
  String get games => 'ක්‍රීඩා';

  @override
  String get gameLoadState => 'තත්ත්වය පූරණය කරන්න';

  @override
  String get gameFastForward => 'වේගයෙන් ඉදිරියට';

  @override
  String get gameEmulatorSettings => 'අනුකාරක සැකසීම්';

  @override
  String get gameNoCoreOptions => 'මෙම කෝරයෙහි සකස් කළ හැකි විකල්ප නොමැත.';

  @override
  String get gameHoldToOpenMenu => 'මෙනුව විවෘත කිරීමට තදින් අල්ලාගෙන සිටින්න';

  @override
  String get gamePlaybackUnsupported =>
      'මෙම උපාංගයේ ක්‍රීඩා ධාවනයට තවම සහාය නොදක්වයි.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'මුල් පේළි කිසිවක් පූරණය කළ නොහැක';

  @override
  String get noHomeRowsHint =>
      'සක්‍රිය නිවාස කොටස් නැවුම් කිරීමට හෝ අඩු කිරීමට උත්සාහ කරන්න.';

  @override
  String get retryHomeRows => 'මුල් පේළි නැවත උත්සාහ කරන්න';

  @override
  String get guide => 'මාර්ගෝපදේශකය';

  @override
  String get recordings => 'පටිගත කිරීම්';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'කාලසටහන';

  @override
  String get noItemsFound => 'අයිතම කිසිවක් හමු නොවීය';

  @override
  String get home => 'මුල් පිටුව';

  @override
  String get browseAll => 'සියල්ල බ්‍රවුස් කරන්න';

  @override
  String get genres => 'ප්‍රභේද';

  @override
  String get collectionPlaceholder => 'එකතු කිරීමේ අයිතම මෙහි දිස් වනු ඇත';

  @override
  String get browseByLetter => 'අකුරින් බ්‍රවුස් කරන්න';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'අකාරාදී බ්‍රවුස් මෙහි දිස්වනු ඇත';

  @override
  String get suggestions => 'යෝජනා';

  @override
  String get suggestionsPlaceholder => 'යෝජිත අයිතම මෙහි දිස් වනු ඇත';

  @override
  String get failedToLoadLibraries => 'පුස්තකාල පූරණය කිරීමට අසමත් විය';

  @override
  String get noLibrariesFound => 'පුස්තකාල හමු නොවීය';

  @override
  String get library => 'පුස්තකාලය';

  @override
  String get displaySettings => 'සංදර්ශක සැකසුම්';

  @override
  String get allGenres => 'සියලුම වර්ග';

  @override
  String get noGenresFound => 'ප්‍රභේද හමු නොවිණි';

  @override
  String failedToLoadFolderError(String error) {
    return 'ෆෝල්ඩරය පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get thisFolderIsEmpty => 'මෙම ෆෝල්ඩරය හිස් ය';

  @override
  String itemCountLabel(int count) {
    return 'අයිතම $count';
  }

  @override
  String get failedToLoadFavorites => 'ප්‍රියතමයන් පූරණය කිරීමට අසමත් විය';

  @override
  String get retry => 'නැවත උත්සාහ කරන්න';

  @override
  String get noFavoritesYet => 'තවමත් ප්‍රියතමයන් නැත';

  @override
  String get favorites => 'ප්රියතම';

  @override
  String totalCountItems(int count) {
    return 'අයිතම $count';
  }

  @override
  String get continuing => 'දිගටම කරගෙන යනවා';

  @override
  String get ended => 'අවසන්';

  @override
  String get sortAndFilter => 'වර්ග කිරීම සහ පෙරීම';

  @override
  String get sortBy => 'අනුව තෝරන්න';

  @override
  String get display => 'ප්රදර්ශනය කරන්න';

  @override
  String get small => 'කුඩා';

  @override
  String get medium => 'මධ්යම';

  @override
  String get large => 'විශාල';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — ප්‍රභේද';
  }

  @override
  String get views => 'දසුන්';

  @override
  String get albums => 'ඇල්බම';

  @override
  String get albumArtists => 'ඇල්බම කලාකරුවන්';

  @override
  String get artists => 'කලාකරුවන්';

  @override
  String get bookmarks => 'පිටු සලකුණු';

  @override
  String get noSavedBookmarks =>
      'මෙම මාතෘකාව සඳහා තවමත් සුරැකි පිටු සලකුණු නොමැත.';

  @override
  String get openBook => 'විවෘත පොත';

  @override
  String get chapter => 'පරිච්ඡේදය';

  @override
  String get page => 'පිටුව';

  @override
  String get bookmark => 'පිටු සලකුණ';

  @override
  String get justNow => 'මේ දැන්';

  @override
  String minutesAgo(int count) {
    return 'මිනි. $countකට පෙර';
  }

  @override
  String hoursAgo(int count) {
    return 'පැය $countකට පෙර';
  }

  @override
  String daysAgo(int count) {
    return 'දින $countකට පෙර';
  }

  @override
  String get discoverySubjects => 'සොයාගැනීම් විෂයයන්';

  @override
  String get pickDiscoverySubjects =>
      'Discover හි පෙන්විය යුතු විෂය සංග්‍රහ තෝරන්න.';

  @override
  String get apply => 'යොදන්න';

  @override
  String get openLink => 'සබැඳිය විවෘත කරන්න';

  @override
  String get scanWithYourPhone => 'ඔබගේ දුරකථනයෙන් ස්කෑන් කරන්න';

  @override
  String get audiobookGenres => 'ශ්‍රව්‍ය පොත් ප්‍රභේද';

  @override
  String get pickAudiobookGenres =>
      'Audiobook Discover හි පෙන්විය යුතු ප්‍රභේද තෝරන්න.';

  @override
  String get discoverAudiobooks => 'ශ්‍රව්‍ය පොත් සොයා ගන්න';

  @override
  String get librivoxDescription =>
      'LibriVox වෙතින් ජනප්‍රිය පොදු වසම් මාතෘකා.';

  @override
  String titlesCount(int count) {
    return 'මාතෘකා $count';
  }

  @override
  String get scrollLeft => 'වමට අනුචලනය කරන්න';

  @override
  String get scrollRight => 'දකුණට අනුචලනය කරන්න';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'මෙම ප්‍රභේදය දැන් පූරණය කළ නොහැක.';

  @override
  String get continueReading => 'දිගටම කියවන්න';

  @override
  String get savedHighlights => 'සුරැකි උද්දීපනය';

  @override
  String get continueListening => 'දිගටම සවන් දෙන්න';

  @override
  String get listen => 'සවන් දෙන්න';

  @override
  String get resume => 'දිගටම කරගෙන යන්න';

  @override
  String get failedToLoadLibrary => 'පුස්තකාලය පූරණය කිරීමට අසමත් විය';

  @override
  String get popularNow => 'දැන් ජනප්‍රියයි';

  @override
  String get savedForLater => 'පසුව සඳහා සුරැකිණි';

  @override
  String get topListens => 'ඉහළම සවන්දෙන්නන්';

  @override
  String get unreadDiscoveries => 'නොකියවූ සොයාගැනීම්';

  @override
  String get pickUpAgain => 'නැවත ලබාගන්න';

  @override
  String get bookHighlightsDescription =>
      'උද්දීපනය, ප්‍රියතමයන් හෝ කියවීමේ ප්‍රගතිය සහිත ඔබේ පොත්.';

  @override
  String get handPickedFromLibrary => 'ඔබගේ පුස්තකාලයෙන් අතින් තෝරා ගන්නා ලදී.';

  @override
  String get handPickedFromListeningQueue =>
      'ඔබගේ සවන්දීමේ පෝලිමෙන් අතින් තෝරා ගන්නා ලදී.';

  @override
  String get booksWithHighlights =>
      'උද්දීපනය, ප්‍රියතමයන් හෝ කියවීමේ ප්‍රගතිය සහිත පොත්.';

  @override
  String get jumpBackNarration =>
      'ඔබේ ස්ථානය සඳහා දඩයම් නොකර නැවත ආඛ්‍යානය වෙත පනින්න.';

  @override
  String get unreadBooksReady => 'ඊළඟ නිහඬ පැය සඳහා නොකියවූ පොත් සූදානම්.';

  @override
  String get quickAccessFavorites => 'ඔබ නැවත එන පොත් වෙත ඉක්මන් ප්‍රවේශය.';

  @override
  String get searchAudiobooks => 'ඕඩියෝ පොත් සොයන්න';

  @override
  String get searchYourLibrary => 'ඔබේ පුස්තකාලය සොයන්න';

  @override
  String get pickUpStory => 'ඔයා නවත්තපු තැනින් කතාව ගන්න';

  @override
  String get savedPlacesChapters => 'ඔබගේ සුරැකි ස්ථාන සහ නිම නොකළ පරිච්ඡේද';

  @override
  String authorsCount(int count) {
    return 'කතුවරුන් $count';
  }

  @override
  String genresCount(int count) {
    return 'ප්‍රභේද $count';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% සම්පූර්ණයි';
  }

  @override
  String get readyWhenYouAre => 'ඔබ සිටින විට සූදානම්';

  @override
  String get details => 'විස්තර';

  @override
  String get listeningRoom => 'සවන්දීමේ කාමරය';

  @override
  String get bookmarksAndProgress => 'පිටු සලකුණු සහ ප්‍රගතිය';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'කියවීම මුල් කරගත් පිරික්සීම සඳහා සකසන ලද මාතෘකා $countක්.';
  }

  @override
  String get titles => 'මාතෘකා';

  @override
  String get allTitles => 'සියලුම මාතෘකා';

  @override
  String get authors => 'කතුවරුන්';

  @override
  String get browseByAuthor => 'කර්තෘ විසින් පිරික්සන්න';

  @override
  String get browseByGenre => 'ප්‍රභේදය අනුව බ්‍රවුස් කරන්න';

  @override
  String get discover => 'සොයා ගන්න';

  @override
  String get trendingTitlesOpenLibrary =>
      'Open Library සිට විෂය අනුව නැඟී එන මාතෘකා.';

  @override
  String get noBookmarkedItems => 'තවමත් පිටු සලකුණු කළ අයිතම නැත';

  @override
  String get nothingMatchesSection =>
      'මෙම කොටසට තවමත් කිසිවක් ගැලපෙන්නේ නැත. වෙනත් ටැබයක් උත්සාහ කරන්න හෝ පුස්තකාල සමමුහුර්ත කිරීම අවසන් වූ පසු ආපසු එන්න.';

  @override
  String noLabelFound(String label) {
    return '$label හමු නොවීය';
  }

  @override
  String get folder => 'ෆෝල්ඩරය';

  @override
  String get filters => 'පෙරහන්';

  @override
  String get readingStatus => 'කියවීමේ තත්ත්වය';

  @override
  String get playedStatus => 'වාදනය කළ තත්ත්වය';

  @override
  String get readStatus => 'කියවන්න';

  @override
  String get watched => 'නරඹා ඇත';

  @override
  String get unwatched => 'නරඹා නැත';

  @override
  String get seriesStatus => 'මාලාවේ තත්ත්වය';

  @override
  String get allLibraries => 'සියලුම පුස්තකාල';

  @override
  String get books => 'පොත්';

  @override
  String get latestBooks => 'නවතම පොත්';

  @override
  String get latestAudiobooks => 'නවතම ශ්‍රව්‍ය පොත්';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'පොත් $count',
      one: 'පොත 1',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'පොත';

  @override
  String get bookFormatAudiobook => 'ශ්‍රව්‍ය පොත';

  @override
  String bookPercentRead(int percent) {
    return '$percent% කියවා ඇත';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time ඉතිරියි';
  }

  @override
  String get bookHeroRead => 'කියවන්න';

  @override
  String get bookHeroListen => 'අසන්න';

  @override
  String get author => 'කර්තෘ';

  @override
  String get unknownAuthor => 'නොදන්නා කර්තෘ';

  @override
  String get uncategorized => 'වර්ගීකරණය නොකළ';

  @override
  String get overview => 'දළ විශ්ලේෂණය';

  @override
  String get noLibrivoxDescription =>
      'මෙම මාතෘකාව සඳහා තවමත් LibriVox විසින් විස්තරයක් සපයා නැත.';

  @override
  String get readers => 'පාඨකයින්';

  @override
  String get openLinks => 'සබැඳි විවෘත කරන්න';

  @override
  String get librivoxPage => 'LibriVox පිටුව';

  @override
  String get internetArchive => 'අන්තර්ජාල ලේඛනාගාරය';

  @override
  String get rssFeed => 'RSS සංග්‍රහය';

  @override
  String get downloadZip => 'Zip බාගන්න';

  @override
  String sectionCountLabel(int count) {
    return 'කොටස් $count';
  }

  @override
  String get noOpenLibraryOverview =>
      'මෙම මාතෘකාව සඳහා තවමත් Open Library වෙතින් දළ විශ්ලේෂණයක් නොමැත.';

  @override
  String get subjects => 'විෂයන්';

  @override
  String get all => 'සියල්ල';

  @override
  String booksCount(int count) {
    return 'පොත් $count';
  }

  @override
  String get couldNotLoadSubject => 'මෙම විෂය දැන් පූරණය කළ නොහැක.';

  @override
  String get audiobookDetails => 'Audiobook විස්තර';

  @override
  String authorsCountTitle(int count) {
    return 'කතුවරුන් $count';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ශ්‍රව්‍ය පොත් $count',
      one: 'ශ්‍රව්‍ය පොත 1',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'ධාවන ලැයිස්තුව';

  @override
  String get itemListPlaceholder => 'අයිතම ලැයිස්තුව මෙහි දිස්වනු ඇත';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'මකන්න';

  @override
  String get save => 'සුරකින්න';

  @override
  String get moreLikeThis => 'තවත් මේ වගේ';

  @override
  String get castAndCrew => 'රංගන ශිල්පීන් සහ කණ්ඩායම';

  @override
  String get collection => 'එකතුව';

  @override
  String get episodes => 'කථාංග';

  @override
  String get seasons => 'වාර';

  @override
  String get chapters => 'පරිච්ඡේද';

  @override
  String get features => 'විශේෂාංග';

  @override
  String get movies => 'චිත්රපට';

  @override
  String get musicVideos => 'සංගීත වීඩියෝ';

  @override
  String get series => 'කතාමාලා';

  @override
  String get other => 'වෙනත්';

  @override
  String get discography => 'ඩිස්කෝග්‍රැෆි';

  @override
  String get similarArtists => 'සමාන කලාකරුවන්';

  @override
  String get tableOfContents => 'අන්තර්ගත වගුව';

  @override
  String get tracklist => 'ධාවන ලැයිස්තුව';

  @override
  String discNumber(int number) {
    return 'තැටිය $number';
  }

  @override
  String get biography => 'චරිතාපදානය';

  @override
  String get authorDetails => 'කර්තෘ විස්තර';

  @override
  String get noOverviewAvailable =>
      'මෙම මාතෘකාව සඳහා තවමත් දළ විශ්ලේෂණයක් නොමැත.';

  @override
  String get noBiographyAvailable => 'මෙම කතුවරයා සඳහා චරිතාපදානයක් නොමැත.';

  @override
  String get noBooksFound => 'මෙම කතුවරයා සඳහා පොත් කිසිවක් හමු නොවීය.';

  @override
  String get unableToLoadAuthorDetails => 'දැන් කර්තෘ විස්තර පූරණය කළ නොහැක.';

  @override
  String firstPublished(int year) {
    return 'මුලින්ම ප්‍රකාශිත $year';
  }

  @override
  String published(int year) {
    return 'ප්‍රකාශිත $year';
  }

  @override
  String get publicationDateUnknown => 'ප්‍රකාශන දිනය නොදනී';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'වාර $count',
      one: 'වාරය 1',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return '$timeට අවසන් වේ';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'අයිතම';

  @override
  String get extras => 'අමතර';

  @override
  String get behindTheScenes => 'තිර පිටුපස';

  @override
  String get deletedScenes => 'ඉවත් කළ දර්ශන';

  @override
  String get featurettes => 'විශේෂාංග';

  @override
  String get interviews => 'සම්මුඛ සාකච්ඡා';

  @override
  String get scenes => 'දර්ශන';

  @override
  String get shorts => 'කෙටි චිත්‍රපට';

  @override
  String timeRemaining(String time) {
    return '$time ඉතිරියි';
  }

  @override
  String endsIn(String time) {
    return '$timeකින් අවසන් වේ';
  }

  @override
  String get view => 'බලන්න';

  @override
  String get resumeReading => 'කියවීම නැවත ආරම්භ කරන්න';

  @override
  String get read => 'කියවන්න';

  @override
  String resumeFrom(String position) {
    return '$position සිට දිගටම කරන්න';
  }

  @override
  String get startOver => 'නැවත ආරම්භ කරන්න';

  @override
  String get restart => 'යළි අරඹන්න';

  @override
  String get readOffline => 'නොබැඳි කියවන්න';

  @override
  String get playOffline => 'නොබැඳි ලෙස සෙල්ලම් කරන්න';

  @override
  String get audio => 'ශ්රව්ය උපකරණ';

  @override
  String get subtitles => 'උපසිරැසි';

  @override
  String get version => 'අනුවාදය';

  @override
  String get cast => 'කාස්ට් කරන්න';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'ට්‍රේලරය';

  @override
  String get finished => 'අවසන්';

  @override
  String get unread => 'නොකියවූ';

  @override
  String get favorited => 'ප්රියතම';

  @override
  String get favorite => 'ප්රියතම';

  @override
  String get playlist => 'ධාවන ලැයිස්තුව';

  @override
  String get downloaded => 'බාගත කර ඇත';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'සියල්ල බාගත කරන්න';

  @override
  String get download => 'බාගන්න';

  @override
  String get deleteDownloaded => 'මකන්න බාගත කර ඇත';

  @override
  String get goToSeries => 'මාලාව වෙත යන්න';

  @override
  String get editMetadata => 'පාරදත්ත සංස්කරණය කරන්න';

  @override
  String get less => 'අඩු';

  @override
  String get more => 'තව';

  @override
  String get deleteItem => 'අයිතමය මකන්න';

  @override
  String get deletePlaylist => 'ධාවන ලැයිස්තුව මකන්න';

  @override
  String get deletePlaylistMessage => 'මෙම ධාවන ලැයිස්තුව සේවාදායකයෙන් මකන්නද?';

  @override
  String get deleteItemMessage => 'මෙම අයිතමය සේවාදායකයෙන් මකන්නද?';

  @override
  String get failedToDeletePlaylist => 'ධාවන ලැයිස්තුව මැකීමට අසමත් විය';

  @override
  String get failedToDeleteItem => 'අයිතමය මැකීමට අසමත් විය';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'ධාවන ලැයිස්තුව නැවත නම් කරන්න';

  @override
  String get playlistName => 'ධාවන ලැයිස්තුවේ නම';

  @override
  String get deleteDownloadedAlbum => 'බාගත කළ ඇල්බමය මකන්න';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '\"$title\" සඳහා බාගත කළ ගීත මකන්නද?';
  }

  @override
  String get downloadedTracksDeleted => 'බාගත කළ ගීත මකා ඇත';

  @override
  String get downloadedTracksDeleteFailed =>
      'සමහර බාගත කළ පීලි මකා දැමිය නොහැක';

  @override
  String get noTracksLoaded => 'ධාවන පථයක් පූරණය කර නැත';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel පූරණය කර නැත';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title බාගත කරමින් (අයිතම $count)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'ඔබට \"$name\" සේවාදායකයෙන් මකා දැමීමට අවශ්‍ය බව විශ්වාසද? මෙම ක්‍රියාව අහෝසි කළ නොහැක.';
  }

  @override
  String get itemDeleted => 'අයිතමය මකා ඇත';

  @override
  String get noPlayableTrailerFound => 'වාදනය කළ හැකි ට්‍රේලරයක් හමු නොවිණි.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'සහාය නොදක්වන පොත් ආකෘතියකි: .$extension';
  }

  @override
  String get audioTrack => 'ශ්‍රව්‍ය පථය';

  @override
  String get subtitleTrack => 'උපසිරැසි පථය';

  @override
  String get none => 'කිසිවක් නැත';

  @override
  String get downloadSubtitlesLabel => 'උපසිරැසි බාගන්න...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'OpenSubtitles ප්ලගිනය භාවිතයෙන් සොයන්න';

  @override
  String get downloadSubtitles => 'උපසිරැසි බාගන්න';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'තෝරාගත් උපසිරැසිය වලංගු නොවේ.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'උපසිරැසි බාගත කර තෝරා ගන්නා ලදී: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'උපසිරැසි බාගත කර ඇත. Jellyfin අයිතමය නැවුම් කරන අතරතුර දිස් වීමට මොහොතක් ගත විය හැක.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language සඳහා දුරස්ථ උපසිරැසි හමු නොවීය.';
  }

  @override
  String get selectVersion => 'අනුවාදය තෝරන්න';

  @override
  String versionNumber(int number) {
    return 'අනුවාදය $number';
  }

  @override
  String get downloadAllQuality => 'සියල්ල බාගත කරන්න - ගුණාත්මක';

  @override
  String get downloadQuality => 'ගුණාත්මක බාගන්න';

  @override
  String get originalFileNoReencoding => 'මුල් ගොනුව, නැවත කේතනය කිරීමක් නොමැත';

  @override
  String get originalFilesNoReencoding => 'මුල් ගොනු, නැවත කේතනය කිරීමක් නොමැත';

  @override
  String get noEpisodesLoaded => 'කථාංග කිසිවක් පූරණය කර නැත';

  @override
  String downloadingItem(String name, String quality) {
    return '$name බාගත කරමින් ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'බාගත කළ ගොනු මකන්න';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabel සඳහා දේශීය ගොනු මකන්නද?\n\nමෙය ගබඩා ඉඩ නිදහස් කරයි. ඔබට පසුව නැවත බාගත කළ හැක.';
  }

  @override
  String get downloadedFilesDeleted => 'බාගත කළ ගොනු මකා ඇත';

  @override
  String get failedToDeleteFiles => 'ගොනු මැකීමට අසමත් විය';

  @override
  String get deleteFiles => 'ගොනු මකන්න';

  @override
  String get director => 'අධ්යක්ෂක';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'අධ්‍යක්ෂවරු';

  @override
  String get writer => 'රචකයා';

  @override
  String get writers => 'තිර රචකයන්';

  @override
  String get studio => 'ස්ටුඩියෝව';

  @override
  String studioMoreCount(int count) {
    return 'තවත් +$count';
  }

  @override
  String totalEpisodes(int count) {
    return 'කථාංග $count';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'කථාංගය $number';
  }

  @override
  String chapterNumber(int number) {
    return 'පරිච්ඡේදය $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ගීත $count',
      one: 'ගීතය 1',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'පරිච්ඡේද $count',
      one: 'පරිච්ඡේදය 1',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'උපත $date';
  }

  @override
  String died(String date) {
    return 'මිය ගියේ $date';
  }

  @override
  String age(int age) {
    return 'වයස $age';
  }

  @override
  String get showLess => 'අඩුවෙන් පෙන්වන්න';

  @override
  String get readMore => 'තවත් කියවන්න';

  @override
  String get shuffle => 'කලවම් කරන්න';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'සියලු සංගීතය කලවම් කර වාදනය කරන්න';

  @override
  String get carSignInPrompt => 'ඔබේ දුරකථනයෙන් Moon TV වෙත පුරන්න';

  @override
  String get carServerUnreachable => 'ඔබේ සේවාදායකයට ළඟා විය නොහැක';

  @override
  String downloadsCount(int count) {
    return 'බාගැනීම් $count';
  }

  @override
  String get perfectMatch => 'පරිපූර්ණ ගැලපීම';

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
  String get mono => 'මොනෝ';

  @override
  String get stereo => 'ස්ටීරියෝ';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'දුරස්ථ උපසිරැසි $action සඳහා මෙම පරිශීලකයාට Jellyfin උපසිරැසි කළමනාකරණ අවසරය අවශ්‍ය වේ.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'උපසිරැසි $action අසාර්ථක විය: මෙම මාතෘකාව හමු නොවීය.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'දුරස්ථ උපසිරැසි $action අසාර්ථක විය: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'උපසිරැසි $action දැනට අසාර්ථක විය. මොහොතකින් නැවත උත්සාහ කරන්න.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'දුරස්ථ උපසිරැසි $action කිරීමට අසමත් විය.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '\"$name\" සඳහා බාගත කළ සියලු කථාංග';
  }

  @override
  String get deleteSeasonFiles => 'මෙම වාරයේ සියලුම බාගත් කථාංග';

  @override
  String get stillWatching => 'තාම බලනවද?';

  @override
  String get unableToLoadTrailerStream => 'ට්‍රේලර් ප්‍රවාහය පූරණය කළ නොහැක.';

  @override
  String get trailerTimedOut => 'ප්‍රචාරක පටය පූරණය කිරීමේදී කල් ඉකුත් විය.';

  @override
  String get playbackFailedForTrailer =>
      'මෙම ට්‍රේලරය සඳහා පසුධාවනය අසාර්ථක විය.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'නොබැඳි නැවත ධාවනය අතරතුර විකාශනය ලබා ගත නොහැක.';

  @override
  String castActionFailed(String label, String error) {
    return '$label ක්‍රියාව අසාර්ථක විය: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'කාස්ට් හඬ පරිමාව සැකසීමට අසමත් විය: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label පාලන';
  }

  @override
  String get deviceVolume => 'උපාංග පරිමාව';

  @override
  String get unavailable => 'ලබා ගත නොහැක';

  @override
  String get syncPosition => 'සමමුහුර්ත ස්ථානය';

  @override
  String stopCast(String label) {
    return '$label නවත්වන්න';
  }

  @override
  String get queueIsEmpty => 'පෝලිම හිස්';

  @override
  String trackNumber(int number) {
    return 'ගීතය $number';
  }

  @override
  String get remotePlayback => 'දුරස්ථ නැවත ධාවනය';

  @override
  String get castingToGoogleCast => 'Google Cast වෙත විකාශනය කිරීම';

  @override
  String get castingViaAirPlay => 'AirPlay හරහා වාත්තු කිරීම';

  @override
  String get castingViaDlna => 'DLNA හරහා වාත්තු කිරීම';

  @override
  String secondsCount(int seconds) {
    return 'තත්පර $seconds';
  }

  @override
  String get longPressToUnlock => 'අගුලු හැරීමට දිගු ඔබන්න';

  @override
  String get off => 'අක්‍රියයි';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'ඔටෝ';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'බිට්රේට් අභිබවා යාම';

  @override
  String get audioDelay => 'ශ්‍රව්‍ය ප්‍රමාදය';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'උපසිරැසි ප්‍රමාදය';

  @override
  String get reset => 'යළි සකසන්න';

  @override
  String get playbackInformation => 'පසුධාවන තොරතුරු';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'නැවත ධාවනය';

  @override
  String get playMethod => 'ක්‍රීඩා ක්‍රමය';

  @override
  String get directPlay => 'සෘජු වාදනය';

  @override
  String get transcoding => 'ට්‍රාන්ස්කෝඩිං';

  @override
  String get transcodeReasons => 'ට්‍රාන්ස්කෝඩ් හේතු';

  @override
  String get player => 'වාදකය';

  @override
  String get container => 'කන්ටේනර්';

  @override
  String get bitrate => 'බිට්රේට්';

  @override
  String get video => 'වීඩියෝ';

  @override
  String get resolution => 'විභේදනය';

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
  String get codec => 'කෝඩෙක්';

  @override
  String get videoBitrate => 'වීඩියෝ බිට්රේට්';

  @override
  String get track => 'පථය';

  @override
  String get channels => 'නාලිකා';

  @override
  String get audioBitrate => 'ශ්රව්ය බිට්රේට්';

  @override
  String get sampleRate => 'නියැදි අනුපාතය';

  @override
  String get format => 'ආකෘතිය';

  @override
  String get type => 'ටයිප් කරන්න';

  @override
  String get external => 'බාහිර';

  @override
  String get embedded => 'කාවැද්දූ';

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
    return '$protocol සැසි දෝෂයකි';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'පොතේ විස්තර පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'යෙදුම තුළ EPUB විදැහුම්කරණය තවමත් මෙම වේදිකාවේ නොමැත.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'මෙම ආකෘතිය (.$extension) තවම යෙදුම තුළ පෙන්විය නොහැක.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'කාවැද්දූ ලේඛන විදැහුම්කරණය මෙම වේදිකාවේ නොමැත.';

  @override
  String get couldNotOpenExternalViewer => 'බාහිර බලන්නා විවෘත කළ නොහැකි විය.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'යෙදුම තුළ ඇති කියවනය විවෘත කිරීමට අසමත් විය: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return '$label හි පිටු සලකුණ දැනටමත් සුරකිනු ලැබ ඇත.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'පිටු සලකුණ එක් කරන ලදී: $label';
  }

  @override
  String get noBookmarksYet =>
      'තවමත් පිටු සලකුණු නොමැත.\nඔබේ ස්ථානය සුරැකීමට කියවීමේදී පිටුසන් නිරූපකය තට්ටු කරන්න.';

  @override
  String get noTableOfContentsAvailable => 'පටුන නොමැත';

  @override
  String pageLabel(int number) {
    return 'පිටුව $number';
  }

  @override
  String get position => 'තනතුර';

  @override
  String get bookReader => 'පොත් කියවන්නා';

  @override
  String formatExtension(String extension) {
    return 'ආකෘතිය: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% කියවා ඇත';
  }

  @override
  String get updating => 'යාවත්කාලීන කරමින්...';

  @override
  String get markUnread => 'නොකියවූ ලකුණු කරන්න';

  @override
  String get markAsRead => 'කියවූ ලෙස ලකුණු කරන්න';

  @override
  String get reloadReader => 'රීඩර් රීඩර්';

  @override
  String get noPagesFound => 'පිටු කිසිවක් හමු නොවීය.';

  @override
  String get failedToDecodePageImage => 'පිටු රූපය විකේතනය කිරීමට අසමත් විය.';

  @override
  String resetZoom(String zoom) {
    return 'විශාලනය යළි පිහිටුවන්න (${zoom}x)';
  }

  @override
  String get singlePage => 'තනි පිටුව';

  @override
  String get twoPageSpread => 'පිටු දෙකක පැතිරීම';

  @override
  String get addBookmark => 'පිටු සලකුණ එක් කරන්න';

  @override
  String get bookmarksEllipsis => 'පිටු සලකුණු...';

  @override
  String get markedAsRead => 'කියවූ ලෙස සලකුණු කර ඇත';

  @override
  String get markedAsUnread => 'නොකියවූ ලෙස ලකුණු කර ඇත';

  @override
  String failedToUpdateReadState(String error) {
    return 'කියවීම් තත්ත්වය යාවත්කාලීන කිරීමට අසමත් විය: $error';
  }

  @override
  String get themeSystem => 'තේමාව: පද්ධතිය';

  @override
  String get themeLight => 'තේමාව: ආලෝකය';

  @override
  String get themeDark => 'තේමාව: අඳුරු';

  @override
  String get themeSepia => 'තේමාව: සේපියා';

  @override
  String get invertColorsFixedLayout => 'ප්‍රතිලෝම වර්ණ (ස්ථාවර පිරිසැලසුම)';

  @override
  String get invertColorsPdf => 'වර්ණ ප්‍රතිලෝම (PDF)';

  @override
  String get preparingInAppReader => 'යෙදුම-තුළ කියවනය සූදානම් කරමින්...';

  @override
  String get pdfDataNotAvailable => 'PDF දත්ත නොමැත.';

  @override
  String get readerFallbackModeActive => 'පාඨක පසුබැසීමේ මාදිලිය සක්‍රීයයි';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return '$extension ගොනු සඳහා වන කාවැද්දූ ලේඛන එන්ජිම මෙම වේදිකාවට දරාගත නොහැක.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'සහය දක්වන වේදිකා ඉලක්කයකට (Android, iOS, macOS) මාරු වීමෙන් පසු Reload Reader භාවිත කරන්න.';

  @override
  String get openExternally => 'බාහිරව විවෘත කරන්න';

  @override
  String get noEpubChaptersFound => 'EPUB පරිච්ඡේද කිසිවක් හමු නොවීය.';

  @override
  String get readerNotReady => 'පාඨකයා සූදානම් නැත.';

  @override
  String get seriesRecordings => 'මාලාවේ පටිගත කිරීම්';

  @override
  String get now => 'දැන්';

  @override
  String get sports => 'ක්රීඩා';

  @override
  String get news => 'පුවත්';

  @override
  String get kids => 'ළමයි';

  @override
  String get premiere => 'මංගල දර්ශනය';

  @override
  String get guideTimeline => 'මාර්ගෝපදේශ කාලරාමුව';

  @override
  String failedToLoadGuide(String error) {
    return 'මාර්ගෝපදේශකය පූරණය කිරීමට අසමත් විය: $error';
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
  String get noChannelsFound => 'නාලිකා හමු නොවීය';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'සජීවී';

  @override
  String guideNextProgram(String time, String title) {
    return 'ඊළඟට: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'මිනි. $minutesක් ඉතිරියි';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'පැය $hoursක් ඉතිරියි';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'පැය $hours මිනි. $minutesක් ඉතිරියි';
  }

  @override
  String get movie => 'චිත්රපටය';

  @override
  String get removedFromFavoriteChannels =>
      'ප්‍රියතම නාලිකා වලින් ඉවත් කරන ලදී';

  @override
  String get addedToFavoriteChannels => 'ප්‍රියතම නාලිකා වෙත එක් කරන ලදී';

  @override
  String get failedToUpdateFavoriteChannel =>
      'ප්‍රියතම නාලිකාව යාවත්කාලීන කිරීමට අසමත් විය';

  @override
  String get unfavoriteChannel => 'ප්රියතම නාලිකාව';

  @override
  String get favoriteChannel => 'ප්රියතම නාලිකාව';

  @override
  String get record => 'පටිගත කරන්න';

  @override
  String get cancelRecordingAction => 'පටිගත කිරීම අවලංගු කරන්න';

  @override
  String get programSetToRecord => 'වැඩසටහන පටිගත කිරීමට සකසන ලදී';

  @override
  String get recordingCancelled => 'පටිගත කිරීම අවලංගු කරන ලදී';

  @override
  String get unableToCreateRecording => 'පටිගත කිරීමක් සෑදිය නොහැක';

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
  String get watch => 'නරඹන්න';

  @override
  String get close => 'වසන්න';

  @override
  String failedToPlayChannel(String name) {
    return '$name වාදනය කිරීමට අසමත් විය';
  }

  @override
  String get failedToLoadRecordings => 'පටිගත කිරීම් පූරණය කිරීමට අසමත් විය';

  @override
  String get scheduledInNext24Hours => 'ඉදිරි පැය 24 තුළ සැලසුම් කර ඇත';

  @override
  String get recentRecordings => 'මෑත පටිගත කිරීම්';

  @override
  String get tvSeries => 'TV මාලා';

  @override
  String get failedToLoadSchedule => 'කාලසටහන පූරණය කිරීමට අසමත් විය';

  @override
  String get noScheduledRecordings => 'නියමිත පටිගත කිරීම් නොමැත';

  @override
  String get cancelRecording => 'පටිගත කිරීම අවලංගු කරන්නද?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '\"$name\" හි නියමිත පටිගත කිරීම අවලංගු කරන්නද?';
  }

  @override
  String get no => 'නැත';

  @override
  String get yesCancel => 'ඔව්, අවලංගු කරන්න';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'පටිගත කිරීම අවලංගු කිරීමට අසමත් විය';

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
      'ශ්‍රේණි පටිගත කිරීම් පූරණය කිරීමට අසමත් විය';

  @override
  String get noSeriesRecordings => 'ශ්‍රේණි පටිගත කිරීම් නොමැත';

  @override
  String get cancelSeriesRecording => 'මාලාව පටිගත කිරීම අවලංගු කරන්න';

  @override
  String get cancelSeriesRecordingQuestion =>
      'ශ්‍රේණි පටිගත කිරීම අවලංගු කරන්නද?';

  @override
  String stopRecordingName(String name) {
    return '\"$name\" පටිගත කිරීම නවත්වන්නද?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'මාලාව පටිගත කිරීම අවලංගු කිරීමට අසමත් විය';

  @override
  String get searchThisLibrary => 'මෙම පුස්තකාලය සොයන්න...';

  @override
  String get searchEllipsis => 'සොයන්න...';

  @override
  String noResultsForQuery(String query) {
    return '\"$query\" සඳහා ප්‍රතිඵල නැත';
  }

  @override
  String searchFailedError(String error) {
    return 'සෙවීම අසාර්ථක විය: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => '\"සොයා ගන්න\" ගිණුම් වර්ගය';

  @override
  String get jellyfinAccount => 'සේවාදායක ගිණුම';

  @override
  String get localAccount => 'දේශීය';

  @override
  String get savedMedia => 'සුරැකි මාධ්‍ය';

  @override
  String get tvShows => 'රූපවාහිනී වැඩසටහන්';

  @override
  String get music => 'සංගීතය';

  @override
  String get musicAlbums => 'සංගීත ඇල්බම';

  @override
  String get noMediaInFilter => 'මෙම පෙරහන තුළ මාධ්‍ය නැත';

  @override
  String get noDownloadedMediaYet => 'තවමත් බාගත කළ මාධ්‍ය නැත';

  @override
  String get browseLibrary => 'පුස්තකාලය පිරික්සන්න';

  @override
  String get deleteDownload => 'බාගත කිරීම මකන්න';

  @override
  String removeItemAndFiles(String name) {
    return '\"$name\" සහ එහි ගොනු ඉවත් කරන්නද?';
  }

  @override
  String tracksCount(int count) {
    return 'ගීත $count';
  }

  @override
  String get album => 'ඇල්බමය';

  @override
  String get playAlbum => 'ඇල්බමය වාදනය කරන්න';

  @override
  String failedToLoadAlbum(String error) {
    return 'ඇල්බමය පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name සඳහා බාගත කළ ගීත හමු නොවීය.';
  }

  @override
  String get season => 'වාරය';

  @override
  String get errorLoadingEpisodes => 'කථාංග පූරණය කිරීමේ දෝෂයකි';

  @override
  String get noDownloadedEpisodes => 'බාගත් කථාංග නැත';

  @override
  String get deleteEpisode => 'කථාංගය මකන්න';

  @override
  String removeName(String name) {
    return '\"$name\" ඉවත් කරන්නද?';
  }

  @override
  String durationMinutes(int minutes) {
    return 'මිනි. $minutes';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'S$season E$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'කථාංගය $number';
  }

  @override
  String get seriesNotFound => 'මාලාවක් හමු නොවීය';

  @override
  String get errorLoadingSeries => 'මාලාවක් පූරණය කිරීමේ දෝෂයකි';

  @override
  String get downloadedEpisodes => 'බාගත් කථාංග';

  @override
  String seasonNumber(int number) {
    return 'වාරය $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'විශේෂ';

  @override
  String get deleteSeason => 'වාරය මකන්න';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$season හි බාගත කළ සියලු කථාංග මකන්නද?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'කථාංග $count',
      one: 'කථාංගය 1',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'ගබඩා කළමනාකරණය';

  @override
  String get storageBreakdown => 'ගබඩා බිඳවැටීම';

  @override
  String get downloadedItems => 'බාගත කළ අයිතම';

  @override
  String get deleteAllDownloads => 'සියලුම බාගැනීම් මකන්න';

  @override
  String get deleteAllDownloadsWarning =>
      'මෙය බාගත කළ සියලුම මාධ්‍ය ගොනු ඉවත් කරනු ඇති අතර පසුගමනය කළ නොහැක.';

  @override
  String get deleteAll => 'සියල්ල මකන්න';

  @override
  String get deleteSelected => 'තෝරාගත් මකන්න';

  @override
  String deleteSelectedCount(int count) {
    return 'බාගත කළ අයිතම $countක් මකන්නද?';
  }

  @override
  String get musicAndAudiobooks => 'සංගීතය සහ ශ්‍රව්‍ය පොත්';

  @override
  String get images => 'රූප';

  @override
  String get database => 'දත්ත සමුදාය';

  @override
  String ofStorageLimit(String limit) {
    return '$limit සීමාවෙන්';
  }

  @override
  String get settings => 'සැකසීම්';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'සත්යාපනය';

  @override
  String get autoLoginServerManagement =>
      'ස්වයංක්‍රීය පුරනය වීම, සේවාදායක කළමනාකරණය';

  @override
  String get pinCode => 'PIN කේතය';

  @override
  String get setUpPinCodeProtection => 'PIN කේත ආරක්ෂාව සකසන්න';

  @override
  String get parentalControls => 'මාපිය පාලන';

  @override
  String get contentRatingRestrictions =>
      'අන්තර්ගත ශ්‍රේණිගත කිරීම් සීමා කිරීම්';

  @override
  String get bitRateResolutionBehavior => 'බිට්රේට්, විභේදනය, හැසිරීම';

  @override
  String get languageSizeAppearance => 'භාෂාව, ප්රමාණය, පෙනුම';

  @override
  String get qualityStorage => 'ගුණාත්මකභාවය, ගබඩා කිරීම';

  @override
  String get serverSyncAndPluginStatus =>
      'සේවාදායක සමමුහුර්තකරණය සහ ප්ලගින තත්ත්වය';

  @override
  String get mediaRequestIntegration => 'මාධ්‍ය ඉල්ලීම් ඒකාබද්ධ කිරීම';

  @override
  String get switchServer => 'සේවාදායකය මාරු කරන්න';

  @override
  String get signOut => 'වරන්න';

  @override
  String get versionLicenses => 'අනුවාදය, බලපත්ර';

  @override
  String get account => 'ගිණුම';

  @override
  String get signInAndSecurity => 'පුරනය වීම සහ ආරක්ෂාව';

  @override
  String get administration => 'පරිපාලනය';

  @override
  String get serverSettingsUsersLibraries =>
      'සේවාදායක සැකසුම්, පරිශීලකයින්, පුස්තකාල';

  @override
  String get customization => 'අභිරුචිකරණය';

  @override
  String get themeAndLayout => 'තේමාව සහ පිරිසැලසුම';

  @override
  String get videoAndSubtitles => 'වීඩියෝ සහ උපසිරැසි';

  @override
  String get integrations => 'ඒකාබද්ධ කිරීම්';

  @override
  String get pluginAndRequests => 'ප්ලගිනය සහ ඉල්ලීම්';

  @override
  String get customizeAccountPlaybackInterface =>
      'ගිණුම, නැවත ධාවනය සහ අතුරු මුහුණත් හැසිරීම අභිරුචිකරණය කරන්න';

  @override
  String optionsCount(int count) {
    return 'විකල්ප $count';
  }

  @override
  String get themeAndAppearance => 'තේමාව සහ පෙනුම';

  @override
  String get focusBorderColor => 'නාභිගත මායිම් වර්ණය';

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
  String get watchedIndicators => 'දර්ශක නැරඹුවා';

  @override
  String get always => 'සෑම විටම';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'නොදුටු සඟවන්න';

  @override
  String get episodesOnly => 'කථාංග පමණි';

  @override
  String get never => 'කවදාවත් නැහැ';

  @override
  String get focusExpansionAnimation => 'අවධානය පුළුල් කිරීමේ සජීවිකරණය';

  @override
  String get desktopUiScale => 'ඩෙස්ක්ටොප් UI පරිමාණය';

  @override
  String get scaleFocusedCards =>
      'පරිමාණ නාභිගත කළ හෝ තබා ඇති කාඩ්පත් සහ ටයිල්';

  @override
  String get backgroundBackdrops => 'පසුබිම් පසුබිම්';

  @override
  String get showBackdropImages => 'අන්තර්ගතය පිටුපස පසුබිම් රූප පෙන්වන්න';

  @override
  String get seriesThumbnails => 'මාලාවේ සිඟිති රූ';

  @override
  String get seriesThumbnailsDescription =>
      'කථාංග පමණි: එක් එක් පේළි රූප වර්ගයට ගැළපෙන ශ්‍රේණි කලා කෘති භාවිත කරන්න';

  @override
  String get homeRowInfoOverlay => 'මුල් පේළි තොරතුරු ආවරණය';

  @override
  String get showTitleMetadataOnHomeRows =>
      'මුල් පේළි බ්‍රවුස් කරන විට මාතෘකාව සහ පාර-දත්ත පෙන්වන්න';

  @override
  String get clockDisplay => 'ඔරලෝසු සංදර්ශකය';

  @override
  String get inMenus => 'මෙනු වල';

  @override
  String get inVideo => 'වීඩියෝ එකේ';

  @override
  String get seasonalEffects => 'සෘතුමය බලපෑම්';

  @override
  String get seasonalEffectsDescription => 'දෘශ්ය ප්රයෝග සහ සෘතුමය සැරසිලි';

  @override
  String get snow => 'හිම';

  @override
  String get fireworks => 'ගිනිකෙළි';

  @override
  String get confetti => 'කොන්ෆෙට්ටි';

  @override
  String get fallingLeaves => 'වැටෙන කොළ';

  @override
  String get themeMusic => 'තේමා සංගීතය';

  @override
  String get playThemeMusicOnDetailPages =>
      'විස්තර පිටුවල තේමා සංගීතය වාදනය කරන්න';

  @override
  String get themeMusicVolume => 'තේමා සංගීත පරිමාව';

  @override
  String get themeMusicSettingsSubtitle =>
      'විස්තර පිටු, මුල් තිර පේළි සහ හඬ පරිමාව';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'මුල් පේළිවල තේමා සංගීතය';

  @override
  String get playWhenBrowsingHomeScreen =>
      'මුල් තිරය බ්‍රවුස් කරන විට සෙල්ලම් කරන්න';

  @override
  String get loopThemeMusic => 'තේමා සංගීතය පුනරාවර්තනය කරන්න';

  @override
  String get loopThemeMusicSubtitle =>
      'ගීතය එක් වරක් වාදනය කරනවා වෙනුවට නැවත නැවත වාදනය කරන්න';

  @override
  String get detailsBackgroundBlur => 'විස්තර පසුබිම බොඳ කිරීම';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'බ්‍රවුස් කිරීමේ පසුබිම බොඳ කිරීම';

  @override
  String get maxStreamingBitrate => 'උපරිම Streaming Bitrate';

  @override
  String get maxResolution => 'උපරිම විභේදනය';

  @override
  String get playerZoomMode => 'ක්‍රීඩක විශාලන ප්‍රකාරය';

  @override
  String get settingsScrollWheelAction => 'මූසික අනුචලන රෝදය';

  @override
  String get settingsScrollWheelActionDescription =>
      'ධාවනය අතරතුර වීඩියෝව මතින් මූසික රෝදය අනුචලනය කිරීමෙන් සිදුවන දේ තෝරන්න.';

  @override
  String get scrollWheelActionOff => 'අක්‍රියයි';

  @override
  String get scrollWheelActionSeek => 'ගමන් කරන්න (ඉදිරියට / ආපසු)';

  @override
  String get scrollWheelActionVolume => 'හඬ පරිමාව';

  @override
  String get playerTooltipVolume => 'හඬ පරිමාව';

  @override
  String get fit => 'සුදුසුයි';

  @override
  String get autoCrop => 'ස්වයංක්‍රීය බෝග';

  @override
  String get stretch => 'දිගු කරන්න';

  @override
  String get refreshRateSwitching => 'නැවුම් අනුපාත මාරු කිරීම';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'රූපවාහිනියේ පරිමාණය';

  @override
  String get scaleOnDevice => 'උපාංගය මත පරිමාණය';

  @override
  String get trickPlay => 'උපක්‍රම වාදනය';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'සොයන විට පෙරදසුන් සිඟිති රූ පෙන්වන්න';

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
  String get showDescriptionOnPause => 'විරාමය මත විස්තරය පෙන්වන්න';

  @override
  String get dimVideoShowOverview =>
      'විරාමය ඇති අතරතුර වීඩියෝව අඳුරු කර දළ විශ්ලේෂණය පෙළ පෙන්වන්න';

  @override
  String get osdLockButton => 'OSD අගුළු බොත්තම';

  @override
  String get osdLockButtonDescription =>
      'දිගු එබීම දක්වා ස්පර්ශ ආදානය අවහිර කරන අගුළු බොත්තමක් පෙන්වන්න';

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
  String get audioBehavior => 'ශ්රව්ය හැසිරීම්';

  @override
  String get directStream => 'සෘජු ධාරාව';

  @override
  String get downmixToStereo => 'ස්ටීරියෝ වෙත ඩවුන්මික්ස් කරන්න';

  @override
  String get defaultAudioLanguage => 'පෙරනිමි ශ්‍රව්‍ය භාෂාව';

  @override
  String get fallbackAudioLanguage => 'විකල්ප ශ්‍රව්‍ය භාෂාව';

  @override
  String get preferDefaultAudioTrack => 'පෙරනිමි ශ්‍රව්‍ය පථයට මුල් තැන දෙන්න';

  @override
  String get preferDefaultAudioTrackDescription =>
      'දේශීයකරණය කළ හඬකැවීමට වඩා මුල් ශ්‍රව්‍ය පථයට මුල් තැන දෙන්න.';

  @override
  String get preferAudioDescription => 'ශ්‍රව්‍ය විස්තර පථවලට මුල් තැන දෙන්න';

  @override
  String get preferAudioDescriptionDescription =>
      'සාමාන්‍ය පථවලට වඩා ශ්‍රව්‍ය විස්තර පථවලට මුල් තැන දෙන්න.';

  @override
  String get transcodingAudio => 'ට්‍රාන්ස්කෝඩිං (ශ්‍රව්‍ය)';

  @override
  String get directStreamRemux => 'සෘජු ප්‍රවාහය (Remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'ට්‍රාන්ස්කෝඩිං (බිට්රේට් හෝ විභේදනය)';

  @override
  String get transcodingVideoAndAudio => 'ට්‍රාන්ස්කෝඩිං (වීඩියෝ සහ ශ්‍රව්‍ය)';

  @override
  String get transcodingVideo => 'ට්‍රාන්ස්කෝඩිං (වීඩියෝ)';

  @override
  String get autoServerDefault => 'ස්වයංක්‍රීය (සේවාදායක පෙරනිමිය)';

  @override
  String get english => 'ඉංග්රීසි';

  @override
  String get spanish => 'ස්පාඤ්ඤ';

  @override
  String get french => 'ප්රංශ';

  @override
  String get german => 'ජර්මන්';

  @override
  String get italian => 'ඉතාලි';

  @override
  String get portuguese => 'පෘතුගීසි';

  @override
  String get japanese => 'ජපන්';

  @override
  String get korean => 'කොරියානු';

  @override
  String get chinese => 'චීන';

  @override
  String get russian => 'රුසියානු';

  @override
  String get arabic => 'අරාබි';

  @override
  String get hindi => 'හින්දි';

  @override
  String get dutch => 'ලන්දේසි';

  @override
  String get swedish => 'ස්වීඩන්';

  @override
  String get norwegian => 'නෝර්වීජියානු';

  @override
  String get danish => 'ඩෙන්මාර්ක';

  @override
  String get finnish => 'ෆින්ලන්ත';

  @override
  String get polish => 'පෝලන්ත';

  @override
  String get ac3Passthrough => 'AC3 පාස්ත්‍රූ';

  @override
  String get dtsPassthrough => 'DTS පාස්ත්‍රූ';

  @override
  String get trueHdSupport => 'TrueHD සහාය';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS ශ්‍රව්‍ය AVR වෙත පමණි; ග්‍රාහක සහාය සහ DTS මූලාශ්‍ර ධාවන පථය අවශ්‍ය වේ';

  @override
  String get settingsAudioFallbackCodec => 'විකල්ප ශ්‍රව්‍ය කෝඩෙක්';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'මූලාශ්‍ර ප්‍රවාහය සෘජුව වාදනය කිරීමට හෝ පාස්ත්‍රූ කිරීමට නොහැකි විට බහු-නාලිකා ශ්‍රව්‍ය ට්‍රාන්ස්කෝඩ් කිරීමට ඉලක්ක ආකෘතිය තෝරන්න.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'ස්වයංක්‍රීයව හඳුනාගන්න\n(නිර්දේශිත)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(පෙරනිමි)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(ස්ටීරියෝ පමණි)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(කාර්යක්ෂම)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(හානි රහිත)';

  @override
  String get settingsMaxAudioChannels => 'උපරිම ශ්‍රව්‍ය නාලිකා';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Configure the maximum channels of your audio setup. Anything with more channels is mixed down or converted to fit.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'ස්වයංක්‍රීයව හඳුනාගන්න\n(දෘඪාංග පෙරනිමිය)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 මොනෝ';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 ස්ටීරියෝ';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 සරවුන්ඩ්';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 ක්වඩ්‍රොෆොනික්';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 සරවුන්ඩ්';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 සරවුන්ඩ්';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 සරවුන්ඩ්';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 සරවුන්ඩ්';

  @override
  String get settingsAudioPassthroughAdvanced => 'පාස්ත්‍රූ (උසස්)';

  @override
  String get settingsAudioCodecPassthrough => 'කෝඩෙක් පාස්ත්‍රූ';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'ඔබේ AVR හෝ HDMI ග්‍රාහකය සහාය දක්වන ආකෘති පමණක් සබල කරන්න.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 පාස්ත්‍රූ';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core පාස්ත්‍රූ';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA පාස්ත්‍රූ';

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
  String get settingsAudioTrueHdPassthrough => 'TrueHD පාස්ත්‍රූ';

  @override
  String get settingsDetectedAudioCapabilities => 'හඳුනාගත් ශ්‍රව්‍ය හැකියාවන්';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'ධාවන කාලයේ හැකියාවන් පිළිබඳ තොරතුරු තවම නොමැත.';

  @override
  String get settingsAudioRouteLabel => 'මාර්ගය';

  @override
  String get settingsAudioDecodeLabel => 'විකේතනය';

  @override
  String get settingsAudioPassthroughLabel => 'පාස්ත්‍රූ';

  @override
  String get settingsAudioHdRoute => 'HD ශ්‍රව්‍ය මාර්ගය';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'ස්පීකරය';

  @override
  String get settingsAudioRouteHeadphones => 'හෙඩ්ෆෝන්';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'දෝෂ නිර්ණය';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'වීඩියෝ මට්ටම';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'වීඩියෝ පරාසය';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'උපසිරැසි කෝඩෙක්';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'අවසර ලත් ශ්‍රව්‍ය කෝඩෙක්';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'HLS MPEG-TS ශ්‍රව්‍ය කෝඩෙක්';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'HLS fMP4 ශ්‍රව්‍ය කෝඩෙක්';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'audio-spdif පාස්ත්‍රූ';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute =>
      'ක්‍රියාකාරී ශ්‍රව්‍ය මාර්ගය';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'මාර්ගයේ HD ශ්‍රව්‍ය සහාය';

  @override
  String get nightMode => 'රාත්රී මාදිලිය';

  @override
  String get compressDynamicRange => 'ගතික පරාසය සම්පීඩනය කරන්න';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'උසස් mpv';

  @override
  String get enableCustomMpvConf => 'අභිරුචි mpv.conf සබල කරන්න';

  @override
  String get applyMpvConfBeforePlayback =>
      'නැවත ධාවනය ආරම්භ කිරීමට පෙර පරිශීලක-නිශ්චිත mpv.conf යොදන්න';

  @override
  String get unsafeAdvancedMpvOptions => 'අනාරක්ෂිත උසස් mpv විකල්ප';

  @override
  String get unsafeMpvOptionsDescription =>
      'පුළුල් mpv විකල්ප කට්ටලයකට ඉඩ දෙන්න. පසුධාවන හැසිරීම බිඳ දැමිය හැක.';

  @override
  String get hardwareDecoding => 'දෘඪාංග විකේතනය කිරීම';

  @override
  String get hardwareDecodingSubtitle =>
      'කාර්ය සාධනය වැඩි දියුණු කළ හැකි නමුත් සමහර උපාංගවල නැවත ධාවනය ගැටලු ඇති කළ හැක.';

  @override
  String get nextUpAndQueuing => 'ඊළඟට සහ පෝලිමේ';

  @override
  String get nextUpDisplay => 'ඊළඟට දර්ශනය';

  @override
  String get extended => 'දිගු කර ඇත';

  @override
  String get minimal => 'අවමයි';

  @override
  String get nextUpTimeout => 'ඊළඟට කල් ඉකුත්වීම';

  @override
  String secondsValue(int value) {
    return '$valueතත්';
  }

  @override
  String get mediaQueuing => 'මාධ්‍ය පෝලිමේ';

  @override
  String get autoQueueNextEpisodes => 'මීළඟ කථාංග ස්වයංක්‍රීය පෝලිමේ';

  @override
  String get stillWatchingPrompt => 'තවමත් Prompt නරඹමින්';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'කථාංග $episodesක් / පැය $hoursකට පසු';
  }

  @override
  String get resumeAndSkip => 'දිගටම කිරීම සහ මඟහැරීම';

  @override
  String get resumeRewind => 'දිගටම කිරීමේදී ආපසු යාම';

  @override
  String get unpauseRewind => 'Rewind නවත්වන්න';

  @override
  String get fiveSeconds => 'තත්පර 5 යි';

  @override
  String get tenSeconds => 'තත්පර 10 යි';

  @override
  String get fifteenSeconds => 'තත්පර 15 යි';

  @override
  String get thirtySeconds => 'තත්පර 30 යි';

  @override
  String get skipBackLength => 'ආපසු මඟහරින කාලය';

  @override
  String get skipForwardLength => 'ඉදිරියට මඟහරින කාලය';

  @override
  String get customMpvConfPath => 'අභිරුචි mpv.conf මාර්ගය';

  @override
  String get notSetMpvConf =>
      'සකසා නැත. Moon TV යෙදුම්/දත්ත ෆෝල්ඩරවල පෙරනිමි mpv.conf එකක් උත්සාහ කරනු ඇත.';

  @override
  String get selectMpvConf => 'mpv.conf තෝරන්න';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'විලාස සැකසුම් (ප්‍රමාණය, වර්ණය, ඕෆ්සෙට්) පෙළ-පාදක උපසිරැසි සඳහා (SRT, VTT, TTML) අදාළ වේ. \"ASS/SSA Direct Play\" ක්‍රියාවිරහිත කර ඇත්නම් මිස ASS/SSA උපසිරැසි ඔවුන්ගේම කාවැද්දූ මෝස්තරයක් භාවිතා කරයි. Bitmap උපසිරැසි (PGS, DVB, VobSub) නැවත සකස් කළ නොහැක.';

  @override
  String get defaultSubtitleLanguage => 'පෙරනිමි උපසිරැසි භාෂාව';

  @override
  String get defaultToNoSubtitles => 'උපසිරැසි නැත යන්නට පෙරනිමිය';

  @override
  String get turnOffSubtitlesByDefault => 'පෙරනිමියෙන් උපසිරැසි අක්‍රිය කරන්න';

  @override
  String get subtitleSize => 'උපසිරැසි ප්රමාණය';

  @override
  String get textFillColor => 'පෙළ පිරවුම් වර්ණය';

  @override
  String get backgroundColor => 'පසුබිම් වර්ණය';

  @override
  String get textStrokeColor => 'පෙළ පහර වර්ණය';

  @override
  String get subtitleCustomization => 'උපසිරැසි අභිරුචිකරණය';

  @override
  String get subtitleCustomizationDescription =>
      'උපසිරැසි පෙනුම අභිරුචිකරණය කරන්න';

  @override
  String get subtitleMode => 'උපසිරැසි ප්‍රකාරය';

  @override
  String get subtitleModeFlagged => 'සලකුණු කළ';

  @override
  String get subtitleModeAlways => 'සැමවිටම';

  @override
  String get subtitleModeForeign => 'විදෙස්';

  @override
  String get subtitleModeForced => 'බලාත්මක';

  @override
  String get subtitleModeFlaggedDescription =>
      'මාධ්‍ය ගොනුවේ පාරදත්තවල \"default\" හෝ \"forced\" ලෙස අභ්‍යන්තරව සලකුණු කර ඇති පථ වාදනය කරයි.';

  @override
  String get subtitleModeAlwaysDescription =>
      'වීඩියෝවක් ආරම්භ වන සෑම විටම ස්වයංක්‍රීයව උපසිරැසි පූරණය කර පෙන්වයි.';

  @override
  String get subtitleModeForeignDescription =>
      'පෙරනිමි ශ්‍රව්‍ය පථය විදෙස් භාෂාවකින් නම් ස්වයංක්‍රීයව උපසිරැසි ක්‍රියාත්මක කරයි.';

  @override
  String get subtitleModeForcedDescription =>
      'forced පාරදත්ත සලකුණින් පැහැදිලිව ටැග් කර ඇති උපසිරැසි පමණක් පූරණය කරයි.';

  @override
  String get subtitleModeNoneDescription =>
      'ස්වයංක්‍රීය උපසිරැසි පූරණය සම්පූර්ණයෙන්ම අබල කරයි.';

  @override
  String get fallbackSubtitleLanguage => 'විකල්ප උපසිරැසි භාෂාව';

  @override
  String get subtitleStream => 'උපසිරැසි ප්‍රවාහය';

  @override
  String get subtitlePreviewText =>
      'ඉක්මන් දුඹුරු නරියා කම්මැලි බල්ලා උඩින් පනිනවා';

  @override
  String get verticalOffset => 'සිරස් ඕෆ්සෙට්';

  @override
  String get pgsDirectPlay => 'PGS සෘජු වාදනය';

  @override
  String get directPlayPgsSubtitles => 'සෘජු වාදනය PGS උපසිරැසි';

  @override
  String get assSsaDirectPlay => 'ASS/SSA සෘජු වාදනය';

  @override
  String get directPlayAssSsaSubtitles => 'සෘජු වාදනය ASS/SSA උපසිරැසි';

  @override
  String get white => 'සුදු';

  @override
  String get black => 'කළු';

  @override
  String get yellow => 'කහ';

  @override
  String get green => 'කොළ පාටයි';

  @override
  String get cyan => 'සියන්';

  @override
  String get red => 'රතු';

  @override
  String get transparent => 'විනිවිද පෙනෙන';

  @override
  String get semiTransparentBlack => 'අර්ධ විනිවිද පෙනෙන කළු';

  @override
  String get global => 'ගෝලීය';

  @override
  String get desktop => 'ඩෙස්ක්ටොප්';

  @override
  String get mobile => 'ජංගම';

  @override
  String get tv => 'රූපවාහිනිය';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile පැතිකඩේ සැකසීම් පූරණය කරන ලදී.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile පැතිකඩේ සැකසීම් පූරණය කිරීමට අසමත් විය.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'දේශීය සැකසීම් $profile පැතිකඩට සමමුහුර්ත කරන ලදී.';
  }

  @override
  String get customizationProfile => 'අභිරුචිකරණ පැතිකඩ';

  @override
  String get customizationProfileDescription =>
      'පූරණය කිරීමට, සංස්කරණය කිරීමට සහ සමමුහුර්ත කිරීමට පැතිකඩ තෝරන්න. උපාංග පැතිකඩක් එය අභිබවා යන්නේ නම් මිස Global සෑම තැනකම අදාළ වේ. හරිත තිත ඔබගේ වත්මන් උපාංග පැතිකඩ සලකුණු කරයි.';

  @override
  String get loadProfile => 'පැතිකඩ පූරණය කරන්න';

  @override
  String get syncing => 'සමමුහුර්ත කරමින්...';

  @override
  String get syncToProfile => 'පැතිකඩ වෙත සමමුහුර්ත කරන්න';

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
  String get profileSyncHidden => 'පැතිකඩ සමමුහුර්ත කිරීම සැඟවී ඇත';

  @override
  String get enablePluginSyncDescription =>
      'මෙහි පැතිකඩ පාලන පෙන්වීමට Plugin සැකසීම් තුළ Server Plugin Sync සබල කරන්න.';

  @override
  String get quality => 'ගුණාත්මකභාවය';

  @override
  String get defaultDownloadQuality => 'පෙරනිමි බාගත කිරීමේ ගුණාත්මකභාවය';

  @override
  String get network => 'ජාලය';

  @override
  String get wifiOnlyDownloads => 'WiFi-පමණි බාගැනීම්';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'සේවාදායකයේ බාගැනීම් පෙන්වන්න';

  @override
  String get reportDownloadsActivitySubtitle =>
      'ඔබේ ට්‍රාන්ස්කෝඩ් කළ බාගැනීම් උපකරණ පුවරුවේ බැලීමට සේවාදායක පරිපාලකයාට ඉඩ දෙන්න';

  @override
  String get onlyDownloadOnWifi => 'WiFi වෙත සම්බන්ධ වූ විට පමණක් බාගත කරන්න';

  @override
  String get storage => 'ගබඩා කිරීම';

  @override
  String get storageUsed => 'භාවිතා කරන ගබඩා';

  @override
  String get manage => 'කළමනාකරණය කරන්න';

  @override
  String get calculating => 'ගණනය කරමින්...';

  @override
  String get downloadLocation => 'ස්ථානය බාගන්න';

  @override
  String get defaultLabel => 'පෙරනිමිය';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'බාගැනීම් ෆෝල්ඩරයට සුරකින්න';

  @override
  String get downloadsVisibleToOtherApps =>
      'බාගැනීම්/MoonTV, වෙනත් යෙදුම්වලට දෘශ්‍යමාන වේ';

  @override
  String get dangerZone => 'අවදානම් කලාපය';

  @override
  String get clearAllDownloads => 'සියලුම බාගැනීම් හිස් කරන්න';

  @override
  String get original => 'මුල්';

  @override
  String get changeDownloadLocation => 'බාගැනීම් ස්ථානය වෙනස් කරන්න';

  @override
  String get changeDownloadLocationDescription =>
      'නව බාගැනීම් තෝරාගත් ෆෝල්ඩරයට සුරකිනු ඇත. පවතින බාගැනීම් ඒවායේ වත්මන් ස්ථානයේ පවතිනු ඇති අතර ගබඩා සැකසීම් වෙතින් කළමනාකරණය කළ හැක.';

  @override
  String get confirm => 'තහවුරු කරන්න';

  @override
  String get cannotWriteToFolder =>
      'තෝරාගත් ෆෝල්ඩරයට ලිවිය නොහැක. කරුණාකර වෙනත් ස්ථානයක් තෝරන්න හෝ ගබඩා අවසර ලබා දෙන්න.';

  @override
  String get saveToDownloadsFolderQuestion => 'බාගැනීම් ෆෝල්ඩරයට සුරකින්නද?';

  @override
  String get saveToDownloadsFolderDescription =>
      'බාගත කළ මාධ්‍ය ඔබගේ උපාංගයේ බාගැනීම්/MoonTV වෙත සුරකිනු ඇත. මෙම ගොනු ඔබගේ ගැලරිය හෝ සංගීත වාදකය වැනි වෙනත් යෙදුම්වලට දෘශ්‍යමාන වනු ඇත.\n\nපවතින බාගැනීම් ඒවායේ වත්මන් ස්ථානයේ පවතිනු ඇත.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'සබල කරන්න';

  @override
  String get clearAllDownloadsWarning =>
      'මෙය බාගත කළ සියලුම මාධ්‍ය මකනු ඇති අතර පසුගමනය කළ නොහැක.';

  @override
  String get clearAll => 'සියල්ල හිස් කරන්න';

  @override
  String get navigationStyle => 'නාවික විලාසය';

  @override
  String get topBar => 'ඉහළ තීරුව';

  @override
  String get leftSidebar => 'වම් පැති තීරුව';

  @override
  String get showShuffleButton => 'ෂෆල් බොත්තම පෙන්වන්න';

  @override
  String get showGenresButton => 'ප්‍රභේද බොත්තම පෙන්වන්න';

  @override
  String get showFavoritesButton => 'ප්‍රියතම බොත්තම පෙන්වන්න';

  @override
  String get showLibrariesInToolbar => 'මෙවලම් තීරුවේ පුස්තකාල පෙන්වන්න';

  @override
  String get navbarAlwaysExpanded => 'සංචාලන තීරුවේ ලේබල සැමවිටම විදහන්න';

  @override
  String get showSeerrButton => '\"සොයා ගන්න\" බොත්තම පෙන්වන්න';

  @override
  String get navbarOpacity => 'Navbar පාරාන්ධතාව';

  @override
  String get navbarColor => 'නවබාර් වර්ණය';

  @override
  String get gray => 'අළු';

  @override
  String get darkBlue => 'තද නිල්';

  @override
  String get purple => 'දම් පාට';

  @override
  String get teal => 'ටීල්';

  @override
  String get navy => 'නාවික හමුදාව';

  @override
  String get charcoal => 'අඟුරු';

  @override
  String get brown => 'දුඹුරු';

  @override
  String get darkRed => 'තද රතු';

  @override
  String get darkGreen => 'තද කොළ';

  @override
  String get slate => 'ස්ලයිට්';

  @override
  String get indigo => 'ඉන්ඩිගෝ';

  @override
  String get libraryDisplay => 'පුස්තකාල සංදර්ශකය';

  @override
  String get posterSize => 'පෝස්ටර් ප්රමාණය';

  @override
  String get extraLarge => 'අති විශාල';

  @override
  String get imageType => 'රූප වර්ගය';

  @override
  String get posterLabel => 'පෝස්ටර්';

  @override
  String get thumbnailLabel => 'සිඟිති රුව';

  @override
  String get bannerLabel => 'බැනරය';

  @override
  String get overridePerLibrarySettings => 'එක් පුස්තකාලයේ සිටුවම් අභිබවා යන්න';

  @override
  String get applyImageTypeToAllLibraries =>
      'සියලුම පුස්තකාල සඳහා රූප වර්ගය යොදන්න';

  @override
  String get multiServerLibraries => 'බහු-සේවාදායක පුස්තකාල';

  @override
  String get showLibrariesFromAllServers =>
      'සියලුම සම්බන්ධිත සර්වර් වලින් පුස්තකාල පෙන්වන්න';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'ෆෝල්ඩර දර්ශනය සබල කරන්න';

  @override
  String get showFolderBrowsingOption => 'ෆෝල්ඩර බ්‍රවුසින් විකල්පය පෙන්වන්න';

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
  String get groupItemsIntoCollections => 'අයිතම එකතුවලට කාණ්ඩගත කරන්න';

  @override
  String get hideCollectionAssociatedItems =>
      'පුස්තකාල පිරික්සන විට එකතුවකට අයත් පුස්තකාල අයිතම සඟවන්න';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'පුස්තකාල කාණ්ඩගත කිරීමේ දැන්වීම';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'මෙම සැකසුම භාවිත කිරීමට, සේවාදායකයේ ඔබේ පුස්තකාලයේ Display සැකසීම් යටතේ \"Group movies into collections\" සහ/හෝ \"Group shows into collections\" පුස්තකාල සැකසීම් සබල කර ඇති බවට වග බලා ගන්න.';

  @override
  String get libraryVisibility => 'පුස්තකාල දෘශ්‍යතාව';

  @override
  String get libraryVisibilityDescription =>
      'පුස්තකාලයකට මුල් පිටුව දෘශ්‍යතාව ටොගල් කරන්න. වෙනස්කම් බලාත්මක වීමට Moon TV නැවත ආරම්භ කරන්න.';

  @override
  String get showInNavigation => 'සංචාලනය තුළ පෙන්වන්න';

  @override
  String get showInLatestMedia => 'නවතම මාධ්‍යවල පෙන්වන්න';

  @override
  String get sourceLibraries => 'මූලාශ්ර පුස්තකාල';

  @override
  String get unknown => 'නොදන්නා';

  @override
  String get sourceCollections => 'මූලාශ්ර එකතු කිරීම්';

  @override
  String get excludedGenres => 'බැහැර කළ ප්‍රභේද';

  @override
  String get selectAll => 'සියල්ල තෝරන්න';

  @override
  String itemsSelected(int count) {
    return '$countක් තෝරා ඇත';
  }

  @override
  String get mediaBar => 'මාධ්ය තීරුව';

  @override
  String get mediaSources => 'මාධ්ය මූලාශ්ර';

  @override
  String get behavior => 'හැසිරීම';

  @override
  String get seconds => 'තත්පර';

  @override
  String get localPreviews => 'දේශීය පෙරදසුන්';

  @override
  String get localPreviewsDescription =>
      'ට්‍රේලරය, මාධ්‍ය සහ ශ්‍රව්‍ය පෙරදසුන් වින්‍යාස කරන්න.';

  @override
  String get mediaBarMode => 'මාධ්‍ය තීරු විලාසය';

  @override
  String get mediaBarModeDescription =>
      'Moonfin, MakD අතර තෝරන්න, නැතහොත් මාධ්‍ය තීරුව අක්‍රිය කරන්න';

  @override
  String get mediaBarModeMoonfin => 'සම්භාව්‍ය';

  @override
  String get mediaBarModeMakd => 'මැක්ඩී';

  @override
  String get mediaBarModeOff => 'අක්‍රියයි';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'මාධ්‍ය තීරුව සබල කරන්න';

  @override
  String get showFeaturedContentSlideshow =>
      'නිවසේ විශේෂාංගගත අන්තර්ගත විනිවිදක පෙන්වන්න';

  @override
  String get contentType => 'අන්තර්ගත වර්ගය';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'චිත්‍රපට සහ රූපවාහිනී වැඩසටහන්';

  @override
  String get moviesOnly => 'චිත්‍රපට පමණයි';

  @override
  String get tvShowsOnly => 'රූපවාහිනී වැඩසටහන් පමණි';

  @override
  String get itemCount => 'අයිතම ගණන';

  @override
  String get noneSelected => 'කිසිවක් තෝරා නැත';

  @override
  String get noneExcluded => 'කිසිවක් බැහැර කර නැත';

  @override
  String get autoAdvance => 'ස්වයංක්‍රීය අත්තිකාරම්';

  @override
  String get autoAdvanceSlides => 'ඊළඟ ස්ලයිඩයට ස්වයංක්‍රීයව ඉදිරියට යන්න';

  @override
  String get autoAdvanceInterval => 'ස්වයංක්‍රීය අත්තිකාරම් පරතරය';

  @override
  String get trailerPreview => 'ට්‍රේලර් පෙරදසුන';

  @override
  String get autoPlayTrailers =>
      'තත්පර 3කට පසු මාධ්‍ය තීරුවේ ට්‍රේලර් ස්වයංක්‍රීයව ධාවනය කරන්න';

  @override
  String get trailerAudio => 'ට්‍රේලර ශ්‍රව්‍යය';

  @override
  String get enableTrailerAudio =>
      'මාධ්‍ය තීරුවේ ට්‍රේලර සඳහා ශ්‍රව්‍යය සබල කරන්න';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'කථාංග පෙරදසුන';

  @override
  String get mediaPreview => 'මාධ්ය පෙරදසුන';

  @override
  String get episodePreviewDescription =>
      'නාභිගත, සැරිසැරූ, හෝ දිගු-පීඩිත කාඩ්පත් මත තත්පර 30ක පේළිගත පෙරදසුනක් වාදනය කරන්න';

  @override
  String get mediaPreviewDescription =>
      'නාභිගත, සැරිසැරූ, හෝ දිගු වේලාවක් එබූ කාඩ්පත් මත තත්පර 30ක පේළිගත පෙරදසුනක් වාදනය කරන්න';

  @override
  String get previewAudio => 'ශ්‍රව්‍ය පෙරදසුන් කරන්න';

  @override
  String get enablePreviewAudio =>
      'ට්‍රේලරය සහ කථාංග පෙරදසුන් සඳහා ශ්‍රව්‍ය සබල කරන්න';

  @override
  String get latestMedia => 'නවතම මාධ්‍ය';

  @override
  String get recentlyReleased => 'මෑතකදී නිකුත් කරන ලදී';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'මගේ මාධ්‍ය';

  @override
  String get myMediaSmall => 'මගේ මාධ්‍ය (කුඩා)';

  @override
  String get continueWatching => 'නැරඹීම දිගටම කරගෙන යන්න';

  @override
  String get resumeAudio => 'ශ්‍රව්‍ය නැවත ආරම්භ කරන්න';

  @override
  String get resumeBooks => 'පොත් නැවත ආරම්භ කරන්න';

  @override
  String get activeRecordings => 'ක්රියාකාරී පටිගත කිරීම්';

  @override
  String get nextUp => 'ඊළඟට';

  @override
  String get playlists => 'ධාවන ලැයිස්තු';

  @override
  String get liveTV => 'සජීවී රූපවාහිනිය';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'මුල් පිටුව කොටස්';

  @override
  String get resetToDefaults => 'පෙරනිමියට යළි පිහිටුවන්න';

  @override
  String get homeRowPosterSize => 'මුල් පේළි පෝස්ටර් ප්රමාණය';

  @override
  String get perRowImageTypeSelection => 'පේළියකට රූප වර්ගය තේරීම';

  @override
  String get configureImageTypeForEachRow =>
      'එක් එක් සක්‍රීය මුල් පේළිය සඳහා රූප වර්ගය වින්‍යාස කරන්න';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'දිගටම නැරඹීම සහ ඊළඟට ඒකාබද්ධ කරන්න';

  @override
  String get combineBothRows => 'පේළි දෙකම එක් නිවසක කොටසකට ඒකාබද්ධ කරන්න';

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
  String get fullScreenRows => 'විස්තීරණ මුල් තිර පේළි';

  @override
  String get fullScreenRowsDescription =>
      'මුල් තිර පේළි එක් තිරයකට පේළි 1කට සීමා කරන්න';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'පේළි රූප වර්ගය අනුව';

  @override
  String get perRowSettings => 'පේළියකට සැකසීම්';

  @override
  String get autoLogin => 'ස්වයංක්‍රීය පිවිසුම';

  @override
  String get lastUser => 'අවසාන පරිශීලකයා';

  @override
  String get currentUser => 'වත්මන් පරිශීලකයා';

  @override
  String get alwaysAuthenticate => 'සැමවිටම සත්‍යාපනය කරන්න';

  @override
  String get requirePasswordWithToken =>
      'ගබඩා කර ඇති ටෝකනය සමඟ පවා මුරපදය අවශ්‍ය වේ';

  @override
  String get confirmExit => 'පිටවීම තහවුරු කරන්න';

  @override
  String get showConfirmationBeforeExiting =>
      'පිටවීමට පෙර තහවුරු කිරීම පෙන්වන්න';

  @override
  String get blockContentWithRatings =>
      'පහත ශ්‍රේණිගත කිරීම් සමඟ අන්තර්ගතය අවහිර කරන්න:';

  @override
  String get noContentRatingsFound =>
      'මෙම සේවාදායකයේ අන්තර්ගත ශ්‍රේණිගත කිරීම් තවමත් හමු නොවීය.';

  @override
  String get couldNotLoadServerRatings =>
      'සේවාදායක ශ්‍රේණිගත කිරීම් පූරණය කළ නොහැකි විය. සුරැකි ඇගයීම් පමණක් පෙන්වමින්.';

  @override
  String get couldNotRefreshRatings =>
      'සේවාදායකයෙන් ශ්‍රේණිගත කිරීම් නැවුම් කිරීමට නොහැකි විය. සුරැකි ඇගයීම් පෙන්වමින්.';

  @override
  String get enablePinCode => 'PIN කේතය සබල කරන්න';

  @override
  String get requirePinToAccess =>
      'ඔබගේ ගිණුමට ප්‍රවේශ වීමට PIN එකක් අවශ්‍ය වේ';

  @override
  String get changePin => 'PIN වෙනස් කරන්න';

  @override
  String get setNewPinCode => 'නව PIN කේතයක් සකසන්න';

  @override
  String get removePin => 'PIN ඉවත් කරන්න';

  @override
  String get removePinProtection => 'PIN කේත ආරක්ෂාව ඉවත් කරන්න';

  @override
  String get screensaver => 'තිර සුරැකුම';

  @override
  String get inAppScreensaver => 'යෙදුම තුළ තිර සුරැකුම';

  @override
  String get enableBuiltInScreensaver => 'බිල්ට් තිර සුරැකුම සබල කරන්න';

  @override
  String get mode => 'ප්‍රකාරය';

  @override
  String get libraryArt => 'පුස්තකාල කලාව';

  @override
  String get logo => 'ලාංඡනය';

  @override
  String get clock => 'ඔරලෝසුව';

  @override
  String get timeout => 'කාලය හමාරයි';

  @override
  String minutesShort(int minutes) {
    return 'මිනි. $minutes';
  }

  @override
  String get dimmingLevel => 'අඳුරු මට්ටම';

  @override
  String get maxAgeRating => 'උපරිම වයස් ශ්‍රේණිගත කිරීම';

  @override
  String get any => 'ඕනෑම';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'වයස් ශ්රේණිගත කිරීම අවශ්ය වේ';

  @override
  String get onlyShowRatedContent => 'ශ්‍රේණිගත කළ අන්තර්ගතය පමණක් පෙන්වන්න';

  @override
  String get showClock => 'ඔරලෝසුව පෙන්වන්න';

  @override
  String get displayClockDuringScreensaver =>
      'තිර සුරැකුම අතරතුර ඔරලෝසුව පෙන්වන්න';

  @override
  String get clockModeStatic => 'ස්ථිර';

  @override
  String get clockModeBouncing => 'පනින';

  @override
  String get rottenTomatoesCritics => 'කුණු වූ තක්කාලි (විවේචකයන්)';

  @override
  String get rottenTomatoesAudience => 'කුණු තක්කාලි (ප්‍රේක්ෂක)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'මෙටාක්‍රිටික්';

  @override
  String get metacriticUser => 'Metacritic (පරිශීලක)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'ලිපි පෙට්ටිය';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'ඇනිලිස්ට්';

  @override
  String get communityRating => 'ප්‍රජා ශ්‍රේණිගත කිරීම';

  @override
  String get ratings => 'ශ්රේණිගත කිරීම්';

  @override
  String get additionalRatings => 'අතිරේක ශ්රේණිගත කිරීම්';

  @override
  String get showMdbListAndTmdbRatings =>
      'MDBList සහ TMDB ශ්‍රේණිගත කිරීම් පෙන්වන්න';

  @override
  String get ratingLabels => 'ශ්‍රේණිගත කිරීමේ ලේබල';

  @override
  String get showLabelsNextToIcons =>
      'ශ්‍රේණිගත කිරීමේ අයිකන අසල ලේබල පෙන්වන්න';

  @override
  String get ratingBadges => 'ශ්‍රේණිගත කිරීමේ ලාංඡන';

  @override
  String get showDecorativeBadges =>
      'ශ්‍රේණිගත කිරීම් පිටුපස අලංකාර ලාංඡන පෙන්වන්න';

  @override
  String get episodeRatings => 'කථාංග ශ්‍රේණිගත කිරීම්';

  @override
  String get showRatingsOnEpisodes => 'තනි කථාංග මත ශ්‍රේණිගත කිරීම් පෙන්වන්න';

  @override
  String get ratingSources => 'ශ්රේණිගත කිරීමේ මූලාශ්ර';

  @override
  String get ratingSourcesDescription =>
      'යෙදුම පුරා පෙන්වා ඇති ශ්‍රේණිගත කිරීමේ මූලාශ්‍ර සබල කර නැවත ඇණවුම් කරන්න';

  @override
  String get pluginLabel => 'Moonbase ප්ලගිනය';

  @override
  String get pluginDetected => 'ප්ලගිනය අනාවරණය විය';

  @override
  String get pluginNotDetected => 'ප්ලගිනය අනාවරණය කර නොමැත';

  @override
  String get pluginDetectedDescription =>
      'සේවාදායක ප්ලගිනය අනාවරණය විය. පළමු වරට ප්ලගිනය සොයාගත් විට සමමුහුර්ත කිරීම ස්වයංක්‍රීයව සක්‍රීය වේ.';

  @override
  String get pluginNotDetectedDescription =>
      'සේවාදායක ප්ලගිනය දැනට අනාවරණය කර නොමැත. ස්ථානීය සැකසීම් තවමත් ඒවායේ සුරැකි අගයන් හෝ බිල්ට් පෙරනිමි භාවිතා කරයි.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nඅනුවාදය: $version';
  }

  @override
  String get availableServices => 'ලබා ගත හැකි සේවා';

  @override
  String get serverPluginSync => 'සේවාදායක ප්ලගින සමමුහුර්තකරණය';

  @override
  String get syncSettingsWithPlugin =>
      'සේවාදායක ප්ලගිනය සමඟ සැකසුම් සමමුහුර්ත කරන්න';

  @override
  String get whatSyncControls => 'සමමුහුර්ත පාලන මොනවාද';

  @override
  String get syncControlsDescription =>
      'සමමුහුර්තකරණය පාලනය කරන්නේ ප්ලගින පිටුබලය සහිත සැකසුම් සේවාදායකය වෙත තල්ලු කර ඇදගෙන යාම පමණි. ප්ලගින සමමුහුර්තකරණය සබල කර ඇති විට පැතිකඩ තේරීම සහ පැතිකඩ සමමුහුර්ත කිරීමේ ක්‍රියා අභිරුචිකරණ සැකසීම් තුළ ඇත.';

  @override
  String get recentRequests => 'මෑත ඉල්ලීම්';

  @override
  String get recentlyAdded => 'මෑතකදී එකතු කරන ලදී';

  @override
  String get trending => 'ප්රවණතා';

  @override
  String get popularMovies => 'ජනප්‍රිය චිත්‍රපට';

  @override
  String get movieGenres => 'චිත්‍රපට ප්‍රභේද';

  @override
  String get upcomingMovies => 'ඉදිරියට එන චිත්‍රපට';

  @override
  String get studios => 'චිත්රාගාර';

  @override
  String get popularSeries => 'ජනප්‍රිය මාලාව';

  @override
  String get seriesGenres => 'ශ්‍රේණි ප්‍රභේද';

  @override
  String get upcomingSeries => 'ඉදිරි මාලාව';

  @override
  String get networks => 'ජාල';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'සොයා ගන්න';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'පේළි පෙරනිමියට නැවත සකසන්න';

  @override
  String get enableSeerr => '\"සොයා ගන්න\" සබල කරන්න';

  @override
  String get showSeerrInNavigation =>
      'Show Discover in navigation (needs to be set up on the server)';

  @override
  String get seerrUnavailable =>
      'Unavailable because Discover is turned off on the server.';

  @override
  String get nsfwFilter => 'NSFW පෙරහන';

  @override
  String get hideAdultContent => 'ප්‍රතිඵලවල වැඩිහිටි අන්තර්ගතය සඟවන්න';

  @override
  String get seerrNotificationsSection => 'දැනුම්දීම්';

  @override
  String get seerrNotifyNewRequestsTitle => 'නව ඉල්ලීම් දැනුම්දීම්';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'යමෙකු ඉල්ලීමක් ඉදිරිපත් කරන විට මට දැනුම් දෙන්න';

  @override
  String get seerrNotifyLibraryAddedTitle => 'ඉල්ලීම් යාවත්කාලීන';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'අනුමත කළ, ප්‍රතික්ෂේප කළ සහ ඔබේ පුස්තකාලයට එක් කළ';

  @override
  String get seerrNotifyIssuesTitle => 'ගැටලු යාවත්කාලීන';

  @override
  String get seerrNotifyIssuesSubtitle => 'නව ගැටලු, පිළිතුරු සහ විසඳුම්';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'පුරන ලද්දේ: $username';
  }

  @override
  String get discoverRows => '\"සොයා ගන්න\" පිටුව';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Choose the rows to show on the Discover page. Drag to reorder. Your order follows you to your other devices.';

  @override
  String get discoverRowsDescription =>
      'Choose the rows to show on the Discover page. Drag to reorder.';

  @override
  String get enabled => 'සක්‍රියයි';

  @override
  String get hidden => 'සැඟවී ඇත';

  @override
  String get aboutTitle => 'ගැන';

  @override
  String versionValue(String version) {
    return 'අනුවාදය $version';
  }

  @override
  String get openSourceLicenses => 'විවෘත මූලාශ්ර බලපත්ර';

  @override
  String get sourceCode => 'මූලාශ්ර කේතය';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'දැන් යාවත්කාලීන සඳහා පරීක්ෂා කරන්න';

  @override
  String get checksLatestDesktopRelease =>
      'මෙම වේදිකාව සඳහා නවතම ඩෙස්ක්ටොප් නිකුතුව පරීක්ෂා කරයි';

  @override
  String get youAreUpToDate => 'ඔබ යාවත්කාලීනයි.';

  @override
  String get couldNotCheckForUpdates =>
      'දැන් යාවත්කාලීන සඳහා පරීක්ෂා කළ නොහැක.';

  @override
  String get noCompatibleUpdate =>
      'මෙම වේදිකාව සඳහා ගැළපෙන යාවත්කාලීන පැකේජයක් හමු නොවීය.';

  @override
  String get updateChecksNotSupported =>
      'යාවත්කාලීන චෙක්පත් මෙම වේදිකාවේ සහාය නොදක්වයි.';

  @override
  String get updateNotificationsDisabled => 'යාවත්කාලීන දැනුම්දීම් අබල කර ඇත.';

  @override
  String get pleaseWaitBeforeChecking =>
      'කරුණාකර නැවත පරීක්ෂා කිරීමට පෙර රැඳී සිටින්න.';

  @override
  String get latestUpdateAlreadyShown => 'නවතම යාවත්කාලීනය දැනටමත් පෙන්වා ඇත.';

  @override
  String get updateAvailable => 'යාවත්කාලීන ලබා ගත හැක.';

  @override
  String updateAvailableVersion(String version) {
    return 'යාවත්කාලීනයක් තිබේ: v$version';
  }

  @override
  String get updateNotifications => 'දැනුම්දීම් යාවත්කාලීන කරන්න';

  @override
  String get showWhenUpdatesAvailable => 'යාවත්කාලීන ලබා ගත හැකි විට පෙන්වන්න';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version තිබේ';
  }

  @override
  String get readReleaseNotes => 'නිකුතු සටහන් කියවන්න';

  @override
  String get downloadingUpdate => 'යාවත්කාලීනය බාගනිමින්...';

  @override
  String get updateDownloadFailed =>
      'යාවත්කාලීන බාගැනීම අසාර්ථක විය. කරුණාකර නැවත උත්සාහ කරන්න.';

  @override
  String get openReleasesPage => 'නිකුතු පිටුව විවෘත කරන්න';

  @override
  String get navigation => 'සංචලනය';

  @override
  String get watchedIndicatorsBackdrops => 'දර්ශක, පසුතල නැරඹුවා';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'නාභිගත වර්ණය, නැරඹූ දර්ශක, පසුතල';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar විලාසය, මෙවලම් තීරු බොත්තම්, පෙනුම';

  @override
  String get reorderToggleHomeRows => 'මුල් පේළි නැවත සකස් කර ටොගල් කරන්න';

  @override
  String get featuredContentAppearance => 'විශේෂාංග අන්තර්ගතය, පෙනුම';

  @override
  String get posterSizeImageTypeFolderView =>
      'පෝස්ටර් ප්‍රමාණය, රූප වර්ගය, ෆෝල්ඩර දර්ශනය';

  @override
  String get mdbListTmdbRatingSources =>
      'MDBList, TMDB, සහ ශ්‍රේණිගත කිරීමේ මූලාශ්‍ර';

  @override
  String get storageLimit => 'ගබඩා සීමාව';

  @override
  String get noLimit => 'සීමාවක් නැත';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'රූප හැඹිලි සීමාව';

  @override
  String get clearImageCache => 'රූප හැඹිලිය හිස් කරන්න';

  @override
  String get imageCacheCleared => 'රූප හැඹිලිය හිස් කරන ලදී';

  @override
  String get clear => 'හිස් කරන්න';

  @override
  String get browse => 'බ්‍රවුස් කරන්න';

  @override
  String get seerr => 'සොයා ගන්න';

  @override
  String get noResults => 'ප්‍රතිඵල නැත';

  @override
  String get seerrAvailableStatus => 'ලබා ගත හැක';

  @override
  String get seerrRequestedStatus => 'ඉල්ලා ඇත';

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
    return 'බාගත වෙමින් · $percent%';
  }

  @override
  String get seerrImportingStatus => 'ආයාත වෙමින්';

  @override
  String itemsCount(int count) {
    return 'අයිතම $count';
  }

  @override
  String get seerrSettings => '\"සොයා ගන්න\" සැකසීම්';

  @override
  String get requestMore => 'තවත් ඉල්ලන්න';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'ඉල්ලීම';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'ඉල්ලීම අවලංගු කරන්න';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Moon TV හි සෙල්ලම් කරන්න';

  @override
  String requestedByName(String name) {
    return '$name විසින් ඉල්ලා ඇත';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'අනුමත කරන්න';

  @override
  String get declineAction => 'ප්රතික්ෂේප කරන්න';

  @override
  String get similar => 'සමානයි';

  @override
  String get recommendations => 'නිර්දේශ';

  @override
  String cancelRequestForTitle(String title) {
    return '\"$title\" සඳහා ඉල්ලීම අවලංගු කරන්නද?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '\"$title\" සඳහා ඉල්ලීම් $countක් අවලංගු කරන්නද?';
  }

  @override
  String get keep => 'තබා ගන්න';

  @override
  String get itemNotFoundInLibrary =>
      'ඔබගේ Moon TV පුස්තකාලයේ අයිතමය හමු නොවීය';

  @override
  String get errorSearchingLibrary => 'පුස්තකාලය සෙවීමේ දෝෂයකි';

  @override
  String budgetAmount(String amount) {
    return 'අයවැය: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'ආදායම: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return '$type ඉල්ලන්න';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'ඉල්ලීම ඉදිරිපත් කරන්න';

  @override
  String get allSeasons => 'සියලුම වාර';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'උසස් විකල්ප';

  @override
  String get noServiceServersConfigured => 'සේවා සේවාදායකයන් වින්‍යාස කර නොමැත';

  @override
  String get server => 'සේවාදායකය';

  @override
  String get qualityProfile => 'ගුණාත්මක පැතිකඩ';

  @override
  String get rootFolder => 'මූල ෆෝල්ඩරය';

  @override
  String get showMore => 'තවත් පෙන්වන්න';

  @override
  String get appearances => 'පෙනී සිටීම්';

  @override
  String get crewSection => 'කාර්ය මණ්ඩලය';

  @override
  String ageValue(int age) {
    return 'වයස $age';
  }

  @override
  String get noRequests => 'ඉල්ලීම් නැත';

  @override
  String get pendingStatus => 'පොරොත්තුවෙන්';

  @override
  String get declinedStatus => 'ප්‍රතික්ෂේප කළා';

  @override
  String get partiallyAvailable => 'අර්ධ වශයෙන් පවතී';

  @override
  String get downloadingStatus => 'බාගත කිරීම';

  @override
  String get approvedStatus => 'අනුමත කළා';

  @override
  String get notRequestedStatus => 'ඉල්ලා නැත';

  @override
  String get blocklistedStatus => 'අවහිර ලැයිස්තුගත කර ඇත';

  @override
  String get deletedStatus => 'මකා දමන ලදී';

  @override
  String get failedStatus => 'අසාර්ථකයි';

  @override
  String get processingStatus => 'සකසමින්';

  @override
  String modifiedByName(String name) {
    return '$name විසින් වෙනස් කරන ලදී';
  }

  @override
  String get completedStatus => 'සම්පූර්ණයි';

  @override
  String get requestErrorDuplicate => 'මෙම මාතෘකාව දැනටමත් ඉල්ලා ඇත';

  @override
  String get requestErrorQuota => 'ඉල්ලීම් සීමාවට පැමිණ ඇත';

  @override
  String get requestErrorBlocklisted => 'මෙම මාතෘකාව අවහිර ලැයිස්තුවේ ඇත';

  @override
  String get requestErrorNoSeasons => 'ඉල්ලීමට තවත් වාර ඉතිරි නැත';

  @override
  String get requestErrorPermission => 'මෙම ඉල්ලීම කිරීමට ඔබට අවසර නැත';

  @override
  String get seerrRequestsTitle => 'ඉල්ලීම්';

  @override
  String get seerrIssuesTitle => 'ගැටලු';

  @override
  String get sortNewest => 'නවතම';

  @override
  String get sortLastModified => 'අවසන් වරට වෙනස් කළ';

  @override
  String get noIssues => 'ගැටලු නැත';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'චිත්‍රපට ඉල්ලීම් $limitන් $remainingක් ඉතිරියි';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'වාර ඉල්ලීම් $limitන් $remainingක් ඉතිරියි';
  }

  @override
  String partOfCollectionName(String name) {
    return '$name හි කොටසකි';
  }

  @override
  String get viewCollection => 'එකතුව බලන්න';

  @override
  String get requestCollection => 'එකතුව ඉල්ලන්න';

  @override
  String collectionMoviesSummary(int total, int available) {
    return 'චිත්‍රපට $total · $availableක් තිබේ';
  }

  @override
  String requestMoviesCount(int count) {
    return 'චිත්‍රපට $countක් ඉල්ලන්න';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$totalන් $current ඉල්ලමින්...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'චිත්‍රපට $countක් ඉල්ලා ඇත';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'චිත්‍රපට $totalන් $okක් ඉල්ලා ඇත';
  }

  @override
  String get collectionAllRequested =>
      'සියලු චිත්‍රපට දැනටමත් තිබේ හෝ ඉල්ලා ඇත';

  @override
  String get reportIssue => 'ගැටලුව වාර්තා කරන්න';

  @override
  String get issueTypeVideo => 'වීඩියෝ';

  @override
  String get issueTypeAudio => 'ශ්‍රව්‍ය';

  @override
  String get whatsWrong => 'වැරැද්ද කුමක්ද?';

  @override
  String get allEpisodes => 'සියලු කථාංග';

  @override
  String get episode => 'කථාංගය';

  @override
  String get openStatus => 'විවෘතයි';

  @override
  String get resolvedStatus => 'විසඳා ඇත';

  @override
  String get resolveAction => 'විසඳන්න';

  @override
  String get reopenAction => 'නැවත විවෘත කරන්න';

  @override
  String reportedByName(String name) {
    return '$name විසින් වාර්තා කරන ලදී';
  }

  @override
  String commentsCount(int count) {
    return 'අදහස් $count';
  }

  @override
  String get addComment => 'අදහසක් එක් කරන්න';

  @override
  String get deleteIssueConfirm => 'මෙම ගැටලුව මකන්නද?';

  @override
  String get submitReport => 'වාර්තාව යොමු කරන්න';

  @override
  String get tmdbScore => 'TMDB ලකුණු';

  @override
  String get releaseDateLabel => 'නිකුත් කරන දිනය';

  @override
  String get firstAirDateLabel => 'පළමු ගුවන් දිනය';

  @override
  String get revenueLabel => 'ආදායම';

  @override
  String get runtimeLabel => 'ධාවන කාලය';

  @override
  String get budgetLabel => 'අයවැය';

  @override
  String get originalLanguageLabel => 'මුල් භාෂාව';

  @override
  String get seasonsLabel => 'වාර';

  @override
  String get episodesLabel => 'කථාංග';

  @override
  String get access => 'ප්රවේශය';

  @override
  String get add => 'එක් කරන්න';

  @override
  String get address => 'ලිපිනය';

  @override
  String get analytics => 'විශ්ලේෂණ';

  @override
  String get catalog => 'නාමාවලිය';

  @override
  String get content => 'අන්තර්ගතය';

  @override
  String get copy => 'පිටපත් කරන්න';

  @override
  String get create => 'නිර්මාණය කරන්න';

  @override
  String get disable => 'අක්රිය කරන්න';

  @override
  String get done => 'අවසන්';

  @override
  String get edit => 'සංස්කරණය කරන්න';

  @override
  String get encoding => 'කේතනය කිරීම';

  @override
  String get error => 'දෝෂයකි';

  @override
  String get forward => 'ඉදිරියට';

  @override
  String get general => 'සාමාන්‍ය';

  @override
  String get go => 'යන්න';

  @override
  String get install => 'ස්ථාපනය කරන්න';

  @override
  String get installed => 'ස්ථාපනය කර ඇත';

  @override
  String get interval => 'අන්තරය';

  @override
  String get name => 'නම';

  @override
  String get networking => 'ජාලකරණය';

  @override
  String get next => 'ඊළඟ';

  @override
  String get path => 'මාර්ගය';

  @override
  String get paused => 'විරාම කළා';

  @override
  String get permissions => 'අවසර';

  @override
  String get play => 'වාදනය කරන්න';

  @override
  String get pause => 'විරාමය';

  @override
  String get processing => 'සැකසීම';

  @override
  String get profile => 'පැතිකඩ';

  @override
  String get provider => 'සපයන්නා';

  @override
  String get refresh => 'නැවුම් කරන්න';

  @override
  String get remote => 'දුරස්ථ පාලකය';

  @override
  String get rename => 'නැවත නම් කරන්න';

  @override
  String get revoke => 'අවලංගු කරන්න';

  @override
  String get role => 'භූමිකාව';

  @override
  String get root => 'මූල';

  @override
  String get run => 'දුවන්න';

  @override
  String get search => 'සොයන්න';

  @override
  String get select => 'තෝරන්න';

  @override
  String get send => 'යවන්න';

  @override
  String get sessions => 'සැසි';

  @override
  String get set => 'සකසන්න';

  @override
  String get status => 'තත්ත්වය';

  @override
  String get stop => 'නවත්වන්න';

  @override
  String get streaming => 'ප්‍රවාහය';

  @override
  String get time => 'කාලය';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'අස්ථාපනය කරන්න';

  @override
  String get up => 'ඉහළට';

  @override
  String get update => 'යාවත්කාලීන කරන්න';

  @override
  String get upload => 'උඩුගත කරන්න';

  @override
  String get unmute => 'නිහඬ නොකරන්න';

  @override
  String get mute => 'නිහඬ කරන්න';

  @override
  String get branding => 'වෙළඳ නාමකරණය';

  @override
  String get adminDrawerDashboard => 'උපකරණ පුවරුව';

  @override
  String get adminDrawerAnalytics => 'විශ්ලේෂණ';

  @override
  String get adminDrawerSettings => 'සැකසීම්';

  @override
  String get adminDrawerBranding => 'වෙළඳ නාමකරණය';

  @override
  String get adminDrawerUsers => 'පරිශීලකයන්';

  @override
  String get adminDrawerLibraries => 'පුස්තකාල';

  @override
  String get adminDrawerDisplay => 'සංදර්ශනය';

  @override
  String get adminDrawerMetadata => 'පාරදත්ත';

  @override
  String get adminDrawerNfo => 'NFO සැකසීම්';

  @override
  String get adminDrawerTranscoding => 'ට්‍රාන්ස්කෝඩිං';

  @override
  String get adminDrawerResume => 'දිගටම කරගෙන යන්න';

  @override
  String get adminDrawerStreaming => 'ප්‍රවාහය';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'උපාංග';

  @override
  String get adminDrawerActivity => 'ක්රියාකාරිත්වය';

  @override
  String get adminDrawerNetworking => 'ජාලකරණය';

  @override
  String get adminDrawerApiKeys => 'API යතුරු';

  @override
  String get adminDrawerBackups => 'උපස්ථ';

  @override
  String get adminDrawerLogs => 'ලඝු-සටහන්';

  @override
  String get adminDrawerScheduledTasks => 'උපලේඛනගත කාර්යයන්';

  @override
  String get adminDrawerPlugins => 'ප්ලගීන';

  @override
  String get adminDrawerRepositories => 'ගබඩා';

  @override
  String get adminDrawerLiveTv => 'සජීවී රූපවාහිනිය';

  @override
  String get adminExitTooltip => 'පරිපාලකගෙන් ඉවත් වන්න';

  @override
  String get adminDashboardLoadFailed => 'උපකරණ පුවරුව පූරණය කිරීමට අසමත් විය';

  @override
  String get adminMediaOverview => 'මාධ්ය දළ විශ්ලේෂණය';

  @override
  String get adminMediaTotalsError =>
      'සේවාදායක මාධ්‍ය එකතුව පූරණය කළ නොහැකි විය.';

  @override
  String get adminMediaOverviewSubtitle =>
      'මෙම සේවාදායකයේ කොපමණ අන්තර්ගතයක් තිබේද යන්න පිළිබඳ ඉක්මන් කියවීමක්.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'ප්ලගින යාවත්කාලීන තිබේ: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'නැවත ඇරඹීම අවශ්‍ය ප්ලගින: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'අසාර්ථක නියමිත කාර්ය: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'මෑත අනතුරු ඇඟවීම්/දෝෂ ඇතුළත් කිරීම්: $count';
  }

  @override
  String get analyticsMediaDistribution => 'මාධ්ය බෙදාහැරීම';

  @override
  String get analyticsVideoCodecs => 'වීඩියෝ කෝඩෙක්ස්';

  @override
  String get analyticsAudioCodecs => 'ශ්රව්ය කෝඩෙක්ස්';

  @override
  String get analyticsContainers => 'බහාලුම්';

  @override
  String get analyticsTopGenres => 'ඉහළම ප්‍රභේද';

  @override
  String get analyticsReleaseYears => 'නිදහස් වසර';

  @override
  String get analyticsContentRatings => 'අන්තර්ගත ශ්‍රේණිගත කිරීම්';

  @override
  String get analyticsRuntimeBuckets => 'ධාවන කාල බාල්දි';

  @override
  String get analyticsFileFormats => 'ගොනු ආකෘති';

  @override
  String get analyticsNoData => 'දත්ත නොමැත.';

  @override
  String get adminServerInfo => 'සේවාදායක තොරතුරු';

  @override
  String get adminRestartPending => 'නැවත ආරම්භ කිරීම පොරොත්තුවෙන්';

  @override
  String get adminServerPaths => 'සේවාදායක මාර්ග';

  @override
  String get adminServerActions => 'සේවාදායක ක්රියා';

  @override
  String get adminRestartServer => 'සේවාදායකය නැවත ආරම්භ කරන්න';

  @override
  String get adminShutdownServer => 'වසා දැමීමේ සේවාදායකය';

  @override
  String get adminScanLibraries => 'පුස්තකාල ස්කෑන් කරන්න';

  @override
  String get adminLibraryScanStarted => 'පුස්තකාල ස්කෑන් කිරීම ආරම්භ විය';

  @override
  String errorGeneric(String error) {
    return 'දෝෂය: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'සේවාදායකය නැවත ආරම්භ කිරීම සිදු වෙමින් පවතී';

  @override
  String get adminServerRebootMessage =>
      'සේවාදායකය නැවත ආරම්භ කිරීම සිදු වෙමින් පවතී, කරුණාකර Moon TV නැවත ආරම්භ කරන්න';

  @override
  String get adminActiveSessions => 'ක්රියාකාරී සැසි';

  @override
  String get adminSessionsLoadFailed => 'සැසි පූරණය කිරීමට අසමත් විය';

  @override
  String get adminNoActiveSessions => 'සක්‍රිය සැසි නැත';

  @override
  String get adminRecentActivity => 'මෑත ක්රියාකාරිත්වය';

  @override
  String get adminNoRecentActivity => 'මෑත ක්‍රියාකාරකම් නැත';

  @override
  String adminCommandFailed(String error) {
    return 'විධානය අසාර්ථක විය: $error';
  }

  @override
  String get adminSendMessage => 'පණිවිඩයක් යවන්න';

  @override
  String get adminMessageTextHint => 'පණිවිඩ පෙළ';

  @override
  String get adminSetVolume => 'පරිමාව සකසන්න';

  @override
  String get sessionPrev => 'පෙර';

  @override
  String get sessionRewind => 'ආපසු හරවන්න';

  @override
  String get sessionForward => 'ඉදිරියට';

  @override
  String get sessionNext => 'ඊළඟ';

  @override
  String get sessionVolumeDown => 'වෙළුම -';

  @override
  String get sessionVolumeUp => 'වෙළුම +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'දැන් සෙල්ලම් කරනවා';

  @override
  String get volume => 'හඬ පරිමාව';

  @override
  String get actions => 'ක්රියාවන්';

  @override
  String get videoCodec => 'වීඩියෝ කෝඩෙක්';

  @override
  String get audioCodec => 'ශ්රව්ය කෝඩෙක්';

  @override
  String get hwAccel => 'දෘඪාංග ත්වරණය';

  @override
  String get completion => 'සම්පූර්ණ කිරීම';

  @override
  String get direct => 'සෘජු';

  @override
  String get adminDisconnect => 'විසන්ධි කරන්න';

  @override
  String get failedToLoad => 'පූරණය කිරීමට අසමත් විය';

  @override
  String get adminClearDates => 'පැහැදිලි දිනයන්';

  @override
  String get adminActivitySeverityAll => 'සියලු බරපතළකම්';

  @override
  String get adminActivityDateRange => 'දින පරාසය';

  @override
  String adminActivityLoadFailed(String error) {
    return 'ක්‍රියාකාරකම් ලොගය පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminNoActivityEntries => 'ක්‍රියාකාරකම් ඇතුළත් කිරීම් නොමැත';

  @override
  String get adminEditDeviceName => 'උපාංගයේ නම සංස්කරණය කරන්න';

  @override
  String get adminCustomName => 'අභිරුචි නම';

  @override
  String get adminDeviceNameUpdated => 'උපාංගයේ නම යාවත්කාලීන කරන ලදී';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'උපාංගය යාවත්කාලීන කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminDeleteDevice => 'උපාංගය මකන්න';

  @override
  String get adminDeviceDeleted => 'උපාංගය මකා ඇත';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'උපාංගය මැකීමට අසමත් විය: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return '\'$name\' උපාංගය ඉවත් කරන්නද? පරිශීලකයාට මෙම උපාංගයේ නැවත පුරන්නට සිදුවේ.';
  }

  @override
  String get adminDeleteAllDevices => 'සියලු උපාංග මකන්න';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'උපාංග $countක් ඉවත් කරන්නද? බලපෑමට ලක්වන පරිශීලකයන්ට නැවත පුරන්නට සිදුවේ. ඔබේ වත්මන් උපාංගයට බලපෑමක් නොවේ.';
  }

  @override
  String get adminDevicesDeletedAll => 'උපාංග ඉවත් කරන ලදී';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'සමහර උපාංග ඉවත් කරන ලදී; $countක් ඉවත් කළ නොහැකි විය.';
  }

  @override
  String get adminDevicesLoadFailed => 'උපාංග පූරණය කිරීමට අසමත් විය';

  @override
  String get adminSearchDevices => 'සෙවුම් උපාංග';

  @override
  String get adminThisDevice => 'මෙම උපාංගය';

  @override
  String get adminEditName => 'නම සංස්කරණය කරන්න';

  @override
  String get adminLibrariesLoadFailed => 'පුස්තකාල පූරණය කිරීමට අසමත් විය';

  @override
  String get adminNoLibraries => 'පුස්තකාල වින්‍යාස කර නැත';

  @override
  String get adminScanAllLibraries => 'සියලුම පුස්තකාල පරිලෝකනය කරන්න';

  @override
  String get adminAddLibrary => 'පුස්තකාලය එක් කරන්න';

  @override
  String adminScanFailed(String error) {
    return 'පරිලෝකනය ආරම්භ කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminRenameLibrary => 'පුස්තකාලය නැවත නම් කරන්න';

  @override
  String get adminNewName => 'අලුත් නම';

  @override
  String adminLibraryRenamed(String name) {
    return 'පුස්තකාලය \"$name\" ලෙස නැවත නම් කරන ලදී';
  }

  @override
  String adminRenameFailed(String error) {
    return 'නැවත නම් කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminDeleteLibrary => 'පුස්තකාලය මකන්න';

  @override
  String adminLibraryDeleted(String name) {
    return '\"$name\" පුස්තකාලය මකා දමන ලදී';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'පුස්තකාලය මැකීමට අසමත් විය: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'මාර්ගය එක් කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminRemovePath => 'මාර්ගය ඉවත් කරන්න';

  @override
  String adminRemovePathConfirm(String path) {
    return 'මෙම පුස්තකාලයෙන් \"$path\" ඉවත් කරන්නද?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'මාර්ගය ඉවත් කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'පුස්තකාල විකල්ප සුරකින ලදී';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'විකල්ප සුරැකීමට අසමත් විය: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'පුස්තකාලය පූරණය කිරීමට අසමත් විය';

  @override
  String get adminNoMediaPaths => 'මාධ්‍ය මාර්ග වින්‍යාස කර නැත';

  @override
  String get adminAddPath => 'මාර්ගය එකතු කරන්න';

  @override
  String get adminBrowseFilesystem => 'සේවාදායක ගොනු පද්ධතිය පිරික්සන්න:';

  @override
  String get adminSaveOptions => 'විකල්ප සුරකින්න';

  @override
  String get adminPreferredMetadataLanguage => 'කැමති පාරදත්ත භාෂාව';

  @override
  String get adminMetadataLanguageHint => 'උදා. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'පාරදත්ත රටේ කේතය';

  @override
  String get adminMetadataCountryHint => 'උදා. එක්සත් ජනපදය, DE, FR';

  @override
  String get adminLibraryTabPaths => 'මාර්ග';

  @override
  String get adminLibraryTabOptions => 'විකල්ප';

  @override
  String get adminLibraryTabDownloaders => 'බාගැනීම් මෙවලම්';

  @override
  String get adminLibMetadataSavers => 'පාරදත්ත සුරකින්නන්';

  @override
  String get adminLibSubtitleDownloaders => 'උපසිරැසි බාගැනීම් මෙවලම්';

  @override
  String get adminLibLyricDownloaders => 'ගී පද බාගැනීම් මෙවලම්';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'පාරදත්ත බාගැනීම් මෙවලම්: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'රූප ලබාගන්නන්: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'මෙම සේවාදායකය මෙම පුස්තකාල වර්ගය සඳහා බාගැනීම් මෙවලම් සපයන්නේ නැත.';

  @override
  String get adminLibrarySectionGeneral => 'සාමාන්‍ය';

  @override
  String get adminLibrarySectionMetadata => 'පාරදත්ත';

  @override
  String get adminLibrarySectionEmbedded => 'කාවැද්දූ තොරතුරු';

  @override
  String get adminLibrarySectionSubtitles => 'උපසිරැසි';

  @override
  String get adminLibrarySectionImages => 'රූප';

  @override
  String get adminLibrarySectionSeries => 'කතාමාලා';

  @override
  String get adminLibrarySectionMusic => 'සංගීතය';

  @override
  String get adminLibrarySectionMovies => 'චිත්‍රපට';

  @override
  String get adminLibRealtimeMonitor => 'තත්‍ය කාලීන නිරීක්ෂණය සබල කරන්න';

  @override
  String get adminLibRealtimeMonitorHint =>
      'ගොනු වෙනස්කම් හඳුනාගෙන ස්වයංක්‍රීයව සකසන්න.';

  @override
  String get adminLibArchiveMediaFiles =>
      'සංරක්ෂිත ගොනු මාධ්‍ය ගොනු ලෙස සලකන්න';

  @override
  String get adminLibEnablePhotos => 'ඡායාරූප පෙන්වන්න';

  @override
  String get adminLibSaveLocalMetadata =>
      'කලා නිර්මාණ මාධ්‍ය ෆෝල්ඩරවලට සුරකින්න';

  @override
  String get adminLibRefreshInterval => 'ස්වයංක්‍රීය පාරදත්ත නැවුම් කිරීම';

  @override
  String get adminLibRefreshNever => 'කිසිවිටෙක';

  @override
  String get adminLibDefault => 'පෙරනිමිය';

  @override
  String get adminLibDisplayTitle => 'සංදර්ශනය';

  @override
  String get adminLibDisplaySection => 'පුස්තකාල සංදර්ශනය';

  @override
  String get adminLibFolderView =>
      'සරල මාධ්‍ය ෆෝල්ඩර පෙන්වීමට ෆෝල්ඩර දසුනක් සංදර්ශනය කරන්න';

  @override
  String get adminLibSpecialsInSeasons =>
      'විශේෂාංග ඒවා විකාශය වූ වාර තුළ පෙන්වන්න';

  @override
  String get adminLibGroupMovies => 'චිත්‍රපට එකතුවලට කාණ්ඩගත කරන්න';

  @override
  String get adminLibGroupShows => 'වැඩසටහන් එකතුවලට කාණ්ඩගත කරන්න';

  @override
  String get adminLibExternalSuggestions => 'යෝජනාවල බාහිර අන්තර්ගතය පෙන්වන්න';

  @override
  String get adminLibDateAddedSection => 'එක් කළ දිනයේ හැසිරීම';

  @override
  String get adminLibDateAddedLabel => 'එක් කළ දිනය ලබාගන්නේ';

  @override
  String get adminLibDateAddedImport => 'පුස්තකාලයට පරිලෝකනය කළ දිනය';

  @override
  String get adminLibDateAddedFile => 'ගොනුව සෑදූ දිනය';

  @override
  String get adminLibMetadataTitle => 'පාරදත්ත සහ රූප';

  @override
  String get adminLibMetadataLangSection => 'කැමති පාරදත්ත භාෂාව';

  @override
  String get adminLibChaptersSection => 'පරිච්ඡේද';

  @override
  String get adminLibDummyChapterDuration => 'ව්‍යාජ පරිච්ඡේද කාලය (තත්පර)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'පරිච්ඡේද නොමැති මාධ්‍ය සඳහා ජනනය කරන පරිච්ඡේදවල දිග. අබල කිරීමට 0 ලෙස සකසන්න.';

  @override
  String get adminLibChapterImageResolution => 'පරිච්ඡේද රූප විභේදනය';

  @override
  String get adminLibNfoTitle => 'NFO සැකසීම්';

  @override
  String get adminLibNfoHelp =>
      'NFO පාරදත්ත Kodi සහ සමාන සේවාලාභීන් සමඟ ගැළපේ. සැකසීම් NFO පාරදත්ත සුරකින සියලු පුස්තකාලවලට අදාළ වේ.';

  @override
  String get adminLibKodiUser => 'NFO ගොනුවල නැරඹීමේ දත්ත ගබඩා කරන පරිශීලකයා';

  @override
  String get adminLibSaveImagePaths => 'NFO ගොනු තුළ රූප මාර්ග සුරකින්න';

  @override
  String get adminLibPathSubstitution =>
      'NFO රූප මාර්ග සඳහා මාර්ග ආදේශනය සබල කරන්න';

  @override
  String get adminLibExtraThumbs =>
      'extrafanart රූප extrathumbs ෆෝල්ඩරයකට පිටපත් කරන්න';

  @override
  String get adminLibNone => 'කිසිවක් නැත';

  @override
  String adminLibRefreshDays(int days) {
    return 'දින $days';
  }

  @override
  String get adminLibEmbeddedTitles => 'කාවැද්දූ මාතෘකා භාවිත කරන්න';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'අමතර සඳහා කාවැද්දූ මාතෘකා භාවිත කරන්න';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'කාවැද්දූ කථාංග තොරතුරු භාවිත කරන්න';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'කාවැද්දූ උපසිරැසිවලට ඉඩ දෙන්න';

  @override
  String get adminLibEmbeddedAllowAll => 'සියල්ලට ඉඩ දෙන්න';

  @override
  String get adminLibEmbeddedAllowText => 'පෙළ පමණි';

  @override
  String get adminLibEmbeddedAllowImage => 'රූප පමණි';

  @override
  String get adminLibEmbeddedAllowNone => 'කිසිවක් නැත';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'කාවැද්දූ උපසිරැසි තිබේ නම් බාගැනීම මඟහරින්න';

  @override
  String get adminLibSkipIfAudioMatches =>
      'ශ්‍රව්‍ය පථය බාගැනීමේ භාෂාවට ගැළපේ නම් බාගැනීම මඟහරින්න';

  @override
  String get adminLibRequirePerfectMatch =>
      'පරිපූර්ණ උපසිරැසි ගැළපීමක් අවශ්‍යයි';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'උපසිරැසි මාධ්‍ය ෆෝල්ඩරවලට සුරකින්න';

  @override
  String get adminLibChapterImageExtraction => 'පරිච්ඡේද රූප උපුටා ගන්න';

  @override
  String get adminLibChapterImagesDuringScan =>
      'පුස්තකාල පරිලෝකනය අතරතුර පරිච්ඡේද රූප උපුටා ගන්න';

  @override
  String get adminLibTrickplayExtraction =>
      'Trickplay රූප උපුටා ගැනීම සබල කරන්න';

  @override
  String get adminLibTrickplayDuringScan =>
      'පුස්තකාල පරිලෝකනය අතරතුර Trickplay රූප උපුටා ගන්න';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Trickplay රූප මාධ්‍ය ෆෝල්ඩරවලට සුරකින්න';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'බහු ෆෝල්ඩර හරහා විසිරී ඇති මාලා ස්වයංක්‍රීයව එකට ඒකාබද්ධ කරන්න';

  @override
  String get adminLibSeasonZeroName => 'බිංදු වාරයේ සංදර්ශන නාමය';

  @override
  String get adminLibLufsScan =>
      'ශ්‍රව්‍ය සාමාන්‍යකරණය සඳහා LUFS පරිලෝකනය සබල කරන්න';

  @override
  String get adminLibPreferNonstandardArtist =>
      'සම්මත නොවන කලාකරු ටැගයට මුල් තැන දෙන්න';

  @override
  String get adminLibAutoAddToCollection =>
      'චිත්‍රපට ස්වයංක්‍රීයව එකතුවලට එක් කරන්න';

  @override
  String get adminLibraryNameRequired => 'පුස්තකාලයේ නම අවශ්‍යයි';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'පුස්තකාලය සෑදීමට අසමත් විය: $error';
  }

  @override
  String get adminLibraryName => 'පුස්තකාලයේ නම';

  @override
  String get adminSelectedPaths => 'තෝරාගත් මාර්ග:';

  @override
  String get adminNoPathsAdded => 'මාර්ග එකතු කර නැත (පසුව එකතු කළ හැක)';

  @override
  String get adminCreateLibrary => 'පුස්තකාලයක් සාදන්න';

  @override
  String get paths => 'මාර්ග:';

  @override
  String get adminDisableUser => 'පරිශීලක අක්රිය කරන්න';

  @override
  String get adminEnableUser => 'පරිශීලක සක්රිය කරන්න';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name අබල කරන්නද? ඔවුන්ට පුරන්නට නොහැකි වේ.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name සබල කරන්නද? ඔවුන්ට නැවත පුරන්නට හැකි වේ.';
  }

  @override
  String adminUserDisabled(String name) {
    return '\"$name\" පරිශීලකයා අබල කරන ලදී';
  }

  @override
  String adminUserEnabled(String name) {
    return '\"$name\" පරිශීලකයා සබල කරන ලදී';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'පරිශීලක ප්‍රතිපත්තිය යාවත්කාලීන කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminUsersLoadFailed => 'පරිශීලකයන් පූරණය කිරීමට අසමත් විය';

  @override
  String get adminSearchUsers => 'පරිශීලකයන් සොයන්න';

  @override
  String get adminEditUser => 'පරිශීලක සංස්කරණය කරන්න';

  @override
  String get adminAddUser => 'පරිශීලක එකතු කරන්න';

  @override
  String adminUserCreateFailed(String error) {
    return 'පරිශීලකයා සෑදීමට අසමත් විය: $error';
  }

  @override
  String get adminCreateUser => 'පරිශීලක නිර්මාණය කරන්න';

  @override
  String get adminPasswordOptional => 'මුරපදය (විකල්ප)';

  @override
  String get adminUsernameRequired => 'පරිශීලක නාමය හිස් විය නොහැක';

  @override
  String get adminNoProfileChanges => 'සුරැකීමට පැතිකඩ වෙනස්කම් නොමැත';

  @override
  String get adminProfileSaved => 'පැතිකඩ සුරැකිණි';

  @override
  String adminSaveFailed(String error) {
    return 'සුරැකීමට අසමත් විය: $error';
  }

  @override
  String get adminPermissionsSaved => 'අවසර සුරකින ලදී';

  @override
  String get adminPasswordsMismatch => 'මුරපද නොගැලපේ';

  @override
  String adminFailed(String error) {
    return 'අසාර්ථක විය: $error';
  }

  @override
  String get adminUserLoadFailed => 'පරිශීලකයා පූරණය කිරීමට අසමත් විය';

  @override
  String get adminBackToUsers => 'පරිශීලකයන් වෙත ආපසු';

  @override
  String get adminSaveProfile => 'පැතිකඩ සුරකින්න';

  @override
  String get adminDeleteUser => 'පරිශීලක මකන්න';

  @override
  String get admin => 'පරිපාලක';

  @override
  String get adminFullAccessWarning =>
      'පරිපාලකයින්ට සේවාදායකයට සම්පූර්ණ ප්‍රවේශය ඇත. පරිස්සමෙන් දෙන්න.';

  @override
  String get administrator => 'පරිපාලක';

  @override
  String get adminHiddenUser => 'සැඟවුණු පරිශීලක';

  @override
  String get disabled => 'අක්‍රියයි';

  @override
  String get adminAllowMediaPlayback => 'මාධ්‍ය නැවත ධාවනයට ඉඩ දෙන්න';

  @override
  String get adminAllowAudioTranscoding => 'ශ්‍රව්‍ය සම්ප්‍රේෂණයට ඉඩ දෙන්න';

  @override
  String get adminAllowVideoTranscoding => 'වීඩියෝ සම්ප්‍රේෂණයට ඉඩ දෙන්න';

  @override
  String get adminAllowRemuxing => 'Remuxing කිරීමට ඉඩ දෙන්න';

  @override
  String get adminForceRemoteTranscoding =>
      'දුරස්ථ මූලාශ්‍ර ට්‍රාන්ස්කෝඩින් බල කරන්න';

  @override
  String get adminAllowContentDeletion => 'අන්තර්ගතය මකා දැමීමට ඉඩ දෙන්න';

  @override
  String get adminAllowContentDownloading => 'අන්තර්ගතය බාගත කිරීමට ඉඩ දෙන්න';

  @override
  String get adminAllowPublicSharing => 'පොදු බෙදා ගැනීමට ඉඩ දෙන්න';

  @override
  String get adminAllowRemoteControl =>
      'වෙනත් පරිශීලකයින්ගේ දුරස්ථ පාලනයට ඉඩ දෙන්න';

  @override
  String get adminAllowSharedDeviceControl => 'බෙදාගත් උපාංග පාලනයට ඉඩ දෙන්න';

  @override
  String get adminAllowRemoteAccess => 'දුරස්ථ ප්රවේශයට ඉඩ දෙන්න';

  @override
  String get adminRemoteBitrateLimit =>
      'දුරස්ථ සේවාදායක බිටු අනුපාතය සීමාව (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'සීමාවක් නොමැතිව හිස්ව තබන්න';

  @override
  String get adminMaxActiveSessions => 'උපරිම ක්රියාකාරී සැසි';

  @override
  String get adminAllowLiveTvAccess => 'සජීවී රූපවාහිනී ප්‍රවේශයට ඉඩ දෙන්න';

  @override
  String get adminAllowLiveTvManagement =>
      'සජීවී රූපවාහිනී කළමනාකරණයට ඉඩ දෙන්න';

  @override
  String get adminAllowCollectionManagement => 'එකතු කළමණාකරණයට ඉඩ දෙන්න';

  @override
  String get adminAllowSubtitleManagement => 'උපසිරැසි කළමනාකරණයට ඉඩ දෙන්න';

  @override
  String get adminAllowLyricManagement => 'ගීත කළමනාකරණයට ඉඩ දෙන්න';

  @override
  String get adminSavePermissions => 'අවසර සුරකින්න';

  @override
  String get adminEnableAllLibraryAccess =>
      'සියලුම පුස්තකාල වෙත ප්‍රවේශය සබල කරන්න';

  @override
  String get adminSaveAccess => 'ප්රවේශය සුරකින්න';

  @override
  String get adminChangePassword => 'මුරපදය වෙනස් කරන්න';

  @override
  String get adminNewPassword => 'නව මුරපදය';

  @override
  String get adminConfirmPassword => 'මුරපදය තහවුරු කරන්න';

  @override
  String get adminSetPassword => 'මුරපදය සකසන්න';

  @override
  String get adminResetPassword => 'මුරපදය යළි පිහිටුවන්න';

  @override
  String get adminPasswordReset => 'මුරපදය යළි පිහිටුවීම';

  @override
  String get adminPasswordUpdated => 'මුරපදය යාවත්කාලීන කරන ලදී';

  @override
  String get adminUserSettings => 'පරිශීලක සැකසුම්';

  @override
  String get adminLibraryAccess => 'පුස්තකාල ප්රවේශය';

  @override
  String get adminDeviceAndChannelAccess => 'උපාංග සහ නාලිකා ප්‍රවේශය';

  @override
  String get adminEnableAllDevices => 'සියලුම උපාංග වෙත ප්‍රවේශය සබල කරන්න';

  @override
  String get adminEnableAllChannels => 'සියලුම නාලිකා වෙත ප්‍රවේශය සබල කරන්න';

  @override
  String get adminParentalControl => 'මාපිය පාලනය';

  @override
  String get adminMaxParentalRating => 'උපරිම අනුමත මාපිය ශ්‍රේණිගත කිරීම';

  @override
  String get adminMaxParentalRatingHint =>
      'ඊට වඩා ඉහළ ශ්‍රේණිගත කිරීමක් සහිත අන්තර්ගතය මෙම පරිශීලකයාගෙන් සඟවනු ලැබේ.';

  @override
  String get adminParentalRatingNone => 'කිසිවක් නැත';

  @override
  String get adminBlockUnratedItems =>
      'ශ්‍රේණිගත තොරතුරු නොමැති හෝ හඳුනාගත නොහැකි අයිතම අවහිර කරන්න';

  @override
  String get adminUnratedBook => 'පොත්';

  @override
  String get adminUnratedChannelContent => 'නාලිකා';

  @override
  String get adminUnratedLiveTvChannel => 'සජීවී රූපවාහිනිය';

  @override
  String get adminUnratedMovie => 'චිත්‍රපට';

  @override
  String get adminUnratedMusic => 'සංගීතය';

  @override
  String get adminUnratedTrailer => 'ට්‍රේලර්';

  @override
  String get adminUnratedSeries => 'වැඩසටහන්';

  @override
  String get adminAccessSchedules => 'ප්‍රවේශ කාලසටහන්';

  @override
  String get adminAccessSchedulesHint =>
      'පහත නියමිත වේලාවන්හිදී පමණක් ප්‍රවේශයට ඉඩ දෙන්න. කාලසටහනක් සකසා නොමැති විට දවස පුරා ප්‍රවේශයට ඉඩ දෙනු ලැබේ.';

  @override
  String get adminAddSchedule => 'කාලසටහනක් එක් කරන්න';

  @override
  String get adminScheduleDay => 'දිනය';

  @override
  String get adminScheduleStart => 'ආරම්භය';

  @override
  String get adminScheduleEnd => 'අවසානය';

  @override
  String get adminDayEveryday => 'සෑම දිනකම';

  @override
  String get adminDayWeekday => 'සතියේ දිනයක්';

  @override
  String get adminDayWeekend => 'සති අන්තය';

  @override
  String get adminDaySunday => 'ඉරිදා';

  @override
  String get adminDayMonday => 'සඳුදා';

  @override
  String get adminDayTuesday => 'අඟහරුවාදා';

  @override
  String get adminDayWednesday => 'බදාදා';

  @override
  String get adminDayThursday => 'බ්‍රහස්පතින්දා';

  @override
  String get adminDayFriday => 'සිකුරාදා';

  @override
  String get adminDaySaturday => 'සෙනසුරාදා';

  @override
  String get adminAllowedTags => 'අවසර ලත් ටැග';

  @override
  String get adminAllowedTagsHint =>
      'මෙම ටැග සහිත අන්තර්ගතය පමණක් පෙන්වයි. සියල්ලට ඉඩ දීමට හිස්ව තබන්න.';

  @override
  String get adminBlockedTags => 'අවහිර කළ ටැග';

  @override
  String get adminBlockedTagsHint =>
      'මෙම ටැග සහිත අන්තර්ගතය මෙම පරිශීලකයාගෙන් සඟවනු ලැබේ.';

  @override
  String get adminAddTag => 'ටැගයක් එක් කරන්න';

  @override
  String get adminEnabledDevices => 'සබල උපාංග';

  @override
  String get adminEnabledChannels => 'සබල නාලිකා';

  @override
  String get adminAuthProvider => 'සත්‍යාපන සපයන්නා';

  @override
  String get adminPasswordResetProvider => 'මුරපද යළි පිහිටුවීමේ සපයන්නා';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'අගුළු දැමීමට පෙර උපරිම අසාර්ථක පිවිසුම් උත්සාහ';

  @override
  String get adminLoginAttemptsHint =>
      'පෙරනිමිය සඳහා 0 ලෙසත්, අගුළු දැමීම අබල කිරීමට -1 ලෙසත් සකසන්න.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay ප්‍රවේශය';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'කණ්ඩායම් සෑදීමට සහ ඒවාට එක්වීමට ඉඩ දෙන්න';

  @override
  String get adminSyncPlayJoin => 'කණ්ඩායම්වලට එක්වීමට ඉඩ දෙන්න';

  @override
  String get adminSyncPlayNone => 'ප්‍රවේශයක් නැත';

  @override
  String get adminContentDeletionFolders => 'අන්තර්ගතය මැකීමට ඉඩ දෙන්නේ';

  @override
  String get adminResetPasswordWarning =>
      'මෙය මුරපදය ඉවත් කරනු ඇත. මුරපදයක් නොමැතිව පරිශීලකයාට ලොග් වීමට හැකි වනු ඇත.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'සේවාදායකය HTTP $status ලබා දුන්නේය';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'ඔබට $name මකා දැමීමට අවශ්‍ය බව විශ්වාසද?';
  }

  @override
  String adminUserDeleted(String name) {
    return '\"$name\" පරිශීලකයා මකා දමන ලදී';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'පරිශීලකයා මැකීමට අසමත් විය: $error';
  }

  @override
  String get adminCreateApiKey => 'API යතුර සාදන්න';

  @override
  String get adminAppName => 'යෙදුමේ නම';

  @override
  String get adminApiKeyCreated => 'API යතුර සාදන ලදී';

  @override
  String get adminApiKeyCreatedNoToken =>
      'යතුර සාර්ථකව සාදන ලදී. සේවාදායකයා ටෝකනය ආපසු ලබා දුන්නේ නැත. සේවාදායක API යතුරු පරීක්ෂා කරන්න.';

  @override
  String get adminKeyCopied => 'යතුර පසුරු පුවරුවට පිටපත් කරන ලදී';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'යතුර සෑදීමට අසමත් විය: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'සේවාදායක ප්‍රතිචාරයෙන් යතුරු ටෝකනය අතුරුදහන්';

  @override
  String get adminRevokeApiKey => 'API යතුර අවලංගු කරන්න';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name සඳහා යතුර අවලංගු කරන්නද?';
  }

  @override
  String get adminApiKeyRevoked => 'API යතුර අවලංගු කරන ලදී';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'යතුර අවලංගු කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API යතුරු පූරණය කිරීමට අසමත් විය';

  @override
  String get adminApiKeysTitle => 'API යතුරු';

  @override
  String get adminCreateKey => 'යතුර සාදන්න';

  @override
  String get adminNoApiKeys => 'API යතුරු හමු නොවීය';

  @override
  String get adminUnknownApp => 'නොදන්නා යෙදුම';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'ටෝකනය: $token\\nසෑදූ දිනය: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'උපස්ථයක් සාදන්න';

  @override
  String get adminBackupInclude => 'උපස්ථයට ඇතුළත් කරන දේ තෝරන්න.';

  @override
  String get adminBackupDatabase => 'දත්ත සමුදාය';

  @override
  String get adminBackupDatabaseAlways => 'සැමවිටම ඇතුළත්';

  @override
  String get adminBackupMetadata => 'පාරදත්ත';

  @override
  String get adminBackupSubtitles => 'උපසිරැසි';

  @override
  String get adminBackupTrickplay => 'Trickplay රූප';

  @override
  String get adminCreatingBackup => 'උපස්ථයක් නිර්මාණය කරමින්...';

  @override
  String get adminBackupCreated => 'උපස්ථය සාර්ථකව සාදන ලදී';

  @override
  String adminBackupCreateFailed(String error) {
    return 'උපස්ථය සෑදීමට අසමත් විය: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'සේවාදායක ප්‍රතිචාරයේ උපස්ථ මාර්ගය අතුරුදහන්';

  @override
  String adminBackupManifest(String name) {
    return 'මැනිෆෙස්ට්: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'මැනිෆෙස්ට් පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminConfirmRestore => 'ප්‍රතිසාධනය තහවුරු කරන්න';

  @override
  String get adminRestoringBackup => 'උපස්ථය ප්‍රතිසාධනය කරමින්...';

  @override
  String adminRestoreFailed(String error) {
    return 'උපස්ථය ප්‍රතිසාධනය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'උපස්ථ පූරණය කිරීමට අසමත් විය';

  @override
  String get adminCreateBackup => 'උපස්ථ සාදන්න';

  @override
  String get adminNoBackups => 'උපස්ථ කිසිවක් හමු නොවීය';

  @override
  String get adminViewDetails => 'විස්තර බලන්න';

  @override
  String get restore => 'ප්‍රතිෂ්ඨාපනය කරන්න';

  @override
  String get adminLogsLoadFailed => 'සේවාදායක ලොග පූරණය කිරීමට අසමත් විය';

  @override
  String get adminNoLogFiles => 'ලොග් ගොනු හමු නොවිණි';

  @override
  String get adminLogCopied => 'ලොගය පසුරු පුවරුවට පිටපත් කරන ලදී';

  @override
  String get adminSaveLogFile => 'ලොග් ගොනුව සුරකින්න';

  @override
  String adminSavedTo(String path) {
    return '$path වෙත සුරකින ලදී';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'ගොනුව සුරැකීමට අසමත් විය: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName පූරණය කිරීමට අසමත් විය';
  }

  @override
  String get adminSearchInLog => 'ලොග් එකේ සොයන්න';

  @override
  String get adminNoMatchingLines => 'ගැළපෙන රේඛා නැත';

  @override
  String adminTasksLoadFailed(String error) {
    return 'කාර්ය පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminNoScheduledTasks => 'කාලසටහන්ගත කාර්ය කිසිවක් හමු නොවීය';

  @override
  String get adminNoTasksMatchFilter => 'වත්මන් පෙරහනට කිසිදු කාර්යයක් නොගැලපේ';

  @override
  String adminTaskStartFailed(String error) {
    return 'කාර්යය ආරම්භ කිරීමට අසමත් විය: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'කාර්යය නැවැත්වීමට අසමත් විය: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'කාර්යය පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminRunNow => 'දැන් ධාවනය කරන්න';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'ප්‍රේරකය ඉවත් කිරීමට අසමත් විය: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'ප්‍රේරකය එක් කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminLastExecution => 'අවසාන ක්රියාත්මක කිරීම';

  @override
  String get adminTriggers => 'ප්‍රේරක';

  @override
  String get adminAddTrigger => 'ප්‍රේරකය එක් කරන්න';

  @override
  String get adminNoTriggers => 'ප්‍රේරක කිසිවක් වින්‍යාස කර නැත';

  @override
  String get adminTriggerType => 'ප්‍රේරක වර්ගය';

  @override
  String get adminTimeLimit => 'කාල සීමාව (විකල්ප)';

  @override
  String get adminNoLimit => 'සීමාවක් නැත';

  @override
  String adminHours(String hours) {
    return 'පැය $hours';
  }

  @override
  String get adminDayOfWeek => 'සතියේ දිනය';

  @override
  String get adminSearchPlugins => 'ප්ලගින සොයන්න...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'ප්ලගිනය මාරු කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminUninstallPlugin => 'ප්ලගිනය අස්ථාපනය කරන්න';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'ඔබට \"$name\" අස්ථාපනය කිරීමට අවශ්‍ය බව විශ්වාසද?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'ප්ලගිනය අස්ථාපනය කිරීමට අසමත් විය: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'පැකේජය ස්ථාපනය කිරීමට අසමත් විය: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'යාවත්කාලීනය ස්ථාපනය කිරීමට අසමත් විය: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'ප්ලගින පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'ඔබගේ සෙවුමට ගැලපෙන ප්ලගීන කිසිවක් නැත';

  @override
  String get adminNoPluginsInstalled => 'ප්ලගීන ස්ථාපනය කර නැත';

  @override
  String adminInstallUpdate(String version) {
    return 'යාවත්කාලීනය ස්ථාපනය කරන්න (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'නාමාවලිය පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'ඔබගේ සෙවුමට ගැලපෙන පැකේජ නොමැත';

  @override
  String get adminNoPackagesAvailable => 'පැකේජ නොමැත';

  @override
  String get adminExperimentalIntegration => 'පර්යේෂණාත්මක ඒකාබද්ධ කිරීම';

  @override
  String get adminExperimentalWarning =>
      'ප්ලගින සැකසුම් ඒකාබද්ධ කිරීම තවමත් පර්යේෂණාත්මක ය. සමහර සිටුවම් පිටු නිවැරදිව විදැහුම් නොකළ හැක.';

  @override
  String get continueAction => 'දිගටම කරගෙන යන්න';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'සේවාදායකය නැවත ඇරඹීමෙන් පසු \"$name\" ඉවත් කරනු ලැබේ';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'අස්ථාපනය කිරීමට අසමත් විය: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '\"$name\" v$version වෙත යාවත්කාලීන කරමින්...';
  }

  @override
  String get adminMissingAuthToken =>
      'සැකසීම් විවෘත කළ නොහැක: සත්‍යාපන ටෝකනය අතුරුදහන්.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'ප්ලගිනය පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminPluginNotFound => 'ප්ලගිනය හමු නොවීය';

  @override
  String adminPluginVersion(String version) {
    return 'අනුවාදය $version';
  }

  @override
  String get adminEnablePlugin => 'ප්ලගිනය සබල කරන්න';

  @override
  String get adminPluginSettingsPage => 'ප්ලගින සැකසුම් පිටුව';

  @override
  String get adminRevisionHistory => 'සංශෝධන ඉතිහාසය';

  @override
  String get adminNoChangelog => 'වෙනස් ලොග් නොමැත.';

  @override
  String get adminRemoveRepository => 'ගබඩාව ඉවත් කරන්න';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'ඔබට \"$name\" ඉවත් කිරීමට අවශ්‍ය බව විශ්වාසද?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'ගබඩා සුරැකීමට අසමත් විය: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'ගබඩා පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminRepositoryNameHint => 'උදා. Jellyfin ස්ථාවර';

  @override
  String get adminRepositoryUrl => 'ගබඩා URL';

  @override
  String get adminAddEntry => 'ඇතුළත් කිරීම එකතු කරන්න';

  @override
  String get adminInvalidUrl => 'වලංගු නොවන URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'ප්ලගින සැකසීම් පූරණය කළ නොහැක: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri විවෘත කළ නොහැකි විය';
  }

  @override
  String get adminOpenInBrowser => 'බ්‍රව්සරයේ විවෘත කරන්න';

  @override
  String get adminOpenExternally => 'බාහිරව විවෘත කරන්න';

  @override
  String get adminGeneralSettings => 'සාමාන්ය සැකසුම්';

  @override
  String get adminServerName => 'සේවාදායකයේ නම';

  @override
  String get adminPreferredMetadataCountry => 'කැමති පාරදත්ත රට';

  @override
  String get adminCachePath => 'හැඹිලි මාර්ගය';

  @override
  String get adminMetadataPath => 'පාරදත්ත මාර්ගය';

  @override
  String get adminLibraryScanConcurrency => 'පුස්තකාල ස්කෑන් සමගාමී';

  @override
  String get adminParallelImageEncodingLimit => 'සමාන්තර රූප කේතන සීමාව';

  @override
  String get adminSlowResponseThreshold => 'මන්දගාමී ප්‍රතිචාර සීමාව (මිලි)';

  @override
  String get adminBrandingSaved => 'සන්නම් සැකසීම් සුරකින ලදී';

  @override
  String get adminBrandingLoadFailed => 'සන්නම් සැකසීම් පූරණය කිරීමට අසමත් විය';

  @override
  String get adminLoginDisclaimer => 'පිවිසුම් වියාචනය';

  @override
  String get adminLoginDisclaimerHint =>
      'පිවිසුම් පෝරමයට පහළින් HTML දර්ශනය වේ';

  @override
  String get adminCustomCss => 'අභිරුචි CSS';

  @override
  String get adminCustomCssHint => 'අභිරුචි CSS වෙබ් අතුරු මුහුණතට යොදන ලදී';

  @override
  String get adminEnableSplashScreen => 'ස්ප්ලෑෂ් තිරය සබල කරන්න';

  @override
  String get adminStreamingSaved => 'ප්‍රවාහ සැකසුම් සුරකින ලදී';

  @override
  String get adminStreamingLoadFailed =>
      'ප්‍රවාහ සැකසුම් පූරණය කිරීමට අසමත් විය';

  @override
  String get adminStreamingDescription =>
      'දුරස්ථ සම්බන්ධතා සඳහා ගෝලීය ප්‍රවාහ බිට්රේට් සීමාවන් සකසන්න.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'දුරස්ථ සේවාදායක බිටු අනුපාතය සීමාව (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'අසීමිත සඳහා හිස් හෝ 0 තබන්න';

  @override
  String get adminPlaybackSaved => 'පසුධාවන සැකසුම් සුරකින ලදී';

  @override
  String get adminPlaybackLoadFailed =>
      'පසුධාවන සැකසුම් පූරණය කිරීමට අසමත් විය';

  @override
  String get adminPlaybackTranscoding => 'ප්ලේබැක් / ට්‍රාන්ස්කෝඩිං';

  @override
  String get adminHardwareAcceleration => 'දෘඪාංග ත්වරණය';

  @override
  String get adminVaapiDevice => 'VA-API උපාංගය';

  @override
  String get adminEnableHardwareEncoding => 'දෘඪාංග කේතනය සක්රිය කරන්න';

  @override
  String get adminEnableHardwareDecoding => 'දෘඪාංග විකේතනය සක්රිය කරන්න:';

  @override
  String get adminEncodingThreads => 'නූල් කේතනය කිරීම';

  @override
  String get adminAutomatic => '0 = ස්වයංක්‍රීය';

  @override
  String get adminTranscodingTempPath => 'ට්‍රාන්ස්කෝඩින් temp path';

  @override
  String get adminEnableFallbackFont => 'ෆොල්බැක් අකුරු සබල කරන්න';

  @override
  String get adminFallbackFontPath => 'ෆොල්බැක් අකුරු මාර්ගය';

  @override
  String get adminAllowSegmentDeletion => 'කොටස මකා දැමීමට ඉඩ දෙන්න';

  @override
  String get adminSegmentKeepSeconds => 'කොටස තබා ගන්න (තත්පර)';

  @override
  String get adminThrottleBuffering => 'බෆරින් සීමා කරන්න';

  @override
  String get adminTrickplaySaved => 'Trickplay සැකසීම් සුරකින ලදී';

  @override
  String get adminTrickplayLoadFailed =>
      'Trickplay සැකසීම් පූරණය කිරීමට අසමත් විය';

  @override
  String get adminEnableHardwareAcceleration => 'දෘඪාංග ත්වරණය සබල කරන්න';

  @override
  String get adminEnableKeyFrameExtraction =>
      'යතුරු රාමු පමණක් නිස්සාරණය සබල කරන්න';

  @override
  String get adminKeyFrameSubtitle => 'වේගවත් නමුත් අඩු නිරවද්‍යතාවයක්';

  @override
  String get adminScanBehavior => 'හැසිරීම පරිලෝකනය කරන්න';

  @override
  String get adminProcessPriority => 'ක්‍රියාවලි ප්‍රමුඛතාවය';

  @override
  String get adminImageSettings => 'රූප සැකසුම්';

  @override
  String get adminIntervalMs => 'අන්තරය (මිලි)';

  @override
  String get adminCaptureFrameSubtitle => 'රාමු අල්ලා ගැනීමට කොපමණ වාරයක්';

  @override
  String get adminWidthResolutions => 'පළල විභේදන';

  @override
  String get adminTileWidth => 'ටයිල් පළල';

  @override
  String get adminTileHeight => 'ටයිල් උස';

  @override
  String get adminQualitySubtitle => 'අඩු අගයන් = වඩා හොඳ ගුණාත්මක, විශාල ගොනු';

  @override
  String get adminProcessThreads => 'ක්‍රියාවලි නූල්';

  @override
  String get adminResumeSaved => 'නැවත ආරම්භ කිරීමේ සැකසුම් සුරකින ලදී';

  @override
  String get adminResumeLoadFailed =>
      'නැවත ආරම්භ සැකසීම් පූරණය කිරීමට අසමත් විය';

  @override
  String get adminResumeDescription =>
      'අන්තර්ගතය අර්ධ වශයෙන් වාදනය කළ හෝ සම්පූර්ණයෙන්ම වාදනය කළ ලෙස සලකුණු කළ යුත්තේ කවදාදැයි වින්‍යාස කරන්න.';

  @override
  String get adminMinResumePercentage => 'අවම නැවත ආරම්භ කිරීමේ ප්‍රතිශතය';

  @override
  String get adminMinResumeSubtitle =>
      'ප්‍රගතිය සුරැකීමට මෙම ප්‍රතිශතය ඉක්මවා අන්තර්ගතය වාදනය කළ යුතුය';

  @override
  String get adminMaxResumePercentage => 'උපරිම නැවත ආරම්භ කිරීමේ ප්‍රතිශතය';

  @override
  String get adminMaxResumeSubtitle =>
      'මෙම ප්‍රතිශතයෙන් පසුව අන්තර්ගතය සම්පුර්ණයෙන්ම වාදනය වූ බව සැලකේ';

  @override
  String get adminMinResumeDuration => 'අවම නැවත ආරම්භ කිරීමේ කාලය (තත්පර)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'මීට වඩා කෙටි අයිතම නැවත ආරම්භ කළ නොහැක';

  @override
  String get audiobooks => 'ශ්රව්ය පොත්';

  @override
  String get adminMinAudiobookResume =>
      'අවම ශ්‍රව්‍ය පොත් නැවත ආරම්භ කිරීමේ ප්‍රතිශතය';

  @override
  String get adminMaxAudiobookResume =>
      'උපරිම ශ්‍රව්‍ය පොත් නැවත ආරම්භ කිරීමේ ප්‍රතිශතය';

  @override
  String get adminNetworkingSaved =>
      'ජාල සැකසීම් සුරකින ලදී. සේවාදායකය නැවත ආරම්භ කිරීම අවශ්‍ය විය හැකිය.';

  @override
  String get adminNetworkingLoadFailed => 'ජාල සැකසීම් පූරණය කිරීමට අසමත් විය';

  @override
  String get adminNetworkingWarning =>
      'ජාල සැකසීම් වෙනස් කිරීමට සේවාදායකය නැවත ආරම්භ කිරීම අවශ්‍ය විය හැක.';

  @override
  String get adminEnableRemoteAccess => 'දුරස්ථ ප්රවේශය සක්රිය කරන්න';

  @override
  String get ports => 'වරායන්';

  @override
  String get adminHttpPort => 'HTTP වරාය';

  @override
  String get adminHttpsPort => 'HTTPS වරාය';

  @override
  String get adminPublicHttpsPort => 'පොදු HTTPS වරාය';

  @override
  String get adminBaseUrl => 'මූලික URL';

  @override
  String get adminBaseUrlHint => 'උදා. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS සබල කරන්න';

  @override
  String get adminLocalNetwork => 'දේශීය ජාලය';

  @override
  String get adminLocalNetworkAddresses => 'දේශීය ජාල ලිපින';

  @override
  String get adminKnownProxies => 'දන්නා ප්‍රොක්සි';

  @override
  String get adminRemoteIpFilter => 'දුරස්ථ IP පෙරහන';

  @override
  String get adminRemoteIpFilterEntries => 'දුරස්ථ IP පෙරහන';

  @override
  String get adminCertificatePath => 'සහතික මාර්ගය';

  @override
  String get whitelist => 'සුදු ලැයිස්තුව';

  @override
  String get blacklist => 'අසාදු ලේඛනය';

  @override
  String get notSet => 'සකසා නැත';

  @override
  String get adminMetadataSaved => 'පාරදත්ත සුරකින ලදී';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'පාරදත්ත පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'පාරදත්ත සුරැකීමට අසමත් විය: $error';
  }

  @override
  String get adminRefreshMetadata => 'පාරදත්ත නැවුම් කරන්න';

  @override
  String get recursive => 'පුනරාවර්තන';

  @override
  String get adminReplaceAllMetadata => 'සියලුම පාර-දත්ත ප්‍රතිස්ථාපනය කරන්න';

  @override
  String get adminReplaceAllImages => 'සියලුම පින්තූර ප්‍රතිස්ථාපනය කරන්න';

  @override
  String get adminMetadataRefreshRequested => 'පාරදත්ත නැවුම් කිරීම ඉල්ලා ඇත';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'පාරදත්ත නැවුම් කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminNoRemoteMatches => 'දුරස්ථ ගැළපීමක් හමු නොවීය';

  @override
  String get adminRemoteResults => 'දුරස්ථ ප්රතිඵල';

  @override
  String get adminRemoteMetadataApplied => 'දුරස්ථ පාරදත්ත යොදන ලදී';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'දුරස්ථ සෙවීම අසාර්ථක විය: $error';
  }

  @override
  String get adminUpdateContentType => 'අන්තර්ගත වර්ගය යාවත්කාලීන කරන්න';

  @override
  String get adminContentType => 'අන්තර්ගත වර්ගය';

  @override
  String get adminContentTypeUpdated => 'අන්තර්ගත වර්ගය යාවත්කාලීන කරන ලදී';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'අන්තර්ගත වර්ගය යාවත්කාලීන කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'පාරදත්ත සංස්කාරකය පූරණය කිරීමට අසමත් විය';

  @override
  String get adminNoPeopleEntries => 'පුද්ගල ඇතුළත් කිරීම් නැත';

  @override
  String get adminNoExternalIds => 'බාහිර හැඳුනුම්පත් නොමැත';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType රූපය යාවත්කාලීන කරන ලදී';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'රූපය බාගැනීමට අසමත් විය: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'සහාය නොදක්වන රූප ආකෘතිය';

  @override
  String get adminImageReadFailed => 'තෝරාගත් රූපය කියවීමට අසමත් විය';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType රූපය උඩුගත කරන ලදී';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'රූපය උඩුගත කිරීමට අසමත් විය: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType රූපය මකන්න';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType රූපය මකා දමන ලදී';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'රූපය මැකීමට අසමත් විය: $error';
  }

  @override
  String get adminAllProviders => 'සියලුම සපයන්නන්';

  @override
  String get adminNoRemoteImages => 'දුරස්ථ පින්තූර හමු නොවිණි';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'ට්‍යූනර සොයාගැනීම අසාර්ථක විය: $error';
  }

  @override
  String get adminAddTuner => 'සුසරකය එක් කරන්න';

  @override
  String get adminEditTuner => 'ට්‍යූනරය සංස්කරණය කරන්න';

  @override
  String get adminTunerTypeM3u => 'M3U ට්‍යූනරය';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'ගොනුව හෝ URL';

  @override
  String get adminTunerIpAddress => 'ට්‍යූනර IP ලිපිනය';

  @override
  String get adminTunerFriendlyName => 'හඳුනාගැනීමේ නම';

  @override
  String get adminTunerUserAgent => 'පරිශීලක නියෝජිතයා';

  @override
  String get adminTunerCount => 'එකවර සම්බන්ධතා සීමාව';

  @override
  String get adminTunerCountHelp =>
      'ට්‍යූනරය එකවර ඉඩ දෙන උපරිම ප්‍රවාහ ගණන. අසීමිත සඳහා 0 ලෙස සකසන්න.';

  @override
  String get adminTunerFallbackBitrate => 'විකල්ප උපරිම ප්‍රවාහ බිට්රේට්';

  @override
  String get adminTunerImportFavoritesOnly =>
      'ප්‍රියතම නාලිකා පමණක් ආයාත කරන්න';

  @override
  String get adminTunerAllowHwTranscoding => 'දෘඪාංග ට්‍රාන්ස්කෝඩිංට ඉඩ දෙන්න';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 ට්‍රාන්ස්කෝඩිං බහාලුමට ඉඩ දෙන්න';

  @override
  String get adminTunerAllowStreamSharing => 'ප්‍රවාහ බෙදාගැනීමට ඉඩ දෙන්න';

  @override
  String get adminTunerEnableStreamLooping => 'ප්‍රවාහ ලූප් කිරීම සබල කරන්න';

  @override
  String get adminTunerIgnoreDts => 'DTS නොසලකා හරින්න';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'ආදානය දේශීය රාමු අනුපාතයෙන් කියවන්න';

  @override
  String get adminEditProvider => 'සපයන්නා සංස්කරණය කරන්න';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'ගොනුව හෝ URL';

  @override
  String get adminXmltvMoviePrefix => 'චිත්‍රපට උපසර්ගය';

  @override
  String get adminXmltvMovieCategories => 'චිත්‍රපට ප්‍රවර්ග';

  @override
  String get adminXmltvCategoriesHelp =>
      'බහු ප්‍රවර්ග සිරස් තීරුවකින් වෙන් කරන්න.';

  @override
  String get adminXmltvKidsCategories => 'ළමා ප්‍රවර්ග';

  @override
  String get adminXmltvNewsCategories => 'පුවත් ප්‍රවර්ග';

  @override
  String get adminXmltvSportsCategories => 'ක්‍රීඩා ප්‍රවර්ග';

  @override
  String get adminSdUsername => 'පරිශීලක නාමය';

  @override
  String get adminSdPassword => 'මුරපදය';

  @override
  String get adminSdCountry => 'රට';

  @override
  String get adminSdCountrySelect => 'රටක් තෝරන්න';

  @override
  String get adminSdPostalCode => 'තැපැල් කේතය';

  @override
  String get adminSdGetListings => 'ලැයිස්තු ලබාගන්න';

  @override
  String get adminSdListings => 'ලැයිස්තු';

  @override
  String get adminEnableAllTuners => 'සියලු ට්‍යූනර සබල කරන්න';

  @override
  String get adminTunerType => 'සුසරක වර්ගය';

  @override
  String get adminTunerAdded => 'සුසරකය එකතු කරන ලදී';

  @override
  String adminTunerAddFailed(String error) {
    return 'ට්‍යූනරය එක් කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminAddGuideProvider => 'මාර්ගෝපදේශ සපයන්නා එක් කරන්න';

  @override
  String get adminProviderType => 'සැපයුම්කරු වර්ගය';

  @override
  String get adminProviderAdded => 'සපයන්නා එකතු කරන ලදී';

  @override
  String adminProviderAddFailed(String error) {
    return 'සපයන්නා එක් කිරීමට අසමත් විය: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'ට්‍යූනරය ඉවත් කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminTunerResetRequested => 'සුසරකය යළි පිහිටුවීම ඉල්ලා ඇත';

  @override
  String adminTunerResetFailed(String error) {
    return 'ට්‍යූනරය යළි පිහිටුවීමට අසමත් විය: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'මෙම ට්‍යූනර වර්ගය යළි පිහිටුවීමට සහාය නොදක්වයි.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'සපයන්නා ඉවත් කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminRecordingSettings => 'පටිගත කිරීමේ සැකසුම්';

  @override
  String get adminPrePadding => 'පෙර-පැඩිං (විනාඩි)';

  @override
  String get adminPostPadding => 'පසු-පැඩිං (විනාඩි)';

  @override
  String get adminRecordingPath => 'පටිගත කිරීමේ මාර්ගය';

  @override
  String get adminSeriesRecordingPath => 'මාලාව පටිගත කිරීමේ මාර්ගය';

  @override
  String get adminMovieRecordingPath => 'චිත්‍රපට පටිගත කිරීමේ මාර්ගය';

  @override
  String get adminGuideDays => 'මාර්ගෝපදේශ දත්ත දින';

  @override
  String get adminGuideDaysAuto => 'ස්වයංක්‍රීය';

  @override
  String adminGuideDaysValue(int days) {
    return 'දින $days';
  }

  @override
  String get adminRecordingPostProcessor => 'පසු සැකසුම් යෙදුම් මාර්ගය';

  @override
  String get adminRecordingPostProcessorArgs => 'පසු සකසනයේ තර්ක';

  @override
  String get adminSaveRecordingNfo => 'පටිගත කිරීමේ NFO පාරදත්ත සුරකින්න';

  @override
  String get adminSaveRecordingImages => 'පටිගත කිරීමේ රූප සුරකින්න';

  @override
  String get adminLiveTvSectionTiming => 'වේලාව';

  @override
  String get adminLiveTvSectionPaths => 'පටිගත කිරීමේ මාර්ග';

  @override
  String get adminLiveTvSectionPostProcessing => 'පසු සැකසුම්';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'මාර්ගෝපදේශ දත්ත: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'පටිගත කිරීමේ සැකසුම් සුරකින ලදී';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'සැකසීම් සුරැකීමට අසමත් විය: $error';
  }

  @override
  String get adminSetChannelMappings => 'නාලිකා සිතියම්ගත කිරීම් සකසන්න';

  @override
  String get adminMappingJson => 'JSON සිතියම්ගත කිරීම';

  @override
  String get adminMappingJsonHint => 'උදාහරණය: සිතියම්කරණ JSON ගෙවීම';

  @override
  String get adminChannelMappingsUpdated =>
      'නාලිකා සිතියම්ගත කිරීම් යාවත්කාලීන කරන ලදී';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'සිතියම්කරණ යාවත්කාලීන කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'සජීවී රූපවාහිනී පරිපාලනය පූරණය කිරීමට අසමත් විය';

  @override
  String get adminTunerDevices => 'සුසරක උපාංග';

  @override
  String get adminNoTunerHosts => 'සුසරක සත්කාරක වින්‍යාස කර නැත';

  @override
  String get adminGuideProviders => 'මාර්ගෝපදේශ සපයන්නන්';

  @override
  String get adminRefreshGuideData => 'මාර්ගෝපදේශ දත්ත නැවුම් කරන්න';

  @override
  String get adminGuideRefreshStarted =>
      'මාර්ගෝපදේශ දත්ත නැවුම් කිරීම ආරම්භ විය';

  @override
  String get adminGuideRefreshUnavailable =>
      'මාර්ගෝපදේශ නැවුම් කිරීමේ කාර්යය මෙම සේවාදායකයේ නොමැත.';

  @override
  String get adminAddProvider => 'සපයන්නා එක් කරන්න';

  @override
  String get adminNoListingProviders =>
      'ලැයිස්තුගත කිරීමේ සපයන්නන් වින්‍යාස කර නැත';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'පටිගත කිරීමේ මාර්ගය: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'මාලා මාර්ගය: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'පූර්ව-පෑඩිං: මිනි. $minutes';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'පසු-පෑඩිං: මිනි. $minutes';
  }

  @override
  String get adminTunerDiscovery => 'සුසරක සොයාගැනීම';

  @override
  String get adminChannelMappings => 'නාලිකා සිතියම්ගත කිරීම්';

  @override
  String get adminNoDiscoveredTuners => 'තවමත් සොයා ගත් සුසරක නොමැත';

  @override
  String get adminSettingsSaved => 'සැකසීම් සුරකින ලදී';

  @override
  String get adminBackupsNotAvailable => 'මෙම සේවාදායක ගොඩනැගීමේ උපස්ථ නොමැත.';

  @override
  String get adminRestoreWarning1 =>
      'ප්‍රතිසාධනය මඟින් සියලුම වත්මන් සේවාදායක දත්ත උපස්ථ දත්ත සමඟ ප්‍රතිස්ථාපනය කරනු ඇත.';

  @override
  String get adminRestoreWarning2 =>
      'වත්මන් සේවාදායක සැකසීම්, පරිශීලකයින් සහ පුස්තකාල දත්ත නැවත ලියනු ඇත.';

  @override
  String get adminRestoreWarning3 =>
      'ප්‍රතිසාධනය කිරීමෙන් පසු සේවාදායකය නැවත ආරම්භ වේ.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'දැන් $name උපස්ථය ප්‍රතිසාධනය කරන්නද?';
  }

  @override
  String get adminRestoreRequested =>
      'ප්‍රතිසාධනය ඉල්ලා ඇත. සේවාදායකය නැවත ආරම්භ කිරීම මෙම සැසිය විසන්ධි විය හැක.';

  @override
  String get adminBackupsTitle => 'උපස්ථ';

  @override
  String get adminUnknownDate => 'නොදන්නා දිනය';

  @override
  String get adminUnnamedBackup => 'නම් නොකළ උපස්ථය';

  @override
  String get adminLiveTvNotAvailable =>
      'සජීවී රූපවාහිනී පරිපාලනය මෙම සේවාදායක ගොඩනැගීමේ නොමැත.';

  @override
  String get adminLiveTvTitle => 'සජීවී රූපවාහිනී පරිපාලනය';

  @override
  String get adminApply => 'යොදන්න';

  @override
  String get adminNotSet => 'සකසා නැත';

  @override
  String get adminReset => 'යළි සකසන්න';

  @override
  String get adminLogsTitle => 'සේවාදායක ලොග්';

  @override
  String get adminLogsNewestFirst => 'අලුත්ම මුලින්ම';

  @override
  String get adminLogsOldestFirst => 'පැරණිතම පළමු';

  @override
  String get adminLogsJustNow => 'මේ දැන්';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'මිනි. $minutesකට පෙර';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'පැය $hoursකට පෙර';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'දින $daysකට පෙර';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName පූරණය කිරීමට අසමත් විය';
  }

  @override
  String adminLogViewerMatches(int count) {
    return 'ගැළපීම් $count';
  }

  @override
  String get adminLogViewerNoMatches => 'ගැළපෙන රේඛා නැත';

  @override
  String get adminMetadataEditorTitle => 'පාරදත්ත සංස්කාරකය';

  @override
  String get adminMetadataIdentify => 'හඳුනාගන්න';

  @override
  String get adminMetadataType => 'ටයිප් කරන්න';

  @override
  String get adminMetadataDetails => 'විස්තර';

  @override
  String get adminMetadataExternalIds => 'බාහිර හැඳුනුම්පත්';

  @override
  String get adminMetadataImages => 'රූප';

  @override
  String get adminMetadataFieldTitle => 'මාතෘකාව';

  @override
  String get adminMetadataFieldSortTitle => 'මාතෘකාව වර්ග කරන්න';

  @override
  String get adminMetadataFieldOriginalTitle => 'මුල් මාතෘකාව';

  @override
  String get adminMetadataFieldPremiereDate => 'මංගල දිනය (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'අවසන් දිනය (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'නිෂ්පාදන වර්ෂය';

  @override
  String get adminMetadataFieldOfficialRating => 'නිල ශ්රේණිගත කිරීම';

  @override
  String get adminMetadataFieldCommunityRating => 'ප්‍රජා ශ්‍රේණිගත කිරීම';

  @override
  String get adminMetadataFieldCriticRating => 'විචාරක ශ්රේණිගත කිරීම';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'ටැග්ලයින්';

  @override
  String get adminMetadataFieldOverview => 'දළ විශ්ලේෂණය';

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
  String get adminMetadataGenres => 'ප්‍රභේද';

  @override
  String get adminMetadataTags => 'ටැග්';

  @override
  String get adminMetadataStudios => 'චිත්රාගාර';

  @override
  String get adminMetadataPeople => 'මිනිස්සු';

  @override
  String get adminMetadataAddGenre => 'ප්‍රභේදය එක් කරන්න';

  @override
  String get adminMetadataAddTag => 'ටැගය එක් කරන්න';

  @override
  String get adminMetadataAddStudio => 'චිත්රාගාරය එකතු කරන්න';

  @override
  String get adminMetadataAddPerson => 'පුද්ගලයා එකතු කරන්න';

  @override
  String get adminMetadataEditPerson => 'පුද්ගලයා සංස්කරණය කරන්න';

  @override
  String get adminMetadataRole => 'භූමිකාව';

  @override
  String get adminMetadataImagePrimary => 'ප්රාථමික';

  @override
  String get adminMetadataImageBackdrop => 'පසුතලය';

  @override
  String get adminMetadataImageLogo => 'ලාංඡනය';

  @override
  String get adminMetadataImageBanner => 'බැනරය';

  @override
  String get adminMetadataImageThumb => 'මහපටැඟිල්ල';

  @override
  String get adminMetadataRecursive => 'පුනරාවර්තන';

  @override
  String get adminMetadataProvider => 'සපයන්නා';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType රූපය යාවත්කාලීන කරන ලදී';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType රූපය උඩුගත කරන ලදී';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType රූපය මකා දමන ලදී';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'රූපය බාගැනීමට අසමත් විය: $error';
  }

  @override
  String get adminMetadataImageReadFailed => 'තෝරාගත් රූපය කියවීමට අසමත් විය';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'රූපය උඩුගත කිරීමට අසමත් විය: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType රූපය මකන්න';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'මෙය අයිතමයෙන් වත්මන් රූපය ඉවත් කරයි.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'රූපය මැකීමට අසමත් විය: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType රූපය තෝරන්න';
  }

  @override
  String get adminMetadataUpload => 'උඩුගත කරන්න';

  @override
  String get adminMetadataUpdate => 'යාවත්කාලීන කරන්න';

  @override
  String get adminMetadataRemoteImage => 'දුරස්ථ රූපය';

  @override
  String get adminPluginsInstalled => 'ස්ථාපනය කර ඇත';

  @override
  String get adminPluginsCatalog => 'නාමාවලිය';

  @override
  String get adminPluginsActive => 'ක්රියාකාරී';

  @override
  String get adminPluginsRestart => 'යළි අරඹන්න';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'ඔබගේ සෙවුමට ගැලපෙන ප්ලගීන කිසිවක් නැත';

  @override
  String get adminPluginsNoneInstalled => 'ප්ලගීන ස්ථාපනය කර නැත';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'යාවත්කාලීනයක් තිබේ: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'යාවත්කාලීන ලබා ගත හැක';

  @override
  String get adminPluginsPendingRemoval =>
      'නැවත ආරම්භ කිරීමෙන් පසු ඉවත් කිරීමට බලාපොරොත්තු වේ';

  @override
  String get adminPluginsChangesPending =>
      'නැවත ආරම්භ කිරීමට බලාපොරොත්තු වන වෙනස්කම්';

  @override
  String get adminPluginsEnable => 'සබල කරන්න';

  @override
  String get adminPluginsDisable => 'අක්රිය කරන්න';

  @override
  String get adminPluginsInstallUpdate => 'යාවත්කාලීන ස්ථාපනය කරන්න';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'යාවත්කාලීනය ස්ථාපනය කරන්න (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'ඔබගේ සෙවුමට ගැලපෙන පැකේජ නොමැත';

  @override
  String get adminPluginsCatalogEmpty => 'පැකේජ නොමැත';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" ස්ථාපනය වෙමින් පවතී...';
  }

  @override
  String get adminPluginDetailExperimental => 'පර්යේෂණාත්මක ඒකාබද්ධ කිරීම';

  @override
  String get adminPluginDetailExperimentalContent =>
      'ප්ලගින සැකසුම් ඒකාබද්ධ කිරීම තවමත් පර්යේෂණාත්මක ය. සමහර ක්ෂේත්‍ර හෝ පිරිසැලසුම් තවමත් නිවැරදිව ඉදිරිපත් නොවිය හැක.';

  @override
  String get adminPluginDetailToggle404 =>
      'ප්ලගිනය ටොගල් කිරීමට අසමත් විය. සේවාදායකයට මෙම ප්ලගින අනුවාදය සොයාගත නොහැකි විය. ප්ලගින නැවුම් කිරීමට උත්සාහ කරන්න, ඉන්පසු නැවත උත්සාහ කරන්න.';

  @override
  String get adminPluginDetailToggleDioError =>
      'ප්ලගිනය ටොගල් කිරීමට අසමත් විය. විස්තර සඳහා කරුණාකර සේවාදායක ලොග පරීක්ෂා කරන්න.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name සැකසීම්';
  }

  @override
  String get adminPluginDetailDetails => 'විස්තර';

  @override
  String get adminPluginDetailDeveloper => 'සංවර්ධකයා';

  @override
  String get adminPluginDetailRepository => 'ගබඩාව';

  @override
  String get adminPluginDetailBundled => 'බණ්ඩල් කර ඇත';

  @override
  String get adminPluginDetailEnablePlugin => 'ප්ලගිනය සබල කරන්න';

  @override
  String get adminPluginDetailRestartRequired =>
      'වෙනස්කම් බලාත්මක වීමට සේවාදායකය නැවත ආරම්භ කිරීම අවශ්‍ය වේ.';

  @override
  String get adminPluginDetailRemovalPending =>
      'සේවාදායකය නැවත ආරම්භ කිරීමෙන් පසු මෙම ප්ලගිනය ඉවත් කරනු ලැබේ.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'මෙම ප්ලගිනය වැරදි ලෙස ක්‍රියා කර ඇති අතර නිවැරදිව ක්‍රියා නොකරනු ඇත.';

  @override
  String get adminPluginDetailNotSupported =>
      'මෙම ප්ලගිනය වත්මන් සේවාදායක අනුවාදය මගින් සහය නොදක්වයි.';

  @override
  String get adminPluginDetailSuperseded =>
      'මෙම ප්ලගිනය නව අනුවාදයකින් ආදේශ කර ඇත.';

  @override
  String adminReposLoadFailed(String error) {
    return 'ගබඩා පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminReposRemoveTitle => 'ගබඩාව ඉවත් කරන්න';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'ඔබට \"$name\" ඉවත් කිරීමට අවශ්‍ය බව විශ්වාසද?';
  }

  @override
  String get adminReposRemove => 'ඉවත් කරන්න';

  @override
  String adminReposSaveFailed(String error) {
    return 'ගබඩා සුරැකීමට අසමත් විය: $error';
  }

  @override
  String get adminReposEmpty => 'කිසිදු ගබඩාවක් වින්‍යාස කර නොමැත';

  @override
  String get adminReposEmptySubtitle =>
      'පවතින ප්ලගීන බ්‍රවුස් කිරීමට ගබඩාවක් එක් කරන්න';

  @override
  String get adminReposUnnamed => '(නම් නොකළ)';

  @override
  String get adminReposEditTitle => 'ගබඩාව සංස්කරණය කරන්න';

  @override
  String get adminReposAddTitle => 'ගබඩාව එක් කරන්න';

  @override
  String get adminReposUrl => 'ගබඩා URL';

  @override
  String get adminReposNameHint => 'උදා. Jellyfin ස්ථාවර';

  @override
  String get adminPluginSettingsInvalidUrl => 'වලංගු නොවන URL';

  @override
  String get adminGeneralSettingsTitle => 'සාමාන්ය සැකසුම්';

  @override
  String get adminGeneralMetadataLanguage => 'කැමති පාරදත්ත භාෂාව';

  @override
  String get adminGeneralMetadataLanguageHint => 'උදා. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'කැමති පාරදත්ත රට';

  @override
  String get adminGeneralMetadataCountryHint => 'උදා. එක්සත් ජනපදය, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency => 'පුස්තකාල ස්කෑන් සමගාමී';

  @override
  String get adminGeneralImageEncodingLimit => 'සමාන්තර රූප කේතන සීමාව';

  @override
  String get adminUnknownError => 'නොදන්නා දෝෂයකි';

  @override
  String get adminBrowse => 'බ්‍රවුස් කරන්න';

  @override
  String get adminCloseBrowser => 'බ්‍රවුසරය වසන්න';

  @override
  String get adminNetworkingTitle => 'ජාලකරණය';

  @override
  String get adminNetworkingRestartWarning =>
      'ජාල සැකසීම් වෙනස් කිරීමට සේවාදායකය නැවත ආරම්භ කිරීම අවශ්‍ය විය හැක.';

  @override
  String get adminNetworkingRemoteAccess => 'දුරස්ථ ප්රවේශය සක්රිය කරන්න';

  @override
  String get adminNetworkingPorts => 'වරායන්';

  @override
  String get adminNetworkingHttpPort => 'HTTP වරාය';

  @override
  String get adminNetworkingHttpsPort => 'HTTPS වරාය';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS සබල කරන්න';

  @override
  String get adminNetworkingLocalNetwork => 'දේශීය ජාලය';

  @override
  String get adminNetworkingLocalAddresses => 'දේශීය ජාල ලිපින';

  @override
  String get adminNetworkingAddressHint => 'උදා. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'දන්නා ප්‍රොක්සි';

  @override
  String get adminNetworkingProxyHint => 'උදා. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'සුදු ලැයිස්තුව';

  @override
  String get adminNetworkingBlacklist => 'අසාදු ලේඛනය';

  @override
  String get adminNetworkingAddEntry => 'ඇතුළත් කිරීම එකතු කරන්න';

  @override
  String get adminBrandingTitle => 'වෙළඳ නාමකරණය';

  @override
  String get adminBrandingLoginDisclaimer => 'පිවිසුම් වියාචනය';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'පිවිසුම් පෝරමයට පහළින් HTML දර්ශනය වේ';

  @override
  String get adminBrandingCustomCss => 'අභිරුචි CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'අභිරුචි CSS වෙබ් අතුරු මුහුණතට යොදන ලදී';

  @override
  String get adminBrandingEnableSplash => 'ස්ප්ලෑෂ් තිරය සබල කරන්න';

  @override
  String get adminBrandingSplashUpload => 'රූපය උඩුගත කරන්න';

  @override
  String get adminBrandingSplashUploaded => 'විවෘත තිරය යාවත්කාලීන කරන ලදී';

  @override
  String get adminBrandingSplashUploadFailed =>
      'විවෘත තිරය උඩුගත කිරීමට අසමත් විය';

  @override
  String get adminBrandingSplashDeleted => 'විවෘත තිරය ඉවත් කරන ලදී';

  @override
  String get adminBrandingNoSplash => 'අභිරුචි විවෘත තිරයක් නැත';

  @override
  String get adminPlaybackHwAccel => 'දෘඪාංග ත්වරණය';

  @override
  String get adminPlaybackHwAccelLabel => 'දෘඪාංග ත්වරණය';

  @override
  String get adminPlaybackEnableHwEncoding => 'දෘඪාංග කේතනය සක්රිය කරන්න';

  @override
  String get adminPlaybackEnableHwDecoding => 'දෘඪාංග විකේතනය සක්රිය කරන්න:';

  @override
  String get adminPlaybackQsvDevice => 'QSV උපාංගය';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'වැඩිදියුණු කළ NVDEC විකේතකය සබල කරන්න';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'පද්ධතියේ දේශීය දෘඪාංග විකේතකයට මුල් තැන දෙන්න';

  @override
  String get adminPlaybackColorDepth => 'දෘඪාංග විකේතන වර්ණ ගැඹුර';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bit HEVC විකේතනය';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bit VP9 විකේතනය';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'HEVC RExt 8/10-bit විකේතනය';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-bit විකේතනය';

  @override
  String get adminPlaybackHwEncodingSection => 'දෘඪාංග කේතනය';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC කේතනයට ඉඩ දෙන්න';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 කේතනයට ඉඩ දෙන්න';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel අඩු-බල H.264 කේතකය සබල කරන්න';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel අඩු-බල HEVC කේතකය සබල කරන්න';

  @override
  String get adminPlaybackToneMapping => 'ටෝන් සිතියම්කරණය';

  @override
  String get adminPlaybackEnableTonemapping => 'ටෝන් සිතියම්කරණය සබල කරන්න';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'VPP ටෝන් සිතියම්කරණය සබල කරන්න';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox ටෝන් සිතියම්කරණය සබල කරන්න';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'ටෝන් සිතියම්කරණ ඇල්ගොරිතමය';

  @override
  String get adminPlaybackTonemappingMode => 'ටෝන් සිතියම්කරණ ප්‍රකාරය';

  @override
  String get adminPlaybackTonemappingRange => 'ටෝන් සිතියම්කරණ පරාසය';

  @override
  String get adminPlaybackTonemappingDesat => 'ටෝන් සිතියම්කරණ අසංතෘප්තිය';

  @override
  String get adminPlaybackTonemappingPeak => 'ටෝන් සිතියම්කරණ උච්චය';

  @override
  String get adminPlaybackTonemappingParam => 'ටෝන් සිතියම්කරණ පරාමිතිය';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP ටෝන් සිතියම්කරණ දීප්තිය';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP ටෝන් සිතියම්කරණ ප්‍රතිවිරෝධය';

  @override
  String get adminPlaybackPresetsQuality => 'පෙරසැකසුම් සහ ගුණාත්මකභාවය';

  @override
  String get adminPlaybackEncoderPreset => 'කේතක පෙරසැකසුම';

  @override
  String get adminPlaybackH264Crf => 'H.264 කේතන CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) කේතන CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'ඩීඉන්ටර්ලේස් ක්‍රමය';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'ඩීඉන්ටර්ලේස් කිරීමේදී රාමු අනුපාතය දෙගුණ කරන්න';

  @override
  String get adminPlaybackAudioSection => 'ශ්‍රව්‍ය';

  @override
  String get adminPlaybackEnableAudioVbr => 'ශ්‍රව්‍ය VBR කේතනය සබල කරන්න';

  @override
  String get adminPlaybackDownmixBoost => 'ශ්‍රව්‍ය ඩවුන්මික්ස් වර්ධනය';

  @override
  String get adminPlaybackDownmixAlgorithm => 'ස්ටීරියෝ ඩවුන්මික්ස් ඇල්ගොරිතමය';

  @override
  String get adminPlaybackMaxMuxingQueue => 'උපරිම මක්සිං පෝලිම් ප්‍රමාණය';

  @override
  String get adminPlaybackAutoOption => 'ස්වයංක්‍රීය';

  @override
  String get adminPlaybackEncoding => 'කේතනය කිරීම';

  @override
  String get adminPlaybackEncodingThreads => 'නූල් කේතනය කිරීම';

  @override
  String get adminPlaybackFallbackFont => 'ෆොල්බැක් අකුරු සබල කරන්න';

  @override
  String get adminPlaybackFallbackFontPath => 'ෆොල්බැක් අකුරු මාර්ගය';

  @override
  String get adminPlaybackStreaming => 'ප්‍රවාහය';

  @override
  String get adminResumeVideo => 'වීඩියෝ';

  @override
  String get adminResumeAudiobooks => 'ශ්රව්ය පොත්';

  @override
  String get adminResumeMinAudiobookPct =>
      'අවම ශ්‍රව්‍ය පොත් නැවත ආරම්භ කිරීමේ ප්‍රතිශතය';

  @override
  String get adminResumeMaxAudiobookPct =>
      'උපරිම ශ්‍රව්‍ය පොත් නැවත ආරම්භ කිරීමේ ප්‍රතිශතය';

  @override
  String get adminStreamingBitrateLimit =>
      'දුරස්ථ සේවාදායක බිටු අනුපාතය සීමාව (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'අසීමිත සඳහා හිස් හෝ 0 තබන්න';

  @override
  String get adminTrickplayHwAccel => 'දෘඪාංග ත්වරණය සබල කරන්න';

  @override
  String get adminTrickplayHwEncoding => 'දෘඪාංග කේතනය සක්රිය කරන්න';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'යතුරු රාමු පමණක් නිස්සාරණය සබල කරන්න';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'වේගවත් නමුත් අඩු නිරවද්‍යතාවයක්';

  @override
  String get adminTrickplayNonBlocking => 'අවහිර නොකිරීම';

  @override
  String get adminTrickplayBlocking => 'අවහිර කිරීම';

  @override
  String get adminTrickplayPriorityHigh => 'ඉහළ';

  @override
  String get adminTrickplayPriorityAboveNormal => 'සාමාන්‍යයට ඉහළින්';

  @override
  String get adminTrickplayPriorityNormal => 'සාමාන්යයි';

  @override
  String get adminTrickplayPriorityBelowNormal => 'සාමාන්‍යයට පහළින්';

  @override
  String get adminTrickplayPriorityIdle => 'නිෂ්ක්‍රීයයි';

  @override
  String get adminTrickplayImageSettings => 'රූප සැකසුම්';

  @override
  String get adminTrickplayInterval => 'අන්තරය (මිලි)';

  @override
  String get adminTrickplayIntervalSubtitle => 'රාමු අල්ලා ගැනීමට කොපමණ වාරයක්';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'කොමාවෙන් වෙන් වූ පික්සල් පළල (උදා. 320)';

  @override
  String get adminTrickplayQuality => 'ගුණාත්මකභාවය';

  @override
  String get adminTrickplayQScale => 'තත්ත්ව පරිමාණය';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'අඩු අගයන් = වඩා හොඳ ගුණාත්මක, විශාල ගොනු';

  @override
  String get adminTrickplayJpegQuality => 'JPEG ගුණාත්මකභාවය';

  @override
  String get adminTrickplayProcessing => 'සැකසීම';

  @override
  String get adminTasksEmpty => 'කාලසටහන්ගත කාර්ය කිසිවක් හමු නොවීය';

  @override
  String get adminTasksNoFilterMatch => 'වත්මන් පෙරහනට කිසිදු කාර්යයක් නොගැලපේ';

  @override
  String get adminTaskCancelling => 'අවලංගු කරමින්...';

  @override
  String get adminTaskRunning => 'දුවමින්...';

  @override
  String get adminTaskNeverRun => 'කවදාවත් දුවන්න එපා';

  @override
  String get adminTaskStop => 'නවත්වන්න';

  @override
  String get adminRunningTasks => 'ධාවනය වන කාර්ය';

  @override
  String get adminTaskRun => 'දුවන්න';

  @override
  String get adminTaskDetailLastExecution => 'අවසාන ක්රියාත්මක කිරීම';

  @override
  String get adminTaskDetailStarted => 'පටන් ගත්තා';

  @override
  String get adminTaskDetailEnded => 'අවසන්';

  @override
  String get adminTaskDetailDuration => 'කාලසීමාව';

  @override
  String get adminTaskDetailErrorLabel => 'දෝෂය:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'දිනපතා $timeට';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'සෑම $dayම $timeට';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'සෑම $durationකට';
  }

  @override
  String get adminTaskTriggerStartup => 'යෙදුම් ආරම්භයේදී';

  @override
  String get adminTaskTriggerTypeDaily => 'දිනපතා';

  @override
  String get adminTaskTriggerTypeWeekly => 'සතිපතා';

  @override
  String get adminTaskTriggerTypeInterval => 'පරතරයක් මත';

  @override
  String get adminTaskTriggerIntervalLabel => 'අන්තරය';

  @override
  String get adminTaskTriggerEveryHour => 'සෑම පැයකටම';

  @override
  String get adminTaskTriggerEvery6Hours => 'සෑම පැය 6 කට වරක්';

  @override
  String get adminTaskTriggerEvery12Hours => 'සෑම පැය 12 කට වරක්';

  @override
  String get adminTaskTriggerEvery24Hours => 'සෑම පැය 24 කට වරක්';

  @override
  String get adminTaskTriggerEvery2Days => 'සෑම දින 2 කට වරක්';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'පැය $count',
      one: 'පැය 1',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'කාලය';

  @override
  String get adminTaskTriggerNoLimit => 'සීමාවක් නැත';

  @override
  String get adminActivityJustNow => 'මේ දැන්';

  @override
  String get adminActivityLastHour => 'පසුගිය පැය';

  @override
  String get adminActivityToday => 'අද';

  @override
  String get adminActivityYesterday => 'ඊයේ';

  @override
  String get adminActivityOlder => 'වැඩිහිටි';

  @override
  String adminActivityDaysAgo(int days) {
    return 'දින $daysකට පෙර';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'පැය $hoursකට පෙර';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'මිනි. $minutesකට පෙර';
  }

  @override
  String get adminActivityNow => 'දැන්';

  @override
  String adminActivityMinutesShort(int minutes) {
    return 'මිනි. $minutes';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return 'පැය $hours';
  }

  @override
  String adminActivityDaysShort(int days) {
    return 'දින $days';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'ගමන් පෙරදැක්ම සිඟිති රූ සඳහා Trickplay රූප ජනනය වින්‍යාස කරන්න.';

  @override
  String get adminNetworkingPublicHttpsPort => 'පොදු HTTPS වරාය';

  @override
  String get adminNetworkingBaseUrl => 'මූලික URL';

  @override
  String get adminNetworkingBaseUrlHint => 'උදා. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'පොදු HTTP තොට';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS අවශ්‍යයි';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'සියලු දුරස්ථ ඉල්ලීම් HTTPS වෙත හරවා යවන්න. සේවාදායකයට වලංගු සහතිකයක් නොමැති නම් බලපෑමක් නැත.';

  @override
  String get adminNetworkingCertPassword => 'සහතික මුරපදය';

  @override
  String get adminNetworkingIpSettings => 'IP සැකසීම්';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 සබල කරන්න';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 සබල කරන්න';

  @override
  String get adminNetworkingAutoDiscovery =>
      'ස්වයංක්‍රීය තොට සිතියම්කරණය සබල කරන්න';

  @override
  String get adminNetworkingLocalSubnets => 'LAN ජාල';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'දේශීය ජාලයේ ඇතැයි සලකන IP ලිපින හෝ CIDR උපජාලවල කොමා හෝ පේළියෙන් වෙන් කළ ලැයිස්තුවක්.';

  @override
  String get adminNetworkingPublishedUris => 'ප්‍රකාශිත සේවාදායක URI';

  @override
  String get adminNetworkingPublishedUriHint =>
      'උපජාලයක් හෝ ලිපිනයක් ප්‍රකාශිත URL එකකට සිතියම්ගත කරන්න, උදා. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'සහතික මාර්ගය';

  @override
  String get adminNetworkingRemoteIpFilter => 'දුරස්ථ IP පෙරහන';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'දුරස්ථ IP පෙරහන';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API උපාංගය';

  @override
  String get adminPlaybackAutomatic => '0 = ස්වයංක්‍රීය';

  @override
  String get adminPlaybackTranscodeTempPath => 'ට්‍රාන්ස්කෝඩින් temp path';

  @override
  String get adminPlaybackSegmentDeletion => 'කොටස මකා දැමීමට ඉඩ දෙන්න';

  @override
  String get adminPlaybackSegmentKeep => 'කොටස තබා ගන්න (තත්පර)';

  @override
  String get adminPlaybackThrottleBuffering => 'බෆරින් සීමා කරන්න';

  @override
  String get adminPlaybackThrottleDelay => 'සීමා ප්‍රමාදය (තත්පර)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'ක්ෂණිකව උපසිරැසි උපුටා ගැනීමට ඉඩ දෙන්න';

  @override
  String get adminResumeMinPct => 'අවම නැවත ආරම්භ කිරීමේ ප්‍රතිශතය';

  @override
  String get adminResumeMinPctSubtitle =>
      'ප්‍රගතිය සුරැකීමට මෙම ප්‍රතිශතය ඉක්මවා අන්තර්ගතය වාදනය කළ යුතුය';

  @override
  String get adminResumeMaxPct => 'උපරිම නැවත ආරම්භ කිරීමේ ප්‍රතිශතය';

  @override
  String get adminResumeMaxPctSubtitle =>
      'මෙම ප්‍රතිශතයෙන් පසුව අන්තර්ගතය සම්පුර්ණයෙන්ම වාදනය වූ බව සැලකේ';

  @override
  String get adminResumeMinDuration => 'අවම නැවත ආරම්භ කිරීමේ කාලය (තත්පර)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'මීට වඩා කෙටි අයිතම නැවත ආරම්භ කළ නොහැක';

  @override
  String get adminTrickplayScanBehavior => 'හැසිරීම පරිලෝකනය කරන්න';

  @override
  String get adminTrickplayProcessPriority => 'ක්‍රියාවලි ප්‍රමුඛතාවය';

  @override
  String get adminTrickplayTileWidth => 'ටයිල් පළල';

  @override
  String get adminTrickplayTileHeight => 'ටයිල් උස';

  @override
  String get adminTrickplayProcessThreads => 'ක්‍රියාවලි නූල්';

  @override
  String get adminTrickplayWidthResolutions => 'පළල විභේදන';

  @override
  String get adminMetadataDefault => 'පෙරනිමිය';

  @override
  String get adminMetadataContentTypeUpdated =>
      'අන්තර්ගත වර්ගය යාවත්කාලීන කරන ලදී';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'අන්තර්ගත වර්ගය යාවත්කාලීන කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'මන්දගාමී ප්‍රතිචාර සීමාව (මිලි)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'මන්දගාමී ප්‍රතිචාර අනතුරු ඇඟවීම් සබල කරන්න';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect සබල කරන්න';

  @override
  String get adminGeneralSectionServer => 'සේවාදායකය';

  @override
  String get adminGeneralSectionMetadata => 'පාරදත්ත';

  @override
  String get adminGeneralSectionPaths => 'මාර්ග';

  @override
  String get adminGeneralSectionPerformance => 'කාර්යසාධනය';

  @override
  String get adminGeneralCachePath => 'හැඹිලි මාර්ගය';

  @override
  String get adminGeneralMetadataPath => 'පාරදත්ත මාර්ගය';

  @override
  String get adminGeneralServerName => 'සේවාදායකයේ නම';

  @override
  String get adminGeneralDisplayLanguage => 'කැමති සංදර්ශන භාෂාව';

  @override
  String get adminSettingsLoadFailed => 'සැකසීම් පූරණය කිරීමට අසමත් විය';

  @override
  String get adminDiscover => 'සොයා ගන්න';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'සිතියම්කරණ යාවත්කාලීන කිරීමට අසමත් විය: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'කාල සීමාව: $duration';
  }

  @override
  String get folders => 'ෆෝල්ඩර';

  @override
  String get libraries => 'පුස්තකාල';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay අබල කර ඇත';

  @override
  String get syncPlayDisabledMessage =>
      'සමමුහුර්ත කළ පසුධාවනය භාවිත කිරීමට සැකසීම් තුළ SyncPlay සබල කරන්න.';

  @override
  String get syncPlayServerUnsupportedTitle => 'සේවාදායකය සහාය නොදක්වයි';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay සඳහා Jellyfin සේවාදායකයක් අවශ්‍ය වේ. වත්මන් සේවාදායකය එයට සහාය නොදක්වයි.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay සමූහය';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay කණ්ඩායම';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# සහභාගිවන්නන්',
      one: '# සහභාගිවන්නා',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'බලා සිටීම නොසලකා හරින්න';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'මෙම උපාංගය බෆරවන අතරතුර සමූහය රඳවා නොගන්න';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'මන්දගාමී සාමාජිකයින් බලා නොසිට දේශීයව ඉදිරියට යන්න';

  @override
  String get syncPlayRepeat => 'නැවත නැවත කරන්න';

  @override
  String get syncPlayRepeatOne => 'එකක්';

  @override
  String get syncPlayShuffleModeShuffled => 'කලවම් කළා';

  @override
  String get syncPlayShuffleModeSorted => 'වර්ග කර ඇත';

  @override
  String get syncPlaySyncCurrentQueue => 'වත්මන් පසුධාවන පෝලිම සමමුහුර්ත කරන්න';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'සමූහ පෝලිම දේශීයව ක්‍රීඩා කරන දේ සමඟ ප්‍රතිස්ථාපනය කරන්න';

  @override
  String get syncPlayLeaveGroup => 'කණ්ඩායම හැර යන්න';

  @override
  String get syncPlayGroupQueue => 'කණ්ඩායම් පෝලිම';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'අයිතමය $index';
  }

  @override
  String get syncPlayPlayNow => 'දැන් සෙල්ලම් කරන්න';

  @override
  String get syncPlayCreateNewGroup => 'නව කණ්ඩායමක් සාදන්න';

  @override
  String get syncPlayGroupName => 'කණ්ඩායමේ නම';

  @override
  String get syncPlayDefaultGroupName => 'මගේ SyncPlay සමූහය';

  @override
  String get syncPlayCreateGroup => 'කණ්ඩායමක් සාදන්න';

  @override
  String get syncPlayAvailableGroups => 'පවතින කණ්ඩායම්';

  @override
  String get syncPlayNoGroupsAvailable => 'කණ්ඩායම් නොමැත';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay කණ්ඩායමට සම්බන්ධ වන්නද?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay කණ්ඩායමකට සම්බන්ධ වීමෙන් ඔබේ වත්මන් පසුධාවන පෝලිම ප්‍රතිස්ථාපනය කළ හැක. දිගටම කරගෙන යන්නද?';

  @override
  String get syncPlayJoin => 'එක්වන්න';

  @override
  String get syncPlayStateIdle => 'නිෂ්ක්‍රීයයි';

  @override
  String get syncPlayStateWaiting => 'බලාගෙන ඉන්නවා';

  @override
  String get syncPlayStatePaused => 'විරාම කළා';

  @override
  String get syncPlayStatePlaying => 'සෙල්ලම් කරනවා';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName SyncPlay කණ්ඩායමට එක් විය';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName SyncPlay කණ්ඩායමෙන් ඉවත් විය';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay ප්‍රවේශය ප්‍රතික්ෂේප විය';

  @override
  String get syncPlayAccessDeniedMessage =>
      'ඔබට මෙම SyncPlay සමූහයේ ඇති අයිතම එකකට හෝ වැඩි ගණනකට ප්‍රවේශය නොමැත. පුස්තකාල අවසර සත්‍යාපනය කිරීමට හෝ වෙනත් පෝලිමක් තෝරා ගැනීමට කණ්ඩායම් හිමිකරුගෙන් ඉල්ලා සිටින්න.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return '$groupName වෙත ධාවනය සමමුහුර්ත කරමින්';
  }

  @override
  String get voiceSearchUnavailable => 'හඬ සෙවීම නොමැත.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'මෙම වීඩියෝව ආරම්භ නොවීය';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'මෙම Dolby Vision වීඩියෝව මෙම උපාංගයේ ආරම්භ නොවීය. මෙම උපාංගය සඳහා සැකසූ අනුවාදයක් සමඟ නැවත උත්සාහ කරන්නද?';

  @override
  String get retryWithTranscode => 'ගැළපෙන අනුවාදය වාදනය කරන්න';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision සඳහා සහය නොදක්වයි';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'මෙම උපාංගයට Dolby Vision කෙලින්ම පෙන්විය නොහැක. ඒ වෙනුවට එය HDR10 හි වාදනය කරන්න, නැතහොත් මෙම උපාංගය සඳහා සැකසූ අනුවාදයක් වාදනය කරන්න.';

  @override
  String get rememberMyChoice => 'මගේ තේරීම මතක තබා ගන්න';

  @override
  String get playHdr10Fallback => 'HDR10 පසුබැසීම වාදනය කරන්න';

  @override
  String get requestTranscode => 'ගැළපෙන අනුවාදය වාදනය කරන්න';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'පේළි # ක් සොයාගන්නා ලදී',
      one: 'පේළි # ක් සොයාගන්නා ලදී',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'සියල්ල බලන්න';

  @override
  String get noItems => 'අයිතම නැත';

  @override
  String get switchUser => 'පරිශීලක මාරු කරන්න';

  @override
  String get remoteControl => 'දුරස්ථ පාලකය';

  @override
  String get mediaBarLoading => 'මාධ්‍ය තීරුව පූරණය වෙමින්...';

  @override
  String get mediaBarError => 'මාධ්‍ය තීරුව පූරණය කිරීමට අසමත් විය';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'අන්තර්ජාලයට සම්බන්ධ වී ඇත, නමුත් වත්මන් සේවාදායකය නොමැත.';

  @override
  String get offlineNoInternet => 'ඔබ නොබැඳිය. බාගත කළ අන්තර්ගතය පමණක් තිබේ.';

  @override
  String get offlineFileNotAvailable => 'ගොනුව නොමැත';

  @override
  String get offlineSwitchServer => 'සේවාදායකය මාරු කරන්න';

  @override
  String get offlineSavedMedia => 'සුරැකි මාධ්‍ය';

  @override
  String get offlineBannerTitle => 'ඔබ නොබැඳියි';

  @override
  String get offlineBannerSubtitle => 'ඔබේ බාගැනීම් පෙන්වමින්';

  @override
  String get offlineBannerAction => 'බාගැනීම්';

  @override
  String get serverUnreachableBannerTitle => 'ඔබේ සේවාදායකයට ළඟා විය නොහැක';

  @override
  String get serverUnreachableBannerSubtitle =>
      'එය නැවත එනතුරු බාගැනීම්වලින් වාදනය කරමින්';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'දුරස්ථ නැවත ධාවනය';

  @override
  String castControlFailed(String error) {
    return 'කාස්ට් පාලනය අසාර්ථක විය: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind පාලන';
  }

  @override
  String get castDeviceVolume => 'උපාංග පරිමාව';

  @override
  String get castVolumeUnavailable => 'ලබා ගත නොහැක';

  @override
  String castStopKind(String kind) {
    return '$kind නවත්වන්න';
  }

  @override
  String get audioLabel => 'ශ්රව්ය උපකරණ';

  @override
  String get subtitlesLabel => 'උපසිරැසි';

  @override
  String get pinConfirmTitle => 'PIN තහවුරු කරන්න';

  @override
  String get pinSetTitle => 'PIN සකසන්න';

  @override
  String get pinEnterTitle => 'PIN ඇතුලත් කරන්න';

  @override
  String get pinReenterToConfirm =>
      'තහවුරු කිරීමට ඔබගේ PIN අංකය නැවත ඇතුල් කරන්න';

  @override
  String pinEnterNDigit(int length) {
    return 'අංක $lengthක PIN එකක් ඇතුළත් කරන්න';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'ඔබේ අංක $lengthක PIN එක ඇතුළත් කරන්න';
  }

  @override
  String get pinIncorrect => 'වැරදි PIN අංකය';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'PIN නොගැලපේ';

  @override
  String get pinForgot => 'PIN අමතකද?';

  @override
  String get pinClear => 'හිස් කරන්න';

  @override
  String get pinBackspace => 'පසුඉඩ';

  @override
  String get quickConnectAuthorized => 'Quick Connect ඉල්ලීම අනුමත කරන ලදී.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect කේතය වලංගු නැත හෝ කල් ඉකුත් වී ඇත.';

  @override
  String get quickConnectNotSupported =>
      'මෙම සේවාදායකයේ Quick Connect සඳහා සහය නොදක්වයි.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect කේතය අනුමත කිරීමට අසමත් විය.';

  @override
  String get quickConnectDisabled => 'මෙම සේවාදායකයේ Quick Connect අබල කර ඇත.';

  @override
  String get quickConnectForbidden =>
      'ඔබේ ගිණුමට මෙම Quick Connect ඉල්ලීම අනුමත කළ නොහැක.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect කේතය හමු නොවීය. නව කේතයක් උත්සාහ කරන්න.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect අසාර්ථක විය: $message';
  }

  @override
  String get quickConnectEnterCode => 'කේතය ඇතුලත් කරන්න';

  @override
  String get quickConnectAuthorize => 'අවසර දෙන්න';

  @override
  String remoteCommandFailed(String error) {
    return 'විධානය අසාර්ථක විය: $error';
  }

  @override
  String get remoteControlTitle => 'දුරස්ථ පාලකය';

  @override
  String get remoteFailedToLoadSessions => 'සැසි පූරණය කිරීමට අසමත් විය';

  @override
  String get remoteNoSessions => 'පාලනය කළ හැකි සැසි නැත';

  @override
  String get remoteStartPlayback => 'වෙනත් උපාංගයක නැවත ධාවනය ආරම්භ කරන්න';

  @override
  String get unknownUser => 'නොදන්නා';

  @override
  String get unknownItem => 'නොදන්නා';

  @override
  String get remoteNothingPlaying => 'මෙම සැසියේ කිසිවක් වාදනය නොවේ';

  @override
  String get castingStarted => 'තෝරාගත් උපාංගය මත විකාශනය ආරම්භ විය';

  @override
  String castingFailed(String error) {
    return 'කාස්ට් කිරීම ආරම්භ කිරීමට අසමත් විය: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices => 'දුරස්ථ ධාවන උපාංග නොමැත.';

  @override
  String get noRemoteDevicesIos =>
      'දුරස්ථ ධාවන උපාංග නොමැත.\n\niOS මත, AirPlay ඉලක්ක සිමියුලේටරය තුළ නොතිබිය හැකිය.';

  @override
  String get trackActionPlayNext => 'ඊළඟට සෙල්ලම් කරන්න';

  @override
  String get trackActionAddToQueue => 'පෝලිමට එකතු කරන්න';

  @override
  String get trackActionAddToPlaylist => 'ධාවන ලැයිස්තුවට එක් කරන්න';

  @override
  String get trackActionCancelDownload => 'බාගත කිරීම අවලංගු කරන්න';

  @override
  String get trackActionDeleteFromPlaylist => 'ධාවන ලැයිස්තුවෙන් මකන්න';

  @override
  String get trackActionMoveUp => 'ඉහළට ගෙන යන්න';

  @override
  String get trackActionMoveDown => 'පහළට ගමන් කරන්න';

  @override
  String get trackActionRemoveFromFavorites => 'ප්‍රියතමයන් වෙතින් ඉවත් කරන්න';

  @override
  String get trackActionAddToFavorites => 'ප්‍රියතමයන් වෙත එක් කරන්න';

  @override
  String get trackActionGoToAlbum => 'ඇල්බමය වෙත යන්න';

  @override
  String get trackActionGoToArtist => 'කලාකරු වෙත යන්න';

  @override
  String trackActionDownloading(String name) {
    return '$name බාගත වෙමින්...';
  }

  @override
  String get trackActionDeletedFile => 'බාගත කළ ගොනුව මකා දමන ලදී';

  @override
  String get trackActionDeleteFileFailed => 'බාගත කළ ගොනුව මැකීමට නොහැකි විය';

  @override
  String get shuffleBy => 'කලවම් කරන්න';

  @override
  String get shuffleSelectLibrary => 'පුස්තකාලය තෝරන්න';

  @override
  String get shuffleSelectGenre => 'ප්‍රභේදය තෝරන්න';

  @override
  String get shuffleLibrary => 'පුස්තකාලය';

  @override
  String get shuffleGenre => 'ප්‍රභේදය';

  @override
  String get shuffleNoLibraries => 'ගැළපෙන පුස්තකාල නොමැත.';

  @override
  String get shuffleNoGenres =>
      'මෙම කලවම් ප්‍රකාරය සඳහා ප්‍රභේද කිසිවක් හමු නොවීය.';

  @override
  String get posterDisplayTitle => 'ප්රදර්ශනය කරන්න';

  @override
  String get posterImageType => 'රූප වර්ගය';

  @override
  String get imageTypePoster => 'පෝස්ටර්';

  @override
  String get imageTypeThumbnail => 'සිඟිති රුව';

  @override
  String get imageTypeBanner => 'බැනරය';

  @override
  String get playlistAddFailed => 'ධාවන ලැයිස්තුවට එක් කිරීමට අසමත් විය';

  @override
  String get playlistCreateFailed => 'ධාවන ලැයිස්තුව සෑදීමට අසමත් විය';

  @override
  String get playlistNew => 'නව ධාවන ලැයිස්තුව';

  @override
  String get playlistCreate => 'නිර්මාණය කරන්න';

  @override
  String get playlistCreateNew => 'නව ධාවන ලැයිස්තුවක් සාදන්න';

  @override
  String get playlistNoneFound => 'ධාවන ලැයිස්තු හමු නොවීය';

  @override
  String get addToPlaylist => 'ධාවන ලැයිස්තුවට එක් කරන්න';

  @override
  String get lyricsNotAvailable => 'ගී පද නොමැත';

  @override
  String get upNext => 'ඊළඟට';

  @override
  String get playNext => 'ඊළඟට සෙල්ලම් කරන්න';

  @override
  String get stillWatchingContent => 'පසුධාවනය විරාම කර ඇත. ඔබ තවමත් බලනවාද?';

  @override
  String get stillWatchingStop => 'නවත්වන්න';

  @override
  String get stillWatchingContinue => 'දිගටම කරගෙන යන්න';

  @override
  String skipSegment(String segment) {
    return '$segment මඟහරින්න';
  }

  @override
  String get liveTv => 'සජීවී රූපවාහිනිය';

  @override
  String get continueWatchingAndNextUp => 'නැරඹීම දිගටම කරගෙන යන්න සහ ඊළඟට';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'බාගත වෙමින් $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName බාගත වෙමින්';
  }

  @override
  String get nextEpisode => 'ඊළඟ කථාංගය';

  @override
  String get moreFromThisSeason => 'මෙම වාරයේ තවත්';

  @override
  String get playerTooltipPlaybackSpeed => 'නැවත ධාවනය වේගය';

  @override
  String get playerTooltipCastControls => 'වාත්තු පාලන';

  @override
  String get playerTooltipPlaybackQuality => 'බිට්රේට්';

  @override
  String get playerTooltipEnterFullscreen => 'සම්පූර්ණ තිරයට ඇතුළු වන්න';

  @override
  String get playerTooltipExitFullscreen => 'සම්පූර්ණ තිරයෙන් පිටවන්න';

  @override
  String get playerTooltipFloatOnTop => 'උඩින් පාවෙන්න';

  @override
  String get playerTooltipExitFloatOnTop => 'උඩින් float අක්‍රිය කරන්න';

  @override
  String get playerTooltipLockLandscape => 'භූ දර්ශනය අගුළු දමන්න';

  @override
  String get playerTooltipUnlockOrientation => 'භ්රමණයට ඉඩ දෙන්න';

  @override
  String get playerTooltipPrevious => 'පෙර';

  @override
  String get playerTooltipSeekBack => 'ආපසු සොයන්න';

  @override
  String get playerTooltipSeekForward => 'ඉදිරියට සොයන්න';

  @override
  String get contextMenuMarkWatched => 'නැරඹූ ලෙස ලකුණු කරන්න';

  @override
  String get contextMenuMarkUnwatched => 'නොබැලු ලෙස ලකුණු කරන්න';

  @override
  String get contextMenuAddToFavorites => 'ප්‍රියතමයන් වෙත එක් කරන්න';

  @override
  String get contextMenuRemoveFromFavorites => 'ප්‍රියතමයන් වෙතින් ඉවත් කරන්න';

  @override
  String get contextMenuGoToSeries => 'මාලාව වෙත යන්න';

  @override
  String get contextMenuHideFromContinueWatching =>
      'නැරඹීම දිගටම කරන්නෙන් සඟවන්න';

  @override
  String get contextMenuHideFromNextUp => 'ඊළඟට කින් සඟවන්න';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'එකතුවට එක් කරන්න';

  @override
  String get settingsAdministrationSubtitle =>
      'සේවාදායක පරිපාලන පැනලය වෙත පිවිසෙන්න';

  @override
  String get settingsAccountSecurity => 'ගිණුම සහ ආරක්ෂාව';

  @override
  String get settingsAccountSecuritySubtitle =>
      'සත්‍යාපනය, PIN කේතය, සහ මාපිය පාලන';

  @override
  String get settingsPersonalization => 'පුද්ගලීකරණය';

  @override
  String get settingsPersonalizationSubtitle =>
      'තේමාව, සංචාලනය, නිවාස පේළි සහ පුස්තකාල දෘශ්‍යතාව';

  @override
  String get settingsDynamicContent => 'ගතික අන්තර්ගතය';

  @override
  String get settingsDynamicContentSubtitle => 'මාධ්‍ය තීරුව සහ දෘශ්‍ය ආවරණ';

  @override
  String get settingsPlaybackSyncplay => 'පසුධාවනය සහ SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'ශ්‍රව්‍ය/වීඩියෝ සැකසීම්, උපසිරැසි, බාගැනීම්, සහ SyncPlay පාලන';

  @override
  String get settingsIntegrationsSubtitle =>
      'Settings sync, Discover, ratings, and more';

  @override
  String get settingsAboutSubtitle => 'යෙදුම් අනුවාදය, නීතිමය තොරතුරු සහ ණය';

  @override
  String get settingsAuthenticationSection => 'Authentication';

  @override
  String get settingsSortServersBy => 'සේවාදායකයන් අනුව වර්ග කරන්න';

  @override
  String get settingsLastUsed => 'අවසන් වරට භාවිතා කරන ලදී';

  @override
  String get settingsAlphabetical => 'අකාරාදී';

  @override
  String get settingsConnectionSection => 'සම්බන්ධතාව';

  @override
  String get settingsAllowSelfSignedCerts =>
      'ස්වයං-අත්සන් කළ සහතිකවලට ඉඩ දෙන්න';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'ස්වයං-අත්සන් කළ හෝ පෞද්ගලික-CA TLS සහතික භාවිත කරන සේවාදායක විශ්වාස කරන්න. ඔබ පාලනය කරන සේවාදායක සඳහා පමණක් සබල කරන්න. මෙය සියලු සම්බන්ධතා සඳහා සහතික වලංගුකරණය අබල කරයි.';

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
  String get settingsPrivacyAndSafetySection => 'පෞද්ගලිකත්වය සහ ආරක්ෂාව';

  @override
  String get settingsBlockedRatings => 'අවහිර කළ ශ්‍රේණිගත කිරීම්';

  @override
  String get settingsGeneralStyle => 'සාමාන්ය ශෛලිය';

  @override
  String get settingsGeneralStyleSubtitle =>
      'තේමා උච්චාරණ, පසුබිම්, නැරඹූ දර්ශක සහ තේමා සංගීතය';

  @override
  String get settingsDetailsScreen => 'විස්තර තිරය';

  @override
  String get settingsDetailsScreenSubtitle =>
      'විලාසය, පසුබිම් බොඳ කිරීම සහ ටැබ හැසිරීම';

  @override
  String get settingsHomePage => 'මුල් පිටුව';

  @override
  String get settingsHomePageSubtitle =>
      'කොටස්, රූප වර්ග, උඩැතිරි සහ මාධ්‍ය පෙරදසුන්';

  @override
  String get settingsLibrariesSubtitle =>
      'පුස්තකාල දෘශ්‍යතාව, ෆෝල්ඩර දර්ශනය සහ බහු-සේවාදායක හැසිරීම';

  @override
  String get settingsTwentyFourHourClock => 'පැය 24 ඔරලෝසුව';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'ඔරලෝසුව පෙන්වන ඕනෑම තැනක පැය 24 කාල හැඩතල ගැන්වීම භාවිතා කරන්න';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'සංචාලන තීරුවේ කලවම් බොත්තම පෙන්වන්න';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'සංචාලන තීරුවේ ප්‍රභේද බොත්තම පෙන්වන්න';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'සංචාලන තීරුවේ ප්‍රියතම බොත්තම පෙන්වන්න';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'සංචාලන තීරුවේ පුස්තකාල බොත්තම පෙන්වන්න';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'සංචාලන තීරුවේ \"සොයා ගන්න\" බොත්තම පෙන්වන්න';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'ඉහළ සංචාලන තීරුවේ පෙළ ලේබල සැමවිටම පෙන්වන්න';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'පුස්තකාලයකට මුල් පිටුව දෘශ්‍යතාව ටොගල් කරන්න. වෙනස්කම් බලාත්මක වීමට Moon TV නැවත ආරම්භ කරන්න.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'මාධ්‍ය තීරුව සහ දේශීය පෙරදසුන්';

  @override
  String get settingsVisualOverlays => 'දෘශ්ය ආවරණ';

  @override
  String get settingsSeasonalSurprise => 'සෘතුමය පුදුමය';

  @override
  String get settingsMetadataAndRatings => 'පාරදත්ත සහ ශ්‍රේණිගත කිරීම්';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase powers server-side integrations including additional rating sources, Discover requests, and synced preferences.';

  @override
  String get settingsOfflineDownloads => 'නොබැඳි බාගැනීම්';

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
  String get settingsHigh => 'ඉහළ';

  @override
  String get settingsLow => 'අඩුයි';

  @override
  String get settingsCustomPath => 'අභිරුචි මාර්ගය';

  @override
  String get settingsEnterDownloadFolderPath =>
      'බාගැනීම් ෆෝල්ඩර මාර්ගය ඇතුළත් කරන්න';

  @override
  String get settingsConcurrentDownloads => 'සමගාමී බාගැනීම්';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'එකවර බාගැනීමට හැකි උපරිම අයිතම ගණන.';

  @override
  String get settingsAppInfo => 'යෙදුම් තොරතුරු';

  @override
  String get settingsJoinDiscord => 'Discord එක්වන්න';

  @override
  String get settingsJoinDiscordSubtitle => 'ප්රජාව සමඟ කතාබස් කරන්න';

  @override
  String get settingsJoinTheDiscord => 'Discord එකට එකතු වෙන්න';

  @override
  String get settingsSupportMoonfin => 'Moon TV සඳහා සහය වන්න';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'සංවර්ධකයාට කෝපි කෝප්පයක් පරිත්‍යාග කරන්න';

  @override
  String get settingsLegal => 'නීතිමය';

  @override
  String get settingsLicenses => 'බලපත්ර';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'විවෘත මූලාශ්‍ර බලපත්‍ර දැන්වීම්';

  @override
  String get settingsPrivacyPolicy => 'රහස්යතා ප්රතිපත්තිය';

  @override
  String get settingsPrivacyPolicySubtitle => 'Moon TV ඔබේ දත්ත හසුරුවන ආකාරය';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'යාවත්කාලීන සඳහා පරීක්ෂා කරන්න';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'නවතම Moon TV නිකුතුව සඳහා පරීක්ෂා කරන්න';

  @override
  String get settingsPoweredByFlutter => 'Flutter මගින් බල ගැන්වේ';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'බලපත්‍ර දැන්වීම් #',
      one: 'බලපත්‍ර දැන්වීම් #',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'අන්තර්ගත ආකාරයේ පෙරහන කලවම් කරන්න';

  @override
  String get settingsVideoPlaybackPreferences => 'වීඩියෝ නැවත ධාවනය මනාප';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'මූලික වීඩියෝ එන්ජිම සහ ප්‍රවාහ තත්ත්ව සැකසුම්';

  @override
  String get settingsAudioPreferences => 'ශ්‍රව්‍ය මනාප';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'ශ්‍රව්‍ය ඛණ්ඩ, සැකසීම සහ ගමන් මාර්ග විකල්ප';

  @override
  String get settingsAutomationAndQueue => 'ස්වයංක්‍රීයකරණය සහ පෝලිම්';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'ස්වයංක්‍රීය නැවත ධාවනය සහ අනුපිළිවෙල';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'බාගත කිරීමේ ගුණාත්මකභාවය, ගබඩා සීමාවන් සහ පෝලිම් ප්‍රමාණය';

  @override
  String get settingsSyncplaySubtitle =>
      'කණ්ඩායම් සැසි සඳහා සමමුහුර්ත කිරීමේ තර්කනය';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'විශේෂිත ක්රීඩක විශේෂාංග. සමහර විකල්ප නැවත ධාවනය ගැටළු ඇති කළ හැකි බැවින්, ප්‍රවේශමෙන් භාවිතා කරන්න';

  @override
  String get settingsSkipIntrosAndOutros => 'හැඳින්වීම් සහ පිටවීම් මඟ හරින්නද?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'මාධ්‍ය කොටස් ආපසු ගණන් කිරීම';

  @override
  String get settingsProgressBar => 'ප්‍රගති තීරුව';

  @override
  String get settingsTimer => 'ටයිමරය';

  @override
  String get settingsBoth => 'දෙකම';

  @override
  String get settingsNone => 'කිසිවක් නැත';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'ඉක්මන් පරිශීලක';

  @override
  String get settingsSkip => 'මඟ හරින්න';

  @override
  String get settingsDoNothing => 'කිසිවක් නොකරන්න';

  @override
  String get settingsMaxBitrateDescription =>
      'ප්‍රවාහ බිටු අනුපාතය සීමා කරන්න. ඊට ඉහළ ඕනෑම දෙයක් ගැළපෙන පරිදි පරිවර්තනය කරනු ලැබේ.';

  @override
  String get settingsMaxResolutionDescription =>
      'Limit the maximum resolution the player will request. Anything sharper is converted down to it.';

  @override
  String get settingsPlayerZoomDescription =>
      'තිරයට ගැළපෙන පරිදි වීඩියෝව පරිමාණය කළ යුතු ආකාරය.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'ප්ලේබැක් එන්ජිම (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Android TV උපාංගවල පෙරනිමි ධාවන එන්ජිම තෝරන්න. මීළඟ පසුධාවන සැසියට වෙනස්කම් අදාළ වේ.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (නිර්දේශිත)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (උරුමය)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision පසුබැසීම';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision විකේතනය නොමැති උපාංග මත Dolby Vision මාතෘකා සඳහා හැසිරීම.';

  @override
  String get settingsAskEachTime => 'සෑම අවස්ථාවකදීම අසන්න';

  @override
  String get settingsPreferHdr10Fallback => 'HDR10 පසුබැසීමට කැමති වන්න';

  @override
  String get settingsPreferServerTranscode => 'ගැළපෙන අනුවාදයට කැමති වන්න';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision පැතිකඩ 7 සෘජු වාදනය';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Dolby Vision profile 7 වැඩිදියුණු කිරීමේ-ස්ථර ප්‍රවාහයන් සෘජු වාදනය කළ යුතුද යන්න පාලනය කරයි.';

  @override
  String get settingsAutoAftkrtEnabled => 'ස්වයංක්‍රීය (AFTKRT සබලයි)';

  @override
  String get settingsEnabledOnThisDevice => 'මෙම උපාංගය මත සබල කර ඇත';

  @override
  String get settingsDisabledPreferTranscode => 'අබල කර ඇත (සංකේත කේතය කැමති)';

  @override
  String get settingsResumeRewindDescription =>
      'නැවත ධාවනය ආරම්භ කරන විට (දිගටම නැරඹීමෙන් හෝ මාධ්‍ය අයිතම පිටුවකින්), තත්පර කීයක් නැවත ධාවනය කළ යුතුද?';

  @override
  String get settingsUnpauseRewindDescription =>
      'විරාම බොත්තම එබීමෙන් පසු නැවත ධාවනය නැවත ආරම්භ කරන විට, තත්පර කීයක් නැවත ධාවනය කළ යුතුද?';

  @override
  String get settingsSkipBackLengthDescription =>
      'රිවයින්ඩ් බොත්තම එබීමෙන් පසු තත්පර කීයක් ආපසු පනින්න.';

  @override
  String get settingsOneSecond => 'තත්පර 1';

  @override
  String get settingsThreeSeconds => 'තත්පර 3 යි';

  @override
  String get settingsFortyFiveSeconds => 'තත්පර 45 යි';

  @override
  String get settingsSixtySeconds => 'තත්පර 60 යි';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Fast forward බොත්තම එබීමෙන් පසු තත්පර කීයක් ඉදිරියට පනින්න.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 බාහිර විකේතකය වෙත';

  @override
  String get settingsCinemaMode => 'සිනමා මාදිලිය';

  @override
  String get settingsCinemaModeSubtitle =>
      'ප්‍රධාන විශේෂාංගයකට පෙර ට්‍රේලර්/පෙරෝල් වාදනය කරන්න';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'විස්තීරණ කථාංග කලාකෘති සහ විස්තරය සහිත සම්පූර්ණ කාඩ්පතක් පෙන්වයි. අවමය සංයුක්ත ගණන් කිරීමේ උඩැතිරියක් පෙන්වයි. අබල කර ඇති ප්‍රේරකය සම්පූර්ණයෙන්ම සඟවයි.';

  @override
  String get settingsShort => 'කෙටි';

  @override
  String get settingsLong => 'දිගු';

  @override
  String get settingsVeryLong => 'ඉතා දිගු';

  @override
  String get settingsVideoStartDelay => 'වීඩියෝ ආරම්භය ප්‍රමාදය';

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
  String get settingsLiveTvDirect => 'සජීවී රූපවාහිනී සෘජු';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'සජීවී රූපවාහිනිය සඳහා සෘජු වාදනය සබල කරන්න';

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
  String get settingsOpenGroups => 'කණ්ඩායම් විවෘත කරන්න';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay කණ්ඩායම් සාදන්න, සම්බන්ධ වන්න, හෝ කළමනාකරණය කරන්න';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay සබල කර ඇත';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'කණ්ඩායම් නැරඹීමේ විශේෂාංග සබල කරන්න';

  @override
  String get settingsSyncplayButton => 'SyncPlay බොත්තම';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'සංචාලන තීරුවේ SyncPlay බොත්තම පෙන්වන්න';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'උසස් නිවැරදි කිරීම';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'සියුම් සමමුහුර්ත තර්කනය සබල කරන්න';

  @override
  String get settingsSyncplaySyncCorrection => 'සමමුහුර්ත නිවැරදි කිරීම';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'සමමුහුර්තව සිටීමට නැවත ධාවනය ස්වයංක්‍රීයව සීරුමාරු කරන්න';

  @override
  String get settingsSyncplaySpeedToSync => 'සමමුහුර්ත කිරීමට වේගය';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'සමමුහුර්ත කිරීමට පසුධාවන වේග ගැලපුම භාවිතා කරන්න';

  @override
  String get settingsSyncplaySkipToSync => 'සමමුහුර්ත කිරීමට යන්න';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'සමමුහුර්ත කිරීමට සෙවීම භාවිතා කරන්න';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'අවම වේග ප්රමාදය';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'උපරිම වේග ප්‍රමාදය';

  @override
  String get settingsSyncplaySpeedDuration => 'වේග කාලසීමාව';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'අවම මඟ හැරීම ප්‍රමාදය';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay අමතර ඕෆ්සෙට්';

  @override
  String get onNow => 'දැන් මත';

  @override
  String get collections => 'එකතු කිරීම්';

  @override
  String get lastPlayed => 'අවසන් වරට ක්‍රීඩා කළේ';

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
    return 'මෑතකදී නිකුත් වූ $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'ඊළඟ කථාංගය ස්වයංක්‍රීයව වාදනය කරන්න';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'ලද හැකි විට ඊළඟ කථාංගය ස්වයංක්‍රීයව වාදනය කරන්න.';

  @override
  String get skipSilenceTitle => 'නිශ්ශබ්දතාව මඟහරින්න';

  @override
  String get skipSilenceSubtitle =>
      'ප්‍රවාහය සහාය දක්වන විට නිශ්ශබ්ද ශ්‍රව්‍ය කොටස් ස්වයංක්‍රීයව මඟහරින්න.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'බාහිර ශ්‍රව්‍ය ප්‍රයෝගවලට ඉඩ දෙන්න';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'සමකාරක සහ ප්‍රයෝග යෙදුම් (උදා. Wavelet) Media3 ධාවන සැසිවලට සම්බන්ධ වීමට ඉඩ දෙන්න.';

  @override
  String get disableTunnelingTitle => 'ටනලින් අබල කරන්න';

  @override
  String get disableTunnelingSubtitle =>
      'ටනල් නොකළ ධාවනය බලාත්මක කරන්න. ටනලින් ශ්‍රව්‍ය/වීඩියෝ අඛණ්ඩතා ගැටලු ඇති උපාංගවල ප්‍රයෝජනවත්.';

  @override
  String get enableTunnelingTitle => 'ටනලින් සබල කරන්න';

  @override
  String get enableTunnelingSubtitle =>
      'උසස්. ශ්‍රව්‍ය සහ වීඩියෝ සම්බන්ධිත දෘඪාංග මාර්ගයක් හරහා යවයි. සමහර උපාංගවල ශ්‍රව්‍ය/වීඩියෝ බිඳවැටීම් ඇති කරන බැවින් පෙරනිමියෙන් ක්‍රියාවිරහිතයි.';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision පැතිකඩ 7 HEVC වෙත සිතියම්ගත කරන්න';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'DV නොවන උපාංගවල Dolby Vision පැතිකඩ 7 ප්‍රවාහ HDR10-ගැළපෙන HEVC ලෙස වාදනය කරන්න.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'කාවැද්දූ උපසිරැසි විලාස භාවිත කරන්න';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'උපසිරැසි පථයේ කාවැද්දූ වර්ණ, අකුරු සහ පිහිටුම යොදන්න. ඒ වෙනුවට ඔබේ සිරැසි විලාස මනාප භාවිත කිරීමට අබල කරන්න.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'කාවැද්දූ උපසිරැසි අකුරු ප්‍රමාණ භාවිත කරන්න';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'උපසිරැසි පථයේ කාවැද්දූ අකුරු-ප්‍රමාණ ඉඟි යොදන්න. ඔබේ විලාස මනාපවල උපසිරැසි ප්‍රමාණය භාවිත කිරීමට අබල කරන්න.';

  @override
  String get showMediaDetailsOnLibraryPage => 'මාධ්‍ය විස්තර පෙන්වන්න';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'පුස්තකාල පිටුවල ඉහළින් තෝරාගත් අයිතමයේ විස්තර පෙන්වන්න.';

  @override
  String get hideBackdropsInLibraries => 'පිරික්සන විට පසුබිම් සඟවන්නද?';

  @override
  String get useDetailedSubHeadings => 'විස්තරාත්මක උප-මාතෘකා භාවිත කරන්න';

  @override
  String get useDetailedSubHeadingsDescription =>
      'පුස්තකාල පිටුවල විස්තරාත්මක හෝ අවම උප-පේළියක් පෙන්වන්න.';

  @override
  String get savedThemesDeleteDialogTitle => 'සුරැකි තේමාව මකන්නද?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'මෙම උපාංග හැඹිලියෙන් \"$themeName\" ඉවත් කරන්නද?';
  }

  @override
  String get themeStore => 'තේමා වෙළඳසැල';

  @override
  String get themeStoreSubtitle => 'ප්‍රජා තේමා පිරික්සා සුරකින්න';

  @override
  String get themeStoreDescription =>
      'ඔබේ අනෙකුත් සුරැකි තේමා මෙන් භාවිත කිරීමට තේමාවක් සුරකින්න.';

  @override
  String get themeStoreEmpty => 'දැන් තේමා කිසිවක් නොමැත.';

  @override
  String get themeStoreLoadFailed =>
      'තේමා වෙළඳසැල පූරණය කළ නොහැකි විය. ඔබේ සම්බන්ධතාව පරීක්ෂා කර නැවත උත්සාහ කරන්න.';

  @override
  String get themeStoreSave => 'සුරකින්න';

  @override
  String get themeStoreSaveAndApply => 'සුරැකා යොදන්න';

  @override
  String get themeStoreSaved => 'සුරකින ලදී';

  @override
  String get themeStoreInvalidMessage => 'මෙම තේමාව පූරණය කළ නොහැකි විය.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" සුරකින ලදී.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'මෙම උපාංගයෙන් \"$themeName\" මකා දමන ලදී.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\" මැකිය නොහැකි විය.';
  }

  @override
  String get savedThemesTitle => 'සුරැකි තේමා';

  @override
  String get savedThemesDescription =>
      'මේවා වත්මන් සේවාදායකයෙන් බාගත කළ තේමා වේ. මැකීමෙන් මෙම දේශීය පිටපත පමණක් ඉවත් වේ.';

  @override
  String get savedThemesEmpty => 'මෙම සේවාදායකය සඳහා සුරැකි තේමා හමු නොවීය.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • දැනට ක්‍රියාත්මකයි';
  }

  @override
  String get savedThemesDeleteTooltip => 'සුරැකි තේමාව මකන්න';

  @override
  String get savedThemesManageSubtitle =>
      'මෙම උපාංගයේ බාගත කළ තේමා කළමනාකරණය කරන්න';

  @override
  String get themeEditor => 'තේමා සංස්කාරකය';

  @override
  String get themeEditorSubtitle =>
      'ඔබේ බ්‍රවුසරයේ Moonfin තේමා සංස්කාරකය විවෘත කරන්න';

  @override
  String get homeScreen => 'මුල් තිරය';

  @override
  String get bottomBar => 'පහළ තීරුව';

  @override
  String get homeRowsStyleClassic => 'සම්භාව්‍ය';

  @override
  String get homeRowsStyleModern => 'නවීන';

  @override
  String get homeRowsSection => 'මුල් තිර පේළි';

  @override
  String get homeRowDisplay => 'මුල් තිර පේළි සංදර්ශනය';

  @override
  String get homeRowSections => 'මුල් තිර පේළි කොටස්';

  @override
  String get homeRowToggles => 'මුල් තිර පේළි ටොගල';

  @override
  String get homeRowTogglesSubtitle =>
      'පුස්තකාල පදනම් මුල් තිර පේළි ප්‍රවර්ග සබල හෝ අබල කරන්න';

  @override
  String get homeRowTogglesDescription =>
      'මුල් තිර කොටස්වල පේළි පෙන්වීමට පහත ටොගල සබල කරන්න.';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'සම්භාව්‍ය මඟින් පේළියකට රූප වර්ගය සහ තොරතුරු උඩැතිරිය තබා ගනී. නවීන මඟින් සිරස්-සිට-පසුබිම පේළි භාවිත කරයි.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'ප්‍රියතම පේළි පෙන්වන්න';

  @override
  String get displayFavoritesRowsSubtitle =>
      'මුල් තිර කොටස්වල ප්‍රියතම චිත්‍රපට, මාලා සහ අනෙකුත් ප්‍රියතම පේළි පෙන්වන්න.';

  @override
  String get favoritesRowSorting => 'ප්‍රියතම පේළි වර්ග කිරීම';

  @override
  String get favoritesRowSortingDescription =>
      'එක් කළ දිනය, නිකුත් වූ දිනය, අකාරාදී ලෙස සහ තවත් ක්‍රම අනුව ප්‍රියතම පේළි වර්ග කරන්න.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'එකතු පේළි පෙන්වන්න';

  @override
  String get displayCollectionsRowsSubtitle =>
      'මුල් තිර කොටස්වල එකතු පේළි පෙන්වන්න.';

  @override
  String get collectionsRowSorting => 'එකතු පේළි වර්ග කිරීම';

  @override
  String get collectionsRowSortingDescription =>
      'එක් කළ දිනය, නිකුත් වූ දිනය, අකාරාදී ලෙස සහ තවත් ක්‍රම අනුව එකතු පේළි වර්ග කරන්න.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'ප්‍රභේද පේළි පෙන්වන්න';

  @override
  String get displayGenresRowsSubtitle =>
      'මුල් තිර කොටස්වල ප්‍රභේද පේළි පෙන්වන්න.';

  @override
  String get genresRowSorting => 'ප්‍රභේද පේළි වර්ග කිරීම';

  @override
  String get genresRowSortingDescription =>
      'එක් කළ දිනය, නිකුත් වූ දිනය, අකාරාදී ලෙස සහ තවත් ක්‍රම අනුව ප්‍රභේද පේළි වර්ග කරන්න.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'ප්‍රභේද පේළි අයිතම';

  @override
  String get genresRowItemsDescription =>
      'ප්‍රභේද පේළිවල චිත්‍රපට, මාලා හෝ දෙකම පෙන්වන්න.';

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
  String get displayPlaylistsRows => 'ධාවන ලැයිස්තු පේළි පෙන්වන්න';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'මුල් තිර කොටස්වල ධාවන ලැයිස්තු පේළි පෙන්වන්න.';

  @override
  String get playlistsRowSorting => 'ධාවන ලැයිස්තු පේළි වර්ග කිරීම';

  @override
  String get playlistsRowSortingDescription =>
      'එක් කළ දිනය, නිකුත් වූ දිනය, අකාරාදී ලෙස සහ තවත් ක්‍රම අනුව ධාවන ලැයිස්තු පේළි වර්ග කරන්න.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'ශ්‍රව්‍ය පේළි පෙන්වන්න';

  @override
  String get displayAudioRowsSubtitle =>
      'මුල් තිර කොටස්වල ශ්‍රව්‍ය පේළි පෙන්වන්න.';

  @override
  String get audioRowsSorting => 'ශ්‍රව්‍ය පේළි වර්ග කිරීම';

  @override
  String get audioRowsSortingDescription =>
      'එක් කළ දිනය, නිකුත් වූ දිනය, අකාරාදී ලෙස සහ තවත් ක්‍රම අනුව ශ්‍රව්‍ය පේළි වර්ග කරන්න.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'ශ්‍රව්‍ය ධාවන ලැයිස්තු';

  @override
  String get appearance => 'පෙනුම';

  @override
  String get layout => 'සැකැස්ම';

  @override
  String get theme => 'තේමාව';

  @override
  String get keyboard => 'යතුරුපුවරුව';

  @override
  String get navButtons => 'බොත්තම්';

  @override
  String get rendering => 'විදැහුම්කරණය';

  @override
  String get mpvConfiguration => 'MPV වින්‍යාසය';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'බාහිර ධාවක යෙදුම';

  @override
  String get externalPlayerAppDescription =>
      'දිගු-ඔබන්න වාදන විකල්පය සබල කිරීමට බාහිර ධාවකයක් සකසන්න';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'ධාවනය ආරම්භ වන විට යෙදුම් තෝරකය පෙන්වන්න.';

  @override
  String get loadingInstalledPlayers => 'ස්ථාපිත ධාවක පූරණය වෙමින්...';

  @override
  String get connection => 'සම්බන්ධතාව';

  @override
  String get audioTranscodeTarget => 'ශ්‍රව්‍ය ට්‍රාන්ස්කෝඩ් ඉලක්කය';

  @override
  String get passthrough => 'පාස්ත්‍රූ';

  @override
  String get supportedOnThisDevice => 'මෙම උපාංගයේ සහාය දක්වයි';

  @override
  String get notSupportedOnThisDevice => 'මෙම උපාංගයේ සහාය නොදක්වයි';

  @override
  String get mediaPlayerBehavior => 'මාධ්‍ය ධාවක හැසිරීම';

  @override
  String get playbackEnhancements => 'වාදන වැඩිදියුණු කිරීම්';

  @override
  String get alwaysOn => 'සැමවිටම ක්‍රියාත්මකයි.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'අවසානය මඟහැරීම ඊළඟට සංදර්ශනයෙන් ප්‍රතිස්ථාපනය කරන්න';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'අවසානය මඟහරින බොත්තම වෙනුවට ඊළඟට උඩැතිරිය පෙන්වන්න.';

  @override
  String get playerRouting => 'ධාවක මාර්ගගත කිරීම';

  @override
  String get preferSoftwareDecoders => 'මෘදුකාංග විකේතකවලට මුල් තැන දෙන්න';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'දෘඪාංග විකේතකවලට පෙර FFmpeg (ශ්‍රව්‍ය) සහ libgav1 (AV1) භාවිත කරන්න. HDMI ශ්‍රව්‍ය පාස්ත්‍රූ බිඳ වැටේ නම් අබල කරන්න.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV හි ඔබ තෝරාගත් බාහිර යෙදුමේ වීඩියෝ ධාවනය විවෘත කරන්න.';

  @override
  String get automaticQueuing => 'ස්වයංක්‍රීය පෝලිම් කිරීම';

  @override
  String get preferSdhSubtitles => 'SDH උපසිරැසිවලට මුල් තැන දෙන්න';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'ස්වයංක්‍රීයව තෝරන විට SDH/CC උපසිරැසි පථවලට ප්‍රමුඛත්වය දෙන්න.';

  @override
  String get webDiagnostics => 'වෙබ් දෝෂ නිර්ණය';

  @override
  String get webDiagnosticsTitle => 'Moon TV වෙබ් දෝෂ නිර්ණය';

  @override
  String get webDiagnosticsIntro =>
      'බ්‍රවුසර සම්බන්ධතා ගැටලු (CORS, මිශ්‍ර අන්තර්ගතය සහ සොයාගැනීමේ සැකසීම්) විනිශ්චය කිරීමට මෙම පිටුව භාවිත කරන්න.';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'මිශ්‍ර-අන්තර්ගත අසාර්ථකත්වයක් හඳුනාගන්නා ලදී';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS/Preflight අසාර්ථකත්වයක් හඳුනාගන්නා ලදී';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'HTTP සේවාදායක URL එකක් ඇමතීමට උත්සාහ කරන HTTPS පිටුවක් Moon TV හඳුනාගත්තේය. බ්‍රවුසර මෙම ඉල්ලීම ඔබේ සේවාදායකයට ළඟා වීමට පෙර අවහිර කරයි.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'මාධ්‍ය සේවාදායකයේ අස්ථානගත වූ CORS හෝ preflight ශීර්ෂ නිසා බහුලව ඇතිවන බ්‍රවුසර මට්ටමේ ඉල්ලීම් අසාර්ථකත්වයක් Moon TV හඳුනාගත්තේය.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'ඉලක්ක URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'විස්තරය: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'වත්මන් ධාවන කාල සන්දර්භය';

  @override
  String get webDiagnosticsOrigin => 'මූලාරම්භය';

  @override
  String get webDiagnosticsScheme => 'යෝජනා ක්‍රමය';

  @override
  String get webDiagnosticsPluginMode => 'ප්ලගින ප්‍රකාරය';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC පරිලෝකනය';

  @override
  String get webDiagnosticsForcedServerUrl => 'බලෙන් යෙදූ සේවාදායක URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'පෙරනිමි සේවාදායක URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'සොයාගැනීමේ ප්‍රොක්සි URL';

  @override
  String get notConfigured => 'වින්‍යාස කර නැත';

  @override
  String get webDiagnosticsMixedContent => 'මිශ්‍ර අන්තර්ගතය';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'මෙම පිටුව HTTPS හරහා පූරණය වී ඇත, නමුත් වින්‍යාස කළ URL එකක් හෝ කිහිපයක් HTTP වේ. බ්‍රවුසර HTTPS පිටුවලට HTTP API ඇමතීම අවහිර කරයි.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'විසඳුම: ඔබේ මාධ්‍ය සේවාදායකය හෝ ප්‍රොක්සි අන්තය HTTPS හරහා සපයන්න, නැතහොත් Moon TV HTTP හරහා විශ්වාසනීය දේශීය ජාලවල පමණක් පූරණය කරන්න.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'වත්මන් ධාවන කාල සැකසීම්වලින් පැහැදිලි මිශ්‍ර-අන්තර්ගත වින්‍යාසයක් හඳුනාගත නොහැකි විය.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS පිරික්සුම් ලැයිස්තුව';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Access-Control-Allow-Origin හි බ්‍රවුසර මූලාරම්භයට ඉඩ දෙන්න.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Access-Control-Allow-Headers හි Authorization, X-Emby-Authorization සහ X-Emby-Token ඇතුළත් කරන්න.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• ප්‍රවාහ සහ ගමන් හැසිරීම සඳහා Content-Range සහ Accept-Ranges හෙළිදරව් කරන්න.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS preflight ඉල්ලීම්වලට 204 ලබා දෙන්න.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'උදාහරණ ශීර්ෂ කැබැල්ල (nginx-විලාසය)';

  @override
  String get note => 'සටහන';

  @override
  String get webDiagnosticsNonWebNote =>
      'මෙම දෝෂ නිර්ණ මාර්ගය වෙබ් නිර්මාණ සඳහා අදහස් කර ඇත. ඔබ මෙය වෙනත් වේදිකාවක දකින්නේ නම්, මෙම පරීක්ෂණ අදාළ නොවිය හැක.';

  @override
  String get backToServerSelect => 'සේවාදායක තේරීමට ආපසු';

  @override
  String get signOutAllUsers => 'සියලු පරිශීලකයන් නික්මන්න';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'මයික්‍රොෆෝන අවසරය ස්ථිරවම ප්‍රතික්ෂේප වී ඇත. එය පද්ධති සැකසීම්වල සබල කරන්න.';

  @override
  String get voiceSearchPermissionRequired =>
      'හඬ සෙවීම සඳහා මයික්‍රොෆෝන අවසරය අවශ්‍යයි.';

  @override
  String get voiceSearchNoMatch => 'එය හසු නොවීය. නැවත උත්සාහ කරන්න.';

  @override
  String get voiceSearchNoSpeechDetected => 'කථනයක් හඳුනාගත නොහැකි විය.';

  @override
  String get voiceSearchMicrophoneError => 'මයික්‍රොෆෝන දෝෂයකි.';

  @override
  String get voiceSearchNeedsInternet => 'හඬ සෙවීමට අන්තර්ජාලය අවශ්‍යයි.';

  @override
  String get voiceSearchServiceBusy =>
      'හඬ සේවාව කාර්යබහුලයි. නැවත උත්සාහ කරන්න.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'මයික්‍රොෆෝන අවසරය ස්ථිරවම ප්‍රතික්ෂේප වී ඇත.';

  @override
  String get microphonePermissionDenied =>
      'මයික්‍රොෆෝන අවසරය ප්‍රතික්ෂේප වී ඇත.';

  @override
  String get speechRecognitionUnavailable =>
      'මෙම උපාංගයේ කථන හඳුනාගැනීම නොමැත.';

  @override
  String get openIosRoutePicker => 'iOS මාර්ග තෝරකය විවෘත කරන්න';

  @override
  String get airPlayRoutePickerUnavailable =>
      'මෙම උපාංගයේ AirPlay මාර්ග තෝරකය නොමැත.';

  @override
  String get videos => 'වීඩියෝ';

  @override
  String get trailers => 'ට්‍රේලර්';

  @override
  String get programs => 'වැඩසටහන්';

  @override
  String get songs => 'ගීත';

  @override
  String get photoAlbums => 'ඡායාරූප ඇල්බම';

  @override
  String get photos => 'ඡායාරූප';

  @override
  String get people => 'පුද්ගලයන්';

  @override
  String get recentlyReleasedEpisodes => 'මෑතකදී නිකුත් වූ කථාංග';

  @override
  String get watchAgain => 'නැවත නරඹන්න';

  @override
  String get guestAppearances => 'අමුත්තන්ගේ පෙනී සිටීම්';

  @override
  String get appearancesSeerr => 'පෙනී සිටීම්';

  @override
  String get crewContributionsSeerr => 'කණ්ඩායම් දායකත්ව';

  @override
  String get watchWithGroup => 'කණ්ඩායම සමඟ නරඹන්න';

  @override
  String get errors => 'දෝෂ';

  @override
  String get warnings => 'අනතුරු ඇඟවීම්';

  @override
  String get disk => 'තැටිය';

  @override
  String get openInBrowser => 'බ්‍රවුසරයේ විවෘත කරන්න';

  @override
  String get embeddedBrowserNotAvailable =>
      'මෙම වේදිකාවේ කාවැද්දූ බ්‍රවුසරයක් නොමැත.';

  @override
  String get adminRestartServerConfirmation =>
      'ඔබට සේවාදායකය නැවත ඇරඹීමට අවශ්‍ය බව විශ්වාසද?';

  @override
  String get adminShutdownServerConfirmation =>
      'ඔබට සේවාදායකය වසා දැමීමට අවශ්‍ය බව විශ්වාසද? ඔබට එය අතින් නැවත ඇරඹීමට සිදුවේ.';

  @override
  String get internal => 'අභ්‍යන්තර';

  @override
  String get idle => 'නිෂ්ක්‍රීය';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'පරිශීලකයන් හමු නොවීය';

  @override
  String get adminNoUsersMatchSearch => 'ඔබේ සෙවීමට ගැළපෙන පරිශීලකයන් නැත';

  @override
  String get adminNoDevicesFound => 'උපාංග හමු නොවීය';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'වත්මන් පෙරහන්වලට ගැළපෙන උපාංග නැත';

  @override
  String get passwordSet => 'මුරපදය සකසා ඇත';

  @override
  String get noPasswordConfigured => 'මුරපදයක් වින්‍යාස කර නැත';

  @override
  String get remoteAccess => 'දුරස්ථ ප්‍රවේශය';

  @override
  String get localOnly => 'දේශීය පමණි';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'මාධ්‍ය විශ්ලේෂණ පූරණය කිරීමට අසමත් විය';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'සියලු මාධ්‍ය පුස්තකාල හරහා ඒකාබද්ධ විශ්ලේෂණ.';

  @override
  String get analyticsTopArtists => 'ප්‍රමුඛ කලාකරුවන්';

  @override
  String get analyticsTopAuthors => 'ප්‍රමුඛ කතුවරුන්';

  @override
  String get analyticsTopContributors => 'ප්‍රමුඛ දායකයන්';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'පුස්තකාල $count',
      one: 'පුස්තකාලය 1',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'මෙම තේරීම සඳහා සුචිගත මාධ්‍ය එකතුවක් තවම නොමැත.';

  @override
  String get analyticsLibraryDetails => 'පුස්තකාල විස්තර';

  @override
  String get analyticsLibraryBreakdown => 'පුස්තකාල විග්‍රහය';

  @override
  String get analyticsNoLibrariesAvailable => 'පුස්තකාල කිසිවක් නොමැත.';

  @override
  String get adminServerAdministrationTitle => 'සේවාදායක පරිපාලනය';

  @override
  String get adminServerPathData => 'දත්ත';

  @override
  String get adminServerPathImageCache => 'රූප හැඹිලිය';

  @override
  String get adminServerPathCache => 'හැඹිලිය';

  @override
  String get adminServerPathLogs => 'ලොග';

  @override
  String get adminServerPathMetadata => 'පාරදත්ත';

  @override
  String get adminServerPathTranscode => 'ට්‍රාන්ස්කෝඩ්';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'මෙම සේවාදායකය සේවාදායක මාර්ග කිසිවක් ලබා දුන්නේ නැත.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% භාවිත කර ඇත';
  }

  @override
  String get userActivity => 'පරිශීලක ක්‍රියාකාරකම්';

  @override
  String get systemEvents => 'පද්ධති සිදුවීම්';

  @override
  String get needsAttention => 'අවධානය අවශ්‍යයි';

  @override
  String get adminDrawerSectionServer => 'සේවාදායකය';

  @override
  String get adminDrawerSectionPlayback => 'වාදනය';

  @override
  String get adminDrawerSectionDevices => 'උපාංග';

  @override
  String get adminDrawerSectionAdvanced => 'උසස්';

  @override
  String get adminDrawerSectionPlugins => 'ප්ලගින';

  @override
  String get adminDrawerSectionLiveTv => 'සජීවී රූපවාහිනිය';

  @override
  String get homeVideos => 'නිවසේ වීඩියෝ';

  @override
  String get mixedContent => 'මිශ්‍ර අන්තර්ගතය';

  @override
  String get homeVideosAndPhotos => 'නිවසේ වීඩියෝ සහ ඡායාරූප';

  @override
  String get mixedMoviesAndShows => 'මිශ්‍ර චිත්‍රපට සහ වැඩසටහන්';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'පටිගත කිරීම් හමු නොවීය';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension සංරක්ෂිතය තුළ රූප පිටු හමු නොවීය.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'කාවැද්දූ විදැහුම්කරු අසාර්ථක විය ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB විදැහුම්කරු අසාර්ථක විය ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'කියවනය සඳහා දේශීය ගොනුව අස්ථානගතයි: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return '$uri වෙතින් පොත් දත්ත විවෘත කිරීමේදී HTTP $status';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'කියවිය හැකි පොත් අන්තයක් නොමැත';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'සහාය නොදක්වන කොමික් සංරක්ෂිත ආකෘතියකි: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'මෙම වේදිකාවේ CBR උපුටාගැනීමේ ප්ලගිනය නොමැත.';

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
      '.cbr සංරක්ෂිතය උපුටා ගැනීමට අසමත් විය.';

  @override
  String get cb7ExtractionUnavailable => 'මෙම වේදිකාවේ CB7 උපුටාගැනීම නොමැත.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'මෙම වේදිකාවේ CB7 උපුටාගැනීමේ ප්ලගිනය නොමැත.';

  @override
  String get closeGenrePanel => 'ප්‍රභේද පැනලය වසන්න';

  @override
  String get loadingShuffle => 'කලවම් කිරීම පූරණය වෙමින්...';

  @override
  String get libraryShuffleLabel => 'පුස්තකාල කලවම් කිරීම';

  @override
  String get randomShuffleLabel => 'අහඹු කලවම් කිරීම';

  @override
  String get genresShuffleLabel => 'ප්‍රභේද කලවම් කිරීම';

  @override
  String get autoHdrSwitching => 'ස්වයංක්‍රීය HDR මාරු කිරීම';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR වීඩියෝ ධාවනය සඳහා ස්වයංක්‍රීයව HDR සබල කර පිටවීමේදී සංදර්ශන ප්‍රකාරය ප්‍රතිසාධනය කරන්න.';

  @override
  String get whenFullscreen => 'පූර්ණ තිරයේදී';

  @override
  String get changeArtwork => 'කලා නිර්මාණය වෙනස් කරන්න';

  @override
  String get missing => 'අස්ථානගතයි';

  @override
  String get transcodingLimits => 'ට්‍රාන්ස්කෝඩිං සීමා';

  @override
  String get clearAllArtworkButton => 'සියලු කලා නිර්මාණ හිස් කරන්නද?';

  @override
  String get clearAllArtworkWarning =>
      'ඔබට බාගත කළ සියලු කලා නිර්මාණ හිස් කිරීමට අවශ්‍ය බව විශ්වාසද?';

  @override
  String get confirmClear => 'හිස් කිරීම තහවුරු කරන්න';

  @override
  String confirmClearMessage(String itemType) {
    return 'ඔබට මෙම $itemType හිස් කිරීමට අවශ්‍ය බව විශ්වාසද?';
  }

  @override
  String get uploadButton => 'උඩුගත කරන්නද?';

  @override
  String get resolutionLabel => 'විභේදනය: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'අතුරුමුහුණතේ භාෂාවෙන් පමණක් කලා නිර්මාණ පෙන්වන්න';

  @override
  String get confirmClearAll => 'සියල්ල හිස් කිරීම තහවුරු කරන්න';

  @override
  String get imageUploadSuccess => 'රූපය සාර්ථකව උඩුගත කරන ලදී!';

  @override
  String imageUploadFailed(String error) {
    return 'රූපය උඩුගත කිරීමට අසමත් විය: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'රූපය සැකසීමට අසමත් විය: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'රූපය මැකීමට අසමත් විය: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'සියලු කලා නිර්මාණ හිස් කිරීමට අසමත් විය: $error';
  }

  @override
  String get yes => 'ඔව්';

  @override
  String get posterCategory => 'පෝස්ටරය';

  @override
  String get backdropsCategory => 'පසුබිම්';

  @override
  String get bannerCategory => 'බැනරය';

  @override
  String get logoCategory => 'ලාංඡනය';

  @override
  String get thumbnailCategory => 'සිඟිති රූව';

  @override
  String get artCategory => 'කලාව';

  @override
  String get discArtCategory => 'තැටි කලාව';

  @override
  String get screenshotCategory => 'තිර රුව';

  @override
  String get boxCoverCategory => 'පෙට්ටි කවරය';

  @override
  String get boxRearCoverCategory => 'පෙට්ටියේ පිටුපස කවරය';

  @override
  String get menuArtCategory => 'මෙනු කලාව';

  @override
  String get confirmItemPoster => 'පෝස්ටරය';

  @override
  String get confirmItemBackdrop => 'පසුබිම';

  @override
  String get confirmItemBanner => 'බැනරය';

  @override
  String get confirmItemLogo => 'ලාංඡනය';

  @override
  String get confirmItemThumbnail => 'සිඟිති රූව';

  @override
  String get confirmItemArt => 'කලාව';

  @override
  String get confirmItemDiscArt => 'තැටි කලාව';

  @override
  String get confirmItemScreenshot => 'තිර රුව';

  @override
  String get confirmItemBoxCover => 'පෙට්ටි කවරය';

  @override
  String get confirmItemBoxRearCover => 'පෙට්ටියේ පිටුපස කවරය';

  @override
  String get confirmItemMenuArt => 'මෙනු කලාව';

  @override
  String get resolutionAll => 'සියල්ල';

  @override
  String get resolutionHigh => 'ඉහළ (1080p+)';

  @override
  String get resolutionMedium => 'මධ්‍යම (720p)';

  @override
  String get resolutionLow => 'අඩු (<720p)';

  @override
  String get sources => 'මූලාශ්‍ර';

  @override
  String get audiobookChapters => 'පරිච්ඡේද';

  @override
  String get audiobookBookmarks => 'පිටු සලකුණු';

  @override
  String get audiobookNotes => 'සටහන්';

  @override
  String get audiobookQueue => 'පෝලිම';

  @override
  String get audiobookTimeline => 'කාල රේඛාව';

  @override
  String get audiobookTimelineEmpty => 'කාල රේඛාව හිස්ය';

  @override
  String get audiobookFocusedTimeline => 'නාභිගත කාල රේඛාව';

  @override
  String get audiobookExportBookmarks => 'පිටු සලකුණු නිර්යාත කරන්න';

  @override
  String get audiobookExportNotes => 'සටහන් නිර්යාත කරන්න';

  @override
  String get audiobookExportAll => 'සියල්ල නිර්යාත කරන්න';

  @override
  String audiobookExportSuccess(String path) {
    return '$path වෙත නිර්යාත කරන ලදී';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'නිර්යාත කිරීම අසාර්ථක විය: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'ගී පද';

  @override
  String get audiobookAddBookmark => 'පිටු සලකුණක් එක් කරන්න';

  @override
  String get audiobookAddNote => 'සටහනක් එක් කරන්න';

  @override
  String get audiobookEditNote => 'සටහන සංස්කරණය කරන්න';

  @override
  String get audiobookNoteHint => 'මෙම මොහොත සඳහා සටහනක් ලියන්න';

  @override
  String get audiobookSleepTimer => 'නින්ද ටයිමරය';

  @override
  String get audiobookSleepOff => 'අක්‍රියයි';

  @override
  String get audiobookSleepEndOfChapter => 'පරිච්ඡේදය අවසානය';

  @override
  String get audiobookSleepCustom => 'අභිරුචි';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining ඉතිරියි';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'මිනි. $count',
      one: 'මිනි. 1',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'වාදන වේගය';

  @override
  String get audiobookRemainingTime => 'ඉතිරි';

  @override
  String get audiobookElapsedTime => 'ගත වූ';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'තත් $seconds ආපසු';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'තත් $seconds ඉදිරියට';
  }

  @override
  String get audiobookPreviousChapter => 'පෙර පරිච්ඡේදය';

  @override
  String get audiobookNextChapter => 'ඊළඟ පරිච්ඡේදය';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'පරිච්ඡේද $totalන් $current';
  }

  @override
  String get audiobookNoChapters => 'පරිච්ඡේද නැත';

  @override
  String get audiobookNoBookmarks => 'තවම පිටු සලකුණු නැත';

  @override
  String get audiobookNoNotes => 'තවම සටහන් නැත';

  @override
  String audiobookBookmarkAdded(String position) {
    return '$position හි පිටු සලකුණක් එක් කරන ලදී';
  }

  @override
  String get audiobookSpeedReset => '1.0x වෙත යළි පිහිටුවන්න';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'සුරකින්න';

  @override
  String get audiobookCancel => 'අවලංගු කරන්න';

  @override
  String get audiobookDelete => 'මකන්න';

  @override
  String get subtitlePreferences => 'උපසිරැසි මනාප';

  @override
  String get subtitlePreferencesDescription =>
      'උපසිරැසි ප්‍රකාර, පෙරනිමි භාෂා, පෙනුම සහ විදැහුම්කරණ විකල්ප වෙනස් කරන්න.';

  @override
  String get subtitleRendering => 'උපසිරැසි විදැහුම්කරණය';

  @override
  String get displayOptions => 'සංදර්ශන විකල්ප';

  @override
  String get releaseDateAscending => 'නිකුත් වූ දිනය (ආරෝහණ)';

  @override
  String get releaseDateDescending => 'නිකුත් වූ දිනය (අවරෝහණ)';

  @override
  String get groupContributions => 'දායකත්ව කාණ්ඩගත කරන්න';

  @override
  String get groupMultipleRoles => 'බහු භූමිකා කාණ්ඩගත කරන්න';

  @override
  String get libraryWriteAccessWarningTitle =>
      'පුස්තකාල ලිවීමේ ප්‍රවේශ අනතුරු ඇඟවීම';

  @override
  String get libraryWriteAccessHowToFix => 'මෙය නිවැරදි කරන ආකාරය:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. සේවාදායකයේ ඔබේ මාධ්‍ය පුස්තකාල ෆෝල්ඩර සඳහා Jellyfin සේවා පරිශීලකයාට (උදා. jellyfin හෝ Docker PUID/PGID) ලිවීමේ අවසර ලබා දෙන්න.\n\n2. නැතහොත්, ඔබේ Jellyfin උපකරණ පුවරුව -> පුස්තකාල වෙත ගොස්, මෙම පුස්තකාලය සංස්කරණය කර, කලා නිර්මාණ Jellyfin හි අභ්‍යන්තර දත්ත සමුදායේ ගබඩා කිරීමට \'Save artwork into media folders\' අබල කරන්න.';

  @override
  String get dismiss => 'නොසලකන්න';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'ඔබේ \'$libraryName\' පුස්තකාලය කලා නිර්මාණ කෙලින්ම මාධ්‍ය ෆෝල්ඩරවලට සුරැකීමට වින්‍යාස කර ඇත (\'Save artwork into media folders\' සබලයි). කෙසේ වෙතත්, Jellyfin ලිවීමේ ප්‍රවේශය පරීක්ෂා කර ඇති අතර මෙම නාමාවලියට ගොනු ලිවීමට අවසරයක් නැත:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Jellyfin කලා නිර්මාණය යාවත්කාලීන කිරීමට අසමත් වූ බව පෙනේ. ඔබේ පුස්තකාලය කලා නිර්මාණ කෙලින්ම මාධ්‍ය ෆෝල්ඩරවලට සුරැකීමට වින්‍යාස කර ඇත (\'Save artwork into media folders\' සබලයි). Jellyfin සේවාදායක ක්‍රියාවලියට ඔබේ මාධ්‍ය නාමාවලිවලට ගොනු ලිවීමට අවසරයක් නොමැති විට මෙම දෝෂය සාමාන්‍යයෙන් ඇතිවේ.';

  @override
  String get externalLists => 'බාහිර ලැයිස්තු';

  @override
  String get replay => 'නැවත වාදනය';

  @override
  String get fileInformation => 'ගොනු තොරතුරු';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'ප්‍රමාණය: $size  •  ආකෘතිය: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'සියලු ($count) ශ්‍රව්‍ය පථ පෙන්වන්න';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'සියලු ($count) උපසිරැසි පථ පෙන්වන්න';
  }

  @override
  String get checkingDirectPlay => 'සෘජු වාදන හැකියාව පරීක්ෂා කරමින්...';

  @override
  String get directPlayCapabilityLabel => 'සෘජු වාදන හැකියාව: ';

  @override
  String get forced => 'බලාත්මක';

  @override
  String get transcodeContainerNotSupported =>
      'බහාලුම් ආකෘතියට ධාවකය සහාය නොදක්වයි.';

  @override
  String get transcodeVideoCodecNotSupported => 'වීඩියෝ කෝඩෙක් සහාය නොදක්වයි.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'ශ්‍රව්‍ය කෝඩෙක් සහාය නොදක්වයි.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'උපසිරැසි ආකෘතියට සහාය නොදක්වයි (දැවීම අවශ්‍යයි).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'ශ්‍රව්‍ය පැතිකඩට සහාය නොදක්වයි.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'වීඩියෝ පැතිකඩට සහාය නොදක්වයි.';

  @override
  String get transcodeVideoLevelNotSupported => 'වීඩියෝ මට්ටමට සහාය නොදක්වයි.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'මෙම උපාංගය වීඩියෝ විභේදනයට සහාය නොදක්වයි.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'වීඩියෝ බිට් ගැඹුරට සහාය නොදක්වයි.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'වීඩියෝ රාමු අනුපාතයට සහාය නොදක්වයි.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'ගොනු බිට්රේට් ධාවක ප්‍රවාහ සීමාව ඉක්මවයි.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'වීඩියෝ බිට්රේට් ප්‍රවාහ සීමාව ඉක්මවයි.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'ශ්‍රව්‍ය බිට්රේට් ප්‍රවාහ සීමාව ඉක්මවයි.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'ශ්‍රව්‍ය නාලිකා ගණනට සහාය නොදක්වයි.';

  @override
  String get sortAlphabetical => 'අකාරාදී';

  @override
  String get sortReleaseAscending => 'නිකුත් වූ පිළිවෙළ (ආරෝහණ)';

  @override
  String get sortReleaseDescending => 'නිකුත් වූ පිළිවෙළ (අවරෝහණ)';

  @override
  String get sortCustomDragDrop => 'අභිරුචි (ඇදගෙන-දමන්න)';

  @override
  String get playlistSortOptions => 'ධාවන ලැයිස්තු වර්ග කිරීමේ විකල්ප';

  @override
  String get resetSort => 'වර්ග කිරීම යළි පිහිටුවන්න';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode නැවත නරඹන්න';
  }

  @override
  String get rewatchPlaylist => 'ධාවන ලැයිස්තුව නැවත නරඹන්න';

  @override
  String get noSubtitlesFound => 'උපසිරැසි හමු නොවීය.';

  @override
  String get adminControls => 'පරිපාලක පාලන';

  @override
  String get impellerRendering => 'විදැහුම්කරණ එන්ජිම (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller යනු සුමට සජීවීකරණ සහ අඩු ගැහීම් සඳහා Flutter හි නවීන GPU විදැහුම්කරුයි. සමහර TV පෙට්ටි සහ පැරණි GPU වල එය දෝෂ හෝ කළු වීඩියෝ ඇති කළ හැක; ඒවා දුටුවහොත් එය ක්‍රියාවිරහිත කරන්න. ස්වයංක්‍රීය මඟින් ඔබේ උපාංගයට හොඳම පෙරනිමිය තෝරයි. යෙදීමට Moon TV නැවත අරඹන්න.';

  @override
  String get impellerAuto => 'ස්වයංක්‍රීය';

  @override
  String get impellerOn => 'සක්‍රියයි';

  @override
  String get impellerOff => 'අක්‍රියයි';

  @override
  String get impellerRestartTitle => 'නැවත ඇරඹීම අවශ්‍යයි';

  @override
  String get impellerRestartMessage =>
      'විදැහුම්කරණ එන්ජිම වෙනස් කිරීමට Moon TV නැවත ඇරඹිය යුතුය. දැන් යෙදුම වසා, යෙදීමට එය නැවත විවෘත කරන්න.';

  @override
  String get impellerCloseNow => 'දැන් යෙදුම වසන්න';

  @override
  String get adminRefreshLibrary => 'පුස්තකාලය නැවුම් කරන්න';

  @override
  String get adminRefreshAllLibraries => 'සියලු පුස්තකාල නැවුම් කරන්න';

  @override
  String get adminRepoSortDateOldest => 'එක් කළ දිනය (පැරණිතම පළමුව)';

  @override
  String get adminRepoSortDateNewest => 'එක් කළ දිනය (නවතම පළමුව)';

  @override
  String get adminRepoSortNameAsc => 'අකාරාදී (A සිට Z)';

  @override
  String get adminRepoSortNameDesc => 'අකාරාදී (Z සිට A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'සේවාදායක විශ්ලේෂණ පූරණය වෙමින්... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'මූලාශ්‍රයට ගැළපෙන';

  @override
  String get imdbTop250Movies => 'IMDb හොඳම චිත්‍රපට 250';

  @override
  String get imdbTop250TvShows => 'IMDb හොඳම රූපවාහිනී වැඩසටහන් 250';

  @override
  String get imdbMostPopularMovies => 'IMDb වඩාත් ජනප්‍රිය චිත්‍රපට';

  @override
  String get imdbMostPopularTvShows => 'IMDb වඩාත් ජනප්‍රිය රූපවාහිනී වැඩසටහන්';

  @override
  String get imdbLowestRatedMovies => 'IMDb අඩුම ශ්‍රේණිගත චිත්‍රපට';

  @override
  String get imdbTopEnglishMovies => 'IMDb හොඳම ශ්‍රේණිගත ඉංග්‍රීසි චිත්‍රපට';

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
