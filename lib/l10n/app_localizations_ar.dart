// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'تفضيلات الحساب';

  @override
  String get interfaceLanguage => 'لغة الواجهة';

  @override
  String get systemLanguageDefault => 'افتراضي النظام';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get empty => 'فارغ';

  @override
  String connectingToServer(String serverName) {
    return 'الاتصال بـ $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'كلمة المرور';

  @override
  String get username => 'اسم المستخدم';

  @override
  String get email => 'بريد إلكتروني';

  @override
  String get quickConnectInstruction =>
      'أدخل هذا الرمز في لوحة تحكم الويب الخاصة بخادمك:';

  @override
  String get waitingForAuthorization => 'في انتظار الترخيص...';

  @override
  String get back => 'رجوع';

  @override
  String get serverUnavailable => 'الخادم غير متوفر';

  @override
  String get loginFailed => 'فشل تسجيل الدخول';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect غير متاح: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect غير متاح ($status): $detail';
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
  String get whosWatching => 'من يراقب؟';

  @override
  String get addUser => 'إضافة مستخدم';

  @override
  String get selectServer => 'حدد الخادم';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV الإصدار $version';
  }

  @override
  String get savedServers => 'الخوادم المحفوظة';

  @override
  String get discoveredServers => 'الخوادم المكتشفة';

  @override
  String get noneFound => 'لم يتم العثور على أي شيء';

  @override
  String get unableToConnectToServer => 'غير قادر على الاتصال بالخادم';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'أضف الخادم';

  @override
  String get embyConnect => 'Emby تواصل';

  @override
  String get removeServer => 'إزالة الخادم';

  @override
  String removeServerConfirmation(String serverName) {
    return 'هل تريد إزالة \"$serverName\" من خوادمك؟';
  }

  @override
  String get cancel => 'يلغي';

  @override
  String get remove => 'إزالة';

  @override
  String get connectToServer => 'الاتصال بالخادم';

  @override
  String get serverAddress => 'عنوان الخادم';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'يتصل';

  @override
  String get secureStorageUnavailable => 'التخزين الآمن غير متوفر';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV تعذر الوصول إلى حلقة مفاتيح النظام. يمكن متابعة تسجيل الدخول، ولكن قد لا يكون تخزين الرمز المميز متاحًا حتى يتم إلغاء قفل حلقة المفاتيح.';

  @override
  String get ok => 'نعم';

  @override
  String get settingsAppearanceTheme => 'موضوع التطبيق';

  @override
  String get detailScreenStyle => 'شكل صفحة التفاصيل';

  @override
  String get detailScreenStyleSubtitle =>
      'الكلاسيكي هو تخطيط Moon TV الأصلي المتمركز. الحديث تخطيط سينمائي متجاوب.';

  @override
  String get detailScreenStyleMoonfin => 'كلاسيكي';

  @override
  String get detailScreenStyleModern => 'حديث';

  @override
  String get expandedTabs => 'علامات تبويب موسّعة';

  @override
  String get expandedTabsSubtitle =>
      'عرض محتوى علامة التبويب تلقائيًا أثناء تصفّح العلامات. عطّل الخيار لفتح كل علامة تبويب وإغلاقها يدويًا.';

  @override
  String get showTechnicalDetails => 'عرض التفاصيل التقنية؟';

  @override
  String get showTechnicalDetailsSubtitle =>
      'عرض معلومات الترميز والدقة والبث في ملخص اللافتة';

  @override
  String get recommendationSystem => 'نظام التوصيات';

  @override
  String get recommendationSystemSubtitle =>
      'استخدم خوارزمية المكتبة المحلية Moon TV Recommends أو مقاييس التشابه من TMDb عبر الإنترنت. ملاحظة: تتطلب التوصيات عبر الإنترنت إعداد «يكتشف».';

  @override
  String get recommendationSystemMoonfin => 'Moon TV Recommends';

  @override
  String get recommendationSystemTmdb => 'تشابه TMDb';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'تطبيق حد التصنيف العمري؟';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'تقييد اقتراحات Moon TV Recommends حسب التصنيف العمري للوسائط المستهدفة';

  @override
  String get interfaceStyle => 'نمط الواجهة';

  @override
  String get interfaceStyleSubtitle =>
      'يطابق الوضع التلقائي جهازك. اختر Apple أو Material لفرض مظهر معيّن.';

  @override
  String get interfaceStyleAutomatic => 'تلقائي';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'شكل الواجهة';

  @override
  String get interfaceLayoutSubtitle =>
      'غير شكل الواجهة إذا تم التعرّف على الجهاز بشكل خاطئ. أعد تشغيل Moon TV حتى تظهر التغييرات.';

  @override
  String get interfaceLayoutAutomatic => 'أوتوماتيك';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Desktop';

  @override
  String get interfaceLayoutPhone => 'واجهة الهاتف';

  @override
  String get glassQuality => 'جودة الزجاج';

  @override
  String get oledMode => 'وضع OLED';

  @override
  String get oledModeSubtitle =>
      'خلّي اللون الأسود أغمق والصور أوضح وأجمل. يُفضّل استخدامه على شاشات OLED.';

  @override
  String get oledModeSubtle => 'Subtle';

  @override
  String get oledModeVivid => 'Vivid';

  @override
  String get glassQualitySubtitle =>
      'يختار الوضع التلقائي أفضل تأثير زجاجي لهذا الجهاز. يفرض الوضع الكامل ضبابية حقيقية، بينما يستخدم الوضع المخفّض زجاجًا خفيفًا يوفّر طاقة GPU.';

  @override
  String get glassQualityAuto => 'تلقائي';

  @override
  String get glassQualityFull => 'كامل';

  @override
  String get glassQualityReduced => 'مخفّض';

  @override
  String get performanceMode => 'الأداء';

  @override
  String get performanceModeSubtitle =>
      'يحدد إمكانيات جهازك تلقائيًا ويخفف الإعدادات إذا كانت الذاكرة محدودة، مع الاحتفاظ بعدد أقل من الصور وعرض المقاطع الدعائية كصور ثابتة. أعد تشغيل التطبيق لتطبيق التغييرات.';

  @override
  String get performanceModeAuto => 'Auto';

  @override
  String get performanceModeStandard => 'Standard';

  @override
  String get performanceModeReduced => 'Reduced';

  @override
  String get trailerPreviewHeldBack =>
      'متوقف لأن وضع الأداء مضبوط على منخفض لهذا الجهاز.';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'قم بالتبديل بين Moonfin وNeon Pulse دون إعادة تشغيل التطبيق';

  @override
  String get customThemeTitle => 'سمة مخصصة';

  @override
  String get customThemeSubtitle =>
      'تغيّر السمات المخصصة العناصر المرئية في Moon TV. اختر أحد هذه الخيارات بما يناسب ذوقك.';

  @override
  String get keyboardPreferSystemIme => 'تفضل لوحة مفاتيح النظام';

  @override
  String get keyboardPreferSystemImeDescription =>
      'استخدم طريقة إدخال جهازك بشكل افتراضي لإدخال النص';

  @override
  String get controller => 'يد التحكم';

  @override
  String get gamepadNavigation => 'التنقل بيد التحكم';

  @override
  String get gamepadNavigationDescription =>
      'استخدم يد تحكم متصلة للتنقل بين العناصر واختيارها';

  @override
  String get themeMoonfin => 'كلاسيكي';

  @override
  String get themeMoonfinSubtitle => 'المظهر الافتراضي الأصلي البسيط.';

  @override
  String get themeNeonPulse => 'نبض النيون';

  @override
  String get themeNeonPulseSubtitle =>
      'تصميم Synthwave مع توهج أرجواني ونص سماوي وتباين أقوى للكروم';

  @override
  String get themeGlass => 'زجاجي';

  @override
  String get themeGlassSubtitle =>
      'تصميم زجاجي سائل مع خلفية متدرّجة متحرّكة وأسطح مصنفرة ولون تمييز أزرق بأسلوب Apple';

  @override
  String get theme8BitHero => 'بطل 8 بت';

  @override
  String get theme8BitHeroSubtitle =>
      'تصميم بكسل كلاسيكي بلوحة ألوان جريئة وحدود مربّعة وظلال حادة وخط بكسلي';

  @override
  String get embyConnectSignInSubtitle =>
      'قم بتسجيل الدخول باستخدام حساب Emby Connect الخاص بك';

  @override
  String get emailOrUsername => 'البريد الإلكتروني أو اسم المستخدم';

  @override
  String get selectAServer => 'حدد الخادم';

  @override
  String get tryAgain => 'حاول ثانية';

  @override
  String get noLinkedServers => 'لا توجد خوادم مرتبطة بحساب Connect Emby هذا';

  @override
  String get invalidEmbyConnectCredentials =>
      'Emby بيانات اعتماد الاتصال غير صالحة';

  @override
  String get invalidEmbyConnectLogin =>
      'Emby اسم المستخدم أو كلمة المرور غير صالحة';

  @override
  String get embyConnectExchangeNotSupported =>
      'الخادم لا يدعم Emby تبادل الاتصال';

  @override
  String get embyConnectNetworkError =>
      'حدث خطأ في الشبكة أثناء الاتصال بـ Emby Connect أو بالخادم المحدد';

  @override
  String get loadingLinkedServers => 'جارٍ تحميل الخوادم المرتبطة...';

  @override
  String get connectingToServerEllipsis => 'جارٍ الاتصال بالخادم...';

  @override
  String get noReachableAddress => 'لم يتم توفير عنوان يمكن الوصول إليه';

  @override
  String get invalidServerExchangeResponse =>
      'استجابة غير صالحة من نقطة نهاية تبادل الخادم';

  @override
  String unableToConnectTo(String target) {
    return 'غير قادر على الاتصال بـ $target';
  }

  @override
  String get exitApp => 'هل تريد الخروج من Moon TV؟';

  @override
  String get exitAppConfirmation => 'هل أنت متأكد أنك تريد الخروج؟';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'مخرج';

  @override
  String get gameMenu => 'القائمة';

  @override
  String get gamePaused => 'متوقف مؤقتًا';

  @override
  String get gameSaveState => 'حفظ الحالة';

  @override
  String get games => 'الألعاب';

  @override
  String get gameLoadState => 'تحميل الحالة';

  @override
  String get gameFastForward => 'تقديم سريع';

  @override
  String get gameEmulatorSettings => 'إعدادات المحاكي';

  @override
  String get gameNoCoreOptions =>
      'لا تتوفّر خيارات قابلة للتعديل في هذه النواة.';

  @override
  String get gameHoldToOpenMenu => 'استمر بالضغط لفتح القائمة';

  @override
  String get gamePlaybackUnsupported =>
      'تشغيل الألعاب غير مدعوم على هذا الجهاز بعد.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'لا يمكن تحميل أي صفوف رئيسية';

  @override
  String get noHomeRowsHint => 'حاول تحديث أقسام المنزل النشطة أو تقليلها.';

  @override
  String get retryHomeRows => 'إعادة محاولة صفوف الصفحة الرئيسية';

  @override
  String get guide => 'مرشد';

  @override
  String get recordings => 'التسجيلات';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'جدول';

  @override
  String get noItemsFound => 'لم يتم العثور على أي عناصر';

  @override
  String get home => 'الرئيسية';

  @override
  String get browseAll => 'تصفح الكل';

  @override
  String get genres => 'الأنواع';

  @override
  String get collectionPlaceholder => 'ستظهر عناصر المجموعة هنا';

  @override
  String get browseByLetter => 'تصفح حسب الرسالة';

  @override
  String get alphabeticalBrowsePlaceholder => 'سوف يظهر التصفح الأبجدي هنا';

  @override
  String get suggestions => 'اقتراحات';

  @override
  String get suggestionsPlaceholder => 'سوف تظهر العناصر المقترحة هنا';

  @override
  String get failedToLoadLibraries => 'فشل تحميل المكتبات';

  @override
  String get noLibrariesFound => 'لم يتم العثور على مكتبات';

  @override
  String get library => 'المكتبة';

  @override
  String get displaySettings => 'إعدادات العرض';

  @override
  String get allGenres => 'جميع الأنواع';

  @override
  String get noGenresFound => 'لم يتم العثور على أي أنواع';

  @override
  String failedToLoadFolderError(String error) {
    return 'فشل تحميل المجلد: $error';
  }

  @override
  String get thisFolderIsEmpty => 'هذا المجلد فارغ';

  @override
  String itemCountLabel(int count) {
    return '$count العناصر';
  }

  @override
  String get failedToLoadFavorites => 'فشل في تحميل المفضلة';

  @override
  String get retry => 'أعد المحاولة';

  @override
  String get noFavoritesYet => 'لا يوجد مفضلة بعد';

  @override
  String get favorites => 'المفضلة';

  @override
  String totalCountItems(int count) {
    return '$count العناصر';
  }

  @override
  String get continuing => 'مستمر';

  @override
  String get ended => 'انتهى';

  @override
  String get sortAndFilter => 'فرز وتصفية';

  @override
  String get sortBy => 'فرز حسب';

  @override
  String get display => 'عرض';

  @override
  String get small => 'صغير';

  @override
  String get medium => 'واسطة';

  @override
  String get large => 'كبير';

  @override
  String get scrollDirection => 'اتجاه التمرير';

  @override
  String get scrollDirectionVertical => 'عمودي';

  @override
  String get scrollDirectionHorizontal => 'أفقي';

  @override
  String libraryGenresTitle(String name) {
    return '$name — الأنواع';
  }

  @override
  String get views => 'وجهات النظر';

  @override
  String get albums => 'الألبومات';

  @override
  String get albumArtists => 'فنانين الالبوم';

  @override
  String get artists => 'الفنانون';

  @override
  String get bookmarks => 'الإشارات المرجعية';

  @override
  String get noSavedBookmarks =>
      'لا توجد إشارات مرجعية محفوظة لهذا العنوان حتى الآن.';

  @override
  String get openBook => 'افتح الكتاب';

  @override
  String get chapter => 'الفصل';

  @override
  String get page => 'صفحة';

  @override
  String get bookmark => 'إشارة مرجعية';

  @override
  String get justNow => 'الآن';

  @override
  String minutesAgo(int count) {
    return '$countم مضت';
  }

  @override
  String hoursAgo(int count) {
    return '$count منذ ساعة';
  }

  @override
  String daysAgo(int count) {
    return '${count}d مضت';
  }

  @override
  String get discoverySubjects => 'مواضيع الاكتشاف';

  @override
  String get pickDiscoverySubjects =>
      'اختر خلاصات الموضوع التي سيتم عرضها في Discover.';

  @override
  String get apply => 'تطبيق';

  @override
  String get openLink => 'افتح الرابط';

  @override
  String get scanWithYourPhone => 'مسح مع هاتفك';

  @override
  String get audiobookGenres => 'أنواع الكتب الصوتية';

  @override
  String get pickAudiobookGenres =>
      'اختر الأنواع التي تريد عرضها في Audiobook Discover.';

  @override
  String get discoverAudiobooks => 'اكتشف الكتب الصوتية';

  @override
  String get librivoxDescription => 'عناوين النطاق العام الشهيرة من LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count العناوين';
  }

  @override
  String get scrollLeft => 'قم بالتمرير إلى اليسار';

  @override
  String get scrollRight => 'قم بالتمرير إلى اليمين';

  @override
  String get scrollToTop => 'التمرير إلى الأعلى';

  @override
  String get couldNotLoadGenre => 'تعذر تحميل هذا النوع الآن.';

  @override
  String get continueReading => 'مواصلة القراءة';

  @override
  String get savedHighlights => 'النقاط البارزة المحفوظة';

  @override
  String get continueListening => 'مواصلة الاستماع';

  @override
  String get listen => 'يستمع';

  @override
  String get resume => 'استئناف';

  @override
  String get failedToLoadLibrary => 'فشل تحميل المكتبة';

  @override
  String get popularNow => 'شعبية الآن';

  @override
  String get savedForLater => 'تم الحفظ لوقت لاحق';

  @override
  String get topListens => 'أعلى مرات الاستماع';

  @override
  String get unreadDiscoveries => 'الاكتشافات غير المقروءة';

  @override
  String get pickUpAgain => 'التقط مرة أخرى';

  @override
  String get bookHighlightsDescription =>
      'كتبك مع النقاط البارزة أو المفضلة أو التقدم في القراءة.';

  @override
  String get handPickedFromLibrary => 'منتقاة بعناية من مكتبتك.';

  @override
  String get handPickedFromListeningQueue =>
      'تم اختياره يدويًا من قائمة انتظار الاستماع الخاصة بك.';

  @override
  String get booksWithHighlights =>
      'الكتب ذات النقاط البارزة أو المفضلة أو التقدم في القراءة.';

  @override
  String get jumpBackNarration => 'ارجع مرة أخرى إلى السرد دون البحث عن مكانك.';

  @override
  String get unreadBooksReady =>
      'الكتب غير المقروءة جاهزة لساعة الهدوء التالية.';

  @override
  String get quickAccessFavorites =>
      'الوصول السريع إلى الكتب التي تعود إليها باستمرار.';

  @override
  String get searchAudiobooks => 'بحث في الكتب الصوتية';

  @override
  String get searchYourLibrary => 'ابحث في مكتبتك';

  @override
  String get pickUpStory => 'التقط القصة من حيث توقفت';

  @override
  String get savedPlacesChapters => 'الأماكن المحفوظة والفصول غير المكتملة';

  @override
  String authorsCount(int count) {
    return '$count المؤلفون';
  }

  @override
  String genresCount(int count) {
    return '$count الأنواع';
  }

  @override
  String percentCompleted(int percent) {
    return 'اكتمل $percent%';
  }

  @override
  String get readyWhenYouAre => 'جاهز عندما تكون';

  @override
  String get details => 'تفاصيل';

  @override
  String get listeningRoom => 'غرفة الاستماع';

  @override
  String get bookmarksAndProgress => 'الإشارات المرجعية والتقدم';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count العناوين مرتبة للتصفح بالقراءة أولاً.';
  }

  @override
  String get titles => 'العناوين';

  @override
  String get allTitles => 'جميع العناوين';

  @override
  String get authors => 'المؤلفون';

  @override
  String get browseByAuthor => 'تصفح حسب المؤلف';

  @override
  String get browseByGenre => 'تصفح حسب النوع';

  @override
  String get discover => 'يكتشف';

  @override
  String get trendingTitlesOpenLibrary =>
      'العناوين الشائعة حسب الموضوع من Open Library.';

  @override
  String get noBookmarkedItems => 'لا توجد عناصر مرجعية حتى الآن';

  @override
  String get nothingMatchesSection =>
      'لا يوجد شيء يطابق هذا القسم حتى الآن. جرب علامة تبويب أخرى أو عد بعد انتهاء مزامنة المكتبة.';

  @override
  String noLabelFound(String label) {
    return 'لم يتم العثور على $label';
  }

  @override
  String get folder => 'مجلد';

  @override
  String get filters => 'المرشحات';

  @override
  String get readingStatus => 'حالة القراءة';

  @override
  String get playedStatus => 'حالة اللعب';

  @override
  String get readStatus => 'يقرأ';

  @override
  String get watched => 'تمت مشاهدته';

  @override
  String get unwatched => 'لم تتم مشاهدته';

  @override
  String get seriesStatus => 'حالة السلسلة';

  @override
  String get allLibraries => 'جميع المكتبات';

  @override
  String get books => 'كتب';

  @override
  String get latestBooks => 'أحدث الكتب';

  @override
  String get latestAudiobooks => 'أحدث الكتب الصوتية';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كتاب',
      many: '$count كتابًا',
      few: '$count كتب',
      two: 'كتابان',
      zero: 'لا توجد كتب',
      one: 'كتاب واحد',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'كتاب';

  @override
  String get bookFormatAudiobook => 'كتاب صوتي';

  @override
  String bookPercentRead(int percent) {
    return '$percent% مقروء';
  }

  @override
  String bookTimeLeft(String time) {
    return 'متبقٍ $time';
  }

  @override
  String get bookHeroRead => 'قراءة';

  @override
  String get bookHeroListen => 'استماع';

  @override
  String get author => 'مؤلف';

  @override
  String get unknownAuthor => 'مؤلف غير معروف';

  @override
  String get uncategorized => 'غير مصنف';

  @override
  String get overview => 'ملخص';

  @override
  String get noLibrivoxDescription =>
      'لم يقدم LibriVox وصفًا لهذا العنوان حتى الآن.';

  @override
  String get readers => 'القراء';

  @override
  String get openLinks => 'فتح الروابط';

  @override
  String get librivoxPage => 'LibriVox الصفحة';

  @override
  String get internetArchive => 'أرشيف الإنترنت';

  @override
  String get rssFeed => 'تغذية RSS';

  @override
  String get downloadZip => 'تحميل الرمز البريدي';

  @override
  String sectionCountLabel(int count) {
    return '$count الأقسام';
  }

  @override
  String get noOpenLibraryOverview =>
      'لا تتوفر نظرة عامة من Open Library لهذا العنوان حتى الآن.';

  @override
  String get subjects => 'المواضيع';

  @override
  String get all => 'الجميع';

  @override
  String booksCount(int count) {
    return '$count الكتب';
  }

  @override
  String get couldNotLoadSubject => 'لا يمكن تحميل هذا الموضوع الآن.';

  @override
  String get audiobookDetails => 'تفاصيل الكتاب الصوتي';

  @override
  String authorsCountTitle(int count) {
    return '$count المؤلفون';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كتاب صوتي',
      many: '$count كتابًا صوتيًا',
      few: '$count كتب صوتية',
      two: 'كتابان صوتيان',
      zero: 'لا توجد كتب صوتية',
      one: 'كتاب صوتي واحد',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'قائمة المسار';

  @override
  String get itemListPlaceholder => 'ستظهر قائمة العناصر هنا';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'حذف';

  @override
  String get save => 'حفظ';

  @override
  String get moreLikeThis => 'المزيد مثل هذا';

  @override
  String get castAndCrew => 'الممثلون وطاقم العمل';

  @override
  String get collection => 'مجموعة';

  @override
  String get episodes => 'الحلقات';

  @override
  String get seasons => 'المواسم';

  @override
  String get chapters => 'فصول';

  @override
  String get features => 'سمات';

  @override
  String get movies => 'أفلام';

  @override
  String get musicVideos => 'فيديوهات موسيقية';

  @override
  String get series => 'المسلسلات';

  @override
  String get other => 'آخر';

  @override
  String get discography => 'ديسكغرافيا';

  @override
  String get similarArtists => 'فنانين مشابهين';

  @override
  String get tableOfContents => 'جدول المحتويات';

  @override
  String get tracklist => 'قائمة الأغاني';

  @override
  String discNumber(int number) {
    return 'القرص $number';
  }

  @override
  String get biography => 'سيرة';

  @override
  String get authorDetails => 'تفاصيل المؤلف';

  @override
  String get noOverviewAvailable =>
      'لا توجد نظرة عامة متاحة لهذا العنوان حتى الآن.';

  @override
  String get noBiographyAvailable => 'لا توجد سيرة ذاتية متاحة لهذا المؤلف.';

  @override
  String get noBooksFound => 'لم يتم العثور على كتب لهذا المؤلف.';

  @override
  String get unableToLoadAuthorDetails =>
      'غير قادر على تحميل تفاصيل المؤلف الآن.';

  @override
  String firstPublished(int year) {
    return 'تم النشر لأول مرة $year';
  }

  @override
  String published(int year) {
    return 'تم النشر $year';
  }

  @override
  String get publicationDateUnknown => 'تاريخ النشر غير معروف';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موسم',
      many: '$count موسمًا',
      few: '$count مواسم',
      two: 'موسمان',
      zero: 'لا توجد مواسم',
      one: 'موسم واحد',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'ينتهي عند $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'العناصر';

  @override
  String get extras => 'إضافات';

  @override
  String get behindTheScenes => 'خلف الكواليس';

  @override
  String get deletedScenes => 'مشاهد محذوفة';

  @override
  String get featurettes => 'مقاطع تعريفية';

  @override
  String get interviews => 'مقابلات';

  @override
  String get scenes => 'مشاهد';

  @override
  String get shorts => 'أفلام قصيرة';

  @override
  String timeRemaining(String time) {
    return 'متبقٍ $time';
  }

  @override
  String endsIn(String time) {
    return 'ينتهي خلال $time';
  }

  @override
  String get view => 'منظر';

  @override
  String get resumeReading => 'استئناف القراءة';

  @override
  String get read => 'يقرأ';

  @override
  String resumeFrom(String position) {
    return 'استئناف من $position';
  }

  @override
  String get startOver => 'البدء من جديد';

  @override
  String get restart => 'إعادة تشغيل';

  @override
  String get readOffline => 'قراءة دون اتصال';

  @override
  String get playOffline => 'العب دون اتصال';

  @override
  String get audio => 'صوتي';

  @override
  String get subtitles => 'ترجمات';

  @override
  String get version => 'إصدار';

  @override
  String get cast => 'إرسال';

  @override
  String get castMembers => 'طاقم التمثيل';

  @override
  String get trailer => 'الإعلان التشويقي';

  @override
  String get finished => 'انتهى';

  @override
  String get unread => 'غير مقروءة';

  @override
  String get favorited => 'المفضلة';

  @override
  String get favorite => 'مفضل';

  @override
  String get playlist => 'قائمة التشغيل';

  @override
  String get downloaded => 'تم التنزيل';

  @override
  String get finalizingDownload => 'جار الإنهاء…';

  @override
  String get queuedDownload => 'في الانتظار';

  @override
  String get downloadAll => 'تحميل الكل';

  @override
  String get download => 'تحميل';

  @override
  String get deleteDownloaded => 'حذف تم تنزيله';

  @override
  String get goToSeries => 'اذهب إلى السلسلة';

  @override
  String get editMetadata => 'تحرير البيانات الوصفية';

  @override
  String get less => 'أقل';

  @override
  String get more => 'أكثر';

  @override
  String get deleteItem => 'حذف العنصر';

  @override
  String get deletePlaylist => 'حذف قائمة التشغيل';

  @override
  String get deletePlaylistMessage =>
      'هل تريد حذف قائمة التشغيل هذه من الخادم؟';

  @override
  String get deleteItemMessage => 'هل تريد حذف هذا العنصر من الخادم؟';

  @override
  String get failedToDeletePlaylist => 'فشل حذف قائمة التشغيل';

  @override
  String get failedToDeleteItem => 'فشل حذف العنصر';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'تعذّر حذف العنصر بسبب الخطأ التالي: $error';
  }

  @override
  String get renamePlaylist => 'إعادة تسمية قائمة التشغيل';

  @override
  String get playlistName => 'اسم قائمة التشغيل';

  @override
  String get deleteDownloadedAlbum => 'حذف الألبوم الذي تم تنزيله';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'هل تريد حذف المسارات التي تم تنزيلها لـ \"$title\"؟';
  }

  @override
  String get downloadedTracksDeleted => 'تم حذف المسارات التي تم تنزيلها';

  @override
  String get downloadedTracksDeleteFailed =>
      'لا يمكن حذف بعض المسارات التي تم تنزيلها';

  @override
  String get noTracksLoaded => 'لم يتم تحميل أي مسارات';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'لم يتم تحميل $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'جارٍ التنزيل $title ($count العناصر)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'هل أنت متأكد من أنك تريد حذف \"$name\" من الخادم؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get itemDeleted => 'تم حذف العنصر';

  @override
  String get noPlayableTrailerFound =>
      'لم يتم العثور على مقطع دعائي قابل للتشغيل.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'تنسيق الكتاب غير مدعوم: .$extension';
  }

  @override
  String get audioTrack => 'المسار الصوتي';

  @override
  String get subtitleTrack => 'مسار الترجمة';

  @override
  String get none => 'بدون';

  @override
  String get downloadSubtitlesLabel => 'تحميل ترجمات...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'ابحث باستخدام البرنامج المساعد OpenSubtitles';

  @override
  String get downloadSubtitles => 'تحميل ترجمات';

  @override
  String get searchingSubtitles => 'جارٍ البحث عن الترجمة…';

  @override
  String get downloadingSubtitle => 'يتم تحميل الترجمة…';

  @override
  String get selectedSubtitleInvalid => 'العنوان الفرعي المحدد غير صالح.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'تم تنزيل الترجمة واختيارها: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'تم تنزيل الترجمة. قد يستغرق الأمر بعض الوقت للظهور بينما يقوم Jellyfin بتحديث العنصر.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'لم يتم العثور على ترجمات بعيدة لـ $language.';
  }

  @override
  String get selectVersion => 'حدد الإصدار';

  @override
  String versionNumber(int number) {
    return 'الإصدار $number';
  }

  @override
  String get downloadAllQuality => 'تنزيل الكل - الجودة';

  @override
  String get downloadQuality => 'تحميل الجودة';

  @override
  String get originalFileNoReencoding => 'الملف الأصلي، لا إعادة الترميز';

  @override
  String get originalFilesNoReencoding => 'الملفات الأصلية، لا إعادة الترميز';

  @override
  String get noEpisodesLoaded => 'لم يتم تحميل أي حلقات';

  @override
  String downloadingItem(String name, String quality) {
    return 'جارٍ التنزيل $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'حذف الملفات التي تم تنزيلها';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'هل تريد حذف الملفات المحلية لـ $typeLabel؟\n\nسيؤدي هذا إلى تحرير مساحة التخزين. يمكنك إعادة التحميل لاحقا.';
  }

  @override
  String get downloadedFilesDeleted => 'تم حذف الملفات التي تم تنزيلها';

  @override
  String get failedToDeleteFiles => 'فشل في حذف الملفات';

  @override
  String get deleteFiles => 'حذف الملفات';

  @override
  String get director => 'مخرج';

  @override
  String get starring => 'بطولة';

  @override
  String get directors => 'المخرجون';

  @override
  String get writer => 'الكاتب';

  @override
  String get writers => 'الكتّاب';

  @override
  String get studio => 'استوديو';

  @override
  String studioMoreCount(int count) {
    return '+$count المزيد';
  }

  @override
  String totalEpisodes(int count) {
    return '$count الحلقات';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'الحلقة $number';
  }

  @override
  String chapterNumber(int number) {
    return 'الفصل $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مسار',
      many: '$count مسارًا',
      few: '$count مسارات',
      two: 'مساران',
      zero: 'لا توجد مسارات',
      one: 'مسار واحد',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فصل',
      many: '$count فصلًا',
      few: '$count فصول',
      two: 'فصلان',
      zero: 'لا توجد فصول',
      one: 'فصل واحد',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'ولد $date';
  }

  @override
  String died(String date) {
    return 'مات $date';
  }

  @override
  String age(int age) {
    return 'العمر $age';
  }

  @override
  String get showLess => 'عرض أقل';

  @override
  String get readMore => 'اقرأ المزيد';

  @override
  String get shuffle => 'تشغيل عشوائي';

  @override
  String get shuffleAll => 'الكل عشوائي';

  @override
  String get shuffleAllMusic => 'تشغيل كل الموسيقى عشوائيًا';

  @override
  String get carSignInPrompt => 'سجّل الدخول إلى Moon TV من هاتفك';

  @override
  String get carServerUnreachable => 'تعذّر الوصول إلى الخادم';

  @override
  String downloadsCount(int count) {
    return '$count التنزيلات';
  }

  @override
  String get perfectMatch => 'مباراة مثالية';

  @override
  String get aiTranslated => 'مترجمة بالذكاء الإصطناعي';

  @override
  String get machineTranslated => 'Machine Translated';

  @override
  String get hearingImpaired => 'لضعاف السمع';

  @override
  String framerateFps(String rate) {
    return '$rate إطار/ثانية';
  }

  @override
  String channelsCount(int count) {
    return '$count قناة';
  }

  @override
  String get mono => 'أحادي';

  @override
  String get stereo => 'ستيريو';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'تتطلب الترجمة عن بعد $action إذن إدارة الترجمة Jellyfin لهذا المستخدم.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'تعذّر $action الترجمة: لم يتم العثور على هذا العنوان.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'فشل الترجمة عن بعد $action: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'تعذّر $action الترجمة الآن. حاول مرة أخرى بعد قليل.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'فشل $action في الترجمة عن بعد.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'جميع الحلقات التي تم تنزيلها لـ \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'جميع الحلقات التي تم تنزيلها في هذا الموسم';

  @override
  String get stillWatching => 'هل ما زلت تشاهد؟';

  @override
  String get unableToLoadTrailerStream => 'تعذر تحميل بث المقطع الدعائي.';

  @override
  String get trailerTimedOut => 'انتهت مهلة المقطورة أثناء التحميل.';

  @override
  String get playbackFailedForTrailer => 'فشل التشغيل لهذا المقطع الدعائي.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'الإرسال غير متاح أثناء التشغيل دون الاتصال بالإنترنت.';

  @override
  String castActionFailed(String label, String error) {
    return '$label فشل الإجراء: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'فشل تعيين حجم الإرسال: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label عناصر التحكم';
  }

  @override
  String get deviceVolume => 'حجم الجهاز';

  @override
  String get unavailable => 'غير متاح';

  @override
  String get syncPosition => 'موقف المزامنة';

  @override
  String stopCast(String label) {
    return 'توقف $label';
  }

  @override
  String get queueIsEmpty => 'قائمة الانتظار فارغة';

  @override
  String trackNumber(int number) {
    return 'تتبع $number';
  }

  @override
  String get remotePlayback => 'التشغيل عن بعد';

  @override
  String get castingToGoogleCast => 'الإرسال إلى Google Cast';

  @override
  String get castingViaAirPlay => 'الإرسال عبر AirPlay';

  @override
  String get castingViaDlna => 'الإرسال عبر DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds ثانية';
  }

  @override
  String get longPressToUnlock => 'اضغط لفترة طويلة لفتح';

  @override
  String get off => 'إيقاف';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'آلي';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps ميجابت في الثانية';
  }

  @override
  String get bitrateOverride => 'تجاوز معدل البت';

  @override
  String get audioDelay => 'تأخير الصوت';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'تأخير الترجمة';

  @override
  String get reset => 'إعادة تعيين';

  @override
  String get playbackInformation => 'معلومات التشغيل';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'التشغيل';

  @override
  String get playMethod => 'طريقة اللعب';

  @override
  String get directPlay => 'اللعب المباشر';

  @override
  String get transcoding => 'تحويل الشفرة';

  @override
  String get transcodeReasons => 'أسباب التحويل';

  @override
  String get player => 'المشغّل';

  @override
  String get container => 'حاوية';

  @override
  String get bitrate => 'معدل البت';

  @override
  String get video => 'فيديو';

  @override
  String get resolution => 'دقة';

  @override
  String get hdr => 'تقرير التنمية البشرية';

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
  String get codec => 'الترميز';

  @override
  String get videoBitrate => 'معدل البت للفيديو';

  @override
  String get track => 'المسار';

  @override
  String get channels => 'القنوات';

  @override
  String get audioBitrate => 'معدل البت الصوتي';

  @override
  String get sampleRate => 'معدل العينة';

  @override
  String get format => 'شكل';

  @override
  String get type => 'يكتب';

  @override
  String get external => 'خارجي';

  @override
  String get embedded => 'مغروس';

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
    return '$protocol خطأ في الجلسة';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'فشل تحميل تفاصيل الكتاب: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'لا يتوفر عرض EPUB داخل التطبيق على هذا النظام الأساسي حتى الآن.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'لا يمكن عرض هذا التنسيق (.$extension) داخل التطبيق حتى الآن.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'عرض المستندات المضمنة غير متاح على هذا النظام الأساسي.';

  @override
  String get couldNotOpenExternalViewer => 'لا يمكن فتح العارض الخارجي.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'فشل فتح القارئ داخل التطبيق: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'تم حفظ الإشارة المرجعية بالفعل في $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'تمت إضافة الإشارة المرجعية: $label';
  }

  @override
  String get noBookmarksYet =>
      'لا توجد إشارات مرجعية حتى الآن.\nاضغط على أيقونة الإشارة المرجعية أثناء القراءة لحفظ موقعك.';

  @override
  String get noTableOfContentsAvailable => 'لا يوجد جدول محتويات متاح';

  @override
  String pageLabel(int number) {
    return 'الصفحة $number';
  }

  @override
  String get position => 'موضع';

  @override
  String get bookReader => 'قارئ الكتاب';

  @override
  String formatExtension(String extension) {
    return 'التنسيق: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% قراءة';
  }

  @override
  String get updating => 'جارٍ التحديث...';

  @override
  String get markUnread => 'وضع علامة غير مقروءة';

  @override
  String get markAsRead => 'وضع علامة كمقروءة';

  @override
  String get reloadReader => 'إعادة تحميل القارئ';

  @override
  String get noPagesFound => 'لم يتم العثور على صفحات.';

  @override
  String get failedToDecodePageImage => 'فشل في فك ترميز صورة الصفحة.';

  @override
  String resetZoom(String zoom) {
    return 'إعادة ضبط التكبير/التصغير (${zoom}x)';
  }

  @override
  String get singlePage => 'صفحة واحدة';

  @override
  String get twoPageSpread => 'انتشار على صفحتين';

  @override
  String get addBookmark => 'إضافة إشارة مرجعية';

  @override
  String get bookmarksEllipsis => 'الإشارات المرجعية...';

  @override
  String get markedAsRead => 'تم وضع علامة كمقروءة';

  @override
  String get markedAsUnread => 'تم وضع علامة \"غير مقروءة\".';

  @override
  String failedToUpdateReadState(String error) {
    return 'فشل تحديث حالة القراءة: $error';
  }

  @override
  String get themeSystem => 'الموضوع: النظام';

  @override
  String get themeLight => 'الموضوع: نور';

  @override
  String get themeDark => 'الموضوع: الظلام';

  @override
  String get themeSepia => 'الموضوع: بني داكن';

  @override
  String get invertColorsFixedLayout => 'عكس الألوان (تخطيط ثابت)';

  @override
  String get invertColorsPdf => 'عكس الألوان (PDF)';

  @override
  String get preparingInAppReader => 'جارٍ إعداد القارئ داخل التطبيق...';

  @override
  String get pdfDataNotAvailable => 'بيانات PDF غير متوفرة.';

  @override
  String get readerFallbackModeActive => 'الوضع الاحتياطي للقارئ نشط';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'لا يمكن لهذا النظام الأساسي استضافة محرك المستندات المضمن لملفات $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'استخدم Reload Reader بعد التبديل إلى نظام أساسي مدعوم (Android وiOS وmacOS).';

  @override
  String get openExternally => 'فتح خارجيا';

  @override
  String get noEpubChaptersFound => 'لم يتم العثور على فصول EPUB.';

  @override
  String get readerNotReady => 'القارئ غير جاهز.';

  @override
  String get seriesRecordings => 'تسجيلات المسلسلات';

  @override
  String get now => 'الآن';

  @override
  String get sports => 'الرياضة';

  @override
  String get news => 'أخبار';

  @override
  String get kids => 'أطفال';

  @override
  String get premiere => 'العرض الأول';

  @override
  String get guideTimeline => 'دليل الجدول الزمني';

  @override
  String failedToLoadGuide(String error) {
    return 'فشل تحميل الدليل: $error';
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
  String get noChannelsFound => 'لم يتم العثور على قنوات';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'يعيش';

  @override
  String guideNextProgram(String time, String title) {
    return 'التالي: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'متبقٍ $minutes د';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'متبقٍ $hours س';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'متبقٍ $hours س $minutes د';
  }

  @override
  String get movie => 'فيلم';

  @override
  String get removedFromFavoriteChannels => 'تمت إزالته من القنوات المفضلة';

  @override
  String get addedToFavoriteChannels => 'تمت إضافته إلى القنوات المفضلة';

  @override
  String get failedToUpdateFavoriteChannel => 'فشل في تحديث القناة المفضلة';

  @override
  String get unfavoriteChannel => 'قناة غير مفضلة';

  @override
  String get favoriteChannel => 'القناة المفضلة';

  @override
  String get record => 'تسجيل';

  @override
  String get cancelRecordingAction => 'إلغاء التسجيل';

  @override
  String get programSetToRecord => 'تم ضبط البرنامج للتسجيل';

  @override
  String get recordingCancelled => 'تم إلغاء التسجيل';

  @override
  String get unableToCreateRecording => 'غير قادر على إنشاء التسجيل';

  @override
  String get recordSeries => 'إقتراحات Moonfin';

  @override
  String get seriesSetToRecord => 'Series set to record';

  @override
  String get seriesRecordingCancelled => 'Series recording canceled';

  @override
  String get unableToCreateSeriesRecording =>
      'Unable to create series recording';

  @override
  String get watch => 'مشاهدة';

  @override
  String get close => 'إغلاق';

  @override
  String failedToPlayChannel(String name) {
    return 'فشل تشغيل $name';
  }

  @override
  String get failedToLoadRecordings => 'فشل في تحميل التسجيلات';

  @override
  String get scheduledInNext24Hours => 'المقرر في ال 24 ساعة القادمة';

  @override
  String get recentRecordings => 'التسجيلات الأخيرة';

  @override
  String get tvSeries => 'مسلسل تلفزيوني';

  @override
  String get failedToLoadSchedule => 'فشل تحميل الجدول الزمني';

  @override
  String get noScheduledRecordings => 'لا توجد تسجيلات مجدولة';

  @override
  String get cancelRecording => 'هل تريد إلغاء التسجيل؟';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'هل تريد إلغاء التسجيل المجدول لـ \"$name\"؟';
  }

  @override
  String get no => 'لا';

  @override
  String get yesCancel => 'نعم، إلغاء';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'فشل في إلغاء التسجيل';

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
  String get failedToLoadSeriesRecordings => 'فشل تحميل التسجيلات المتسلسلة';

  @override
  String get noSeriesRecordings => 'لا يوجد تسجيلات للمسلسل';

  @override
  String get cancelSeriesRecording => 'إلغاء تسجيل السلسلة';

  @override
  String get cancelSeriesRecordingQuestion => 'هل تريد إلغاء تسجيل المسلسل؟';

  @override
  String stopRecordingName(String name) {
    return 'هل تريد إيقاف التسجيل \"$name\"؟';
  }

  @override
  String get failedToCancelSeriesRecording => 'فشل في إلغاء تسجيل المسلسل';

  @override
  String get searchThisLibrary => 'ابحث في هذه المكتبة...';

  @override
  String get searchEllipsis => 'يبحث...';

  @override
  String noResultsForQuery(String query) {
    return 'لا توجد نتائج لـ \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'فشل البحث: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'نوع حساب «يكتشف»';

  @override
  String get jellyfinAccount => 'حساب الخادم';

  @override
  String get localAccount => 'محلي';

  @override
  String get savedMedia => 'الوسائط المحفوظة';

  @override
  String get tvShows => 'البرامج التلفزيونية';

  @override
  String get music => 'موسيقى';

  @override
  String get musicAlbums => 'ألبومات الموسيقى';

  @override
  String get noMediaInFilter => 'لا توجد وسائط في هذا الفلتر';

  @override
  String get noDownloadedMediaYet => 'لا توجد وسائط تم تنزيلها حتى الآن';

  @override
  String get browseLibrary => 'تصفح المكتبة';

  @override
  String get deleteDownload => 'حذف التنزيل';

  @override
  String removeItemAndFiles(String name) {
    return 'هل تريد إزالة \"$name\" وملفاته؟';
  }

  @override
  String tracksCount(int count) {
    return '$count المسارات';
  }

  @override
  String get album => 'الألبوم';

  @override
  String get playAlbum => 'تشغيل الألبوم';

  @override
  String failedToLoadAlbum(String error) {
    return 'فشل تحميل الألبوم: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'لم يتم العثور على مسارات تم تنزيلها لـ $name.';
  }

  @override
  String get season => 'موسم';

  @override
  String get errorLoadingEpisodes => 'حدث خطأ أثناء تحميل الحلقات';

  @override
  String get noDownloadedEpisodes => 'لا توجد حلقات تم تنزيلها';

  @override
  String get deleteEpisode => 'حذف الحلقة';

  @override
  String removeName(String name) {
    return 'هل تريد إزالة \"$name\"؟';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'م$season ح$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'الحلقة $number';
  }

  @override
  String get seriesNotFound => 'لم يتم العثور على السلسلة';

  @override
  String get errorLoadingSeries => 'حدث خطأ أثناء تحميل السلسلة';

  @override
  String get downloadedEpisodes => 'الحلقات التي تم تنزيلها';

  @override
  String seasonNumber(int number) {
    return 'الموسم $number';
  }

  @override
  String seasonChip(int number) {
    return 'م$number';
  }

  @override
  String get specials => 'العروض الخاصة';

  @override
  String get deleteSeason => 'حذف الموسم';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'هل تريد حذف جميع الحلقات التي تم تنزيلها في $season؟';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حلقة',
      many: '$count حلقة',
      few: '$count حلقات',
      two: 'حلقتان',
      zero: 'لا توجد حلقات',
      one: 'حلقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'إدارة التخزين';

  @override
  String get storageBreakdown => 'انهيار التخزين';

  @override
  String get downloadedItems => 'العناصر التي تم تنزيلها';

  @override
  String get deleteAllDownloads => 'حذف كافة التنزيلات';

  @override
  String get deleteAllDownloadsWarning =>
      'سيؤدي هذا إلى إزالة جميع ملفات الوسائط التي تم تنزيلها ولا يمكن التراجع عنها.';

  @override
  String get deleteAll => 'حذف الكل';

  @override
  String get deleteSelected => 'حذف المحدد';

  @override
  String deleteSelectedCount(int count) {
    return 'هل تريد حذف $count العناصر التي تم تنزيلها؟';
  }

  @override
  String get musicAndAudiobooks => 'الموسيقى والكتب الصوتية';

  @override
  String get images => 'الصور';

  @override
  String get database => 'قاعدة البيانات';

  @override
  String ofStorageLimit(String limit) {
    return 'من $limit الحد';
  }

  @override
  String get settings => 'إعدادات';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'المصادقة';

  @override
  String get autoLoginServerManagement =>
      'تسجيل الدخول التلقائي، وإدارة الخادم';

  @override
  String get pinCode => 'رمز التعريف الشخصي';

  @override
  String get setUpPinCodeProtection => 'قم بإعداد حماية رمز PIN';

  @override
  String get parentalControls => 'الضوابط الأبوية';

  @override
  String get contentRatingRestrictions => 'قيود تصنيف المحتوى';

  @override
  String get bitRateResolutionBehavior => 'معدل البت، القرار، السلوك';

  @override
  String get languageSizeAppearance => 'اللغة والحجم والمظهر';

  @override
  String get qualityStorage => 'الجودة والتخزين';

  @override
  String get serverSyncAndPluginStatus =>
      'مزامنة الخادم وحالة البرنامج المساعد';

  @override
  String get mediaRequestIntegration => 'تكامل طلب الوسائط';

  @override
  String get switchServer => 'تبديل الخادم';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get versionLicenses => 'الإصدار والتراخيص';

  @override
  String get account => 'حساب';

  @override
  String get signInAndSecurity => 'تسجيل الدخول والأمن';

  @override
  String get administration => 'إدارة';

  @override
  String get serverSettingsUsersLibraries =>
      'إعدادات الخادم والمستخدمين والمكتبات';

  @override
  String get customization => 'التخصيص';

  @override
  String get themeAndLayout => 'الموضوع والتخطيط';

  @override
  String get videoAndSubtitles => 'الفيديو والعناوين الفرعية';

  @override
  String get integrations => 'التكامل';

  @override
  String get pluginAndRequests => 'البرنامج المساعد والطلبات';

  @override
  String get customizeAccountPlaybackInterface =>
      'تخصيص الحساب والتشغيل وسلوك الواجهة';

  @override
  String optionsCount(int count) {
    return '$count الخيارات';
  }

  @override
  String get themeAndAppearance => 'الموضوع والمظهر';

  @override
  String get focusBorderColor => 'التركيز على لون الحدود';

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
  String get watchedIndicators => 'المؤشرات المشاهدة';

  @override
  String get always => 'دائماً';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'إخفاء غير مراقب';

  @override
  String get episodesOnly => 'الحلقات فقط';

  @override
  String get never => 'أبداً';

  @override
  String get focusExpansionAnimation => 'التركيز على توسيع الرسوم المتحركة';

  @override
  String get desktopUiScale => 'مقياس واجهة المستخدم لسطح المكتب';

  @override
  String get scaleFocusedCards =>
      'قم بتوسيع نطاق البطاقات والبلاطات المركزة أو التي تم تمريرها';

  @override
  String get backgroundBackdrops => 'الخلفيات الخلفية';

  @override
  String get showBackdropImages => 'إظهار الصور الخلفية خلف المحتوى';

  @override
  String get seriesThumbnails => 'الصور المصغرة للسلسلة';

  @override
  String get seriesThumbnailsDescription =>
      'الحلقات فقط: استخدم الأعمال الفنية المتسلسلة التي تتطابق مع كل نوع صورة صف';

  @override
  String get homeRowInfoOverlay => 'تراكب معلومات الصف الرئيسي';

  @override
  String get showTitleMetadataOnHomeRows =>
      'إظهار العنوان والبيانات الوصفية عند تصفح صفوف الصفحة الرئيسية';

  @override
  String get clockDisplay => 'عرض الساعة';

  @override
  String get inMenus => 'في القوائم';

  @override
  String get inVideo => 'في الفيديو';

  @override
  String get seasonalEffects => 'التأثيرات الموسمية';

  @override
  String get seasonalEffectsDescription =>
      'المؤثرات البصرية والديكورات الموسمية';

  @override
  String get snow => 'ثلج';

  @override
  String get fireworks => 'ألعاب نارية';

  @override
  String get confetti => 'حلويات';

  @override
  String get fallingLeaves => 'الأوراق المتساقطة';

  @override
  String get themeMusic => 'موضوع الموسيقى';

  @override
  String get playThemeMusicOnDetailPages =>
      'قم بتشغيل موسيقى الموضوع على صفحات التفاصيل';

  @override
  String get themeMusicVolume => 'حجم الموسيقى موضوع';

  @override
  String get themeMusicSettingsSubtitle =>
      'صفحات التفاصيل وصفوف الرئيسية ومستوى الصوت';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'موضوع الموسيقى على الصفوف الرئيسية';

  @override
  String get playWhenBrowsingHomeScreen => 'العب عند تصفح الشاشة الرئيسية';

  @override
  String get loopThemeMusic => 'تكرار الموسيقى التعريفية';

  @override
  String get loopThemeMusicSubtitle => 'تكرار المسار بدلًا من تشغيله مرة واحدة';

  @override
  String get detailsBackgroundBlur => 'تفاصيل طمس الخلفية';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'طمس خلفية التصفح';

  @override
  String get maxStreamingBitrate => 'الحد الأقصى لمعدل البت المتدفق';

  @override
  String get maxResolution => 'ماكس القرار';

  @override
  String get playerZoomMode => 'وضع تكبير المشغل';

  @override
  String get settingsScrollWheelAction => 'عجلة تمرير الماوس';

  @override
  String get settingsScrollWheelActionDescription =>
      'اختر ما تفعله عجلة الماوس عند التمرير فوق الفيديو أثناء التشغيل.';

  @override
  String get scrollWheelActionOff => 'إيقاف';

  @override
  String get scrollWheelActionSeek => 'التنقل (تقديم / إرجاع)';

  @override
  String get scrollWheelActionVolume => 'مستوى الصوت';

  @override
  String get playerTooltipVolume => 'مستوى الصوت';

  @override
  String get fit => 'ملائم';

  @override
  String get autoCrop => 'الاقتصاص التلقائي';

  @override
  String get stretch => 'تمتد';

  @override
  String get refreshRateSwitching => 'تبديل معدل التحديث';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'مقياس على شاشة التلفزيون';

  @override
  String get scaleOnDevice => 'مقياس على الجهاز';

  @override
  String get trickPlay => 'اللعب بالخدعة';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'إظهار الصور المصغرة للمعاينة عند البحث';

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
  String get showDescriptionOnPause => 'إظهار الوصف عند الإيقاف المؤقت';

  @override
  String get dimVideoShowOverview =>
      'تعتيم الفيديو وإظهار نص النظرة العامة أثناء الإيقاف المؤقت';

  @override
  String get osdLockButton => 'زر قفل OSD';

  @override
  String get osdLockButtonDescription =>
      'إظهار زر القفل الذي يمنع الإدخال باللمس حتى يتم الضغط عليه لفترة طويلة';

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
  String get audioBehavior => 'السلوك الصوتي';

  @override
  String get directStream => 'تيار مباشر';

  @override
  String get downmixToStereo => 'دوونميكس إلى ستيريو';

  @override
  String get defaultAudioLanguage => 'لغة الصوت الافتراضية';

  @override
  String get fallbackAudioLanguage => 'لغة الصوت الاحتياطية';

  @override
  String get preferDefaultAudioTrack => 'تفضيل مسار الصوت الافتراضي';

  @override
  String get preferDefaultAudioTrackDescription =>
      'تفضيل مسار الصوت الأصلي على الدبلجة المحلية.';

  @override
  String get preferAudioDescription => 'تفضيل مسارات الوصف الصوتي';

  @override
  String get preferAudioDescriptionDescription =>
      'تفضيل مسارات الوصف الصوتي على المسارات العادية.';

  @override
  String get transcodingAudio => 'إعادة ترميز (الصوت)';

  @override
  String get directStreamRemux => 'بث مباشر (إعادة تغليف)';

  @override
  String get transcodingBitrateOrResolution =>
      'إعادة ترميز (معدل البت أو الدقة)';

  @override
  String get transcodingVideoAndAudio => 'إعادة ترميز (الفيديو والصوت)';

  @override
  String get transcodingVideo => 'إعادة ترميز (الفيديو)';

  @override
  String get autoServerDefault => 'تلقائي (الخادم الافتراضي)';

  @override
  String get english => 'إنجليزي';

  @override
  String get spanish => 'الأسبانية';

  @override
  String get french => 'فرنسي';

  @override
  String get german => 'الألمانية';

  @override
  String get italian => 'ايطالي';

  @override
  String get portuguese => 'البرتغالية';

  @override
  String get japanese => 'اليابانية';

  @override
  String get korean => 'كوري';

  @override
  String get chinese => 'الصينية';

  @override
  String get russian => 'الروسية';

  @override
  String get arabic => 'عربي';

  @override
  String get hindi => 'الهندية';

  @override
  String get dutch => 'هولندي';

  @override
  String get swedish => 'السويدية';

  @override
  String get norwegian => 'النرويجية';

  @override
  String get danish => 'دانماركي';

  @override
  String get finnish => 'الفنلندية';

  @override
  String get polish => 'بولندي';

  @override
  String get ac3Passthrough => 'عبور AC3';

  @override
  String get dtsPassthrough => 'عبور DTS';

  @override
  String get trueHdSupport => 'دعم TrueHD';

  @override
  String get enableDtsPassthrough =>
      'صوت Bitstream DTS إلى AVR فقط؛ يتطلب دعم جهاز الاستقبال ومسار مصدر DTS';

  @override
  String get settingsAudioFallbackCodec => 'ترميز الصوت الاحتياطي';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'حدّد التنسيق الهدف لإعادة ترميز الصوت متعدد القنوات عندما يتعذّر تشغيل تدفق المصدر مباشرةً أو تمريره.';

  @override
  String get settingsAudioFallbackCodecAuto => 'اكتشاف تلقائي\n(موصى به)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(افتراضي)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(ستيريو فقط)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(فعّال)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(بلا فقدان)';

  @override
  String get settingsMaxAudioChannels => 'الحد الأقصى لقنوات الصوت';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'اضبط الحد الأقصى لقنوات نظامك الصوتي. يتم دمج أي صوت بعدد قنوات أكبر أو تحويله ليتلاءم معه.';

  @override
  String get settingsMaxAudioChannelsAuto => 'اكتشاف تلقائي\n(افتراضي العتاد)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 أحادي';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 ستيريو';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 محيطي';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 رباعي';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 محيطي';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 محيطي';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 محيطي';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 محيطي';

  @override
  String get settingsAudioPassthroughAdvanced => 'العبور (متقدم)';

  @override
  String get settingsAudioCodecPassthrough => 'عبور الترميز';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'قم بتمكين التنسيقات التي يدعمها حوض AVR أو HDMI فقط.';

  @override
  String get settingsAudioEac3Passthrough => 'عبور EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS الأساسية العبور';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA العبور';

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
  String get settingsAudioTrueHdPassthrough => 'عبور TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'تم الكشف عن القدرات الصوتية';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'لا تتوفر لقطة لقدرة وقت التشغيل حتى الآن.';

  @override
  String get settingsAudioRouteLabel => 'طريق';

  @override
  String get settingsAudioDecodeLabel => 'فك التشفير';

  @override
  String get settingsAudioPassthroughLabel => 'العبور';

  @override
  String get settingsAudioHdRoute => 'مسار الصوت عالي الدقة';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'بلوتوث';

  @override
  String get settingsAudioRouteSpeaker => 'المتحدث';

  @override
  String get settingsAudioRouteHeadphones => 'سماعات الرأس';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count قناة PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'التشخيص';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'مستوى الفيديو';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'نطاق الفيديو';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'برنامج ترميز الترجمة';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'برامج ترميز الصوت المسموح بها';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'برنامج ترميز الصوت HLS MPEG-TS';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'برنامج ترميز الصوت HLS fMP4';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'عبور الصوت spdif';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute => 'مسار الصوت النشط';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'توجيه دعم الصوت عالي الدقة';

  @override
  String get nightMode => 'الوضع الليلي';

  @override
  String get compressDynamicRange => 'ضغط النطاق الديناميكي';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'متقدم mpv';

  @override
  String get enableCustomMpvConf => 'تمكين mpv.conf المخصص';

  @override
  String get applyMpvConfBeforePlayback =>
      'قم بتطبيق mpv.conf المحدد من قبل المستخدم قبل بدء التشغيل';

  @override
  String get unsafeAdvancedMpvOptions => 'خيارات mpv المتقدمة غير الآمنة';

  @override
  String get unsafeMpvOptionsDescription =>
      'السماح بمجموعة أكبر من خيارات mpv. قد يعطل سلوك التشغيل.';

  @override
  String get hardwareDecoding => 'فك تشفير الأجهزة';

  @override
  String get hardwareDecodingSubtitle =>
      'قد يؤدي إلى تحسين الأداء ولكنه قد يسبب مشكلات في التشغيل على بعض الأجهزة.';

  @override
  String get nextUpAndQueuing => 'التالي للأعلى والانتظار';

  @override
  String get nextUpDisplay => 'العرض التالي';

  @override
  String get extended => 'ممتد';

  @override
  String get minimal => 'الحد الأدنى';

  @override
  String get nextUpTimeout => 'المهلة التالية';

  @override
  String secondsValue(int value) {
    return '$value ث';
  }

  @override
  String get mediaQueuing => 'قائمة انتظار الوسائط';

  @override
  String get autoQueueNextEpisodes =>
      'قائمة الانتظار التلقائية للحلقات القادمة';

  @override
  String get stillWatchingPrompt => 'لا تزال تشاهد موجه';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'بعد $episodes الحلقات / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'استئناف وتخطي';

  @override
  String get resumeRewind => 'استئناف الترجيع';

  @override
  String get unpauseRewind => 'إلغاء الإيقاف المؤقت للترجيع';

  @override
  String get fiveSeconds => '5 ثواني';

  @override
  String get tenSeconds => '10 ثواني';

  @override
  String get fifteenSeconds => '15 ثانية';

  @override
  String get thirtySeconds => '30 ثانية';

  @override
  String get skipBackLength => 'تخطي طول الظهر';

  @override
  String get skipForwardLength => 'تخطي الطول للأمام';

  @override
  String get customMpvConfPath => 'مسار mpv.conf مخصص';

  @override
  String get notSetMpvConf =>
      'لم يتم ضبطه. Moon TV سيحاول mpv.conf الافتراضي في مجلدات التطبيق/البيانات.';

  @override
  String get selectMpvConf => 'حدد mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'تنطبق إعدادات النمط (الحجم واللون والإزاحة) على الترجمات النصية (SRT، VTT، TTML). تستخدم ترجمات ASS/SSA التصميم المضمن الخاص بها ما لم يتم إيقاف تشغيل \"ASS/SSA Direct Play\". لا يمكن إعادة تصميم الترجمة النقطية (PGS، DVB، VobSub).';

  @override
  String get defaultSubtitleLanguage => 'لغة الترجمة الافتراضية';

  @override
  String get defaultToNoSubtitles => 'الافتراضي إلى لا ترجمات';

  @override
  String get turnOffSubtitlesByDefault =>
      'قم بإيقاف تشغيل الترجمة بشكل افتراضي';

  @override
  String get subtitleSize => 'حجم الترجمة';

  @override
  String get textFillColor => 'لون تعبئة النص';

  @override
  String get backgroundColor => 'لون الخلفية';

  @override
  String get textStrokeColor => 'لون ضربة النص';

  @override
  String get subtitleCustomization => 'تخصيص الترجمة';

  @override
  String get subtitleCustomizationDescription => 'تخصيص مظهر الترجمة';

  @override
  String get subtitleMode => 'وضع الترجمة';

  @override
  String get subtitleModeFlagged => 'المُعلَّمة';

  @override
  String get subtitleModeAlways => 'دائمًا';

  @override
  String get subtitleModeForeign => 'الأجنبية';

  @override
  String get subtitleModeForced => 'المفروضة';

  @override
  String get subtitleModeFlaggedDescription =>
      'يشغّل المسارات المُعلَّمة داخليًا في بيانات ملف الوسائط على أنها \"افتراضية\" أو \"مفروضة\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'يحمّل الترجمات ويعرضها تلقائيًا في كل مرة يبدأ فيها الفيديو.';

  @override
  String get subtitleModeForeignDescription =>
      'يفعّل الترجمات تلقائيًا إذا كان مسار الصوت الافتراضي بلغة أجنبية.';

  @override
  String get subtitleModeForcedDescription =>
      'يحمّل الترجمات المُعلَّمة صراحةً بعلامة \"مفروضة\" فقط.';

  @override
  String get subtitleModeNoneDescription =>
      'يعطّل التحميل التلقائي للترجمات تمامًا.';

  @override
  String get fallbackSubtitleLanguage => 'لغة الترجمة الاحتياطية';

  @override
  String get subtitleStream => 'مسار الترجمة';

  @override
  String get subtitlePreviewText => 'يقفز الثعلب البني السريع فوق الكلب الكسول';

  @override
  String get verticalOffset => 'إزاحة عمودية';

  @override
  String get pgsDirectPlay => 'اللعب المباشر PGS';

  @override
  String get directPlayPgsSubtitles => 'تشغيل مباشر ترجمات PGS';

  @override
  String get assSsaDirectPlay => 'ASS/SSA اللعب المباشر';

  @override
  String get directPlayAssSsaSubtitles => 'التشغيل المباشر لترجمات ASS/SSA';

  @override
  String get white => 'أبيض';

  @override
  String get black => 'أسود';

  @override
  String get yellow => 'أصفر';

  @override
  String get green => 'أخضر';

  @override
  String get cyan => 'سماوي';

  @override
  String get red => 'أحمر';

  @override
  String get transparent => 'شفاف';

  @override
  String get semiTransparentBlack => 'أسود شبه شفاف';

  @override
  String get global => 'عالمي';

  @override
  String get desktop => 'سطح المكتب';

  @override
  String get mobile => 'متحرك';

  @override
  String get tv => 'تلفزيون';

  @override
  String loadedProfileSettings(String profile) {
    return 'تم تحميل $profile إعدادات الملف الشخصي.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'فشل تحميل $profile إعدادات الملف الشخصي.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'تمت مزامنة الإعدادات المحلية مع ملف تعريف $profile.';
  }

  @override
  String get customizationProfile => 'ملف التخصيص';

  @override
  String get customizationProfileDescription =>
      'اختر ملف التعريف لتحميله وتحريره ومزامنته. ينطبق العمومي في كل مكان ما لم يتجاوزه ملف تعريف الجهاز. تشير النقطة الخضراء إلى ملف تعريف جهازك الحالي.';

  @override
  String get loadProfile => 'تحميل الملف الشخصي';

  @override
  String get syncing => 'جارٍ المزامنة...';

  @override
  String get syncToProfile => 'المزامنة مع الملف الشخصي';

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
  String get profileSyncHidden => 'مزامنة الملف الشخصي مخفية';

  @override
  String get enablePluginSyncDescription =>
      'قم بتمكين Server Plugin Sync في إعدادات Plugin لإظهار عناصر التحكم في الملف الشخصي هنا.';

  @override
  String get quality => 'جودة';

  @override
  String get defaultDownloadQuality => 'جودة التنزيل الافتراضية';

  @override
  String get network => 'شبكة';

  @override
  String get wifiOnlyDownloads => 'تنزيلات WiFi فقط';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'عرض التحميلات على الخادم';

  @override
  String get reportDownloadsActivitySubtitle =>
      'السماح لمسؤول الخادم برؤية تحميلاتك المعاد ترميزها في لوحة التحكم';

  @override
  String get onlyDownloadOnWifi => 'قم بالتنزيل فقط عند الاتصال بشبكة WiFi';

  @override
  String get storage => 'تخزين';

  @override
  String get storageUsed => 'التخزين المستخدمة';

  @override
  String get manage => 'يدير';

  @override
  String get calculating => 'جارٍ الحساب...';

  @override
  String get downloadLocation => 'تحميل الموقع';

  @override
  String get defaultLabel => 'تقصير';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'حفظ في مجلد التنزيلات';

  @override
  String get downloadsVisibleToOtherApps =>
      'التنزيلات/MoonTV - ​​مرئية للتطبيقات الأخرى';

  @override
  String get dangerZone => 'منطقة الخطر';

  @override
  String get clearAllDownloads => 'مسح كافة التنزيلات';

  @override
  String get original => 'إبداعي';

  @override
  String get changeDownloadLocation => 'تغيير موقع التنزيل';

  @override
  String get changeDownloadLocationDescription =>
      'سيتم حفظ التنزيلات الجديدة في المجلد المحدد. ستبقى التنزيلات الموجودة في موقعها الحالي ويمكن إدارتها من إعدادات التخزين.';

  @override
  String get confirm => 'يتأكد';

  @override
  String get cannotWriteToFolder =>
      'لا يمكن الكتابة إلى المجلد المحدد. الرجاء اختيار موقع مختلف أو منح أذونات التخزين.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'هل تريد الحفظ في مجلد التنزيلات؟';

  @override
  String get saveToDownloadsFolderDescription =>
      'سيتم حفظ الوسائط التي تم تنزيلها في التنزيلات/MoonTV على جهازك. ستكون هذه الملفات مرئية لتطبيقات أخرى مثل معرض الصور الخاص بك أو مشغل الموسيقى.\n\nستبقى التنزيلات الحالية في موقعها الحالي.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'يُمكَِن';

  @override
  String get clearAllDownloadsWarning =>
      'سيؤدي هذا إلى حذف جميع الوسائط التي تم تنزيلها ولا يمكن التراجع عنها.';

  @override
  String get clearAll => 'مسح الكل';

  @override
  String get navigationStyle => 'نمط التنقل';

  @override
  String get topBar => 'الشريط العلوي';

  @override
  String get leftSidebar => 'الشريط الجانبي الأيسر';

  @override
  String get showShuffleButton => 'إظهار زر خلط ورق اللعب';

  @override
  String get showGenresButton => 'إظهار زر الأنواع';

  @override
  String get showFavoritesButton => 'إظهار زر المفضلة';

  @override
  String get showLibrariesInToolbar => 'إظهار المكتبات في شريط الأدوات';

  @override
  String get navbarAlwaysExpanded => 'توسيع تسميات شريط التنقل دائمًا';

  @override
  String get showSeerrButton => 'عرض زر «يكتشف»';

  @override
  String get navbarOpacity => 'عتامة نافبار';

  @override
  String get navbarColor => 'لون شريط التنقل';

  @override
  String get gray => 'رمادي';

  @override
  String get darkBlue => 'أزرق غامق';

  @override
  String get purple => 'أرجواني';

  @override
  String get teal => 'البط البري';

  @override
  String get navy => 'البحرية';

  @override
  String get charcoal => 'فحم';

  @override
  String get brown => 'بني';

  @override
  String get darkRed => 'أحمر غامق';

  @override
  String get darkGreen => 'الأخضر الداكن';

  @override
  String get slate => 'لائحة';

  @override
  String get indigo => 'نيلي';

  @override
  String get libraryDisplay => 'عرض المكتبة';

  @override
  String get posterSize => 'حجم الملصق';

  @override
  String get extraLarge => 'كبير جدا';

  @override
  String get imageType => 'نوع الصورة';

  @override
  String get posterLabel => 'ملصق';

  @override
  String get thumbnailLabel => 'صورة مصغرة';

  @override
  String get bannerLabel => 'راية';

  @override
  String get overridePerLibrarySettings => 'تجاوز إعدادات كل مكتبة';

  @override
  String get applyImageTypeToAllLibraries =>
      'تطبيق نوع الصورة على كافة المكتبات';

  @override
  String get multiServerLibraries => 'مكتبات متعددة الخوادم';

  @override
  String get showLibrariesFromAllServers =>
      'إظهار المكتبات من كافة الخوادم المتصلة';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'تمكين عرض المجلد';

  @override
  String get showFolderBrowsingOption => 'إظهار خيار تصفح المجلد';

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
  String get groupItemsIntoCollections => 'تجميع العناصر في مجموعات';

  @override
  String get hideCollectionAssociatedItems =>
      'إخفاء عناصر المكتبة المرتبطة بمجموعة عند تصفّح المكتبات';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'تنبيه بشأن تجميع المكتبة';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'لاستخدام هذا الإعداد، تأكّد من تفعيل إعدادَي المكتبة \"تجميع الأفلام في مجموعات\" و/أو \"تجميع المسلسلات في مجموعات\" ضمن إعدادات العرض لمكتبتك على الخادم.';

  @override
  String get libraryVisibility => 'رؤية المكتبة';

  @override
  String get libraryVisibilityDescription =>
      'تبديل رؤية الصفحة الرئيسية لكل مكتبة. أعد تشغيل Moon TV لتصبح التغييرات سارية المفعول.';

  @override
  String get showInNavigation => 'عرض في التنقل';

  @override
  String get showInLatestMedia => 'تظهر في أحدث وسائل الإعلام';

  @override
  String get sourceLibraries => 'مكتبات المصدر';

  @override
  String get unknown => 'مجهول';

  @override
  String get sourceCollections => 'مجموعات المصدر';

  @override
  String get excludedGenres => 'الأنواع المستبعدة';

  @override
  String get selectAll => 'حدد الكل';

  @override
  String itemsSelected(int count) {
    return '$count تم التحديد';
  }

  @override
  String get mediaBar => 'شريط الوسائط';

  @override
  String get mediaSources => 'مصادر وسائل الإعلام';

  @override
  String get behavior => 'سلوك';

  @override
  String get seconds => 'ثواني';

  @override
  String get localPreviews => 'المعاينة المحلية';

  @override
  String get localPreviewsDescription =>
      'قم بتكوين معاينات المقطع الدعائي والوسائط والصوت.';

  @override
  String get mediaBarMode => 'نمط شريط الوسائط';

  @override
  String get mediaBarModeDescription =>
      'اختر من بين أنماط متنوعة لشريط الوسائط، أو قم بإيقاف تشغيل شريط الوسائط';

  @override
  String get mediaBarModeMoonfin => 'كلاسيكي';

  @override
  String get mediaBarModeMakd => 'ماكد';

  @override
  String get mediaBarModeOff => 'إيقاف';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'تمكين شريط الوسائط';

  @override
  String get showFeaturedContentSlideshow =>
      'عرض شرائح المحتوى المميز في المنزل';

  @override
  String get contentType => 'نوع المحتوى';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'الأفلام والبرامج التلفزيونية';

  @override
  String get moviesOnly => 'أفلام فقط';

  @override
  String get tvShowsOnly => 'البرامج التلفزيونية فقط';

  @override
  String get itemCount => 'عدد العناصر';

  @override
  String get noneSelected => 'لم يتم تحديد أي شيء';

  @override
  String get noneExcluded => 'لا شيء مستبعد';

  @override
  String get autoAdvance => 'التقدم التلقائي';

  @override
  String get autoAdvanceSlides => 'التقدم تلقائيًا إلى الشريحة التالية';

  @override
  String get autoAdvanceInterval => 'الفاصل الزمني للتقدم التلقائي';

  @override
  String get trailerPreview => 'معاينة مقطورة';

  @override
  String get autoPlayTrailers =>
      'تشغيل المقطورات تلقائيًا في شريط الوسائط بعد 3 ثوانٍ';

  @override
  String get trailerAudio => 'صوت المقاطع الدعائية';

  @override
  String get enableTrailerAudio =>
      'تفعيل الصوت للمقاطع الدعائية في شريط الوسائط';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'معاينة الحلقة';

  @override
  String get mediaPreview => 'معاينة الوسائط';

  @override
  String get episodePreviewDescription =>
      'قم بتشغيل معاينة مضمنة مدتها 30 ثانية على البطاقات المركزة أو التي تم تمريرها أو الضغط عليها لفترة طويلة';

  @override
  String get mediaPreviewDescription =>
      'قم بتشغيل معاينة مضمنة مدتها 30 ثانية على البطاقات المركزة أو التي تم تمريرها أو الضغط عليها لفترة طويلة';

  @override
  String get previewAudio => 'معاينة الصوت';

  @override
  String get enablePreviewAudio =>
      'تمكين الصوت لمعاينات المقطع الدعائي والحلقات';

  @override
  String get latestMedia => 'أحدث الوسائط';

  @override
  String get recentlyReleased => 'صدر مؤخرا';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'وسائل الإعلام الخاصة بي';

  @override
  String get myMediaSmall => 'الوسائط الخاصة بي (صغير)';

  @override
  String get continueWatching => 'مواصلة المشاهدة';

  @override
  String get resumeAudio => 'استئناف الصوت';

  @override
  String get resumeBooks => 'كتب السيرة الذاتية';

  @override
  String get activeRecordings => 'التسجيلات النشطة';

  @override
  String get nextUp => 'التالي لأعلى';

  @override
  String get playlists => 'قوائم التشغيل';

  @override
  String get liveTV => 'البث التلفزيوني المباشر';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'أقسام المنزل';

  @override
  String get resetToDefaults => 'إعادة التعيين إلى الإعدادات الافتراضية';

  @override
  String get homeRowPosterSize => 'حجم ملصق صف المنزل';

  @override
  String get perRowImageTypeSelection => 'تحديد نوع الصورة لكل صف';

  @override
  String get configureImageTypeForEachRow =>
      'قم بتكوين نوع الصورة لكل صف رئيسي ممكّن';

  @override
  String get mergeContinueWatchingAndNextUp => 'دمج، مواصلة المشاهدة والتالي';

  @override
  String get combineBothRows => 'ادمج كلا الصفين في قسم رئيسي واحد';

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
  String get fullScreenRows => 'صفوف الرئيسية الموسّعة';

  @override
  String get fullScreenRowsDescription =>
      'قصر صفوف الرئيسية على صف واحد لكل شاشة';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'نوع الصورة لكل صف';

  @override
  String get perRowSettings => 'إعدادات كل صف';

  @override
  String get autoLogin => 'تسجيل الدخول التلقائي';

  @override
  String get lastUser => 'المستخدم الأخير';

  @override
  String get currentUser => 'المستخدم الحالي';

  @override
  String get alwaysAuthenticate => 'المصادقة دائما';

  @override
  String get requirePasswordWithToken =>
      'تتطلب كلمة المرور حتى مع الرمز المميز المخزن';

  @override
  String get confirmExit => 'تأكيد الخروج';

  @override
  String get showConfirmationBeforeExiting => 'إظهار التأكيد قبل الخروج';

  @override
  String get blockContentWithRatings => 'حظر المحتوى بالتقييمات التالية:';

  @override
  String get noContentRatingsFound =>
      'لم يتم العثور على تقييمات المحتوى على هذا الخادم حتى الآن.';

  @override
  String get couldNotLoadServerRatings =>
      'تعذر تحميل تقييمات الخادم. عرض التقييمات المحفوظة فقط.';

  @override
  String get couldNotRefreshRatings =>
      'لا يمكن تحديث التقييمات من الخادم. عرض التقييمات المحفوظة.';

  @override
  String get enablePinCode => 'تمكين رمز PIN';

  @override
  String get requirePinToAccess => 'تتطلب رقم التعريف الشخصي للوصول إلى حسابك';

  @override
  String get changePin => 'تغيير رقم التعريف الشخصي';

  @override
  String get setNewPinCode => 'قم بتعيين رمز PIN جديد';

  @override
  String get removePin => 'قم بإزالة رقم التعريف الشخصي';

  @override
  String get removePinProtection => 'قم بإزالة حماية رمز PIN';

  @override
  String get screensaver => 'شاشة التوقف';

  @override
  String get inAppScreensaver => 'شاشة التوقف داخل التطبيق';

  @override
  String get enableBuiltInScreensaver => 'تمكين شاشة التوقف المدمجة';

  @override
  String get mode => 'الوضع';

  @override
  String get libraryArt => 'فن المكتبة';

  @override
  String get logo => 'الشعار';

  @override
  String get clock => 'ساعة';

  @override
  String get timeout => 'نفذ الوقت';

  @override
  String minutesShort(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get dimmingLevel => 'مستوى التعتيم';

  @override
  String get maxAgeRating => 'الحد الأقصى لتصنيف العمر';

  @override
  String get any => 'أي';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'يتطلب تصنيف العمر';

  @override
  String get onlyShowRatedContent => 'عرض المحتوى المُقيَّم فقط';

  @override
  String get showClock => 'عرض الساعة';

  @override
  String get displayClockDuringScreensaver => 'عرض الساعة أثناء شاشة التوقف';

  @override
  String get clockModeStatic => 'ثابت';

  @override
  String get clockModeBouncing => 'مرتد';

  @override
  String get rottenTomatoesCritics => 'الطماطم الفاسدة (النقاد)';

  @override
  String get rottenTomatoesAudience => 'الطماطم الفاسدة (الجمهور)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'ميتاكريتيك';

  @override
  String get metacriticUser => 'ميتاكريتيك (مستخدم)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'ليتربوكسد';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'تصنيف المجتمع';

  @override
  String get ratings => 'التقييمات';

  @override
  String get additionalRatings => 'تقييمات إضافية';

  @override
  String get showMdbListAndTmdbRatings => 'عرض تقييمات MDBlist وTMDB';

  @override
  String get ratingLabels => 'تسميات التقييم';

  @override
  String get showLabelsNextToIcons => 'إظهار التسميات بجوار أيقونات التصنيف';

  @override
  String get ratingBadges => 'شارات التقييم';

  @override
  String get showDecorativeBadges => 'إظهار الشارات المزخرفة خلف التقييمات';

  @override
  String get episodeRatings => 'تقييمات الحلقة';

  @override
  String get showRatingsOnEpisodes => 'عرض التقييمات على الحلقات الفردية';

  @override
  String get ratingSources => 'مصادر التقييم';

  @override
  String get ratingSourcesDescription =>
      'تمكين وإعادة ترتيب مصادر التقييم المعروضة في التطبيق';

  @override
  String get pluginLabel => 'إضافة Moonbase';

  @override
  String get pluginDetected => 'تم اكتشاف البرنامج المساعد';

  @override
  String get pluginNotDetected => 'لم يتم الكشف عن البرنامج المساعد';

  @override
  String get pluginDetectedDescription =>
      'تم اكتشاف البرنامج المساعد للخادم. يتم تمكين المزامنة تلقائيًا عند العثور على المكون الإضافي لأول مرة.';

  @override
  String get pluginNotDetectedDescription =>
      'لم يتم الكشف عن البرنامج المساعد للخادم حاليا. لا تزال الإعدادات المحلية تستخدم القيم المحفوظة أو الإعدادات الافتراضية المضمنة.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nالإصدار: $version';
  }

  @override
  String get availableServices => 'الخدمات المتاحة';

  @override
  String get serverPluginSync => 'مزامنة البرنامج المساعد للخادم';

  @override
  String get syncSettingsWithPlugin =>
      'مزامنة الإعدادات مع البرنامج المساعد للخادم';

  @override
  String get whatSyncControls => 'ما الضوابط المزامنة';

  @override
  String get syncControlsDescription =>
      'تتحكم المزامنة فقط فيما إذا كان يتم دفع الإعدادات المدعومة بالمكونات الإضافية إلى الخادم وسحبها منه. يتم تحديد ملف التعريف وإجراءات مزامنة ملف التعريف في إعدادات التخصيص عند تمكين مزامنة البرنامج المساعد.';

  @override
  String get recentRequests => 'الطلبات الأخيرة';

  @override
  String get recentlyAdded => 'أضيفت مؤخرا';

  @override
  String get trending => 'تتجه';

  @override
  String get popularMovies => 'أفلام شعبية';

  @override
  String get movieGenres => 'أنواع الأفلام';

  @override
  String get upcomingMovies => 'الأفلام القادمة';

  @override
  String get studios => 'استوديوهات';

  @override
  String get popularSeries => 'سلسلة شعبية';

  @override
  String get seriesGenres => 'أنواع السلسلة';

  @override
  String get upcomingSeries => 'السلسلة القادمة';

  @override
  String get networks => 'الشبكات';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'يكتشف';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults =>
      'إعادة تعيين الصفوف إلى الإعدادات الافتراضية';

  @override
  String get enableSeerr => 'تفعيل «يكتشف»';

  @override
  String get showSeerrInNavigation =>
      'عرض «يكتشف» في شريط التنقل (يجب إعداده على الخادم)';

  @override
  String get seerrUnavailable => 'غير متاح لأن «يكتشف» معطّل على الخادم.';

  @override
  String get nsfwFilter => 'مرشح نسفو';

  @override
  String get hideAdultContent => 'إخفاء محتوى البالغين في النتائج';

  @override
  String get seerrNotificationsSection => 'الإشعارات';

  @override
  String get seerrNotifyNewRequestsTitle => 'إشعارات الطلبات الجديدة';

  @override
  String get seerrNotifyNewRequestsSubtitle => 'تنبيهي عندما يقدّم أحدهم طلبًا';

  @override
  String get seerrNotifyLibraryAddedTitle => 'تحديثات الطلبات';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'المقبولة والمرفوضة والمضافة إلى مكتبتك';

  @override
  String get seerrNotifyIssuesTitle => 'تحديثات المشكلات';

  @override
  String get seerrNotifyIssuesSubtitle => 'المشكلات الجديدة والردود والحلول';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'تم تسجيل الدخول باسم: $username';
  }

  @override
  String get discoverRows => 'صفحة «يكتشف»';

  @override
  String get discoverRowsDescriptionPlugin =>
      'اختر الصفوف التي تظهر في صفحة «يكتشف». اسحب لإعادة الترتيب. يتبعك ترتيبك إلى أجهزتك الأخرى.';

  @override
  String get discoverRowsDescription =>
      'اختر الصفوف التي تظهر في صفحة «يكتشف». اسحب لإعادة الترتيب.';

  @override
  String get enabled => 'مفعّل';

  @override
  String get hidden => 'مختفي';

  @override
  String get aboutTitle => 'عن';

  @override
  String versionValue(String version) {
    return 'الإصدار $version';
  }

  @override
  String get openSourceLicenses => 'تراخيص مفتوحة المصدر';

  @override
  String get sourceCode => 'كود المصدر';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'تحقق من وجود تحديثات الآن';

  @override
  String get checksLatestDesktopRelease =>
      'التحقق من أحدث إصدار لسطح المكتب لهذا النظام الأساسي';

  @override
  String get youAreUpToDate => 'أنت على اطلاع.';

  @override
  String get couldNotCheckForUpdates => 'لا يمكن التحقق من وجود تحديثات الآن.';

  @override
  String get noCompatibleUpdate =>
      'لم يتم العثور على حزمة تحديث متوافقة لهذا النظام الأساسي.';

  @override
  String get updateChecksNotSupported =>
      'عمليات التحقق من التحديث غير مدعومة على هذا النظام الأساسي.';

  @override
  String get updateNotificationsDisabled => 'تم تعطيل إشعارات التحديث.';

  @override
  String get pleaseWaitBeforeChecking => 'يرجى الانتظار قبل التحقق مرة أخرى.';

  @override
  String get latestUpdateAlreadyShown => 'تم عرض آخر تحديث بالفعل.';

  @override
  String get updateAvailable => 'التحديث متاح.';

  @override
  String updateAvailableVersion(String version) {
    return 'التحديث متاح: v$version';
  }

  @override
  String get updateNotifications => 'تحديث الإخطارات';

  @override
  String get showWhenUpdatesAvailable => 'إظهار متى تتوفر التحديثات';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version متاح';
  }

  @override
  String get readReleaseNotes => 'اقرأ ملاحظات الإصدار';

  @override
  String get downloadingUpdate => 'جارٍ تنزيل التحديث...';

  @override
  String get updateDownloadFailed =>
      'فشل تنزيل التحديث. يرجى المحاولة مرة أخرى.';

  @override
  String get openReleasesPage => 'افتح صفحة الإصدارات';

  @override
  String get navigation => 'ملاحة';

  @override
  String get watchedIndicatorsBackdrops => 'شاهدت المؤشرات والخلفيات';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'لون التركيز، المؤشرات المراقبة، الخلفيات';

  @override
  String get navbarStyleToolbarAppearance =>
      'نمط شريط التنقل، وأزرار شريط الأدوات، والمظهر';

  @override
  String get reorderToggleHomeRows => 'إعادة ترتيب وتبديل الصفوف الرئيسية';

  @override
  String get featuredContentAppearance => 'المحتوى المميز والمظهر';

  @override
  String get posterSizeImageTypeFolderView =>
      'حجم الملصق، نوع الصورة، عرض المجلد';

  @override
  String get mdbListTmdbRatingSources => 'MDBList وTMDB ومصادر التقييم';

  @override
  String get storageLimit => 'حد التخزين';

  @override
  String get noLimit => 'لا يوجد حد';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'حد ذاكرة التخزين المؤقت للصور';

  @override
  String get clearImageCache => 'مسح ذاكرة التخزين المؤقت للصور';

  @override
  String get imageCacheCleared => 'تم مسح ذاكرة التخزين المؤقت للصور';

  @override
  String get clear => 'مسح';

  @override
  String get browse => 'تصفح';

  @override
  String get seerr => 'يكتشف';

  @override
  String get noResults => 'لا توجد نتائج';

  @override
  String get seerrAvailableStatus => 'متاح';

  @override
  String get seerrRequestedStatus => 'مطلوب';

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
    return 'جارٍ التحميل · $percent%';
  }

  @override
  String get seerrImportingStatus => 'جارٍ الاستيراد';

  @override
  String itemsCount(int count) {
    return '$count العناصر';
  }

  @override
  String get seerrSettings => 'إعدادات «يكتشف»';

  @override
  String get requestMore => 'اطلب المزيد';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'طلب';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'إلغاء الطلب';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'العب في Moon TV';

  @override
  String requestedByName(String name) {
    return 'تم الطلب بواسطة $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'يعتمد';

  @override
  String get declineAction => 'انخفاض';

  @override
  String get similar => 'مشابه';

  @override
  String get recommendations => 'التوصيات';

  @override
  String cancelRequestForTitle(String title) {
    return 'إلغاء طلب \"$title\"؟';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'هل تريد إلغاء $count طلبات \"$title\"؟';
  }

  @override
  String get keep => 'يحفظ';

  @override
  String get itemNotFoundInLibrary =>
      'لم يتم العثور على العنصر في مكتبة Moon TV الخاصة بك';

  @override
  String get errorSearchingLibrary => 'خطأ في البحث في المكتبة';

  @override
  String budgetAmount(String amount) {
    return 'الميزانية: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'الإيرادات: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'طلب $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'إرسال الطلب';

  @override
  String get allSeasons => 'كل المواسم';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'خيارات متقدمة';

  @override
  String get noServiceServersConfigured => 'لم يتم تكوين أي خوادم خدمة';

  @override
  String get server => 'الخادم';

  @override
  String get qualityProfile => 'ملف تعريف الجودة';

  @override
  String get rootFolder => 'المجلد الجذر';

  @override
  String get showMore => 'عرض المزيد';

  @override
  String get appearances => 'الظهور';

  @override
  String get crewSection => 'طاقم';

  @override
  String ageValue(int age) {
    return 'العمر $age';
  }

  @override
  String get noRequests => 'لا طلبات';

  @override
  String get pendingStatus => 'قيد الانتظار';

  @override
  String get declinedStatus => 'انخفض';

  @override
  String get partiallyAvailable => 'متاح جزئيا';

  @override
  String get downloadingStatus => 'جارٍ التنزيل';

  @override
  String get approvedStatus => 'موافقة';

  @override
  String get notRequestedStatus => 'غير مطلوب';

  @override
  String get blocklistedStatus => 'تم إدراجه في القائمة المحظورة';

  @override
  String get deletedStatus => 'تم الحذف';

  @override
  String get failedStatus => 'فشل';

  @override
  String get processingStatus => 'قيد المعالجة';

  @override
  String modifiedByName(String name) {
    return 'عُدّل بواسطة $name';
  }

  @override
  String get completedStatus => 'مكتمل';

  @override
  String get requestErrorDuplicate => 'تم طلب هذا العنوان بالفعل';

  @override
  String get requestErrorQuota => 'تم بلوغ حد الطلبات';

  @override
  String get requestErrorBlocklisted => 'هذا العنوان محظور';

  @override
  String get requestErrorNoSeasons => 'لا توجد مواسم متبقية للطلب';

  @override
  String get requestErrorPermission => 'ليس لديك إذن لتقديم هذا الطلب';

  @override
  String get seerrRequestsTitle => 'الطلبات';

  @override
  String get seerrIssuesTitle => 'المشكلات';

  @override
  String get sortNewest => 'الأحدث';

  @override
  String get sortLastModified => 'آخر تعديل';

  @override
  String get noIssues => 'لا توجد مشكلات';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'متبقٍ $remaining من أصل $limit من طلبات الأفلام';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'متبقٍ $remaining من أصل $limit من طلبات المواسم';
  }

  @override
  String partOfCollectionName(String name) {
    return 'جزء من $name';
  }

  @override
  String get viewCollection => 'عرض المجموعة';

  @override
  String get requestCollection => 'طلب المجموعة';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total فيلم · $available متاح';
  }

  @override
  String requestMoviesCount(int count) {
    return 'طلب $count فيلم';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'جارٍ طلب $current من $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'تم طلب $count فيلم';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'تم طلب $ok من أصل $total فيلم';
  }

  @override
  String get collectionAllRequested => 'جميع الأفلام متاحة أو مطلوبة بالفعل';

  @override
  String get reportIssue => 'الإبلاغ عن مشكلة';

  @override
  String get issueTypeVideo => 'فيديو';

  @override
  String get issueTypeAudio => 'صوت';

  @override
  String get whatsWrong => 'ما المشكلة؟';

  @override
  String get allEpisodes => 'كل الحلقات';

  @override
  String get episode => 'حلقة';

  @override
  String get openStatus => 'مفتوحة';

  @override
  String get resolvedStatus => 'محلولة';

  @override
  String get resolveAction => 'حل';

  @override
  String get reopenAction => 'إعادة فتح';

  @override
  String reportedByName(String name) {
    return 'أبلغ عنها $name';
  }

  @override
  String commentsCount(int count) {
    return '$count تعليق';
  }

  @override
  String get addComment => 'أضف تعليقًا';

  @override
  String get deleteIssueConfirm => 'حذف هذه المشكلة؟';

  @override
  String get submitReport => 'إرسال البلاغ';

  @override
  String get tmdbScore => 'نقاط TMDB';

  @override
  String get releaseDateLabel => 'تاريخ الافراج عنه';

  @override
  String get firstAirDateLabel => 'تاريخ الهواء الأول';

  @override
  String get revenueLabel => 'ربح';

  @override
  String get runtimeLabel => 'وقت التشغيل';

  @override
  String get budgetLabel => 'ميزانية';

  @override
  String get originalLanguageLabel => 'اللغة الأصلية';

  @override
  String get seasonsLabel => 'المواسم';

  @override
  String get episodesLabel => 'الحلقات';

  @override
  String get access => 'وصول';

  @override
  String get add => 'إضافة';

  @override
  String get address => 'عنوان';

  @override
  String get analytics => 'التحليلات';

  @override
  String get catalog => 'كتالوج';

  @override
  String get content => 'محتوى';

  @override
  String get copy => 'ينسخ';

  @override
  String get create => 'يخلق';

  @override
  String get disable => 'إبطال';

  @override
  String get done => 'تم';

  @override
  String get edit => 'تعديل';

  @override
  String get encoding => 'الترميز';

  @override
  String get error => 'خطأ';

  @override
  String get forward => 'تقديم';

  @override
  String get general => 'عام';

  @override
  String get go => 'يذهب';

  @override
  String get install => 'ثَبَّتَ';

  @override
  String get installed => 'تم التثبيت';

  @override
  String get interval => 'فاصلة';

  @override
  String get name => 'اسم';

  @override
  String get networking => 'الشبكات';

  @override
  String get next => 'التالي';

  @override
  String get path => 'طريق';

  @override
  String get paused => 'متوقف مؤقتًا';

  @override
  String get permissions => 'الأذونات';

  @override
  String get play => 'تشغيل';

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String get processing => 'يعالج';

  @override
  String get profile => 'حساب تعريفي';

  @override
  String get provider => 'مزود';

  @override
  String get refresh => 'ينعش';

  @override
  String get remote => 'التحكم عن بُعد';

  @override
  String get rename => 'إعادة تسمية';

  @override
  String get revoke => 'إبطال';

  @override
  String get role => 'دور';

  @override
  String get root => 'جذر';

  @override
  String get run => 'يجري';

  @override
  String get search => 'بحث';

  @override
  String get select => 'يختار';

  @override
  String get send => 'يرسل';

  @override
  String get sessions => 'الجلسات';

  @override
  String get set => 'تعيين';

  @override
  String get status => 'حالة';

  @override
  String get stop => 'إيقاف';

  @override
  String get streaming => 'جاري';

  @override
  String get time => 'وقت';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'إلغاء التثبيت';

  @override
  String get up => 'أعلى';

  @override
  String get update => 'تحديث';

  @override
  String get upload => 'رفع';

  @override
  String get unmute => 'إلغاء كتم الصوت';

  @override
  String get mute => 'كتم الصوت';

  @override
  String get branding => 'العلامة التجارية';

  @override
  String get adminDrawerDashboard => 'لوحة القيادة';

  @override
  String get adminDrawerAnalytics => 'التحليلات';

  @override
  String get adminDrawerSettings => 'إعدادات';

  @override
  String get adminDrawerBranding => 'العلامة التجارية';

  @override
  String get adminDrawerUsers => 'المستخدمين';

  @override
  String get adminDrawerLibraries => 'المكتبات';

  @override
  String get adminDrawerDisplay => 'العرض';

  @override
  String get adminDrawerMetadata => 'البيانات الوصفية';

  @override
  String get adminDrawerNfo => 'إعدادات NFO';

  @override
  String get adminDrawerTranscoding => 'تحويل الشفرة';

  @override
  String get adminDrawerResume => 'استئناف';

  @override
  String get adminDrawerStreaming => 'جاري';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'الأجهزة';

  @override
  String get adminDrawerActivity => 'نشاط';

  @override
  String get adminDrawerNetworking => 'الشبكات';

  @override
  String get adminDrawerApiKeys => 'مفاتيح واجهة برمجة التطبيقات';

  @override
  String get adminDrawerBackups => 'النسخ الاحتياطية';

  @override
  String get adminDrawerLogs => 'سجلات';

  @override
  String get adminDrawerScheduledTasks => 'المهام المجدولة';

  @override
  String get adminDrawerPlugins => 'الإضافات';

  @override
  String get adminDrawerRepositories => 'المستودعات';

  @override
  String get adminDrawerLiveTv => 'البث التلفزيوني المباشر';

  @override
  String get adminExitTooltip => 'خروج المشرف';

  @override
  String get adminDashboardLoadFailed => 'فشل تحميل لوحة القيادة';

  @override
  String get adminMediaOverview => 'نظرة عامة على وسائل الإعلام';

  @override
  String get adminMediaTotalsError => 'تعذر تحميل إجماليات وسائط الخادم.';

  @override
  String get adminMediaOverviewSubtitle =>
      'قراءة سريعة حول مقدار المحتوى الموجود على هذا الخادم.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'تحديثات البرنامج المساعد المتاحة: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'المكونات الإضافية التي تتطلب إعادة التشغيل: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'فشل المهام المجدولة: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'إدخالات التحذير/الخطأ الأخيرة: $count';
  }

  @override
  String get analyticsMediaDistribution => 'توزيع الوسائط';

  @override
  String get analyticsVideoCodecs => 'برامج ترميز الفيديو';

  @override
  String get analyticsAudioCodecs => 'برامج ترميز الصوت';

  @override
  String get analyticsContainers => 'حاويات';

  @override
  String get analyticsTopGenres => 'أفضل الأنواع';

  @override
  String get analyticsReleaseYears => 'سنوات الإصدار';

  @override
  String get analyticsContentRatings => 'تقييمات المحتوى';

  @override
  String get analyticsRuntimeBuckets => 'دلاء وقت التشغيل';

  @override
  String get analyticsFileFormats => 'تنسيقات الملفات';

  @override
  String get analyticsNoData => 'لا توجد بيانات متاحة.';

  @override
  String get adminServerInfo => 'معلومات الخادم';

  @override
  String get adminRestartPending => 'إعادة التشغيل معلقة';

  @override
  String get adminServerPaths => 'مسارات الخادم';

  @override
  String get adminServerActions => 'إجراءات الخادم';

  @override
  String get adminRestartServer => 'إعادة تشغيل الخادم';

  @override
  String get adminShutdownServer => 'خادم الاغلاق';

  @override
  String get adminScanLibraries => 'مسح المكتبات';

  @override
  String get adminLibraryScanStarted => 'بدأ فحص المكتبة';

  @override
  String errorGeneric(String error) {
    return 'خطأ: $error';
  }

  @override
  String get adminServerRebootInProgress => 'جاري إعادة تشغيل الخادم';

  @override
  String get adminServerRebootMessage =>
      'جاري إعادة تشغيل الخادم، يرجى إعادة التشغيل Moon TV';

  @override
  String get adminActiveSessions => 'الجلسات النشطة';

  @override
  String get adminSessionsLoadFailed => 'فشل تحميل الجلسات';

  @override
  String get adminNoActiveSessions => 'لا توجد جلسات نشطة';

  @override
  String get adminRecentActivity => 'النشاط الأخير';

  @override
  String get adminNoRecentActivity => 'لا يوجد نشاط حديث';

  @override
  String adminCommandFailed(String error) {
    return 'فشل الأمر: $error';
  }

  @override
  String get adminSendMessage => 'أرسل رسالة';

  @override
  String get adminMessageTextHint => 'نص الرسالة';

  @override
  String get adminSetVolume => 'ضبط مستوى الصوت';

  @override
  String get sessionPrev => 'السابق';

  @override
  String get sessionRewind => 'الترجيع';

  @override
  String get sessionForward => 'تقديم';

  @override
  String get sessionNext => 'التالي';

  @override
  String get sessionVolumeDown => 'المجلد –';

  @override
  String get sessionVolumeUp => 'المجلد +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'التشغيل الآن';

  @override
  String get volume => 'مستوى الصوت';

  @override
  String get actions => 'الإجراءات';

  @override
  String get videoCodec => 'برنامج ترميز الفيديو';

  @override
  String get audioCodec => 'ترميز الصوت';

  @override
  String get hwAccel => 'الأب أكسل';

  @override
  String get completion => 'انتهاء';

  @override
  String get direct => 'مباشر';

  @override
  String get adminDisconnect => 'قطع الاتصال';

  @override
  String get failedToLoad => 'فشل التحميل';

  @override
  String get adminClearDates => 'تواريخ واضحة';

  @override
  String get adminActivitySeverityAll => 'كل مستويات الخطورة';

  @override
  String get adminActivityDateRange => 'النطاق الزمني';

  @override
  String adminActivityLoadFailed(String error) {
    return 'فشل تحميل سجل النشاط: $error';
  }

  @override
  String get adminNoActivityEntries => 'لا توجد إدخالات للنشاط';

  @override
  String get adminEditDeviceName => 'تحرير اسم الجهاز';

  @override
  String get adminCustomName => 'الاسم المخصص';

  @override
  String get adminDeviceNameUpdated => 'تم تحديث اسم الجهاز';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'فشل تحديث الجهاز: $error';
  }

  @override
  String get adminDeleteDevice => 'حذف الجهاز';

  @override
  String get adminDeviceDeleted => 'تم حذف الجهاز';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'فشل حذف الجهاز: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'إزالة الجهاز \'$name\'؟ سيحتاج المستخدم إلى تسجيل الدخول مرة أخرى على هذا الجهاز.';
  }

  @override
  String get adminDeleteAllDevices => 'حذف كل الأجهزة';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'إزالة $count جهاز؟ سيحتاج المستخدمون المتأثرون إلى تسجيل الدخول مرة أخرى. جهازك الحالي غير متأثر.';
  }

  @override
  String get adminDevicesDeletedAll => 'تمت إزالة الأجهزة';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'تمت إزالة بعض الأجهزة، وتعذّر إزالة $count منها.';
  }

  @override
  String get adminDevicesLoadFailed => 'فشل في تحميل الأجهزة';

  @override
  String get adminSearchDevices => 'أجهزة البحث';

  @override
  String get adminThisDevice => 'هذا الجهاز';

  @override
  String get adminEditName => 'تحرير الاسم';

  @override
  String get adminLibrariesLoadFailed => 'فشل تحميل المكتبات';

  @override
  String get adminNoLibraries => 'لم يتم تكوين مكتبات';

  @override
  String get adminScanAllLibraries => 'مسح كافة المكتبات';

  @override
  String get adminAddLibrary => 'إضافة مكتبة';

  @override
  String adminScanFailed(String error) {
    return 'فشل بدء الفحص: $error';
  }

  @override
  String get adminRenameLibrary => 'إعادة تسمية المكتبة';

  @override
  String get adminNewName => 'اسم جديد';

  @override
  String adminLibraryRenamed(String name) {
    return 'تمت إعادة تسمية المكتبة إلى \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'فشلت إعادة التسمية: $error';
  }

  @override
  String get adminDeleteLibrary => 'حذف المكتبة';

  @override
  String adminLibraryDeleted(String name) {
    return 'تم حذف المكتبة \"$name\".';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'فشل حذف المكتبة: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'فشلت إضافة المسار: $error';
  }

  @override
  String get adminRemovePath => 'إزالة المسار';

  @override
  String adminRemovePathConfirm(String path) {
    return 'هل تريد إزالة \"$path\" من هذه المكتبة؟';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'فشلت إزالة المسار: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'تم حفظ خيارات المكتبة';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'فشل حفظ الخيارات: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'فشل تحميل المكتبة';

  @override
  String get adminNoMediaPaths => 'لم يتم تكوين مسارات الوسائط';

  @override
  String get adminAddPath => 'أضف المسار';

  @override
  String get adminBrowseFilesystem => 'تصفح نظام ملفات الخادم:';

  @override
  String get adminSaveOptions => 'حفظ الخيارات';

  @override
  String get adminPreferredMetadataLanguage => 'لغة البيانات الوصفية المفضلة';

  @override
  String get adminMetadataLanguageHint => 'على سبيل المثال أون، دي، الاب';

  @override
  String get adminMetadataCountryCode => 'رمز البلد للبيانات الوصفية';

  @override
  String get adminMetadataCountryHint =>
      'على سبيل المثال الولايات المتحدة، ألمانيا، فرنسا';

  @override
  String get adminLibraryTabPaths => 'المسارات';

  @override
  String get adminLibraryTabOptions => 'الخيارات';

  @override
  String get adminLibraryTabDownloaders => 'أدوات التحميل';

  @override
  String get adminLibMetadataSavers => 'أدوات حفظ البيانات الوصفية';

  @override
  String get adminLibSubtitleDownloaders => 'أدوات تحميل الترجمات';

  @override
  String get adminLibLyricDownloaders => 'أدوات تحميل كلمات الأغاني';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'أدوات تحميل البيانات الوصفية: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'أدوات جلب الصور: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'لا يوفّر هذا الخادم أي أدوات تحميل لهذا النوع من المكتبات.';

  @override
  String get adminLibrarySectionGeneral => 'عام';

  @override
  String get adminLibrarySectionMetadata => 'البيانات الوصفية';

  @override
  String get adminLibrarySectionEmbedded => 'المعلومات المضمّنة';

  @override
  String get adminLibrarySectionSubtitles => 'الترجمات';

  @override
  String get adminLibrarySectionImages => 'الصور';

  @override
  String get adminLibrarySectionSeries => 'المسلسلات';

  @override
  String get adminLibrarySectionMusic => 'الموسيقى';

  @override
  String get adminLibrarySectionMovies => 'الأفلام';

  @override
  String get adminLibRealtimeMonitor => 'تفعيل المراقبة الفورية';

  @override
  String get adminLibRealtimeMonitorHint =>
      'اكتشاف تغييرات الملفات ومعالجتها تلقائيًا.';

  @override
  String get adminLibArchiveMediaFiles => 'معاملة الأرشيفات كملفات وسائط';

  @override
  String get adminLibEnablePhotos => 'عرض الصور';

  @override
  String get adminLibSaveLocalMetadata => 'حفظ الصور الفنية في مجلدات الوسائط';

  @override
  String get adminLibRefreshInterval => 'التحديث التلقائي للبيانات الوصفية';

  @override
  String get adminLibRefreshNever => 'أبدًا';

  @override
  String get adminLibDefault => 'افتراضي';

  @override
  String get adminLibDisplayTitle => 'العرض';

  @override
  String get adminLibDisplaySection => 'عرض المكتبة';

  @override
  String get adminLibFolderView =>
      'عرض واجهة المجلدات لإظهار مجلدات الوسائط العادية';

  @override
  String get adminLibSpecialsInSeasons =>
      'عرض الحلقات الخاصة ضمن المواسم التي عُرضت فيها';

  @override
  String get adminLibGroupMovies => 'تجميع الأفلام في مجموعات';

  @override
  String get adminLibGroupShows => 'تجميع المسلسلات في مجموعات';

  @override
  String get adminLibExternalSuggestions =>
      'عرض المحتوى الخارجي ضمن الاقتراحات';

  @override
  String get adminLibDateAddedSection => 'سلوك تاريخ الإضافة';

  @override
  String get adminLibDateAddedLabel => 'استخدام تاريخ الإضافة من';

  @override
  String get adminLibDateAddedImport => 'تاريخ فحص العنصر وإضافته إلى المكتبة';

  @override
  String get adminLibDateAddedFile => 'تاريخ إنشاء الملف';

  @override
  String get adminLibMetadataTitle => 'البيانات الوصفية والصور';

  @override
  String get adminLibMetadataLangSection => 'لغة البيانات الوصفية المفضّلة';

  @override
  String get adminLibChaptersSection => 'الفصول';

  @override
  String get adminLibDummyChapterDuration => 'مدة الفصل الوهمي (بالثواني)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'مدة الفصول التي تُنشأ للوسائط التي لا تحتوي على فصول. اضبطها على 0 للتعطيل.';

  @override
  String get adminLibChapterImageResolution => 'دقة صور الفصول';

  @override
  String get adminLibNfoTitle => 'إعدادات NFO';

  @override
  String get adminLibNfoHelp =>
      'بيانات NFO الوصفية متوافقة مع Kodi والتطبيقات المشابهة. تنطبق الإعدادات على جميع المكتبات التي تحفظ بيانات NFO الوصفية.';

  @override
  String get adminLibKodiUser =>
      'المستخدم الذي تُحفظ بيانات مشاهدته في ملفات NFO';

  @override
  String get adminLibSaveImagePaths => 'حفظ مسارات الصور داخل ملفات NFO';

  @override
  String get adminLibPathSubstitution =>
      'تفعيل استبدال المسارات لمسارات صور NFO';

  @override
  String get adminLibExtraThumbs => 'نسخ صور extrafanart إلى مجلد extrathumbs';

  @override
  String get adminLibNone => 'لا شيء';

  @override
  String adminLibRefreshDays(int days) {
    return '$days يومًا';
  }

  @override
  String get adminLibEmbeddedTitles => 'استخدام العناوين المضمّنة';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'استخدام العناوين المضمّنة للإضافات';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'استخدام معلومات الحلقات المضمّنة';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'السماح بالترجمات المضمّنة';

  @override
  String get adminLibEmbeddedAllowAll => 'السماح بالكل';

  @override
  String get adminLibEmbeddedAllowText => 'النصية فقط';

  @override
  String get adminLibEmbeddedAllowImage => 'الصورية فقط';

  @override
  String get adminLibEmbeddedAllowNone => 'لا شيء';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'تخطي التحميل عند وجود ترجمات مضمّنة';

  @override
  String get adminLibSkipIfAudioMatches =>
      'تخطي التحميل إذا كان مسار الصوت مطابقًا للغة التحميل';

  @override
  String get adminLibRequirePerfectMatch => 'اشتراط تطابق تام للترجمة';

  @override
  String get adminLibSaveSubtitlesWithMedia => 'حفظ الترجمات في مجلدات الوسائط';

  @override
  String get adminLibChapterImageExtraction => 'استخراج صور الفصول';

  @override
  String get adminLibChapterImagesDuringScan =>
      'استخراج صور الفصول أثناء فحص المكتبة';

  @override
  String get adminLibTrickplayExtraction => 'تفعيل استخراج صور Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'استخراج صور Trickplay أثناء فحص المكتبة';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'حفظ صور Trickplay في مجلدات الوسائط';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'دمج المسلسلات الموزّعة على عدة مجلدات تلقائيًا';

  @override
  String get adminLibSeasonZeroName => 'اسم عرض الموسم صفر';

  @override
  String get adminLibLufsScan => 'تفعيل فحص LUFS لتسوية مستوى الصوت';

  @override
  String get adminLibPreferNonstandardArtist =>
      'تفضيل وسم الفنانين غير القياسي';

  @override
  String get adminLibAutoAddToCollection =>
      'إضافة الأفلام إلى المجموعات تلقائيًا';

  @override
  String get adminLibraryNameRequired => 'اسم المكتبة مطلوب';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'فشل إنشاء المكتبة: $error';
  }

  @override
  String get adminLibraryName => 'اسم المكتبة';

  @override
  String get adminSelectedPaths => 'المسارات المحددة:';

  @override
  String get adminNoPathsAdded =>
      'لم تتم إضافة أي مسارات (يمكن إضافتها لاحقًا)';

  @override
  String get adminCreateLibrary => 'إنشاء مكتبة';

  @override
  String get paths => 'المسارات:';

  @override
  String get adminDisableUser => 'تعطيل المستخدم';

  @override
  String get adminEnableUser => 'تمكين المستخدم';

  @override
  String adminDisableUserConfirm(String name) {
    return 'هل تريد تعطيل $name؟ لن يتمكنوا من تسجيل الدخول.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'تمكين $name؟ سيكونون قادرين على تسجيل الدخول مرة أخرى.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'تم تعطيل المستخدم \"$name\".';
  }

  @override
  String adminUserEnabled(String name) {
    return 'تم تمكين المستخدم \"$name\".';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'فشل تحديث سياسة المستخدم: $error';
  }

  @override
  String get adminUsersLoadFailed => 'فشل تحميل المستخدمين';

  @override
  String get adminSearchUsers => 'بحث المستخدمين';

  @override
  String get adminEditUser => 'تحرير المستخدم';

  @override
  String get adminAddUser => 'إضافة مستخدم';

  @override
  String adminUserCreateFailed(String error) {
    return 'فشل إنشاء المستخدم: $error';
  }

  @override
  String get adminCreateUser => 'إنشاء مستخدم';

  @override
  String get adminPasswordOptional => 'كلمة المرور (اختياري)';

  @override
  String get adminUsernameRequired => 'لا يمكن أن يكون اسم المستخدم فارغًا';

  @override
  String get adminNoProfileChanges => 'لا توجد تغييرات في الملف الشخصي لحفظها';

  @override
  String get adminProfileSaved => 'تم حفظ الملف الشخصي';

  @override
  String adminSaveFailed(String error) {
    return 'فشل الحفظ: $error';
  }

  @override
  String get adminPermissionsSaved => 'تم حفظ الأذونات';

  @override
  String get adminPasswordsMismatch => 'كلمات المرور غير متطابقة';

  @override
  String adminFailed(String error) {
    return 'فشل: $error';
  }

  @override
  String get adminUserLoadFailed => 'فشل تحميل المستخدم';

  @override
  String get adminBackToUsers => 'العودة إلى المستخدمين';

  @override
  String get adminSaveProfile => 'حفظ الملف الشخصي';

  @override
  String get adminDeleteUser => 'حذف المستخدم';

  @override
  String get admin => 'مسؤل';

  @override
  String get adminFullAccessWarning =>
      'يتمتع المسؤولون بحق الوصول الكامل إلى الخادم. منح بحذر.';

  @override
  String get administrator => 'المسؤول';

  @override
  String get adminHiddenUser => 'المستخدم المخفي';

  @override
  String get disabled => 'معطّل';

  @override
  String get adminAllowMediaPlayback => 'السماح بتشغيل الوسائط';

  @override
  String get adminAllowAudioTranscoding => 'السماح بتحويل الصوت';

  @override
  String get adminAllowVideoTranscoding => 'السماح بتحويل ترميز الفيديو';

  @override
  String get adminAllowRemuxing => 'السماح بإعادة التوزيع';

  @override
  String get adminForceRemoteTranscoding => 'فرض تحويل ترميز المصدر البعيد';

  @override
  String get adminAllowContentDeletion => 'السماح بحذف المحتوى';

  @override
  String get adminAllowContentDownloading => 'السماح بتنزيل المحتوى';

  @override
  String get adminAllowPublicSharing => 'السماح بالمشاركة العامة';

  @override
  String get adminAllowRemoteControl =>
      'السماح بالتحكم عن بعد للمستخدمين الآخرين';

  @override
  String get adminAllowSharedDeviceControl =>
      'السماح بالتحكم في الجهاز المشترك';

  @override
  String get adminAllowRemoteAccess => 'السماح بالوصول عن بعد';

  @override
  String get adminRemoteBitrateLimit =>
      'حد معدل البت للعميل البعيد (بت في الثانية)';

  @override
  String get adminLeaveEmptyNoLimit => 'اتركها فارغة بلا حدود';

  @override
  String get adminMaxActiveSessions => 'الحد الأقصى للجلسات النشطة';

  @override
  String get adminAllowLiveTvAccess =>
      'السماح بالوصول إلى البث التلفزيوني المباشر';

  @override
  String get adminAllowLiveTvManagement =>
      'السماح بإدارة البث التلفزيوني المباشر';

  @override
  String get adminAllowCollectionManagement => 'السماح بإدارة المجموعة';

  @override
  String get adminAllowSubtitleManagement => 'السماح بإدارة الترجمة';

  @override
  String get adminAllowLyricManagement => 'السماح بإدارة كلمات الأغاني';

  @override
  String get adminSavePermissions => 'حفظ الأذونات';

  @override
  String get adminEnableAllLibraryAccess => 'تمكين الوصول إلى كافة المكتبات';

  @override
  String get adminSaveAccess => 'حفظ الوصول';

  @override
  String get adminChangePassword => 'تغيير كلمة المرور';

  @override
  String get adminNewPassword => 'كلمة المرور الجديدة';

  @override
  String get adminConfirmPassword => 'تأكيد كلمة المرور';

  @override
  String get adminSetPassword => 'تعيين كلمة المرور';

  @override
  String get adminResetPassword => 'إعادة تعيين كلمة المرور';

  @override
  String get adminPasswordReset => 'إعادة تعيين كلمة المرور';

  @override
  String get adminPasswordUpdated => 'تم تحديث كلمة المرور';

  @override
  String get adminUserSettings => 'إعدادات المستخدم';

  @override
  String get adminLibraryAccess => 'الوصول إلى المكتبة';

  @override
  String get adminDeviceAndChannelAccess => 'الوصول إلى الجهاز والقناة';

  @override
  String get adminEnableAllDevices => 'تمكين الوصول إلى كافة الأجهزة';

  @override
  String get adminEnableAllChannels => 'تمكين الوصول إلى كافة القنوات';

  @override
  String get adminParentalControl => 'الرقابة الأبوية';

  @override
  String get adminMaxParentalRating => 'الحد الأقصى المسموح به للتصنيف العمري';

  @override
  String get adminMaxParentalRatingHint =>
      'سيُخفى المحتوى ذو التصنيف الأعلى عن هذا المستخدم.';

  @override
  String get adminParentalRatingNone => 'لا شيء';

  @override
  String get adminBlockUnratedItems =>
      'حظر العناصر التي لا تحمل معلومات تصنيف أو التي تحمل تصنيفًا غير معروف';

  @override
  String get adminUnratedBook => 'الكتب';

  @override
  String get adminUnratedChannelContent => 'القنوات';

  @override
  String get adminUnratedLiveTvChannel => 'البث التلفزيوني المباشر';

  @override
  String get adminUnratedMovie => 'الأفلام';

  @override
  String get adminUnratedMusic => 'الموسيقى';

  @override
  String get adminUnratedTrailer => 'الإعلانات التشويقية';

  @override
  String get adminUnratedSeries => 'المسلسلات';

  @override
  String get adminAccessSchedules => 'جداول الوصول';

  @override
  String get adminAccessSchedulesHint =>
      'السماح بالوصول خلال الأوقات المجدولة أدناه فقط. يُسمح بالوصول طوال اليوم عند عدم ضبط أي جدول.';

  @override
  String get adminAddSchedule => 'إضافة جدول';

  @override
  String get adminScheduleDay => 'اليوم';

  @override
  String get adminScheduleStart => 'البداية';

  @override
  String get adminScheduleEnd => 'النهاية';

  @override
  String get adminDayEveryday => 'كل يوم';

  @override
  String get adminDayWeekday => 'أيام الأسبوع';

  @override
  String get adminDayWeekend => 'عطلة نهاية الأسبوع';

  @override
  String get adminDaySunday => 'الأحد';

  @override
  String get adminDayMonday => 'الاثنين';

  @override
  String get adminDayTuesday => 'الثلاثاء';

  @override
  String get adminDayWednesday => 'الأربعاء';

  @override
  String get adminDayThursday => 'الخميس';

  @override
  String get adminDayFriday => 'الجمعة';

  @override
  String get adminDaySaturday => 'السبت';

  @override
  String get adminAllowedTags => 'الوسوم المسموح بها';

  @override
  String get adminAllowedTagsHint =>
      'يُعرض المحتوى الذي يحمل هذه الوسوم فقط. اتركه فارغًا للسماح بالكل.';

  @override
  String get adminBlockedTags => 'الوسوم المحظورة';

  @override
  String get adminBlockedTagsHint =>
      'يُخفى المحتوى الذي يحمل هذه الوسوم عن هذا المستخدم.';

  @override
  String get adminAddTag => 'إضافة وسم';

  @override
  String get adminEnabledDevices => 'الأجهزة المُفعّلة';

  @override
  String get adminEnabledChannels => 'القنوات المُفعّلة';

  @override
  String get adminAuthProvider => 'موفّر المصادقة';

  @override
  String get adminPasswordResetProvider => 'موفّر إعادة تعيين كلمة المرور';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'الحد الأقصى لمحاولات تسجيل الدخول الفاشلة قبل الحظر';

  @override
  String get adminLoginAttemptsHint =>
      'اضبطها على 0 للقيمة الافتراضية، أو على -1 لتعطيل الحظر.';

  @override
  String get adminSyncPlayAccess => 'الوصول إلى SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'السماح بإنشاء المجموعات والانضمام إليها';

  @override
  String get adminSyncPlayJoin => 'السماح بالانضمام إلى المجموعات';

  @override
  String get adminSyncPlayNone => 'لا يوجد وصول';

  @override
  String get adminContentDeletionFolders => 'السماح بحذف المحتوى من';

  @override
  String get adminResetPasswordWarning =>
      'سيؤدي هذا إلى إزالة كلمة المرور. سيتمكن المستخدم من تسجيل الدخول بدون كلمة مرور.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'قام الخادم بإرجاع HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'هل أنت متأكد أنك تريد حذف $name؟';
  }

  @override
  String adminUserDeleted(String name) {
    return 'تم حذف المستخدم \"$name\".';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'فشل حذف المستخدم: $error';
  }

  @override
  String get adminCreateApiKey => 'إنشاء مفتاح API';

  @override
  String get adminAppName => 'اسم التطبيق';

  @override
  String get adminApiKeyCreated => 'تم إنشاء مفتاح API';

  @override
  String get adminApiKeyCreatedNoToken =>
      'تم إنشاء المفتاح بنجاح. لم يُرجع الخادم الرمز المميز. تحقق من مفاتيح واجهة برمجة تطبيقات الخادم.';

  @override
  String get adminKeyCopied => 'تم نسخ المفتاح إلى الحافظة';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'فشل في إنشاء المفتاح: $error';
  }

  @override
  String get adminKeyTokenMissing => 'رمز المفتاح مفقود من استجابة الخادم';

  @override
  String get adminRevokeApiKey => 'إبطال مفتاح API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'إبطال مفتاح $name؟';
  }

  @override
  String get adminApiKeyRevoked => 'تم إبطال مفتاح API';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'فشل في إبطال المفتاح: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'فشل تحميل مفاتيح API';

  @override
  String get adminApiKeysTitle => 'مفاتيح واجهة برمجة التطبيقات';

  @override
  String get adminCreateKey => 'إنشاء مفتاح';

  @override
  String get adminNoApiKeys => 'لم يتم العثور على مفاتيح API';

  @override
  String get adminUnknownApp => 'تطبيق غير معروف';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'الرمز المميز: $token\\nتم الإنشاء: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'إنشاء نسخة احتياطية';

  @override
  String get adminBackupInclude => 'اختر ما تريد تضمينه في النسخة الاحتياطية.';

  @override
  String get adminBackupDatabase => 'قاعدة البيانات';

  @override
  String get adminBackupDatabaseAlways => 'مُضمّنة دائمًا';

  @override
  String get adminBackupMetadata => 'البيانات الوصفية';

  @override
  String get adminBackupSubtitles => 'الترجمات';

  @override
  String get adminBackupTrickplay => 'صور Trickplay';

  @override
  String get adminCreatingBackup => 'جارٍ إنشاء نسخة احتياطية...';

  @override
  String get adminBackupCreated => 'تم إنشاء النسخة الاحتياطية بنجاح';

  @override
  String adminBackupCreateFailed(String error) {
    return 'فشل في إنشاء نسخة احتياطية: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'مسار النسخ الاحتياطي مفقود في استجابة الخادم';

  @override
  String adminBackupManifest(String name) {
    return 'البيان: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'فشل تحميل البيان: $error';
  }

  @override
  String get adminConfirmRestore => 'تأكيد الاستعادة';

  @override
  String get adminRestoringBackup => 'جارٍ استعادة النسخة الاحتياطية...';

  @override
  String adminRestoreFailed(String error) {
    return 'فشلت استعادة النسخة الاحتياطية: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'فشل تحميل النسخ الاحتياطية';

  @override
  String get adminCreateBackup => 'إنشاء نسخة احتياطية';

  @override
  String get adminNoBackups => 'لم يتم العثور على نسخ احتياطية';

  @override
  String get adminViewDetails => 'عرض التفاصيل';

  @override
  String get restore => 'يعيد';

  @override
  String get adminLogsLoadFailed => 'فشل تحميل سجلات الخادم';

  @override
  String get adminNoLogFiles => 'لم يتم العثور على ملفات السجل';

  @override
  String get adminLogCopied => 'تم نسخ السجل إلى الحافظة';

  @override
  String get adminSaveLogFile => 'حفظ ملف السجل';

  @override
  String adminSavedTo(String path) {
    return 'تم الحفظ في $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'فشل حفظ الملف: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'فشل التحميل $fileName';
  }

  @override
  String get adminSearchInLog => 'البحث في السجل';

  @override
  String get adminNoMatchingLines => 'لا توجد خطوط مطابقة';

  @override
  String adminTasksLoadFailed(String error) {
    return 'فشل تحميل المهام: $error';
  }

  @override
  String get adminNoScheduledTasks => 'لم يتم العثور على مهام مجدولة';

  @override
  String get adminNoTasksMatchFilter =>
      'لا توجد مهام تتطابق مع عامل التصفية الحالي';

  @override
  String adminTaskStartFailed(String error) {
    return 'فشل بدء المهمة: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'فشل في إيقاف المهمة: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'فشل تحميل المهمة: $error';
  }

  @override
  String get adminRunNow => 'تشغيل الآن';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'فشلت إزالة المشغل: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'فشلت إضافة المشغل: $error';
  }

  @override
  String get adminLastExecution => 'التنفيذ الأخير';

  @override
  String get adminTriggers => 'المشغلات';

  @override
  String get adminAddTrigger => 'إضافة الزناد';

  @override
  String get adminNoTriggers => 'لم يتم تكوين مشغلات';

  @override
  String get adminTriggerType => 'نوع الزناد';

  @override
  String get adminTimeLimit => 'الحد الزمني (اختياري)';

  @override
  String get adminNoLimit => 'لا يوجد حد';

  @override
  String adminHours(String hours) {
    return '$hours ساعة (ساعات)';
  }

  @override
  String get adminDayOfWeek => 'يوم من الأسبوع';

  @override
  String get adminSearchPlugins => 'بحث في الإضافات...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'فشل تبديل المكون الإضافي: $error';
  }

  @override
  String get adminUninstallPlugin => 'إلغاء تثبيت البرنامج المساعد';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'هل أنت متأكد أنك تريد إلغاء تثبيت \"$name\"؟';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'فشل إلغاء تثبيت البرنامج المساعد: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'فشل تثبيت الحزمة: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'فشل تثبيت التحديث: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'فشل تحميل المكونات الإضافية: $error';
  }

  @override
  String get adminNoPluginsMatchSearch => 'لا توجد مكونات إضافية تطابق بحثك';

  @override
  String get adminNoPluginsInstalled => 'لم يتم تثبيت أي مكونات إضافية';

  @override
  String adminInstallUpdate(String version) {
    return 'تثبيت التحديث (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'فشل تحميل الكتالوج: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'لا توجد حزم تطابق بحثك';

  @override
  String get adminNoPackagesAvailable => 'لا توجد حزم متاحة';

  @override
  String get adminExperimentalIntegration => 'التكامل التجريبي';

  @override
  String get adminExperimentalWarning =>
      'لا يزال تكامل إعدادات البرنامج المساعد تجريبيًا. قد لا يتم عرض بعض صفحات الإعدادات بشكل صحيح.';

  @override
  String get continueAction => 'يكمل';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'ستتم إزالة \"$name\" بعد إعادة تشغيل الخادم';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'فشل إلغاء التثبيت: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'جارٍ تحديث \"$name\" إلى v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'غير قادر على فتح الإعدادات: رمز المصادقة مفقود.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'فشل تحميل البرنامج المساعد: $error';
  }

  @override
  String get adminPluginNotFound => 'لم يتم العثور على البرنامج المساعد';

  @override
  String adminPluginVersion(String version) {
    return 'الإصدار $version';
  }

  @override
  String get adminEnablePlugin => 'تمكين البرنامج المساعد';

  @override
  String get adminPluginSettingsPage => 'صفحة إعدادات البرنامج المساعد';

  @override
  String get adminRevisionHistory => 'تاريخ المراجعة';

  @override
  String get adminNoChangelog => 'لا يوجد سجل التغيير متاح.';

  @override
  String get adminRemoveRepository => 'إزالة المستودع';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'هل أنت متأكد من أنك تريد إزالة \"$name\"؟';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'فشل في حفظ المستودعات: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'فشل تحميل المستودعات: $error';
  }

  @override
  String get adminRepositoryNameHint => 'على سبيل المثال Jellyfin مستقر';

  @override
  String get adminRepositoryUrl => 'عنوان URL للمستودع';

  @override
  String get adminAddEntry => 'إضافة إدخال';

  @override
  String get adminInvalidUrl => 'عنوان URL غير صالح';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'غير قادر على تحميل إعدادات البرنامج المساعد: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'لا يمكن فتح $uri';
  }

  @override
  String get adminOpenInBrowser => 'فتح في المتصفح';

  @override
  String get adminOpenExternally => 'مفتوح خارجيا';

  @override
  String get adminGeneralSettings => 'الإعدادات العامة';

  @override
  String get adminServerName => 'اسم الخادم';

  @override
  String get adminPreferredMetadataCountry => 'بلد البيانات الوصفية المفضل';

  @override
  String get adminCachePath => 'مسار ذاكرة التخزين المؤقت';

  @override
  String get adminMetadataPath => 'مسار البيانات الوصفية';

  @override
  String get adminLibraryScanConcurrency => 'مكتبة المسح التزامن';

  @override
  String get adminParallelImageEncodingLimit => 'حد ترميز الصور المتوازية';

  @override
  String get adminSlowResponseThreshold =>
      'عتبة الاستجابة البطيئة (مللي ثانية)';

  @override
  String get adminBrandingSaved => 'تم حفظ إعدادات العلامة التجارية';

  @override
  String get adminBrandingLoadFailed => 'فشل تحميل إعدادات العلامة التجارية';

  @override
  String get adminLoginDisclaimer => 'إخلاء المسؤولية عن تسجيل الدخول';

  @override
  String get adminLoginDisclaimerHint => 'يتم عرض HTML أسفل نموذج تسجيل الدخول';

  @override
  String get adminCustomCss => 'CSS مخصص';

  @override
  String get adminCustomCssHint => 'يتم تطبيق CSS المخصص على واجهة الويب';

  @override
  String get adminEnableSplashScreen => 'تمكين شاشة البداية';

  @override
  String get adminStreamingSaved => 'تم حفظ إعدادات البث';

  @override
  String get adminStreamingLoadFailed => 'فشل تحميل إعدادات البث';

  @override
  String get adminStreamingDescription =>
      'قم بتعيين حدود معدل البت المتدفق العالمي للاتصالات البعيدة.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'الحد الأقصى لمعدل البت للعميل البعيد (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'اتركه فارغًا أو 0 لعدد غير محدود';

  @override
  String get adminPlaybackSaved => 'تم حفظ إعدادات التشغيل';

  @override
  String get adminPlaybackLoadFailed => 'فشل تحميل إعدادات التشغيل';

  @override
  String get adminPlaybackTranscoding => 'تشغيل / تحويل الترميز';

  @override
  String get adminHardwareAcceleration => 'تسريع الأجهزة';

  @override
  String get adminVaapiDevice => 'جهاز VA-API';

  @override
  String get adminEnableHardwareEncoding => 'تمكين ترميز الأجهزة';

  @override
  String get adminEnableHardwareDecoding => 'تمكين فك تشفير الأجهزة لـ:';

  @override
  String get adminEncodingThreads => 'خيوط الترميز';

  @override
  String get adminAutomatic => '0 = تلقائي';

  @override
  String get adminTranscodingTempPath => 'تحويل مسار درجة الحرارة';

  @override
  String get adminEnableFallbackFont => 'تمكين الخط الاحتياطي';

  @override
  String get adminFallbackFontPath => 'مسار الخط الاحتياطي';

  @override
  String get adminAllowSegmentDeletion => 'السماح بحذف المقطع';

  @override
  String get adminSegmentKeepSeconds => 'الاحتفاظ بالمقطع (ثواني)';

  @override
  String get adminThrottleBuffering => 'خنق التخزين المؤقت';

  @override
  String get adminTrickplaySaved => 'تم حفظ إعدادات Trickplay';

  @override
  String get adminTrickplayLoadFailed => 'فشل تحميل إعدادات Trickplay';

  @override
  String get adminEnableHardwareAcceleration => 'تمكين تسريع الأجهزة';

  @override
  String get adminEnableKeyFrameExtraction =>
      'تمكين استخراج الإطار الرئيسي فقط';

  @override
  String get adminKeyFrameSubtitle => 'أسرع ولكن دقة أقل';

  @override
  String get adminScanBehavior => 'سلوك المسح';

  @override
  String get adminProcessPriority => 'أولوية العملية';

  @override
  String get adminImageSettings => 'إعدادات الصورة';

  @override
  String get adminIntervalMs => 'الفاصل الزمني (مللي ثانية)';

  @override
  String get adminCaptureFrameSubtitle => 'كم مرة لالتقاط الإطارات';

  @override
  String get adminWidthResolutions => 'قرارات العرض';

  @override
  String get adminTileWidth => 'عرض البلاط';

  @override
  String get adminTileHeight => 'ارتفاع البلاط';

  @override
  String get adminQualitySubtitle => 'القيم الأقل = جودة أفضل وملفات أكبر';

  @override
  String get adminProcessThreads => 'المواضيع العملية';

  @override
  String get adminResumeSaved => 'تم حفظ إعدادات السيرة الذاتية';

  @override
  String get adminResumeLoadFailed => 'فشل تحميل إعدادات السيرة الذاتية';

  @override
  String get adminResumeDescription =>
      'قم بالتكوين عندما يجب وضع علامة على المحتوى على أنه تم تشغيله جزئيًا أو تم تشغيله بالكامل.';

  @override
  String get adminMinResumePercentage => 'الحد الأدنى لنسبة السيرة الذاتية';

  @override
  String get adminMinResumeSubtitle =>
      'يجب تشغيل المحتوى بعد هذه النسبة لحفظ التقدم';

  @override
  String get adminMaxResumePercentage => 'الحد الأقصى لنسبة السيرة الذاتية';

  @override
  String get adminMaxResumeSubtitle =>
      'يعتبر المحتوى مشغلاً بالكامل بعد هذه النسبة';

  @override
  String get adminMinResumeDuration => 'الحد الأدنى لمدة الاستئناف (ثواني)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'العناصر الأقصر من هذا غير قابلة للاستئناف';

  @override
  String get audiobooks => 'كتب صوتية';

  @override
  String get adminMinAudiobookResume =>
      'الحد الأدنى لنسبة استئناف الكتب الصوتية';

  @override
  String get adminMaxAudiobookResume =>
      'الحد الأقصى لنسبة استئناف الكتب الصوتية';

  @override
  String get adminNetworkingSaved =>
      'تم حفظ إعدادات الشبكة. قد تكون هناك حاجة لإعادة تشغيل الخادم.';

  @override
  String get adminNetworkingLoadFailed => 'فشل تحميل إعدادات الشبكة';

  @override
  String get adminNetworkingWarning =>
      'قد تتطلب التغييرات في إعدادات الشبكة إعادة تشغيل الخادم.';

  @override
  String get adminEnableRemoteAccess => 'تمكين الوصول عن بعد';

  @override
  String get ports => 'الموانئ';

  @override
  String get adminHttpPort => 'منفذ HTTP';

  @override
  String get adminHttpsPort => 'منفذ HTTPS';

  @override
  String get adminPublicHttpsPort => 'منفذ HTTPS العام';

  @override
  String get adminBaseUrl => 'عنوان URL الأساسي';

  @override
  String get adminBaseUrlHint => 'على سبيل المثال /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'تمكين HTTPS';

  @override
  String get adminLocalNetwork => 'الشبكة المحلية';

  @override
  String get adminLocalNetworkAddresses => 'عناوين الشبكة المحلية';

  @override
  String get adminKnownProxies => 'الوكلاء المعروفون';

  @override
  String get adminRemoteIpFilter => 'مرشح IP البعيد';

  @override
  String get adminRemoteIpFilterEntries => 'مرشح IP البعيد';

  @override
  String get adminCertificatePath => 'مسار الشهادة';

  @override
  String get whitelist => 'القائمة البيضاء';

  @override
  String get blacklist => 'القائمة السوداء';

  @override
  String get notSet => 'لم يتم ضبطه';

  @override
  String get adminMetadataSaved => 'تم حفظ البيانات التعريفية';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'فشل تحميل البيانات التعريفية: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'فشل حفظ البيانات التعريفية: $error';
  }

  @override
  String get adminRefreshMetadata => 'تحديث البيانات الوصفية';

  @override
  String get recursive => 'عودي';

  @override
  String get adminReplaceAllMetadata => 'استبدال كافة البيانات الوصفية';

  @override
  String get adminReplaceAllImages => 'استبدال جميع الصور';

  @override
  String get adminMetadataRefreshRequested => 'تم طلب تحديث بيانات التعريف';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'فشل تحديث البيانات التعريفية: $error';
  }

  @override
  String get adminNoRemoteMatches => 'لم يتم العثور على تطابقات بعيدة';

  @override
  String get adminRemoteResults => 'النتائج عن بعد';

  @override
  String get adminRemoteMetadataApplied => 'تم تطبيق بيانات التعريف عن بعد';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'فشل البحث عن بعد: $error';
  }

  @override
  String get adminUpdateContentType => 'تحديث نوع المحتوى';

  @override
  String get adminContentType => 'نوع المحتوى';

  @override
  String get adminContentTypeUpdated => 'تم تحديث نوع المحتوى';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'فشل تحديث نوع المحتوى: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed => 'فشل تحميل محرر بيانات التعريف';

  @override
  String get adminNoPeopleEntries => 'لا توجد إدخالات الناس';

  @override
  String get adminNoExternalIds => 'لا توجد معرفات خارجية متاحة';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType تم تحديث الصورة';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'فشل تنزيل الصورة: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'تنسيق الصورة غير مدعوم';

  @override
  String get adminImageReadFailed => 'فشل في قراءة الصورة المحددة';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType تم تحميل الصورة';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'فشل تحميل الصورة: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'احذف الصورة $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType تم حذف الصورة';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'فشل حذف الصورة: $error';
  }

  @override
  String get adminAllProviders => 'جميع مقدمي الخدمة';

  @override
  String get adminNoRemoteImages => 'لم يتم العثور على صور عن بعد';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'فشل اكتشاف الموالف: $error';
  }

  @override
  String get adminAddTuner => 'أضف موالف';

  @override
  String get adminEditTuner => 'تعديل الموالف';

  @override
  String get adminTunerTypeM3u => 'موالف M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'ملف أو URL';

  @override
  String get adminTunerIpAddress => 'عنوان IP للموالف';

  @override
  String get adminTunerFriendlyName => 'الاسم الظاهر';

  @override
  String get adminTunerUserAgent => 'وكيل المستخدم';

  @override
  String get adminTunerCount => 'حد الاتصالات المتزامنة';

  @override
  String get adminTunerCountHelp =>
      'الحد الأقصى لعدد عمليات البث التي يسمح بها الموالف في وقت واحد. اضبطه على 0 لجعله بلا حدود.';

  @override
  String get adminTunerFallbackBitrate => 'الحد الأقصى الاحتياطي لمعدل بت البث';

  @override
  String get adminTunerImportFavoritesOnly => 'استيراد القنوات المفضلة فقط';

  @override
  String get adminTunerAllowHwTranscoding => 'السماح بتحويل الشفرة بالعتاد';

  @override
  String get adminTunerAllowFmp4 => 'السماح بحاوية تحويل الشفرة fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'السماح بمشاركة البث';

  @override
  String get adminTunerEnableStreamLooping => 'تفعيل تكرار البث';

  @override
  String get adminTunerIgnoreDts => 'تجاهل DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'قراءة المُدخل بمعدل الإطارات الأصلي';

  @override
  String get adminEditProvider => 'تعديل الموفّر';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'ملف أو URL';

  @override
  String get adminXmltvMoviePrefix => 'بادئة الأفلام';

  @override
  String get adminXmltvMovieCategories => 'فئات الأفلام';

  @override
  String get adminXmltvCategoriesHelp =>
      'افصل بين الفئات المتعددة بشَرطة عمودية.';

  @override
  String get adminXmltvKidsCategories => 'فئات الأطفال';

  @override
  String get adminXmltvNewsCategories => 'فئات الأخبار';

  @override
  String get adminXmltvSportsCategories => 'فئات الرياضة';

  @override
  String get adminSdUsername => 'اسم المستخدم';

  @override
  String get adminSdPassword => 'كلمة المرور';

  @override
  String get adminSdCountry => 'الدولة';

  @override
  String get adminSdCountrySelect => 'اختر دولة';

  @override
  String get adminSdPostalCode => 'الرمز البريدي';

  @override
  String get adminSdGetListings => 'جلب القوائم';

  @override
  String get adminSdListings => 'القوائم';

  @override
  String get adminEnableAllTuners => 'تفعيل جميع الموالفات';

  @override
  String get adminTunerType => 'نوع الموالف';

  @override
  String get adminTunerAdded => 'وأضاف موالف';

  @override
  String adminTunerAddFailed(String error) {
    return 'فشلت إضافة الموالف: $error';
  }

  @override
  String get adminAddGuideProvider => 'إضافة موفر الدليل';

  @override
  String get adminProviderType => 'نوع المزود';

  @override
  String get adminProviderAdded => 'تمت إضافة المزود';

  @override
  String adminProviderAddFailed(String error) {
    return 'فشلت إضافة الموفر: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'فشلت إزالة الموالف: $error';
  }

  @override
  String get adminTunerResetRequested => 'تم طلب إعادة ضبط الموالف';

  @override
  String adminTunerResetFailed(String error) {
    return 'فشلت إعادة ضبط الموالف: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'لا يدعم هذا النوع من الموالفات إعادة الضبط.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'فشلت إزالة الموفر: $error';
  }

  @override
  String get adminRecordingSettings => 'إعدادات التسجيل';

  @override
  String get adminPrePadding => 'الحشو المسبق (دقائق)';

  @override
  String get adminPostPadding => 'ما بعد الحشو (دقائق)';

  @override
  String get adminRecordingPath => 'مسار التسجيل';

  @override
  String get adminSeriesRecordingPath => 'مسار تسجيل السلسلة';

  @override
  String get adminMovieRecordingPath => 'مسار تسجيل الأفلام';

  @override
  String get adminGuideDays => 'أيام بيانات الدليل';

  @override
  String get adminGuideDaysAuto => 'تلقائي';

  @override
  String adminGuideDaysValue(int days) {
    return '$days يومًا';
  }

  @override
  String get adminRecordingPostProcessor => 'مسار تطبيق المعالجة اللاحقة';

  @override
  String get adminRecordingPostProcessorArgs => 'معاملات المعالج اللاحق';

  @override
  String get adminSaveRecordingNfo => 'حفظ بيانات NFO الوصفية للتسجيلات';

  @override
  String get adminSaveRecordingImages => 'حفظ صور التسجيلات';

  @override
  String get adminLiveTvSectionTiming => 'التوقيت';

  @override
  String get adminLiveTvSectionPaths => 'مسارات التسجيل';

  @override
  String get adminLiveTvSectionPostProcessing => 'المعالجة اللاحقة';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'بيانات الدليل: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'تم حفظ إعدادات التسجيل';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'فشل حفظ الإعدادات: $error';
  }

  @override
  String get adminSetChannelMappings => 'تعيين تعيينات القناة';

  @override
  String get adminMappingJson => 'رسم الخرائط JSON';

  @override
  String get adminMappingJsonHint => 'على سبيل المثال: تعيينات حمولة JSON';

  @override
  String get adminChannelMappingsUpdated => 'تم تحديث تعيينات القناة';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'فشل تحديث التعيينات: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'فشل تحميل إدارة البث التلفزيوني المباشر';

  @override
  String get adminTunerDevices => 'أجهزة الموالف';

  @override
  String get adminNoTunerHosts => 'لم يتم تكوين مضيفي الموالف';

  @override
  String get adminGuideProviders => 'مقدمو الدليل';

  @override
  String get adminRefreshGuideData => 'تحديث بيانات الدليل';

  @override
  String get adminGuideRefreshStarted => 'بدأ تحديث بيانات الدليل';

  @override
  String get adminGuideRefreshUnavailable =>
      'مهمة تحديث الدليل غير متوفرة على هذا الخادم.';

  @override
  String get adminAddProvider => 'إضافة موفر';

  @override
  String get adminNoListingProviders => 'لم يتم تكوين أي موفري بيانات';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'مسار التسجيل: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'مسار السلسلة: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'الحشو المسبق: $minutes دقيقة';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'ما بعد الحشو: $minutes دقيقة';
  }

  @override
  String get adminTunerDiscovery => 'اكتشاف موالف';

  @override
  String get adminChannelMappings => 'تعيينات القناة';

  @override
  String get adminNoDiscoveredTuners => 'لم يتم اكتشاف موالفات بعد';

  @override
  String get adminSettingsSaved => 'تم حفظ الإعدادات';

  @override
  String get adminBackupsNotAvailable =>
      'النسخ الاحتياطية غير متوفرة على بناء هذا الخادم.';

  @override
  String get adminRestoreWarning1 =>
      'ستؤدي الاستعادة إلى استبدال كافة بيانات الخادم الحالية بالبيانات الاحتياطية.';

  @override
  String get adminRestoreWarning2 =>
      'سيتم الكتابة فوق إعدادات الخادم الحالية والمستخدمين وبيانات المكتبة.';

  @override
  String get adminRestoreWarning3 => 'سيتم إعادة تشغيل الخادم بعد الاستعادة.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'هل تريد استعادة النسخة الاحتياطية $name الآن؟';
  }

  @override
  String get adminRestoreRequested =>
      'تم طلب الاستعادة. قد تؤدي إعادة تشغيل الخادم إلى قطع اتصال هذه الجلسة.';

  @override
  String get adminBackupsTitle => 'النسخ الاحتياطية';

  @override
  String get adminUnknownDate => 'تاريخ غير معروف';

  @override
  String get adminUnnamedBackup => 'نسخة احتياطية بدون اسم';

  @override
  String get adminLiveTvNotAvailable =>
      'إدارة البث التلفزيوني المباشر غير متوفرة في إصدار الخادم هذا.';

  @override
  String get adminLiveTvTitle => 'إدارة البث التلفزيوني المباشر';

  @override
  String get adminApply => 'تطبيق';

  @override
  String get adminNotSet => 'لم يتم ضبطه';

  @override
  String get adminReset => 'إعادة تعيين';

  @override
  String get adminLogsTitle => 'سجلات الخادم';

  @override
  String get adminLogsNewestFirst => 'الأحدث أولا';

  @override
  String get adminLogsOldestFirst => 'الأقدم أولاً';

  @override
  String get adminLogsJustNow => 'الآن';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutesم مضت';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours منذ ساعة';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d مضت';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'فشل التحميل $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count يطابق';
  }

  @override
  String get adminLogViewerNoMatches => 'لا توجد خطوط مطابقة';

  @override
  String get adminMetadataEditorTitle => 'محرر البيانات الوصفية';

  @override
  String get adminMetadataIdentify => 'تحديد الهوية';

  @override
  String get adminMetadataType => 'يكتب';

  @override
  String get adminMetadataDetails => 'تفاصيل';

  @override
  String get adminMetadataExternalIds => 'معرفات خارجية';

  @override
  String get adminMetadataImages => 'الصور';

  @override
  String get adminMetadataFieldTitle => 'العنوان';

  @override
  String get adminMetadataFieldSortTitle => 'فرز العنوان';

  @override
  String get adminMetadataFieldOriginalTitle => 'العنوان الأصلي';

  @override
  String get adminMetadataFieldPremiereDate => 'تاريخ العرض الأول (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'تاريخ الانتهاء (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'سنة الإنتاج';

  @override
  String get adminMetadataFieldOfficialRating => 'التقييم الرسمي';

  @override
  String get adminMetadataFieldCommunityRating => 'تصنيف المجتمع';

  @override
  String get adminMetadataFieldCriticRating => 'تصنيف الناقد';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'سطر الوصف';

  @override
  String get adminMetadataFieldOverview => 'ملخص';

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
  String get adminMetadataGenres => 'الأنواع';

  @override
  String get adminMetadataTags => 'العلامات';

  @override
  String get adminMetadataStudios => 'استوديوهات';

  @override
  String get adminMetadataPeople => 'الناس';

  @override
  String get adminMetadataAddGenre => 'أضف النوع';

  @override
  String get adminMetadataAddTag => 'إضافة علامة';

  @override
  String get adminMetadataAddStudio => 'أضف الاستوديو';

  @override
  String get adminMetadataAddPerson => 'إضافة شخص';

  @override
  String get adminMetadataEditPerson => 'تحرير الشخص';

  @override
  String get adminMetadataRole => 'دور';

  @override
  String get adminMetadataImagePrimary => 'أساسي';

  @override
  String get adminMetadataImageBackdrop => 'الخلفية';

  @override
  String get adminMetadataImageLogo => 'الشعار';

  @override
  String get adminMetadataImageBanner => 'راية';

  @override
  String get adminMetadataImageThumb => 'إبهام';

  @override
  String get adminMetadataRecursive => 'عودي';

  @override
  String get adminMetadataProvider => 'مزود';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType تم تحديث الصورة';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType تم تحميل الصورة';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType تم حذف الصورة';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'فشل تنزيل الصورة: $error';
  }

  @override
  String get adminMetadataImageReadFailed => 'فشل في قراءة الصورة المحددة';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'فشل تحميل الصورة: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'احذف الصورة $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'يؤدي هذا إلى إزالة الصورة الحالية من العنصر.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'فشل حذف الصورة: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'اختر صورة $imageType';
  }

  @override
  String get adminMetadataUpload => 'رفع';

  @override
  String get adminMetadataUpdate => 'تحديث';

  @override
  String get adminMetadataRemoteImage => 'الصورة عن بعد';

  @override
  String get adminPluginsInstalled => 'تم التثبيت';

  @override
  String get adminPluginsCatalog => 'كتالوج';

  @override
  String get adminPluginsActive => 'نشيط';

  @override
  String get adminPluginsRestart => 'إعادة تشغيل';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults => 'لا توجد مكونات إضافية تطابق بحثك';

  @override
  String get adminPluginsNoneInstalled => 'لم يتم تثبيت أي مكونات إضافية';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'التحديث متاح: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'التحديث متاح';

  @override
  String get adminPluginsPendingRemoval =>
      'في انتظار الإزالة بعد إعادة التشغيل';

  @override
  String get adminPluginsChangesPending => 'التغييرات في انتظار إعادة التشغيل';

  @override
  String get adminPluginsEnable => 'يُمكَِن';

  @override
  String get adminPluginsDisable => 'إبطال';

  @override
  String get adminPluginsInstallUpdate => 'تثبيت التحديث';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'تثبيت التحديث (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults => 'لا توجد حزم تطابق بحثك';

  @override
  String get adminPluginsCatalogEmpty => 'لا توجد حزم متاحة';

  @override
  String adminPluginsInstalling(String name) {
    return 'يتم الآن تثبيت \"$name\"...';
  }

  @override
  String get adminPluginDetailExperimental => 'التكامل التجريبي';

  @override
  String get adminPluginDetailExperimentalContent =>
      'لا يزال تكامل إعدادات البرنامج المساعد تجريبيًا. قد لا يتم عرض بعض الحقول أو التخطيطات بشكل صحيح حتى الآن.';

  @override
  String get adminPluginDetailToggle404 =>
      'فشل في تبديل البرنامج المساعد. تعذر على الخادم العثور على إصدار البرنامج المساعد هذا. حاول تحديث المكونات الإضافية، ثم أعد المحاولة.';

  @override
  String get adminPluginDetailToggleDioError =>
      'فشل في تبديل البرنامج المساعد. يرجى التحقق من سجلات الخادم للحصول على التفاصيل.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name الإعدادات';
  }

  @override
  String get adminPluginDetailDetails => 'تفاصيل';

  @override
  String get adminPluginDetailDeveloper => 'المطور';

  @override
  String get adminPluginDetailRepository => 'مستودع';

  @override
  String get adminPluginDetailBundled => 'المجمعة';

  @override
  String get adminPluginDetailEnablePlugin => 'تمكين البرنامج المساعد';

  @override
  String get adminPluginDetailRestartRequired =>
      'يلزم إعادة تشغيل الخادم حتى تدخل التغييرات حيز التنفيذ.';

  @override
  String get adminPluginDetailRemovalPending =>
      'ستتم إزالة هذا البرنامج المساعد بعد إعادة تشغيل الخادم.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'لقد حدث خلل في هذا البرنامج المساعد وقد لا يعمل بشكل صحيح.';

  @override
  String get adminPluginDetailNotSupported =>
      'هذا البرنامج المساعد غير مدعوم من قبل إصدار الخادم الحالي.';

  @override
  String get adminPluginDetailSuperseded =>
      'تم استبدال هذا البرنامج المساعد بإصدار أحدث.';

  @override
  String adminReposLoadFailed(String error) {
    return 'فشل تحميل المستودعات: $error';
  }

  @override
  String get adminReposRemoveTitle => 'إزالة المستودع';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'هل أنت متأكد من أنك تريد إزالة \"$name\"؟';
  }

  @override
  String get adminReposRemove => 'إزالة';

  @override
  String adminReposSaveFailed(String error) {
    return 'فشل في حفظ المستودعات: $error';
  }

  @override
  String get adminReposEmpty => 'لم يتم تكوين أي مستودعات';

  @override
  String get adminReposEmptySubtitle =>
      'أضف مستودعًا لتصفح المكونات الإضافية المتاحة';

  @override
  String get adminReposUnnamed => '(غير مسمى)';

  @override
  String get adminReposEditTitle => 'تحرير المستودع';

  @override
  String get adminReposAddTitle => 'إضافة مستودع';

  @override
  String get adminReposUrl => 'عنوان URL للمستودع';

  @override
  String get adminReposNameHint => 'على سبيل المثال Jellyfin مستقر';

  @override
  String get adminPluginSettingsInvalidUrl => 'عنوان URL غير صالح';

  @override
  String get adminGeneralSettingsTitle => 'الإعدادات العامة';

  @override
  String get adminGeneralMetadataLanguage => 'لغة البيانات الوصفية المفضلة';

  @override
  String get adminGeneralMetadataLanguageHint =>
      'على سبيل المثال أون، دي، الاب';

  @override
  String get adminGeneralMetadataCountry => 'بلد البيانات الوصفية المفضل';

  @override
  String get adminGeneralMetadataCountryHint =>
      'على سبيل المثال الولايات المتحدة، ألمانيا، فرنسا';

  @override
  String get adminGeneralLibraryScanConcurrency => 'مكتبة المسح التزامن';

  @override
  String get adminGeneralImageEncodingLimit => 'حد ترميز الصور المتوازية';

  @override
  String get adminUnknownError => 'خطأ غير معروف';

  @override
  String get adminBrowse => 'تصفح';

  @override
  String get adminCloseBrowser => 'إغلاق المتصفح';

  @override
  String get adminNetworkingTitle => 'الشبكات';

  @override
  String get adminNetworkingRestartWarning =>
      'قد تتطلب التغييرات في إعدادات الشبكة إعادة تشغيل الخادم.';

  @override
  String get adminNetworkingRemoteAccess => 'تمكين الوصول عن بعد';

  @override
  String get adminNetworkingPorts => 'الموانئ';

  @override
  String get adminNetworkingHttpPort => 'منفذ HTTP';

  @override
  String get adminNetworkingHttpsPort => 'منفذ HTTPS';

  @override
  String get adminNetworkingEnableHttps => 'تمكين HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'الشبكة المحلية';

  @override
  String get adminNetworkingLocalAddresses => 'عناوين الشبكة المحلية';

  @override
  String get adminNetworkingAddressHint => 'على سبيل المثال 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'الوكلاء المعروفون';

  @override
  String get adminNetworkingProxyHint => 'على سبيل المثال 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'القائمة البيضاء';

  @override
  String get adminNetworkingBlacklist => 'القائمة السوداء';

  @override
  String get adminNetworkingAddEntry => 'إضافة إدخال';

  @override
  String get adminBrandingTitle => 'العلامة التجارية';

  @override
  String get adminBrandingLoginDisclaimer => 'إخلاء المسؤولية عن تسجيل الدخول';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'يتم عرض HTML أسفل نموذج تسجيل الدخول';

  @override
  String get adminBrandingCustomCss => 'CSS مخصص';

  @override
  String get adminBrandingCustomCssHint =>
      'يتم تطبيق CSS المخصص على واجهة الويب';

  @override
  String get adminBrandingEnableSplash => 'تمكين شاشة البداية';

  @override
  String get adminBrandingSplashUpload => 'رفع صورة';

  @override
  String get adminBrandingSplashUploaded => 'تم تحديث شاشة البداية';

  @override
  String get adminBrandingSplashUploadFailed => 'فشل رفع شاشة البداية';

  @override
  String get adminBrandingSplashDeleted => 'تمت إزالة شاشة البداية';

  @override
  String get adminBrandingNoSplash => 'لا توجد شاشة بداية مخصّصة';

  @override
  String get adminPlaybackHwAccel => 'تسريع الأجهزة';

  @override
  String get adminPlaybackHwAccelLabel => 'تسريع الأجهزة';

  @override
  String get adminPlaybackEnableHwEncoding => 'تمكين ترميز الأجهزة';

  @override
  String get adminPlaybackEnableHwDecoding => 'تمكين فك تشفير الأجهزة لـ:';

  @override
  String get adminPlaybackQsvDevice => 'جهاز QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'تفعيل مفكك ترميز NVDEC المحسّن';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'تفضيل مفكك الترميز العتادي الأصلي للنظام';

  @override
  String get adminPlaybackColorDepth => 'عمق ألوان فك الترميز بالعتاد';

  @override
  String get adminPlaybackColorDepth10Hevc => 'فك ترميز HEVC بعمق 10 بت';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'فك ترميز VP9 بعمق 10 بت';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'فك ترميز HEVC RExt بعمق 8/10 بت';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'فك ترميز HEVC RExt بعمق 12 بت';

  @override
  String get adminPlaybackHwEncodingSection => 'الترميز بالعتاد';

  @override
  String get adminPlaybackAllowHevcEncoding => 'السماح بترميز HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'السماح بترميز AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'تفعيل مُرمِّز H.264 منخفض الطاقة من Intel';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'تفعيل مُرمِّز HEVC منخفض الطاقة من Intel';

  @override
  String get adminPlaybackToneMapping => 'تعيين درجات الألوان';

  @override
  String get adminPlaybackEnableTonemapping => 'تفعيل تعيين درجات الألوان';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'تفعيل تعيين درجات الألوان بـVPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'تفعيل تعيين درجات الألوان بـVideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'خوارزمية تعيين درجات الألوان';

  @override
  String get adminPlaybackTonemappingMode => 'وضع تعيين درجات الألوان';

  @override
  String get adminPlaybackTonemappingRange => 'نطاق تعيين درجات الألوان';

  @override
  String get adminPlaybackTonemappingDesat => 'إزالة تشبّع تعيين درجات الألوان';

  @override
  String get adminPlaybackTonemappingPeak => 'ذروة تعيين درجات الألوان';

  @override
  String get adminPlaybackTonemappingParam => 'مُعامل تعيين درجات الألوان';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'سطوع تعيين درجات الألوان بـVPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'تباين تعيين درجات الألوان بـVPP';

  @override
  String get adminPlaybackPresetsQuality => 'الإعدادات المسبقة والجودة';

  @override
  String get adminPlaybackEncoderPreset => 'الإعداد المسبق للمُرمِّز';

  @override
  String get adminPlaybackH264Crf => 'قيمة CRF لترميز H.264';

  @override
  String get adminPlaybackH265Crf => 'قيمة CRF لترميز H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'طريقة إزالة التشابك';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'مضاعفة معدل الإطارات عند إزالة التشابك';

  @override
  String get adminPlaybackAudioSection => 'الصوت';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'تفعيل ترميز الصوت بمعدل بت متغير (VBR)';

  @override
  String get adminPlaybackDownmixBoost => 'تعزيز خفض مزج الصوت';

  @override
  String get adminPlaybackDownmixAlgorithm => 'خوارزمية خفض المزج إلى ستيريو';

  @override
  String get adminPlaybackMaxMuxingQueue => 'الحد الأقصى لحجم طابور المزج';

  @override
  String get adminPlaybackAutoOption => 'تلقائي';

  @override
  String get adminPlaybackEncoding => 'الترميز';

  @override
  String get adminPlaybackEncodingThreads => 'خيوط الترميز';

  @override
  String get adminPlaybackFallbackFont => 'تمكين الخط الاحتياطي';

  @override
  String get adminPlaybackFallbackFontPath => 'مسار الخط الاحتياطي';

  @override
  String get adminPlaybackStreaming => 'جاري';

  @override
  String get adminResumeVideo => 'فيديو';

  @override
  String get adminResumeAudiobooks => 'كتب صوتية';

  @override
  String get adminResumeMinAudiobookPct =>
      'الحد الأدنى لنسبة استئناف الكتب الصوتية';

  @override
  String get adminResumeMaxAudiobookPct =>
      'الحد الأقصى لنسبة استئناف الكتب الصوتية';

  @override
  String get adminStreamingBitrateLimit =>
      'الحد الأقصى لمعدل البت للعميل البعيد (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'اتركه فارغًا أو 0 لعدد غير محدود';

  @override
  String get adminTrickplayHwAccel => 'تمكين تسريع الأجهزة';

  @override
  String get adminTrickplayHwEncoding => 'تمكين ترميز الأجهزة';

  @override
  String get adminTrickplayKeyFrameOnly => 'تمكين استخراج الإطار الرئيسي فقط';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'أسرع ولكن دقة أقل';

  @override
  String get adminTrickplayNonBlocking => 'عدم الحظر';

  @override
  String get adminTrickplayBlocking => 'الحظر';

  @override
  String get adminTrickplayPriorityHigh => 'عالي';

  @override
  String get adminTrickplayPriorityAboveNormal => 'فوق العادي';

  @override
  String get adminTrickplayPriorityNormal => 'طبيعي';

  @override
  String get adminTrickplayPriorityBelowNormal => 'تحت العادي';

  @override
  String get adminTrickplayPriorityIdle => 'عاطل';

  @override
  String get adminTrickplayImageSettings => 'إعدادات الصورة';

  @override
  String get adminTrickplayInterval => 'الفاصل الزمني (مللي ثانية)';

  @override
  String get adminTrickplayIntervalSubtitle => 'كم مرة لالتقاط الإطارات';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'عروض البكسل مفصولة بفواصل (على سبيل المثال 320)';

  @override
  String get adminTrickplayQuality => 'جودة';

  @override
  String get adminTrickplayQScale => 'مقياس الجودة';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'القيم الأقل = جودة أفضل وملفات أكبر';

  @override
  String get adminTrickplayJpegQuality => 'جودة JPEG';

  @override
  String get adminTrickplayProcessing => 'يعالج';

  @override
  String get adminTasksEmpty => 'لم يتم العثور على مهام مجدولة';

  @override
  String get adminTasksNoFilterMatch =>
      'لا توجد مهام تتطابق مع عامل التصفية الحالي';

  @override
  String get adminTaskCancelling => 'جارٍ الإلغاء...';

  @override
  String get adminTaskRunning => 'جري...';

  @override
  String get adminTaskNeverRun => 'لا تركض أبدًا';

  @override
  String get adminTaskStop => 'إيقاف';

  @override
  String get adminRunningTasks => 'المهام قيد التشغيل';

  @override
  String get adminTaskRun => 'يجري';

  @override
  String get adminTaskDetailLastExecution => 'التنفيذ الأخير';

  @override
  String get adminTaskDetailStarted => 'بدأت';

  @override
  String get adminTaskDetailEnded => 'انتهى';

  @override
  String get adminTaskDetailDuration => 'مدة';

  @override
  String get adminTaskDetailErrorLabel => 'خطأ:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'يوميًا في $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'كل $day في $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'كل $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'عند بدء تشغيل التطبيق';

  @override
  String get adminTaskTriggerTypeDaily => 'يوميًا';

  @override
  String get adminTaskTriggerTypeWeekly => 'أسبوعي';

  @override
  String get adminTaskTriggerTypeInterval => 'على فاصل زمني';

  @override
  String get adminTaskTriggerIntervalLabel => 'فاصلة';

  @override
  String get adminTaskTriggerEveryHour => 'كل ساعة';

  @override
  String get adminTaskTriggerEvery6Hours => 'كل 6 ساعات';

  @override
  String get adminTaskTriggerEvery12Hours => 'كل 12 ساعة';

  @override
  String get adminTaskTriggerEvery24Hours => 'كل 24 ساعة';

  @override
  String get adminTaskTriggerEvery2Days => 'كل يومين';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ساعة',
      many: '$count ساعة',
      few: '$count ساعات',
      two: 'ساعتان',
      one: 'ساعة واحدة',
      zero: '$count ساعة',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'وقت';

  @override
  String get adminTaskTriggerNoLimit => 'لا يوجد حد';

  @override
  String get adminActivityJustNow => 'الآن';

  @override
  String get adminActivityLastHour => 'الساعة الأخيرة';

  @override
  String get adminActivityToday => 'اليوم';

  @override
  String get adminActivityYesterday => 'أمس';

  @override
  String get adminActivityOlder => 'أقدم';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d مضت';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours منذ ساعة';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutesم مضت';
  }

  @override
  String get adminActivityNow => 'الآن';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes د';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours س';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days ي';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'اضبط إنشاء صور Trickplay لمعاينات التقديم المصغّرة.';

  @override
  String get adminNetworkingPublicHttpsPort => 'منفذ HTTPS العام';

  @override
  String get adminNetworkingBaseUrl => 'عنوان URL الأساسي';

  @override
  String get adminNetworkingBaseUrlHint => 'على سبيل المثال /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'منفذ HTTP العام';

  @override
  String get adminNetworkingRequireHttps => 'اشتراط HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'إعادة توجيه جميع الطلبات البعيدة إلى HTTPS. لا تأثير لذلك إذا لم يكن لدى الخادم شهادة صالحة.';

  @override
  String get adminNetworkingCertPassword => 'كلمة مرور الشهادة';

  @override
  String get adminNetworkingIpSettings => 'إعدادات IP';

  @override
  String get adminNetworkingEnableIpv4 => 'تفعيل IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'تفعيل IPv6';

  @override
  String get adminNetworkingAutoDiscovery => 'تفعيل التعيين التلقائي للمنافذ';

  @override
  String get adminNetworkingLocalSubnets => 'شبكات LAN';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'قائمة بعناوين IP أو شبكات CIDR الفرعية، مفصولة بفواصل أو أسطر، تُعامَل على أنها ضمن الشبكة المحلية.';

  @override
  String get adminNetworkingPublishedUris => 'عناوين URI المنشورة للخادم';

  @override
  String get adminNetworkingPublishedUriHint =>
      'عيّن شبكة فرعية أو عنوانًا إلى URL منشور، مثال: all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'مسار الشهادة';

  @override
  String get adminNetworkingRemoteIpFilter => 'مرشح IP البعيد';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'مرشح IP البعيد';

  @override
  String get adminPlaybackVaapiDevice => 'جهاز VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = تلقائي';

  @override
  String get adminPlaybackTranscodeTempPath => 'تحويل مسار درجة الحرارة';

  @override
  String get adminPlaybackSegmentDeletion => 'السماح بحذف المقطع';

  @override
  String get adminPlaybackSegmentKeep => 'الاحتفاظ بالمقطع (ثواني)';

  @override
  String get adminPlaybackThrottleBuffering => 'خنق التخزين المؤقت';

  @override
  String get adminPlaybackThrottleDelay => 'مهلة التقييد (بالثواني)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'السماح باستخراج الترجمات أثناء التشغيل';

  @override
  String get adminResumeMinPct => 'الحد الأدنى لنسبة السيرة الذاتية';

  @override
  String get adminResumeMinPctSubtitle =>
      'يجب تشغيل المحتوى بعد هذه النسبة لحفظ التقدم';

  @override
  String get adminResumeMaxPct => 'الحد الأقصى لنسبة السيرة الذاتية';

  @override
  String get adminResumeMaxPctSubtitle =>
      'يعتبر المحتوى مشغلاً بالكامل بعد هذه النسبة';

  @override
  String get adminResumeMinDuration => 'الحد الأدنى لمدة الاستئناف (ثواني)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'العناصر الأقصر من هذا غير قابلة للاستئناف';

  @override
  String get adminTrickplayScanBehavior => 'سلوك المسح';

  @override
  String get adminTrickplayProcessPriority => 'أولوية العملية';

  @override
  String get adminTrickplayTileWidth => 'عرض البلاط';

  @override
  String get adminTrickplayTileHeight => 'ارتفاع البلاط';

  @override
  String get adminTrickplayProcessThreads => 'المواضيع العملية';

  @override
  String get adminTrickplayWidthResolutions => 'قرارات العرض';

  @override
  String get adminMetadataDefault => 'تقصير';

  @override
  String get adminMetadataContentTypeUpdated => 'تم تحديث نوع المحتوى';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'فشل تحديث نوع المحتوى: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'عتبة الاستجابة البطيئة (مللي ثانية)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'تفعيل تحذيرات الاستجابة البطيئة';

  @override
  String get adminGeneralQuickConnect => 'تفعيل Quick Connect';

  @override
  String get adminGeneralSectionServer => 'الخادم';

  @override
  String get adminGeneralSectionMetadata => 'البيانات الوصفية';

  @override
  String get adminGeneralSectionPaths => 'المسارات';

  @override
  String get adminGeneralSectionPerformance => 'الأداء';

  @override
  String get adminGeneralCachePath => 'مسار ذاكرة التخزين المؤقت';

  @override
  String get adminGeneralMetadataPath => 'مسار البيانات الوصفية';

  @override
  String get adminGeneralServerName => 'اسم الخادم';

  @override
  String get adminGeneralDisplayLanguage => 'لغة العرض المفضّلة';

  @override
  String get adminSettingsLoadFailed => 'فشل تحميل الإعدادات';

  @override
  String get adminDiscover => 'يكتشف';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'فشل تحديث التعيينات: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'الحد الزمني: $duration';
  }

  @override
  String get folders => 'المجلدات';

  @override
  String get libraries => 'المكتبات';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay معطل';

  @override
  String get syncPlayDisabledMessage =>
      'قم بتمكين SyncPlay في الإعدادات لاستخدام التشغيل المتزامن.';

  @override
  String get syncPlayServerUnsupportedTitle => 'الخادم غير مدعوم';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay يتطلب خادم Jellyfin. الخادم الحالي لا يدعمه.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay المجموعة';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay المجموعة';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# مشارك',
      many: '# مشاركًا',
      few: '# مشاركين',
      two: '# مشاركان',
      one: '# مشارك',
      zero: '# مشاركين',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'تجاهل الانتظار';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'لا تقم بإيقاف المجموعة أثناء تخزين هذا الجهاز مؤقتًا';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'استمر محليًا دون انتظار الأعضاء البطيئين';

  @override
  String get syncPlayRepeat => 'يكرر';

  @override
  String get syncPlayRepeatOne => 'واحد';

  @override
  String get syncPlayShuffleModeShuffled => 'خلطا';

  @override
  String get syncPlayShuffleModeSorted => 'مرتبة';

  @override
  String get syncPlaySyncCurrentQueue => 'مزامنة قائمة انتظار التشغيل الحالية';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'استبدل قائمة انتظار المجموعة بما يتم تشغيله محليًا';

  @override
  String get syncPlayLeaveGroup => 'مغادرة المجموعة';

  @override
  String get syncPlayGroupQueue => 'قائمة انتظار المجموعة';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'العنصر $index';
  }

  @override
  String get syncPlayPlayNow => 'العب الآن';

  @override
  String get syncPlayCreateNewGroup => 'إنشاء مجموعة جديدة';

  @override
  String get syncPlayGroupName => 'اسم المجموعة';

  @override
  String get syncPlayDefaultGroupName => 'مجموعتي SyncPlay مجموعتي';

  @override
  String get syncPlayCreateGroup => 'إنشاء مجموعة';

  @override
  String get syncPlayAvailableGroups => 'المجموعات المتاحة';

  @override
  String get syncPlayNoGroupsAvailable => 'لا توجد مجموعات متاحة';

  @override
  String get syncPlayJoinGroupQuestion => 'انضم إلى مجموعة SyncPlay؟';

  @override
  String get syncPlayJoinGroupWarning =>
      'قد يؤدي الانضمام إلى مجموعة SyncPlay إلى استبدال قائمة انتظار التشغيل الحالية. يكمل؟';

  @override
  String get syncPlayJoin => 'ينضم';

  @override
  String get syncPlayStateIdle => 'عاطل';

  @override
  String get syncPlayStateWaiting => 'منتظر';

  @override
  String get syncPlayStatePaused => 'متوقف مؤقتًا';

  @override
  String get syncPlayStatePlaying => 'اللعب';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return 'انضم $userName إلى مجموعة SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName غادر المجموعة SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay تم رفض الوصول';

  @override
  String get syncPlayAccessDeniedMessage =>
      'ليس لديك حق الوصول إلى عنصر واحد أو أكثر في هذه المجموعة SyncPlay. اطلب من مالك المجموعة التحقق من أذونات المكتبة أو اختيار قائمة انتظار مختلفة.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'جارٍ مزامنة التشغيل مع $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'البحث الصوتي غير متاح.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'لم يبدأ تشغيل هذا الفيديو';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'لم يبدأ تشغيل فيديو Dolby Vision هذا على هذا الجهاز. هل تريد المحاولة مرة أخرى بنسخة مُعدّة لهذا الجهاز؟';

  @override
  String get retryWithTranscode => 'تشغيل نسخة متوافقة';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision غير مدعوم';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'لا يستطيع هذا الجهاز عرض Dolby Vision مباشرةً. شغّله بتقنية HDR10 بدلًا من ذلك، أو شغّل نسخة مُعدّة لهذا الجهاز.';

  @override
  String get rememberMyChoice => 'تذكر خياري';

  @override
  String get playHdr10Fallback => 'تشغيل HDR10 احتياطي';

  @override
  String get requestTranscode => 'تشغيل نسخة متوافقة';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم اكتشاف # صف',
      many: 'تم اكتشاف # صفًا',
      few: 'تم اكتشاف # صفوف',
      two: 'تم اكتشاف # صفّين',
      one: 'تم اكتشاف # صف',
      zero: 'تم اكتشاف # صفوف',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'رؤية الكل';

  @override
  String get noItems => 'لا توجد عناصر';

  @override
  String get switchUser => 'تبديل المستخدم';

  @override
  String get remoteControl => 'التحكم عن بعد';

  @override
  String get mediaBarLoading => 'جارٍ تحميل شريط الوسائط...';

  @override
  String get mediaBarError => 'فشل تحميل شريط الوسائط';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'متصل بالإنترنت، لكن الخادم الحالي غير متوفر.';

  @override
  String get offlineNoInternet =>
      'أنت غير متصل. المحتوى الذي تم تنزيله متاح فقط.';

  @override
  String get offlineFileNotAvailable => 'الملف غير متوفر';

  @override
  String get offlineSwitchServer => 'تبديل الخادم';

  @override
  String get offlineSavedMedia => 'الوسائط المحفوظة';

  @override
  String get offlineBannerTitle => 'أنت غير متصل بالإنترنت';

  @override
  String get offlineBannerSubtitle => 'عرض التحميلات الخاصة بك';

  @override
  String get offlineBannerAction => 'التحميلات';

  @override
  String get serverUnreachableBannerTitle => 'تعذّر الوصول إلى الخادم';

  @override
  String get serverUnreachableBannerSubtitle =>
      'التشغيل من التحميلات حتى عودة الخادم';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'التشغيل عن بعد';

  @override
  String castControlFailed(String error) {
    return 'فشل التحكم في الإرسال: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind عناصر التحكم';
  }

  @override
  String get castDeviceVolume => 'حجم الجهاز';

  @override
  String get castVolumeUnavailable => 'غير متاح';

  @override
  String castStopKind(String kind) {
    return 'توقف $kind';
  }

  @override
  String get audioLabel => 'صوتي';

  @override
  String get subtitlesLabel => 'ترجمات';

  @override
  String get pinConfirmTitle => 'تأكيد رقم التعريف الشخصي';

  @override
  String get pinSetTitle => 'تعيين رقم التعريف الشخصي';

  @override
  String get pinEnterTitle => 'أدخل رقم التعريف الشخصي';

  @override
  String get pinReenterToConfirm =>
      'أعد إدخال رقم التعريف الشخصي (PIN) الخاص بك للتأكيد';

  @override
  String pinEnterNDigit(int length) {
    return 'أدخل $length رقم التعريف الشخصي المكون من أرقام';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'أدخل $length رقم التعريف الشخصي الخاص بك';
  }

  @override
  String get pinIncorrect => 'رقم التعريف الشخصي غير صحيح';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'أرقام التعريف الشخصية غير متطابقة';

  @override
  String get pinForgot => 'هل نسيت رقم التعريف الشخصي؟';

  @override
  String get pinClear => 'مسح';

  @override
  String get pinBackspace => 'مسافة للخلف';

  @override
  String get quickConnectAuthorized => 'تمت الموافقة على طلب Quick Connect.';

  @override
  String get quickConnectInvalidOrExpired =>
      'رمز Quick Connect غير صالح أو منتهي الصلاحية.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect غير مدعوم على هذا الخادم.';

  @override
  String get quickConnectAuthorizeFailed =>
      'تعذّرت الموافقة على رمز Quick Connect.';

  @override
  String get quickConnectDisabled => 'Quick Connect معطّل على هذا الخادم.';

  @override
  String get quickConnectForbidden =>
      'لا يمكن لحسابك الموافقة على طلب Quick Connect هذا.';

  @override
  String get quickConnectNotFound =>
      'لم يُعثر على رمز Quick Connect. جرّب رمزًا جديدًا.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'فشل Quick Connect: $message';
  }

  @override
  String get quickConnectEnterCode => 'أدخل الرمز';

  @override
  String get quickConnectAuthorize => 'يأذن';

  @override
  String remoteCommandFailed(String error) {
    return 'فشل الأمر: $error';
  }

  @override
  String get remoteControlTitle => 'التحكم عن بعد';

  @override
  String get remoteFailedToLoadSessions => 'فشل تحميل الجلسات';

  @override
  String get remoteNoSessions => 'لا توجد جلسات يمكن السيطرة عليها';

  @override
  String get remoteStartPlayback => 'ابدأ التشغيل على جهاز آخر';

  @override
  String get unknownUser => 'مجهول';

  @override
  String get unknownItem => 'مجهول';

  @override
  String get remoteNothingPlaying => 'لا يوجد شيء يلعب في هذه الجلسة';

  @override
  String get castingStarted => 'بدأ الإرسال على الجهاز المحدد';

  @override
  String castingFailed(String error) {
    return 'فشل بدء الإرسال: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices => 'لا توجد أجهزة تشغيل عن بعد متاحة.';

  @override
  String get noRemoteDevicesIos =>
      'لا توجد أجهزة تشغيل عن بعد متاحة.\n\nعلى نظام التشغيل iOS، قد لا تكون الأهداف AirPlay متاحة في جهاز المحاكاة.';

  @override
  String get trackActionPlayNext => 'العب التالي';

  @override
  String get trackActionAddToQueue => 'إضافة إلى قائمة الانتظار';

  @override
  String get trackActionAddToPlaylist => 'أضف إلى قائمة التشغيل';

  @override
  String get trackActionCancelDownload => 'إلغاء التنزيل';

  @override
  String get trackActionDeleteFromPlaylist => 'حذف من قائمة التشغيل';

  @override
  String get trackActionMoveUp => 'تحرك لأعلى';

  @override
  String get trackActionMoveDown => 'تحرك للأسفل';

  @override
  String get trackActionRemoveFromFavorites => 'إزالة من المفضلة';

  @override
  String get trackActionAddToFavorites => 'أضف إلى المفضلة';

  @override
  String get trackActionGoToAlbum => 'اذهب إلى الألبوم';

  @override
  String get trackActionGoToArtist => 'اذهب إلى الفنان';

  @override
  String trackActionDownloading(String name) {
    return 'جارٍ التنزيل $name...';
  }

  @override
  String get trackActionDeletedFile => 'تم حذف الملف الذي تم تنزيله';

  @override
  String get trackActionDeleteFileFailed => 'لا يمكن حذف الملف الذي تم تنزيله';

  @override
  String get shuffleBy => 'خلط ورق اللعب بواسطة';

  @override
  String get shuffleSelectLibrary => 'حدد المكتبة';

  @override
  String get shuffleSelectGenre => 'حدد النوع';

  @override
  String get shuffleLibrary => 'المكتبة';

  @override
  String get shuffleGenre => 'النوع';

  @override
  String get shuffleNoLibraries => 'لا تتوفر مكتبات متوافقة.';

  @override
  String get shuffleNoGenres => 'لم يتم العثور على أنواع لهذا الوضع العشوائي.';

  @override
  String get posterDisplayTitle => 'عرض';

  @override
  String get posterImageType => 'نوع الصورة';

  @override
  String get imageTypePoster => 'ملصق';

  @override
  String get imageTypeThumbnail => 'صورة مصغرة';

  @override
  String get imageTypeBanner => 'راية';

  @override
  String get playlistAddFailed => 'فشلت الإضافة إلى قائمة التشغيل';

  @override
  String get playlistCreateFailed => 'فشل إنشاء قائمة التشغيل';

  @override
  String get playlistNew => 'قائمة تشغيل جديدة';

  @override
  String get playlistCreate => 'يخلق';

  @override
  String get playlistCreateNew => 'إنشاء قائمة تشغيل جديدة';

  @override
  String get playlistNoneFound => 'لم يتم العثور على قوائم التشغيل';

  @override
  String get addToPlaylist => 'أضف إلى قائمة التشغيل';

  @override
  String get lyricsNotAvailable => 'لا توجد كلمات متاحة';

  @override
  String get upNext => 'التالي';

  @override
  String get playNext => 'العب التالي';

  @override
  String get stillWatchingContent => 'تم إيقاف التشغيل مؤقتًا. هل مازلت تشاهد؟';

  @override
  String get stillWatchingStop => 'إيقاف';

  @override
  String get stillWatchingContinue => 'يكمل';

  @override
  String skipSegment(String segment) {
    return 'تخطي $segment';
  }

  @override
  String get liveTv => 'البث التلفزيوني المباشر';

  @override
  String get continueWatchingAndNextUp => 'متابعة المشاهدة والتالي';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'جارٍ التنزيل $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'جارٍ التنزيل $fileName';
  }

  @override
  String get nextEpisode => 'الحلقة القادمة';

  @override
  String get moreFromThisSeason => 'المزيد من هذا الموسم';

  @override
  String get playerTooltipPlaybackSpeed => 'سرعة التشغيل';

  @override
  String get playerTooltipCastControls => 'ضوابط الإرسال';

  @override
  String get playerTooltipPlaybackQuality => 'معدل البت';

  @override
  String get playerTooltipEnterFullscreen => 'أدخل ملء الشاشة';

  @override
  String get playerTooltipExitFullscreen => 'الخروج من وضع ملء الشاشة';

  @override
  String get playerTooltipFloatOnTop => 'تطفو على القمة';

  @override
  String get playerTooltipExitFloatOnTop => 'تعطيل تعويم في الأعلى';

  @override
  String get playerTooltipLockLandscape => 'قفل المناظر الطبيعية';

  @override
  String get playerTooltipUnlockOrientation => 'السماح بالتناوب';

  @override
  String get playerTooltipPrevious => 'السابق';

  @override
  String get playerTooltipSeekBack => 'اطلب العودة';

  @override
  String get playerTooltipSeekForward => 'تسعى إلى الأمام';

  @override
  String get contextMenuMarkWatched => 'وضع علامة \"تمت مشاهدته\".';

  @override
  String get contextMenuMarkUnwatched => 'وضع علامة \"غير مراقب\".';

  @override
  String get contextMenuAddToFavorites => 'أضف إلى المفضلة';

  @override
  String get contextMenuRemoveFromFavorites => 'إزالة من المفضلة';

  @override
  String get contextMenuGoToSeries => 'اذهب إلى السلسلة';

  @override
  String get contextMenuHideFromContinueWatching => 'إخفاء من مواصلة المشاهدة';

  @override
  String get contextMenuHideFromNextUp => 'إخفاء من التالي';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'إضافة إلى مجموعة';

  @override
  String get settingsAdministrationSubtitle => 'الوصول إلى لوحة إدارة الخادم';

  @override
  String get settingsAccountSecurity => 'الحساب والأمن';

  @override
  String get settingsAccountSecuritySubtitle =>
      'المصادقة ورمز PIN والرقابة الأبوية';

  @override
  String get settingsPersonalization => 'التخصيص';

  @override
  String get settingsPersonalizationSubtitle =>
      'السمة والملاحة والصفوف الرئيسية ورؤية المكتبة';

  @override
  String get settingsDynamicContent => 'المحتوى الديناميكي';

  @override
  String get settingsDynamicContentSubtitle =>
      'شريط الوسائط والتراكبات المرئية';

  @override
  String get settingsPlaybackSyncplay => 'التشغيل وSyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'إعدادات الصوت/الفيديو والترجمات والتنزيلات وعناصر التحكم SyncPlay';

  @override
  String get settingsIntegrationsSubtitle =>
      'مزامنة الإعدادات و«يكتشف» والتقييمات والمزيد';

  @override
  String get settingsAboutSubtitle =>
      'إصدار التطبيق والمعلومات القانونية والاعتمادات';

  @override
  String get settingsAuthenticationSection => 'المصادقة';

  @override
  String get settingsSortServersBy => 'فرز الخوادم حسب';

  @override
  String get settingsLastUsed => 'آخر استخدام';

  @override
  String get settingsAlphabetical => 'أبجديا';

  @override
  String get settingsConnectionSection => 'الاتصال';

  @override
  String get settingsAllowSelfSignedCerts => 'السماح بالشهادات الموقّعة ذاتيًا';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'الوثوق بالخوادم التي تستخدم شهادات TLS موقّعة ذاتيًا أو صادرة عن مرجع خاص. فعّل هذا الخيار للخوادم التي تتحكم بها فقط. يؤدي ذلك إلى تعطيل التحقق من الشهادات لجميع الاتصالات.';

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
  String get settingsPrivacyAndSafetySection => 'الخصوصية والأمان';

  @override
  String get settingsBlockedRatings => 'التقييمات المحظورة';

  @override
  String get settingsGeneralStyle => 'النمط العام';

  @override
  String get settingsGeneralStyleSubtitle =>
      'لهجات السمات والخلفيات والمؤشرات التي تمت مشاهدتها وموسيقى السمات';

  @override
  String get settingsDetailsScreen => 'شاشة التفاصيل';

  @override
  String get settingsDetailsScreenSubtitle =>
      'النمط وتمويه الخلفية وسلوك علامات التبويب';

  @override
  String get settingsHomePage => 'الصفحة الرئيسية';

  @override
  String get settingsHomePageSubtitle =>
      'الأقسام وأنواع الصور والتراكبات ومعاينات الوسائط';

  @override
  String get settingsLibrariesSubtitle =>
      'رؤية المكتبة وعرض المجلد وسلوك الخوادم المتعددة';

  @override
  String get settingsTwentyFourHourClock => 'ساعة 24 ساعة';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'استخدم تنسيق الوقت على مدار 24 ساعة أينما تظهر الساعة';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'إظهار زر التبديل في شريط التنقل';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'إظهار زر الأنواع في شريط التنقل';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'إظهار زر المفضلة في شريط التنقل';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'إظهار زر المكتبات في شريط التنقل';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'إظهار زر «يكتشف» في شريط التنقل';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'إظهار التسميات النصية دائمًا في شريط التنقل العلوي';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'تبديل رؤية الصفحة الرئيسية لكل مكتبة. أعد تشغيل Moon TV لتصبح التغييرات سارية المفعول.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'شريط الوسائط والمعاينة المحلية';

  @override
  String get settingsVisualOverlays => 'التراكبات المرئية';

  @override
  String get settingsSeasonalSurprise => 'مفاجأة موسمية';

  @override
  String get settingsMetadataAndRatings => 'البيانات الوصفية والتقييمات';

  @override
  String get settingsPluginScreenDescription =>
      'يشغّل Moonbase عمليات التكامل على جانب الخادم، بما في ذلك مصادر التقييم الإضافية وطلبات «يكتشف» والتفضيلات المتزامنة.';

  @override
  String get settingsOfflineDownloads => 'التنزيلات دون اتصال';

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
  String get settingsHigh => 'عالي';

  @override
  String get settingsLow => 'قليل';

  @override
  String get settingsCustomPath => 'مسار مخصص';

  @override
  String get settingsEnterDownloadFolderPath => 'أدخل مسار مجلد التنزيل';

  @override
  String get settingsConcurrentDownloads => 'التنزيلات المتزامنة';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'الحد الأقصى لعدد العناصر التي يمكن تنزيلها مرة واحدة.';

  @override
  String get settingsAppInfo => 'معلومات التطبيق';

  @override
  String get settingsJoinDiscord => 'انضم إلى Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'الدردشة مع المجتمع';

  @override
  String get settingsJoinTheDiscord => 'انضم إلى Discord';

  @override
  String get settingsSupportMoonfin => 'الدعم Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle => 'تبرع بالقهوة للمطور';

  @override
  String get settingsLegal => 'قانوني';

  @override
  String get settingsLicenses => 'التراخيص';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'إشعارات الترخيص مفتوحة المصدر';

  @override
  String get settingsPrivacyPolicy => 'سياسة الخصوصية';

  @override
  String get settingsPrivacyPolicySubtitle => 'كيف يتعامل Moon TV مع بياناتك';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'التحقق من وجود تحديثات';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'تحقق من وجود أحدث إصدار Moon TV';

  @override
  String get settingsPoweredByFlutter => 'مدعوم من رفرفة';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# إشعار ترخيص',
      many: '# إشعار ترخيص',
      few: '# إشعارات ترخيص',
      two: '# إشعارا ترخيص',
      one: '# إشعار ترخيص',
      zero: '# إشعارات ترخيص',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter => 'خلط مرشح نوع المحتوى';

  @override
  String get settingsVideoPlaybackPreferences => 'تفضيلات تشغيل الفيديو';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'محرك الفيديو الأساسي وإعدادات جودة البث';

  @override
  String get settingsAudioPreferences => 'تفضيلات الصوت';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'المسارات الصوتية والمعالجة وخيارات العبور';

  @override
  String get settingsAutomationAndQueue => 'الأتمتة وقائمة الانتظار';

  @override
  String get settingsAutomationAndQueueSubtitle => 'التشغيل الآلي والتسلسل';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'جودة التنزيل وحدود التخزين وحجم قائمة الانتظار';

  @override
  String get settingsSyncplaySubtitle => 'منطق المزامنة لجلسات المجموعة';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'ميزات اللاعب المتخصصة. استخدمه بحذر، لأن بعض الخيارات قد تسبب مشكلات في التشغيل';

  @override
  String get settingsSkipIntrosAndOutros => 'تخطي المقدمات والنهايات؟';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'العد التنازلي لمقاطع الوسائط';

  @override
  String get settingsProgressBar => 'شريط التقدم';

  @override
  String get settingsTimer => 'المؤقّت';

  @override
  String get settingsBoth => 'كلاهما';

  @override
  String get settingsNone => 'بدون';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'المستخدم الفوري';

  @override
  String get settingsSkip => 'يتخطى';

  @override
  String get settingsDoNothing => 'لا تفعل شيئا';

  @override
  String get settingsMaxBitrateDescription =>
      'حدّد سقفًا لمعدل البت في البث. يتم تحويل أي محتوى يتجاوزه ليتلاءم معه.';

  @override
  String get settingsMaxResolutionDescription =>
      'حدّد أقصى دقة يطلبها المشغّل. يتم تحويل أي محتوى بدقة أعلى إليها.';

  @override
  String get settingsPlayerZoomDescription =>
      'كيف ينبغي تغيير حجم الفيديو ليناسب الشاشة.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'محرك التشغيل (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'اختر محرك التشغيل الافتراضي على أجهزة Android TV. تنطبق التغييرات على جلسة التشغيل التالية.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (مستحسن)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (قديم)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision احتياطي';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'سلوك العناوين Dolby Vision على الأجهزة التي لا تحتوي على فك تشفير Dolby Vision.';

  @override
  String get settingsAskEachTime => 'اسأل في كل مرة';

  @override
  String get settingsPreferHdr10Fallback => 'تفضل HDR10 الاحتياطي';

  @override
  String get settingsPreferServerTranscode => 'تفضيل نسخة متوافقة';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision الملف الشخصي 7 اللعب المباشر';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'يتحكم في ما إذا كان Dolby Vision يجب أن يقوم تدفقات طبقة التحسين الخاصة بالملف الشخصي 7 بالتشغيل المباشر.';

  @override
  String get settingsAutoAftkrtEnabled => 'تلقائي';

  @override
  String get settingsEnabledOnThisDevice => 'تم التفعيل على هذا الجهاز';

  @override
  String get settingsDisabledPreferTranscode => 'معطل (يفضل التحويل)';

  @override
  String get settingsResumeRewindDescription =>
      'عند استئناف التشغيل (من \"متابعة المشاهدة\" أو من صفحة عنصر الوسائط)، ما هو عدد الثواني التي يجب إرجاعها؟';

  @override
  String get settingsUnpauseRewindDescription =>
      'عند استئناف التشغيل بعد الضغط على زر الإيقاف المؤقت، كم ثانية يجب إرجاعها؟';

  @override
  String get settingsSkipBackLengthDescription =>
      'كم ثانية يجب الرجوع إليها بعد الضغط على زر الترجيع.';

  @override
  String get settingsOneSecond => '1 ثانية';

  @override
  String get settingsThreeSeconds => '3 ثواني';

  @override
  String get settingsFortyFiveSeconds => '45 ثانية';

  @override
  String get settingsSixtySeconds => '60 ثانية';

  @override
  String get settingsSkipForwardLengthDescription =>
      'كم ثانية للقفز للأمام بعد الضغط على زر التقديم السريع.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 إلى وحدة فك ترميز خارجية';

  @override
  String get settingsCinemaMode => 'وضع السينما';

  @override
  String get settingsCinemaModeSubtitle =>
      'تشغيل المقطورات/الإعلانات المسبقة قبل الميزة الرئيسية';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'يعرض Extended بطاقة كاملة تحتوي على العمل الفني للحلقة ووصفها. يظهر الحد الأدنى تراكب العد التنازلي المضغوط. معطل يخفي المطالبة بالكامل.';

  @override
  String get settingsShort => 'قصير';

  @override
  String get settingsLong => 'طويل';

  @override
  String get settingsVeryLong => 'طويل جدًا';

  @override
  String get settingsVideoStartDelay => 'تأخير بدء الفيديو';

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
  String get settingsLiveTvDirect => 'بث تلفزيوني مباشر';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'تمكين اللعب المباشر للتلفزيون المباشر';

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
  String get settingsOpenGroups => 'فتح المجموعات';

  @override
  String get settingsOpenGroupsSubtitle =>
      'قم بإنشاء مجموعات SyncPlay أو الانضمام إليها أو إدارتها';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay ممكّن';

  @override
  String get settingsSyncplayEnabledSubtitle => 'تمكين ميزات المشاهدة الجماعية';

  @override
  String get settingsSyncplayButton => 'SyncPlay زر';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'أظهر الزر SyncPlay على شريط التنقل';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'التصحيح المتقدم';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'تمكين منطق المزامنة الدقيق';

  @override
  String get settingsSyncplaySyncCorrection => 'تصحيح المزامنة';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'ضبط التشغيل تلقائيًا للبقاء متزامنًا';

  @override
  String get settingsSyncplaySpeedToSync => 'سرعة المزامنة';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'استخدم تعديل سرعة التشغيل للمزامنة';

  @override
  String get settingsSyncplaySkipToSync => 'انتقل إلى المزامنة';

  @override
  String get settingsSyncplaySkipToSyncSubtitle => 'استخدم السعي للمزامنة';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'الحد الأدنى من تأخير السرعة';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'الحد الأقصى لتأخير السرعة';

  @override
  String get settingsSyncplaySpeedDuration => 'مدة السرعة';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'الحد الأدنى من تأخير التخطي';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay إزاحة إضافية';

  @override
  String get onNow => 'في الآن';

  @override
  String get collections => 'المجموعات';

  @override
  String get lastPlayed => 'آخر لعب';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'الأحدث $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'صدر حديثًا في $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'التشغيل التلقائي للحلقة القادمة';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'تشغيل الحلقة التالية تلقائيًا عندما تكون متاحة.';

  @override
  String get skipSilenceTitle => 'تخطي الصمت';

  @override
  String get skipSilenceSubtitle =>
      'تخطي مقاطع الصوت الصامتة تلقائيًا عندما يدعمها الدفق.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'السماح بالمؤثرات الصوتية الخارجية';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'السماح لتطبيقات المعادل والتأثيرات (مثل Wavelet) بالإرفاق بجلسات التشغيل Media3.';

  @override
  String get disableTunnelingTitle => 'تعطيل الأنفاق';

  @override
  String get disableTunnelingSubtitle =>
      'فرض التشغيل غير النفقي. مفيد على الأجهزة التي بها انقطاعات في الصوت/الفيديو.';

  @override
  String get enableTunnelingTitle => 'تفعيل النفق';

  @override
  String get enableTunnelingSubtitle =>
      'متقدم. يوجّه الصوت والفيديو عبر مسار عتادي مقترن. مُعطّل افتراضيًا لأنه يسبب انقطاعات في الصوت والفيديو على بعض الأجهزة.';

  @override
  String get mapDolbyVisionP7Title =>
      'قم بتعيين Dolby Vision الملف الشخصي 7 إلى HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'تشغيل Dolby Vision الملف الشخصي 7 تيارات كـ HDR10- متوافق مع HEVC على الأجهزة التي لا تحتوي على DV.';

  @override
  String get subtitlesUseEmbeddedStyles => 'استخدم أنماط الترجمة المضمنة';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'قم بتطبيق الألوان والخطوط والموضع المضمن في مسار الترجمة. قم بتعطيل استخدام تفضيلات نمط التسميات التوضيحية الخاصة بك بدلاً من ذلك.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'استخدم أحجام خطوط الترجمة المضمنة';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'قم بتطبيق تلميحات حجم الخط المضمنة في مسار الترجمة. قم بتعطيل استخدام حجم الترجمة من تفضيلات النمط الخاص بك.';

  @override
  String get showMediaDetailsOnLibraryPage => 'إظهار تفاصيل الوسائط';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'إظهار تفاصيل العنصر المحدد في أعلى صفحات المكتبة.';

  @override
  String get hideBackdropsInLibraries => 'إخفاء الخلفيات أثناء التصفح؟';

  @override
  String get useDetailedSubHeadings => 'استخدم العناوين الفرعية التفصيلية';

  @override
  String get useDetailedSubHeadingsDescription =>
      'إظهار الحواجب التفصيلية أو الحد الأدنى على صفحات المكتبة.';

  @override
  String get savedThemesDeleteDialogTitle => 'هل تريد حذف المظهر المحفوظ؟';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'هل تريد إزالة \"$themeName\" من ذاكرة التخزين المؤقت لهذا الجهاز؟';
  }

  @override
  String get themeStore => 'متجر السمات';

  @override
  String get themeStoreSubtitle => 'تصفّح سمات المجتمع واحفظها';

  @override
  String get themeStoreDescription =>
      'احفظ سمة لاستخدامها مثل سماتك المحفوظة الأخرى.';

  @override
  String get themeStoreEmpty => 'لا تتوفر أي سمات في الوقت الحالي.';

  @override
  String get themeStoreLoadFailed =>
      'تعذّر تحميل متجر السمات. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get themeStoreSave => 'حفظ';

  @override
  String get themeStoreSaveAndApply => 'حفظ وتطبيق';

  @override
  String get themeStoreSaved => 'تم الحفظ';

  @override
  String get themeStoreInvalidMessage => 'تعذّر تحميل هذه السمة.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'تم حفظ \"$themeName\".';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'تم حذف \"$themeName\" من هذا الجهاز.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'تعذر حذف \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'المواضيع المحفوظة';

  @override
  String get savedThemesDescription =>
      'هذه سمات تم تنزيلها من الخادم الحالي. يؤدي الحذف إلى إزالة هذه النسخة المحلية فقط.';

  @override
  String get savedThemesEmpty => 'لم يتم العثور على سمات محفوظة لهذا الخادم.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • نشط حاليًا';
  }

  @override
  String get savedThemesDeleteTooltip => 'حذف الموضوع المحفوظ';

  @override
  String get savedThemesManageSubtitle =>
      'إدارة السمات التي تم تنزيلها على هذا الجهاز';

  @override
  String get themeEditor => 'محرر الموضوع';

  @override
  String get themeEditorSubtitle => 'افتح Moonfin محرر السمات في متصفحك';

  @override
  String get homeScreen => 'الشاشة الرئيسية';

  @override
  String get bottomBar => 'شريط أسفل';

  @override
  String get homeRowsStyleClassic => 'كلاسيكي';

  @override
  String get homeRowsStyleModern => 'حديث';

  @override
  String get homeRowsSection => 'صفوف المنزل';

  @override
  String get homeRowDisplay => 'عرض صفوف الرئيسية';

  @override
  String get homeRowSections => 'أقسام صفوف الرئيسية';

  @override
  String get homeRowToggles => 'مفاتيح صفوف الرئيسية';

  @override
  String get homeRowTogglesSubtitle =>
      'تفعيل أو تعطيل فئات صفوف الرئيسية المستندة إلى المكتبات';

  @override
  String get homeRowTogglesDescription =>
      'فعّل المفاتيح التالية لعرض الصفوف في أقسام الرئيسية.';

  @override
  String get rowsType => 'نوع الصفوف';

  @override
  String get rowsTypeDescription =>
      'يحتفظ الإصدار الكلاسيكي بنوع الصورة وتراكب المعلومات لكل صف. يستخدم الحديث الصفوف العمودية للخلفية.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'عرض صفوف المفضلة';

  @override
  String get displayFavoritesRowsSubtitle =>
      'إظهار الأفلام والمسلسلات المفضلة والصفوف المفضلة الأخرى في الأقسام الرئيسية.';

  @override
  String get favoritesRowSorting => 'فرز صف المفضلة';

  @override
  String get favoritesRowSortingDescription =>
      'فرز صفوف المفضلة حسب تاريخ الإضافة، وتاريخ الإصدار، أبجديًا، والمزيد.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'عرض صفوف المجموعات';

  @override
  String get displayCollectionsRowsSubtitle =>
      'إظهار صفوف المجموعات في الأقسام الرئيسية.';

  @override
  String get collectionsRowSorting => 'فرز صف المجموعات';

  @override
  String get collectionsRowSortingDescription =>
      'فرز صفوف المجموعات حسب تاريخ الإضافة، وتاريخ الإصدار، أبجديًا، والمزيد.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'عرض صفوف الأنواع';

  @override
  String get displayGenresRowsSubtitle =>
      'إظهار صفوف الأنواع في الأقسام الرئيسية.';

  @override
  String get genresRowSorting => 'تصنيف الصف الأنواع';

  @override
  String get genresRowSortingDescription =>
      'فرز صفوف الأنواع حسب تاريخ الإضافة وتاريخ الإصدار أبجديًا والمزيد.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'أنواع عناصر الصف';

  @override
  String get genresRowItemsDescription =>
      'عرض الأفلام أو المسلسلات أو كليهما في صفوف الأنواع.';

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
  String get displayPlaylistsRows => 'عرض صفوف قوائم التشغيل';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'إظهار صفوف قوائم التشغيل في أقسام الرئيسية.';

  @override
  String get playlistsRowSorting => 'ترتيب صفوف قوائم التشغيل';

  @override
  String get playlistsRowSortingDescription =>
      'رتّب صفوف قوائم التشغيل حسب تاريخ الإضافة أو تاريخ الإصدار أو أبجديًا وغير ذلك.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'عرض صفوف الصوت';

  @override
  String get displayAudioRowsSubtitle => 'إظهار صفوف الصوت في أقسام الرئيسية.';

  @override
  String get audioRowsSorting => 'ترتيب صفوف الصوت';

  @override
  String get audioRowsSortingDescription =>
      'رتّب صفوف الصوت حسب تاريخ الإضافة أو تاريخ الإصدار أو أبجديًا وغير ذلك.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'قوائم تشغيل الصوت';

  @override
  String get appearance => 'المظهر';

  @override
  String get layout => 'التخطيط';

  @override
  String get theme => 'السمة';

  @override
  String get keyboard => 'لوحة المفاتيح';

  @override
  String get navButtons => 'الأزرار';

  @override
  String get rendering => 'التصيير';

  @override
  String get mpvConfiguration => 'تهيئة MPV';

  @override
  String get cardSize => 'حجم البطاقة';

  @override
  String get externalPlayerApp => 'تطبيق مشغل خارجي';

  @override
  String get externalPlayerAppDescription =>
      'عيّن مشغّلاً خارجيًا لتفعيل خيار التشغيل بالضغط المطوّل';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'إظهار منتقي التطبيقات عند بدء التشغيل.';

  @override
  String get loadingInstalledPlayers => 'جارٍ تحميل اللاعبين المثبتين...';

  @override
  String get connection => 'اتصال';

  @override
  String get audioTranscodeTarget => 'هدف تحويل الصوت';

  @override
  String get passthrough => 'العبور';

  @override
  String get supportedOnThisDevice => 'المدعومة على هذا الجهاز';

  @override
  String get notSupportedOnThisDevice => 'غير مدعوم على هذا الجهاز';

  @override
  String get mediaPlayerBehavior => 'سلوك مشغل الوسائط';

  @override
  String get playbackEnhancements => 'تحسينات التشغيل';

  @override
  String get alwaysOn => 'دائما على.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'استبدل Skip Outro بالعرض التالي';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'قم بإظهار تراكب Next Up بدلاً من زر Skip Outro.';

  @override
  String get playerRouting => 'توجيه اللاعب';

  @override
  String get preferSoftwareDecoders => 'تفضل برامج فك التشفير';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'استخدم FFmpeg (الصوت) وlibgav1 (AV1) قبل أجهزة فك ترميز الأجهزة. قم بالتعطيل في حالة انقطاع عبور الصوت عبر HDMI.';

  @override
  String get useExternalPlayer => 'استخدام مشغل خارجي';

  @override
  String get useExternalPlayerSubtitle =>
      'افتح تشغيل الفيديو في تطبيقك الخارجي المحدد على Android TV.';

  @override
  String get automaticQueuing => 'قائمة الانتظار التلقائية';

  @override
  String get preferSdhSubtitles => 'تفضل ترجمات SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'قم بإعطاء الأولوية لمسارات الترجمة SDH/CC عند التحديد التلقائي.';

  @override
  String get webDiagnostics => 'تشخيص الويب';

  @override
  String get webDiagnosticsTitle => 'Moon TV تشخيص الويب';

  @override
  String get webDiagnosticsIntro =>
      'استخدم هذه الصفحة لتشخيص مشكلات اتصال المتصفح (CORS والمحتوى المختلط وإعدادات الاكتشاف).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'تم اكتشاف فشل المحتوى المختلط';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'تم اكتشاف فشل CORS/التجربة المبدئية';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'اكتشف Moon TV صفحة HTTPS تحاول الاتصال بعنوان URL لخادم HTTP. تقوم المتصفحات بحظر هذا الطلب قبل أن يصل إلى الخادم الخاص بك.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'اكتشف Moon TV فشل طلب على مستوى المستعرض والذي يحدث عادةً بسبب فقدان CORS أو رؤوس الاختبار المبدئي على خادم الوسائط.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'عنوان URL المستهدف: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'التفاصيل: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'سياق وقت التشغيل الحالي';

  @override
  String get webDiagnosticsOrigin => 'أصل';

  @override
  String get webDiagnosticsScheme => 'مخطط';

  @override
  String get webDiagnosticsPluginMode => 'وضع البرنامج المساعد';

  @override
  String get webDiagnosticsWebRtcScan => 'مسح WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'عنوان URL للخادم القسري';

  @override
  String get webDiagnosticsDefaultServerUrl => 'عنوان URL الافتراضي للخادم';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'عنوان URL لوكيل الاكتشاف';

  @override
  String get notConfigured => 'لم يتم تكوينه';

  @override
  String get webDiagnosticsMixedContent => 'محتوى مختلط';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'تم تحميل هذه الصفحة عبر HTTPS، ولكن هناك عنوان URL واحد أو أكثر تم تكوينه هو HTTP. تمنع المتصفحات صفحات HTTPS من الاتصال بواجهات برمجة تطبيقات HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'الإصلاح: خدمة خادم الوسائط أو نقطة نهاية الوكيل عبر HTTPS، أو تحميل Moon TV عبر HTTP على الشبكات المحلية الموثوقة فقط.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'لم يتم اكتشاف أي تكوين واضح للمحتوى المختلط من إعدادات وقت التشغيل الحالية.';

  @override
  String get webDiagnosticsCorsChecklist => 'قائمة مراجعة CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• السماح بأصل المتصفح في Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• تضمين التفويض، X-Emby-التفويض، وX-Emby-الرمز المميز في Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• فضح نطاق المحتوى وقبول النطاقات للتدفق والبحث عن السلوك.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• إعادة 204 إلى طلبات الاختبار المبدئي للخيارات.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'مثال لمقتطف الرأس (نمط nginx)';

  @override
  String get note => 'ملحوظة';

  @override
  String get webDiagnosticsNonWebNote =>
      'مسار التشخيص هذا مخصص لبناء الويب. إذا كنت ترى هذا على نظام أساسي آخر، فقد لا يتم تطبيق عمليات التحقق هذه.';

  @override
  String get backToServerSelect => 'العودة إلى الخادم اختر';

  @override
  String get signOutAllUsers => 'تسجيل الخروج لجميع المستخدمين';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'تم رفض إذن الميكروفون بشكل دائم. تمكينه في إعدادات النظام.';

  @override
  String get voiceSearchPermissionRequired =>
      'مطلوب إذن الميكروفون للبحث الصوتي.';

  @override
  String get voiceSearchNoMatch => 'لم يمسك ذلك. حاول ثانية.';

  @override
  String get voiceSearchNoSpeechDetected => 'لم يتم اكتشاف أي كلام.';

  @override
  String get voiceSearchMicrophoneError => 'خطأ في الميكروفون.';

  @override
  String get voiceSearchNeedsInternet => 'البحث الصوتي يحتاج إلى الإنترنت.';

  @override
  String get voiceSearchServiceBusy => 'الخدمة الصوتية مشغولة. حاول ثانية.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'تم رفض إذن الميكروفون بشكل دائم.';

  @override
  String get microphonePermissionDenied => 'تم رفض إذن الميكروفون.';

  @override
  String get speechRecognitionUnavailable =>
      'التعرف على الكلام غير متوفر على هذا الجهاز.';

  @override
  String get openIosRoutePicker => 'افتح منتقي مسار iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay منتقي المسار غير متوفر على هذا الجهاز.';

  @override
  String get videos => 'فيديوهات';

  @override
  String get trailers => 'الإعلانات التشويقية';

  @override
  String get programs => 'البرامج';

  @override
  String get songs => 'أغاني';

  @override
  String get photoAlbums => 'ألبومات الصور';

  @override
  String get photos => 'صور';

  @override
  String get people => 'الناس';

  @override
  String get recentlyReleasedEpisodes => 'الحلقات التي تم إصدارها مؤخرًا';

  @override
  String get watchAgain => 'شاهد مرة أخرى';

  @override
  String get guestAppearances => 'ظهورات الضيوف';

  @override
  String get appearancesSeerr => 'الظهور';

  @override
  String get crewContributionsSeerr => 'مساهمات طاقم العمل';

  @override
  String get watchWithGroup => 'شاهد مع المجموعة';

  @override
  String get errors => 'أخطاء';

  @override
  String get warnings => 'تحذيرات';

  @override
  String get disk => 'القرص';

  @override
  String get openInBrowser => 'فتح في المتصفح';

  @override
  String get embeddedBrowserNotAvailable =>
      'المتصفح المضمن غير متوفر على هذا النظام الأساسي.';

  @override
  String get adminRestartServerConfirmation =>
      'هل أنت متأكد أنك تريد إعادة تشغيل الخادم؟';

  @override
  String get adminShutdownServerConfirmation =>
      'هل أنت متأكد أنك تريد إيقاف تشغيل الخادم؟ سوف تحتاج إلى إعادة تشغيله يدويًا.';

  @override
  String get internal => 'داخلي';

  @override
  String get idle => 'عاطل';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'لم يتم العثور على مستخدمين';

  @override
  String get adminNoUsersMatchSearch => 'لا يوجد مستخدمون يطابقون بحثك';

  @override
  String get adminNoDevicesFound => 'لم يتم العثور على أي أجهزة';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'لا توجد أجهزة تتطابق مع المرشحات الحالية';

  @override
  String get passwordSet => 'تم تعيين كلمة المرور';

  @override
  String get noPasswordConfigured => 'لم يتم تكوين كلمة مرور';

  @override
  String get remoteAccess => 'الوصول عن بعد';

  @override
  String get localOnly => 'محلي فقط';

  @override
  String get adminMediaAnalyticsLoadFailed => 'فشل تحميل تحليلات الوسائط';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'التحليلات المجمعة عبر جميع مكتبات الوسائط.';

  @override
  String get analyticsTopArtists => 'كبار الفنانين';

  @override
  String get analyticsTopAuthors => 'كبار المؤلفين';

  @override
  String get analyticsTopContributors => 'المساهمين الأساسيين';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مكتبة',
      many: '$count مكتبة',
      few: '$count مكتبات',
      two: 'مكتبتان',
      zero: 'لا توجد مكتبات',
      one: 'مكتبة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'لا تتوفر إجماليات الوسائط المفهرسة لهذا التحديد حتى الآن.';

  @override
  String get analyticsLibraryDetails => 'تفاصيل المكتبة';

  @override
  String get analyticsLibraryBreakdown => 'انهيار المكتبة';

  @override
  String get analyticsNoLibrariesAvailable => 'لا توجد مكتبات متاحة.';

  @override
  String get adminServerAdministrationTitle => 'إدارة الخادم';

  @override
  String get adminServerPathData => 'بيانات';

  @override
  String get adminServerPathImageCache => 'ذاكرة التخزين المؤقت للصورة';

  @override
  String get adminServerPathCache => 'مخبأ';

  @override
  String get adminServerPathLogs => 'سجلات';

  @override
  String get adminServerPathMetadata => 'البيانات الوصفية';

  @override
  String get adminServerPathTranscode => 'تحويل الشفرة';

  @override
  String get adminServerPathWeb => 'ويب';

  @override
  String get adminNoServerPathsReturned =>
      'لم يتم إرجاع أي مسارات خادم بواسطة هذا الخادم.';

  @override
  String adminPercentUsed(int percent) {
    return 'تم استخدام $percent%';
  }

  @override
  String get userActivity => 'نشاط المستخدم';

  @override
  String get systemEvents => 'أحداث النظام';

  @override
  String get needsAttention => 'يحتاج إلى اهتمام';

  @override
  String get adminDrawerSectionServer => 'الخادم';

  @override
  String get adminDrawerSectionPlayback => 'التشغيل';

  @override
  String get adminDrawerSectionDevices => 'الأجهزة';

  @override
  String get adminDrawerSectionAdvanced => 'متقدم';

  @override
  String get adminDrawerSectionPlugins => 'الإضافات';

  @override
  String get adminDrawerSectionLiveTv => 'البث التلفزيوني المباشر';

  @override
  String get homeVideos => 'فيديوهات منزلية';

  @override
  String get mixedContent => 'محتوى مختلط';

  @override
  String get homeVideosAndPhotos => 'فيديو وصور منزلية';

  @override
  String get mixedMoviesAndShows => 'أفلام وعروض مختلطة';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'روكشيب MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'لم يتم العثور على تسجيلات';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'لم يتم العثور على صفحات صور داخل أرشيف .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'فشل العارض المضمن ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'فشل عارض EPUB ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'الملف المحلي المفقود للقارئ: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status أثناء فتح بيانات الكتاب من $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'لا تتوفر نقطة نهاية للكتاب القابل للقراءة';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'تنسيق أرشيف القصص المصورة غير مدعوم: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'البرنامج المساعد لاستخراج CBR غير متوفر على هذا النظام الأساسي.';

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
  String get failedToExtractCbrArchive => 'فشل في استخراج أرشيف .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'استخراج CB7 غير متوفر على هذه المنصة.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'البرنامج المساعد لاستخراج CB7 غير متوفر على هذا النظام الأساسي.';

  @override
  String get closeGenrePanel => 'إغلاق لوحة النوع';

  @override
  String get loadingShuffle => 'جارٍ التحميل العشوائي...';

  @override
  String get libraryShuffleLabel => 'تشغيل عشوائي للمكتبة';

  @override
  String get randomShuffleLabel => 'تشغيل عشوائي';

  @override
  String get genresShuffleLabel => 'تشغيل عشوائي حسب النوع';

  @override
  String get autoHdrSwitching => 'التبديل التلقائي لتقنية HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'تمكين HDR تلقائيًا لتشغيل فيديو HDR واستعادة وضع العرض عند الخروج.';

  @override
  String get whenFullscreen => 'عندما ملء الشاشة';

  @override
  String get changeArtwork => 'تغيير الصور الفنية';

  @override
  String get missing => 'مفقود';

  @override
  String get transcodingLimits => 'حدود تحويل الترميز';

  @override
  String get clearAllArtworkButton => 'مسح جميع الصور الفنية؟';

  @override
  String get clearAllArtworkWarning =>
      'هل أنت متأكد أنك تريد مسح جميع الصور الفنية التي تم تحميلها؟';

  @override
  String get confirmClear => 'تأكيد المسح';

  @override
  String confirmClearMessage(String itemType) {
    return 'هل أنت متأكد أنك تريد مسح $itemType؟';
  }

  @override
  String get uploadButton => 'رفع؟';

  @override
  String get resolutionLabel => 'الدقة: ';

  @override
  String get onlyShowInterfaceLanguage => 'إظهار الصور الفنية بلغة الواجهة فقط';

  @override
  String get confirmClearAll => 'تأكيد مسح الكل';

  @override
  String get imageUploadSuccess => 'تم رفع الصورة بنجاح!';

  @override
  String imageUploadFailed(String error) {
    return 'تعذّر رفع الصورة: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'تعذّر تعيين الصورة: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'تعذّر حذف الصورة: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'تعذّر مسح جميع الصور الفنية: $error';
  }

  @override
  String get yes => 'نعم';

  @override
  String get posterCategory => 'ملصق';

  @override
  String get backdropsCategory => 'خلفيات';

  @override
  String get bannerCategory => 'لافتة';

  @override
  String get logoCategory => 'شعار';

  @override
  String get thumbnailCategory => 'صورة مصغّرة';

  @override
  String get artCategory => 'صورة فنية';

  @override
  String get discArtCategory => 'صورة القرص';

  @override
  String get screenshotCategory => 'لقطة شاشة';

  @override
  String get boxCoverCategory => 'غلاف العلبة';

  @override
  String get boxRearCoverCategory => 'غلاف العلبة الخلفي';

  @override
  String get menuArtCategory => 'صورة القائمة';

  @override
  String get confirmItemPoster => 'الملصق';

  @override
  String get confirmItemBackdrop => 'الخلفية';

  @override
  String get confirmItemBanner => 'اللافتة';

  @override
  String get confirmItemLogo => 'الشعار';

  @override
  String get confirmItemThumbnail => 'الصورة المصغّرة';

  @override
  String get confirmItemArt => 'الصورة الفنية';

  @override
  String get confirmItemDiscArt => 'صورة القرص';

  @override
  String get confirmItemScreenshot => 'لقطة الشاشة';

  @override
  String get confirmItemBoxCover => 'غلاف العلبة';

  @override
  String get confirmItemBoxRearCover => 'غلاف العلبة الخلفي';

  @override
  String get confirmItemMenuArt => 'صورة القائمة';

  @override
  String get resolutionAll => 'الكل';

  @override
  String get resolutionHigh => 'عالية (1080p+)';

  @override
  String get resolutionMedium => 'متوسطة (720p)';

  @override
  String get resolutionLow => 'منخفضة (<720p)';

  @override
  String get sources => 'المصادر';

  @override
  String get audiobookChapters => 'الفصول';

  @override
  String get audiobookBookmarks => 'الإشارات المرجعية';

  @override
  String get audiobookNotes => 'الملاحظات';

  @override
  String get audiobookQueue => 'قائمة الانتظار';

  @override
  String get audiobookTimeline => 'المخطط الزمني';

  @override
  String get audiobookTimelineEmpty => 'المخطط الزمني فارغ';

  @override
  String get audiobookFocusedTimeline => 'المخطط الزمني المركّز';

  @override
  String get audiobookExportBookmarks => 'تصدير الإشارات المرجعية';

  @override
  String get audiobookExportNotes => 'تصدير الملاحظات';

  @override
  String get audiobookExportAll => 'تصدير الكل';

  @override
  String audiobookExportSuccess(String path) {
    return 'تم التصدير إلى $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'فشل التصدير: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'الكلمات';

  @override
  String get audiobookAddBookmark => 'إضافة إشارة مرجعية';

  @override
  String get audiobookAddNote => 'إضافة ملاحظة';

  @override
  String get audiobookEditNote => 'تعديل الملاحظة';

  @override
  String get audiobookNoteHint => 'اكتب ملاحظة لهذه اللحظة';

  @override
  String get audiobookSleepTimer => 'مؤقّت النوم';

  @override
  String get audiobookSleepOff => 'إيقاف';

  @override
  String get audiobookSleepEndOfChapter => 'نهاية الفصل';

  @override
  String get audiobookSleepCustom => 'مخصص';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'متبقٍ $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      many: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتان',
      zero: '$count دقيقة',
      one: 'دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'سرعة التشغيل';

  @override
  String get audiobookRemainingTime => 'المتبقي';

  @override
  String get audiobookElapsedTime => 'المنقضي';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'للخلف $seconds ث';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'للأمام $seconds ث';
  }

  @override
  String get audiobookPreviousChapter => 'الفصل السابق';

  @override
  String get audiobookNextChapter => 'الفصل التالي';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'الفصل $current من $total';
  }

  @override
  String get audiobookNoChapters => 'لا توجد فصول';

  @override
  String get audiobookNoBookmarks => 'لا توجد إشارات مرجعية بعد';

  @override
  String get audiobookNoNotes => 'لا توجد ملاحظات بعد';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'تمت إضافة إشارة مرجعية عند $position';
  }

  @override
  String get audiobookSpeedReset => 'إعادة الضبط إلى 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'حفظ';

  @override
  String get audiobookCancel => 'إلغاء';

  @override
  String get audiobookDelete => 'حذف';

  @override
  String get subtitlePreferences => 'تفضيلات الترجمة';

  @override
  String get subtitlePreferencesDescription =>
      'غيّر أوضاع الترجمة واللغات الافتراضية والمظهر وخيارات التصيير.';

  @override
  String get subtitleRendering => 'تصيير الترجمة';

  @override
  String get displayOptions => 'خيارات العرض';

  @override
  String get releaseDateAscending => 'تاريخ الإصدار (تصاعديًا)';

  @override
  String get releaseDateDescending => 'تاريخ الإصدار (تنازليًا)';

  @override
  String get groupContributions => 'تجميع المساهمات';

  @override
  String get groupMultipleRoles => 'تجميع الأدوار المتعددة';

  @override
  String get libraryWriteAccessWarningTitle =>
      'تحذير بشأن صلاحية الكتابة في المكتبة';

  @override
  String get libraryWriteAccessHowToFix => 'كيفية إصلاح ذلك:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. امنح صلاحيات الكتابة لمستخدم خدمة Jellyfin (مثل jellyfin أو PUID/PGID في Docker) على مجلدات مكتبة الوسائط في الخادم.\n\n2. أو انتقل إلى لوحة تحكم Jellyfin ← المكتبات، وعدّل هذه المكتبة، وعطّل خيار \'حفظ الصور الفنية في مجلدات الوسائط\' لتخزين الصور الفنية في قاعدة بيانات Jellyfin الداخلية.';

  @override
  String get dismiss => 'تجاهل';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'مكتبة \'$libraryName\' مضبوطة على حفظ الصور الفنية مباشرة في مجلدات الوسائط (خيار \'حفظ الصور الفنية في مجلدات الوسائط\' مُفعّل). لكن Jellyfin اختبر صلاحية الكتابة ولا يملك إذنًا بكتابة الملفات في هذا المجلد:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'يبدو أن Jellyfin فشل في تحديث الصور الفنية. مكتبتك مضبوطة على حفظ الصور الفنية مباشرة في مجلدات الوسائط (خيار \'حفظ الصور الفنية في مجلدات الوسائط\' مُفعّل). يحدث هذا الخطأ عادةً عندما لا يملك خادم Jellyfin إذنًا بكتابة الملفات في مجلدات الوسائط.';

  @override
  String get externalLists => 'القوائم الخارجية';

  @override
  String get replay => 'إعادة التشغيل';

  @override
  String get fileInformation => 'معلومات الملف';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'الحجم: $size  •  الصيغة: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'إظهار جميع مسارات الصوت ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'إظهار جميع مسارات الترجمة ($count)';
  }

  @override
  String get checkingDirectPlay => 'جارٍ التحقق من إمكانية التشغيل المباشر...';

  @override
  String get directPlayCapabilityLabel => 'إمكانية التشغيل المباشر: ';

  @override
  String get forced => 'إجباري';

  @override
  String get transcodeContainerNotSupported =>
      'صيغة الحاوية غير مدعومة من المشغّل.';

  @override
  String get transcodeVideoCodecNotSupported => 'مرمّز الفيديو غير مدعوم.';

  @override
  String get transcodeAudioCodecNotSupported => 'مرمّز الصوت غير مدعوم.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'صيغة الترجمة غير مدعومة (تتطلب الدمج).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'الملف التعريفي للصوت غير مدعوم.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'الملف التعريفي للفيديو غير مدعوم.';

  @override
  String get transcodeVideoLevelNotSupported => 'مستوى الفيديو غير مدعوم.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'دقة الفيديو غير مدعومة على هذا الجهاز.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'عمق ألوان الفيديو غير مدعوم.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'معدل إطارات الفيديو غير مدعوم.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'معدل بت الملف يتجاوز حد البث في المشغّل.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'معدل بت الفيديو يتجاوز حد البث.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'معدل بت الصوت يتجاوز حد البث.';

  @override
  String get transcodeAudioChannelsNotSupported => 'عدد قنوات الصوت غير مدعوم.';

  @override
  String get sortAlphabetical => 'أبجديًا';

  @override
  String get sortReleaseAscending => 'ترتيب الإصدار (تصاعديًا)';

  @override
  String get sortReleaseDescending => 'ترتيب الإصدار (تنازليًا)';

  @override
  String get sortCustomDragDrop => 'مخصص (سحب وإفلات)';

  @override
  String get playlistSortOptions => 'خيارات ترتيب قائمة التشغيل';

  @override
  String get resetSort => 'إعادة ضبط الترتيب';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'إعادة مشاهدة م$season:ح$episode';
  }

  @override
  String get rewatchPlaylist => 'إعادة مشاهدة قائمة التشغيل';

  @override
  String get noSubtitlesFound => 'لم يُعثر على ترجمات.';

  @override
  String get adminControls => 'أدوات المسؤول';

  @override
  String get impellerRendering => 'محرك التصيير (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller هو محرك التصيير الحديث في Flutter الذي يعتمد على GPU لحركات أكثر سلاسة وتقطّع أقل. قد يسبب خللاً في الصورة أو فيديو أسود على بعض أجهزة التلفزيون وبطاقات GPU الأقدم؛ اضبطه على إيقاف إذا واجهت ذلك. يختار الوضع التلقائي أفضل إعداد افتراضي لجهازك. أعد تشغيل Moon TV للتطبيق.';

  @override
  String get impellerAuto => 'تلقائي';

  @override
  String get impellerOn => 'تشغيل';

  @override
  String get impellerOff => 'إيقاف';

  @override
  String get impellerRestartTitle => 'يلزم إعادة التشغيل';

  @override
  String get impellerRestartMessage =>
      'يحتاج Moon TV إلى إعادة التشغيل لتغيير محرك التصيير. أغلق التطبيق الآن ثم أعد فتحه للتطبيق.';

  @override
  String get impellerCloseNow => 'إغلاق التطبيق الآن';

  @override
  String get adminRefreshLibrary => 'تحديث المكتبة';

  @override
  String get adminRefreshAllLibraries => 'تحديث جميع المكتبات';

  @override
  String get adminRepoSortDateOldest => 'تاريخ الإضافة (الأقدم أولاً)';

  @override
  String get adminRepoSortDateNewest => 'تاريخ الإضافة (الأحدث أولاً)';

  @override
  String get adminRepoSortNameAsc => 'أبجديًا (من A إلى Z)';

  @override
  String get adminRepoSortNameDesc => 'أبجديًا (من Z إلى A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'جارٍ تحميل تحليلات الخادم... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'مطابقة المصدر';

  @override
  String get imdbTop250Movies => 'أفضل 250 فيلمًا على IMDb';

  @override
  String get imdbTop250TvShows => 'أفضل 250 مسلسلاً على IMDb';

  @override
  String get imdbMostPopularMovies => 'أكثر الأفلام شعبية على IMDb';

  @override
  String get imdbMostPopularTvShows => 'أكثر المسلسلات شعبية على IMDb';

  @override
  String get imdbLowestRatedMovies => 'الأفلام الأقل تقييمًا على IMDb';

  @override
  String get imdbTopEnglishMovies => 'أفضل الأفلام الإنجليزية تقييمًا على IMDb';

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
