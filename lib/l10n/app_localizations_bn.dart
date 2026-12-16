// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'অ্যাকাউন্ট পছন্দসমূহ';

  @override
  String get interfaceLanguage => 'ইন্টারফেসের ভাষা';

  @override
  String get systemLanguageDefault => 'সিস্টেম ডিফল্ট';

  @override
  String get signIn => 'সাইন ইন করুন';

  @override
  String get empty => 'খালি';

  @override
  String connectingToServer(String serverName) {
    return '$serverName এর সাথে সংযুক্ত হচ্ছে';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'পাসওয়ার্ড';

  @override
  String get username => 'ব্যবহারকারীর নাম';

  @override
  String get email => 'ইমেইল';

  @override
  String get quickConnectInstruction =>
      'আপনার সার্ভারের ওয়েব ড্যাশবোর্ডে এই কোডটি লিখুন:';

  @override
  String get waitingForAuthorization => 'অনুমোদনের জন্য অপেক্ষা করা হচ্ছে...';

  @override
  String get back => 'ফিরে যান';

  @override
  String get serverUnavailable => 'সার্ভার অনুপলব্ধ';

  @override
  String get loginFailed => 'লগইন ব্যর্থ হয়েছে';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect অনুপলব্ধ: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect অনুপলব্ধ ($status): $detail';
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
  String get whosWatching => 'কে দেখছে?';

  @override
  String get addUser => 'ব্যবহারকারী যোগ করুন';

  @override
  String get selectServer => 'সার্ভার নির্বাচন করুন';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV সংস্করণ $version';
  }

  @override
  String get savedServers => 'সংরক্ষিত সার্ভার';

  @override
  String get discoveredServers => 'আবিষ্কৃত সার্ভার';

  @override
  String get noneFound => 'একটিও পাওয়া যায়নি';

  @override
  String get unableToConnectToServer => 'সার্ভারের সাথে সংযোগ করতে অক্ষম৷';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'সার্ভার যোগ করুন';

  @override
  String get embyConnect => 'Emby সংযোগ করুন';

  @override
  String get removeServer => 'সার্ভার সরান';

  @override
  String removeServerConfirmation(String serverName) {
    return 'আপনার সার্ভার থেকে \"$serverName\" সরাতে চান?';
  }

  @override
  String get cancel => 'বাতিল করুন';

  @override
  String get remove => 'সরান';

  @override
  String get connectToServer => 'সার্ভারের সাথে সংযোগ করুন';

  @override
  String get serverAddress => 'সার্ভার ঠিকানা';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'সংযোগ করুন';

  @override
  String get secureStorageUnavailable => 'নিরাপদ সঞ্চয়স্থান অনুপলব্ধ৷';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV আপনার সিস্টেম কীরিং অ্যাক্সেস করতে পারেনি। লগইন চালিয়ে যেতে পারে, কিন্তু কীরিং আনলক না হওয়া পর্যন্ত নিরাপদ টোকেন স্টোরেজ অনুপলব্ধ হতে পারে।';

  @override
  String get ok => 'ঠিক আছে';

  @override
  String get settingsAppearanceTheme => 'অ্যাপ থিম';

  @override
  String get detailScreenStyle => 'বিস্তারিত স্ক্রিনের স্টাইল';

  @override
  String get detailScreenStyleSubtitle =>
      'ক্লাসিক হলো Moon TV-এর মূল কেন্দ্রীভূত লেআউট। মডার্ন হলো একটি রেসপনসিভ সিনেম্যাটিক লেআউট।';

  @override
  String get detailScreenStyleMoonfin => 'ক্লাসিক';

  @override
  String get detailScreenStyleModern => 'মডার্ন';

  @override
  String get expandedTabs => 'বিস্তৃত ট্যাব';

  @override
  String get expandedTabsSubtitle =>
      'ট্যাব ব্রাউজ করার সময় স্বয়ংক্রিয়ভাবে ট্যাবের বিষয়বস্তু দেখান। প্রতিটি ট্যাব নিজে খুলতে ও বন্ধ করতে চাইলে বন্ধ রাখুন।';

  @override
  String get showTechnicalDetails => 'টেকনিক্যাল বিবরণ দেখাবেন?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'ব্যানার সারাংশে কোডেক, রেজোলিউশন এবং স্ট্রিমের তথ্য দেখান';

  @override
  String get recommendationSystem => 'সুপারিশ সিস্টেম';

  @override
  String get recommendationSystemSubtitle =>
      'Moon TV Recommends-এর লোকাল-লাইব্রেরি অ্যালগরিদম অথবা অনলাইন TMDb-এর সাদৃশ্য মেট্রিক ব্যবহার করুন। দ্রষ্টব্য: অনলাইন সুপারিশের জন্য \"আবিষ্কার করুন\" সেট আপ করা থাকতে হবে।';

  @override
  String get recommendationSystemMoonfin => 'Moon TV Recommends';

  @override
  String get recommendationSystemTmdb => 'TMDb সাদৃশ্য';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'প্যারেন্টাল রেটিং সীমা প্রয়োগ করবেন?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'লক্ষ্য মিডিয়ার প্যারেন্টাল রেটিং অনুযায়ী Moon TV Recommends-এর সাজেশন সীমিত করুন';

  @override
  String get interfaceStyle => 'ইন্টারফেস স্টাইল';

  @override
  String get interfaceStyleSubtitle =>
      'স্বয়ংক্রিয় আপনার ডিভাইসের সাথে মিলিয়ে নেয়। নির্দিষ্ট চেহারা বেছে নিতে Apple বা Material নির্বাচন করুন।';

  @override
  String get interfaceStyleAutomatic => 'স্বয়ংক্রিয়';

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
  String get glassQuality => 'Glass কোয়ালিটি';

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
      'অটো এই ডিভাইসের জন্য সেরা glass ইফেক্ট বেছে নেয়। ফুল আসল ব্লার ব্যবহার করে; রিডিউসড হালকা glass ব্যবহার করে যা GPU শক্তি বাঁচায়।';

  @override
  String get glassQualityAuto => 'অটো';

  @override
  String get glassQualityFull => 'ফুল';

  @override
  String get glassQualityReduced => 'রিডিউসড';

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
      'অ্যাপ রিস্টার্ট না করে Moonfin এবং Neon Pulse এর মধ্যে পাল্টান';

  @override
  String get customThemeTitle => 'কাস্টম থিম';

  @override
  String get customThemeSubtitle =>
      'কাস্টম থিম Moon TV জুড়ে ভিজ্যুয়াল উপাদান বদলে দেয়। আপনার পছন্দ অনুযায়ী একটি বেছে নিন।';

  @override
  String get keyboardPreferSystemIme => 'সিস্টেম কীবোর্ড পছন্দ করুন';

  @override
  String get keyboardPreferSystemImeDescription =>
      'পাঠ্য এন্ট্রির জন্য ডিফল্টরূপে আপনার ডিভাইস ইনপুট পদ্ধতি ব্যবহার করুন৷';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'ক্লাসিক';

  @override
  String get themeMoonfinSubtitle => 'মূল পরিচ্ছন্ন ডিফল্ট।';

  @override
  String get themeNeonPulse => 'নিয়ন পালস';

  @override
  String get themeNeonPulseSubtitle =>
      'ম্যাজেন্টা গ্লো, সায়ান টেক্সট এবং শক্তিশালী ক্রোম কনট্রাস্ট সহ সিনথওয়েভ স্টাইলিং';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'ভাসমান গ্রেডিয়েন্ট ব্যাকড্রপ, ফ্রস্টেড সারফেস এবং Apple-নীল অ্যাকসেন্ট সহ liquid-glass স্টাইলিং';

  @override
  String get theme8BitHero => '৮-বিট হিরো';

  @override
  String get theme8BitHeroSubtitle =>
      'মোটা প্যালেট, ব্লকি বর্ডার, কড়া ড্রপ-শ্যাডো এবং পিক্সেল ফন্ট সহ রেট্রো পিক্সেল-আর্ট স্টাইলিং';

  @override
  String get embyConnectSignInSubtitle =>
      'আপনার Emby কানেক্ট অ্যাকাউন্ট দিয়ে সাইন ইন করুন';

  @override
  String get emailOrUsername => 'ইমেল বা ব্যবহারকারীর নাম';

  @override
  String get selectAServer => 'একটি সার্ভার নির্বাচন করুন';

  @override
  String get tryAgain => 'আবার চেষ্টা করুন';

  @override
  String get noLinkedServers =>
      'এই Emby সংযোগ অ্যাকাউন্টের সাথে কোন সার্ভার লিঙ্ক করা নেই';

  @override
  String get invalidEmbyConnectCredentials => 'অবৈধ Emby সংযোগ শংসাপত্র';

  @override
  String get invalidEmbyConnectLogin =>
      'অবৈধ Emby ব্যবহারকারীর নাম বা পাসওয়ার্ড সংযুক্ত করুন';

  @override
  String get embyConnectExchangeNotSupported =>
      'সার্ভার Emby সংযোগ বিনিময় সমর্থন করে না';

  @override
  String get embyConnectNetworkError =>
      'Emby সংযোগ বা নির্বাচিত সার্ভারের সাথে যোগাযোগ করার সময় নেটওয়ার্ক ত্রুটি';

  @override
  String get loadingLinkedServers => 'লিঙ্ক করা সার্ভার লোড হচ্ছে...';

  @override
  String get connectingToServerEllipsis => 'সার্ভারে সংযুক্ত হচ্ছে...';

  @override
  String get noReachableAddress => 'কোন পৌঁছানো ঠিকানা প্রদান করা হয়েছে';

  @override
  String get invalidServerExchangeResponse =>
      'সার্ভার এক্সচেঞ্জ এন্ডপয়েন্ট থেকে অবৈধ প্রতিক্রিয়া';

  @override
  String unableToConnectTo(String target) {
    return '$target এর সাথে সংযোগ করতে অক্ষম';
  }

  @override
  String get exitApp => 'প্রস্থান করুন Moon TV?';

  @override
  String get exitAppConfirmation => 'আপনি কি নিশ্চিত আপনি প্রস্থান করতে চান?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'প্রস্থান করুন';

  @override
  String get gameMenu => 'মেনু';

  @override
  String get gamePaused => 'পজ করা হয়েছে';

  @override
  String get gameSaveState => 'স্টেট সংরক্ষণ করুন';

  @override
  String get games => 'গেম';

  @override
  String get gameLoadState => 'স্টেট লোড করুন';

  @override
  String get gameFastForward => 'ফাস্ট-ফরওয়ার্ড';

  @override
  String get gameEmulatorSettings => 'এমুলেটর সেটিংস';

  @override
  String get gameNoCoreOptions => 'এই কোরে পরিবর্তনযোগ্য কোনো অপশন নেই।';

  @override
  String get gameHoldToOpenMenu => 'মেনু খুলতে চেপে ধরে রাখুন';

  @override
  String get gamePlaybackUnsupported => 'এই ডিভাইসে এখনও গেম খেলা সমর্থিত নয়।';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'কোন হোম সারি লোড করা যাবে না';

  @override
  String get noHomeRowsHint =>
      'সক্রিয় হোম বিভাগগুলিকে রিফ্রেশ বা হ্রাস করার চেষ্টা করুন।';

  @override
  String get retryHomeRows => 'হোম সারি পুনরায় চেষ্টা করুন';

  @override
  String get guide => 'গাইড';

  @override
  String get recordings => 'রেকর্ডিং';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'সময়সূচী';

  @override
  String get noItemsFound => 'কোন আইটেম পাওয়া যায়নি';

  @override
  String get home => 'হোম';

  @override
  String get browseAll => 'সব ব্রাউজ করুন';

  @override
  String get genres => 'জেনারস';

  @override
  String get collectionPlaceholder => 'সংগ্রহ আইটেম এখানে প্রদর্শিত হবে';

  @override
  String get browseByLetter => 'চিঠি দ্বারা ব্রাউজ করুন';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'বর্ণানুক্রমিক ব্রাউজ এখানে প্রদর্শিত হবে';

  @override
  String get suggestions => 'পরামর্শ';

  @override
  String get suggestionsPlaceholder => 'প্রস্তাবিত আইটেম এখানে প্রদর্শিত হবে';

  @override
  String get failedToLoadLibraries => 'লাইব্রেরি লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get noLibrariesFound => 'কোনো লাইব্রেরি পাওয়া যায়নি';

  @override
  String get library => 'লাইব্রেরি';

  @override
  String get displaySettings => 'প্রদর্শন সেটিংস';

  @override
  String get allGenres => 'সমস্ত জেনার';

  @override
  String get noGenresFound => 'কোন শৈলী পাওয়া যায়নি';

  @override
  String failedToLoadFolderError(String error) {
    return 'ফোল্ডার লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get thisFolderIsEmpty => 'এই ফোল্ডারটি খালি';

  @override
  String itemCountLabel(int count) {
    return '$count আইটেম';
  }

  @override
  String get failedToLoadFavorites => 'প্রিয় লোড করতে ব্যর্থ হয়েছে';

  @override
  String get retry => 'আবার চেষ্টা করুন';

  @override
  String get noFavoritesYet => 'এখনও কোন প্রিয়';

  @override
  String get favorites => 'প্রিয়';

  @override
  String totalCountItems(int count) {
    return '$count আইটেম';
  }

  @override
  String get continuing => 'অব্যাহত';

  @override
  String get ended => 'শেষ হয়েছে';

  @override
  String get sortAndFilter => 'বাছাই এবং ফিল্টার';

  @override
  String get sortBy => 'অনুসারে সাজান';

  @override
  String get display => 'প্রদর্শন';

  @override
  String get small => 'ছোট';

  @override
  String get medium => 'মাঝারি';

  @override
  String get large => 'বড়';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — ধরন';
  }

  @override
  String get views => 'ভিউ';

  @override
  String get albums => 'অ্যালবাম';

  @override
  String get albumArtists => 'অ্যালবাম শিল্পী';

  @override
  String get artists => 'শিল্পী';

  @override
  String get bookmarks => 'বুকমার্ক';

  @override
  String get noSavedBookmarks =>
      'এই শিরোনামের জন্য এখনও কোনও সংরক্ষিত বুকমার্ক নেই৷';

  @override
  String get openBook => 'বই খুলুন';

  @override
  String get chapter => 'অধ্যায়';

  @override
  String get page => 'পাতা';

  @override
  String get bookmark => 'বুকমার্ক';

  @override
  String get justNow => 'এইমাত্র';

  @override
  String minutesAgo(int count) {
    return '$count মিঃ আগে';
  }

  @override
  String hoursAgo(int count) {
    return '$count ঘন্টা আগে';
  }

  @override
  String daysAgo(int count) {
    return '$count দিন আগে';
  }

  @override
  String get discoverySubjects => 'আবিষ্কার বিষয়';

  @override
  String get pickDiscoverySubjects =>
      'ডিসকভারে কোন বিষয়ের ফিড দেখানো হবে তা বেছে নিন।';

  @override
  String get apply => 'প্রয়োগ করুন';

  @override
  String get openLink => 'লিঙ্ক খুলুন';

  @override
  String get scanWithYourPhone => 'আপনার ফোন দিয়ে স্ক্যান করুন';

  @override
  String get audiobookGenres => 'অডিওবুক জেনারস';

  @override
  String get pickAudiobookGenres =>
      'অডিওবুক ডিসকভারে কোন জেনার দেখানো হবে তা বেছে নিন।';

  @override
  String get discoverAudiobooks => 'অডিওবুক আবিষ্কার করুন';

  @override
  String get librivoxDescription =>
      'LibriVox থেকে জনপ্রিয় পাবলিক ডোমেন শিরোনাম।';

  @override
  String titlesCount(int count) {
    return '$count শিরোনাম';
  }

  @override
  String get scrollLeft => 'বাম দিকে স্ক্রোল করুন';

  @override
  String get scrollRight => 'ডানদিকে স্ক্রোল করুন';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'এই ধারাটি এখনই লোড করা যায়নি।';

  @override
  String get continueReading => 'পড়া চালিয়ে যান';

  @override
  String get savedHighlights => 'সংরক্ষিত হাইলাইট';

  @override
  String get continueListening => 'শোনা চালিয়ে যান';

  @override
  String get listen => 'শুনুন';

  @override
  String get resume => 'পুনরায় শুরু করুন';

  @override
  String get failedToLoadLibrary => 'লাইব্রেরি লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get popularNow => 'এখন জনপ্রিয়';

  @override
  String get savedForLater => 'পরে জন্য সংরক্ষিত';

  @override
  String get topListens => 'টপ লিসেনস';

  @override
  String get unreadDiscoveries => 'অপঠিত আবিষ্কার';

  @override
  String get pickUpAgain => 'আবার পিক আপ';

  @override
  String get bookHighlightsDescription =>
      'হাইলাইট, পছন্দ, বা পড়ার অগ্রগতি সহ আপনার বই।';

  @override
  String get handPickedFromLibrary => 'আপনার লাইব্রেরি থেকে হাতে বাছাই করা.';

  @override
  String get handPickedFromListeningQueue =>
      'আপনার শ্রবণ সারি থেকে হাতে-বাছাই করা.';

  @override
  String get booksWithHighlights => 'হাইলাইট, পছন্দ, বা পড়ার অগ্রগতি সহ বই।';

  @override
  String get jumpBackNarration =>
      'আপনার জায়গার জন্য শিকার না করে বর্ণনায় ফিরে যান।';

  @override
  String get unreadBooksReady => 'অপঠিত বই পরবর্তী শান্ত ঘন্টার জন্য প্রস্তুত.';

  @override
  String get quickAccessFavorites =>
      'আপনি যে বইগুলিতে ফিরে আসছেন সেগুলিতে দ্রুত অ্যাক্সেস।';

  @override
  String get searchAudiobooks => 'অডিওবুক অনুসন্ধান করুন';

  @override
  String get searchYourLibrary => 'আপনার লাইব্রেরি অনুসন্ধান করুন';

  @override
  String get pickUpStory => 'আপনি যেখানে ছেড়েছিলেন সেই গল্পটি তুলে ধরুন';

  @override
  String get savedPlacesChapters => 'আপনার সংরক্ষিত স্থান এবং অসমাপ্ত অধ্যায়';

  @override
  String authorsCount(int count) {
    return '$count লেখক';
  }

  @override
  String genresCount(int count) {
    return '$count জেনার';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% সম্পন্ন হয়েছে';
  }

  @override
  String get readyWhenYouAre => 'আপনি যখন প্রস্তুত';

  @override
  String get details => 'বিস্তারিত';

  @override
  String get listeningRoom => 'শোনার ঘর';

  @override
  String get bookmarksAndProgress => 'বুকমার্ক এবং অগ্রগতি';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count শিরোনাম পড়া-প্রথম ব্রাউজিংয়ের জন্য সাজানো হয়েছে।';
  }

  @override
  String get titles => 'শিরোনাম';

  @override
  String get allTitles => 'সব শিরোনাম';

  @override
  String get authors => 'লেখক';

  @override
  String get browseByAuthor => 'লেখক দ্বারা ব্রাউজ করুন';

  @override
  String get browseByGenre => 'জেনার দ্বারা ব্রাউজ করুন';

  @override
  String get discover => 'আবিষ্কার করুন';

  @override
  String get trendingTitlesOpenLibrary =>
      'Open Library থেকে বিষয় অনুসারে ট্রেন্ডিং শিরোনাম।';

  @override
  String get noBookmarkedItems => 'এখনও কোন বুকমার্ক করা আইটেম';

  @override
  String get nothingMatchesSection =>
      'এই বিভাগে এখনও কিছু মেলে না। অন্য ট্যাব ব্যবহার করে দেখুন বা লাইব্রেরি সিঙ্ক শেষ হওয়ার পরে ফিরে আসুন।';

  @override
  String noLabelFound(String label) {
    return '$label পাওয়া যায়নি';
  }

  @override
  String get folder => 'ফোল্ডার';

  @override
  String get filters => 'ফিল্টার';

  @override
  String get readingStatus => 'পড়ার অবস্থা';

  @override
  String get playedStatus => 'খেলার স্থিতি';

  @override
  String get readStatus => 'পড়ুন';

  @override
  String get watched => 'দেখা হয়েছে';

  @override
  String get unwatched => 'দেখা হয়নি';

  @override
  String get seriesStatus => 'সিরিজ স্ট্যাটাস';

  @override
  String get allLibraries => 'সব লাইব্রেরি';

  @override
  String get books => 'বই';

  @override
  String get latestBooks => 'সর্বশেষ বই';

  @override
  String get latestAudiobooks => 'সর্বশেষ অডিওবুক';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি বই',
      one: '১টি বই',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'বই';

  @override
  String get bookFormatAudiobook => 'অডিওবুক';

  @override
  String bookPercentRead(int percent) {
    return '$percent% পড়া হয়েছে';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time বাকি';
  }

  @override
  String get bookHeroRead => 'পড়ুন';

  @override
  String get bookHeroListen => 'শুনুন';

  @override
  String get author => 'লেখক';

  @override
  String get unknownAuthor => 'অজানা লেখক';

  @override
  String get uncategorized => 'অশ্রেণীভুক্ত';

  @override
  String get overview => 'ওভারভিউ';

  @override
  String get noLibrivoxDescription =>
      'এই শিরোনামের জন্য LibriVox দ্বারা এখনো কোনো বিবরণ দেওয়া হয়নি।';

  @override
  String get readers => 'পাঠক';

  @override
  String get openLinks => 'লিঙ্ক খুলুন';

  @override
  String get librivoxPage => 'LibriVox পৃষ্ঠা';

  @override
  String get internetArchive => 'ইন্টারনেট আর্কাইভ';

  @override
  String get rssFeed => 'আরএসএস ফিড';

  @override
  String get downloadZip => 'জিপ ডাউনলোড করুন';

  @override
  String sectionCountLabel(int count) {
    return '$count বিভাগ';
  }

  @override
  String get noOpenLibraryOverview =>
      'এই শিরোনামের জন্য Open Library থেকে এখনও কোনো ওভারভিউ উপলব্ধ নেই।';

  @override
  String get subjects => 'বিষয়';

  @override
  String get all => 'সব';

  @override
  String booksCount(int count) {
    return '$count বই';
  }

  @override
  String get couldNotLoadSubject => 'এই মুহূর্তে এই বিষয় লোড করা যায়নি.';

  @override
  String get audiobookDetails => 'অডিওবুকের বিবরণ';

  @override
  String authorsCountTitle(int count) {
    return '$count লেখক';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অডিওবুক',
      one: '১টি অডিওবুক',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'ট্র্যাক তালিকা';

  @override
  String get itemListPlaceholder => 'আইটেম তালিকা এখানে প্রদর্শিত হবে';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'মুছুন';

  @override
  String get save => 'সংরক্ষণ করুন';

  @override
  String get moreLikeThis => 'এই মত আরো';

  @override
  String get castAndCrew => 'কাস্ট এবং ক্রু';

  @override
  String get collection => 'সংগ্রহ';

  @override
  String get episodes => 'পর্বগুলি';

  @override
  String get seasons => 'সিজন';

  @override
  String get chapters => 'অধ্যায়';

  @override
  String get features => 'বৈশিষ্ট্য';

  @override
  String get movies => 'সিনেমা';

  @override
  String get musicVideos => 'মিউজিক ভিডিও';

  @override
  String get series => 'সিরিজ';

  @override
  String get other => 'অন্যান্য';

  @override
  String get discography => 'ডিসকোগ্রাফি';

  @override
  String get similarArtists => 'অনুরূপ শিল্পী';

  @override
  String get tableOfContents => 'সূচিপত্র';

  @override
  String get tracklist => 'ট্র্যাকলিস্ট';

  @override
  String discNumber(int number) {
    return 'ডিস্ক $number';
  }

  @override
  String get biography => 'জীবনী';

  @override
  String get authorDetails => 'লেখক বিস্তারিত';

  @override
  String get noOverviewAvailable =>
      'এই শিরোনামের জন্য এখনও কোনো ওভারভিউ উপলব্ধ নেই৷';

  @override
  String get noBiographyAvailable => 'এই লেখকের জন্য কোন জীবনী উপলব্ধ নেই।';

  @override
  String get noBooksFound => 'এই লেখকের জন্য কোন বই পাওয়া যায়নি।';

  @override
  String get unableToLoadAuthorDetails =>
      'এই মুহূর্তে লেখকের বিবরণ লোড করতে অক্ষম৷';

  @override
  String firstPublished(int year) {
    return 'প্রথম প্রকাশিত $year';
  }

  @override
  String published(int year) {
    return 'প্রকাশিত $year';
  }

  @override
  String get publicationDateUnknown => 'প্রকাশের তারিখ অজানা';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সিজন',
      one: '১টি সিজন',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return '$time এ শেষ হয়';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'আইটেম';

  @override
  String get extras => 'এক্সট্রা';

  @override
  String get behindTheScenes => 'নেপথ্যের দৃশ্য';

  @override
  String get deletedScenes => 'বাদ দেওয়া দৃশ্য';

  @override
  String get featurettes => 'ফিচারেট';

  @override
  String get interviews => 'সাক্ষাৎকার';

  @override
  String get scenes => 'দৃশ্য';

  @override
  String get shorts => 'শর্টস';

  @override
  String timeRemaining(String time) {
    return '$time বাকি';
  }

  @override
  String endsIn(String time) {
    return '$time-এ শেষ হবে';
  }

  @override
  String get view => 'দেখুন';

  @override
  String get resumeReading => 'পড়া পুনরায় শুরু করুন';

  @override
  String get read => 'পড়ুন';

  @override
  String resumeFrom(String position) {
    return '$position থেকে পুনরায় শুরু করুন';
  }

  @override
  String get startOver => 'ওভার শুরু করুন';

  @override
  String get restart => 'রিস্টার্ট করুন';

  @override
  String get readOffline => 'অফলাইনে পড়ুন';

  @override
  String get playOffline => 'অফলাইনে খেলুন';

  @override
  String get audio => 'অডিও';

  @override
  String get subtitles => 'সাবটাইটেল';

  @override
  String get version => 'সংস্করণ';

  @override
  String get cast => 'কাস্ট করুন';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'ট্রেলার';

  @override
  String get finished => 'সমাপ্ত';

  @override
  String get unread => 'অপঠিত';

  @override
  String get favorited => 'পছন্দের';

  @override
  String get favorite => 'প্রিয়';

  @override
  String get playlist => 'প্লেলিস্ট';

  @override
  String get downloaded => 'ডাউনলোড করা হয়েছে';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'সব ডাউনলোড করুন';

  @override
  String get download => 'ডাউনলোড করুন';

  @override
  String get deleteDownloaded => 'ডাউনলোড করা মুছুন';

  @override
  String get goToSeries => 'সিরিজে যান';

  @override
  String get editMetadata => 'মেটাডেটা সম্পাদনা করুন';

  @override
  String get less => 'কম';

  @override
  String get more => 'আরও';

  @override
  String get deleteItem => 'আইটেম মুছুন';

  @override
  String get deletePlaylist => 'প্লেলিস্ট মুছুন';

  @override
  String get deletePlaylistMessage => 'সার্ভার থেকে এই প্লেলিস্ট মুছবেন?';

  @override
  String get deleteItemMessage => 'সার্ভার থেকে এই আইটেমটি মুছবেন?';

  @override
  String get failedToDeletePlaylist => 'প্লেলিস্ট মুছে ফেলতে ব্যর্থ হয়েছে৷';

  @override
  String get failedToDeleteItem => 'আইটেম মুছে ফেলতে ব্যর্থ হয়েছে';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'প্লেলিস্টের নাম পরিবর্তন করুন';

  @override
  String get playlistName => 'প্লেলিস্টের নাম';

  @override
  String get deleteDownloadedAlbum => 'ডাউনলোড করা অ্যালবাম মুছুন';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '\"$title\" এর জন্য ডাউনলোড করা ট্র্যাকগুলি মুছবেন?';
  }

  @override
  String get downloadedTracksDeleted => 'ডাউনলোড করা ট্র্যাক মুছে ফেলা হয়েছে';

  @override
  String get downloadedTracksDeleteFailed =>
      'কিছু ডাউনলোড করা ট্র্যাক মুছে ফেলা যায়নি৷';

  @override
  String get noTracksLoaded => 'কোন ট্র্যাক লোড';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel লোড করা হয়নি';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'ডাউনলোড হচ্ছে $title ($count আইটেম)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'আপনি কি সার্ভার থেকে \"$name\" মুছে ফেলার বিষয়ে নিশ্চিত? এই ক্রিয়াটি পূর্বাবস্থায় ফেরানো যাবে না৷';
  }

  @override
  String get itemDeleted => 'আইটেম মুছে ফেলা হয়েছে';

  @override
  String get noPlayableTrailerFound =>
      'কোনো খেলার যোগ্য ট্রেলার পাওয়া যায়নি।';

  @override
  String unsupportedBookFormat(String extension) {
    return 'অসমর্থিত বই বিন্যাস: .$extension';
  }

  @override
  String get audioTrack => 'অডিও ট্র্যাক';

  @override
  String get subtitleTrack => 'সাবটাইটেল ট্র্যাক';

  @override
  String get none => 'কোনোটিই নয়';

  @override
  String get downloadSubtitlesLabel => 'সাবটাইটেল ডাউনলোড করুন...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'OpenSubtitles প্লাগইন ব্যবহার করে অনুসন্ধান করুন';

  @override
  String get downloadSubtitles => 'সাবটাইটেল ডাউনলোড করুন';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'নির্বাচিত সাবটাইটেলটি অবৈধ৷';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'সাবটাইটেল ডাউনলোড করা হয়েছে এবং নির্বাচিত হয়েছে: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'সাবটাইটেল ডাউনলোড করা হয়েছে। Jellyfin আইটেমটি রিফ্রেশ করার সময় এটি প্রদর্শিত হতে কিছুক্ষণ সময় নিতে পারে৷';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language এর জন্য কোনো দূরবর্তী সাবটাইটেল পাওয়া যায়নি।';
  }

  @override
  String get selectVersion => 'সংস্করণ নির্বাচন করুন';

  @override
  String versionNumber(int number) {
    return 'সংস্করণ $number';
  }

  @override
  String get downloadAllQuality => 'সব ডাউনলোড করুন — গুণমান';

  @override
  String get downloadQuality => 'ডাউনলোড কোয়ালিটি';

  @override
  String get originalFileNoReencoding => 'আসল ফাইল, কোন রি-এনকোডিং নেই';

  @override
  String get originalFilesNoReencoding => 'আসল ফাইল, কোন রি-এনকোডিং নেই';

  @override
  String get noEpisodesLoaded => 'কোনো পর্ব লোড করা হয়নি';

  @override
  String downloadingItem(String name, String quality) {
    return 'ডাউনলোড হচ্ছে $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'ডাউনলোড করা ফাইল মুছুন';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabel এর জন্য স্থানীয় ফাইল মুছে ফেলবেন?\n\nএটি স্টোরেজ স্পেস খালি করবে। আপনি পরে আবার ডাউনলোড করতে পারেন.';
  }

  @override
  String get downloadedFilesDeleted => 'ডাউনলোড করা ফাইল মুছে ফেলা হয়েছে';

  @override
  String get failedToDeleteFiles => 'ফাইল মুছে ফেলতে ব্যর্থ হয়েছে';

  @override
  String get deleteFiles => 'ফাইল মুছুন';

  @override
  String get director => 'পরিচালক';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'পরিচালক';

  @override
  String get writer => 'লেখক';

  @override
  String get writers => 'লেখক';

  @override
  String get studio => 'স্টুডিও';

  @override
  String studioMoreCount(int count) {
    return '+$count আরও';
  }

  @override
  String totalEpisodes(int count) {
    return '$count পর্বগুলি৷';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'পর্ব $number';
  }

  @override
  String chapterNumber(int number) {
    return 'অধ্যায় $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ট্র্যাক',
      one: '১টি ট্র্যাক',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অধ্যায়',
      one: '১টি অধ্যায়',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'জন্ম $date';
  }

  @override
  String died(String date) {
    return 'মারা গেছেন $date';
  }

  @override
  String age(int age) {
    return 'বয়স $age';
  }

  @override
  String get showLess => 'কম দেখান';

  @override
  String get readMore => 'আরও পড়ুন';

  @override
  String get shuffle => 'শাফেল';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'সব মিউজিক শাফল করুন';

  @override
  String get carSignInPrompt => 'আপনার ফোনে Moon TV-এ সাইন ইন করুন';

  @override
  String get carServerUnreachable => 'আপনার সার্ভারে পৌঁছানো যাচ্ছে না';

  @override
  String downloadsCount(int count) {
    return '$count ডাউনলোড';
  }

  @override
  String get perfectMatch => 'নিখুঁত ম্যাচ';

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
  String get mono => 'মোনো';

  @override
  String get stereo => 'স্টেরিও';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'রিমোট সাবটাইটেল $action এই ব্যবহারকারীর জন্য Jellyfin সাবটাইটেল পরিচালনার অনুমতি প্রয়োজন।';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'সাবটাইটেল $action ব্যর্থ হয়েছে: এই টাইটেলটি পাওয়া যায়নি।';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'রিমোট সাবটাইটেল $action ব্যর্থ হয়েছে: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'এই মুহূর্তে সাবটাইটেল $action ব্যর্থ হয়েছে। একটু পরে আবার চেষ্টা করুন।';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return '$action দূরবর্তী সাবটাইটেল করতে ব্যর্থ হয়েছে৷';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '\"$name\" এর জন্য ডাউনলোড করা সমস্ত পর্ব';
  }

  @override
  String get deleteSeasonFiles => 'এই সিজনে সব ডাউনলোড করা পর্ব';

  @override
  String get stillWatching => 'এখনও দেখছেন?';

  @override
  String get unableToLoadTrailerStream => 'ট্রেলার স্ট্রীম লোড করতে অক্ষম৷';

  @override
  String get trailerTimedOut => 'লোড করার সময় ট্রেলারের সময় শেষ হয়েছে৷';

  @override
  String get playbackFailedForTrailer =>
      'এই ট্রেলারের জন্য প্লেব্যাক ব্যর্থ হয়েছে৷';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'অফলাইন প্লেব্যাকের সময় কাস্টিং অনুপলব্ধ৷';

  @override
  String castActionFailed(String label, String error) {
    return '$label অ্যাকশন ব্যর্থ হয়েছে: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'কাস্ট ভলিউম সেট করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label নিয়ন্ত্রণ';
  }

  @override
  String get deviceVolume => 'ডিভাইসের ভলিউম';

  @override
  String get unavailable => 'অনুপলব্ধ';

  @override
  String get syncPosition => 'সিঙ্ক অবস্থান';

  @override
  String stopCast(String label) {
    return 'থামুন $label';
  }

  @override
  String get queueIsEmpty => 'সারি খালি';

  @override
  String trackNumber(int number) {
    return '$number ট্র্যাক করুন';
  }

  @override
  String get remotePlayback => 'রিমোট প্লেব্যাক';

  @override
  String get castingToGoogleCast => 'Google Cast এ কাস্ট করা হচ্ছে';

  @override
  String get castingViaAirPlay => 'AirPlay এর মাধ্যমে কাস্ট করা হচ্ছে';

  @override
  String get castingViaDlna => 'DLNA এর মাধ্যমে কাস্ট করা হচ্ছে';

  @override
  String secondsCount(int seconds) {
    return '$seconds সেকেন্ড';
  }

  @override
  String get longPressToUnlock => 'আনলক করতে দীর্ঘক্ষণ টিপুন';

  @override
  String get off => 'বন্ধ';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'অটো';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps এমবিপিএস';
  }

  @override
  String get bitrateOverride => 'বিটরেট ওভাররাইড';

  @override
  String get audioDelay => 'অডিও বিলম্ব';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'সাবটাইটেল বিলম্ব';

  @override
  String get reset => 'রিসেট করুন';

  @override
  String get playbackInformation => 'প্লেব্যাক তথ্য';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'প্লেব্যাক';

  @override
  String get playMethod => 'খেলার পদ্ধতি';

  @override
  String get directPlay => 'সরাসরি খেলা';

  @override
  String get transcoding => 'ট্রান্সকোডিং';

  @override
  String get transcodeReasons => 'ট্রান্সকোড কারণ';

  @override
  String get player => 'প্লেয়ার';

  @override
  String get container => 'ধারক';

  @override
  String get bitrate => 'বিটরেট';

  @override
  String get video => 'ভিডিও';

  @override
  String get resolution => 'রেজোলিউশন';

  @override
  String get hdr => 'এইচডিআর';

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
  String get codec => 'কোডেক';

  @override
  String get videoBitrate => 'ভিডিও বিটরেট';

  @override
  String get track => 'ট্র্যাক';

  @override
  String get channels => 'চ্যানেল';

  @override
  String get audioBitrate => 'অডিও বিটরেট';

  @override
  String get sampleRate => 'নমুনা হার';

  @override
  String get format => 'বিন্যাস';

  @override
  String get type => 'টাইপ';

  @override
  String get external => 'বাহ্যিক';

  @override
  String get embedded => 'এমবেডেড';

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
    return '$protocol সেশন ত্রুটি';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'বইয়ের বিবরণ লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB রেন্ডারিং ইন-অ্যাপ এখনও এই প্ল্যাটফর্মে উপলব্ধ নয়৷';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'এই ফর্ম্যাটটি (.$extension) এখনও অ্যাপ-এর মধ্যে রেন্ডার করা যাবে না।';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'এমবেডেড নথি রেন্ডারিং এই প্ল্যাটফর্মে অনুপলব্ধ৷';

  @override
  String get couldNotOpenExternalViewer => 'বাহ্যিক ভিউয়ার খুলতে পারেনি৷';

  @override
  String failedToOpenInAppReader(String error) {
    return 'অ্যাপ-মধ্যস্থ রিডার খুলতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'বুকমার্ক ইতিমধ্যে $label এ সংরক্ষিত হয়েছে।';
  }

  @override
  String bookmarkAdded(String label) {
    return 'বুকমার্ক যোগ করা হয়েছে: $label';
  }

  @override
  String get noBookmarksYet =>
      'এখনও কোন বুকমার্ক নেই.\nআপনার অবস্থান সংরক্ষণ করতে পড়ার সময় বুকমার্ক আইকনে আলতো চাপুন।';

  @override
  String get noTableOfContentsAvailable =>
      'বিষয়বস্তুর কোন সারণী পাওয়া যায় না';

  @override
  String pageLabel(int number) {
    return 'পৃষ্ঠা $number';
  }

  @override
  String get position => 'অবস্থান';

  @override
  String get bookReader => 'বই পাঠক';

  @override
  String formatExtension(String extension) {
    return 'বিন্যাস: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% পঠিত';
  }

  @override
  String get updating => 'আপডেট হচ্ছে...';

  @override
  String get markUnread => 'অপঠিত চিহ্নিত করুন';

  @override
  String get markAsRead => 'পঠিত হিসাবে চিহ্নিত করুন';

  @override
  String get reloadReader => 'রিডার রিলোড করুন';

  @override
  String get noPagesFound => 'কোন পেজ পাওয়া যায়নি.';

  @override
  String get failedToDecodePageImage => 'পৃষ্ঠার ছবি ডিকোড করতে ব্যর্থ হয়েছে৷';

  @override
  String resetZoom(String zoom) {
    return 'জুম রিসেট করুন (${zoom}x)';
  }

  @override
  String get singlePage => 'একক পৃষ্ঠা';

  @override
  String get twoPageSpread => 'দুই পৃষ্ঠার স্প্রেড';

  @override
  String get addBookmark => 'বুকমার্ক যোগ করুন';

  @override
  String get bookmarksEllipsis => 'বুকমার্ক...';

  @override
  String get markedAsRead => 'পঠিত হিসাবে চিহ্নিত করা হয়েছে৷';

  @override
  String get markedAsUnread => 'অপঠিত হিসাবে চিহ্নিত করা হয়েছে৷';

  @override
  String failedToUpdateReadState(String error) {
    return 'পঠিত অবস্থা আপডেট করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get themeSystem => 'থিম: সিস্টেম';

  @override
  String get themeLight => 'থিম: হালকা';

  @override
  String get themeDark => 'থিম: অন্ধকার';

  @override
  String get themeSepia => 'থিম: সেপিয়া';

  @override
  String get invertColorsFixedLayout => 'উল্টানো রং (স্থির বিন্যাস)';

  @override
  String get invertColorsPdf => 'ইনভার্ট কালার (পিডিএফ)';

  @override
  String get preparingInAppReader => 'অ্যাপ-মধ্যস্থ পাঠক প্রস্তুত করা হচ্ছে...';

  @override
  String get pdfDataNotAvailable => 'PDF ডেটা উপলব্ধ নেই।';

  @override
  String get readerFallbackModeActive => 'রিডার ফলব্যাক মোড সক্রিয়';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'এই প্ল্যাটফর্মটি $extension ফাইলের জন্য এমবেডেড ডকুমেন্ট ইঞ্জিন হোস্ট করতে পারে না।';
  }

  @override
  String get reloadReaderPlatformHint =>
      'একটি সমর্থিত প্ল্যাটফর্ম টার্গেটে স্যুইচ করার পরে রিলোড রিডার ব্যবহার করুন (Android, iOS, macOS)।';

  @override
  String get openExternally => 'বাহ্যিকভাবে খুলুন';

  @override
  String get noEpubChaptersFound => 'কোনো EPUB অধ্যায় পাওয়া যায়নি।';

  @override
  String get readerNotReady => 'পাঠক প্রস্তুত নয়।';

  @override
  String get seriesRecordings => 'সিরিজ রেকর্ডিং';

  @override
  String get now => 'এখন';

  @override
  String get sports => 'খেলাধুলা';

  @override
  String get news => 'খবর';

  @override
  String get kids => 'বাচ্চাদের';

  @override
  String get premiere => 'প্রিমিয়ার';

  @override
  String get guideTimeline => 'গাইড টাইমলাইন';

  @override
  String failedToLoadGuide(String error) {
    return 'গাইড লোড করতে ব্যর্থ হয়েছে: $error';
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
  String get noChannelsFound => 'কোনো চ্যানেল পাওয়া যায়নি';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'লাইভ';

  @override
  String guideNextProgram(String time, String title) {
    return 'পরবর্তী: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutesমি বাকি';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hoursঘ বাকি';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hoursঘ $minutesমি বাকি';
  }

  @override
  String get movie => 'মুভি';

  @override
  String get removedFromFavoriteChannels => 'প্রিয় চ্যানেল থেকে সরানো হয়েছে';

  @override
  String get addedToFavoriteChannels => 'প্রিয় চ্যানেল যোগ করা হয়েছে';

  @override
  String get failedToUpdateFavoriteChannel =>
      'প্রিয় চ্যানেল আপডেট করতে ব্যর্থ হয়েছে';

  @override
  String get unfavoriteChannel => 'অপছন্দের চ্যানেল';

  @override
  String get favoriteChannel => 'প্রিয় চ্যানেল';

  @override
  String get record => 'রেকর্ড করুন';

  @override
  String get cancelRecordingAction => 'রেকর্ডিং বাতিল করুন';

  @override
  String get programSetToRecord => 'প্রোগ্রাম রেকর্ড সেট';

  @override
  String get recordingCancelled => 'রেকর্ডিং বাতিল করা হয়েছে';

  @override
  String get unableToCreateRecording => 'রেকর্ডিং তৈরি করতে অক্ষম৷';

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
  String get watch => 'দেখুন';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String failedToPlayChannel(String name) {
    return '$name খেলতে ব্যর্থ হয়েছে';
  }

  @override
  String get failedToLoadRecordings => 'রেকর্ডিং লোড করতে ব্যর্থ হয়েছে';

  @override
  String get scheduledInNext24Hours => 'পরবর্তী 24 ঘন্টার মধ্যে নির্ধারিত';

  @override
  String get recentRecordings => 'সাম্প্রতিক রেকর্ডিং';

  @override
  String get tvSeries => 'টিভি সিরিজ';

  @override
  String get failedToLoadSchedule => 'শিডিউল লোড করা যায়নি';

  @override
  String get noScheduledRecordings => 'কোন নির্ধারিত রেকর্ডিং';

  @override
  String get cancelRecording => 'রেকর্ডিং বাতিল করবেন?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '\"$name\" এর নির্ধারিত রেকর্ডিং বাতিল করবেন?';
  }

  @override
  String get no => 'না';

  @override
  String get yesCancel => 'হ্যাঁ, বাতিল করুন';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'রেকর্ডিং বাতিল করতে ব্যর্থ হয়েছে';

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
  String get failedToLoadSeriesRecordings => 'সিরিজ রেকর্ডিং লোড করতে ব্যর্থ';

  @override
  String get noSeriesRecordings => 'কোনো সিরিজ রেকর্ডিং নেই';

  @override
  String get cancelSeriesRecording => 'সিরিজ রেকর্ডিং বাতিল করুন';

  @override
  String get cancelSeriesRecordingQuestion => 'সিরিজ রেকর্ডিং বাতিল করবেন?';

  @override
  String stopRecordingName(String name) {
    return '\"$name\" রেকর্ড করা বন্ধ করবেন?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'সিরিজ রেকর্ডিং বাতিল করতে ব্যর্থ হয়েছে';

  @override
  String get searchThisLibrary => 'এই লাইব্রেরিতে অনুসন্ধান করুন...';

  @override
  String get searchEllipsis => 'অনুসন্ধান করুন...';

  @override
  String noResultsForQuery(String query) {
    return '\"$query\" এর জন্য কোন ফলাফল নেই';
  }

  @override
  String searchFailedError(String error) {
    return 'অনুসন্ধান ব্যর্থ হয়েছে: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => '\"আবিষ্কার করুন\" অ্যাকাউন্টের ধরন';

  @override
  String get jellyfinAccount => 'সার্ভার অ্যাকাউন্ট';

  @override
  String get localAccount => 'স্থানীয়';

  @override
  String get savedMedia => 'সংরক্ষিত মিডিয়া';

  @override
  String get tvShows => 'টিভি শো';

  @override
  String get music => 'সঙ্গীত';

  @override
  String get musicAlbums => 'মিউজিক অ্যালবাম';

  @override
  String get noMediaInFilter => 'এই ফিল্টারে কোনো মিডিয়া নেই৷';

  @override
  String get noDownloadedMediaYet => 'এখনও কোন ডাউনলোড করা মিডিয়া';

  @override
  String get browseLibrary => 'লাইব্রেরি ব্রাউজ করুন';

  @override
  String get deleteDownload => 'ডাউনলোড মুছুন';

  @override
  String removeItemAndFiles(String name) {
    return '\"$name\" এবং এর ফাইলগুলি সরান?';
  }

  @override
  String tracksCount(int count) {
    return '$count ট্র্যাক';
  }

  @override
  String get album => 'অ্যালবাম';

  @override
  String get playAlbum => 'অ্যালবাম চালান';

  @override
  String failedToLoadAlbum(String error) {
    return 'অ্যালবাম লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name এর জন্য কোনো ডাউনলোড করা ট্র্যাক পাওয়া যায়নি।';
  }

  @override
  String get season => 'সিজন';

  @override
  String get errorLoadingEpisodes => 'পর্বগুলি লোড করার সময় ত্রুটি৷';

  @override
  String get noDownloadedEpisodes => 'কোনো ডাউনলোড করা পর্ব নেই';

  @override
  String get deleteEpisode => 'পর্ব মুছুন';

  @override
  String removeName(String name) {
    return '\"$name\" সরান?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes মিনিট';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'S$season E$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'পর্ব $number';
  }

  @override
  String get seriesNotFound => 'সিরিজ পাওয়া যায়নি';

  @override
  String get errorLoadingSeries => 'সিরিজ লোড করার সময় ত্রুটি';

  @override
  String get downloadedEpisodes => 'ডাউনলোড করা পর্ব';

  @override
  String seasonNumber(int number) {
    return 'ঋতু $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'বিশেষ';

  @override
  String get deleteSeason => 'সিজন মুছুন';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$season এ ডাউনলোড করা সমস্ত পর্ব মুছে ফেলবেন?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি পর্ব',
      one: '১টি পর্ব',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'স্টোরেজ ম্যানেজমেন্ট';

  @override
  String get storageBreakdown => 'স্টোরেজ ব্রেকডাউন';

  @override
  String get downloadedItems => 'ডাউনলোড করা আইটেম';

  @override
  String get deleteAllDownloads => 'সমস্ত ডাউনলোড মুছুন';

  @override
  String get deleteAllDownloadsWarning =>
      'এটি সমস্ত ডাউনলোড করা মিডিয়া ফাইল মুছে ফেলবে এবং পূর্বাবস্থায় ফেরানো যাবে না৷';

  @override
  String get deleteAll => 'সব মুছুন';

  @override
  String get deleteSelected => 'নির্বাচিত মুছুন';

  @override
  String deleteSelectedCount(int count) {
    return '$count ডাউনলোড করা আইটেম মুছবেন?';
  }

  @override
  String get musicAndAudiobooks => 'সঙ্গীত ও অডিওবুক';

  @override
  String get images => 'ছবি';

  @override
  String get database => 'ডাটাবেস';

  @override
  String ofStorageLimit(String limit) {
    return '$limit সীমা';
  }

  @override
  String get settings => 'সেটিংস';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'প্রমাণীকরণ';

  @override
  String get autoLoginServerManagement =>
      'স্বয়ংক্রিয় লগইন, সার্ভার ব্যবস্থাপনা';

  @override
  String get pinCode => 'পিন কোড';

  @override
  String get setUpPinCodeProtection => 'পিন কোড সুরক্ষা সেট আপ করুন৷';

  @override
  String get parentalControls => 'অভিভাবকীয় নিয়ন্ত্রণ';

  @override
  String get contentRatingRestrictions => 'বিষয়বস্তু রেটিং সীমাবদ্ধতা';

  @override
  String get bitRateResolutionBehavior => 'বিটরেট, রেজোলিউশন, আচরণ';

  @override
  String get languageSizeAppearance => 'ভাষা, আকার, চেহারা';

  @override
  String get qualityStorage => 'গুণমান, স্টোরেজ';

  @override
  String get serverSyncAndPluginStatus => 'সার্ভার সিঙ্ক এবং প্লাগইন অবস্থা';

  @override
  String get mediaRequestIntegration => 'মিডিয়া অনুরোধ ইন্টিগ্রেশন';

  @override
  String get switchServer => 'সার্ভার স্যুইচ করুন';

  @override
  String get signOut => 'সাইন আউট';

  @override
  String get versionLicenses => 'সংস্করণ, লাইসেন্স';

  @override
  String get account => 'হিসাব';

  @override
  String get signInAndSecurity => 'সাইন ইন এবং নিরাপত্তা';

  @override
  String get administration => 'প্রশাসন';

  @override
  String get serverSettingsUsersLibraries =>
      'সার্ভার সেটিংস, ব্যবহারকারী, লাইব্রেরি';

  @override
  String get customization => 'কাস্টমাইজেশন';

  @override
  String get themeAndLayout => 'থিম এবং বিন্যাস';

  @override
  String get videoAndSubtitles => 'ভিডিও এবং সাবটাইটেল';

  @override
  String get integrations => 'ইন্টিগ্রেশন';

  @override
  String get pluginAndRequests => 'প্লাগইন এবং অনুরোধ';

  @override
  String get customizeAccountPlaybackInterface =>
      'অ্যাকাউন্ট, প্লেব্যাক এবং ইন্টারফেস আচরণ কাস্টমাইজ করুন';

  @override
  String optionsCount(int count) {
    return '$count বিকল্প';
  }

  @override
  String get themeAndAppearance => 'থিম এবং চেহারা';

  @override
  String get focusBorderColor => 'ফোকাস বর্ডার রঙ';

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
  String get watchedIndicators => 'প্রেক্ষিত সূচক';

  @override
  String get always => 'সর্বদা';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'লুকান Unwatched';

  @override
  String get episodesOnly => 'শুধুমাত্র পর্ব';

  @override
  String get never => 'কখনই না';

  @override
  String get focusExpansionAnimation => 'ফোকাস সম্প্রসারণ অ্যানিমেশন';

  @override
  String get desktopUiScale => 'ডেস্কটপ UI স্কেল';

  @override
  String get scaleFocusedCards => 'স্কেল ফোকাসড বা হোভার্ড কার্ড এবং টাইলস';

  @override
  String get backgroundBackdrops => 'ব্যাকগ্রাউন্ড ব্যাকড্রপ';

  @override
  String get showBackdropImages => 'বিষয়বস্তুর পিছনে ব্যাকড্রপ ছবি দেখান';

  @override
  String get seriesThumbnails => 'সিরিজ থাম্বনেল';

  @override
  String get seriesThumbnailsDescription =>
      'শুধুমাত্র পর্বগুলি: সিরিজ আর্টওয়ার্ক ব্যবহার করুন যা প্রতিটি সারির চিত্রের প্রকারের সাথে মেলে';

  @override
  String get homeRowInfoOverlay => 'হোম সারি তথ্য ওভারলে';

  @override
  String get showTitleMetadataOnHomeRows =>
      'হোম সারি ব্রাউজ করার সময় শিরোনাম এবং মেটাডেটা দেখান';

  @override
  String get clockDisplay => 'ঘড়ি প্রদর্শন';

  @override
  String get inMenus => 'মেনুতে';

  @override
  String get inVideo => 'ভিডিওতে';

  @override
  String get seasonalEffects => 'মৌসুমি প্রভাব';

  @override
  String get seasonalEffectsDescription => 'ভিজ্যুয়াল এফেক্ট এবং ঋতু সজ্জা';

  @override
  String get snow => 'তুষার';

  @override
  String get fireworks => 'আতশবাজি';

  @override
  String get confetti => 'কনফেটি';

  @override
  String get fallingLeaves => 'ঝরে পড়া পাতা';

  @override
  String get themeMusic => 'থিম সঙ্গীত';

  @override
  String get playThemeMusicOnDetailPages =>
      'বিস্তারিত পৃষ্ঠাগুলিতে থিম সঙ্গীত চালান';

  @override
  String get themeMusicVolume => 'থিম মিউজিক ভলিউম';

  @override
  String get themeMusicSettingsSubtitle => 'বিস্তারিত পেজ, হোম সারি এবং ভলিউম';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'হোম সারি থিম সঙ্গীত';

  @override
  String get playWhenBrowsingHomeScreen => 'হোম স্ক্রীন ব্রাউজ করার সময় খেলুন';

  @override
  String get loopThemeMusic => 'থিম মিউজিক লুপ করুন';

  @override
  String get loopThemeMusicSubtitle =>
      'একবার চালানোর বদলে ট্র্যাকটি বারবার চালান';

  @override
  String get detailsBackgroundBlur => 'বিশদ বিবরণ পটভূমি ঝাপসা';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'ব্রাউজিং ব্যাকগ্রাউন্ড ব্লার';

  @override
  String get maxStreamingBitrate => 'সর্বোচ্চ স্ট্রিমিং বিটরেট';

  @override
  String get maxResolution => 'সর্বোচ্চ রেজোলিউশন';

  @override
  String get playerZoomMode => 'প্লেয়ার জুম মোড';

  @override
  String get settingsScrollWheelAction => 'মাউস স্ক্রল হুইল';

  @override
  String get settingsScrollWheelActionDescription =>
      'প্লেব্যাকের সময় ভিডিওর উপর মাউস হুইল স্ক্রল করলে কী হবে তা বেছে নিন।';

  @override
  String get scrollWheelActionOff => 'বন্ধ';

  @override
  String get scrollWheelActionSeek => 'সিক (সামনে / পিছনে)';

  @override
  String get scrollWheelActionVolume => 'ভলিউম';

  @override
  String get playerTooltipVolume => 'ভলিউম';

  @override
  String get fit => 'ফিট';

  @override
  String get autoCrop => 'অটো ক্রপ';

  @override
  String get stretch => 'প্রসারিত';

  @override
  String get refreshRateSwitching => 'রিফ্রেশ হার সুইচিং';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'টিভিতে স্কেল';

  @override
  String get scaleOnDevice => 'ডিভাইসে স্কেল';

  @override
  String get trickPlay => 'ট্রিক প্লে';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'খোঁজার সময় পূর্বরূপ থাম্বনেল দেখান';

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
  String get showDescriptionOnPause => 'পজ এ বর্ণনা দেখান';

  @override
  String get dimVideoShowOverview =>
      'পজ করার সময় ভিডিও ম্লান করুন এবং ওভারভিউ টেক্সট দেখান';

  @override
  String get osdLockButton => 'ওএসডি লক বোতাম';

  @override
  String get osdLockButtonDescription =>
      'একটি লক বোতাম দেখান যা দীর্ঘক্ষণ চাপ না হওয়া পর্যন্ত স্পর্শ ইনপুটকে অবরুদ্ধ করে';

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
  String get audioBehavior => 'অডিও আচরণ';

  @override
  String get directStream => 'সরাসরি প্রবাহ';

  @override
  String get downmixToStereo => 'ডাউনমিক্স থেকে স্টেরিও';

  @override
  String get defaultAudioLanguage => 'ডিফল্ট অডিও ভাষা';

  @override
  String get fallbackAudioLanguage => 'ফলব্যাক অডিও ভাষা';

  @override
  String get preferDefaultAudioTrack => 'ডিফল্ট অডিও ট্র্যাককে অগ্রাধিকার দিন';

  @override
  String get preferDefaultAudioTrackDescription =>
      'স্থানীয় ডাবের বদলে মূল অডিও ট্র্যাককে অগ্রাধিকার দিন।';

  @override
  String get preferAudioDescription =>
      'অডিও ডেসক্রিপশন ট্র্যাককে অগ্রাধিকার দিন';

  @override
  String get preferAudioDescriptionDescription =>
      'সাধারণ ট্র্যাকের বদলে অডিও ডেসক্রিপশন ট্র্যাককে অগ্রাধিকার দিন।';

  @override
  String get transcodingAudio => 'ট্রান্সকোডিং (অডিও)';

  @override
  String get directStreamRemux => 'ডাইরেক্ট স্ট্রিম (রিমাক্স)';

  @override
  String get transcodingBitrateOrResolution =>
      'ট্রান্সকোডিং (বিটরেট বা রেজোলিউশন)';

  @override
  String get transcodingVideoAndAudio => 'ট্রান্সকোডিং (ভিডিও ও অডিও)';

  @override
  String get transcodingVideo => 'ট্রান্সকোডিং (ভিডিও)';

  @override
  String get autoServerDefault => 'স্বয়ংক্রিয় (সার্ভার ডিফল্ট)';

  @override
  String get english => 'ইংরেজি';

  @override
  String get spanish => 'স্প্যানিশ';

  @override
  String get french => 'ফরাসি';

  @override
  String get german => 'জার্মান';

  @override
  String get italian => 'ইতালীয়';

  @override
  String get portuguese => 'পর্তুগিজ';

  @override
  String get japanese => 'জাপানিজ';

  @override
  String get korean => 'কোরিয়ান';

  @override
  String get chinese => 'চাইনিজ';

  @override
  String get russian => 'রাশিয়ান';

  @override
  String get arabic => 'আরবি';

  @override
  String get hindi => 'হিন্দি';

  @override
  String get dutch => 'ডাচ';

  @override
  String get swedish => 'সুইডিশ';

  @override
  String get norwegian => 'নরওয়েজিয়ান';

  @override
  String get danish => 'ড্যানিশ';

  @override
  String get finnish => 'ফিনিশ';

  @override
  String get polish => 'পোলিশ';

  @override
  String get ac3Passthrough => 'AC3 পাসথ্রু';

  @override
  String get dtsPassthrough => 'ডিটিএস পাসথ্রু';

  @override
  String get trueHdSupport => 'TrueHD সমর্থন';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS অডিও শুধুমাত্র AVR থেকে; রিসিভার সমর্থন এবং DTS উৎস ট্র্যাক প্রয়োজন';

  @override
  String get settingsAudioFallbackCodec => 'অডিও ফলব্যাক কোডেক';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'সোর্স স্ট্রিম ডাইরেক্ট-প্লে বা পাসথ্রু করা না গেলে মাল্টি-চ্যানেল অডিও কোন ফরম্যাটে ট্রান্সকোড হবে তা নির্বাচন করুন।';

  @override
  String get settingsAudioFallbackCodecAuto => 'অটো শনাক্ত\n(প্রস্তাবিত)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(ডিফল্ট)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(শুধু স্টেরিও)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(সাশ্রয়ী)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(লসলেস)';

  @override
  String get settingsMaxAudioChannels => 'সর্বোচ্চ অডিও চ্যানেল';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'আপনার অডিও সেটআপের সর্বোচ্চ চ্যানেল সংখ্যা নির্ধারণ করুন। বেশি চ্যানেলের সবকিছু মানানসই করতে ডাউনমিক্স বা রূপান্তর করা হয়।';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'অটো শনাক্ত\n(হার্ডওয়্যার ডিফল্ট)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 মনো';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 স্টেরিও';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 সারাউন্ড';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 কোয়াড্রাফোনিক';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 সারাউন্ড';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 সারাউন্ড';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 সারাউন্ড';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 সারাউন্ড';

  @override
  String get settingsAudioPassthroughAdvanced => 'পাসথ্রু (উন্নত)';

  @override
  String get settingsAudioCodecPassthrough => 'কোডেক পাসথ্রু';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'শুধুমাত্র আপনার AVR বা HDMI সিঙ্ক সমর্থন করে এমন ফর্ম্যাটগুলি সক্ষম করুন৷';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 পাসথ্রু';

  @override
  String get settingsAudioDtsCorePassthrough => 'ডিটিএস কোর পাসথ্রু';

  @override
  String get settingsAudioDtsHdPassthrough => 'ডিটিএস-এইচডি এমএ পাসথ্রু';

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
  String get settingsAudioTrueHdPassthrough => 'TrueHD পাসথ্রু';

  @override
  String get settingsDetectedAudioCapabilities => 'সনাক্ত করা অডিও ক্ষমতা';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'কোন রানটাইম ক্ষমতা স্ন্যাপশট এখনও উপলব্ধ.';

  @override
  String get settingsAudioRouteLabel => 'রুট';

  @override
  String get settingsAudioDecodeLabel => 'ডিকোড';

  @override
  String get settingsAudioPassthroughLabel => 'পাসথ্রু';

  @override
  String get settingsAudioHdRoute => 'এইচডি অডিও রুট';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'ব্লুটুথ';

  @override
  String get settingsAudioRouteSpeaker => 'স্পিকার';

  @override
  String get settingsAudioRouteHeadphones => 'হেডফোন';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'ডায়াগনস্টিকস';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'ভিডিও লেভেল';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'ভিডিও পরিসীমা';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'সাবটাইটেল কোডেক';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'অনুমোদিত অডিও কোডেক';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'HLS MPEG-TS অডিও কোডেক';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'HLS fMP4 অডিও কোডেক';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'অডিও-এসপিডিএফ পাসথ্রু';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute => 'সক্রিয় অডিও রুট';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'রুট এইচডি অডিও সমর্থন';

  @override
  String get nightMode => 'নাইট মোড';

  @override
  String get compressDynamicRange => 'গতিশীল পরিসীমা সংকুচিত করুন';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'উন্নত mpv';

  @override
  String get enableCustomMpvConf => 'কাস্টম mpv.conf সক্ষম করুন';

  @override
  String get applyMpvConfBeforePlayback =>
      'প্লেব্যাক শুরু করার আগে একটি ব্যবহারকারী-নির্দিষ্ট mpv.conf প্রয়োগ করুন';

  @override
  String get unsafeAdvancedMpvOptions => 'অনিরাপদ উন্নত mpv বিকল্প';

  @override
  String get unsafeMpvOptionsDescription =>
      'mpv বিকল্পগুলির একটি বিস্তৃত সেটের অনুমতি দিন। প্লেব্যাক আচরণ ভাঙতে পারে।';

  @override
  String get hardwareDecoding => 'হার্ডওয়্যার ডিকোডিং';

  @override
  String get hardwareDecodingSubtitle =>
      'কর্মক্ষমতা উন্নত করতে পারে কিন্তু কিছু ডিভাইসে প্লেব্যাকের সমস্যা হতে পারে।';

  @override
  String get nextUpAndQueuing => 'পরবর্তী আপ এবং সারিবদ্ধ';

  @override
  String get nextUpDisplay => 'নেক্সট আপ ডিসপ্লে';

  @override
  String get extended => 'বর্ধিত';

  @override
  String get minimal => 'ন্যূনতম';

  @override
  String get nextUpTimeout => 'নেক্সট আপ টাইমআউট';

  @override
  String secondsValue(int value) {
    return '$valueসে';
  }

  @override
  String get mediaQueuing => 'মিডিয়া সারিবদ্ধ';

  @override
  String get autoQueueNextEpisodes => 'পরের পর্বগুলি স্বয়ংক্রিয়-সারি';

  @override
  String get stillWatchingPrompt => 'এখনও প্রম্পট দেখছেন';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes পর্বের পরে / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'পুনরায় শুরু করুন এবং এড়িয়ে যান';

  @override
  String get resumeRewind => 'রিওয়াইন্ড পুনরায় শুরু করুন';

  @override
  String get unpauseRewind => 'রিওয়াইন্ড আনপজ করুন';

  @override
  String get fiveSeconds => '5 সেকেন্ড';

  @override
  String get tenSeconds => '10 সেকেন্ড';

  @override
  String get fifteenSeconds => '15 সেকেন্ড';

  @override
  String get thirtySeconds => '30 সেকেন্ড';

  @override
  String get skipBackLength => 'পিছনের দৈর্ঘ্য এড়িয়ে যান';

  @override
  String get skipForwardLength => 'এগিয়ে যান দৈর্ঘ্য';

  @override
  String get customMpvConfPath => 'কাস্টম mpv.conf পাথ';

  @override
  String get notSetMpvConf =>
      'সেট করা হয়নি। Moon TV অ্যাপ/ডেটা ফোল্ডারে একটি ডিফল্ট mpv.conf চেষ্টা করবে।';

  @override
  String get selectMpvConf => 'mpv.conf নির্বাচন করুন';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'স্টাইল সেটিংস (আকার, রঙ, অফসেট) পাঠ্য-ভিত্তিক সাবটাইটেলগুলিতে (SRT, VTT, TTML) প্রযোজ্য। ASS/SSA সাবটাইটেলগুলি তাদের নিজস্ব এমবেডেড স্টাইলিং ব্যবহার করে যদি না \"ASS/SSA ডাইরেক্ট প্লে\" বন্ধ করা থাকে। বিটম্যাপ সাবটাইটেল (PGS, DVB, VobSub) রিস্টাইল করা যাবে না।';

  @override
  String get defaultSubtitleLanguage => 'ডিফল্ট সাবটাইটেল ভাষা';

  @override
  String get defaultToNoSubtitles => 'কোন সাবটাইটেল না ডিফল্ট';

  @override
  String get turnOffSubtitlesByDefault => 'ডিফল্টরূপে সাবটাইটেল বন্ধ করুন';

  @override
  String get subtitleSize => 'সাবটাইটেল সাইজ';

  @override
  String get textFillColor => 'টেক্সট ফিল কালার';

  @override
  String get backgroundColor => 'পটভূমির রঙ';

  @override
  String get textStrokeColor => 'টেক্সট স্ট্রোক রঙ';

  @override
  String get subtitleCustomization => 'সাবটাইটেল কাস্টমাইজেশন';

  @override
  String get subtitleCustomizationDescription =>
      'সাবটাইটেল চেহারা কাস্টমাইজ করুন';

  @override
  String get subtitleMode => 'সাবটাইটেল মোড';

  @override
  String get subtitleModeFlagged => 'ফ্ল্যাগ করা';

  @override
  String get subtitleModeAlways => 'সর্বদা';

  @override
  String get subtitleModeForeign => 'বিদেশি';

  @override
  String get subtitleModeForced => 'ফোর্সড';

  @override
  String get subtitleModeFlaggedDescription =>
      'মিডিয়া ফাইলের মেটাডেটায় \"default\" বা \"forced\" হিসেবে ফ্ল্যাগ করা ট্র্যাক চালায়।';

  @override
  String get subtitleModeAlwaysDescription =>
      'প্রতিবার ভিডিও শুরু হলে স্বয়ংক্রিয়ভাবে সাবটাইটেল লোড করে দেখায়।';

  @override
  String get subtitleModeForeignDescription =>
      'ডিফল্ট অডিও ট্র্যাক বিদেশি ভাষায় হলে স্বয়ংক্রিয়ভাবে সাবটাইটেল চালু করে।';

  @override
  String get subtitleModeForcedDescription =>
      'শুধু forced মেটাডেটা ফ্ল্যাগ দেওয়া সাবটাইটেল লোড করে।';

  @override
  String get subtitleModeNoneDescription =>
      'স্বয়ংক্রিয় সাবটাইটেল লোডিং সম্পূর্ণ বন্ধ করে দেয়।';

  @override
  String get fallbackSubtitleLanguage => 'ফলব্যাক সাবটাইটেল ভাষা';

  @override
  String get subtitleStream => 'সাবটাইটেল স্ট্রিম';

  @override
  String get subtitlePreviewText =>
      'দ্রুত বাদামী শিয়াল অলস কুকুরের উপর ঝাঁপিয়ে পড়ে';

  @override
  String get verticalOffset => 'উল্লম্ব অফসেট';

  @override
  String get pgsDirectPlay => 'পিজিএস ডাইরেক্ট প্লে';

  @override
  String get directPlayPgsSubtitles => 'সরাসরি খেলা PGS সাবটাইটেল';

  @override
  String get assSsaDirectPlay => 'ASS/SSA সরাসরি খেলা';

  @override
  String get directPlayAssSsaSubtitles => 'সরাসরি খেলা ASS/SSA সাবটাইটেল';

  @override
  String get white => 'সাদা';

  @override
  String get black => 'কালো';

  @override
  String get yellow => 'হলুদ';

  @override
  String get green => 'সবুজ';

  @override
  String get cyan => 'সায়ান';

  @override
  String get red => 'লাল';

  @override
  String get transparent => 'স্বচ্ছ';

  @override
  String get semiTransparentBlack => 'আধা-স্বচ্ছ কালো';

  @override
  String get global => 'গ্লোবাল';

  @override
  String get desktop => 'ডেস্কটপ';

  @override
  String get mobile => 'মোবাইল';

  @override
  String get tv => 'টিভি';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile প্রোফাইল সেটিংস লোড হয়েছে৷';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile প্রোফাইল সেটিংস লোড করতে ব্যর্থ হয়েছে৷';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return '$profile প্রোফাইলে স্থানীয় সেটিংস সিঙ্ক করা হয়েছে।';
  }

  @override
  String get customizationProfile => 'কাস্টমাইজেশন প্রোফাইল';

  @override
  String get customizationProfileDescription =>
      'লোড, সম্পাদনা এবং সিঙ্ক করার জন্য প্রোফাইলটি বেছে নিন। গ্লোবাল সর্বত্র প্রযোজ্য যদি না একটি ডিভাইস প্রোফাইল এটিকে ওভাররাইড করে। সবুজ বিন্দু আপনার বর্তমান ডিভাইস প্রোফাইল চিহ্নিত করে।';

  @override
  String get loadProfile => 'প্রোফাইল লোড করুন';

  @override
  String get syncing => 'সিঙ্ক হচ্ছে...';

  @override
  String get syncToProfile => 'প্রোফাইলে সিঙ্ক করুন';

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
  String get profileSyncHidden => 'প্রোফাইল সিঙ্ক লুকানো';

  @override
  String get enablePluginSyncDescription =>
      'এখানে প্রোফাইল নিয়ন্ত্রণগুলি দেখাতে প্লাগইন সেটিংসে সার্ভার প্লাগইন সিঙ্ক সক্ষম করুন৷';

  @override
  String get quality => 'গুণমান';

  @override
  String get defaultDownloadQuality => 'ডিফল্ট ডাউনলোড গুণমান';

  @override
  String get network => 'নেটওয়ার্ক';

  @override
  String get wifiOnlyDownloads => 'শুধুমাত্র ওয়াইফাই ডাউনলোড';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'সার্ভারে ডাউনলোড দেখান';

  @override
  String get reportDownloadsActivitySubtitle =>
      'সার্ভার অ্যাডমিনকে ড্যাশবোর্ডে আপনার ট্রান্সকোড করা ডাউনলোড দেখতে দিন';

  @override
  String get onlyDownloadOnWifi =>
      'শুধুমাত্র WiFi এর সাথে সংযুক্ত হলেই ডাউনলোড করুন';

  @override
  String get storage => 'স্টোরেজ';

  @override
  String get storageUsed => 'স্টোরেজ ব্যবহার করা হয়েছে';

  @override
  String get manage => 'পরিচালনা করুন';

  @override
  String get calculating => 'গণনা করা হচ্ছে...';

  @override
  String get downloadLocation => 'অবস্থান ডাউনলোড করুন';

  @override
  String get defaultLabel => 'ডিফল্ট';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'ডাউনলোড ফোল্ডারে সংরক্ষণ করুন';

  @override
  String get downloadsVisibleToOtherApps =>
      'ডাউনলোড/MoonTV, অন্যান্য অ্যাপে দৃশ্যমান';

  @override
  String get dangerZone => 'ডেঞ্জার জোন';

  @override
  String get clearAllDownloads => 'সমস্ত ডাউনলোড সাফ করুন';

  @override
  String get original => 'আসল';

  @override
  String get changeDownloadLocation => 'ডাউনলোডের অবস্থান পরিবর্তন করুন';

  @override
  String get changeDownloadLocationDescription =>
      'নতুন ডাউনলোডগুলি নির্বাচিত ফোল্ডারে সংরক্ষণ করা হবে৷ বিদ্যমান ডাউনলোডগুলি তাদের বর্তমান অবস্থানে থাকবে এবং স্টোরেজ সেটিংস থেকে পরিচালনা করা যেতে পারে৷';

  @override
  String get confirm => 'নিশ্চিত করুন';

  @override
  String get cannotWriteToFolder =>
      'নির্বাচিত ফোল্ডারে লেখা যাবে না। অনুগ্রহ করে একটি ভিন্ন অবস্থান চয়ন করুন বা সঞ্চয়স্থানের অনুমতি দিন৷';

  @override
  String get saveToDownloadsFolderQuestion => 'ডাউনলোড ফোল্ডারে সংরক্ষণ করবেন?';

  @override
  String get saveToDownloadsFolderDescription =>
      'ডাউনলোড করা মিডিয়া আপনার ডিভাইসে ডাউনলোড/MoonTV এ সংরক্ষণ করা হবে। এই ফাইলগুলি অন্যান্য অ্যাপ যেমন আপনার গ্যালারি বা মিউজিক প্লেয়ারে দৃশ্যমান হবে।\n\nবিদ্যমান ডাউনলোডগুলি তাদের বর্তমান অবস্থানে থাকবে৷';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'সক্ষম করুন';

  @override
  String get clearAllDownloadsWarning =>
      'এটি সমস্ত ডাউনলোড করা মিডিয়া মুছে ফেলবে এবং পূর্বাবস্থায় ফেরানো যাবে না৷';

  @override
  String get clearAll => 'সব সাফ করুন';

  @override
  String get navigationStyle => 'নেভিগেশন শৈলী';

  @override
  String get topBar => 'শীর্ষ বার';

  @override
  String get leftSidebar => 'বাম সাইডবার';

  @override
  String get showShuffleButton => 'শাফেল বোতাম দেখান';

  @override
  String get showGenresButton => 'ধরন বোতাম দেখান';

  @override
  String get showFavoritesButton => 'ফেভারিট বোতাম দেখান';

  @override
  String get showLibrariesInToolbar => 'টুলবারে লাইব্রেরি দেখান';

  @override
  String get navbarAlwaysExpanded => 'নেভিগেশন বারের লেবেল সবসময় দেখান';

  @override
  String get showSeerrButton => '\"আবিষ্কার করুন\" বোতাম দেখান';

  @override
  String get navbarOpacity => 'নববার অস্বচ্ছতা';

  @override
  String get navbarColor => 'নববার রঙ';

  @override
  String get gray => 'ধূসর';

  @override
  String get darkBlue => 'গাঢ় নীল';

  @override
  String get purple => 'বেগুনি';

  @override
  String get teal => 'টিল';

  @override
  String get navy => 'নৌবাহিনী';

  @override
  String get charcoal => 'কাঠকয়লা';

  @override
  String get brown => 'বাদামী';

  @override
  String get darkRed => 'গাঢ় লাল';

  @override
  String get darkGreen => 'গাঢ় সবুজ';

  @override
  String get slate => 'স্লেট';

  @override
  String get indigo => 'নীল';

  @override
  String get libraryDisplay => 'লাইব্রেরি ডিসপ্লে';

  @override
  String get posterSize => 'পোস্টার সাইজ';

  @override
  String get extraLarge => 'অতিরিক্ত বড়';

  @override
  String get imageType => 'ছবির ধরন';

  @override
  String get posterLabel => 'পোস্টার';

  @override
  String get thumbnailLabel => 'থাম্বনেইল';

  @override
  String get bannerLabel => 'ব্যানার';

  @override
  String get overridePerLibrarySettings =>
      'প্রতি-লাইব্রেরি সেটিংস ওভাররাইড করুন';

  @override
  String get applyImageTypeToAllLibraries =>
      'সমস্ত লাইব্রেরিতে চিত্রের ধরন প্রয়োগ করুন';

  @override
  String get multiServerLibraries => 'মাল্টি-সার্ভার লাইব্রেরি';

  @override
  String get showLibrariesFromAllServers =>
      'সমস্ত সংযুক্ত সার্ভার থেকে লাইব্রেরি দেখান';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'ফোল্ডার ভিউ সক্ষম করুন';

  @override
  String get showFolderBrowsingOption => 'ফোল্ডার ব্রাউজিং অপশন দেখান';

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
  String get groupItemsIntoCollections => 'আইটেমগুলো কালেকশনে গোষ্ঠীবদ্ধ করুন';

  @override
  String get hideCollectionAssociatedItems =>
      'লাইব্রেরি ব্রাউজ করার সময় কালেকশনভুক্ত লাইব্রেরি আইটেম লুকান';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'লাইব্রেরি গ্রুপিং বিজ্ঞপ্তি';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'এই সেটিংটি ব্যবহার করতে, সার্ভারে আপনার লাইব্রেরির Display সেটিংসে \"Group movies into collections\" এবং/অথবা \"Group shows into collections\" লাইব্রেরি সেটিং চালু আছে কিনা নিশ্চিত করুন।';

  @override
  String get libraryVisibility => 'লাইব্রেরি দৃশ্যমানতা';

  @override
  String get libraryVisibilityDescription =>
      'লাইব্রেরি প্রতি হোম পেজ দৃশ্যমানতা টগল করুন। পরিবর্তনগুলি কার্যকর করার জন্য Moon TV পুনরায় চালু করুন৷';

  @override
  String get showInNavigation => 'নেভিগেশন দেখান';

  @override
  String get showInLatestMedia => 'সাম্প্রতিক মিডিয়াতে দেখান';

  @override
  String get sourceLibraries => 'উৎস লাইব্রেরি';

  @override
  String get unknown => 'অজানা';

  @override
  String get sourceCollections => 'উৎস সংগ্রহ';

  @override
  String get excludedGenres => 'বর্জিত জেনারস';

  @override
  String get selectAll => 'সব নির্বাচন করুন';

  @override
  String itemsSelected(int count) {
    return '$count নির্বাচিত';
  }

  @override
  String get mediaBar => 'মিডিয়া বার';

  @override
  String get mediaSources => 'মিডিয়া সূত্র';

  @override
  String get behavior => 'আচরণ';

  @override
  String get seconds => 'সেকেন্ড';

  @override
  String get localPreviews => 'স্থানীয় পূর্বরূপ';

  @override
  String get localPreviewsDescription =>
      'ট্রেলার, মিডিয়া এবং অডিও প্রিভিউ কনফিগার করুন।';

  @override
  String get mediaBarMode => 'মিডিয়া বার স্টাইল';

  @override
  String get mediaBarModeDescription =>
      'Moonfin, MakD এর মধ্যে বেছে নিন অথবা মিডিয়া বার বন্ধ করুন';

  @override
  String get mediaBarModeMoonfin => 'ক্লাসিক';

  @override
  String get mediaBarModeMakd => 'ম্যাকডি';

  @override
  String get mediaBarModeOff => 'বন্ধ';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'মিডিয়া বার সক্রিয় করুন';

  @override
  String get showFeaturedContentSlideshow =>
      'বাড়িতে বৈশিষ্ট্যযুক্ত বিষয়বস্তু স্লাইডশো দেখান';

  @override
  String get contentType => 'বিষয়বস্তুর প্রকার';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'সিনেমা ও টিভি শো';

  @override
  String get moviesOnly => 'শুধুমাত্র সিনেমা';

  @override
  String get tvShowsOnly => 'শুধুমাত্র টিভি শো';

  @override
  String get itemCount => 'আইটেম গণনা';

  @override
  String get noneSelected => 'কোনোটিই নির্বাচিত নয়';

  @override
  String get noneExcluded => 'কোনোটাই বাদ যায়নি';

  @override
  String get autoAdvance => 'অটো অ্যাডভান্স';

  @override
  String get autoAdvanceSlides => 'স্বয়ংক্রিয়ভাবে পরবর্তী স্লাইডে অগ্রসর হন';

  @override
  String get autoAdvanceInterval => 'অটো অ্যাডভান্স ইন্টারভাল';

  @override
  String get trailerPreview => 'ট্রেলার প্রিভিউ';

  @override
  String get autoPlayTrailers =>
      '3 সেকেন্ড পরে মিডিয়া বারে অটো-প্লে ট্রেলারগুলি৷';

  @override
  String get trailerAudio => 'ট্রেলার অডিও';

  @override
  String get enableTrailerAudio => 'মিডিয়া বারে ট্রেলারের অডিও চালু করুন';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'পর্বের পূর্বরূপ';

  @override
  String get mediaPreview => 'মিডিয়া প্রিভিউ';

  @override
  String get episodePreviewDescription =>
      'একটি 30-সেকেন্ডের ইনলাইন প্রিভিউ খেলুন ফোকাস করা, হোভার করা, বা দীর্ঘ চাপ দেওয়া কার্ড';

  @override
  String get mediaPreviewDescription =>
      'একটি 30-সেকেন্ডের ইনলাইন প্রিভিউ খেলুন ফোকাস করা, হোভার করা, বা দীর্ঘ চাপ দেওয়া কার্ড';

  @override
  String get previewAudio => 'পূর্বরূপ অডিও';

  @override
  String get enablePreviewAudio =>
      'ট্রেলার এবং পর্বের পূর্বরূপের জন্য অডিও সক্ষম করুন৷';

  @override
  String get latestMedia => 'সর্বশেষ মিডিয়া';

  @override
  String get recentlyReleased => 'সম্প্রতি মুক্তি পেয়েছে';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'আমার মিডিয়া';

  @override
  String get myMediaSmall => 'আমার মিডিয়া (ছোট)';

  @override
  String get continueWatching => 'দেখা চালিয়ে যান';

  @override
  String get resumeAudio => 'অডিও পুনরায় শুরু করুন';

  @override
  String get resumeBooks => 'পুনঃসূচনা বই';

  @override
  String get activeRecordings => 'সক্রিয় রেকর্ডিং';

  @override
  String get nextUp => 'পরবর্তী আপ';

  @override
  String get playlists => 'প্লেলিস্ট';

  @override
  String get liveTV => 'লাইভ টিভি';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'হোম বিভাগ';

  @override
  String get resetToDefaults => 'ডিফল্টে রিসেট করুন';

  @override
  String get homeRowPosterSize => 'হোম সারি পোস্টার সাইজ';

  @override
  String get perRowImageTypeSelection => 'প্রতি সারি ইমেজ টাইপ নির্বাচন';

  @override
  String get configureImageTypeForEachRow =>
      'প্রতিটি সক্রিয় হোম সারির জন্য চিত্রের প্রকার কনফিগার করুন';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'দেখা চালিয়ে যান এবং পরবর্তী আপ মার্জ করুন';

  @override
  String get combineBothRows => 'একটি একক হোম বিভাগে উভয় সারি একত্রিত করুন';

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
  String get fullScreenRows => 'বিস্তৃত হোম সারি';

  @override
  String get fullScreenRowsDescription =>
      'প্রতি স্ক্রিনে হোম সারি ১টিতে সীমাবদ্ধ করুন';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'প্রতি সারি ইমেজ টাইপ';

  @override
  String get perRowSettings => 'প্রতি-সারি সেটিংস';

  @override
  String get autoLogin => 'স্বয়ংক্রিয় লগইন';

  @override
  String get lastUser => 'শেষ ব্যবহারকারী';

  @override
  String get currentUser => 'বর্তমান ব্যবহারকারী';

  @override
  String get alwaysAuthenticate => 'সর্বদা প্রমাণীকরণ';

  @override
  String get requirePasswordWithToken =>
      'এমনকি সঞ্চিত টোকেন সহ পাসওয়ার্ড প্রয়োজন';

  @override
  String get confirmExit => 'প্রস্থান নিশ্চিত করুন';

  @override
  String get showConfirmationBeforeExiting =>
      'প্রস্থান করার আগে নিশ্চিতকরণ দেখান';

  @override
  String get blockContentWithRatings =>
      'নিম্নলিখিত রেটিং সহ সামগ্রী ব্লক করুন:';

  @override
  String get noContentRatingsFound =>
      'এই সার্ভারে এখনও কোন বিষয়বস্তুর রেটিং পাওয়া যায়নি।';

  @override
  String get couldNotLoadServerRatings =>
      'সার্ভার রেটিং লোড করা যায়নি. শুধুমাত্র সংরক্ষিত রেটিং দেখানো হচ্ছে।';

  @override
  String get couldNotRefreshRatings =>
      'সার্ভার থেকে রেটিং রিফ্রেশ করা যায়নি. সংরক্ষিত রেটিং দেখাচ্ছে।';

  @override
  String get enablePinCode => 'পিন কোড সক্ষম করুন';

  @override
  String get requirePinToAccess =>
      'আপনার অ্যাকাউন্ট অ্যাক্সেস করার জন্য একটি পিন প্রয়োজন৷';

  @override
  String get changePin => 'পিন পরিবর্তন করুন';

  @override
  String get setNewPinCode => 'একটি নতুন পিন কোড সেট করুন';

  @override
  String get removePin => 'পিন সরান';

  @override
  String get removePinProtection => 'পিন কোড সুরক্ষা সরান';

  @override
  String get screensaver => 'স্ক্রিনসেভার';

  @override
  String get inAppScreensaver => 'ইন-অ্যাপ স্ক্রিনসেভার';

  @override
  String get enableBuiltInScreensaver =>
      'অন্তর্নির্মিত স্ক্রিনসেভার সক্রিয় করুন';

  @override
  String get mode => 'মোড';

  @override
  String get libraryArt => 'লাইব্রেরি আর্ট';

  @override
  String get logo => 'লোগো';

  @override
  String get clock => 'ঘড়ি';

  @override
  String get timeout => 'টাইম আউট';

  @override
  String minutesShort(int minutes) {
    return '$minutes মিনিট';
  }

  @override
  String get dimmingLevel => 'ডিমিং লেভেল';

  @override
  String get maxAgeRating => 'সর্বোচ্চ বয়স রেটিং';

  @override
  String get any => 'যে কোন';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'বয়স রেটিং প্রয়োজন';

  @override
  String get onlyShowRatedContent => 'শুধুমাত্র রেট করা বিষয়বস্তু দেখান';

  @override
  String get showClock => 'ঘড়ি দেখান';

  @override
  String get displayClockDuringScreensaver =>
      'স্ক্রিনসেভার চলাকালীন ঘড়ি প্রদর্শন করুন';

  @override
  String get clockModeStatic => 'স্থির';

  @override
  String get clockModeBouncing => 'বাউন্সিং';

  @override
  String get rottenTomatoesCritics => 'পচা টমেটো (সমালোচক)';

  @override
  String get rottenTomatoesAudience => 'পচা টমেটো (শ্রোতা)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'মেটাক্রিটিক';

  @override
  String get metacriticUser => 'মেটাক্রিটিক (ব্যবহারকারী)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'লেটারবক্সডি';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'অ্যানিলিস্ট';

  @override
  String get communityRating => 'সম্প্রদায় রেটিং';

  @override
  String get ratings => 'রেটিং';

  @override
  String get additionalRatings => 'অতিরিক্ত রেটিং';

  @override
  String get showMdbListAndTmdbRatings => 'MDBList এবং TMDB রেটিং দেখান';

  @override
  String get ratingLabels => 'রেটিং লেবেল';

  @override
  String get showLabelsNextToIcons => 'রেটিং আইকনগুলির পাশে লেবেলগুলি দেখান৷';

  @override
  String get ratingBadges => 'রেটিং ব্যাজ';

  @override
  String get showDecorativeBadges => 'রেটিং পিছনে আলংকারিক ব্যাজ দেখান';

  @override
  String get episodeRatings => 'পর্ব রেটিং';

  @override
  String get showRatingsOnEpisodes => 'পৃথক পর্বে রেটিং দেখান';

  @override
  String get ratingSources => 'রেটিং সূত্র';

  @override
  String get ratingSourcesDescription =>
      'অ্যাপ্লিকেশান জুড়ে দেখানো রেটিং উত্সগুলি সক্ষম করুন এবং পুনরায় সাজান৷';

  @override
  String get pluginLabel => 'Moonbase প্লাগইন';

  @override
  String get pluginDetected => 'প্লাগইন শনাক্ত হয়েছে';

  @override
  String get pluginNotDetected => 'প্লাগইন সনাক্ত করা যায়নি';

  @override
  String get pluginDetectedDescription =>
      'সার্ভার প্লাগইন সনাক্ত করা হয়েছে. প্রথমবার প্লাগইনটি পাওয়া গেলে সিঙ্ক স্বয়ংক্রিয়ভাবে সক্ষম হয়৷';

  @override
  String get pluginNotDetectedDescription =>
      'সার্ভার প্লাগইন বর্তমানে সনাক্ত করা হয়নি. স্থানীয় সেটিংস এখনও তাদের সংরক্ষিত মান বা বিল্ট-ইন ডিফল্ট ব্যবহার করে।';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nসংস্করণ: $version';
  }

  @override
  String get availableServices => 'উপলব্ধ সেবা';

  @override
  String get serverPluginSync => 'সার্ভার প্লাগইন সিঙ্ক';

  @override
  String get syncSettingsWithPlugin => 'সার্ভার প্লাগইনের সাথে সিঙ্ক সেটিংস';

  @override
  String get whatSyncControls => 'কি সিঙ্ক নিয়ন্ত্রণ';

  @override
  String get syncControlsDescription =>
      'সিঙ্ক শুধুমাত্র নিয়ন্ত্রণ করে যে প্লাগইন-ব্যাকড সেটিংস সার্ভার থেকে ধাক্কা দেওয়া এবং টানা হয় কিনা। প্লাগইন সিঙ্ক সক্ষম হলে প্রোফাইল নির্বাচন এবং প্রোফাইল সিঙ্ক অ্যাকশনগুলি কাস্টমাইজেশন সেটিংসে থাকে৷';

  @override
  String get recentRequests => 'সাম্প্রতিক অনুরোধ';

  @override
  String get recentlyAdded => 'সম্প্রতি যোগ করা হয়েছে';

  @override
  String get trending => 'প্রবণতা';

  @override
  String get popularMovies => 'জনপ্রিয় সিনেমা';

  @override
  String get movieGenres => 'সিনেমার ধরন';

  @override
  String get upcomingMovies => 'আসন্ন সিনেমা';

  @override
  String get studios => 'স্টুডিও';

  @override
  String get popularSeries => 'জনপ্রিয় সিরিজ';

  @override
  String get seriesGenres => 'সিরিজ জেনারস';

  @override
  String get upcomingSeries => 'আসন্ন সিরিজ';

  @override
  String get networks => 'নেটওয়ার্ক';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'আবিষ্কার করুন';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'সারি ডিফল্টে রিসেট করুন';

  @override
  String get enableSeerr => '\"আবিষ্কার করুন\" সক্ষম করুন';

  @override
  String get showSeerrInNavigation =>
      'নেভিগেশনে \"আবিষ্কার করুন\" দেখান (সার্ভারে সেট আপ করতে হবে)';

  @override
  String get seerrUnavailable =>
      'অনুপলব্ধ, কারণ সার্ভারে \"আবিষ্কার করুন\" বন্ধ আছে।';

  @override
  String get nsfwFilter => 'NSFW ফিল্টার';

  @override
  String get hideAdultContent => 'ফলাফলে প্রাপ্তবয়স্কদের সামগ্রী লুকান';

  @override
  String get seerrNotificationsSection => 'বিজ্ঞপ্তি';

  @override
  String get seerrNotifyNewRequestsTitle => 'নতুন অনুরোধের বিজ্ঞপ্তি';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'কেউ অনুরোধ জমা দিলে আমাকে জানান';

  @override
  String get seerrNotifyLibraryAddedTitle => 'অনুরোধের আপডেট';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'অনুমোদিত, প্রত্যাখ্যাত এবং লাইব্রেরিতে যোগ হওয়া';

  @override
  String get seerrNotifyIssuesTitle => 'ইস্যুর আপডেট';

  @override
  String get seerrNotifyIssuesSubtitle => 'নতুন ইস্যু, উত্তর এবং সমাধান';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'লগ ইন করেছেন: $username';
  }

  @override
  String get discoverRows => '\"আবিষ্কার করুন\" পেজ';

  @override
  String get discoverRowsDescriptionPlugin =>
      '\"আবিষ্কার করুন\" পেজে কোন সারিগুলো দেখাবে তা বেছে নিন। ক্রম বদলাতে টেনে নিন। আপনার ক্রম আপনার অন্য ডিভাইসগুলোতেও থাকবে।';

  @override
  String get discoverRowsDescription =>
      '\"আবিষ্কার করুন\" পেজে কোন সারিগুলো দেখাবে তা বেছে নিন। ক্রম বদলাতে টেনে নিন।';

  @override
  String get enabled => 'সক্রিয়';

  @override
  String get hidden => 'লুকানো';

  @override
  String get aboutTitle => 'সম্পর্কে';

  @override
  String versionValue(String version) {
    return 'সংস্করণ $version';
  }

  @override
  String get openSourceLicenses => 'ওপেন সোর্স লাইসেন্স';

  @override
  String get sourceCode => 'সোর্স কোড';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'এখন আপডেটের জন্য চেক করুন';

  @override
  String get checksLatestDesktopRelease =>
      'এই প্ল্যাটফর্মের জন্য সর্বশেষ ডেস্কটপ রিলিজ পরীক্ষা করে';

  @override
  String get youAreUpToDate => 'আপনি আপ টু ডেট.';

  @override
  String get couldNotCheckForUpdates =>
      'এই মুহূর্তে আপডেটের জন্য চেক করা যায়নি.';

  @override
  String get noCompatibleUpdate =>
      'এই প্ল্যাটফর্মের জন্য কোনো সামঞ্জস্যপূর্ণ আপডেট প্যাকেজ পাওয়া যায়নি।';

  @override
  String get updateChecksNotSupported =>
      'এই প্ল্যাটফর্মে আপডেট চেক সমর্থিত নয়।';

  @override
  String get updateNotificationsDisabled =>
      'আপডেট বিজ্ঞপ্তি নিষ্ক্রিয় করা হয়েছে.';

  @override
  String get pleaseWaitBeforeChecking =>
      'অনুগ্রহ করে আবার চেক করার আগে অপেক্ষা করুন।';

  @override
  String get latestUpdateAlreadyShown =>
      'সর্বশেষ আপডেট ইতিমধ্যে দেখানো হয়েছে.';

  @override
  String get updateAvailable => 'আপডেট উপলব্ধ।';

  @override
  String updateAvailableVersion(String version) {
    return 'আপডেট উপলব্ধ: v$version';
  }

  @override
  String get updateNotifications => 'আপডেট বিজ্ঞপ্তি';

  @override
  String get showWhenUpdatesAvailable => 'আপডেট উপলব্ধ হলে দেখান';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version উপলব্ধ';
  }

  @override
  String get readReleaseNotes => 'রিলিজ নোট পড়ুন';

  @override
  String get downloadingUpdate => 'আপডেট ডাউনলোড হচ্ছে...';

  @override
  String get updateDownloadFailed =>
      'আপডেট ডাউনলোড ব্যর্থ হয়েছে. আবার চেষ্টা করুন.';

  @override
  String get openReleasesPage => 'রিলিজ পৃষ্ঠা খুলুন';

  @override
  String get navigation => 'নেভিগেশন';

  @override
  String get watchedIndicatorsBackdrops => 'প্রেক্ষিত সূচক, ব্যাকড্রপ';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'ফোকাস রঙ, দেখা সূচক, ব্যাকড্রপ';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar শৈলী, টুলবার বোতাম, চেহারা';

  @override
  String get reorderToggleHomeRows => 'হোম সারিগুলি পুনরায় সাজান এবং টগল করুন';

  @override
  String get featuredContentAppearance => 'বৈশিষ্ট্যযুক্ত বিষয়বস্তু, চেহারা';

  @override
  String get posterSizeImageTypeFolderView =>
      'পোস্টারের আকার, ছবির ধরন, ফোল্ডার ভিউ';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB, এবং রেটিং সোর্স';

  @override
  String get storageLimit => 'স্টোরেজ সীমা';

  @override
  String get noLimit => 'কোন সীমা নেই';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'ইমেজ ক্যাশের সীমা';

  @override
  String get clearImageCache => 'ইমেজ ক্যাশ পরিষ্কার করুন';

  @override
  String get imageCacheCleared => 'ইমেজ ক্যাশ পরিষ্কার করা হয়েছে';

  @override
  String get clear => 'সাফ করুন';

  @override
  String get browse => 'ব্রাউজ করুন';

  @override
  String get seerr => 'আবিষ্কার করুন';

  @override
  String get noResults => 'কোনো ফলাফল নেই';

  @override
  String get seerrAvailableStatus => 'পাওয়া যায়';

  @override
  String get seerrRequestedStatus => 'অনুরোধ করেছেন';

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
    return 'ডাউনলোড হচ্ছে · $percent%';
  }

  @override
  String get seerrImportingStatus => 'ইমপোর্ট হচ্ছে';

  @override
  String itemsCount(int count) {
    return '$count আইটেম';
  }

  @override
  String get seerrSettings => '\"আবিষ্কার করুন\" সেটিংস';

  @override
  String get requestMore => 'আরো অনুরোধ';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'অনুরোধ';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'অনুরোধ বাতিল করুন';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Moon TV এ খেলুন';

  @override
  String requestedByName(String name) {
    return '$name দ্বারা অনুরোধ করা হয়েছে';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'অনুমোদন করুন';

  @override
  String get declineAction => 'প্রত্যাখ্যান';

  @override
  String get similar => 'অনুরূপ';

  @override
  String get recommendations => 'সুপারিশ';

  @override
  String cancelRequestForTitle(String title) {
    return '\"$title\"-এর অনুরোধ বাতিল করবেন?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '\"$title\" এর জন্য $count অনুরোধগুলি বাতিল করবেন?';
  }

  @override
  String get keep => 'রাখা';

  @override
  String get itemNotFoundInLibrary =>
      'আপনার Moon TV লাইব্রেরিতে আইটেম পাওয়া যায়নি';

  @override
  String get errorSearchingLibrary => 'লাইব্রেরি অনুসন্ধানে ত্রুটি৷';

  @override
  String budgetAmount(String amount) {
    return 'বাজেট: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'আয়: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'অনুরোধ $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'অনুরোধ জমা দিন';

  @override
  String get allSeasons => 'সব ঋতু';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'উন্নত বিকল্প';

  @override
  String get noServiceServersConfigured =>
      'কোনো সার্ভিস সার্ভার কনফিগার করা নেই';

  @override
  String get server => 'সার্ভার';

  @override
  String get qualityProfile => 'গুণমান প্রোফাইল';

  @override
  String get rootFolder => 'রুট ফোল্ডার';

  @override
  String get showMore => 'আরও দেখান';

  @override
  String get appearances => 'উপস্থিতি';

  @override
  String get crewSection => 'ক্রু';

  @override
  String ageValue(int age) {
    return 'বয়স $age';
  }

  @override
  String get noRequests => 'কোন অনুরোধ নেই';

  @override
  String get pendingStatus => 'মুলতুবি';

  @override
  String get declinedStatus => 'অস্বীকার করেছে';

  @override
  String get partiallyAvailable => 'আংশিকভাবে উপলব্ধ';

  @override
  String get downloadingStatus => 'ডাউনলোড হচ্ছে';

  @override
  String get approvedStatus => 'অনুমোদিত';

  @override
  String get notRequestedStatus => 'অনুরোধ করা হয়নি';

  @override
  String get blocklistedStatus => 'ব্লকলিস্টেড';

  @override
  String get deletedStatus => 'মুছে ফেলা হয়েছে';

  @override
  String get failedStatus => 'ব্যর্থ';

  @override
  String get processingStatus => 'প্রক্রিয়াধীন';

  @override
  String modifiedByName(String name) {
    return '$name পরিবর্তন করেছেন';
  }

  @override
  String get completedStatus => 'সম্পন্ন';

  @override
  String get requestErrorDuplicate => 'এই টাইটেলটি ইতিমধ্যে অনুরোধ করা হয়েছে';

  @override
  String get requestErrorQuota => 'অনুরোধের সীমা শেষ';

  @override
  String get requestErrorBlocklisted => 'এই টাইটেলটি ব্লকলিস্টে আছে';

  @override
  String get requestErrorNoSeasons => 'অনুরোধ করার মতো আর কোনো সিজন নেই';

  @override
  String get requestErrorPermission => 'এই অনুরোধ করার অনুমতি আপনার নেই';

  @override
  String get seerrRequestsTitle => 'অনুরোধ';

  @override
  String get seerrIssuesTitle => 'ইস্যু';

  @override
  String get sortNewest => 'নতুন';

  @override
  String get sortLastModified => 'সর্বশেষ পরিবর্তিত';

  @override
  String get noIssues => 'কোনো ইস্যু নেই';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$limitটির মধ্যে $remainingটি মুভি অনুরোধ বাকি';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$limitটির মধ্যে $remainingটি সিজন অনুরোধ বাকি';
  }

  @override
  String partOfCollectionName(String name) {
    return '$name-এর অংশ';
  }

  @override
  String get viewCollection => 'কালেকশন দেখুন';

  @override
  String get requestCollection => 'কালেকশন অনুরোধ করুন';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$totalটি মুভি · $availableটি উপলব্ধ';
  }

  @override
  String requestMoviesCount(int count) {
    return '$countটি মুভি অনুরোধ করুন';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$totalটির মধ্যে $currentটি অনুরোধ করা হচ্ছে...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$countটি মুভি অনুরোধ করা হয়েছে';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$totalটির মধ্যে $okটি মুভি অনুরোধ করা হয়েছে';
  }

  @override
  String get collectionAllRequested =>
      'সব মুভি ইতিমধ্যে উপলব্ধ বা অনুরোধ করা হয়েছে';

  @override
  String get reportIssue => 'ইস্যু রিপোর্ট করুন';

  @override
  String get issueTypeVideo => 'ভিডিও';

  @override
  String get issueTypeAudio => 'অডিও';

  @override
  String get whatsWrong => 'সমস্যাটি কী?';

  @override
  String get allEpisodes => 'সব পর্ব';

  @override
  String get episode => 'পর্ব';

  @override
  String get openStatus => 'খোলা';

  @override
  String get resolvedStatus => 'সমাধান হয়েছে';

  @override
  String get resolveAction => 'সমাধান করুন';

  @override
  String get reopenAction => 'আবার খুলুন';

  @override
  String reportedByName(String name) {
    return '$name রিপোর্ট করেছেন';
  }

  @override
  String commentsCount(int count) {
    return '$countটি মন্তব্য';
  }

  @override
  String get addComment => 'একটি মন্তব্য যোগ করুন';

  @override
  String get deleteIssueConfirm => 'এই ইস্যুটি মুছবেন?';

  @override
  String get submitReport => 'রিপোর্ট জমা দিন';

  @override
  String get tmdbScore => 'TMDB স্কোর';

  @override
  String get releaseDateLabel => 'মুক্তির তারিখ';

  @override
  String get firstAirDateLabel => 'প্রথম এয়ারের তারিখ';

  @override
  String get revenueLabel => 'রাজস্ব';

  @override
  String get runtimeLabel => 'রানটাইম';

  @override
  String get budgetLabel => 'বাজেট';

  @override
  String get originalLanguageLabel => 'মূল ভাষা';

  @override
  String get seasonsLabel => 'সিজন';

  @override
  String get episodesLabel => 'পর্বগুলি';

  @override
  String get access => 'অ্যাক্সেস';

  @override
  String get add => 'যোগ করুন';

  @override
  String get address => 'ঠিকানা';

  @override
  String get analytics => 'বিশ্লেষণ';

  @override
  String get catalog => 'ক্যাটালগ';

  @override
  String get content => 'বিষয়বস্তু';

  @override
  String get copy => 'কপি';

  @override
  String get create => 'তৈরি করুন';

  @override
  String get disable => 'নিষ্ক্রিয় করুন';

  @override
  String get done => 'সম্পন্ন';

  @override
  String get edit => 'সম্পাদনা করুন';

  @override
  String get encoding => 'এনকোডিং';

  @override
  String get error => 'ত্রুটি';

  @override
  String get forward => 'ফরোয়ার্ড';

  @override
  String get general => 'সাধারণ';

  @override
  String get go => 'যাও';

  @override
  String get install => 'ইনস্টল করুন';

  @override
  String get installed => 'ইনস্টল করা হয়েছে';

  @override
  String get interval => 'ব্যবধান';

  @override
  String get name => 'নাম';

  @override
  String get networking => 'নেটওয়ার্কিং';

  @override
  String get next => 'পরবর্তী';

  @override
  String get path => 'পথ';

  @override
  String get paused => 'বিরতি দেওয়া হয়েছে';

  @override
  String get permissions => 'অনুমতি';

  @override
  String get play => 'প্লে করুন';

  @override
  String get pause => 'পজ করুন';

  @override
  String get processing => 'প্রক্রিয়াকরণ';

  @override
  String get profile => 'প্রোফাইল';

  @override
  String get provider => 'প্রদানকারী';

  @override
  String get refresh => 'রিফ্রেশ';

  @override
  String get remote => 'রিমোট';

  @override
  String get rename => 'নাম পরিবর্তন করুন';

  @override
  String get revoke => 'প্রত্যাহার করুন';

  @override
  String get role => 'ভূমিকা';

  @override
  String get root => 'রুট';

  @override
  String get run => 'চালান';

  @override
  String get search => 'অনুসন্ধান';

  @override
  String get select => 'নির্বাচন করুন';

  @override
  String get send => 'পাঠান';

  @override
  String get sessions => 'সেশন';

  @override
  String get set => 'সেট';

  @override
  String get status => 'স্ট্যাটাস';

  @override
  String get stop => 'থামান';

  @override
  String get streaming => 'স্ট্রিমিং';

  @override
  String get time => 'সময়';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'আনইনস্টল করুন';

  @override
  String get up => 'উপরে';

  @override
  String get update => 'আপডেট';

  @override
  String get upload => 'আপলোড করুন';

  @override
  String get unmute => 'আনমিউট করুন';

  @override
  String get mute => 'মিউট';

  @override
  String get branding => 'ব্র্যান্ডিং';

  @override
  String get adminDrawerDashboard => 'ড্যাশবোর্ড';

  @override
  String get adminDrawerAnalytics => 'বিশ্লেষণ';

  @override
  String get adminDrawerSettings => 'সেটিংস';

  @override
  String get adminDrawerBranding => 'ব্র্যান্ডিং';

  @override
  String get adminDrawerUsers => 'ব্যবহারকারীদের';

  @override
  String get adminDrawerLibraries => 'লাইব্রেরি';

  @override
  String get adminDrawerDisplay => 'ডিসপ্লে';

  @override
  String get adminDrawerMetadata => 'মেটাডেটা';

  @override
  String get adminDrawerNfo => 'NFO সেটিংস';

  @override
  String get adminDrawerTranscoding => 'ট্রান্সকোডিং';

  @override
  String get adminDrawerResume => 'পুনরায় শুরু';

  @override
  String get adminDrawerStreaming => 'স্ট্রিমিং';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'ডিভাইস';

  @override
  String get adminDrawerActivity => 'কার্যকলাপ';

  @override
  String get adminDrawerNetworking => 'নেটওয়ার্কিং';

  @override
  String get adminDrawerApiKeys => 'API কী';

  @override
  String get adminDrawerBackups => 'ব্যাকআপ';

  @override
  String get adminDrawerLogs => 'লগ';

  @override
  String get adminDrawerScheduledTasks => 'নির্ধারিত কাজ';

  @override
  String get adminDrawerPlugins => 'প্লাগইন';

  @override
  String get adminDrawerRepositories => 'ভান্ডার';

  @override
  String get adminDrawerLiveTv => 'লাইভ টিভি';

  @override
  String get adminExitTooltip => 'অ্যাডমিন থেকে প্রস্থান করুন';

  @override
  String get adminDashboardLoadFailed => 'ড্যাশবোর্ড লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminMediaOverview => 'মিডিয়া ওভারভিউ';

  @override
  String get adminMediaTotalsError => 'সার্ভার মিডিয়া মোট লোড করা যায়নি.';

  @override
  String get adminMediaOverviewSubtitle =>
      'এই সার্ভারে কত বিষয়বস্তু আছে তা দ্রুত পঠন।';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'প্লাগইন আপডেট উপলব্ধ: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'প্ল্যাগইনগুলি পুনরায় চালু করতে হবে: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'নির্ধারিত কাজ ব্যর্থ হয়েছে: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'সাম্প্রতিক সতর্কতা/ত্রুটি এন্ট্রি: $count';
  }

  @override
  String get analyticsMediaDistribution => 'মিডিয়া বিতরণ';

  @override
  String get analyticsVideoCodecs => 'ভিডিও কোডেক';

  @override
  String get analyticsAudioCodecs => 'অডিও কোডেক';

  @override
  String get analyticsContainers => 'পাত্রে';

  @override
  String get analyticsTopGenres => 'শীর্ষ ঘরানার';

  @override
  String get analyticsReleaseYears => 'মুক্তির বছর';

  @override
  String get analyticsContentRatings => 'বিষয়বস্তু রেটিং';

  @override
  String get analyticsRuntimeBuckets => 'রানটাইম বালতি';

  @override
  String get analyticsFileFormats => 'ফাইল ফরম্যাট';

  @override
  String get analyticsNoData => 'কোন ডেটা উপলব্ধ নেই।';

  @override
  String get adminServerInfo => 'সার্ভার তথ্য';

  @override
  String get adminRestartPending => 'মুলতুবি রিস্টার্ট করুন';

  @override
  String get adminServerPaths => 'সার্ভার পাথ';

  @override
  String get adminServerActions => 'সার্ভার অ্যাকশন';

  @override
  String get adminRestartServer => 'সার্ভার পুনরায় চালু করুন';

  @override
  String get adminShutdownServer => 'শাটডাউন সার্ভার';

  @override
  String get adminScanLibraries => 'স্ক্যান লাইব্রেরি';

  @override
  String get adminLibraryScanStarted => 'লাইব্রেরি স্ক্যান শুরু হয়েছে';

  @override
  String errorGeneric(String error) {
    return 'ত্রুটি: $error';
  }

  @override
  String get adminServerRebootInProgress => 'সার্ভার রিবুট চলছে';

  @override
  String get adminServerRebootMessage =>
      'সার্ভার রিবুট চলছে, অনুগ্রহ করে পুনরায় চালু করুন Moon TV';

  @override
  String get adminActiveSessions => 'সক্রিয় সেশন';

  @override
  String get adminSessionsLoadFailed => 'সেশনগুলি লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminNoActiveSessions => 'কোনো সক্রিয় সেশন নেই';

  @override
  String get adminRecentActivity => 'সাম্প্রতিক কার্যকলাপ';

  @override
  String get adminNoRecentActivity => 'কোনো সাম্প্রতিক কার্যকলাপ নেই';

  @override
  String adminCommandFailed(String error) {
    return 'কমান্ড ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminSendMessage => 'বার্তা পাঠান';

  @override
  String get adminMessageTextHint => 'বার্তা পাঠ্য';

  @override
  String get adminSetVolume => 'ভলিউম সেট করুন';

  @override
  String get sessionPrev => 'পূর্ববর্তী';

  @override
  String get sessionRewind => 'রিওয়াইন্ড';

  @override
  String get sessionForward => 'ফরোয়ার্ড';

  @override
  String get sessionNext => 'পরবর্তী';

  @override
  String get sessionVolumeDown => 'ভলিউম -';

  @override
  String get sessionVolumeUp => 'ভলিউম +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'এখন চলছে';

  @override
  String get volume => 'ভলিউম';

  @override
  String get actions => 'কর্ম';

  @override
  String get videoCodec => 'ভিডিও কোডেক';

  @override
  String get audioCodec => 'অডিও কোডেক';

  @override
  String get hwAccel => 'হার্ডওয়্যার অ্যাক্সেল';

  @override
  String get completion => 'সমাপ্তি';

  @override
  String get direct => 'সরাসরি';

  @override
  String get adminDisconnect => 'সংযোগ বিচ্ছিন্ন করুন';

  @override
  String get failedToLoad => 'লোড করতে ব্যর্থ হয়েছে';

  @override
  String get adminClearDates => 'তারিখগুলি পরিষ্কার করুন';

  @override
  String get adminActivitySeverityAll => 'সব তীব্রতা';

  @override
  String get adminActivityDateRange => 'তারিখের পরিসর';

  @override
  String adminActivityLoadFailed(String error) {
    return 'কার্যকলাপ লগ লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminNoActivityEntries => 'কোন কার্যকলাপ এন্ট্রি';

  @override
  String get adminEditDeviceName => 'ডিভাইসের নাম সম্পাদনা করুন';

  @override
  String get adminCustomName => 'কাস্টম নাম';

  @override
  String get adminDeviceNameUpdated => 'ডিভাইসের নাম আপডেট করা হয়েছে';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'ডিভাইস আপডেট করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminDeleteDevice => 'ডিভাইস মুছুন';

  @override
  String get adminDeviceDeleted => 'ডিভাইস মুছে ফেলা হয়েছে';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'ডিভাইস মুছে ফেলতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return '\'$name\' ডিভাইসটি সরাবেন? ব্যবহারকারীকে এই ডিভাইসে আবার সাইন ইন করতে হবে।';
  }

  @override
  String get adminDeleteAllDevices => 'সব ডিভাইস মুছুন';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$countটি ডিভাইস সরাবেন? প্রভাবিত ব্যবহারকারীদের আবার সাইন ইন করতে হবে। আপনার বর্তমান ডিভাইস প্রভাবিত হবে না।';
  }

  @override
  String get adminDevicesDeletedAll => 'ডিভাইস সরানো হয়েছে';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'কিছু ডিভাইস সরানো হয়েছে; $countটি সরানো যায়নি।';
  }

  @override
  String get adminDevicesLoadFailed => 'ডিভাইস লোড করতে ব্যর্থ হয়েছে';

  @override
  String get adminSearchDevices => 'ডিভাইস অনুসন্ধান করুন';

  @override
  String get adminThisDevice => 'এই ডিভাইস';

  @override
  String get adminEditName => 'নাম সম্পাদনা করুন';

  @override
  String get adminLibrariesLoadFailed => 'লাইব্রেরি লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminNoLibraries => 'কোনো লাইব্রেরি কনফিগার করা নেই';

  @override
  String get adminScanAllLibraries => 'সমস্ত লাইব্রেরি স্ক্যান করুন';

  @override
  String get adminAddLibrary => 'লাইব্রেরি যোগ করুন';

  @override
  String adminScanFailed(String error) {
    return 'স্ক্যান শুরু করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminRenameLibrary => 'লাইব্রেরির নাম পরিবর্তন করুন';

  @override
  String get adminNewName => 'নতুন নাম';

  @override
  String adminLibraryRenamed(String name) {
    return 'লাইব্রেরির নাম পরিবর্তন করে \"$name\" করা হয়েছে';
  }

  @override
  String adminRenameFailed(String error) {
    return 'নাম পরিবর্তন করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminDeleteLibrary => 'লাইব্রেরি মুছুন';

  @override
  String adminLibraryDeleted(String name) {
    return 'লাইব্রেরি \"$name\" মুছে ফেলা হয়েছে৷';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'লাইব্রেরি মুছে ফেলতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'পথ যোগ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminRemovePath => 'পথ সরান';

  @override
  String adminRemovePathConfirm(String path) {
    return 'এই লাইব্রেরি থেকে \"$path\" সরাতে চান?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'পথ সরাতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'লাইব্রেরি অপশন সংরক্ষিত';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'বিকল্পগুলি সংরক্ষণ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'লাইব্রেরি লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminNoMediaPaths => 'কোনো মিডিয়া পাথ কনফিগার করা নেই';

  @override
  String get adminAddPath => 'পথ যোগ করুন';

  @override
  String get adminBrowseFilesystem => 'সার্ভার ফাইল সিস্টেম ব্রাউজ করুন:';

  @override
  String get adminSaveOptions => 'সেভ অপশন';

  @override
  String get adminPreferredMetadataLanguage => 'পছন্দের মেটাডেটা ভাষা';

  @override
  String get adminMetadataLanguageHint => 'যেমন en, de, fr';

  @override
  String get adminMetadataCountryCode => 'মেটাডেটা দেশের কোড';

  @override
  String get adminMetadataCountryHint => 'যেমন US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'পাথ';

  @override
  String get adminLibraryTabOptions => 'অপশন';

  @override
  String get adminLibraryTabDownloaders => 'ডাউনলোডার';

  @override
  String get adminLibMetadataSavers => 'মেটাডেটা সেভার';

  @override
  String get adminLibSubtitleDownloaders => 'সাবটাইটেল ডাউনলোডার';

  @override
  String get adminLibLyricDownloaders => 'লিরিক ডাউনলোডার';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'মেটাডেটা ডাউনলোডার: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'ছবি ফেচার: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'এই সার্ভারে এই লাইব্রেরি ধরনের জন্য কোনও ডাউনলোডার নেই।';

  @override
  String get adminLibrarySectionGeneral => 'সাধারণ';

  @override
  String get adminLibrarySectionMetadata => 'মেটাডেটা';

  @override
  String get adminLibrarySectionEmbedded => 'এমবেড করা তথ্য';

  @override
  String get adminLibrarySectionSubtitles => 'সাবটাইটেল';

  @override
  String get adminLibrarySectionImages => 'ছবি';

  @override
  String get adminLibrarySectionSeries => 'সিরিজ';

  @override
  String get adminLibrarySectionMusic => 'মিউজিক';

  @override
  String get adminLibrarySectionMovies => 'সিনেমা';

  @override
  String get adminLibRealtimeMonitor => 'রিয়েল-টাইম মনিটরিং চালু করুন';

  @override
  String get adminLibRealtimeMonitorHint =>
      'ফাইলের পরিবর্তন শনাক্ত করে স্বয়ংক্রিয়ভাবে প্রক্রিয়া করুন।';

  @override
  String get adminLibArchiveMediaFiles =>
      'আর্কাইভকে মিডিয়া ফাইল হিসেবে গণ্য করুন';

  @override
  String get adminLibEnablePhotos => 'ছবি দেখান';

  @override
  String get adminLibSaveLocalMetadata =>
      'মিডিয়া ফোল্ডারে আর্টওয়ার্ক সংরক্ষণ করুন';

  @override
  String get adminLibRefreshInterval => 'স্বয়ংক্রিয় মেটাডেটা রিফ্রেশ';

  @override
  String get adminLibRefreshNever => 'কখনও নয়';

  @override
  String get adminLibDefault => 'ডিফল্ট';

  @override
  String get adminLibDisplayTitle => 'প্রদর্শন';

  @override
  String get adminLibDisplaySection => 'লাইব্রেরি প্রদর্শন';

  @override
  String get adminLibFolderView =>
      'সাধারণ মিডিয়া ফোল্ডার দেখাতে একটি ফোল্ডার ভিউ দেখান';

  @override
  String get adminLibSpecialsInSeasons =>
      'স্পেশালগুলি যে সিজনে প্রচারিত হয়েছিল সেই সিজনেই দেখান';

  @override
  String get adminLibGroupMovies => 'সিনেমাগুলি কালেকশনে গ্রুপ করুন';

  @override
  String get adminLibGroupShows => 'শোগুলি কালেকশনে গ্রুপ করুন';

  @override
  String get adminLibExternalSuggestions => 'সাজেশনে বাইরের কনটেন্ট দেখান';

  @override
  String get adminLibDateAddedSection => 'যোগ করার তারিখের আচরণ';

  @override
  String get adminLibDateAddedLabel => 'যোগ করার তারিখ নিন';

  @override
  String get adminLibDateAddedImport => 'লাইব্রেরিতে স্ক্যান করার তারিখ';

  @override
  String get adminLibDateAddedFile => 'ফাইল তৈরির তারিখ';

  @override
  String get adminLibMetadataTitle => 'মেটাডেটা ও ছবি';

  @override
  String get adminLibMetadataLangSection => 'পছন্দের মেটাডেটা ভাষা';

  @override
  String get adminLibChaptersSection => 'অধ্যায়';

  @override
  String get adminLibDummyChapterDuration => 'ডামি অধ্যায়ের দৈর্ঘ্য (সেকেন্ড)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'যেসব মিডিয়ায় অধ্যায় নেই, তার জন্য তৈরি করা অধ্যায়ের দৈর্ঘ্য। বন্ধ করতে 0 দিন।';

  @override
  String get adminLibChapterImageResolution => 'অধ্যায়ের ছবির রেজোলিউশন';

  @override
  String get adminLibNfoTitle => 'NFO সেটিংস';

  @override
  String get adminLibNfoHelp =>
      'NFO মেটাডেটা Kodi ও অনুরূপ ক্লায়েন্টের সঙ্গে সামঞ্জস্যপূর্ণ। যেসব লাইব্রেরি NFO মেটাডেটা সংরক্ষণ করে, এই সেটিংস সেগুলির সবগুলিতেই প্রযোজ্য।';

  @override
  String get adminLibKodiUser =>
      'NFO ফাইলে যে ব্যবহারকারীর দেখার তথ্য রাখা হবে';

  @override
  String get adminLibSaveImagePaths => 'NFO ফাইলে ছবির পাথ সংরক্ষণ করুন';

  @override
  String get adminLibPathSubstitution =>
      'NFO ছবির পাথের জন্য পাথ প্রতিস্থাপন চালু করুন';

  @override
  String get adminLibExtraThumbs =>
      'extrafanart ছবিগুলি extrathumbs ফোল্ডারে কপি করুন';

  @override
  String get adminLibNone => 'কোনোটিই নয়';

  @override
  String adminLibRefreshDays(int days) {
    return '$days দিন';
  }

  @override
  String get adminLibEmbeddedTitles => 'এমবেড করা টাইটেল ব্যবহার করুন';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'এক্সট্রার জন্য এমবেড করা টাইটেল ব্যবহার করুন';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'এমবেড করা পর্বের তথ্য ব্যবহার করুন';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'এমবেড করা সাবটাইটেল অনুমোদন করুন';

  @override
  String get adminLibEmbeddedAllowAll => 'সব অনুমোদন করুন';

  @override
  String get adminLibEmbeddedAllowText => 'শুধু টেক্সট';

  @override
  String get adminLibEmbeddedAllowImage => 'শুধু ছবি';

  @override
  String get adminLibEmbeddedAllowNone => 'কোনোটিই নয়';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'এমবেড করা সাবটাইটেল থাকলে ডাউনলোড এড়িয়ে যান';

  @override
  String get adminLibSkipIfAudioMatches =>
      'অডিও ট্র্যাক ডাউনলোডের ভাষার সঙ্গে মিললে ডাউনলোড এড়িয়ে যান';

  @override
  String get adminLibRequirePerfectMatch => 'নিখুঁত সাবটাইটেল মিল আবশ্যক করুন';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'মিডিয়া ফোল্ডারে সাবটাইটেল সংরক্ষণ করুন';

  @override
  String get adminLibChapterImageExtraction => 'অধ্যায়ের ছবি বের করুন';

  @override
  String get adminLibChapterImagesDuringScan =>
      'লাইব্রেরি স্ক্যানের সময় অধ্যায়ের ছবি বের করুন';

  @override
  String get adminLibTrickplayExtraction =>
      'Trickplay ছবি এক্সট্র্যাকশন চালু করুন';

  @override
  String get adminLibTrickplayDuringScan =>
      'লাইব্রেরি স্ক্যানের সময় Trickplay ছবি বের করুন';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'মিডিয়া ফোল্ডারে Trickplay ছবি সংরক্ষণ করুন';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'একাধিক ফোল্ডারে ছড়িয়ে থাকা সিরিজ স্বয়ংক্রিয়ভাবে একত্র করুন';

  @override
  String get adminLibSeasonZeroName => 'সিজন শূন্যের প্রদর্শন নাম';

  @override
  String get adminLibLufsScan =>
      'অডিও নরমালাইজেশনের জন্য LUFS স্ক্যান চালু করুন';

  @override
  String get adminLibPreferNonstandardArtist =>
      'নন-স্ট্যান্ডার্ড আর্টিস্ট ট্যাগ অগ্রাধিকার দিন';

  @override
  String get adminLibAutoAddToCollection =>
      'সিনেমাগুলি স্বয়ংক্রিয়ভাবে কালেকশনে যোগ করুন';

  @override
  String get adminLibraryNameRequired => 'লাইব্রেরির নাম প্রয়োজন';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'লাইব্রেরি তৈরি করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminLibraryName => 'লাইব্রেরির নাম';

  @override
  String get adminSelectedPaths => 'নির্বাচিত পথ:';

  @override
  String get adminNoPathsAdded => 'কোন পাথ যোগ করা হয়নি (পরে যোগ করা যাবে)';

  @override
  String get adminCreateLibrary => 'লাইব্রেরি তৈরি করুন';

  @override
  String get paths => 'পথ:';

  @override
  String get adminDisableUser => 'ব্যবহারকারী অক্ষম করুন';

  @override
  String get adminEnableUser => 'ব্যবহারকারী সক্ষম করুন';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name নিষ্ক্রিয় করবেন? তারা সাইন ইন করতে সক্ষম হবে না.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name সক্ষম করবেন? তারা আবার সাইন ইন করতে পারবে।';
  }

  @override
  String adminUserDisabled(String name) {
    return 'ব্যবহারকারী \"$name\" নিষ্ক্রিয়';
  }

  @override
  String adminUserEnabled(String name) {
    return 'ব্যবহারকারী \"$name\" সক্ষম';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'ব্যবহারকারী নীতি আপডেট করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminUsersLoadFailed => 'ব্যবহারকারীদের লোড করতে ব্যর্থ হয়েছে';

  @override
  String get adminSearchUsers => 'ব্যবহারকারীদের অনুসন্ধান করুন';

  @override
  String get adminEditUser => 'ব্যবহারকারী সম্পাদনা করুন';

  @override
  String get adminAddUser => 'ব্যবহারকারী যোগ করুন';

  @override
  String adminUserCreateFailed(String error) {
    return 'ব্যবহারকারী তৈরি করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminCreateUser => 'ব্যবহারকারী তৈরি করুন';

  @override
  String get adminPasswordOptional => 'পাসওয়ার্ড (ঐচ্ছিক)';

  @override
  String get adminUsernameRequired => 'ব্যবহারকারীর নাম খালি থাকতে পারে না';

  @override
  String get adminNoProfileChanges =>
      'সংরক্ষণ করার জন্য কোনো প্রোফাইল পরিবর্তন করা হয়নি';

  @override
  String get adminProfileSaved => 'প্রোফাইল সংরক্ষিত';

  @override
  String adminSaveFailed(String error) {
    return 'সংরক্ষণ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminPermissionsSaved => 'অনুমতি সংরক্ষিত';

  @override
  String get adminPasswordsMismatch => 'পাসওয়ার্ড মেলে না';

  @override
  String adminFailed(String error) {
    return 'ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminUserLoadFailed => 'ব্যবহারকারী লোড করতে ব্যর্থ হয়েছে';

  @override
  String get adminBackToUsers => 'ব্যবহারকারীদের কাছে ফিরে যান';

  @override
  String get adminSaveProfile => 'প্রোফাইল সংরক্ষণ করুন';

  @override
  String get adminDeleteUser => 'ব্যবহারকারী মুছুন';

  @override
  String get admin => 'অ্যাডমিন';

  @override
  String get adminFullAccessWarning =>
      'প্রশাসকদের সার্ভারে সম্পূর্ণ অ্যাক্সেস আছে। সতর্কতার সাথে মঞ্জুর করুন।';

  @override
  String get administrator => 'প্রশাসক';

  @override
  String get adminHiddenUser => 'লুকানো ব্যবহারকারী';

  @override
  String get disabled => 'নিষ্ক্রিয়';

  @override
  String get adminAllowMediaPlayback => 'মিডিয়া প্লেব্যাকের অনুমতি দিন';

  @override
  String get adminAllowAudioTranscoding => 'অডিও ট্রান্সকোডিংয়ের অনুমতি দিন';

  @override
  String get adminAllowVideoTranscoding => 'ভিডিও ট্রান্সকোডিংয়ের অনুমতি দিন';

  @override
  String get adminAllowRemuxing => 'রিমক্সিং এর অনুমতি দিন';

  @override
  String get adminForceRemoteTranscoding => 'রিমোট সোর্স ট্রান্সকোডিং জোর করে';

  @override
  String get adminAllowContentDeletion => 'বিষয়বস্তু মুছে ফেলার অনুমতি দিন';

  @override
  String get adminAllowContentDownloading => 'কন্টেন্ট ডাউনলোড করার অনুমতি দিন';

  @override
  String get adminAllowPublicSharing => 'পাবলিক শেয়ারিং অনুমতি দিন';

  @override
  String get adminAllowRemoteControl =>
      'অন্যান্য ব্যবহারকারীদের রিমোট কন্ট্রোলের অনুমতি দিন';

  @override
  String get adminAllowSharedDeviceControl =>
      'শেয়ার করা ডিভাইস নিয়ন্ত্রণের অনুমতি দিন';

  @override
  String get adminAllowRemoteAccess => 'দূরবর্তী অ্যাক্সেসের অনুমতি দিন';

  @override
  String get adminRemoteBitrateLimit => 'দূরবর্তী ক্লায়েন্ট বিটরেট সীমা (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'কোন সীমা জন্য খালি ছেড়ে দিন';

  @override
  String get adminMaxActiveSessions => 'সর্বাধিক সক্রিয় সেশন';

  @override
  String get adminAllowLiveTvAccess => 'লাইভ টিভি অ্যাক্সেসের অনুমতি দিন';

  @override
  String get adminAllowLiveTvManagement => 'লাইভ টিভি পরিচালনার অনুমতি দিন';

  @override
  String get adminAllowCollectionManagement => 'সংগ্রহ পরিচালনার অনুমতি দিন';

  @override
  String get adminAllowSubtitleManagement => 'সাবটাইটেল পরিচালনার অনুমতি দিন';

  @override
  String get adminAllowLyricManagement => 'লিরিক পরিচালনার অনুমতি দিন';

  @override
  String get adminSavePermissions => 'অনুমতি সংরক্ষণ করুন';

  @override
  String get adminEnableAllLibraryAccess =>
      'সমস্ত লাইব্রেরিতে অ্যাক্সেস সক্ষম করুন৷';

  @override
  String get adminSaveAccess => 'অ্যাক্সেস সংরক্ষণ করুন';

  @override
  String get adminChangePassword => 'পাসওয়ার্ড পরিবর্তন করুন';

  @override
  String get adminNewPassword => 'নতুন পাসওয়ার্ড';

  @override
  String get adminConfirmPassword => 'পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get adminSetPassword => 'পাসওয়ার্ড সেট করুন';

  @override
  String get adminResetPassword => 'পাসওয়ার্ড রিসেট করুন';

  @override
  String get adminPasswordReset => 'পাসওয়ার্ড রিসেট';

  @override
  String get adminPasswordUpdated => 'পাসওয়ার্ড আপডেট করা হয়েছে';

  @override
  String get adminUserSettings => 'ব্যবহারকারীর সেটিংস';

  @override
  String get adminLibraryAccess => 'লাইব্রেরি অ্যাক্সেস';

  @override
  String get adminDeviceAndChannelAccess => 'ডিভাইস এবং চ্যানেল অ্যাক্সেস';

  @override
  String get adminEnableAllDevices => 'সমস্ত ডিভাইসে অ্যাক্সেস সক্ষম করুন';

  @override
  String get adminEnableAllChannels => 'সমস্ত চ্যানেলে অ্যাক্সেস সক্ষম করুন৷';

  @override
  String get adminParentalControl => 'অভিভাবকীয় নিয়ন্ত্রণ';

  @override
  String get adminMaxParentalRating => 'সর্বোচ্চ অনুমোদিত অভিভাবকীয় রেটিং';

  @override
  String get adminMaxParentalRatingHint =>
      'এর চেয়ে বেশি রেটিংয়ের কনটেন্ট এই ব্যবহারকারীর কাছে লুকানো থাকবে।';

  @override
  String get adminParentalRatingNone => 'কোনোটিই নয়';

  @override
  String get adminBlockUnratedItems =>
      'রেটিং তথ্য নেই বা অচেনা, এমন আইটেম ব্লক করুন';

  @override
  String get adminUnratedBook => 'বই';

  @override
  String get adminUnratedChannelContent => 'চ্যানেল';

  @override
  String get adminUnratedLiveTvChannel => 'লাইভ টিভি';

  @override
  String get adminUnratedMovie => 'সিনেমা';

  @override
  String get adminUnratedMusic => 'মিউজিক';

  @override
  String get adminUnratedTrailer => 'ট্রেলার';

  @override
  String get adminUnratedSeries => 'শো';

  @override
  String get adminAccessSchedules => 'অ্যাক্সেসের সময়সূচি';

  @override
  String get adminAccessSchedulesHint =>
      'শুধু নিচের নির্ধারিত সময়ে অ্যাক্সেস অনুমোদন করুন। কোনও সময়সূচি না থাকলে সারাদিনই অ্যাক্সেস অনুমোদিত।';

  @override
  String get adminAddSchedule => 'সময়সূচি যোগ করুন';

  @override
  String get adminScheduleDay => 'দিন';

  @override
  String get adminScheduleStart => 'শুরু';

  @override
  String get adminScheduleEnd => 'শেষ';

  @override
  String get adminDayEveryday => 'প্রতিদিন';

  @override
  String get adminDayWeekday => 'কর্মদিবস';

  @override
  String get adminDayWeekend => 'সপ্তাহান্ত';

  @override
  String get adminDaySunday => 'রবিবার';

  @override
  String get adminDayMonday => 'সোমবার';

  @override
  String get adminDayTuesday => 'মঙ্গলবার';

  @override
  String get adminDayWednesday => 'বুধবার';

  @override
  String get adminDayThursday => 'বৃহস্পতিবার';

  @override
  String get adminDayFriday => 'শুক্রবার';

  @override
  String get adminDaySaturday => 'শনিবার';

  @override
  String get adminAllowedTags => 'অনুমোদিত ট্যাগ';

  @override
  String get adminAllowedTagsHint =>
      'শুধু এই ট্যাগযুক্ত কনটেন্ট দেখানো হবে। সব অনুমোদন করতে খালি রাখুন।';

  @override
  String get adminBlockedTags => 'ব্লক করা ট্যাগ';

  @override
  String get adminBlockedTagsHint =>
      'এই ট্যাগযুক্ত কনটেন্ট এই ব্যবহারকারীর কাছে লুকানো থাকবে।';

  @override
  String get adminAddTag => 'ট্যাগ যোগ করুন';

  @override
  String get adminEnabledDevices => 'চালু থাকা ডিভাইস';

  @override
  String get adminEnabledChannels => 'চালু থাকা চ্যানেল';

  @override
  String get adminAuthProvider => 'অথেনটিকেশন প্রোভাইডার';

  @override
  String get adminPasswordResetProvider => 'পাসওয়ার্ড রিসেট প্রোভাইডার';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'লকআউটের আগে সর্বোচ্চ ব্যর্থ লগইন চেষ্টা';

  @override
  String get adminLoginAttemptsHint =>
      'ডিফল্টের জন্য 0 দিন, অথবা লকআউট বন্ধ করতে -1 দিন।';

  @override
  String get adminSyncPlayAccess => 'SyncPlay অ্যাক্সেস';

  @override
  String get adminSyncPlayCreateAndJoin => 'গ্রুপ তৈরি ও যোগদানের অনুমতি দিন';

  @override
  String get adminSyncPlayJoin => 'গ্রুপে যোগদানের অনুমতি দিন';

  @override
  String get adminSyncPlayNone => 'অ্যাক্সেস নেই';

  @override
  String get adminContentDeletionFolders => 'কনটেন্ট মুছে ফেলার অনুমতি দিন';

  @override
  String get adminResetPasswordWarning =>
      'এটি পাসওয়ার্ড মুছে ফেলবে। ব্যবহারকারী পাসওয়ার্ড ছাড়াই লগ ইন করতে পারবেন।';

  @override
  String adminServerReturnedHttp(int status) {
    return 'সার্ভার HTTP $status ফেরত দিয়েছে';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'আপনি কি $name মুছতে চান?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'ব্যবহারকারী \"$name\" মুছে ফেলা হয়েছে';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'ব্যবহারকারী মুছে ফেলতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminCreateApiKey => 'API কী তৈরি করুন';

  @override
  String get adminAppName => 'অ্যাপের নাম';

  @override
  String get adminApiKeyCreated => 'API কী তৈরি করা হয়েছে';

  @override
  String get adminApiKeyCreatedNoToken =>
      'কী সফলভাবে তৈরি করা হয়েছে। সার্ভার টোকেন ফেরত দেয়নি। সার্ভার API কী চেক করুন।';

  @override
  String get adminKeyCopied => 'ক্লিপবোর্ডে কী কপি করা হয়েছে';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'কী তৈরি করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'সার্ভার প্রতিক্রিয়া থেকে কী টোকেন অনুপস্থিত৷';

  @override
  String get adminRevokeApiKey => 'API কী প্রত্যাহার করুন';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name এর জন্য কী প্রত্যাহার করবেন?';
  }

  @override
  String get adminApiKeyRevoked => 'API কী প্রত্যাহার করা হয়েছে৷';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'কী প্রত্যাহার করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API কী লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminApiKeysTitle => 'API কী';

  @override
  String get adminCreateKey => 'কী তৈরি করুন';

  @override
  String get adminNoApiKeys => 'কোনো API কী পাওয়া যায়নি';

  @override
  String get adminUnknownApp => 'অজানা অ্যাপ';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'টোকেন: $token\\nনির্মিত: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'ব্যাকআপ তৈরি করুন';

  @override
  String get adminBackupInclude => 'ব্যাকআপে কী কী রাখবেন তা বেছে নিন।';

  @override
  String get adminBackupDatabase => 'ডেটাবেস';

  @override
  String get adminBackupDatabaseAlways => 'সবসময় অন্তর্ভুক্ত';

  @override
  String get adminBackupMetadata => 'মেটাডেটা';

  @override
  String get adminBackupSubtitles => 'সাবটাইটেল';

  @override
  String get adminBackupTrickplay => 'Trickplay ছবি';

  @override
  String get adminCreatingBackup => 'ব্যাকআপ তৈরি করা হচ্ছে...';

  @override
  String get adminBackupCreated => 'ব্যাকআপ সফলভাবে তৈরি করা হয়েছে';

  @override
  String adminBackupCreateFailed(String error) {
    return 'ব্যাকআপ তৈরি করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'সার্ভার প্রতিক্রিয়ায় ব্যাকআপ পথ অনুপস্থিত৷';

  @override
  String adminBackupManifest(String name) {
    return 'ম্যানিফেস্ট: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'ম্যানিফেস্ট লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminConfirmRestore => 'পুনরুদ্ধার নিশ্চিত করুন';

  @override
  String get adminRestoringBackup => 'ব্যাকআপ পুনরুদ্ধার করা হচ্ছে...';

  @override
  String adminRestoreFailed(String error) {
    return 'ব্যাকআপ পুনরুদ্ধার করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'ব্যাকআপ লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminCreateBackup => 'ব্যাকআপ তৈরি করুন';

  @override
  String get adminNoBackups => 'কোন ব্যাকআপ পাওয়া যায়নি';

  @override
  String get adminViewDetails => 'বিস্তারিত দেখুন';

  @override
  String get restore => 'পুনরুদ্ধার করুন';

  @override
  String get adminLogsLoadFailed => 'সার্ভার লগ লোড করতে ব্যর্থ হয়েছে';

  @override
  String get adminNoLogFiles => 'কোনো লগ ফাইল পাওয়া যায়নি';

  @override
  String get adminLogCopied => 'ক্লিপবোর্ডে লগ কপি করা হয়েছে';

  @override
  String get adminSaveLogFile => 'লগ ফাইল সংরক্ষণ করুন';

  @override
  String adminSavedTo(String path) {
    return '$path এ সংরক্ষিত';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'ফাইল সংরক্ষণ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName লোড করতে ব্যর্থ হয়েছে';
  }

  @override
  String get adminSearchInLog => 'লগ ইন অনুসন্ধান করুন';

  @override
  String get adminNoMatchingLines => 'কোন মিল লাইন';

  @override
  String adminTasksLoadFailed(String error) {
    return 'কার্যগুলি লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminNoScheduledTasks => 'কোনো নির্ধারিত কাজ পাওয়া যায়নি';

  @override
  String get adminNoTasksMatchFilter =>
      'বর্তমান ফিল্টারের সাথে কোনো কাজ মেলে না';

  @override
  String adminTaskStartFailed(String error) {
    return 'কাজ শুরু করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'টাস্ক থামাতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'টাস্ক লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminRunNow => 'এখন চালান';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'ট্রিগার সরাতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'ট্রিগার যোগ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminLastExecution => 'শেষ মৃত্যুদন্ড';

  @override
  String get adminTriggers => 'ট্রিগার';

  @override
  String get adminAddTrigger => 'ট্রিগার যোগ করুন';

  @override
  String get adminNoTriggers => 'কোনো ট্রিগার কনফিগার করা নেই';

  @override
  String get adminTriggerType => 'ট্রিগার প্রকার';

  @override
  String get adminTimeLimit => 'সময়সীমা (ঐচ্ছিক)';

  @override
  String get adminNoLimit => 'কোন সীমা নেই';

  @override
  String adminHours(String hours) {
    return '$hours ঘন্টা(গুলি)';
  }

  @override
  String get adminDayOfWeek => 'সপ্তাহের দিন';

  @override
  String get adminSearchPlugins => 'প্লাগইন অনুসন্ধান করুন...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'প্লাগইন টগল করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminUninstallPlugin => 'প্লাগইন আনইনস্টল করুন';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'আপনি কি \"$name\" আনইনস্টল করার বিষয়ে নিশ্চিত?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'প্লাগইন আনইনস্টল করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'প্যাকেজ ইনস্টল করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'আপডেট ইনস্টল করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'প্লাগইনগুলি লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'কোনো প্লাগইন আপনার অনুসন্ধানের সাথে মেলে না';

  @override
  String get adminNoPluginsInstalled => 'কোন প্লাগইন ইনস্টল করা নেই';

  @override
  String adminInstallUpdate(String version) {
    return 'আপডেট ইনস্টল করুন (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'ক্যাটালগ লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'কোনো প্যাকেজ আপনার অনুসন্ধানের সাথে মেলে না';

  @override
  String get adminNoPackagesAvailable => 'কোন প্যাকেজ উপলব্ধ';

  @override
  String get adminExperimentalIntegration => 'পরীক্ষামূলক ইন্টিগ্রেশন';

  @override
  String get adminExperimentalWarning =>
      'প্লাগইন সেটিংস ইন্টিগ্রেশন এখনও পরীক্ষামূলক। কিছু সেটিংস পৃষ্ঠা সঠিকভাবে রেন্ডার নাও হতে পারে।';

  @override
  String get continueAction => 'চালিয়ে যান';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'সার্ভার পুনরায় চালু করার পরে \"$name\" সরানো হবে';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'আনইনস্টল করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '\"$name\" আপডেট করা হচ্ছে v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'সেটিংস খুলতে অক্ষম: অনুমোদন টোকেন অনুপস্থিত।';

  @override
  String adminPluginLoadFailed(String error) {
    return 'প্লাগইন লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminPluginNotFound => 'প্লাগইন পাওয়া যায়নি';

  @override
  String adminPluginVersion(String version) {
    return 'সংস্করণ $version';
  }

  @override
  String get adminEnablePlugin => 'প্লাগইন সক্ষম করুন';

  @override
  String get adminPluginSettingsPage => 'প্লাগইন সেটিংস পৃষ্ঠা';

  @override
  String get adminRevisionHistory => 'পুনর্বিবেচনার ইতিহাস';

  @override
  String get adminNoChangelog => 'কোন চেঞ্জলগ উপলব্ধ নেই।';

  @override
  String get adminRemoveRepository => 'সংগ্রহস্থল সরান';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'আপনি কি \"$name\" সরানোর বিষয়ে নিশ্চিত?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'সংগ্রহস্থল সংরক্ষণ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'সংগ্রহস্থল লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminRepositoryNameHint => 'যেমন Jellyfin স্থিতিশীল';

  @override
  String get adminRepositoryUrl => 'সংগ্রহস্থল URL';

  @override
  String get adminAddEntry => 'এন্ট্রি যোগ করুন';

  @override
  String get adminInvalidUrl => 'অবৈধ URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'প্লাগইন সেটিংস লোড করতে অক্ষম: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'খোলা যায়নি $uri';
  }

  @override
  String get adminOpenInBrowser => 'ব্রাউজারে খুলুন';

  @override
  String get adminOpenExternally => 'বাহ্যিকভাবে খুলুন';

  @override
  String get adminGeneralSettings => 'সাধারণ সেটিংস';

  @override
  String get adminServerName => 'সার্ভারের নাম';

  @override
  String get adminPreferredMetadataCountry => 'পছন্দের মেটাডেটা দেশ';

  @override
  String get adminCachePath => 'ক্যাশে পথ';

  @override
  String get adminMetadataPath => 'মেটাডেটা পথ';

  @override
  String get adminLibraryScanConcurrency => 'লাইব্রেরি স্ক্যান কনকারেন্সি';

  @override
  String get adminParallelImageEncodingLimit => 'সমান্তরাল ছবি এনকোডিং সীমা';

  @override
  String get adminSlowResponseThreshold => 'ধীর প্রতিক্রিয়া থ্রেশহোল্ড (ms)';

  @override
  String get adminBrandingSaved => 'ব্র্যান্ডিং সেটিংস সংরক্ষিত';

  @override
  String get adminBrandingLoadFailed =>
      'ব্র্যান্ডিং সেটিংস লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminLoginDisclaimer => 'লগইন দাবিত্যাগ';

  @override
  String get adminLoginDisclaimerHint =>
      'লগইন ফর্মের নিচে এইচটিএমএল প্রদর্শিত হবে';

  @override
  String get adminCustomCss => 'কাস্টম সিএসএস';

  @override
  String get adminCustomCssHint =>
      'কাস্টম CSS ওয়েব ইন্টারফেসে প্রয়োগ করা হয়েছে';

  @override
  String get adminEnableSplashScreen => 'স্প্ল্যাশ স্ক্রিন সক্ষম করুন';

  @override
  String get adminStreamingSaved => 'স্ট্রিমিং সেটিংস সংরক্ষিত';

  @override
  String get adminStreamingLoadFailed =>
      'স্ট্রিমিং সেটিংস লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminStreamingDescription =>
      'দূরবর্তী সংযোগের জন্য বিশ্বব্যাপী স্ট্রিমিং বিটরেট সীমা সেট করুন।';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'দূরবর্তী ক্লায়েন্ট বিটরেট সীমা (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'সীমাহীনের জন্য খালি বা 0 ছেড়ে দিন';

  @override
  String get adminPlaybackSaved => 'প্লেব্যাক সেটিংস সংরক্ষিত';

  @override
  String get adminPlaybackLoadFailed => 'প্লেব্যাক সেটিংস লোড করতে ব্যর্থ৷';

  @override
  String get adminPlaybackTranscoding => 'প্লেব্যাক / ট্রান্সকোডিং';

  @override
  String get adminHardwareAcceleration => 'হার্ডওয়্যার ত্বরণ';

  @override
  String get adminVaapiDevice => 'VA-API ডিভাইস';

  @override
  String get adminEnableHardwareEncoding => 'হার্ডওয়্যার এনকোডিং সক্ষম করুন';

  @override
  String get adminEnableHardwareDecoding =>
      'এর জন্য হার্ডওয়্যার ডিকোডিং সক্ষম করুন:';

  @override
  String get adminEncodingThreads => 'থ্রেড এনকোডিং';

  @override
  String get adminAutomatic => '0 = স্বয়ংক্রিয়';

  @override
  String get adminTranscodingTempPath => 'টেম্প পাথ ট্রান্সকোডিং';

  @override
  String get adminEnableFallbackFont => 'ফলব্যাক ফন্ট সক্রিয় করুন';

  @override
  String get adminFallbackFontPath => 'ফলব্যাক ফন্ট পাথ';

  @override
  String get adminAllowSegmentDeletion => 'সেগমেন্ট মুছে ফেলার অনুমতি দিন';

  @override
  String get adminSegmentKeepSeconds => 'সেগমেন্ট রাখা (সেকেন্ড)';

  @override
  String get adminThrottleBuffering => 'থ্রটল বাফারিং';

  @override
  String get adminTrickplaySaved => 'Trickplay সেটিংস সংরক্ষণ করা হয়েছে';

  @override
  String get adminTrickplayLoadFailed => 'Trickplay সেটিংস লোড করা যায়নি';

  @override
  String get adminEnableHardwareAcceleration => 'হার্ডওয়্যার ত্বরণ সক্ষম করুন';

  @override
  String get adminEnableKeyFrameExtraction =>
      'কী ফ্রেম শুধুমাত্র নিষ্কাশন সক্ষম করুন';

  @override
  String get adminKeyFrameSubtitle => 'দ্রুত কিন্তু কম নির্ভুলতা';

  @override
  String get adminScanBehavior => 'স্ক্যান আচরণ';

  @override
  String get adminProcessPriority => 'প্রক্রিয়া অগ্রাধিকার';

  @override
  String get adminImageSettings => 'ইমেজ সেটিংস';

  @override
  String get adminIntervalMs => 'ব্যবধান (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'কত ঘন ঘন ফ্রেম ক্যাপচার';

  @override
  String get adminWidthResolutions => 'প্রস্থ রেজল্যুশন';

  @override
  String get adminTileWidth => 'টালি প্রস্থ';

  @override
  String get adminTileHeight => 'টালি উচ্চতা';

  @override
  String get adminQualitySubtitle => 'নিম্ন মান = ভাল মানের, বড় ফাইল';

  @override
  String get adminProcessThreads => 'প্রক্রিয়া থ্রেড';

  @override
  String get adminResumeSaved => 'পুনঃসূচনা সেটিংস সংরক্ষিত';

  @override
  String get adminResumeLoadFailed =>
      'জীবনবৃত্তান্ত সেটিংস লোড করতে ব্যর্থ হয়েছে';

  @override
  String get adminResumeDescription =>
      'কন্টেন্ট কখন আংশিকভাবে বাজানো বা সম্পূর্ণভাবে বাজানো হিসাবে চিহ্নিত করা উচিত তা কনফিগার করুন।';

  @override
  String get adminMinResumePercentage => 'ন্যূনতম জীবনবৃত্তান্ত শতাংশ';

  @override
  String get adminMinResumeSubtitle =>
      'বিষয়বস্তু অগ্রগতি সংরক্ষণ করতে এই শতাংশ অতিক্রম করা আবশ্যক';

  @override
  String get adminMaxResumePercentage => 'সর্বোচ্চ জীবনবৃত্তান্ত শতাংশ';

  @override
  String get adminMaxResumeSubtitle =>
      'এই শতাংশের পরে বিষয়বস্তু সম্পূর্ণরূপে বাজানো বলে মনে করা হয়';

  @override
  String get adminMinResumeDuration =>
      'ন্যূনতম জীবনবৃত্তান্তের সময়কাল (সেকেন্ড)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'এর চেয়ে ছোট আইটেমগুলি পুনরায় শুরু করা যায় না';

  @override
  String get audiobooks => 'অডিওবুক';

  @override
  String get adminMinAudiobookResume => 'ন্যূনতম অডিওবুক সারসংকলন শতাংশ';

  @override
  String get adminMaxAudiobookResume => 'সর্বাধিক অডিওবুক সারসংকলন শতাংশ';

  @override
  String get adminNetworkingSaved =>
      'নেটওয়ার্কিং সেটিংস সংরক্ষিত। একটি সার্ভার রিস্টার্ট প্রয়োজন হতে পারে.';

  @override
  String get adminNetworkingLoadFailed =>
      'নেটওয়ার্কিং সেটিংস লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminNetworkingWarning =>
      'নেটওয়ার্কিং সেটিংসে পরিবর্তনের জন্য সার্ভার পুনরায় চালু করার প্রয়োজন হতে পারে।';

  @override
  String get adminEnableRemoteAccess => 'দূরবর্তী অ্যাক্সেস সক্ষম করুন';

  @override
  String get ports => 'বন্দর';

  @override
  String get adminHttpPort => 'HTTP পোর্ট';

  @override
  String get adminHttpsPort => 'HTTPS পোর্ট';

  @override
  String get adminPublicHttpsPort => 'পাবলিক HTTPS পোর্ট';

  @override
  String get adminBaseUrl => 'বেস URL';

  @override
  String get adminBaseUrlHint => 'যেমন /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS সক্ষম করুন';

  @override
  String get adminLocalNetwork => 'স্থানীয় নেটওয়ার্ক';

  @override
  String get adminLocalNetworkAddresses => 'স্থানীয় নেটওয়ার্ক ঠিকানা';

  @override
  String get adminKnownProxies => 'পরিচিত প্রক্সি';

  @override
  String get adminRemoteIpFilter => 'রিমোট আইপি ফিল্টার';

  @override
  String get adminRemoteIpFilterEntries => 'দূরবর্তী আইপি ফিল্টার';

  @override
  String get adminCertificatePath => 'শংসাপত্রের পথ';

  @override
  String get whitelist => 'হোয়াইটলিস্ট';

  @override
  String get blacklist => 'কালো তালিকা';

  @override
  String get notSet => 'সেট করা হয়নি';

  @override
  String get adminMetadataSaved => 'মেটাডেটা সংরক্ষিত';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'মেটাডেটা লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'মেটাডেটা সংরক্ষণ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminRefreshMetadata => 'মেটাডেটা রিফ্রেশ করুন';

  @override
  String get recursive => 'পুনরাবৃত্তিমূলক';

  @override
  String get adminReplaceAllMetadata => 'সমস্ত মেটাডেটা প্রতিস্থাপন করুন';

  @override
  String get adminReplaceAllImages => 'সমস্ত ছবি প্রতিস্থাপন করুন';

  @override
  String get adminMetadataRefreshRequested =>
      'মেটাডেটা রিফ্রেশ অনুরোধ করা হয়েছে';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'মেটাডেটা রিফ্রেশ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminNoRemoteMatches => 'কোনো দূরবর্তী মিল খুঁজে পাওয়া যায়নি';

  @override
  String get adminRemoteResults => 'দূরবর্তী ফলাফল';

  @override
  String get adminRemoteMetadataApplied =>
      'দূরবর্তী মেটাডেটা প্রয়োগ করা হয়েছে';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'দূরবর্তী অনুসন্ধান ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminUpdateContentType => 'কন্টেন্ট টাইপ আপডেট করুন';

  @override
  String get adminContentType => 'বিষয়বস্তুর প্রকার';

  @override
  String get adminContentTypeUpdated => 'বিষয়বস্তুর প্রকার আপডেট করা হয়েছে';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'বিষয়বস্তুর প্রকার আপডেট করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'মেটাডেটা সম্পাদক লোড করতে ব্যর্থ হয়েছে';

  @override
  String get adminNoPeopleEntries => 'কোন মানুষ এন্ট্রি';

  @override
  String get adminNoExternalIds => 'কোন বহিরাগত আইডি উপলব্ধ';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType ছবি আপডেট করা হয়েছে';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'ছবি ডাউনলোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'অসমর্থিত চিত্র বিন্যাস';

  @override
  String get adminImageReadFailed => 'নির্বাচিত ছবি পড়তে ব্যর্থ হয়েছে';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType ছবি আপলোড করা হয়েছে';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'ছবি আপলোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType ছবি মুছুন';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType ছবি মুছে ফেলা হয়েছে';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'ছবি মুছে ফেলতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminAllProviders => 'সমস্ত প্রদানকারী';

  @override
  String get adminNoRemoteImages => 'কোন দূরবর্তী ছবি পাওয়া যায়নি';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'টিউনার আবিষ্কার ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminAddTuner => 'টিউনার যোগ করুন';

  @override
  String get adminEditTuner => 'টিউনার সম্পাদনা করুন';

  @override
  String get adminTunerTypeM3u => 'M3U টিউনার';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'ফাইল বা URL';

  @override
  String get adminTunerIpAddress => 'টিউনারের IP ঠিকানা';

  @override
  String get adminTunerFriendlyName => 'সহজবোধ্য নাম';

  @override
  String get adminTunerUserAgent => 'ইউজার এজেন্ট';

  @override
  String get adminTunerCount => 'একযোগে সংযোগের সীমা';

  @override
  String get adminTunerCountHelp =>
      'টিউনার একসঙ্গে সর্বাধিক যতগুলি স্ট্রিম অনুমোদন করে। সীমাহীন করতে 0 দিন।';

  @override
  String get adminTunerFallbackBitrate => 'ফলব্যাক সর্বোচ্চ স্ট্রিমিং বিটরেট';

  @override
  String get adminTunerImportFavoritesOnly =>
      'শুধু পছন্দের চ্যানেল ইমপোর্ট করুন';

  @override
  String get adminTunerAllowHwTranscoding =>
      'হার্ডওয়্যার ট্রান্সকোডিং অনুমোদন করুন';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 ট্রান্সকোডিং কনটেইনার অনুমোদন করুন';

  @override
  String get adminTunerAllowStreamSharing => 'স্ট্রিম শেয়ারিং অনুমোদন করুন';

  @override
  String get adminTunerEnableStreamLooping => 'স্ট্রিম লুপিং চালু করুন';

  @override
  String get adminTunerIgnoreDts => 'DTS উপেক্ষা করুন';

  @override
  String get adminTunerReadAtNativeFramerate => 'নেটিভ ফ্রেম রেটে ইনপুট পড়ুন';

  @override
  String get adminEditProvider => 'প্রোভাইডার সম্পাদনা করুন';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'ফাইল বা URL';

  @override
  String get adminXmltvMoviePrefix => 'সিনেমার প্রিফিক্স';

  @override
  String get adminXmltvMovieCategories => 'সিনেমার বিভাগ';

  @override
  String get adminXmltvCategoriesHelp =>
      'একাধিক বিভাগ ভার্টিক্যাল বার দিয়ে আলাদা করুন।';

  @override
  String get adminXmltvKidsCategories => 'শিশুদের বিভাগ';

  @override
  String get adminXmltvNewsCategories => 'সংবাদের বিভাগ';

  @override
  String get adminXmltvSportsCategories => 'খেলাধুলার বিভাগ';

  @override
  String get adminSdUsername => 'ব্যবহারকারীর নাম';

  @override
  String get adminSdPassword => 'পাসওয়ার্ড';

  @override
  String get adminSdCountry => 'দেশ';

  @override
  String get adminSdCountrySelect => 'একটি দেশ বেছে নিন';

  @override
  String get adminSdPostalCode => 'পোস্টাল কোড';

  @override
  String get adminSdGetListings => 'লিস্টিং আনুন';

  @override
  String get adminSdListings => 'লিস্টিং';

  @override
  String get adminEnableAllTuners => 'সব টিউনার চালু করুন';

  @override
  String get adminTunerType => 'টিউনার প্রকার';

  @override
  String get adminTunerAdded => 'টিউনার যোগ করা হয়েছে';

  @override
  String adminTunerAddFailed(String error) {
    return 'টিউনার যোগ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminAddGuideProvider => 'গাইড প্রদানকারী যোগ করুন';

  @override
  String get adminProviderType => 'প্রদানকারীর ধরন';

  @override
  String get adminProviderAdded => 'প্রদানকারী যোগ করা হয়েছে';

  @override
  String adminProviderAddFailed(String error) {
    return 'প্রদানকারী যোগ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'টিউনার সরাতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminTunerResetRequested => 'টিউনার রিসেট করার অনুরোধ করা হয়েছে';

  @override
  String adminTunerResetFailed(String error) {
    return 'টিউনার রিসেট করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'এই ধরনের টিউনার রিসেট করা যায় না।';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'প্রদানকারী সরাতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminRecordingSettings => 'রেকর্ডিং সেটিংস';

  @override
  String get adminPrePadding => 'প্রি-প্যাডিং (মিনিট)';

  @override
  String get adminPostPadding => 'পোস্ট-প্যাডিং (মিনিট)';

  @override
  String get adminRecordingPath => 'রেকর্ডিং পথ';

  @override
  String get adminSeriesRecordingPath => 'সিরিজ রেকর্ডিং পাথ';

  @override
  String get adminMovieRecordingPath => 'সিনেমা রেকর্ডিংয়ের পাথ';

  @override
  String get adminGuideDays => 'গাইড ডেটার দিন';

  @override
  String get adminGuideDaysAuto => 'স্বয়ংক্রিয়';

  @override
  String adminGuideDaysValue(int days) {
    return '$days দিন';
  }

  @override
  String get adminRecordingPostProcessor => 'পোস্ট-প্রসেসিং অ্যাপ্লিকেশনের পাথ';

  @override
  String get adminRecordingPostProcessorArgs => 'পোস্ট-প্রসেসরের আর্গুমেন্ট';

  @override
  String get adminSaveRecordingNfo => 'রেকর্ডিংয়ের NFO মেটাডেটা সংরক্ষণ করুন';

  @override
  String get adminSaveRecordingImages => 'রেকর্ডিংয়ের ছবি সংরক্ষণ করুন';

  @override
  String get adminLiveTvSectionTiming => 'সময়';

  @override
  String get adminLiveTvSectionPaths => 'রেকর্ডিংয়ের পাথ';

  @override
  String get adminLiveTvSectionPostProcessing => 'পোস্ট-প্রসেসিং';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'গাইড ডেটা: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'রেকর্ডিং সেটিংস সংরক্ষিত';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'সেটিংস সংরক্ষণ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminSetChannelMappings => 'চ্যানেল ম্যাপিং সেট করুন';

  @override
  String get adminMappingJson => 'JSON ম্যাপিং';

  @override
  String get adminMappingJsonHint => 'উদাহরণ: ম্যাপিং JSON পেলোড';

  @override
  String get adminChannelMappingsUpdated => 'চ্যানেল ম্যাপিং আপডেট করা হয়েছে';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'ম্যাপিং আপডেট করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'লাইভ টিভি প্রশাসন লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminTunerDevices => 'টিউনার ডিভাইস';

  @override
  String get adminNoTunerHosts => 'কোনো টিউনার হোস্ট কনফিগার করা নেই';

  @override
  String get adminGuideProviders => 'গাইড প্রদানকারী';

  @override
  String get adminRefreshGuideData => 'গাইড ডেটা রিফ্রেশ করুন';

  @override
  String get adminGuideRefreshStarted => 'গাইড ডেটা রিফ্রেশ শুরু হয়েছে';

  @override
  String get adminGuideRefreshUnavailable =>
      'এই সার্ভারে গাইড রিফ্রেশ টাস্কটি নেই।';

  @override
  String get adminAddProvider => 'প্রদানকারী যোগ করুন';

  @override
  String get adminNoListingProviders =>
      'কোনো তালিকা প্রদানকারী কনফিগার করা নেই';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'রেকর্ডিং পথ: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'সিরিজের পথ: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'প্রি-প্যাডিং: $minutes মিনিট';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'পোস্ট-প্যাডিং: $minutes মিনিট';
  }

  @override
  String get adminTunerDiscovery => 'টিউনার আবিষ্কার';

  @override
  String get adminChannelMappings => 'চ্যানেল ম্যাপিং';

  @override
  String get adminNoDiscoveredTuners => 'এখনও কোন আবিষ্কৃত টিউনার';

  @override
  String get adminSettingsSaved => 'সেটিংস সংরক্ষিত';

  @override
  String get adminBackupsNotAvailable =>
      'এই সার্ভার বিল্ডে ব্যাকআপ পাওয়া যায় না।';

  @override
  String get adminRestoreWarning1 =>
      'পুনরুদ্ধার করা সমস্ত বর্তমান সার্ভার ডেটা ব্যাকআপ ডেটা দিয়ে প্রতিস্থাপন করবে।';

  @override
  String get adminRestoreWarning2 =>
      'বর্তমান সার্ভার সেটিংস, ব্যবহারকারী এবং লাইব্রেরি ডেটা ওভাররাইট করা হবে।';

  @override
  String get adminRestoreWarning3 =>
      'পুনরুদ্ধারের পরে সার্ভার পুনরায় চালু হবে।';

  @override
  String adminRestoreConfirmMessage(String name) {
    return '$name এখন ব্যাকআপ পুনরুদ্ধার করবেন?';
  }

  @override
  String get adminRestoreRequested =>
      'পুনরুদ্ধারের অনুরোধ করা হয়েছে। সার্ভার রিস্টার্ট এই সেশন সংযোগ বিচ্ছিন্ন হতে পারে.';

  @override
  String get adminBackupsTitle => 'ব্যাকআপ';

  @override
  String get adminUnknownDate => 'অজানা তারিখ';

  @override
  String get adminUnnamedBackup => 'নামহীন ব্যাকআপ';

  @override
  String get adminLiveTvNotAvailable =>
      'এই সার্ভার বিল্ডে লাইভ টিভি প্রশাসন উপলব্ধ নয়।';

  @override
  String get adminLiveTvTitle => 'লাইভ টিভি প্রশাসন';

  @override
  String get adminApply => 'প্রয়োগ করুন';

  @override
  String get adminNotSet => 'সেট করা হয়নি';

  @override
  String get adminReset => 'রিসেট করুন';

  @override
  String get adminLogsTitle => 'সার্ভার লগ';

  @override
  String get adminLogsNewestFirst => 'নতুন প্রথম';

  @override
  String get adminLogsOldestFirst => 'প্রাচীনতম প্রথম';

  @override
  String get adminLogsJustNow => 'এইমাত্র';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes মিঃ আগে';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours ঘন্টা আগে';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days দিন আগে';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName লোড করতে ব্যর্থ হয়েছে';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count মিল';
  }

  @override
  String get adminLogViewerNoMatches => 'কোন মিল লাইন';

  @override
  String get adminMetadataEditorTitle => 'মেটাডেটা সম্পাদক';

  @override
  String get adminMetadataIdentify => 'শনাক্ত করুন';

  @override
  String get adminMetadataType => 'টাইপ';

  @override
  String get adminMetadataDetails => 'বিস্তারিত';

  @override
  String get adminMetadataExternalIds => 'বাহ্যিক আইডি';

  @override
  String get adminMetadataImages => 'ছবি';

  @override
  String get adminMetadataFieldTitle => 'শিরোনাম';

  @override
  String get adminMetadataFieldSortTitle => 'বাছাই শিরোনাম';

  @override
  String get adminMetadataFieldOriginalTitle => 'মূল শিরোনাম';

  @override
  String get adminMetadataFieldPremiereDate =>
      'প্রিমিয়ারের তারিখ (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'শেষ তারিখ (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'উৎপাদন বছর';

  @override
  String get adminMetadataFieldOfficialRating => 'অফিসিয়াল রেটিং';

  @override
  String get adminMetadataFieldCommunityRating => 'সম্প্রদায় রেটিং';

  @override
  String get adminMetadataFieldCriticRating => 'সমালোচক রেটিং';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'ট্যাগলাইন';

  @override
  String get adminMetadataFieldOverview => 'ওভারভিউ';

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
  String get adminMetadataGenres => 'জেনারস';

  @override
  String get adminMetadataTags => 'ট্যাগ';

  @override
  String get adminMetadataStudios => 'স্টুডিও';

  @override
  String get adminMetadataPeople => 'মানুষ';

  @override
  String get adminMetadataAddGenre => 'জেনার যোগ করুন';

  @override
  String get adminMetadataAddTag => 'ট্যাগ যোগ করুন';

  @override
  String get adminMetadataAddStudio => 'স্টুডিও যোগ করুন';

  @override
  String get adminMetadataAddPerson => 'ব্যক্তি যোগ করুন';

  @override
  String get adminMetadataEditPerson => 'ব্যক্তি সম্পাদনা করুন';

  @override
  String get adminMetadataRole => 'ভূমিকা';

  @override
  String get adminMetadataImagePrimary => 'প্রাথমিক';

  @override
  String get adminMetadataImageBackdrop => 'ব্যাকড্রপ';

  @override
  String get adminMetadataImageLogo => 'লোগো';

  @override
  String get adminMetadataImageBanner => 'ব্যানার';

  @override
  String get adminMetadataImageThumb => 'থাম্ব';

  @override
  String get adminMetadataRecursive => 'পুনরাবৃত্তিমূলক';

  @override
  String get adminMetadataProvider => 'প্রদানকারী';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType ছবি আপডেট করা হয়েছে';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType ছবি আপলোড করা হয়েছে';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType ছবি মুছে ফেলা হয়েছে';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'ছবি ডাউনলোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'নির্বাচিত ছবি পড়তে ব্যর্থ হয়েছে';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'ছবি আপলোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType ছবি মুছুন';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'এটি আইটেম থেকে বর্তমান চিত্রটি সরিয়ে দেয়।';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'ছবি মুছে ফেলতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType ছবি বেছে নিন';
  }

  @override
  String get adminMetadataUpload => 'আপলোড করুন';

  @override
  String get adminMetadataUpdate => 'আপডেট';

  @override
  String get adminMetadataRemoteImage => 'দূরবর্তী ছবি';

  @override
  String get adminPluginsInstalled => 'ইনস্টল করা হয়েছে';

  @override
  String get adminPluginsCatalog => 'ক্যাটালগ';

  @override
  String get adminPluginsActive => 'সক্রিয়';

  @override
  String get adminPluginsRestart => 'রিস্টার্ট করুন';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'কোনো প্লাগইন আপনার অনুসন্ধানের সাথে মেলে না';

  @override
  String get adminPluginsNoneInstalled => 'কোন প্লাগইন ইনস্টল করা নেই';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'আপডেট উপলব্ধ: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'আপডেট উপলব্ধ';

  @override
  String get adminPluginsPendingRemoval => 'পুনঃসূচনা করার পরে অপসারণ মুলতুবি';

  @override
  String get adminPluginsChangesPending => 'পরিবর্তন মুলতুবি পুনঃসূচনা';

  @override
  String get adminPluginsEnable => 'সক্ষম করুন';

  @override
  String get adminPluginsDisable => 'নিষ্ক্রিয় করুন';

  @override
  String get adminPluginsInstallUpdate => 'আপডেট ইনস্টল করুন';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'আপডেট ইনস্টল করুন (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'কোনো প্যাকেজ আপনার অনুসন্ধানের সাথে মেলে না';

  @override
  String get adminPluginsCatalogEmpty => 'কোন প্যাকেজ উপলব্ধ';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" ইনস্টল করা হচ্ছে...';
  }

  @override
  String get adminPluginDetailExperimental => 'পরীক্ষামূলক ইন্টিগ্রেশন';

  @override
  String get adminPluginDetailExperimentalContent =>
      'প্লাগইন সেটিংস ইন্টিগ্রেশন এখনও পরীক্ষামূলক। কিছু ক্ষেত্র বা লেআউট এখনও সঠিকভাবে রেন্ডার নাও হতে পারে।';

  @override
  String get adminPluginDetailToggle404 =>
      'প্লাগইন টগল করতে ব্যর্থ হয়েছে৷ সার্ভার এই প্লাগইন সংস্করণ খুঁজে পায়নি. রিফ্রেশ প্লাগইন চেষ্টা করুন, তারপর আবার চেষ্টা করুন.';

  @override
  String get adminPluginDetailToggleDioError =>
      'প্লাগইন টগল করতে ব্যর্থ হয়েছে৷ বিস্তারিত জানার জন্য সার্ভার লগ চেক করুন.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name সেটিংস';
  }

  @override
  String get adminPluginDetailDetails => 'বিস্তারিত';

  @override
  String get adminPluginDetailDeveloper => 'বিকাশকারী';

  @override
  String get adminPluginDetailRepository => 'ভান্ডার';

  @override
  String get adminPluginDetailBundled => 'বান্ডিল';

  @override
  String get adminPluginDetailEnablePlugin => 'প্লাগইন সক্ষম করুন';

  @override
  String get adminPluginDetailRestartRequired =>
      'পরিবর্তনগুলি কার্যকর করার জন্য একটি সার্ভার পুনরায় চালু করতে হবে৷';

  @override
  String get adminPluginDetailRemovalPending =>
      'সার্ভার পুনরায় চালু করার পরে এই প্লাগইনটি সরানো হবে।';

  @override
  String get adminPluginDetailMalfunctioned =>
      'এই প্লাগইনটি ত্রুটিপূর্ণ হয়েছে এবং সঠিকভাবে কাজ নাও করতে পারে।';

  @override
  String get adminPluginDetailNotSupported =>
      'এই প্লাগইন বর্তমান সার্ভার সংস্করণ দ্বারা সমর্থিত নয়.';

  @override
  String get adminPluginDetailSuperseded =>
      'এই প্লাগইনটি একটি নতুন সংস্করণ দ্বারা বাতিল করা হয়েছে৷';

  @override
  String adminReposLoadFailed(String error) {
    return 'সংগ্রহস্থল লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminReposRemoveTitle => 'সংগ্রহস্থল সরান';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'আপনি কি \"$name\" সরানোর বিষয়ে নিশ্চিত?';
  }

  @override
  String get adminReposRemove => 'সরান';

  @override
  String adminReposSaveFailed(String error) {
    return 'সংগ্রহস্থল সংরক্ষণ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminReposEmpty => 'কোন সংগ্রহস্থল কনফিগার করা নেই';

  @override
  String get adminReposEmptySubtitle =>
      'উপলব্ধ প্লাগইন ব্রাউজ করতে একটি সংগ্রহস্থল যোগ করুন';

  @override
  String get adminReposUnnamed => '(নামহীন)';

  @override
  String get adminReposEditTitle => 'সংগ্রহস্থল সম্পাদনা করুন';

  @override
  String get adminReposAddTitle => 'সংগ্রহস্থল যোগ করুন';

  @override
  String get adminReposUrl => 'সংগ্রহস্থল URL';

  @override
  String get adminReposNameHint => 'যেমন Jellyfin স্থিতিশীল';

  @override
  String get adminPluginSettingsInvalidUrl => 'অবৈধ URL';

  @override
  String get adminGeneralSettingsTitle => 'সাধারণ সেটিংস';

  @override
  String get adminGeneralMetadataLanguage => 'পছন্দের মেটাডেটা ভাষা';

  @override
  String get adminGeneralMetadataLanguageHint => 'যেমন en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'পছন্দের মেটাডেটা দেশ';

  @override
  String get adminGeneralMetadataCountryHint => 'যেমন US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'লাইব্রেরি স্ক্যান কনকারেন্সি';

  @override
  String get adminGeneralImageEncodingLimit => 'সমান্তরাল ছবি এনকোডিং সীমা';

  @override
  String get adminUnknownError => 'অজানা ত্রুটি';

  @override
  String get adminBrowse => 'ব্রাউজ করুন';

  @override
  String get adminCloseBrowser => 'ব্রাউজার বন্ধ করুন';

  @override
  String get adminNetworkingTitle => 'নেটওয়ার্কিং';

  @override
  String get adminNetworkingRestartWarning =>
      'নেটওয়ার্কিং সেটিংসে পরিবর্তনের জন্য সার্ভার পুনরায় চালু করার প্রয়োজন হতে পারে।';

  @override
  String get adminNetworkingRemoteAccess => 'দূরবর্তী অ্যাক্সেস সক্ষম করুন';

  @override
  String get adminNetworkingPorts => 'বন্দর';

  @override
  String get adminNetworkingHttpPort => 'HTTP পোর্ট';

  @override
  String get adminNetworkingHttpsPort => 'HTTPS পোর্ট';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS সক্ষম করুন';

  @override
  String get adminNetworkingLocalNetwork => 'স্থানীয় নেটওয়ার্ক';

  @override
  String get adminNetworkingLocalAddresses => 'স্থানীয় নেটওয়ার্ক ঠিকানা';

  @override
  String get adminNetworkingAddressHint => 'যেমন 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'পরিচিত প্রক্সি';

  @override
  String get adminNetworkingProxyHint => 'যেমন 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'হোয়াইটলিস্ট';

  @override
  String get adminNetworkingBlacklist => 'কালো তালিকা';

  @override
  String get adminNetworkingAddEntry => 'এন্ট্রি যোগ করুন';

  @override
  String get adminBrandingTitle => 'ব্র্যান্ডিং';

  @override
  String get adminBrandingLoginDisclaimer => 'লগইন দাবিত্যাগ';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'লগইন ফর্মের নিচে এইচটিএমএল প্রদর্শিত হবে';

  @override
  String get adminBrandingCustomCss => 'কাস্টম সিএসএস';

  @override
  String get adminBrandingCustomCssHint =>
      'কাস্টম CSS ওয়েব ইন্টারফেসে প্রয়োগ করা হয়েছে';

  @override
  String get adminBrandingEnableSplash => 'স্প্ল্যাশ স্ক্রিন সক্ষম করুন';

  @override
  String get adminBrandingSplashUpload => 'ছবি আপলোড করুন';

  @override
  String get adminBrandingSplashUploaded => 'স্প্ল্যাশস্ক্রিন আপডেট হয়েছে';

  @override
  String get adminBrandingSplashUploadFailed =>
      'স্প্ল্যাশস্ক্রিন আপলোড করা যায়নি';

  @override
  String get adminBrandingSplashDeleted => 'স্প্ল্যাশস্ক্রিন সরানো হয়েছে';

  @override
  String get adminBrandingNoSplash => 'কোনও কাস্টম স্প্ল্যাশস্ক্রিন নেই';

  @override
  String get adminPlaybackHwAccel => 'হার্ডওয়্যার ত্বরণ';

  @override
  String get adminPlaybackHwAccelLabel => 'হার্ডওয়্যার ত্বরণ';

  @override
  String get adminPlaybackEnableHwEncoding => 'হার্ডওয়্যার এনকোডিং সক্ষম করুন';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'এর জন্য হার্ডওয়্যার ডিকোডিং সক্ষম করুন:';

  @override
  String get adminPlaybackQsvDevice => 'QSV ডিভাইস';

  @override
  String get adminPlaybackEnhancedNvdec => 'উন্নত NVDEC ডিকোডার চালু করুন';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'সিস্টেমের নেটিভ হার্ডওয়্যার ডিকোডার অগ্রাধিকার দিন';

  @override
  String get adminPlaybackColorDepth => 'হার্ডওয়্যার ডিকোডিংয়ের কালার ডেপথ';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-বিট HEVC ডিকোডিং';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-বিট VP9 ডিকোডিং';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'HEVC RExt 8/10-বিট ডিকোডিং';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-বিট ডিকোডিং';

  @override
  String get adminPlaybackHwEncodingSection => 'হার্ডওয়্যার এনকোডিং';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC এনকোডিং অনুমোদন করুন';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 এনকোডিং অনুমোদন করুন';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel লো-পাওয়ার H.264 এনকোডার চালু করুন';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel লো-পাওয়ার HEVC এনকোডার চালু করুন';

  @override
  String get adminPlaybackToneMapping => 'টোন ম্যাপিং';

  @override
  String get adminPlaybackEnableTonemapping => 'টোন ম্যাপিং চালু করুন';

  @override
  String get adminPlaybackEnableVppTonemapping => 'VPP টোন ম্যাপিং চালু করুন';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox টোন ম্যাপিং চালু করুন';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'টোন ম্যাপিং অ্যালগরিদম';

  @override
  String get adminPlaybackTonemappingMode => 'টোন ম্যাপিং মোড';

  @override
  String get adminPlaybackTonemappingRange => 'টোন ম্যাপিং রেঞ্জ';

  @override
  String get adminPlaybackTonemappingDesat => 'টোন ম্যাপিং ডিস্যাচুরেশন';

  @override
  String get adminPlaybackTonemappingPeak => 'টোন ম্যাপিং পিক';

  @override
  String get adminPlaybackTonemappingParam => 'টোন ম্যাপিং প্যারামিটার';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP টোন ম্যাপিং উজ্জ্বলতা';

  @override
  String get adminPlaybackVppTonemappingContrast => 'VPP টোন ম্যাপিং কনট্রাস্ট';

  @override
  String get adminPlaybackPresetsQuality => 'প্রিসেট ও মান';

  @override
  String get adminPlaybackEncoderPreset => 'এনকোডার প্রিসেট';

  @override
  String get adminPlaybackH264Crf => 'H.264 এনকোডিং CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) এনকোডিং CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'ডিইন্টারলেস পদ্ধতি';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'ডিইন্টারলেস করার সময় ফ্রেম রেট দ্বিগুণ করুন';

  @override
  String get adminPlaybackAudioSection => 'অডিও';

  @override
  String get adminPlaybackEnableAudioVbr => 'অডিও VBR এনকোডিং চালু করুন';

  @override
  String get adminPlaybackDownmixBoost => 'অডিও ডাউনমিক্স বুস্ট';

  @override
  String get adminPlaybackDownmixAlgorithm => 'স্টেরিও ডাউনমিক্স অ্যালগরিদম';

  @override
  String get adminPlaybackMaxMuxingQueue => 'সর্বোচ্চ মাক্সিং কিউ সাইজ';

  @override
  String get adminPlaybackAutoOption => 'স্বয়ংক্রিয়';

  @override
  String get adminPlaybackEncoding => 'এনকোডিং';

  @override
  String get adminPlaybackEncodingThreads => 'থ্রেড এনকোডিং';

  @override
  String get adminPlaybackFallbackFont => 'ফলব্যাক ফন্ট সক্রিয় করুন';

  @override
  String get adminPlaybackFallbackFontPath => 'ফলব্যাক ফন্ট পাথ';

  @override
  String get adminPlaybackStreaming => 'স্ট্রিমিং';

  @override
  String get adminResumeVideo => 'ভিডিও';

  @override
  String get adminResumeAudiobooks => 'অডিওবুক';

  @override
  String get adminResumeMinAudiobookPct => 'ন্যূনতম অডিওবুক সারসংকলন শতাংশ';

  @override
  String get adminResumeMaxAudiobookPct => 'সর্বাধিক অডিওবুক সারসংকলন শতাংশ';

  @override
  String get adminStreamingBitrateLimit =>
      'দূরবর্তী ক্লায়েন্ট বিটরেট সীমা (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'সীমাহীনের জন্য খালি বা 0 ছেড়ে দিন';

  @override
  String get adminTrickplayHwAccel => 'হার্ডওয়্যার ত্বরণ সক্ষম করুন';

  @override
  String get adminTrickplayHwEncoding => 'হার্ডওয়্যার এনকোডিং সক্ষম করুন';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'কী ফ্রেম শুধুমাত্র নিষ্কাশন সক্ষম করুন';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'দ্রুত কিন্তু কম নির্ভুলতা';

  @override
  String get adminTrickplayNonBlocking => 'নন-ব্লকিং';

  @override
  String get adminTrickplayBlocking => 'ব্লকিং';

  @override
  String get adminTrickplayPriorityHigh => 'উচ্চ';

  @override
  String get adminTrickplayPriorityAboveNormal => 'স্বাভাবিকের উপরে';

  @override
  String get adminTrickplayPriorityNormal => 'স্বাভাবিক';

  @override
  String get adminTrickplayPriorityBelowNormal => 'স্বাভাবিকের নিচে';

  @override
  String get adminTrickplayPriorityIdle => 'নিষ্ক্রিয়';

  @override
  String get adminTrickplayImageSettings => 'ইমেজ সেটিংস';

  @override
  String get adminTrickplayInterval => 'ব্যবধান (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'কত ঘন ঘন ফ্রেম ক্যাপচার';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'কমা দ্বারা পৃথক করা পিক্সেল প্রস্থ (যেমন 320)';

  @override
  String get adminTrickplayQuality => 'গুণমান';

  @override
  String get adminTrickplayQScale => 'গুণমানের স্কেল';

  @override
  String get adminTrickplayQScaleSubtitle => 'নিম্ন মান = ভাল মানের, বড় ফাইল';

  @override
  String get adminTrickplayJpegQuality => 'JPEG গুণমান';

  @override
  String get adminTrickplayProcessing => 'প্রক্রিয়াকরণ';

  @override
  String get adminTasksEmpty => 'কোনো নির্ধারিত কাজ পাওয়া যায়নি';

  @override
  String get adminTasksNoFilterMatch =>
      'বর্তমান ফিল্টারের সাথে কোনো কাজ মেলে না';

  @override
  String get adminTaskCancelling => 'বাতিল হচ্ছে...';

  @override
  String get adminTaskRunning => 'চলছে...';

  @override
  String get adminTaskNeverRun => 'কখনো দৌড়াবেন না';

  @override
  String get adminTaskStop => 'থামান';

  @override
  String get adminRunningTasks => 'চলমান টাস্ক';

  @override
  String get adminTaskRun => 'চালান';

  @override
  String get adminTaskDetailLastExecution => 'শেষ মৃত্যুদন্ড';

  @override
  String get adminTaskDetailStarted => 'শুরু হয়েছে';

  @override
  String get adminTaskDetailEnded => 'শেষ হয়েছে';

  @override
  String get adminTaskDetailDuration => 'সময়কাল';

  @override
  String get adminTaskDetailErrorLabel => 'ত্রুটি:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'প্রতিদিন $time এ';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'প্রতি $day $time এ';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'প্রতি $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'অ্যাপ্লিকেশন স্টার্টআপে';

  @override
  String get adminTaskTriggerTypeDaily => 'দৈনিক';

  @override
  String get adminTaskTriggerTypeWeekly => 'সাপ্তাহিক';

  @override
  String get adminTaskTriggerTypeInterval => 'একটি বিরতিতে';

  @override
  String get adminTaskTriggerIntervalLabel => 'ব্যবধান';

  @override
  String get adminTaskTriggerEveryHour => 'প্রতি ঘণ্টায়';

  @override
  String get adminTaskTriggerEvery6Hours => 'প্রতি 6 ঘন্টা';

  @override
  String get adminTaskTriggerEvery12Hours => 'প্রতি 12 ঘন্টা';

  @override
  String get adminTaskTriggerEvery24Hours => 'প্রতি 24 ঘন্টা';

  @override
  String get adminTaskTriggerEvery2Days => 'প্রতি 2 দিন পর পর';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ঘণ্টা',
      one: '১ ঘণ্টা',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'সময়';

  @override
  String get adminTaskTriggerNoLimit => 'কোন সীমা নেই';

  @override
  String get adminActivityJustNow => 'এইমাত্র';

  @override
  String get adminActivityLastHour => 'শেষ ঘন্টা';

  @override
  String get adminActivityToday => 'আজ';

  @override
  String get adminActivityYesterday => 'গতকাল';

  @override
  String get adminActivityOlder => 'বয়স্ক';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days দিন আগে';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours ঘন্টা আগে';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes মিঃ আগে';
  }

  @override
  String get adminActivityNow => 'এখন';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutesমি';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hoursঘ';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$daysদি';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'সিক প্রিভিউ থাম্বনেইলের জন্য Trickplay ছবি তৈরি কনফিগার করুন।';

  @override
  String get adminNetworkingPublicHttpsPort => 'পাবলিক HTTPS পোর্ট';

  @override
  String get adminNetworkingBaseUrl => 'বেস URL';

  @override
  String get adminNetworkingBaseUrlHint => 'যেমন /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'পাবলিক HTTP পোর্ট';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS আবশ্যক করুন';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'সব রিমোট রিকোয়েস্ট HTTPS-এ পাঠান। সার্ভারে বৈধ সার্টিফিকেট না থাকলে এটি কার্যকর হবে না।';

  @override
  String get adminNetworkingCertPassword => 'সার্টিফিকেটের পাসওয়ার্ড';

  @override
  String get adminNetworkingIpSettings => 'IP সেটিংস';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 চালু করুন';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 চালু করুন';

  @override
  String get adminNetworkingAutoDiscovery =>
      'স্বয়ংক্রিয় পোর্ট ম্যাপিং চালু করুন';

  @override
  String get adminNetworkingLocalSubnets => 'LAN নেটওয়ার্ক';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'কমা বা লাইন দিয়ে আলাদা করা IP ঠিকানা বা CIDR সাবনেটের তালিকা, যেগুলিকে লোকাল নেটওয়ার্কের অংশ হিসেবে গণ্য করা হবে।';

  @override
  String get adminNetworkingPublishedUris => 'প্রকাশিত সার্ভার URI';

  @override
  String get adminNetworkingPublishedUriHint =>
      'একটি সাবনেট বা ঠিকানাকে প্রকাশিত URL-এ ম্যাপ করুন, যেমন all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'শংসাপত্রের পথ';

  @override
  String get adminNetworkingRemoteIpFilter => 'রিমোট আইপি ফিল্টার';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'দূরবর্তী আইপি ফিল্টার';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API ডিভাইস';

  @override
  String get adminPlaybackAutomatic => '0 = স্বয়ংক্রিয়';

  @override
  String get adminPlaybackTranscodeTempPath => 'টেম্প পাথ ট্রান্সকোডিং';

  @override
  String get adminPlaybackSegmentDeletion => 'সেগমেন্ট মুছে ফেলার অনুমতি দিন';

  @override
  String get adminPlaybackSegmentKeep => 'সেগমেন্ট রাখা (সেকেন্ড)';

  @override
  String get adminPlaybackThrottleBuffering => 'থ্রটল বাফারিং';

  @override
  String get adminPlaybackThrottleDelay => 'থ্রটল বিলম্ব (সেকেন্ড)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'চলার সময় সাবটাইটেল এক্সট্র্যাকশন অনুমোদন করুন';

  @override
  String get adminResumeMinPct => 'ন্যূনতম জীবনবৃত্তান্ত শতাংশ';

  @override
  String get adminResumeMinPctSubtitle =>
      'বিষয়বস্তু অগ্রগতি সংরক্ষণ করতে এই শতাংশ অতিক্রম করা আবশ্যক';

  @override
  String get adminResumeMaxPct => 'সর্বোচ্চ জীবনবৃত্তান্ত শতাংশ';

  @override
  String get adminResumeMaxPctSubtitle =>
      'এই শতাংশের পরে বিষয়বস্তু সম্পূর্ণরূপে বাজানো বলে মনে করা হয়';

  @override
  String get adminResumeMinDuration =>
      'ন্যূনতম জীবনবৃত্তান্তের সময়কাল (সেকেন্ড)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'এর চেয়ে ছোট আইটেমগুলি পুনরায় শুরু করা যায় না';

  @override
  String get adminTrickplayScanBehavior => 'স্ক্যান আচরণ';

  @override
  String get adminTrickplayProcessPriority => 'প্রক্রিয়া অগ্রাধিকার';

  @override
  String get adminTrickplayTileWidth => 'টালি প্রস্থ';

  @override
  String get adminTrickplayTileHeight => 'টালি উচ্চতা';

  @override
  String get adminTrickplayProcessThreads => 'প্রক্রিয়া থ্রেড';

  @override
  String get adminTrickplayWidthResolutions => 'প্রস্থ রেজল্যুশন';

  @override
  String get adminMetadataDefault => 'ডিফল্ট';

  @override
  String get adminMetadataContentTypeUpdated =>
      'বিষয়বস্তুর প্রকার আপডেট করা হয়েছে';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'বিষয়বস্তুর প্রকার আপডেট করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'ধীর প্রতিক্রিয়া থ্রেশহোল্ড (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'ধীর রেসপন্সের সতর্কতা চালু করুন';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect চালু করুন';

  @override
  String get adminGeneralSectionServer => 'সার্ভার';

  @override
  String get adminGeneralSectionMetadata => 'মেটাডেটা';

  @override
  String get adminGeneralSectionPaths => 'পাথ';

  @override
  String get adminGeneralSectionPerformance => 'পারফরম্যান্স';

  @override
  String get adminGeneralCachePath => 'ক্যাশে পথ';

  @override
  String get adminGeneralMetadataPath => 'মেটাডেটা পথ';

  @override
  String get adminGeneralServerName => 'সার্ভারের নাম';

  @override
  String get adminGeneralDisplayLanguage => 'পছন্দের প্রদর্শন ভাষা';

  @override
  String get adminSettingsLoadFailed => 'সেটিংস লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminDiscover => 'আবিষ্কার করুন';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'ম্যাপিং আপডেট করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'সময়সীমা: $duration';
  }

  @override
  String get folders => 'ফোল্ডার';

  @override
  String get libraries => 'লাইব্রেরি';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay নিষ্ক্রিয়';

  @override
  String get syncPlayDisabledMessage =>
      'সিঙ্ক্রোনাইজ প্লেব্যাক ব্যবহার করতে সেটিংসে SyncPlay সক্ষম করুন৷';

  @override
  String get syncPlayServerUnsupportedTitle => 'সার্ভার অসমর্থিত';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay একটি Jellyfin সার্ভার প্রয়োজন৷ বর্তমান সার্ভার এটি সমর্থন করে না।';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay গ্রুপ';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay গ্রুপ';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# জন অংশগ্রহণকারী',
      one: '# জন অংশগ্রহণকারী',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'অপেক্ষা উপেক্ষা করুন';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'এই ডিভাইসটি বাফার করার সময় গ্রুপটিকে ধরে রাখবেন না';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'ধীরগতির সদস্যদের জন্য অপেক্ষা না করে স্থানীয়ভাবে চালিয়ে যান';

  @override
  String get syncPlayRepeat => 'পুনরাবৃত্তি করুন';

  @override
  String get syncPlayRepeatOne => 'এক';

  @override
  String get syncPlayShuffleModeShuffled => 'এলোমেলো';

  @override
  String get syncPlayShuffleModeSorted => 'সাজানো';

  @override
  String get syncPlaySyncCurrentQueue => 'বর্তমান প্লেব্যাক সারি সিঙ্ক করুন';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'স্থানীয়ভাবে যা চলছে তা দিয়ে গোষ্ঠী সারি প্রতিস্থাপন করুন';

  @override
  String get syncPlayLeaveGroup => 'গ্রুপ ত্যাগ করুন';

  @override
  String get syncPlayGroupQueue => 'গ্রুপ সারি';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'আইটেম $index';
  }

  @override
  String get syncPlayPlayNow => 'এখন খেলা';

  @override
  String get syncPlayCreateNewGroup => 'একটি নতুন গ্রুপ তৈরি করুন';

  @override
  String get syncPlayGroupName => 'গ্রুপের নাম';

  @override
  String get syncPlayDefaultGroupName => 'আমার SyncPlay গ্রুপ';

  @override
  String get syncPlayCreateGroup => 'গ্রুপ তৈরি করুন';

  @override
  String get syncPlayAvailableGroups => 'উপলব্ধ গ্রুপ';

  @override
  String get syncPlayNoGroupsAvailable => 'কোন গ্রুপ উপলব্ধ নেই';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay গ্রুপে যোগ দেবেন?';

  @override
  String get syncPlayJoinGroupWarning =>
      'একটি SyncPlay গোষ্ঠীতে যোগদান আপনার বর্তমান প্লেব্যাক সারি প্রতিস্থাপন করতে পারে৷ চালিয়ে যান?';

  @override
  String get syncPlayJoin => 'যোগদান করুন';

  @override
  String get syncPlayStateIdle => 'নিষ্ক্রিয়';

  @override
  String get syncPlayStateWaiting => 'অপেক্ষা করছে';

  @override
  String get syncPlayStatePaused => 'বিরতি দেওয়া হয়েছে';

  @override
  String get syncPlayStatePlaying => 'বাজানো';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName SyncPlay গ্রুপে যোগ দিয়েছেন';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName বাম SyncPlay গ্রুপ';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay অ্যাক্সেস অস্বীকৃত';

  @override
  String get syncPlayAccessDeniedMessage =>
      'এই SyncPlay গ্রুপে আপনার এক বা একাধিক আইটেমের অ্যাক্সেস নেই। গ্রুপের মালিককে লাইব্রেরির অনুমতি যাচাই করতে বলুন বা একটি ভিন্ন সারি বেছে নিতে বলুন।';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return '$groupName এ প্লেব্যাক সিঙ্ক করা হচ্ছে';
  }

  @override
  String get voiceSearchUnavailable => 'ভয়েস অনুসন্ধান অনুপলব্ধ.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'এই ভিডিওটি শুরু হয়নি';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'এই Dolby Vision ভিডিওটি এই ডিভাইসে শুরু হয়নি। এই ডিভাইসের জন্য তৈরি সংস্করণ দিয়ে আবার চেষ্টা করবেন?';

  @override
  String get retryWithTranscode => 'সামঞ্জস্যপূর্ণ সংস্করণ চালান';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision সমর্থিত নয়';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'এই ডিভাইসটি Dolby Vision সরাসরি দেখাতে পারে না। এর বদলে HDR10-এ চালান, অথবা এই ডিভাইসের জন্য তৈরি সংস্করণ চালান।';

  @override
  String get rememberMyChoice => 'আমার পছন্দ মনে রাখবেন';

  @override
  String get playHdr10Fallback => 'HDR10 ফলব্যাক চালান';

  @override
  String get requestTranscode => 'সামঞ্জস্যপূর্ণ সংস্করণ চালান';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# টি সারি পাওয়া গেছে',
      one: '# টি সারি পাওয়া গেছে',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'সব দেখুন';

  @override
  String get noItems => 'কোনো আইটেম নেই';

  @override
  String get switchUser => 'ব্যবহারকারী পরিবর্তন করুন';

  @override
  String get remoteControl => 'রিমোট কন্ট্রোল';

  @override
  String get mediaBarLoading => 'মিডিয়া বার লোড হচ্ছে...';

  @override
  String get mediaBarError => 'মিডিয়া বার লোড হতে ব্যর্থ হয়েছে';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'ইন্টারনেটের সাথে সংযুক্ত, কিন্তু বর্তমান সার্ভারটি অনুপলব্ধ৷';

  @override
  String get offlineNoInternet =>
      'আপনি অফলাইনে আছেন। শুধুমাত্র ডাউনলোড করা সামগ্রী উপলব্ধ।';

  @override
  String get offlineFileNotAvailable => 'ফাইল উপলব্ধ নেই';

  @override
  String get offlineSwitchServer => 'সার্ভার স্যুইচ করুন';

  @override
  String get offlineSavedMedia => 'সংরক্ষিত মিডিয়া';

  @override
  String get offlineBannerTitle => 'আপনি অফলাইনে আছেন';

  @override
  String get offlineBannerSubtitle => 'আপনার ডাউনলোড দেখানো হচ্ছে';

  @override
  String get offlineBannerAction => 'ডাউনলোড';

  @override
  String get serverUnreachableBannerTitle => 'আপনার সার্ভারে পৌঁছানো যাচ্ছে না';

  @override
  String get serverUnreachableBannerSubtitle =>
      'সার্ভার ফিরে না আসা পর্যন্ত ডাউনলোড থেকে চালানো হচ্ছে';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'রিমোট প্লেব্যাক';

  @override
  String castControlFailed(String error) {
    return 'কাস্ট নিয়ন্ত্রণ ব্যর্থ হয়েছে: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind নিয়ন্ত্রণ';
  }

  @override
  String get castDeviceVolume => 'ডিভাইসের ভলিউম';

  @override
  String get castVolumeUnavailable => 'অনুপলব্ধ';

  @override
  String castStopKind(String kind) {
    return 'থামুন $kind';
  }

  @override
  String get audioLabel => 'অডিও';

  @override
  String get subtitlesLabel => 'সাবটাইটেল';

  @override
  String get pinConfirmTitle => 'পিন নিশ্চিত করুন';

  @override
  String get pinSetTitle => 'পিন সেট করুন';

  @override
  String get pinEnterTitle => 'পিন লিখুন';

  @override
  String get pinReenterToConfirm => 'নিশ্চিত করতে আপনার পিন পুনরায় লিখুন';

  @override
  String pinEnterNDigit(int length) {
    return 'একটি $length-সংখ্যার পিন লিখুন';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'আপনার $length-সংখ্যার পিন লিখুন';
  }

  @override
  String get pinIncorrect => 'ভুল পিন';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'পিন মেলে না';

  @override
  String get pinForgot => 'পিন ভুলে গেছেন?';

  @override
  String get pinClear => 'সাফ করুন';

  @override
  String get pinBackspace => 'ব্যাকস্পেস';

  @override
  String get quickConnectAuthorized => 'Quick Connect অনুরোধ অনুমোদিত হয়েছে।';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect কোডটি ভুল বা মেয়াদোত্তীর্ণ।';

  @override
  String get quickConnectNotSupported =>
      'এই সার্ভারে Quick Connect সমর্থিত নয়।';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect কোড অনুমোদন করা যায়নি।';

  @override
  String get quickConnectDisabled => 'এই সার্ভারে Quick Connect বন্ধ আছে।';

  @override
  String get quickConnectForbidden =>
      'আপনার অ্যাকাউন্ট এই Quick Connect অনুরোধ অনুমোদন করতে পারবে না।';

  @override
  String get quickConnectNotFound =>
      'Quick Connect কোড পাওয়া যায়নি। নতুন একটি কোড দিয়ে চেষ্টা করুন।';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect ব্যর্থ হয়েছে: $message';
  }

  @override
  String get quickConnectEnterCode => 'কোড লিখুন';

  @override
  String get quickConnectAuthorize => 'অনুমোদন করুন';

  @override
  String remoteCommandFailed(String error) {
    return 'কমান্ড ব্যর্থ হয়েছে: $error';
  }

  @override
  String get remoteControlTitle => 'রিমোট কন্ট্রোল';

  @override
  String get remoteFailedToLoadSessions => 'সেশনগুলি লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get remoteNoSessions => 'কোনো নিয়ন্ত্রণযোগ্য সেশন নেই';

  @override
  String get remoteStartPlayback => 'অন্য ডিভাইসে প্লেব্যাক শুরু করুন';

  @override
  String get unknownUser => 'অজানা';

  @override
  String get unknownItem => 'অজানা';

  @override
  String get remoteNothingPlaying => 'এই সেশনে কিছুই চলছে না';

  @override
  String get castingStarted => 'নির্বাচিত ডিভাইসে কাস্টিং শুরু হয়েছে৷';

  @override
  String castingFailed(String error) {
    return 'কাস্টিং শুরু করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices => 'কোন দূরবর্তী প্লেব্যাক ডিভাইস উপলব্ধ.';

  @override
  String get noRemoteDevicesIos =>
      'কোন দূরবর্তী প্লেব্যাক ডিভাইস উপলব্ধ.\n\niOS-এ, AirPlay লক্ষ্যগুলি সিমুলেটরে অনুপলব্ধ হতে পারে৷';

  @override
  String get trackActionPlayNext => 'পরবর্তী খেলুন';

  @override
  String get trackActionAddToQueue => 'সারিতে যোগ করুন';

  @override
  String get trackActionAddToPlaylist => 'প্লেলিস্টে যোগ করুন';

  @override
  String get trackActionCancelDownload => 'ডাউনলোড বাতিল করুন';

  @override
  String get trackActionDeleteFromPlaylist => 'প্লেলিস্ট থেকে মুছুন';

  @override
  String get trackActionMoveUp => 'উপরে সরান';

  @override
  String get trackActionMoveDown => 'নিচে সরান';

  @override
  String get trackActionRemoveFromFavorites => 'প্রিয় থেকে সরান';

  @override
  String get trackActionAddToFavorites => 'ফেভারিটে যোগ করুন';

  @override
  String get trackActionGoToAlbum => 'অ্যালবামে যান';

  @override
  String get trackActionGoToArtist => 'শিল্পীর কাছে যান';

  @override
  String trackActionDownloading(String name) {
    return 'ডাউনলোড হচ্ছে $name...';
  }

  @override
  String get trackActionDeletedFile => 'ডাউনলোড করা ফাইল মুছে ফেলা হয়েছে';

  @override
  String get trackActionDeleteFileFailed => 'ডাউনলোড করা ফাইল মুছে ফেলা যায়নি';

  @override
  String get shuffleBy => 'এলোমেলো করে';

  @override
  String get shuffleSelectLibrary => 'লাইব্রেরি নির্বাচন করুন';

  @override
  String get shuffleSelectGenre => 'জেনার নির্বাচন করুন';

  @override
  String get shuffleLibrary => 'লাইব্রেরি';

  @override
  String get shuffleGenre => 'ধারা';

  @override
  String get shuffleNoLibraries => 'কোন সামঞ্জস্যপূর্ণ লাইব্রেরি উপলব্ধ.';

  @override
  String get shuffleNoGenres => 'এই শাফেল মোডের জন্য কোনো জেনার পাওয়া যায়নি।';

  @override
  String get posterDisplayTitle => 'প্রদর্শন';

  @override
  String get posterImageType => 'ছবির ধরন';

  @override
  String get imageTypePoster => 'পোস্টার';

  @override
  String get imageTypeThumbnail => 'থাম্বনেইল';

  @override
  String get imageTypeBanner => 'ব্যানার';

  @override
  String get playlistAddFailed => 'প্লেলিস্টে যোগ করতে ব্যর্থ হয়েছে৷';

  @override
  String get playlistCreateFailed => 'প্লেলিস্ট তৈরি করতে ব্যর্থ হয়েছে৷';

  @override
  String get playlistNew => 'নতুন প্লেলিস্ট';

  @override
  String get playlistCreate => 'তৈরি করুন';

  @override
  String get playlistCreateNew => 'নতুন প্লেলিস্ট তৈরি করুন';

  @override
  String get playlistNoneFound => 'কোনো প্লেলিস্ট পাওয়া যায়নি';

  @override
  String get addToPlaylist => 'প্লেলিস্টে যোগ করুন';

  @override
  String get lyricsNotAvailable => 'কোন গান উপলব্ধ';

  @override
  String get upNext => 'আপ নেক্সট';

  @override
  String get playNext => 'পরবর্তী খেলুন';

  @override
  String get stillWatchingContent =>
      'প্লেব্যাক বিরাম দেওয়া হয়েছে. আপনি কি এখনও দেখছেন?';

  @override
  String get stillWatchingStop => 'থামান';

  @override
  String get stillWatchingContinue => 'চালিয়ে যান';

  @override
  String skipSegment(String segment) {
    return 'এড়িয়ে যান $segment';
  }

  @override
  String get liveTv => 'লাইভ টিভি';

  @override
  String get continueWatchingAndNextUp => 'দেখা চালিয়ে যান এবং পরবর্তী';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'ডাউনলোড হচ্ছে $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'ডাউনলোড হচ্ছে $fileName';
  }

  @override
  String get nextEpisode => 'পরবর্তী পর্ব';

  @override
  String get moreFromThisSeason => 'এই ঋতু থেকে আরো';

  @override
  String get playerTooltipPlaybackSpeed => 'প্লেব্যাক গতি';

  @override
  String get playerTooltipCastControls => 'কাস্ট নিয়ন্ত্রণ';

  @override
  String get playerTooltipPlaybackQuality => 'বিটরেট';

  @override
  String get playerTooltipEnterFullscreen => 'পূর্ণস্ক্রীনে প্রবেশ করুন';

  @override
  String get playerTooltipExitFullscreen => 'পূর্ণস্ক্রীন থেকে প্রস্থান করুন';

  @override
  String get playerTooltipFloatOnTop => 'উপরে ভাসা';

  @override
  String get playerTooltipExitFloatOnTop => 'উপরে ফ্লোট অক্ষম করুন';

  @override
  String get playerTooltipLockLandscape => 'লক ল্যান্ডস্কেপ';

  @override
  String get playerTooltipUnlockOrientation => 'ঘূর্ণনের অনুমতি দিন';

  @override
  String get playerTooltipPrevious => 'পূর্ববর্তী';

  @override
  String get playerTooltipSeekBack => 'ফিরে চাও';

  @override
  String get playerTooltipSeekForward => 'সামনে তাকান';

  @override
  String get contextMenuMarkWatched => 'দেখা হয়েছে হিসেবে চিহ্নিত করুন';

  @override
  String get contextMenuMarkUnwatched => 'অপরিবর্তিত হিসাবে চিহ্নিত করুন';

  @override
  String get contextMenuAddToFavorites => 'ফেভারিটে যোগ করুন';

  @override
  String get contextMenuRemoveFromFavorites => 'প্রিয় থেকে সরান';

  @override
  String get contextMenuGoToSeries => 'সিরিজে যান';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Continue Watching থেকে লুকান';

  @override
  String get contextMenuHideFromNextUp => 'Next Up থেকে লুকান';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'কালেকশনে যোগ করুন';

  @override
  String get settingsAdministrationSubtitle =>
      'সার্ভার প্রশাসন প্যানেল অ্যাক্সেস করুন';

  @override
  String get settingsAccountSecurity => 'অ্যাকাউন্ট ও নিরাপত্তা';

  @override
  String get settingsAccountSecuritySubtitle =>
      'প্রমাণীকরণ, পিন কোড এবং অভিভাবকীয় নিয়ন্ত্রণ';

  @override
  String get settingsPersonalization => 'ব্যক্তিগতকরণ';

  @override
  String get settingsPersonalizationSubtitle =>
      'থিম, নেভিগেশন, হোম সারি, এবং লাইব্রেরি দৃশ্যমানতা';

  @override
  String get settingsDynamicContent => 'ডায়নামিক কন্টেন্ট';

  @override
  String get settingsDynamicContentSubtitle =>
      'মিডিয়া বার এবং ভিজ্যুয়াল ওভারলে';

  @override
  String get settingsPlaybackSyncplay => 'প্লেব্যাক এবং SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'অডিও/ভিডিও সেটিংস, সাবটাইটেল, ডাউনলোড এবং SyncPlay নিয়ন্ত্রণ';

  @override
  String get settingsIntegrationsSubtitle =>
      'সেটিংস সিঙ্ক, \"আবিষ্কার করুন\", রেটিং এবং আরও অনেক কিছু';

  @override
  String get settingsAboutSubtitle => 'অ্যাপ সংস্করণ, আইনি তথ্য এবং ক্রেডিট';

  @override
  String get settingsAuthenticationSection => 'প্রমাণীকরণ';

  @override
  String get settingsSortServersBy => 'দ্বারা সার্ভার সাজান';

  @override
  String get settingsLastUsed => 'সর্বশেষ ব্যবহৃত';

  @override
  String get settingsAlphabetical => 'বর্ণানুক্রমিক';

  @override
  String get settingsConnectionSection => 'সংযোগ';

  @override
  String get settingsAllowSelfSignedCerts =>
      'সেলফ-সাইনড সার্টিফিকেট অনুমোদন করুন';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'সেলফ-সাইনড বা প্রাইভেট-CA TLS সার্টিফিকেট ব্যবহার করা সার্ভারকে বিশ্বাস করুন। শুধু আপনার নিজের নিয়ন্ত্রণে থাকা সার্ভারের জন্য চালু করুন। এটি সব সংযোগের সার্টিফিকেট যাচাই বন্ধ করে দেয়।';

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
  String get settingsPrivacyAndSafetySection => 'গোপনীয়তা এবং নিরাপত্তা';

  @override
  String get settingsBlockedRatings => 'অবরুদ্ধ রেটিং';

  @override
  String get settingsGeneralStyle => 'সাধারণ শৈলী';

  @override
  String get settingsGeneralStyleSubtitle =>
      'থিম অ্যাকসেন্ট, ব্যাকড্রপ, দেখা সূচক এবং থিম মিউজিক';

  @override
  String get settingsDetailsScreen => 'বিস্তারিত স্ক্রিন';

  @override
  String get settingsDetailsScreenSubtitle =>
      'স্টাইল, ব্যাকগ্রাউন্ড ব্লার এবং ট্যাবের আচরণ';

  @override
  String get settingsHomePage => 'হোম পেজ';

  @override
  String get settingsHomePageSubtitle =>
      'বিভাগ, ছবির ধরন, ওভারলে এবং মিডিয়া প্রিভিউ';

  @override
  String get settingsLibrariesSubtitle =>
      'লাইব্রেরি দৃশ্যমানতা, ফোল্ডার ভিউ এবং মাল্টি-সার্ভার আচরণ';

  @override
  String get settingsTwentyFourHourClock => '24 ঘন্টা ঘড়ি';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'যেখানে ঘড়ি দেখানো হয় সেখানে 24-ঘন্টা সময় বিন্যাস ব্যবহার করুন';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'নেভিগেশন বারে শাফেল বোতামটি দেখান';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'নেভিগেশন বারে জেনার বোতামটি দেখান';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'নেভিগেশন বারে পছন্দের বোতামটি দেখান';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'নেভিগেশন বারে লাইব্রেরি বোতামটি দেখান';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'নেভিগেশন বারে \"আবিষ্কার করুন\" বোতাম দেখান';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'উপরের নেভিগেশন বারে সবসময় টেক্সট লেবেল দেখান';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'লাইব্রেরি প্রতি হোম পেজ দৃশ্যমানতা টগল করুন। পরিবর্তনগুলি কার্যকর করার জন্য Moon TV পুনরায় চালু করুন৷';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'মিডিয়া বার এবং স্থানীয় পূর্বরূপ';

  @override
  String get settingsVisualOverlays => 'ভিজ্যুয়াল ওভারলে';

  @override
  String get settingsSeasonalSurprise => 'ঋতু চমক';

  @override
  String get settingsMetadataAndRatings => 'মেটাডেটা এবং রেটিং';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase সার্ভার-সাইড ইন্টিগ্রেশন চালায়, যার মধ্যে রয়েছে অতিরিক্ত রেটিং উৎস, \"আবিষ্কার করুন\" অনুরোধ এবং সিঙ্ক করা পছন্দ।';

  @override
  String get settingsOfflineDownloads => 'অফলাইন ডাউনলোড';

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
  String get settingsHigh => 'উচ্চ';

  @override
  String get settingsLow => 'কম';

  @override
  String get settingsCustomPath => 'কাস্টম পথ';

  @override
  String get settingsEnterDownloadFolderPath => 'ডাউনলোড ফোল্ডার পাথ লিখুন';

  @override
  String get settingsConcurrentDownloads => 'সমসাময়িক ডাউনলোড';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'একবারে ডাউনলোড করার জন্য সর্বাধিক আইটেম সংখ্যা।';

  @override
  String get settingsAppInfo => 'অ্যাপ তথ্য';

  @override
  String get settingsJoinDiscord => 'যোগ দিন Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'সম্প্রদায়ের সাথে চ্যাট করুন';

  @override
  String get settingsJoinTheDiscord => 'যোগ দিন Discord';

  @override
  String get settingsSupportMoonfin => 'সমর্থন Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle => 'বিকাশকারীকে একটি কফি দান করুন';

  @override
  String get settingsLegal => 'আইনি';

  @override
  String get settingsLicenses => 'লাইসেন্স';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'ওপেন সোর্স লাইসেন্স বিজ্ঞপ্তি';

  @override
  String get settingsPrivacyPolicy => 'গোপনীয়তা নীতি';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Moon TV কীভাবে আপনার ডেটা পরিচালনা করে';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'আপডেটের জন্য চেক করুন';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'সর্বশেষ Moon TV রিলিজের জন্য চেক করুন';

  @override
  String get settingsPoweredByFlutter => 'ফ্লটার দ্বারা চালিত';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# লাইসেন্স নোটিশ',
      one: '# লাইসেন্স নোটিশ',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'কন্টেন্ট টাইপ ফিল্টার এলোমেলো করুন';

  @override
  String get settingsVideoPlaybackPreferences => 'ভিডিও প্লেব্যাক পছন্দসমূহ';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'মূল ভিডিও ইঞ্জিন এবং স্ট্রিমিং মানের সেটিংস';

  @override
  String get settingsAudioPreferences => 'অডিও পছন্দ';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'অডিও ট্র্যাক, প্রক্রিয়াকরণ, এবং পাসথ্রু বিকল্প';

  @override
  String get settingsAutomationAndQueue => 'অটোমেশন এবং সারি';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'স্বয়ংক্রিয় প্লেব্যাক এবং সিকোয়েন্সিং';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'ডাউনলোডের গুণমান, সঞ্চয়ের সীমা এবং সারির আকার';

  @override
  String get settingsSyncplaySubtitle =>
      'গ্রুপ সেশনের জন্য সিঙ্ক্রোনাইজেশন লজিক';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'বিশেষায়িত প্লেয়ার বৈশিষ্ট্য. সতর্কতার সাথে ব্যবহার করুন, কারণ কিছু বিকল্প প্লেব্যাক সমস্যার কারণ হতে পারে';

  @override
  String get settingsSkipIntrosAndOutros => 'Intros এবং Outros এড়িয়ে যান?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'মিডিয়া সেগমেন্ট কাউন্টডাউন';

  @override
  String get settingsProgressBar => 'প্রোগ্রেস বার';

  @override
  String get settingsTimer => 'টাইমার';

  @override
  String get settingsBoth => 'উভয়';

  @override
  String get settingsNone => 'কোনোটিই নয়';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'প্রম্পট ব্যবহারকারী';

  @override
  String get settingsSkip => 'এড়িয়ে যান';

  @override
  String get settingsDoNothing => 'কিছুই করবেন না';

  @override
  String get settingsMaxBitrateDescription =>
      'স্ট্রিমিং বিটরেটের সীমা ঠিক করুন। এর উপরের সবকিছু মানানসই করতে রূপান্তর করা হয়।';

  @override
  String get settingsMaxResolutionDescription =>
      'প্লেয়ার সর্বোচ্চ যে রেজোলিউশন চাইবে তা সীমিত করুন। এর চেয়ে বেশি স্পষ্ট সবকিছু এই রেজোলিউশনে রূপান্তর করা হয়।';

  @override
  String get settingsPlayerZoomDescription =>
      'স্ক্রীনে ফিট করার জন্য ভিডিওকে কীভাবে স্কেল করা উচিত।';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'প্লেব্যাক ইঞ্জিন (অ্যান্ড্রয়েড টিভি)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Android TV ডিভাইসে ডিফল্ট প্লেব্যাক ইঞ্জিন বেছে নিন। পরিবর্তনগুলি পরবর্তী প্লেব্যাক সেশনে প্রযোজ্য।';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (প্রস্তাবিত)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (উত্তরাধিকার)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision ফলব্যাক';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision ডিকোডিং ছাড়া ডিভাইসে Dolby Vision শিরোনামের জন্য আচরণ।';

  @override
  String get settingsAskEachTime => 'প্রতিবার জিজ্ঞাসা করুন';

  @override
  String get settingsPreferHdr10Fallback => 'HDR10 ফলব্যাক পছন্দ করুন';

  @override
  String get settingsPreferServerTranscode =>
      'সামঞ্জস্যপূর্ণ সংস্করণ পছন্দ করুন';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision প্রোফাইল 7 ডাইরেক্ট প্লে';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Dolby Vision প্রোফাইল 7 এনহান্সমেন্ট-লেয়ার স্ট্রীম সরাসরি প্লে করা উচিত কিনা তা নিয়ন্ত্রণ করে।';

  @override
  String get settingsAutoAftkrtEnabled => 'স্বয়ংক্রিয় (AFTKRT সক্ষম)';

  @override
  String get settingsEnabledOnThisDevice => 'এই ডিভাইসে সক্ষম';

  @override
  String get settingsDisabledPreferTranscode => 'অক্ষম (ট্রান্সকোড পছন্দ করুন)';

  @override
  String get settingsResumeRewindDescription =>
      'প্লেব্যাক পুনরায় শুরু করার সময় (দেখা চালিয়ে যাওয়া বা একটি মিডিয়া আইটেম পৃষ্ঠা থেকে), কত সেকেন্ড রিওয়াউন্ড করা উচিত?';

  @override
  String get settingsUnpauseRewindDescription =>
      'বিরতি বোতাম টিপে প্লেব্যাক পুনরায় শুরু করার সময়, কত সেকেন্ড রিওয়াউন্ড করতে হবে?';

  @override
  String get settingsSkipBackLengthDescription =>
      'রিওয়াইন্ড বোতাম টিপে কত সেকেন্ড পিছনে লাফ দিতে হবে।';

  @override
  String get settingsOneSecond => '1 সেকেন্ড';

  @override
  String get settingsThreeSeconds => '3 সেকেন্ড';

  @override
  String get settingsFortyFiveSeconds => '45 সেকেন্ড';

  @override
  String get settingsSixtySeconds => '60 সেকেন্ড';

  @override
  String get settingsSkipForwardLengthDescription =>
      'ফাস্ট ফরওয়ার্ড বোতাম টিপে কত সেকেন্ড এগিয়ে যেতে হবে।';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'বিটস্ট্রিম AC3 থেকে বাহ্যিক ডিকোডার';

  @override
  String get settingsCinemaMode => 'সিনেমা মোড';

  @override
  String get settingsCinemaModeSubtitle =>
      'একটি প্রধান বৈশিষ্ট্যের আগে ট্রেলার/প্রিরোল চালান';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'বর্ধিত পর্বের আর্টওয়ার্ক এবং বিবরণ সহ একটি সম্পূর্ণ কার্ড দেখায়। ন্যূনতম একটি কমপ্যাক্ট কাউন্টডাউন ওভারলে দেখায়। অক্ষম সম্পূর্ণরূপে প্রম্পট লুকায়।';

  @override
  String get settingsShort => 'সংক্ষিপ্ত';

  @override
  String get settingsLong => 'দীর্ঘ';

  @override
  String get settingsVeryLong => 'খুব দীর্ঘ';

  @override
  String get settingsVideoStartDelay => 'ভিডিও শুরু করতে বিলম্ব';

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
  String get settingsLiveTvDirect => 'লাইভ টিভি সরাসরি';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'লাইভ টিভির জন্য সরাসরি খেলা সক্ষম করুন৷';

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
  String get settingsOpenGroups => 'গ্রুপ খুলুন';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay গ্রুপ তৈরি করুন, যোগদান করুন বা পরিচালনা করুন';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay সক্ষম';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'গ্রুপ দেখার বৈশিষ্ট্যগুলি সক্ষম করুন৷';

  @override
  String get settingsSyncplayButton => 'SyncPlay বোতাম';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'নেভিগেশন বারে SyncPlay বোতামটি দেখান';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'উন্নত সংশোধন';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'সূক্ষ্ম সিঙ্ক লজিক সক্ষম করুন৷';

  @override
  String get settingsSyncplaySyncCorrection => 'সিঙ্ক সংশোধন';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'সিঙ্কে থাকার জন্য স্বয়ংক্রিয়ভাবে প্লেব্যাক সামঞ্জস্য করুন';

  @override
  String get settingsSyncplaySpeedToSync => 'সিঙ্ক করার গতি';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'সিঙ্ক করতে প্লেব্যাক গতি সমন্বয় ব্যবহার করুন';

  @override
  String get settingsSyncplaySkipToSync => 'সিঙ্ক এ যান';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'সিঙ্ক করতে চাওয়া ব্যবহার করুন';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'ন্যূনতম গতি বিলম্ব';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'সর্বোচ্চ গতি বিলম্ব';

  @override
  String get settingsSyncplaySpeedDuration => 'গতির সময়কাল';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'ন্যূনতম বিলম্ব এড়িয়ে যান';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay অতিরিক্ত অফসেট';

  @override
  String get onNow => 'এখন অন';

  @override
  String get collections => 'সংগ্রহ';

  @override
  String get lastPlayed => 'শেষ খেলা';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'সর্বশেষ $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'সম্প্রতি মুক্তিপ্রাপ্ত $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'অটোপ্লে পরবর্তী পর্ব';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'উপলব্ধ হলে স্বয়ংক্রিয়ভাবে পরের পর্বটি চালান।';

  @override
  String get skipSilenceTitle => 'নীরবতা এড়িয়ে যান';

  @override
  String get skipSilenceSubtitle =>
      'স্ট্রিম দ্বারা সমর্থিত হলে স্বয়ংক্রিয়ভাবে নীরব অডিও সেগমেন্টগুলি এড়িয়ে যান।';

  @override
  String get allowExternalAudioEffectsTitle =>
      'বাহ্যিক অডিও প্রভাবের অনুমতি দিন';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Media3 প্লেব্যাক সেশনে ইকুয়ালাইজার এবং ইফেক্ট অ্যাপগুলিকে (যেমন ওয়েভলেট) সংযুক্ত করার অনুমতি দিন।';

  @override
  String get disableTunnelingTitle => 'টানেলিং অক্ষম করুন';

  @override
  String get disableTunnelingSubtitle =>
      'অ-টানেল প্লেব্যাক জোর করুন। টানেলিং অডিও/ভিডিও বন্ধ থাকা ডিভাইসগুলিতে দরকারী।';

  @override
  String get enableTunnelingTitle => 'টানেলিং চালু করুন';

  @override
  String get enableTunnelingSubtitle =>
      'উন্নত। অডিও ও ভিডিওকে একটি যুক্ত হার্ডওয়্যার পথে পাঠায়। কিছু ডিভাইসে অডিও/ভিডিও কেটে যাওয়ার কারণে ডিফল্টভাবে বন্ধ রাখা হয়েছে।';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision প্রোফাইল 7 HEVC-তে ম্যাপ করুন';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Dolby Vision প্রোফাইল ৭টি স্ট্রীম HDR10-সামঞ্জস্যপূর্ণ HEVC হিসেবে নন-ডিভি ডিভাইসে চালান।';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'এমবেডেড সাবটাইটেল শৈলী ব্যবহার করুন';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'সাবটাইটেল ট্র্যাকে এমবেড করা রং, ফন্ট এবং পজিশনিং প্রয়োগ করুন। পরিবর্তে আপনার ক্যাপশন শৈলী পছন্দগুলি ব্যবহার করতে অক্ষম করুন৷';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'এমবেডেড সাবটাইটেল ফন্ট আকার ব্যবহার করুন';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'সাবটাইটেল ট্র্যাকে এমবেড করা ফন্ট-আকারের ইঙ্গিতগুলি প্রয়োগ করুন৷ আপনার শৈলী পছন্দগুলি থেকে সাবটাইটেল আকার ব্যবহার করতে অক্ষম করুন৷';

  @override
  String get showMediaDetailsOnLibraryPage => 'মিডিয়ার বিস্তারিত দেখান';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'লাইব্রেরি পেজের উপরে নির্বাচিত আইটেমের বিস্তারিত দেখান।';

  @override
  String get hideBackdropsInLibraries => 'ব্রাউজ করার সময় ব্যাকড্রপ লুকাবেন?';

  @override
  String get useDetailedSubHeadings => 'বিস্তারিত উপ-শিরোনাম ব্যবহার করুন';

  @override
  String get useDetailedSubHeadingsDescription =>
      'লাইব্রেরির পাতায় বিস্তারিত বা ন্যূনতম সাবরো দেখান।';

  @override
  String get savedThemesDeleteDialogTitle => 'সংরক্ষিত থিম মুছবেন?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'এই ডিভাইস ক্যাশে থেকে \"$themeName\" সরাতে চান?';
  }

  @override
  String get themeStore => 'থিম স্টোর';

  @override
  String get themeStoreSubtitle => 'কমিউনিটি থিম দেখুন ও সংরক্ষণ করুন';

  @override
  String get themeStoreDescription =>
      'থিমটি সংরক্ষণ করলে আপনার অন্যান্য সংরক্ষিত থিমের মতোই ব্যবহার করতে পারবেন।';

  @override
  String get themeStoreEmpty => 'এই মুহূর্তে কোনো থিম নেই।';

  @override
  String get themeStoreLoadFailed =>
      'থিম স্টোর লোড করা যায়নি। আপনার সংযোগ পরীক্ষা করে আবার চেষ্টা করুন।';

  @override
  String get themeStoreSave => 'সংরক্ষণ করুন';

  @override
  String get themeStoreSaveAndApply => 'সংরক্ষণ ও প্রয়োগ করুন';

  @override
  String get themeStoreSaved => 'সংরক্ষিত';

  @override
  String get themeStoreInvalidMessage => 'এই থিমটি লোড করা যায়নি।';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" সংরক্ষিত হয়েছে।';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'এই ডিভাইস থেকে \"$themeName\" মুছে ফেলা হয়েছে।';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\" মুছে ফেলা যায়নি।';
  }

  @override
  String get savedThemesTitle => 'সংরক্ষিত থিম';

  @override
  String get savedThemesDescription =>
      'এগুলি বর্তমান সার্ভার থেকে ডাউনলোড করা থিম। মুছে ফেললে শুধু এই স্থানীয় কপিটি সরানো হয়।';

  @override
  String get savedThemesEmpty =>
      'এই সার্ভারের জন্য কোনো সংরক্ষিত থিম পাওয়া যায়নি।';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • বর্তমানে সক্রিয়';
  }

  @override
  String get savedThemesDeleteTooltip => 'সংরক্ষিত থিম মুছুন';

  @override
  String get savedThemesManageSubtitle =>
      'এই ডিভাইসে ডাউনলোড করা থিম পরিচালনা করুন';

  @override
  String get themeEditor => 'থিম সম্পাদক';

  @override
  String get themeEditorSubtitle => 'আপনার ব্রাউজারে Moonfin থিম এডিটর খুলুন';

  @override
  String get homeScreen => 'হোম স্ক্রীন';

  @override
  String get bottomBar => 'নিচের বার';

  @override
  String get homeRowsStyleClassic => 'ক্লাসিক';

  @override
  String get homeRowsStyleModern => 'আধুনিক';

  @override
  String get homeRowsSection => 'বাড়ির সারি';

  @override
  String get homeRowDisplay => 'হোম রো প্রদর্শন';

  @override
  String get homeRowSections => 'হোম রো সেকশন';

  @override
  String get homeRowToggles => 'হোম রো টগল';

  @override
  String get homeRowTogglesSubtitle =>
      'লাইব্রেরি-ভিত্তিক হোম রো ক্যাটাগরি চালু বা বন্ধ করুন';

  @override
  String get homeRowTogglesDescription =>
      'হোম সেকশনে রো দেখাতে নিচের টগলগুলো চালু করুন।';

  @override
  String get rowsType => 'সারি টাইপ';

  @override
  String get rowsTypeDescription =>
      'ক্লাসিক প্রতি-সারি ছবির ধরন এবং তথ্য ওভারলে রাখে। আধুনিক পোর্ট্রেট-টু-ব্যাকড্রপ সারি ব্যবহার করে।';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'পছন্দের সারি প্রদর্শন করুন';

  @override
  String get displayFavoritesRowsSubtitle =>
      'হোম বিভাগে প্রিয় সিনেমা, সিরিজ এবং অন্যান্য প্রিয় সারি দেখান।';

  @override
  String get favoritesRowSorting => 'প্রিয় সারি বাছাই';

  @override
  String get favoritesRowSortingDescription =>
      'যোগ করা তারিখ, প্রকাশের তারিখ, বর্ণানুক্রমিকভাবে, এবং আরও অনেক কিছু অনুসারে পছন্দের সারিগুলি সাজান৷';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'সংগ্রহের সারি প্রদর্শন করুন';

  @override
  String get displayCollectionsRowsSubtitle =>
      'হোম বিভাগে সংগ্রহের সারি দেখান।';

  @override
  String get collectionsRowSorting => 'সংগ্রহ সারি বাছাই';

  @override
  String get collectionsRowSortingDescription =>
      'যোগ করা তারিখ, প্রকাশের তারিখ, বর্ণানুক্রমিকভাবে এবং আরও অনেক কিছু অনুসারে সংগ্রহের সারি সাজান।';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'জেনার সারি প্রদর্শন করুন';

  @override
  String get displayGenresRowsSubtitle => 'হোম সেকশনে জেনারের সারি দেখান।';

  @override
  String get genresRowSorting => 'জেনারস সারি বাছাই';

  @override
  String get genresRowSortingDescription =>
      'যোগ করা তারিখ, প্রকাশের তারিখ, বর্ণানুক্রমিকভাবে, এবং আরও অনেক কিছু অনুসারে জেনার সারি সাজান।';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'জেনারস সারি আইটেম';

  @override
  String get genresRowItemsDescription =>
      'সিনেমা, সিরিজ বা উভয় প্রকারের সারিতে দেখান।';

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
  String get displayPlaylistsRows => 'প্লেলিস্ট রো দেখান';

  @override
  String get displayPlaylistsRowsSubtitle => 'হোম সেকশনে প্লেলিস্ট রো দেখান।';

  @override
  String get playlistsRowSorting => 'প্লেলিস্ট রো সাজানো';

  @override
  String get playlistsRowSortingDescription =>
      'প্লেলিস্ট রো যোগ করার তারিখ, মুক্তির তারিখ, বর্ণানুক্রম এবং আরও নানাভাবে সাজান।';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'অডিও রো দেখান';

  @override
  String get displayAudioRowsSubtitle => 'হোম সেকশনে অডিও রো দেখান।';

  @override
  String get audioRowsSorting => 'অডিও রো সাজানো';

  @override
  String get audioRowsSortingDescription =>
      'অডিও রো যোগ করার তারিখ, মুক্তির তারিখ, বর্ণানুক্রম এবং আরও নানাভাবে সাজান।';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'অডিও প্লেলিস্ট';

  @override
  String get appearance => 'চেহারা';

  @override
  String get layout => 'লেআউট';

  @override
  String get theme => 'থিম';

  @override
  String get keyboard => 'কীবোর্ড';

  @override
  String get navButtons => 'বোতাম';

  @override
  String get rendering => 'রেন্ডারিং';

  @override
  String get mpvConfiguration => 'MPV কনফিগারেশন';

  @override
  String get cardSize => 'কার্ড সাইজ';

  @override
  String get externalPlayerApp => 'এক্সটার্নাল প্লেয়ার অ্যাপ';

  @override
  String get externalPlayerAppDescription =>
      'লং-প্রেস করে চালানোর অপশন পেতে এক্সটার্নাল প্লেয়ার সেট করুন';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'প্লেব্যাক শুরু হলে অ্যাপ চয়নকারী দেখান।';

  @override
  String get loadingInstalledPlayers => 'ইনস্টল করা প্লেয়ার লোড হচ্ছে...';

  @override
  String get connection => 'সংযোগ';

  @override
  String get audioTranscodeTarget => 'অডিও ট্রান্সকোড লক্ষ্য';

  @override
  String get passthrough => 'পাসথ্রু';

  @override
  String get supportedOnThisDevice => 'এই ডিভাইসে সমর্থিত';

  @override
  String get notSupportedOnThisDevice => 'এই ডিভাইসে সমর্থিত নয়';

  @override
  String get mediaPlayerBehavior => 'মিডিয়া প্লেয়ার আচরণ';

  @override
  String get playbackEnhancements => 'প্লেব্যাক বর্ধিতকরণ';

  @override
  String get alwaysOn => 'সর্বদা চালু';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'নেক্সট আপ ডিসপ্লে দিয়ে স্কিপ আউটরো প্রতিস্থাপন করুন';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Skip Outro বোতামের পরিবর্তে Next Up ওভারলে দেখান।';

  @override
  String get playerRouting => 'প্লেয়ার রাউটিং';

  @override
  String get preferSoftwareDecoders => 'সফ্টওয়্যার ডিকোডার পছন্দ করুন';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'হার্ডওয়্যার ডিকোডারের আগে FFmpeg (অডিও) এবং libgav1 (AV1) ব্যবহার করুন। HDMI অডিও পাসথ্রু বিরতি হলে অক্ষম করুন।';

  @override
  String get useExternalPlayer => 'বাহ্যিক প্লেয়ার ব্যবহার করুন';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV-তে আপনার নির্বাচিত বাহ্যিক অ্যাপে ভিডিও প্লেব্যাক খুলুন।';

  @override
  String get automaticQueuing => 'স্বয়ংক্রিয় সারিবদ্ধ';

  @override
  String get preferSdhSubtitles => 'SDH সাবটাইটেল পছন্দ করুন';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'স্বয়ংক্রিয়ভাবে নির্বাচন করার সময় SDH/CC সাবটাইটেল ট্র্যাকগুলিকে অগ্রাধিকার দিন৷';

  @override
  String get webDiagnostics => 'ওয়েব ডায়াগনস্টিকস';

  @override
  String get webDiagnosticsTitle => 'Moon TV ওয়েব ডায়াগনস্টিকস';

  @override
  String get webDiagnosticsIntro =>
      'ব্রাউজার সংযোগ সমস্যা (CORS, মিশ্র বিষয়বস্তু, এবং আবিষ্কার সেটিংস) নির্ণয় করতে এই পৃষ্ঠাটি ব্যবহার করুন।';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'মিশ্র-সামগ্রী ব্যর্থতা সনাক্ত করা হয়েছে';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'সনাক্ত করা CORS/প্রিফ্লাইট ব্যর্থতা';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV একটি HTTPS পৃষ্ঠা সনাক্ত করেছে যা একটি HTTP সার্ভার URL কল করার চেষ্টা করছে৷ ব্রাউজার এই অনুরোধটি আপনার সার্ভারে পৌঁছানোর আগেই ব্লক করে।';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV একটি ব্রাউজার-স্তরের অনুরোধ ব্যর্থতা সনাক্ত করেছে যা সাধারণত মিডিয়া সার্ভারে CORS বা প্রিফ্লাইট হেডার অনুপস্থিত হওয়ার কারণে ঘটে।';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'টার্গেট URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'বিস্তারিত: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'বর্তমান রানটাইম প্রসঙ্গ';

  @override
  String get webDiagnosticsOrigin => 'উৎপত্তি';

  @override
  String get webDiagnosticsScheme => 'স্কিম';

  @override
  String get webDiagnosticsPluginMode => 'প্লাগইন মোড';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC স্ক্যান';

  @override
  String get webDiagnosticsForcedServerUrl => 'ফোর্সড সার্ভার URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'ডিফল্ট সার্ভার URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'আবিষ্কার প্রক্সি URL';

  @override
  String get notConfigured => 'কনফিগার করা হয়নি';

  @override
  String get webDiagnosticsMixedContent => 'মিশ্র বিষয়বস্তু';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'এই পৃষ্ঠাটি HTTPS-এর মাধ্যমে লোড করা হয়েছে, কিন্তু এক বা একাধিক কনফিগার করা URL হল HTTP৷ ব্রাউজার HTTPS পৃষ্ঠাগুলিকে HTTP API কল করা থেকে ব্লক করে।';

  @override
  String get webDiagnosticsMixedContentFix =>
      'ঠিক করুন: HTTPS এর মাধ্যমে আপনার মিডিয়া সার্ভার বা প্রক্সি এন্ডপয়েন্ট পরিবেশন করুন, অথবা শুধুমাত্র বিশ্বস্ত স্থানীয় নেটওয়ার্কগুলিতে HTTP-এর উপর Moon TV লোড করুন।';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'বর্তমান রানটাইম সেটিংস থেকে কোনো সুস্পষ্ট মিশ্র-সামগ্রী কনফিগারেশন সনাক্ত করা যায়নি।';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS চেকলিস্ট';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• অ্যাক্সেস-কন্ট্রোল-অ্যালো-অরিজিনে ব্রাউজার অরিজিনকে অনুমতি দিন।';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• অনুমোদন, X-Emby-অনুমোদন, এবং X-Emby-টোকেন অ্যাক্সেস-কন্ট্রোল-অ্যালো-হেডার অন্তর্ভুক্ত করুন।';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• স্ট্রিমিং এবং চাওয়ার আচরণের জন্য বিষয়বস্তু-পরিসীমা এবং গ্রহণ-পরিসীমা প্রকাশ করুন।';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS preflight অনুরোধে 204 রিটার্ন করুন।';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'উদাহরণ হেডার স্নিপেট (nginx-শৈলী)';

  @override
  String get note => 'দ্রষ্টব্য';

  @override
  String get webDiagnosticsNonWebNote =>
      'এই ডায়াগনস্টিক রুটটি ওয়েব বিল্ডের উদ্দেশ্যে। আপনি যদি এটি অন্য প্ল্যাটফর্মে দেখে থাকেন তবে এই চেকগুলি প্রযোজ্য নাও হতে পারে৷';

  @override
  String get backToServerSelect => 'ব্যাক টু সার্ভার সিলেক্ট';

  @override
  String get signOutAllUsers => 'সাইন আউট সব ব্যবহারকারী';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'মাইক্রোফোন অনুমতি স্থায়ীভাবে অস্বীকার করা হয়েছে. সিস্টেম সেটিংসে এটি সক্ষম করুন।';

  @override
  String get voiceSearchPermissionRequired =>
      'ভয়েস অনুসন্ধানের জন্য মাইক্রোফোনের অনুমতি প্রয়োজন৷';

  @override
  String get voiceSearchNoMatch => 'সেটা ধরতে পারিনি। আবার চেষ্টা করুন';

  @override
  String get voiceSearchNoSpeechDetected => 'কোন বক্তৃতা সনাক্ত করা যায়নি.';

  @override
  String get voiceSearchMicrophoneError => 'মাইক্রোফোন ত্রুটি।';

  @override
  String get voiceSearchNeedsInternet => 'ভয়েস অনুসন্ধান ইন্টারনেট প্রয়োজন.';

  @override
  String get voiceSearchServiceBusy => 'ভয়েস সার্ভিস ব্যস্ত। আবার চেষ্টা করুন';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'মাইক্রোফোন অনুমতি স্থায়ীভাবে অস্বীকার করা হয়েছে.';

  @override
  String get microphonePermissionDenied =>
      'মাইক্রোফোন অনুমতি অস্বীকার করা হয়েছে.';

  @override
  String get speechRecognitionUnavailable =>
      'এই ডিভাইসে বক্তৃতা শনাক্তকরণ অনুপলব্ধ৷';

  @override
  String get openIosRoutePicker => 'iOS রুট পিকার খুলুন';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay রুট পিকার এই ডিভাইসে অনুপলব্ধ৷';

  @override
  String get videos => 'ভিডিও';

  @override
  String get trailers => 'ট্রেলার';

  @override
  String get programs => 'প্রোগ্রাম';

  @override
  String get songs => 'গান';

  @override
  String get photoAlbums => 'ফটো অ্যালবাম';

  @override
  String get photos => 'ফটো';

  @override
  String get people => 'মানুষ';

  @override
  String get recentlyReleasedEpisodes => 'সম্প্রতি প্রকাশিত পর্বগুলি';

  @override
  String get watchAgain => 'আবার দেখুন';

  @override
  String get guestAppearances => 'অতিথি উপস্থিতি';

  @override
  String get appearancesSeerr => 'উপস্থিতি';

  @override
  String get crewContributionsSeerr => 'কলাকুশলীর অবদান';

  @override
  String get watchWithGroup => 'গ্রুপের সাথে দেখুন';

  @override
  String get errors => 'ত্রুটি';

  @override
  String get warnings => 'সতর্কতা';

  @override
  String get disk => 'ডিস্ক';

  @override
  String get openInBrowser => 'ব্রাউজারে খুলুন';

  @override
  String get embeddedBrowserNotAvailable =>
      'এমবেডেড ব্রাউজার এই প্ল্যাটফর্মে উপলব্ধ নয়।';

  @override
  String get adminRestartServerConfirmation =>
      'আপনি কি সার্ভারটি পুনরায় চালু করার বিষয়ে নিশ্চিত?';

  @override
  String get adminShutdownServerConfirmation =>
      'আপনি কি নিশ্চিত যে আপনি সার্ভার বন্ধ করতে চান? আপনাকে ম্যানুয়ালি এটি পুনরায় চালু করতে হবে।';

  @override
  String get internal => 'অভ্যন্তরীণ';

  @override
  String get idle => 'নিষ্ক্রিয়';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'কোনো ব্যবহারকারী পাওয়া যায়নি';

  @override
  String get adminNoUsersMatchSearch =>
      'কোনো ব্যবহারকারী আপনার অনুসন্ধানের সাথে মেলে না';

  @override
  String get adminNoDevicesFound => 'কোনো ডিভাইস পাওয়া যায়নি';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'বর্তমান ফিল্টারগুলির সাথে কোনো ডিভাইস মেলে না৷';

  @override
  String get passwordSet => 'পাসওয়ার্ড সেট';

  @override
  String get noPasswordConfigured => 'কোন পাসওয়ার্ড কনফিগার করা নেই';

  @override
  String get remoteAccess => 'দূরবর্তী অ্যাক্সেস';

  @override
  String get localOnly => 'শুধুমাত্র স্থানীয়';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'মিডিয়া বিশ্লেষণ লোড করতে ব্যর্থ হয়েছে';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'সমস্ত মিডিয়া লাইব্রেরি জুড়ে সম্মিলিত বিশ্লেষণ।';

  @override
  String get analyticsTopArtists => 'শীর্ষ শিল্পী';

  @override
  String get analyticsTopAuthors => 'শীর্ষ লেখক';

  @override
  String get analyticsTopContributors => 'শীর্ষ অবদানকারী';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি লাইব্রেরি',
      one: '১টি লাইব্রেরি',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'এই নির্বাচনের জন্য কোনো সূচিবদ্ধ মিডিয়া মোট এখনও উপলব্ধ নেই।';

  @override
  String get analyticsLibraryDetails => 'লাইব্রেরির বিবরণ';

  @override
  String get analyticsLibraryBreakdown => 'লাইব্রেরি ব্রেকডাউন';

  @override
  String get analyticsNoLibrariesAvailable => 'কোন লাইব্রেরি পাওয়া যায় না.';

  @override
  String get adminServerAdministrationTitle => 'সার্ভার প্রশাসন';

  @override
  String get adminServerPathData => 'ডেটা';

  @override
  String get adminServerPathImageCache => 'ইমেজ ক্যাশে';

  @override
  String get adminServerPathCache => 'ক্যাশে';

  @override
  String get adminServerPathLogs => 'লগ';

  @override
  String get adminServerPathMetadata => 'মেটাডেটা';

  @override
  String get adminServerPathTranscode => 'ট্রান্সকোড';

  @override
  String get adminServerPathWeb => 'ওয়েব';

  @override
  String get adminNoServerPathsReturned =>
      'কোন সার্ভার পাথ এই সার্ভার দ্বারা ফেরত.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% ব্যবহার করা হয়েছে';
  }

  @override
  String get userActivity => 'ব্যবহারকারী কার্যকলাপ';

  @override
  String get systemEvents => 'সিস্টেম ইভেন্ট';

  @override
  String get needsAttention => 'মনোযোগ প্রয়োজন';

  @override
  String get adminDrawerSectionServer => 'সার্ভার';

  @override
  String get adminDrawerSectionPlayback => 'প্লেব্যাক';

  @override
  String get adminDrawerSectionDevices => 'ডিভাইস';

  @override
  String get adminDrawerSectionAdvanced => 'উন্নত';

  @override
  String get adminDrawerSectionPlugins => 'প্লাগইন';

  @override
  String get adminDrawerSectionLiveTv => 'লাইভ টিভি';

  @override
  String get homeVideos => 'হোম ভিডিও';

  @override
  String get mixedContent => 'মিশ্র বিষয়বস্তু';

  @override
  String get homeVideosAndPhotos => 'হোম ভিডিও এবং ফটো';

  @override
  String get mixedMoviesAndShows => 'মিশ্র চলচ্চিত্র ও শো';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'রকচিপ এমপিপি';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'কোন রেকর্ডিং পাওয়া যায়নি';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'ভিতরে কোন ইমেজ পেজ পাওয়া যায়নি।$extension আর্কাইভ।';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'এমবেডেড রেন্ডারার ব্যর্থ হয়েছে ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB রেন্ডারার ব্যর্থ হয়েছে ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'পাঠকের জন্য অনুপস্থিত স্থানীয় ফাইল: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status $uri থেকে বই ডেটা খোলার সময়';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'কোন পঠনযোগ্য বই শেষ পয়েন্ট উপলব্ধ';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'অসমর্থিত কমিক সংরক্ষণাগার বিন্যাস: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'এই প্ল্যাটফর্মে CBR নিষ্কাশন প্লাগইন উপলব্ধ নেই।';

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
      '.cbr সংরক্ষণাগার বের করতে ব্যর্থ হয়েছে৷';

  @override
  String get cb7ExtractionUnavailable =>
      'এই প্ল্যাটফর্মে CB7 নিষ্কাশন উপলব্ধ নয়।';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'এই প্ল্যাটফর্মে CB7 নিষ্কাশন প্লাগইন উপলব্ধ নয়।';

  @override
  String get closeGenrePanel => 'জেনার প্যানেল বন্ধ করুন';

  @override
  String get loadingShuffle => 'শাফেল লোড হচ্ছে...';

  @override
  String get libraryShuffleLabel => 'লাইব্রেরি শাফল';

  @override
  String get randomShuffleLabel => 'এলোমেলো শাফল';

  @override
  String get genresShuffleLabel => 'জনরা শাফল';

  @override
  String get autoHdrSwitching => 'অটো এইচডিআর সুইচিং';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR ভিডিও প্লেব্যাকের জন্য স্বয়ংক্রিয়ভাবে HDR সক্ষম করুন এবং প্রস্থান করার সময় প্রদর্শন মোড পুনরুদ্ধার করুন।';

  @override
  String get whenFullscreen => 'যখন ফুলস্ক্রিন';

  @override
  String get changeArtwork => 'আর্টওয়ার্ক পরিবর্তন করুন';

  @override
  String get missing => 'অনুপস্থিত';

  @override
  String get transcodingLimits => 'ট্রান্সকোডিং সীমা';

  @override
  String get clearAllArtworkButton => 'সব আর্টওয়ার্ক মুছবেন?';

  @override
  String get clearAllArtworkWarning =>
      'আপনি কি ডাউনলোড করা সব আর্টওয়ার্ক মুছে ফেলতে চান?';

  @override
  String get confirmClear => 'মোছার নিশ্চিতকরণ';

  @override
  String confirmClearMessage(String itemType) {
    return 'আপনি কি এই $itemType মুছে ফেলতে চান?';
  }

  @override
  String get uploadButton => 'আপলোড করবেন?';

  @override
  String get resolutionLabel => 'রেজোলিউশন: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'শুধু ইন্টারফেসের ভাষার আর্টওয়ার্ক দেখান';

  @override
  String get confirmClearAll => 'সব মোছার নিশ্চিতকরণ';

  @override
  String get imageUploadSuccess => 'ছবি সফলভাবে আপলোড হয়েছে!';

  @override
  String imageUploadFailed(String error) {
    return 'ছবি আপলোড করা যায়নি: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'ছবি সেট করা যায়নি: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'ছবি মুছে ফেলা যায়নি: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'সব আর্টওয়ার্ক মোছা যায়নি: $error';
  }

  @override
  String get yes => 'হ্যাঁ';

  @override
  String get posterCategory => 'পোস্টার';

  @override
  String get backdropsCategory => 'ব্যাকড্রপ';

  @override
  String get bannerCategory => 'ব্যানার';

  @override
  String get logoCategory => 'লোগো';

  @override
  String get thumbnailCategory => 'থাম্বনেইল';

  @override
  String get artCategory => 'আর্ট';

  @override
  String get discArtCategory => 'ডিস্ক আর্ট';

  @override
  String get screenshotCategory => 'স্ক্রিনশট';

  @override
  String get boxCoverCategory => 'বক্স কভার';

  @override
  String get boxRearCoverCategory => 'বক্সের পেছনের কভার';

  @override
  String get menuArtCategory => 'মেনু আর্ট';

  @override
  String get confirmItemPoster => 'পোস্টার';

  @override
  String get confirmItemBackdrop => 'ব্যাকড্রপ';

  @override
  String get confirmItemBanner => 'ব্যানার';

  @override
  String get confirmItemLogo => 'লোগো';

  @override
  String get confirmItemThumbnail => 'থাম্বনেইল';

  @override
  String get confirmItemArt => 'আর্ট';

  @override
  String get confirmItemDiscArt => 'ডিস্ক আর্ট';

  @override
  String get confirmItemScreenshot => 'স্ক্রিনশট';

  @override
  String get confirmItemBoxCover => 'বক্স কভার';

  @override
  String get confirmItemBoxRearCover => 'বক্সের পেছনের কভার';

  @override
  String get confirmItemMenuArt => 'মেনু আর্ট';

  @override
  String get resolutionAll => 'সব';

  @override
  String get resolutionHigh => 'উচ্চ (1080p+)';

  @override
  String get resolutionMedium => 'মাঝারি (720p)';

  @override
  String get resolutionLow => 'নিম্ন (<720p)';

  @override
  String get sources => 'উৎস';

  @override
  String get audiobookChapters => 'অধ্যায়';

  @override
  String get audiobookBookmarks => 'বুকমার্ক';

  @override
  String get audiobookNotes => 'নোট';

  @override
  String get audiobookQueue => 'কিউ';

  @override
  String get audiobookTimeline => 'টাইমলাইন';

  @override
  String get audiobookTimelineEmpty => 'টাইমলাইন খালি';

  @override
  String get audiobookFocusedTimeline => 'নির্দিষ্ট টাইমলাইন';

  @override
  String get audiobookExportBookmarks => 'বুকমার্ক এক্সপোর্ট করুন';

  @override
  String get audiobookExportNotes => 'নোট এক্সপোর্ট করুন';

  @override
  String get audiobookExportAll => 'সব এক্সপোর্ট করুন';

  @override
  String audiobookExportSuccess(String path) {
    return '$path-এ এক্সপোর্ট হয়েছে';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'এক্সপোর্ট ব্যর্থ হয়েছে: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'লিরিক্স';

  @override
  String get audiobookAddBookmark => 'বুকমার্ক যোগ করুন';

  @override
  String get audiobookAddNote => 'নোট যোগ করুন';

  @override
  String get audiobookEditNote => 'নোট সম্পাদনা করুন';

  @override
  String get audiobookNoteHint => 'এই মুহূর্তটির জন্য একটি নোট লিখুন';

  @override
  String get audiobookSleepTimer => 'স্লিপ টাইমার';

  @override
  String get audiobookSleepOff => 'বন্ধ';

  @override
  String get audiobookSleepEndOfChapter => 'অধ্যায়ের শেষে';

  @override
  String get audiobookSleepCustom => 'কাস্টম';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining বাকি';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count মিনিট',
      one: '১ মিনিট',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'প্লেব্যাকের গতি';

  @override
  String get audiobookRemainingTime => 'বাকি';

  @override
  String get audiobookElapsedTime => 'অতিবাহিত';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return '$seconds সেকেন্ড পেছনে';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return '$seconds সেকেন্ড সামনে';
  }

  @override
  String get audiobookPreviousChapter => 'পূর্ববর্তী অধ্যায়';

  @override
  String get audiobookNextChapter => 'পরবর্তী অধ্যায়';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'অধ্যায় $current / $total';
  }

  @override
  String get audiobookNoChapters => 'কোনো অধ্যায় নেই';

  @override
  String get audiobookNoBookmarks => 'এখনও কোনো বুকমার্ক নেই';

  @override
  String get audiobookNoNotes => 'এখনও কোনো নোট নেই';

  @override
  String audiobookBookmarkAdded(String position) {
    return '$position-এ বুকমার্ক যোগ হয়েছে';
  }

  @override
  String get audiobookSpeedReset => '1.0x-এ রিসেট করুন';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'সংরক্ষণ করুন';

  @override
  String get audiobookCancel => 'বাতিল করুন';

  @override
  String get audiobookDelete => 'মুছুন';

  @override
  String get subtitlePreferences => 'সাবটাইটেল পছন্দসমূহ';

  @override
  String get subtitlePreferencesDescription =>
      'সাবটাইটেলের মোড, ডিফল্ট ভাষা, চেহারা এবং রেন্ডারিং অপশন পরিবর্তন করুন।';

  @override
  String get subtitleRendering => 'সাবটাইটেল রেন্ডারিং';

  @override
  String get displayOptions => 'প্রদর্শন অপশন';

  @override
  String get releaseDateAscending => 'মুক্তির তারিখ (ঊর্ধ্বক্রম)';

  @override
  String get releaseDateDescending => 'মুক্তির তারিখ (নিম্নক্রম)';

  @override
  String get groupContributions => 'অবদান গ্রুপ করুন';

  @override
  String get groupMultipleRoles => 'একাধিক ভূমিকা একসাথে গ্রুপ করুন';

  @override
  String get libraryWriteAccessWarningTitle =>
      'লাইব্রেরি রাইট অ্যাক্সেস সতর্কতা';

  @override
  String get libraryWriteAccessHowToFix => 'যেভাবে সমাধান করবেন:';

  @override
  String get libraryWriteAccessFixSteps =>
      '১. সার্ভারে আপনার মিডিয়া লাইব্রেরি ফোল্ডারগুলোর জন্য Jellyfin সার্ভিস ইউজারকে (যেমন jellyfin বা Docker PUID/PGID) রাইট পারমিশন দিন।\n\n২. অথবা, আপনার Jellyfin Dashboard -> Libraries-এ যান, এই লাইব্রেরিটি সম্পাদনা করুন এবং \'Save artwork into media folders\' বন্ধ করে দিন, যাতে আর্টওয়ার্ক Jellyfin-এর নিজস্ব ডেটাবেসে সংরক্ষিত হয়।';

  @override
  String get dismiss => 'বন্ধ করুন';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'আপনার \'$libraryName\' লাইব্রেরিটি আর্টওয়ার্ক সরাসরি মিডিয়া ফোল্ডারে সংরক্ষণ করার জন্য কনফিগার করা আছে (\'Save artwork into media folders\' চালু রয়েছে)। কিন্তু Jellyfin রাইট অ্যাক্সেস পরীক্ষা করে দেখেছে যে এই ডিরেক্টরিতে ফাইল লেখার অনুমতি নেই:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'মনে হচ্ছে Jellyfin আর্টওয়ার্ক আপডেট করতে পারেনি। আপনার লাইব্রেরিটি আর্টওয়ার্ক সরাসরি মিডিয়া ফোল্ডারে সংরক্ষণ করার জন্য কনফিগার করা আছে (\'Save artwork into media folders\' চালু রয়েছে)। সাধারণত Jellyfin সার্ভার প্রসেসের আপনার মিডিয়া ডিরেক্টরিতে ফাইল লেখার অনুমতি না থাকলে এই ত্রুটি হয়।';

  @override
  String get externalLists => 'বাহ্যিক তালিকা';

  @override
  String get replay => 'আবার চালান';

  @override
  String get fileInformation => 'ফাইলের তথ্য';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'আকার: $size  •  ফরম্যাট: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'সব ($count) অডিও ট্র্যাক দেখান';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'সব ($count) সাবটাইটেল ট্র্যাক দেখান';
  }

  @override
  String get checkingDirectPlay => 'Direct Play সক্ষমতা পরীক্ষা করা হচ্ছে...';

  @override
  String get directPlayCapabilityLabel => 'Direct Play সক্ষমতা: ';

  @override
  String get forced => 'ফোর্সড';

  @override
  String get transcodeContainerNotSupported =>
      'কন্টেইনার ফরম্যাটটি প্লেয়ারে সমর্থিত নয়।';

  @override
  String get transcodeVideoCodecNotSupported => 'ভিডিও কোডেক সমর্থিত নয়।';

  @override
  String get transcodeAudioCodecNotSupported => 'অডিও কোডেক সমর্থিত নয়।';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'সাবটাইটেল ফরম্যাট সমর্থিত নয় (বার্ন করা প্রয়োজন)।';

  @override
  String get transcodeAudioProfileNotSupported => 'অডিও প্রোফাইল সমর্থিত নয়।';

  @override
  String get transcodeVideoProfileNotSupported => 'ভিডিও প্রোফাইল সমর্থিত নয়।';

  @override
  String get transcodeVideoLevelNotSupported => 'ভিডিও লেভেল সমর্থিত নয়।';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'এই ডিভাইসে ভিডিও রেজোলিউশনটি সমর্থিত নয়।';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'ভিডিও বিট ডেপথ সমর্থিত নয়।';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'ভিডিও ফ্রেমরেট সমর্থিত নয়।';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'ফাইলের বিটরেট প্লেয়ারের স্ট্রিমিং সীমা ছাড়িয়ে গেছে।';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'ভিডিও বিটরেট স্ট্রিমিং সীমা ছাড়িয়ে গেছে।';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'অডিও বিটরেট স্ট্রিমিং সীমা ছাড়িয়ে গেছে।';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'অডিও চ্যানেলের সংখ্যা সমর্থিত নয়।';

  @override
  String get sortAlphabetical => 'বর্ণানুক্রমিক';

  @override
  String get sortReleaseAscending => 'মুক্তির ক্রম (ঊর্ধ্বক্রম)';

  @override
  String get sortReleaseDescending => 'মুক্তির ক্রম (নিম্নক্রম)';

  @override
  String get sortCustomDragDrop => 'কাস্টম (ড্র্যাগ-অ্যান্ড-ড্রপ)';

  @override
  String get playlistSortOptions => 'প্লেলিস্ট সাজানোর অপশন';

  @override
  String get resetSort => 'সাজানো রিসেট করুন';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode আবার দেখুন';
  }

  @override
  String get rewatchPlaylist => 'প্লেলিস্ট আবার দেখুন';

  @override
  String get noSubtitlesFound => 'কোনো সাবটাইটেল পাওয়া যায়নি।';

  @override
  String get adminControls => 'অ্যাডমিন নিয়ন্ত্রণ';

  @override
  String get impellerRendering => 'রেন্ডারিং ইঞ্জিন (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller হলো Flutter-এর আধুনিক GPU রেন্ডারার, যা আরও মসৃণ অ্যানিমেশন ও কম আটকানো নিশ্চিত করে। কিছু টিভি বক্স ও পুরোনো GPU-তে এটি গ্লিচ বা কালো ভিডিওর কারণ হতে পারে; এমন হলে এটি বন্ধ করে দিন। স্বয়ংক্রিয় আপনার ডিভাইসের জন্য সেরা ডিফল্টটি বেছে নেয়। প্রয়োগ করতে Moon TV রিস্টার্ট করুন।';

  @override
  String get impellerAuto => 'স্বয়ংক্রিয়';

  @override
  String get impellerOn => 'চালু';

  @override
  String get impellerOff => 'বন্ধ';

  @override
  String get impellerRestartTitle => 'রিস্টার্ট প্রয়োজন';

  @override
  String get impellerRestartMessage =>
      'রেন্ডারিং ইঞ্জিন পরিবর্তন করতে Moon TV রিস্টার্ট করা প্রয়োজন। এখন অ্যাপটি বন্ধ করে আবার চালু করলে পরিবর্তনটি প্রয়োগ হবে।';

  @override
  String get impellerCloseNow => 'এখনই অ্যাপ বন্ধ করুন';

  @override
  String get adminRefreshLibrary => 'লাইব্রেরি রিফ্রেশ করুন';

  @override
  String get adminRefreshAllLibraries => 'সব লাইব্রেরি রিফ্রেশ করুন';

  @override
  String get adminRepoSortDateOldest => 'যোগ করার তারিখ (পুরোনো আগে)';

  @override
  String get adminRepoSortDateNewest => 'যোগ করার তারিখ (নতুন আগে)';

  @override
  String get adminRepoSortNameAsc => 'বর্ণানুক্রমিক (A থেকে Z)';

  @override
  String get adminRepoSortNameDesc => 'বর্ণানুক্রমিক (Z থেকে A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'সার্ভার অ্যানালিটিক্স লোড হচ্ছে... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'উৎসের সাথে মিলিয়ে';

  @override
  String get imdbTop250Movies => 'IMDb-র সেরা ২৫০ সিনেমা';

  @override
  String get imdbTop250TvShows => 'IMDb-র সেরা ২৫০ টিভি শো';

  @override
  String get imdbMostPopularMovies => 'IMDb-র সবচেয়ে জনপ্রিয় সিনেমা';

  @override
  String get imdbMostPopularTvShows => 'IMDb-র সবচেয়ে জনপ্রিয় টিভি শো';

  @override
  String get imdbLowestRatedMovies => 'IMDb-র সর্বনিম্ন রেটিং পাওয়া সিনেমা';

  @override
  String get imdbTopEnglishMovies => 'IMDb-র সেরা রেটিং পাওয়া ইংরেজি সিনেমা';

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
