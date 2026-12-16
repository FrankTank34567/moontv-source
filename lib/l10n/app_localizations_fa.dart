// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'ترجیحات حساب';

  @override
  String get interfaceLanguage => 'زبان رابط کاربری';

  @override
  String get systemLanguageDefault => 'پیش‌فرض سیستم';

  @override
  String get signIn => 'وارد شوید';

  @override
  String get empty => 'خالی';

  @override
  String connectingToServer(String serverName) {
    return 'در حال اتصال به $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'رمز عبور';

  @override
  String get username => 'نام کاربری';

  @override
  String get email => 'ایمیل';

  @override
  String get quickConnectInstruction =>
      'این کد را در داشبورد وب سرور خود وارد کنید:';

  @override
  String get waitingForAuthorization => 'در انتظار مجوز...';

  @override
  String get back => 'بازگشت';

  @override
  String get serverUnavailable => 'سرور در دسترس نیست';

  @override
  String get loginFailed => 'ورود ناموفق بود';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect در دسترس نیست: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect در دسترس نیست ($status): $detail';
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
  String get whosWatching => 'چه کسی تماشا می کند؟';

  @override
  String get addUser => 'افزودن کاربر';

  @override
  String get selectServer => 'سرور را انتخاب کنید';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV نسخه $version';
  }

  @override
  String get savedServers => 'سرورهای ذخیره شده';

  @override
  String get discoveredServers => 'سرورهای کشف شده';

  @override
  String get noneFound => 'هیچ کدام پیدا نشد';

  @override
  String get unableToConnectToServer => 'امکان اتصال به سرور وجود ندارد';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'افزودن سرور';

  @override
  String get embyConnect => 'Emby وصل شوید';

  @override
  String get removeServer => 'سرور را حذف کنید';

  @override
  String removeServerConfirmation(String serverName) {
    return '\"$serverName\" از سرورهای شما حذف شود؟';
  }

  @override
  String get cancel => 'لغو کنید';

  @override
  String get remove => 'حذف';

  @override
  String get connectToServer => 'به سرور متصل شوید';

  @override
  String get serverAddress => 'آدرس سرور';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'اتصال';

  @override
  String get secureStorageUnavailable => 'فضای ذخیره‌سازی امن در دسترس نیست';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV نمی‌تواند به کلید سیستم شما دسترسی پیدا کند. ورود به سیستم می‌تواند ادامه یابد، اما ذخیره رمز ایمن ممکن است تا زمانی که قفل کلید باز نشود، در دسترس نباشد.';

  @override
  String get ok => 'باشه';

  @override
  String get settingsAppearanceTheme => 'تم برنامه';

  @override
  String get detailScreenStyle => 'سبک صفحه جزئیات';

  @override
  String get detailScreenStyleSubtitle =>
      'کلاسیک همان چیدمان وسط‌چین اصلی Moon TV است. مدرن یک چیدمان سینمایی واکنش‌گراست.';

  @override
  String get detailScreenStyleMoonfin => 'کلاسیک';

  @override
  String get detailScreenStyleModern => 'مدرن';

  @override
  String get expandedTabs => 'برگه‌های گسترده';

  @override
  String get expandedTabsSubtitle =>
      'محتوای هر برگه هنگام مرور برگه‌ها به‌طور خودکار نمایش داده می‌شود. برای باز و بستن دستی هر برگه، این گزینه را خاموش کنید.';

  @override
  String get showTechnicalDetails => 'نمایش جزئیات فنی؟';

  @override
  String get showTechnicalDetailsSubtitle =>
      'نمایش کدک، وضوح و اطلاعات جریان در خلاصه بنر';

  @override
  String get recommendationSystem => 'سیستم پیشنهاد';

  @override
  String get recommendationSystemSubtitle =>
      'از الگوریتم کتابخانه محلی Moon TV Recommends یا سنجه‌های شباهت آنلاین TMDb استفاده کنید. توجه: پیشنهادهای آنلاین نیاز دارند که «کشف کنید» راه‌اندازی شده باشد.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV Recommends';

  @override
  String get recommendationSystemTmdb => 'شباهت TMDb';

  @override
  String get recommendationsApplyParentalRatingCap => 'اعمال سقف رده‌بندی سنی؟';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'محدود کردن پیشنهادهای Moon TV Recommends بر اساس رده‌بندی سنی رسانه هدف';

  @override
  String get interfaceStyle => 'سبک رابط کاربری';

  @override
  String get interfaceStyleSubtitle =>
      'خودکار با دستگاه شما هماهنگ می‌شود. برای اعمال اجباری یک ظاهر، Apple یا Material را انتخاب کنید.';

  @override
  String get interfaceStyleAutomatic => 'خودکار';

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
  String get glassQuality => 'کیفیت شیشه';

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
      'خودکار بهترین جلوه شیشه‌ای را برای این دستگاه انتخاب می‌کند. کامل محوشدگی واقعی را اعمال می‌کند؛ کاهش‌یافته از شیشه‌ای سبک استفاده می‌کند که در مصرف GPU صرفه‌جویی می‌کند.';

  @override
  String get glassQualityAuto => 'خودکار';

  @override
  String get glassQualityFull => 'کامل';

  @override
  String get glassQualityReduced => 'کاهش‌یافته';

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
      'جابه‌جایی بین Moonfin و Neon Pulse بدون راه‌اندازی مجدد برنامه';

  @override
  String get customThemeTitle => 'تم سفارشی';

  @override
  String get customThemeSubtitle =>
      'تم‌های سفارشی عناصر بصری را در سراسر Moon TV تغییر می‌دهند. یکی از این گزینه‌ها را متناسب با سلیقه خود انتخاب کنید.';

  @override
  String get keyboardPreferSystemIme => 'صفحه کلید سیستم را ترجیح دهید';

  @override
  String get keyboardPreferSystemImeDescription =>
      'از روش ورودی دستگاه خود به طور پیش فرض برای وارد کردن متن استفاده کنید';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'کلاسیک';

  @override
  String get themeMoonfinSubtitle => 'پیش‌فرض اصلی و ساده.';

  @override
  String get themeNeonPulse => 'نئون پالس';

  @override
  String get themeNeonPulseSubtitle =>
      'استایل سینت ویو با درخشش سرخابی، متن فیروزه‌ای و کنتراست کروم قوی‌تر';

  @override
  String get themeGlass => 'شیشه';

  @override
  String get themeGlassSubtitle =>
      'استایل شیشه مایع با پس‌زمینه گرادیانی متحرک، سطوح مات و رنگ تأکیدی آبی Apple';

  @override
  String get theme8BitHero => 'قهرمان 8-بیتی';

  @override
  String get theme8BitHeroSubtitle =>
      'استایل پیکسل‌آرت رترو با پالت درشت، حاشیه‌های بلوکی، سایه‌های تیز و فونت پیکسلی';

  @override
  String get embyConnectSignInSubtitle => 'با اکانت Connect Emby خود وارد شوید';

  @override
  String get emailOrUsername => 'ایمیل یا نام کاربری';

  @override
  String get selectAServer => 'یک سرور را انتخاب کنید';

  @override
  String get tryAgain => 'دوباره امتحان کنید';

  @override
  String get noLinkedServers =>
      'هیچ سروری به این حساب Emby پیوند داده نشده است';

  @override
  String get invalidEmbyConnectCredentials => 'نامعتبر Emby اعتبارنامه اتصال';

  @override
  String get invalidEmbyConnectLogin =>
      'نام کاربری یا رمز عبور Emby نامعتبر است';

  @override
  String get embyConnectExchangeNotSupported =>
      'سرور Emby تبادل تبادل را پشتیبانی نمی‌کند';

  @override
  String get embyConnectNetworkError =>
      'خطای شبکه هنگام تماس با Emby اتصال یا سرور انتخابی';

  @override
  String get loadingLinkedServers => 'در حال بارگیری سرورهای مرتبط...';

  @override
  String get connectingToServerEllipsis => 'در حال اتصال به سرور...';

  @override
  String get noReachableAddress => 'آدرس قابل دسترسی ارائه نشده است';

  @override
  String get invalidServerExchangeResponse =>
      'پاسخ نامعتبر از نقطه پایانی تبادل سرور';

  @override
  String unableToConnectTo(String target) {
    return 'اتصال به $target ممکن نیست';
  }

  @override
  String get exitApp => 'از Moon TV خارج شوید؟';

  @override
  String get exitAppConfirmation => 'آیا مطمئن هستید که می خواهید خارج شوید؟';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'خارج شوید';

  @override
  String get gameMenu => 'منو';

  @override
  String get gamePaused => 'متوقف شده';

  @override
  String get gameSaveState => 'ذخیره وضعیت';

  @override
  String get games => 'بازی‌ها';

  @override
  String get gameLoadState => 'بارگذاری وضعیت';

  @override
  String get gameFastForward => 'جلو بردن سریع';

  @override
  String get gameEmulatorSettings => 'تنظیمات شبیه‌ساز';

  @override
  String get gameNoCoreOptions => 'این هسته گزینه قابل تنظیمی ندارد.';

  @override
  String get gameHoldToOpenMenu => 'برای باز کردن منو نگه دارید';

  @override
  String get gamePlaybackUnsupported =>
      'اجرای بازی هنوز روی این دستگاه پشتیبانی نمی‌شود.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'هیچ ردیف خانه بارگیری نشد';

  @override
  String get noHomeRowsHint =>
      'سعی کنید بخش‌های فعال خانه را به‌روزرسانی یا کاهش دهید.';

  @override
  String get retryHomeRows => 'سطرهای صفحه اصلی را دوباره امتحان کنید';

  @override
  String get guide => 'راهنما';

  @override
  String get recordings => 'ضبط‌ها';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'برنامه ریزی کنید';

  @override
  String get noItemsFound => 'هیچ موردی یافت نشد';

  @override
  String get home => 'صفحه اصلی';

  @override
  String get browseAll => 'مرور همه';

  @override
  String get genres => 'ژانرها';

  @override
  String get collectionPlaceholder => 'موارد مجموعه در اینجا ظاهر می شوند';

  @override
  String get browseByLetter => 'مرور بر اساس نامه';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'مرور بر اساس حروف الفبا در اینجا ظاهر می شود';

  @override
  String get suggestions => 'پیشنهادات';

  @override
  String get suggestionsPlaceholder => 'موارد پیشنهادی در اینجا ظاهر می شوند';

  @override
  String get failedToLoadLibraries => 'کتابخانه ها بارگیری نشد';

  @override
  String get noLibrariesFound => 'هیچ کتابخانه ای یافت نشد';

  @override
  String get library => 'کتابخانه';

  @override
  String get displaySettings => 'تنظیمات نمایش';

  @override
  String get allGenres => 'همه ژانرها';

  @override
  String get noGenresFound => 'هیچ ژانری پیدا نشد';

  @override
  String failedToLoadFolderError(String error) {
    return 'پوشه بارگیری نشد: $error';
  }

  @override
  String get thisFolderIsEmpty => 'این پوشه خالی است';

  @override
  String itemCountLabel(int count) {
    return '$count موارد';
  }

  @override
  String get failedToLoadFavorites => 'موارد دلخواه بارگیری نشد';

  @override
  String get retry => 'دوباره امتحان کنید';

  @override
  String get noFavoritesYet => 'هنوز موارد دلخواه وجود ندارد';

  @override
  String get favorites => 'موارد دلخواه';

  @override
  String totalCountItems(int count) {
    return '$count موارد';
  }

  @override
  String get continuing => 'ادامه دارد';

  @override
  String get ended => 'پایان یافت';

  @override
  String get sortAndFilter => 'مرتب سازی و فیلتر کردن';

  @override
  String get sortBy => 'مرتب سازی بر اساس';

  @override
  String get display => 'نمایش';

  @override
  String get small => 'کوچک';

  @override
  String get medium => 'متوسط';

  @override
  String get large => 'بزرگ';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name - ​​ژانرها';
  }

  @override
  String get views => 'بازدیدها';

  @override
  String get albums => 'آلبوم ها';

  @override
  String get albumArtists => 'هنرمندان آلبوم';

  @override
  String get artists => 'هنرمندان';

  @override
  String get bookmarks => 'نشانک ها';

  @override
  String get noSavedBookmarks =>
      'هنوز هیچ نشانک ذخیره ای برای این عنوان وجود ندارد.';

  @override
  String get openBook => 'کتاب را باز کنید';

  @override
  String get chapter => 'فصل';

  @override
  String get page => 'صفحه';

  @override
  String get bookmark => 'نشانک';

  @override
  String get justNow => 'همین الان';

  @override
  String minutesAgo(int count) {
    return '$count دقیقه پیش';
  }

  @override
  String hoursAgo(int count) {
    return '$count ساعت قبل';
  }

  @override
  String daysAgo(int count) {
    return '$count روز قبل';
  }

  @override
  String get discoverySubjects => 'موضوعات کشفی';

  @override
  String get pickDiscoverySubjects =>
      'انتخاب کنید که کدام موضوع فیدها در Discover نمایش داده شود.';

  @override
  String get apply => 'اعمال';

  @override
  String get openLink => 'پیوند را باز کنید';

  @override
  String get scanWithYourPhone => 'با گوشی خود اسکن کنید';

  @override
  String get audiobookGenres => 'ژانرهای کتاب صوتی';

  @override
  String get pickAudiobookGenres =>
      'انتخاب کنید کدام ژانرها در Audiobook Discover نمایش داده شوند.';

  @override
  String get discoverAudiobooks => 'کتاب های صوتی را کشف کنید';

  @override
  String get librivoxDescription => 'عناوین محبوب دامنه عمومی از LibriVox.';

  @override
  String titlesCount(int count) {
    return 'عناوین $count';
  }

  @override
  String get scrollLeft => 'به سمت چپ حرکت کنید';

  @override
  String get scrollRight => 'به سمت راست پیمایش کنید';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'در حال حاضر این ژانر بارگیری نشد.';

  @override
  String get continueReading => 'به خواندن ادامه دهید';

  @override
  String get savedHighlights => 'نکات برجسته ذخیره شده';

  @override
  String get continueListening => 'به گوش دادن ادامه دهید';

  @override
  String get listen => 'گوش کن';

  @override
  String get resume => 'ادامه';

  @override
  String get failedToLoadLibrary => 'کتابخانه بارگیری نشد';

  @override
  String get popularNow => 'محبوب در حال حاضر';

  @override
  String get savedForLater => 'ذخیره شده برای بعد';

  @override
  String get topListens => 'برترین ها';

  @override
  String get unreadDiscoveries => 'اکتشافات خوانده نشده';

  @override
  String get pickUpAgain => 'دوباره انتخاب کنید';

  @override
  String get bookHighlightsDescription =>
      'کتاب‌های شما با نکات برجسته، موارد دلخواه یا پیشرفت خواندن.';

  @override
  String get handPickedFromLibrary => 'دستچین شده از کتابخانه شما.';

  @override
  String get handPickedFromListeningQueue =>
      'به صورت دستی از صف شنیداری شما انتخاب شده است.';

  @override
  String get booksWithHighlights =>
      'کتاب هایی با نکات برجسته، موارد دلخواه یا پیشرفت خواندن.';

  @override
  String get jumpBackNarration => 'بدون شکار مکان خود به روایت برگردید.';

  @override
  String get unreadBooksReady =>
      'کتاب های خوانده نشده آماده برای ساعت آرام بعدی.';

  @override
  String get quickAccessFavorites =>
      'دسترسی سریع به کتاب‌هایی که مدام به آنها سر می‌زنید.';

  @override
  String get searchAudiobooks => 'جستجوی کتاب های صوتی';

  @override
  String get searchYourLibrary => 'کتابخانه خود را جستجو کنید';

  @override
  String get pickUpStory => 'داستان را از جایی که متوقف کردید ادامه دهید';

  @override
  String get savedPlacesChapters => 'مکان های ذخیره شده و فصل های ناتمام شما';

  @override
  String authorsCount(int count) {
    return '$count نویسندگان';
  }

  @override
  String genresCount(int count) {
    return 'ژانرهای $count';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% تکمیل شد';
  }

  @override
  String get readyWhenYouAre => 'آماده وقتی که هستید';

  @override
  String get details => 'جزئیات';

  @override
  String get listeningRoom => 'اتاق گوش دادن';

  @override
  String get bookmarksAndProgress => 'نشانک‌ها و پیشرفت';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'عناوین $count برای خواندن در ابتدا مرتب شده اند.';
  }

  @override
  String get titles => 'عناوین';

  @override
  String get allTitles => 'همه عناوین';

  @override
  String get authors => 'نویسندگان';

  @override
  String get browseByAuthor => 'مرور بر اساس نویسنده';

  @override
  String get browseByGenre => 'مرور بر اساس ژانر';

  @override
  String get discover => 'کشف کنید';

  @override
  String get trendingTitlesOpenLibrary =>
      'عناوین پرطرفدار بر اساس موضوع از Open Library.';

  @override
  String get noBookmarkedItems => 'هنوز هیچ مورد نشانک گذاری شده ای وجود ندارد';

  @override
  String get nothingMatchesSection =>
      'هنوز چیزی با این بخش مطابقت ندارد. برگه دیگری را امتحان کنید یا پس از پایان همگام سازی کتابخانه برگردید.';

  @override
  String noLabelFound(String label) {
    return '$label یافت نشد';
  }

  @override
  String get folder => 'پوشه';

  @override
  String get filters => 'فیلترها';

  @override
  String get readingStatus => 'وضعیت خواندن';

  @override
  String get playedStatus => 'وضعیت پخش شده';

  @override
  String get readStatus => 'بخوانید';

  @override
  String get watched => 'تماشا شده';

  @override
  String get unwatched => 'تماشا نشده';

  @override
  String get seriesStatus => 'وضعیت سریال';

  @override
  String get allLibraries => 'همه کتابخانه ها';

  @override
  String get books => 'کتاب ها';

  @override
  String get latestBooks => 'جدیدترین کتاب‌ها';

  @override
  String get latestAudiobooks => 'جدیدترین کتاب‌های صوتی';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کتاب',
      one: '1 کتاب',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'کتاب';

  @override
  String get bookFormatAudiobook => 'کتاب صوتی';

  @override
  String bookPercentRead(int percent) {
    return '$percent% خوانده شده';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time باقی‌مانده';
  }

  @override
  String get bookHeroRead => 'خواندن';

  @override
  String get bookHeroListen => 'شنیدن';

  @override
  String get author => 'نویسنده';

  @override
  String get unknownAuthor => 'نویسنده ناشناس';

  @override
  String get uncategorized => 'دسته بندی نشده';

  @override
  String get overview => 'نمای کلی';

  @override
  String get noLibrivoxDescription =>
      'هنوز هیچ توضیحی توسط LibriVox برای این عنوان ارائه نشده است.';

  @override
  String get readers => 'خوانندگان';

  @override
  String get openLinks => 'پیوندها را باز کنید';

  @override
  String get librivoxPage => 'صفحه LibriVox';

  @override
  String get internetArchive => 'آرشیو اینترنت';

  @override
  String get rssFeed => 'فید RSS';

  @override
  String get downloadZip => 'زیپ را دانلود کنید';

  @override
  String sectionCountLabel(int count) {
    return 'بخش‌های $count';
  }

  @override
  String get noOpenLibraryOverview =>
      'هنوز نمای کلی از Open Library برای این عنوان موجود نیست.';

  @override
  String get subjects => 'موضوعات';

  @override
  String get all => 'همه';

  @override
  String booksCount(int count) {
    return '$count کتاب';
  }

  @override
  String get couldNotLoadSubject =>
      'در حال حاضر نمی توان این موضوع را بارگیری کرد.';

  @override
  String get audiobookDetails => 'جزئیات کتاب صوتی';

  @override
  String authorsCountTitle(int count) {
    return '$count نویسندگان';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کتاب صوتی',
      one: '1 کتاب صوتی',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'فهرست آهنگ';

  @override
  String get itemListPlaceholder => 'لیست موارد در اینجا ظاهر می شود';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'حذف';

  @override
  String get save => 'ذخیره';

  @override
  String get moreLikeThis => 'بیشتر شبیه این';

  @override
  String get castAndCrew => 'بازیگران و خدمه';

  @override
  String get collection => 'مجموعه';

  @override
  String get episodes => 'اپیزودها';

  @override
  String get seasons => 'فصل‌ها';

  @override
  String get chapters => 'فصل ها';

  @override
  String get features => 'ویژگی ها';

  @override
  String get movies => 'فیلم ها';

  @override
  String get musicVideos => 'موزیک ویدیوها';

  @override
  String get series => 'سریال‌ها';

  @override
  String get other => 'دیگر';

  @override
  String get discography => 'دیسکوگرافی';

  @override
  String get similarArtists => 'هنرمندان مشابه';

  @override
  String get tableOfContents => 'فهرست مطالب';

  @override
  String get tracklist => 'فهرست آهنگ';

  @override
  String discNumber(int number) {
    return 'دیسک $number';
  }

  @override
  String get biography => 'بیوگرافی';

  @override
  String get authorDetails => 'مشخصات نویسنده';

  @override
  String get noOverviewAvailable =>
      'هنوز نمای کلی برای این عنوان در دسترس نیست.';

  @override
  String get noBiographyAvailable => 'بیوگرافی برای این نویسنده موجود نیست.';

  @override
  String get noBooksFound => 'هیچ کتابی برای این نویسنده یافت نشد.';

  @override
  String get unableToLoadAuthorDetails =>
      'بارگیری جزئیات نویسنده در حال حاضر ممکن نیست.';

  @override
  String firstPublished(int year) {
    return 'اولین بار منتشر شد $year';
  }

  @override
  String published(int year) {
    return 'منتشر شده $year';
  }

  @override
  String get publicationDateUnknown => 'تاریخ انتشار نامعلوم';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فصل',
      one: '1 فصل',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'پایان در $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'موارد';

  @override
  String get extras => 'موارد اضافی';

  @override
  String get behindTheScenes => 'پشت صحنه';

  @override
  String get deletedScenes => 'صحنه‌های حذف‌شده';

  @override
  String get featurettes => 'ویژه‌برنامه‌ها';

  @override
  String get interviews => 'مصاحبه‌ها';

  @override
  String get scenes => 'صحنه‌ها';

  @override
  String get shorts => 'فیلم‌های کوتاه';

  @override
  String timeRemaining(String time) {
    return '$time باقی‌مانده';
  }

  @override
  String endsIn(String time) {
    return '$time تا پایان';
  }

  @override
  String get view => 'مشاهده کنید';

  @override
  String get resumeReading => 'ادامه خواندن';

  @override
  String get read => 'بخوانید';

  @override
  String resumeFrom(String position) {
    return 'رزومه از $position';
  }

  @override
  String get startOver => 'شروع دوباره';

  @override
  String get restart => 'راه اندازی مجدد';

  @override
  String get readOffline => 'آفلاین بخوانید';

  @override
  String get playOffline => 'بازی آفلاین';

  @override
  String get audio => 'صوتی';

  @override
  String get subtitles => 'زیرنویس';

  @override
  String get version => 'نسخه';

  @override
  String get cast => 'ارسال به دستگاه';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'تریلر';

  @override
  String get finished => 'تمام شد';

  @override
  String get unread => 'خوانده نشده';

  @override
  String get favorited => 'مورد علاقه';

  @override
  String get favorite => 'مورد علاقه';

  @override
  String get playlist => 'لیست پخش';

  @override
  String get downloaded => 'دانلود شد';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'دانلود همه';

  @override
  String get download => 'دانلود کنید';

  @override
  String get deleteDownloaded => 'حذف دانلود شده';

  @override
  String get goToSeries => 'به سریال بروید';

  @override
  String get editMetadata => 'ویرایش متادیتا';

  @override
  String get less => 'کمتر';

  @override
  String get more => 'بیشتر';

  @override
  String get deleteItem => 'حذف مورد';

  @override
  String get deletePlaylist => 'حذف لیست پخش';

  @override
  String get deletePlaylistMessage => 'این لیست پخش از سرور حذف شود؟';

  @override
  String get deleteItemMessage => 'این مورد از سرور حذف شود؟';

  @override
  String get failedToDeletePlaylist => 'لیست پخش حذف نشد';

  @override
  String get failedToDeleteItem => 'مورد حذف نشد';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'تغییر نام لیست پخش';

  @override
  String get playlistName => 'نام لیست پخش';

  @override
  String get deleteDownloadedAlbum => 'حذف آلبوم دانلود شده';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'آهنگ های دانلود شده برای \"$title\" حذف شود؟';
  }

  @override
  String get downloadedTracksDeleted => 'آهنگ های دانلود شده حذف شدند';

  @override
  String get downloadedTracksDeleteFailed =>
      'برخی از آهنگ های دانلود شده حذف نشدند';

  @override
  String get noTracksLoaded => 'هیچ آهنگی بارگیری نشده است';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'هیچ $itemLabel بارگیری نشده است';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'در حال دانلود $title ($count موارد)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'آیا مطمئن هستید که می خواهید \"$name\" را از سرور حذف کنید؟ این عمل قابل لغو نیست.';
  }

  @override
  String get itemDeleted => 'مورد حذف شد';

  @override
  String get noPlayableTrailerFound => 'تریلر قابل پخش یافت نشد.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'قالب کتاب پشتیبانی نشده: .$extension';
  }

  @override
  String get audioTrack => 'آهنگ صوتی';

  @override
  String get subtitleTrack => 'آهنگ زیرنویس';

  @override
  String get none => 'هیچ‌کدام';

  @override
  String get downloadSubtitlesLabel => 'دانلود زیرنویس ...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'با استفاده از افزونه OpenSubtitles جستجو کنید';

  @override
  String get downloadSubtitles => 'دانلود زیرنویس';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'زیرنویس انتخاب شده نامعتبر است.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'زیرنویس دانلود و انتخاب شد: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'زیرنویس دانلود شد ممکن است زمانی که Jellyfin مورد را تازه می‌کند ظاهر شود.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'هیچ زیرنویس از راه دور برای $language یافت نشد.';
  }

  @override
  String get selectVersion => 'نسخه را انتخاب کنید';

  @override
  String versionNumber(int number) {
    return 'نسخه $number';
  }

  @override
  String get downloadAllQuality => 'دانلود همه - با کیفیت';

  @override
  String get downloadQuality => 'کیفیت دانلود';

  @override
  String get originalFileNoReencoding => 'فایل اصلی، بدون رمزگذاری مجدد';

  @override
  String get originalFilesNoReencoding => 'فایل های اصلی، بدون رمزگذاری مجدد';

  @override
  String get noEpisodesLoaded => 'هیچ قسمتی بارگذاری نشده است';

  @override
  String downloadingItem(String name, String quality) {
    return 'در حال دانلود $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'حذف فایل های دانلود شده';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'فایل‌های محلی برای $typeLabel حذف شود؟\n\nبا این کار فضای ذخیره سازی آزاد می شود. بعدا می توانید دوباره دانلود کنید.';
  }

  @override
  String get downloadedFilesDeleted => 'فایل های دانلود شده حذف شدند';

  @override
  String get failedToDeleteFiles => 'فایل ها حذف نشد';

  @override
  String get deleteFiles => 'حذف فایل ها';

  @override
  String get director => 'کارگردان';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'کارگردانان';

  @override
  String get writer => 'نویسنده';

  @override
  String get writers => 'نویسندگان';

  @override
  String get studio => 'استودیو';

  @override
  String studioMoreCount(int count) {
    return '+$count بیشتر';
  }

  @override
  String totalEpisodes(int count) {
    return '$count قسمت‌ها';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'قسمت $number';
  }

  @override
  String chapterNumber(int number) {
    return 'فصل $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطعه',
      one: '1 قطعه',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فصل',
      one: '1 فصل',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'متولد $date';
  }

  @override
  String died(String date) {
    return 'درگذشت $date';
  }

  @override
  String age(int age) {
    return 'سن $age';
  }

  @override
  String get showLess => 'نمایش کمتر';

  @override
  String get readMore => 'ادامه مطلب';

  @override
  String get shuffle => 'پخش تصادفی';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'پخش تصادفی همه موسیقی‌ها';

  @override
  String get carSignInPrompt => 'در گوشی خود وارد Moon TV شوید';

  @override
  String get carServerUnreachable => 'دسترسی به سرور شما ممکن نیست';

  @override
  String downloadsCount(int count) {
    return '$count دانلودها';
  }

  @override
  String get perfectMatch => 'تطابق کامل';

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
    return '$count کانال';
  }

  @override
  String get mono => 'مونو';

  @override
  String get stereo => 'استریو';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'زیرنویس از راه دور $action به مجوز مدیریت زیرنویس Jellyfin برای این کاربر نیاز دارد.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return '$action زیرنویس ممکن نشد: این عنوان پیدا نشد.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'زیرنویس از راه دور $action ناموفق بود: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return '$action زیرنویس در حال حاضر ممکن نشد. کمی بعد دوباره امتحان کنید.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'زیرنویس‌های راه دور $action انجام نشد.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'همه قسمت های دانلود شده برای \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'تمام قسمت های دانلود شده در این فصل';

  @override
  String get stillWatching => 'هنوز در حال تماشای؟';

  @override
  String get unableToLoadTrailerStream => 'بارگیری جریان تریلر ممکن نیست.';

  @override
  String get trailerTimedOut => 'مهلت تریلر هنگام بارگیری تمام شد.';

  @override
  String get playbackFailedForTrailer => 'پخش این تریلر ناموفق بود.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'ارسال محتوا در حین پخش آفلاین در دسترس نیست.';

  @override
  String castActionFailed(String label, String error) {
    return '$label اقدام انجام نشد: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'تنظیم صدا پخش انجام نشد: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label کنترل‌ها';
  }

  @override
  String get deviceVolume => 'میزان صدای دستگاه';

  @override
  String get unavailable => 'در دسترس نیست';

  @override
  String get syncPosition => 'موقعیت همگام سازی';

  @override
  String stopCast(String label) {
    return 'توقف $label';
  }

  @override
  String get queueIsEmpty => 'صف خالی است';

  @override
  String trackNumber(int number) {
    return 'پیگیری $number';
  }

  @override
  String get remotePlayback => 'پخش از راه دور';

  @override
  String get castingToGoogleCast => 'ارسال به Google Cast';

  @override
  String get castingViaAirPlay => 'ارسال از طریق AirPlay';

  @override
  String get castingViaDlna => 'ارسال از طریق DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds ثانیه';
  }

  @override
  String get longPressToUnlock => 'برای باز کردن قفل، طولانی فشار دهید';

  @override
  String get off => 'خاموش';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'خودکار';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps مگابیت بر ثانیه';
  }

  @override
  String get bitrateOverride => 'لغو نرخ بیت';

  @override
  String get audioDelay => 'تاخیر صوتی';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'تاخیر در زیرنویس';

  @override
  String get reset => 'بازنشانی';

  @override
  String get playbackInformation => 'اطلاعات پخش';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'پخش';

  @override
  String get playMethod => 'روش بازی';

  @override
  String get directPlay => 'پخش مستقیم';

  @override
  String get transcoding => 'رمزگذاری';

  @override
  String get transcodeReasons => 'دلایل Transcode';

  @override
  String get player => 'پخش‌کننده';

  @override
  String get container => 'ظرف';

  @override
  String get bitrate => 'میزان بیت';

  @override
  String get video => 'ویدئو';

  @override
  String get resolution => 'قطعنامه';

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
  String get codec => 'کدک';

  @override
  String get videoBitrate => 'میزان بیت ویدیو';

  @override
  String get track => 'قطعه';

  @override
  String get channels => 'کانال ها';

  @override
  String get audioBitrate => 'میزان بیت صدا';

  @override
  String get sampleRate => 'نرخ نمونه';

  @override
  String get format => 'قالب';

  @override
  String get type => 'تایپ کنید';

  @override
  String get external => 'خارجی';

  @override
  String get embedded => 'تعبیه شده است';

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
    return 'خطای جلسه $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'جزئیات کتاب بارگیری نشد: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'رندر درون‌برنامه‌ای EPUB هنوز در این پلتفرم در دسترس نیست.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'این قالب ($extension) را نمی‌توان در برنامه ارائه کرد.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'ارائه سند جاسازی شده در این پلت فرم در دسترس نیست.';

  @override
  String get couldNotOpenExternalViewer => 'نمایشگر خارجی باز نشد.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'خواننده درون برنامه باز نشد: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'نشانک قبلاً در $label ذخیره شده است.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'نشانک اضافه شد: $label';
  }

  @override
  String get noBookmarksYet =>
      'هنوز هیچ نشانکی وجود ندارد.\nهنگام خواندن روی نماد نشانک ضربه بزنید تا موقعیت خود را ذخیره کنید.';

  @override
  String get noTableOfContentsAvailable => 'فهرست مطالب موجود نیست';

  @override
  String pageLabel(int number) {
    return 'صفحه $number';
  }

  @override
  String get position => 'موقعیت';

  @override
  String get bookReader => 'کتابخوان';

  @override
  String formatExtension(String extension) {
    return 'قالب: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% خوانده شده است';
  }

  @override
  String get updating => 'در حال به روز رسانی...';

  @override
  String get markUnread => 'علامت گذاری به عنوان خوانده نشده';

  @override
  String get markAsRead => 'علامت گذاری به عنوان خوانده شده';

  @override
  String get reloadReader => 'بارگذاری مجدد کتاب‌خوان';

  @override
  String get noPagesFound => 'هیچ صفحه ای یافت نشد';

  @override
  String get failedToDecodePageImage => 'رمزگشایی تصویر صفحه انجام نشد.';

  @override
  String resetZoom(String zoom) {
    return 'بازنشانی بزرگنمایی (${zoom}x)';
  }

  @override
  String get singlePage => 'صفحه تک';

  @override
  String get twoPageSpread => 'پخش دو صفحه ای';

  @override
  String get addBookmark => 'اضافه کردن نشانک';

  @override
  String get bookmarksEllipsis => 'نشانک ها...';

  @override
  String get markedAsRead => 'به عنوان خوانده شده علامت گذاری شد';

  @override
  String get markedAsUnread => 'به عنوان خوانده نشده علامت گذاری شد';

  @override
  String failedToUpdateReadState(String error) {
    return 'وضعیت خواندن به‌روزرسانی نشد: $error';
  }

  @override
  String get themeSystem => 'موضوع: سیستم';

  @override
  String get themeLight => 'موضوع: نور';

  @override
  String get themeDark => 'موضوع: تاریک';

  @override
  String get themeSepia => 'موضوع: سپیا';

  @override
  String get invertColorsFixedLayout => 'معکوس کردن رنگ ها (طرح بندی ثابت)';

  @override
  String get invertColorsPdf => 'معکوس کردن رنگ ها (PDF)';

  @override
  String get preparingInAppReader => 'در حال آماده سازی خواننده درون برنامه...';

  @override
  String get pdfDataNotAvailable => 'داده های PDF در دسترس نیست.';

  @override
  String get readerFallbackModeActive => 'حالت بازگشتی خواننده فعال است';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'این پلتفرم نمی‌تواند موتور سند جاسازی شده را برای فایل‌های $extension میزبانی کند.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'پس از جابجایی به هدف پلتفرم پشتیبانی شده (Android، iOS، macOS) از Reload Reader استفاده کنید.';

  @override
  String get openExternally => 'به صورت خارجی باز کنید';

  @override
  String get noEpubChaptersFound => 'هیچ فصل EPUB یافت نشد.';

  @override
  String get readerNotReady => 'خواننده آماده نیست';

  @override
  String get seriesRecordings => 'ضبط های سریال';

  @override
  String get now => 'در حال حاضر';

  @override
  String get sports => 'ورزش';

  @override
  String get news => 'اخبار';

  @override
  String get kids => 'بچه ها';

  @override
  String get premiere => 'اولین نمایش';

  @override
  String get guideTimeline => 'راهنمای جدول زمانی';

  @override
  String failedToLoadGuide(String error) {
    return 'راهنما بارگیری نشد: $error';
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
  String get noChannelsFound => 'کانالی پیدا نشد';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'زنده';

  @override
  String guideNextProgram(String time, String title) {
    return 'بعدی: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes دقیقه باقی‌مانده';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours ساعت باقی‌مانده';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours ساعت و $minutes دقیقه باقی‌مانده';
  }

  @override
  String get movie => 'فیلم';

  @override
  String get removedFromFavoriteChannels => 'از کانال های مورد علاقه حذف شد';

  @override
  String get addedToFavoriteChannels => 'به کانال های مورد علاقه اضافه شد';

  @override
  String get failedToUpdateFavoriteChannel => 'کانال دلخواه به‌روزرسانی نشد';

  @override
  String get unfavoriteChannel => 'کانال مورد علاقه';

  @override
  String get favoriteChannel => 'کانال مورد علاقه';

  @override
  String get record => 'ضبط';

  @override
  String get cancelRecordingAction => 'لغو ضبط';

  @override
  String get programSetToRecord => 'برنامه تنظیم شده برای ضبط';

  @override
  String get recordingCancelled => 'ضبط لغو شد';

  @override
  String get unableToCreateRecording => 'امکان ایجاد ضبط وجود ندارد';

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
  String get watch => 'تماشا';

  @override
  String get close => 'بستن';

  @override
  String failedToPlayChannel(String name) {
    return '$name پخش نشد';
  }

  @override
  String get failedToLoadRecordings => 'موارد ضبط شده بارگیری نشد';

  @override
  String get scheduledInNext24Hours => 'در 24 ساعت آینده برنامه ریزی شده است';

  @override
  String get recentRecordings => 'ضبط های اخیر';

  @override
  String get tvSeries => 'سریال های تلویزیونی';

  @override
  String get failedToLoadSchedule => 'برنامه بارگیری نشد';

  @override
  String get noScheduledRecordings => 'هیچ ضبط برنامه ریزی شده ای وجود ندارد';

  @override
  String get cancelRecording => 'ضبط لغو شود؟';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'ضبط برنامه ریزی شده «$name» لغو شود؟';
  }

  @override
  String get no => 'خیر';

  @override
  String get yesCancel => 'بله، لغو';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'ضبط لغو نشد';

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
  String get failedToLoadSeriesRecordings => 'ضبط های سری بارگیری نشد';

  @override
  String get noSeriesRecordings => 'بدون ضبط سریال';

  @override
  String get cancelSeriesRecording => 'لغو ضبط سریال';

  @override
  String get cancelSeriesRecordingQuestion => 'ضبط سریال لغو شود؟';

  @override
  String stopRecordingName(String name) {
    return 'ضبط \"$name\" متوقف شود؟';
  }

  @override
  String get failedToCancelSeriesRecording => 'ضبط سریال لغو نشد';

  @override
  String get searchThisLibrary => 'جستجو در این کتابخانه...';

  @override
  String get searchEllipsis => 'جستجو...';

  @override
  String noResultsForQuery(String query) {
    return 'هیچ نتیجه ای برای \"$query\" وجود ندارد';
  }

  @override
  String searchFailedError(String error) {
    return 'جستجو ناموفق بود: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'نوع حساب «کشف کنید»';

  @override
  String get jellyfinAccount => 'حساب سرور';

  @override
  String get localAccount => 'محلی';

  @override
  String get savedMedia => 'رسانه ذخیره شده';

  @override
  String get tvShows => 'برنامه های تلویزیونی';

  @override
  String get music => 'موسیقی';

  @override
  String get musicAlbums => 'آلبوم های موسیقی';

  @override
  String get noMediaInFilter => 'هیچ رسانه ای در این فیلتر وجود ندارد';

  @override
  String get noDownloadedMediaYet => 'هنوز رسانه دانلود شده ای وجود ندارد';

  @override
  String get browseLibrary => 'مرور کتابخانه';

  @override
  String get deleteDownload => 'حذف دانلود';

  @override
  String removeItemAndFiles(String name) {
    return '«$name» و فایل‌های آن حذف شود؟';
  }

  @override
  String tracksCount(int count) {
    return 'آهنگ‌های $count';
  }

  @override
  String get album => 'آلبوم';

  @override
  String get playAlbum => 'پخش آلبوم';

  @override
  String failedToLoadAlbum(String error) {
    return 'آلبوم بارگیری نشد: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'هیچ آهنگ بارگیری شده ای برای $name یافت نشد.';
  }

  @override
  String get season => 'فصل';

  @override
  String get errorLoadingEpisodes => 'خطا در بارگیری قسمت ها';

  @override
  String get noDownloadedEpisodes => 'هیچ قسمت دانلود شده ای وجود ندارد';

  @override
  String get deleteEpisode => 'حذف قسمت';

  @override
  String removeName(String name) {
    return '\"$name\" حذف شود؟';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes دقیقه';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'فصل $season قسمت $episode';
  }

  @override
  String episodeNumber(int number) {
    return 'قسمت $number';
  }

  @override
  String get seriesNotFound => 'سریال پیدا نشد';

  @override
  String get errorLoadingSeries => 'خطا در بارگیری سری';

  @override
  String get downloadedEpisodes => 'قسمت های دانلود شده';

  @override
  String seasonNumber(int number) {
    return 'فصل $number';
  }

  @override
  String seasonChip(int number) {
    return 'فصل $number';
  }

  @override
  String get specials => 'ویژه';

  @override
  String get deleteSeason => 'حذف فصل';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'تمام قسمت های دانلود شده در $season حذف شود؟';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قسمت',
      one: '1 قسمت',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'مدیریت ذخیره سازی';

  @override
  String get storageBreakdown => 'خرابی ذخیره سازی';

  @override
  String get downloadedItems => 'موارد دانلود شده';

  @override
  String get deleteAllDownloads => 'حذف همه دانلودها';

  @override
  String get deleteAllDownloadsWarning =>
      'با این کار همه فایل های رسانه ای دانلود شده حذف می شوند و قابل بازگشت نیستند.';

  @override
  String get deleteAll => 'حذف همه';

  @override
  String get deleteSelected => 'حذف انتخاب شده';

  @override
  String deleteSelectedCount(int count) {
    return 'موارد دانلود شده $count حذف شود؟';
  }

  @override
  String get musicAndAudiobooks => 'موسیقی و کتاب های صوتی';

  @override
  String get images => 'تصاویر';

  @override
  String get database => 'پایگاه داده';

  @override
  String ofStorageLimit(String limit) {
    return 'محدودیت $limit';
  }

  @override
  String get settings => 'تنظیمات';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'احراز هویت';

  @override
  String get autoLoginServerManagement => 'ورود خودکار، مدیریت سرور';

  @override
  String get pinCode => 'کد پین';

  @override
  String get setUpPinCodeProtection => 'حفاظت از کد پین را تنظیم کنید';

  @override
  String get parentalControls => 'کنترل های والدین';

  @override
  String get contentRatingRestrictions => 'محدودیت های رتبه بندی محتوا';

  @override
  String get bitRateResolutionBehavior => 'میزان بیت، وضوح، رفتار';

  @override
  String get languageSizeAppearance => 'زبان، اندازه، ظاهر';

  @override
  String get qualityStorage => 'کیفیت، ذخیره سازی';

  @override
  String get serverSyncAndPluginStatus => 'همگام سازی سرور و وضعیت پلاگین';

  @override
  String get mediaRequestIntegration => 'ادغام درخواست رسانه';

  @override
  String get switchServer => 'سوئیچ سرور';

  @override
  String get signOut => 'از سیستم خارج شوید';

  @override
  String get versionLicenses => 'نسخه، مجوزها';

  @override
  String get account => 'حساب';

  @override
  String get signInAndSecurity => 'ورود به سیستم و امنیت';

  @override
  String get administration => 'اداره';

  @override
  String get serverSettingsUsersLibraries =>
      'تنظیمات سرور، کاربران، کتابخانه ها';

  @override
  String get customization => 'سفارشی سازی';

  @override
  String get themeAndLayout => 'تم و طرح';

  @override
  String get videoAndSubtitles => 'ویدئو و زیرنویس';

  @override
  String get integrations => 'ادغام ها';

  @override
  String get pluginAndRequests => 'افزونه و درخواست ها';

  @override
  String get customizeAccountPlaybackInterface =>
      'حساب کاربری، پخش و رفتار رابط را سفارشی کنید';

  @override
  String optionsCount(int count) {
    return 'گزینه های $count';
  }

  @override
  String get themeAndAppearance => 'موضوع و ظاهر';

  @override
  String get focusBorderColor => 'فوکوس رنگ حاشیه';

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
  String get watchedIndicators => 'شاخص های تماشا شده';

  @override
  String get always => 'همیشه';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'پنهان کردن Unwatched';

  @override
  String get episodesOnly => 'فقط قسمت ها';

  @override
  String get never => 'هرگز';

  @override
  String get focusExpansionAnimation => 'انیمیشن گسترش تمرکز';

  @override
  String get desktopUiScale => 'مقیاس رابط کاربری دسکتاپ';

  @override
  String get scaleFocusedCards =>
      'کارت‌ها و کاشی‌های متمرکز یا شناور شده را مقیاس کنید';

  @override
  String get backgroundBackdrops => 'پس زمینه پس زمینه';

  @override
  String get showBackdropImages => 'نمایش تصاویر پس زمینه پشت محتوا';

  @override
  String get seriesThumbnails => 'ریز عکسهای سری';

  @override
  String get seriesThumbnailsDescription =>
      'فقط قسمت ها: از آثار هنری سری استفاده کنید که با هر نوع تصویر ردیف مطابقت دارد';

  @override
  String get homeRowInfoOverlay => 'پوشش اطلاعات ردیف صفحه اصلی';

  @override
  String get showTitleMetadataOnHomeRows =>
      'نمایش عنوان و ابرداده هنگام مرور ردیف‌های اصلی';

  @override
  String get clockDisplay => 'نمایشگر ساعت';

  @override
  String get inMenus => 'در منوها';

  @override
  String get inVideo => 'در ویدیو';

  @override
  String get seasonalEffects => 'جلوه های فصلی';

  @override
  String get seasonalEffectsDescription => 'جلوه های بصری و تزئینات فصلی';

  @override
  String get snow => 'برف';

  @override
  String get fireworks => 'آتش بازی';

  @override
  String get confetti => 'کانفتی';

  @override
  String get fallingLeaves => 'ریزش برگها';

  @override
  String get themeMusic => 'موسیقی تم';

  @override
  String get playThemeMusicOnDetailPages =>
      'موسیقی تم را در صفحات جزئیات پخش کنید';

  @override
  String get themeMusicVolume => 'حجم موسیقی تم';

  @override
  String get themeMusicSettingsSubtitle =>
      'صفحات جزئیات، ردیف‌های صفحه اصلی و صدا';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'موسیقی تم در ردیف‌های صفحه اصلی';

  @override
  String get playWhenBrowsingHomeScreen => 'هنگام مرور صفحه اصلی بازی کنید';

  @override
  String get loopThemeMusic => 'تکرار موسیقی تم';

  @override
  String get loopThemeMusicSubtitle => 'تکرار قطعه به‌جای پخش یک‌باره آن';

  @override
  String get detailsBackgroundBlur => 'جزئیات تاری پس زمینه';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'مرور پس‌زمینه تاری';

  @override
  String get maxStreamingBitrate => 'حداکثر میزان بیت جریان';

  @override
  String get maxResolution => 'حداکثر وضوح';

  @override
  String get playerZoomMode => 'حالت زوم بازیکن';

  @override
  String get settingsScrollWheelAction => 'چرخ اسکرول ماوس';

  @override
  String get settingsScrollWheelActionDescription =>
      'انتخاب کنید چرخاندن چرخ ماوس روی ویدیو هنگام پخش چه کاری انجام دهد.';

  @override
  String get scrollWheelActionOff => 'خاموش';

  @override
  String get scrollWheelActionSeek => 'پرش (جلو / عقب)';

  @override
  String get scrollWheelActionVolume => 'میزان صدا';

  @override
  String get playerTooltipVolume => 'میزان صدا';

  @override
  String get fit => 'مناسب';

  @override
  String get autoCrop => 'برش خودکار';

  @override
  String get stretch => 'کشش';

  @override
  String get refreshRateSwitching => 'تغییر نرخ تازه سازی';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'مقیاس در تلویزیون';

  @override
  String get scaleOnDevice => 'مقیاس روی دستگاه';

  @override
  String get trickPlay => 'بازی ترفند';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'هنگام جستجو، تصاویر کوچک پیش‌نمایش را نشان دهید';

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
  String get showDescriptionOnPause => 'نمایش توضیحات در حالت مکث';

  @override
  String get dimVideoShowOverview =>
      'ویدیو را کم نور کنید و متن نمای کلی را در حالت توقف نمایش دهید';

  @override
  String get osdLockButton => 'دکمه قفل OSD';

  @override
  String get osdLockButtonDescription =>
      'دکمه قفلی را نشان دهید که ورودی لمسی را تا فشار طولانی مسدود می‌کند';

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
  String get audioBehavior => 'رفتار صوتی';

  @override
  String get directStream => 'جریان مستقیم';

  @override
  String get downmixToStereo => 'پایین میکس به استریو';

  @override
  String get defaultAudioLanguage => 'زبان صوتی پیش فرض';

  @override
  String get fallbackAudioLanguage => 'زبان صوتی جایگزین';

  @override
  String get preferDefaultAudioTrack => 'ترجیح ترک صوتی پیش‌فرض';

  @override
  String get preferDefaultAudioTrackDescription =>
      'ترک صوتی اصلی به دوبله بومی‌سازی‌شده ترجیح داده شود.';

  @override
  String get preferAudioDescription => 'ترجیح ترک‌های توضیح صوتی';

  @override
  String get preferAudioDescriptionDescription =>
      'ترک‌های توضیح صوتی به ترک‌های عادی ترجیح داده شوند.';

  @override
  String get transcodingAudio => 'ترنسکد (صدا)';

  @override
  String get directStreamRemux => 'پخش مستقیم (Remux)';

  @override
  String get transcodingBitrateOrResolution => 'ترنسکد (نرخ بیت یا وضوح)';

  @override
  String get transcodingVideoAndAudio => 'ترنسکد (ویدیو و صدا)';

  @override
  String get transcodingVideo => 'ترنسکد (ویدیو)';

  @override
  String get autoServerDefault => 'خودکار (پیش‌فرض سرور)';

  @override
  String get english => 'انگلیسی';

  @override
  String get spanish => 'اسپانیایی';

  @override
  String get french => 'فرانسوی';

  @override
  String get german => 'آلمانی';

  @override
  String get italian => 'ایتالیایی';

  @override
  String get portuguese => 'پرتغالی';

  @override
  String get japanese => 'ژاپنی';

  @override
  String get korean => 'کره ای';

  @override
  String get chinese => 'چینی';

  @override
  String get russian => 'روسی';

  @override
  String get arabic => 'عربی';

  @override
  String get hindi => 'هندی';

  @override
  String get dutch => 'هلندی';

  @override
  String get swedish => 'سوئدی';

  @override
  String get norwegian => 'نروژی';

  @override
  String get danish => 'دانمارکی';

  @override
  String get finnish => 'فنلاندی';

  @override
  String get polish => 'لهستانی';

  @override
  String get ac3Passthrough => 'عبور مستقیم AC3';

  @override
  String get dtsPassthrough => 'عبور مستقیم DTS';

  @override
  String get trueHdSupport => 'پشتیبانی TrueHD';

  @override
  String get enableDtsPassthrough =>
      'صدای بیت استریم DTS فقط به AVR. به پشتیبانی گیرنده و مسیر منبع DTS نیاز دارد';

  @override
  String get settingsAudioFallbackCodec => 'کدک بازگشتی صوتی';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'قالب مقصد را برای ترنسکد صدای چندکاناله انتخاب کنید؛ زمانی که جریان منبع قابل پخش مستقیم یا عبور مستقیم نیست.';

  @override
  String get settingsAudioFallbackCodecAuto => 'تشخیص خودکار\n(توصیه‌شده)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(پیش‌فرض)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(فقط استریو)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(کارآمد)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(بدون افت کیفیت)';

  @override
  String get settingsMaxAudioChannels => 'حداکثر کانال‌های صوتی';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'حداکثر کانال‌های سیستم صوتی خود را تنظیم کنید. هر صدایی با کانال‌های بیشتر ادغام یا تبدیل می‌شود تا با آن سازگار شود.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'تشخیص خودکار\n(پیش‌فرض سخت‌افزار)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 مونو';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 استریو';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 فراگیر';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 چهارکاناله';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 فراگیر';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 فراگیر';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 فراگیر';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 فراگیر';

  @override
  String get settingsAudioPassthroughAdvanced => 'عبور (پیشرفته)';

  @override
  String get settingsAudioCodecPassthrough => 'رمز عبور عبور';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'فقط فرمت هایی را که سینک AVR یا HDMI شما پشتیبانی می کند، فعال کنید.';

  @override
  String get settingsAudioEac3Passthrough => 'عبور مستقیم EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'عبور مستقیم DTS Core';

  @override
  String get settingsAudioDtsHdPassthrough => 'عبور مستقیم DTS-HD MA';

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
  String get settingsAudioTrueHdPassthrough => 'عبور مستقیم TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'قابلیت های صوتی شناسایی شده';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'هنوز عکس فوری قابلیت زمان اجرا در دسترس نیست.';

  @override
  String get settingsAudioRouteLabel => 'مسیر';

  @override
  String get settingsAudioDecodeLabel => 'رمزگشایی';

  @override
  String get settingsAudioPassthroughLabel => 'عبور';

  @override
  String get settingsAudioHdRoute => 'مسیر صوتی HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'بلوتوث';

  @override
  String get settingsAudioRouteSpeaker => 'بلندگو';

  @override
  String get settingsAudioRouteHeadphones => 'هدفون';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count کانال PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'تشخیص';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'سطح ویدیو';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'محدوده ویدیویی';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'کدک زیرنویس';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs => 'کدک های صوتی مجاز';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'کدک های صوتی HLS MPEG-TS';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'کدک های صوتی HLS fMP4';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough => 'عبور صوتی-spdif';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute => 'مسیر فعال صوتی';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'پشتیبانی از صدای HD در مسیر خروجی';

  @override
  String get nightMode => 'حالت شب';

  @override
  String get compressDynamicRange => 'فشرده سازی محدوده دینامیکی';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'پیشرفته mpv';

  @override
  String get enableCustomMpvConf => 'سفارشی mpv.conf را فعال کنید';

  @override
  String get applyMpvConfBeforePlayback =>
      'قبل از شروع پخش، یک mpv.conf مشخص شده توسط کاربر را اعمال کنید';

  @override
  String get unsafeAdvancedMpvOptions => 'گزینه های پیشرفته ناامن mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'به مجموعه گسترده‌تری از گزینه‌های mpv اجازه دهید. ممکن است رفتار پخش را خراب کند.';

  @override
  String get hardwareDecoding => 'رمزگشایی سخت افزاری';

  @override
  String get hardwareDecodingSubtitle =>
      'ممکن است عملکرد را بهبود بخشد، اما می‌تواند باعث مشکلات پخش در برخی دستگاه‌ها شود.';

  @override
  String get nextUpAndQueuing => 'بعدی و صف';

  @override
  String get nextUpDisplay => 'نمایش بعدی بعدی';

  @override
  String get extended => 'تمدید شد';

  @override
  String get minimal => 'حداقل';

  @override
  String get nextUpTimeout => 'مهلت زمانی بعدی به بالا';

  @override
  String secondsValue(int value) {
    return '$value ثانیه';
  }

  @override
  String get mediaQueuing => 'صف رسانه ها';

  @override
  String get autoQueueNextEpisodes => 'صف خودکار قسمت های بعدی';

  @override
  String get stillWatchingPrompt => 'هنوز در حال تماشای اعلان';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'بعد از قسمت‌های $episodes / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'رزومه و رد شدن';

  @override
  String get resumeRewind => 'از سرگیری به عقب';

  @override
  String get unpauseRewind => 'لغو مکث به عقب';

  @override
  String get fiveSeconds => '5 ثانیه';

  @override
  String get tenSeconds => '10 ثانیه';

  @override
  String get fifteenSeconds => '15 ثانیه';

  @override
  String get thirtySeconds => '30 ثانیه';

  @override
  String get skipBackLength => 'رد شدن از طول پشت';

  @override
  String get skipForwardLength => 'از طول به جلو پرش کنید';

  @override
  String get customMpvConfPath => 'مسیر سفارشی mpv.conf';

  @override
  String get notSetMpvConf =>
      'تنظیم نشده است. Moon TV یک mpv.conf پیش‌فرض را در پوشه‌های برنامه/داده امتحان می‌کند.';

  @override
  String get selectMpvConf => 'mpv.conf را انتخاب کنید';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'تنظیمات سبک (اندازه، رنگ، افست) برای زیرنویس‌های متنی (SRT، VTT، TTML) اعمال می‌شود. زیرنویس‌های ASS/SSA از استایل تعبیه‌شده خود استفاده می‌کنند مگر اینکه «ASS/SSA Direct Play» خاموش باشد. زیرنویس‌های بیت مپ (PGS، DVB، VobSub) قابل تغییر نیستند.';

  @override
  String get defaultSubtitleLanguage => 'زبان پیش‌فرض زیرنویس';

  @override
  String get defaultToNoSubtitles => 'پیش‌فرض بدون زیرنویس است';

  @override
  String get turnOffSubtitlesByDefault =>
      'زیرنویس را به طور پیش فرض خاموش کنید';

  @override
  String get subtitleSize => 'اندازه زیرنویس';

  @override
  String get textFillColor => 'رنگ پر کردن متن';

  @override
  String get backgroundColor => 'رنگ پس زمینه';

  @override
  String get textStrokeColor => 'رنگ ضربه ای متن';

  @override
  String get subtitleCustomization => 'سفارشی سازی زیرنویس';

  @override
  String get subtitleCustomizationDescription => 'ظاهر زیرنویس را سفارشی کنید';

  @override
  String get subtitleMode => 'حالت زیرنویس';

  @override
  String get subtitleModeFlagged => 'نشان‌دار';

  @override
  String get subtitleModeAlways => 'همیشه';

  @override
  String get subtitleModeForeign => 'زبان خارجی';

  @override
  String get subtitleModeForced => 'اجباری';

  @override
  String get subtitleModeFlaggedDescription =>
      'ترک‌هایی را پخش می‌کند که در فراداده فایل رسانه به‌عنوان «پیش‌فرض» یا «اجباری» نشان‌گذاری شده‌اند.';

  @override
  String get subtitleModeAlwaysDescription =>
      'هر بار که ویدیویی شروع می‌شود، زیرنویس‌ها را به‌طور خودکار بارگذاری و نمایش می‌دهد.';

  @override
  String get subtitleModeForeignDescription =>
      'اگر ترک صوتی پیش‌فرض به زبان خارجی باشد، زیرنویس‌ها را به‌طور خودکار روشن می‌کند.';

  @override
  String get subtitleModeForcedDescription =>
      'فقط زیرنویس‌هایی را بارگذاری می‌کند که صراحتاً با نشان فراداده «اجباری» برچسب خورده‌اند.';

  @override
  String get subtitleModeNoneDescription =>
      'بارگذاری خودکار زیرنویس را کاملاً غیرفعال می‌کند.';

  @override
  String get fallbackSubtitleLanguage => 'زبان زیرنویس جایگزین';

  @override
  String get subtitleStream => 'جریان زیرنویس';

  @override
  String get subtitlePreviewText => 'روباه قهوه ای سریع از روی سگ تنبل می پرد';

  @override
  String get verticalOffset => 'افست عمودی';

  @override
  String get pgsDirectPlay => 'پخش مستقیم PGS';

  @override
  String get directPlayPgsSubtitles => 'پخش مستقیم زیرنویس PGS';

  @override
  String get assSsaDirectPlay => 'پخش مستقیم ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles => 'پخش مستقیم زیرنویس ASS/SSA';

  @override
  String get white => 'سفید';

  @override
  String get black => 'مشکی';

  @override
  String get yellow => 'زرد';

  @override
  String get green => 'سبز';

  @override
  String get cyan => 'فیروزه ای';

  @override
  String get red => 'قرمز';

  @override
  String get transparent => 'شفاف';

  @override
  String get semiTransparentBlack => 'مشکی نیمه شفاف';

  @override
  String get global => 'جهانی';

  @override
  String get desktop => 'دسکتاپ';

  @override
  String get mobile => 'موبایل';

  @override
  String get tv => 'تلویزیون';

  @override
  String loadedProfileSettings(String profile) {
    return 'تنظیمات نمایه $profile بارگیری شد.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'تنظیمات نمایه $profile بارگیری نشد.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'تنظیمات محلی را با نمایه $profile همگام‌سازی کرد.';
  }

  @override
  String get customizationProfile => 'نمایه سفارشی سازی';

  @override
  String get customizationProfileDescription =>
      'نمایه را برای بارگیری، ویرایش و همگام سازی انتخاب کنید. جهانی در همه جا اعمال می شود مگر اینکه نمایه دستگاهی آن را لغو کند. نقطه سبز نمایه دستگاه فعلی شما را مشخص می کند.';

  @override
  String get loadProfile => 'بارگذاری نمایه';

  @override
  String get syncing => 'در حال همگام سازی...';

  @override
  String get syncToProfile => 'همگام سازی با نمایه';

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
  String get profileSyncHidden => 'همگام سازی نمایه پنهان شد';

  @override
  String get enablePluginSyncDescription =>
      'همگام‌سازی پلاگین سرور را در تنظیمات افزونه فعال کنید تا کنترل‌های نمایه را در اینجا نشان دهید.';

  @override
  String get quality => 'کیفیت';

  @override
  String get defaultDownloadQuality => 'کیفیت دانلود پیش فرض';

  @override
  String get network => 'شبکه';

  @override
  String get wifiOnlyDownloads => 'دانلودهای فقط وای فای';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'نمایش دانلودها در سرور';

  @override
  String get reportDownloadsActivitySubtitle =>
      'به مدیر سرور اجازه دهید دانلودهای ترنسکدشده شما را در داشبورد ببیند';

  @override
  String get onlyDownloadOnWifi => 'دانلود فقط زمانی که به WiFi متصل است';

  @override
  String get storage => 'ذخیره سازی';

  @override
  String get storageUsed => 'ذخیره سازی استفاده شده';

  @override
  String get manage => 'مدیریت کنید';

  @override
  String get calculating => 'در حال محاسبه...';

  @override
  String get downloadLocation => 'مکان دانلود';

  @override
  String get defaultLabel => 'پیش فرض';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'در پوشه Downloads ذخیره کنید';

  @override
  String get downloadsVisibleToOtherApps =>
      'دانلودها/MoonTV, قابل مشاهده برای سایر برنامه ها';

  @override
  String get dangerZone => 'منطقه خطر';

  @override
  String get clearAllDownloads => 'پاک کردن همه دانلودها';

  @override
  String get original => 'اصل';

  @override
  String get changeDownloadLocation => 'مکان دانلود را تغییر دهید';

  @override
  String get changeDownloadLocationDescription =>
      'دانلودهای جدید در پوشه انتخابی ذخیره خواهند شد. دانلودهای موجود در مکان فعلی خود باقی می مانند و می توانند از تنظیمات فضای ذخیره سازی مدیریت شوند.';

  @override
  String get confirm => 'تایید کنید';

  @override
  String get cannotWriteToFolder =>
      'نمی توان در پوشه انتخابی نوشت. لطفاً مکان دیگری را انتخاب کنید یا اجازه ذخیره سازی بدهید.';

  @override
  String get saveToDownloadsFolderQuestion => 'در پوشه دانلودها ذخیره شود؟';

  @override
  String get saveToDownloadsFolderDescription =>
      'رسانه دانلود شده در Downloads/MoonTV در دستگاه شما ذخیره خواهد شد. این فایل ها برای سایر برنامه ها مانند گالری یا پخش کننده موسیقی شما قابل مشاهده خواهند بود.\n\nدانلودهای موجود در مکان فعلی خود باقی خواهند ماند.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'فعال کردن';

  @override
  String get clearAllDownloadsWarning =>
      'این کار همه رسانه های دانلود شده را حذف می کند و قابل واگرد نیست.';

  @override
  String get clearAll => 'پاک کردن همه';

  @override
  String get navigationStyle => 'سبک ناوبری';

  @override
  String get topBar => 'نوار بالا';

  @override
  String get leftSidebar => 'نوار کناری سمت چپ';

  @override
  String get showShuffleButton => 'نمایش دکمه زدن';

  @override
  String get showGenresButton => 'دکمه نمایش ژانرها';

  @override
  String get showFavoritesButton => 'دکمه نمایش موارد دلخواه';

  @override
  String get showLibrariesInToolbar => 'نمایش کتابخانه ها در نوار ابزار';

  @override
  String get navbarAlwaysExpanded => 'همیشه نمایش برچسب‌های نوار ناوبری';

  @override
  String get showSeerrButton => 'نمایش دکمه «کشف کنید»';

  @override
  String get navbarOpacity => 'کدورت نوار ناوبری';

  @override
  String get navbarColor => 'رنگ نوار ناوبری';

  @override
  String get gray => 'خاکستری';

  @override
  String get darkBlue => 'آبی تیره';

  @override
  String get purple => 'بنفش';

  @override
  String get teal => 'آبی رنگ';

  @override
  String get navy => 'نیروی دریایی';

  @override
  String get charcoal => 'زغال چوب';

  @override
  String get brown => 'قهوه ای';

  @override
  String get darkRed => 'قرمز تیره';

  @override
  String get darkGreen => 'سبز تیره';

  @override
  String get slate => 'تخته سنگ';

  @override
  String get indigo => 'نیل';

  @override
  String get libraryDisplay => 'نمایش کتابخانه';

  @override
  String get posterSize => 'اندازه پوستر';

  @override
  String get extraLarge => 'فوق العاده بزرگ';

  @override
  String get imageType => 'نوع تصویر';

  @override
  String get posterLabel => 'پوستر';

  @override
  String get thumbnailLabel => 'تصویر کوچک';

  @override
  String get bannerLabel => 'بنر';

  @override
  String get overridePerLibrarySettings => 'لغو تنظیمات هر کتابخانه';

  @override
  String get applyImageTypeToAllLibraries =>
      'نوع تصویر را برای همه کتابخانه ها اعمال کنید';

  @override
  String get multiServerLibraries => 'کتابخانه های چند سروری';

  @override
  String get showLibrariesFromAllServers =>
      'نمایش کتابخانه ها از همه سرورهای متصل';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'نمای پوشه را فعال کنید';

  @override
  String get showFolderBrowsingOption => 'نمایش گزینه مرور پوشه';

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
  String get groupItemsIntoCollections => 'گروه‌بندی موارد در مجموعه‌ها';

  @override
  String get hideCollectionAssociatedItems =>
      'پنهان کردن موارد کتابخانه مرتبط با مجموعه هنگام مرور کتابخانه‌ها';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'اطلاعیه گروه‌بندی کتابخانه';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'برای استفاده از این تنظیم، لطفاً مطمئن شوید تنظیمات کتابخانه‌ای «گروه‌بندی فیلم‌ها در مجموعه‌ها» و/یا «گروه‌بندی سریال‌ها در مجموعه‌ها» در بخش تنظیمات نمایش کتابخانه، روی سرور فعال باشند.';

  @override
  String get libraryVisibility => 'قابلیت مشاهده کتابخانه';

  @override
  String get libraryVisibilityDescription =>
      'قابلیت مشاهده صفحه اصلی در هر کتابخانه را تغییر دهید. برای اعمال تغییرات Moon TV را مجددا راه اندازی کنید.';

  @override
  String get showInNavigation => 'نمایش در ناوبری';

  @override
  String get showInLatestMedia => 'نمایش در آخرین رسانه';

  @override
  String get sourceLibraries => 'کتابخانه های منبع';

  @override
  String get unknown => 'ناشناس';

  @override
  String get sourceCollections => 'مجموعه های منبع';

  @override
  String get excludedGenres => 'ژانرهای حذف شده';

  @override
  String get selectAll => 'همه را انتخاب کنید';

  @override
  String itemsSelected(int count) {
    return '$count انتخاب شد';
  }

  @override
  String get mediaBar => 'نوار رسانه';

  @override
  String get mediaSources => 'منابع رسانه ای';

  @override
  String get behavior => 'رفتار';

  @override
  String get seconds => 'ثانیه';

  @override
  String get localPreviews => 'پیش نمایش های محلی';

  @override
  String get localPreviewsDescription =>
      'پیش‌نمایش‌های تریلر، رسانه و صدا را پیکربندی کنید.';

  @override
  String get mediaBarMode => 'سبک نوار رسانه';

  @override
  String get mediaBarModeDescription =>
      'از بین سبک‌های مختلف نوار رسانه انتخاب کنید، یا نوار رسانه را خاموش کنید';

  @override
  String get mediaBarModeMoonfin => 'کلاسیک';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'خاموش';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'نوار رسانه را فعال کنید';

  @override
  String get showFeaturedContentSlideshow => 'نمایش اسلاید محتوای ویژه در خانه';

  @override
  String get contentType => 'نوع محتوا';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'فیلم‌ها و نمایش‌های تلویزیونی';

  @override
  String get moviesOnly => 'فقط فیلم';

  @override
  String get tvShowsOnly => 'فقط برنامه های تلویزیونی';

  @override
  String get itemCount => 'تعداد آیتم ها';

  @override
  String get noneSelected => 'هیچ کدام انتخاب نشد';

  @override
  String get noneExcluded => 'هیچ کدام مستثنی نشده است';

  @override
  String get autoAdvance => 'پیشروی خودکار';

  @override
  String get autoAdvanceSlides => 'به صورت خودکار به اسلاید بعدی بروید';

  @override
  String get autoAdvanceInterval => 'فاصله پیشروی خودکار';

  @override
  String get trailerPreview => 'پیش نمایش تریلر';

  @override
  String get autoPlayTrailers =>
      'پخش خودکار تریلرها در نوار رسانه بعد از 3 ثانیه';

  @override
  String get trailerAudio => 'صدای تریلر';

  @override
  String get enableTrailerAudio => 'فعال کردن صدا برای تریلرها در نوار رسانه';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'پیش نمایش قسمت';

  @override
  String get mediaPreview => 'پیش نمایش رسانه';

  @override
  String get episodePreviewDescription =>
      'یک پیش‌نمایش درون خطی 30 ثانیه‌ای روی کارت‌های متمرکز، شناور شده یا فشار داده شده طولانی پخش کنید.';

  @override
  String get mediaPreviewDescription =>
      'یک پیش‌نمایش درون خطی 30 ثانیه‌ای روی کارت‌های متمرکز، شناور شده یا فشار داده شده طولانی پخش کنید.';

  @override
  String get previewAudio => 'پیش نمایش صدا';

  @override
  String get enablePreviewAudio =>
      'صدا را برای پیش‌نمایش تریلر و قسمت فعال کنید';

  @override
  String get latestMedia => 'آخرین رسانه';

  @override
  String get recentlyReleased => 'به تازگی منتشر شده است';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'رسانه من';

  @override
  String get myMediaSmall => 'رسانه من (کوچک)';

  @override
  String get continueWatching => 'به تماشای ادامه دهید';

  @override
  String get resumeAudio => 'از سرگیری صدا';

  @override
  String get resumeBooks => 'کتاب های رزومه';

  @override
  String get activeRecordings => 'ضبط های فعال';

  @override
  String get nextUp => 'بعدی بالا';

  @override
  String get playlists => 'لیست های پخش';

  @override
  String get liveTV => 'تلویزیون زنده';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'بخش های صفحه اصلی';

  @override
  String get resetToDefaults => 'به حالت پیش فرض بازنشانی کنید';

  @override
  String get homeRowPosterSize => 'اندازه پوستر ردیف خانه';

  @override
  String get perRowImageTypeSelection => 'انتخاب نوع تصویر در هر ردیف';

  @override
  String get configureImageTypeForEachRow =>
      'نوع تصویر را برای هر ردیف اصلی فعال پیکربندی کنید';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Continue Watching و Next Up را ادغام کنید';

  @override
  String get combineBothRows => 'هر دو ردیف را در یک بخش خانه ترکیب کنید';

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
  String get fullScreenRows => 'ردیف‌های گسترده صفحه اصلی';

  @override
  String get fullScreenRowsDescription =>
      'محدود کردن ردیف‌های صفحه اصلی به 1 ردیف در هر صفحه';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'نوع تصویر در هر ردیف';

  @override
  String get perRowSettings => 'تنظیمات هر ردیف';

  @override
  String get autoLogin => 'ورود خودکار';

  @override
  String get lastUser => 'آخرین کاربر';

  @override
  String get currentUser => 'کاربر فعلی';

  @override
  String get alwaysAuthenticate => 'همیشه احراز هویت';

  @override
  String get requirePasswordWithToken =>
      'نیاز به رمز عبور حتی با رمز ذخیره شده';

  @override
  String get confirmExit => 'خروج را تایید کنید';

  @override
  String get showConfirmationBeforeExiting => 'قبل از خروج تأیید را نشان دهید';

  @override
  String get blockContentWithRatings =>
      'مسدود کردن محتوای دارای رتبه‌بندی زیر:';

  @override
  String get noContentRatingsFound =>
      'هنوز هیچ رتبه بندی محتوایی در این سرور پیدا نشده است.';

  @override
  String get couldNotLoadServerRatings =>
      'رتبه‌بندی‌های سرور بارگیری نشد. نمایش فقط رتبه بندی های ذخیره شده';

  @override
  String get couldNotRefreshRatings =>
      'رتبه‌بندی‌ها از سرور بازخوانی نشد. نمایش رتبه بندی های ذخیره شده';

  @override
  String get enablePinCode => 'کد پین را فعال کنید';

  @override
  String get requirePinToAccess =>
      'برای دسترسی به حساب خود به یک پین نیاز دارید';

  @override
  String get changePin => 'پین را تغییر دهید';

  @override
  String get setNewPinCode => 'یک کد پین جدید تنظیم کنید';

  @override
  String get removePin => 'پین را بردارید';

  @override
  String get removePinProtection => 'حفاظت کد پین را بردارید';

  @override
  String get screensaver => 'محافظ صفحه نمایش';

  @override
  String get inAppScreensaver => 'محافظ صفحه نمایش درون برنامه ای';

  @override
  String get enableBuiltInScreensaver => 'محافظ صفحه نمایش داخلی را فعال کنید';

  @override
  String get mode => 'حالت';

  @override
  String get libraryArt => 'هنر کتابخانه';

  @override
  String get logo => 'لوگو';

  @override
  String get clock => 'ساعت';

  @override
  String get timeout => 'تایم اوت';

  @override
  String minutesShort(int minutes) {
    return '$minutes دقیقه';
  }

  @override
  String get dimmingLevel => 'سطح کم نور';

  @override
  String get maxAgeRating => 'حداکثر رده سنی';

  @override
  String get any => 'هر';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'نیاز به رتبه بندی سنی';

  @override
  String get onlyShowRatedContent => 'فقط محتوای دارای رتبه را نشان دهید';

  @override
  String get showClock => 'نمایش ساعت';

  @override
  String get displayClockDuringScreensaver =>
      'نمایش ساعت در حین محافظ صفحه نمایش';

  @override
  String get clockModeStatic => 'ثابت';

  @override
  String get clockModeBouncing => 'متحرک';

  @override
  String get rottenTomatoesCritics => 'گوجه فرنگی گندیده (منتقدان)';

  @override
  String get rottenTomatoesAudience => 'گوجه فرنگی پوسیده (مخاطب)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'متاکریتیک';

  @override
  String get metacriticUser => 'متاکریتیک (کاربر)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'جعبه نامه';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'رتبه بندی جامعه';

  @override
  String get ratings => 'رتبه بندی ها';

  @override
  String get additionalRatings => 'رتبه بندی های اضافی';

  @override
  String get showMdbListAndTmdbRatings => 'نمایش امتیازهای MDBList و TMDB';

  @override
  String get ratingLabels => 'برچسب های رتبه بندی';

  @override
  String get showLabelsNextToIcons =>
      'نشان دادن برچسب ها در کنار نمادهای رتبه بندی';

  @override
  String get ratingBadges => 'نشان های رتبه بندی';

  @override
  String get showDecorativeBadges =>
      'نشان‌های تزئینی را در پشت رتبه‌بندی‌ها نشان دهید';

  @override
  String get episodeRatings => 'رتبه بندی قسمت ها';

  @override
  String get showRatingsOnEpisodes => 'نمایش رتبه بندی در قسمت های جداگانه';

  @override
  String get ratingSources => 'منابع رتبه بندی';

  @override
  String get ratingSourcesDescription =>
      'منابع رتبه بندی نشان داده شده در سراسر برنامه را فعال کرده و مرتب کنید';

  @override
  String get pluginLabel => 'افزونه Moonbase';

  @override
  String get pluginDetected => 'پلاگین شناسایی شد';

  @override
  String get pluginNotDetected => 'افزونه شناسایی نشد';

  @override
  String get pluginDetectedDescription =>
      'افزونه سرور شناسایی شد. اولین باری که افزونه پیدا می شود، همگام سازی به طور خودکار فعال می شود.';

  @override
  String get pluginNotDetectedDescription =>
      'افزونه سرور در حال حاضر شناسایی نشده است. تنظیمات محلی همچنان از مقادیر ذخیره شده یا پیش فرض های داخلی خود استفاده می کنند.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nنسخه: $version';
  }

  @override
  String get availableServices => 'خدمات موجود';

  @override
  String get serverPluginSync => 'همگام سازی پلاگین سرور';

  @override
  String get syncSettingsWithPlugin => 'تنظیمات را با افزونه سرور همگام کنید';

  @override
  String get whatSyncControls => 'چه کنترل های همگام سازی';

  @override
  String get syncControlsDescription =>
      'همگام‌سازی فقط کنترل می‌کند که آیا تنظیمات پشتیبانی شده از افزونه به سرور فشار داده می‌شوند یا از آن خارج می‌شوند. وقتی همگام‌سازی افزونه فعال است، عملکردهای انتخاب نمایه و همگام‌سازی نمایه در تنظیمات سفارشی‌سازی هستند.';

  @override
  String get recentRequests => 'درخواست های اخیر';

  @override
  String get recentlyAdded => 'اخیرا اضافه شده است';

  @override
  String get trending => 'پرطرفدار';

  @override
  String get popularMovies => 'فیلم های محبوب';

  @override
  String get movieGenres => 'ژانرهای فیلم';

  @override
  String get upcomingMovies => 'فیلم های آینده';

  @override
  String get studios => 'استودیوها';

  @override
  String get popularSeries => 'سریال محبوب';

  @override
  String get seriesGenres => 'ژانرهای سریال';

  @override
  String get upcomingSeries => 'سری آینده';

  @override
  String get networks => 'شبکه ها';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'کشف کنید';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'سطرها را به حالت پیش فرض بازنشانی کنید';

  @override
  String get enableSeerr => '«کشف کنید» را فعال کنید';

  @override
  String get showSeerrInNavigation =>
      'نمایش «کشف کنید» در ناوبری (باید روی سرور راه‌اندازی شود)';

  @override
  String get seerrUnavailable =>
      'در دسترس نیست زیرا «کشف کنید» روی سرور خاموش است.';

  @override
  String get nsfwFilter => 'فیلتر NSFW';

  @override
  String get hideAdultContent => 'محتوای بزرگسالان را در نتایج پنهان کنید';

  @override
  String get seerrNotificationsSection => 'اعلان‌ها';

  @override
  String get seerrNotifyNewRequestsTitle => 'اعلان درخواست‌های جدید';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'وقتی کسی درخواستی ثبت می‌کند به من اطلاع بده';

  @override
  String get seerrNotifyLibraryAddedTitle => 'به‌روزرسانی درخواست‌ها';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'تأییدشده، ردشده و افزوده‌شده به کتابخانه شما';

  @override
  String get seerrNotifyIssuesTitle => 'به‌روزرسانی مشکلات';

  @override
  String get seerrNotifyIssuesSubtitle => 'مشکلات جدید، پاسخ‌ها و راه‌حل‌ها';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'وارد شده به عنوان: $username';
  }

  @override
  String get discoverRows => 'صفحه «کشف کنید»';

  @override
  String get discoverRowsDescriptionPlugin =>
      'ردیف‌هایی را که می‌خواهید در صفحه «کشف کنید» نمایش داده شوند انتخاب کنید. برای تغییر ترتیب بکشید. ترتیب شما در دستگاه‌های دیگرتان هم اعمال می‌شود.';

  @override
  String get discoverRowsDescription =>
      'ردیف‌هایی را که می‌خواهید در صفحه «کشف کنید» نمایش داده شوند انتخاب کنید. برای تغییر ترتیب بکشید.';

  @override
  String get enabled => 'فعال';

  @override
  String get hidden => 'پنهان شده است';

  @override
  String get aboutTitle => 'درباره';

  @override
  String versionValue(String version) {
    return 'نسخه $version';
  }

  @override
  String get openSourceLicenses => 'مجوزهای منبع باز';

  @override
  String get sourceCode => 'کد منبع';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'اکنون به‌روزرسانی‌ها را بررسی کنید';

  @override
  String get checksLatestDesktopRelease =>
      'آخرین نسخه دسکتاپ را برای این پلتفرم بررسی می کند';

  @override
  String get youAreUpToDate => 'شما به روز هستید.';

  @override
  String get couldNotCheckForUpdates =>
      'در حال حاضر نمی‌توان به‌روزرسانی‌ها را بررسی کرد.';

  @override
  String get noCompatibleUpdate =>
      'هیچ بسته به‌روزرسانی سازگار برای این پلتفرم یافت نشد.';

  @override
  String get updateChecksNotSupported =>
      'بررسی‌های به‌روزرسانی در این پلتفرم پشتیبانی نمی‌شوند.';

  @override
  String get updateNotificationsDisabled =>
      'اعلان‌های به‌روزرسانی غیرفعال هستند.';

  @override
  String get pleaseWaitBeforeChecking => 'لطفا قبل از بررسی مجدد صبر کنید.';

  @override
  String get latestUpdateAlreadyShown =>
      'آخرین به روز رسانی قبلا نشان داده شده بود.';

  @override
  String get updateAvailable => 'به روز رسانی موجود است.';

  @override
  String updateAvailableVersion(String version) {
    return 'به‌روزرسانی موجود است: v$version';
  }

  @override
  String get updateNotifications => 'به روز رسانی اعلان ها';

  @override
  String get showWhenUpdatesAvailable =>
      'نمایش زمانی که به‌روزرسانی‌ها در دسترس هستند';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version موجود است';
  }

  @override
  String get readReleaseNotes => 'یادداشت های انتشار را بخوانید';

  @override
  String get downloadingUpdate => 'در حال دانلود به روز رسانی...';

  @override
  String get updateDownloadFailed =>
      'دانلود آپدیت انجام نشد. لطفا دوباره امتحان کنید.';

  @override
  String get openReleasesPage => 'صفحه انتشار را باز کنید';

  @override
  String get navigation => 'ناوبری';

  @override
  String get watchedIndicatorsBackdrops => 'شاخص های تماشا، پس زمینه';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'رنگ فوکوس، نشانگرهای تماشا شده، پس زمینه';

  @override
  String get navbarStyleToolbarAppearance =>
      'سبک نوار ابزار، دکمه‌های نوار ابزار، ظاهر';

  @override
  String get reorderToggleHomeRows =>
      'ردیف‌های خانه را دوباره ترتیب دهید و تغییر دهید';

  @override
  String get featuredContentAppearance => 'محتوای ویژه، ظاهر';

  @override
  String get posterSizeImageTypeFolderView =>
      'اندازه پوستر، نوع تصویر، نمای پوشه';

  @override
  String get mdbListTmdbRatingSources => 'MDBList، TMDB، و منابع رتبه بندی';

  @override
  String get storageLimit => 'محدودیت ذخیره سازی';

  @override
  String get noLimit => 'بدون محدودیت';

  @override
  String gbValue(String value) {
    return '$value گیگابایت';
  }

  @override
  String mbValue(int value) {
    return '$value مگابایت';
  }

  @override
  String get imageCacheLimit => 'محدودیت حافظه پنهان تصاویر';

  @override
  String get clearImageCache => 'پاک کردن حافظه پنهان تصاویر';

  @override
  String get imageCacheCleared => 'حافظه پنهان تصاویر پاک شد';

  @override
  String get clear => 'پاک کردن';

  @override
  String get browse => 'مرور کنید';

  @override
  String get seerr => 'کشف کنید';

  @override
  String get noResults => 'هیچ نتیجه ای وجود ندارد';

  @override
  String get seerrAvailableStatus => 'موجود است';

  @override
  String get seerrRequestedStatus => 'درخواست شده است';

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
    return 'در حال دانلود · $percent%';
  }

  @override
  String get seerrImportingStatus => 'در حال وارد کردن';

  @override
  String itemsCount(int count) {
    return '$count موارد';
  }

  @override
  String get seerrSettings => 'تنظیمات «کشف کنید»';

  @override
  String get requestMore => 'درخواست بیشتر';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'درخواست کنید';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'لغو درخواست';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'بازی در Moon TV';

  @override
  String requestedByName(String name) {
    return 'درخواست شده توسط $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'تایید کنید';

  @override
  String get declineAction => 'رد کردن';

  @override
  String get similar => 'مشابه';

  @override
  String get recommendations => 'توصیه ها';

  @override
  String cancelRequestForTitle(String title) {
    return 'درخواست برای \"$title\" لغو شود؟';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'درخواست‌های $count برای \"$title\" لغو شود؟';
  }

  @override
  String get keep => 'نگه دارید';

  @override
  String get itemNotFoundInLibrary => 'موردی در کتابخانه Moon TV شما یافت نشد';

  @override
  String get errorSearchingLibrary => 'خطا در جستجوی کتابخانه';

  @override
  String budgetAmount(String amount) {
    return 'بودجه: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'درآمد: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'درخواست $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'ارسال درخواست';

  @override
  String get allSeasons => 'تمام فصول';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'گزینه های پیشرفته';

  @override
  String get noServiceServersConfigured => 'هیچ سرور سرویسی پیکربندی نشده است';

  @override
  String get server => 'سرور';

  @override
  String get qualityProfile => 'نمایه کیفیت';

  @override
  String get rootFolder => 'پوشه ریشه';

  @override
  String get showMore => 'نمایش بیشتر';

  @override
  String get appearances => 'نقش‌آفرینی‌ها';

  @override
  String get crewSection => 'خدمه';

  @override
  String ageValue(int age) {
    return 'سن $age';
  }

  @override
  String get noRequests => 'بدون درخواست';

  @override
  String get pendingStatus => 'در انتظار';

  @override
  String get declinedStatus => 'رد کرد';

  @override
  String get partiallyAvailable => 'تا حدی در دسترس است';

  @override
  String get downloadingStatus => 'در حال دانلود';

  @override
  String get approvedStatus => 'تصویب شد';

  @override
  String get notRequestedStatus => 'درخواست نشده است';

  @override
  String get blocklistedStatus => 'فهرست مسدود شده';

  @override
  String get deletedStatus => 'حذف شد';

  @override
  String get failedStatus => 'ناموفق';

  @override
  String get processingStatus => 'در حال پردازش';

  @override
  String modifiedByName(String name) {
    return 'تغییر داده شده توسط $name';
  }

  @override
  String get completedStatus => 'تکمیل شد';

  @override
  String get requestErrorDuplicate => 'این عنوان قبلاً درخواست شده است';

  @override
  String get requestErrorQuota => 'به سقف درخواست رسیدید';

  @override
  String get requestErrorBlocklisted => 'این عنوان در فهرست مسدود است';

  @override
  String get requestErrorNoSeasons => 'فصلی برای درخواست باقی نمانده است';

  @override
  String get requestErrorPermission => 'شما اجازه ثبت این درخواست را ندارید';

  @override
  String get seerrRequestsTitle => 'درخواست‌ها';

  @override
  String get seerrIssuesTitle => 'مشکلات';

  @override
  String get sortNewest => 'جدیدترین';

  @override
  String get sortLastModified => 'آخرین تغییر';

  @override
  String get noIssues => 'هیچ مشکلی وجود ندارد';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining از $limit درخواست فیلم باقی مانده است';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining از $limit درخواست فصل باقی مانده است';
  }

  @override
  String partOfCollectionName(String name) {
    return 'بخشی از $name';
  }

  @override
  String get viewCollection => 'مشاهده مجموعه';

  @override
  String get requestCollection => 'درخواست مجموعه';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total فیلم · $available در دسترس';
  }

  @override
  String requestMoviesCount(int count) {
    return 'درخواست $count فیلم';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'در حال درخواست $current از $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count فیلم درخواست شد';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$ok فیلم از $total فیلم درخواست شد';
  }

  @override
  String get collectionAllRequested =>
      'همه فیلم‌ها از قبل در دسترس یا درخواست شده‌اند';

  @override
  String get reportIssue => 'گزارش مشکل';

  @override
  String get issueTypeVideo => 'ویدیو';

  @override
  String get issueTypeAudio => 'صدا';

  @override
  String get whatsWrong => 'مشکل چیست؟';

  @override
  String get allEpisodes => 'همه قسمت‌ها';

  @override
  String get episode => 'قسمت';

  @override
  String get openStatus => 'باز';

  @override
  String get resolvedStatus => 'حل‌شده';

  @override
  String get resolveAction => 'حل کردن';

  @override
  String get reopenAction => 'بازگشایی';

  @override
  String reportedByName(String name) {
    return 'گزارش‌شده توسط $name';
  }

  @override
  String commentsCount(int count) {
    return '$count نظر';
  }

  @override
  String get addComment => 'افزودن نظر';

  @override
  String get deleteIssueConfirm => 'این مشکل حذف شود؟';

  @override
  String get submitReport => 'ثبت گزارش';

  @override
  String get tmdbScore => 'امتیاز TMDB';

  @override
  String get releaseDateLabel => 'تاریخ انتشار';

  @override
  String get firstAirDateLabel => 'اولین تاریخ هوا';

  @override
  String get revenueLabel => 'درآمد';

  @override
  String get runtimeLabel => 'زمان اجرا';

  @override
  String get budgetLabel => 'بودجه';

  @override
  String get originalLanguageLabel => 'زبان اصلی';

  @override
  String get seasonsLabel => 'فصل‌ها';

  @override
  String get episodesLabel => 'اپیزودها';

  @override
  String get access => 'دسترسی داشته باشید';

  @override
  String get add => 'افزودن';

  @override
  String get address => 'آدرس';

  @override
  String get analytics => 'تجزیه و تحلیل';

  @override
  String get catalog => 'کاتالوگ';

  @override
  String get content => 'محتوا';

  @override
  String get copy => 'کپی کنید';

  @override
  String get create => 'ایجاد کنید';

  @override
  String get disable => 'غیر فعال کردن';

  @override
  String get done => 'انجام شد';

  @override
  String get edit => 'ویرایش';

  @override
  String get encoding => 'رمزگذاری';

  @override
  String get error => 'خطا';

  @override
  String get forward => 'جلو';

  @override
  String get general => 'عمومی';

  @override
  String get go => 'برو';

  @override
  String get install => 'نصب کنید';

  @override
  String get installed => 'نصب شده است';

  @override
  String get interval => 'فاصله';

  @override
  String get name => 'نام';

  @override
  String get networking => 'شبکه سازی';

  @override
  String get next => 'بعدی';

  @override
  String get path => 'مسیر';

  @override
  String get paused => 'مکث کرد';

  @override
  String get permissions => 'مجوزها';

  @override
  String get play => 'پخش';

  @override
  String get pause => 'مکث';

  @override
  String get processing => 'پردازش';

  @override
  String get profile => 'نمایه';

  @override
  String get provider => 'ارائه دهنده';

  @override
  String get refresh => 'تازه کردن';

  @override
  String get remote => 'کنترل از راه دور';

  @override
  String get rename => 'تغییر نام دهید';

  @override
  String get revoke => 'لغو';

  @override
  String get role => 'نقش';

  @override
  String get root => 'ریشه';

  @override
  String get run => 'اجرا کنید';

  @override
  String get search => 'جستجو';

  @override
  String get select => 'انتخاب کنید';

  @override
  String get send => 'ارسال کنید';

  @override
  String get sessions => 'جلسات';

  @override
  String get set => 'تنظیم کنید';

  @override
  String get status => 'وضعیت';

  @override
  String get stop => 'توقف';

  @override
  String get streaming => 'پخش جریانی';

  @override
  String get time => 'زمان';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'حذف نصب کنید';

  @override
  String get up => 'بالا';

  @override
  String get update => 'به روز رسانی';

  @override
  String get upload => 'آپلود کنید';

  @override
  String get unmute => 'باصدا کردن';

  @override
  String get mute => 'بی‌صدا';

  @override
  String get branding => 'برندسازی';

  @override
  String get adminDrawerDashboard => 'داشبورد';

  @override
  String get adminDrawerAnalytics => 'تجزیه و تحلیل';

  @override
  String get adminDrawerSettings => 'تنظیمات';

  @override
  String get adminDrawerBranding => 'برندسازی';

  @override
  String get adminDrawerUsers => 'کاربران';

  @override
  String get adminDrawerLibraries => 'کتابخانه‌ها';

  @override
  String get adminDrawerDisplay => 'نمایش';

  @override
  String get adminDrawerMetadata => 'فراداده';

  @override
  String get adminDrawerNfo => 'تنظیمات NFO';

  @override
  String get adminDrawerTranscoding => 'رمزگذاری';

  @override
  String get adminDrawerResume => 'ادامه';

  @override
  String get adminDrawerStreaming => 'پخش جریانی';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'دستگاه ها';

  @override
  String get adminDrawerActivity => 'فعالیت';

  @override
  String get adminDrawerNetworking => 'شبکه سازی';

  @override
  String get adminDrawerApiKeys => 'کلیدهای API';

  @override
  String get adminDrawerBackups => 'پشتیبان گیری';

  @override
  String get adminDrawerLogs => 'سیاههها';

  @override
  String get adminDrawerScheduledTasks => 'وظایف برنامه ریزی شده';

  @override
  String get adminDrawerPlugins => 'پلاگین ها';

  @override
  String get adminDrawerRepositories => 'مخازن';

  @override
  String get adminDrawerLiveTv => 'تلویزیون زنده';

  @override
  String get adminExitTooltip => 'خروج از مدیریت';

  @override
  String get adminDashboardLoadFailed => 'داشبورد بارگیری نشد';

  @override
  String get adminMediaOverview => 'مروری بر رسانه ها';

  @override
  String get adminMediaTotalsError => 'مجموع رسانه سرور بارگیری نشد.';

  @override
  String get adminMediaOverviewSubtitle =>
      'یک مطالعه سریع در مورد مقدار محتوا در این سرور.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'به‌روزرسانی‌های افزونه موجود است: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'افزونه هایی که نیاز به راه اندازی مجدد دارند: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'کارهای برنامه ریزی شده ناموفق: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'هشدار/خطاهای اخیر: $count';
  }

  @override
  String get analyticsMediaDistribution => 'توزیع رسانه ای';

  @override
  String get analyticsVideoCodecs => 'کدک های ویدیویی';

  @override
  String get analyticsAudioCodecs => 'کدک های صوتی';

  @override
  String get analyticsContainers => 'ظروف';

  @override
  String get analyticsTopGenres => 'ژانرهای برتر';

  @override
  String get analyticsReleaseYears => 'سال های انتشار';

  @override
  String get analyticsContentRatings => 'رتبه بندی محتوا';

  @override
  String get analyticsRuntimeBuckets => 'سطل های زمان اجرا';

  @override
  String get analyticsFileFormats => 'فرمت های فایل';

  @override
  String get analyticsNoData => 'داده ای موجود نیست.';

  @override
  String get adminServerInfo => 'اطلاعات سرور';

  @override
  String get adminRestartPending => 'راه اندازی مجدد در انتظار';

  @override
  String get adminServerPaths => 'مسیرهای سرور';

  @override
  String get adminServerActions => 'اقدامات سرور';

  @override
  String get adminRestartServer => 'سرور را مجددا راه اندازی کنید';

  @override
  String get adminShutdownServer => 'خاموش شدن سرور';

  @override
  String get adminScanLibraries => 'اسکن کتابخانه ها';

  @override
  String get adminLibraryScanStarted => 'اسکن کتابخانه شروع شد';

  @override
  String errorGeneric(String error) {
    return 'خطا: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'راه اندازی مجدد سرور در حال انجام است';

  @override
  String get adminServerRebootMessage =>
      'راه اندازی مجدد سرور در حال انجام است، لطفاً Moon TV را مجددا راه اندازی کنید';

  @override
  String get adminActiveSessions => 'جلسات فعال';

  @override
  String get adminSessionsLoadFailed => 'جلسات بارگیری نشد';

  @override
  String get adminNoActiveSessions => 'بدون جلسه فعال';

  @override
  String get adminRecentActivity => 'فعالیت اخیر';

  @override
  String get adminNoRecentActivity => 'هیچ فعالیت اخیری وجود ندارد';

  @override
  String adminCommandFailed(String error) {
    return 'دستور ناموفق بود: $error';
  }

  @override
  String get adminSendMessage => 'ارسال پیام';

  @override
  String get adminMessageTextHint => 'متن پیام';

  @override
  String get adminSetVolume => 'تنظیم صدا';

  @override
  String get sessionPrev => 'قبلی';

  @override
  String get sessionRewind => 'عقب';

  @override
  String get sessionForward => 'جلو';

  @override
  String get sessionNext => 'بعدی';

  @override
  String get sessionVolumeDown => 'جلد –';

  @override
  String get sessionVolumeUp => 'جلد +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'در حال پخش';

  @override
  String get volume => 'میزان صدا';

  @override
  String get actions => 'اقدامات';

  @override
  String get videoCodec => 'کدک ویدیویی';

  @override
  String get audioCodec => 'کدک صوتی';

  @override
  String get hwAccel => 'شتاب سخت‌افزاری';

  @override
  String get completion => 'تکمیل';

  @override
  String get direct => 'مستقیم';

  @override
  String get adminDisconnect => 'قطع کن';

  @override
  String get failedToLoad => 'بارگیری نشد';

  @override
  String get adminClearDates => 'تاریخ ها را پاک کنید';

  @override
  String get adminActivitySeverityAll => 'همه سطوح اهمیت';

  @override
  String get adminActivityDateRange => 'بازه زمانی';

  @override
  String adminActivityLoadFailed(String error) {
    return 'گزارش فعالیت بارگیری نشد: $error';
  }

  @override
  String get adminNoActivityEntries => 'هیچ ورودی فعالیتی وجود ندارد';

  @override
  String get adminEditDeviceName => 'ویرایش نام دستگاه';

  @override
  String get adminCustomName => 'نام سفارشی';

  @override
  String get adminDeviceNameUpdated => 'نام دستگاه به روز شد';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'دستگاه به‌روزرسانی نشد: $error';
  }

  @override
  String get adminDeleteDevice => 'دستگاه را حذف کنید';

  @override
  String get adminDeviceDeleted => 'دستگاه حذف شد';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'دستگاه حذف نشد: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'دستگاه «$name» حذف شود؟ کاربر باید دوباره در این دستگاه وارد شود.';
  }

  @override
  String get adminDeleteAllDevices => 'حذف همه دستگاه‌ها';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count دستگاه حذف شود؟ کاربران متأثر باید دوباره وارد شوند. دستگاه فعلی شما تحت تأثیر قرار نمی‌گیرد.';
  }

  @override
  String get adminDevicesDeletedAll => 'دستگاه‌ها حذف شدند';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'برخی دستگاه‌ها حذف شدند؛ $count دستگاه حذف نشد.';
  }

  @override
  String get adminDevicesLoadFailed => 'دستگاه‌ها بارگیری نشد';

  @override
  String get adminSearchDevices => 'جستجوی دستگاه ها';

  @override
  String get adminThisDevice => 'این دستگاه';

  @override
  String get adminEditName => 'ویرایش نام';

  @override
  String get adminLibrariesLoadFailed => 'کتابخانه ها بارگیری نشد';

  @override
  String get adminNoLibraries => 'هیچ کتابخانه ای پیکربندی نشده است';

  @override
  String get adminScanAllLibraries => 'اسکن تمام کتابخانه ها';

  @override
  String get adminAddLibrary => 'افزودن کتابخانه';

  @override
  String adminScanFailed(String error) {
    return 'اسکن شروع نشد: $error';
  }

  @override
  String get adminRenameLibrary => 'تغییر نام کتابخانه';

  @override
  String get adminNewName => 'نام جدید';

  @override
  String adminLibraryRenamed(String name) {
    return 'کتابخانه به \"$name\" تغییر نام داد';
  }

  @override
  String adminRenameFailed(String error) {
    return 'تغییر نام انجام نشد: $error';
  }

  @override
  String get adminDeleteLibrary => 'حذف کتابخانه';

  @override
  String adminLibraryDeleted(String name) {
    return 'کتابخانه \"$name\" حذف شد';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'کتابخانه حذف نشد: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'مسیر اضافه نشد: $error';
  }

  @override
  String get adminRemovePath => 'مسیر را حذف کنید';

  @override
  String adminRemovePathConfirm(String path) {
    return '«$path» از این کتابخانه حذف شود؟';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'مسیر حذف نشد: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'گزینه های کتابخانه ذخیره شد';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'گزینه‌ها ذخیره نشد: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'کتابخانه بارگیری نشد';

  @override
  String get adminNoMediaPaths => 'هیچ مسیر رسانه ای پیکربندی نشده است';

  @override
  String get adminAddPath => 'اضافه کردن مسیر';

  @override
  String get adminBrowseFilesystem => 'مرور سیستم فایل سرور:';

  @override
  String get adminSaveOptions => 'ذخیره گزینه ها';

  @override
  String get adminPreferredMetadataLanguage => 'زبان فراداده ترجیحی';

  @override
  String get adminMetadataLanguageHint => 'به عنوان مثال en, de, fr';

  @override
  String get adminMetadataCountryCode => 'کد کشور فراداده';

  @override
  String get adminMetadataCountryHint => 'به عنوان مثال ایالات متحده، DE، FR';

  @override
  String get adminLibraryTabPaths => 'مسیرها';

  @override
  String get adminLibraryTabOptions => 'گزینه‌ها';

  @override
  String get adminLibraryTabDownloaders => 'دانلودکننده‌ها';

  @override
  String get adminLibMetadataSavers => 'ذخیره‌کننده‌های فراداده';

  @override
  String get adminLibSubtitleDownloaders => 'دانلودکننده‌های زیرنویس';

  @override
  String get adminLibLyricDownloaders => 'دانلودکننده‌های متن ترانه';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'دانلودکننده‌های فراداده: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'دریافت‌کننده‌های تصویر: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'این سرور هیچ دانلودکننده‌ای برای این نوع کتابخانه ارائه نمی‌دهد.';

  @override
  String get adminLibrarySectionGeneral => 'عمومی';

  @override
  String get adminLibrarySectionMetadata => 'فراداده';

  @override
  String get adminLibrarySectionEmbedded => 'اطلاعات توکار';

  @override
  String get adminLibrarySectionSubtitles => 'زیرنویس‌ها';

  @override
  String get adminLibrarySectionImages => 'تصاویر';

  @override
  String get adminLibrarySectionSeries => 'سریال‌ها';

  @override
  String get adminLibrarySectionMusic => 'موسیقی';

  @override
  String get adminLibrarySectionMovies => 'فیلم‌ها';

  @override
  String get adminLibRealtimeMonitor => 'فعال کردن پایش بی‌درنگ';

  @override
  String get adminLibRealtimeMonitorHint =>
      'تغییرات فایل‌ها شناسایی و به‌طور خودکار پردازش می‌شوند.';

  @override
  String get adminLibArchiveMediaFiles =>
      'در نظر گرفتن آرشیوها به‌عنوان فایل رسانه';

  @override
  String get adminLibEnablePhotos => 'نمایش عکس‌ها';

  @override
  String get adminLibSaveLocalMetadata => 'ذخیره آثار هنری در پوشه‌های رسانه';

  @override
  String get adminLibRefreshInterval => 'به‌روزرسانی خودکار فراداده';

  @override
  String get adminLibRefreshNever => 'هرگز';

  @override
  String get adminLibDefault => 'پیش‌فرض';

  @override
  String get adminLibDisplayTitle => 'نمایش';

  @override
  String get adminLibDisplaySection => 'نمایش کتابخانه';

  @override
  String get adminLibFolderView =>
      'نمایش نمای پوشه برای نشان دادن پوشه‌های رسانه ساده';

  @override
  String get adminLibSpecialsInSeasons =>
      'نمایش قسمت‌های ویژه در فصلی که پخش شده‌اند';

  @override
  String get adminLibGroupMovies => 'گروه‌بندی فیلم‌ها در مجموعه‌ها';

  @override
  String get adminLibGroupShows => 'گروه‌بندی سریال‌ها در مجموعه‌ها';

  @override
  String get adminLibExternalSuggestions => 'نمایش محتوای خارجی در پیشنهادها';

  @override
  String get adminLibDateAddedSection => 'رفتار تاریخ افزودن';

  @override
  String get adminLibDateAddedLabel => 'استفاده از تاریخ افزودن بر اساس';

  @override
  String get adminLibDateAddedImport => 'تاریخ پویش در کتابخانه';

  @override
  String get adminLibDateAddedFile => 'تاریخ ایجاد فایل';

  @override
  String get adminLibMetadataTitle => 'فراداده و تصاویر';

  @override
  String get adminLibMetadataLangSection => 'زبان ترجیحی فراداده';

  @override
  String get adminLibChaptersSection => 'فصل‌ها';

  @override
  String get adminLibDummyChapterDuration => 'مدت فصل ساختگی (ثانیه)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'طول فصل‌هایی که برای رسانه‌های بدون فصل ساخته می‌شوند. برای غیرفعال کردن روی 0 تنظیم کنید.';

  @override
  String get adminLibChapterImageResolution => 'وضوح تصویر فصل';

  @override
  String get adminLibNfoTitle => 'تنظیمات NFO';

  @override
  String get adminLibNfoHelp =>
      'فراداده NFO با Kodi و کلاینت‌های مشابه سازگار است. این تنظیمات برای همه کتابخانه‌هایی که فراداده NFO ذخیره می‌کنند اعمال می‌شود.';

  @override
  String get adminLibKodiUser =>
      'کاربری که داده‌های تماشای او در فایل‌های NFO ذخیره می‌شود';

  @override
  String get adminLibSaveImagePaths => 'ذخیره مسیر تصاویر در فایل‌های NFO';

  @override
  String get adminLibPathSubstitution =>
      'فعال کردن جایگزینی مسیر برای مسیرهای تصویر NFO';

  @override
  String get adminLibExtraThumbs =>
      'کپی تصاویر extrafanart در پوشه extrathumbs';

  @override
  String get adminLibNone => 'هیچ‌کدام';

  @override
  String adminLibRefreshDays(int days) {
    return '$days روز';
  }

  @override
  String get adminLibEmbeddedTitles => 'استفاده از عنوان‌های توکار';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'استفاده از عنوان‌های توکار برای موارد اضافی';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'استفاده از اطلاعات توکار قسمت';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'اجازه زیرنویس‌های توکار';

  @override
  String get adminLibEmbeddedAllowAll => 'اجازه همه';

  @override
  String get adminLibEmbeddedAllowText => 'فقط متنی';

  @override
  String get adminLibEmbeddedAllowImage => 'فقط تصویری';

  @override
  String get adminLibEmbeddedAllowNone => 'هیچ‌کدام';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'رد کردن دانلود در صورت وجود زیرنویس توکار';

  @override
  String get adminLibSkipIfAudioMatches =>
      'رد کردن دانلود اگر ترک صوتی با زبان دانلود مطابقت داشته باشد';

  @override
  String get adminLibRequirePerfectMatch => 'الزام تطابق کامل زیرنویس';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'ذخیره زیرنویس‌ها در پوشه‌های رسانه';

  @override
  String get adminLibChapterImageExtraction => 'استخراج تصاویر فصل';

  @override
  String get adminLibChapterImagesDuringScan =>
      'استخراج تصاویر فصل هنگام پویش کتابخانه';

  @override
  String get adminLibTrickplayExtraction =>
      'فعال کردن استخراج تصاویر Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'استخراج تصاویر Trickplay هنگام پویش کتابخانه';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'ذخیره تصاویر Trickplay در پوشه‌های رسانه';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'ادغام خودکار سریال‌هایی که در چند پوشه پراکنده‌اند';

  @override
  String get adminLibSeasonZeroName => 'نام نمایشی فصل صفر';

  @override
  String get adminLibLufsScan => 'فعال کردن پویش LUFS برای یکسان‌سازی صدا';

  @override
  String get adminLibPreferNonstandardArtist =>
      'ترجیح برچسب هنرمندان غیراستاندارد';

  @override
  String get adminLibAutoAddToCollection =>
      'افزودن خودکار فیلم‌ها به مجموعه‌ها';

  @override
  String get adminLibraryNameRequired => 'نام کتابخانه الزامی است';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'کتابخانه ایجاد نشد: $error';
  }

  @override
  String get adminLibraryName => 'نام کتابخانه';

  @override
  String get adminSelectedPaths => 'مسیرهای انتخاب شده:';

  @override
  String get adminNoPathsAdded =>
      'هیچ مسیری اضافه نشده است (بعدا می توان اضافه کرد)';

  @override
  String get adminCreateLibrary => 'ایجاد کتابخانه';

  @override
  String get paths => 'مسیرها:';

  @override
  String get adminDisableUser => 'کاربر را غیرفعال کنید';

  @override
  String get adminEnableUser => 'کاربر را فعال کنید';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name غیرفعال شود؟ آنها نمی توانند وارد سیستم شوند.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name فعال شود؟ آنها می توانند دوباره وارد سیستم شوند.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'کاربر \"$name\" غیرفعال شد';
  }

  @override
  String adminUserEnabled(String name) {
    return 'کاربر \"$name\" فعال شد';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'خط مشی کاربر به روز نشد: $error';
  }

  @override
  String get adminUsersLoadFailed => 'بارگیری کاربران انجام نشد';

  @override
  String get adminSearchUsers => 'جستجوی کاربران';

  @override
  String get adminEditUser => 'ویرایش کاربر';

  @override
  String get adminAddUser => 'افزودن کاربر';

  @override
  String adminUserCreateFailed(String error) {
    return 'کاربر ایجاد نشد: $error';
  }

  @override
  String get adminCreateUser => 'کاربر ایجاد کنید';

  @override
  String get adminPasswordOptional => 'رمز عبور (اختیاری)';

  @override
  String get adminUsernameRequired => 'نام کاربری نمی تواند خالی باشد';

  @override
  String get adminNoProfileChanges =>
      'هیچ تغییری در نمایه برای ذخیره وجود ندارد';

  @override
  String get adminProfileSaved => 'نمایه ذخیره شد';

  @override
  String adminSaveFailed(String error) {
    return 'ذخیره نشد: $error';
  }

  @override
  String get adminPermissionsSaved => 'مجوزها ذخیره شد';

  @override
  String get adminPasswordsMismatch => 'گذرواژه ها مطابقت ندارند';

  @override
  String adminFailed(String error) {
    return 'ناموفق: $error';
  }

  @override
  String get adminUserLoadFailed => 'کاربر بارگیری نشد';

  @override
  String get adminBackToUsers => 'بازگشت به کاربران';

  @override
  String get adminSaveProfile => 'ذخیره نمایه';

  @override
  String get adminDeleteUser => 'حذف کاربر';

  @override
  String get admin => 'مدیر';

  @override
  String get adminFullAccessWarning =>
      'مدیران دسترسی کامل به سرور دارند. با احتیاط اعطا کنید.';

  @override
  String get administrator => 'مدیر';

  @override
  String get adminHiddenUser => 'کاربر پنهان';

  @override
  String get disabled => 'غیرفعال';

  @override
  String get adminAllowMediaPlayback => 'اجازه پخش رسانه را بدهید';

  @override
  String get adminAllowAudioTranscoding => 'اجازه رمزگذاری صدا';

  @override
  String get adminAllowVideoTranscoding => 'اجازه رمزگذاری ویدیو';

  @override
  String get adminAllowRemuxing => 'اجازه ریمکس کردن';

  @override
  String get adminForceRemoteTranscoding => 'اجباری رمزگذاری منبع از راه دور';

  @override
  String get adminAllowContentDeletion => 'اجازه حذف محتوا';

  @override
  String get adminAllowContentDownloading => 'اجازه دانلود محتوا';

  @override
  String get adminAllowPublicSharing => 'اجازه اشتراک گذاری عمومی';

  @override
  String get adminAllowRemoteControl =>
      'اجازه کنترل از راه دور سایر کاربران را بدهید';

  @override
  String get adminAllowSharedDeviceControl => 'اجازه کنترل دستگاه مشترک';

  @override
  String get adminAllowRemoteAccess => 'اجازه دسترسی از راه دور';

  @override
  String get adminRemoteBitrateLimit => 'محدودیت نرخ بیت کلاینت راه دور (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'بدون محدودیت خالی بگذارید';

  @override
  String get adminMaxActiveSessions => 'حداکثر جلسات فعال';

  @override
  String get adminAllowLiveTvAccess => 'اجازه دسترسی به تلویزیون زنده';

  @override
  String get adminAllowLiveTvManagement => 'اجازه مدیریت تلویزیون زنده';

  @override
  String get adminAllowCollectionManagement => 'اجازه مدیریت مجموعه';

  @override
  String get adminAllowSubtitleManagement => 'اجازه مدیریت زیرنویس';

  @override
  String get adminAllowLyricManagement => 'اجازه مدیریت غزل';

  @override
  String get adminSavePermissions => 'ذخیره مجوزها';

  @override
  String get adminEnableAllLibraryAccess =>
      'دسترسی به تمام کتابخانه ها را فعال کنید';

  @override
  String get adminSaveAccess => 'ذخیره دسترسی';

  @override
  String get adminChangePassword => 'رمز عبور را تغییر دهید';

  @override
  String get adminNewPassword => 'رمز عبور جدید';

  @override
  String get adminConfirmPassword => 'رمز عبور را تایید کنید';

  @override
  String get adminSetPassword => 'رمز عبور را تنظیم کنید';

  @override
  String get adminResetPassword => 'بازنشانی رمز عبور';

  @override
  String get adminPasswordReset => 'بازنشانی رمز عبور';

  @override
  String get adminPasswordUpdated => 'رمز به روز شد';

  @override
  String get adminUserSettings => 'تنظیمات کاربر';

  @override
  String get adminLibraryAccess => 'دسترسی به کتابخانه';

  @override
  String get adminDeviceAndChannelAccess => 'دسترسی به دستگاه و کانال';

  @override
  String get adminEnableAllDevices => 'دسترسی به همه دستگاه ها را فعال کنید';

  @override
  String get adminEnableAllChannels => 'دسترسی به همه کانال ها را فعال کنید';

  @override
  String get adminParentalControl => 'کنترل والدین';

  @override
  String get adminMaxParentalRating => 'حداکثر رده‌بندی سنی مجاز';

  @override
  String get adminMaxParentalRatingHint =>
      'محتوای با رده‌بندی بالاتر از این کاربر پنهان می‌شود.';

  @override
  String get adminParentalRatingNone => 'هیچ‌کدام';

  @override
  String get adminBlockUnratedItems =>
      'مسدود کردن مواردی که اطلاعات رده‌بندی ندارند یا رده‌بندی‌شان ناشناخته است';

  @override
  String get adminUnratedBook => 'کتاب‌ها';

  @override
  String get adminUnratedChannelContent => 'کانال‌ها';

  @override
  String get adminUnratedLiveTvChannel => 'تلویزیون زنده';

  @override
  String get adminUnratedMovie => 'فیلم‌ها';

  @override
  String get adminUnratedMusic => 'موسیقی';

  @override
  String get adminUnratedTrailer => 'تریلرها';

  @override
  String get adminUnratedSeries => 'سریال‌ها';

  @override
  String get adminAccessSchedules => 'زمان‌بندی‌های دسترسی';

  @override
  String get adminAccessSchedulesHint =>
      'دسترسی فقط در زمان‌های زمان‌بندی‌شده زیر مجاز است. وقتی زمان‌بندی‌ای تنظیم نشده باشد، دسترسی در تمام طول روز مجاز است.';

  @override
  String get adminAddSchedule => 'افزودن زمان‌بندی';

  @override
  String get adminScheduleDay => 'روز';

  @override
  String get adminScheduleStart => 'شروع';

  @override
  String get adminScheduleEnd => 'پایان';

  @override
  String get adminDayEveryday => 'هر روز';

  @override
  String get adminDayWeekday => 'روزهای هفته';

  @override
  String get adminDayWeekend => 'آخر هفته';

  @override
  String get adminDaySunday => 'یکشنبه';

  @override
  String get adminDayMonday => 'دوشنبه';

  @override
  String get adminDayTuesday => 'سه‌شنبه';

  @override
  String get adminDayWednesday => 'چهارشنبه';

  @override
  String get adminDayThursday => 'پنجشنبه';

  @override
  String get adminDayFriday => 'جمعه';

  @override
  String get adminDaySaturday => 'شنبه';

  @override
  String get adminAllowedTags => 'برچسب‌های مجاز';

  @override
  String get adminAllowedTagsHint =>
      'فقط محتوای دارای این برچسب‌ها نمایش داده می‌شود. برای اجازه به همه، خالی بگذارید.';

  @override
  String get adminBlockedTags => 'برچسب‌های مسدود';

  @override
  String get adminBlockedTagsHint =>
      'محتوای دارای این برچسب‌ها از این کاربر پنهان می‌شود.';

  @override
  String get adminAddTag => 'افزودن برچسب';

  @override
  String get adminEnabledDevices => 'دستگاه‌های فعال';

  @override
  String get adminEnabledChannels => 'کانال‌های فعال';

  @override
  String get adminAuthProvider => 'ارائه‌دهنده احراز هویت';

  @override
  String get adminPasswordResetProvider => 'ارائه‌دهنده بازنشانی رمز عبور';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'حداکثر تلاش‌های ناموفق ورود پیش از قفل شدن';

  @override
  String get adminLoginAttemptsHint =>
      'برای مقدار پیش‌فرض روی 0 و برای غیرفعال کردن قفل شدن روی -1 تنظیم کنید.';

  @override
  String get adminSyncPlayAccess => 'دسترسی SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin => 'اجازه ساخت و پیوستن به گروه‌ها';

  @override
  String get adminSyncPlayJoin => 'اجازه پیوستن به گروه‌ها';

  @override
  String get adminSyncPlayNone => 'بدون دسترسی';

  @override
  String get adminContentDeletionFolders => 'اجازه حذف محتوا از';

  @override
  String get adminResetPasswordWarning =>
      'با این کار رمز عبور حذف می شود. کاربر می تواند بدون رمز ورود وارد شود.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'سرور HTTP را برگرداند $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'آیا مطمئن هستید که می خواهید $name را حذف کنید؟';
  }

  @override
  String adminUserDeleted(String name) {
    return 'کاربر \"$name\" حذف شد';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'کاربر حذف نشد: $error';
  }

  @override
  String get adminCreateApiKey => 'کلید API ایجاد کنید';

  @override
  String get adminAppName => 'نام برنامه';

  @override
  String get adminApiKeyCreated => 'کلید API ایجاد شد';

  @override
  String get adminApiKeyCreatedNoToken =>
      'کلید با موفقیت ایجاد شد. سرور توکن را برنگرداند. کلیدهای API سرور را بررسی کنید.';

  @override
  String get adminKeyCopied => 'کلید در کلیپ بورد کپی شد';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'کلید ایجاد نشد: $error';
  }

  @override
  String get adminKeyTokenMissing => 'رمز کلید در پاسخ سرور وجود ندارد';

  @override
  String get adminRevokeApiKey => 'لغو کلید API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'کلید برای $name لغو شود؟';
  }

  @override
  String get adminApiKeyRevoked => 'کلید API باطل شد';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'کلید لغو نشد: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'کلیدهای API بارگیری نشد';

  @override
  String get adminApiKeysTitle => 'کلیدهای API';

  @override
  String get adminCreateKey => 'کلید ایجاد کنید';

  @override
  String get adminNoApiKeys => 'هیچ کلید API یافت نشد';

  @override
  String get adminUnknownApp => 'برنامه ناشناخته';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'رمز: $token\\nایجاد شده: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'ایجاد پشتیبان';

  @override
  String get adminBackupInclude =>
      'انتخاب کنید چه چیزی در پشتیبان گنجانده شود.';

  @override
  String get adminBackupDatabase => 'پایگاه داده';

  @override
  String get adminBackupDatabaseAlways => 'همیشه گنجانده می‌شود';

  @override
  String get adminBackupMetadata => 'فراداده';

  @override
  String get adminBackupSubtitles => 'زیرنویس‌ها';

  @override
  String get adminBackupTrickplay => 'تصاویر Trickplay';

  @override
  String get adminCreatingBackup => 'در حال ایجاد پشتیبان...';

  @override
  String get adminBackupCreated => 'پشتیبان گیری با موفقیت ایجاد شد';

  @override
  String adminBackupCreateFailed(String error) {
    return 'پشتیبان‌گیری ایجاد نشد: $error';
  }

  @override
  String get adminBackupPathMissing => 'مسیر پشتیبان در پاسخ سرور وجود ندارد';

  @override
  String adminBackupManifest(String name) {
    return 'مانیفست: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'مانیفست بارگیری نشد: $error';
  }

  @override
  String get adminConfirmRestore => 'Restore را تایید کنید';

  @override
  String get adminRestoringBackup => 'در حال بازیابی نسخه پشتیبان...';

  @override
  String adminRestoreFailed(String error) {
    return 'پشتیبان‌گیری بازیابی نشد: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'پشتیبان‌گیری بارگیری نشد';

  @override
  String get adminCreateBackup => 'ایجاد پشتیبان';

  @override
  String get adminNoBackups => 'هیچ نسخه پشتیبان پیدا نشد';

  @override
  String get adminViewDetails => 'مشاهده جزئیات';

  @override
  String get restore => 'بازیابی کنید';

  @override
  String get adminLogsLoadFailed => 'گزارش‌های سرور بارگیری نشد';

  @override
  String get adminNoLogFiles => 'هیچ فایل گزارشی یافت نشد';

  @override
  String get adminLogCopied => 'گزارش در کلیپ بورد کپی شد';

  @override
  String get adminSaveLogFile => 'ذخیره فایل گزارش';

  @override
  String adminSavedTo(String path) {
    return 'ذخیره شده در $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'فایل ذخیره نشد: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName بارگیری نشد';
  }

  @override
  String get adminSearchInLog => 'جستجو در ورود';

  @override
  String get adminNoMatchingLines => 'بدون خطوط منطبق';

  @override
  String adminTasksLoadFailed(String error) {
    return 'وظایف بارگیری نشد: $error';
  }

  @override
  String get adminNoScheduledTasks => 'هیچ کار برنامه ریزی شده ای پیدا نشد';

  @override
  String get adminNoTasksMatchFilter => 'هیچ کاری با فیلتر فعلی مطابقت ندارد';

  @override
  String adminTaskStartFailed(String error) {
    return 'شروع کار ناموفق بود: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'کار متوقف نشد: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'کار بارگیری نشد: $error';
  }

  @override
  String get adminRunNow => 'اکنون اجرا کنید';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'ماشه حذف نشد: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'ماشه اضافه نشد: $error';
  }

  @override
  String get adminLastExecution => 'آخرین اعدام';

  @override
  String get adminTriggers => 'محرک ها';

  @override
  String get adminAddTrigger => 'ماشه را اضافه کنید';

  @override
  String get adminNoTriggers => 'هیچ محرکی پیکربندی نشده است';

  @override
  String get adminTriggerType => 'نوع ماشه';

  @override
  String get adminTimeLimit => 'محدودیت زمانی (اختیاری)';

  @override
  String get adminNoLimit => 'بدون محدودیت';

  @override
  String adminHours(String hours) {
    return '$hours ساعت(ها)';
  }

  @override
  String get adminDayOfWeek => 'روز هفته';

  @override
  String get adminSearchPlugins => 'جستجوی افزونه ها...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'تغییر پلاگین انجام نشد: $error';
  }

  @override
  String get adminUninstallPlugin => 'حذف نصب افزونه';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'آیا مطمئن هستید که می‌خواهید «$name» را حذف نصب کنید؟';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'پلاگین حذف نصب نشد: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'بسته نصب نشد: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'به روز رسانی نصب نشد: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'پلاگین ها بارگیری نشد: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'هیچ افزونه ای با جستجوی شما مطابقت ندارد';

  @override
  String get adminNoPluginsInstalled => 'هیچ پلاگینی نصب نشده است';

  @override
  String adminInstallUpdate(String version) {
    return 'نصب به‌روزرسانی (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'کاتالوگ بارگیری نشد: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'هیچ بسته ای با جستجوی شما مطابقت ندارد';

  @override
  String get adminNoPackagesAvailable => 'هیچ بسته ای موجود نیست';

  @override
  String get adminExperimentalIntegration => 'ادغام تجربی';

  @override
  String get adminExperimentalWarning =>
      'ادغام تنظیمات افزونه هنوز آزمایشی است. برخی از صفحات تنظیمات ممکن است به درستی ارائه نشوند.';

  @override
  String get continueAction => 'ادامه دهید';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" پس از راه اندازی مجدد سرور حذف خواهد شد';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'حذف نصب نشد: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'در حال به روز رسانی \"$name\" به v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'تنظیمات باز نشد: نشانه تأیید وجود ندارد.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'افزونه بارگیری نشد: $error';
  }

  @override
  String get adminPluginNotFound => 'افزونه پیدا نشد';

  @override
  String adminPluginVersion(String version) {
    return 'نسخه $version';
  }

  @override
  String get adminEnablePlugin => 'افزونه را فعال کنید';

  @override
  String get adminPluginSettingsPage => 'صفحه تنظیمات افزونه';

  @override
  String get adminRevisionHistory => 'تاریخچه تجدید نظر';

  @override
  String get adminNoChangelog => 'تغییراتی در دسترس نیست.';

  @override
  String get adminRemoveRepository => 'Repository را حذف کنید';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'آیا مطمئن هستید که می خواهید \"$name\" را حذف کنید؟';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'مخازن ذخیره نشد: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'بارگیری مخازن انجام نشد: $error';
  }

  @override
  String get adminRepositoryNameHint => 'به عنوان مثال Jellyfin پایدار';

  @override
  String get adminRepositoryUrl => 'URL مخزن';

  @override
  String get adminAddEntry => 'افزودن ورودی';

  @override
  String get adminInvalidUrl => 'URL نامعتبر است';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'بارگیری تنظیمات افزونه ممکن نیست: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri باز نشد';
  }

  @override
  String get adminOpenInBrowser => 'در مرورگر باز کنید';

  @override
  String get adminOpenExternally => 'خارجی باز کنید';

  @override
  String get adminGeneralSettings => 'تنظیمات عمومی';

  @override
  String get adminServerName => 'نام سرور';

  @override
  String get adminPreferredMetadataCountry => 'کشور فراداده ترجیحی';

  @override
  String get adminCachePath => 'مسیر کش';

  @override
  String get adminMetadataPath => 'مسیر فراداده';

  @override
  String get adminLibraryScanConcurrency => 'همزمانی اسکن کتابخانه';

  @override
  String get adminParallelImageEncodingLimit => 'محدودیت رمزگذاری تصویر موازی';

  @override
  String get adminSlowResponseThreshold => 'آستانه پاسخ آهسته (ms)';

  @override
  String get adminBrandingSaved => 'تنظیمات نام تجاری ذخیره شد';

  @override
  String get adminBrandingLoadFailed => 'تنظیمات نام تجاری بارگیری نشد';

  @override
  String get adminLoginDisclaimer => 'سلب مسئولیت ورود';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML در زیر فرم ورود نمایش داده می شود';

  @override
  String get adminCustomCss => 'CSS سفارشی';

  @override
  String get adminCustomCssHint => 'CSS سفارشی روی رابط وب اعمال می شود';

  @override
  String get adminEnableSplashScreen => 'روشن کردن صفحه نمایش را فعال کنید';

  @override
  String get adminStreamingSaved => 'تنظیمات پخش جریانی ذخیره شد';

  @override
  String get adminStreamingLoadFailed => 'تنظیمات پخش جریانی بارگیری نشد';

  @override
  String get adminStreamingDescription =>
      'محدودیت‌های جهانی نرخ بیت جریان را برای اتصالات از راه دور تنظیم کنید.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'محدودیت نرخ بیت کلاینت راه دور (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'خالی یا 0 برای نامحدود بگذارید';

  @override
  String get adminPlaybackSaved => 'تنظیمات پخش ذخیره شد';

  @override
  String get adminPlaybackLoadFailed => 'تنظیمات پخش بارگیری نشد';

  @override
  String get adminPlaybackTranscoding => 'پخش / رمزگذاری';

  @override
  String get adminHardwareAcceleration => 'شتاب سخت افزاری';

  @override
  String get adminVaapiDevice => 'دستگاه VA-API';

  @override
  String get adminEnableHardwareEncoding => 'رمزگذاری سخت افزاری را فعال کنید';

  @override
  String get adminEnableHardwareDecoding =>
      'فعال کردن رمزگشایی سخت افزاری برای:';

  @override
  String get adminEncodingThreads => 'رشته های رمزگذاری';

  @override
  String get adminAutomatic => '0 = خودکار';

  @override
  String get adminTranscodingTempPath => 'مسیر موقت رمزگذاری';

  @override
  String get adminEnableFallbackFont => 'فونت بازگشتی را فعال کنید';

  @override
  String get adminFallbackFontPath => 'مسیر فونت بازگشتی';

  @override
  String get adminAllowSegmentDeletion => 'اجازه حذف بخش';

  @override
  String get adminSegmentKeepSeconds => 'نگه داشتن بخش (ثانیه)';

  @override
  String get adminThrottleBuffering => 'بافر دریچه گاز';

  @override
  String get adminTrickplaySaved => 'تنظیمات Trickplay ذخیره شد';

  @override
  String get adminTrickplayLoadFailed => 'تنظیمات trickplay بارگیری نشد';

  @override
  String get adminEnableHardwareAcceleration => 'فعال کردن شتاب سخت افزاری';

  @override
  String get adminEnableKeyFrameExtraction => 'فعال کردن استخراج فقط قاب کلید';

  @override
  String get adminKeyFrameSubtitle => 'سریعتر اما دقت کمتر';

  @override
  String get adminScanBehavior => 'اسکن رفتار';

  @override
  String get adminProcessPriority => 'اولویت فرآیند';

  @override
  String get adminImageSettings => 'تنظیمات تصویر';

  @override
  String get adminIntervalMs => 'فاصله زمانی (میلی‌ثانیه)';

  @override
  String get adminCaptureFrameSubtitle =>
      'هر چند وقت یکبار از فریم ها عکس بگیرید';

  @override
  String get adminWidthResolutions => 'رزولوشن های عرض';

  @override
  String get adminTileWidth => 'عرض کاشی';

  @override
  String get adminTileHeight => 'ارتفاع کاشی';

  @override
  String get adminQualitySubtitle =>
      'مقادیر کمتر = کیفیت بهتر، فایل های بزرگتر';

  @override
  String get adminProcessThreads => 'رشته ها را پردازش کنید';

  @override
  String get adminResumeSaved => 'تنظیمات از سرگیری ذخیره شد';

  @override
  String get adminResumeLoadFailed => 'تنظیمات رزومه بارگیری نشد';

  @override
  String get adminResumeDescription =>
      'زمانی که محتوا باید به‌عنوان نیمه پخش شده یا کامل پخش شده علامت‌گذاری شود، پیکربندی کنید.';

  @override
  String get adminMinResumePercentage => 'حداقل درصد رزومه';

  @override
  String get adminMinResumeSubtitle =>
      'برای صرفه جویی در پیشرفت، محتوا باید بیش از این درصد پخش شود';

  @override
  String get adminMaxResumePercentage => 'حداکثر درصد رزومه';

  @override
  String get adminMaxResumeSubtitle =>
      'پس از این درصد، محتوا به طور کامل پخش شده در نظر گرفته می شود';

  @override
  String get adminMinResumeDuration => 'حداقل مدت رزومه (ثانیه)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'موارد کوتاه‌تر از این قابل ازسرگیری نیستند';

  @override
  String get audiobooks => 'کتاب های صوتی';

  @override
  String get adminMinAudiobookResume => 'حداقل درصد رزومه کتاب صوتی';

  @override
  String get adminMaxAudiobookResume => 'حداکثر درصد رزومه کتاب صوتی';

  @override
  String get adminNetworkingSaved =>
      'تنظیمات شبکه ذخیره شد. ممکن است نیاز به راه اندازی مجدد سرور باشد.';

  @override
  String get adminNetworkingLoadFailed => 'تنظیمات شبکه بارگیری نشد';

  @override
  String get adminNetworkingWarning =>
      'تغییرات در تنظیمات شبکه ممکن است نیاز به راه اندازی مجدد سرور داشته باشد.';

  @override
  String get adminEnableRemoteAccess => 'دسترسی از راه دور را فعال کنید';

  @override
  String get ports => 'پورت ها';

  @override
  String get adminHttpPort => 'پورت HTTP';

  @override
  String get adminHttpsPort => 'پورت HTTPS';

  @override
  String get adminPublicHttpsPort => 'پورت عمومی HTTPS';

  @override
  String get adminBaseUrl => 'URL پایه';

  @override
  String get adminBaseUrlHint => 'مثلاً /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS را فعال کنید';

  @override
  String get adminLocalNetwork => 'شبکه محلی';

  @override
  String get adminLocalNetworkAddresses => 'آدرس شبکه های محلی';

  @override
  String get adminKnownProxies => 'پروکسی های شناخته شده';

  @override
  String get adminRemoteIpFilter => 'فیلتر IP از راه دور';

  @override
  String get adminRemoteIpFilterEntries => 'فیلتر IP از راه دور';

  @override
  String get adminCertificatePath => 'مسیر گواهینامه';

  @override
  String get whitelist => 'لیست سفید';

  @override
  String get blacklist => 'لیست سیاه';

  @override
  String get notSet => 'تنظیم نشده است';

  @override
  String get adminMetadataSaved => 'متادیتا ذخیره شد';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'ابرداده بارگیری نشد: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'ابرداده ذخیره نشد: $error';
  }

  @override
  String get adminRefreshMetadata => 'به‌روزرسانی فراداده';

  @override
  String get recursive => 'بازگشتی';

  @override
  String get adminReplaceAllMetadata => 'همه متادیتا را جایگزین کنید';

  @override
  String get adminReplaceAllImages => 'همه تصاویر را جایگزین کنید';

  @override
  String get adminMetadataRefreshRequested => 'به‌روزرسانی فراداده درخواست شد';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'فراداده بازخوانی نشد: $error';
  }

  @override
  String get adminNoRemoteMatches => 'هیچ منطبق از راه دور پیدا نشد';

  @override
  String get adminRemoteResults => 'نتایج از راه دور';

  @override
  String get adminRemoteMetadataApplied => 'ابرداده از راه دور اعمال شد';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'جستجوی راه دور ناموفق بود: $error';
  }

  @override
  String get adminUpdateContentType => 'نوع محتوا را به روز کنید';

  @override
  String get adminContentType => 'نوع محتوا';

  @override
  String get adminContentTypeUpdated => 'نوع محتوا به روز شد';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'نوع محتوا به‌روزرسانی نشد: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed => 'ویرایشگر فراداده بارگیری نشد';

  @override
  String get adminNoPeopleEntries => 'هیچ ورودی شخصی وجود ندارد';

  @override
  String get adminNoExternalIds => 'هیچ شناسه خارجی موجود نیست';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType تصویر به روز شد';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'تصویر دانلود نشد: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'فرمت تصویر پشتیبانی نشده';

  @override
  String get adminImageReadFailed => 'تصویر انتخابی خوانده نشد';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType تصویر آپلود شد';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'تصویر آپلود نشد: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'تصویر $imageType را حذف کنید';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'تصویر $imageType حذف شد';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'تصویر حذف نشد: $error';
  }

  @override
  String get adminAllProviders => 'همه ارائه دهندگان';

  @override
  String get adminNoRemoteImages => 'هیچ تصویری از راه دور پیدا نشد';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'کشف تیونر ناموفق بود: $error';
  }

  @override
  String get adminAddTuner => 'تیونر را اضافه کنید';

  @override
  String get adminEditTuner => 'ویرایش تیونر';

  @override
  String get adminTunerTypeM3u => 'تیونر M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'فایل یا URL';

  @override
  String get adminTunerIpAddress => 'آدرس IP تیونر';

  @override
  String get adminTunerFriendlyName => 'نام نمایشی';

  @override
  String get adminTunerUserAgent => 'عامل کاربر';

  @override
  String get adminTunerCount => 'محدودیت اتصال هم‌زمان';

  @override
  String get adminTunerCountHelp =>
      'حداکثر تعداد جریان‌هایی که تیونر به‌طور هم‌زمان اجازه می‌دهد. برای نامحدود روی 0 تنظیم کنید.';

  @override
  String get adminTunerFallbackBitrate => 'حداکثر نرخ بیت پخش جریانی جایگزین';

  @override
  String get adminTunerImportFavoritesOnly => 'وارد کردن فقط کانال‌های دلخواه';

  @override
  String get adminTunerAllowHwTranscoding => 'اجازه ترنسکد سخت‌افزاری';

  @override
  String get adminTunerAllowFmp4 => 'اجازه کانتینر ترنسکد fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'اجازه اشتراک‌گذاری جریان';

  @override
  String get adminTunerEnableStreamLooping => 'فعال کردن تکرار جریان';

  @override
  String get adminTunerIgnoreDts => 'نادیده گرفتن DTS';

  @override
  String get adminTunerReadAtNativeFramerate => 'خواندن ورودی با نرخ فریم اصلی';

  @override
  String get adminEditProvider => 'ویرایش ارائه‌دهنده';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'فایل یا URL';

  @override
  String get adminXmltvMoviePrefix => 'پیشوند فیلم';

  @override
  String get adminXmltvMovieCategories => 'دسته‌بندی‌های فیلم';

  @override
  String get adminXmltvCategoriesHelp =>
      'چند دسته‌بندی را با خط عمودی از هم جدا کنید.';

  @override
  String get adminXmltvKidsCategories => 'دسته‌بندی‌های کودکان';

  @override
  String get adminXmltvNewsCategories => 'دسته‌بندی‌های اخبار';

  @override
  String get adminXmltvSportsCategories => 'دسته‌بندی‌های ورزشی';

  @override
  String get adminSdUsername => 'نام کاربری';

  @override
  String get adminSdPassword => 'رمز عبور';

  @override
  String get adminSdCountry => 'کشور';

  @override
  String get adminSdCountrySelect => 'یک کشور انتخاب کنید';

  @override
  String get adminSdPostalCode => 'کد پستی';

  @override
  String get adminSdGetListings => 'دریافت فهرست برنامه‌ها';

  @override
  String get adminSdListings => 'فهرست برنامه‌ها';

  @override
  String get adminEnableAllTuners => 'فعال کردن همه تیونرها';

  @override
  String get adminTunerType => 'نوع تیونر';

  @override
  String get adminTunerAdded => 'تیونر اضافه شد';

  @override
  String adminTunerAddFailed(String error) {
    return 'تیونر اضافه نشد: $error';
  }

  @override
  String get adminAddGuideProvider => 'ارائه دهنده راهنما را اضافه کنید';

  @override
  String get adminProviderType => 'نوع ارائه دهنده';

  @override
  String get adminProviderAdded => 'ارائه دهنده اضافه شد';

  @override
  String adminProviderAddFailed(String error) {
    return 'ارائه دهنده اضافه نشد: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'تنظیم کننده حذف نشد: $error';
  }

  @override
  String get adminTunerResetRequested => 'تنظیم مجدد درخواست شد';

  @override
  String adminTunerResetFailed(String error) {
    return 'تنظیم مجدد انجام نشد: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'این نوع تیونر از بازنشانی پشتیبانی نمی‌کند.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'ارائه دهنده حذف نشد: $error';
  }

  @override
  String get adminRecordingSettings => 'تنظیمات ضبط';

  @override
  String get adminPrePadding => 'پیش لایه (دقیقه)';

  @override
  String get adminPostPadding => 'پس از بالشتک (دقیقه)';

  @override
  String get adminRecordingPath => 'مسیر ضبط';

  @override
  String get adminSeriesRecordingPath => 'مسیر ضبط سریال';

  @override
  String get adminMovieRecordingPath => 'مسیر ضبط فیلم';

  @override
  String get adminGuideDays => 'روزهای داده راهنما';

  @override
  String get adminGuideDaysAuto => 'خودکار';

  @override
  String adminGuideDaysValue(int days) {
    return '$days روز';
  }

  @override
  String get adminRecordingPostProcessor => 'مسیر برنامه پس‌پردازش';

  @override
  String get adminRecordingPostProcessorArgs => 'آرگومان‌های پس‌پردازنده';

  @override
  String get adminSaveRecordingNfo => 'ذخیره فراداده NFO ضبط';

  @override
  String get adminSaveRecordingImages => 'ذخیره تصاویر ضبط';

  @override
  String get adminLiveTvSectionTiming => 'زمان‌بندی';

  @override
  String get adminLiveTvSectionPaths => 'مسیرهای ضبط';

  @override
  String get adminLiveTvSectionPostProcessing => 'پس‌پردازش';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'داده راهنما: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'تنظیمات ضبط ذخیره شد';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'تنظیمات ذخیره نشد: $error';
  }

  @override
  String get adminSetChannelMappings => 'نگاشت کانال را تنظیم کنید';

  @override
  String get adminMappingJson => 'نقشه برداری JSON';

  @override
  String get adminMappingJsonHint => 'مثال: نگاشت محموله JSON';

  @override
  String get adminChannelMappingsUpdated => 'نگاشت کانال به روز شد';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'نقشه‌برداری‌ها به‌روزرسانی نشد: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'مدیریت پخش زنده بارگیری نشد';

  @override
  String get adminTunerDevices => 'دستگاه های تیونر';

  @override
  String get adminNoTunerHosts => 'هیچ میزبان تیونری پیکربندی نشده است';

  @override
  String get adminGuideProviders => 'ارائه دهندگان راهنما';

  @override
  String get adminRefreshGuideData => 'به‌روزرسانی داده راهنما';

  @override
  String get adminGuideRefreshStarted => 'به‌روزرسانی داده راهنما آغاز شد';

  @override
  String get adminGuideRefreshUnavailable =>
      'وظیفه به‌روزرسانی راهنما در این سرور در دسترس نیست.';

  @override
  String get adminAddProvider => 'ارائه دهنده را اضافه کنید';

  @override
  String get adminNoListingProviders =>
      'هیچ ارائه دهنده فهرستی پیکربندی نشده است';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'مسیر ضبط: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'مسیر سری: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'پیش‌پرداخت: $minutes دقیقه';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'پست padding: $minutes دقیقه';
  }

  @override
  String get adminTunerDiscovery => 'کشف تیونر';

  @override
  String get adminChannelMappings => 'نقشه برداری کانال';

  @override
  String get adminNoDiscoveredTuners => 'هنوز هیچ تیونری کشف نشده است';

  @override
  String get adminSettingsSaved => 'تنظیمات ذخیره شد';

  @override
  String get adminBackupsNotAvailable =>
      'پشتیبان گیری در این ساخت سرور در دسترس نیست.';

  @override
  String get adminRestoreWarning1 =>
      'بازیابی همه داده های سرور فعلی را با داده های پشتیبان جایگزین می کند.';

  @override
  String get adminRestoreWarning2 =>
      'تنظیمات سرور فعلی، کاربران و داده های کتابخانه رونویسی خواهند شد.';

  @override
  String get adminRestoreWarning3 =>
      'سرور پس از بازیابی مجدد راه اندازی می شود.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'اکنون پشتیبان $name بازیابی شود؟';
  }

  @override
  String get adminRestoreRequested =>
      'بازیابی درخواست شد. راه اندازی مجدد سرور ممکن است این جلسه را قطع کند.';

  @override
  String get adminBackupsTitle => 'پشتیبان گیری';

  @override
  String get adminUnknownDate => 'تاریخ نامعلوم';

  @override
  String get adminUnnamedBackup => 'پشتیبان گیری بدون نام';

  @override
  String get adminLiveTvNotAvailable =>
      'مدیریت تلویزیون زنده در این ساخت سرور در دسترس نیست.';

  @override
  String get adminLiveTvTitle => 'مدیریت تلویزیون زنده';

  @override
  String get adminApply => 'اعمال';

  @override
  String get adminNotSet => 'تنظیم نشده است';

  @override
  String get adminReset => 'بازنشانی';

  @override
  String get adminLogsTitle => 'گزارش های سرور';

  @override
  String get adminLogsNewestFirst => 'جدیدترین اول';

  @override
  String get adminLogsOldestFirst => 'قدیمی ترین اول';

  @override
  String get adminLogsJustNow => 'همین الان';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes دقیقه پیش';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours ساعت قبل';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days روز قبل';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName بارگیری نشد';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count مطابقت دارد';
  }

  @override
  String get adminLogViewerNoMatches => 'بدون خطوط منطبق';

  @override
  String get adminMetadataEditorTitle => 'ویرایشگر فراداده';

  @override
  String get adminMetadataIdentify => 'شناسایی';

  @override
  String get adminMetadataType => 'تایپ کنید';

  @override
  String get adminMetadataDetails => 'جزئیات';

  @override
  String get adminMetadataExternalIds => 'شناسه های خارجی';

  @override
  String get adminMetadataImages => 'تصاویر';

  @override
  String get adminMetadataFieldTitle => 'عنوان';

  @override
  String get adminMetadataFieldSortTitle => 'عنوان را مرتب کنید';

  @override
  String get adminMetadataFieldOriginalTitle => 'عنوان اصلی';

  @override
  String get adminMetadataFieldPremiereDate => 'تاریخ پخش (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'تاریخ پایان (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'سال تولید';

  @override
  String get adminMetadataFieldOfficialRating => 'رتبه بندی رسمی';

  @override
  String get adminMetadataFieldCommunityRating => 'رتبه بندی جامعه';

  @override
  String get adminMetadataFieldCriticRating => 'رتبه بندی منتقد';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'شعار';

  @override
  String get adminMetadataFieldOverview => 'نمای کلی';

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
  String get adminMetadataGenres => 'ژانرها';

  @override
  String get adminMetadataTags => 'برچسب ها';

  @override
  String get adminMetadataStudios => 'استودیوها';

  @override
  String get adminMetadataPeople => 'مردم';

  @override
  String get adminMetadataAddGenre => 'اضافه کردن ژانر';

  @override
  String get adminMetadataAddTag => 'برچسب اضافه کنید';

  @override
  String get adminMetadataAddStudio => 'اضافه کردن استودیو';

  @override
  String get adminMetadataAddPerson => 'فرد را اضافه کنید';

  @override
  String get adminMetadataEditPerson => 'شخص را ویرایش کنید';

  @override
  String get adminMetadataRole => 'نقش';

  @override
  String get adminMetadataImagePrimary => 'اولیه';

  @override
  String get adminMetadataImageBackdrop => 'پس زمینه';

  @override
  String get adminMetadataImageLogo => 'لوگو';

  @override
  String get adminMetadataImageBanner => 'بنر';

  @override
  String get adminMetadataImageThumb => 'انگشت شست';

  @override
  String get adminMetadataRecursive => 'بازگشتی';

  @override
  String get adminMetadataProvider => 'ارائه دهنده';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType تصویر به روز شد';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType تصویر آپلود شد';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'تصویر $imageType حذف شد';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'تصویر دانلود نشد: $error';
  }

  @override
  String get adminMetadataImageReadFailed => 'تصویر انتخابی خوانده نشد';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'تصویر آپلود نشد: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'تصویر $imageType را حذف کنید';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'این تصویر فعلی را از آیتم حذف می کند.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'تصویر حذف نشد: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'تصویر $imageType را انتخاب کنید';
  }

  @override
  String get adminMetadataUpload => 'آپلود کنید';

  @override
  String get adminMetadataUpdate => 'به روز رسانی';

  @override
  String get adminMetadataRemoteImage => 'تصویر از راه دور';

  @override
  String get adminPluginsInstalled => 'نصب شده است';

  @override
  String get adminPluginsCatalog => 'کاتالوگ';

  @override
  String get adminPluginsActive => 'فعال';

  @override
  String get adminPluginsRestart => 'راه اندازی مجدد';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'هیچ افزونه ای با جستجوی شما مطابقت ندارد';

  @override
  String get adminPluginsNoneInstalled => 'هیچ پلاگینی نصب نشده است';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'به‌روزرسانی موجود است: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'به روز رسانی موجود است';

  @override
  String get adminPluginsPendingRemoval =>
      'در انتظار حذف پس از راه اندازی مجدد';

  @override
  String get adminPluginsChangesPending => 'تغییرات در انتظار راه اندازی مجدد';

  @override
  String get adminPluginsEnable => 'فعال کردن';

  @override
  String get adminPluginsDisable => 'غیر فعال کردن';

  @override
  String get adminPluginsInstallUpdate => 'آپدیت را نصب کنید';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'نصب به‌روزرسانی (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'هیچ بسته ای با جستجوی شما مطابقت ندارد';

  @override
  String get adminPluginsCatalogEmpty => 'هیچ بسته ای موجود نیست';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" در حال نصب است...';
  }

  @override
  String get adminPluginDetailExperimental => 'ادغام تجربی';

  @override
  String get adminPluginDetailExperimentalContent =>
      'ادغام تنظیمات افزونه هنوز آزمایشی است. برخی از فیلدها یا طرح‌بندی‌ها ممکن است هنوز به درستی ارائه نشوند.';

  @override
  String get adminPluginDetailToggle404 =>
      'جابجایی افزونه انجام نشد. سرور نتوانست این نسخه افزونه را پیدا کند. افزونه‌های تازه‌سازی را امتحان کنید، سپس دوباره امتحان کنید.';

  @override
  String get adminPluginDetailToggleDioError =>
      'جابجایی افزونه انجام نشد. لطفا گزارش های سرور را برای جزئیات بررسی کنید.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name تنظیمات';
  }

  @override
  String get adminPluginDetailDetails => 'جزئیات';

  @override
  String get adminPluginDetailDeveloper => 'توسعه دهنده';

  @override
  String get adminPluginDetailRepository => 'مخزن';

  @override
  String get adminPluginDetailBundled => 'همراه';

  @override
  String get adminPluginDetailEnablePlugin => 'افزونه را فعال کنید';

  @override
  String get adminPluginDetailRestartRequired =>
      'برای اعمال تغییرات به راه اندازی مجدد سرور نیاز است.';

  @override
  String get adminPluginDetailRemovalPending =>
      'این افزونه پس از راه اندازی مجدد سرور حذف خواهد شد.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'این افزونه دچار مشکل شده است و ممکن است به درستی کار نکند.';

  @override
  String get adminPluginDetailNotSupported =>
      'این افزونه توسط نسخه سرور فعلی پشتیبانی نمی شود.';

  @override
  String get adminPluginDetailSuperseded =>
      'این افزونه با نسخه جدیدتر جایگزین شده است.';

  @override
  String adminReposLoadFailed(String error) {
    return 'بارگیری مخازن انجام نشد: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Repository را حذف کنید';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'آیا مطمئن هستید که می خواهید \"$name\" را حذف کنید؟';
  }

  @override
  String get adminReposRemove => 'حذف';

  @override
  String adminReposSaveFailed(String error) {
    return 'مخازن ذخیره نشد: $error';
  }

  @override
  String get adminReposEmpty => 'هیچ مخزن پیکربندی نشده است';

  @override
  String get adminReposEmptySubtitle =>
      'برای مرور افزونه های موجود، یک مخزن اضافه کنید';

  @override
  String get adminReposUnnamed => '(بی نام)';

  @override
  String get adminReposEditTitle => 'ویرایش مخزن';

  @override
  String get adminReposAddTitle => 'افزودن مخزن';

  @override
  String get adminReposUrl => 'URL مخزن';

  @override
  String get adminReposNameHint => 'به عنوان مثال Jellyfin پایدار';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL نامعتبر است';

  @override
  String get adminGeneralSettingsTitle => 'تنظیمات عمومی';

  @override
  String get adminGeneralMetadataLanguage => 'زبان فراداده ترجیحی';

  @override
  String get adminGeneralMetadataLanguageHint => 'به عنوان مثال en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'کشور فراداده ترجیحی';

  @override
  String get adminGeneralMetadataCountryHint =>
      'به عنوان مثال ایالات متحده، DE، FR';

  @override
  String get adminGeneralLibraryScanConcurrency => 'همزمانی اسکن کتابخانه';

  @override
  String get adminGeneralImageEncodingLimit => 'محدودیت رمزگذاری تصویر موازی';

  @override
  String get adminUnknownError => 'خطای ناشناخته';

  @override
  String get adminBrowse => 'مرور کنید';

  @override
  String get adminCloseBrowser => 'مرورگر را ببندید';

  @override
  String get adminNetworkingTitle => 'شبکه سازی';

  @override
  String get adminNetworkingRestartWarning =>
      'تغییرات در تنظیمات شبکه ممکن است نیاز به راه اندازی مجدد سرور داشته باشد.';

  @override
  String get adminNetworkingRemoteAccess => 'دسترسی از راه دور را فعال کنید';

  @override
  String get adminNetworkingPorts => 'پورت ها';

  @override
  String get adminNetworkingHttpPort => 'پورت HTTP';

  @override
  String get adminNetworkingHttpsPort => 'پورت HTTPS';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS را فعال کنید';

  @override
  String get adminNetworkingLocalNetwork => 'شبکه محلی';

  @override
  String get adminNetworkingLocalAddresses => 'آدرس شبکه های محلی';

  @override
  String get adminNetworkingAddressHint => 'به عنوان مثال 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'پروکسی های شناخته شده';

  @override
  String get adminNetworkingProxyHint => 'به عنوان مثال 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'لیست سفید';

  @override
  String get adminNetworkingBlacklist => 'لیست سیاه';

  @override
  String get adminNetworkingAddEntry => 'افزودن ورودی';

  @override
  String get adminBrandingTitle => 'برندسازی';

  @override
  String get adminBrandingLoginDisclaimer => 'سلب مسئولیت ورود';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML در زیر فرم ورود نمایش داده می شود';

  @override
  String get adminBrandingCustomCss => 'CSS سفارشی';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS سفارشی روی رابط وب اعمال می شود';

  @override
  String get adminBrandingEnableSplash => 'روشن کردن صفحه نمایش را فعال کنید';

  @override
  String get adminBrandingSplashUpload => 'بارگذاری تصویر';

  @override
  String get adminBrandingSplashUploaded => 'صفحه شروع به‌روزرسانی شد';

  @override
  String get adminBrandingSplashUploadFailed => 'بارگذاری صفحه شروع ناموفق بود';

  @override
  String get adminBrandingSplashDeleted => 'صفحه شروع حذف شد';

  @override
  String get adminBrandingNoSplash => 'بدون صفحه شروع سفارشی';

  @override
  String get adminPlaybackHwAccel => 'شتاب سخت افزاری';

  @override
  String get adminPlaybackHwAccelLabel => 'شتاب سخت افزاری';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'رمزگذاری سخت افزاری را فعال کنید';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'فعال کردن رمزگشایی سخت افزاری برای:';

  @override
  String get adminPlaybackQsvDevice => 'دستگاه QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'فعال کردن رمزگشای پیشرفته NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'ترجیح رمزگشای سخت‌افزاری بومی سیستم';

  @override
  String get adminPlaybackColorDepth => 'عمق رنگ رمزگشایی سخت‌افزاری';

  @override
  String get adminPlaybackColorDepth10Hevc => 'رمزگشایی 10-بیتی HEVC';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'رمزگشایی 10-بیتی VP9';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'رمزگشایی 8/10-بیتی HEVC RExt';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'رمزگشایی 12-بیتی HEVC RExt';

  @override
  String get adminPlaybackHwEncodingSection => 'کدگذاری سخت‌افزاری';

  @override
  String get adminPlaybackAllowHevcEncoding => 'اجازه کدگذاری HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'اجازه کدگذاری AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'فعال کردن کدگذار کم‌مصرف H.264 اینتل';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'فعال کردن کدگذار کم‌مصرف HEVC اینتل';

  @override
  String get adminPlaybackToneMapping => 'نگاشت تُن';

  @override
  String get adminPlaybackEnableTonemapping => 'فعال کردن نگاشت تُن';

  @override
  String get adminPlaybackEnableVppTonemapping => 'فعال کردن نگاشت تُن VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'فعال کردن نگاشت تُن VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'الگوریتم نگاشت تُن';

  @override
  String get adminPlaybackTonemappingMode => 'حالت نگاشت تُن';

  @override
  String get adminPlaybackTonemappingRange => 'محدوده نگاشت تُن';

  @override
  String get adminPlaybackTonemappingDesat => 'کاهش اشباع نگاشت تُن';

  @override
  String get adminPlaybackTonemappingPeak => 'اوج نگاشت تُن';

  @override
  String get adminPlaybackTonemappingParam => 'پارامتر نگاشت تُن';

  @override
  String get adminPlaybackVppTonemappingBrightness => 'روشنایی نگاشت تُن VPP';

  @override
  String get adminPlaybackVppTonemappingContrast => 'کنتراست نگاشت تُن VPP';

  @override
  String get adminPlaybackPresetsQuality => 'پیش‌تنظیم‌ها و کیفیت';

  @override
  String get adminPlaybackEncoderPreset => 'پیش‌تنظیم کدگذار';

  @override
  String get adminPlaybackH264Crf => 'CRF کدگذاری H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF کدگذاری H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'روش حذف درهم‌بافتگی';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'دو برابر کردن نرخ فریم هنگام حذف درهم‌بافتگی';

  @override
  String get adminPlaybackAudioSection => 'صدا';

  @override
  String get adminPlaybackEnableAudioVbr => 'فعال کردن کدگذاری VBR صدا';

  @override
  String get adminPlaybackDownmixBoost => 'تقویت داون‌میکس صدا';

  @override
  String get adminPlaybackDownmixAlgorithm => 'الگوریتم داون‌میکس استریو';

  @override
  String get adminPlaybackMaxMuxingQueue => 'حداکثر اندازه صف مالتی‌پلکس';

  @override
  String get adminPlaybackAutoOption => 'خودکار';

  @override
  String get adminPlaybackEncoding => 'رمزگذاری';

  @override
  String get adminPlaybackEncodingThreads => 'رشته های رمزگذاری';

  @override
  String get adminPlaybackFallbackFont => 'فونت بازگشتی را فعال کنید';

  @override
  String get adminPlaybackFallbackFontPath => 'مسیر فونت بازگشتی';

  @override
  String get adminPlaybackStreaming => 'پخش جریانی';

  @override
  String get adminResumeVideo => 'ویدئو';

  @override
  String get adminResumeAudiobooks => 'کتاب های صوتی';

  @override
  String get adminResumeMinAudiobookPct => 'حداقل درصد رزومه کتاب صوتی';

  @override
  String get adminResumeMaxAudiobookPct => 'حداکثر درصد رزومه کتاب صوتی';

  @override
  String get adminStreamingBitrateLimit =>
      'محدودیت نرخ بیت کلاینت راه دور (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'خالی یا 0 برای نامحدود بگذارید';

  @override
  String get adminTrickplayHwAccel => 'فعال کردن شتاب سخت افزاری';

  @override
  String get adminTrickplayHwEncoding => 'رمزگذاری سخت افزاری را فعال کنید';

  @override
  String get adminTrickplayKeyFrameOnly => 'فعال کردن استخراج فقط قاب کلید';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'سریعتر اما دقت کمتر';

  @override
  String get adminTrickplayNonBlocking => 'غیر مسدود کننده';

  @override
  String get adminTrickplayBlocking => 'مسدود کردن';

  @override
  String get adminTrickplayPriorityHigh => 'بالا';

  @override
  String get adminTrickplayPriorityAboveNormal => 'بالاتر از نرمال';

  @override
  String get adminTrickplayPriorityNormal => 'عادی';

  @override
  String get adminTrickplayPriorityBelowNormal => 'زیر نرمال';

  @override
  String get adminTrickplayPriorityIdle => 'بیکار';

  @override
  String get adminTrickplayImageSettings => 'تنظیمات تصویر';

  @override
  String get adminTrickplayInterval => 'فاصله زمانی (میلی‌ثانیه)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'هر چند وقت یکبار از فریم ها عکس بگیرید';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'عرض پیکسل جدا شده با کاما (به عنوان مثال 320)';

  @override
  String get adminTrickplayQuality => 'کیفیت';

  @override
  String get adminTrickplayQScale => 'مقیاس کیفیت';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'مقادیر کمتر = کیفیت بهتر، فایل های بزرگتر';

  @override
  String get adminTrickplayJpegQuality => 'کیفیت JPEG';

  @override
  String get adminTrickplayProcessing => 'پردازش';

  @override
  String get adminTasksEmpty => 'هیچ کار برنامه ریزی شده ای پیدا نشد';

  @override
  String get adminTasksNoFilterMatch => 'هیچ کاری با فیلتر فعلی مطابقت ندارد';

  @override
  String get adminTaskCancelling => 'در حال لغو...';

  @override
  String get adminTaskRunning => 'در حال دویدن...';

  @override
  String get adminTaskNeverRun => 'هرگز اجرا نکنید';

  @override
  String get adminTaskStop => 'توقف';

  @override
  String get adminRunningTasks => 'وظایف در حال اجرا';

  @override
  String get adminTaskRun => 'اجرا کنید';

  @override
  String get adminTaskDetailLastExecution => 'آخرین اعدام';

  @override
  String get adminTaskDetailStarted => 'شروع شد';

  @override
  String get adminTaskDetailEnded => 'پایان یافت';

  @override
  String get adminTaskDetailDuration => 'مدت زمان';

  @override
  String get adminTaskDetailErrorLabel => 'خطا:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'روزانه در $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'هر $day در $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'هر $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'هنگام راه اندازی برنامه';

  @override
  String get adminTaskTriggerTypeDaily => 'روزانه';

  @override
  String get adminTaskTriggerTypeWeekly => 'هفتگی';

  @override
  String get adminTaskTriggerTypeInterval => 'در یک بازه زمانی';

  @override
  String get adminTaskTriggerIntervalLabel => 'فاصله';

  @override
  String get adminTaskTriggerEveryHour => 'هر ساعت';

  @override
  String get adminTaskTriggerEvery6Hours => 'هر 6 ساعت';

  @override
  String get adminTaskTriggerEvery12Hours => 'هر 12 ساعت';

  @override
  String get adminTaskTriggerEvery24Hours => 'هر 24 ساعت';

  @override
  String get adminTaskTriggerEvery2Days => 'هر 2 روز';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ساعت',
      one: '1 ساعت',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'زمان';

  @override
  String get adminTaskTriggerNoLimit => 'بدون محدودیت';

  @override
  String get adminActivityJustNow => 'همین الان';

  @override
  String get adminActivityLastHour => 'ساعت گذشته';

  @override
  String get adminActivityToday => 'امروز';

  @override
  String get adminActivityYesterday => 'دیروز';

  @override
  String get adminActivityOlder => 'قدیمی تر';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days روز قبل';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours ساعت قبل';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes دقیقه پیش';
  }

  @override
  String get adminActivityNow => 'اکنون';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes دقیقه';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours ساعت';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days روز';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'تولید تصویر trickplay را برای ریز عکسهای پیش نمایش جستجو پیکربندی کنید.';

  @override
  String get adminNetworkingPublicHttpsPort => 'پورت عمومی HTTPS';

  @override
  String get adminNetworkingBaseUrl => 'URL پایه';

  @override
  String get adminNetworkingBaseUrlHint => 'مثلاً /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'پورت عمومی HTTP';

  @override
  String get adminNetworkingRequireHttps => 'الزام HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'همه درخواست‌های راه دور به HTTPS هدایت می‌شوند. اگر سرور گواهی معتبر نداشته باشد، تأثیری ندارد.';

  @override
  String get adminNetworkingCertPassword => 'رمز عبور گواهی';

  @override
  String get adminNetworkingIpSettings => 'تنظیمات IP';

  @override
  String get adminNetworkingEnableIpv4 => 'فعال کردن IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'فعال کردن IPv6';

  @override
  String get adminNetworkingAutoDiscovery => 'فعال کردن نگاشت خودکار پورت';

  @override
  String get adminNetworkingLocalSubnets => 'شبکه‌های LAN';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'فهرست آدرس‌های IP یا زیرشبکه‌های CIDR که به‌عنوان شبکه محلی در نظر گرفته می‌شوند، جداشده با کاما یا خط جدید.';

  @override
  String get adminNetworkingPublishedUris => 'URIهای منتشرشده سرور';

  @override
  String get adminNetworkingPublishedUriHint =>
      'یک زیرشبکه یا آدرس را به یک URL منتشرشده نگاشت کنید، مثلاً all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'مسیر گواهینامه';

  @override
  String get adminNetworkingRemoteIpFilter => 'فیلتر IP از راه دور';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'فیلتر IP از راه دور';

  @override
  String get adminPlaybackVaapiDevice => 'دستگاه VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = خودکار';

  @override
  String get adminPlaybackTranscodeTempPath => 'مسیر موقت رمزگذاری';

  @override
  String get adminPlaybackSegmentDeletion => 'اجازه حذف بخش';

  @override
  String get adminPlaybackSegmentKeep => 'نگه داشتن بخش (ثانیه)';

  @override
  String get adminPlaybackThrottleBuffering => 'بافر دریچه گاز';

  @override
  String get adminPlaybackThrottleDelay => 'تأخیر محدودسازی (ثانیه)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'اجازه استخراج زیرنویس در لحظه';

  @override
  String get adminResumeMinPct => 'حداقل درصد رزومه';

  @override
  String get adminResumeMinPctSubtitle =>
      'برای صرفه جویی در پیشرفت، محتوا باید بیش از این درصد پخش شود';

  @override
  String get adminResumeMaxPct => 'حداکثر درصد رزومه';

  @override
  String get adminResumeMaxPctSubtitle =>
      'پس از این درصد، محتوا به طور کامل پخش شده در نظر گرفته می شود';

  @override
  String get adminResumeMinDuration => 'حداقل مدت رزومه (ثانیه)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'موارد کوتاه‌تر از این قابل ازسرگیری نیستند';

  @override
  String get adminTrickplayScanBehavior => 'اسکن رفتار';

  @override
  String get adminTrickplayProcessPriority => 'اولویت فرآیند';

  @override
  String get adminTrickplayTileWidth => 'عرض کاشی';

  @override
  String get adminTrickplayTileHeight => 'ارتفاع کاشی';

  @override
  String get adminTrickplayProcessThreads => 'رشته ها را پردازش کنید';

  @override
  String get adminTrickplayWidthResolutions => 'رزولوشن های عرض';

  @override
  String get adminMetadataDefault => 'پیش فرض';

  @override
  String get adminMetadataContentTypeUpdated => 'نوع محتوا به روز شد';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'نوع محتوا به‌روزرسانی نشد: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'آستانه پاسخ آهسته (ms)';

  @override
  String get adminGeneralEnableSlowResponse => 'فعال کردن هشدارهای پاسخ کند';

  @override
  String get adminGeneralQuickConnect => 'فعال کردن Quick Connect';

  @override
  String get adminGeneralSectionServer => 'سرور';

  @override
  String get adminGeneralSectionMetadata => 'فراداده';

  @override
  String get adminGeneralSectionPaths => 'مسیرها';

  @override
  String get adminGeneralSectionPerformance => 'کارایی';

  @override
  String get adminGeneralCachePath => 'مسیر کش';

  @override
  String get adminGeneralMetadataPath => 'مسیر فراداده';

  @override
  String get adminGeneralServerName => 'نام سرور';

  @override
  String get adminGeneralDisplayLanguage => 'زبان نمایش ترجیحی';

  @override
  String get adminSettingsLoadFailed => 'تنظیمات بارگیری نشد';

  @override
  String get adminDiscover => 'کشف کنید';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'نقشه‌برداری‌ها به‌روزرسانی نشد: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'محدودیت زمانی: $duration';
  }

  @override
  String get folders => 'پوشه ها';

  @override
  String get libraries => 'کتابخانه‌ها';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay غیرفعال شد';

  @override
  String get syncPlayDisabledMessage =>
      'برای استفاده از پخش همگام، SyncPlay را در تنظیمات فعال کنید.';

  @override
  String get syncPlayServerUnsupportedTitle => 'سرور پشتیبانی نمی شود';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay به سرور Jellyfin نیاز دارد. سرور فعلی آن را پشتیبانی نمی کند.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay گروه';

  @override
  String get syncPlayGroupTooltip => 'گروه SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# شرکت‌کننده',
      one: '# شرکت‌کننده',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'انتظار را نادیده بگیرید';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'وقتی این دستگاه در بافر است، گروه را بالا نگه ندارید';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'بدون منتظر ماندن اعضای کند به صورت محلی ادامه دهید';

  @override
  String get syncPlayRepeat => 'تکرار کنید';

  @override
  String get syncPlayRepeatOne => 'یکی';

  @override
  String get syncPlayShuffleModeShuffled => 'به هم ریخته';

  @override
  String get syncPlayShuffleModeSorted => 'مرتب شده است';

  @override
  String get syncPlaySyncCurrentQueue => 'همگام سازی صف پخش فعلی';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'صف گروه را با چیزی که به صورت محلی پخش می شود جایگزین کنید';

  @override
  String get syncPlayLeaveGroup => 'ترک گروه';

  @override
  String get syncPlayGroupQueue => 'صف گروهی';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'مورد $index';
  }

  @override
  String get syncPlayPlayNow => 'اکنون بازی کنید';

  @override
  String get syncPlayCreateNewGroup => 'یک گروه جدید ایجاد کنید';

  @override
  String get syncPlayGroupName => 'نام گروه';

  @override
  String get syncPlayDefaultGroupName => 'گروه SyncPlay من';

  @override
  String get syncPlayCreateGroup => 'گروه ایجاد کنید';

  @override
  String get syncPlayAvailableGroups => 'گروه های موجود';

  @override
  String get syncPlayNoGroupsAvailable => 'هیچ گروهی در دسترس نیست';

  @override
  String get syncPlayJoinGroupQuestion => 'به گروه SyncPlay بپیوندید؟';

  @override
  String get syncPlayJoinGroupWarning =>
      'پیوستن به یک گروه SyncPlay ممکن است جایگزین صف پخش فعلی شما شود. ادامه دهید؟';

  @override
  String get syncPlayJoin => 'بپیوندید';

  @override
  String get syncPlayStateIdle => 'بیکار';

  @override
  String get syncPlayStateWaiting => 'در انتظار';

  @override
  String get syncPlayStatePaused => 'مکث کرد';

  @override
  String get syncPlayStatePlaying => 'در حال پخش';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName به گروه SyncPlay پیوست';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName گروه SyncPlay را ترک کرد';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'دسترسی SyncPlay رد شد';

  @override
  String get syncPlayAccessDeniedMessage =>
      'شما به یک یا چند مورد در این گروه SyncPlay دسترسی ندارید. از مالک گروه بخواهید مجوزهای کتابخانه را تأیید کند یا یک صف دیگر انتخاب کند.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'همگام سازی پخش با $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'جستجوی صوتی در دسترس نیست.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'این ویدیو شروع نشد';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'این ویدیوی Dolby Vision روی این دستگاه شروع نشد. با نسخه‌ای که برای این دستگاه آماده شده دوباره امتحان می‌کنید؟';

  @override
  String get retryWithTranscode => 'پخش نسخهٔ سازگار';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision پشتیبانی نمی‌شود';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'این دستگاه نمی‌تواند Dolby Vision را مستقیماً نمایش دهد. به‌جای آن با HDR10 پخش کنید، یا نسخه‌ای را که برای این دستگاه آماده شده پخش کنید.';

  @override
  String get rememberMyChoice => 'انتخاب من را به خاطر بسپار';

  @override
  String get playHdr10Fallback => 'پخش مجدد HDR10';

  @override
  String get requestTranscode => 'پخش نسخهٔ سازگار';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# ردیف کشف شد',
      one: '# ردیف کشف شد',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'مشاهده همه';

  @override
  String get noItems => 'هیچ موردی وجود ندارد';

  @override
  String get switchUser => 'تغییر کاربر';

  @override
  String get remoteControl => 'کنترل از راه دور';

  @override
  String get mediaBarLoading => 'در حال بارگیری نوار رسانه...';

  @override
  String get mediaBarError => 'نوار رسانه بارگیری نشد';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'به اینترنت متصل است، اما سرور فعلی در دسترس نیست.';

  @override
  String get offlineNoInternet =>
      'شما آفلاین هستید. فقط محتوای دانلود شده در دسترس است.';

  @override
  String get offlineFileNotAvailable => 'فایل موجود نیست';

  @override
  String get offlineSwitchServer => 'سوئیچ سرور';

  @override
  String get offlineSavedMedia => 'رسانه ذخیره شده';

  @override
  String get offlineBannerTitle => 'آفلاین هستید';

  @override
  String get offlineBannerSubtitle => 'نمایش دانلودهای شما';

  @override
  String get offlineBannerAction => 'دانلودها';

  @override
  String get serverUnreachableBannerTitle => 'دسترسی به سرور شما ممکن نیست';

  @override
  String get serverUnreachableBannerSubtitle =>
      'تا بازگشت سرور، پخش از دانلودها انجام می‌شود';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'پخش از راه دور';

  @override
  String castControlFailed(String error) {
    return 'کنترل بازیگران ناموفق بود: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind کنترل‌ها';
  }

  @override
  String get castDeviceVolume => 'میزان صدای دستگاه';

  @override
  String get castVolumeUnavailable => 'در دسترس نیست';

  @override
  String castStopKind(String kind) {
    return 'توقف $kind';
  }

  @override
  String get audioLabel => 'صوتی';

  @override
  String get subtitlesLabel => 'زیرنویس';

  @override
  String get pinConfirmTitle => 'پین را تایید کنید';

  @override
  String get pinSetTitle => 'پین را تنظیم کنید';

  @override
  String get pinEnterTitle => 'پین را وارد کنید';

  @override
  String get pinReenterToConfirm => 'برای تایید دوباره پین ​​خود را وارد کنید';

  @override
  String pinEnterNDigit(int length) {
    return 'یک پین رقمی $length وارد کنید';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'پین رقمی $length خود را وارد کنید';
  }

  @override
  String get pinIncorrect => 'پین نادرست';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'پین ها مطابقت ندارند';

  @override
  String get pinForgot => 'پین را فراموش کرده اید؟';

  @override
  String get pinClear => 'پاک کردن';

  @override
  String get pinBackspace => 'بک اسپیس';

  @override
  String get quickConnectAuthorized => 'درخواست Quick Connect تأیید شد.';

  @override
  String get quickConnectInvalidOrExpired =>
      'کد Quick Connect نامعتبر یا منقضی شده است.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect در این سرور پشتیبانی نمی شود.';

  @override
  String get quickConnectAuthorizeFailed =>
      'تأیید کد Quick Connect ناموفق بود.';

  @override
  String get quickConnectDisabled => 'Quick Connect در این سرور غیرفعال است.';

  @override
  String get quickConnectForbidden =>
      'حساب شما نمی‌تواند این درخواست Quick Connect را تأیید کند.';

  @override
  String get quickConnectNotFound =>
      'کد Quick Connect یافت نشد. کد جدیدی را امتحان کنید.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect ناموفق بود: $message';
  }

  @override
  String get quickConnectEnterCode => 'کد را وارد کنید';

  @override
  String get quickConnectAuthorize => 'مجاز کردن';

  @override
  String remoteCommandFailed(String error) {
    return 'دستور ناموفق بود: $error';
  }

  @override
  String get remoteControlTitle => 'کنترل از راه دور';

  @override
  String get remoteFailedToLoadSessions => 'جلسات بارگیری نشد';

  @override
  String get remoteNoSessions => 'بدون جلسات قابل کنترل';

  @override
  String get remoteStartPlayback => 'پخش را در دستگاه دیگری شروع کنید';

  @override
  String get unknownUser => 'ناشناس';

  @override
  String get unknownItem => 'ناشناس';

  @override
  String get remoteNothingPlaying => 'هیچ چیزی در این جلسه پخش نمی شود';

  @override
  String get castingStarted => 'ارسال محتوا در دستگاه انتخابی شروع شد';

  @override
  String castingFailed(String error) {
    return 'شروع ارسال ناموفق بود: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices => 'دستگاه پخش از راه دور موجود نیست.';

  @override
  String get noRemoteDevicesIos =>
      'دستگاه پخش از راه دور موجود نیست.\n\nدر iOS، اهداف AirPlay ممکن است در شبیه ساز در دسترس نباشند.';

  @override
  String get trackActionPlayNext => 'پخش بعدی';

  @override
  String get trackActionAddToQueue => 'به صف اضافه کنید';

  @override
  String get trackActionAddToPlaylist => 'به لیست پخش اضافه کنید';

  @override
  String get trackActionCancelDownload => 'لغو دانلود';

  @override
  String get trackActionDeleteFromPlaylist => 'حذف از لیست پخش';

  @override
  String get trackActionMoveUp => 'حرکت به بالا';

  @override
  String get trackActionMoveDown => 'حرکت به پایین';

  @override
  String get trackActionRemoveFromFavorites => 'حذف از موارد دلخواه';

  @override
  String get trackActionAddToFavorites => 'به موارد دلخواه اضافه کنید';

  @override
  String get trackActionGoToAlbum => 'به آلبوم بروید';

  @override
  String get trackActionGoToArtist => 'به هنرمند بروید';

  @override
  String trackActionDownloading(String name) {
    return 'در حال دانلود $name...';
  }

  @override
  String get trackActionDeletedFile => 'فایل دانلود شده حذف شد';

  @override
  String get trackActionDeleteFileFailed => 'فایل دانلود شده حذف نشد';

  @override
  String get shuffleBy => 'مخلوط کردن توسط';

  @override
  String get shuffleSelectLibrary => 'کتابخانه را انتخاب کنید';

  @override
  String get shuffleSelectGenre => 'ژانر را انتخاب کنید';

  @override
  String get shuffleLibrary => 'کتابخانه';

  @override
  String get shuffleGenre => 'ژانر';

  @override
  String get shuffleNoLibraries => 'هیچ کتابخانه سازگاری در دسترس نیست.';

  @override
  String get shuffleNoGenres => 'هیچ گونه ژانری برای این حالت زدن یافت نشد.';

  @override
  String get posterDisplayTitle => 'نمایش';

  @override
  String get posterImageType => 'نوع تصویر';

  @override
  String get imageTypePoster => 'پوستر';

  @override
  String get imageTypeThumbnail => 'تصویر کوچک';

  @override
  String get imageTypeBanner => 'بنر';

  @override
  String get playlistAddFailed => 'به لیست پخش اضافه نشد';

  @override
  String get playlistCreateFailed => 'لیست پخش ایجاد نشد';

  @override
  String get playlistNew => 'لیست پخش جدید';

  @override
  String get playlistCreate => 'ایجاد کنید';

  @override
  String get playlistCreateNew => 'ایجاد لیست پخش جدید';

  @override
  String get playlistNoneFound => 'هیچ لیست پخشی یافت نشد';

  @override
  String get addToPlaylist => 'به لیست پخش اضافه کنید';

  @override
  String get lyricsNotAvailable => 'متن آهنگ موجود نیست';

  @override
  String get upNext => 'بالا بعدی';

  @override
  String get playNext => 'پخش بعدی';

  @override
  String get stillWatchingContent =>
      'پخش موقتاً متوقف شده است. هنوز هم تماشا می کنی؟';

  @override
  String get stillWatchingStop => 'توقف';

  @override
  String get stillWatchingContinue => 'ادامه دهید';

  @override
  String skipSegment(String segment) {
    return 'رد شدن از $segment';
  }

  @override
  String get liveTv => 'تلویزیون زنده';

  @override
  String get continueWatchingAndNextUp => 'ادامه تماشا و بعدی';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'در حال دانلود $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'در حال دانلود $fileName';
  }

  @override
  String get nextEpisode => 'قسمت بعدی';

  @override
  String get moreFromThisSeason => 'بیشتر از این فصل';

  @override
  String get playerTooltipPlaybackSpeed => 'سرعت پخش';

  @override
  String get playerTooltipCastControls => 'کنترل بازیگران';

  @override
  String get playerTooltipPlaybackQuality => 'میزان بیت';

  @override
  String get playerTooltipEnterFullscreen => 'تمام صفحه را وارد کنید';

  @override
  String get playerTooltipExitFullscreen => 'خروج از تمام صفحه';

  @override
  String get playerTooltipFloatOnTop => 'شناور در بالا';

  @override
  String get playerTooltipExitFloatOnTop => 'شناور در بالا را غیرفعال کنید';

  @override
  String get playerTooltipLockLandscape => 'منظره قفل';

  @override
  String get playerTooltipUnlockOrientation => 'اجازه چرخش را بدهید';

  @override
  String get playerTooltipPrevious => 'قبلی';

  @override
  String get playerTooltipSeekBack => 'به دنبال عقب';

  @override
  String get playerTooltipSeekForward => 'به دنبال جلو بروید';

  @override
  String get contextMenuMarkWatched => 'علامت گذاری به عنوان تماشا شده';

  @override
  String get contextMenuMarkUnwatched => 'علامت گذاری به عنوان Unwatched';

  @override
  String get contextMenuAddToFavorites => 'به موارد دلخواه اضافه کنید';

  @override
  String get contextMenuRemoveFromFavorites => 'حذف از موارد دلخواه';

  @override
  String get contextMenuGoToSeries => 'به سریال بروید';

  @override
  String get contextMenuHideFromContinueWatching =>
      'پنهان کردن از «ادامه تماشا»';

  @override
  String get contextMenuHideFromNextUp => 'پنهان کردن از «بعدی»';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'افزودن به مجموعه';

  @override
  String get settingsAdministrationSubtitle =>
      'به پنل مدیریت سرور دسترسی پیدا کنید';

  @override
  String get settingsAccountSecurity => 'حساب و امنیت';

  @override
  String get settingsAccountSecuritySubtitle =>
      'احراز هویت، کد پین و کنترل‌های والدین';

  @override
  String get settingsPersonalization => 'شخصی سازی';

  @override
  String get settingsPersonalizationSubtitle =>
      'طرح زمینه، پیمایش، ردیف‌های اصلی و قابلیت مشاهده کتابخانه';

  @override
  String get settingsDynamicContent => 'محتوای پویا';

  @override
  String get settingsDynamicContentSubtitle => 'نوار رسانه و پوشش های بصری';

  @override
  String get settingsPlaybackSyncplay => 'پخش و SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'تنظیمات صوتی/تصویری، زیرنویس‌ها، دانلودها و کنترل‌های SyncPlay';

  @override
  String get settingsIntegrationsSubtitle =>
      'همگام‌سازی تنظیمات، «کشف کنید»، رتبه‌بندی‌ها و موارد دیگر';

  @override
  String get settingsAboutSubtitle => 'نسخه برنامه، اطلاعات حقوقی و اعتبار';

  @override
  String get settingsAuthenticationSection => 'احراز هویت';

  @override
  String get settingsSortServersBy => 'مرتب سازی سرورها بر اساس';

  @override
  String get settingsLastUsed => 'آخرین استفاده';

  @override
  String get settingsAlphabetical => 'حروف الفبا';

  @override
  String get settingsConnectionSection => 'اتصال';

  @override
  String get settingsAllowSelfSignedCerts => 'اجازه گواهی‌های خودامضا';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'به سرورهایی که از گواهی‌های TLS خودامضا یا CA خصوصی استفاده می‌کنند اعتماد کنید. فقط برای سرورهایی که خودتان کنترل می‌کنید فعال کنید. این کار اعتبارسنجی گواهی را برای همه اتصال‌ها غیرفعال می‌کند.';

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
  String get settingsPrivacyAndSafetySection => 'حریم خصوصی و ایمنی';

  @override
  String get settingsBlockedRatings => 'رتبه بندی های مسدود شده';

  @override
  String get settingsGeneralStyle => 'سبک عمومی';

  @override
  String get settingsGeneralStyleSubtitle =>
      'لهجه‌های تم، پس‌زمینه، شاخص‌های تماشا شده، و موسیقی تم';

  @override
  String get settingsDetailsScreen => 'صفحه جزئیات';

  @override
  String get settingsDetailsScreenSubtitle =>
      'سبک، محوشدگی پس‌زمینه و رفتار برگه‌ها';

  @override
  String get settingsHomePage => 'صفحه اصلی';

  @override
  String get settingsHomePageSubtitle =>
      'بخش‌ها، انواع تصویر، پوشش‌ها و پیش‌نمایش رسانه‌ها';

  @override
  String get settingsLibrariesSubtitle =>
      'قابلیت مشاهده کتابخانه، نمای پوشه و رفتار چند سرور';

  @override
  String get settingsTwentyFourHourClock => 'ساعت 24 ساعته';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'هر جا که ساعت نشان داده می شود از قالب بندی 24 ساعته زمان استفاده کنید';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'دکمه shuffle را در نوار پیمایش نشان دهید';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'دکمه ژانرها را در نوار پیمایش نشان دهید';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'نمایش دکمه علاقه مندی ها در نوار ناوبری';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'نمایش دکمه کتابخانه ها در نوار پیمایش';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'نمایش دکمه «کشف کنید» در نوار ناوبری';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'همیشه نمایش برچسب‌های متنی در نوار ناوبری بالا';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'قابلیت مشاهده صفحه اصلی در هر کتابخانه را تغییر دهید. برای اعمال تغییرات Moon TV را مجددا راه اندازی کنید.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'نوار رسانه و پیش‌نمایش‌های محلی';

  @override
  String get settingsVisualOverlays => 'پوشش های بصری';

  @override
  String get settingsSeasonalSurprise => 'سورپرایز فصلی';

  @override
  String get settingsMetadataAndRatings => 'فراداده و رتبه بندی';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase یکپارچه‌سازی‌های سمت سرور را فراهم می‌کند، از جمله منابع رتبه‌بندی اضافی، درخواست‌های «کشف کنید» و ترجیحات همگام‌شده.';

  @override
  String get settingsOfflineDownloads => 'دانلودهای آفلاین';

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
  String get settingsHigh => 'بالا';

  @override
  String get settingsLow => 'کم';

  @override
  String get settingsCustomPath => 'مسیر سفارشی';

  @override
  String get settingsEnterDownloadFolderPath => 'مسیر پوشه دانلود را وارد کنید';

  @override
  String get settingsConcurrentDownloads => 'دانلودهای همزمان';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'حداکثر تعداد موارد برای دانلود همزمان.';

  @override
  String get settingsAppInfo => 'اطلاعات برنامه';

  @override
  String get settingsJoinDiscord => 'به Discord بپیوندید';

  @override
  String get settingsJoinDiscordSubtitle => 'با جامعه چت کنید';

  @override
  String get settingsJoinTheDiscord => 'به Discord بپیوندید';

  @override
  String get settingsSupportMoonfin => 'پشتیبانی Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'یک قهوه به توسعه دهنده اهدا کنید';

  @override
  String get settingsLegal => 'قانونی';

  @override
  String get settingsLicenses => 'مجوزها';

  @override
  String get settingsOpenSourceLicenseNotices => 'اعلامیه های مجوز منبع باز';

  @override
  String get settingsPrivacyPolicy => 'سیاست حفظ حریم خصوصی';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'چگونه Moon TV داده‌های شما را مدیریت می‌کند';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'به روز رسانی ها را بررسی کنید';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'آخرین نسخه Moon TV را بررسی کنید';

  @override
  String get settingsPoweredByFlutter => 'پشتیبانی شده توسط فلاتر';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# اعلان مجوز',
      one: '# اعلان مجوز',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'فیلتر نوع محتوا را به هم بزنید';

  @override
  String get settingsVideoPlaybackPreferences => 'تنظیمات پخش ویدیو';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'موتور اصلی ویدیو و تنظیمات کیفیت پخش';

  @override
  String get settingsAudioPreferences => 'تنظیمات صوتی';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'آهنگ های صوتی، پردازش، و گزینه های عبور';

  @override
  String get settingsAutomationAndQueue => 'اتوماسیون و صف';

  @override
  String get settingsAutomationAndQueueSubtitle => 'پخش و توالی خودکار';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'کیفیت دانلود، محدودیت های فضای ذخیره سازی، و اندازه صف';

  @override
  String get settingsSyncplaySubtitle => 'منطق همگام سازی برای جلسات گروهی';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'ویژگی های پخش کننده تخصصی با احتیاط استفاده کنید، زیرا برخی از گزینه ها ممکن است باعث مشکلات پخش شوند';

  @override
  String get settingsSkipIntrosAndOutros => 'از معرفی و برون رفت بگذرید؟';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'شمارش معکوس بخش رسانه';

  @override
  String get settingsProgressBar => 'نوار پیشرفت';

  @override
  String get settingsTimer => 'زمان‌شمار';

  @override
  String get settingsBoth => 'هر دو';

  @override
  String get settingsNone => 'هیچ‌کدام';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'کاربر سریع';

  @override
  String get settingsSkip => 'پرش کنید';

  @override
  String get settingsDoNothing => 'هیچ کاری نکن';

  @override
  String get settingsMaxBitrateDescription =>
      'سقف نرخ بیت پخش را تعیین کنید. هر چیزی بالاتر از آن تبدیل می‌شود تا با آن سازگار شود.';

  @override
  String get settingsMaxResolutionDescription =>
      'حداکثر وضوحی را که پخش‌کننده درخواست می‌کند محدود کنید. هر چیزی با وضوح بیشتر به همین وضوح تبدیل می‌شود.';

  @override
  String get settingsPlayerZoomDescription =>
      'چگونه ویدئو باید مقیاس بندی شود تا متناسب با صفحه نمایش باشد.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'موتور پخش (تلویزیون اندروید)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'موتور پخش پیش‌فرض را در دستگاه‌های Android TV انتخاب کنید. تغییرات در جلسه پخش بعدی اعمال می شود.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (توصیه می‌شود)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (میراث)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision بازگشت مجدد';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'رفتار برای عناوین Dolby Vision در دستگاه‌های بدون رمزگشایی Dolby Vision.';

  @override
  String get settingsAskEachTime => 'هر بار بپرسید';

  @override
  String get settingsPreferHdr10Fallback => 'بازگشت HDR10 را ترجیح دهید';

  @override
  String get settingsPreferServerTranscode => 'ترجیح نسخهٔ سازگار';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 پخش مستقیم';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'کنترل می‌کند که آیا Dolby Vision جریان‌های لایه بهبودیافته نمایه ۷ باید پخش را مستقیم کنند یا خیر.';

  @override
  String get settingsAutoAftkrtEnabled => 'خودکار (AFTKRT فعال)';

  @override
  String get settingsEnabledOnThisDevice => 'در این دستگاه فعال شده است';

  @override
  String get settingsDisabledPreferTranscode => 'غیرفعال (ترجیحاً رمز عبور)';

  @override
  String get settingsResumeRewindDescription =>
      'هنگام ازسرگیری پخش (از ادامه تماشا یا صفحه مورد رسانه)، چند ثانیه باید برگردانده شود؟';

  @override
  String get settingsUnpauseRewindDescription =>
      'هنگام از سرگیری پخش پس از فشار دادن دکمه مکث، چند ثانیه باید برگردانده شود؟';

  @override
  String get settingsSkipBackLengthDescription =>
      'پس از فشار دادن دکمه عقب، چند ثانیه به عقب پرش کنید.';

  @override
  String get settingsOneSecond => '1 ثانیه';

  @override
  String get settingsThreeSeconds => '3 ثانیه';

  @override
  String get settingsFortyFiveSeconds => '45 ثانیه';

  @override
  String get settingsSixtySeconds => '60 ثانیه';

  @override
  String get settingsSkipForwardLengthDescription =>
      'چند ثانیه بعد از فشار دادن دکمه سریع به جلو پرش به جلو.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'بیت استریم AC3 به رسیور خارجی';

  @override
  String get settingsCinemaMode => 'حالت سینما';

  @override
  String get settingsCinemaModeSubtitle =>
      'قبل از یک ویژگی اصلی، تریلر/پرول‌ها را پخش کنید';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Extended یک کارت کامل با آثار هنری و توضیحات قسمت را نشان می دهد. Minimal یک پوشش جمع و جور شمارش معکوس را نشان می دهد. غیرفعال، درخواست را به طور کامل پنهان می کند.';

  @override
  String get settingsShort => 'کوتاه';

  @override
  String get settingsLong => 'طولانی';

  @override
  String get settingsVeryLong => 'خیلی طولانی';

  @override
  String get settingsVideoStartDelay => 'تاخیر شروع ویدیو';

  @override
  String get nextUpTimeoutNoCountdown => 'No countdown';

  @override
  String get settingsVideoStartDelaySubtitle =>
      'A film or episode waits this long before it starts, so a TV or sound system that is still switching on does not miss the opening. Live TV and music start at once.';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value میلی‌ثانیه';
  }

  @override
  String get settingsLiveTvDirect => 'مستقیم تلویزیون زنده';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'پخش مستقیم را برای تلویزیون زنده فعال کنید';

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
  String get settingsOpenGroups => 'باز کردن گروه ها';

  @override
  String get settingsOpenGroupsSubtitle =>
      'گروه‌های SyncPlay را ایجاد، ملحق یا مدیریت کنید';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay فعال شد';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'ویژگی های تماشای گروهی را فعال کنید';

  @override
  String get settingsSyncplayButton => 'دکمه SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'دکمه SyncPlay را در نوار پیمایش نشان دهید';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'تصحیح پیشرفته';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'منطق همگام سازی دقیق را فعال کنید';

  @override
  String get settingsSyncplaySyncCorrection => 'تصحیح همگام سازی';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'پخش را به صورت خودکار تنظیم کنید تا در همگام بمانید';

  @override
  String get settingsSyncplaySpeedToSync => 'سرعت برای همگام سازی';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'از تنظیم سرعت پخش برای همگام سازی استفاده کنید';

  @override
  String get settingsSyncplaySkipToSync => 'پرش به همگام سازی';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'از جستجو برای همگام سازی استفاده کنید';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'حداقل تاخیر سرعت';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'حداکثر سرعت تاخیر';

  @override
  String get settingsSyncplaySpeedDuration => 'مدت زمان سرعت';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'حداقل تاخیر پرش';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay افست اضافی';

  @override
  String get onNow => 'در حال حاضر';

  @override
  String get collections => 'مجموعه ها';

  @override
  String get lastPlayed => 'آخرین بازی';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'جدیدترین $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return '$libraryName تازه‌منتشرشده';
  }

  @override
  String get autoplayNextEpisode => 'پخش خودکار قسمت بعدی';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'در صورت موجود بودن قسمت بعدی را به صورت خودکار پخش کنید.';

  @override
  String get skipSilenceTitle => 'از سکوت بگذر';

  @override
  String get skipSilenceSubtitle =>
      'هنگامی که جریان پشتیبانی می‌شود، به‌طور خودکار از بخش‌های صوتی بی‌صدا رد شوید.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'جلوه های صوتی خارجی را مجاز کنید';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'به برنامه‌های اکولایزر و افکت‌ها (مانند Wavelet) اجازه دهید به جلسات پخش Media3 متصل شوند.';

  @override
  String get disableTunnelingTitle => 'غیرفعال کردن تونل سازی';

  @override
  String get disableTunnelingSubtitle =>
      'اجباری پخش بدون تونل. برای دستگاه‌هایی با ناپیوستگی‌های صوتی/تصویری تونل‌سازی مفید است.';

  @override
  String get enableTunnelingTitle => 'فعال کردن تونل‌سازی';

  @override
  String get enableTunnelingSubtitle =>
      'پیشرفته. صدا و ویدیو را از یک مسیر سخت‌افزاری مشترک عبور می‌دهد. به‌طور پیش‌فرض خاموش است، زیرا در برخی دستگاه‌ها باعث قطعی صدا/تصویر می‌شود.';

  @override
  String get mapDolbyVisionP7Title => 'نمایه 7 Dolby Vision را به HEVC نگاشت';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'پخش Dolby Vision نمایه ۷ پخش جریانی به‌عنوان HDR10-سازگار HEVC در دستگاه‌های غیر DV.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'از سبک های زیرنویس تعبیه شده استفاده کنید';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'رنگ‌ها، فونت‌ها و موقعیت‌یابی تعبیه‌شده در آهنگ زیرنویس را اعمال کنید. غیرفعال کردن استفاده از تنظیمات برگزیده سبک شرح خود.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'از اندازه فونت زیرنویس تعبیه شده استفاده کنید';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'نکات اندازه فونت تعبیه شده در آهنگ زیرنویس را اعمال کنید. غیرفعال کردن استفاده از اندازه زیرنویس از تنظیمات برگزیده سبک.';

  @override
  String get showMediaDetailsOnLibraryPage => 'نمایش جزئیات رسانه';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'نمایش جزئیات مورد انتخاب‌شده در بالای صفحات کتابخانه.';

  @override
  String get hideBackdropsInLibraries => 'پنهان کردن پس‌زمینه‌ها هنگام مرور؟';

  @override
  String get useDetailedSubHeadings => 'از عناوین فرعی تفصیلی استفاده کنید';

  @override
  String get useDetailedSubHeadingsDescription =>
      'نمایش زیر ردیف جزئی یا حداقل در صفحات کتابخانه.';

  @override
  String get savedThemesDeleteDialogTitle => 'تم ذخیره شده حذف شود؟';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return '\"$themeName\" از حافظه پنهان این دستگاه حذف شود؟';
  }

  @override
  String get themeStore => 'فروشگاه تم';

  @override
  String get themeStoreSubtitle => 'مرور و ذخیره تم‌های انجمن';

  @override
  String get themeStoreDescription =>
      'یک تم را ذخیره کنید تا مانند سایر تم‌های ذخیره‌شده از آن استفاده کنید.';

  @override
  String get themeStoreEmpty => 'در حال حاضر هیچ تمی در دسترس نیست.';

  @override
  String get themeStoreLoadFailed =>
      'بارگذاری فروشگاه تم ممکن نشد. اتصال خود را بررسی کرده و دوباره تلاش کنید.';

  @override
  String get themeStoreSave => 'ذخیره';

  @override
  String get themeStoreSaveAndApply => 'ذخیره و اعمال';

  @override
  String get themeStoreSaved => 'ذخیره شد';

  @override
  String get themeStoreInvalidMessage => 'این تم بارگذاری نشد.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '«$themeName» ذخیره شد.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" از این دستگاه حذف شد.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\" حذف نشد.';
  }

  @override
  String get savedThemesTitle => 'تم های ذخیره شده';

  @override
  String get savedThemesDescription =>
      'این‌ها تم‌هایی هستند که از سرور فعلی دانلود شده‌اند. حذف فقط همین نسخهٔ محلی را پاک می‌کند.';

  @override
  String get savedThemesEmpty => 'هیچ تم ذخیره شده ای برای این سرور پیدا نشد.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • در حال حاضر فعال است';
  }

  @override
  String get savedThemesDeleteTooltip => 'حذف تم ذخیره شده';

  @override
  String get savedThemesManageSubtitle =>
      'مدیریت تم‌های دانلودشده در این دستگاه';

  @override
  String get themeEditor => 'ویرایشگر تم';

  @override
  String get themeEditorSubtitle =>
      'ویرایشگر تم Moonfin را در مرورگر خود باز کنید';

  @override
  String get homeScreen => 'صفحه اصلی';

  @override
  String get bottomBar => 'نوار پایین';

  @override
  String get homeRowsStyleClassic => 'کلاسیک';

  @override
  String get homeRowsStyleModern => 'مدرن';

  @override
  String get homeRowsSection => 'ردیف های صفحه اصلی';

  @override
  String get homeRowDisplay => 'نمایش ردیف‌های صفحه اصلی';

  @override
  String get homeRowSections => 'بخش‌های ردیف صفحه اصلی';

  @override
  String get homeRowToggles => 'کلیدهای ردیف صفحه اصلی';

  @override
  String get homeRowTogglesSubtitle =>
      'فعال یا غیرفعال کردن دسته‌بندی‌های ردیف صفحه اصلی مبتنی بر کتابخانه';

  @override
  String get homeRowTogglesDescription =>
      'کلیدهای زیر را فعال کنید تا ردیف‌ها در بخش‌های صفحه اصلی نمایش داده شوند.';

  @override
  String get rowsType => 'نوع ردیف';

  @override
  String get rowsTypeDescription =>
      'کلاسیک نوع تصویر هر ردیف و همپوشانی اطلاعات را حفظ می کند. مدرن از ردیف های پرتره به پس زمینه استفاده می کند.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'نمایش ردیف های مورد علاقه';

  @override
  String get displayFavoritesRowsSubtitle =>
      'نمایش فیلم‌ها، سریال‌ها و سایر ردیف‌های دلخواه در بخش‌های اصلی.';

  @override
  String get favoritesRowSorting => 'مرتب سازی ردیف های مورد علاقه';

  @override
  String get favoritesRowSortingDescription =>
      'ردیف های مورد علاقه را بر اساس تاریخ اضافه شدن، تاریخ انتشار، بر اساس حروف الفبا و موارد دیگر مرتب کنید.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'نمایش ردیف های مجموعه ها';

  @override
  String get displayCollectionsRowsSubtitle =>
      'نمایش ردیف‌های مجموعه‌ها در بخش‌های اصلی.';

  @override
  String get collectionsRowSorting => 'مرتب سازی ردیف مجموعه ها';

  @override
  String get collectionsRowSortingDescription =>
      'ردیف‌های مجموعه‌ها را بر اساس تاریخ اضافه شدن، تاریخ انتشار، بر اساس حروف الفبا و موارد دیگر مرتب کنید.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'نمایش ژانرهای ردیف';

  @override
  String get displayGenresRowsSubtitle =>
      'نمایش ردیف‌های ژانرها در بخش‌های اصلی.';

  @override
  String get genresRowSorting => 'ژانرها مرتب سازی ردیف';

  @override
  String get genresRowSortingDescription =>
      'ردیف‌های ژانرها را بر اساس تاریخ اضافه شدن، تاریخ انتشار، بر اساس حروف الفبا و موارد دیگر مرتب کنید.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'ژانر موارد ردیف';

  @override
  String get genresRowItemsDescription =>
      'نمایش فیلم، سریال یا هر دو در ردیف‌های ژانر.';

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
  String get displayPlaylistsRows => 'نمایش ردیف‌های لیست پخش';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'نمایش ردیف‌های لیست پخش در بخش‌های صفحه اصلی.';

  @override
  String get playlistsRowSorting => 'مرتب‌سازی ردیف لیست پخش';

  @override
  String get playlistsRowSortingDescription =>
      'ردیف‌های لیست پخش را بر اساس تاریخ افزودن، تاریخ انتشار، ترتیب الفبا و موارد دیگر مرتب کنید.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'نمایش ردیف‌های صوتی';

  @override
  String get displayAudioRowsSubtitle =>
      'نمایش ردیف‌های صوتی در بخش‌های صفحه اصلی.';

  @override
  String get audioRowsSorting => 'مرتب‌سازی ردیف‌های صوتی';

  @override
  String get audioRowsSortingDescription =>
      'ردیف‌های صوتی را بر اساس تاریخ افزودن، تاریخ انتشار، ترتیب الفبا و موارد دیگر مرتب کنید.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'لیست‌های پخش صوتی';

  @override
  String get appearance => 'ظاهر';

  @override
  String get layout => 'چیدمان';

  @override
  String get theme => 'تم';

  @override
  String get keyboard => 'صفحه‌کلید';

  @override
  String get navButtons => 'دکمه‌ها';

  @override
  String get rendering => 'رندرینگ';

  @override
  String get mpvConfiguration => 'پیکربندی MPV';

  @override
  String get cardSize => 'اندازه کارت';

  @override
  String get externalPlayerApp => 'برنامه پخش خارجی';

  @override
  String get externalPlayerAppDescription =>
      'پخش‌کننده خارجی را تنظیم کنید تا گزینه پخش با فشار طولانی فعال شود';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'نمایش انتخابگر برنامه هنگام شروع پخش.';

  @override
  String get loadingInstalledPlayers =>
      'در حال بارگیری پخش کننده های نصب شده...';

  @override
  String get connection => 'اتصال';

  @override
  String get audioTranscodeTarget => 'هدف رمز عبور صوتی';

  @override
  String get passthrough => 'عبور';

  @override
  String get supportedOnThisDevice => 'در این دستگاه پشتیبانی می شود';

  @override
  String get notSupportedOnThisDevice => 'در این دستگاه پشتیبانی نمی شود';

  @override
  String get mediaPlayerBehavior => 'رفتار پخش کننده رسانه';

  @override
  String get playbackEnhancements => 'بهبودهای پخش';

  @override
  String get alwaysOn => 'همیشه روشن.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Skip Outro را با Next Up Display جایگزین کنید';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'به جای دکمه Skip Outro، روکش Next Up را نشان دهید.';

  @override
  String get playerRouting => 'مسیریابی بازیکن';

  @override
  String get preferSoftwareDecoders => 'رمزگشاهای نرم افزاری را ترجیح دهید';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'قبل از رمزگشاهای سخت افزاری از FFmpeg (صوتی) و libgav1 (AV1) استفاده کنید. در صورت خرابی گذر صوتی HDMI غیرفعال شود.';

  @override
  String get useExternalPlayer => 'از پخش کننده خارجی استفاده کنید';

  @override
  String get useExternalPlayerSubtitle =>
      'پخش ویدیو را در برنامه خارجی انتخابی خود در Android TV باز کنید.';

  @override
  String get automaticQueuing => 'صف بندی خودکار';

  @override
  String get preferSdhSubtitles => 'زیرنویس SDH را ترجیح دهید';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'هنگام انتخاب خودکار، آهنگ‌های زیرنویس SDH/CC را اولویت‌بندی کنید.';

  @override
  String get webDiagnostics => 'تشخیص وب';

  @override
  String get webDiagnosticsTitle => 'Moon TV عیب‌یابی وب';

  @override
  String get webDiagnosticsIntro =>
      'از این صفحه برای تشخیص مشکلات اتصال مرورگر (CORS، محتوای مختلط و تنظیمات کشف) استفاده کنید.';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'خطای محتوای مختلط شناسایی شد';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'تشخیص CORS/شکست قبل از پرواز';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV یک صفحه HTTPS را شناسایی کرد که سعی در فراخوانی URL سرور HTTP داشت. مرورگرها این درخواست را قبل از رسیدن به سرور شما مسدود می کنند.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV یک شکست درخواست در سطح مرورگر را شناسایی کرد که معمولاً به دلیل فقدان CORS یا سرصفحه‌های پیش از پرواز در سرور رسانه ایجاد می‌شود.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL هدف: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'جزئیات: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'زمینه زمان اجرا فعلی';

  @override
  String get webDiagnosticsOrigin => 'مبدا';

  @override
  String get webDiagnosticsScheme => 'طرح';

  @override
  String get webDiagnosticsPluginMode => 'حالت پلاگین';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC اسکن';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL سرور اجباری';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL سرور پیش فرض';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL پروکسی کشف';

  @override
  String get notConfigured => 'پیکربندی نشده است';

  @override
  String get webDiagnosticsMixedContent => 'محتوای ترکیبی';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'این صفحه از طریق HTTPS بارگیری می شود، اما یک یا چند URL پیکربندی شده HTTP هستند. مرورگرها صفحات HTTPS را از تماس با APIهای HTTP مسدود می کنند.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'رفع: سرور رسانه یا نقطه پایانی پراکسی خود را از طریق HTTPS ارائه دهید، یا Moon TV را از طریق HTTP فقط در شبکه‌های محلی مورد اعتماد بارگیری کنید.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'هیچ پیکربندی محتوای مختلط آشکاری از تنظیمات زمان اجرا فعلی شناسایی نشده است.';

  @override
  String get webDiagnosticsCorsChecklist => 'چک لیست CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• اجازه دادن به مبدأ مرورگر در Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• شامل مجوز، X-Emby-Authorization، و X-Emby-Token در Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Content-Range و Accept-Range را برای پخش جریانی و رفتار جستجو در معرض نمایش قرار دهید.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• بازگشت 204 به OPTIONS درخواست های قبل از پرواز.';

  @override
  String get webDiagnosticsHeaderSnippetTitle => 'نمونه سرصفحه (به سبک nginx)';

  @override
  String get note => 'توجه داشته باشید';

  @override
  String get webDiagnosticsNonWebNote =>
      'این مسیر تشخیصی برای ساخت وب در نظر گرفته شده است. اگر این مورد را در پلتفرم دیگری مشاهده می‌کنید، این بررسی‌ها ممکن است اعمال نشوند.';

  @override
  String get backToServerSelect => 'بازگشت به انتخاب سرور';

  @override
  String get signOutAllUsers => 'خروج از سیستم همه کاربران';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'اجازه میکروفون برای همیشه رد شده است. آن را در تنظیمات سیستم فعال کنید.';

  @override
  String get voiceSearchPermissionRequired =>
      'اجازه میکروفون برای جستجوی صوتی مورد نیاز است.';

  @override
  String get voiceSearchNoMatch => 'متوجه نشدم دوباره امتحان کنید.';

  @override
  String get voiceSearchNoSpeechDetected => 'گفتاری شناسایی نشد.';

  @override
  String get voiceSearchMicrophoneError => 'خطای میکروفون';

  @override
  String get voiceSearchNeedsInternet => 'جستجوی صوتی به اینترنت نیاز دارد.';

  @override
  String get voiceSearchServiceBusy =>
      'سرویس صوتی مشغول است. دوباره امتحان کنید.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'اجازه میکروفون برای همیشه رد شده است.';

  @override
  String get microphonePermissionDenied => 'اجازه میکروفون رد شده است.';

  @override
  String get speechRecognitionUnavailable =>
      'تشخیص گفتار در این دستگاه در دسترس نیست.';

  @override
  String get openIosRoutePicker => 'انتخابگر مسیر iOS را باز کنید';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay انتخابگر مسیر در این دستگاه در دسترس نیست.';

  @override
  String get videos => 'ویدیوها';

  @override
  String get trailers => 'تریلرها';

  @override
  String get programs => 'برنامه ها';

  @override
  String get songs => 'آهنگ ها';

  @override
  String get photoAlbums => 'آلبوم های عکس';

  @override
  String get photos => 'عکس ها';

  @override
  String get people => 'مردم';

  @override
  String get recentlyReleasedEpisodes => 'قسمت های اخیرا منتشر شده';

  @override
  String get watchAgain => 'دوباره تماشا کن';

  @override
  String get guestAppearances => 'حضور مهمان';

  @override
  String get appearancesSeerr => 'نقش‌آفرینی‌ها';

  @override
  String get crewContributionsSeerr => 'مشارکت‌های عوامل';

  @override
  String get watchWithGroup => 'با گروه تماشا کنید';

  @override
  String get errors => 'خطاها';

  @override
  String get warnings => 'هشدارها';

  @override
  String get disk => 'دیسک';

  @override
  String get openInBrowser => 'در مرورگر باز کنید';

  @override
  String get embeddedBrowserNotAvailable =>
      'مرورگر تعبیه شده در این پلتفرم در دسترس نیست.';

  @override
  String get adminRestartServerConfirmation =>
      'آیا مطمئن هستید که می خواهید سرور را دوباره راه اندازی کنید؟';

  @override
  String get adminShutdownServerConfirmation =>
      'آیا مطمئن هستید که می خواهید سرور را خاموش کنید؟ شما باید آن را به صورت دستی راه اندازی مجدد کنید.';

  @override
  String get internal => 'داخلی';

  @override
  String get idle => 'بیکار';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'هیچ کاربری پیدا نشد';

  @override
  String get adminNoUsersMatchSearch => 'هیچ کاربری با جستجوی شما مطابقت ندارد';

  @override
  String get adminNoDevicesFound => 'دستگاهی پیدا نشد';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'هیچ دستگاهی با فیلترهای فعلی مطابقت ندارد';

  @override
  String get passwordSet => 'مجموعه رمز عبور';

  @override
  String get noPasswordConfigured => 'هیچ رمز عبوری پیکربندی نشده است';

  @override
  String get remoteAccess => 'دسترسی از راه دور';

  @override
  String get localOnly => 'فقط محلی';

  @override
  String get adminMediaAnalyticsLoadFailed => 'تجزیه و تحلیل رسانه بارگیری نشد';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'تجزیه و تحلیل ترکیبی در تمام کتابخانه های رسانه ای.';

  @override
  String get analyticsTopArtists => 'هنرمندان برتر';

  @override
  String get analyticsTopAuthors => 'نویسندگان برتر';

  @override
  String get analyticsTopContributors => 'مشارکت کنندگان برتر';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کتابخانه',
      one: '1 کتابخانه',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'هنوز مجموع رسانه های نمایه شده برای این انتخاب موجود نیست.';

  @override
  String get analyticsLibraryDetails => 'جزئیات کتابخانه';

  @override
  String get analyticsLibraryBreakdown => 'خرابی کتابخانه';

  @override
  String get analyticsNoLibrariesAvailable => 'هیچ کتابخانه ای در دسترس نیست.';

  @override
  String get adminServerAdministrationTitle => 'مدیریت سرور';

  @override
  String get adminServerPathData => 'داده ها';

  @override
  String get adminServerPathImageCache => 'حافظه پنهان تصویر';

  @override
  String get adminServerPathCache => 'حافظه پنهان';

  @override
  String get adminServerPathLogs => 'سیاههها';

  @override
  String get adminServerPathMetadata => 'فراداده';

  @override
  String get adminServerPathTranscode => 'رمز عبور';

  @override
  String get adminServerPathWeb => 'وب';

  @override
  String get adminNoServerPathsReturned =>
      'هیچ مسیر سروری توسط این سرور برگردانده نشده است.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% استفاده شده است';
  }

  @override
  String get userActivity => 'فعالیت کاربر';

  @override
  String get systemEvents => 'رویدادهای سیستم';

  @override
  String get needsAttention => 'نیاز به توجه دارد';

  @override
  String get adminDrawerSectionServer => 'سرور';

  @override
  String get adminDrawerSectionPlayback => 'پخش';

  @override
  String get adminDrawerSectionDevices => 'دستگاه ها';

  @override
  String get adminDrawerSectionAdvanced => 'پیشرفته';

  @override
  String get adminDrawerSectionPlugins => 'پلاگین ها';

  @override
  String get adminDrawerSectionLiveTv => 'تلویزیون زنده';

  @override
  String get homeVideos => 'فیلم های خانگی';

  @override
  String get mixedContent => 'محتوای ترکیبی';

  @override
  String get homeVideosAndPhotos => 'فیلم ها و عکس های صفحه اصلی';

  @override
  String get mixedMoviesAndShows => 'فیلم‌ها و نمایش‌های ترکیبی';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'هیچ ضبطی یافت نشد';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'هیچ صفحه تصویری در بایگانی .$extension یافت نشد.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'رندر جاسازی شده ناموفق بود ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'ارائه دهنده EPUB ناموفق بود ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'فایل محلی برای خواننده وجود ندارد: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status هنگام باز کردن داده‌های کتاب از $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'نقطه پایانی کتاب خواندنی موجود نیست';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'قالب آرشیو کمیک پشتیبانی نشده: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'افزونه استخراج CBR در این پلتفرم موجود نیست.';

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
  String get failedToExtractCbrArchive => 'بایگانی cbr. استخراج نشد.';

  @override
  String get cb7ExtractionUnavailable =>
      'استخراج CB7 در این پلتفرم در دسترس نیست.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'افزونه استخراج CB7 در این پلتفرم موجود نیست.';

  @override
  String get closeGenrePanel => 'پانل ژانر را ببندید';

  @override
  String get loadingShuffle => 'در حال بارگیری ترکیبی...';

  @override
  String get libraryShuffleLabel => 'پخش تصادفی کتابخانه';

  @override
  String get randomShuffleLabel => 'پخش تصادفی';

  @override
  String get genresShuffleLabel => 'پخش تصادفی ژانرها';

  @override
  String get autoHdrSwitching => 'سوئیچینگ خودکار HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'به طور خودکار HDR را برای پخش ویدیوی HDR فعال کنید و حالت نمایش را در هنگام خروج بازیابی کنید.';

  @override
  String get whenFullscreen => 'وقتی تمام صفحه';

  @override
  String get changeArtwork => 'تغییر تصویر';

  @override
  String get missing => 'موجود نیست';

  @override
  String get transcodingLimits => 'محدودیت های رمزگذاری';

  @override
  String get clearAllArtworkButton => 'همه تصاویر پاک شوند؟';

  @override
  String get clearAllArtworkWarning =>
      'آیا مطمئن هستید که می‌خواهید همه تصاویر دانلودشده را پاک کنید؟';

  @override
  String get confirmClear => 'تأیید پاک کردن';

  @override
  String confirmClearMessage(String itemType) {
    return 'آیا مطمئن هستید که می‌خواهید این $itemType را پاک کنید؟';
  }

  @override
  String get uploadButton => 'بارگذاری شود؟';

  @override
  String get resolutionLabel => 'وضوح: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'فقط نمایش تصاویر به زبان رابط کاربری';

  @override
  String get confirmClearAll => 'تأیید پاک کردن همه';

  @override
  String get imageUploadSuccess => 'تصویر با موفقیت بارگذاری شد!';

  @override
  String imageUploadFailed(String error) {
    return 'بارگذاری تصویر ناموفق بود: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'تنظیم تصویر ناموفق بود: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'حذف تصویر ناموفق بود: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'پاک کردن همه تصاویر ناموفق بود: $error';
  }

  @override
  String get yes => 'بله';

  @override
  String get posterCategory => 'پوستر';

  @override
  String get backdropsCategory => 'پس‌زمینه‌ها';

  @override
  String get bannerCategory => 'بنر';

  @override
  String get logoCategory => 'لوگو';

  @override
  String get thumbnailCategory => 'تصویر بندانگشتی';

  @override
  String get artCategory => 'تصویر هنری';

  @override
  String get discArtCategory => 'تصویر دیسک';

  @override
  String get screenshotCategory => 'اسکرین‌شات';

  @override
  String get boxCoverCategory => 'جلد جعبه';

  @override
  String get boxRearCoverCategory => 'جلد پشت جعبه';

  @override
  String get menuArtCategory => 'تصویر منو';

  @override
  String get confirmItemPoster => 'پوستر';

  @override
  String get confirmItemBackdrop => 'پس‌زمینه';

  @override
  String get confirmItemBanner => 'بنر';

  @override
  String get confirmItemLogo => 'لوگو';

  @override
  String get confirmItemThumbnail => 'تصویر بندانگشتی';

  @override
  String get confirmItemArt => 'تصویر هنری';

  @override
  String get confirmItemDiscArt => 'تصویر دیسک';

  @override
  String get confirmItemScreenshot => 'اسکرین‌شات';

  @override
  String get confirmItemBoxCover => 'جلد جعبه';

  @override
  String get confirmItemBoxRearCover => 'جلد پشت جعبه';

  @override
  String get confirmItemMenuArt => 'تصویر منو';

  @override
  String get resolutionAll => 'همه';

  @override
  String get resolutionHigh => 'بالا (1080p+)';

  @override
  String get resolutionMedium => 'متوسط (720p)';

  @override
  String get resolutionLow => 'پایین (<720p)';

  @override
  String get sources => 'منابع';

  @override
  String get audiobookChapters => 'فصل‌ها';

  @override
  String get audiobookBookmarks => 'نشانک‌ها';

  @override
  String get audiobookNotes => 'یادداشت‌ها';

  @override
  String get audiobookQueue => 'صف پخش';

  @override
  String get audiobookTimeline => 'خط زمانی';

  @override
  String get audiobookTimelineEmpty => 'خط زمانی خالی است';

  @override
  String get audiobookFocusedTimeline => 'خط زمانی متمرکز';

  @override
  String get audiobookExportBookmarks => 'برون‌بری نشانک‌ها';

  @override
  String get audiobookExportNotes => 'برون‌بری یادداشت‌ها';

  @override
  String get audiobookExportAll => 'برون‌بری همه';

  @override
  String audiobookExportSuccess(String path) {
    return 'برون‌بری شد در $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'برون‌بری ناموفق بود: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'متن ترانه';

  @override
  String get audiobookAddBookmark => 'افزودن نشانک';

  @override
  String get audiobookAddNote => 'افزودن یادداشت';

  @override
  String get audiobookEditNote => 'ویرایش یادداشت';

  @override
  String get audiobookNoteHint => 'برای این لحظه یادداشتی بنویسید';

  @override
  String get audiobookSleepTimer => 'زمان‌سنج خواب';

  @override
  String get audiobookSleepOff => 'خاموش';

  @override
  String get audiobookSleepEndOfChapter => 'پایان فصل';

  @override
  String get audiobookSleepCustom => 'سفارشی';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining باقی‌مانده';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقیقه',
      one: '1 دقیقه',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'سرعت پخش';

  @override
  String get audiobookRemainingTime => 'باقی‌مانده';

  @override
  String get audiobookElapsedTime => 'سپری‌شده';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return '$seconds ثانیه عقب';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return '$seconds ثانیه جلو';
  }

  @override
  String get audiobookPreviousChapter => 'فصل قبلی';

  @override
  String get audiobookNextChapter => 'فصل بعدی';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'فصل $current از $total';
  }

  @override
  String get audiobookNoChapters => 'بدون فصل';

  @override
  String get audiobookNoBookmarks => 'هنوز نشانکی نیست';

  @override
  String get audiobookNoNotes => 'هنوز یادداشتی نیست';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'نشانک در $position افزوده شد';
  }

  @override
  String get audiobookSpeedReset => 'بازنشانی به 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'ذخیره';

  @override
  String get audiobookCancel => 'لغو';

  @override
  String get audiobookDelete => 'حذف';

  @override
  String get subtitlePreferences => 'ترجیحات زیرنویس';

  @override
  String get subtitlePreferencesDescription =>
      'تغییر حالت‌های زیرنویس، زبان‌های پیش‌فرض، ظاهر و گزینه‌های رندر.';

  @override
  String get subtitleRendering => 'رندر زیرنویس';

  @override
  String get displayOptions => 'گزینه‌های نمایش';

  @override
  String get releaseDateAscending => 'تاریخ انتشار (صعودی)';

  @override
  String get releaseDateDescending => 'تاریخ انتشار (نزولی)';

  @override
  String get groupContributions => 'گروه‌بندی مشارکت‌ها';

  @override
  String get groupMultipleRoles => 'گروه‌بندی چند نقش';

  @override
  String get libraryWriteAccessWarningTitle => 'هشدار دسترسی نوشتن در کتابخانه';

  @override
  String get libraryWriteAccessHowToFix => 'روش رفع این مشکل:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. به کاربر سرویس Jellyfin (مثلاً jellyfin یا PUID/PGID داکر) برای پوشه‌های کتابخانه رسانه خود روی سرور، مجوز نوشتن بدهید.\n\n2. یا به داشبورد Jellyfin -> کتابخانه‌ها بروید، این کتابخانه را ویرایش کنید و «ذخیره آثار هنری در پوشه‌های رسانه» را غیرفعال کنید تا آثار هنری در پایگاه داده داخلی Jellyfin ذخیره شوند.';

  @override
  String get dismiss => 'بستن';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'کتابخانه «$libraryName» شما طوری پیکربندی شده که آثار هنری را مستقیماً در پوشه‌های رسانه ذخیره کند («ذخیره آثار هنری در پوشه‌های رسانه» فعال است). با این حال، Jellyfin دسترسی نوشتن را آزمایش کرده و مجوز نوشتن فایل در این پوشه را ندارد:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'به نظر می‌رسد Jellyfin نتوانسته آثار هنری را به‌روزرسانی کند. کتابخانه شما طوری پیکربندی شده که آثار هنری را مستقیماً در پوشه‌های رسانه ذخیره کند («ذخیره آثار هنری در پوشه‌های رسانه» فعال است). این خطا معمولاً زمانی رخ می‌دهد که فرایند سرور Jellyfin مجوز نوشتن فایل در پوشه‌های رسانه شما را نداشته باشد.';

  @override
  String get externalLists => 'فهرست‌های خارجی';

  @override
  String get replay => 'پخش دوباره';

  @override
  String get fileInformation => 'اطلاعات فایل';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'اندازه: $size  •  قالب: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'نمایش همه ($count) ترک صوتی';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'نمایش همه ($count) ترک زیرنویس';
  }

  @override
  String get checkingDirectPlay => 'در حال بررسی قابلیت پخش مستقیم...';

  @override
  String get directPlayCapabilityLabel => 'قابلیت پخش مستقیم: ';

  @override
  String get forced => 'اجباری';

  @override
  String get transcodeContainerNotSupported =>
      'قالب کانتینر توسط پخش‌کننده پشتیبانی نمی‌شود.';

  @override
  String get transcodeVideoCodecNotSupported => 'کدک ویدیو پشتیبانی نمی‌شود.';

  @override
  String get transcodeAudioCodecNotSupported => 'کدک صدا پشتیبانی نمی‌شود.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'قالب زیرنویس پشتیبانی نمی‌شود (نیاز به چاپ روی تصویر دارد).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'پروفایل صدا پشتیبانی نمی‌شود.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'پروفایل ویدیو پشتیبانی نمی‌شود.';

  @override
  String get transcodeVideoLevelNotSupported => 'سطح ویدیو پشتیبانی نمی‌شود.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'وضوح ویدیو توسط این دستگاه پشتیبانی نمی‌شود.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'عمق بیت ویدیو پشتیبانی نمی‌شود.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'نرخ فریم ویدیو پشتیبانی نمی‌شود.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'نرخ بیت فایل از حد پخش جریانی پخش‌کننده فراتر است.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'نرخ بیت ویدیو از حد پخش جریانی فراتر است.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'نرخ بیت صدا از حد پخش جریانی فراتر است.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'تعداد کانال‌های صوتی پشتیبانی نمی‌شود.';

  @override
  String get sortAlphabetical => 'الفبایی';

  @override
  String get sortReleaseAscending => 'ترتیب انتشار (صعودی)';

  @override
  String get sortReleaseDescending => 'ترتیب انتشار (نزولی)';

  @override
  String get sortCustomDragDrop => 'سفارشی (کشیدن و رها کردن)';

  @override
  String get playlistSortOptions => 'گزینه‌های مرتب‌سازی لیست پخش';

  @override
  String get resetSort => 'بازنشانی مرتب‌سازی';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'تماشای دوباره فصل $season قسمت $episode';
  }

  @override
  String get rewatchPlaylist => 'تماشای دوباره لیست پخش';

  @override
  String get noSubtitlesFound => 'زیرنویسی یافت نشد.';

  @override
  String get adminControls => 'کنترل‌های مدیر';

  @override
  String get impellerRendering => 'موتور رندر (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller موتور رندر مدرن GPU در Flutter است که انیمیشن‌های روان‌تر و پرش کمتری ارائه می‌دهد. در برخی تی‌وی‌باکس‌ها و GPUهای قدیمی ممکن است باعث اشکال تصویری یا ویدیوی سیاه شود؛ در این صورت آن را خاموش کنید. خودکار بهترین حالت پیش‌فرض را برای دستگاه شما انتخاب می‌کند. برای اعمال، Moon TV را دوباره راه‌اندازی کنید.';

  @override
  String get impellerAuto => 'خودکار';

  @override
  String get impellerOn => 'روشن';

  @override
  String get impellerOff => 'خاموش';

  @override
  String get impellerRestartTitle => 'راه‌اندازی مجدد لازم است';

  @override
  String get impellerRestartMessage =>
      'برای تغییر موتور رندر، Moon TV باید دوباره راه‌اندازی شود. اکنون برنامه را ببندید و سپس دوباره باز کنید تا اعمال شود.';

  @override
  String get impellerCloseNow => 'اکنون برنامه بسته شود';

  @override
  String get adminRefreshLibrary => 'به‌روزرسانی کتابخانه';

  @override
  String get adminRefreshAllLibraries => 'به‌روزرسانی همه کتابخانه‌ها';

  @override
  String get adminRepoSortDateOldest => 'تاریخ افزودن (قدیمی‌ترین اول)';

  @override
  String get adminRepoSortDateNewest => 'تاریخ افزودن (جدیدترین اول)';

  @override
  String get adminRepoSortNameAsc => 'الفبایی (الف تا ی)';

  @override
  String get adminRepoSortNameDesc => 'الفبایی (ی تا الف)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'در حال بارگذاری تحلیل‌های سرور... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'مطابق با منبع';

  @override
  String get imdbTop250Movies => '250 فیلم برتر IMDb';

  @override
  String get imdbTop250TvShows => '250 سریال برتر IMDb';

  @override
  String get imdbMostPopularMovies => 'محبوب‌ترین فیلم‌های IMDb';

  @override
  String get imdbMostPopularTvShows => 'محبوب‌ترین سریال‌های IMDb';

  @override
  String get imdbLowestRatedMovies => 'کم‌امتیازترین فیلم‌های IMDb';

  @override
  String get imdbTopEnglishMovies => 'برترین فیلم‌های انگلیسی‌زبان IMDb';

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
