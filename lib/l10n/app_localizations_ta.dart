// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'கணக்கு விருப்பங்கள்';

  @override
  String get interfaceLanguage => 'இடைமுக மொழி';

  @override
  String get systemLanguageDefault => 'சிஸ்டம் இயல்புநிலை';

  @override
  String get signIn => 'உள்நுழையவும்';

  @override
  String get empty => 'காலி';

  @override
  String connectingToServer(String serverName) {
    return '$serverName உடன் இணைக்கிறது';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'கடவுச்சொல்';

  @override
  String get username => 'பயனர் பெயர்';

  @override
  String get email => 'மின்னஞ்சல்';

  @override
  String get quickConnectInstruction =>
      'உங்கள் சர்வரின் இணைய டாஷ்போர்டில் இந்தக் குறியீட்டை உள்ளிடவும்:';

  @override
  String get waitingForAuthorization => 'அங்கீகாரத்திற்காக காத்திருக்கிறது...';

  @override
  String get back => 'பின்செல்';

  @override
  String get serverUnavailable => 'சேவையகம் கிடைக்கவில்லை';

  @override
  String get loginFailed => 'உள்நுழைவு தோல்வியடைந்தது';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect கிடைக்கவில்லை: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect கிடைக்கவில்லை ($status): $detail';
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
  String get whosWatching => 'யார் பார்க்கிறார்கள்?';

  @override
  String get addUser => 'பயனரைச் சேர்க்கவும்';

  @override
  String get selectServer => 'சேவையகத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV பதிப்பு $version';
  }

  @override
  String get savedServers => 'சேமிக்கப்பட்ட சேவையகங்கள்';

  @override
  String get discoveredServers => 'கண்டுபிடிக்கப்பட்ட சேவையகங்கள்';

  @override
  String get noneFound => 'எதுவும் கிடைக்கவில்லை';

  @override
  String get unableToConnectToServer => 'சேவையகத்துடன் இணைக்க முடியவில்லை';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'சேவையகத்தைச் சேர்க்கவும்';

  @override
  String get embyConnect => 'Emby இணைக்கவும்';

  @override
  String get removeServer => 'சேவையகத்தை அகற்று';

  @override
  String removeServerConfirmation(String serverName) {
    return 'உங்கள் சர்வர்களிலிருந்து \"$serverName\" ஐ அகற்றவா?';
  }

  @override
  String get cancel => 'ரத்து செய்';

  @override
  String get remove => 'அகற்று';

  @override
  String get connectToServer => 'சேவையகத்துடன் இணைக்கவும்';

  @override
  String get serverAddress => 'சேவையக முகவரி';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'இணைக்கவும்';

  @override
  String get secureStorageUnavailable => 'பாதுகாப்பான சேமிப்பு கிடைக்கவில்லை';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV உங்கள் கணினி கீரிங்கை அணுக முடியவில்லை. உள்நுழைவு தொடரலாம், ஆனால் கீரிங் திறக்கப்படும் வரை பாதுகாப்பான டோக்கன் சேமிப்பிடம் கிடைக்காமல் போகலாம்.';

  @override
  String get ok => 'சரி';

  @override
  String get settingsAppearanceTheme => 'பயன்பாட்டு தீம்';

  @override
  String get detailScreenStyle => 'விவரத் திரை பாணி';

  @override
  String get detailScreenStyleSubtitle =>
      'கிளாசிக் என்பது Moon TV இன் அசல் மையப்படுத்தப்பட்ட அமைப்பு. மாடர்ன் என்பது திரைக்கேற்ப மாறும் சினிமா பாணி அமைப்பு.';

  @override
  String get detailScreenStyleMoonfin => 'கிளாசிக்';

  @override
  String get detailScreenStyleModern => 'மாடர்ன்';

  @override
  String get expandedTabs => 'விரிவாக்கப்பட்ட தாவல்கள்';

  @override
  String get expandedTabsSubtitle =>
      'தாவல்களை உலாவும்போது அவற்றின் உள்ளடக்கத்தைத் தானாகக் காட்டும். ஒவ்வொரு தாவலையும் கைமுறையாகத் திறந்து மூட இதை அணைக்கவும்.';

  @override
  String get showTechnicalDetails => 'தொழில்நுட்ப விவரங்களைக் காட்டவா?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'பேனர் சுருக்கத்தில் கோடெக், தெளிவுத்திறன் மற்றும் ஸ்ட்ரீம் தகவலைக் காட்டும்';

  @override
  String get recommendationSystem => 'பரிந்துரை அமைப்பு';

  @override
  String get recommendationSystemSubtitle =>
      'Use the Moon TV Recommends local-library algorithm or the online TMDb\'s Similarity Metrics. Note: Online recommendations require Discover to be set up.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV பரிந்துரைகள்';

  @override
  String get recommendationSystemTmdb => 'TMDb ஒற்றுமை';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'பெற்றோர் மதிப்பீட்டு வரம்பைப் பயன்படுத்தவா?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'இலக்கு மீடியாவின் பெற்றோர் மதிப்பீட்டின்படி Moon TV பரிந்துரைகளை வரம்பிடும்';

  @override
  String get interfaceStyle => 'இடைமுக பாணி';

  @override
  String get interfaceStyleSubtitle =>
      'தானியங்கி உங்கள் சாதனத்திற்கு ஏற்ப அமையும். ஒரு தோற்றத்தைக் கட்டாயப்படுத்த Apple அல்லது Material ஐத் தேர்வுசெய்யவும்.';

  @override
  String get interfaceStyleAutomatic => 'தானியங்கி';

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
  String get glassQuality => 'கிளாஸ் தரம்';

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
      'தானியங்கி இந்தச் சாதனத்திற்கு ஏற்ற சிறந்த கிளாஸ் விளைவைத் தேர்வுசெய்யும். முழுமை உண்மையான மங்கலைக் கட்டாயப்படுத்தும்; குறைவு GPU ஆற்றலைச் சேமிக்கும் இலகுவான கிளாஸைப் பயன்படுத்தும்.';

  @override
  String get glassQualityAuto => 'தானியங்கி';

  @override
  String get glassQualityFull => 'முழுமை';

  @override
  String get glassQualityReduced => 'குறைவு';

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
      'பயன்பாட்டை மறுதொடக்கம் செய்யாமல் Moonfin மற்றும் Neon Pulse இடையே மாறவும்';

  @override
  String get customThemeTitle => 'தனிப்பயன் தீம்';

  @override
  String get customThemeSubtitle =>
      'தனிப்பயன் தீம்கள் Moon TV முழுவதும் காட்சிக் கூறுகளை மாற்றும். உங்கள் பாணிக்கு ஏற்ற ஒன்றைத் தேர்வுசெய்யவும்.';

  @override
  String get keyboardPreferSystemIme => 'சிஸ்டம் விசைப்பலகையை விரும்பு';

  @override
  String get keyboardPreferSystemImeDescription =>
      'உரை உள்ளீட்டிற்கு உங்கள் சாதனத்தின் உள்ளீட்டு முறையை இயல்பாகப் பயன்படுத்தும்';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'கிளாசிக்';

  @override
  String get themeMoonfinSubtitle => 'அசல் சுத்தமான இயல்புநிலை.';

  @override
  String get themeNeonPulse => 'நியான் பல்ஸ்';

  @override
  String get themeNeonPulseSubtitle =>
      'மெஜந்தா பளபளப்பு, சியான் உரை மற்றும் வலுவான குரோம் மாறுபாடு கொண்ட சின்த்வேவ் ஸ்டைலிங்';

  @override
  String get themeGlass => 'கிளாஸ்';

  @override
  String get themeGlassSubtitle =>
      'நகரும் சாய்வுப் பின்னணி, பனிபடர்ந்த மேற்பரப்புகள் மற்றும் Apple-நீல நிற தனித்துவத்துடன் கூடிய திரவ-கிளாஸ் பாணி';

  @override
  String get theme8BitHero => '8-பிட் ஹீரோ';

  @override
  String get theme8BitHeroSubtitle =>
      'தடிமனான வண்ணத்தட்டு, சதுரமான ஓரங்கள், கூர்மையான நிழல்கள் மற்றும் பிக்சல் எழுத்துருவுடன் கூடிய ரெட்ரோ பிக்சல்-கலை பாணி';

  @override
  String get embyConnectSignInSubtitle =>
      'உங்கள் Emby Connect கணக்கில் உள்நுழையவும்';

  @override
  String get emailOrUsername => 'மின்னஞ்சல் அல்லது பயனர் பெயர்';

  @override
  String get selectAServer => 'ஒரு சேவையகத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get tryAgain => 'மீண்டும் முயற்சிக்கவும்';

  @override
  String get noLinkedServers =>
      'இந்த Emby Connect கணக்குடன் எந்த சேவையகமும் இணைக்கப்படவில்லை';

  @override
  String get invalidEmbyConnectCredentials => 'தவறான Emby இணைப்புச் சான்றுகள்';

  @override
  String get invalidEmbyConnectLogin =>
      'தவறான Emby Connect பயனர்பெயர் அல்லது கடவுச்சொல்';

  @override
  String get embyConnectExchangeNotSupported =>
      'சேவையகம் Emby இணைப்பு பரிமாற்றத்தை ஆதரிக்காது';

  @override
  String get embyConnectNetworkError =>
      'Emby இணைப்பு அல்லது தேர்ந்தெடுக்கப்பட்ட சேவையகத்தைத் தொடர்பு கொள்ளும்போது நெட்வொர்க் பிழை';

  @override
  String get loadingLinkedServers => 'இணைக்கப்பட்ட சேவையகங்களை ஏற்றுகிறது...';

  @override
  String get connectingToServerEllipsis => 'சேவையகத்துடன் இணைக்கிறது...';

  @override
  String get noReachableAddress => 'அணுகக்கூடிய முகவரி எதுவும் வழங்கப்படவில்லை';

  @override
  String get invalidServerExchangeResponse =>
      'சர்வர் எக்ஸ்சேஞ்ச் எண்ட்பாயிண்டிலிருந்து தவறான பதில்';

  @override
  String unableToConnectTo(String target) {
    return '$target உடன் இணைக்க முடியவில்லை';
  }

  @override
  String get exitApp => 'Moon TV இலிருந்து வெளியேறவா?';

  @override
  String get exitAppConfirmation => 'நிச்சயமாக வெளியேற விரும்புகிறீர்களா?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'வெளியேறு';

  @override
  String get gameMenu => 'மெனு';

  @override
  String get gamePaused => 'இடைநிறுத்தப்பட்டது';

  @override
  String get gameSaveState => 'நிலையைச் சேமி';

  @override
  String get games => 'விளையாட்டுகள்';

  @override
  String get gameLoadState => 'நிலையை ஏற்று';

  @override
  String get gameFastForward => 'வேகமாக முன்னோக்கி';

  @override
  String get gameEmulatorSettings => 'எமுலேட்டர் அமைப்புகள்';

  @override
  String get gameNoCoreOptions =>
      'இந்தக் கோரில் மாற்றக்கூடிய விருப்பங்கள் எதுவும் இல்லை.';

  @override
  String get gameHoldToOpenMenu => 'மெனுவைத் திறக்க அழுத்திப் பிடிக்கவும்';

  @override
  String get gamePlaybackUnsupported =>
      'இந்தச் சாதனத்தில் விளையாட்டுகளை விளையாட இன்னும் ஆதரவு இல்லை.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'முகப்பு வரிசைகளை ஏற்ற முடியவில்லை';

  @override
  String get noHomeRowsHint =>
      'செயலில் உள்ள வீட்டுப் பிரிவுகளைப் புதுப்பிக்க அல்லது குறைக்க முயற்சிக்கவும்.';

  @override
  String get retryHomeRows => 'முகப்பு வரிசைகளை மீண்டும் முயற்சிக்கவும்';

  @override
  String get guide => 'வழிகாட்டி';

  @override
  String get recordings => 'பதிவுகள்';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'அட்டவணை';

  @override
  String get noItemsFound => 'பொருட்கள் எதுவும் கிடைக்கவில்லை';

  @override
  String get home => 'முகப்பு';

  @override
  String get browseAll => 'அனைத்தையும் உலாவவும்';

  @override
  String get genres => 'வகைகள்';

  @override
  String get collectionPlaceholder => 'சேகரிப்பு உருப்படிகள் இங்கே தோன்றும்';

  @override
  String get browseByLetter => 'கடிதம் மூலம் உலாவவும்';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'அகரவரிசையில் உலாவுதல் இங்கே தோன்றும்';

  @override
  String get suggestions => 'பரிந்துரைகள்';

  @override
  String get suggestionsPlaceholder =>
      'பரிந்துரைக்கப்பட்ட உருப்படிகள் இங்கே தோன்றும்';

  @override
  String get failedToLoadLibraries => 'நூலகங்களை ஏற்றுவதில் தோல்வி';

  @override
  String get noLibrariesFound => 'நூலகங்கள் இல்லை';

  @override
  String get library => 'நூலகம்';

  @override
  String get displaySettings => 'காட்சி அமைப்புகள்';

  @override
  String get allGenres => 'அனைத்து வகைகள்';

  @override
  String get noGenresFound => 'வகைகள் எதுவும் இல்லை';

  @override
  String failedToLoadFolderError(String error) {
    return 'கோப்புறையை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get thisFolderIsEmpty => 'இந்தக் கோப்புறை காலியாக உள்ளது';

  @override
  String itemCountLabel(int count) {
    return '$count உருப்படிகள்';
  }

  @override
  String get failedToLoadFavorites => 'பிடித்தவைகளை ஏற்ற முடியவில்லை';

  @override
  String get retry => 'மீண்டும் முயற்சிக்கவும்';

  @override
  String get noFavoritesYet => 'இன்னும் பிடித்தவை இல்லை';

  @override
  String get favorites => 'பிடித்தவை';

  @override
  String totalCountItems(int count) {
    return '$count உருப்படிகள்';
  }

  @override
  String get continuing => 'தொடர்கிறது';

  @override
  String get ended => 'முடிந்தது';

  @override
  String get sortAndFilter => 'வரிசைப்படுத்தி வடிகட்டவும்';

  @override
  String get sortBy => 'வரிசைப்படுத்து';

  @override
  String get display => 'காட்சி';

  @override
  String get small => 'சிறியது';

  @override
  String get medium => 'நடுத்தர';

  @override
  String get large => 'பெரியது';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — வகைகள்';
  }

  @override
  String get views => 'காட்சிகள்';

  @override
  String get albums => 'ஆல்பங்கள்';

  @override
  String get albumArtists => 'ஆல்பம் கலைஞர்கள்';

  @override
  String get artists => 'கலைஞர்கள்';

  @override
  String get bookmarks => 'புக்மார்க்குகள்';

  @override
  String get noSavedBookmarks =>
      'இந்தத் தலைப்புக்கான புக்மார்க்குகள் இதுவரை சேமிக்கப்படவில்லை.';

  @override
  String get openBook => 'புத்தகத்தைத் திற';

  @override
  String get chapter => 'அத்தியாயம்';

  @override
  String get page => 'பக்கம்';

  @override
  String get bookmark => 'புக்மார்க்';

  @override
  String get justNow => 'இப்போதுதான்';

  @override
  String minutesAgo(int count) {
    return '$count நிமி முன்';
  }

  @override
  String hoursAgo(int count) {
    return '$count மணி முன்';
  }

  @override
  String daysAgo(int count) {
    return '$count நாள் முன்';
  }

  @override
  String get discoverySubjects => 'கண்டுபிடிப்பு பாடங்கள்';

  @override
  String get pickDiscoverySubjects =>
      'டிஸ்கவரில் காட்ட வேண்டிய சப்ஜெக்ட் ஃபீட்களைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get apply => 'பயன்படுத்து';

  @override
  String get openLink => 'இணைப்பைத் திற';

  @override
  String get scanWithYourPhone => 'உங்கள் தொலைபேசி மூலம் ஸ்கேன் செய்யவும்';

  @override
  String get audiobookGenres => 'ஆடியோபுக் வகைகள்';

  @override
  String get pickAudiobookGenres =>
      'ஆடியோபுக் டிஸ்கவரில் எந்த வகைகளைக் காட்ட வேண்டும் என்பதைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get discoverAudiobooks => 'ஆடியோ புத்தகங்களைக் கண்டறியுங்கள்';

  @override
  String get librivoxDescription =>
      'LibriVox இலிருந்து பிரபலமான பொது டொமைன் தலைப்புகள்.';

  @override
  String titlesCount(int count) {
    return '$count தலைப்புகள்';
  }

  @override
  String get scrollLeft => 'இடதுபுறமாக உருட்டவும்';

  @override
  String get scrollRight => 'வலதுபுறமாக உருட்டவும்';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'இந்த வகையை இப்போது ஏற்ற முடியவில்லை.';

  @override
  String get continueReading => 'தொடர்ந்து படிக்கவும்';

  @override
  String get savedHighlights => 'சேமிக்கப்பட்ட சிறப்பம்சங்கள்';

  @override
  String get continueListening => 'தொடர்ந்து கேளுங்கள்';

  @override
  String get listen => 'கேளுங்கள்';

  @override
  String get resume => 'தொடர்க';

  @override
  String get failedToLoadLibrary => 'நூலகத்தை ஏற்றுவதில் தோல்வி';

  @override
  String get popularNow => 'இப்போது பிரபலமானது';

  @override
  String get savedForLater => 'பின்னர் சேமிக்கப்பட்டது';

  @override
  String get topListens => 'அதிகம் கேட்பவர்கள்';

  @override
  String get unreadDiscoveries => 'படிக்காத கண்டுபிடிப்புகள்';

  @override
  String get pickUpAgain => 'மீண்டும் எடுக்கவும்';

  @override
  String get bookHighlightsDescription =>
      'சிறப்பம்சங்கள், பிடித்தவை அல்லது வாசிப்பு முன்னேற்றம் கொண்ட உங்கள் புத்தகங்கள்.';

  @override
  String get handPickedFromLibrary =>
      'உங்கள் நூலகத்திலிருந்து தேர்ந்தெடுக்கப்பட்டது.';

  @override
  String get handPickedFromListeningQueue =>
      'நீங்கள் கேட்கும் வரிசையில் இருந்து தேர்ந்தெடுக்கப்பட்டது.';

  @override
  String get booksWithHighlights =>
      'சிறப்பம்சங்கள், பிடித்தவை அல்லது வாசிப்பு முன்னேற்றம் கொண்ட புத்தகங்கள்.';

  @override
  String get jumpBackNarration =>
      'உங்கள் இடத்தை வேட்டையாடாமல் மீண்டும் கதைக்கு செல்லுங்கள்.';

  @override
  String get unreadBooksReady =>
      'அடுத்த அமைதியான நேரத்தில் படிக்காத புத்தகங்கள் தயார்.';

  @override
  String get quickAccessFavorites =>
      'நீங்கள் தொடர்ந்து வரும் புத்தகங்களுக்கு விரைவான அணுகல்.';

  @override
  String get searchAudiobooks => 'ஆடியோ புத்தகங்களைத் தேடுங்கள்';

  @override
  String get searchYourLibrary => 'உங்கள் நூலகத்தில் தேடவும்';

  @override
  String get pickUpStory => 'நீங்கள் விட்ட கதையை எடுங்கள்';

  @override
  String get savedPlacesChapters =>
      'நீங்கள் சேமித்த இடங்கள் மற்றும் முடிக்கப்படாத அத்தியாயங்கள்';

  @override
  String authorsCount(int count) {
    return '$count ஆசிரியர்கள்';
  }

  @override
  String genresCount(int count) {
    return '$count வகைகள்';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% முடிந்தது';
  }

  @override
  String get readyWhenYouAre => 'நீங்கள் இருக்கும் போது தயார்';

  @override
  String get details => 'விவரங்கள்';

  @override
  String get listeningRoom => 'கேட்கும் அறை';

  @override
  String get bookmarksAndProgress => 'புக்மார்க்குகள் & முன்னேற்றம்';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'வாசிப்பை முதன்மைப்படுத்தி உலாவ $count தலைப்புகள் வரிசைப்படுத்தப்பட்டுள்ளன.';
  }

  @override
  String get titles => 'தலைப்புகள்';

  @override
  String get allTitles => 'அனைத்து தலைப்புகள்';

  @override
  String get authors => 'ஆசிரியர்கள்';

  @override
  String get browseByAuthor => 'ஆசிரியர் மூலம் உலாவவும்';

  @override
  String get browseByGenre => 'வகையின்படி உலாவவும்';

  @override
  String get discover => 'கண்டறியவும்';

  @override
  String get trendingTitlesOpenLibrary =>
      'Open Library இலிருந்து பாடத்தின் அடிப்படையில் பிரபலமான தலைப்புகள்.';

  @override
  String get noBookmarkedItems =>
      'இதுவரை புக்மார்க் செய்யப்பட்ட உருப்படிகள் எதுவும் இல்லை';

  @override
  String get nothingMatchesSection =>
      'இந்தப் பகுதிக்கு இன்னும் எதுவும் பொருந்தவில்லை. மற்றொரு தாவலை முயற்சிக்கவும் அல்லது நூலக ஒத்திசைவு முடிந்ததும் திரும்பி வரவும்.';

  @override
  String noLabelFound(String label) {
    return '$label எதுவும் இல்லை';
  }

  @override
  String get folder => 'கோப்புறை';

  @override
  String get filters => 'வடிப்பான்கள்';

  @override
  String get readingStatus => 'படிக்கும் நிலை';

  @override
  String get playedStatus => 'விளையாடிய நிலை';

  @override
  String get readStatus => 'படிக்கவும்';

  @override
  String get watched => 'பார்த்தவை';

  @override
  String get unwatched => 'பார்க்காதவை';

  @override
  String get seriesStatus => 'தொடர் நிலை';

  @override
  String get allLibraries => 'அனைத்து நூலகங்கள்';

  @override
  String get books => 'புத்தகங்கள்';

  @override
  String get latestBooks => 'சமீபத்திய புத்தகங்கள்';

  @override
  String get latestAudiobooks => 'சமீபத்திய ஆடியோ புத்தகங்கள்';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count புத்தகங்கள்',
      one: '1 புத்தகம்',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'புத்தகம்';

  @override
  String get bookFormatAudiobook => 'ஆடியோ புத்தகம்';

  @override
  String bookPercentRead(int percent) {
    return '$percent% படித்தது';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time மீதம்';
  }

  @override
  String get bookHeroRead => 'படிக்க';

  @override
  String get bookHeroListen => 'கேட்க';

  @override
  String get author => 'ஆசிரியர்';

  @override
  String get unknownAuthor => 'அறியப்படாத ஆசிரியர்';

  @override
  String get uncategorized => 'வகைப்படுத்தப்படாத';

  @override
  String get overview => 'கண்ணோட்டம்';

  @override
  String get noLibrivoxDescription =>
      'இந்த தலைப்புக்கு இதுவரை LibriVox மூலம் எந்த விளக்கமும் வழங்கப்படவில்லை.';

  @override
  String get readers => 'வாசகர்கள்';

  @override
  String get openLinks => 'இணைப்புகளைத் திற';

  @override
  String get librivoxPage => 'LibriVox பக்கம்';

  @override
  String get internetArchive => 'இணைய காப்பகம்';

  @override
  String get rssFeed => 'ஆர்எஸ்எஸ் ஊட்டம்';

  @override
  String get downloadZip => 'ஜிப்பைப் பதிவிறக்கவும்';

  @override
  String sectionCountLabel(int count) {
    return '$count பிரிவுகள்';
  }

  @override
  String get noOpenLibraryOverview =>
      'இந்த தலைப்புக்கான மேலோட்டம் Open Library இலிருந்து இன்னும் கிடைக்கவில்லை.';

  @override
  String get subjects => 'பாடங்கள்';

  @override
  String get all => 'அனைத்து';

  @override
  String booksCount(int count) {
    return '$count புத்தகங்கள்';
  }

  @override
  String get couldNotLoadSubject => 'இந்த தலைப்பை இப்போது ஏற்ற முடியவில்லை.';

  @override
  String get audiobookDetails => 'ஆடியோ புத்தக விவரங்கள்';

  @override
  String authorsCountTitle(int count) {
    return '$count ஆசிரியர்கள்';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஆடியோ புத்தகங்கள்',
      one: '1 ஆடியோ புத்தகம்',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'ட்ராக் பட்டியல்';

  @override
  String get itemListPlaceholder => 'உருப்படி பட்டியல் இங்கே தோன்றும்';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'நீக்கு';

  @override
  String get save => 'சேமி';

  @override
  String get moreLikeThis => 'இது போன்ற மேலும்';

  @override
  String get castAndCrew => 'நடிகர்கள் & குழுவினர்';

  @override
  String get collection => 'சேகரிப்பு';

  @override
  String get episodes => 'அத்தியாயங்கள்';

  @override
  String get seasons => 'சீசன்கள்';

  @override
  String get chapters => 'அத்தியாயங்கள்';

  @override
  String get features => 'அம்சங்கள்';

  @override
  String get movies => 'திரைப்படங்கள்';

  @override
  String get musicVideos => 'இசை வீடியோக்கள்';

  @override
  String get series => 'தொடர்கள்';

  @override
  String get other => 'மற்றவை';

  @override
  String get discography => 'டிஸ்கோகிராபி';

  @override
  String get similarArtists => 'ஒத்த கலைஞர்கள்';

  @override
  String get tableOfContents => 'பொருளடக்கம்';

  @override
  String get tracklist => 'ட்ராக்லிஸ்ட்';

  @override
  String discNumber(int number) {
    return 'வட்டு $number';
  }

  @override
  String get biography => 'சுயசரிதை';

  @override
  String get authorDetails => 'ஆசிரியர் விவரங்கள்';

  @override
  String get noOverviewAvailable =>
      'இந்த தலைப்புக்கான மேலோட்டம் இன்னும் கிடைக்கவில்லை.';

  @override
  String get noBiographyAvailable =>
      'இந்த ஆசிரியரின் சுயசரிதை எதுவும் கிடைக்கவில்லை.';

  @override
  String get noBooksFound =>
      'இந்த ஆசிரியருக்கு புத்தகங்கள் எதுவும் கிடைக்கவில்லை.';

  @override
  String get unableToLoadAuthorDetails =>
      'இப்போது ஆசிரியர் விவரங்களை ஏற்ற முடியவில்லை.';

  @override
  String firstPublished(int year) {
    return 'முதல் வெளியீடு $year';
  }

  @override
  String published(int year) {
    return 'வெளியீடு $year';
  }

  @override
  String get publicationDateUnknown => 'வெளியீட்டு தேதி தெரியவில்லை';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count சீசன்கள்',
      one: '1 சீசன்',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return '$time க்கு முடியும்';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'உருப்படிகள்';

  @override
  String get extras => 'கூடுதல் அம்சங்கள்';

  @override
  String get behindTheScenes => 'திரைக்குப் பின்னால்';

  @override
  String get deletedScenes => 'நீக்கப்பட்ட காட்சிகள்';

  @override
  String get featurettes => 'சிறப்புத் தொகுப்புகள்';

  @override
  String get interviews => 'நேர்காணல்கள்';

  @override
  String get scenes => 'காட்சிகள்';

  @override
  String get shorts => 'குறும்படங்கள்';

  @override
  String timeRemaining(String time) {
    return '$time மீதம்';
  }

  @override
  String endsIn(String time) {
    return '$time இல் முடியும்';
  }

  @override
  String get view => 'காண்க';

  @override
  String get resumeReading => 'மீண்டும் படிக்கவும்';

  @override
  String get read => 'படிக்கவும்';

  @override
  String resumeFrom(String position) {
    return '$position இலிருந்து தொடரவும்';
  }

  @override
  String get startOver => 'மீண்டும் தொடங்குங்கள்';

  @override
  String get restart => 'மறுதொடக்கம்';

  @override
  String get readOffline => 'ஆஃப்லைனில் படிக்கவும்';

  @override
  String get playOffline => 'ஆஃப்லைனில் விளையாடு';

  @override
  String get audio => 'ஆடியோ';

  @override
  String get subtitles => 'வசன வரிகள்';

  @override
  String get version => 'பதிப்பு';

  @override
  String get cast => 'அலைபரப்பு';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'டிரெய்லர்';

  @override
  String get finished => 'முடிந்தது';

  @override
  String get unread => 'படிக்காதது';

  @override
  String get favorited => 'பிடித்தது';

  @override
  String get favorite => 'பிடித்தது';

  @override
  String get playlist => 'பிளேலிஸ்ட்';

  @override
  String get downloaded => 'பதிவிறக்கம் செய்யப்பட்டது';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'அனைத்தையும் பதிவிறக்கவும்';

  @override
  String get download => 'பதிவிறக்கவும்';

  @override
  String get deleteDownloaded => 'பதிவிறக்கியதை நீக்கு';

  @override
  String get goToSeries => 'தொடருக்குச் செல்லவும்';

  @override
  String get editMetadata => 'மெட்டாடேட்டாவைத் திருத்தவும்';

  @override
  String get less => 'குறைவாக';

  @override
  String get more => 'மேலும்';

  @override
  String get deleteItem => 'உருப்படியை நீக்கு';

  @override
  String get deletePlaylist => 'பிளேலிஸ்ட்டை நீக்கு';

  @override
  String get deletePlaylistMessage =>
      'இந்த பிளேலிஸ்ட்டை சர்வரில் இருந்து நீக்கவா?';

  @override
  String get deleteItemMessage => 'சேவையகத்திலிருந்து இந்த உருப்படியை நீக்கவா?';

  @override
  String get failedToDeletePlaylist => 'பிளேலிஸ்ட்டை நீக்க முடியவில்லை';

  @override
  String get failedToDeleteItem => 'உருப்படியை நீக்க முடியவில்லை';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'பிளேலிஸ்ட்டை மறுபெயரிடவும்';

  @override
  String get playlistName => 'பிளேலிஸ்ட் பெயர்';

  @override
  String get deleteDownloadedAlbum => 'பதிவிறக்கம் செய்யப்பட்ட ஆல்பத்தை நீக்கு';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '\"$title\" க்காகப் பதிவிறக்கிய தடங்களை நீக்கவா?';
  }

  @override
  String get downloadedTracksDeleted =>
      'பதிவிறக்கம் செய்யப்பட்ட தடங்கள் நீக்கப்பட்டன';

  @override
  String get downloadedTracksDeleteFailed =>
      'பதிவிறக்கம் செய்யப்பட்ட சில டிராக்குகளை நீக்க முடியவில்லை';

  @override
  String get noTracksLoaded => 'தடங்கள் ஏற்றப்படவில்லை';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel எதுவும் ஏற்றப்படவில்லை';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title பதிவிறக்குகிறது ($count உருப்படிகள்)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'சர்வரிலிருந்து \"$name\" ஐ நிச்சயமாக நீக்க வேண்டுமா? இந்தச் செயலைத் திரும்பப் பெற முடியாது.';
  }

  @override
  String get itemDeleted => 'உருப்படி நீக்கப்பட்டது';

  @override
  String get noPlayableTrailerFound => 'இயக்கக்கூடிய டிரெய்லர் எதுவும் இல்லை.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'ஆதரிக்கப்படாத புத்தக வடிவம்: .$extension';
  }

  @override
  String get audioTrack => 'ஆடியோ டிராக்';

  @override
  String get subtitleTrack => 'வசன வரி';

  @override
  String get none => 'எதுவுமில்லை';

  @override
  String get downloadSubtitlesLabel => 'வசனங்களைப் பதிவிறக்கவும்...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'OpenSubtitles செருகுநிரலைப் பயன்படுத்தி தேடவும்';

  @override
  String get downloadSubtitles => 'வசனங்களைப் பதிவிறக்கவும்';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'தேர்ந்தெடுக்கப்பட்ட வசனம் தவறானது.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'வசன வரிகள் பதிவிறக்கப்பட்டு தேர்ந்தெடுக்கப்பட்டன: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'வசனம் பதிவிறக்கப்பட்டது. Jellyfin உருப்படியைப் புதுப்பிக்கும் போது தோன்றுவதற்கு சிறிது நேரம் ஆகலாம்.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language க்கான தொலைநிலை வசன வரிகள் எதுவும் இல்லை.';
  }

  @override
  String get selectVersion => 'பதிப்பைத் தேர்ந்தெடுக்கவும்';

  @override
  String versionNumber(int number) {
    return 'பதிப்பு $number';
  }

  @override
  String get downloadAllQuality => 'அனைத்தையும் பதிவிறக்கவும் - தரம்';

  @override
  String get downloadQuality => 'தரவிறக்கம்';

  @override
  String get originalFileNoReencoding => 'அசல் கோப்பு, மறு-குறியீடு இல்லை';

  @override
  String get originalFilesNoReencoding => 'அசல் கோப்புகள், மறு-குறியீடு இல்லை';

  @override
  String get noEpisodesLoaded => 'எபிசோடுகள் ஏற்றப்படவில்லை';

  @override
  String downloadingItem(String name, String quality) {
    return '$name பதிவிறக்குகிறது ($quality)...';
  }

  @override
  String get deleteDownloadedFiles =>
      'பதிவிறக்கம் செய்யப்பட்ட கோப்புகளை நீக்கவும்';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabel க்கான உள்ளூர் கோப்புகளை நீக்கவா?\n\nஇது சேமிப்பிட இடத்தைக் காலி செய்யும். பின்னர் மீண்டும் பதிவிறக்கலாம்.';
  }

  @override
  String get downloadedFilesDeleted =>
      'பதிவிறக்கம் செய்யப்பட்ட கோப்புகள் நீக்கப்பட்டன';

  @override
  String get failedToDeleteFiles => 'கோப்புகளை நீக்க முடியவில்லை';

  @override
  String get deleteFiles => 'கோப்புகளை நீக்கு';

  @override
  String get director => 'இயக்குனர்';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'இயக்குநர்கள்';

  @override
  String get writer => 'எழுத்தாளர்';

  @override
  String get writers => 'திரைக்கதை ஆசிரியர்கள்';

  @override
  String get studio => 'ஸ்டுடியோ';

  @override
  String studioMoreCount(int count) {
    return '+$count மேலும்';
  }

  @override
  String totalEpisodes(int count) {
    return '$count அத்தியாயங்கள்';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'அத்தியாயம் $number';
  }

  @override
  String chapterNumber(int number) {
    return 'அத்தியாயம் $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count தடங்கள்',
      one: '1 தடம்',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count அத்தியாயங்கள்',
      one: '1 அத்தியாயம்',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'பிறப்பு $date';
  }

  @override
  String died(String date) {
    return 'இறப்பு $date';
  }

  @override
  String age(int age) {
    return 'வயது $age';
  }

  @override
  String get showLess => 'குறைவாகக் காட்டு';

  @override
  String get readMore => 'மேலும் படிக்க';

  @override
  String get shuffle => 'ஷஃபிள்';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'எல்லா இசையையும் கலைத்து இயக்கு';

  @override
  String get carSignInPrompt => 'உங்கள் ஃபோனில் Moon TV இல் உள்நுழையவும்';

  @override
  String get carServerUnreachable => 'உங்கள் சர்வரை அணுக முடியவில்லை';

  @override
  String downloadsCount(int count) {
    return '$count பதிவிறக்கங்கள்';
  }

  @override
  String get perfectMatch => 'சரியான போட்டி';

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
  String get mono => 'மோனோ';

  @override
  String get stereo => 'ஸ்டீரியோ';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'தொலைநிலை வசன வரி $action செய்ய இந்தப் பயனருக்கு Jellyfin வசன வரி மேலாண்மை அனுமதி தேவை.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'வசன வரி $action செய்ய முடியவில்லை: இந்தத் தலைப்பு கிடைக்கவில்லை.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'தொலைநிலை வசன வரி $action தோல்வியடைந்தது: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'இப்போது வசன வரி $action செய்ய முடியவில்லை. சிறிது நேரத்தில் மீண்டும் முயற்சிக்கவும்.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'தொலைநிலை வசன வரிகளை $action செய்ய முடியவில்லை.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '\"$name\" க்காகப் பதிவிறக்கிய எல்லா அத்தியாயங்களும்';
  }

  @override
  String get deleteSeasonFiles =>
      'இந்த சீசனில் பதிவிறக்கம் செய்யப்பட்ட அனைத்து அத்தியாயங்களும்';

  @override
  String get stillWatching => 'இன்னும் பார்க்கிறதா?';

  @override
  String get unableToLoadTrailerStream =>
      'டிரெய்லர் ஸ்ட்ரீமை ஏற்ற முடியவில்லை.';

  @override
  String get trailerTimedOut => 'டிரெய்லர் ஏற்றும் போது நேரம் முடிந்தது.';

  @override
  String get playbackFailedForTrailer => 'இந்த டிரெய்லரை இயக்க முடியவில்லை.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'ஆஃப்லைன் பிளேபேக்கின் போது அனுப்புதல் கிடைக்காது.';

  @override
  String castActionFailed(String label, String error) {
    return '$label செயல் தோல்வியடைந்தது: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'காஸ்ட் ஒலி அளவை அமைக்க முடியவில்லை: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label கட்டுப்பாடுகள்';
  }

  @override
  String get deviceVolume => 'சாதனத்தின் அளவு';

  @override
  String get unavailable => 'கிடைக்கவில்லை';

  @override
  String get syncPosition => 'ஒத்திசைவு நிலை';

  @override
  String stopCast(String label) {
    return '$label ஐ நிறுத்து';
  }

  @override
  String get queueIsEmpty => 'வரிசை காலியாக உள்ளது';

  @override
  String trackNumber(int number) {
    return 'தடம் $number';
  }

  @override
  String get remotePlayback => 'ரிமோட் பிளேபேக்';

  @override
  String get castingToGoogleCast => 'Google Castக்கு அனுப்புதல்';

  @override
  String get castingViaAirPlay => 'AirPlay வழியாக அனுப்புதல்';

  @override
  String get castingViaDlna => 'DLNA வழியாக அனுப்புதல்';

  @override
  String secondsCount(int seconds) {
    return '$seconds வினாடிகள்';
  }

  @override
  String get longPressToUnlock => 'திறக்க நீண்ட நேரம் அழுத்தவும்';

  @override
  String get off => 'ஆஃப்';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'ஆட்டோ';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'பிட்ரேட் ஓவர்ரைடு';

  @override
  String get audioDelay => 'ஆடியோ தாமதம்';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'வசனம் தாமதம்';

  @override
  String get reset => 'மீட்டமை';

  @override
  String get playbackInformation => 'பின்னணி தகவல்';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'பின்னணி';

  @override
  String get playMethod => 'விளையாடும் முறை';

  @override
  String get directPlay => 'நேரடி விளையாட்டு';

  @override
  String get transcoding => 'டிரான்ஸ்கோடிங்';

  @override
  String get transcodeReasons => 'டிரான்ஸ்கோட் காரணங்கள்';

  @override
  String get player => 'பிளேயர்';

  @override
  String get container => 'கொள்கலன்';

  @override
  String get bitrate => 'பிட்ரேட்';

  @override
  String get video => 'வீடியோ';

  @override
  String get resolution => 'தீர்மானம்';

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
  String get codec => 'கோடெக்';

  @override
  String get videoBitrate => 'வீடியோ பிட்ரேட்';

  @override
  String get track => 'ட்ராக்';

  @override
  String get channels => 'சேனல்கள்';

  @override
  String get audioBitrate => 'ஆடியோ பிட்ரேட்';

  @override
  String get sampleRate => 'மாதிரி விகிதம்';

  @override
  String get format => 'வடிவம்';

  @override
  String get type => 'வகை';

  @override
  String get external => 'வெளி';

  @override
  String get embedded => 'உட்பொதிக்கப்பட்டது';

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
    return '$protocol அமர்வுப் பிழை';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'புத்தக விவரங்களை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'பயன்பாட்டில் EPUB ரெண்டரிங் இன்னும் இந்த பிளாட்ஃபார்மில் கிடைக்கவில்லை.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'இந்த வடிவத்தை (.$extension) இன்னும் ஆப்ஸில் காட்ட முடியாது.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'உட்பொதிக்கப்பட்ட ஆவண ரெண்டரிங் இந்த மேடையில் இல்லை.';

  @override
  String get couldNotOpenExternalViewer =>
      'வெளிப்புற பார்வையாளரைத் திறக்க முடியவில்லை.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'ஆப்ஸ் ரீடரைத் திறக்க முடியவில்லை: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return '$label இல் புக்மார்க் ஏற்கனவே சேமிக்கப்பட்டுள்ளது.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'புக்மார்க் சேர்க்கப்பட்டது: $label';
  }

  @override
  String get noBookmarksYet =>
      'இதுவரை புக்மார்க்குகள் இல்லை.\nஉங்கள் நிலையைச் சேமிக்க, படிக்கும் போது புக்மார்க் ஐகானைத் தட்டவும்.';

  @override
  String get noTableOfContentsAvailable => 'உள்ளடக்க அட்டவணை இல்லை';

  @override
  String pageLabel(int number) {
    return 'பக்கம் $number';
  }

  @override
  String get position => 'பதவி';

  @override
  String get bookReader => 'புத்தக வாசிப்பாளர்';

  @override
  String formatExtension(String extension) {
    return 'வடிவம்: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% படித்தது';
  }

  @override
  String get updating => 'புதுப்பிக்கிறது...';

  @override
  String get markUnread => 'படிக்காததைக் குறிக்கவும்';

  @override
  String get markAsRead => 'படித்ததாகக் குறி';

  @override
  String get reloadReader => 'ரீடரை மீண்டும் ஏற்றவும்';

  @override
  String get noPagesFound => 'பக்கங்கள் எதுவும் இல்லை.';

  @override
  String get failedToDecodePageImage =>
      'பக்கப் படத்தை டிகோட் செய்வதில் தோல்வி.';

  @override
  String resetZoom(String zoom) {
    return 'ஜூமை மீட்டமை (${zoom}x)';
  }

  @override
  String get singlePage => 'ஒற்றை பக்கம்';

  @override
  String get twoPageSpread => 'இரண்டு பக்க பரவல்';

  @override
  String get addBookmark => 'புக்மார்க்கைச் சேர்க்கவும்';

  @override
  String get bookmarksEllipsis => 'புக்மார்க்குகள்...';

  @override
  String get markedAsRead => 'படித்ததாகக் குறிக்கப்பட்டது';

  @override
  String get markedAsUnread => 'படிக்காததாகக் குறிக்கப்பட்டது';

  @override
  String failedToUpdateReadState(String error) {
    return 'படித்த நிலையைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String get themeSystem => 'தீம்: அமைப்பு';

  @override
  String get themeLight => 'தீம்: ஒளி';

  @override
  String get themeDark => 'தீம்: இருள்';

  @override
  String get themeSepia => 'தீம்: செபியா';

  @override
  String get invertColorsFixedLayout => 'தலைகீழ் நிறங்கள் (நிலையான தளவமைப்பு)';

  @override
  String get invertColorsPdf => 'தலைகீழ் நிறங்கள் (PDF)';

  @override
  String get preparingInAppReader => 'ஆப்ஸ் ரீடரை தயார் செய்கிறது...';

  @override
  String get pdfDataNotAvailable => 'PDF தரவு கிடைக்கவில்லை.';

  @override
  String get readerFallbackModeActive =>
      'ரீடர் ஃபால்பேக் பயன்முறை செயலில் உள்ளது';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return '$extension கோப்புகளுக்கான உள்ளமைந்த ஆவண எஞ்சினை இந்தத் தளத்தால் இயக்க முடியாது.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'ஆதரிக்கப்படும் இயங்குதள இலக்குக்கு (Android, iOS, macOS) மாறிய பிறகு ரீலோட் ரீடரைப் பயன்படுத்தவும்.';

  @override
  String get openExternally => 'வெளிப்புறமாக திறக்கவும்';

  @override
  String get noEpubChaptersFound => 'EPUB அத்தியாயங்கள் எதுவும் இல்லை.';

  @override
  String get readerNotReady => 'வாசகர் தயாராக இல்லை.';

  @override
  String get seriesRecordings => 'தொடர் பதிவுகள்';

  @override
  String get now => 'இப்போது';

  @override
  String get sports => 'விளையாட்டு';

  @override
  String get news => 'செய்தி';

  @override
  String get kids => 'குழந்தைகள்';

  @override
  String get premiere => 'பிரீமியர்';

  @override
  String get guideTimeline => 'வழிகாட்டி காலவரிசை';

  @override
  String failedToLoadGuide(String error) {
    return 'வழிகாட்டியை ஏற்ற முடியவில்லை: $error';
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
  String get noChannelsFound => 'சேனல்கள் எதுவும் இல்லை';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'நேரலை';

  @override
  String guideNextProgram(String time, String title) {
    return 'அடுத்து: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes நிமி மீதம்';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours மணி மீதம்';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours மணி $minutes நிமி மீதம்';
  }

  @override
  String get movie => 'திரைப்படம்';

  @override
  String get removedFromFavoriteChannels =>
      'பிடித்த சேனல்களில் இருந்து அகற்றப்பட்டது';

  @override
  String get addedToFavoriteChannels => 'பிடித்த சேனல்களில் சேர்க்கப்பட்டது';

  @override
  String get failedToUpdateFavoriteChannel =>
      'பிடித்த சேனலைப் புதுப்பிக்க முடியவில்லை';

  @override
  String get unfavoriteChannel => 'பிடிக்காத சேனல்';

  @override
  String get favoriteChannel => 'பிடித்த சேனல்';

  @override
  String get record => 'பதிவு செய்';

  @override
  String get cancelRecordingAction => 'பதிவை ரத்துசெய்';

  @override
  String get programSetToRecord => 'நிகழ்ச்சி பதிவு செய்ய அமைக்கப்பட்டது';

  @override
  String get recordingCancelled => 'பதிவு ரத்துசெய்யப்பட்டது';

  @override
  String get unableToCreateRecording => 'பதிவை உருவாக்க முடியவில்லை';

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
  String get watch => 'பார்';

  @override
  String get close => 'மூடு';

  @override
  String failedToPlayChannel(String name) {
    return '$name ஐ இயக்க முடியவில்லை';
  }

  @override
  String get failedToLoadRecordings => 'பதிவுகளை ஏற்ற முடியவில்லை';

  @override
  String get scheduledInNext24Hours =>
      'அடுத்த 24 மணிநேரத்தில் திட்டமிடப்பட்டது';

  @override
  String get recentRecordings => 'சமீபத்திய பதிவுகள்';

  @override
  String get tvSeries => 'டிவி தொடர்';

  @override
  String get failedToLoadSchedule => 'அட்டவணையை ஏற்ற முடியவில்லை';

  @override
  String get noScheduledRecordings => 'திட்டமிடப்பட்ட பதிவுகள் இல்லை';

  @override
  String get cancelRecording => 'பதிவை ரத்துசெய்யவா?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '\"$name\" இன் திட்டமிட்ட பதிவை ரத்துசெய்யவா?';
  }

  @override
  String get no => 'இல்லை';

  @override
  String get yesCancel => 'ஆம், ரத்துசெய்';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'பதிவை ரத்துசெய்ய முடியவில்லை';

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
  String get failedToLoadSeriesRecordings => 'தொடர் பதிவுகளை ஏற்ற முடியவில்லை';

  @override
  String get noSeriesRecordings => 'தொடர் பதிவுகள் இல்லை';

  @override
  String get cancelSeriesRecording => 'தொடர் பதிவை ரத்துசெய்';

  @override
  String get cancelSeriesRecordingQuestion => 'தொடர் பதிவை ரத்துசெய்யவா?';

  @override
  String stopRecordingName(String name) {
    return '\"$name\" பதிவை நிறுத்தவா?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'தொடர் பதிவை ரத்து செய்ய முடியவில்லை';

  @override
  String get searchThisLibrary => 'இந்த நூலகத்தில் தேடவும்...';

  @override
  String get searchEllipsis => 'தேடு...';

  @override
  String noResultsForQuery(String query) {
    return '\"$query\" க்கு முடிவுகள் எதுவும் இல்லை';
  }

  @override
  String searchFailedError(String error) {
    return 'தேடல் தோல்வியடைந்தது: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => '\"கண்டறியவும்\" கணக்கு வகை';

  @override
  String get jellyfinAccount => 'சர்வர் கணக்கு';

  @override
  String get localAccount => 'உள்ளூர்';

  @override
  String get savedMedia => 'சேமிக்கப்பட்ட மீடியா';

  @override
  String get tvShows => 'தொலைக்காட்சி நிகழ்ச்சிகள்';

  @override
  String get music => 'இசை';

  @override
  String get musicAlbums => 'இசை ஆல்பங்கள்';

  @override
  String get noMediaInFilter => 'இந்த வடிப்பானில் மீடியா இல்லை';

  @override
  String get noDownloadedMediaYet =>
      'இதுவரை பதிவிறக்கம் செய்யப்பட்ட மீடியா எதுவும் இல்லை';

  @override
  String get browseLibrary => 'நூலகத்தை உலாவவும்';

  @override
  String get deleteDownload => 'பதிவிறக்கத்தை நீக்கு';

  @override
  String removeItemAndFiles(String name) {
    return '\"$name\" ஐயும் அதன் கோப்புகளையும் அகற்றவா?';
  }

  @override
  String tracksCount(int count) {
    return '$count தடங்கள்';
  }

  @override
  String get album => 'ஆல்பம்';

  @override
  String get playAlbum => 'ஆல்பத்தை இயக்கவும்';

  @override
  String failedToLoadAlbum(String error) {
    return 'ஆல்பத்தை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name க்குப் பதிவிறக்கிய தடங்கள் எதுவும் இல்லை.';
  }

  @override
  String get season => 'சீசன்';

  @override
  String get errorLoadingEpisodes => 'அத்தியாயங்களை ஏற்றுவதில் பிழை';

  @override
  String get noDownloadedEpisodes => 'பதிவிறக்கம் செய்யப்பட்ட எபிசோடுகள் இல்லை';

  @override
  String get deleteEpisode => 'அத்தியாயத்தை நீக்கு';

  @override
  String removeName(String name) {
    return '\"$name\" ஐ அகற்றவா?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes நிமி';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'S$season E$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'அத்தியாயம் $number';
  }

  @override
  String get seriesNotFound => 'தொடர் கிடைக்கவில்லை';

  @override
  String get errorLoadingSeries => 'தொடரை ஏற்றுவதில் பிழை';

  @override
  String get downloadedEpisodes => 'பதிவிறக்கம் செய்யப்பட்ட அத்தியாயங்கள்';

  @override
  String seasonNumber(int number) {
    return 'சீசன் $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'சிறப்புகள்';

  @override
  String get deleteSeason => 'சீசனை நீக்கு';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$season இல் பதிவிறக்கிய எல்லா அத்தியாயங்களையும் நீக்கவா?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count அத்தியாயங்கள்',
      one: '1 அத்தியாயம்',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'சேமிப்பு மேலாண்மை';

  @override
  String get storageBreakdown => 'சேமிப்பக முறிவு';

  @override
  String get downloadedItems => 'பதிவிறக்கம் செய்யப்பட்ட பொருட்கள்';

  @override
  String get deleteAllDownloads => 'அனைத்து பதிவிறக்கங்களையும் நீக்கு';

  @override
  String get deleteAllDownloadsWarning =>
      'இது பதிவிறக்கம் செய்யப்பட்ட அனைத்து மீடியா கோப்புகளையும் அகற்றும் மற்றும் செயல்தவிர்க்க முடியாது.';

  @override
  String get deleteAll => 'அனைத்தையும் நீக்கு';

  @override
  String get deleteSelected => 'தேர்ந்தெடுக்கப்பட்டதை நீக்கு';

  @override
  String deleteSelectedCount(int count) {
    return 'பதிவிறக்கிய $count உருப்படிகளை நீக்கவா?';
  }

  @override
  String get musicAndAudiobooks => 'இசை & ஆடியோ புத்தகங்கள்';

  @override
  String get images => 'படங்கள்';

  @override
  String get database => 'தரவுத்தளம்';

  @override
  String ofStorageLimit(String limit) {
    return '$limit வரம்பில்';
  }

  @override
  String get settings => 'அமைப்புகள்';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'அங்கீகாரம்';

  @override
  String get autoLoginServerManagement =>
      'தானியங்கு உள்நுழைவு, சேவையக மேலாண்மை';

  @override
  String get pinCode => 'பின் குறியீடு';

  @override
  String get setUpPinCodeProtection => 'பின் குறியீடு பாதுகாப்பை அமைக்கவும்';

  @override
  String get parentalControls => 'பெற்றோர் கட்டுப்பாடுகள்';

  @override
  String get contentRatingRestrictions => 'உள்ளடக்க மதிப்பீடு கட்டுப்பாடுகள்';

  @override
  String get bitRateResolutionBehavior => 'பிட்ரேட், தீர்மானம், நடத்தை';

  @override
  String get languageSizeAppearance => 'மொழி, அளவு, தோற்றம்';

  @override
  String get qualityStorage => 'தரம், சேமிப்பு';

  @override
  String get serverSyncAndPluginStatus =>
      'சேவையக ஒத்திசைவு மற்றும் செருகுநிரல் நிலை';

  @override
  String get mediaRequestIntegration => 'மீடியா கோரிக்கை ஒருங்கிணைப்பு';

  @override
  String get switchServer => 'சேவையகத்தை மாற்றவும்';

  @override
  String get signOut => 'வெளியேறு';

  @override
  String get versionLicenses => 'பதிப்பு, உரிமங்கள்';

  @override
  String get account => 'கணக்கு';

  @override
  String get signInAndSecurity => 'உள்நுழைவு மற்றும் பாதுகாப்பு';

  @override
  String get administration => 'நிர்வாகம்';

  @override
  String get serverSettingsUsersLibraries =>
      'சேவையக அமைப்புகள், பயனர்கள், நூலகங்கள்';

  @override
  String get customization => 'தனிப்பயனாக்கம்';

  @override
  String get themeAndLayout => 'தீம் மற்றும் தளவமைப்பு';

  @override
  String get videoAndSubtitles => 'வீடியோ மற்றும் வசன வரிகள்';

  @override
  String get integrations => 'ஒருங்கிணைப்புகள்';

  @override
  String get pluginAndRequests => 'செருகுநிரல் மற்றும் கோரிக்கைகள்';

  @override
  String get customizeAccountPlaybackInterface =>
      'கணக்கு, பின்னணி மற்றும் இடைமுக நடத்தை ஆகியவற்றைத் தனிப்பயனாக்குங்கள்';

  @override
  String optionsCount(int count) {
    return '$count விருப்பங்கள்';
  }

  @override
  String get themeAndAppearance => 'தீம் & தோற்றம்';

  @override
  String get focusBorderColor => 'ஃபோகஸ் பார்டர் கலர்';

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
  String get watchedIndicators => 'குறிகாட்டிகளைப் பார்த்தேன்';

  @override
  String get always => 'எப்போதும்';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'பார்க்கப்படாததை மறை';

  @override
  String get episodesOnly => 'அத்தியாயங்கள் மட்டும்';

  @override
  String get never => 'ஒருபோதும் இல்லை';

  @override
  String get focusExpansionAnimation => 'ஃபோகஸ் விரிவாக்க அனிமேஷன்';

  @override
  String get desktopUiScale => 'டெஸ்க்டாப் UI அளவுகோல்';

  @override
  String get scaleFocusedCards =>
      'கவனம் செலுத்திய அல்லது வட்டமிடப்பட்ட அட்டைகள் மற்றும் ஓடுகளை அளவிடவும்';

  @override
  String get backgroundBackdrops => 'பின்னணி பின்னணிகள்';

  @override
  String get showBackdropImages =>
      'உள்ளடக்கத்திற்குப் பின்னால் பின்னணிப் படங்களைக் காட்டு';

  @override
  String get seriesThumbnails => 'தொடர் சிறுபடங்கள்';

  @override
  String get seriesThumbnailsDescription =>
      'எபிசோடுகள் மட்டும்: ஒவ்வொரு வரிசை பட வகைக்கும் பொருந்தும் தொடர் கலைப்படைப்புகளைப் பயன்படுத்தவும்';

  @override
  String get homeRowInfoOverlay => 'முகப்பு வரிசை தகவல் மேலடுக்கு';

  @override
  String get showTitleMetadataOnHomeRows =>
      'முகப்பு வரிசைகளை உலாவும்போது தலைப்பு மற்றும் மெட்டாடேட்டாவைக் காட்டு';

  @override
  String get clockDisplay => 'கடிகார காட்சி';

  @override
  String get inMenus => 'மெனுக்களில்';

  @override
  String get inVideo => 'வீடியோவில்';

  @override
  String get seasonalEffects => 'பருவகால விளைவுகள்';

  @override
  String get seasonalEffectsDescription =>
      'காட்சி விளைவுகள் மற்றும் பருவகால அலங்காரங்கள்';

  @override
  String get snow => 'பனி';

  @override
  String get fireworks => 'பட்டாசு';

  @override
  String get confetti => 'கான்ஃபெட்டி';

  @override
  String get fallingLeaves => 'விழும் இலைகள்';

  @override
  String get themeMusic => 'தீம் இசை';

  @override
  String get playThemeMusicOnDetailPages =>
      'விவரம் பக்கங்களில் தீம் இசையை இயக்கவும்';

  @override
  String get themeMusicVolume => 'தீம் இசை தொகுதி';

  @override
  String get themeMusicSettingsSubtitle =>
      'விவரப் பக்கங்கள், முகப்பு வரிசைகள் மற்றும் ஒலி அளவு';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'முகப்பு வரிசைகளில் தீம் மியூசிக்';

  @override
  String get playWhenBrowsingHomeScreen =>
      'முகப்புத் திரையில் உலாவும்போது விளையாடு';

  @override
  String get loopThemeMusic => 'தீம் இசையை லூப் செய்';

  @override
  String get loopThemeMusicSubtitle =>
      'தடத்தை ஒருமுறை இயக்குவதற்குப் பதிலாக மீண்டும் மீண்டும் இயக்கும்';

  @override
  String get detailsBackgroundBlur => 'விவரங்கள் பின்னணி தெளிவின்மை';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'உலாவல் பின்னணி மங்கல்';

  @override
  String get maxStreamingBitrate => 'அதிகபட்ச ஸ்ட்ரீமிங் பிட்ரேட்';

  @override
  String get maxResolution => 'அதிகபட்ச தெளிவுத்திறன்';

  @override
  String get playerZoomMode => 'பிளேயர் ஜூம் பயன்முறை';

  @override
  String get settingsScrollWheelAction => 'மவுஸ் ஸ்க்ரோல் சக்கரம்';

  @override
  String get settingsScrollWheelActionDescription =>
      'இயக்கத்தின்போது வீடியோ மீது மவுஸ் சக்கரத்தை உருட்டினால் என்ன நடக்க வேண்டும் என்பதைத் தேர்வுசெய்யவும்.';

  @override
  String get scrollWheelActionOff => 'ஆஃப்';

  @override
  String get scrollWheelActionSeek => 'நகர்த்தல் (முன் / பின்)';

  @override
  String get scrollWheelActionVolume => 'ஒலியளவு';

  @override
  String get playerTooltipVolume => 'ஒலியளவு';

  @override
  String get fit => 'பொருத்தம்';

  @override
  String get autoCrop => 'தானியங்கு பயிர்';

  @override
  String get stretch => 'நீட்டவும்';

  @override
  String get refreshRateSwitching => 'புதுப்பிப்பு விகிதம் மாறுதல்';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'தொலைக்காட்சியில் அளவிடவும்';

  @override
  String get scaleOnDevice => 'சாதனத்தில் அளவிடவும்';

  @override
  String get trickPlay => 'ட்ரிக் ப்ளே';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'தேடும் போது முன்னோட்ட சிறுபடங்களைக் காட்டு';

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
  String get showDescriptionOnPause => 'இடைநிறுத்தத்தில் விளக்கத்தைக் காட்டு';

  @override
  String get dimVideoShowOverview =>
      'வீடியோவை மங்கலாக்கி, இடைநிறுத்தப்பட்டிருக்கும் போது மேலோட்ட உரையைக் காட்டு';

  @override
  String get osdLockButton => 'OSD பூட்டு பொத்தான்';

  @override
  String get osdLockButtonDescription =>
      'நீண்ட நேரம் அழுத்தும் வரை தொடு உள்ளீட்டைத் தடுக்கும் பூட்டு பொத்தானைக் காட்டு';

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
  String get audioBehavior => 'ஆடியோ நடத்தை';

  @override
  String get directStream => 'நேரடி ஸ்ட்ரீம்';

  @override
  String get downmixToStereo => 'ஸ்டீரியோவில் கலக்கவும்';

  @override
  String get defaultAudioLanguage => 'இயல்புநிலை ஆடியோ மொழி';

  @override
  String get fallbackAudioLanguage => 'மாற்று ஆடியோ மொழி';

  @override
  String get preferDefaultAudioTrack => 'இயல்பு ஆடியோ தடத்தை விரும்பு';

  @override
  String get preferDefaultAudioTrackDescription =>
      'உள்ளூர் டப்பிங்கை விட அசல் ஆடியோ தடத்தை விரும்பும்.';

  @override
  String get preferAudioDescription => 'ஆடியோ விளக்கத் தடங்களை விரும்பு';

  @override
  String get preferAudioDescriptionDescription =>
      'சாதாரண தடங்களை விட ஆடியோ விளக்கத் தடங்களை விரும்பும்.';

  @override
  String get transcodingAudio => 'டிரான்ஸ்கோடிங் (ஆடியோ)';

  @override
  String get directStreamRemux => 'நேரடி ஸ்ட்ரீம் (ரீமக்ஸ்)';

  @override
  String get transcodingBitrateOrResolution =>
      'டிரான்ஸ்கோடிங் (பிட்ரேட் அல்லது தெளிவுத்திறன்)';

  @override
  String get transcodingVideoAndAudio => 'டிரான்ஸ்கோடிங் (வீடியோ & ஆடியோ)';

  @override
  String get transcodingVideo => 'டிரான்ஸ்கோடிங் (வீடியோ)';

  @override
  String get autoServerDefault => 'தானியங்கு (சர்வர் இயல்புநிலை)';

  @override
  String get english => 'ஆங்கிலம்';

  @override
  String get spanish => 'ஸ்பானிஷ்';

  @override
  String get french => 'பிரெஞ்சு';

  @override
  String get german => 'ஜெர்மன்';

  @override
  String get italian => 'இத்தாலியன்';

  @override
  String get portuguese => 'போர்த்துகீசியம்';

  @override
  String get japanese => 'ஜப்பானியர்';

  @override
  String get korean => 'கொரியன்';

  @override
  String get chinese => 'சீன';

  @override
  String get russian => 'ரஷ்யன்';

  @override
  String get arabic => 'அரபு';

  @override
  String get hindi => 'ஹிந்தி';

  @override
  String get dutch => 'டச்சு';

  @override
  String get swedish => 'ஸ்வீடிஷ்';

  @override
  String get norwegian => 'நார்வேஜியன்';

  @override
  String get danish => 'டேனிஷ்';

  @override
  String get finnish => 'ஃபின்னிஷ்';

  @override
  String get polish => 'போலிஷ்';

  @override
  String get ac3Passthrough => 'AC3 பாஸ்த்ரூ';

  @override
  String get dtsPassthrough => 'டிடிஎஸ் பாஸ்த்ரூ';

  @override
  String get trueHdSupport => 'TrueHD ஆதரவு';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS ஆடியோ AVRக்கு மட்டும்; பெறுநர் ஆதரவு மற்றும் DTS மூலப் பாதை தேவை';

  @override
  String get settingsAudioFallbackCodec => 'மாற்று ஆடியோ கோடெக்';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'மூல ஸ்ட்ரீமை நேரடியாக இயக்கவோ பாஸ்த்ரூ செய்யவோ முடியாதபோது, பல-சேனல் ஆடியோவை டிரான்ஸ்கோட் செய்ய வேண்டிய இலக்கு வடிவத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'தானாகக் கண்டறி\n(பரிந்துரைக்கப்படுகிறது)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(இயல்பு)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(ஸ்டீரியோ மட்டும்)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(திறமையானது)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(இழப்பற்றது)';

  @override
  String get settingsMaxAudioChannels => 'அதிகபட்ச ஆடியோ சேனல்கள்';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'உங்கள் ஆடியோ அமைப்பின் அதிகபட்ச சேனல்களை உள்ளமைக்கவும். அதிக சேனல்கள் கொண்ட எதுவும் பொருந்தும்படி டவுன்மிக்ஸ் செய்யப்படும் அல்லது மாற்றப்படும்.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'தானாகக் கண்டறி\n(வன்பொருள் இயல்பு)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 மோனோ';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 ஸ்டீரியோ';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 சரவுண்ட்';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 குவாட்ரஃபோனிக்';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 சரவுண்ட்';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 சரவுண்ட்';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 சரவுண்ட்';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 சரவுண்ட்';

  @override
  String get settingsAudioPassthroughAdvanced => 'பாஸ்த்ரூ (மேம்பட்டது)';

  @override
  String get settingsAudioCodecPassthrough => 'கோடெக் பாஸ்த்ரூ';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'உங்கள் AVR அல்லது HDMI சாதனம் ஆதரிக்கும் வடிவங்களை மட்டும் இயக்கவும்.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 பாஸ்த்ரூ';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core பாஸ்த்ரூ';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA பாஸ்த்ரூ';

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
  String get settingsAudioTrueHdPassthrough => 'TrueHD பாஸ்த்ரூ';

  @override
  String get settingsDetectedAudioCapabilities =>
      'கண்டறியப்பட்ட ஆடியோ திறன்கள்';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'இயக்க நேரத் திறன் தகவல் இன்னும் கிடைக்கவில்லை.';

  @override
  String get settingsAudioRouteLabel => 'வழி';

  @override
  String get settingsAudioDecodeLabel => 'டிகோட்';

  @override
  String get settingsAudioPassthroughLabel => 'பாஸ்த்ரூ';

  @override
  String get settingsAudioHdRoute => 'HD ஆடியோ வழி';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'ஸ்பீக்கர்';

  @override
  String get settingsAudioRouteHeadphones => 'ஹெட்ஃபோன்கள்';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'கண்டறிதல்கள்';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'வீடியோ லெவல்';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'வீடியோ வரம்பு';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'வசன வரி கோடெக்';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'அனுமதிக்கப்பட்ட ஆடியோ கோடெக்குகள்';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'HLS MPEG-TS ஆடியோ கோடெக்குகள்';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'HLS fMP4 ஆடியோ கோடெக்குகள்';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'audio-spdif பாஸ்த்ரூ';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute =>
      'செயலில் உள்ள ஆடியோ வழி';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'வழியின் HD ஆடியோ ஆதரவு';

  @override
  String get nightMode => 'இரவு முறை';

  @override
  String get compressDynamicRange => 'டைனமிக் வரம்பை சுருக்கவும்';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'மேம்பட்ட mpv';

  @override
  String get enableCustomMpvConf => 'தனிப்பயன் mpv.conf ஐ இயக்கு';

  @override
  String get applyMpvConfBeforePlayback =>
      'பிளேபேக் தொடங்கும் முன் பயனர் குறிப்பிட்ட mpv.conf ஐப் பயன்படுத்தவும்';

  @override
  String get unsafeAdvancedMpvOptions =>
      'பாதுகாப்பற்ற மேம்பட்ட mpv விருப்பங்கள்';

  @override
  String get unsafeMpvOptionsDescription =>
      'mpv விருப்பங்களின் பரந்த தொகுப்பை அனுமதிக்கவும். பின்னணி நடத்தையை உடைக்கலாம்.';

  @override
  String get hardwareDecoding => 'வன்பொருள் டிகோடிங்';

  @override
  String get hardwareDecodingSubtitle =>
      'செயல்திறனை மேம்படுத்தலாம் ஆனால் சில சாதனங்களில் பிளேபேக் சிக்கல்களை ஏற்படுத்தலாம்.';

  @override
  String get nextUpAndQueuing => 'அடுத்து & வரிசை';

  @override
  String get nextUpDisplay => 'அடுத்த காட்சி';

  @override
  String get extended => 'நீட்டிக்கப்பட்டது';

  @override
  String get minimal => 'குறைந்தபட்சம்';

  @override
  String get nextUpTimeout => 'அடுத்தது காலக்கெடு';

  @override
  String secondsValue(int value) {
    return '$valueவி';
  }

  @override
  String get mediaQueuing => 'மீடியா வரிசை';

  @override
  String get autoQueueNextEpisodes =>
      'அடுத்த எபிசோட்களை தானாக வரிசைப்படுத்துங்கள்';

  @override
  String get stillWatchingPrompt => 'ஸ்டில் வாட்சிங் ப்ராம்ட்';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes அத்தியாயங்கள் / $hours மணி நேரத்திற்குப் பிறகு';
  }

  @override
  String get resumeAndSkip => 'ரெஸ்யூம் & ஸ்கிப்';

  @override
  String get resumeRewind => 'ரெஸ்யூம் ரிவைண்ட்';

  @override
  String get unpauseRewind => 'ரீவைண்டை நிறுத்து';

  @override
  String get fiveSeconds => '5 வினாடிகள்';

  @override
  String get tenSeconds => '10 வினாடிகள்';

  @override
  String get fifteenSeconds => '15 வினாடிகள்';

  @override
  String get thirtySeconds => '30 வினாடிகள்';

  @override
  String get skipBackLength => 'பின்னோக்கித் தாவும் நீளம்';

  @override
  String get skipForwardLength => 'முன்னோக்கி நீளத்தைத் தவிர்க்கவும்';

  @override
  String get customMpvConfPath => 'தனிப்பயன் mpv.conf பாதை';

  @override
  String get notSetMpvConf =>
      'அமைக்கப்படவில்லை. Moon TV பயன்பாடு/தரவு கோப்புறைகளில் இயல்புநிலை mpv.conf ஐ முயற்சிக்கும்.';

  @override
  String get selectMpvConf => 'mpv.conf ஐத் தேர்ந்தெடுக்கவும்';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'நடை அமைப்புகள் (அளவு, நிறம், ஆஃப்செட்) உரை அடிப்படையிலான வசனங்களுக்கு (SRT, VTT, TTML) பொருந்தும். ASS/SSA வசனங்கள் \"ASS/SSA டைரக்ட் ப்ளே\" முடக்கப்பட்டிருந்தால் தவிர, அவற்றின் சொந்த உட்பொதிக்கப்பட்ட ஸ்டைலிங்கைப் பயன்படுத்துகின்றன. பிட்மேப் வசனங்களை (PGS, DVB, VobSub) மறுசீரமைக்க முடியாது.';

  @override
  String get defaultSubtitleLanguage => 'இயல்புநிலை வசன மொழி';

  @override
  String get defaultToNoSubtitles => 'வசனங்கள் இல்லை என்பதற்கு இயல்புநிலை';

  @override
  String get turnOffSubtitlesByDefault => 'இயல்பாக வசன வரிகளை முடக்கவும்';

  @override
  String get subtitleSize => 'வசன அளவு';

  @override
  String get textFillColor => 'உரை நிரப்பு வண்ணம்';

  @override
  String get backgroundColor => 'பின்னணி நிறம்';

  @override
  String get textStrokeColor => 'உரை பக்கவாதம் நிறம்';

  @override
  String get subtitleCustomization => 'வசனத் தனிப்பயனாக்கம்';

  @override
  String get subtitleCustomizationDescription =>
      'வசனத் தோற்றத்தைத் தனிப்பயனாக்கு';

  @override
  String get subtitleMode => 'வசன வரி முறை';

  @override
  String get subtitleModeFlagged => 'குறியிடப்பட்டது';

  @override
  String get subtitleModeAlways => 'எப்போதும்';

  @override
  String get subtitleModeForeign => 'வெளிமொழி';

  @override
  String get subtitleModeForced => 'கட்டாயம்';

  @override
  String get subtitleModeFlaggedDescription =>
      'மீடியா கோப்பின் மெட்டாடேட்டாவில் \"default\" அல்லது \"forced\" எனக் குறியிடப்பட்ட தடங்களை இயக்கும்.';

  @override
  String get subtitleModeAlwaysDescription =>
      'வீடியோ தொடங்கும் ஒவ்வொரு முறையும் வசன வரிகளைத் தானாக ஏற்றிக் காட்டும்.';

  @override
  String get subtitleModeForeignDescription =>
      'இயல்பு ஆடியோ தடம் வெளிமொழியில் இருந்தால் வசன வரிகளைத் தானாக இயக்கும்.';

  @override
  String get subtitleModeForcedDescription =>
      'forced மெட்டாடேட்டா குறியுடன் வெளிப்படையாகக் குறிக்கப்பட்ட வசன வரிகளை மட்டும் ஏற்றும்.';

  @override
  String get subtitleModeNoneDescription =>
      'தானியங்கி வசன வரி ஏற்றலை முழுவதுமாக முடக்கும்.';

  @override
  String get fallbackSubtitleLanguage => 'மாற்று வசன வரி மொழி';

  @override
  String get subtitleStream => 'வசன வரி ஸ்ட்ரீம்';

  @override
  String get subtitlePreviewText =>
      'விரைவான பழுப்பு நரி சோம்பேறி நாய் மீது குதிக்கிறது';

  @override
  String get verticalOffset => 'செங்குத்து ஆஃப்செட்';

  @override
  String get pgsDirectPlay => 'PGS நேரடி விளையாட்டு';

  @override
  String get directPlayPgsSubtitles => 'நேரடி விளையாட்டு PGS வசன வரிகள்';

  @override
  String get assSsaDirectPlay => 'ASS/SSA நேரடி விளையாட்டு';

  @override
  String get directPlayAssSsaSubtitles => 'ASS/SSA வசனங்களை நேரடியாக இயக்கவும்';

  @override
  String get white => 'வெள்ளை';

  @override
  String get black => 'கருப்பு';

  @override
  String get yellow => 'மஞ்சள்';

  @override
  String get green => 'பச்சை';

  @override
  String get cyan => 'சியான்';

  @override
  String get red => 'சிவப்பு';

  @override
  String get transparent => 'வெளிப்படையானது';

  @override
  String get semiTransparentBlack => 'அரை-வெளிப்படையான கருப்பு';

  @override
  String get global => 'உலகளாவிய';

  @override
  String get desktop => 'டெஸ்க்டாப்';

  @override
  String get mobile => 'மொபைல்';

  @override
  String get tv => 'டி.வி';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile சுயவிவர அமைப்புகள் ஏற்றப்பட்டன.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile சுயவிவர அமைப்புகளை ஏற்ற முடியவில்லை.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'உள்ளூர் அமைப்புகள் $profile சுயவிவரத்துடன் ஒத்திசைக்கப்பட்டன.';
  }

  @override
  String get customizationProfile => 'தனிப்பயனாக்குதல் சுயவிவரம்';

  @override
  String get customizationProfileDescription =>
      'ஏற்ற, திருத்த மற்றும் ஒத்திசைக்க சுயவிவரத்தைத் தேர்ந்தெடுக்கவும். ஒரு சாதனச் சுயவிவரம் அதை மீறாத வரையில் Global எல்லா இடங்களிலும் பொருந்தும். பச்சைப் புள்ளி உங்கள் தற்போதைய சாதன சுயவிவரத்தைக் குறிக்கிறது.';

  @override
  String get loadProfile => 'சுயவிவரத்தை ஏற்றவும்';

  @override
  String get syncing => 'ஒத்திசைக்கிறது...';

  @override
  String get syncToProfile => 'சுயவிவரத்துடன் ஒத்திசைக்கவும்';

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
  String get profileSyncHidden => 'சுயவிவர ஒத்திசைவு மறைக்கப்பட்டது';

  @override
  String get enablePluginSyncDescription =>
      'சுயவிவரக் கட்டுப்பாடுகளை இங்கே காட்ட, செருகுநிரல் அமைப்புகளில் சர்வர் செருகுநிரல் ஒத்திசைவை இயக்கவும்.';

  @override
  String get quality => 'தரம்';

  @override
  String get defaultDownloadQuality => 'இயல்புநிலை பதிவிறக்க தரம்';

  @override
  String get network => 'நெட்வொர்க்';

  @override
  String get wifiOnlyDownloads => 'WiFi-மட்டும் பதிவிறக்கங்கள்';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'சர்வரில் பதிவிறக்கங்களைக் காட்டு';

  @override
  String get reportDownloadsActivitySubtitle =>
      'உங்கள் டிரான்ஸ்கோட் செய்யப்பட்ட பதிவிறக்கங்களை டாஷ்போர்டில் சர்வர் நிர்வாகி பார்க்க அனுமதிக்கும்';

  @override
  String get onlyDownloadOnWifi =>
      'வைஃபையுடன் இணைக்கப்பட்டால் மட்டுமே பதிவிறக்கவும்';

  @override
  String get storage => 'சேமிப்பு';

  @override
  String get storageUsed => 'பயன்படுத்திய சேமிப்பு';

  @override
  String get manage => 'நிர்வகிக்கவும்';

  @override
  String get calculating => 'கணக்கிடுகிறது...';

  @override
  String get downloadLocation => 'இருப்பிடத்தைப் பதிவிறக்கவும்';

  @override
  String get defaultLabel => 'இயல்புநிலை';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'பதிவிறக்கங்கள் கோப்புறையில் சேமிக்கவும்';

  @override
  String get downloadsVisibleToOtherApps =>
      'பதிவிறக்கங்கள்/MoonTV, பிற பயன்பாடுகளுக்குத் தெரியும்';

  @override
  String get dangerZone => 'ஆபத்து மண்டலம்';

  @override
  String get clearAllDownloads => 'அனைத்து பதிவிறக்கங்களையும் அழிக்கவும்';

  @override
  String get original => 'அசல்';

  @override
  String get changeDownloadLocation => 'பதிவிறக்க இடத்தை மாற்றவும்';

  @override
  String get changeDownloadLocationDescription =>
      'புதிய பதிவிறக்கங்கள் தேர்ந்தெடுக்கப்பட்ட கோப்புறையில் சேமிக்கப்படும். ஏற்கனவே உள்ள பதிவிறக்கங்கள் அவற்றின் தற்போதைய இருப்பிடத்திலேயே இருக்கும் மற்றும் சேமிப்பக அமைப்புகளில் இருந்து நிர்வகிக்கலாம்.';

  @override
  String get confirm => 'உறுதிப்படுத்தவும்';

  @override
  String get cannotWriteToFolder =>
      'தேர்ந்தெடுக்கப்பட்ட கோப்புறையில் எழுத முடியாது. வேறொரு இடத்தைத் தேர்வு செய்யவும் அல்லது சேமிப்பக அனுமதிகளை வழங்கவும்.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'பதிவிறக்கங்கள் கோப்புறையில் சேமிக்கவா?';

  @override
  String get saveToDownloadsFolderDescription =>
      'பதிவிறக்கம் செய்யப்பட்ட மீடியா உங்கள் சாதனத்தில் பதிவிறக்கங்கள்/MoonTV இல் சேமிக்கப்படும். இந்தக் கோப்புகள் உங்கள் கேலரி அல்லது மியூசிக் பிளேயர் போன்ற பிற பயன்பாடுகளுக்குத் தெரியும்.\n\nஏற்கனவே உள்ள பதிவிறக்கங்கள் அவற்றின் தற்போதைய இருப்பிடத்திலேயே இருக்கும்.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'இயக்கு';

  @override
  String get clearAllDownloadsWarning =>
      'இது பதிவிறக்கம் செய்யப்பட்ட அனைத்து மீடியாவையும் நீக்கும் மற்றும் செயல்தவிர்க்க முடியாது.';

  @override
  String get clearAll => 'அனைத்தையும் அழி';

  @override
  String get navigationStyle => 'வழிசெலுத்தல் நடை';

  @override
  String get topBar => 'மேல் பட்டை';

  @override
  String get leftSidebar => 'இடது பக்கப்பட்டி';

  @override
  String get showShuffleButton => 'ஷஃபிள் பட்டனைக் காட்டு';

  @override
  String get showGenresButton => 'வகை பட்டனைக் காட்டு';

  @override
  String get showFavoritesButton => 'பிடித்தவை பட்டனைக் காட்டு';

  @override
  String get showLibrariesInToolbar => 'கருவிப்பட்டியில் நூலகங்களைக் காட்டு';

  @override
  String get navbarAlwaysExpanded => 'நேவ்பார் லேபிள்களை எப்போதும் விரிவாக்கு';

  @override
  String get showSeerrButton => '\"கண்டறியவும்\" பட்டனைக் காட்டு';

  @override
  String get navbarOpacity => 'நவ்பார் ஒளிபுகா';

  @override
  String get navbarColor => 'நவ்பார் நிறம்';

  @override
  String get gray => 'சாம்பல்';

  @override
  String get darkBlue => 'அடர் நீலம்';

  @override
  String get purple => 'ஊதா';

  @override
  String get teal => 'டீல்';

  @override
  String get navy => 'கடற்படை';

  @override
  String get charcoal => 'கரி';

  @override
  String get brown => 'பழுப்பு';

  @override
  String get darkRed => 'அடர் சிவப்பு';

  @override
  String get darkGreen => 'அடர் பச்சை';

  @override
  String get slate => 'ஸ்லேட்';

  @override
  String get indigo => 'இண்டிகோ';

  @override
  String get libraryDisplay => 'நூலகக் காட்சி';

  @override
  String get posterSize => 'போஸ்டர் அளவு';

  @override
  String get extraLarge => 'கூடுதல் பெரியது';

  @override
  String get imageType => 'பட வகை';

  @override
  String get posterLabel => 'சுவரொட்டி';

  @override
  String get thumbnailLabel => 'சிறுபடம்';

  @override
  String get bannerLabel => 'பேனர்';

  @override
  String get overridePerLibrarySettings =>
      'ஒவ்வொரு நூலக அமைப்புகளையும் மேலெழுதவும்';

  @override
  String get applyImageTypeToAllLibraries =>
      'அனைத்து நூலகங்களுக்கும் பட வகையைப் பயன்படுத்தவும்';

  @override
  String get multiServerLibraries => 'பல சேவையக நூலகங்கள்';

  @override
  String get showLibrariesFromAllServers =>
      'இணைக்கப்பட்ட அனைத்து சேவையகங்களிலிருந்தும் நூலகங்களைக் காட்டு';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'கோப்புறைக் காட்சியை இயக்கு';

  @override
  String get showFolderBrowsingOption => 'கோப்புறை உலாவல் விருப்பத்தைக் காட்டு';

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
      'உருப்படிகளைத் தொகுப்புகளாகக் குழுவாக்கு';

  @override
  String get hideCollectionAssociatedItems =>
      'நூலகங்களை உலாவும்போது தொகுப்புடன் தொடர்புடைய நூலக உருப்படிகளை மறை';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'நூலகக் குழுவாக்கல் அறிவிப்பு';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'இந்த அமைப்பைப் பயன்படுத்த, சர்வரில் உங்கள் நூலகத்தின் Display அமைப்புகளின் கீழ் \"Group movies into collections\" மற்றும்/அல்லது \"Group shows into collections\" நூலக அமைப்புகள் இயக்கப்பட்டுள்ளதா என்பதை உறுதிசெய்யவும்.';

  @override
  String get libraryVisibility => 'நூலகத் தெரிவுநிலை';

  @override
  String get libraryVisibilityDescription =>
      'ஒரு நூலகத்திற்கு முகப்புப் பக்கத் தெரிவுநிலையை நிலைமாற்று. மாற்றங்கள் நடைமுறைக்கு வர Moon TV ஐ மீண்டும் தொடங்கவும்.';

  @override
  String get showInNavigation => 'வழிசெலுத்தலில் காட்டு';

  @override
  String get showInLatestMedia => 'சமீபத்திய மீடியாவில் காட்டு';

  @override
  String get sourceLibraries => 'மூல நூலகங்கள்';

  @override
  String get unknown => 'தெரியவில்லை';

  @override
  String get sourceCollections => 'மூலத் தொகுப்புகள்';

  @override
  String get excludedGenres => 'விலக்கப்பட்ட வகைகள்';

  @override
  String get selectAll => 'அனைத்தையும் தேர்ந்தெடுக்கவும்';

  @override
  String itemsSelected(int count) {
    return '$count தேர்ந்தெடுக்கப்பட்டது';
  }

  @override
  String get mediaBar => 'மீடியா பார்';

  @override
  String get mediaSources => 'ஊடக ஆதாரங்கள்';

  @override
  String get behavior => 'நடத்தை';

  @override
  String get seconds => 'வினாடிகள்';

  @override
  String get localPreviews => 'உள்ளூர் முன்னோட்டங்கள்';

  @override
  String get localPreviewsDescription =>
      'டிரெய்லர், மீடியா மற்றும் ஆடியோ மாதிரிக்காட்சிகளை உள்ளமைக்கவும்.';

  @override
  String get mediaBarMode => 'மீடியா பார் ஸ்டைல்';

  @override
  String get mediaBarModeDescription =>
      'Moonfin, MakD ஆகியவற்றிற்கு இடையே தேர்வு செய்யவும் அல்லது மீடியா பட்டியை அணைக்கவும்';

  @override
  String get mediaBarModeMoonfin => 'கிளாசிக்';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'ஆஃப்';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'மீடியா பட்டியை இயக்கு';

  @override
  String get showFeaturedContentSlideshow =>
      'சிறப்பு உள்ளடக்க ஸ்லைடுஷோவை வீட்டில் காட்டு';

  @override
  String get contentType => 'உள்ளடக்க வகை';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'திரைப்படங்கள் & டிவி நிகழ்ச்சிகள்';

  @override
  String get moviesOnly => 'திரைப்படங்கள் மட்டும்';

  @override
  String get tvShowsOnly => 'டிவி நிகழ்ச்சிகள் மட்டும்';

  @override
  String get itemCount => 'பொருள் எண்ணிக்கை';

  @override
  String get noneSelected => 'எதுவும் தேர்ந்தெடுக்கப்படவில்லை';

  @override
  String get noneExcluded => 'எதுவும் விலக்கப்படவில்லை';

  @override
  String get autoAdvance => 'ஆட்டோ அட்வான்ஸ்';

  @override
  String get autoAdvanceSlides => 'அடுத்த ஸ்லைடிற்கு தானாக முன்னேறவும்';

  @override
  String get autoAdvanceInterval => 'ஆட்டோ அட்வான்ஸ் இடைவெளி';

  @override
  String get trailerPreview => 'டிரெய்லர் முன்னோட்டம்';

  @override
  String get autoPlayTrailers =>
      '3 வினாடிகளுக்குப் பிறகு மீடியா பட்டியில் டிரெய்லர்களைத் தானாக இயக்கவும்';

  @override
  String get trailerAudio => 'டிரெய்லர் ஆடியோ';

  @override
  String get enableTrailerAudio =>
      'மீடியா பட்டியில் டிரெய்லர்களுக்கு ஆடியோவை இயக்கும்';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'எபிசோட் முன்னோட்டம்';

  @override
  String get mediaPreview => 'மீடியா முன்னோட்டம்';

  @override
  String get episodePreviewDescription =>
      'ஃபோகஸ் செய்யப்பட்ட, நகர்த்தப்பட்ட அல்லது நீண்ட நேரம் அழுத்தப்பட்ட கார்டுகளில் 30-வினாடி இன்லைன் மாதிரிக்காட்சியை இயக்கவும்';

  @override
  String get mediaPreviewDescription =>
      'ஃபோகஸ் செய்யப்பட்ட, நகர்த்தப்பட்ட அல்லது நீண்ட நேரம் அழுத்தப்பட்ட கார்டுகளில் 30-வினாடி இன்லைன் மாதிரிக்காட்சியை இயக்கவும்';

  @override
  String get previewAudio => 'முன்னோட்ட ஆடியோ';

  @override
  String get enablePreviewAudio =>
      'டிரெய்லர் மற்றும் எபிசோட் மாதிரிக்காட்சிகளுக்கு ஆடியோவை இயக்கவும்';

  @override
  String get latestMedia => 'சமீபத்திய மீடியா';

  @override
  String get recentlyReleased => 'சமீபத்தில் வெளியானது';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'என் மீடியா';

  @override
  String get myMediaSmall => 'எனது ஊடகம் (சிறியது)';

  @override
  String get continueWatching => 'தொடர்ந்து பார்க்கவும்';

  @override
  String get resumeAudio => 'ஆடியோவை மீண்டும் தொடங்கவும்';

  @override
  String get resumeBooks => 'ரெஸ்யூம் புத்தகங்கள்';

  @override
  String get activeRecordings => 'செயலில் உள்ள பதிவுகள்';

  @override
  String get nextUp => 'அடுத்தது';

  @override
  String get playlists => 'பிளேலிஸ்ட்கள்';

  @override
  String get liveTV => 'நேரலை டிவி';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'முகப்பு பிரிவுகள்';

  @override
  String get resetToDefaults => 'இயல்புநிலைக்கு மீட்டமைக்கவும்';

  @override
  String get homeRowPosterSize => 'முகப்பு வரிசை போஸ்டர் அளவு';

  @override
  String get perRowImageTypeSelection => 'ஒவ்வொரு வரிசை பட வகை தேர்வு';

  @override
  String get configureImageTypeForEachRow =>
      'ஒவ்வொரு இயக்கப்பட்ட முகப்பு வரிசைக்கும் பட வகையை உள்ளமைக்கவும்';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'தொடர்ந்து பார்த்தல் மற்றும் அடுத்ததை ஒன்றிணைக்கவும்';

  @override
  String get combineBothRows =>
      'இரண்டு வரிசைகளையும் ஒரு முகப்புப் பிரிவில் இணைக்கவும்';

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
  String get fullScreenRows => 'விரிவாக்கப்பட்ட முகப்பு வரிசைகள்';

  @override
  String get fullScreenRowsDescription =>
      'ஒரு திரைக்கு 1 முகப்பு வரிசை என வரம்பிடும்';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'ஒவ்வொரு வரிசை பட வகை';

  @override
  String get perRowSettings => 'ஒரு வரிசை அமைப்புகள்';

  @override
  String get autoLogin => 'தானியங்கு உள்நுழைவு';

  @override
  String get lastUser => 'கடைசி பயனர்';

  @override
  String get currentUser => 'தற்போதைய பயனர்';

  @override
  String get alwaysAuthenticate => 'எப்போதும் அங்கீகரிக்கவும்';

  @override
  String get requirePasswordWithToken =>
      'சேமிக்கப்பட்ட டோக்கனுடன் கூட கடவுச்சொல் தேவை';

  @override
  String get confirmExit => 'வெளியேறுவதை உறுதிப்படுத்தவும்';

  @override
  String get showConfirmationBeforeExiting =>
      'வெளியேறும் முன் உறுதிப்படுத்தலைக் காட்டு';

  @override
  String get blockContentWithRatings =>
      'பின்வரும் மதிப்பீடுகளுடன் உள்ளடக்கத்தைத் தடு:';

  @override
  String get noContentRatingsFound =>
      'இந்த சர்வரில் இதுவரை உள்ளடக்க மதிப்பீடுகள் எதுவும் கண்டறியப்படவில்லை.';

  @override
  String get couldNotLoadServerRatings =>
      'சேவையக மதிப்பீடுகளை ஏற்ற முடியவில்லை. சேமிக்கப்பட்ட மதிப்பீடுகளை மட்டுமே காட்டுகிறது.';

  @override
  String get couldNotRefreshRatings =>
      'சேவையகத்திலிருந்து மதிப்பீடுகளைப் புதுப்பிக்க முடியவில்லை. சேமித்த மதிப்பீடுகளைக் காட்டுகிறது.';

  @override
  String get enablePinCode => 'பின் குறியீட்டை இயக்கவும்';

  @override
  String get requirePinToAccess => 'உங்கள் கணக்கை அணுக பின் தேவை';

  @override
  String get changePin => 'பின்னை மாற்றவும்';

  @override
  String get setNewPinCode => 'புதிய பின் குறியீட்டை அமைக்கவும்';

  @override
  String get removePin => 'பின்னை அகற்று';

  @override
  String get removePinProtection => 'பின் குறியீடு பாதுகாப்பை அகற்று';

  @override
  String get screensaver => 'ஸ்கிரீன்சேவர்';

  @override
  String get inAppScreensaver => 'இன்-ஆப் ஸ்கிரீன்சேவர்';

  @override
  String get enableBuiltInScreensaver =>
      'உள்ளமைக்கப்பட்ட ஸ்கிரீன்சேவரை இயக்கவும்';

  @override
  String get mode => 'பயன்முறை';

  @override
  String get libraryArt => 'நூலக கலை';

  @override
  String get logo => 'சின்னம்';

  @override
  String get clock => 'கடிகாரம்';

  @override
  String get timeout => 'நேரம் முடிந்தது';

  @override
  String minutesShort(int minutes) {
    return '$minutes நிமி';
  }

  @override
  String get dimmingLevel => 'மங்கலான நிலை';

  @override
  String get maxAgeRating => 'அதிகபட்ச வயது மதிப்பீடு';

  @override
  String get any => 'ஏதேனும்';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'வயது மதிப்பீடு தேவை';

  @override
  String get onlyShowRatedContent =>
      'மதிப்பிடப்பட்ட உள்ளடக்கத்தை மட்டும் காட்டு';

  @override
  String get showClock => 'கடிகாரத்தைக் காட்டு';

  @override
  String get displayClockDuringScreensaver =>
      'ஸ்கிரீன்சேவரின் போது காட்சி கடிகாரம்';

  @override
  String get clockModeStatic => 'நிலையானது';

  @override
  String get clockModeBouncing => 'துள்ளுவது';

  @override
  String get rottenTomatoesCritics => 'அழுகிய தக்காளி (விமர்சகர்கள்)';

  @override
  String get rottenTomatoesAudience => 'அழுகிய தக்காளி (பார்வையாளர்கள்)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'மெட்டாக்ரிடிக்';

  @override
  String get metacriticUser => 'மெட்டாக்ரிடிக் (பயனர்)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'கடிதப்பெட்டி';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'அனிலிஸ்ட்';

  @override
  String get communityRating => 'சமூக மதிப்பீடு';

  @override
  String get ratings => 'மதிப்பீடுகள்';

  @override
  String get additionalRatings => 'கூடுதல் மதிப்பீடுகள்';

  @override
  String get showMdbListAndTmdbRatings =>
      'MDBList மற்றும் TMDB மதிப்பீடுகளைக் காட்டு';

  @override
  String get ratingLabels => 'மதிப்பீடு லேபிள்கள்';

  @override
  String get showLabelsNextToIcons =>
      'ரேட்டிங் ஐகான்களுக்கு அடுத்துள்ள லேபிள்களைக் காட்டு';

  @override
  String get ratingBadges => 'ரேட்டிங் பேட்ஜ்கள்';

  @override
  String get showDecorativeBadges =>
      'மதிப்பீடுகளுக்குப் பின்னால் அலங்கார பேட்ஜ்களைக் காட்டு';

  @override
  String get episodeRatings => 'அத்தியாய மதிப்பீடுகள்';

  @override
  String get showRatingsOnEpisodes =>
      'தனிப்பட்ட அத்தியாயங்களில் மதிப்பீடுகளைக் காட்டு';

  @override
  String get ratingSources => 'மதிப்பீட்டு ஆதாரங்கள்';

  @override
  String get ratingSourcesDescription =>
      'ஆப்ஸ் முழுவதும் காட்டப்படும் மதிப்பீட்டு ஆதாரங்களை இயக்கி மறுவரிசைப்படுத்தவும்';

  @override
  String get pluginLabel => 'Moonbase செருகுநிரல்';

  @override
  String get pluginDetected => 'செருகுநிரல் கண்டறியப்பட்டது';

  @override
  String get pluginNotDetected => 'செருகுநிரல் கண்டறியப்படவில்லை';

  @override
  String get pluginDetectedDescription =>
      'சர்வர் செருகுநிரல் கண்டறியப்பட்டது. முதல் முறையாக செருகுநிரல் கண்டறியப்படும்போது ஒத்திசைவு தானாகவே இயக்கப்படும்.';

  @override
  String get pluginNotDetectedDescription =>
      'சர்வர் செருகுநிரல் தற்போது கண்டறியப்படவில்லை. உள்ளூர் அமைப்புகள் இன்னும் சேமித்த மதிப்புகள் அல்லது உள்ளமைக்கப்பட்ட இயல்புநிலைகளைப் பயன்படுத்துகின்றன.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nபதிப்பு: $version';
  }

  @override
  String get availableServices => 'கிடைக்கும் சேவைகள்';

  @override
  String get serverPluginSync => 'சர்வர் செருகுநிரல் ஒத்திசைவு';

  @override
  String get syncSettingsWithPlugin =>
      'சேவையக செருகுநிரலுடன் அமைப்புகளை ஒத்திசைக்கவும்';

  @override
  String get whatSyncControls => 'என்ன ஒத்திசைவு கட்டுப்பாடுகள்';

  @override
  String get syncControlsDescription =>
      'செருகுநிரல்-ஆதரவு அமைப்புகள் சேவையகத்திற்குத் தள்ளப்பட்டு இழுக்கப்படுவதை மட்டுமே ஒத்திசைவு கட்டுப்படுத்துகிறது. செருகுநிரல் ஒத்திசைவு இயக்கப்பட்டிருக்கும் போது சுயவிவரத் தேர்வு மற்றும் சுயவிவர ஒத்திசைவு செயல்கள் தனிப்பயனாக்குதல் அமைப்புகளில் இருக்கும்.';

  @override
  String get recentRequests => 'சமீபத்திய கோரிக்கைகள்';

  @override
  String get recentlyAdded => 'சமீபத்தில் சேர்க்கப்பட்டது';

  @override
  String get trending => 'டிரெண்டிங்';

  @override
  String get popularMovies => 'பிரபலமான திரைப்படங்கள்';

  @override
  String get movieGenres => 'திரைப்பட வகைகள்';

  @override
  String get upcomingMovies => 'வரவிருக்கும் திரைப்படங்கள்';

  @override
  String get studios => 'ஸ்டுடியோக்கள்';

  @override
  String get popularSeries => 'பிரபலமான தொடர்';

  @override
  String get seriesGenres => 'தொடர் வகைகள்';

  @override
  String get upcomingSeries => 'வரவிருக்கும் தொடர்';

  @override
  String get networks => 'நெட்வொர்க்குகள்';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'கண்டறியவும்';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'வரிசைகளை இயல்புநிலைக்கு மீட்டமைக்கவும்';

  @override
  String get enableSeerr => '\"கண்டறியவும்\" ஐ இயக்கு';

  @override
  String get showSeerrInNavigation =>
      'வழிசெலுத்தலில் \"கண்டறியவும்\" ஐக் காட்டு (சர்வரில் அமைக்கப்பட வேண்டும்)';

  @override
  String get seerrUnavailable =>
      'சர்வரில் \"கண்டறியவும்\" முடக்கப்பட்டுள்ளதால் கிடைக்கவில்லை.';

  @override
  String get nsfwFilter => 'NSFW வடிகட்டி';

  @override
  String get hideAdultContent =>
      'முடிவுகளில் வயது வந்தோருக்கான உள்ளடக்கத்தை மறை';

  @override
  String get seerrNotificationsSection => 'அறிவிப்புகள்';

  @override
  String get seerrNotifyNewRequestsTitle => 'புதிய கோரிக்கை அறிவிப்புகள்';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'யாராவது கோரிக்கை சமர்ப்பிக்கும்போது எனக்கு அறிவிக்கவும்';

  @override
  String get seerrNotifyLibraryAddedTitle => 'கோரிக்கை புதுப்பிப்புகள்';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'அங்கீகரிக்கப்பட்டது, நிராகரிக்கப்பட்டது மற்றும் உங்கள் நூலகத்தில் சேர்க்கப்பட்டது';

  @override
  String get seerrNotifyIssuesTitle => 'சிக்கல் புதுப்பிப்புகள்';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'புதிய சிக்கல்கள், பதில்கள் மற்றும் தீர்வுகள்';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'உள்நுழைந்துள்ளவர்: $username';
  }

  @override
  String get discoverRows => '\"கண்டறியவும்\" பக்கம்';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Choose the rows to show on the Discover page. Drag to reorder. Your order follows you to your other devices.';

  @override
  String get discoverRowsDescription =>
      '\"கண்டறியவும்\" பக்கத்தில் காட்ட வேண்டிய வரிசைகளைத் தேர்ந்தெடுக்கவும். வரிசையை மாற்ற இழுக்கவும்.';

  @override
  String get enabled => 'இயக்கப்பட்டது';

  @override
  String get hidden => 'மறைக்கப்பட்டது';

  @override
  String get aboutTitle => 'பற்றி';

  @override
  String versionValue(String version) {
    return 'பதிப்பு $version';
  }

  @override
  String get openSourceLicenses => 'திறந்த மூல உரிமங்கள்';

  @override
  String get sourceCode => 'மூல குறியீடு';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'இப்போது புதுப்பிப்புகளைச் சரிபார்க்கவும்';

  @override
  String get checksLatestDesktopRelease =>
      'இந்த தளத்திற்கான சமீபத்திய டெஸ்க்டாப் வெளியீட்டை சரிபார்க்கிறது';

  @override
  String get youAreUpToDate => 'நீங்கள் புதுப்பித்த நிலையில் உள்ளீர்கள்.';

  @override
  String get couldNotCheckForUpdates =>
      'இப்போது புதுப்பிப்புகளைச் சரிபார்க்க முடியவில்லை.';

  @override
  String get noCompatibleUpdate =>
      'இந்த இயங்குதளத்திற்கு இணக்கமான புதுப்பிப்பு தொகுப்பு எதுவும் இல்லை.';

  @override
  String get updateChecksNotSupported =>
      'இந்த பிளாட்ஃபார்மில் புதுப்பிப்பு சரிபார்ப்புகள் ஆதரிக்கப்படவில்லை.';

  @override
  String get updateNotificationsDisabled =>
      'புதுப்பிப்பு அறிவிப்புகள் முடக்கப்பட்டுள்ளன.';

  @override
  String get pleaseWaitBeforeChecking =>
      'மீண்டும் சரிபார்க்கும் முன் காத்திருக்கவும்.';

  @override
  String get latestUpdateAlreadyShown =>
      'சமீபத்திய புதுப்பிப்பு ஏற்கனவே காட்டப்பட்டது.';

  @override
  String get updateAvailable => 'புதுப்பிப்பு கிடைக்கிறது.';

  @override
  String updateAvailableVersion(String version) {
    return 'புதுப்பிப்பு கிடைக்கிறது: v$version';
  }

  @override
  String get updateNotifications => 'அறிவிப்புகளைப் புதுப்பிக்கவும்';

  @override
  String get showWhenUpdatesAvailable =>
      'புதுப்பிப்புகள் எப்போது கிடைக்கும் என்பதைக் காட்டு';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version கிடைக்கிறது';
  }

  @override
  String get readReleaseNotes => 'வெளியீட்டு குறிப்புகளைப் படிக்கவும்';

  @override
  String get downloadingUpdate => 'புதுப்பிப்பைப் பதிவிறக்குகிறது...';

  @override
  String get updateDownloadFailed =>
      'புதுப்பித்தல் பதிவிறக்கம் தோல்வியடைந்தது. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get openReleasesPage => 'வெளியீடுகள் பக்கத்தைத் திறக்கவும்';

  @override
  String get navigation => 'வழிசெலுத்தல்';

  @override
  String get watchedIndicatorsBackdrops =>
      'குறிகாட்டிகள், பின்புலங்களைப் பார்த்தேன்';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'கவனம் செலுத்தும் வண்ணம், பார்த்த குறிகாட்டிகள், பின்புலங்கள்';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar பாணி, கருவிப்பட்டி பொத்தான்கள், தோற்றம்';

  @override
  String get reorderToggleHomeRows =>
      'முகப்பு வரிசைகளை மறுவரிசைப்படுத்தி மாற்றவும்';

  @override
  String get featuredContentAppearance => 'சிறப்பு உள்ளடக்கம், தோற்றம்';

  @override
  String get posterSizeImageTypeFolderView =>
      'சுவரொட்டி அளவு, படத்தின் வகை, கோப்புறை காட்சி';

  @override
  String get mdbListTmdbRatingSources =>
      'MDBList, TMDB மற்றும் மதிப்பீட்டு ஆதாரங்கள்';

  @override
  String get storageLimit => 'சேமிப்பு வரம்பு';

  @override
  String get noLimit => 'வரம்பு இல்லை';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'படக் கேச் வரம்பு';

  @override
  String get clearImageCache => 'படக் கேசை அழி';

  @override
  String get imageCacheCleared => 'படக் கேச் அழிக்கப்பட்டது';

  @override
  String get clear => 'அழி';

  @override
  String get browse => 'உலாவவும்';

  @override
  String get seerr => 'கண்டறியவும்';

  @override
  String get noResults => 'முடிவுகள் இல்லை';

  @override
  String get seerrAvailableStatus => 'கிடைக்கும்';

  @override
  String get seerrRequestedStatus => 'கோரப்பட்டது';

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
    return 'பதிவிறக்குகிறது · $percent%';
  }

  @override
  String get seerrImportingStatus => 'இறக்குமதி செய்கிறது';

  @override
  String itemsCount(int count) {
    return '$count உருப்படிகள்';
  }

  @override
  String get seerrSettings => '\"கண்டறியவும்\" அமைப்புகள்';

  @override
  String get requestMore => 'மேலும் கோரிக்கை';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'கோரிக்கை';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'கோரிக்கையை ரத்துசெய்';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Moon TV இல் விளையாடு';

  @override
  String requestedByName(String name) {
    return '$name கோரியுள்ளார்';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'ஒப்புதல்';

  @override
  String get declineAction => 'நிராகரி';

  @override
  String get similar => 'ஒத்த';

  @override
  String get recommendations => 'பரிந்துரைகள்';

  @override
  String cancelRequestForTitle(String title) {
    return '\"$title\" க்கான கோரிக்கையை ரத்துசெய்யவா?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '\"$title\" க்கான $count கோரிக்கைகளை ரத்துசெய்யவா?';
  }

  @override
  String get keep => 'வைத்துக்கொள்';

  @override
  String get itemNotFoundInLibrary =>
      'உங்கள் Moon TV நூலகத்தில் உருப்படி இல்லை';

  @override
  String get errorSearchingLibrary => 'நூலகத்தைத் தேடுவதில் பிழை';

  @override
  String budgetAmount(String amount) {
    return 'பட்ஜெட்: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'வருவாய்: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return '$type கோரவும்';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'கோரிக்கையை சமர்ப்பிக்கவும்';

  @override
  String get allSeasons => 'அனைத்து பருவங்களும்';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'மேம்பட்ட விருப்பங்கள்';

  @override
  String get noServiceServersConfigured =>
      'சேவை சேவையகங்கள் எதுவும் கட்டமைக்கப்படவில்லை';

  @override
  String get server => 'சேவையகம்';

  @override
  String get qualityProfile => 'தரமான சுயவிவரம்';

  @override
  String get rootFolder => 'ரூட் கோப்புறை';

  @override
  String get showMore => 'மேலும் காட்டு';

  @override
  String get appearances => 'தோற்றங்கள்';

  @override
  String get crewSection => 'குழுவினர்';

  @override
  String ageValue(int age) {
    return 'வயது $age';
  }

  @override
  String get noRequests => 'கோரிக்கைகள் இல்லை';

  @override
  String get pendingStatus => 'நிலுவையில் உள்ளது';

  @override
  String get declinedStatus => 'நிராகரிக்கப்பட்டது';

  @override
  String get partiallyAvailable => 'ஓரளவு கிடைக்கும்';

  @override
  String get downloadingStatus => 'பதிவிறக்குகிறது';

  @override
  String get approvedStatus => 'அங்கீகரிக்கப்பட்டது';

  @override
  String get notRequestedStatus => 'கோரப்படவில்லை';

  @override
  String get blocklistedStatus => 'தடைப்பட்டியலில்';

  @override
  String get deletedStatus => 'நீக்கப்பட்டது';

  @override
  String get failedStatus => 'தோல்வி';

  @override
  String get processingStatus => 'செயலாக்கத்தில்';

  @override
  String modifiedByName(String name) {
    return '$name மாற்றியுள்ளார்';
  }

  @override
  String get completedStatus => 'முடிந்தது';

  @override
  String get requestErrorDuplicate => 'இந்தத் தலைப்பு ஏற்கனவே கோரப்பட்டுள்ளது';

  @override
  String get requestErrorQuota => 'கோரிக்கை வரம்பை எட்டிவிட்டது';

  @override
  String get requestErrorBlocklisted =>
      'இந்தத் தலைப்பு தடுப்புப்பட்டியலில் உள்ளது';

  @override
  String get requestErrorNoSeasons => 'கோர எந்த சீசனும் மீதமில்லை';

  @override
  String get requestErrorPermission =>
      'இந்தக் கோரிக்கையை வைக்க உங்களுக்கு அனுமதி இல்லை';

  @override
  String get seerrRequestsTitle => 'கோரிக்கைகள்';

  @override
  String get seerrIssuesTitle => 'சிக்கல்கள்';

  @override
  String get sortNewest => 'புதியவை முதலில்';

  @override
  String get sortLastModified => 'கடைசியாக மாற்றியவை';

  @override
  String get noIssues => 'சிக்கல்கள் எதுவும் இல்லை';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$limit திரைப்படக் கோரிக்கைகளில் $remaining மீதம்';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$limit சீசன் கோரிக்கைகளில் $remaining மீதம்';
  }

  @override
  String partOfCollectionName(String name) {
    return '$name இன் ஒரு பகுதி';
  }

  @override
  String get viewCollection => 'தொகுப்பைப் பார்';

  @override
  String get requestCollection => 'தொகுப்பைக் கோரவும்';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total திரைப்படங்கள் · $available கிடைக்கின்றன';
  }

  @override
  String requestMoviesCount(int count) {
    return '$count திரைப்படங்களைக் கோரவும்';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$total இல் $current கோரப்படுகிறது...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count திரைப்படங்கள் கோரப்பட்டன';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$total திரைப்படங்களில் $ok கோரப்பட்டன';
  }

  @override
  String get collectionAllRequested =>
      'எல்லாத் திரைப்படங்களும் ஏற்கனவே கிடைக்கின்றன அல்லது கோரப்பட்டுள்ளன';

  @override
  String get reportIssue => 'சிக்கலைப் புகாரளி';

  @override
  String get issueTypeVideo => 'வீடியோ';

  @override
  String get issueTypeAudio => 'ஆடியோ';

  @override
  String get whatsWrong => 'என்ன பிரச்சினை?';

  @override
  String get allEpisodes => 'எல்லா அத்தியாயங்களும்';

  @override
  String get episode => 'அத்தியாயம்';

  @override
  String get openStatus => 'திறந்துள்ளது';

  @override
  String get resolvedStatus => 'தீர்க்கப்பட்டது';

  @override
  String get resolveAction => 'தீர்';

  @override
  String get reopenAction => 'மீண்டும் திற';

  @override
  String reportedByName(String name) {
    return '$name புகாரளித்துள்ளார்';
  }

  @override
  String commentsCount(int count) {
    return '$count கருத்துகள்';
  }

  @override
  String get addComment => 'கருத்தைச் சேர்க்கவும்';

  @override
  String get deleteIssueConfirm => 'இந்தச் சிக்கலை நீக்கவா?';

  @override
  String get submitReport => 'புகாரைச் சமர்ப்பி';

  @override
  String get tmdbScore => 'TMDB மதிப்பெண்';

  @override
  String get releaseDateLabel => 'வெளியீட்டு தேதி';

  @override
  String get firstAirDateLabel => 'முதல் ஒளிபரப்பு தேதி';

  @override
  String get revenueLabel => 'வருவாய்';

  @override
  String get runtimeLabel => 'இயக்க நேரம்';

  @override
  String get budgetLabel => 'பட்ஜெட்';

  @override
  String get originalLanguageLabel => 'அசல் மொழி';

  @override
  String get seasonsLabel => 'சீசன்கள்';

  @override
  String get episodesLabel => 'அத்தியாயங்கள்';

  @override
  String get access => 'அணுகல்';

  @override
  String get add => 'சேர்';

  @override
  String get address => 'முகவரி';

  @override
  String get analytics => 'பகுப்பாய்வு';

  @override
  String get catalog => 'பட்டியல்';

  @override
  String get content => 'உள்ளடக்கம்';

  @override
  String get copy => 'நகலெடுக்கவும்';

  @override
  String get create => 'உருவாக்கு';

  @override
  String get disable => 'முடக்கு';

  @override
  String get done => 'முடிந்தது';

  @override
  String get edit => 'திருத்து';

  @override
  String get encoding => 'குறியாக்கம்';

  @override
  String get error => 'பிழை';

  @override
  String get forward => 'முன்னோக்கி';

  @override
  String get general => 'பொது';

  @override
  String get go => 'போ';

  @override
  String get install => 'நிறுவவும்';

  @override
  String get installed => 'நிறுவப்பட்டது';

  @override
  String get interval => 'இடைவெளி';

  @override
  String get name => 'பெயர்';

  @override
  String get networking => 'நெட்வொர்க்கிங்';

  @override
  String get next => 'அடுத்து';

  @override
  String get path => 'பாதை';

  @override
  String get paused => 'இடைநிறுத்தப்பட்டது';

  @override
  String get permissions => 'அனுமதிகள்';

  @override
  String get play => 'இயக்கு';

  @override
  String get pause => 'இடைநிறுத்து';

  @override
  String get processing => 'செயலாக்கம்';

  @override
  String get profile => 'சுயவிவரம்';

  @override
  String get provider => 'வழங்குபவர்';

  @override
  String get refresh => 'புதுப்பிக்கவும்';

  @override
  String get remote => 'ரிமோட்';

  @override
  String get rename => 'மறுபெயரிடவும்';

  @override
  String get revoke => 'திரும்பப் பெறு';

  @override
  String get role => 'பங்கு';

  @override
  String get root => 'வேர்';

  @override
  String get run => 'ஓடவும்';

  @override
  String get search => 'தேடு';

  @override
  String get select => 'தேர்ந்தெடு';

  @override
  String get send => 'அனுப்பு';

  @override
  String get sessions => 'அமர்வுகள்';

  @override
  String get set => 'அமைக்கவும்';

  @override
  String get status => 'நிலை';

  @override
  String get stop => 'நிறுத்து';

  @override
  String get streaming => 'ஸ்ட்ரீமிங்';

  @override
  String get time => 'நேரம்';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'நிறுவல் நீக்கவும்';

  @override
  String get up => 'மேலே';

  @override
  String get update => 'புதுப்பிக்கவும்';

  @override
  String get upload => 'பதிவேற்றவும்';

  @override
  String get unmute => 'ஒலியடக்கவும்';

  @override
  String get mute => 'ஒலியடக்கு';

  @override
  String get branding => 'பிராண்டிங்';

  @override
  String get adminDrawerDashboard => 'டாஷ்போர்டு';

  @override
  String get adminDrawerAnalytics => 'பகுப்பாய்வு';

  @override
  String get adminDrawerSettings => 'அமைப்புகள்';

  @override
  String get adminDrawerBranding => 'பிராண்டிங்';

  @override
  String get adminDrawerUsers => 'பயனர்கள்';

  @override
  String get adminDrawerLibraries => 'நூலகங்கள்';

  @override
  String get adminDrawerDisplay => 'காட்சி';

  @override
  String get adminDrawerMetadata => 'மெட்டாடேட்டா';

  @override
  String get adminDrawerNfo => 'NFO அமைப்புகள்';

  @override
  String get adminDrawerTranscoding => 'டிரான்ஸ்கோடிங்';

  @override
  String get adminDrawerResume => 'தொடர்க';

  @override
  String get adminDrawerStreaming => 'ஸ்ட்ரீமிங்';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'சாதனங்கள்';

  @override
  String get adminDrawerActivity => 'செயல்பாடு';

  @override
  String get adminDrawerNetworking => 'நெட்வொர்க்கிங்';

  @override
  String get adminDrawerApiKeys => 'API விசைகள்';

  @override
  String get adminDrawerBackups => 'காப்புப்பிரதிகள்';

  @override
  String get adminDrawerLogs => 'பதிவுகள்';

  @override
  String get adminDrawerScheduledTasks => 'திட்டமிடப்பட்ட பணிகள்';

  @override
  String get adminDrawerPlugins => 'செருகுநிரல்கள்';

  @override
  String get adminDrawerRepositories => 'களஞ்சியங்கள்';

  @override
  String get adminDrawerLiveTv => 'நேரலை டிவி';

  @override
  String get adminExitTooltip => 'நிர்வாகி வெளியேறு';

  @override
  String get adminDashboardLoadFailed => 'டாஷ்போர்டை ஏற்ற முடியவில்லை';

  @override
  String get adminMediaOverview => 'ஊடக கண்ணோட்டம்';

  @override
  String get adminMediaTotalsError =>
      'சர்வர் மீடியா மொத்தத்தை ஏற்ற முடியவில்லை.';

  @override
  String get adminMediaOverviewSubtitle =>
      'இந்த சர்வரில் எவ்வளவு உள்ளடக்கம் உள்ளது என்பதை விரைவாகப் படிக்கவும்.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'செருகுநிரல் புதுப்பிப்புகள் கிடைக்கின்றன: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'மறுதொடக்கம் தேவைப்படும் செருகுநிரல்கள்: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'தோல்வியடைந்த திட்டமிட்ட பணிகள்: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'சமீபத்திய எச்சரிக்கை/பிழை பதிவுகள்: $count';
  }

  @override
  String get analyticsMediaDistribution => 'ஊடக விநியோகம்';

  @override
  String get analyticsVideoCodecs => 'வீடியோ கோடெக்குகள்';

  @override
  String get analyticsAudioCodecs => 'ஆடியோ கோடெக்குகள்';

  @override
  String get analyticsContainers => 'கொள்கலன்கள்';

  @override
  String get analyticsTopGenres => 'சிறந்த வகைகள்';

  @override
  String get analyticsReleaseYears => 'வெளியீட்டு ஆண்டுகள்';

  @override
  String get analyticsContentRatings => 'உள்ளடக்க மதிப்பீடுகள்';

  @override
  String get analyticsRuntimeBuckets => 'இயக்க நேர வாளிகள்';

  @override
  String get analyticsFileFormats => 'கோப்பு வடிவங்கள்';

  @override
  String get analyticsNoData => 'தரவு எதுவும் கிடைக்கவில்லை.';

  @override
  String get adminServerInfo => 'சர்வர் தகவல்';

  @override
  String get adminRestartPending => 'மறுதொடக்கம் நிலுவையில் உள்ளது';

  @override
  String get adminServerPaths => 'சேவையக பாதைகள்';

  @override
  String get adminServerActions => 'சேவையக நடவடிக்கைகள்';

  @override
  String get adminRestartServer => 'சேவையகத்தை மறுதொடக்கம் செய்யுங்கள்';

  @override
  String get adminShutdownServer => 'பணிநிறுத்தம் சர்வர்';

  @override
  String get adminScanLibraries => 'நூலகங்களை ஸ்கேன் செய்யவும்';

  @override
  String get adminLibraryScanStarted => 'லைப்ரரி ஸ்கேன் தொடங்கியது';

  @override
  String errorGeneric(String error) {
    return 'பிழை: $error';
  }

  @override
  String get adminServerRebootInProgress => 'சேவையக மறுதொடக்கம் செயலில் உள்ளது';

  @override
  String get adminServerRebootMessage =>
      'சேவையக மறுதொடக்கம் செயலில் உள்ளது, Moon TV ஐ மீண்டும் தொடங்கவும்';

  @override
  String get adminActiveSessions => 'செயலில் உள்ள அமர்வுகள்';

  @override
  String get adminSessionsLoadFailed => 'அமர்வுகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminNoActiveSessions => 'செயலில் அமர்வுகள் இல்லை';

  @override
  String get adminRecentActivity => 'சமீபத்திய செயல்பாடு';

  @override
  String get adminNoRecentActivity => 'சமீபத்திய செயல்பாடு இல்லை';

  @override
  String adminCommandFailed(String error) {
    return 'கட்டளை தோல்வியடைந்தது: $error';
  }

  @override
  String get adminSendMessage => 'செய்தி அனுப்பு';

  @override
  String get adminMessageTextHint => 'செய்தி உரை';

  @override
  String get adminSetVolume => 'தொகுதி அமைக்கவும்';

  @override
  String get sessionPrev => 'முந்தைய';

  @override
  String get sessionRewind => 'ரீவைண்ட்';

  @override
  String get sessionForward => 'முன்னோக்கி';

  @override
  String get sessionNext => 'அடுத்து';

  @override
  String get sessionVolumeDown => 'தொகுதி –';

  @override
  String get sessionVolumeUp => 'தொகுதி +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'இப்போது விளையாடுகிறது';

  @override
  String get volume => 'ஒலியளவு';

  @override
  String get actions => 'செயல்கள்';

  @override
  String get videoCodec => 'வீடியோ கோடெக்';

  @override
  String get audioCodec => 'ஆடியோ கோடெக்';

  @override
  String get hwAccel => 'HW முடுக்கம்';

  @override
  String get completion => 'நிறைவு';

  @override
  String get direct => 'நேரடி';

  @override
  String get adminDisconnect => 'துண்டிக்கவும்';

  @override
  String get failedToLoad => 'ஏற்றுவதில் தோல்வி';

  @override
  String get adminClearDates => 'தெளிவான தேதிகள்';

  @override
  String get adminActivitySeverityAll => 'எல்லா தீவிரநிலைகளும்';

  @override
  String get adminActivityDateRange => 'தேதி வரம்பு';

  @override
  String adminActivityLoadFailed(String error) {
    return 'செயல்பாட்டுப் பதிவை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminNoActivityEntries => 'செயல்பாடு உள்ளீடுகள் இல்லை';

  @override
  String get adminEditDeviceName => 'சாதனத்தின் பெயரைத் திருத்தவும்';

  @override
  String get adminCustomName => 'விருப்ப பெயர்';

  @override
  String get adminDeviceNameUpdated => 'சாதனத்தின் பெயர் புதுப்பிக்கப்பட்டது';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'சாதனத்தைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String get adminDeleteDevice => 'சாதனத்தை நீக்கு';

  @override
  String get adminDeviceDeleted => 'சாதனம் நீக்கப்பட்டது';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'சாதனத்தை நீக்க முடியவில்லை: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return '\'$name\' சாதனத்தை அகற்றவா? இந்தச் சாதனத்தில் பயனர் மீண்டும் உள்நுழைய வேண்டியிருக்கும்.';
  }

  @override
  String get adminDeleteAllDevices => 'எல்லா சாதனங்களையும் நீக்கு';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count சாதனங்களை அகற்றவா? பாதிக்கப்படும் பயனர்கள் மீண்டும் உள்நுழைய வேண்டியிருக்கும். உங்கள் தற்போதைய சாதனம் பாதிக்கப்படாது.';
  }

  @override
  String get adminDevicesDeletedAll => 'சாதனங்கள் அகற்றப்பட்டன';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'சில சாதனங்கள் அகற்றப்பட்டன; $count அகற்ற முடியவில்லை.';
  }

  @override
  String get adminDevicesLoadFailed => 'சாதனங்களை ஏற்ற முடியவில்லை';

  @override
  String get adminSearchDevices => 'தேடல் சாதனங்கள்';

  @override
  String get adminThisDevice => 'இந்த சாதனம்';

  @override
  String get adminEditName => 'பெயரைத் திருத்தவும்';

  @override
  String get adminLibrariesLoadFailed => 'நூலகங்களை ஏற்றுவதில் தோல்வி';

  @override
  String get adminNoLibraries => 'நூலகங்கள் எதுவும் கட்டமைக்கப்படவில்லை';

  @override
  String get adminScanAllLibraries => 'அனைத்து நூலகங்களையும் ஸ்கேன் செய்யவும்';

  @override
  String get adminAddLibrary => 'நூலகத்தைச் சேர்';

  @override
  String adminScanFailed(String error) {
    return 'ஸ்கேனைத் தொடங்க முடியவில்லை: $error';
  }

  @override
  String get adminRenameLibrary => 'நூலகத்திற்கு மறுபெயரிடவும்';

  @override
  String get adminNewName => 'புதிய பெயர்';

  @override
  String adminLibraryRenamed(String name) {
    return 'நூலகம் \"$name\" எனப் பெயர்மாற்றப்பட்டது';
  }

  @override
  String adminRenameFailed(String error) {
    return 'பெயர்மாற்ற முடியவில்லை: $error';
  }

  @override
  String get adminDeleteLibrary => 'நூலகத்தை நீக்கு';

  @override
  String adminLibraryDeleted(String name) {
    return '\"$name\" நூலகம் நீக்கப்பட்டது';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'நூலகத்தை நீக்க முடியவில்லை: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'பாதையைச் சேர்க்க முடியவில்லை: $error';
  }

  @override
  String get adminRemovePath => 'பாதையை அகற்று';

  @override
  String adminRemovePathConfirm(String path) {
    return 'இந்த நூலகத்திலிருந்து \"$path\" ஐ அகற்றவா?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'பாதையை அகற்ற முடியவில்லை: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'நூலக விருப்பங்கள் சேமிக்கப்பட்டன';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'விருப்பங்களைச் சேமிக்க முடியவில்லை: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'நூலகத்தை ஏற்றுவதில் தோல்வி';

  @override
  String get adminNoMediaPaths => 'மீடியா பாதைகள் எதுவும் கட்டமைக்கப்படவில்லை';

  @override
  String get adminAddPath => 'பாதையைச் சேர்க்கவும்';

  @override
  String get adminBrowseFilesystem => 'சர்வர் கோப்பு முறைமையை உலாவுக:';

  @override
  String get adminSaveOptions => 'விருப்பங்களைச் சேமிக்கவும்';

  @override
  String get adminPreferredMetadataLanguage => 'விருப்பமான மெட்டாடேட்டா மொழி';

  @override
  String get adminMetadataLanguageHint => 'எ.கா. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'மெட்டாடேட்டா நாட்டின் குறியீடு';

  @override
  String get adminMetadataCountryHint => 'எ.கா. US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'பாதைகள்';

  @override
  String get adminLibraryTabOptions => 'விருப்பங்கள்';

  @override
  String get adminLibraryTabDownloaders => 'பதிவிறக்கிகள்';

  @override
  String get adminLibMetadataSavers => 'மெட்டாடேட்டா சேமிப்பான்கள்';

  @override
  String get adminLibSubtitleDownloaders => 'வசன வரி பதிவிறக்கிகள்';

  @override
  String get adminLibLyricDownloaders => 'பாடல் வரி பதிவிறக்கிகள்';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'மெட்டாடேட்டா பதிவிறக்கிகள்: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'படம் பெறுவான்கள்: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'இந்த நூலக வகைக்கு இந்த சர்வர் எந்தப் பதிவிறக்கியையும் வழங்கவில்லை.';

  @override
  String get adminLibrarySectionGeneral => 'பொது';

  @override
  String get adminLibrarySectionMetadata => 'மெட்டாடேட்டா';

  @override
  String get adminLibrarySectionEmbedded => 'உள்ளமைந்த தகவல்';

  @override
  String get adminLibrarySectionSubtitles => 'வசன வரிகள்';

  @override
  String get adminLibrarySectionImages => 'படங்கள்';

  @override
  String get adminLibrarySectionSeries => 'தொடர்கள்';

  @override
  String get adminLibrarySectionMusic => 'இசை';

  @override
  String get adminLibrarySectionMovies => 'திரைப்படங்கள்';

  @override
  String get adminLibRealtimeMonitor => 'நிகழ்நேரக் கண்காணிப்பை இயக்கு';

  @override
  String get adminLibRealtimeMonitorHint =>
      'கோப்பு மாற்றங்களைக் கண்டறிந்து தானாகச் செயலாக்கும்.';

  @override
  String get adminLibArchiveMediaFiles =>
      'காப்பகங்களை மீடியா கோப்புகளாகக் கருது';

  @override
  String get adminLibEnablePhotos => 'புகைப்படங்களைக் காட்டு';

  @override
  String get adminLibSaveLocalMetadata =>
      'கலைப்படைப்புகளை மீடியா கோப்புறைகளில் சேமி';

  @override
  String get adminLibRefreshInterval => 'தானியங்கி மெட்டாடேட்டா புதுப்பிப்பு';

  @override
  String get adminLibRefreshNever => 'ஒருபோதும் இல்லை';

  @override
  String get adminLibDefault => 'இயல்பு';

  @override
  String get adminLibDisplayTitle => 'காட்சி';

  @override
  String get adminLibDisplaySection => 'நூலகக் காட்சி';

  @override
  String get adminLibFolderView =>
      'எளிய மீடியா கோப்புறைகளைக் காட்ட கோப்புறைக் காட்சியைக் காட்டு';

  @override
  String get adminLibSpecialsInSeasons =>
      'சிறப்பு அத்தியாயங்களை அவை ஒளிபரப்பான சீசன்களுக்குள் காட்டு';

  @override
  String get adminLibGroupMovies => 'திரைப்படங்களைத் தொகுப்புகளாகக் குழுவாக்கு';

  @override
  String get adminLibGroupShows => 'நிகழ்ச்சிகளைத் தொகுப்புகளாகக் குழுவாக்கு';

  @override
  String get adminLibExternalSuggestions =>
      'பரிந்துரைகளில் வெளிப்புற உள்ளடக்கத்தைக் காட்டு';

  @override
  String get adminLibDateAddedSection => 'சேர்க்கப்பட்ட தேதி நடத்தை';

  @override
  String get adminLibDateAddedLabel =>
      'சேர்க்கப்பட்ட தேதியை இதிலிருந்து பயன்படுத்து';

  @override
  String get adminLibDateAddedImport => 'நூலகத்தில் ஸ்கேன் செய்யப்பட்ட தேதி';

  @override
  String get adminLibDateAddedFile => 'கோப்பு உருவாக்கப்பட்ட தேதி';

  @override
  String get adminLibMetadataTitle => 'மெட்டாடேட்டா மற்றும் படங்கள்';

  @override
  String get adminLibMetadataLangSection => 'விருப்பமான மெட்டாடேட்டா மொழி';

  @override
  String get adminLibChaptersSection => 'அத்தியாயங்கள்';

  @override
  String get adminLibDummyChapterDuration =>
      'போலி அத்தியாய கால அளவு (வினாடிகள்)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'அத்தியாயங்கள் இல்லாத மீடியாவுக்கு உருவாக்கப்படும் அத்தியாயங்களின் நீளம். முடக்க 0 என அமைக்கவும்.';

  @override
  String get adminLibChapterImageResolution => 'அத்தியாயப் படத் தெளிவுத்திறன்';

  @override
  String get adminLibNfoTitle => 'NFO அமைப்புகள்';

  @override
  String get adminLibNfoHelp =>
      'NFO மெட்டாடேட்டா Kodi மற்றும் அது போன்ற கிளையண்டுகளுடன் இணக்கமானது. NFO மெட்டாடேட்டாவைச் சேமிக்கும் எல்லா நூலகங்களுக்கும் இந்த அமைப்புகள் பொருந்தும்.';

  @override
  String get adminLibKodiUser =>
      'NFO கோப்புகளில் பார்த்த தரவைச் சேமிக்க வேண்டிய பயனர்';

  @override
  String get adminLibSaveImagePaths =>
      'NFO கோப்புகளுக்குள் படப் பாதைகளைச் சேமி';

  @override
  String get adminLibPathSubstitution =>
      'NFO படப் பாதைகளுக்கு பாதை மாற்றீட்டை இயக்கு';

  @override
  String get adminLibExtraThumbs =>
      'extrafanart படங்களை extrathumbs கோப்புறைக்கு நகலெடு';

  @override
  String get adminLibNone => 'எதுவுமில்லை';

  @override
  String adminLibRefreshDays(int days) {
    return '$days நாட்கள்';
  }

  @override
  String get adminLibEmbeddedTitles => 'உள்ளமைந்த தலைப்புகளைப் பயன்படுத்து';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'கூடுதல் அம்சங்களுக்கு உள்ளமைந்த தலைப்புகளைப் பயன்படுத்து';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'உள்ளமைந்த அத்தியாயத் தகவலைப் பயன்படுத்து';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'உள்ளமைந்த வசன வரிகளை அனுமதி';

  @override
  String get adminLibEmbeddedAllowAll => 'அனைத்தையும் அனுமதி';

  @override
  String get adminLibEmbeddedAllowText => 'உரை மட்டும்';

  @override
  String get adminLibEmbeddedAllowImage => 'படம் மட்டும்';

  @override
  String get adminLibEmbeddedAllowNone => 'எதுவுமில்லை';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'உள்ளமைந்த வசன வரிகள் இருந்தால் பதிவிறக்கத்தைத் தவிர்';

  @override
  String get adminLibSkipIfAudioMatches =>
      'ஆடியோ தடம் பதிவிறக்க மொழியுடன் பொருந்தினால் பதிவிறக்கத்தைத் தவிர்';

  @override
  String get adminLibRequirePerfectMatch =>
      'வசன வரி முழுமையாகப் பொருந்த வேண்டும்';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'வசன வரிகளை மீடியா கோப்புறைகளில் சேமி';

  @override
  String get adminLibChapterImageExtraction =>
      'அத்தியாயப் படங்களைப் பிரித்தெடு';

  @override
  String get adminLibChapterImagesDuringScan =>
      'நூலக ஸ்கேனின்போது அத்தியாயப் படங்களைப் பிரித்தெடு';

  @override
  String get adminLibTrickplayExtraction =>
      'Trickplay படப் பிரித்தெடுத்தலை இயக்கு';

  @override
  String get adminLibTrickplayDuringScan =>
      'நூலக ஸ்கேனின்போது Trickplay படங்களைப் பிரித்தெடு';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Trickplay படங்களை மீடியா கோப்புறைகளில் சேமி';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'பல கோப்புறைகளில் பரவியுள்ள தொடர்களைத் தானாக இணை';

  @override
  String get adminLibSeasonZeroName => 'பூஜ்ஜிய சீசன் காட்சிப் பெயர்';

  @override
  String get adminLibLufsScan => 'ஆடியோ சீரமைப்புக்கான LUFS ஸ்கேனை இயக்கு';

  @override
  String get adminLibPreferNonstandardArtist =>
      'தரமற்ற கலைஞர்கள் குறிச்சொல்லை விரும்பு';

  @override
  String get adminLibAutoAddToCollection =>
      'திரைப்படங்களைத் தொகுப்புகளில் தானாகச் சேர்';

  @override
  String get adminLibraryNameRequired => 'நூலகத்தின் பெயர் தேவை';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'நூலகத்தை உருவாக்க முடியவில்லை: $error';
  }

  @override
  String get adminLibraryName => 'நூலகத்தின் பெயர்';

  @override
  String get adminSelectedPaths => 'தேர்ந்தெடுக்கப்பட்ட பாதைகள்:';

  @override
  String get adminNoPathsAdded =>
      'பாதைகள் எதுவும் சேர்க்கப்படவில்லை (பின்னர் சேர்க்கலாம்)';

  @override
  String get adminCreateLibrary => 'நூலகத்தை உருவாக்கவும்';

  @override
  String get paths => 'பாதைகள்:';

  @override
  String get adminDisableUser => 'பயனரை முடக்கு';

  @override
  String get adminEnableUser => 'பயனரை இயக்கு';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name ஐ முடக்கவா? அவரால் உள்நுழைய முடியாது.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name ஐ இயக்கவா? அவர் மீண்டும் உள்நுழைய முடியும்.';
  }

  @override
  String adminUserDisabled(String name) {
    return '\"$name\" பயனர் முடக்கப்பட்டார்';
  }

  @override
  String adminUserEnabled(String name) {
    return '\"$name\" பயனர் இயக்கப்பட்டார்';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'பயனர் கொள்கையைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String get adminUsersLoadFailed => 'பயனர்களை ஏற்றுவதில் தோல்வி';

  @override
  String get adminSearchUsers => 'பயனர்களைத் தேடுங்கள்';

  @override
  String get adminEditUser => 'பயனரைத் திருத்து';

  @override
  String get adminAddUser => 'பயனரைச் சேர்க்கவும்';

  @override
  String adminUserCreateFailed(String error) {
    return 'பயனரை உருவாக்க முடியவில்லை: $error';
  }

  @override
  String get adminCreateUser => 'பயனரை உருவாக்கவும்';

  @override
  String get adminPasswordOptional => 'கடவுச்சொல் (விரும்பினால்)';

  @override
  String get adminUsernameRequired => 'பயனர் பெயர் காலியாக இருக்கக்கூடாது';

  @override
  String get adminNoProfileChanges => 'சேமிக்க சுயவிவர மாற்றங்கள் இல்லை';

  @override
  String get adminProfileSaved => 'சுயவிவரம் சேமிக்கப்பட்டது';

  @override
  String adminSaveFailed(String error) {
    return 'சேமிக்க முடியவில்லை: $error';
  }

  @override
  String get adminPermissionsSaved => 'அனுமதிகள் சேமிக்கப்பட்டன';

  @override
  String get adminPasswordsMismatch => 'கடவுச்சொற்கள் பொருந்தவில்லை';

  @override
  String adminFailed(String error) {
    return 'தோல்வி: $error';
  }

  @override
  String get adminUserLoadFailed => 'பயனரை ஏற்ற முடியவில்லை';

  @override
  String get adminBackToUsers => 'பயனர்களுக்குத் திரும்பு';

  @override
  String get adminSaveProfile => 'சுயவிவரத்தை சேமிக்கவும்';

  @override
  String get adminDeleteUser => 'பயனரை நீக்கு';

  @override
  String get admin => 'நிர்வாகி';

  @override
  String get adminFullAccessWarning =>
      'நிர்வாகிகளுக்கு சேவையகத்திற்கான முழுமையான அணுகல் உள்ளது. எச்சரிக்கையுடன் வழங்கவும்.';

  @override
  String get administrator => 'நிர்வாகி';

  @override
  String get adminHiddenUser => 'மறைக்கப்பட்ட பயனர்';

  @override
  String get disabled => 'முடக்கப்பட்டது';

  @override
  String get adminAllowMediaPlayback => 'மீடியா பிளேபேக்கை அனுமதிக்கவும்';

  @override
  String get adminAllowAudioTranscoding =>
      'ஆடியோ டிரான்ஸ்கோடிங்கை அனுமதிக்கவும்';

  @override
  String get adminAllowVideoTranscoding =>
      'வீடியோ டிரான்ஸ்கோடிங்கை அனுமதிக்கவும்';

  @override
  String get adminAllowRemuxing => 'ரீமக்ஸ் செய்வதை அனுமதிக்கவும்';

  @override
  String get adminForceRemoteTranscoding =>
      'ரிமோட் சோர்ஸ் டிரான்ஸ்கோடிங்கை கட்டாயப்படுத்தவும்';

  @override
  String get adminAllowContentDeletion => 'உள்ளடக்கத்தை நீக்க அனுமதி';

  @override
  String get adminAllowContentDownloading =>
      'உள்ளடக்கத்தைப் பதிவிறக்க அனுமதிக்கவும்';

  @override
  String get adminAllowPublicSharing => 'பொதுப் பகிர்வை அனுமதிக்கவும்';

  @override
  String get adminAllowRemoteControl =>
      'பிற பயனர்களின் ரிமோட் கண்ட்ரோலை அனுமதிக்கவும்';

  @override
  String get adminAllowSharedDeviceControl =>
      'பகிரப்பட்ட சாதனக் கட்டுப்பாட்டை அனுமதிக்கவும்';

  @override
  String get adminAllowRemoteAccess => 'தொலைநிலை அணுகலை அனுமதிக்கவும்';

  @override
  String get adminRemoteBitrateLimit =>
      'ரிமோட் கிளையன்ட் பிட்ரேட் வரம்பு (பிபிஎஸ்)';

  @override
  String get adminLeaveEmptyNoLimit => 'வரம்பு இல்லாமல் காலியாக விடவும்';

  @override
  String get adminMaxActiveSessions => 'அதிகபட்ச செயலில் அமர்வுகள்';

  @override
  String get adminAllowLiveTvAccess => 'நேரடி டிவி அணுகலை அனுமதிக்கவும்';

  @override
  String get adminAllowLiveTvManagement =>
      'நேரலை டிவி நிர்வாகத்தை அனுமதிக்கவும்';

  @override
  String get adminAllowCollectionManagement =>
      'சேகரிப்பு நிர்வாகத்தை அனுமதிக்கவும்';

  @override
  String get adminAllowSubtitleManagement => 'வசன நிர்வாகத்தை அனுமதிக்கவும்';

  @override
  String get adminAllowLyricManagement => 'பாடல் நிர்வாகத்தை அனுமதிக்கவும்';

  @override
  String get adminSavePermissions => 'அனுமதிகளைச் சேமிக்கவும்';

  @override
  String get adminEnableAllLibraryAccess =>
      'அனைத்து நூலகங்களுக்கும் அணுகலை இயக்கவும்';

  @override
  String get adminSaveAccess => 'அணுகலைச் சேமிக்கவும்';

  @override
  String get adminChangePassword => 'கடவுச்சொல்லை மாற்றவும்';

  @override
  String get adminNewPassword => 'புதிய கடவுச்சொல்';

  @override
  String get adminConfirmPassword => 'கடவுச்சொல்லை உறுதிப்படுத்தவும்';

  @override
  String get adminSetPassword => 'கடவுச்சொல்லை அமைக்கவும்';

  @override
  String get adminResetPassword => 'கடவுச்சொல்லை மீட்டமைக்கவும்';

  @override
  String get adminPasswordReset => 'கடவுச்சொல் மீட்டமைப்பு';

  @override
  String get adminPasswordUpdated => 'கடவுச்சொல் புதுப்பிக்கப்பட்டது';

  @override
  String get adminUserSettings => 'பயனர் அமைப்புகள்';

  @override
  String get adminLibraryAccess => 'நூலக அணுகல்';

  @override
  String get adminDeviceAndChannelAccess => 'சாதனம் மற்றும் சேனல் அணுகல்';

  @override
  String get adminEnableAllDevices => 'எல்லா சாதனங்களுக்கும் அணுகலை இயக்கவும்';

  @override
  String get adminEnableAllChannels => 'எல்லா சேனல்களுக்கும் அணுகலை இயக்கவும்';

  @override
  String get adminParentalControl => 'பெற்றோர் கட்டுப்பாடு';

  @override
  String get adminMaxParentalRating =>
      'அனுமதிக்கப்பட்ட அதிகபட்ச பெற்றோர் மதிப்பீடு';

  @override
  String get adminMaxParentalRatingHint =>
      'அதிக மதிப்பீடு கொண்ட உள்ளடக்கம் இந்தப் பயனரிடமிருந்து மறைக்கப்படும்.';

  @override
  String get adminParentalRatingNone => 'எதுவுமில்லை';

  @override
  String get adminBlockUnratedItems =>
      'மதிப்பீட்டுத் தகவல் இல்லாத அல்லது அடையாளம் காணப்படாத உருப்படிகளைத் தடு';

  @override
  String get adminUnratedBook => 'புத்தகங்கள்';

  @override
  String get adminUnratedChannelContent => 'சேனல்கள்';

  @override
  String get adminUnratedLiveTvChannel => 'நேரலை டிவி';

  @override
  String get adminUnratedMovie => 'திரைப்படங்கள்';

  @override
  String get adminUnratedMusic => 'இசை';

  @override
  String get adminUnratedTrailer => 'டிரெய்லர்கள்';

  @override
  String get adminUnratedSeries => 'நிகழ்ச்சிகள்';

  @override
  String get adminAccessSchedules => 'அணுகல் அட்டவணைகள்';

  @override
  String get adminAccessSchedulesHint =>
      'கீழே உள்ள திட்டமிட்ட நேரங்களில் மட்டும் அணுகலை அனுமதிக்கும். அட்டவணை எதுவும் அமைக்கப்படாதபோது நாள் முழுவதும் அணுகல் அனுமதிக்கப்படும்.';

  @override
  String get adminAddSchedule => 'அட்டவணையைச் சேர்';

  @override
  String get adminScheduleDay => 'நாள்';

  @override
  String get adminScheduleStart => 'தொடக்கம்';

  @override
  String get adminScheduleEnd => 'முடிவு';

  @override
  String get adminDayEveryday => 'தினமும்';

  @override
  String get adminDayWeekday => 'வார நாள்';

  @override
  String get adminDayWeekend => 'வார இறுதி';

  @override
  String get adminDaySunday => 'ஞாயிறு';

  @override
  String get adminDayMonday => 'திங்கள்';

  @override
  String get adminDayTuesday => 'செவ்வாய்';

  @override
  String get adminDayWednesday => 'புதன்';

  @override
  String get adminDayThursday => 'வியாழன்';

  @override
  String get adminDayFriday => 'வெள்ளி';

  @override
  String get adminDaySaturday => 'சனி';

  @override
  String get adminAllowedTags => 'அனுமதிக்கப்பட்ட குறிச்சொற்கள்';

  @override
  String get adminAllowedTagsHint =>
      'இந்தக் குறிச்சொற்கள் கொண்ட உள்ளடக்கம் மட்டுமே காட்டப்படும். அனைத்தையும் அனுமதிக்க காலியாக விடவும்.';

  @override
  String get adminBlockedTags => 'தடுக்கப்பட்ட குறிச்சொற்கள்';

  @override
  String get adminBlockedTagsHint =>
      'இந்தக் குறிச்சொற்கள் கொண்ட உள்ளடக்கம் இந்தப் பயனரிடமிருந்து மறைக்கப்படும்.';

  @override
  String get adminAddTag => 'குறிச்சொல்லைச் சேர்';

  @override
  String get adminEnabledDevices => 'இயக்கப்பட்ட சாதனங்கள்';

  @override
  String get adminEnabledChannels => 'இயக்கப்பட்ட சேனல்கள்';

  @override
  String get adminAuthProvider => 'அங்கீகார வழங்குநர்';

  @override
  String get adminPasswordResetProvider => 'கடவுச்சொல் மீட்டமைப்பு வழங்குநர்';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'பூட்டுவதற்கு முன் அதிகபட்ச தோல்வியுற்ற உள்நுழைவு முயற்சிகள்';

  @override
  String get adminLoginAttemptsHint =>
      'இயல்புநிலைக்கு 0 எனவும், பூட்டுதலை முடக்க -1 எனவும் அமைக்கவும்.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay அணுகல்';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'குழுக்களை உருவாக்கவும் சேரவும் அனுமதி';

  @override
  String get adminSyncPlayJoin => 'குழுக்களில் சேர அனுமதி';

  @override
  String get adminSyncPlayNone => 'அணுகல் இல்லை';

  @override
  String get adminContentDeletionFolders =>
      'இதிலிருந்து உள்ளடக்க நீக்கத்தை அனுமதி';

  @override
  String get adminResetPasswordWarning =>
      'இது கடவுச்சொல்லை நீக்கிவிடும். கடவுச்சொல் இல்லாமல் பயனர் உள்நுழைய முடியும்.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'சர்வர் HTTP $status ஐத் திருப்பியது';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return '$name ஐ நிச்சயமாக நீக்க வேண்டுமா?';
  }

  @override
  String adminUserDeleted(String name) {
    return '\"$name\" பயனர் நீக்கப்பட்டார்';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'பயனரை நீக்க முடியவில்லை: $error';
  }

  @override
  String get adminCreateApiKey => 'API விசையை உருவாக்கவும்';

  @override
  String get adminAppName => 'பயன்பாட்டின் பெயர்';

  @override
  String get adminApiKeyCreated => 'API விசை உருவாக்கப்பட்டது';

  @override
  String get adminApiKeyCreatedNoToken =>
      'விசை வெற்றிகரமாக உருவாக்கப்பட்டது. சர்வர் டோக்கனை திருப்பி தரவில்லை. சேவையக API விசைகளைச் சரிபார்க்கவும்.';

  @override
  String get adminKeyCopied => 'கிளிப்போர்டுக்கு விசை நகலெடுக்கப்பட்டது';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'விசையை உருவாக்க முடியவில்லை: $error';
  }

  @override
  String get adminKeyTokenMissing => 'சர்வர் பதிலில் முக்கிய டோக்கன் இல்லை';

  @override
  String get adminRevokeApiKey => 'API விசையை ரத்துசெய்';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name க்கான விசையைத் திரும்பப் பெறவா?';
  }

  @override
  String get adminApiKeyRevoked => 'API விசை திரும்பப் பெறப்பட்டது';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'விசையைத் திரும்பப் பெற முடியவில்லை: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API விசைகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminApiKeysTitle => 'API விசைகள்';

  @override
  String get adminCreateKey => 'விசையை உருவாக்கவும்';

  @override
  String get adminNoApiKeys => 'API விசைகள் எதுவும் இல்லை';

  @override
  String get adminUnknownApp => 'தெரியாத ஆப்';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'டோக்கன்: $token\\nஉருவாக்கப்பட்டது: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'காப்புப்பிரதி உருவாக்கு';

  @override
  String get adminBackupInclude =>
      'காப்புப்பிரதியில் எதைச் சேர்க்க வேண்டும் என்பதைத் தேர்வுசெய்யவும்.';

  @override
  String get adminBackupDatabase => 'தரவுத்தளம்';

  @override
  String get adminBackupDatabaseAlways => 'எப்போதும் சேர்க்கப்படும்';

  @override
  String get adminBackupMetadata => 'மெட்டாடேட்டா';

  @override
  String get adminBackupSubtitles => 'வசன வரிகள்';

  @override
  String get adminBackupTrickplay => 'Trickplay படங்கள்';

  @override
  String get adminCreatingBackup => 'காப்புப்பிரதியை உருவாக்குகிறது...';

  @override
  String get adminBackupCreated => 'காப்புப்பிரதி வெற்றிகரமாக உருவாக்கப்பட்டது';

  @override
  String adminBackupCreateFailed(String error) {
    return 'காப்புப்பிரதியை உருவாக்க முடியவில்லை: $error';
  }

  @override
  String get adminBackupPathMissing => 'சேவையக பதிலில் காப்புப் பாதை இல்லை';

  @override
  String adminBackupManifest(String name) {
    return 'மேனிஃபெஸ்ட்: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'மேனிஃபெஸ்டை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminConfirmRestore => 'மீட்டமைப்பை உறுதிப்படுத்தவும்';

  @override
  String get adminRestoringBackup => 'காப்புப்பிரதியை மீட்டெடுக்கிறது...';

  @override
  String adminRestoreFailed(String error) {
    return 'காப்புப்பிரதியை மீட்டெடுக்க முடியவில்லை: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'காப்புப்பிரதிகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminCreateBackup => 'காப்புப்பிரதியை உருவாக்கவும்';

  @override
  String get adminNoBackups => 'காப்புப்பிரதிகள் எதுவும் இல்லை';

  @override
  String get adminViewDetails => 'விவரங்களைக் காண்க';

  @override
  String get restore => 'மீட்டமை';

  @override
  String get adminLogsLoadFailed => 'சர்வர் பதிவுகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminNoLogFiles => 'பதிவு கோப்புகள் எதுவும் கிடைக்கவில்லை';

  @override
  String get adminLogCopied => 'பதிவு கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது';

  @override
  String get adminSaveLogFile => 'பதிவு கோப்பை சேமிக்கவும்';

  @override
  String adminSavedTo(String path) {
    return '$path இல் சேமிக்கப்பட்டது';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'கோப்பைச் சேமிக்க முடியவில்லை: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName ஐ ஏற்ற முடியவில்லை';
  }

  @override
  String get adminSearchInLog => 'பதிவில் தேடவும்';

  @override
  String get adminNoMatchingLines => 'பொருந்தக்கூடிய கோடுகள் இல்லை';

  @override
  String adminTasksLoadFailed(String error) {
    return 'பணிகளை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminNoScheduledTasks => 'திட்டமிடப்பட்ட பணிகள் எதுவும் இல்லை';

  @override
  String get adminNoTasksMatchFilter =>
      'தற்போதைய வடிப்பானுடன் எந்தப் பணியும் பொருந்தவில்லை';

  @override
  String adminTaskStartFailed(String error) {
    return 'பணியைத் தொடங்க முடியவில்லை: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'பணியை நிறுத்த முடியவில்லை: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'பணியை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminRunNow => 'இப்போது இயக்கவும்';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'தூண்டியை அகற்ற முடியவில்லை: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'தூண்டியைச் சேர்க்க முடியவில்லை: $error';
  }

  @override
  String get adminLastExecution => 'கடைசி மரணதண்டனை';

  @override
  String get adminTriggers => 'தூண்டுகிறது';

  @override
  String get adminAddTrigger => 'தூண்டுதலைச் சேர்க்கவும்';

  @override
  String get adminNoTriggers => 'தூண்டுதல்கள் எதுவும் உள்ளமைக்கப்படவில்லை';

  @override
  String get adminTriggerType => 'தூண்டுதல் வகை';

  @override
  String get adminTimeLimit => 'நேர வரம்பு (விரும்பினால்)';

  @override
  String get adminNoLimit => 'வரம்பு இல்லை';

  @override
  String adminHours(String hours) {
    return '$hours மணி நேரம்';
  }

  @override
  String get adminDayOfWeek => 'வாரத்தின் நாள்';

  @override
  String get adminSearchPlugins => 'செருகுநிரல்களைத் தேடு...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'செருகுநிரலை மாற்ற முடியவில்லை: $error';
  }

  @override
  String get adminUninstallPlugin => 'செருகுநிரலை நிறுவல் நீக்கவும்';

  @override
  String adminUninstallPluginConfirm(String name) {
    return '\"$name\" ஐ நிச்சயமாக நிறுவல் நீக்க வேண்டுமா?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'செருகுநிரலை நிறுவல் நீக்க முடியவில்லை: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'தொகுப்பை நிறுவ முடியவில்லை: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'புதுப்பிப்பை நிறுவ முடியவில்லை: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'செருகுநிரல்களை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'உங்கள் தேடலுடன் எந்த செருகுநிரல்களும் பொருந்தவில்லை';

  @override
  String get adminNoPluginsInstalled =>
      'செருகுநிரல்கள் எதுவும் நிறுவப்படவில்லை';

  @override
  String adminInstallUpdate(String version) {
    return 'புதுப்பிப்பை நிறுவு (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'பட்டியலை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'உங்கள் தேடலுக்குப் பொருத்தமான தொகுப்புகள் எதுவும் இல்லை';

  @override
  String get adminNoPackagesAvailable => 'தொகுப்புகள் இல்லை';

  @override
  String get adminExperimentalIntegration => 'பரிசோதனை ஒருங்கிணைப்பு';

  @override
  String get adminExperimentalWarning =>
      'செருகுநிரல் அமைப்புகளின் ஒருங்கிணைப்பு இன்னும் சோதனை நிலையில் உள்ளது. சில அமைப்புகளின் பக்கங்கள் சரியாக வழங்கப்படாமல் இருக்கலாம்.';

  @override
  String get continueAction => 'தொடரவும்';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'சர்வர் மறுதொடக்கத்திற்குப் பிறகு \"$name\" அகற்றப்படும்';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'நிறுவல் நீக்க முடியவில்லை: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '\"$name\" ஐ v$version க்குப் புதுப்பிக்கிறது...';
  }

  @override
  String get adminMissingAuthToken =>
      'அமைப்புகளைத் திறக்க முடியவில்லை: அங்கீகார டோக்கன் இல்லை.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'செருகுநிரலை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminPluginNotFound => 'செருகுநிரல் கிடைக்கவில்லை';

  @override
  String adminPluginVersion(String version) {
    return 'பதிப்பு $version';
  }

  @override
  String get adminEnablePlugin => 'செருகுநிரலை இயக்கு';

  @override
  String get adminPluginSettingsPage => 'செருகுநிரல் அமைப்புகள் பக்கம்';

  @override
  String get adminRevisionHistory => 'மீள்பார்வை வரலாறு';

  @override
  String get adminNoChangelog => 'சேஞ்ச்லாக் கிடைக்கவில்லை.';

  @override
  String get adminRemoveRepository => 'களஞ்சியத்தை அகற்று';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return '\"$name\" ஐ நிச்சயமாக அகற்ற வேண்டுமா?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'களஞ்சியங்களைச் சேமிக்க முடியவில்லை: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'களஞ்சியங்களை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminRepositoryNameHint => 'எ.கா. Jellyfin நிலையானது';

  @override
  String get adminRepositoryUrl => 'களஞ்சிய URL';

  @override
  String get adminAddEntry => 'உள்ளீட்டைச் சேர்க்கவும்';

  @override
  String get adminInvalidUrl => 'தவறான URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'செருகுநிரல் அமைப்புகளை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri ஐத் திறக்க முடியவில்லை';
  }

  @override
  String get adminOpenInBrowser => 'உலாவியில் திறக்கவும்';

  @override
  String get adminOpenExternally => 'வெளிப்புறமாக திறக்கவும்';

  @override
  String get adminGeneralSettings => 'பொது அமைப்புகள்';

  @override
  String get adminServerName => 'சர்வர் பெயர்';

  @override
  String get adminPreferredMetadataCountry => 'விருப்பமான மெட்டாடேட்டா நாடு';

  @override
  String get adminCachePath => 'கேச் பாதை';

  @override
  String get adminMetadataPath => 'மெட்டாடேட்டா பாதை';

  @override
  String get adminLibraryScanConcurrency => 'லைப்ரரி ஸ்கேன் ஒத்திசைவு';

  @override
  String get adminParallelImageEncodingLimit => 'இணையான பட குறியாக்க வரம்பு';

  @override
  String get adminSlowResponseThreshold => 'மெதுவான மறுமொழி வரம்பு (மிவி)';

  @override
  String get adminBrandingSaved => 'பிராண்டிங் அமைப்புகள் சேமிக்கப்பட்டன';

  @override
  String get adminBrandingLoadFailed =>
      'பிராண்டிங் அமைப்புகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminLoginDisclaimer => 'உள்நுழைவு மறுப்பு';

  @override
  String get adminLoginDisclaimerHint =>
      'உள்நுழைவு படிவத்தின் கீழே HTML காட்டப்படும்';

  @override
  String get adminCustomCss => 'தனிப்பயன் CSS';

  @override
  String get adminCustomCssHint =>
      'தனிப்பயன் CSS இணைய இடைமுகத்தில் பயன்படுத்தப்பட்டது';

  @override
  String get adminEnableSplashScreen => 'ஸ்பிளாஸ் திரையை இயக்கவும்';

  @override
  String get adminStreamingSaved => 'ஸ்ட்ரீமிங் அமைப்புகள் சேமிக்கப்பட்டன';

  @override
  String get adminStreamingLoadFailed =>
      'ஸ்ட்ரீமிங் அமைப்புகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminStreamingDescription =>
      'தொலைநிலை இணைப்புகளுக்கு உலகளாவிய ஸ்ட்ரீமிங் பிட்ரேட் வரம்புகளை அமைக்கவும்.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'ரிமோட் கிளையன்ட் பிட்ரேட் வரம்பு (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'வரம்பற்றதாக காலியாக அல்லது 0 ஐ விடவும்';

  @override
  String get adminPlaybackSaved => 'பின்னணி அமைப்புகள் சேமிக்கப்பட்டன';

  @override
  String get adminPlaybackLoadFailed => 'பின்னணி அமைப்புகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminPlaybackTranscoding => 'பிளேபேக் / டிரான்ஸ்கோடிங்';

  @override
  String get adminHardwareAcceleration => 'வன்பொருள் முடுக்கம்';

  @override
  String get adminVaapiDevice => 'VA-API சாதனம்';

  @override
  String get adminEnableHardwareEncoding => 'வன்பொருள் குறியாக்கத்தை இயக்கு';

  @override
  String get adminEnableHardwareDecoding => 'வன்பொருள் டிகோடிங்கை இயக்கு:';

  @override
  String get adminEncodingThreads => 'என்கோடிங் நூல்கள்';

  @override
  String get adminAutomatic => '0 = தானியங்கி';

  @override
  String get adminTranscodingTempPath => 'டிரான்ஸ்கோடிங் டெம்ப் பாதை';

  @override
  String get adminEnableFallbackFont => 'ஃபால்பேக் எழுத்துருவை இயக்கு';

  @override
  String get adminFallbackFontPath => 'ஃபால்பேக் எழுத்துரு பாதை';

  @override
  String get adminAllowSegmentDeletion => 'பிரிவை நீக்க அனுமதி';

  @override
  String get adminSegmentKeepSeconds => 'பிரிவு வைத்திருத்தல் (வினாடிகள்)';

  @override
  String get adminThrottleBuffering => 'த்ரோட்டில் பஃபரிங்';

  @override
  String get adminTrickplaySaved => 'Trickplay அமைப்புகள் சேமிக்கப்பட்டன';

  @override
  String get adminTrickplayLoadFailed =>
      'Trickplay அமைப்புகளை ஏற்ற முடியவில்லை';

  @override
  String get adminEnableHardwareAcceleration => 'வன்பொருள் முடுக்கத்தை இயக்கு';

  @override
  String get adminEnableKeyFrameExtraction =>
      'விசை சட்டத்தை மட்டும் பிரித்தெடுப்பதை இயக்கு';

  @override
  String get adminKeyFrameSubtitle => 'வேகமான ஆனால் குறைவான துல்லியம்';

  @override
  String get adminScanBehavior => 'ஸ்கேன் நடத்தை';

  @override
  String get adminProcessPriority => 'செயல்முறை முன்னுரிமை';

  @override
  String get adminImageSettings => 'பட அமைப்புகள்';

  @override
  String get adminIntervalMs => 'இடைவெளி (மிவி)';

  @override
  String get adminCaptureFrameSubtitle =>
      'பிரேம்களை எவ்வளவு அடிக்கடி பிடிக்க வேண்டும்';

  @override
  String get adminWidthResolutions => 'அகலத் தீர்மானங்கள்';

  @override
  String get adminTileWidth => 'ஓடு அகலம்';

  @override
  String get adminTileHeight => 'ஓடு உயரம்';

  @override
  String get adminQualitySubtitle =>
      'குறைந்த மதிப்புகள் = சிறந்த தரம், பெரிய கோப்புகள்';

  @override
  String get adminProcessThreads => 'செயல்முறை நூல்கள்';

  @override
  String get adminResumeSaved => 'ரெஸ்யூம் அமைப்புகள் சேமிக்கப்பட்டன';

  @override
  String get adminResumeLoadFailed => 'ரெஸ்யூம் அமைப்புகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminResumeDescription =>
      'உள்ளடக்கம் பகுதியளவு விளையாடியதாக அல்லது முழுமையாக இயக்கப்பட்டதாக எப்போது குறிக்கப்பட வேண்டும் என்பதை உள்ளமைக்கவும்.';

  @override
  String get adminMinResumePercentage => 'குறைந்தபட்ச விண்ணப்பம் சதவீதம்';

  @override
  String get adminMinResumeSubtitle =>
      'முன்னேற்றத்தைச் சேமிக்க, உள்ளடக்கம் இந்த சதவீதத்தைத் தாண்டி விளையாட வேண்டும்';

  @override
  String get adminMaxResumePercentage => 'அதிகபட்ச ரெஸ்யூம் சதவீதம்';

  @override
  String get adminMaxResumeSubtitle =>
      'இந்த சதவீதத்திற்குப் பிறகு உள்ளடக்கம் முழுமையாக விளையாடியதாகக் கருதப்படுகிறது';

  @override
  String get adminMinResumeDuration => 'குறைந்தபட்ச விண்ணப்ப காலம் (வினாடிகள்)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'இதை விடக் குறைவான பொருட்களை மீண்டும் தொடங்க முடியாது';

  @override
  String get audiobooks => 'ஆடியோ புத்தகங்கள்';

  @override
  String get adminMinAudiobookResume =>
      'குறைந்தபட்ச ஆடியோபுக் ரெஸ்யூம் சதவீதம்';

  @override
  String get adminMaxAudiobookResume => 'அதிகபட்ச ஆடியோபுக் ரெஸ்யூம் சதவீதம்';

  @override
  String get adminNetworkingSaved =>
      'நெட்வொர்க்கிங் அமைப்புகள் சேமிக்கப்பட்டன. சர்வர் மறுதொடக்கம் தேவைப்படலாம்.';

  @override
  String get adminNetworkingLoadFailed =>
      'நெட்வொர்க்கிங் அமைப்புகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminNetworkingWarning =>
      'நெட்வொர்க்கிங் அமைப்புகளில் மாற்றங்களுக்கு சர்வர் மறுதொடக்கம் தேவைப்படலாம்.';

  @override
  String get adminEnableRemoteAccess => 'தொலைநிலை அணுகலை இயக்கு';

  @override
  String get ports => 'துறைமுகங்கள்';

  @override
  String get adminHttpPort => 'HTTP போர்ட்';

  @override
  String get adminHttpsPort => 'HTTPS போர்ட்';

  @override
  String get adminPublicHttpsPort => 'பொது HTTPS போர்ட்';

  @override
  String get adminBaseUrl => 'அடிப்படை URL';

  @override
  String get adminBaseUrlHint => 'எ.கா. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS ஐ இயக்கவும்';

  @override
  String get adminLocalNetwork => 'உள்ளூர் நெட்வொர்க்';

  @override
  String get adminLocalNetworkAddresses => 'உள்ளூர் நெட்வொர்க் முகவரிகள்';

  @override
  String get adminKnownProxies => 'அறியப்பட்ட பிரதிநிதிகள்';

  @override
  String get adminRemoteIpFilter => 'ரிமோட் ஐபி வடிகட்டி';

  @override
  String get adminRemoteIpFilterEntries => 'ரிமோட் ஐபி வடிகட்டி';

  @override
  String get adminCertificatePath => 'சான்றிதழ் பாதை';

  @override
  String get whitelist => 'ஏற்புப்பட்டியல்';

  @override
  String get blacklist => 'தடுப்புப்பட்டியல்';

  @override
  String get notSet => 'அமைக்கப்படவில்லை';

  @override
  String get adminMetadataSaved => 'மெட்டாடேட்டா சேமிக்கப்பட்டது';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'மெட்டாடேட்டாவை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'மெட்டாடேட்டாவைச் சேமிக்க முடியவில்லை: $error';
  }

  @override
  String get adminRefreshMetadata => 'மெட்டாடேட்டாவைப் புதுப்பிக்கவும்';

  @override
  String get recursive => 'சுழல்நிலை';

  @override
  String get adminReplaceAllMetadata => 'அனைத்து மெட்டாடேட்டாவையும் மாற்றவும்';

  @override
  String get adminReplaceAllImages => 'அனைத்து படங்களையும் மாற்றவும்';

  @override
  String get adminMetadataRefreshRequested =>
      'மெட்டாடேட்டா புதுப்பித்தல் கோரப்பட்டது';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'மெட்டாடேட்டாவைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String get adminNoRemoteMatches => 'ரிமோட் பொருத்தங்கள் எதுவும் இல்லை';

  @override
  String get adminRemoteResults => 'தொலைநிலை முடிவுகள்';

  @override
  String get adminRemoteMetadataApplied =>
      'தொலைநிலை மெட்டாடேட்டா பயன்படுத்தப்பட்டது';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'தொலைநிலைத் தேடல் தோல்வியடைந்தது: $error';
  }

  @override
  String get adminUpdateContentType => 'உள்ளடக்க வகையைப் புதுப்பிக்கவும்';

  @override
  String get adminContentType => 'உள்ளடக்க வகை';

  @override
  String get adminContentTypeUpdated => 'உள்ளடக்க வகை புதுப்பிக்கப்பட்டது';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'உள்ளடக்க வகையைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'மெட்டாடேட்டா எடிட்டரை ஏற்றுவதில் தோல்வி';

  @override
  String get adminNoPeopleEntries => 'மக்கள் உள்ளீடுகள் இல்லை';

  @override
  String get adminNoExternalIds => 'வெளிப்புற அடையாளங்கள் எதுவும் இல்லை';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType படம் புதுப்பிக்கப்பட்டது';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'படத்தைப் பதிவிறக்க முடியவில்லை: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'ஆதரிக்கப்படாத பட வடிவம்';

  @override
  String get adminImageReadFailed =>
      'தேர்ந்தெடுக்கப்பட்ட படத்தைப் படிக்க முடியவில்லை';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType படம் பதிவேற்றப்பட்டது';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'படத்தைப் பதிவேற்ற முடியவில்லை: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType படத்தை நீக்கு';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType படம் நீக்கப்பட்டது';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'படத்தை நீக்க முடியவில்லை: $error';
  }

  @override
  String get adminAllProviders => 'அனைத்து வழங்குநர்கள்';

  @override
  String get adminNoRemoteImages => 'தொலை படங்கள் எதுவும் இல்லை';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'டியூனர் கண்டுபிடிப்பு தோல்வியடைந்தது: $error';
  }

  @override
  String get adminAddTuner => 'ட்யூனரைச் சேர்க்கவும்';

  @override
  String get adminEditTuner => 'டியூனரைத் திருத்து';

  @override
  String get adminTunerTypeM3u => 'M3U டியூனர்';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'கோப்பு அல்லது URL';

  @override
  String get adminTunerIpAddress => 'டியூனர் IP முகவரி';

  @override
  String get adminTunerFriendlyName => 'எளிய பெயர்';

  @override
  String get adminTunerUserAgent => 'பயனர் ஏஜென்ட்';

  @override
  String get adminTunerCount => 'ஒரே நேரத்தில் இணைப்பு வரம்பு';

  @override
  String get adminTunerCountHelp =>
      'டியூனர் ஒரே நேரத்தில் அனுமதிக்கும் அதிகபட்ச ஸ்ட்ரீம்களின் எண்ணிக்கை. வரம்பின்றி இருக்க 0 என அமைக்கவும்.';

  @override
  String get adminTunerFallbackBitrate => 'மாற்று அதிகபட்ச ஸ்ட்ரீமிங் பிட்ரேட்';

  @override
  String get adminTunerImportFavoritesOnly =>
      'பிடித்த சேனல்களை மட்டும் இறக்குமதி செய்';

  @override
  String get adminTunerAllowHwTranscoding =>
      'வன்பொருள் டிரான்ஸ்கோடிங்கை அனுமதி';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 டிரான்ஸ்கோடிங் கண்டெய்னரை அனுமதி';

  @override
  String get adminTunerAllowStreamSharing => 'ஸ்ட்ரீம் பகிர்வை அனுமதி';

  @override
  String get adminTunerEnableStreamLooping => 'ஸ்ட்ரீம் லூப்பிங்கை இயக்கு';

  @override
  String get adminTunerIgnoreDts => 'DTS ஐப் புறக்கணி';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'உள்ளீட்டை நேட்டிவ் ஃபிரேம் ரேட்டில் படி';

  @override
  String get adminEditProvider => 'வழங்குநரைத் திருத்து';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'கோப்பு அல்லது URL';

  @override
  String get adminXmltvMoviePrefix => 'திரைப்பட முன்னொட்டு';

  @override
  String get adminXmltvMovieCategories => 'திரைப்பட வகைகள்';

  @override
  String get adminXmltvCategoriesHelp =>
      'பல வகைகளைச் செங்குத்துக் கோட்டால் பிரிக்கவும்.';

  @override
  String get adminXmltvKidsCategories => 'குழந்தைகள் வகைகள்';

  @override
  String get adminXmltvNewsCategories => 'செய்தி வகைகள்';

  @override
  String get adminXmltvSportsCategories => 'விளையாட்டு வகைகள்';

  @override
  String get adminSdUsername => 'பயனர் பெயர்';

  @override
  String get adminSdPassword => 'கடவுச்சொல்';

  @override
  String get adminSdCountry => 'நாடு';

  @override
  String get adminSdCountrySelect => 'ஒரு நாட்டைத் தேர்ந்தெடுக்கவும்';

  @override
  String get adminSdPostalCode => 'அஞ்சல் குறியீடு';

  @override
  String get adminSdGetListings => 'பட்டியல்களைப் பெறு';

  @override
  String get adminSdListings => 'பட்டியல்கள்';

  @override
  String get adminEnableAllTuners => 'எல்லா டியூனர்களையும் இயக்கு';

  @override
  String get adminTunerType => 'ட்யூனர் வகை';

  @override
  String get adminTunerAdded => 'ட்யூனர் சேர்க்கப்பட்டது';

  @override
  String adminTunerAddFailed(String error) {
    return 'டியூனரைச் சேர்க்க முடியவில்லை: $error';
  }

  @override
  String get adminAddGuideProvider => 'வழிகாட்டி வழங்குநரைச் சேர்க்கவும்';

  @override
  String get adminProviderType => 'வழங்குநர் வகை';

  @override
  String get adminProviderAdded => 'வழங்குநர் சேர்க்கப்பட்டார்';

  @override
  String adminProviderAddFailed(String error) {
    return 'வழங்குநரைச் சேர்க்க முடியவில்லை: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'டியூனரை அகற்ற முடியவில்லை: $error';
  }

  @override
  String get adminTunerResetRequested => 'ட்யூனர் மீட்டமைப்பு கோரப்பட்டது';

  @override
  String adminTunerResetFailed(String error) {
    return 'டியூனரை மீட்டமைக்க முடியவில்லை: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'இந்த டியூனர் வகை மீட்டமைப்பை ஆதரிக்கவில்லை.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'வழங்குநரை அகற்ற முடியவில்லை: $error';
  }

  @override
  String get adminRecordingSettings => 'பதிவு அமைப்புகள்';

  @override
  String get adminPrePadding => 'முன் திணிப்பு (நிமிடங்கள்)';

  @override
  String get adminPostPadding => 'போஸ்ட்-பேடிங் (நிமிடங்கள்)';

  @override
  String get adminRecordingPath => 'பதிவு செய்யும் பாதை';

  @override
  String get adminSeriesRecordingPath => 'தொடர் பதிவு பாதை';

  @override
  String get adminMovieRecordingPath => 'திரைப்படப் பதிவுப் பாதை';

  @override
  String get adminGuideDays => 'வழிகாட்டி தரவு நாட்கள்';

  @override
  String get adminGuideDaysAuto => 'தானியங்கி';

  @override
  String adminGuideDaysValue(int days) {
    return '$days நாட்கள்';
  }

  @override
  String get adminRecordingPostProcessor =>
      'பிந்தைய செயலாக்கப் பயன்பாட்டுப் பாதை';

  @override
  String get adminRecordingPostProcessorArgs => 'பிந்தைய செயலாக்கி அளபுருக்கள்';

  @override
  String get adminSaveRecordingNfo => 'பதிவின் NFO மெட்டாடேட்டாவைச் சேமி';

  @override
  String get adminSaveRecordingImages => 'பதிவின் படங்களைச் சேமி';

  @override
  String get adminLiveTvSectionTiming => 'நேரம்';

  @override
  String get adminLiveTvSectionPaths => 'பதிவுப் பாதைகள்';

  @override
  String get adminLiveTvSectionPostProcessing => 'பிந்தைய செயலாக்கம்';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'வழிகாட்டி தரவு: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'பதிவு அமைப்புகள் சேமிக்கப்பட்டன';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'அமைப்புகளைச் சேமிக்க முடியவில்லை: $error';
  }

  @override
  String get adminSetChannelMappings => 'சேனல் மேப்பிங்கை அமைக்கவும்';

  @override
  String get adminMappingJson => 'JSON மேப்பிங்';

  @override
  String get adminMappingJsonHint => 'எடுத்துக்காட்டு: மேப்பிங்ஸ் JSON பேலோட்';

  @override
  String get adminChannelMappingsUpdated =>
      'சேனல் மேப்பிங் புதுப்பிக்கப்பட்டது';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'மேப்பிங்குகளைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'நேரலை டிவி நிர்வாகத்தை ஏற்றுவதில் தோல்வி';

  @override
  String get adminTunerDevices => 'ட்யூனர் சாதனங்கள்';

  @override
  String get adminNoTunerHosts =>
      'ட்யூனர் ஹோஸ்ட்கள் எதுவும் உள்ளமைக்கப்படவில்லை';

  @override
  String get adminGuideProviders => 'வழிகாட்டி வழங்குநர்கள்';

  @override
  String get adminRefreshGuideData => 'வழிகாட்டி தரவைப் புதுப்பி';

  @override
  String get adminGuideRefreshStarted =>
      'வழிகாட்டி தரவுப் புதுப்பிப்பு தொடங்கியது';

  @override
  String get adminGuideRefreshUnavailable =>
      'இந்த சர்வரில் வழிகாட்டி புதுப்பிப்புப் பணி கிடைக்கவில்லை.';

  @override
  String get adminAddProvider => 'வழங்குநரைச் சேர்க்கவும்';

  @override
  String get adminNoListingProviders =>
      'பட்டியல் வழங்குநர்கள் எதுவும் உள்ளமைக்கப்படவில்லை';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'பதிவுப் பாதை: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'தொடர்ப் பாதை: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'முன் இடைவெளி: $minutes நிமி';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'பின் இடைவெளி: $minutes நிமி';
  }

  @override
  String get adminTunerDiscovery => 'ட்யூனர் கண்டுபிடிப்பு';

  @override
  String get adminChannelMappings => 'சேனல் மேப்பிங்ஸ்';

  @override
  String get adminNoDiscoveredTuners =>
      'இதுவரை கண்டுபிடிக்கப்பட்ட ட்யூனர்கள் இல்லை';

  @override
  String get adminSettingsSaved => 'அமைப்புகள் சேமிக்கப்பட்டன';

  @override
  String get adminBackupsNotAvailable =>
      'இந்த சர்வர் கட்டமைப்பில் காப்புப்பிரதிகள் கிடைக்காது.';

  @override
  String get adminRestoreWarning1 =>
      'மீட்டெடுப்பது அனைத்து தற்போதைய சேவையகத் தரவையும் காப்புப் பிரதி தரவுடன் மாற்றும்.';

  @override
  String get adminRestoreWarning2 =>
      'தற்போதைய சேவையக அமைப்புகள், பயனர்கள் மற்றும் நூலகத் தரவு மேலெழுதப்படும்.';

  @override
  String get adminRestoreWarning3 =>
      'மறுசீரமைக்கப்பட்ட பிறகு சேவையகம் மறுதொடக்கம் செய்யப்படும்.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return '$name காப்புப்பிரதியை இப்போது மீட்டெடுக்கவா?';
  }

  @override
  String get adminRestoreRequested =>
      'மீட்டமைக்க கோரப்பட்டது. சேவையக மறுதொடக்கம் இந்த அமர்வின் இணைப்பை துண்டிக்கலாம்.';

  @override
  String get adminBackupsTitle => 'காப்புப்பிரதிகள்';

  @override
  String get adminUnknownDate => 'தெரியாத தேதி';

  @override
  String get adminUnnamedBackup => 'பெயரிடப்படாத காப்புப்பிரதி';

  @override
  String get adminLiveTvNotAvailable =>
      'இந்த சர்வர் பில்டில் லைவ் டிவி நிர்வாகம் இல்லை.';

  @override
  String get adminLiveTvTitle => 'நேரடி தொலைக்காட்சி நிர்வாகம்';

  @override
  String get adminApply => 'பயன்படுத்து';

  @override
  String get adminNotSet => 'அமைக்கப்படவில்லை';

  @override
  String get adminReset => 'மீட்டமை';

  @override
  String get adminLogsTitle => 'சேவையக பதிவுகள்';

  @override
  String get adminLogsNewestFirst => 'புதியது முதலில்';

  @override
  String get adminLogsOldestFirst => 'பழமையான முதல்';

  @override
  String get adminLogsJustNow => 'இப்போதுதான்';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes நிமி முன்';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours மணி முன்';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days நாள் முன்';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName ஐ ஏற்ற முடியவில்லை';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count பொருத்தங்கள்';
  }

  @override
  String get adminLogViewerNoMatches => 'பொருந்தக்கூடிய கோடுகள் இல்லை';

  @override
  String get adminMetadataEditorTitle => 'மெட்டாடேட்டா எடிட்டர்';

  @override
  String get adminMetadataIdentify => 'அடையாளம் காண்';

  @override
  String get adminMetadataType => 'வகை';

  @override
  String get adminMetadataDetails => 'விவரங்கள்';

  @override
  String get adminMetadataExternalIds => 'வெளிப்புற அடையாளங்கள்';

  @override
  String get adminMetadataImages => 'படங்கள்';

  @override
  String get adminMetadataFieldTitle => 'தலைப்பு';

  @override
  String get adminMetadataFieldSortTitle => 'தலைப்பை வரிசைப்படுத்து';

  @override
  String get adminMetadataFieldOriginalTitle => 'அசல் தலைப்பு';

  @override
  String get adminMetadataFieldPremiereDate => 'பிரீமியர் தேதி (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'முடிவுத் தேதி (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'உற்பத்தி ஆண்டு';

  @override
  String get adminMetadataFieldOfficialRating => 'அதிகாரப்பூர்வ மதிப்பீடு';

  @override
  String get adminMetadataFieldCommunityRating => 'சமூக மதிப்பீடு';

  @override
  String get adminMetadataFieldCriticRating => 'விமர்சகர் மதிப்பீடு';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'கோஷம்';

  @override
  String get adminMetadataFieldOverview => 'கண்ணோட்டம்';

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
  String get adminMetadataGenres => 'வகைகள்';

  @override
  String get adminMetadataTags => 'குறிச்சொற்கள்';

  @override
  String get adminMetadataStudios => 'ஸ்டுடியோக்கள்';

  @override
  String get adminMetadataPeople => 'மக்கள்';

  @override
  String get adminMetadataAddGenre => 'வகையைச் சேர்க்கவும்';

  @override
  String get adminMetadataAddTag => 'குறிச்சொல்லைச் சேர்க்கவும்';

  @override
  String get adminMetadataAddStudio => 'ஸ்டுடியோவைச் சேர்க்கவும்';

  @override
  String get adminMetadataAddPerson => 'நபரைச் சேர்க்கவும்';

  @override
  String get adminMetadataEditPerson => 'நபரைத் திருத்து';

  @override
  String get adminMetadataRole => 'பங்கு';

  @override
  String get adminMetadataImagePrimary => 'முதன்மை';

  @override
  String get adminMetadataImageBackdrop => 'பின்னணி';

  @override
  String get adminMetadataImageLogo => 'சின்னம்';

  @override
  String get adminMetadataImageBanner => 'பேனர்';

  @override
  String get adminMetadataImageThumb => 'கட்டைவிரல்';

  @override
  String get adminMetadataRecursive => 'சுழல்நிலை';

  @override
  String get adminMetadataProvider => 'வழங்குபவர்';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType படம் புதுப்பிக்கப்பட்டது';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType படம் பதிவேற்றப்பட்டது';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType படம் நீக்கப்பட்டது';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'படத்தைப் பதிவிறக்க முடியவில்லை: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'தேர்ந்தெடுக்கப்பட்ட படத்தைப் படிக்க முடியவில்லை';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'படத்தைப் பதிவேற்ற முடியவில்லை: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType படத்தை நீக்கு';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'இது உருப்படியிலிருந்து தற்போதைய படத்தை நீக்குகிறது.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'படத்தை நீக்க முடியவில்லை: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType படத்தைத் தேர்வுசெய்';
  }

  @override
  String get adminMetadataUpload => 'பதிவேற்றவும்';

  @override
  String get adminMetadataUpdate => 'புதுப்பிக்கவும்';

  @override
  String get adminMetadataRemoteImage => 'தொலை படம்';

  @override
  String get adminPluginsInstalled => 'நிறுவப்பட்டது';

  @override
  String get adminPluginsCatalog => 'பட்டியல்';

  @override
  String get adminPluginsActive => 'செயலில்';

  @override
  String get adminPluginsRestart => 'மறுதொடக்கம்';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'உங்கள் தேடலுடன் எந்த செருகுநிரல்களும் பொருந்தவில்லை';

  @override
  String get adminPluginsNoneInstalled =>
      'செருகுநிரல்கள் எதுவும் நிறுவப்படவில்லை';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'புதுப்பிப்பு கிடைக்கிறது: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'புதுப்பிப்பு கிடைக்கிறது';

  @override
  String get adminPluginsPendingRemoval =>
      'மறுதொடக்கம் செய்யப்பட்ட பிறகு அகற்றுதல் நிலுவையில் உள்ளது';

  @override
  String get adminPluginsChangesPending =>
      'மறுதொடக்கம் நிலுவையில் உள்ள மாற்றங்கள்';

  @override
  String get adminPluginsEnable => 'இயக்கு';

  @override
  String get adminPluginsDisable => 'முடக்கு';

  @override
  String get adminPluginsInstallUpdate => 'புதுப்பிப்பை நிறுவவும்';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'புதுப்பிப்பை நிறுவு (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'உங்கள் தேடலுக்குப் பொருத்தமான தொகுப்புகள் எதுவும் இல்லை';

  @override
  String get adminPluginsCatalogEmpty => 'தொகுப்புகள் இல்லை';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" நிறுவப்படுகிறது...';
  }

  @override
  String get adminPluginDetailExperimental => 'பரிசோதனை ஒருங்கிணைப்பு';

  @override
  String get adminPluginDetailExperimentalContent =>
      'செருகுநிரல் அமைப்புகளின் ஒருங்கிணைப்பு இன்னும் சோதனை நிலையில் உள்ளது. சில புலங்கள் அல்லது தளவமைப்புகள் இன்னும் சரியாக வழங்கப்படாமல் இருக்கலாம்.';

  @override
  String get adminPluginDetailToggle404 =>
      'செருகுநிரலை மாற்றுவதில் தோல்வி. இந்த செருகுநிரல் பதிப்பை சர்வரால் கண்டுபிடிக்க முடியவில்லை. செருகுநிரல்களைப் புதுப்பித்து, மீண்டும் முயற்சிக்கவும்.';

  @override
  String get adminPluginDetailToggleDioError =>
      'செருகுநிரலை மாற்றுவதில் தோல்வி. விவரங்களுக்கு சர்வர் பதிவுகளைப் பார்க்கவும்.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name அமைப்புகள்';
  }

  @override
  String get adminPluginDetailDetails => 'விவரங்கள்';

  @override
  String get adminPluginDetailDeveloper => 'டெவலப்பர்';

  @override
  String get adminPluginDetailRepository => 'களஞ்சியம்';

  @override
  String get adminPluginDetailBundled => 'தொகுக்கப்பட்டது';

  @override
  String get adminPluginDetailEnablePlugin => 'செருகுநிரலை இயக்கு';

  @override
  String get adminPluginDetailRestartRequired =>
      'மாற்றங்கள் நடைமுறைக்கு வர, சேவையகத்தை மறுதொடக்கம் செய்ய வேண்டும்.';

  @override
  String get adminPluginDetailRemovalPending =>
      'சேவையகத்தை மறுதொடக்கம் செய்த பிறகு இந்த செருகுநிரல் அகற்றப்படும்.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'இந்தச் செருகுநிரல் செயலிழந்து, சரியாக வேலை செய்யாமல் போகலாம்.';

  @override
  String get adminPluginDetailNotSupported =>
      'இந்த செருகுநிரலை தற்போதைய சர்வர் பதிப்பு ஆதரிக்கவில்லை.';

  @override
  String get adminPluginDetailSuperseded =>
      'இந்த செருகுநிரல் புதிய பதிப்பால் மாற்றப்பட்டது.';

  @override
  String adminReposLoadFailed(String error) {
    return 'களஞ்சியங்களை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminReposRemoveTitle => 'களஞ்சியத்தை அகற்று';

  @override
  String adminReposRemoveConfirm(String name) {
    return '\"$name\" ஐ நிச்சயமாக அகற்ற வேண்டுமா?';
  }

  @override
  String get adminReposRemove => 'அகற்று';

  @override
  String adminReposSaveFailed(String error) {
    return 'களஞ்சியங்களைச் சேமிக்க முடியவில்லை: $error';
  }

  @override
  String get adminReposEmpty => 'களஞ்சியங்கள் எதுவும் கட்டமைக்கப்படவில்லை';

  @override
  String get adminReposEmptySubtitle =>
      'கிடைக்கக்கூடிய செருகுநிரல்களை உலவ ஒரு களஞ்சியத்தைச் சேர்க்கவும்';

  @override
  String get adminReposUnnamed => '(பெயரிடப்படாத)';

  @override
  String get adminReposEditTitle => 'களஞ்சியத்தைத் திருத்து';

  @override
  String get adminReposAddTitle => 'களஞ்சியத்தைச் சேர்க்கவும்';

  @override
  String get adminReposUrl => 'களஞ்சிய URL';

  @override
  String get adminReposNameHint => 'எ.கா. Jellyfin நிலையானது';

  @override
  String get adminPluginSettingsInvalidUrl => 'தவறான URL';

  @override
  String get adminGeneralSettingsTitle => 'பொது அமைப்புகள்';

  @override
  String get adminGeneralMetadataLanguage => 'விருப்பமான மெட்டாடேட்டா மொழி';

  @override
  String get adminGeneralMetadataLanguageHint => 'எ.கா. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'விருப்பமான மெட்டாடேட்டா நாடு';

  @override
  String get adminGeneralMetadataCountryHint => 'எ.கா. US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency => 'லைப்ரரி ஸ்கேன் ஒத்திசைவு';

  @override
  String get adminGeneralImageEncodingLimit => 'இணையான பட குறியாக்க வரம்பு';

  @override
  String get adminUnknownError => 'அறியப்படாத பிழை';

  @override
  String get adminBrowse => 'உலாவவும்';

  @override
  String get adminCloseBrowser => 'உலாவியை மூடு';

  @override
  String get adminNetworkingTitle => 'நெட்வொர்க்கிங்';

  @override
  String get adminNetworkingRestartWarning =>
      'நெட்வொர்க்கிங் அமைப்புகளில் மாற்றங்களுக்கு சர்வர் மறுதொடக்கம் தேவைப்படலாம்.';

  @override
  String get adminNetworkingRemoteAccess => 'தொலைநிலை அணுகலை இயக்கு';

  @override
  String get adminNetworkingPorts => 'துறைமுகங்கள்';

  @override
  String get adminNetworkingHttpPort => 'HTTP போர்ட்';

  @override
  String get adminNetworkingHttpsPort => 'HTTPS போர்ட்';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS ஐ இயக்கவும்';

  @override
  String get adminNetworkingLocalNetwork => 'உள்ளூர் நெட்வொர்க்';

  @override
  String get adminNetworkingLocalAddresses => 'உள்ளூர் நெட்வொர்க் முகவரிகள்';

  @override
  String get adminNetworkingAddressHint => 'எ.கா. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'அறியப்பட்ட பிரதிநிதிகள்';

  @override
  String get adminNetworkingProxyHint => 'எ.கா. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'ஏற்புப்பட்டியல்';

  @override
  String get adminNetworkingBlacklist => 'தடுப்புப்பட்டியல்';

  @override
  String get adminNetworkingAddEntry => 'உள்ளீட்டைச் சேர்க்கவும்';

  @override
  String get adminBrandingTitle => 'பிராண்டிங்';

  @override
  String get adminBrandingLoginDisclaimer => 'உள்நுழைவு மறுப்பு';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'உள்நுழைவு படிவத்தின் கீழே HTML காட்டப்படும்';

  @override
  String get adminBrandingCustomCss => 'தனிப்பயன் CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'தனிப்பயன் CSS இணைய இடைமுகத்தில் பயன்படுத்தப்பட்டது';

  @override
  String get adminBrandingEnableSplash => 'ஸ்பிளாஸ் திரையை இயக்கவும்';

  @override
  String get adminBrandingSplashUpload => 'படத்தைப் பதிவேற்று';

  @override
  String get adminBrandingSplashUploaded => 'ஸ்பிளாஸ் திரை புதுப்பிக்கப்பட்டது';

  @override
  String get adminBrandingSplashUploadFailed =>
      'ஸ்பிளாஸ் திரையைப் பதிவேற்ற முடியவில்லை';

  @override
  String get adminBrandingSplashDeleted => 'ஸ்பிளாஸ் திரை அகற்றப்பட்டது';

  @override
  String get adminBrandingNoSplash => 'தனிப்பயன் ஸ்பிளாஸ் திரை இல்லை';

  @override
  String get adminPlaybackHwAccel => 'வன்பொருள் முடுக்கம்';

  @override
  String get adminPlaybackHwAccelLabel => 'வன்பொருள் முடுக்கம்';

  @override
  String get adminPlaybackEnableHwEncoding => 'வன்பொருள் குறியாக்கத்தை இயக்கு';

  @override
  String get adminPlaybackEnableHwDecoding => 'வன்பொருள் டிகோடிங்கை இயக்கு:';

  @override
  String get adminPlaybackQsvDevice => 'QSV சாதனம்';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'மேம்படுத்தப்பட்ட NVDEC டிகோடரை இயக்கு';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'சிஸ்டத்தின் நேட்டிவ் வன்பொருள் டிகோடரை விரும்பு';

  @override
  String get adminPlaybackColorDepth => 'வன்பொருள் டிகோடிங் வண்ண ஆழம்';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-பிட் HEVC டிகோடிங்';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-பிட் VP9 டிகோடிங்';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-பிட் டிகோடிங்';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-பிட் டிகோடிங்';

  @override
  String get adminPlaybackHwEncodingSection => 'வன்பொருள் என்கோடிங்';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC என்கோடிங்கை அனுமதி';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 என்கோடிங்கை அனுமதி';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel குறைந்த-ஆற்றல் H.264 என்கோடரை இயக்கு';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel குறைந்த-ஆற்றல் HEVC என்கோடரை இயக்கு';

  @override
  String get adminPlaybackToneMapping => 'டோன் மேப்பிங்';

  @override
  String get adminPlaybackEnableTonemapping => 'டோன் மேப்பிங்கை இயக்கு';

  @override
  String get adminPlaybackEnableVppTonemapping => 'VPP டோன் மேப்பிங்கை இயக்கு';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox டோன் மேப்பிங்கை இயக்கு';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'டோன் மேப்பிங் அல்காரிதம்';

  @override
  String get adminPlaybackTonemappingMode => 'டோன் மேப்பிங் முறை';

  @override
  String get adminPlaybackTonemappingRange => 'டோன் மேப்பிங் வரம்பு';

  @override
  String get adminPlaybackTonemappingDesat => 'டோன் மேப்பிங் நிறமிழப்பு';

  @override
  String get adminPlaybackTonemappingPeak => 'டோன் மேப்பிங் உச்சம்';

  @override
  String get adminPlaybackTonemappingParam => 'டோன் மேப்பிங் அளபுரு';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP டோன் மேப்பிங் பிரகாசம்';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP டோன் மேப்பிங் மாறுபாடு';

  @override
  String get adminPlaybackPresetsQuality => 'முன்னமைவுகள் & தரம்';

  @override
  String get adminPlaybackEncoderPreset => 'என்கோடர் முன்னமைவு';

  @override
  String get adminPlaybackH264Crf => 'H.264 என்கோடிங் CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) என்கோடிங் CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'டீஇன்டர்லேஸ் முறை';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'டீஇன்டர்லேஸ் செய்யும்போது ஃபிரேம் ரேட்டை இரட்டிப்பாக்கு';

  @override
  String get adminPlaybackAudioSection => 'ஆடியோ';

  @override
  String get adminPlaybackEnableAudioVbr => 'ஆடியோ VBR என்கோடிங்கை இயக்கு';

  @override
  String get adminPlaybackDownmixBoost => 'ஆடியோ டவுன்மிக்ஸ் அதிகரிப்பு';

  @override
  String get adminPlaybackDownmixAlgorithm => 'ஸ்டீரியோ டவுன்மிக்ஸ் அல்காரிதம்';

  @override
  String get adminPlaybackMaxMuxingQueue => 'அதிகபட்ச மக்ஸிங் வரிசை அளவு';

  @override
  String get adminPlaybackAutoOption => 'தானியங்கி';

  @override
  String get adminPlaybackEncoding => 'குறியாக்கம்';

  @override
  String get adminPlaybackEncodingThreads => 'என்கோடிங் நூல்கள்';

  @override
  String get adminPlaybackFallbackFont => 'ஃபால்பேக் எழுத்துருவை இயக்கு';

  @override
  String get adminPlaybackFallbackFontPath => 'ஃபால்பேக் எழுத்துரு பாதை';

  @override
  String get adminPlaybackStreaming => 'ஸ்ட்ரீமிங்';

  @override
  String get adminResumeVideo => 'வீடியோ';

  @override
  String get adminResumeAudiobooks => 'ஆடியோ புத்தகங்கள்';

  @override
  String get adminResumeMinAudiobookPct =>
      'குறைந்தபட்ச ஆடியோபுக் ரெஸ்யூம் சதவீதம்';

  @override
  String get adminResumeMaxAudiobookPct =>
      'அதிகபட்ச ஆடியோபுக் ரெஸ்யூம் சதவீதம்';

  @override
  String get adminStreamingBitrateLimit =>
      'ரிமோட் கிளையன்ட் பிட்ரேட் வரம்பு (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'வரம்பற்றதாக காலியாக அல்லது 0 ஐ விடவும்';

  @override
  String get adminTrickplayHwAccel => 'வன்பொருள் முடுக்கத்தை இயக்கு';

  @override
  String get adminTrickplayHwEncoding => 'வன்பொருள் குறியாக்கத்தை இயக்கு';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'விசை சட்டத்தை மட்டும் பிரித்தெடுப்பதை இயக்கு';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'வேகமான ஆனால் குறைவான துல்லியம்';

  @override
  String get adminTrickplayNonBlocking => 'தடுக்காதது';

  @override
  String get adminTrickplayBlocking => 'தடுப்பது';

  @override
  String get adminTrickplayPriorityHigh => 'உயர்';

  @override
  String get adminTrickplayPriorityAboveNormal => 'இயல்பிற்கு மேல்';

  @override
  String get adminTrickplayPriorityNormal => 'இயல்பானது';

  @override
  String get adminTrickplayPriorityBelowNormal => 'இயல்பிற்கு கீழே';

  @override
  String get adminTrickplayPriorityIdle => 'சும்மா';

  @override
  String get adminTrickplayImageSettings => 'பட அமைப்புகள்';

  @override
  String get adminTrickplayInterval => 'இடைவெளி (மிவி)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'பிரேம்களை எவ்வளவு அடிக்கடி பிடிக்க வேண்டும்';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'கமாவால் பிரிக்கப்பட்ட பிக்சல் அகலங்கள் (எ.கா. 320)';

  @override
  String get adminTrickplayQuality => 'தரம்';

  @override
  String get adminTrickplayQScale => 'தர அளவுகோல்';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'குறைந்த மதிப்புகள் = சிறந்த தரம், பெரிய கோப்புகள்';

  @override
  String get adminTrickplayJpegQuality => 'JPEG தரம்';

  @override
  String get adminTrickplayProcessing => 'செயலாக்கம்';

  @override
  String get adminTasksEmpty => 'திட்டமிடப்பட்ட பணிகள் எதுவும் இல்லை';

  @override
  String get adminTasksNoFilterMatch =>
      'தற்போதைய வடிப்பானுடன் எந்தப் பணியும் பொருந்தவில்லை';

  @override
  String get adminTaskCancelling => 'ரத்துசெய்கிறது...';

  @override
  String get adminTaskRunning => 'இயங்குகிறது...';

  @override
  String get adminTaskNeverRun => 'ஒருபோதும் ஓடாதே';

  @override
  String get adminTaskStop => 'நிறுத்து';

  @override
  String get adminRunningTasks => 'இயங்கும் பணிகள்';

  @override
  String get adminTaskRun => 'ஓடவும்';

  @override
  String get adminTaskDetailLastExecution => 'கடைசி மரணதண்டனை';

  @override
  String get adminTaskDetailStarted => 'தொடங்கப்பட்டது';

  @override
  String get adminTaskDetailEnded => 'முடிந்தது';

  @override
  String get adminTaskDetailDuration => 'கால அளவு';

  @override
  String get adminTaskDetailErrorLabel => 'பிழை:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'தினமும் $time க்கு';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'ஒவ்வொரு $day அன்று $time க்கு';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'ஒவ்வொரு $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'பயன்பாடு தொடங்கும் போது';

  @override
  String get adminTaskTriggerTypeDaily => 'தினசரி';

  @override
  String get adminTaskTriggerTypeWeekly => 'வாரந்தோறும்';

  @override
  String get adminTaskTriggerTypeInterval => 'ஒரு இடைவெளியில்';

  @override
  String get adminTaskTriggerIntervalLabel => 'இடைவெளி';

  @override
  String get adminTaskTriggerEveryHour => 'ஒவ்வொரு மணி நேரமும்';

  @override
  String get adminTaskTriggerEvery6Hours => 'ஒவ்வொரு 6 மணிநேரமும்';

  @override
  String get adminTaskTriggerEvery12Hours => 'ஒவ்வொரு 12 மணிநேரமும்';

  @override
  String get adminTaskTriggerEvery24Hours => 'ஒவ்வொரு 24 மணிநேரமும்';

  @override
  String get adminTaskTriggerEvery2Days => 'ஒவ்வொரு 2 நாட்களுக்கும்';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மணி நேரம்',
      one: '1 மணி நேரம்',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'நேரம்';

  @override
  String get adminTaskTriggerNoLimit => 'வரம்பு இல்லை';

  @override
  String get adminActivityJustNow => 'இப்போதுதான்';

  @override
  String get adminActivityLastHour => 'கடைசி மணிநேரம்';

  @override
  String get adminActivityToday => 'இன்று';

  @override
  String get adminActivityYesterday => 'நேற்று';

  @override
  String get adminActivityOlder => 'பழையது';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days நாள் முன்';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours மணி முன்';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes நிமி முன்';
  }

  @override
  String get adminActivityNow => 'இப்போது';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutesநி';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hoursம';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$daysநா';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'தேடல் முன்னோட்டச் சிறுபடங்களுக்கான Trickplay படம் உருவாக்கத்தை உள்ளமைக்கவும்.';

  @override
  String get adminNetworkingPublicHttpsPort => 'பொது HTTPS போர்ட்';

  @override
  String get adminNetworkingBaseUrl => 'அடிப்படை URL';

  @override
  String get adminNetworkingBaseUrlHint => 'எ.கா. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'பொது HTTP போர்ட்';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS தேவை';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'எல்லா தொலைநிலைக் கோரிக்கைகளையும் HTTPS க்குத் திருப்பிவிடும். சர்வரில் செல்லுபடியாகும் சான்றிதழ் இல்லாவிட்டால் இதற்கு விளைவு இல்லை.';

  @override
  String get adminNetworkingCertPassword => 'சான்றிதழ் கடவுச்சொல்';

  @override
  String get adminNetworkingIpSettings => 'IP அமைப்புகள்';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 ஐ இயக்கு';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 ஐ இயக்கு';

  @override
  String get adminNetworkingAutoDiscovery =>
      'தானியங்கி போர்ட் மேப்பிங்கை இயக்கு';

  @override
  String get adminNetworkingLocalSubnets => 'LAN நெட்வொர்க்குகள்';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'உள்ளூர் நெட்வொர்க்கில் உள்ளதாகக் கருதப்படும் IP முகவரிகள் அல்லது CIDR சப்நெட்களின் பட்டியல், காற்புள்ளி அல்லது வரிவாரியாகப் பிரிக்கப்பட்டது.';

  @override
  String get adminNetworkingPublishedUris => 'வெளியிடப்பட்ட சர்வர் URI கள்';

  @override
  String get adminNetworkingPublishedUriHint =>
      'ஒரு சப்நெட் அல்லது முகவரியை வெளியிடப்பட்ட URL உடன் மேப் செய்யவும், எ.கா. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'சான்றிதழ் பாதை';

  @override
  String get adminNetworkingRemoteIpFilter => 'ரிமோட் ஐபி வடிகட்டி';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'ரிமோட் ஐபி வடிகட்டி';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API சாதனம்';

  @override
  String get adminPlaybackAutomatic => '0 = தானியங்கி';

  @override
  String get adminPlaybackTranscodeTempPath => 'டிரான்ஸ்கோடிங் டெம்ப் பாதை';

  @override
  String get adminPlaybackSegmentDeletion => 'பிரிவை நீக்க அனுமதி';

  @override
  String get adminPlaybackSegmentKeep => 'பிரிவு வைத்திருத்தல் (வினாடிகள்)';

  @override
  String get adminPlaybackThrottleBuffering => 'த்ரோட்டில் பஃபரிங்';

  @override
  String get adminPlaybackThrottleDelay => 'த்ராட்டில் தாமதம் (வினாடிகள்)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'உடனுக்குடன் வசன வரி பிரித்தெடுத்தலை அனுமதி';

  @override
  String get adminResumeMinPct => 'குறைந்தபட்ச விண்ணப்பம் சதவீதம்';

  @override
  String get adminResumeMinPctSubtitle =>
      'முன்னேற்றத்தைச் சேமிக்க, உள்ளடக்கம் இந்த சதவீதத்தைத் தாண்டி விளையாட வேண்டும்';

  @override
  String get adminResumeMaxPct => 'அதிகபட்ச ரெஸ்யூம் சதவீதம்';

  @override
  String get adminResumeMaxPctSubtitle =>
      'இந்த சதவீதத்திற்குப் பிறகு உள்ளடக்கம் முழுமையாக விளையாடியதாகக் கருதப்படுகிறது';

  @override
  String get adminResumeMinDuration => 'குறைந்தபட்ச விண்ணப்ப காலம் (வினாடிகள்)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'இதை விடக் குறைவான பொருட்களை மீண்டும் தொடங்க முடியாது';

  @override
  String get adminTrickplayScanBehavior => 'ஸ்கேன் நடத்தை';

  @override
  String get adminTrickplayProcessPriority => 'செயல்முறை முன்னுரிமை';

  @override
  String get adminTrickplayTileWidth => 'ஓடு அகலம்';

  @override
  String get adminTrickplayTileHeight => 'ஓடு உயரம்';

  @override
  String get adminTrickplayProcessThreads => 'செயல்முறை நூல்கள்';

  @override
  String get adminTrickplayWidthResolutions => 'அகலத் தீர்மானங்கள்';

  @override
  String get adminMetadataDefault => 'இயல்புநிலை';

  @override
  String get adminMetadataContentTypeUpdated =>
      'உள்ளடக்க வகை புதுப்பிக்கப்பட்டது';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'உள்ளடக்க வகையைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'மெதுவான மறுமொழி வரம்பு (மிவி)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'மெதுவான பதில் எச்சரிக்கைகளை இயக்கு';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect ஐ இயக்கு';

  @override
  String get adminGeneralSectionServer => 'சர்வர்';

  @override
  String get adminGeneralSectionMetadata => 'மெட்டாடேட்டா';

  @override
  String get adminGeneralSectionPaths => 'பாதைகள்';

  @override
  String get adminGeneralSectionPerformance => 'செயல்திறன்';

  @override
  String get adminGeneralCachePath => 'கேச் பாதை';

  @override
  String get adminGeneralMetadataPath => 'மெட்டாடேட்டா பாதை';

  @override
  String get adminGeneralServerName => 'சர்வர் பெயர்';

  @override
  String get adminGeneralDisplayLanguage => 'விருப்பமான காட்சி மொழி';

  @override
  String get adminSettingsLoadFailed => 'அமைப்புகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminDiscover => 'கண்டறியவும்';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'மேப்பிங்குகளைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'நேர வரம்பு: $duration';
  }

  @override
  String get folders => 'கோப்புறைகள்';

  @override
  String get libraries => 'நூலகங்கள்';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay முடக்கப்பட்டது';

  @override
  String get syncPlayDisabledMessage =>
      'ஒத்திசைக்கப்பட்ட பிளேபேக்கைப் பயன்படுத்த, SyncPlayஐ அமைப்புகளில் இயக்கவும்.';

  @override
  String get syncPlayServerUnsupportedTitle => 'சேவையகம் ஆதரிக்கப்படவில்லை';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlayக்கு Jellyfin சர்வர் தேவை. தற்போதைய சர்வர் அதை ஆதரிக்கவில்லை.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay குழு';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay குழு';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# பங்கேற்பாளர்கள்',
      one: '# பங்கேற்பாளர்',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'காத்திருப்பதை புறக்கணிக்கவும்';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'இந்தச் சாதனம் இடையகமாக இருக்கும்போது குழுவை நிறுத்த வேண்டாம்';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'மெதுவான உறுப்பினர்களுக்காக காத்திருக்காமல் உள்ளூரில் தொடரவும்';

  @override
  String get syncPlayRepeat => 'மீண்டும் செய்யவும்';

  @override
  String get syncPlayRepeatOne => 'ஒன்று';

  @override
  String get syncPlayShuffleModeShuffled => 'கலக்கப்பட்டது';

  @override
  String get syncPlayShuffleModeSorted => 'வரிசைப்படுத்தப்பட்டது';

  @override
  String get syncPlaySyncCurrentQueue =>
      'தற்போதைய பின்னணி வரிசையை ஒத்திசைக்கவும்';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'குழு வரிசையை உள்ளூரில் விளையாடுவதைக் கொண்டு மாற்றவும்';

  @override
  String get syncPlayLeaveGroup => 'குழுவிலிருந்து வெளியேறு';

  @override
  String get syncPlayGroupQueue => 'குழு வரிசை';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'உருப்படி $index';
  }

  @override
  String get syncPlayPlayNow => 'இப்போது விளையாடு';

  @override
  String get syncPlayCreateNewGroup => 'புதிய குழுவை உருவாக்கவும்';

  @override
  String get syncPlayGroupName => 'குழுவின் பெயர்';

  @override
  String get syncPlayDefaultGroupName => 'எனது SyncPlay குழு';

  @override
  String get syncPlayCreateGroup => 'குழுவை உருவாக்கவும்';

  @override
  String get syncPlayAvailableGroups => 'கிடைக்கும் குழுக்கள்';

  @override
  String get syncPlayNoGroupsAvailable => 'குழுக்கள் இல்லை';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay குழுவில் சேரவா?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay குழுவில் சேர்வது உங்கள் தற்போதைய பிளேபேக் வரிசையை மாற்றலாம். தொடரவா?';

  @override
  String get syncPlayJoin => 'சேருங்கள்';

  @override
  String get syncPlayStateIdle => 'சும்மா';

  @override
  String get syncPlayStateWaiting => 'காத்திருக்கிறது';

  @override
  String get syncPlayStatePaused => 'இடைநிறுத்தப்பட்டது';

  @override
  String get syncPlayStatePlaying => 'விளையாடுகிறது';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName SyncPlay குழுவில் சேர்ந்தார்';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName SyncPlay குழுவிலிருந்து வெளியேறினார்';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay அணுகல் மறுக்கப்பட்டது';

  @override
  String get syncPlayAccessDeniedMessage =>
      'இந்த SyncPlay குழுவில் ஒன்று அல்லது அதற்கு மேற்பட்ட உருப்படிகளுக்கான அணுகல் உங்களிடம் இல்லை. நூலக அனுமதிகளைச் சரிபார்க்க அல்லது வேறு வரிசையைத் தேர்வுசெய்ய குழு உரிமையாளரிடம் கேளுங்கள்.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return '$groupName உடன் இயக்கத்தை ஒத்திசைக்கிறது';
  }

  @override
  String get voiceSearchUnavailable => 'குரல் தேடல் கிடைக்கவில்லை.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'இந்த வீடியோ தொடங்கவில்லை';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'இந்த Dolby Vision வீடியோ இந்தச் சாதனத்தில் தொடங்கவில்லை. இந்தச் சாதனத்துக்காக உருவாக்கப்பட்ட பதிப்பைக் கொண்டு மீண்டும் முயற்சிக்கவா?';

  @override
  String get retryWithTranscode => 'இணக்கமான பதிப்பை இயக்கு';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision ஆதரிக்கப்படவில்லை';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'இந்தச் சாதனத்தால் Dolby Vision-ஐ நேரடியாகக் காட்ட முடியாது. அதற்குப் பதிலாக HDR10-இல் இயக்கவும், அல்லது இந்தச் சாதனத்துக்காக உருவாக்கப்பட்ட பதிப்பை இயக்கவும்.';

  @override
  String get rememberMyChoice => 'என் விருப்பத்தை நினைவில் வையுங்கள்';

  @override
  String get playHdr10Fallback => 'HDR10 ஃபால்பேக்கை இயக்கவும்';

  @override
  String get requestTranscode => 'இணக்கமான பதிப்பை இயக்கு';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# வரிசைகள் கண்டறியப்பட்டன',
      one: '# வரிசை கண்டறியப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'அனைத்தையும் பார்க்கவும்';

  @override
  String get noItems => 'பொருட்கள் இல்லை';

  @override
  String get switchUser => 'பயனரை மாற்றவும்';

  @override
  String get remoteControl => 'ரிமோட் கண்ட்ரோல்';

  @override
  String get mediaBarLoading => 'மீடியா பட்டியை ஏற்றுகிறது...';

  @override
  String get mediaBarError => 'மீடியா பட்டியை ஏற்ற முடியவில்லை';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'இணையத்துடன் இணைக்கப்பட்டுள்ளது, ஆனால் தற்போதைய சர்வர் கிடைக்கவில்லை.';

  @override
  String get offlineNoInternet =>
      'ஆஃப்லைனில் உள்ளீர்கள். பதிவிறக்கம் செய்யப்பட்ட உள்ளடக்கம் மட்டுமே உள்ளது.';

  @override
  String get offlineFileNotAvailable => 'கோப்பு கிடைக்கவில்லை';

  @override
  String get offlineSwitchServer => 'சேவையகத்தை மாற்றவும்';

  @override
  String get offlineSavedMedia => 'சேமிக்கப்பட்ட மீடியா';

  @override
  String get offlineBannerTitle => 'நீங்கள் ஆஃப்லைனில் உள்ளீர்கள்';

  @override
  String get offlineBannerSubtitle => 'உங்கள் பதிவிறக்கங்களைக் காட்டுகிறது';

  @override
  String get offlineBannerAction => 'பதிவிறக்கங்கள்';

  @override
  String get serverUnreachableBannerTitle => 'உங்கள் சர்வரை அணுக முடியவில்லை';

  @override
  String get serverUnreachableBannerSubtitle =>
      'அது திரும்பும் வரை பதிவிறக்கங்களிலிருந்து இயக்குகிறது';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'ரிமோட் பிளேபேக்';

  @override
  String castControlFailed(String error) {
    return 'காஸ்ட் கட்டுப்பாடு தோல்வியடைந்தது: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind கட்டுப்பாடுகள்';
  }

  @override
  String get castDeviceVolume => 'சாதனத்தின் அளவு';

  @override
  String get castVolumeUnavailable => 'கிடைக்கவில்லை';

  @override
  String castStopKind(String kind) {
    return '$kind ஐ நிறுத்து';
  }

  @override
  String get audioLabel => 'ஆடியோ';

  @override
  String get subtitlesLabel => 'வசன வரிகள்';

  @override
  String get pinConfirmTitle => 'பின்னை உறுதிப்படுத்தவும்';

  @override
  String get pinSetTitle => 'பின்னை அமைக்கவும்';

  @override
  String get pinEnterTitle => 'பின்னை உள்ளிடவும்';

  @override
  String get pinReenterToConfirm =>
      'உறுதிப்படுத்த உங்கள் பின்னை மீண்டும் உள்ளிடவும்';

  @override
  String pinEnterNDigit(int length) {
    return '$length-இலக்க PIN ஐ உள்ளிடவும்';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'உங்கள் $length-இலக்க PIN ஐ உள்ளிடவும்';
  }

  @override
  String get pinIncorrect => 'தவறான பின்';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'பின்கள் பொருந்தவில்லை';

  @override
  String get pinForgot => 'பின்னை மறந்துவிட்டீர்களா?';

  @override
  String get pinClear => 'அழி';

  @override
  String get pinBackspace => 'பேக்ஸ்பேஸ்';

  @override
  String get quickConnectAuthorized =>
      'Quick Connect கோரிக்கை அங்கீகரிக்கப்பட்டது.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect குறியீடு தவறானது அல்லது காலாவதியானது.';

  @override
  String get quickConnectNotSupported =>
      'இந்த சர்வரில் Quick Connect ஆதரிக்கப்படவில்லை.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect குறியீட்டை அங்கீகரிக்க முடியவில்லை.';

  @override
  String get quickConnectDisabled =>
      'இந்த சர்வரில் Quick Connect முடக்கப்பட்டுள்ளது.';

  @override
  String get quickConnectForbidden =>
      'உங்கள் கணக்கால் இந்த Quick Connect கோரிக்கையை அங்கீகரிக்க முடியாது.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect குறியீடு கிடைக்கவில்லை. புதிய குறியீட்டை முயற்சிக்கவும்.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect தோல்வியடைந்தது: $message';
  }

  @override
  String get quickConnectEnterCode => 'குறியீட்டை உள்ளிடவும்';

  @override
  String get quickConnectAuthorize => 'அங்கீகரிக்கவும்';

  @override
  String remoteCommandFailed(String error) {
    return 'கட்டளை தோல்வியடைந்தது: $error';
  }

  @override
  String get remoteControlTitle => 'ரிமோட் கண்ட்ரோல்';

  @override
  String get remoteFailedToLoadSessions => 'அமர்வுகளை ஏற்றுவதில் தோல்வி';

  @override
  String get remoteNoSessions => 'கட்டுப்படுத்தக்கூடிய அமர்வுகள் இல்லை';

  @override
  String get remoteStartPlayback =>
      'மற்றொரு சாதனத்தில் பிளேபேக்கைத் தொடங்கவும்';

  @override
  String get unknownUser => 'தெரியவில்லை';

  @override
  String get unknownItem => 'தெரியவில்லை';

  @override
  String get remoteNothingPlaying => 'இந்த அமர்வில் எதுவும் விளையாடவில்லை';

  @override
  String get castingStarted => 'தேர்ந்தெடுத்த சாதனத்தில் அனுப்புதல் தொடங்கியது';

  @override
  String castingFailed(String error) {
    return 'காஸ்ட்டிங்கைத் தொடங்க முடியவில்லை: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices => 'ரிமோட் பிளேபேக் சாதனங்கள் இல்லை.';

  @override
  String get noRemoteDevicesIos =>
      'ரிமோட் பிளேபேக் சாதனங்கள் இல்லை.\n\niOS இல், சிமுலேட்டரில் AirPlay இலக்குகள் கிடைக்காமல் போகலாம்.';

  @override
  String get trackActionPlayNext => 'அடுத்து விளையாடு';

  @override
  String get trackActionAddToQueue => 'வரிசையில் சேர்க்கவும்';

  @override
  String get trackActionAddToPlaylist => 'பிளேலிஸ்ட்டில் சேர்க்கவும்';

  @override
  String get trackActionCancelDownload => 'பதிவிறக்கத்தை ரத்துசெய்';

  @override
  String get trackActionDeleteFromPlaylist => 'பிளேலிஸ்ட்டில் இருந்து நீக்கு';

  @override
  String get trackActionMoveUp => 'மேலே நகர்த்தவும்';

  @override
  String get trackActionMoveDown => 'கீழே நகர்த்தவும்';

  @override
  String get trackActionRemoveFromFavorites => 'பிடித்தவையிலிருந்து அகற்று';

  @override
  String get trackActionAddToFavorites => 'பிடித்தவைகளில் சேர்க்கவும்';

  @override
  String get trackActionGoToAlbum => 'ஆல்பத்திற்கு செல்க';

  @override
  String get trackActionGoToArtist => 'கலைஞரிடம் செல்லுங்கள்';

  @override
  String trackActionDownloading(String name) {
    return '$name பதிவிறக்குகிறது...';
  }

  @override
  String get trackActionDeletedFile =>
      'பதிவிறக்கம் செய்யப்பட்ட கோப்பு நீக்கப்பட்டது';

  @override
  String get trackActionDeleteFileFailed =>
      'பதிவிறக்கம் செய்யப்பட்ட கோப்பை நீக்க முடியவில்லை';

  @override
  String get shuffleBy => 'மூலம் கலக்கவும்';

  @override
  String get shuffleSelectLibrary => 'நூலகத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get shuffleSelectGenre => 'வகையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get shuffleLibrary => 'நூலகம்';

  @override
  String get shuffleGenre => 'வகை';

  @override
  String get shuffleNoLibraries => 'இணக்கமான நூலகங்கள் இல்லை.';

  @override
  String get shuffleNoGenres =>
      'இந்த ஷஃபிள் பயன்முறையில் வகைகள் எதுவும் இல்லை.';

  @override
  String get posterDisplayTitle => 'காட்சி';

  @override
  String get posterImageType => 'பட வகை';

  @override
  String get imageTypePoster => 'சுவரொட்டி';

  @override
  String get imageTypeThumbnail => 'சிறுபடம்';

  @override
  String get imageTypeBanner => 'பேனர்';

  @override
  String get playlistAddFailed => 'பிளேலிஸ்ட்டில் சேர்க்க முடியவில்லை';

  @override
  String get playlistCreateFailed => 'பிளேலிஸ்ட்டை உருவாக்க முடியவில்லை';

  @override
  String get playlistNew => 'புதிய பிளேலிஸ்ட்';

  @override
  String get playlistCreate => 'உருவாக்கு';

  @override
  String get playlistCreateNew => 'புதிய பிளேலிஸ்ட்டை உருவாக்கவும்';

  @override
  String get playlistNoneFound => 'பிளேலிஸ்ட்கள் எதுவும் இல்லை';

  @override
  String get addToPlaylist => 'பிளேலிஸ்ட்டில் சேர்க்கவும்';

  @override
  String get lyricsNotAvailable => 'பாடல் வரிகள் எதுவும் கிடைக்கவில்லை';

  @override
  String get upNext => 'அடுத்து';

  @override
  String get playNext => 'அடுத்து விளையாடு';

  @override
  String get stillWatchingContent =>
      'பிளேபேக் இடைநிறுத்தப்பட்டது. நீங்கள் இன்னும் பார்க்கிறீர்களா?';

  @override
  String get stillWatchingStop => 'நிறுத்து';

  @override
  String get stillWatchingContinue => 'தொடரவும்';

  @override
  String skipSegment(String segment) {
    return '$segment ஐத் தவிர்';
  }

  @override
  String get liveTv => 'நேரலை டிவி';

  @override
  String get continueWatchingAndNextUp => 'தொடர்ந்து பார்த்து & அடுத்தது';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return '$current/$total பதிவிறக்குகிறது — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName பதிவிறக்குகிறது';
  }

  @override
  String get nextEpisode => 'அடுத்த எபிசோட்';

  @override
  String get moreFromThisSeason => 'இந்த சீசனில் இருந்து மேலும்';

  @override
  String get playerTooltipPlaybackSpeed => 'பின்னணி வேகம்';

  @override
  String get playerTooltipCastControls => 'காஸ்ட் கட்டுப்பாடுகள்';

  @override
  String get playerTooltipPlaybackQuality => 'பிட்ரேட்';

  @override
  String get playerTooltipEnterFullscreen => 'முழுத்திரையில் உள்ளிடவும்';

  @override
  String get playerTooltipExitFullscreen => 'முழுத்திரையிலிருந்து வெளியேறு';

  @override
  String get playerTooltipFloatOnTop => 'மேலே மிதக்க';

  @override
  String get playerTooltipExitFloatOnTop => 'மேலே மிதவை முடக்கு';

  @override
  String get playerTooltipLockLandscape => 'பூட்டு நிலப்பரப்பு';

  @override
  String get playerTooltipUnlockOrientation => 'சுழற்சியை அனுமதிக்கவும்';

  @override
  String get playerTooltipPrevious => 'முந்தையது';

  @override
  String get playerTooltipSeekBack => 'திரும்பி தேடுங்கள்';

  @override
  String get playerTooltipSeekForward => 'முன்னோக்கி தேடுங்கள்';

  @override
  String get contextMenuMarkWatched => 'பார்த்ததாகக் குறி';

  @override
  String get contextMenuMarkUnwatched => 'பார்க்கப்படாததாகக் குறிக்கவும்';

  @override
  String get contextMenuAddToFavorites => 'பிடித்தவைகளில் சேர்க்கவும்';

  @override
  String get contextMenuRemoveFromFavorites => 'பிடித்தவையிலிருந்து அகற்று';

  @override
  String get contextMenuGoToSeries => 'தொடருக்குச் செல்லவும்';

  @override
  String get contextMenuHideFromContinueWatching =>
      'தொடர்ந்து பார்க்கவும் பிரிவிலிருந்து மறை';

  @override
  String get contextMenuHideFromNextUp => 'அடுத்தது பிரிவிலிருந்து மறை';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'தொகுப்பில் சேர்';

  @override
  String get settingsAdministrationSubtitle => 'சேவையக நிர்வாக குழுவை அணுகவும்';

  @override
  String get settingsAccountSecurity => 'கணக்கு மற்றும் பாதுகாப்பு';

  @override
  String get settingsAccountSecuritySubtitle =>
      'அங்கீகாரம், பின் குறியீடு மற்றும் பெற்றோர் கட்டுப்பாடுகள்';

  @override
  String get settingsPersonalization => 'தனிப்பயனாக்கம்';

  @override
  String get settingsPersonalizationSubtitle =>
      'தீம், வழிசெலுத்தல், முகப்பு வரிசைகள் மற்றும் நூலகத் தெரிவுநிலை';

  @override
  String get settingsDynamicContent => 'டைனமிக் உள்ளடக்கம்';

  @override
  String get settingsDynamicContentSubtitle =>
      'மீடியா பார் மற்றும் காட்சி மேலடுக்குகள்';

  @override
  String get settingsPlaybackSyncplay => 'பின்னணி & SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'ஆடியோ/வீடியோ அமைப்புகள், வசன வரிகள், பதிவிறக்கங்கள் மற்றும் SyncPlay கட்டுப்பாடுகள்';

  @override
  String get settingsIntegrationsSubtitle =>
      'அமைப்புகள் ஒத்திசைவு, \"கண்டறியவும்\", மதிப்பீடுகள் மற்றும் பல';

  @override
  String get settingsAboutSubtitle =>
      'பயன்பாட்டின் பதிப்பு, சட்டத் தகவல் மற்றும் வரவுகள்';

  @override
  String get settingsAuthenticationSection => 'அங்கீகாரம்';

  @override
  String get settingsSortServersBy => 'சேவையகங்களை வரிசைப்படுத்தவும்';

  @override
  String get settingsLastUsed => 'கடைசியாக பயன்படுத்தப்பட்டது';

  @override
  String get settingsAlphabetical => 'அகரவரிசைப்படி';

  @override
  String get settingsConnectionSection => 'இணைப்பு';

  @override
  String get settingsAllowSelfSignedCerts =>
      'சுய-கையொப்பமிட்ட சான்றிதழ்களை அனுமதி';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'சுய-கையொப்பமிட்ட அல்லது தனிப்பட்ட-CA TLS சான்றிதழ்களைப் பயன்படுத்தும் சர்வர்களை நம்பும். நீங்கள் கட்டுப்படுத்தும் சர்வர்களுக்கு மட்டும் இயக்கவும். இது எல்லா இணைப்புகளுக்கும் சான்றிதழ் சரிபார்ப்பை முடக்கும்.';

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
  String get settingsPrivacyAndSafetySection => 'தனியுரிமை & பாதுகாப்பு';

  @override
  String get settingsBlockedRatings => 'தடுக்கப்பட்ட மதிப்பீடுகள்';

  @override
  String get settingsGeneralStyle => 'பொது உடை';

  @override
  String get settingsGeneralStyleSubtitle =>
      'தீம் உச்சரிப்புகள், பின்னணிகள், பார்த்த குறிகாட்டிகள் மற்றும் தீம் இசை';

  @override
  String get settingsDetailsScreen => 'விவரத் திரை';

  @override
  String get settingsDetailsScreenSubtitle =>
      'பாணி, பின்னணி மங்கல் மற்றும் தாவல் நடத்தை';

  @override
  String get settingsHomePage => 'முகப்பு பக்கம்';

  @override
  String get settingsHomePageSubtitle =>
      'பிரிவுகள், பட வகைகள், மேலடுக்குகள் மற்றும் மீடியா முன்னோட்டங்கள்';

  @override
  String get settingsLibrariesSubtitle =>
      'நூலகத் தெரிவுநிலை, கோப்புறைக் காட்சி மற்றும் பல சேவையக நடத்தை';

  @override
  String get settingsTwentyFourHourClock => '24 மணி நேர கடிகாரம்';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'கடிகாரம் எங்கு காட்டப்பட்டாலும் 24-மணி நேர வடிவமைப்பைப் பயன்படுத்தவும்';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'வழிசெலுத்தல் பட்டியில் ஷஃபிள் பட்டனைக் காட்டு';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'வழிசெலுத்தல் பட்டியில் வகைகள் பொத்தானைக் காட்டு';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'வழிசெலுத்தல் பட்டியில் பிடித்தவை பொத்தானைக் காட்டு';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'வழிசெலுத்தல் பட்டியில் நூலகங்கள் பொத்தானைக் காட்டு';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'வழிசெலுத்தல் பட்டியில் \"கண்டறியவும்\" பட்டனைக் காட்டு';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'மேல் வழிசெலுத்தல் பட்டியில் உரை லேபிள்களை எப்போதும் காட்டு';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'ஒரு நூலகத்திற்கு முகப்புப் பக்கத் தெரிவுநிலையை நிலைமாற்று. மாற்றங்கள் நடைமுறைக்கு வர Moon TV ஐ மீண்டும் தொடங்கவும்.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'மீடியா பார் & உள்ளூர் மாதிரிக்காட்சிகள்';

  @override
  String get settingsVisualOverlays => 'காட்சி மேலடுக்குகள்';

  @override
  String get settingsSeasonalSurprise => 'பருவகால ஆச்சரியம்';

  @override
  String get settingsMetadataAndRatings => 'மெட்டாடேட்டா & மதிப்பீடுகள்';

  @override
  String get settingsPluginScreenDescription =>
      'கூடுதல் மதிப்பீட்டு ஆதாரங்கள், \"கண்டறியவும்\" கோரிக்கைகள் மற்றும் ஒத்திசைக்கப்பட்ட விருப்பங்கள் உட்பட சர்வர்-பக்க ஒருங்கிணைப்புகளை Moonbase இயக்குகிறது.';

  @override
  String get settingsOfflineDownloads => 'ஆஃப்லைன் பதிவிறக்கங்கள்';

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
  String get settingsHigh => 'உயர்';

  @override
  String get settingsLow => 'குறைந்த';

  @override
  String get settingsCustomPath => 'தனிப்பயன் பாதை';

  @override
  String get settingsEnterDownloadFolderPath =>
      'பதிவிறக்க கோப்புறை பாதையை உள்ளிடவும்';

  @override
  String get settingsConcurrentDownloads => 'ஒரே நேரத்தில் பதிவிறக்கங்கள்';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'ஒரே நேரத்தில் பதிவிறக்குவதற்கான அதிகபட்ச உருப்படிகள்.';

  @override
  String get settingsAppInfo => 'பயன்பாட்டுத் தகவல்';

  @override
  String get settingsJoinDiscord => 'Discord இல் சேரவும்';

  @override
  String get settingsJoinDiscordSubtitle => 'சமூகத்துடன் அரட்டையடிக்கவும்';

  @override
  String get settingsJoinTheDiscord => 'Discord இல் சேரவும்';

  @override
  String get settingsSupportMoonfin => 'ஆதரவு Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'டெவலப்பருக்கு ஒரு காபி வழங்குங்கள்';

  @override
  String get settingsLegal => 'சட்டபூர்வமானது';

  @override
  String get settingsLicenses => 'உரிமங்கள்';

  @override
  String get settingsOpenSourceLicenseNotices => 'திறந்த மூல உரிம அறிவிப்புகள்';

  @override
  String get settingsPrivacyPolicy => 'தனியுரிமைக் கொள்கை';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Moon TV உங்கள் தரவை எவ்வாறு கையாள்கிறது';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'புதுப்பிப்புகளைச் சரிபார்க்கவும்';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'சமீபத்திய Moon TV வெளியீட்டைப் பார்க்கவும்';

  @override
  String get settingsPoweredByFlutter => 'Flutter மூலம் இயக்கப்படுகிறது';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# உரிம அறிவிப்புகள்',
      one: '# உரிம அறிவிப்பு',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'உள்ளடக்க வகை வடிகட்டியை கலக்கவும்';

  @override
  String get settingsVideoPlaybackPreferences =>
      'வீடியோ பின்னணி விருப்பத்தேர்வுகள்';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'முக்கிய வீடியோ இயந்திரம் மற்றும் ஸ்ட்ரீமிங் தர அமைப்புகள்';

  @override
  String get settingsAudioPreferences => 'ஆடியோ விருப்பத்தேர்வுகள்';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'ஆடியோ டிராக்குகள், செயலாக்கம் மற்றும் பாஸ்த்ரூ விருப்பங்கள்';

  @override
  String get settingsAutomationAndQueue => 'ஆட்டோமேஷன் & வரிசை';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'தானியங்கு பின்னணி மற்றும் வரிசைமுறை';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'பதிவிறக்க தரம், சேமிப்பக வரம்புகள் மற்றும் வரிசை அளவு';

  @override
  String get settingsSyncplaySubtitle =>
      'குழு அமர்வுகளுக்கான ஒத்திசைவு தர்க்கம்';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'சிறப்பு வீரர் அம்சங்கள். சில விருப்பங்கள் பின்னணி சிக்கல்களை ஏற்படுத்தக்கூடும் என்பதால் எச்சரிக்கையுடன் பயன்படுத்தவும்';

  @override
  String get settingsSkipIntrosAndOutros =>
      'அறிமுகங்கள் மற்றும் அவுட்ரோக்களை தவிர்க்கவா?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'மீடியா பிரிவு கவுண்ட்டவுன்';

  @override
  String get settingsProgressBar => 'முன்னேற்றப் பட்டி';

  @override
  String get settingsTimer => 'டைமர்';

  @override
  String get settingsBoth => 'இரண்டும்';

  @override
  String get settingsNone => 'எதுவுமில்லை';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'உடனடி பயனர்';

  @override
  String get settingsSkip => 'தவிர்க்கவும்';

  @override
  String get settingsDoNothing => 'எதுவும் செய்யாதே';

  @override
  String get settingsMaxBitrateDescription =>
      'ஸ்ட்ரீமிங் பிட்ரேட்டுக்கு வரம்பு அமைக்கவும். அதற்கு மேல் உள்ள எதுவும் பொருந்தும்படி மாற்றப்படும்.';

  @override
  String get settingsMaxResolutionDescription =>
      'பிளேயர் கோரும் அதிகபட்சத் தெளிவுத்திறனை வரம்பிடவும். அதைவிடக் கூர்மையான எதுவும் அந்தத் தெளிவுத்திறனுக்கு மாற்றப்படும்.';

  @override
  String get settingsPlayerZoomDescription =>
      'திரைக்கு ஏற்றவாறு வீடியோ எவ்வாறு அளவிடப்பட வேண்டும்.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'பிளேபேக் என்ஜின் (ஆண்ட்ராய்டு டிவி)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Android TV சாதனங்களில் இயல்புநிலை பின்னணி இயந்திரத்தைத் தேர்வுசெய்யவும். மாற்றங்கள் அடுத்த பின்னணி அமர்வுக்கு பொருந்தும்.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (பரிந்துரைக்கப்பட்டது)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (மரபு)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision ஃபால்பேக்';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision டிகோடிங் இல்லாத சாதனங்களில் Dolby Vision தலைப்புகளுக்கான நடத்தை.';

  @override
  String get settingsAskEachTime => 'ஒவ்வொரு முறையும் கேளுங்கள்';

  @override
  String get settingsPreferHdr10Fallback => 'HDR10 ஃபால்பேக்கை விரும்பு';

  @override
  String get settingsPreferServerTranscode => 'இணக்கமான பதிப்பை விரும்பு';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision சுயவிவரம் 7 நேரடி விளையாட்டு';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Dolby Vision சுயவிவரம் 7 மேம்படுத்தல்-அடுக்கு ஸ்ட்ரீம்கள் இயக்கப்பட வேண்டுமா என்பதைக் கட்டுப்படுத்துகிறது.';

  @override
  String get settingsAutoAftkrtEnabled => 'தானியங்கு (AFTKRT இயக்கப்பட்டது)';

  @override
  String get settingsEnabledOnThisDevice => 'இந்தச் சாதனத்தில் இயக்கப்பட்டது';

  @override
  String get settingsDisabledPreferTranscode =>
      'முடக்கப்பட்டது (டிரான்ஸ்கோடை விரும்பு)';

  @override
  String get settingsResumeRewindDescription =>
      'பிளேபேக்கை மீண்டும் தொடங்கும் போது (தொடர்ந்து பார்ப்பது அல்லது மீடியா உருப்படி பக்கத்திலிருந்து), எத்தனை வினாடிகள் திரும்பப் பெற வேண்டும்?';

  @override
  String get settingsUnpauseRewindDescription =>
      'இடைநிறுத்தம் பட்டனை அழுத்திய பின் பிளேபேக்கை மீண்டும் தொடங்கும் போது, ​​எத்தனை வினாடிகள் திரும்ப திரும்ப வேண்டும்?';

  @override
  String get settingsSkipBackLengthDescription =>
      'ரிவைண்ட் பட்டனை அழுத்திய பிறகு எத்தனை வினாடிகள் பின்வாங்க வேண்டும்.';

  @override
  String get settingsOneSecond => '1 வினாடி';

  @override
  String get settingsThreeSeconds => '3 வினாடிகள்';

  @override
  String get settingsFortyFiveSeconds => '45 வினாடிகள்';

  @override
  String get settingsSixtySeconds => '60 வினாடிகள்';

  @override
  String get settingsSkipForwardLengthDescription =>
      'ஃபாஸ்ட் ஃபார்வர்ட் பட்டனை அழுத்திய பிறகு எத்தனை வினாடிகள் முன்னோக்கி குதிக்க வேண்டும்.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'வெளிப்புற குறிவிலக்கிக்கு பிட்ஸ்ட்ரீம் ஏசி3';

  @override
  String get settingsCinemaMode => 'சினிமா பயன்முறை';

  @override
  String get settingsCinemaModeSubtitle =>
      'முக்கிய அம்சத்திற்கு முன் டிரெய்லர்கள்/ப்ரீரோல்களை இயக்கவும்';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'எபிசோட் கலைப்படைப்பு மற்றும் விளக்கத்துடன் கூடிய முழு அட்டையையும் நீட்டிக்கப்பட்டுள்ளது. மினிமல் ஒரு சிறிய கவுண்டவுன் மேலடுக்கைக் காட்டுகிறது. செயலிழந்தவர் ப்ராம்ட்டை முழுவதுமாக மறைக்கிறது.';

  @override
  String get settingsShort => 'குறுகிய';

  @override
  String get settingsLong => 'நீளமானது';

  @override
  String get settingsVeryLong => 'மிக நீளமானது';

  @override
  String get settingsVideoStartDelay => 'வீடியோ தொடங்குவதில் தாமதம்';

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
  String get settingsLiveTvDirect => 'நேரடி தொலைக்காட்சி நேரடி';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'நேரலை டிவியில் நேரடியாக விளையாடுவதை இயக்கு';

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
  String get settingsOpenGroups => 'குழுக்களைத் திற';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay குழுக்களை உருவாக்கவும், சேரவும் அல்லது நிர்வகிக்கவும்';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay இயக்கப்பட்டது';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'குழு பார்க்கும் அம்சங்களை இயக்கவும்';

  @override
  String get settingsSyncplayButton => 'SyncPlay பட்டன்';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'வழிசெலுத்தல் பட்டியில் SyncPlay பொத்தானைக் காட்டு';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'மேம்பட்ட திருத்தம்';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'நேர்த்தியான ஒத்திசைவு தர்க்கத்தை இயக்கு';

  @override
  String get settingsSyncplaySyncCorrection => 'ஒத்திசைவு திருத்தம்';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'ஒத்திசைவில் இருக்க, பிளேபேக்கைத் தானாகச் சரிசெய்யவும்';

  @override
  String get settingsSyncplaySpeedToSync => 'ஒத்திசைவுக்கான வேகம்';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'ஒத்திசைக்க, பின்னணி வேக சரிசெய்தலைப் பயன்படுத்தவும்';

  @override
  String get settingsSyncplaySkipToSync => 'ஒத்திசைவுக்குச் செல்லவும்';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'ஒத்திசைக்க தேடுவதைப் பயன்படுத்தவும்';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'குறைந்தபட்ச வேக தாமதம்';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'அதிகபட்ச வேக தாமதம்';

  @override
  String get settingsSyncplaySpeedDuration => 'வேக காலம்';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'குறைந்தபட்ச ஸ்கிப் தாமதம்';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay கூடுதல் ஆஃப்செட்';

  @override
  String get onNow => 'இப்போது';

  @override
  String get collections => 'தொகுப்புகள்';

  @override
  String get lastPlayed => 'கடைசியாக விளையாடியது';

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
    return 'சமீபத்தில் வெளியான $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'அடுத்த அத்தியாயத்தைத் தானாக இயக்கு';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'கிடைக்கும்போது அடுத்த அத்தியாயத்தைத் தானாக இயக்கும்.';

  @override
  String get skipSilenceTitle => 'அமைதியைத் தவிர்';

  @override
  String get skipSilenceSubtitle =>
      'ஸ்ட்ரீம் ஆதரிக்கும்போது அமைதியான ஆடியோ பிரிவுகளைத் தானாகத் தவிர்க்கும்.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'வெளிப்புற ஆடியோ விளைவுகளை அனுமதி';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'ஈக்வலைசர் மற்றும் விளைவு ஆப்ஸ் (எ.கா. Wavelet) Media3 இயக்க அமர்வுகளுடன் இணைய அனுமதிக்கும்.';

  @override
  String get disableTunnelingTitle => 'டன்னலிங்கை முடக்கு';

  @override
  String get disableTunnelingSubtitle =>
      'டன்னல் இல்லாத இயக்கத்தைக் கட்டாயப்படுத்தும். டன்னலிங் ஆடியோ/வீடியோ தடைகள் உள்ள சாதனங்களில் பயனுள்ளது.';

  @override
  String get enableTunnelingTitle => 'டன்னலிங்கை இயக்கு';

  @override
  String get enableTunnelingSubtitle =>
      'மேம்பட்டது. ஆடியோ மற்றும் வீடியோவை இணைந்த வன்பொருள் பாதை வழியாக அனுப்பும். சில சாதனங்களில் ஆடியோ/வீடியோ தடைகளை ஏற்படுத்துவதால் இயல்பாக அணைக்கப்பட்டுள்ளது.';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision சுயவிவரம் 7 ஐ HEVC உடன் மேப் செய்';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'DV அல்லாத சாதனங்களில் Dolby Vision சுயவிவரம் 7 ஸ்ட்ரீம்களை HDR10-இணக்கமான HEVC ஆக இயக்கும்.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'உள்ளமைந்த வசன வரி பாணிகளைப் பயன்படுத்து';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'வசன வரி தடத்தில் உள்ளமைந்த வண்ணங்கள், எழுத்துருக்கள் மற்றும் இருப்பிடத்தைப் பயன்படுத்தும். உங்கள் வசன வரி பாணி விருப்பங்களைப் பயன்படுத்த இதை முடக்கவும்.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'உள்ளமைந்த வசன வரி எழுத்துரு அளவுகளைப் பயன்படுத்து';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'வசன வரி தடத்தில் உள்ளமைந்த எழுத்துரு-அளவு குறிப்புகளைப் பயன்படுத்தும். உங்கள் பாணி விருப்பங்களில் உள்ள வசன வரி அளவைப் பயன்படுத்த இதை முடக்கவும்.';

  @override
  String get showMediaDetailsOnLibraryPage => 'மீடியா விவரங்களைக் காட்டு';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'நூலகப் பக்கங்களின் மேலே தேர்ந்தெடுக்கப்பட்ட உருப்படியின் விவரங்களைக் காட்டும்.';

  @override
  String get hideBackdropsInLibraries =>
      'உலாவும்போது பின்னணிப் படங்களை மறைக்கவா?';

  @override
  String get useDetailedSubHeadings =>
      'விரிவான துணைத் தலைப்புகளைப் பயன்படுத்து';

  @override
  String get useDetailedSubHeadingsDescription =>
      'நூலகப் பக்கங்களில் விரிவான அல்லது எளிய துணை வரிசையைக் காட்டும்.';

  @override
  String get savedThemesDeleteDialogTitle => 'சேமித்த தீமை நீக்கவா?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'இந்தச் சாதனத்தின் கேசிலிருந்து \"$themeName\" ஐ அகற்றவா?';
  }

  @override
  String get themeStore => 'தீம் ஸ்டோர்';

  @override
  String get themeStoreSubtitle => 'சமூகத் தீம்களை உலாவிச் சேமிக்கவும்';

  @override
  String get themeStoreDescription =>
      'மற்ற சேமித்த தீம்களைப் போலப் பயன்படுத்த ஒரு தீமைச் சேமிக்கவும்.';

  @override
  String get themeStoreEmpty => 'இப்போது தீம்கள் எதுவும் கிடைக்கவில்லை.';

  @override
  String get themeStoreLoadFailed =>
      'தீம் ஸ்டோரை ஏற்ற முடியவில்லை. உங்கள் இணைப்பைச் சரிபார்த்து மீண்டும் முயற்சிக்கவும்.';

  @override
  String get themeStoreSave => 'சேமி';

  @override
  String get themeStoreSaveAndApply => 'சேமித்துப் பயன்படுத்து';

  @override
  String get themeStoreSaved => 'சேமிக்கப்பட்டது';

  @override
  String get themeStoreInvalidMessage => 'இந்தத் தீமை ஏற்ற முடியவில்லை.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" சேமிக்கப்பட்டது.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'இந்தச் சாதனத்திலிருந்து \"$themeName\" நீக்கப்பட்டது.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\" ஐ நீக்க முடியவில்லை.';
  }

  @override
  String get savedThemesTitle => 'சேமித்த தீம்கள்';

  @override
  String get savedThemesDescription =>
      'இவை தற்போதைய சர்வரிலிருந்து பதிவிறக்கப்பட்ட தீம்கள். நீக்குவது இந்த உள்ளூர் நகலை மட்டுமே அகற்றும்.';

  @override
  String get savedThemesEmpty =>
      'இந்த சர்வருக்கான சேமித்த தீம்கள் எதுவும் கிடைக்கவில்லை.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • தற்போது செயலில்';
  }

  @override
  String get savedThemesDeleteTooltip => 'சேமித்த தீமை நீக்கு';

  @override
  String get savedThemesManageSubtitle =>
      'இந்தச் சாதனத்தில் பதிவிறக்கிய தீம்களை நிர்வகிக்கவும்';

  @override
  String get themeEditor => 'தீம் எடிட்டர்';

  @override
  String get themeEditorSubtitle =>
      'உங்கள் உலாவியில் Moonfin தீம் எடிட்டரைத் திறக்கும்';

  @override
  String get homeScreen => 'முகப்புத் திரை';

  @override
  String get bottomBar => 'கீழ்ப் பட்டி';

  @override
  String get homeRowsStyleClassic => 'கிளாசிக்';

  @override
  String get homeRowsStyleModern => 'மாடர்ன்';

  @override
  String get homeRowsSection => 'முகப்பு வரிசைகள்';

  @override
  String get homeRowDisplay => 'முகப்பு வரிசைக் காட்சி';

  @override
  String get homeRowSections => 'முகப்பு வரிசைப் பிரிவுகள்';

  @override
  String get homeRowToggles => 'முகப்பு வரிசை நிலைமாற்றிகள்';

  @override
  String get homeRowTogglesSubtitle =>
      'நூலகம் சார்ந்த முகப்பு வரிசை வகைகளை இயக்கவும் அல்லது முடக்கவும்';

  @override
  String get homeRowTogglesDescription =>
      'முகப்புப் பிரிவுகளில் வரிசைகளைக் காட்ட பின்வரும் நிலைமாற்றிகளை இயக்கவும்.';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'கிளாசிக் ஒவ்வொரு வரிசைக்கும் படவகை மற்றும் தகவல் மேலடுக்கைத் தக்கவைக்கும். மாடர்ன் போர்ட்ரெய்ட்-டு-பேக்டிராப் வரிசைகளைப் பயன்படுத்தும்.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'பிடித்தவை வரிசைகளைக் காட்டு';

  @override
  String get displayFavoritesRowsSubtitle =>
      'முகப்புப் பிரிவுகளில் பிடித்த திரைப்படங்கள், தொடர்கள் மற்றும் பிற பிடித்தவை வரிசைகளைக் காட்டும்.';

  @override
  String get favoritesRowSorting => 'பிடித்தவை வரிசை வரிசையாக்கம்';

  @override
  String get favoritesRowSortingDescription =>
      'பிடித்தவை வரிசைகளைச் சேர்த்த தேதி, வெளியீட்டுத் தேதி, அகர வரிசை மற்றும் பலவற்றின்படி வரிசைப்படுத்தும்.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'தொகுப்பு வரிசைகளைக் காட்டு';

  @override
  String get displayCollectionsRowsSubtitle =>
      'முகப்புப் பிரிவுகளில் தொகுப்பு வரிசைகளைக் காட்டும்.';

  @override
  String get collectionsRowSorting => 'தொகுப்பு வரிசை வரிசையாக்கம்';

  @override
  String get collectionsRowSortingDescription =>
      'தொகுப்பு வரிசைகளைச் சேர்த்த தேதி, வெளியீட்டுத் தேதி, அகர வரிசை மற்றும் பலவற்றின்படி வரிசைப்படுத்தும்.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'வகை வரிசைகளைக் காட்டு';

  @override
  String get displayGenresRowsSubtitle =>
      'முகப்புப் பிரிவுகளில் வகை வரிசைகளைக் காட்டும்.';

  @override
  String get genresRowSorting => 'வகை வரிசை வரிசையாக்கம்';

  @override
  String get genresRowSortingDescription =>
      'வகை வரிசைகளைச் சேர்த்த தேதி, வெளியீட்டுத் தேதி, அகர வரிசை மற்றும் பலவற்றின்படி வரிசைப்படுத்தும்.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'வகை வரிசை உருப்படிகள்';

  @override
  String get genresRowItemsDescription =>
      'வகை வரிசைகளில் திரைப்படங்கள், தொடர்கள் அல்லது இரண்டையும் காட்டும்.';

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
  String get displayPlaylistsRows => 'பிளேலிஸ்ட் வரிசைகளைக் காட்டு';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'முகப்புப் பிரிவுகளில் பிளேலிஸ்ட் வரிசைகளைக் காட்டும்.';

  @override
  String get playlistsRowSorting => 'பிளேலிஸ்ட் வரிசை வரிசையாக்கம்';

  @override
  String get playlistsRowSortingDescription =>
      'பிளேலிஸ்ட் வரிசைகளைச் சேர்த்த தேதி, வெளியீட்டுத் தேதி, அகர வரிசை மற்றும் பலவற்றின்படி வரிசைப்படுத்தும்.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'ஆடியோ வரிசைகளைக் காட்டு';

  @override
  String get displayAudioRowsSubtitle =>
      'முகப்புப் பிரிவுகளில் ஆடியோ வரிசைகளைக் காட்டும்.';

  @override
  String get audioRowsSorting => 'ஆடியோ வரிசைகள் வரிசையாக்கம்';

  @override
  String get audioRowsSortingDescription =>
      'ஆடியோ வரிசைகளைச் சேர்த்த தேதி, வெளியீட்டுத் தேதி, அகர வரிசை மற்றும் பலவற்றின்படி வரிசைப்படுத்தும்.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'ஆடியோ பிளேலிஸ்ட்கள்';

  @override
  String get appearance => 'தோற்றம்';

  @override
  String get layout => 'அமைப்பு';

  @override
  String get theme => 'தீம்';

  @override
  String get keyboard => 'விசைப்பலகை';

  @override
  String get navButtons => 'பட்டன்கள்';

  @override
  String get rendering => 'ரெண்டரிங்';

  @override
  String get mpvConfiguration => 'MPV உள்ளமைவு';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'வெளிப்புற பிளேயர் ஆப்';

  @override
  String get externalPlayerAppDescription =>
      'நீண்ட-அழுத்த இயக்க விருப்பத்தை இயக்க வெளிப்புற பிளேயரை அமைக்கவும்';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'இயக்கம் தொடங்கும்போது ஆப் தேர்வியைக் காட்டும்.';

  @override
  String get loadingInstalledPlayers =>
      'நிறுவப்பட்ட பிளேயர்கள் ஏற்றப்படுகின்றன...';

  @override
  String get connection => 'இணைப்பு';

  @override
  String get audioTranscodeTarget => 'ஆடியோ டிரான்ஸ்கோட் இலக்கு';

  @override
  String get passthrough => 'பாஸ்த்ரூ';

  @override
  String get supportedOnThisDevice => 'இந்தச் சாதனத்தில் ஆதரிக்கப்படுகிறது';

  @override
  String get notSupportedOnThisDevice => 'இந்தச் சாதனத்தில் ஆதரிக்கப்படவில்லை';

  @override
  String get mediaPlayerBehavior => 'மீடியா பிளேயர் நடத்தை';

  @override
  String get playbackEnhancements => 'இயக்க மேம்பாடுகள்';

  @override
  String get alwaysOn => 'எப்போதும் இயக்கத்தில்.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'தவிர் அவுட்ரோவை அடுத்தது காட்சியால் மாற்று';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'தவிர் அவுட்ரோ பட்டனுக்குப் பதிலாக அடுத்தது மேலடுக்கைக் காட்டும்.';

  @override
  String get playerRouting => 'பிளேயர் ரூட்டிங்';

  @override
  String get preferSoftwareDecoders => 'மென்பொருள் டிகோடர்களை விரும்பு';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'வன்பொருள் டிகோடர்களுக்கு முன் FFmpeg (ஆடியோ) மற்றும் libgav1 (AV1) ஐப் பயன்படுத்தும். HDMI ஆடியோ பாஸ்த்ரூ செயலிழந்தால் முடக்கவும்.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV இல் தேர்ந்தெடுத்த வெளிப்புற ஆப்பில் வீடியோ இயக்கத்தைத் திறக்கும்.';

  @override
  String get automaticQueuing => 'தானியங்கி வரிசைப்படுத்தல்';

  @override
  String get preferSdhSubtitles => 'SDH வசன வரிகளை விரும்பு';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'தானாகத் தேர்ந்தெடுக்கும்போது SDH/CC வசன வரி தடங்களுக்கு முன்னுரிமை அளிக்கும்.';

  @override
  String get webDiagnostics => 'வலை கண்டறிதல்கள்';

  @override
  String get webDiagnosticsTitle => 'Moon TV வலை கண்டறிதல்கள்';

  @override
  String get webDiagnosticsIntro =>
      'உலாவி இணைப்புச் சிக்கல்களை (CORS, கலப்பு உள்ளடக்கம் மற்றும் கண்டுபிடிப்பு அமைப்புகள்) கண்டறிய இந்தப் பக்கத்தைப் பயன்படுத்தவும்.';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'கலப்பு-உள்ளடக்கத் தோல்வி கண்டறியப்பட்டது';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS/Preflight தோல்வி கண்டறியப்பட்டது';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'ஒரு HTTPS பக்கம் HTTP சர்வர் URL ஐ அழைக்க முயல்வதை Moon TV கண்டறிந்தது. உங்கள் சர்வரை அடையும் முன்பே உலாவிகள் இந்தக் கோரிக்கையைத் தடுக்கின்றன.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'மீடியா சர்வரில் CORS அல்லது preflight தலைப்புகள் இல்லாததால் பொதுவாக ஏற்படும் உலாவி-நிலைக் கோரிக்கைத் தோல்வியை Moon TV கண்டறிந்தது.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'இலக்கு URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'விவரம்: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'தற்போதைய இயக்க நேரச் சூழல்';

  @override
  String get webDiagnosticsOrigin => 'மூலம்';

  @override
  String get webDiagnosticsScheme => 'திட்டம்';

  @override
  String get webDiagnosticsPluginMode => 'செருகுநிரல் முறை';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC ஸ்கேன்';

  @override
  String get webDiagnosticsForcedServerUrl => 'கட்டாய சர்வர் URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'இயல்பு சர்வர் URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'கண்டுபிடிப்பு ப்ராக்ஸி URL';

  @override
  String get notConfigured => 'உள்ளமைக்கப்படவில்லை';

  @override
  String get webDiagnosticsMixedContent => 'கலப்பு உள்ளடக்கம்';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'இந்தப் பக்கம் HTTPS வழியாக ஏற்றப்படுகிறது, ஆனால் உள்ளமைக்கப்பட்ட ஒன்று அல்லது அதற்கு மேற்பட்ட URL கள் HTTP ஆக உள்ளன. HTTPS பக்கங்கள் HTTP API களை அழைப்பதை உலாவிகள் தடுக்கின்றன.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'தீர்வு: உங்கள் மீடியா சர்வர் அல்லது ப்ராக்ஸி எண்ட்பாயின்ட்டை HTTPS வழியாக வழங்கவும், அல்லது நம்பகமான உள்ளூர் நெட்வொர்க்குகளில் மட்டும் Moon TV ஐ HTTP வழியாக ஏற்றவும்.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'தற்போதைய இயக்க நேர அமைப்புகளிலிருந்து வெளிப்படையான கலப்பு-உள்ளடக்க உள்ளமைவு எதுவும் கண்டறியப்படவில்லை.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS சரிபார்ப்புப் பட்டியல்';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Access-Control-Allow-Origin இல் உலாவி மூலத்தை அனுமதிக்கவும்.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Access-Control-Allow-Headers இல் Authorization, X-Emby-Authorization மற்றும் X-Emby-Token ஐச் சேர்க்கவும்.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• ஸ்ட்ரீமிங் மற்றும் தேடல் நடத்தைக்காக Content-Range மற்றும் Accept-Ranges ஐ வெளிப்படுத்தவும்.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS preflight கோரிக்கைகளுக்கு 204 ஐத் திருப்பவும்.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'எடுத்துக்காட்டு தலைப்புத் துணுக்கு (nginx-பாணி)';

  @override
  String get note => 'குறிப்பு';

  @override
  String get webDiagnosticsNonWebNote =>
      'இந்தக் கண்டறிதல் வழி வலை பதிப்புகளுக்காக உருவாக்கப்பட்டது. வேறு தளத்தில் இதைப் பார்த்தால், இந்தச் சரிபார்ப்புகள் பொருந்தாமல் போகலாம்.';

  @override
  String get backToServerSelect => 'சர்வர் தேர்வுக்குத் திரும்பு';

  @override
  String get signOutAllUsers => 'எல்லா பயனர்களையும் வெளியேற்று';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'மைக்ரோஃபோன் அனுமதி நிரந்தரமாக மறுக்கப்பட்டது. சிஸ்டம் அமைப்புகளில் அதை இயக்கவும்.';

  @override
  String get voiceSearchPermissionRequired =>
      'குரல் தேடலுக்கு மைக்ரோஃபோன் அனுமதி தேவை.';

  @override
  String get voiceSearchNoMatch => 'அது புரியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get voiceSearchNoSpeechDetected => 'பேச்சு எதுவும் கண்டறியப்படவில்லை.';

  @override
  String get voiceSearchMicrophoneError => 'மைக்ரோஃபோன் பிழை.';

  @override
  String get voiceSearchNeedsInternet => 'குரல் தேடலுக்கு இணையம் தேவை.';

  @override
  String get voiceSearchServiceBusy =>
      'குரல் சேவை பயன்பாட்டில் உள்ளது. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'மைக்ரோஃபோன் அனுமதி நிரந்தரமாக மறுக்கப்பட்டது.';

  @override
  String get microphonePermissionDenied => 'மைக்ரோஃபோன் அனுமதி மறுக்கப்பட்டது.';

  @override
  String get speechRecognitionUnavailable =>
      'இந்தச் சாதனத்தில் பேச்சு அறிதல் கிடைக்கவில்லை.';

  @override
  String get openIosRoutePicker => 'iOS வழி தேர்வியைத் திற';

  @override
  String get airPlayRoutePickerUnavailable =>
      'இந்தச் சாதனத்தில் AirPlay வழி தேர்வி கிடைக்கவில்லை.';

  @override
  String get videos => 'வீடியோக்கள்';

  @override
  String get trailers => 'டிரெய்லர்கள்';

  @override
  String get programs => 'நிகழ்ச்சிகள்';

  @override
  String get songs => 'பாடல்கள்';

  @override
  String get photoAlbums => 'புகைப்பட ஆல்பங்கள்';

  @override
  String get photos => 'புகைப்படங்கள்';

  @override
  String get people => 'நபர்கள்';

  @override
  String get recentlyReleasedEpisodes => 'சமீபத்தில் வெளியான அத்தியாயங்கள்';

  @override
  String get watchAgain => 'மீண்டும் பார்';

  @override
  String get guestAppearances => 'விருந்தினர் தோற்றங்கள்';

  @override
  String get appearancesSeerr => 'தோற்றங்கள்';

  @override
  String get crewContributionsSeerr => 'குழுப் பங்களிப்புகள்';

  @override
  String get watchWithGroup => 'குழுவுடன் பார்';

  @override
  String get errors => 'பிழைகள்';

  @override
  String get warnings => 'எச்சரிக்கைகள்';

  @override
  String get disk => 'வட்டு';

  @override
  String get openInBrowser => 'உலாவியில் திற';

  @override
  String get embeddedBrowserNotAvailable =>
      'இந்தத் தளத்தில் உள்ளமைந்த உலாவி கிடைக்கவில்லை.';

  @override
  String get adminRestartServerConfirmation =>
      'சர்வரை நிச்சயமாக மறுதொடக்கம் செய்ய வேண்டுமா?';

  @override
  String get adminShutdownServerConfirmation =>
      'சர்வரை நிச்சயமாக அணைக்க வேண்டுமா? அதை நீங்கள் கைமுறையாக மறுதொடக்கம் செய்ய வேண்டியிருக்கும்.';

  @override
  String get internal => 'உள்ளகம்';

  @override
  String get idle => 'செயலற்று';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'பயனர்கள் எவரும் இல்லை';

  @override
  String get adminNoUsersMatchSearch =>
      'உங்கள் தேடலுக்குப் பொருந்தும் பயனர்கள் இல்லை';

  @override
  String get adminNoDevicesFound => 'சாதனங்கள் எதுவும் இல்லை';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'தற்போதைய வடிகட்டிகளுக்குப் பொருந்தும் சாதனங்கள் இல்லை';

  @override
  String get passwordSet => 'கடவுச்சொல் அமைக்கப்பட்டது';

  @override
  String get noPasswordConfigured => 'கடவுச்சொல் உள்ளமைக்கப்படவில்லை';

  @override
  String get remoteAccess => 'தொலைநிலை அணுகல்';

  @override
  String get localOnly => 'உள்ளூர் மட்டும்';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'மீடியா அனலிட்டிக்ஸை ஏற்ற முடியவில்லை';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'எல்லா மீடியா நூலகங்களிலும் இணைந்த அனலிட்டிக்ஸ்.';

  @override
  String get analyticsTopArtists => 'சிறந்த கலைஞர்கள்';

  @override
  String get analyticsTopAuthors => 'சிறந்த ஆசிரியர்கள்';

  @override
  String get analyticsTopContributors => 'சிறந்த பங்களிப்பாளர்கள்';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நூலகங்கள்',
      one: '1 நூலகம்',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'இந்தத் தேர்வுக்கான அட்டவணைப்படுத்தப்பட்ட மீடியா மொத்தங்கள் இன்னும் கிடைக்கவில்லை.';

  @override
  String get analyticsLibraryDetails => 'நூலக விவரங்கள்';

  @override
  String get analyticsLibraryBreakdown => 'நூலக விவரப்பகுப்பு';

  @override
  String get analyticsNoLibrariesAvailable =>
      'நூலகங்கள் எதுவும் கிடைக்கவில்லை.';

  @override
  String get adminServerAdministrationTitle => 'சர்வர் நிர்வாகம்';

  @override
  String get adminServerPathData => 'தரவு';

  @override
  String get adminServerPathImageCache => 'படக் கேச்';

  @override
  String get adminServerPathCache => 'கேச்';

  @override
  String get adminServerPathLogs => 'பதிவுகள்';

  @override
  String get adminServerPathMetadata => 'மெட்டாடேட்டா';

  @override
  String get adminServerPathTranscode => 'டிரான்ஸ்கோட்';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'இந்த சர்வர் எந்த சர்வர் பாதைகளையும் திருப்பவில்லை.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% பயன்படுத்தப்பட்டது';
  }

  @override
  String get userActivity => 'பயனர் செயல்பாடு';

  @override
  String get systemEvents => 'சிஸ்டம் நிகழ்வுகள்';

  @override
  String get needsAttention => 'கவனம் தேவை';

  @override
  String get adminDrawerSectionServer => 'சர்வர்';

  @override
  String get adminDrawerSectionPlayback => 'இயக்கம்';

  @override
  String get adminDrawerSectionDevices => 'சாதனங்கள்';

  @override
  String get adminDrawerSectionAdvanced => 'மேம்பட்டது';

  @override
  String get adminDrawerSectionPlugins => 'செருகுநிரல்கள்';

  @override
  String get adminDrawerSectionLiveTv => 'நேரலை டிவி';

  @override
  String get homeVideos => 'வீட்டு வீடியோக்கள்';

  @override
  String get mixedContent => 'கலப்பு உள்ளடக்கம்';

  @override
  String get homeVideosAndPhotos => 'வீட்டு வீடியோக்கள் & புகைப்படங்கள்';

  @override
  String get mixedMoviesAndShows => 'கலப்பு திரைப்படங்கள் & நிகழ்ச்சிகள்';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'பதிவுகள் எதுவும் இல்லை';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension காப்பகத்தில் படப் பக்கங்கள் எதுவும் இல்லை.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'உள்ளமைந்த ரெண்டரர் தோல்வியடைந்தது ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB ரெண்டரர் தோல்வியடைந்தது ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'ரீடருக்கான உள்ளூர் கோப்பு காணவில்லை: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return '$uri இலிருந்து புத்தகத் தரவைத் திறக்கும்போது HTTP $status';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'படிக்கக்கூடிய புத்தக எண்ட்பாயின்ட் எதுவும் கிடைக்கவில்லை';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'ஆதரிக்கப்படாத காமிக் காப்பக வடிவம்: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'இந்தத் தளத்தில் CBR பிரித்தெடுத்தல் செருகுநிரல் கிடைக்கவில்லை.';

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
      '.cbr காப்பகத்தைப் பிரித்தெடுக்க முடியவில்லை.';

  @override
  String get cb7ExtractionUnavailable =>
      'இந்தத் தளத்தில் CB7 பிரித்தெடுத்தல் கிடைக்கவில்லை.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'இந்தத் தளத்தில் CB7 பிரித்தெடுத்தல் செருகுநிரல் கிடைக்கவில்லை.';

  @override
  String get closeGenrePanel => 'வகைப் பலகத்தை மூடு';

  @override
  String get loadingShuffle => 'கலைத்தல் ஏற்றப்படுகிறது...';

  @override
  String get libraryShuffleLabel => 'நூலக கலைத்தல்';

  @override
  String get randomShuffleLabel => 'சீரற்ற கலைத்தல்';

  @override
  String get genresShuffleLabel => 'வகைகள் கலைத்தல்';

  @override
  String get autoHdrSwitching => 'தானியங்கி HDR மாற்றம்';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR வீடியோ இயக்கத்திற்கு HDR ஐத் தானாக இயக்கி, வெளியேறும்போது காட்சி முறையை மீட்டமைக்கும்.';

  @override
  String get whenFullscreen => 'முழுத்திரையில் இருக்கும்போது';

  @override
  String get changeArtwork => 'கலைப்படைப்பை மாற்று';

  @override
  String get missing => 'காணவில்லை';

  @override
  String get transcodingLimits => 'டிரான்ஸ்கோடிங் வரம்புகள்';

  @override
  String get clearAllArtworkButton => 'எல்லா கலைப்படைப்புகளையும் அழிக்கவா?';

  @override
  String get clearAllArtworkWarning =>
      'பதிவிறக்கிய எல்லா கலைப்படைப்புகளையும் நிச்சயமாக அழிக்க வேண்டுமா?';

  @override
  String get confirmClear => 'அழித்தலை உறுதிசெய்';

  @override
  String confirmClearMessage(String itemType) {
    return 'இந்த $itemType ஐ நிச்சயமாக அழிக்க வேண்டுமா?';
  }

  @override
  String get uploadButton => 'பதிவேற்றவா?';

  @override
  String get resolutionLabel => 'தெளிவுத்திறன்: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'இடைமுக மொழியில் மட்டும் கலைப்படைப்பைக் காட்டு';

  @override
  String get confirmClearAll => 'அனைத்தையும் அழித்தலை உறுதிசெய்';

  @override
  String get imageUploadSuccess => 'படம் வெற்றிகரமாகப் பதிவேற்றப்பட்டது!';

  @override
  String imageUploadFailed(String error) {
    return 'படத்தைப் பதிவேற்ற முடியவில்லை: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'படத்தை அமைக்க முடியவில்லை: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'படத்தை நீக்க முடியவில்லை: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'எல்லா கலைப்படைப்புகளையும் அழிக்க முடியவில்லை: $error';
  }

  @override
  String get yes => 'ஆம்';

  @override
  String get posterCategory => 'போஸ்டர்';

  @override
  String get backdropsCategory => 'பின்னணிப் படங்கள்';

  @override
  String get bannerCategory => 'பேனர்';

  @override
  String get logoCategory => 'லோகோ';

  @override
  String get thumbnailCategory => 'சிறுபடம்';

  @override
  String get artCategory => 'கலை';

  @override
  String get discArtCategory => 'வட்டுக் கலை';

  @override
  String get screenshotCategory => 'ஸ்கிரீன்ஷாட்';

  @override
  String get boxCoverCategory => 'பெட்டி அட்டை';

  @override
  String get boxRearCoverCategory => 'பெட்டி பின் அட்டை';

  @override
  String get menuArtCategory => 'மெனு கலை';

  @override
  String get confirmItemPoster => 'போஸ்டர்';

  @override
  String get confirmItemBackdrop => 'பின்னணிப் படம்';

  @override
  String get confirmItemBanner => 'பேனர்';

  @override
  String get confirmItemLogo => 'லோகோ';

  @override
  String get confirmItemThumbnail => 'சிறுபடம்';

  @override
  String get confirmItemArt => 'கலை';

  @override
  String get confirmItemDiscArt => 'வட்டுக் கலை';

  @override
  String get confirmItemScreenshot => 'ஸ்கிரீன்ஷாட்';

  @override
  String get confirmItemBoxCover => 'பெட்டி அட்டை';

  @override
  String get confirmItemBoxRearCover => 'பெட்டி பின் அட்டை';

  @override
  String get confirmItemMenuArt => 'மெனு கலை';

  @override
  String get resolutionAll => 'அனைத்தும்';

  @override
  String get resolutionHigh => 'உயர் (1080p+)';

  @override
  String get resolutionMedium => 'நடுத்தரம் (720p)';

  @override
  String get resolutionLow => 'குறைவு (<720p)';

  @override
  String get sources => 'ஆதாரங்கள்';

  @override
  String get audiobookChapters => 'அத்தியாயங்கள்';

  @override
  String get audiobookBookmarks => 'புக்மார்க்குகள்';

  @override
  String get audiobookNotes => 'குறிப்புகள்';

  @override
  String get audiobookQueue => 'வரிசை';

  @override
  String get audiobookTimeline => 'காலவரிசை';

  @override
  String get audiobookTimelineEmpty => 'காலவரிசை காலியாக உள்ளது';

  @override
  String get audiobookFocusedTimeline => 'மையப்படுத்திய காலவரிசை';

  @override
  String get audiobookExportBookmarks => 'புக்மார்க்குகளை ஏற்றுமதி செய்';

  @override
  String get audiobookExportNotes => 'குறிப்புகளை ஏற்றுமதி செய்';

  @override
  String get audiobookExportAll => 'அனைத்தையும் ஏற்றுமதி செய்';

  @override
  String audiobookExportSuccess(String path) {
    return '$path இற்கு ஏற்றுமதி செய்யப்பட்டது';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'ஏற்றுமதி தோல்வியடைந்தது: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'பாடல் வரிகள்';

  @override
  String get audiobookAddBookmark => 'புக்மார்க்கைச் சேர்';

  @override
  String get audiobookAddNote => 'குறிப்பைச் சேர்';

  @override
  String get audiobookEditNote => 'குறிப்பைத் திருத்து';

  @override
  String get audiobookNoteHint => 'இந்தத் தருணத்திற்கு ஒரு குறிப்பை எழுதவும்';

  @override
  String get audiobookSleepTimer => 'தூக்க டைமர்';

  @override
  String get audiobookSleepOff => 'ஆஃப்';

  @override
  String get audiobookSleepEndOfChapter => 'அத்தியாயத்தின் முடிவில்';

  @override
  String get audiobookSleepCustom => 'தனிப்பயன்';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining மீதம்';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நிமி',
      one: '1 நிமி',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'இயக்க வேகம்';

  @override
  String get audiobookRemainingTime => 'மீதம்';

  @override
  String get audiobookElapsedTime => 'கடந்தது';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'பின் $secondsவி';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'முன் $secondsவி';
  }

  @override
  String get audiobookPreviousChapter => 'முந்தைய அத்தியாயம்';

  @override
  String get audiobookNextChapter => 'அடுத்த அத்தியாயம்';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'அத்தியாயம் $current / $total';
  }

  @override
  String get audiobookNoChapters => 'அத்தியாயங்கள் இல்லை';

  @override
  String get audiobookNoBookmarks => 'இன்னும் புக்மார்க்குகள் இல்லை';

  @override
  String get audiobookNoNotes => 'இன்னும் குறிப்புகள் இல்லை';

  @override
  String audiobookBookmarkAdded(String position) {
    return '$position இல் புக்மார்க் சேர்க்கப்பட்டது';
  }

  @override
  String get audiobookSpeedReset => '1.0x க்கு மீட்டமை';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'சேமி';

  @override
  String get audiobookCancel => 'ரத்துசெய்';

  @override
  String get audiobookDelete => 'நீக்கு';

  @override
  String get subtitlePreferences => 'வசன வரி விருப்பங்கள்';

  @override
  String get subtitlePreferencesDescription =>
      'வசன வரி முறைகள், இயல்பு மொழிகள், தோற்றம் மற்றும் ரெண்டரிங் விருப்பங்களை மாற்றவும்.';

  @override
  String get subtitleRendering => 'வசன வரி ரெண்டரிங்';

  @override
  String get displayOptions => 'காட்சி விருப்பங்கள்';

  @override
  String get releaseDateAscending => 'வெளியீட்டுத் தேதி (ஏறுவரிசை)';

  @override
  String get releaseDateDescending => 'வெளியீட்டுத் தேதி (இறங்குவரிசை)';

  @override
  String get groupContributions => 'பங்களிப்புகளைக் குழுவாக்கு';

  @override
  String get groupMultipleRoles => 'பல பங்குகளைக் குழுவாக்கு';

  @override
  String get libraryWriteAccessWarningTitle => 'நூலக எழுத்து அணுகல் எச்சரிக்கை';

  @override
  String get libraryWriteAccessHowToFix => 'இதை எப்படிச் சரிசெய்வது:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. சர்வரில் உங்கள் மீடியா நூலகக் கோப்புறைகளுக்கு Jellyfin சேவை பயனருக்கு (எ.கா. jellyfin அல்லது Docker PUID/PGID) எழுது அனுமதிகளை வழங்கவும்.\n\n2. அல்லது, உங்கள் Jellyfin டாஷ்போர்டு -> Libraries க்குச் சென்று, இந்த நூலகத்தைத் திருத்தி, கலைப்படைப்பை Jellyfin இன் உள்ளக தரவுத்தளத்தில் சேமிக்க \'Save artwork into media folders\' ஐ முடக்கவும்.';

  @override
  String get dismiss => 'நிராகரி';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'உங்கள் \'$libraryName\' நூலகம் கலைப்படைப்பை நேரடியாக மீடியா கோப்புறைகளில் சேமிக்க உள்ளமைக்கப்பட்டுள்ளது (\'Save artwork into media folders\' இயக்கப்பட்டுள்ளது). இருப்பினும், Jellyfin எழுது அணுகலைச் சோதித்தபோது இந்த அடைவில் கோப்புகளை எழுத அனுமதி இல்லை:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'கலைப்படைப்பைப் புதுப்பிக்க Jellyfin தோல்வியடைந்தது போல் தெரிகிறது. உங்கள் நூலகம் கலைப்படைப்பை நேரடியாக மீடியா கோப்புறைகளில் சேமிக்க உள்ளமைக்கப்பட்டுள்ளது (\'Save artwork into media folders\' இயக்கப்பட்டுள்ளது). உங்கள் மீடியா அடைவுகளில் கோப்புகளை எழுத Jellyfin சர்வர் செயலுக்கு அனுமதி இல்லாதபோது இந்தப் பிழை பொதுவாக ஏற்படுகிறது.';

  @override
  String get externalLists => 'வெளிப்புறப் பட்டியல்கள்';

  @override
  String get replay => 'மீண்டும் இயக்கு';

  @override
  String get fileInformation => 'கோப்புத் தகவல்';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'அளவு: $size  •  வடிவம்: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'எல்லா ($count) ஆடியோ தடங்களையும் காட்டு';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'எல்லா ($count) வசன வரி தடங்களையும் காட்டு';
  }

  @override
  String get checkingDirectPlay => 'நேரடி இயக்கத் திறனைச் சரிபார்க்கிறது...';

  @override
  String get directPlayCapabilityLabel => 'நேரடி இயக்கத் திறன்: ';

  @override
  String get forced => 'கட்டாயம்';

  @override
  String get transcodeContainerNotSupported =>
      'கண்டெய்னர் வடிவத்தை பிளேயர் ஆதரிக்கவில்லை.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'வீடியோ கோடெக் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'ஆடியோ கோடெக் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'வசன வரி வடிவம் ஆதரிக்கப்படவில்லை (பதிவு தேவை).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'ஆடியோ சுயவிவரம் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'வீடியோ சுயவிவரம் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'வீடியோ லெவல் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'இந்தச் சாதனத்தில் வீடியோ தெளிவுத்திறன் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'வீடியோ பிட் ஆழம் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'வீடியோ ஃபிரேம் ரேட் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'கோப்பு பிட்ரேட் பிளேயர் ஸ்ட்ரீமிங் வரம்பை மீறுகிறது.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'வீடியோ பிட்ரேட் ஸ்ட்ரீமிங் வரம்பை மீறுகிறது.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'ஆடியோ பிட்ரேட் ஸ்ட்ரீமிங் வரம்பை மீறுகிறது.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'ஆடியோ சேனல்களின் எண்ணிக்கை ஆதரிக்கப்படவில்லை.';

  @override
  String get sortAlphabetical => 'அகர வரிசை';

  @override
  String get sortReleaseAscending => 'வெளியீட்டு வரிசை (ஏறுவரிசை)';

  @override
  String get sortReleaseDescending => 'வெளியீட்டு வரிசை (இறங்குவரிசை)';

  @override
  String get sortCustomDragDrop => 'தனிப்பயன் (இழுத்து விடு)';

  @override
  String get playlistSortOptions => 'பிளேலிஸ்ட் வரிசை விருப்பங்கள்';

  @override
  String get resetSort => 'வரிசையை மீட்டமை';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode ஐ மீண்டும் பார்';
  }

  @override
  String get rewatchPlaylist => 'பிளேலிஸ்ட்டை மீண்டும் பார்';

  @override
  String get noSubtitlesFound => 'வசன வரிகள் எதுவும் இல்லை.';

  @override
  String get adminControls => 'நிர்வாகக் கட்டுப்பாடுகள்';

  @override
  String get impellerRendering => 'ரெண்டரிங் எஞ்சின் (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller என்பது மென்மையான அனிமேஷன்கள் மற்றும் குறைவான தடங்கலுக்கான Flutter இன் நவீன GPU ரெண்டரர். சில TV பாக்ஸ்கள் மற்றும் பழைய GPU களில் இது கோளாறுகள் அல்லது கருப்பு வீடியோவை ஏற்படுத்தலாம்; அவற்றைக் கண்டால் இதை அணைக்கவும். தானியங்கி உங்கள் சாதனத்திற்கு ஏற்ற சிறந்த இயல்பைத் தேர்வுசெய்யும். பயன்படுத்த Moon TV ஐ மறுதொடக்கம் செய்யவும்.';

  @override
  String get impellerAuto => 'தானியங்கி';

  @override
  String get impellerOn => 'ஆன்';

  @override
  String get impellerOff => 'ஆஃப்';

  @override
  String get impellerRestartTitle => 'மறுதொடக்கம் தேவை';

  @override
  String get impellerRestartMessage =>
      'ரெண்டரிங் எஞ்சினை மாற்ற Moon TV மறுதொடக்கம் செய்ய வேண்டும். இப்போது ஆப்பை மூடி, பயன்படுத்த மீண்டும் திறக்கவும்.';

  @override
  String get impellerCloseNow => 'இப்போது ஆப்பை மூடு';

  @override
  String get adminRefreshLibrary => 'நூலகத்தைப் புதுப்பி';

  @override
  String get adminRefreshAllLibraries => 'எல்லா நூலகங்களையும் புதுப்பி';

  @override
  String get adminRepoSortDateOldest => 'சேர்த்த தேதி (பழையது முதலில்)';

  @override
  String get adminRepoSortDateNewest => 'சேர்த்த தேதி (புதியது முதலில்)';

  @override
  String get adminRepoSortNameAsc => 'அகர வரிசை (A முதல் Z)';

  @override
  String get adminRepoSortNameDesc => 'அகர வரிசை (Z முதல் A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'சர்வர் அனலிட்டிக்ஸ் ஏற்றப்படுகிறது... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'மூலத்துடன் பொருந்து';

  @override
  String get imdbTop250Movies => 'IMDb சிறந்த 250 திரைப்படங்கள்';

  @override
  String get imdbTop250TvShows => 'IMDb சிறந்த 250 டிவி நிகழ்ச்சிகள்';

  @override
  String get imdbMostPopularMovies => 'IMDb மிகவும் பிரபலமான திரைப்படங்கள்';

  @override
  String get imdbMostPopularTvShows =>
      'IMDb மிகவும் பிரபலமான டிவி நிகழ்ச்சிகள்';

  @override
  String get imdbLowestRatedMovies =>
      'IMDb குறைந்த மதிப்பிடப்பட்ட திரைப்படங்கள்';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb சிறந்த மதிப்பிடப்பட்ட ஆங்கிலத் திரைப்படங்கள்';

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
