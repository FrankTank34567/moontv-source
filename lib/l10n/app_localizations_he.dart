// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'העדפות חשבון';

  @override
  String get interfaceLanguage => 'שפת הממשק';

  @override
  String get systemLanguageDefault => 'ברירת המחדל של המערכת';

  @override
  String get signIn => 'היכנס';

  @override
  String get empty => 'ריק';

  @override
  String connectingToServer(String serverName) {
    return 'מתחבר אל $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'סִיסמָה';

  @override
  String get username => 'שם משתמש';

  @override
  String get email => 'אֶלֶקטרוֹנִי';

  @override
  String get quickConnectInstruction =>
      'הזן את הקוד הזה בלוח המחוונים האינטרנטי של השרת שלך:';

  @override
  String get waitingForAuthorization => 'ממתין לאישור...';

  @override
  String get back => 'חזרה';

  @override
  String get serverUnavailable => 'השרת אינו זמין';

  @override
  String get loginFailed => 'הכניסה נכשלה';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect אינו זמין: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect אינו זמין ($status): $detail';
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
  String get whosWatching => 'מי צופה?';

  @override
  String get addUser => 'הוסף משתמש';

  @override
  String get selectServer => 'בחר שרת';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV גרסה $version';
  }

  @override
  String get savedServers => 'שרתים שמורים';

  @override
  String get discoveredServers => 'שרתים שהתגלו';

  @override
  String get noneFound => 'אף אחד לא נמצא';

  @override
  String get unableToConnectToServer => 'לא מצליח להתחבר לשרת';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'הוסף שרת';

  @override
  String get embyConnect => 'Emby התחבר';

  @override
  String get removeServer => 'הסר את השרת';

  @override
  String removeServerConfirmation(String serverName) {
    return 'להסיר את \"$serverName\" מרשימת השרתים שלך?';
  }

  @override
  String get cancel => 'לְבַטֵל';

  @override
  String get remove => 'הסר';

  @override
  String get connectToServer => 'התחבר לשרת';

  @override
  String get serverAddress => 'כתובת שרת';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'לְחַבֵּר';

  @override
  String get secureStorageUnavailable => 'אחסון מאובטח אינו זמין';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV לא הצליח לגשת למחזיק המפתחות של המערכת שלך. הכניסה יכולה להמשיך, אך ייתכן שאחסון אסימונים מאובטח לא יהיה זמין עד לביטול הנעילה של מחזיק המפתחות.';

  @override
  String get ok => 'בְּסֵדֶר';

  @override
  String get settingsAppearanceTheme => 'ערכת נושא לאפליקציה';

  @override
  String get detailScreenStyle => 'סגנון מסך הפרטים';

  @override
  String get detailScreenStyleSubtitle =>
      'קלאסי הוא הפריסה הממורכזת המקורית של Moon TV. מודרני הוא פריסה קולנועית רספונסיבית.';

  @override
  String get detailScreenStyleMoonfin => 'קלאסי';

  @override
  String get detailScreenStyleModern => 'מודרני';

  @override
  String get expandedTabs => 'לשוניות מורחבות';

  @override
  String get expandedTabsSubtitle =>
      'הצג אוטומטית את תוכן הלשונית בעת מעבר בין לשוניות. כבה כדי לפתוח ולסגור כל לשונית ידנית.';

  @override
  String get showTechnicalDetails => 'להציג פרטים טכניים?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'הצג מידע על קודק, רזולוציה וזרם בתקציר הכרזה';

  @override
  String get recommendationSystem => 'מערכת ההמלצות';

  @override
  String get recommendationSystemSubtitle =>
      'השתמש באלגוריתם הספרייה המקומית של Moon TV Recommends או במדדי הדמיון המקוונים של TMDb. לתשומת לבך: המלצות מקוונות מחייבות הגדרה של \"לְגַלוֹת\".';

  @override
  String get recommendationSystemMoonfin => 'Moon TV Recommends';

  @override
  String get recommendationSystemTmdb => 'דמיון TMDb';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'להחיל מגבלת דירוג הורים?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'הגבל את ההצעות של Moon TV Recommends לפי דירוג ההורים של המדיה';

  @override
  String get interfaceStyle => 'סגנון הממשק';

  @override
  String get interfaceStyleSubtitle =>
      'אוטומטי מתאים את עצמו למכשיר שלך. בחר Apple או Material כדי לכפות מראה מסוים.';

  @override
  String get interfaceStyleAutomatic => 'אוטומטי';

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
  String get glassQuality => 'איכות הזכוכית';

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
      'אוטומטי בוחר את אפקט הזכוכית הטוב ביותר למכשיר זה. מלא כופה טשטוש אמיתי; מופחת משתמש בזכוכית קלת משקל שחוסכת בצריכת ה-GPU.';

  @override
  String get glassQualityAuto => 'אוטומטי';

  @override
  String get glassQualityFull => 'מלא';

  @override
  String get glassQualityReduced => 'מופחת';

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
      'מעבר בין Moonfin ל-Neon Pulse מבלי להפעיל מחדש את האפליקציה';

  @override
  String get customThemeTitle => 'ערכת נושא מותאמת';

  @override
  String get customThemeSubtitle =>
      'ערכות נושא מותאמות משנות רכיבים חזותיים ברחבי Moon TV. בחר אחת מהאפשרויות כדי להתאים לסגנון שלך.';

  @override
  String get keyboardPreferSystemIme => 'העדף את מקלדת המערכת';

  @override
  String get keyboardPreferSystemImeDescription =>
      'השתמש בשיטת הקלט של המכשיר כברירת מחדל להזנת טקסט';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'קלאסי';

  @override
  String get themeMoonfinSubtitle => 'ברירת המחדל המקורית והנקייה.';

  @override
  String get themeNeonPulse => 'דופק ניאון';

  @override
  String get themeNeonPulseSubtitle =>
      'עיצוב גלי סינת\' עם זוהר מגנטה, טקסט בצבע ציאן וניגודיות כרום חזקה יותר';

  @override
  String get themeGlass => 'זכוכית';

  @override
  String get themeGlassSubtitle =>
      'עיצוב זכוכית נוזלית עם רקע מדורג נע, משטחים חלביים ונגיעת כחול של Apple';

  @override
  String get theme8BitHero => 'גיבור 8-ביט';

  @override
  String get theme8BitHeroSubtitle =>
      'עיצוב פיקסל-ארט רטרו עם פלטה עבה, מסגרות מרובעות, צללים חדים וגופן פיקסלים';

  @override
  String get embyConnectSignInSubtitle => 'היכנס עם חשבון Emby Connect שלך';

  @override
  String get emailOrUsername => 'אימייל או שם משתמש';

  @override
  String get selectAServer => 'בחר שרת';

  @override
  String get tryAgain => 'נסה שוב';

  @override
  String get noLinkedServers => 'אין שרתים מקושרים לחשבון Emby Connect זה';

  @override
  String get invalidEmbyConnectCredentials =>
      'אישורים לא חוקיים של Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'שם משתמש או סיסמה לא חוקיים של Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'השרת אינו תומך בחילופי Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'שגיאת רשת בעת יצירת קשר עם Emby Connect או עם השרת הנבחר';

  @override
  String get loadingLinkedServers => 'טוען שרתים מקושרים...';

  @override
  String get connectingToServerEllipsis => 'מתחבר לשרת...';

  @override
  String get noReachableAddress => 'לא סופקה כתובת נגישה';

  @override
  String get invalidServerExchangeResponse =>
      'תגובה לא חוקית מנקודת הקצה של החלפת שרת';

  @override
  String unableToConnectTo(String target) {
    return 'לא ניתן להתחבר אל $target';
  }

  @override
  String get exitApp => 'לצאת מ- Moon TV?';

  @override
  String get exitAppConfirmation => 'האם אתה בטוח שאתה רוצה לצאת?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'יְצִיאָה';

  @override
  String get gameMenu => 'תפריט';

  @override
  String get gamePaused => 'מושהה';

  @override
  String get gameSaveState => 'שמור מצב';

  @override
  String get games => 'משחקים';

  @override
  String get gameLoadState => 'טען מצב';

  @override
  String get gameFastForward => 'הרצה מהירה';

  @override
  String get gameEmulatorSettings => 'הגדרות אמולטור';

  @override
  String get gameNoCoreOptions => 'לליבה זו אין אפשרויות להתאמה.';

  @override
  String get gameHoldToOpenMenu => 'החזק כדי לפתוח את התפריט';

  @override
  String get gamePlaybackUnsupported =>
      'הפעלת משחקים אינה נתמכת עדיין במכשיר זה.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'לא ניתן היה לטעון שורות בית';

  @override
  String get noHomeRowsHint => 'נסה לרענן או לצמצם חלקי בית פעילים.';

  @override
  String get retryHomeRows => 'נסה שוב את שורות הבית';

  @override
  String get guide => 'מַדְרִיך';

  @override
  String get recordings => 'הקלטות';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'לוּחַ זְמַנִים';

  @override
  String get noItemsFound => 'לא נמצאו פריטים';

  @override
  String get home => 'דף הבית';

  @override
  String get browseAll => 'עיין בהכל';

  @override
  String get genres => 'ז\'אנרים';

  @override
  String get collectionPlaceholder => 'פריטי אוסף יופיעו כאן';

  @override
  String get browseByLetter => 'דפדוף לפי אותיות';

  @override
  String get alphabeticalBrowsePlaceholder => 'עיון באלפביתי יופיע כאן';

  @override
  String get suggestions => 'הצעות';

  @override
  String get suggestionsPlaceholder => 'פריטים מוצעים יופיעו כאן';

  @override
  String get failedToLoadLibraries => 'טעינת הספריות נכשלה';

  @override
  String get noLibrariesFound => 'לא נמצאו ספריות';

  @override
  String get library => 'ספרייה';

  @override
  String get displaySettings => 'הגדרות תצוגה';

  @override
  String get allGenres => 'כל הז\'אנרים';

  @override
  String get noGenresFound => 'לא נמצאו ז\'אנרים';

  @override
  String failedToLoadFolderError(String error) {
    return 'טעינת התיקייה נכשלה: $error';
  }

  @override
  String get thisFolderIsEmpty => 'התיקיה הזו ריקה';

  @override
  String itemCountLabel(int count) {
    return '$count פריטים';
  }

  @override
  String get failedToLoadFavorites => 'טעינת המועדפים נכשלה';

  @override
  String get retry => 'נסה שוב';

  @override
  String get noFavoritesYet => 'עדיין אין מועדפים';

  @override
  String get favorites => 'מועדפים';

  @override
  String totalCountItems(int count) {
    return '$count פריטים';
  }

  @override
  String get continuing => 'ממשיכים';

  @override
  String get ended => 'הסתיים';

  @override
  String get sortAndFilter => 'מיון וסנן';

  @override
  String get sortBy => 'מיין לפי';

  @override
  String get display => 'לְהַצִיג';

  @override
  String get small => 'קָטָן';

  @override
  String get medium => 'בֵּינוֹנִי';

  @override
  String get large => 'גָדוֹל';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — ז\'אנרים';
  }

  @override
  String get views => 'צפיות';

  @override
  String get albums => 'אלבומים';

  @override
  String get albumArtists => 'אמני אלבום';

  @override
  String get artists => 'אמנים';

  @override
  String get bookmarks => 'סימניות';

  @override
  String get noSavedBookmarks => 'אין עדיין סימניות שמורות עבור הכותר הזה.';

  @override
  String get openBook => 'פתח ספר';

  @override
  String get chapter => 'פֶּרֶק';

  @override
  String get page => 'עַמוּד';

  @override
  String get bookmark => 'סימניה';

  @override
  String get justNow => 'זֶה עַתָה';

  @override
  String minutesAgo(int count) {
    return 'לפני $count דק\'';
  }

  @override
  String hoursAgo(int count) {
    return 'לפני $count שע\'';
  }

  @override
  String daysAgo(int count) {
    return 'לפני $count ימים';
  }

  @override
  String get discoverySubjects => 'נושאי גילוי';

  @override
  String get pickDiscoverySubjects =>
      'בחר אילו עדכוני נושאים להציג ב-Discover.';

  @override
  String get apply => 'החל';

  @override
  String get openLink => 'פתח קישור';

  @override
  String get scanWithYourPhone => 'סרוק עם הטלפון שלך';

  @override
  String get audiobookGenres => 'ז\'אנרים של ספרי שמע';

  @override
  String get pickAudiobookGenres =>
      'בחר אילו ז\'אנרים להצגה ב- Audiobook Discover.';

  @override
  String get discoverAudiobooks => 'גלה ספרי אודיו';

  @override
  String get librivoxDescription => 'כותרים פופולריים ברשות הרבים מ-LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count כותרים';
  }

  @override
  String get scrollLeft => 'גלול שמאלה';

  @override
  String get scrollRight => 'גלול ימינה';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'לא ניתן לטעון את הז\'אנר הזה כרגע.';

  @override
  String get continueReading => 'המשך קריאה';

  @override
  String get savedHighlights => 'הדגשות שמורות';

  @override
  String get continueListening => 'המשך להקשיב';

  @override
  String get listen => 'לְהַקְשִׁיב';

  @override
  String get resume => 'המשך';

  @override
  String get failedToLoadLibrary => 'טעינת הספרייה נכשלה';

  @override
  String get popularNow => 'פופולרי עכשיו';

  @override
  String get savedForLater => 'נשמר למועד מאוחר יותר';

  @override
  String get topListens => 'האזנות מובילות';

  @override
  String get unreadDiscoveries => 'תגליות שלא נקראו';

  @override
  String get pickUpAgain => 'תרים שוב';

  @override
  String get bookHighlightsDescription =>
      'הספרים שלך עם דגשים, מועדפים או התקדמות הקריאה.';

  @override
  String get handPickedFromLibrary => 'נבחר ידנית מהספרייה שלך.';

  @override
  String get handPickedFromListeningQueue => 'נבחר ידנית מתוך תור ההאזנה שלך.';

  @override
  String get booksWithHighlights =>
      'ספרים עם דגשים, מועדפים או התקדמות בקריאה.';

  @override
  String get jumpBackNarration => 'קפוץ חזרה לקריינות מבלי לחפש את המקום שלך.';

  @override
  String get unreadBooksReady => 'ספרים שלא נקראו מוכנים לשעה השקטה הבאה.';

  @override
  String get quickAccessFavorites =>
      'גישה מהירה לספרים שאתה כל הזמן חוזר אליהם.';

  @override
  String get searchAudiobooks => 'חפש ספרי שמע';

  @override
  String get searchYourLibrary => 'חפש בספרייה שלך';

  @override
  String get pickUpStory => 'תמשיך את הסיפור מאיפה שהפסקת';

  @override
  String get savedPlacesChapters => 'המקומות השמורים והפרקים הלא גמורים שלך';

  @override
  String authorsCount(int count) {
    return '$count מחברים';
  }

  @override
  String genresCount(int count) {
    return '$count ז\'אנרים';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% הושלמו';
  }

  @override
  String get readyWhenYouAre => 'מוכן כשאתה';

  @override
  String get details => 'פרטים';

  @override
  String get listeningRoom => 'חדר האזנה';

  @override
  String get bookmarksAndProgress => 'סימניות והתקדמות';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count כותרים מסודרים לעיון שמתמקד בקריאה.';
  }

  @override
  String get titles => 'כותרים';

  @override
  String get allTitles => 'כל הכותרות';

  @override
  String get authors => 'מחברים';

  @override
  String get browseByAuthor => 'דפדוף לפי מחבר';

  @override
  String get browseByGenre => 'דפדף לפי ז\'אנר';

  @override
  String get discover => 'לְגַלוֹת';

  @override
  String get trendingTitlesOpenLibrary =>
      'כותרות פופולריות לפי נושא מ-Open Library.';

  @override
  String get noBookmarkedItems => 'עדיין אין פריטים מסומנים';

  @override
  String get nothingMatchesSection =>
      'שום דבר עדיין לא תואם את הסעיף הזה. נסה כרטיסייה אחרת או חזור לאחר סיום סנכרון הספרייה.';

  @override
  String noLabelFound(String label) {
    return 'לא נמצאו $label';
  }

  @override
  String get folder => 'תיקיה';

  @override
  String get filters => 'מסננים';

  @override
  String get readingStatus => 'סטטוס קריאה';

  @override
  String get playedStatus => 'סטטוס שיחק';

  @override
  String get readStatus => 'לִקְרוֹא';

  @override
  String get watched => 'נצפה';

  @override
  String get unwatched => 'לא נצפה';

  @override
  String get seriesStatus => 'סטטוס סדרה';

  @override
  String get allLibraries => 'כל הספריות';

  @override
  String get books => 'ספרים';

  @override
  String get latestBooks => 'הספרים האחרונים';

  @override
  String get latestAudiobooks => 'ספרי השמע האחרונים';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ספרים',
      two: 'שני ספרים',
      one: 'ספר אחד',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'ספר';

  @override
  String get bookFormatAudiobook => 'ספר שמע';

  @override
  String bookPercentRead(int percent) {
    return '$percent% נקראו';
  }

  @override
  String bookTimeLeft(String time) {
    return 'נותרו $time';
  }

  @override
  String get bookHeroRead => 'קרא';

  @override
  String get bookHeroListen => 'האזן';

  @override
  String get author => 'מְחַבֵּר';

  @override
  String get unknownAuthor => 'מחבר לא ידוע';

  @override
  String get uncategorized => 'לא מסווג';

  @override
  String get overview => 'סקירה כללית';

  @override
  String get noLibrivoxDescription =>
      'לא סיפק עדיין תיאור על ידי LibriVox עבור כותר זה.';

  @override
  String get readers => 'קוראים';

  @override
  String get openLinks => 'פתח קישורים';

  @override
  String get librivoxPage => 'עמוד LibriVox';

  @override
  String get internetArchive => 'ארכיון אינטרנט';

  @override
  String get rssFeed => 'הזנת RSS';

  @override
  String get downloadZip => 'הורד את Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count חלקים';
  }

  @override
  String get noOpenLibraryOverview =>
      'אין עדיין סקירה כללית זמינה מ-Open Library עבור כותר זה.';

  @override
  String get subjects => 'נושאים';

  @override
  String get all => 'כֹּל';

  @override
  String booksCount(int count) {
    return '$count ספרים';
  }

  @override
  String get couldNotLoadSubject => 'לא ניתן לטעון נושא זה כעת.';

  @override
  String get audiobookDetails => 'פרטי ספר שמע';

  @override
  String authorsCountTitle(int count) {
    return '$count מחברים';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ספרי שמע',
      two: 'שני ספרי שמע',
      one: 'ספר שמע אחד',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'רשימת רצועות';

  @override
  String get itemListPlaceholder => 'רשימת הפריטים תופיע כאן';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'מחק';

  @override
  String get save => 'שמור';

  @override
  String get moreLikeThis => 'עוד כאלה';

  @override
  String get castAndCrew => 'שחקנים וצוות';

  @override
  String get collection => 'גְבִיָה';

  @override
  String get episodes => 'פרקים';

  @override
  String get seasons => 'עונות';

  @override
  String get chapters => 'פרקים';

  @override
  String get features => 'תכונות';

  @override
  String get movies => 'סרטים';

  @override
  String get musicVideos => 'קליפים';

  @override
  String get series => 'סדרות';

  @override
  String get other => 'אַחֵר';

  @override
  String get discography => 'דיסקוגרפיה';

  @override
  String get similarArtists => 'אמנים דומים';

  @override
  String get tableOfContents => 'תוֹכֶן הָעִניָנִים';

  @override
  String get tracklist => 'רשימת רצועות';

  @override
  String discNumber(int number) {
    return 'דיסק $number';
  }

  @override
  String get biography => 'בִּיוֹגְרַפִיָה';

  @override
  String get authorDetails => 'פרטי מחבר';

  @override
  String get noOverviewAvailable =>
      'אין עדיין סקירה כללית זמינה עבור הכותר הזה.';

  @override
  String get noBiographyAvailable => 'אין ביוגרפיה זמינה עבור מחבר זה.';

  @override
  String get noBooksFound => 'לא נמצאו ספרים עבור מחבר זה.';

  @override
  String get unableToLoadAuthorDetails => 'לא ניתן לטעון את פרטי המחבר כרגע.';

  @override
  String firstPublished(int year) {
    return 'פורסם לראשונה ב-$year';
  }

  @override
  String published(int year) {
    return 'פורסם ב-$year';
  }

  @override
  String get publicationDateUnknown => 'תאריך פרסום לא ידוע';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count עונות',
      two: 'שתי עונות',
      one: 'עונה אחת',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'מסתיים ב-$time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'פריטים';

  @override
  String get extras => 'תוספות';

  @override
  String get behindTheScenes => 'מאחורי הקלעים';

  @override
  String get deletedScenes => 'סצנות שנמחקו';

  @override
  String get featurettes => 'סרטונים נלווים';

  @override
  String get interviews => 'ראיונות';

  @override
  String get scenes => 'סצנות';

  @override
  String get shorts => 'סרטים קצרים';

  @override
  String timeRemaining(String time) {
    return 'נותרו $time';
  }

  @override
  String endsIn(String time) {
    return 'מסתיים בעוד $time';
  }

  @override
  String get view => 'נוֹף';

  @override
  String get resumeReading => 'המשך קריאה';

  @override
  String get read => 'לִקְרוֹא';

  @override
  String resumeFrom(String position) {
    return 'המשך מ-$position';
  }

  @override
  String get startOver => 'התחל מחדש';

  @override
  String get restart => 'הפעל מחדש';

  @override
  String get readOffline => 'קרא במצב לא מקוון';

  @override
  String get playOffline => 'שחק במצב לא מקוון';

  @override
  String get audio => 'שֶׁמַע';

  @override
  String get subtitles => 'כתוביות';

  @override
  String get version => 'גִרְסָה';

  @override
  String get cast => 'שידור';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'טריילר';

  @override
  String get finished => 'גָמוּר';

  @override
  String get unread => 'לא נקרא';

  @override
  String get favorited => 'מועדף';

  @override
  String get favorite => 'מוּעֲדָף';

  @override
  String get playlist => 'רשימת השמעה';

  @override
  String get downloaded => 'הורד';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'הורד הכל';

  @override
  String get download => 'הורד';

  @override
  String get deleteDownloaded => 'מחק הורדה';

  @override
  String get goToSeries => 'לך לסדרה';

  @override
  String get editMetadata => 'ערוך מטא נתונים';

  @override
  String get less => 'פָּחוֹת';

  @override
  String get more => 'יוֹתֵר';

  @override
  String get deleteItem => 'מחק פריט';

  @override
  String get deletePlaylist => 'מחק רשימת השמעה';

  @override
  String get deletePlaylistMessage => 'למחוק את הפלייליסט הזה מהשרת?';

  @override
  String get deleteItemMessage => 'למחוק את הפריט הזה מהשרת?';

  @override
  String get failedToDeletePlaylist => 'מחיקת הפלייליסט נכשלה';

  @override
  String get failedToDeleteItem => 'מחיקת הפריט נכשלה';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'שנה שם רשימת השמעה';

  @override
  String get playlistName => 'שם רשימת ההשמעה';

  @override
  String get deleteDownloadedAlbum => 'מחק את האלבום שהורד';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'למחוק את הרצועות שהורדו עבור \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'רצועות שהורדו נמחקו';

  @override
  String get downloadedTracksDeleteFailed =>
      'לא ניתן היה למחוק חלק מהרצועות שהורדו';

  @override
  String get noTracksLoaded => 'לא נטענו רצועות';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'לא נטענו $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'מוריד את $title ($count פריטים)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'האם למחוק את \"$name\" מהשרת? לא ניתן לבטל פעולה זו.';
  }

  @override
  String get itemDeleted => 'הפריט נמחק';

  @override
  String get noPlayableTrailerFound => 'לא נמצא טריילר שניתן לשחק.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'פורמט ספר לא נתמך: .$extension';
  }

  @override
  String get audioTrack => 'רצועת אודיו';

  @override
  String get subtitleTrack => 'רצועת כתוביות';

  @override
  String get none => 'ללא';

  @override
  String get downloadSubtitlesLabel => 'הורד כתוביות...';

  @override
  String get searchOpenSubtitlesPlugin => 'חפש באמצעות הפלאגין OpenSubtitles';

  @override
  String get downloadSubtitles => 'הורד כתוביות';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'הכתובית שנבחרה אינה חוקית.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'הכתובית הורדה ונבחרה: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'הורדת כתוביות. עשוי לקחת רגע עד שיופיע בזמן שJellyfin מרענן את הפריט.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'לא נמצאו כתוביות מרוחקות עבור $language.';
  }

  @override
  String get selectVersion => 'בחר גרסה';

  @override
  String versionNumber(int number) {
    return 'גרסה $number';
  }

  @override
  String get downloadAllQuality => 'הורד הכל - איכות';

  @override
  String get downloadQuality => 'איכות הורדה';

  @override
  String get originalFileNoReencoding => 'קובץ מקורי, ללא קידוד מחדש';

  @override
  String get originalFilesNoReencoding => 'קבצים מקוריים, ללא קידוד מחדש';

  @override
  String get noEpisodesLoaded => 'לא נטענו פרקים';

  @override
  String downloadingItem(String name, String quality) {
    return 'מוריד את $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'מחק קבצים שהורדת';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'למחוק את הקבצים המקומיים של $typeLabel?\n\nפעולה זו תפנה שטח אחסון. תוכל להוריד אותם שוב מאוחר יותר.';
  }

  @override
  String get downloadedFilesDeleted => 'קבצים שהורדו נמחקו';

  @override
  String get failedToDeleteFiles => 'מחיקת הקבצים נכשלה';

  @override
  String get deleteFiles => 'מחק קבצים';

  @override
  String get director => 'מְנַהֵל';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'במאים';

  @override
  String get writer => 'תסריטאי';

  @override
  String get writers => 'תסריטאים';

  @override
  String get studio => 'סטוּדִיוֹ';

  @override
  String studioMoreCount(int count) {
    return '+$count נוספים';
  }

  @override
  String totalEpisodes(int count) {
    return '$count פרקים';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'פרק $number';
  }

  @override
  String chapterNumber(int number) {
    return 'פרק $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count רצועות',
      two: 'שתי רצועות',
      one: 'רצועה אחת',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פרקים',
      two: 'שני פרקים',
      one: 'פרק אחד',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'נולד ב-$date';
  }

  @override
  String died(String date) {
    return 'נפטר ב-$date';
  }

  @override
  String age(int age) {
    return 'גיל $age';
  }

  @override
  String get showLess => 'הצג פחות';

  @override
  String get readMore => 'קרא עוד';

  @override
  String get shuffle => 'ערבוב';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'ערבב את כל המוזיקה';

  @override
  String get carSignInPrompt => 'היכנס ל-Moon TV בטלפון שלך';

  @override
  String get carServerUnreachable => 'לא ניתן להגיע לשרת שלך';

  @override
  String downloadsCount(int count) {
    return '$count הורדות';
  }

  @override
  String get perfectMatch => 'התאמה מושלמת';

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
    return '$count ערוצים';
  }

  @override
  String get mono => 'מונו';

  @override
  String get stereo => 'סטריאו';

  @override
  String remoteSubtitlePermissionError(String action) {
    return '$action של כתוביות מרוחקות מחייב הרשאת ניהול כתוביות של Jellyfin עבור משתמש זה.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'לא ניתן לבצע $action של כתוביות: הכותר הזה לא נמצא.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return '$action של כתוביות מרוחקות נכשל: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'לא ניתן לבצע $action של כתוביות כרגע. נסה שוב בעוד רגע.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'לא ניתן לבצע $action לכתוביות מרוחקות.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'כל הפרקים שהורדו עבור \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'כל הפרקים שהורדו בעונה זו';

  @override
  String get stillWatching => 'עדיין צופה?';

  @override
  String get unableToLoadTrailerStream => 'לא ניתן לטעון את זרם הטריילר.';

  @override
  String get trailerTimedOut => 'תם הזמן הקצוב של הטריילר בזמן הטעינה.';

  @override
  String get playbackFailedForTrailer => 'ההשמעה של הטריילר הזה נכשלה.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'העברה אינה זמינה במהלך הפעלה במצב לא מקוון.';

  @override
  String castActionFailed(String label, String error) {
    return 'פעולת $label נכשלה: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'הגדרת עוצמת הקול של ה-Cast נכשלה: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'פקדי $label';
  }

  @override
  String get deviceVolume => 'עוצמת הקול של המכשיר';

  @override
  String get unavailable => 'לא זמין';

  @override
  String get syncPosition => 'מיקום סנכרון';

  @override
  String stopCast(String label) {
    return 'עצור את $label';
  }

  @override
  String get queueIsEmpty => 'התור ריק';

  @override
  String trackNumber(int number) {
    return 'רצועה $number';
  }

  @override
  String get remotePlayback => 'השמעה מרחוק';

  @override
  String get castingToGoogleCast => 'העברה ל-Google Cast';

  @override
  String get castingViaAirPlay => 'ליהוק באמצעות AirPlay';

  @override
  String get castingViaDlna => 'ליהוק באמצעות DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds שניות';
  }

  @override
  String get longPressToUnlock => 'לחץ לחיצה ארוכה כדי לפתוח';

  @override
  String get off => 'כבוי';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'אוטומטי';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'ביטול קצב סיביות';

  @override
  String get audioDelay => 'השהיית שמע';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'עיכוב כתוביות';

  @override
  String get reset => 'איפוס';

  @override
  String get playbackInformation => 'מידע השמעה';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'השמעה';

  @override
  String get playMethod => 'שיטת משחק';

  @override
  String get directPlay => 'משחק ישיר';

  @override
  String get transcoding => 'המרת קידוד';

  @override
  String get transcodeReasons => 'סיבות להמרה';

  @override
  String get player => 'נגן';

  @override
  String get container => 'מְכוֹלָה';

  @override
  String get bitrate => 'קצב סיביות';

  @override
  String get video => 'וִידֵאוֹ';

  @override
  String get resolution => 'הַחְלָטָה';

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
  String get codec => 'קודק';

  @override
  String get videoBitrate => 'קצב סיביות של וידאו';

  @override
  String get track => 'רצועה';

  @override
  String get channels => 'ערוצים';

  @override
  String get audioBitrate => 'אודיו Bitrate';

  @override
  String get sampleRate => 'קצב דגימה';

  @override
  String get format => 'פוּרמָט';

  @override
  String get type => 'סוּג';

  @override
  String get external => 'חִיצוֹנִי';

  @override
  String get embedded => 'מוטבע';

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
    return 'שגיאת הפעלה של $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'טעינת פרטי הספר נכשלה: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'עיבוד EPUB בתוך האפליקציה אינו זמין בפלטפורמה זו עדיין.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'פורמט זה (.$extension) עדיין לא ניתן להצגה בתוך האפליקציה.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'עיבוד מסמכים משובצים אינו זמין בפלטפורמה זו.';

  @override
  String get couldNotOpenExternalViewer =>
      'לא ניתן היה לפתוח את המציג החיצוני.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'פתיחת הקורא המובנה נכשלה: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'סימנייה כבר נשמרה ב-$label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'סימנייה נוספה: $label';
  }

  @override
  String get noBookmarksYet =>
      'עדיין אין סימניות.\nהקש על סמל הסימניה בזמן הקריאה כדי לשמור את המיקום שלך.';

  @override
  String get noTableOfContentsAvailable => 'אין תוכן עניינים זמין';

  @override
  String pageLabel(int number) {
    return 'עמוד $number';
  }

  @override
  String get position => 'מַצָב';

  @override
  String get bookReader => 'קורא ספרים';

  @override
  String formatExtension(String extension) {
    return 'פורמט: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% נקראו';
  }

  @override
  String get updating => 'עִדכּוּן...';

  @override
  String get markUnread => 'סמן לא נקרא';

  @override
  String get markAsRead => 'סמן כקריאה';

  @override
  String get reloadReader => 'טען מחדש את הקורא';

  @override
  String get noPagesFound => 'לא נמצאו דפים.';

  @override
  String get failedToDecodePageImage => 'פענוח תמונת העמוד נכשל.';

  @override
  String resetZoom(String zoom) {
    return 'אפס תקריב (${zoom}x)';
  }

  @override
  String get singlePage => 'עמוד בודד';

  @override
  String get twoPageSpread => 'פריסה של שני עמודים';

  @override
  String get addBookmark => 'הוסף סימניה';

  @override
  String get bookmarksEllipsis => 'סימניות...';

  @override
  String get markedAsRead => 'סומן כנקרא';

  @override
  String get markedAsUnread => 'סומן כלא נקרא';

  @override
  String failedToUpdateReadState(String error) {
    return 'עדכון מצב הקריאה נכשל: $error';
  }

  @override
  String get themeSystem => 'נושא: מערכת';

  @override
  String get themeLight => 'נושא: אור';

  @override
  String get themeDark => 'נושא: כהה';

  @override
  String get themeSepia => 'נושא: ספיה';

  @override
  String get invertColorsFixedLayout => 'היפוך צבעים (פריסה קבועה)';

  @override
  String get invertColorsPdf => 'הפוך צבעים (PDF)';

  @override
  String get preparingInAppReader => 'מכין קורא בתוך האפליקציה...';

  @override
  String get pdfDataNotAvailable => 'נתוני PDF אינם זמינים.';

  @override
  String get readerFallbackModeActive => 'מצב החזרה של הקורא פעיל';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'פלטפורמה זו אינה תומכת במנוע המסמכים המובנה עבור קובצי $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'השתמש ב-Reload Reader לאחר מעבר ליעד פלטפורמה נתמך (אנדרואיד, iOS, macOS).';

  @override
  String get openExternally => 'פתח חיצוני';

  @override
  String get noEpubChaptersFound => 'לא נמצאו פרקי EPUB.';

  @override
  String get readerNotReady => 'הקורא לא מוכן.';

  @override
  String get seriesRecordings => 'הקלטות סדרה';

  @override
  String get now => 'עַכשָׁיו';

  @override
  String get sports => 'ספורט';

  @override
  String get news => 'חֲדָשׁוֹת';

  @override
  String get kids => 'ילדים';

  @override
  String get premiere => 'בְּכוֹרָה';

  @override
  String get guideTimeline => 'ציר זמן מדריך';

  @override
  String failedToLoadGuide(String error) {
    return 'טעינת לוח השידורים נכשלה: $error';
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
  String get noChannelsFound => 'לא נמצאו ערוצים';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'לִחיוֹת';

  @override
  String guideNextProgram(String time, String title) {
    return 'הבא: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'נותרו $minutes דק\'';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'נותרו $hours שע\'';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'נותרו $hours שע\' $minutes דק\'';
  }

  @override
  String get movie => 'סֶרֶט';

  @override
  String get removedFromFavoriteChannels => 'הוסר מהערוצים המועדפים';

  @override
  String get addedToFavoriteChannels => 'נוסף לערוצים מועדפים';

  @override
  String get failedToUpdateFavoriteChannel => 'עדכון הערוץ המועדף נכשל';

  @override
  String get unfavoriteChannel => 'ערוץ לא אהוב';

  @override
  String get favoriteChannel => 'ערוץ אהוב';

  @override
  String get record => 'הקלט';

  @override
  String get cancelRecordingAction => 'בטל הקלטה';

  @override
  String get programSetToRecord => 'התוכנית נקבעה להקלטה';

  @override
  String get recordingCancelled => 'ההקלטה בוטלה';

  @override
  String get unableToCreateRecording => 'לא ניתן ליצור הקלטה';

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
  String get watch => 'צפה';

  @override
  String get close => 'סגור';

  @override
  String failedToPlayChannel(String name) {
    return 'לא ניתן להפעיל את $name';
  }

  @override
  String get failedToLoadRecordings => 'טעינת ההקלטות נכשלה';

  @override
  String get scheduledInNext24Hours => 'מתוכנן ב-24 השעות הבאות';

  @override
  String get recentRecordings => 'הקלטות אחרונות';

  @override
  String get tvSeries => 'סדרת טלוויזיה';

  @override
  String get failedToLoadSchedule => 'טעינת לוח הזמנים נכשלה';

  @override
  String get noScheduledRecordings => 'אין הקלטות מתוזמנות';

  @override
  String get cancelRecording => 'לבטל את ההקלטה?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'לבטל את ההקלטה המתוכננת של \"$name\"?';
  }

  @override
  String get no => 'לא';

  @override
  String get yesCancel => 'כן, בטל';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'ביטול ההקלטה נכשל';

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
  String get failedToLoadSeriesRecordings => 'טעינת הקלטות הסדרה נכשלה';

  @override
  String get noSeriesRecordings => 'אין הקלטות סדרה';

  @override
  String get cancelSeriesRecording => 'בטל את הקלטת הסדרה';

  @override
  String get cancelSeriesRecordingQuestion => 'לבטל את הקלטת הסדרה?';

  @override
  String stopRecordingName(String name) {
    return 'להפסיק את ההקלטה של \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording => 'ביטול הקלטת הסדרה נכשל';

  @override
  String get searchThisLibrary => 'חפש בספרייה זו...';

  @override
  String get searchEllipsis => 'לְחַפֵּשׂ...';

  @override
  String noResultsForQuery(String query) {
    return 'אין תוצאות עבור \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'החיפוש נכשל: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'סוג חשבון \"לְגַלוֹת\"';

  @override
  String get jellyfinAccount => 'חשבון השרת';

  @override
  String get localAccount => 'מְקוֹמִי';

  @override
  String get savedMedia => 'מדיה שמורה';

  @override
  String get tvShows => 'תוכניות טלוויזיה';

  @override
  String get music => 'מוּסִיקָה';

  @override
  String get musicAlbums => 'אלבומי מוזיקה';

  @override
  String get noMediaInFilter => 'אין מדיה במסנן זה';

  @override
  String get noDownloadedMediaYet => 'עדיין לא הורדת מדיה';

  @override
  String get browseLibrary => 'עיין בספרייה';

  @override
  String get deleteDownload => 'מחק הורדה';

  @override
  String removeItemAndFiles(String name) {
    return 'להסיר את \"$name\" ואת הקבצים שלו?';
  }

  @override
  String tracksCount(int count) {
    return '$count רצועות';
  }

  @override
  String get album => 'אַלבּוֹם';

  @override
  String get playAlbum => 'הפעל אלבום';

  @override
  String failedToLoadAlbum(String error) {
    return 'טעינת האלבום נכשלה: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'לא נמצאו רצועות שהורדו עבור $name.';
  }

  @override
  String get season => 'עונה';

  @override
  String get errorLoadingEpisodes => 'שגיאה בטעינת פרקים';

  @override
  String get noDownloadedEpisodes => 'אין פרקים שהורדו';

  @override
  String get deleteEpisode => 'מחק את הפרק';

  @override
  String removeName(String name) {
    return 'להסיר את \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes דק\'';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'ע$season פ$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'פרק $number';
  }

  @override
  String get seriesNotFound => 'סדרה לא נמצאה';

  @override
  String get errorLoadingSeries => 'שגיאה בטעינת הסדרה';

  @override
  String get downloadedEpisodes => 'פרקים שהורדו';

  @override
  String seasonNumber(int number) {
    return 'עונה $number';
  }

  @override
  String seasonChip(int number) {
    return 'ע$number';
  }

  @override
  String get specials => 'מבצעים';

  @override
  String get deleteSeason => 'מחק עונה';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'למחוק את כל הפרקים שהורדו ב$season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פרקים',
      two: 'שני פרקים',
      one: 'פרק אחד',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'ניהול אחסון';

  @override
  String get storageBreakdown => 'התמוטטות אחסון';

  @override
  String get downloadedItems => 'פריטים שהורדו';

  @override
  String get deleteAllDownloads => 'מחק את כל ההורדות';

  @override
  String get deleteAllDownloadsWarning =>
      'פעולה זו תסיר את כל קובצי המדיה שהורדת ולא ניתן לבטלה.';

  @override
  String get deleteAll => 'מחק הכל';

  @override
  String get deleteSelected => 'מחק את נבחרות';

  @override
  String deleteSelectedCount(int count) {
    return 'למחוק $count פריטים שהורדו?';
  }

  @override
  String get musicAndAudiobooks => 'מוזיקה וספרי שמע';

  @override
  String get images => 'תמונות';

  @override
  String get database => 'מסד נתונים';

  @override
  String ofStorageLimit(String limit) {
    return 'מתוך מגבלה של $limit';
  }

  @override
  String get settings => 'הגדרות';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'אימות';

  @override
  String get autoLoginServerManagement => 'כניסה אוטומטית, ניהול שרתים';

  @override
  String get pinCode => 'קוד PIN';

  @override
  String get setUpPinCodeProtection => 'הגדר הגנת קוד PIN';

  @override
  String get parentalControls => 'בקרת הורים';

  @override
  String get contentRatingRestrictions => 'הגבלות על דירוג תוכן';

  @override
  String get bitRateResolutionBehavior => 'קצב סיביות, רזולוציה, התנהגות';

  @override
  String get languageSizeAppearance => 'שפה, גודל, מראה';

  @override
  String get qualityStorage => 'איכות, אחסון';

  @override
  String get serverSyncAndPluginStatus => 'סטטוס סנכרון שרת ופלאגין';

  @override
  String get mediaRequestIntegration => 'שילוב בקשות מדיה';

  @override
  String get switchServer => 'החלף שרת';

  @override
  String get signOut => 'צא';

  @override
  String get versionLicenses => 'גרסה, רישיונות';

  @override
  String get account => 'חֶשְׁבּוֹן';

  @override
  String get signInAndSecurity => 'כניסה ואבטחה';

  @override
  String get administration => 'מִנהָל';

  @override
  String get serverSettingsUsersLibraries => 'הגדרות שרת, משתמשים, ספריות';

  @override
  String get customization => 'התאמה אישית';

  @override
  String get themeAndLayout => 'נושא ופריסה';

  @override
  String get videoAndSubtitles => 'וידאו וכתוביות';

  @override
  String get integrations => 'אינטגרציות';

  @override
  String get pluginAndRequests => 'תוסף ובקשות';

  @override
  String get customizeAccountPlaybackInterface =>
      'התאם אישית חשבון, השמעה והתנהגות ממשק';

  @override
  String optionsCount(int count) {
    return '$count אפשרויות';
  }

  @override
  String get themeAndAppearance => 'נושא ומראה';

  @override
  String get focusBorderColor => 'צבע גבול פוקוס';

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
  String get watchedIndicators => 'צפו באינדיקטורים';

  @override
  String get always => 'תָמִיד';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'הסתר ללא צפייה';

  @override
  String get episodesOnly => 'פרקים בלבד';

  @override
  String get never => 'לְעוֹלָם לֹא';

  @override
  String get focusExpansionAnimation => 'אנימציית הרחבת פוקוס';

  @override
  String get desktopUiScale => 'סולם ממשק משתמש שולחני';

  @override
  String get scaleFocusedCards => 'קנה מידה של קלפים ואריחים ממוקדים או מרחפים';

  @override
  String get backgroundBackdrops => 'רקע רקע';

  @override
  String get showBackdropImages => 'הצג תמונות רקע מאחורי תוכן';

  @override
  String get seriesThumbnails => 'תמונות ממוזערות של סדרה';

  @override
  String get seriesThumbnailsDescription =>
      'פרקים בלבד: השתמש בגרפיקה של סדרה התואמת לכל סוג תמונה של שורה';

  @override
  String get homeRowInfoOverlay => 'שכבת-על מידע בשורה ביתית';

  @override
  String get showTitleMetadataOnHomeRows =>
      'הצג כותרת ומטא נתונים בעת גלישה בשורות הבית';

  @override
  String get clockDisplay => 'תצוגת שעון';

  @override
  String get inMenus => 'בתפריטים';

  @override
  String get inVideo => 'בווידאו';

  @override
  String get seasonalEffects => 'אפקטים עונתיים';

  @override
  String get seasonalEffectsDescription => 'אפקטים חזותיים וקישוטים עונתיים';

  @override
  String get snow => 'שֶׁלֶג';

  @override
  String get fireworks => 'זיקוקים';

  @override
  String get confetti => 'פְּתִיתֵי נִיָר סַסגוֹנִיִם';

  @override
  String get fallingLeaves => 'עלים נושרים';

  @override
  String get themeMusic => 'מוזיקת ​​נושא';

  @override
  String get playThemeMusicOnDetailPages => 'הפעל מוזיקת ​​נושא בדפי פרטים';

  @override
  String get themeMusicVolume => 'נפח מוזיקת ​​נושא';

  @override
  String get themeMusicSettingsSubtitle =>
      'דפי פרטים, שורות במסך הבית ועוצמת קול';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'מוסיקת נושא בשורות הבית';

  @override
  String get playWhenBrowsingHomeScreen => 'הפעל בעת גלישה במסך הבית';

  @override
  String get loopThemeMusic => 'נגן מוזיקת נושא בלולאה';

  @override
  String get loopThemeMusicSubtitle => 'חזור על הרצועה במקום לנגן אותה פעם אחת';

  @override
  String get detailsBackgroundBlur => 'פרטים טשטוש רקע';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'טשטוש רקע גלישה';

  @override
  String get maxStreamingBitrate => 'קצב העברת נתונים מקסימלי';

  @override
  String get maxResolution => 'רזולוציה מקסימלית';

  @override
  String get playerZoomMode => 'מצב זום לנגן';

  @override
  String get settingsScrollWheelAction => 'גלגל העכבר';

  @override
  String get settingsScrollWheelActionDescription =>
      'בחר מה תעשה גלילת גלגל העכבר מעל הווידאו במהלך ההפעלה.';

  @override
  String get scrollWheelActionOff => 'כבוי';

  @override
  String get scrollWheelActionSeek => 'דילוג (קדימה / אחורה)';

  @override
  String get scrollWheelActionVolume => 'עוצמת קול';

  @override
  String get playerTooltipVolume => 'עוצמת קול';

  @override
  String get fit => 'לְהַתְאִים';

  @override
  String get autoCrop => 'חיתוך אוטומטי';

  @override
  String get stretch => 'לִמְתוֹחַ';

  @override
  String get refreshRateSwitching => 'החלפת קצב רענון';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'קנה מידה בטלוויזיה';

  @override
  String get scaleOnDevice => 'קנה מידה במכשיר';

  @override
  String get trickPlay => 'משחק טריק';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'הצג תמונות ממוזערות של תצוגה מקדימה בעת חיפוש';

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
  String get showDescriptionOnPause => 'הצג תיאור בהשהיה';

  @override
  String get dimVideoShowOverview =>
      'עמעום את הסרטון והצג טקסט סקירה בזמן השהייה';

  @override
  String get osdLockButton => 'לחצן נעילה של OSD';

  @override
  String get osdLockButtonDescription =>
      'הצג לחצן נעילה שחוסם קלט מגע עד ללחיצה ארוכה';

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
  String get audioBehavior => 'התנהגות שמע';

  @override
  String get directStream => 'זרם ישיר';

  @override
  String get downmixToStereo => 'Downmix לסטריאו';

  @override
  String get defaultAudioLanguage => 'שפת אודיו ברירת מחדל';

  @override
  String get fallbackAudioLanguage => 'שפת שמע חלופית';

  @override
  String get preferDefaultAudioTrack => 'העדף רצועת אודיו ברירת מחדל';

  @override
  String get preferDefaultAudioTrackDescription =>
      'העדף את רצועת האודיו המקורית על פני דיבוב מתורגם.';

  @override
  String get preferAudioDescription => 'העדף רצועות תיאור קולי';

  @override
  String get preferAudioDescriptionDescription =>
      'העדף רצועות תיאור קולי על פני רצועות רגילות.';

  @override
  String get transcodingAudio => 'המרת קידוד (אודיו)';

  @override
  String get directStreamRemux => 'הזרמה ישירה (Remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'המרת קידוד (קצב סיביות או רזולוציה)';

  @override
  String get transcodingVideoAndAudio => 'המרת קידוד (וידאו ואודיו)';

  @override
  String get transcodingVideo => 'המרת קידוד (וידאו)';

  @override
  String get autoServerDefault => 'אוטומטי (ברירת מחדל של שרת)';

  @override
  String get english => 'אַנגְלִית';

  @override
  String get spanish => 'סְפָרַדִית';

  @override
  String get french => 'צָרְפָתִית';

  @override
  String get german => 'גֶרמָנִיָת';

  @override
  String get italian => 'אִיטַלְקִית';

  @override
  String get portuguese => 'פורטוגזית';

  @override
  String get japanese => 'יַפָּנִית';

  @override
  String get korean => 'קוריאנית';

  @override
  String get chinese => 'סִינִית';

  @override
  String get russian => 'רוּסִי';

  @override
  String get arabic => 'עֲרָבִית';

  @override
  String get hindi => 'הינדי';

  @override
  String get dutch => 'הוֹלַנדִי';

  @override
  String get swedish => 'שוודית';

  @override
  String get norwegian => 'נורבגית';

  @override
  String get danish => 'דַנִי';

  @override
  String get finnish => 'פִינִית';

  @override
  String get polish => 'פּוֹלָנִית';

  @override
  String get ac3Passthrough => 'מעבר AC3';

  @override
  String get dtsPassthrough => 'מעבר DTS';

  @override
  String get trueHdSupport => 'תמיכת TrueHD';

  @override
  String get enableDtsPassthrough =>
      'אודיו של Bitstream DTS ל-AVR בלבד; דורש תמיכה במקלט ומסלול מקור DTS';

  @override
  String get settingsAudioFallbackCodec => 'קודק אודיו חלופי';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'בחר את פורמט היעד להמרת אודיו רב-ערוצי כאשר לא ניתן להפעיל את זרם המקור ישירות או להעבירו במעבר.';

  @override
  String get settingsAudioFallbackCodecAuto => 'זיהוי אוטומטי\n(מומלץ)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(ברירת מחדל)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(סטריאו בלבד)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(יעיל)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(ללא אובדן)';

  @override
  String get settingsMaxAudioChannels => 'מספר ערוצי אודיו מרבי';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'הגדר את מספר הערוצים המרבי של מערכת האודיו שלך. כל מה שיש בו יותר ערוצים ימוזג או יומר כדי להתאים.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'זיהוי אוטומטי\n(ברירת מחדל של החומרה)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 מונו';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 סטריאו';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 סראונד';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 קוואדרופוני';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 סראונד';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 סראונד';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 סראונד';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 סראונד';

  @override
  String get settingsAudioPassthroughAdvanced => 'מעבר (מתקדם)';

  @override
  String get settingsAudioCodecPassthrough => 'מעבר קודקים';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'הפעל רק פורמטים שה-AVR או יעד ה-HDMI שלך תומכים בהם.';

  @override
  String get settingsAudioEac3Passthrough => 'מעבר EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'מעבר DTS Core';

  @override
  String get settingsAudioDtsHdPassthrough => 'מעבר DTS-HD MA';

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
  String get settingsAudioTrueHdPassthrough => 'מעבר TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'יכולות אודיו שזוהו';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'אין עדיין תמונת מצב של יכולות זמן ריצה.';

  @override
  String get settingsAudioRouteLabel => 'נתיב';

  @override
  String get settingsAudioDecodeLabel => 'פענוח';

  @override
  String get settingsAudioPassthroughLabel => 'מעבר';

  @override
  String get settingsAudioHdRoute => 'נתיב אודיו HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'רמקול';

  @override
  String get settingsAudioRouteHeadphones => 'אוזניות';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count ערוצי PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'אבחון';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'רמת וידאו';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'טווח וידאו';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'קודק כתוביות';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs => 'קודקי אודיו מותרים';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'קודקי אודיו של HLS MPEG-TS';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'קודקי אודיו של HLS fMP4';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'מעבר audio-spdif';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute => 'נתיב אודיו פעיל';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'תמיכת הנתיב באודיו HD';

  @override
  String get nightMode => 'מצב לילה';

  @override
  String get compressDynamicRange => 'דחוס טווח דינמי';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'mpv מתקדם';

  @override
  String get enableCustomMpvConf => 'אפשר מותאם אישית mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'החל mpv.conf שצוין על ידי המשתמש לפני תחילת ההשמעה';

  @override
  String get unsafeAdvancedMpvOptions => 'אפשרויות mpv מתקדמות לא בטוחות';

  @override
  String get unsafeMpvOptionsDescription =>
      'אפשר קבוצה רחבה יותר של אפשרויות mpv. עלול לשבור את התנהגות ההשמעה.';

  @override
  String get hardwareDecoding => 'פענוח חומרה';

  @override
  String get hardwareDecodingSubtitle =>
      'עשוי לשפר את הביצועים אך עלול לגרום לבעיות הפעלה במכשירים מסוימים.';

  @override
  String get nextUpAndQueuing => 'הבא ותור';

  @override
  String get nextUpDisplay => 'תצוגה הבאה';

  @override
  String get extended => 'מוּרחָב';

  @override
  String get minimal => 'מִינִימָלִי';

  @override
  String get nextUpTimeout => 'פסק הזמן הבא';

  @override
  String secondsValue(int value) {
    return '$value שנ\'';
  }

  @override
  String get mediaQueuing => 'תור מדיה';

  @override
  String get autoQueueNextEpisodes => 'תור אוטומטית לתור לפרקים הבאים';

  @override
  String get stillWatchingPrompt => 'עדיין צופה ב-Prompt';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'אחרי $episodes פרקים / $hours שע\'';
  }

  @override
  String get resumeAndSkip => 'המשך ודלג';

  @override
  String get resumeRewind => 'המשך הרצה לאחור';

  @override
  String get unpauseRewind => 'בטל את ההשהיה הרצה לאחור';

  @override
  String get fiveSeconds => '5 שניות';

  @override
  String get tenSeconds => '10 שניות';

  @override
  String get fifteenSeconds => '15 שניות';

  @override
  String get thirtySeconds => '30 שניות';

  @override
  String get skipBackLength => 'דלג על אורך אחורה';

  @override
  String get skipForwardLength => 'דלג על אורך קדימה';

  @override
  String get customMpvConfPath => 'נתיב mpv.conf מותאם אישית';

  @override
  String get notSetMpvConf =>
      'לא מוגדר. Moon TV ינסה ברירת מחדל mpv.conf בתיקיות אפליקציות/נתונים.';

  @override
  String get selectMpvConf => 'בחר mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'הגדרות סגנון (גודל, צבע, היסט) חלות על כתוביות מבוססות טקסט (SRT, VTT, TTML). כתוביות ASS/SSA משתמשות בסגנון מוטבע משלהן, אלא אם \"השמעה ישירה של ASS/SSA\" כבויה. לא ניתן לשנות את הסגנון של כתוביות מפת סיביות (PGS, DVB, VobSub).';

  @override
  String get defaultSubtitleLanguage => 'שפת ברירת המחדל של כתוביות';

  @override
  String get defaultToNoSubtitles => 'ברירת המחדל היא ללא כתוביות';

  @override
  String get turnOffSubtitlesByDefault => 'כבה את הכתוביות כברירת מחדל';

  @override
  String get subtitleSize => 'גודל כתוביות';

  @override
  String get textFillColor => 'צבע מילוי טקסט';

  @override
  String get backgroundColor => 'צבע רקע';

  @override
  String get textStrokeColor => 'צבע קו טקסט';

  @override
  String get subtitleCustomization => 'התאמה אישית של כתוביות';

  @override
  String get subtitleCustomizationDescription => 'התאם אישית את מראה הכתוביות';

  @override
  String get subtitleMode => 'מצב כתוביות';

  @override
  String get subtitleModeFlagged => 'מסומנות';

  @override
  String get subtitleModeAlways => 'תמיד';

  @override
  String get subtitleModeForeign => 'שפה זרה';

  @override
  String get subtitleModeForced => 'כפויות';

  @override
  String get subtitleModeFlaggedDescription =>
      'מפעיל רצועות המסומנות במטא-נתונים של קובץ המדיה כ\"ברירת מחדל\" או כ\"כפויות\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'טוען ומציג כתוביות אוטומטית בכל פעם שווידאו מתחיל.';

  @override
  String get subtitleModeForeignDescription =>
      'מפעיל כתוביות אוטומטית אם רצועת האודיו שנבחרה כברירת מחדל היא בשפה זרה.';

  @override
  String get subtitleModeForcedDescription =>
      'טוען רק כתוביות המתויגות במפורש בדגל המטא-נתונים forced.';

  @override
  String get subtitleModeNoneDescription =>
      'משבית לחלוטין את הטעינה האוטומטית של כתוביות.';

  @override
  String get fallbackSubtitleLanguage => 'שפת כתוביות חלופית';

  @override
  String get subtitleStream => 'זרם כתוביות';

  @override
  String get subtitlePreviewText => 'השועל החום המהיר קופץ מעל הכלב העצלן';

  @override
  String get verticalOffset => 'אופסט אנכי';

  @override
  String get pgsDirectPlay => 'משחק ישיר של PGS';

  @override
  String get directPlayPgsSubtitles => 'משחק ישיר של כתוביות PGS';

  @override
  String get assSsaDirectPlay => 'משחק ישיר ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles => 'השמעה ישירה של כתוביות ASS/SSA';

  @override
  String get white => 'לָבָן';

  @override
  String get black => 'שָׁחוֹר';

  @override
  String get yellow => 'צָהוֹב';

  @override
  String get green => 'יָרוֹק';

  @override
  String get cyan => 'ציאן';

  @override
  String get red => 'אָדוֹם';

  @override
  String get transparent => 'שָׁקוּף';

  @override
  String get semiTransparentBlack => 'שחור חצי שקוף';

  @override
  String get global => 'גלוֹבָּלִי';

  @override
  String get desktop => 'שולחן עבודה';

  @override
  String get mobile => 'נייד';

  @override
  String get tv => 'טֵלֶוִיזִיָה';

  @override
  String loadedProfileSettings(String profile) {
    return 'הגדרות הפרופיל $profile נטענו.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'טעינת הגדרות הפרופיל $profile נכשלה.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'ההגדרות המקומיות סונכרנו לפרופיל $profile.';
  }

  @override
  String get customizationProfile => 'פרופיל התאמה אישית';

  @override
  String get customizationProfileDescription =>
      'בחר את הפרופיל לטעינה, עריכה וסנכרון. גלובלי חל בכל מקום אלא אם פרופיל מכשיר עוקף אותו. הנקודה הירוקה מסמנת את פרופיל המכשיר הנוכחי שלך.';

  @override
  String get loadProfile => 'טען פרופיל';

  @override
  String get syncing => 'מסנכרן...';

  @override
  String get syncToProfile => 'סנכרון לפרופיל';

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
  String get profileSyncHidden => 'סנכרון פרופיל מוסתר';

  @override
  String get enablePluginSyncDescription =>
      'הפעל את סנכרון תוסף שרת בהגדרות הפלאגין כדי להציג כאן בקרות פרופיל.';

  @override
  String get quality => 'אֵיכוּת';

  @override
  String get defaultDownloadQuality => 'איכות הורדה כברירת מחדל';

  @override
  String get network => 'רֶשֶׁת';

  @override
  String get wifiOnlyDownloads => 'הורדות WiFi בלבד';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'הצג הורדות בשרת';

  @override
  String get reportDownloadsActivitySubtitle =>
      'אפשר למנהל השרת לראות את ההורדות המומרות שלך בלוח הבקרה';

  @override
  String get onlyDownloadOnWifi => 'הורד רק כאשר אתה מחובר ל-WiFi';

  @override
  String get storage => 'אִחסוּן';

  @override
  String get storageUsed => 'אחסון בשימוש';

  @override
  String get manage => 'לְנַהֵל';

  @override
  String get calculating => 'מחשב...';

  @override
  String get downloadLocation => 'מיקום הורדה';

  @override
  String get defaultLabel => 'בְּרִירַת מֶחדָל';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'שמור בתיקיית הורדות';

  @override
  String get downloadsVisibleToOtherApps =>
      'הורדות/MoonTV, גלויות לאפליקציות אחרות';

  @override
  String get dangerZone => 'אזור הסכנה';

  @override
  String get clearAllDownloads => 'נקה את כל ההורדות';

  @override
  String get original => 'מְקוֹרִי';

  @override
  String get changeDownloadLocation => 'שנה את מיקום ההורדה';

  @override
  String get changeDownloadLocationDescription =>
      'הורדות חדשות יישמרו בתיקייה שנבחרה. הורדות קיימות יישארו במיקומן הנוכחי וניתן לנהל אותן מהגדרות האחסון.';

  @override
  String get confirm => 'לְאַשֵׁר';

  @override
  String get cannotWriteToFolder =>
      'לא ניתן לכתוב לתיקיה שנבחרה. אנא בחר מיקום אחר או הענק הרשאות אחסון.';

  @override
  String get saveToDownloadsFolderQuestion => 'לשמור בתיקיית הורדות?';

  @override
  String get saveToDownloadsFolderDescription =>
      'מדיה שהורדת תישמר להורדות/MoonTV במכשיר שלך. קבצים אלה יהיו גלויים לאפליקציות אחרות כגון הגלריה או נגן המוזיקה שלך.\n\nהורדות קיימות יישארו במיקומן הנוכחי.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'לְאַפשֵׁר';

  @override
  String get clearAllDownloadsWarning =>
      'פעולה זו תמחק את כל המדיה שהורדת ולא ניתן לבטל אותה.';

  @override
  String get clearAll => 'נקה הכל';

  @override
  String get navigationStyle => 'סגנון ניווט';

  @override
  String get topBar => 'בר עליון';

  @override
  String get leftSidebar => 'סרגל צד שמאל';

  @override
  String get showShuffleButton => 'הצג את לחצן ערבוב';

  @override
  String get showGenresButton => 'לחצן הצג ז\'אנרים';

  @override
  String get showFavoritesButton => 'לחצן הצג מועדפים';

  @override
  String get showLibrariesInToolbar => 'הצג ספריות בסרגל הכלים';

  @override
  String get navbarAlwaysExpanded => 'הצג תמיד את תוויות סרגל הניווט';

  @override
  String get showSeerrButton => 'הצג את כפתור \"לְגַלוֹת\"';

  @override
  String get navbarOpacity => 'אטימות Navbar';

  @override
  String get navbarColor => 'צבע Navbar';

  @override
  String get gray => 'אָפוֹר';

  @override
  String get darkBlue => 'כחול כהה';

  @override
  String get purple => 'סָגוֹל';

  @override
  String get teal => 'צהבהב';

  @override
  String get navy => 'חֵיל הַיָם';

  @override
  String get charcoal => 'פֶּחָם';

  @override
  String get brown => 'חוּם';

  @override
  String get darkRed => 'אדום כהה';

  @override
  String get darkGreen => 'ירוק כהה';

  @override
  String get slate => 'צִפחָה';

  @override
  String get indigo => 'אִינדִיגוֹ';

  @override
  String get libraryDisplay => 'תצוגת ספרייה';

  @override
  String get posterSize => 'גודל פוסטר';

  @override
  String get extraLarge => 'גדול במיוחד';

  @override
  String get imageType => 'סוג תמונה';

  @override
  String get posterLabel => 'פּוֹסטֵר';

  @override
  String get thumbnailLabel => 'תמונה ממוזערת';

  @override
  String get bannerLabel => 'דֶגֶל';

  @override
  String get overridePerLibrarySettings => 'עוקף הגדרות לכל ספרייה';

  @override
  String get applyImageTypeToAllLibraries => 'החל סוג תמונה על כל הספריות';

  @override
  String get multiServerLibraries => 'ספריות מרובות שרתים';

  @override
  String get showLibrariesFromAllServers => 'הצג ספריות מכל השרתים המחוברים';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'הפעל תצוגת תיקיות';

  @override
  String get showFolderBrowsingOption => 'הצג אפשרות גלישה בתיקייה';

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
  String get groupItemsIntoCollections => 'קבץ פריטים לאוספים';

  @override
  String get hideCollectionAssociatedItems =>
      'הסתר פריטי ספרייה המשויכים לאוסף בעת עיון בספריות';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'הודעה על קיבוץ ספריות';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'כדי להשתמש בהגדרה זו, ודא שהגדרות הספרייה \"קבץ סרטים לאוספים\" ו/או \"קבץ סדרות לאוספים\" מופעלות בהגדרות התצוגה של הספרייה בשרת.';

  @override
  String get libraryVisibility => 'נראות הספרייה';

  @override
  String get libraryVisibilityDescription =>
      'החלף את נראות דף הבית לכל ספריה. הפעל מחדש את Moon TV כדי שהשינויים ייכנסו לתוקף.';

  @override
  String get showInNavigation => 'הצג בניווט';

  @override
  String get showInLatestMedia => 'הצג במדיה העדכנית ביותר';

  @override
  String get sourceLibraries => 'ספריות מקור';

  @override
  String get unknown => 'לֹא יְדוּעַ';

  @override
  String get sourceCollections => 'אוספי מקור';

  @override
  String get excludedGenres => 'ז\'אנרים לא נכללים';

  @override
  String get selectAll => 'בחר הכל';

  @override
  String itemsSelected(int count) {
    return '$count נבחרו';
  }

  @override
  String get mediaBar => 'סרגל מדיה';

  @override
  String get mediaSources => 'מקורות מדיה';

  @override
  String get behavior => 'הִתְנַהֲגוּת';

  @override
  String get seconds => 'שניות';

  @override
  String get localPreviews => 'תצוגות מקדימות מקומיות';

  @override
  String get localPreviewsDescription =>
      'הגדר תצוגות מקדימות של טריילר, מדיה ואודיו.';

  @override
  String get mediaBarMode => 'סגנון בר מדיה';

  @override
  String get mediaBarModeDescription =>
      'בחרו בין סגנונות שונים של סרגל מדיה, או כבו את סרגל המדיה';

  @override
  String get mediaBarModeMoonfin => 'קלאסי';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'כבוי';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'הפעל את סרגל המדיה';

  @override
  String get showFeaturedContentSlideshow => 'הצג מצגת תוכן מוצג בבית';

  @override
  String get contentType => 'סוג תוכן';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'סרטים ותוכניות טלוויזיה';

  @override
  String get moviesOnly => 'סרטים בלבד';

  @override
  String get tvShowsOnly => 'תוכניות טלוויזיה בלבד';

  @override
  String get itemCount => 'ספירת פריטים';

  @override
  String get noneSelected => 'אף אחד לא נבחר';

  @override
  String get noneExcluded => 'אף אחד לא נכלל';

  @override
  String get autoAdvance => 'התקדמות אוטומטית';

  @override
  String get autoAdvanceSlides => 'התקדמות אוטומטית לשקופית הבאה';

  @override
  String get autoAdvanceInterval => 'מרווח קידום אוטומטי';

  @override
  String get trailerPreview => 'תצוגה מקדימה של טריילר';

  @override
  String get autoPlayTrailers =>
      'הפעל אוטומטית טריילרים בסרגל המדיה לאחר 3 שניות';

  @override
  String get trailerAudio => 'אודיו של טריילרים';

  @override
  String get enableTrailerAudio => 'הפעל אודיו לטריילרים בסרגל המדיה';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'תצוגה מקדימה של פרק';

  @override
  String get mediaPreview => 'תצוגה מקדימה של מדיה';

  @override
  String get episodePreviewDescription =>
      'הפעל תצוגה מקדימה של 30 שניות מובנה בכרטיסים ממוקדים, מרחפים או בלחיצה ארוכה';

  @override
  String get mediaPreviewDescription =>
      'הפעל תצוגה מקדימה של 30 שניות מובנה בכרטיסים ממוקדים, מרחפים או בלחיצה ארוכה';

  @override
  String get previewAudio => 'תצוגה מקדימה של אודיו';

  @override
  String get enablePreviewAudio =>
      'אפשר אודיו עבור תצוגות מקדימות של טריילר ופרק';

  @override
  String get latestMedia => 'המדיה האחרונה';

  @override
  String get recentlyReleased => 'שוחרר לאחרונה';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'המדיה שלי';

  @override
  String get myMediaSmall => 'המדיה שלי (קטנה)';

  @override
  String get continueWatching => 'המשך לצפות';

  @override
  String get resumeAudio => 'המשך שמע';

  @override
  String get resumeBooks => 'ספרי קורות חיים';

  @override
  String get activeRecordings => 'הקלטות פעילות';

  @override
  String get nextUp => 'הבא למעלה';

  @override
  String get playlists => 'רשימות השמעה';

  @override
  String get liveTV => 'טלוויזיה בשידור חי';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'חלקי בית';

  @override
  String get resetToDefaults => 'אפס לברירות המחדל';

  @override
  String get homeRowPosterSize => 'גודל פוסטר בשורה ביתית';

  @override
  String get perRowImageTypeSelection => 'בחירת סוג תמונה לכל שורה';

  @override
  String get configureImageTypeForEachRow =>
      'הגדר את סוג התמונה עבור כל שורת בית מופעלת';

  @override
  String get mergeContinueWatchingAndNextUp => 'מיזוג המשך צפייה והבא';

  @override
  String get combineBothRows => 'שלב את שתי השורות למקטע בית אחד';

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
  String get fullScreenRows => 'שורות מורחבות במסך הבית';

  @override
  String get fullScreenRowsDescription =>
      'הגבל את שורות מסך הבית לשורה אחת לכל מסך';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'סוג תמונה לפי שורה';

  @override
  String get perRowSettings => 'הגדרות לכל שורה';

  @override
  String get autoLogin => 'התחברות אוטומטית';

  @override
  String get lastUser => 'משתמש אחרון';

  @override
  String get currentUser => 'משתמש נוכחי';

  @override
  String get alwaysAuthenticate => 'אימות תמיד';

  @override
  String get requirePasswordWithToken => 'דרוש סיסמה גם עם אסימון מאוחסן';

  @override
  String get confirmExit => 'אשר יציאה';

  @override
  String get showConfirmationBeforeExiting => 'הצג אישור לפני היציאה';

  @override
  String get blockContentWithRatings => 'חסום תוכן עם הדירוגים הבאים:';

  @override
  String get noContentRatingsFound => 'עדיין לא נמצאו דירוגי תוכן בשרת זה.';

  @override
  String get couldNotLoadServerRatings =>
      'לא ניתן לטעון את דירוגי השרת. מציג דירוגים שמורים בלבד.';

  @override
  String get couldNotRefreshRatings =>
      'לא ניתן היה לרענן דירוגים מהשרת. מציג דירוגים שמורים.';

  @override
  String get enablePinCode => 'אפשר קוד PIN';

  @override
  String get requirePinToAccess => 'דרוש PIN כדי לגשת לחשבון שלך';

  @override
  String get changePin => 'שנה PIN';

  @override
  String get setNewPinCode => 'הגדר קוד PIN חדש';

  @override
  String get removePin => 'הסר את ה-PIN';

  @override
  String get removePinProtection => 'הסר את הגנת קוד PIN';

  @override
  String get screensaver => 'שומר מסך';

  @override
  String get inAppScreensaver => 'שומר מסך בתוך האפליקציה';

  @override
  String get enableBuiltInScreensaver => 'הפעל את שומר המסך המובנה';

  @override
  String get mode => 'מצב';

  @override
  String get libraryArt => 'אמנות הספרייה';

  @override
  String get logo => 'סֵמֶל';

  @override
  String get clock => 'שָׁעוֹן';

  @override
  String get timeout => 'פסק זמן';

  @override
  String minutesShort(int minutes) {
    return '$minutes דק\'';
  }

  @override
  String get dimmingLevel => 'רמת עמעום';

  @override
  String get maxAgeRating => 'דירוג גיל מקסימלי';

  @override
  String get any => 'כֹּל';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'דורש דירוג גיל';

  @override
  String get onlyShowRatedContent => 'הצג רק תוכן מדורג';

  @override
  String get showClock => 'הצג שעון';

  @override
  String get displayClockDuringScreensaver => 'הצג שעון במהלך שומר מסך';

  @override
  String get clockModeStatic => 'קבוע';

  @override
  String get clockModeBouncing => 'מקפץ';

  @override
  String get rottenTomatoesCritics => 'עגבניות רקובות (מבקרים)';

  @override
  String get rottenTomatoesAudience => 'עגבניות רקובות (קהל)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (משתמש)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'אני ליסט';

  @override
  String get communityRating => 'דירוג קהילה';

  @override
  String get ratings => 'דירוגים';

  @override
  String get additionalRatings => 'דירוגים נוספים';

  @override
  String get showMdbListAndTmdbRatings => 'הצג דירוגי MDBList ו-TMDB';

  @override
  String get ratingLabels => 'תוויות דירוג';

  @override
  String get showLabelsNextToIcons => 'הצג תוויות לצד סמלי דירוג';

  @override
  String get ratingBadges => 'תגי דירוג';

  @override
  String get showDecorativeBadges => 'הצג תגים דקורטיביים מאחורי דירוגים';

  @override
  String get episodeRatings => 'דירוגי פרקים';

  @override
  String get showRatingsOnEpisodes => 'הצג דירוגים על פרקים בודדים';

  @override
  String get ratingSources => 'מקורות דירוג';

  @override
  String get ratingSourcesDescription =>
      'אפשר וסדר מחדש את מקורות הדירוג המוצגים בכל האפליקציה';

  @override
  String get pluginLabel => 'תוסף Moonbase';

  @override
  String get pluginDetected => 'תוסף זוהה';

  @override
  String get pluginNotDetected => 'תוסף לא זוהה';

  @override
  String get pluginDetectedDescription =>
      'זוהה תוסף שרת. סנכרון מופעל אוטומטית בפעם הראשונה שהתוסף נמצא.';

  @override
  String get pluginNotDetectedDescription =>
      'תוסף שרת אינו מזוהה כעת. הגדרות מקומיות עדיין משתמשות בערכים השמורים או בברירות המחדל המובנות שלהן.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nגרסה: $version';
  }

  @override
  String get availableServices => 'שירותים זמינים';

  @override
  String get serverPluginSync => 'סנכרון תוסף שרת';

  @override
  String get syncSettingsWithPlugin => 'סנכרון הגדרות עם תוסף השרת';

  @override
  String get whatSyncControls => 'אילו בקרות סנכרון';

  @override
  String get syncControlsDescription =>
      'סנכרון שולט רק אם הגדרות מגובות פלאגין נדחפות לשרת ונשלפות ממנו. פעולות בחירת פרופיל וסנכרון פרופיל נמצאות בהגדרות התאמה אישית כאשר סינכרון הפלאגין מופעל.';

  @override
  String get recentRequests => 'בקשות אחרונות';

  @override
  String get recentlyAdded => 'נוספו לאחרונה';

  @override
  String get trending => 'מגמות';

  @override
  String get popularMovies => 'סרטים פופולריים';

  @override
  String get movieGenres => 'ז\'אנרים של סרטים';

  @override
  String get upcomingMovies => 'סרטים בקרוב';

  @override
  String get studios => 'אולפנים';

  @override
  String get popularSeries => 'סדרה פופולרית';

  @override
  String get seriesGenres => 'ז\'אנרים של סדרה';

  @override
  String get upcomingSeries => 'הסדרה הקרובה';

  @override
  String get networks => 'רשתות';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'לְגַלוֹת';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'אפס שורות לברירות המחדל';

  @override
  String get enableSeerr => 'הפעל את \"לְגַלוֹת\"';

  @override
  String get showSeerrInNavigation =>
      'הצג את \"לְגַלוֹת\" בניווט (יש להגדיר בשרת)';

  @override
  String get seerrUnavailable => 'לא זמין כי \"לְגַלוֹת\" כבוי בשרת.';

  @override
  String get nsfwFilter => 'מסנן NSFW';

  @override
  String get hideAdultContent => 'הסתר תוכן למבוגרים בתוצאות';

  @override
  String get seerrNotificationsSection => 'התראות';

  @override
  String get seerrNotifyNewRequestsTitle => 'התראות על בקשות חדשות';

  @override
  String get seerrNotifyNewRequestsSubtitle => 'התריע לי כשמישהו שולח בקשה';

  @override
  String get seerrNotifyLibraryAddedTitle => 'עדכוני בקשות';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'אושרו, נדחו ונוספו לספרייה שלך';

  @override
  String get seerrNotifyIssuesTitle => 'עדכוני תקלות';

  @override
  String get seerrNotifyIssuesSubtitle => 'תקלות חדשות, תגובות ופתרונות';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'מחובר בתור: $username';
  }

  @override
  String get discoverRows => 'עמוד \"לְגַלוֹת\"';

  @override
  String get discoverRowsDescriptionPlugin =>
      'בחר את השורות שיוצגו בעמוד \"לְגַלוֹת\". גרור כדי לשנות את הסדר. הסדר שלך עובר איתך למכשירים האחרים שלך.';

  @override
  String get discoverRowsDescription =>
      'בחר את השורות שיוצגו בעמוד \"לְגַלוֹת\". גרור כדי לשנות את הסדר.';

  @override
  String get enabled => 'מופעל';

  @override
  String get hidden => 'מוּסתָר';

  @override
  String get aboutTitle => 'אוֹדוֹת';

  @override
  String versionValue(String version) {
    return 'גרסה $version';
  }

  @override
  String get openSourceLicenses => 'רישיונות קוד פתוח';

  @override
  String get sourceCode => 'קוד מקור';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'בדוק אם יש עדכונים עכשיו';

  @override
  String get checksLatestDesktopRelease =>
      'בודק את המהדורה האחרונה של שולחן העבודה עבור פלטפורמה זו';

  @override
  String get youAreUpToDate => 'אתה מעודכן.';

  @override
  String get couldNotCheckForUpdates => 'לא ניתן לחפש עדכונים כרגע.';

  @override
  String get noCompatibleUpdate => 'לא נמצאה חבילת עדכון תואמת לפלטפורמה זו.';

  @override
  String get updateChecksNotSupported =>
      'בדיקות עדכונים אינן נתמכות בפלטפורמה זו.';

  @override
  String get updateNotificationsDisabled => 'הודעות עדכונים מושבתות.';

  @override
  String get pleaseWaitBeforeChecking => 'אנא המתן לפני שתבדוק שוב.';

  @override
  String get latestUpdateAlreadyShown => 'העדכון האחרון כבר הוצג.';

  @override
  String get updateAvailable => 'עדכון זמין.';

  @override
  String updateAvailableVersion(String version) {
    return 'עדכון זמין: v$version';
  }

  @override
  String get updateNotifications => 'עדכן הודעות';

  @override
  String get showWhenUpdatesAvailable => 'הצג מתי עדכונים זמינים';

  @override
  String updateAvailableTitle(String version) {
    return 'גרסה v$version זמינה';
  }

  @override
  String get readReleaseNotes => 'קרא את הערות הפרסום';

  @override
  String get downloadingUpdate => 'מוריד עדכון...';

  @override
  String get updateDownloadFailed => 'הורדת העדכון נכשלה. אנא נסה שוב.';

  @override
  String get openReleasesPage => 'פתח את דף הפרסומים';

  @override
  String get navigation => 'ניווט';

  @override
  String get watchedIndicatorsBackdrops => 'נצפו מחוונים, תפאורות';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'צבע מיקוד, מחוונים שנצפו, תפאורות';

  @override
  String get navbarStyleToolbarAppearance =>
      'סגנון Navbar, לחצני סרגל הכלים, מראה';

  @override
  String get reorderToggleHomeRows => 'סדר מחדש והחלף את שורות הבית';

  @override
  String get featuredContentAppearance => 'תוכן מומלץ, מראה';

  @override
  String get posterSizeImageTypeFolderView =>
      'גודל פוסטר, סוג תמונה, תצוגת תיקייה';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB ומקורות דירוג';

  @override
  String get storageLimit => 'מגבלת אחסון';

  @override
  String get noLimit => 'אין הגבלה';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'מגבלת מטמון תמונות';

  @override
  String get clearImageCache => 'נקה מטמון תמונות';

  @override
  String get imageCacheCleared => 'מטמון התמונות נוקה';

  @override
  String get clear => 'נקה';

  @override
  String get browse => 'לְדַפדֵף';

  @override
  String get seerr => 'לְגַלוֹת';

  @override
  String get noResults => 'אין תוצאות';

  @override
  String get seerrAvailableStatus => 'זָמִין';

  @override
  String get seerrRequestedStatus => 'התבקש';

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
    return 'מוריד · $percent%';
  }

  @override
  String get seerrImportingStatus => 'מייבא';

  @override
  String itemsCount(int count) {
    return '$count פריטים';
  }

  @override
  String get seerrSettings => 'הגדרות \"לְגַלוֹת\"';

  @override
  String get requestMore => 'בקש עוד';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'בַּקָשָׁה';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'בטל את הבקשה';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'שחקו ב- Moon TV';

  @override
  String requestedByName(String name) {
    return 'התבקש על ידי $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'לְאַשֵׁר';

  @override
  String get declineAction => 'יְרִידָה';

  @override
  String get similar => 'דוֹמֶה';

  @override
  String get recommendations => 'המלצות';

  @override
  String cancelRequestForTitle(String title) {
    return 'לבטל את הבקשה עבור \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'לבטל $count בקשות עבור \"$title\"?';
  }

  @override
  String get keep => 'לִשְׁמוֹר';

  @override
  String get itemNotFoundInLibrary => 'הפריט לא נמצא בספריית Moon TV שלך';

  @override
  String get errorSearchingLibrary => 'שגיאה בחיפוש הספרייה';

  @override
  String budgetAmount(String amount) {
    return 'תקציב: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'הכנסות: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'בקש $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'שלח בקשה';

  @override
  String get allSeasons => 'כל העונות';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'אפשרויות מתקדמות';

  @override
  String get noServiceServersConfigured => 'לא הוגדרו שרתי שירות';

  @override
  String get server => 'שרת';

  @override
  String get qualityProfile => 'פרופיל איכות';

  @override
  String get rootFolder => 'תיקיית שורש';

  @override
  String get showMore => 'הצג עוד';

  @override
  String get appearances => 'הופעות';

  @override
  String get crewSection => 'צוות';

  @override
  String ageValue(int age) {
    return 'גיל $age';
  }

  @override
  String get noRequests => 'אין בקשות';

  @override
  String get pendingStatus => 'תָלוּי וְעוֹמֵד';

  @override
  String get declinedStatus => 'נדחה';

  @override
  String get partiallyAvailable => 'זמין חלקית';

  @override
  String get downloadingStatus => 'מוריד';

  @override
  String get approvedStatus => 'מְאוּשָׁר';

  @override
  String get notRequestedStatus => 'לא מתבקש';

  @override
  String get blocklistedStatus => 'ברשימת החסימה';

  @override
  String get deletedStatus => 'נמחק';

  @override
  String get failedStatus => 'נכשל';

  @override
  String get processingStatus => 'בעיבוד';

  @override
  String modifiedByName(String name) {
    return 'שונה על ידי $name';
  }

  @override
  String get completedStatus => 'הושלם';

  @override
  String get requestErrorDuplicate => 'כותר זה כבר התבקש';

  @override
  String get requestErrorQuota => 'הגעת למגבלת הבקשות';

  @override
  String get requestErrorBlocklisted => 'כותר זה נמצא ברשימת החסומים';

  @override
  String get requestErrorNoSeasons => 'לא נותרו עונות לבקש';

  @override
  String get requestErrorPermission => 'אין לך הרשאה לבצע בקשה זו';

  @override
  String get seerrRequestsTitle => 'בקשות';

  @override
  String get seerrIssuesTitle => 'תקלות';

  @override
  String get sortNewest => 'החדשים ביותר';

  @override
  String get sortLastModified => 'שונו לאחרונה';

  @override
  String get noIssues => 'אין תקלות';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'נותרו $remaining מתוך $limit בקשות סרטים';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'נותרו $remaining מתוך $limit בקשות עונות';
  }

  @override
  String partOfCollectionName(String name) {
    return 'חלק מ-$name';
  }

  @override
  String get viewCollection => 'הצג אוסף';

  @override
  String get requestCollection => 'בקש אוסף';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total סרטים · $available זמינים';
  }

  @override
  String requestMoviesCount(int count) {
    return 'בקש $count סרטים';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'מבקש $current מתוך $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'התבקשו $count סרטים';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'התבקשו $ok מתוך $total סרטים';
  }

  @override
  String get collectionAllRequested => 'כל הסרטים כבר זמינים או שכבר התבקשו';

  @override
  String get reportIssue => 'דווח על תקלה';

  @override
  String get issueTypeVideo => 'וידאו';

  @override
  String get issueTypeAudio => 'אודיו';

  @override
  String get whatsWrong => 'מה הבעיה?';

  @override
  String get allEpisodes => 'כל הפרקים';

  @override
  String get episode => 'פרק';

  @override
  String get openStatus => 'פתוח';

  @override
  String get resolvedStatus => 'נפתרה';

  @override
  String get resolveAction => 'פתור';

  @override
  String get reopenAction => 'פתח מחדש';

  @override
  String reportedByName(String name) {
    return 'דווח על ידי $name';
  }

  @override
  String commentsCount(int count) {
    return '$count תגובות';
  }

  @override
  String get addComment => 'הוסף תגובה';

  @override
  String get deleteIssueConfirm => 'למחוק את התקלה הזו?';

  @override
  String get submitReport => 'שלח דיווח';

  @override
  String get tmdbScore => 'ציון TMDB';

  @override
  String get releaseDateLabel => 'תאריך יציאה';

  @override
  String get firstAirDateLabel => 'תאריך שידור ראשון';

  @override
  String get revenueLabel => 'הַכנָסָה';

  @override
  String get runtimeLabel => 'זמן ריצה';

  @override
  String get budgetLabel => 'תַקצִיב';

  @override
  String get originalLanguageLabel => 'שפת מקור';

  @override
  String get seasonsLabel => 'עונות';

  @override
  String get episodesLabel => 'פרקים';

  @override
  String get access => 'גִישָׁה';

  @override
  String get add => 'הוסף';

  @override
  String get address => 'כְּתוֹבֶת';

  @override
  String get analytics => 'אנליטיקס';

  @override
  String get catalog => 'קָטָלוֹג';

  @override
  String get content => 'תוֹכֶן';

  @override
  String get copy => 'לְהַעְתִיק';

  @override
  String get create => 'לִיצוֹר';

  @override
  String get disable => 'השבת';

  @override
  String get done => 'סיום';

  @override
  String get edit => 'עריכה';

  @override
  String get encoding => 'הַצפָּנָה';

  @override
  String get error => 'שְׁגִיאָה';

  @override
  String get forward => 'קדימה';

  @override
  String get general => 'כללי';

  @override
  String get go => 'לָלֶכֶת';

  @override
  String get install => 'לְהַתְקִין';

  @override
  String get installed => 'מוּתקָן';

  @override
  String get interval => 'הַפסָקָה';

  @override
  String get name => 'שֵׁם';

  @override
  String get networking => 'רשת';

  @override
  String get next => 'הבא';

  @override
  String get path => 'נָתִיב';

  @override
  String get paused => 'מושהה';

  @override
  String get permissions => 'הרשאות';

  @override
  String get play => 'נגן';

  @override
  String get pause => 'השהה';

  @override
  String get processing => 'עיבוד';

  @override
  String get profile => 'פּרוֹפִיל';

  @override
  String get provider => 'ספק';

  @override
  String get refresh => 'לְרַעֲנֵן';

  @override
  String get remote => 'שלט רחוק';

  @override
  String get rename => 'שנה שם';

  @override
  String get revoke => 'לְבַטֵל';

  @override
  String get role => 'תַפְקִיד';

  @override
  String get root => 'שׁוֹרֶשׁ';

  @override
  String get run => 'לָרוּץ';

  @override
  String get search => 'חיפוש';

  @override
  String get select => 'לִבחוֹר';

  @override
  String get send => 'לִשְׁלוֹחַ';

  @override
  String get sessions => 'הפעלות';

  @override
  String get set => 'מַעֲרֶכֶת';

  @override
  String get status => 'סטָטוּס';

  @override
  String get stop => 'עצור';

  @override
  String get streaming => 'נְהִירָה';

  @override
  String get time => 'זְמַן';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'הסר את ההתקנה';

  @override
  String get up => 'לְמַעלָה';

  @override
  String get update => 'לְעַדְכֵּן';

  @override
  String get upload => 'העלה';

  @override
  String get unmute => 'בטל השתקה';

  @override
  String get mute => 'השתק';

  @override
  String get branding => 'מיתוג';

  @override
  String get adminDrawerDashboard => 'לוּחַ מַחווָנִים';

  @override
  String get adminDrawerAnalytics => 'אנליטיקס';

  @override
  String get adminDrawerSettings => 'הגדרות';

  @override
  String get adminDrawerBranding => 'מיתוג';

  @override
  String get adminDrawerUsers => 'משתמשים';

  @override
  String get adminDrawerLibraries => 'ספריות';

  @override
  String get adminDrawerDisplay => 'תצוגה';

  @override
  String get adminDrawerMetadata => 'מטא-נתונים';

  @override
  String get adminDrawerNfo => 'הגדרות NFO';

  @override
  String get adminDrawerTranscoding => 'המרת קידוד';

  @override
  String get adminDrawerResume => 'המשך';

  @override
  String get adminDrawerStreaming => 'נְהִירָה';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'מכשירים';

  @override
  String get adminDrawerActivity => 'פְּעִילוּת';

  @override
  String get adminDrawerNetworking => 'רשת';

  @override
  String get adminDrawerApiKeys => 'מפתחות API';

  @override
  String get adminDrawerBackups => 'גיבויים';

  @override
  String get adminDrawerLogs => 'יומנים';

  @override
  String get adminDrawerScheduledTasks => 'משימות מתוזמנות';

  @override
  String get adminDrawerPlugins => 'תוספים';

  @override
  String get adminDrawerRepositories => 'מאגרים';

  @override
  String get adminDrawerLiveTv => 'טלוויזיה בשידור חי';

  @override
  String get adminExitTooltip => 'צא ממנהל המערכת';

  @override
  String get adminDashboardLoadFailed => 'טעינת לוח המחוונים נכשלה';

  @override
  String get adminMediaOverview => 'סקירת מדיה';

  @override
  String get adminMediaTotalsError =>
      'לא ניתן היה לטעון את סכומי המדיה של השרת.';

  @override
  String get adminMediaOverviewSubtitle =>
      'קריאה מהירה על כמה תוכן יש בשרת הזה.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'עדכוני תוספים זמינים: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'תוספים הדורשים הפעלה מחדש: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'משימות מתוזמנות שנכשלו: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'רשומות אזהרה/שגיאה אחרונות: $count';
  }

  @override
  String get analyticsMediaDistribution => 'הפצת מדיה';

  @override
  String get analyticsVideoCodecs => 'קודקים של וידאו';

  @override
  String get analyticsAudioCodecs => 'Codec אודיו';

  @override
  String get analyticsContainers => 'מיכלים';

  @override
  String get analyticsTopGenres => 'ז\'אנרים מובילים';

  @override
  String get analyticsReleaseYears => 'שנות שחרור';

  @override
  String get analyticsContentRatings => 'דירוגי תוכן';

  @override
  String get analyticsRuntimeBuckets => 'ריצה דליים';

  @override
  String get analyticsFileFormats => 'פורמטים של קבצים';

  @override
  String get analyticsNoData => 'אין נתונים זמינים.';

  @override
  String get adminServerInfo => 'מידע על השרת';

  @override
  String get adminRestartPending => 'הפעל מחדש בהמתנה';

  @override
  String get adminServerPaths => 'נתיבי שרת';

  @override
  String get adminServerActions => 'פעולות שרת';

  @override
  String get adminRestartServer => 'הפעל מחדש את השרת';

  @override
  String get adminShutdownServer => 'כיבוי שרת';

  @override
  String get adminScanLibraries => 'סרוק ספריות';

  @override
  String get adminLibraryScanStarted => 'סריקת הספרייה החלה';

  @override
  String errorGeneric(String error) {
    return 'שגיאה: $error';
  }

  @override
  String get adminServerRebootInProgress => 'אתחול השרת מתבצע';

  @override
  String get adminServerRebootMessage =>
      'אתחול השרת מתבצע, אנא הפעל מחדש את Moon TV';

  @override
  String get adminActiveSessions => 'הפעלות פעילות';

  @override
  String get adminSessionsLoadFailed => 'טעינת ההפעלות נכשלה';

  @override
  String get adminNoActiveSessions => 'אין הפעלות פעילות';

  @override
  String get adminRecentActivity => 'פעילות אחרונה';

  @override
  String get adminNoRecentActivity => 'אין פעילות אחרונה';

  @override
  String adminCommandFailed(String error) {
    return 'הפקודה נכשלה: $error';
  }

  @override
  String get adminSendMessage => 'שלח הודעה';

  @override
  String get adminMessageTextHint => 'טקסט הודעה';

  @override
  String get adminSetVolume => 'הגדר את עוצמת הקול';

  @override
  String get sessionPrev => 'הקודם';

  @override
  String get sessionRewind => 'החזר לאחור';

  @override
  String get sessionForward => 'קדימה';

  @override
  String get sessionNext => 'הבא';

  @override
  String get sessionVolumeDown => 'כרך -';

  @override
  String get sessionVolumeUp => 'כרך +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'עכשיו משחק';

  @override
  String get volume => 'עוצמת קול';

  @override
  String get actions => 'פעולות';

  @override
  String get videoCodec => 'Codec וידאו';

  @override
  String get audioCodec => 'Codec אודיו';

  @override
  String get hwAccel => 'האצת חומרה';

  @override
  String get completion => 'סִיוּם';

  @override
  String get direct => 'יָשִׁיר';

  @override
  String get adminDisconnect => 'לְנַתֵק';

  @override
  String get failedToLoad => 'הטעינה נכשלה';

  @override
  String get adminClearDates => 'תאריכים ברורים';

  @override
  String get adminActivitySeverityAll => 'כל רמות החומרה';

  @override
  String get adminActivityDateRange => 'טווח תאריכים';

  @override
  String adminActivityLoadFailed(String error) {
    return 'טעינת יומן הפעילות נכשלה: $error';
  }

  @override
  String get adminNoActivityEntries => 'אין רשומות פעילות';

  @override
  String get adminEditDeviceName => 'ערוך את שם המכשיר';

  @override
  String get adminCustomName => 'שם מותאם אישית';

  @override
  String get adminDeviceNameUpdated => 'שם המכשיר עודכן';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'עדכון המכשיר נכשל: $error';
  }

  @override
  String get adminDeleteDevice => 'מחק מכשיר';

  @override
  String get adminDeviceDeleted => 'המכשיר נמחק';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'מחיקת המכשיר נכשלה: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'להסיר את המכשיר \'$name\'? המשתמש יצטרך להתחבר שוב במכשיר זה.';
  }

  @override
  String get adminDeleteAllDevices => 'מחק את כל המכשירים';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'להסיר $count מכשירים? המשתמשים המושפעים יצטרכו להתחבר שוב. המכשיר הנוכחי שלך לא יושפע.';
  }

  @override
  String get adminDevicesDeletedAll => 'המכשירים הוסרו';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'חלק מהמכשירים הוסרו; לא ניתן היה להסיר $count.';
  }

  @override
  String get adminDevicesLoadFailed => 'טעינת המכשירים נכשלה';

  @override
  String get adminSearchDevices => 'חפש מכשירים';

  @override
  String get adminThisDevice => 'המכשיר הזה';

  @override
  String get adminEditName => 'ערוך שם';

  @override
  String get adminLibrariesLoadFailed => 'טעינת הספריות נכשלה';

  @override
  String get adminNoLibraries => 'לא הוגדרו ספריות';

  @override
  String get adminScanAllLibraries => 'סרוק את כל הספריות';

  @override
  String get adminAddLibrary => 'הוסף ספרייה';

  @override
  String adminScanFailed(String error) {
    return 'לא ניתן היה להתחיל את הסריקה: $error';
  }

  @override
  String get adminRenameLibrary => 'שנה את שם הספרייה';

  @override
  String get adminNewName => 'שם חדש';

  @override
  String adminLibraryRenamed(String name) {
    return 'שם הספרייה שונה ל-\"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'שינוי השם נכשל: $error';
  }

  @override
  String get adminDeleteLibrary => 'מחק ספרייה';

  @override
  String adminLibraryDeleted(String name) {
    return 'הספרייה \"$name\" נמחקה';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'מחיקת הספרייה נכשלה: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'הוספת הנתיב נכשלה: $error';
  }

  @override
  String get adminRemovePath => 'הסר נתיב';

  @override
  String adminRemovePathConfirm(String path) {
    return 'להסיר את \"$path\" מספרייה זו?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'הסרת הנתיב נכשלה: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'אפשרויות הספרייה נשמרו';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'שמירת האפשרויות נכשלה: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'טעינת הספרייה נכשלה';

  @override
  String get adminNoMediaPaths => 'לא הוגדרו נתיבי מדיה';

  @override
  String get adminAddPath => 'הוסף נתיב';

  @override
  String get adminBrowseFilesystem => 'עיין במערכת הקבצים של השרת:';

  @override
  String get adminSaveOptions => 'שמור אפשרויות';

  @override
  String get adminPreferredMetadataLanguage => 'שפת מטא נתונים מועדפת';

  @override
  String get adminMetadataLanguageHint => 'לְמָשָׁל en, de, fr';

  @override
  String get adminMetadataCountryCode => 'קוד מדינה של מטא נתונים';

  @override
  String get adminMetadataCountryHint => 'לְמָשָׁל ארה\"ב, DE, FR';

  @override
  String get adminLibraryTabPaths => 'נתיבים';

  @override
  String get adminLibraryTabOptions => 'אפשרויות';

  @override
  String get adminLibraryTabDownloaders => 'מנועי הורדה';

  @override
  String get adminLibMetadataSavers => 'שומרי מטא-נתונים';

  @override
  String get adminLibSubtitleDownloaders => 'מנועי הורדת כתוביות';

  @override
  String get adminLibLyricDownloaders => 'מנועי הורדת מילות שירים';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'מנועי הורדת מטא-נתונים: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'מאחזרי תמונות: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'השרת אינו מציע מנועי הורדה עבור סוג ספרייה זה.';

  @override
  String get adminLibrarySectionGeneral => 'כללי';

  @override
  String get adminLibrarySectionMetadata => 'מטא-נתונים';

  @override
  String get adminLibrarySectionEmbedded => 'מידע מוטמע';

  @override
  String get adminLibrarySectionSubtitles => 'כתוביות';

  @override
  String get adminLibrarySectionImages => 'תמונות';

  @override
  String get adminLibrarySectionSeries => 'סדרות';

  @override
  String get adminLibrarySectionMusic => 'מוזיקה';

  @override
  String get adminLibrarySectionMovies => 'סרטים';

  @override
  String get adminLibRealtimeMonitor => 'הפעל ניטור בזמן אמת';

  @override
  String get adminLibRealtimeMonitorHint =>
      'זהה שינויים בקבצים ועבד אותם אוטומטית.';

  @override
  String get adminLibArchiveMediaFiles => 'התייחס לארכיונים כאל קובצי מדיה';

  @override
  String get adminLibEnablePhotos => 'הצג תמונות';

  @override
  String get adminLibSaveLocalMetadata => 'שמור עטיפות בתיקיות המדיה';

  @override
  String get adminLibRefreshInterval => 'רענון אוטומטי של מטא-נתונים';

  @override
  String get adminLibRefreshNever => 'אף פעם';

  @override
  String get adminLibDefault => 'ברירת מחדל';

  @override
  String get adminLibDisplayTitle => 'תצוגה';

  @override
  String get adminLibDisplaySection => 'תצוגת ספרייה';

  @override
  String get adminLibFolderView => 'הצג תצוגת תיקיות עבור תיקיות מדיה רגילות';

  @override
  String get adminLibSpecialsInSeasons => 'הצג פרקים מיוחדים בעונות שבהן שודרו';

  @override
  String get adminLibGroupMovies => 'קבץ סרטים לאוספים';

  @override
  String get adminLibGroupShows => 'קבץ סדרות לאוספים';

  @override
  String get adminLibExternalSuggestions => 'הצג תוכן חיצוני בהצעות';

  @override
  String get adminLibDateAddedSection => 'התנהגות תאריך ההוספה';

  @override
  String get adminLibDateAddedLabel => 'השתמש בתאריך ההוספה מתוך';

  @override
  String get adminLibDateAddedImport => 'התאריך שבו נסרק לספרייה';

  @override
  String get adminLibDateAddedFile => 'התאריך שבו נוצר הקובץ';

  @override
  String get adminLibMetadataTitle => 'מטא-נתונים ותמונות';

  @override
  String get adminLibMetadataLangSection => 'שפת מטא-נתונים מועדפת';

  @override
  String get adminLibChaptersSection => 'פרקים';

  @override
  String get adminLibDummyChapterDuration => 'משך פרק מדומה (שניות)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'אורך הפרקים שנוצרים עבור מדיה שאין בה פרקים. הגדר 0 כדי להשבית.';

  @override
  String get adminLibChapterImageResolution => 'רזולוציית תמונות הפרקים';

  @override
  String get adminLibNfoTitle => 'הגדרות NFO';

  @override
  String get adminLibNfoHelp =>
      'מטא-נתוני NFO תואמים ל-Kodi וללקוחות דומים. ההגדרות חלות על כל הספריות ששומרות מטא-נתוני NFO.';

  @override
  String get adminLibKodiUser => 'המשתמש שעבורו יישמרו נתוני הצפייה בקובצי NFO';

  @override
  String get adminLibSaveImagePaths => 'שמור נתיבי תמונות בתוך קובצי NFO';

  @override
  String get adminLibPathSubstitution =>
      'הפעל החלפת נתיבים עבור נתיבי תמונות ב-NFO';

  @override
  String get adminLibExtraThumbs =>
      'העתק תמונות extrafanart לתיקיית extrathumbs';

  @override
  String get adminLibNone => 'ללא';

  @override
  String adminLibRefreshDays(int days) {
    return '$days ימים';
  }

  @override
  String get adminLibEmbeddedTitles => 'השתמש בכותרים מוטמעים';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'השתמש בכותרים מוטמעים עבור תוספות';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'השתמש במידע מוטמע על פרקים';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'אפשר כתוביות מוטמעות';

  @override
  String get adminLibEmbeddedAllowAll => 'אפשר הכל';

  @override
  String get adminLibEmbeddedAllowText => 'טקסט בלבד';

  @override
  String get adminLibEmbeddedAllowImage => 'תמונה בלבד';

  @override
  String get adminLibEmbeddedAllowNone => 'ללא';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'דלג על ההורדה אם קיימות כתוביות מוטמעות';

  @override
  String get adminLibSkipIfAudioMatches =>
      'דלג על ההורדה אם רצועת האודיו תואמת לשפת ההורדה';

  @override
  String get adminLibRequirePerfectMatch => 'דרוש התאמת כתוביות מושלמת';

  @override
  String get adminLibSaveSubtitlesWithMedia => 'שמור כתוביות בתיקיות המדיה';

  @override
  String get adminLibChapterImageExtraction => 'חלץ תמונות פרקים';

  @override
  String get adminLibChapterImagesDuringScan =>
      'חלץ תמונות פרקים במהלך סריקת הספרייה';

  @override
  String get adminLibTrickplayExtraction => 'הפעל חילוץ תמונות Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'חלץ תמונות Trickplay במהלך סריקת הספרייה';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'שמור תמונות Trickplay בתיקיות המדיה';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'מזג אוטומטית סדרות המפוזרות בכמה תיקיות';

  @override
  String get adminLibSeasonZeroName => 'שם התצוגה של עונה אפס';

  @override
  String get adminLibLufsScan => 'הפעל סריקת LUFS לנרמול עוצמת האודיו';

  @override
  String get adminLibPreferNonstandardArtist => 'העדף תג אמנים לא סטנדרטי';

  @override
  String get adminLibAutoAddToCollection => 'הוסף סרטים לאוספים אוטומטית';

  @override
  String get adminLibraryNameRequired => 'נדרש שם הספרייה';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'יצירת הספרייה נכשלה: $error';
  }

  @override
  String get adminLibraryName => 'שם הספרייה';

  @override
  String get adminSelectedPaths => 'נתיבים נבחרים:';

  @override
  String get adminNoPathsAdded => 'לא נוספו נתיבים (ניתן להוסיף מאוחר יותר)';

  @override
  String get adminCreateLibrary => 'צור ספרייה';

  @override
  String get paths => 'נתיבים:';

  @override
  String get adminDisableUser => 'השבת את המשתמש';

  @override
  String get adminEnableUser => 'אפשר משתמש';

  @override
  String adminDisableUserConfirm(String name) {
    return 'להשבית את $name? הוא לא יוכל להתחבר.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'להפעיל את $name? הוא יוכל להתחבר שוב.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'המשתמש \"$name\" הושבת';
  }

  @override
  String adminUserEnabled(String name) {
    return 'המשתמש \"$name\" הופעל';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'עדכון מדיניות המשתמש נכשל: $error';
  }

  @override
  String get adminUsersLoadFailed => 'טעינת המשתמשים נכשלה';

  @override
  String get adminSearchUsers => 'חפש משתמשים';

  @override
  String get adminEditUser => 'ערוך משתמש';

  @override
  String get adminAddUser => 'הוסף משתמש';

  @override
  String adminUserCreateFailed(String error) {
    return 'יצירת המשתמש נכשלה: $error';
  }

  @override
  String get adminCreateUser => 'צור משתמש';

  @override
  String get adminPasswordOptional => 'סיסמא (אופציונלי)';

  @override
  String get adminUsernameRequired => 'שם משתמש לא יכול להיות ריק';

  @override
  String get adminNoProfileChanges => 'אין שינויים בפרופיל לשמירה';

  @override
  String get adminProfileSaved => 'הפרופיל נשמר';

  @override
  String adminSaveFailed(String error) {
    return 'השמירה נכשלה: $error';
  }

  @override
  String get adminPermissionsSaved => 'ההרשאות נשמרו';

  @override
  String get adminPasswordsMismatch => 'הסיסמאות אינן תואמות';

  @override
  String adminFailed(String error) {
    return 'נכשל: $error';
  }

  @override
  String get adminUserLoadFailed => 'טעינת המשתמש נכשלה';

  @override
  String get adminBackToUsers => 'חזרה למשתמשים';

  @override
  String get adminSaveProfile => 'שמור פרופיל';

  @override
  String get adminDeleteUser => 'מחק משתמש';

  @override
  String get admin => 'מנהל מערכת';

  @override
  String get adminFullAccessWarning => 'למנהלים יש גישה מלאה לשרת. תן בזהירות.';

  @override
  String get administrator => 'מְנַהֵל';

  @override
  String get adminHiddenUser => 'משתמש נסתר';

  @override
  String get disabled => 'מושבת';

  @override
  String get adminAllowMediaPlayback => 'אפשר השמעת מדיה';

  @override
  String get adminAllowAudioTranscoding => 'אפשר המרת קידוד אודיו';

  @override
  String get adminAllowVideoTranscoding => 'אפשר המרת קידוד וידאו';

  @override
  String get adminAllowRemuxing => 'אפשר רימיקס';

  @override
  String get adminForceRemoteTranscoding => 'כפה המרת קידוד מקור מרחוק';

  @override
  String get adminAllowContentDeletion => 'אפשר מחיקת תוכן';

  @override
  String get adminAllowContentDownloading => 'אפשר הורדת תוכן';

  @override
  String get adminAllowPublicSharing => 'אפשר שיתוף ציבורי';

  @override
  String get adminAllowRemoteControl => 'אפשר שליטה מרחוק של משתמשים אחרים';

  @override
  String get adminAllowSharedDeviceControl => 'אפשר שליטה במכשיר משותף';

  @override
  String get adminAllowRemoteAccess => 'אפשר גישה מרחוק';

  @override
  String get adminRemoteBitrateLimit => 'מגבלת קצב סיביות של לקוח מרחוק (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'השאר ריק ללא הגבלה';

  @override
  String get adminMaxActiveSessions => 'מקסימום הפעלות פעילות';

  @override
  String get adminAllowLiveTvAccess => 'אפשר גישה לטלוויזיה בשידור חי';

  @override
  String get adminAllowLiveTvManagement => 'אפשר ניהול טלוויזיה בשידור חי';

  @override
  String get adminAllowCollectionManagement => 'אפשר ניהול אוסף';

  @override
  String get adminAllowSubtitleManagement => 'אפשר ניהול כתוביות';

  @override
  String get adminAllowLyricManagement => 'אפשר ניהול מילים';

  @override
  String get adminSavePermissions => 'שמור הרשאות';

  @override
  String get adminEnableAllLibraryAccess => 'אפשר גישה לכל הספריות';

  @override
  String get adminSaveAccess => 'שמור גישה';

  @override
  String get adminChangePassword => 'שנה סיסמה';

  @override
  String get adminNewPassword => 'סיסמה חדשה';

  @override
  String get adminConfirmPassword => 'אשר את הסיסמה';

  @override
  String get adminSetPassword => 'הגדר סיסמה';

  @override
  String get adminResetPassword => 'אפס סיסמה';

  @override
  String get adminPasswordReset => 'איפוס סיסמה';

  @override
  String get adminPasswordUpdated => 'הסיסמה עודכנה';

  @override
  String get adminUserSettings => 'הגדרות משתמש';

  @override
  String get adminLibraryAccess => 'גישה לספרייה';

  @override
  String get adminDeviceAndChannelAccess => 'גישה למכשיר וערוץ';

  @override
  String get adminEnableAllDevices => 'אפשר גישה לכל המכשירים';

  @override
  String get adminEnableAllChannels => 'אפשר גישה לכל הערוצים';

  @override
  String get adminParentalControl => 'בקרת הורים';

  @override
  String get adminMaxParentalRating => 'דירוג הורים מרבי מותר';

  @override
  String get adminMaxParentalRatingHint =>
      'תוכן בעל דירוג גבוה יותר יוסתר ממשתמש זה.';

  @override
  String get adminParentalRatingNone => 'ללא';

  @override
  String get adminBlockUnratedItems =>
      'חסום פריטים ללא מידע דירוג או עם דירוג לא מזוהה';

  @override
  String get adminUnratedBook => 'ספרים';

  @override
  String get adminUnratedChannelContent => 'ערוצים';

  @override
  String get adminUnratedLiveTvChannel => 'טלוויזיה בשידור חי';

  @override
  String get adminUnratedMovie => 'סרטים';

  @override
  String get adminUnratedMusic => 'מוזיקה';

  @override
  String get adminUnratedTrailer => 'טריילרים';

  @override
  String get adminUnratedSeries => 'סדרות';

  @override
  String get adminAccessSchedules => 'לוחות זמנים לגישה';

  @override
  String get adminAccessSchedulesHint =>
      'אפשר גישה רק בזמנים המתוזמנים שלהלן. כאשר לא הוגדר לוח זמנים, הגישה מותרת כל היום.';

  @override
  String get adminAddSchedule => 'הוסף לוח זמנים';

  @override
  String get adminScheduleDay => 'יום';

  @override
  String get adminScheduleStart => 'התחלה';

  @override
  String get adminScheduleEnd => 'סיום';

  @override
  String get adminDayEveryday => 'כל יום';

  @override
  String get adminDayWeekday => 'יום חול';

  @override
  String get adminDayWeekend => 'סוף שבוע';

  @override
  String get adminDaySunday => 'יום ראשון';

  @override
  String get adminDayMonday => 'יום שני';

  @override
  String get adminDayTuesday => 'יום שלישי';

  @override
  String get adminDayWednesday => 'יום רביעי';

  @override
  String get adminDayThursday => 'יום חמישי';

  @override
  String get adminDayFriday => 'יום שישי';

  @override
  String get adminDaySaturday => 'שבת';

  @override
  String get adminAllowedTags => 'תגיות מותרות';

  @override
  String get adminAllowedTagsHint =>
      'רק תוכן עם התגיות האלה יוצג. השאר ריק כדי לאפשר הכל.';

  @override
  String get adminBlockedTags => 'תגיות חסומות';

  @override
  String get adminBlockedTagsHint => 'תוכן עם התגיות האלה יוסתר ממשתמש זה.';

  @override
  String get adminAddTag => 'הוסף תגית';

  @override
  String get adminEnabledDevices => 'מכשירים מופעלים';

  @override
  String get adminEnabledChannels => 'ערוצים מופעלים';

  @override
  String get adminAuthProvider => 'ספק אימות';

  @override
  String get adminPasswordResetProvider => 'ספק איפוס סיסמה';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'מספר ניסיונות ההתחברות הכושלים המרבי לפני נעילה';

  @override
  String get adminLoginAttemptsHint =>
      'הגדר 0 לברירת המחדל, או -1 כדי להשבית את הנעילה.';

  @override
  String get adminSyncPlayAccess => 'גישה ל-SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin => 'אפשר יצירת קבוצות והצטרפות אליהן';

  @override
  String get adminSyncPlayJoin => 'אפשר הצטרפות לקבוצות';

  @override
  String get adminSyncPlayNone => 'אין גישה';

  @override
  String get adminContentDeletionFolders => 'אפשר מחיקת תוכן מתוך';

  @override
  String get adminResetPasswordWarning =>
      'פעולה זו תסיר את הסיסמה. המשתמש יוכל להיכנס ללא סיסמה.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'השרת החזיר HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'האם אתה בטוח שברצונך למחוק את $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'המשתמש \"$name\" נמחק';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'מחיקת המשתמש נכשלה: $error';
  }

  @override
  String get adminCreateApiKey => 'צור מפתח API';

  @override
  String get adminAppName => 'שם האפליקציה';

  @override
  String get adminApiKeyCreated => 'מפתח API נוצר';

  @override
  String get adminApiKeyCreatedNoToken =>
      'מפתח נוצר בהצלחה. השרת לא החזיר את האסימון. בדוק את מפתחות ה-API של השרת.';

  @override
  String get adminKeyCopied => 'המפתח הועתק ללוח';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'יצירת המפתח נכשלה: $error';
  }

  @override
  String get adminKeyTokenMissing => 'אסימון מפתח חסר בתגובת השרת';

  @override
  String get adminRevokeApiKey => 'בטל מפתח API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'לבטל את המפתח עבור $name?';
  }

  @override
  String get adminApiKeyRevoked => 'מפתח API בוטל';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'ביטול המפתח נכשל: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'טעינת מפתחות API נכשלה';

  @override
  String get adminApiKeysTitle => 'מפתחות API';

  @override
  String get adminCreateKey => 'צור מפתח';

  @override
  String get adminNoApiKeys => 'לא נמצאו מפתחות API';

  @override
  String get adminUnknownApp => 'אפליקציה לא ידועה';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'אסימון: $token\\nנוצר: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'צור גיבוי';

  @override
  String get adminBackupInclude => 'בחר מה לכלול בגיבוי.';

  @override
  String get adminBackupDatabase => 'מסד נתונים';

  @override
  String get adminBackupDatabaseAlways => 'תמיד נכלל';

  @override
  String get adminBackupMetadata => 'מטא נתונים';

  @override
  String get adminBackupSubtitles => 'כתוביות';

  @override
  String get adminBackupTrickplay => 'תמונות Trickplay';

  @override
  String get adminCreatingBackup => 'יוצר גיבוי...';

  @override
  String get adminBackupCreated => 'הגיבוי נוצר בהצלחה';

  @override
  String adminBackupCreateFailed(String error) {
    return 'יצירת הגיבוי נכשלה: $error';
  }

  @override
  String get adminBackupPathMissing => 'נתיב גיבוי חסר בתגובת השרת';

  @override
  String adminBackupManifest(String name) {
    return 'מניפסט: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'טעינת המניפסט נכשלה: $error';
  }

  @override
  String get adminConfirmRestore => 'אשר שחזור';

  @override
  String get adminRestoringBackup => 'משחזר גיבוי...';

  @override
  String adminRestoreFailed(String error) {
    return 'שחזור הגיבוי נכשל: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'טעינת הגיבויים נכשלה';

  @override
  String get adminCreateBackup => 'צור גיבוי';

  @override
  String get adminNoBackups => 'לא נמצאו גיבויים';

  @override
  String get adminViewDetails => 'הצג פרטים';

  @override
  String get restore => 'לְשַׁחְזֵר';

  @override
  String get adminLogsLoadFailed => 'טעינת יומני השרת נכשלה';

  @override
  String get adminNoLogFiles => 'לא נמצאו קבצי יומן';

  @override
  String get adminLogCopied => 'היומן הועתק ללוח';

  @override
  String get adminSaveLogFile => 'שמור קובץ יומן';

  @override
  String adminSavedTo(String path) {
    return 'נשמר אל $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'שמירת הקובץ נכשלה: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'טעינת $fileName נכשלה';
  }

  @override
  String get adminSearchInLog => 'חפש ביומן';

  @override
  String get adminNoMatchingLines => 'אין קווים תואמים';

  @override
  String adminTasksLoadFailed(String error) {
    return 'טעינת המשימות נכשלה: $error';
  }

  @override
  String get adminNoScheduledTasks => 'לא נמצאו משימות מתוזמנות';

  @override
  String get adminNoTasksMatchFilter => 'אין משימות שתואמות למסנן הנוכחי';

  @override
  String adminTaskStartFailed(String error) {
    return 'הפעלת המשימה נכשלה: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'עצירת המשימה נכשלה: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'טעינת המשימה נכשלה: $error';
  }

  @override
  String get adminRunNow => 'הרץ עכשיו';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'הסרת הטריגר נכשלה: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'הוספת הטריגר נכשלה: $error';
  }

  @override
  String get adminLastExecution => 'ביצוע אחרון';

  @override
  String get adminTriggers => 'טריגרים';

  @override
  String get adminAddTrigger => 'הוסף טריגר';

  @override
  String get adminNoTriggers => 'לא הוגדרו טריגרים';

  @override
  String get adminTriggerType => 'סוג טריגר';

  @override
  String get adminTimeLimit => 'מגבלת זמן (אופציונלי)';

  @override
  String get adminNoLimit => 'אין הגבלה';

  @override
  String adminHours(String hours) {
    return '$hours שעות';
  }

  @override
  String get adminDayOfWeek => 'יום בשבוע';

  @override
  String get adminSearchPlugins => 'חפש תוספים...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'החלפת מצב התוסף נכשלה: $error';
  }

  @override
  String get adminUninstallPlugin => 'הסר את ההתקנה של הפלאגין';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'האם להסיר את ההתקנה של \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'הסרת ההתקנה של התוסף נכשלה: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'התקנת החבילה נכשלה: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'התקנת העדכון נכשלה: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'טעינת התוספים נכשלה: $error';
  }

  @override
  String get adminNoPluginsMatchSearch => 'אין תוספים שתואמים לחיפוש שלך';

  @override
  String get adminNoPluginsInstalled => 'לא מותקנים תוספים';

  @override
  String adminInstallUpdate(String version) {
    return 'התקן עדכון (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'טעינת הקטלוג נכשלה: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'אין חבילות שתואמות את החיפוש שלך';

  @override
  String get adminNoPackagesAvailable => 'אין חבילות זמינות';

  @override
  String get adminExperimentalIntegration => 'אינטגרציה נסיונית';

  @override
  String get adminExperimentalWarning =>
      'שילוב הגדרות הפלאגין עדיין ניסיוני. ייתכן שדפי הגדרות מסוימים לא יוצגו כהלכה.';

  @override
  String get continueAction => 'לְהַמשִׁיך';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" יוסר לאחר הפעלה מחדש של השרת';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'הסרת ההתקנה נכשלה: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'מעדכן את \"$name\" לגרסה v$version...';
  }

  @override
  String get adminMissingAuthToken => 'לא ניתן לפתוח הגדרות: חסר אסימון אישור.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'טעינת התוסף נכשלה: $error';
  }

  @override
  String get adminPluginNotFound => 'התוסף לא נמצא';

  @override
  String adminPluginVersion(String version) {
    return 'גרסה $version';
  }

  @override
  String get adminEnablePlugin => 'אפשר פלאגין';

  @override
  String get adminPluginSettingsPage => 'דף הגדרות הפלאגין';

  @override
  String get adminRevisionHistory => 'היסטוריית גרסאות';

  @override
  String get adminNoChangelog => 'אין יומן שינויים זמין.';

  @override
  String get adminRemoveRepository => 'הסר מאגר';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'האם להסיר את \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'שמירת המאגרים נכשלה: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'טעינת המאגרים נכשלה: $error';
  }

  @override
  String get adminRepositoryNameHint => 'לְמָשָׁל Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'כתובת האתר של מאגר';

  @override
  String get adminAddEntry => 'הוסף ערך';

  @override
  String get adminInvalidUrl => 'כתובת אתר לא חוקית';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'לא ניתן לטעון את הגדרות התוסף: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'לא ניתן לפתוח את $uri';
  }

  @override
  String get adminOpenInBrowser => 'פתח בדפדפן';

  @override
  String get adminOpenExternally => 'פתיחה חיצונית';

  @override
  String get adminGeneralSettings => 'הגדרות כלליות';

  @override
  String get adminServerName => 'שם השרת';

  @override
  String get adminPreferredMetadataCountry => 'ארץ מטא נתונים מועדפת';

  @override
  String get adminCachePath => 'נתיב מטמון';

  @override
  String get adminMetadataPath => 'נתיב מטא נתונים';

  @override
  String get adminLibraryScanConcurrency => 'סריקת ספרייה במקביל';

  @override
  String get adminParallelImageEncodingLimit => 'מגבלת קידוד תמונה מקבילה';

  @override
  String get adminSlowResponseThreshold => 'סף תגובה איטית (ms)';

  @override
  String get adminBrandingSaved => 'הגדרות המיתוג נשמרו';

  @override
  String get adminBrandingLoadFailed => 'טעינת הגדרות המיתוג נכשלה';

  @override
  String get adminLoginDisclaimer => 'כתב ויתור על כניסה';

  @override
  String get adminLoginDisclaimerHint => 'HTML מוצג מתחת לטופס ההתחברות';

  @override
  String get adminCustomCss => 'CSS מותאם אישית';

  @override
  String get adminCustomCssHint => 'CSS מותאם אישית הוחל על ממשק האינטרנט';

  @override
  String get adminEnableSplashScreen => 'אפשר מסך פתיחה';

  @override
  String get adminStreamingSaved => 'הגדרות הסטרימינג נשמרו';

  @override
  String get adminStreamingLoadFailed => 'טעינת הגדרות הסטרימינג נכשלה';

  @override
  String get adminStreamingDescription =>
      'הגדר מגבלות קצב סיביות גלובליות של סטרימינג עבור חיבורים מרוחקים.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'מגבלת קצב סיביות של לקוח מרוחק (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'השאר ריק או 0 ללא הגבלה';

  @override
  String get adminPlaybackSaved => 'הגדרות ההשמעה נשמרו';

  @override
  String get adminPlaybackLoadFailed => 'טעינת הגדרות ההשמעה נכשלה';

  @override
  String get adminPlaybackTranscoding => 'השמעה / המרת קידוד';

  @override
  String get adminHardwareAcceleration => 'האצת חומרה';

  @override
  String get adminVaapiDevice => 'מכשיר VA-API';

  @override
  String get adminEnableHardwareEncoding => 'אפשר קידוד חומרה';

  @override
  String get adminEnableHardwareDecoding => 'אפשר פענוח חומרה עבור:';

  @override
  String get adminEncodingThreads => 'שרשורי קידוד';

  @override
  String get adminAutomatic => '0 = אוטומטי';

  @override
  String get adminTranscodingTempPath => 'המרת נתיב טמפ\'';

  @override
  String get adminEnableFallbackFont => 'אפשר גופן חלופי';

  @override
  String get adminFallbackFontPath => 'נתיב גופן חלופי';

  @override
  String get adminAllowSegmentDeletion => 'אפשר מחיקת קטע';

  @override
  String get adminSegmentKeepSeconds => 'שמירה על פלח (שניות)';

  @override
  String get adminThrottleBuffering => 'חציצה של מצערת';

  @override
  String get adminTrickplaySaved => 'הגדרות Trickplay נשמרו';

  @override
  String get adminTrickplayLoadFailed => 'טעינת הגדרות Trickplay נכשלה';

  @override
  String get adminEnableHardwareAcceleration => 'אפשר האצת חומרה';

  @override
  String get adminEnableKeyFrameExtraction => 'אפשר חילוץ של מסגרת מפתח בלבד';

  @override
  String get adminKeyFrameSubtitle => 'מהיר יותר אך דיוק נמוך יותר';

  @override
  String get adminScanBehavior => 'התנהגות סריקה';

  @override
  String get adminProcessPriority => 'עדיפות תהליך';

  @override
  String get adminImageSettings => 'הגדרות תמונה';

  @override
  String get adminIntervalMs => 'מרווח (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'באיזו תדירות ללכוד פריימים';

  @override
  String get adminWidthResolutions => 'רזולוציות רוחב';

  @override
  String get adminTileWidth => 'רוחב אריחים';

  @override
  String get adminTileHeight => 'גובה אריחים';

  @override
  String get adminQualitySubtitle =>
      'ערכים נמוכים יותר = איכות טובה יותר, קבצים גדולים יותר';

  @override
  String get adminProcessThreads => 'עיבוד חוטים';

  @override
  String get adminResumeSaved => 'הגדרות המשך נשמרו';

  @override
  String get adminResumeLoadFailed => 'טעינת הגדרות קורות החיים נכשלה';

  @override
  String get adminResumeDescription =>
      'הגדר מתי יש לסמן תוכן כמופעל חלקית או מופעל במלואו.';

  @override
  String get adminMinResumePercentage => 'אחוז מינימלי של קורות חיים';

  @override
  String get adminMinResumeSubtitle =>
      'יש להפעיל תוכן מעבר לאחוז הזה כדי לשמור את ההתקדמות';

  @override
  String get adminMaxResumePercentage => 'אחוז קורות חיים מקסימלי';

  @override
  String get adminMaxResumeSubtitle => 'תוכן נחשב למשחק מלא לאחר אחוז זה';

  @override
  String get adminMinResumeDuration => 'משך קורות חיים מינימלי (שניות)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'פריטים קצרים מזה אינם ניתנים לחידוש';

  @override
  String get audiobooks => 'ספרי שמע';

  @override
  String get adminMinAudiobookResume => 'אחוז מינימלי של קורות חיים לספר אודיו';

  @override
  String get adminMaxAudiobookResume => 'אחוז קורות חיים מקסימלי לספרי אודיו';

  @override
  String get adminNetworkingSaved =>
      'הגדרות הרשת נשמרו. ייתכן שתידרש הפעלה מחדש של השרת.';

  @override
  String get adminNetworkingLoadFailed => 'טעינת הגדרות הרשת נכשלה';

  @override
  String get adminNetworkingWarning =>
      'שינויים בהגדרות הרשת עשויים לדרוש הפעלה מחדש של השרת.';

  @override
  String get adminEnableRemoteAccess => 'אפשר גישה מרחוק';

  @override
  String get ports => 'נמלים';

  @override
  String get adminHttpPort => 'יציאת HTTP';

  @override
  String get adminHttpsPort => 'יציאת HTTPS';

  @override
  String get adminPublicHttpsPort => 'יציאת HTTPS ציבורית';

  @override
  String get adminBaseUrl => 'כתובת האתר הבסיסית';

  @override
  String get adminBaseUrlHint => 'למשל /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'הפעל HTTPS';

  @override
  String get adminLocalNetwork => 'רשת מקומית';

  @override
  String get adminLocalNetworkAddresses => 'כתובות רשת מקומיות';

  @override
  String get adminKnownProxies => 'פרוקסי ידועים';

  @override
  String get adminRemoteIpFilter => 'מסנן IP מרחוק';

  @override
  String get adminRemoteIpFilterEntries => 'מסנן IP מרחוק';

  @override
  String get adminCertificatePath => 'נתיב תעודה';

  @override
  String get whitelist => 'רשימת הלבנים';

  @override
  String get blacklist => 'רשימה שחורה';

  @override
  String get notSet => 'לא מוגדר';

  @override
  String get adminMetadataSaved => 'מטא נתונים נשמרו';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'טעינת המטא נתונים נכשלה: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'שמירת המטא נתונים נכשלה: $error';
  }

  @override
  String get adminRefreshMetadata => 'רענן מטא נתונים';

  @override
  String get recursive => 'רקורסיבי';

  @override
  String get adminReplaceAllMetadata => 'החלף את כל המטא נתונים';

  @override
  String get adminReplaceAllImages => 'החלף את כל התמונות';

  @override
  String get adminMetadataRefreshRequested => 'התבקש רענון מטא נתונים';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'רענון המטא נתונים נכשל: $error';
  }

  @override
  String get adminNoRemoteMatches => 'לא נמצאו התאמות מרחוק';

  @override
  String get adminRemoteResults => 'תוצאות מרחוק';

  @override
  String get adminRemoteMetadataApplied => 'הוחלו מטא נתונים מרוחקים';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'החיפוש המרוחק נכשל: $error';
  }

  @override
  String get adminUpdateContentType => 'עדכן את סוג התוכן';

  @override
  String get adminContentType => 'סוג תוכן';

  @override
  String get adminContentTypeUpdated => 'סוג התוכן עודכן';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'עדכון סוג התוכן נכשל: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed => 'טעינת עורך המטא נתונים נכשלה';

  @override
  String get adminNoPeopleEntries => 'אין כניסות של אנשים';

  @override
  String get adminNoExternalIds => 'אין זיהויים חיצוניים זמינים';

  @override
  String adminImageUpdated(String imageType) {
    return 'תמונת $imageType עודכנה';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'הורדת התמונה נכשלה: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'פורמט תמונה לא נתמך';

  @override
  String get adminImageReadFailed => 'קריאת התמונה שנבחרה נכשלה';

  @override
  String adminImageUploaded(String imageType) {
    return 'תמונת $imageType הועלתה';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'העלאת התמונה נכשלה: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'מחק את תמונת $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'תמונת $imageType נמחקה';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'מחיקת התמונה נכשלה: $error';
  }

  @override
  String get adminAllProviders => 'כל הספקים';

  @override
  String get adminNoRemoteImages => 'לא נמצאו תמונות מרוחקות';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'גילוי הטיונר נכשל: $error';
  }

  @override
  String get adminAddTuner => 'הוסף טיונר';

  @override
  String get adminEditTuner => 'ערוך טיונר';

  @override
  String get adminTunerTypeM3u => 'טיונר M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'קובץ או URL';

  @override
  String get adminTunerIpAddress => 'כתובת IP של הטיונר';

  @override
  String get adminTunerFriendlyName => 'שם ידידותי';

  @override
  String get adminTunerUserAgent => 'סוכן משתמש';

  @override
  String get adminTunerCount => 'מגבלת חיבורים בו-זמניים';

  @override
  String get adminTunerCountHelp =>
      'המספר המרבי של זרמים שהטיונר מאפשר בו-זמנית. הגדר 0 ללא הגבלה.';

  @override
  String get adminTunerFallbackBitrate => 'קצב סיביות מרבי חלופי להזרמה';

  @override
  String get adminTunerImportFavoritesOnly => 'ייבא רק ערוצים מועדפים';

  @override
  String get adminTunerAllowHwTranscoding => 'אפשר טרנסקודינג בחומרה';

  @override
  String get adminTunerAllowFmp4 => 'אפשר קונטיינר טרנסקודינג fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'אפשר שיתוף זרמים';

  @override
  String get adminTunerEnableStreamLooping => 'הפעל לולאת זרם';

  @override
  String get adminTunerIgnoreDts => 'התעלם מ-DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'קרא את הקלט בקצב הפריימים המקורי';

  @override
  String get adminEditProvider => 'ערוך ספק';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'קובץ או URL';

  @override
  String get adminXmltvMoviePrefix => 'קידומת סרטים';

  @override
  String get adminXmltvMovieCategories => 'קטגוריות סרטים';

  @override
  String get adminXmltvCategoriesHelp => 'הפרד בין קטגוריות מרובות בקו אנכי.';

  @override
  String get adminXmltvKidsCategories => 'קטגוריות ילדים';

  @override
  String get adminXmltvNewsCategories => 'קטגוריות חדשות';

  @override
  String get adminXmltvSportsCategories => 'קטגוריות ספורט';

  @override
  String get adminSdUsername => 'שם משתמש';

  @override
  String get adminSdPassword => 'סיסמה';

  @override
  String get adminSdCountry => 'מדינה';

  @override
  String get adminSdCountrySelect => 'בחר מדינה';

  @override
  String get adminSdPostalCode => 'מיקוד';

  @override
  String get adminSdGetListings => 'קבל לוחות שידורים';

  @override
  String get adminSdListings => 'לוחות שידורים';

  @override
  String get adminEnableAllTuners => 'הפעל את כל הטיונרים';

  @override
  String get adminTunerType => 'סוג טיונר';

  @override
  String get adminTunerAdded => 'טיונר נוסף';

  @override
  String adminTunerAddFailed(String error) {
    return 'הוספת הטיונר נכשלה: $error';
  }

  @override
  String get adminAddGuideProvider => 'הוסף ספק מדריך';

  @override
  String get adminProviderType => 'סוג ספק';

  @override
  String get adminProviderAdded => 'ספק נוסף';

  @override
  String adminProviderAddFailed(String error) {
    return 'הוספת הספק נכשלה: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'הסרת הטיונר נכשלה: $error';
  }

  @override
  String get adminTunerResetRequested => 'התבקש איפוס טיונר';

  @override
  String adminTunerResetFailed(String error) {
    return 'איפוס הטיונר נכשל: $error';
  }

  @override
  String get adminTunerResetNotSupported => 'סוג טיונר זה אינו תומך באיפוס.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'הסרת הספק נכשלה: $error';
  }

  @override
  String get adminRecordingSettings => 'הגדרות הקלטה';

  @override
  String get adminPrePadding => 'ריפוד מראש (דקות)';

  @override
  String get adminPostPadding => 'לאחר ריפוד (דקות)';

  @override
  String get adminRecordingPath => 'נתיב הקלטה';

  @override
  String get adminSeriesRecordingPath => 'נתיב הקלטת סדרה';

  @override
  String get adminMovieRecordingPath => 'נתיב הקלטת סרטים';

  @override
  String get adminGuideDays => 'ימי נתוני מדריך';

  @override
  String get adminGuideDaysAuto => 'אוטומטי';

  @override
  String adminGuideDaysValue(int days) {
    return '$days ימים';
  }

  @override
  String get adminRecordingPostProcessor => 'נתיב יישום לעיבוד מאוחר';

  @override
  String get adminRecordingPostProcessorArgs => 'ארגומנטים לעיבוד מאוחר';

  @override
  String get adminSaveRecordingNfo => 'שמור מטא נתוני NFO של ההקלטה';

  @override
  String get adminSaveRecordingImages => 'שמור תמונות של ההקלטה';

  @override
  String get adminLiveTvSectionTiming => 'תזמון';

  @override
  String get adminLiveTvSectionPaths => 'נתיבי הקלטה';

  @override
  String get adminLiveTvSectionPostProcessing => 'עיבוד מאוחר';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'נתוני מדריך: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'הגדרות ההקלטה נשמרו';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'שמירת ההגדרות נכשלה: $error';
  }

  @override
  String get adminSetChannelMappings => 'הגדר מיפוי ערוצים';

  @override
  String get adminMappingJson => 'מיפוי JSON';

  @override
  String get adminMappingJsonHint => 'דוגמה: מיפוי מטען JSON';

  @override
  String get adminChannelMappingsUpdated => 'מיפוי הערוצים עודכן';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'עדכון המיפויים נכשל: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'טעינת ניהול הטלוויזיה בשידור חי נכשלה';

  @override
  String get adminTunerDevices => 'התקני טיונר';

  @override
  String get adminNoTunerHosts => 'לא הוגדרו מארחי טיונר';

  @override
  String get adminGuideProviders => 'ספקי מדריכים';

  @override
  String get adminRefreshGuideData => 'רענן את נתוני המדריך';

  @override
  String get adminGuideRefreshStarted => 'רענון נתוני המדריך התחיל';

  @override
  String get adminGuideRefreshUnavailable =>
      'משימת רענון המדריך אינה זמינה בשרת זה.';

  @override
  String get adminAddProvider => 'הוסף ספק';

  @override
  String get adminNoListingProviders => 'לא הוגדרו ספקי רישום';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'נתיב הקלטה: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'נתיב סדרות: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'תוספת לפני: $minutes דק׳';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'תוספת אחרי: $minutes דק׳';
  }

  @override
  String get adminTunerDiscovery => 'טיונר גילוי';

  @override
  String get adminChannelMappings => 'מיפוי ערוצים';

  @override
  String get adminNoDiscoveredTuners => 'עדיין לא התגלו מקלטים';

  @override
  String get adminSettingsSaved => 'ההגדרות נשמרו';

  @override
  String get adminBackupsNotAvailable => 'גיבויים אינם זמינים בבניית שרת זה.';

  @override
  String get adminRestoreWarning1 =>
      'השחזור יחליף את כל נתוני השרת הנוכחיים בנתוני הגיבוי.';

  @override
  String get adminRestoreWarning2 =>
      'הגדרות השרת הנוכחיות, המשתמשים ונתוני הספרייה יוחלפו.';

  @override
  String get adminRestoreWarning3 => 'השרת יופעל מחדש לאחר השחזור.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'לשחזר את הגיבוי $name עכשיו?';
  }

  @override
  String get adminRestoreRequested =>
      'התבקש שחזור. הפעלה מחדש של השרת עלולה לנתק את ההפעלה הזו.';

  @override
  String get adminBackupsTitle => 'גיבויים';

  @override
  String get adminUnknownDate => 'תאריך לא ידוע';

  @override
  String get adminUnnamedBackup => 'ללא שם גיבוי';

  @override
  String get adminLiveTvNotAvailable =>
      'ניהול טלוויזיה בשידור חי אינו זמין בבניית שרת זה.';

  @override
  String get adminLiveTvTitle => 'מנהלת טלוויזיה בשידור חי';

  @override
  String get adminApply => 'החל';

  @override
  String get adminNotSet => 'לא מוגדר';

  @override
  String get adminReset => 'איפוס';

  @override
  String get adminLogsTitle => 'יומני שרת';

  @override
  String get adminLogsNewestFirst => 'הכי חדש ראשון';

  @override
  String get adminLogsOldestFirst => 'הישן ביותר ראשון';

  @override
  String get adminLogsJustNow => 'זֶה עַתָה';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'לפני $minutes דק׳';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'לפני $hours שע׳';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'לפני $days ימים';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'טעינת $fileName נכשלה';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count התאמות';
  }

  @override
  String get adminLogViewerNoMatches => 'אין קווים תואמים';

  @override
  String get adminMetadataEditorTitle => 'עורך מטא נתונים';

  @override
  String get adminMetadataIdentify => 'זהה';

  @override
  String get adminMetadataType => 'סוּג';

  @override
  String get adminMetadataDetails => 'פרטים';

  @override
  String get adminMetadataExternalIds => 'תעודות זהות חיצוניות';

  @override
  String get adminMetadataImages => 'תמונות';

  @override
  String get adminMetadataFieldTitle => 'כותרת';

  @override
  String get adminMetadataFieldSortTitle => 'מיון כותרת';

  @override
  String get adminMetadataFieldOriginalTitle => 'כותרת מקורית';

  @override
  String get adminMetadataFieldPremiereDate => 'תאריך בכורה (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'תאריך סיום (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'שנת ייצור';

  @override
  String get adminMetadataFieldOfficialRating => 'דירוג רשמי';

  @override
  String get adminMetadataFieldCommunityRating => 'דירוג קהילה';

  @override
  String get adminMetadataFieldCriticRating => 'דירוג מבקר';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'קו תג';

  @override
  String get adminMetadataFieldOverview => 'סקירה כללית';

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
  String get adminMetadataGenres => 'ז\'אנרים';

  @override
  String get adminMetadataTags => 'תגים';

  @override
  String get adminMetadataStudios => 'אולפנים';

  @override
  String get adminMetadataPeople => 'אֲנָשִׁים';

  @override
  String get adminMetadataAddGenre => 'הוסף ז\'אנר';

  @override
  String get adminMetadataAddTag => 'הוסף תג';

  @override
  String get adminMetadataAddStudio => 'הוסף סטודיו';

  @override
  String get adminMetadataAddPerson => 'הוסף אדם';

  @override
  String get adminMetadataEditPerson => 'ערוך אדם';

  @override
  String get adminMetadataRole => 'תַפְקִיד';

  @override
  String get adminMetadataImagePrimary => 'יְסוֹדִי';

  @override
  String get adminMetadataImageBackdrop => 'רקע';

  @override
  String get adminMetadataImageLogo => 'סֵמֶל';

  @override
  String get adminMetadataImageBanner => 'דֶגֶל';

  @override
  String get adminMetadataImageThumb => 'אֲגוּדָל';

  @override
  String get adminMetadataRecursive => 'רקורסיבי';

  @override
  String get adminMetadataProvider => 'ספק';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'תמונת $imageType עודכנה';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'תמונת $imageType הועלתה';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'תמונת $imageType נמחקה';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'הורדת התמונה נכשלה: $error';
  }

  @override
  String get adminMetadataImageReadFailed => 'קריאת התמונה שנבחרה נכשלה';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'העלאת התמונה נכשלה: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'מחק את תמונת $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'זה מסיר את התמונה הנוכחית מהפריט.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'מחיקת התמונה נכשלה: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'בחר תמונת $imageType';
  }

  @override
  String get adminMetadataUpload => 'העלה';

  @override
  String get adminMetadataUpdate => 'לְעַדְכֵּן';

  @override
  String get adminMetadataRemoteImage => 'תמונה מרחוק';

  @override
  String get adminPluginsInstalled => 'מוּתקָן';

  @override
  String get adminPluginsCatalog => 'קָטָלוֹג';

  @override
  String get adminPluginsActive => 'פָּעִיל';

  @override
  String get adminPluginsRestart => 'הפעל מחדש';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults => 'אין תוספים שתואמים לחיפוש שלך';

  @override
  String get adminPluginsNoneInstalled => 'לא מותקנים תוספים';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'עדכון זמין: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'עדכון זמין';

  @override
  String get adminPluginsPendingRemoval => 'ממתין להסרה לאחר הפעלה מחדש';

  @override
  String get adminPluginsChangesPending => 'שינויים ממתינים להפעלה מחדש';

  @override
  String get adminPluginsEnable => 'לְאַפשֵׁר';

  @override
  String get adminPluginsDisable => 'השבת';

  @override
  String get adminPluginsInstallUpdate => 'התקן עדכון';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'התקן עדכון (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'אין חבילות שתואמות את החיפוש שלך';

  @override
  String get adminPluginsCatalogEmpty => 'אין חבילות זמינות';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" בהתקנה...';
  }

  @override
  String get adminPluginDetailExperimental => 'אינטגרציה נסיונית';

  @override
  String get adminPluginDetailExperimentalContent =>
      'שילוב הגדרות הפלאגין עדיין ניסיוני. ייתכן שחלק מהשדות או הפריסות עדיין לא יוצגו כראוי.';

  @override
  String get adminPluginDetailToggle404 =>
      'החלפת הפלאגין נכשלה. השרת לא הצליח למצוא את גרסת הפלאגין הזו. נסה לרענן תוספים ולאחר מכן נסה שוב.';

  @override
  String get adminPluginDetailToggleDioError =>
      'החלפת הפלאגין נכשלה. אנא בדוק את יומני השרת לפרטים.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'הגדרות $name';
  }

  @override
  String get adminPluginDetailDetails => 'פרטים';

  @override
  String get adminPluginDetailDeveloper => 'מפתח';

  @override
  String get adminPluginDetailRepository => 'מאגר';

  @override
  String get adminPluginDetailBundled => 'צרור';

  @override
  String get adminPluginDetailEnablePlugin => 'אפשר פלאגין';

  @override
  String get adminPluginDetailRestartRequired =>
      'נדרשת הפעלה מחדש של השרת כדי שהשינויים ייכנסו לתוקף.';

  @override
  String get adminPluginDetailRemovalPending =>
      'תוסף זה יוסר לאחר הפעלה מחדש של השרת.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'תוסף זה לא תקין וייתכן שלא יפעל כראוי.';

  @override
  String get adminPluginDetailNotSupported =>
      'תוסף זה אינו נתמך על ידי גרסת השרת הנוכחית.';

  @override
  String get adminPluginDetailSuperseded =>
      'תוסף זה הוחלף על ידי גרסה חדשה יותר.';

  @override
  String adminReposLoadFailed(String error) {
    return 'טעינת המאגרים נכשלה: $error';
  }

  @override
  String get adminReposRemoveTitle => 'הסר מאגר';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'האם להסיר את \"$name\"?';
  }

  @override
  String get adminReposRemove => 'הסר';

  @override
  String adminReposSaveFailed(String error) {
    return 'שמירת המאגרים נכשלה: $error';
  }

  @override
  String get adminReposEmpty => 'לא מוגדרים מאגרים';

  @override
  String get adminReposEmptySubtitle => 'הוסף מאגר כדי לעיין בתוספים זמינים';

  @override
  String get adminReposUnnamed => '(ללא שם)';

  @override
  String get adminReposEditTitle => 'ערוך מאגר';

  @override
  String get adminReposAddTitle => 'הוסף מאגר';

  @override
  String get adminReposUrl => 'כתובת האתר של מאגר';

  @override
  String get adminReposNameHint => 'לְמָשָׁל Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'כתובת אתר לא חוקית';

  @override
  String get adminGeneralSettingsTitle => 'הגדרות כלליות';

  @override
  String get adminGeneralMetadataLanguage => 'שפת מטא נתונים מועדפת';

  @override
  String get adminGeneralMetadataLanguageHint => 'לְמָשָׁל en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'ארץ מטא נתונים מועדפת';

  @override
  String get adminGeneralMetadataCountryHint => 'לְמָשָׁל ארה\"ב, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency => 'סריקת ספרייה במקביל';

  @override
  String get adminGeneralImageEncodingLimit => 'מגבלת קידוד תמונה מקבילה';

  @override
  String get adminUnknownError => 'שגיאה לא ידועה';

  @override
  String get adminBrowse => 'לְדַפדֵף';

  @override
  String get adminCloseBrowser => 'סגור את הדפדפן';

  @override
  String get adminNetworkingTitle => 'רשת';

  @override
  String get adminNetworkingRestartWarning =>
      'שינויים בהגדרות הרשת עשויים לדרוש הפעלה מחדש של השרת.';

  @override
  String get adminNetworkingRemoteAccess => 'אפשר גישה מרחוק';

  @override
  String get adminNetworkingPorts => 'נמלים';

  @override
  String get adminNetworkingHttpPort => 'יציאת HTTP';

  @override
  String get adminNetworkingHttpsPort => 'יציאת HTTPS';

  @override
  String get adminNetworkingEnableHttps => 'הפעל HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'רשת מקומית';

  @override
  String get adminNetworkingLocalAddresses => 'כתובות רשת מקומיות';

  @override
  String get adminNetworkingAddressHint => 'לְמָשָׁל 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'פרוקסי ידועים';

  @override
  String get adminNetworkingProxyHint => 'לְמָשָׁל 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'רשימת הלבנים';

  @override
  String get adminNetworkingBlacklist => 'רשימה שחורה';

  @override
  String get adminNetworkingAddEntry => 'הוסף ערך';

  @override
  String get adminBrandingTitle => 'מיתוג';

  @override
  String get adminBrandingLoginDisclaimer => 'כתב ויתור על כניסה';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML מוצג מתחת לטופס ההתחברות';

  @override
  String get adminBrandingCustomCss => 'CSS מותאם אישית';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS מותאם אישית הוחל על ממשק האינטרנט';

  @override
  String get adminBrandingEnableSplash => 'אפשר מסך פתיחה';

  @override
  String get adminBrandingSplashUpload => 'העלה תמונה';

  @override
  String get adminBrandingSplashUploaded => 'מסך הפתיחה עודכן';

  @override
  String get adminBrandingSplashUploadFailed => 'העלאת מסך הפתיחה נכשלה';

  @override
  String get adminBrandingSplashDeleted => 'מסך הפתיחה הוסר';

  @override
  String get adminBrandingNoSplash => 'אין מסך פתיחה מותאם אישית';

  @override
  String get adminPlaybackHwAccel => 'האצת חומרה';

  @override
  String get adminPlaybackHwAccelLabel => 'האצת חומרה';

  @override
  String get adminPlaybackEnableHwEncoding => 'אפשר קידוד חומרה';

  @override
  String get adminPlaybackEnableHwDecoding => 'אפשר פענוח חומרה עבור:';

  @override
  String get adminPlaybackQsvDevice => 'התקן QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'הפעל מפענח NVDEC משופר';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'העדף מפענח חומרה מובנה של המערכת';

  @override
  String get adminPlaybackColorDepth => 'עומק צבע בפענוח חומרה';

  @override
  String get adminPlaybackColorDepth10Hevc => 'פענוח HEVC ב-10 סיביות';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'פענוח VP9 ב-10 סיביות';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'פענוח HEVC RExt ב-8/10 סיביות';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'פענוח HEVC RExt ב-12 סיביות';

  @override
  String get adminPlaybackHwEncodingSection => 'קידוד בחומרה';

  @override
  String get adminPlaybackAllowHevcEncoding => 'אפשר קידוד HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'אפשר קידוד AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'הפעל מקודד H.264 חסכוני של Intel';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'הפעל מקודד HEVC חסכוני של Intel';

  @override
  String get adminPlaybackToneMapping => 'מיפוי גוונים';

  @override
  String get adminPlaybackEnableTonemapping => 'הפעל מיפוי גוונים';

  @override
  String get adminPlaybackEnableVppTonemapping => 'הפעל מיפוי גוונים VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'הפעל מיפוי גוונים VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'אלגוריתם מיפוי גוונים';

  @override
  String get adminPlaybackTonemappingMode => 'מצב מיפוי גוונים';

  @override
  String get adminPlaybackTonemappingRange => 'טווח מיפוי גוונים';

  @override
  String get adminPlaybackTonemappingDesat => 'הפחתת רוויה במיפוי גוונים';

  @override
  String get adminPlaybackTonemappingPeak => 'שיא מיפוי גוונים';

  @override
  String get adminPlaybackTonemappingParam => 'פרמטר מיפוי גוונים';

  @override
  String get adminPlaybackVppTonemappingBrightness => 'בהירות מיפוי גוונים VPP';

  @override
  String get adminPlaybackVppTonemappingContrast => 'ניגודיות מיפוי גוונים VPP';

  @override
  String get adminPlaybackPresetsQuality => 'הגדרות מראש ואיכות';

  @override
  String get adminPlaybackEncoderPreset => 'הגדרה מראש של המקודד';

  @override
  String get adminPlaybackH264Crf => 'CRF לקידוד H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF לקידוד H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'שיטת ביטול שזירה';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'הכפל את קצב הפריימים בעת ביטול שזירה';

  @override
  String get adminPlaybackAudioSection => 'שמע';

  @override
  String get adminPlaybackEnableAudioVbr => 'הפעל קידוד שמע VBR';

  @override
  String get adminPlaybackDownmixBoost => 'הגברת דאונמיקס שמע';

  @override
  String get adminPlaybackDownmixAlgorithm => 'אלגוריתם דאונמיקס לסטריאו';

  @override
  String get adminPlaybackMaxMuxingQueue => 'גודל מרבי של תור ה-muxing';

  @override
  String get adminPlaybackAutoOption => 'אוטומטי';

  @override
  String get adminPlaybackEncoding => 'הַצפָּנָה';

  @override
  String get adminPlaybackEncodingThreads => 'שרשורי קידוד';

  @override
  String get adminPlaybackFallbackFont => 'אפשר גופן חלופי';

  @override
  String get adminPlaybackFallbackFontPath => 'נתיב גופן חלופי';

  @override
  String get adminPlaybackStreaming => 'נְהִירָה';

  @override
  String get adminResumeVideo => 'וִידֵאוֹ';

  @override
  String get adminResumeAudiobooks => 'ספרי שמע';

  @override
  String get adminResumeMinAudiobookPct =>
      'אחוז מינימלי של קורות חיים לספר אודיו';

  @override
  String get adminResumeMaxAudiobookPct =>
      'אחוז קורות חיים מקסימלי לספרי אודיו';

  @override
  String get adminStreamingBitrateLimit =>
      'מגבלת קצב סיביות של לקוח מרוחק (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'השאר ריק או 0 ללא הגבלה';

  @override
  String get adminTrickplayHwAccel => 'אפשר האצת חומרה';

  @override
  String get adminTrickplayHwEncoding => 'אפשר קידוד חומרה';

  @override
  String get adminTrickplayKeyFrameOnly => 'אפשר חילוץ של מסגרת מפתח בלבד';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'מהיר יותר אך דיוק נמוך יותר';

  @override
  String get adminTrickplayNonBlocking => 'ללא חסימה';

  @override
  String get adminTrickplayBlocking => 'חסימה';

  @override
  String get adminTrickplayPriorityHigh => 'גָבוֹהַ';

  @override
  String get adminTrickplayPriorityAboveNormal => 'מעל הרגיל';

  @override
  String get adminTrickplayPriorityNormal => 'נוֹרמָלִי';

  @override
  String get adminTrickplayPriorityBelowNormal => 'מתחת לנורמה';

  @override
  String get adminTrickplayPriorityIdle => 'לְהִתְבַּטֵל';

  @override
  String get adminTrickplayImageSettings => 'הגדרות תמונה';

  @override
  String get adminTrickplayInterval => 'מרווח (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'באיזו תדירות ללכוד פריימים';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'רוחב פיקסלים מופרדים בפסיקים (למשל 320)';

  @override
  String get adminTrickplayQuality => 'אֵיכוּת';

  @override
  String get adminTrickplayQScale => 'סולם איכות';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'ערכים נמוכים יותר = איכות טובה יותר, קבצים גדולים יותר';

  @override
  String get adminTrickplayJpegQuality => 'איכות JPEG';

  @override
  String get adminTrickplayProcessing => 'עיבוד';

  @override
  String get adminTasksEmpty => 'לא נמצאו משימות מתוזמנות';

  @override
  String get adminTasksNoFilterMatch => 'אין משימות שתואמות למסנן הנוכחי';

  @override
  String get adminTaskCancelling => 'מבטל...';

  @override
  String get adminTaskRunning => 'רִיצָה...';

  @override
  String get adminTaskNeverRun => 'לעולם אל תברח';

  @override
  String get adminTaskStop => 'עצור';

  @override
  String get adminRunningTasks => 'משימות פעילות';

  @override
  String get adminTaskRun => 'לָרוּץ';

  @override
  String get adminTaskDetailLastExecution => 'ביצוע אחרון';

  @override
  String get adminTaskDetailStarted => 'התחיל';

  @override
  String get adminTaskDetailEnded => 'הסתיים';

  @override
  String get adminTaskDetailDuration => 'מֶשֶׁך';

  @override
  String get adminTaskDetailErrorLabel => 'שְׁגִיאָה:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'מדי יום בשעה $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'כל $day בשעה $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'כל $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'בעת הפעלת האפליקציה';

  @override
  String get adminTaskTriggerTypeDaily => 'יוֹמִי';

  @override
  String get adminTaskTriggerTypeWeekly => 'שְׁבוּעִי';

  @override
  String get adminTaskTriggerTypeInterval => 'במרווח';

  @override
  String get adminTaskTriggerIntervalLabel => 'הַפסָקָה';

  @override
  String get adminTaskTriggerEveryHour => 'כל שעה';

  @override
  String get adminTaskTriggerEvery6Hours => 'כל 6 שעות';

  @override
  String get adminTaskTriggerEvery12Hours => 'כל 12 שעות';

  @override
  String get adminTaskTriggerEvery24Hours => 'כל 24 שעות';

  @override
  String get adminTaskTriggerEvery2Days => 'כל יומיים';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שעות',
      two: 'שעתיים',
      one: 'שעה אחת',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'זְמַן';

  @override
  String get adminTaskTriggerNoLimit => 'אין הגבלה';

  @override
  String get adminActivityJustNow => 'זֶה עַתָה';

  @override
  String get adminActivityLastHour => 'שעה אחרונה';

  @override
  String get adminActivityToday => 'הַיוֹם';

  @override
  String get adminActivityYesterday => 'אֶתמוֹל';

  @override
  String get adminActivityOlder => 'ישן יותר';

  @override
  String adminActivityDaysAgo(int days) {
    return 'לפני $days ימים';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'לפני $hours שע׳';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'לפני $minutes דק׳';
  }

  @override
  String get adminActivityNow => 'עַכשָׁיו';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes דק׳';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours שע׳';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days ימים';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'הגדר יצירת תמונות Trickplay לתמונות ממוזערות של תצוגה מקדימה בחיפוש.';

  @override
  String get adminNetworkingPublicHttpsPort => 'יציאת HTTPS ציבורית';

  @override
  String get adminNetworkingBaseUrl => 'כתובת האתר הבסיסית';

  @override
  String get adminNetworkingBaseUrlHint => 'למשל /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'יציאת HTTP ציבורית';

  @override
  String get adminNetworkingRequireHttps => 'דרוש HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'הפנה את כל הבקשות המרוחקות ל-HTTPS. אין לכך השפעה אם לשרת אין תעודה תקפה.';

  @override
  String get adminNetworkingCertPassword => 'סיסמת התעודה';

  @override
  String get adminNetworkingIpSettings => 'הגדרות IP';

  @override
  String get adminNetworkingEnableIpv4 => 'הפעל IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'הפעל IPv6';

  @override
  String get adminNetworkingAutoDiscovery => 'הפעל מיפוי יציאות אוטומטי';

  @override
  String get adminNetworkingLocalSubnets => 'רשתות LAN';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'רשימה של כתובות IP או תת-רשתות CIDR, מופרדות בפסיקים או בשורות, שייחשבו כחלק מהרשת המקומית.';

  @override
  String get adminNetworkingPublishedUris => 'כתובות URI מפורסמות של השרת';

  @override
  String get adminNetworkingPublishedUriHint =>
      'מפה תת-רשת או כתובת לכתובת URL מפורסמת, למשל all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'נתיב תעודה';

  @override
  String get adminNetworkingRemoteIpFilter => 'מסנן IP מרחוק';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'מסנן IP מרחוק';

  @override
  String get adminPlaybackVaapiDevice => 'מכשיר VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = אוטומטי';

  @override
  String get adminPlaybackTranscodeTempPath => 'המרת נתיב טמפ\'';

  @override
  String get adminPlaybackSegmentDeletion => 'אפשר מחיקת קטע';

  @override
  String get adminPlaybackSegmentKeep => 'שמירה על פלח (שניות)';

  @override
  String get adminPlaybackThrottleBuffering => 'חציצה של מצערת';

  @override
  String get adminPlaybackThrottleDelay => 'השהיית ויסות (שניות)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'אפשר חילוץ כתוביות בזמן אמת';

  @override
  String get adminResumeMinPct => 'אחוז מינימלי של קורות חיים';

  @override
  String get adminResumeMinPctSubtitle =>
      'יש להפעיל תוכן מעבר לאחוז הזה כדי לשמור את ההתקדמות';

  @override
  String get adminResumeMaxPct => 'אחוז קורות חיים מקסימלי';

  @override
  String get adminResumeMaxPctSubtitle => 'תוכן נחשב למשחק מלא לאחר אחוז זה';

  @override
  String get adminResumeMinDuration => 'משך קורות חיים מינימלי (שניות)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'פריטים קצרים מזה אינם ניתנים לחידוש';

  @override
  String get adminTrickplayScanBehavior => 'התנהגות סריקה';

  @override
  String get adminTrickplayProcessPriority => 'עדיפות תהליך';

  @override
  String get adminTrickplayTileWidth => 'רוחב אריחים';

  @override
  String get adminTrickplayTileHeight => 'גובה אריחים';

  @override
  String get adminTrickplayProcessThreads => 'עיבוד חוטים';

  @override
  String get adminTrickplayWidthResolutions => 'רזולוציות רוחב';

  @override
  String get adminMetadataDefault => 'בְּרִירַת מֶחדָל';

  @override
  String get adminMetadataContentTypeUpdated => 'סוג התוכן עודכן';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'עדכון סוג התוכן נכשל: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'סף תגובה איטית (ms)';

  @override
  String get adminGeneralEnableSlowResponse => 'הפעל אזהרות על תגובה איטית';

  @override
  String get adminGeneralQuickConnect => 'הפעל את Quick Connect';

  @override
  String get adminGeneralSectionServer => 'שרת';

  @override
  String get adminGeneralSectionMetadata => 'מטא נתונים';

  @override
  String get adminGeneralSectionPaths => 'נתיבים';

  @override
  String get adminGeneralSectionPerformance => 'ביצועים';

  @override
  String get adminGeneralCachePath => 'נתיב מטמון';

  @override
  String get adminGeneralMetadataPath => 'נתיב מטא נתונים';

  @override
  String get adminGeneralServerName => 'שם השרת';

  @override
  String get adminGeneralDisplayLanguage => 'שפת תצוגה מועדפת';

  @override
  String get adminSettingsLoadFailed => 'טעינת ההגדרות נכשלה';

  @override
  String get adminDiscover => 'לְגַלוֹת';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'עדכון המיפויים נכשל: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'מגבלת זמן: $duration';
  }

  @override
  String get folders => 'תיקיות';

  @override
  String get libraries => 'ספריות';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay מושבת';

  @override
  String get syncPlayDisabledMessage =>
      'אפשר את SyncPlay בהגדרות כדי להשתמש בהפעלה מסונכרנת.';

  @override
  String get syncPlayServerUnsupportedTitle => 'השרת אינו נתמך';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay דורש שרת Jellyfin. השרת הנוכחי אינו תומך בו.';

  @override
  String get syncPlayGroupFallbackName => 'קבוצת SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'קבוצת SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# משתתפים',
      two: '# משתתפים',
      one: '# משתתף',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'התעלם לחכות';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'אל תחזיק את הקבוצה למעלה בזמן שהמכשיר הזה מאחסן';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'המשך באופן מקומי מבלי לחכות לחברים איטיים';

  @override
  String get syncPlayRepeat => 'לַחֲזוֹר עַל';

  @override
  String get syncPlayRepeatOne => 'אֶחָד';

  @override
  String get syncPlayShuffleModeShuffled => 'ערבב';

  @override
  String get syncPlayShuffleModeSorted => 'מְמוּיָן';

  @override
  String get syncPlaySyncCurrentQueue => 'סנכרן את תור ההשמעה הנוכחי';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'החלף את התור הקבוצתי במה שמתנגן במקום';

  @override
  String get syncPlayLeaveGroup => 'עזוב את הקבוצה';

  @override
  String get syncPlayGroupQueue => 'תור לקבוצות';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'פריט $index';
  }

  @override
  String get syncPlayPlayNow => 'שחק עכשיו';

  @override
  String get syncPlayCreateNewGroup => 'צור קבוצה חדשה';

  @override
  String get syncPlayGroupName => 'שם הקבוצה';

  @override
  String get syncPlayDefaultGroupName => 'קבוצת SyncPlay שלי';

  @override
  String get syncPlayCreateGroup => 'צור קבוצה';

  @override
  String get syncPlayAvailableGroups => 'קבוצות זמינות';

  @override
  String get syncPlayNoGroupsAvailable => 'אין קבוצות זמינות';

  @override
  String get syncPlayJoinGroupQuestion => 'להצטרף לקבוצת SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'הצטרפות לקבוצת SyncPlay עשויה להחליף את תור ההשמעה הנוכחי שלך. לְהַמשִׁיך?';

  @override
  String get syncPlayJoin => 'לְהִצְטַרֵף';

  @override
  String get syncPlayStateIdle => 'לְהִתְבַּטֵל';

  @override
  String get syncPlayStateWaiting => 'הַמתָנָה';

  @override
  String get syncPlayStatePaused => 'מושהה';

  @override
  String get syncPlayStatePlaying => 'משחק';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName הצטרף לקבוצת SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName עזב את קבוצת SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'גישת SyncPlay נדחתה';

  @override
  String get syncPlayAccessDeniedMessage =>
      'אין לך גישה לפריט אחד או יותר בקבוצת SyncPlay זו. בקש מבעל הקבוצה לאמת את הרשאות הספרייה או לבחור תור אחר.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'מסנכרן את ההפעלה עם $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'חיפוש קולי אינו זמין.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'הסרטון הזה לא התחיל';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'סרטון ה-Dolby Vision הזה לא התחיל במכשיר הזה. לנסות שוב עם גרסה שהוכנה למכשיר הזה?';

  @override
  String get retryWithTranscode => 'הפעל גרסה תואמת';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision לא נתמך';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'המכשיר הזה לא יכול להציג Dolby Vision ישירות. הפעל אותו ב-HDR10 במקום זאת, או הפעל גרסה שהוכנה למכשיר הזה.';

  @override
  String get rememberMyChoice => 'זכור את הבחירה שלי';

  @override
  String get playHdr10Fallback => 'הפעל HDR10 חזרה';

  @override
  String get requestTranscode => 'הפעל גרסה תואמת';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# שורות התגלו',
      two: '# שורות התגלו',
      one: '# שורה התגלתה',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'ראה הכל';

  @override
  String get noItems => 'אין פריטים';

  @override
  String get switchUser => 'החלף משתמש';

  @override
  String get remoteControl => 'שְׁלַט רָחוֹק';

  @override
  String get mediaBarLoading => 'טוען סרגל מדיה...';

  @override
  String get mediaBarError => 'טעינת סרגל המדיה נכשלה';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'מחובר לאינטרנט, אך השרת הנוכחי אינו זמין.';

  @override
  String get offlineNoInternet => 'אתה במצב לא מקוון. רק תוכן שהורד זמין.';

  @override
  String get offlineFileNotAvailable => 'הקובץ אינו זמין';

  @override
  String get offlineSwitchServer => 'החלף שרת';

  @override
  String get offlineSavedMedia => 'מדיה שמורה';

  @override
  String get offlineBannerTitle => 'אתה במצב לא מקוון';

  @override
  String get offlineBannerSubtitle => 'מוצגות ההורדות שלך';

  @override
  String get offlineBannerAction => 'הורדות';

  @override
  String get serverUnreachableBannerTitle => 'לא ניתן להגיע לשרת שלך';

  @override
  String get serverUnreachableBannerSubtitle => 'מפעיל מההורדות עד שיחזור';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'השמעה מרחוק';

  @override
  String castControlFailed(String error) {
    return 'בקרת Cast נכשלה: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'בקרות $kind';
  }

  @override
  String get castDeviceVolume => 'עוצמת הקול של המכשיר';

  @override
  String get castVolumeUnavailable => 'לא זמין';

  @override
  String castStopKind(String kind) {
    return 'עצור $kind';
  }

  @override
  String get audioLabel => 'שֶׁמַע';

  @override
  String get subtitlesLabel => 'כתוביות';

  @override
  String get pinConfirmTitle => 'אשר את ה-PIN';

  @override
  String get pinSetTitle => 'הגדר PIN';

  @override
  String get pinEnterTitle => 'הזן PIN';

  @override
  String get pinReenterToConfirm => 'הזן מחדש את ה-PIN שלך כדי לאשר';

  @override
  String pinEnterNDigit(int length) {
    return 'הזן PIN בן $length ספרות';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'הזן את ה-PIN בן $length הספרות שלך';
  }

  @override
  String get pinIncorrect => 'PIN שגוי';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'מספרי ה-PIN אינם תואמים';

  @override
  String get pinForgot => 'שכחת PIN?';

  @override
  String get pinClear => 'נקה';

  @override
  String get pinBackspace => 'מחיקה לאחור';

  @override
  String get quickConnectAuthorized => 'בקשת Quick Connect אושרה.';

  @override
  String get quickConnectInvalidOrExpired =>
      'קוד Quick Connect אינו חוקי או שפג תוקפו.';

  @override
  String get quickConnectNotSupported => 'Quick Connect אינו נתמך בשרת זה.';

  @override
  String get quickConnectAuthorizeFailed => 'אישור קוד Quick Connect נכשל.';

  @override
  String get quickConnectDisabled => 'Quick Connect מושבת בשרת זה.';

  @override
  String get quickConnectForbidden =>
      'החשבון שלך אינו יכול לאשר בקשת Quick Connect זו.';

  @override
  String get quickConnectNotFound => 'קוד Quick Connect לא נמצא. נסה קוד חדש.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect נכשל: $message';
  }

  @override
  String get quickConnectEnterCode => 'הזן קוד';

  @override
  String get quickConnectAuthorize => 'לְאַשֵׁר';

  @override
  String remoteCommandFailed(String error) {
    return 'הפקודה נכשלה: $error';
  }

  @override
  String get remoteControlTitle => 'שְׁלַט רָחוֹק';

  @override
  String get remoteFailedToLoadSessions => 'טעינת ההפעלות נכשלה';

  @override
  String get remoteNoSessions => 'אין הפעלות ניתנות לשליטה';

  @override
  String get remoteStartPlayback => 'התחל הפעלה במכשיר אחר';

  @override
  String get unknownUser => 'לֹא יְדוּעַ';

  @override
  String get unknownItem => 'לֹא יְדוּעַ';

  @override
  String get remoteNothingPlaying => 'שום דבר לא מתנגן בסשן הזה';

  @override
  String get castingStarted => 'ההעברה החלה במכשיר שנבחר';

  @override
  String castingFailed(String error) {
    return 'התחלת ה-Cast נכשלה: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices => 'אין התקני השמעה מרחוק זמינים.';

  @override
  String get noRemoteDevicesIos =>
      'אין התקני השמעה מרחוק זמינים.\n\nב-iOS, יעדי AirPlay עשויים להיות לא זמינים בסימולטור.';

  @override
  String get trackActionPlayNext => 'שחק הבא';

  @override
  String get trackActionAddToQueue => 'הוסף לתור';

  @override
  String get trackActionAddToPlaylist => 'הוסף לפלייליסט';

  @override
  String get trackActionCancelDownload => 'בטל הורדה';

  @override
  String get trackActionDeleteFromPlaylist => 'מחק מרשימת ההשמעה';

  @override
  String get trackActionMoveUp => 'לזוז למעלה';

  @override
  String get trackActionMoveDown => 'לזוז למטה';

  @override
  String get trackActionRemoveFromFavorites => 'הסר מהמועדפים';

  @override
  String get trackActionAddToFavorites => 'הוסף למועדפים';

  @override
  String get trackActionGoToAlbum => 'עבור לאלבום';

  @override
  String get trackActionGoToArtist => 'עבור אל אמן';

  @override
  String trackActionDownloading(String name) {
    return 'מוריד את $name...';
  }

  @override
  String get trackActionDeletedFile => 'נמחק קובץ שהורד';

  @override
  String get trackActionDeleteFileFailed => 'לא ניתן למחוק את הקובץ שהורד';

  @override
  String get shuffleBy => 'ערבב לפי';

  @override
  String get shuffleSelectLibrary => 'בחר ספרייה';

  @override
  String get shuffleSelectGenre => 'בחר ז\'אנר';

  @override
  String get shuffleLibrary => 'ספרייה';

  @override
  String get shuffleGenre => 'ז\'ָאנר';

  @override
  String get shuffleNoLibraries => 'אין ספריות תואמות זמינות.';

  @override
  String get shuffleNoGenres => 'לא נמצאו ז\'אנרים עבור מצב ערבוב זה.';

  @override
  String get posterDisplayTitle => 'לְהַצִיג';

  @override
  String get posterImageType => 'סוג תמונה';

  @override
  String get imageTypePoster => 'פּוֹסטֵר';

  @override
  String get imageTypeThumbnail => 'תמונה ממוזערת';

  @override
  String get imageTypeBanner => 'דֶגֶל';

  @override
  String get playlistAddFailed => 'ההוספה לפלייליסט נכשלה';

  @override
  String get playlistCreateFailed => 'יצירת רשימת השמעה נכשלה';

  @override
  String get playlistNew => 'רשימת השמעה חדשה';

  @override
  String get playlistCreate => 'לִיצוֹר';

  @override
  String get playlistCreateNew => 'צור רשימת השמעה חדשה';

  @override
  String get playlistNoneFound => 'לא נמצאו רשימות השמעה';

  @override
  String get addToPlaylist => 'הוסף לפלייליסט';

  @override
  String get lyricsNotAvailable => 'אין מילים זמינות';

  @override
  String get upNext => 'למעלה הבא';

  @override
  String get playNext => 'שחק הבא';

  @override
  String get stillWatchingContent => 'ההשמעה הושהתה. אתה עדיין צופה?';

  @override
  String get stillWatchingStop => 'עצור';

  @override
  String get stillWatchingContinue => 'לְהַמשִׁיך';

  @override
  String skipSegment(String segment) {
    return 'דלג על $segment';
  }

  @override
  String get liveTv => 'טלוויזיה בשידור חי';

  @override
  String get continueWatchingAndNextUp => 'המשך בצפייה ובהמשך';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'מוריד $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'מוריד את $fileName';
  }

  @override
  String get nextEpisode => 'הפרק הבא';

  @override
  String get moreFromThisSeason => 'עוד מהעונה הזו';

  @override
  String get playerTooltipPlaybackSpeed => 'מהירות השמעה';

  @override
  String get playerTooltipCastControls => 'בקרות שחקנים';

  @override
  String get playerTooltipPlaybackQuality => 'קצב סיביות';

  @override
  String get playerTooltipEnterFullscreen => 'היכנס למסך מלא';

  @override
  String get playerTooltipExitFullscreen => 'צא ממסך מלא';

  @override
  String get playerTooltipFloatOnTop => 'צף למעלה';

  @override
  String get playerTooltipExitFloatOnTop => 'השבת את הציפה למעלה';

  @override
  String get playerTooltipLockLandscape => 'מנעול נוף';

  @override
  String get playerTooltipUnlockOrientation => 'אפשר סיבוב';

  @override
  String get playerTooltipPrevious => 'הקודם';

  @override
  String get playerTooltipSeekBack => 'חפש בחזרה';

  @override
  String get playerTooltipSeekForward => 'חפש קדימה';

  @override
  String get contextMenuMarkWatched => 'סמן כנצפית';

  @override
  String get contextMenuMarkUnwatched => 'סמן כלא נצפה';

  @override
  String get contextMenuAddToFavorites => 'הוסף למועדפים';

  @override
  String get contextMenuRemoveFromFavorites => 'הסר מהמועדפים';

  @override
  String get contextMenuGoToSeries => 'לך לסדרה';

  @override
  String get contextMenuHideFromContinueWatching => 'הסתר מ\"המשך לצפות\"';

  @override
  String get contextMenuHideFromNextUp => 'הסתר מ\"הבא בתור\"';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'הוסף לאוסף';

  @override
  String get settingsAdministrationSubtitle => 'גש ללוח ניהול השרת';

  @override
  String get settingsAccountSecurity => 'חשבון ואבטחה';

  @override
  String get settingsAccountSecuritySubtitle => 'אימות, קוד PIN ובקרת הורים';

  @override
  String get settingsPersonalization => 'התאמה אישית';

  @override
  String get settingsPersonalizationSubtitle =>
      'ערכת נושא, ניווט, שורות בית ונראות ספרייה';

  @override
  String get settingsDynamicContent => 'תוכן דינמי';

  @override
  String get settingsDynamicContentSubtitle => 'סרגל מדיה ושכבות-על חזותיות';

  @override
  String get settingsPlaybackSyncplay => 'השמעה ו-SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'הגדרות אודיו/וידאו, כתוביות, הורדות ופקדי SyncPlay';

  @override
  String get settingsIntegrationsSubtitle =>
      'סנכרון הגדרות, \"לְגַלוֹת\", דירוגים ועוד';

  @override
  String get settingsAboutSubtitle => 'גרסת האפליקציה, מידע משפטי וקרדיטים';

  @override
  String get settingsAuthenticationSection => 'אימות';

  @override
  String get settingsSortServersBy => 'מיין שרתים לפי';

  @override
  String get settingsLastUsed => 'בשימוש אחרון';

  @override
  String get settingsAlphabetical => 'אָלֶף בֵּיתִי';

  @override
  String get settingsConnectionSection => 'חיבור';

  @override
  String get settingsAllowSelfSignedCerts => 'אפשר תעודות בחתימה עצמית';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'תן אמון בשרתים המשתמשים בתעודות TLS בחתימה עצמית או מרשות אישורים פרטית. הפעל רק עבור שרתים שבשליטתך. פעולה זו משביתה את אימות התעודות בכל החיבורים.';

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
  String get settingsPrivacyAndSafetySection => 'פרטיות ובטיחות';

  @override
  String get settingsBlockedRatings => 'דירוגים חסומים';

  @override
  String get settingsGeneralStyle => 'סגנון כללי';

  @override
  String get settingsGeneralStyleSubtitle =>
      'הדגשות נושא, תפאורות, מחוונים שנצפו ומוזיקת ​​נושא';

  @override
  String get settingsDetailsScreen => 'מסך פרטים';

  @override
  String get settingsDetailsScreenSubtitle =>
      'סגנון, טשטוש רקע והתנהגות לשוניות';

  @override
  String get settingsHomePage => 'עמוד הבית';

  @override
  String get settingsHomePageSubtitle =>
      'קטעים, סוגי תמונות, שכבות-על ותצוגות מקדימות של מדיה';

  @override
  String get settingsLibrariesSubtitle =>
      'נראות ספרייה, תצוגת תיקיות והתנהגות מרובת שרתים';

  @override
  String get settingsTwentyFourHourClock => 'שעון 24 שעות';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'השתמש בעיצוב זמן של 24 שעות בכל מקום שבו השעון מוצג';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'הצג את לחצן ערבוב בסרגל הניווט';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'הצג את לחצן הז\'אנרים בסרגל הניווט';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'הצג את לחצן המועדפים בסרגל הניווט';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'הצג את לחצן הספריות בסרגל הניווט';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'הצג את כפתור \"לְגַלוֹת\" בסרגל הניווט';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'הצג תמיד תוויות טקסט בסרגל הניווט העליון';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'החלף את נראות דף הבית לכל ספריה. הפעל מחדש את Moon TV כדי שהשינויים ייכנסו לתוקף.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'סרגל מדיה ותצוגות מקדימות מקומיות';

  @override
  String get settingsVisualOverlays => 'שכבות חזותיות';

  @override
  String get settingsSeasonalSurprise => 'הפתעה עונתית';

  @override
  String get settingsMetadataAndRatings => 'מטא נתונים ודירוגים';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase מפעיל שילובים בצד השרת, כולל מקורות דירוג נוספים, בקשות \"לְגַלוֹת\" והעדפות מסונכרנות.';

  @override
  String get settingsOfflineDownloads => 'הורדות לא מקוונות';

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
  String get settingsHigh => 'גָבוֹהַ';

  @override
  String get settingsLow => 'נָמוּך';

  @override
  String get settingsCustomPath => 'נתיב מותאם אישית';

  @override
  String get settingsEnterDownloadFolderPath => 'הזן נתיב תיקיית הורדה';

  @override
  String get settingsConcurrentDownloads => 'הורדות במקביל';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'מספר פריטים מקסימלי להורדה בבת אחת.';

  @override
  String get settingsAppInfo => 'מידע על אפליקציה';

  @override
  String get settingsJoinDiscord => 'הצטרף ל-Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'צ\'אט עם הקהילה';

  @override
  String get settingsJoinTheDiscord => 'הצטרף ל-Discord';

  @override
  String get settingsSupportMoonfin => 'תמכו ב- Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle => 'תרום כוס קפה למפתח';

  @override
  String get settingsLegal => 'מִשׁפָּטִי';

  @override
  String get settingsLicenses => 'רישיונות';

  @override
  String get settingsOpenSourceLicenseNotices => 'הודעות רישיון קוד פתוח';

  @override
  String get settingsPrivacyPolicy => 'מדיניות פרטיות';

  @override
  String get settingsPrivacyPolicySubtitle => 'כיצד Moon TV מטפל בנתונים שלך';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'בדוק אם קיימים עדכונים';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'בדוק את המהדורה האחרונה של Moon TV';

  @override
  String get settingsPoweredByFlutter => 'מופעל על ידי Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# הודעות רישיון',
      two: '# הודעות רישיון',
      one: '# הודעת רישיון',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter => 'ערבב מסנן סוג תוכן';

  @override
  String get settingsVideoPlaybackPreferences => 'העדפות הפעלת וידאו';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'מנוע ליבה והגדרות איכות סטרימינג';

  @override
  String get settingsAudioPreferences => 'העדפות אודיו';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'אפשרויות רצועות אודיו, עיבוד ומעבר';

  @override
  String get settingsAutomationAndQueue => 'אוטומציה ותור';

  @override
  String get settingsAutomationAndQueueSubtitle => 'השמעה ורצף אוטומטיים';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'איכות הורדה, מגבלות אחסון וגודל תור';

  @override
  String get settingsSyncplaySubtitle => 'היגיון סנכרון למפגשים קבוצתיים';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'תכונות נגן מיוחדות. השתמש בזהירות, מכיוון שחלק מהאפשרויות עלולות לגרום לבעיות השמעה';

  @override
  String get settingsSkipIntrosAndOutros => 'לדלג על Intros ו-Outros?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'ספירה לאחור של מקטע מדיה';

  @override
  String get settingsProgressBar => 'סרגל התקדמות';

  @override
  String get settingsTimer => 'טיימר';

  @override
  String get settingsBoth => 'שְׁנֵיהֶם';

  @override
  String get settingsNone => 'ללא';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'משתמש מהיר';

  @override
  String get settingsSkip => 'לְדַלֵג';

  @override
  String get settingsDoNothing => 'אל תעשה כלום';

  @override
  String get settingsMaxBitrateDescription =>
      'הגבל את קצב הסיביות של הסטרימינג. כל מה שמעליו יומר כדי להתאים.';

  @override
  String get settingsMaxResolutionDescription =>
      'הגבל את הרזולוציה המרבית שהנגן יבקש. כל מה שחד יותר יומר לרזולוציה הזו.';

  @override
  String get settingsPlayerZoomDescription =>
      'כיצד יש להתאים את הווידאו כך שיתאים למסך.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'מנוע השמעה (אנדרואיד TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'בחר את מנוע ההשמעה המוגדר כברירת מחדל במכשירי Android TV. השינויים חלים על הפעלת ההשמעה הבאה.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (מומלץ)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (מורשת)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision סתירה';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'התנהגות עבור כותרי Dolby Vision במכשירים ללא פענוח Dolby Vision.';

  @override
  String get settingsAskEachTime => 'תשאל כל פעם';

  @override
  String get settingsPreferHdr10Fallback => 'העדיפו HDR10 fallback';

  @override
  String get settingsPreferServerTranscode => 'העדף גרסה תואמת';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 הפעלה ישירה';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'קובע אם זרמים בשכבת שיפור בפרופיל Dolby Vision 7 צריכים לכוון הפעלה.';

  @override
  String get settingsAutoAftkrtEnabled => 'אוטומטי (AFTKRT מופעל)';

  @override
  String get settingsEnabledOnThisDevice => 'מופעל במכשיר זה';

  @override
  String get settingsDisabledPreferTranscode => 'מושבת (עדיף להמריא)';

  @override
  String get settingsResumeRewindDescription =>
      'בעת חידוש השמעה (מתוך המשך צפייה או מדף פריט מדיה), כמה שניות יש להחזיר לאחור?';

  @override
  String get settingsUnpauseRewindDescription =>
      'בעת חידוש השמעה לאחר לחיצה על כפתור ההשהיה, כמה שניות יש להחזיר לאחור?';

  @override
  String get settingsSkipBackLengthDescription =>
      'כמה שניות לקפוץ אחורה לאחר לחיצה על כפתור ההרצה לאחור.';

  @override
  String get settingsOneSecond => 'שנייה אחת';

  @override
  String get settingsThreeSeconds => '3 שניות';

  @override
  String get settingsFortyFiveSeconds => '45 שניות';

  @override
  String get settingsSixtySeconds => '60 שניות';

  @override
  String get settingsSkipForwardLengthDescription =>
      'כמה שניות לקפוץ קדימה לאחר לחיצה על כפתור ההרצה קדימה.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 למפענח חיצוני';

  @override
  String get settingsCinemaMode => 'מצב קולנוע';

  @override
  String get settingsCinemaModeSubtitle =>
      'שחק טריילרים/פררוולים לפני תכונה ראשית';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'מורחב מציג כרטיס מלא עם גרפיקה ותיאור של פרק. Minimal מציג שכבת-על קומפקטית של ספירה לאחור. מושבת מסתיר את ההנחיה לחלוטין.';

  @override
  String get settingsShort => 'קָצָר';

  @override
  String get settingsLong => 'אָרוֹך';

  @override
  String get settingsVeryLong => 'ארוך מאוד';

  @override
  String get settingsVideoStartDelay => 'עיכוב תחילת וידאו';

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
  String get settingsLiveTvDirect => 'ישיר בטלוויזיה בשידור חי';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'אפשר הפעלה ישירה עבור טלוויזיה בשידור חי';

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
  String get settingsOpenGroups => 'פתח קבוצות';

  @override
  String get settingsOpenGroupsSubtitle => 'צור, הצטרף או נהל קבוצות SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay מופעל';

  @override
  String get settingsSyncplayEnabledSubtitle => 'אפשר תכונות של צפייה קבוצתית';

  @override
  String get settingsSyncplayButton => 'לחצן SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'הצג את לחצן SyncPlay בסרגל הניווט';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'תיקון מתקדם';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'אפשר לוגיקת סנכרון עדינה';

  @override
  String get settingsSyncplaySyncCorrection => 'תיקון סנכרון';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'התאם אוטומטית את ההשמעה כדי להישאר מסונכרן';

  @override
  String get settingsSyncplaySpeedToSync => 'מהירות לסנכרון';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'השתמש בכוונון מהירות ההשמעה כדי לסנכרן';

  @override
  String get settingsSyncplaySkipToSync => 'דלג לסנכרון';

  @override
  String get settingsSyncplaySkipToSyncSubtitle => 'השתמש בחיפוש כדי לסנכרן';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'השהיית מהירות מינימלית';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'השהיית מהירות מרבית';

  @override
  String get settingsSyncplaySpeedDuration => 'מהירות משך';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'השהיית דילוג מינימלית';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay קיזוז נוסף';

  @override
  String get onNow => 'פועל עכשיו';

  @override
  String get collections => 'אוספים';

  @override
  String get lastPlayed => 'שיחק לאחרונה';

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
    return '$libraryName שיצאו לאחרונה';
  }

  @override
  String get autoplayNextEpisode => 'הפעלה אוטומטית של הפרק הבא';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'הפעל אוטומטית את הפרק הבא כשהוא זמין.';

  @override
  String get skipSilenceTitle => 'דלג על שקט';

  @override
  String get skipSilenceSubtitle =>
      'דלג אוטומטית על מקטעי שמע שקטים כשהזרם תומך בכך.';

  @override
  String get allowExternalAudioEffectsTitle => 'אפשר אפקטי שמע חיצוניים';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'אפשר לאפליקציות אקולייזר ואפקטים (למשל Wavelet) להתחבר להפעלות Media3.';

  @override
  String get disableTunnelingTitle => 'השבת מנהור';

  @override
  String get disableTunnelingSubtitle =>
      'אלץ הפעלה ללא מנהור. שימושי במכשירים שבהם המנהור גורם לקטיעות בשמע/וידאו.';

  @override
  String get enableTunnelingTitle => 'הפעל מנהור';

  @override
  String get enableTunnelingSubtitle =>
      'מתקדם. מנתב שמע ווידאו דרך נתיב חומרה משולב. כבוי כברירת מחדל מכיוון שהוא גורם לנפילות שמע/וידאו בחלק מהמכשירים.';

  @override
  String get mapDolbyVisionP7Title => 'מפה את Dolby Vision פרופיל 7 ל-HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'הפעל זרמי Dolby Vision פרופיל 7 כ-HEVC תואם HDR10 במכשירים ללא תמיכה ב-Dolby Vision.';

  @override
  String get subtitlesUseEmbeddedStyles => 'השתמש בסגנונות כתוביות מוטמעים';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'החל צבעים, גופנים ומיקום המוטמעים ברצועת הכתוביות. השבת כדי להשתמש במקום זאת בהעדפות סגנון הכתוביות שלך.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'השתמש בגדלי גופן מוטמעים של הכתוביות';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'החל רמזי גודל גופן המוטמעים ברצועת הכתוביות. השבת כדי להשתמש בגודל הכתוביות מהעדפות הסגנון שלך.';

  @override
  String get showMediaDetailsOnLibraryPage => 'הצג פרטי מדיה';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'הצג את פרטי הפריט הנבחר בראש דפי הספרייה.';

  @override
  String get hideBackdropsInLibraries => 'להסתיר תמונות רקע בעת גלישה?';

  @override
  String get useDetailedSubHeadings => 'השתמש בכותרות משנה מפורטות';

  @override
  String get useDetailedSubHeadingsDescription =>
      'הצג שורת משנה מפורטת או מינימלית בדפי הספרייה.';

  @override
  String get savedThemesDeleteDialogTitle => 'למחוק את ערכת הנושא השמורה?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'להסיר את \"$themeName\" ממטמון המכשיר הזה?';
  }

  @override
  String get themeStore => 'חנות ערכות הנושא';

  @override
  String get themeStoreSubtitle => 'עיין ושמור ערכות נושא של הקהילה';

  @override
  String get themeStoreDescription =>
      'שמור ערכת נושא כדי להשתמש בה כמו בערכות השמורות האחרות שלך.';

  @override
  String get themeStoreEmpty => 'אין ערכות נושא זמינות כרגע.';

  @override
  String get themeStoreLoadFailed =>
      'לא ניתן היה לטעון את חנות ערכות הנושא. בדוק את החיבור ונסה שוב.';

  @override
  String get themeStoreSave => 'שמור';

  @override
  String get themeStoreSaveAndApply => 'שמור והחל';

  @override
  String get themeStoreSaved => 'נשמר';

  @override
  String get themeStoreInvalidMessage => 'לא ניתן היה לטעון את ערכת הנושא הזו.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" נשמרה.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" נמחקה מהמכשיר הזה.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'לא ניתן היה למחוק את \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'ערכות נושא שמורות';

  @override
  String get savedThemesDescription =>
      'אלו ערכות נושא שהורדו מהשרת הנוכחי. מחיקה מסירה רק את העותק המקומי הזה.';

  @override
  String get savedThemesEmpty => 'לא נמצאו ערכות נושא שמורות עבור שרת זה.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • פעילה כעת';
  }

  @override
  String get savedThemesDeleteTooltip => 'מחק ערכת נושא שמורה';

  @override
  String get savedThemesManageSubtitle =>
      'נהל את ערכות הנושא שהורדו למכשיר הזה';

  @override
  String get themeEditor => 'עורך ערכות הנושא';

  @override
  String get themeEditorSubtitle => 'פתח את עורך ערכות הנושא של Moonfin בדפדפן';

  @override
  String get homeScreen => 'מסך הבית';

  @override
  String get bottomBar => 'הסרגל התחתון';

  @override
  String get homeRowsStyleClassic => 'קלאסי';

  @override
  String get homeRowsStyleModern => 'מודרני';

  @override
  String get homeRowsSection => 'שורות הבית';

  @override
  String get homeRowDisplay => 'תצוגת שורות הבית';

  @override
  String get homeRowSections => 'מקטעי שורות הבית';

  @override
  String get homeRowToggles => 'מתגי שורות הבית';

  @override
  String get homeRowTogglesSubtitle =>
      'הפעל או השבת קטגוריות של שורות בית מבוססות ספרייה';

  @override
  String get homeRowTogglesDescription =>
      'הפעל את המתגים הבאים כדי להציג את השורות במקטעי הבית.';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'קלאסי שומר על סוג תמונה ושכבת מידע לכל שורה. מודרני משתמש בשורות מפוסטר לתמונת רקע.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'הצג שורות מועדפים';

  @override
  String get displayFavoritesRowsSubtitle =>
      'הצג סרטים מועדפים, סדרות ושורות מועדפים אחרות במקטעי הבית.';

  @override
  String get favoritesRowSorting => 'מיון שורות המועדפים';

  @override
  String get favoritesRowSortingDescription =>
      'מיין את שורות המועדפים לפי תאריך הוספה, תאריך יציאה, סדר אלפביתי ועוד.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'הצג שורות אוספים';

  @override
  String get displayCollectionsRowsSubtitle => 'הצג שורות אוספים במקטעי הבית.';

  @override
  String get collectionsRowSorting => 'מיון שורות האוספים';

  @override
  String get collectionsRowSortingDescription =>
      'מיין את שורות האוספים לפי תאריך הוספה, תאריך יציאה, סדר אלפביתי ועוד.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'הצג שורות ז\'אנרים';

  @override
  String get displayGenresRowsSubtitle => 'הצג שורות ז\'אנרים במקטעי הבית.';

  @override
  String get genresRowSorting => 'מיון שורות הז\'אנרים';

  @override
  String get genresRowSortingDescription =>
      'מיין את שורות הז\'אנרים לפי תאריך הוספה, תאריך יציאה, סדר אלפביתי ועוד.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'פריטים בשורות הז\'אנרים';

  @override
  String get genresRowItemsDescription =>
      'הצג סרטים, סדרות או שניהם בשורות הז\'אנרים.';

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
  String get displayPlaylistsRows => 'הצג שורות רשימות השמעה';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'הצג שורות רשימות השמעה במקטעי הבית.';

  @override
  String get playlistsRowSorting => 'מיון שורות רשימות ההשמעה';

  @override
  String get playlistsRowSortingDescription =>
      'מיין את שורות רשימות ההשמעה לפי תאריך הוספה, תאריך יציאה, סדר אלפביתי ועוד.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'הצג שורות שמע';

  @override
  String get displayAudioRowsSubtitle => 'הצג שורות שמע במקטעי הבית.';

  @override
  String get audioRowsSorting => 'מיון שורות השמע';

  @override
  String get audioRowsSortingDescription =>
      'מיין את שורות השמע לפי תאריך הוספה, תאריך יציאה, סדר אלפביתי ועוד.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'רשימות השמעה של שמע';

  @override
  String get appearance => 'מראה';

  @override
  String get layout => 'פריסה';

  @override
  String get theme => 'ערכת נושא';

  @override
  String get keyboard => 'מקלדת';

  @override
  String get navButtons => 'כפתורים';

  @override
  String get rendering => 'רינדור';

  @override
  String get mpvConfiguration => 'תצורת MPV';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'אפליקציית נגן חיצוני';

  @override
  String get externalPlayerAppDescription =>
      'הגדר נגן חיצוני כדי לאפשר הפעלה בלחיצה ארוכה';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'הצג בורר אפליקציות בתחילת ההפעלה.';

  @override
  String get loadingInstalledPlayers => 'טוען נגנים מותקנים...';

  @override
  String get connection => 'חיבור';

  @override
  String get audioTranscodeTarget => 'יעד המרת קידוד שמע';

  @override
  String get passthrough => 'העברה ישירה';

  @override
  String get supportedOnThisDevice => 'נתמך במכשיר זה';

  @override
  String get notSupportedOnThisDevice => 'לא נתמך במכשיר זה';

  @override
  String get mediaPlayerBehavior => 'התנהגות נגן המדיה';

  @override
  String get playbackEnhancements => 'שיפורי הפעלה';

  @override
  String get alwaysOn => 'תמיד פעיל.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'החלפת דילוג על הסיום בתצוגת הבא בתור';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'הצג את שכבת הבא בתור במקום את כפתור דילוג על הסיום.';

  @override
  String get playerRouting => 'ניתוב הנגן';

  @override
  String get preferSoftwareDecoders => 'העדף מפענחי תוכנה';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'השתמש ב-FFmpeg (שמע) וב-libgav1 (AV1) לפני מפענחי חומרה. השבת אם העברת השמע הישירה ב-HDMI מפסיקה לעבוד.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'פתח הפעלת וידאו באפליקציה החיצונית שבחרת ב-Android TV.';

  @override
  String get automaticQueuing => 'הוספה אוטומטית לתור';

  @override
  String get preferSdhSubtitles => 'העדף כתוביות SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'תעדף רצועות כתוביות SDH/CC בבחירה אוטומטית.';

  @override
  String get webDiagnostics => 'אבחון ווב';

  @override
  String get webDiagnosticsTitle => 'אבחון ווב של Moon TV';

  @override
  String get webDiagnosticsIntro =>
      'השתמש בעמוד זה כדי לאבחן בעיות קישוריות בדפדפן (CORS, תוכן מעורב והגדרות איתור).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure => 'זוהה כשל תוכן מעורב';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'זוהה כשל CORS/Preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV זיהה עמוד HTTPS שמנסה לפנות לכתובת שרת HTTP. דפדפנים חוסמים בקשה זו עוד לפני שהיא מגיעה לשרת שלך.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV זיהה כשל בקשה ברמת הדפדפן, שנגרם בדרך כלל מכותרות CORS או preflight חסרות בשרת המדיה.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'כתובת יעד: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'פירוט: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'הקשר זמן הריצה הנוכחי';

  @override
  String get webDiagnosticsOrigin => 'מקור';

  @override
  String get webDiagnosticsScheme => 'סכמה';

  @override
  String get webDiagnosticsPluginMode => 'מצב תוסף';

  @override
  String get webDiagnosticsWebRtcScan => 'סריקת WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'כתובת שרת כפויה';

  @override
  String get webDiagnosticsDefaultServerUrl => 'כתובת שרת ברירת מחדל';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'כתובת פרוקסי לאיתור';

  @override
  String get notConfigured => 'לא מוגדר';

  @override
  String get webDiagnosticsMixedContent => 'תוכן מעורב';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'עמוד זה נטען דרך HTTPS, אך אחת או יותר מהכתובות המוגדרות הן HTTP. דפדפנים חוסמים פנייה של עמודי HTTPS לממשקי API מסוג HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'פתרון: הגש את שרת המדיה או את נקודת הקצה של הפרוקסי דרך HTTPS, או טען את Moon TV דרך HTTP ברשתות מקומיות מהימנות בלבד.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'לא זוהתה תצורת תוכן מעורב מובהקת מהגדרות זמן הריצה הנוכחיות.';

  @override
  String get webDiagnosticsCorsChecklist => 'רשימת בדיקה ל-CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• אפשר את מקור הדפדפן ב-Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• כלול את Authorization, X-Emby-Authorization ו-X-Emby-Token ב-Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• חשוף את Content-Range ואת Accept-Ranges עבור הזרמה ודילוג בזמן.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• החזר 204 לבקשות preflight מסוג OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'דוגמה לקטע כותרות (בסגנון nginx)';

  @override
  String get note => 'הערה';

  @override
  String get webDiagnosticsNonWebNote =>
      'מסלול אבחון זה מיועד לגרסאות ווב. אם אתה רואה אותו בפלטפורמה אחרת, ייתכן שהבדיקות אינן רלוונטיות.';

  @override
  String get backToServerSelect => 'חזרה לבחירת שרת';

  @override
  String get signOutAllUsers => 'נתק את כל המשתמשים';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'ההרשאה למיקרופון נדחתה לצמיתות. הפעל אותה בהגדרות המערכת.';

  @override
  String get voiceSearchPermissionRequired =>
      'נדרשת הרשאה למיקרופון לחיפוש קולי.';

  @override
  String get voiceSearchNoMatch => 'לא הצלחנו לקלוט. נסה שוב.';

  @override
  String get voiceSearchNoSpeechDetected => 'לא זוהה דיבור.';

  @override
  String get voiceSearchMicrophoneError => 'שגיאת מיקרופון.';

  @override
  String get voiceSearchNeedsInternet => 'חיפוש קולי דורש חיבור לאינטרנט.';

  @override
  String get voiceSearchServiceBusy => 'שירות הקול עסוק. נסה שוב.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'ההרשאה למיקרופון נדחתה לצמיתות.';

  @override
  String get microphonePermissionDenied => 'ההרשאה למיקרופון נדחתה.';

  @override
  String get speechRecognitionUnavailable => 'זיהוי דיבור אינו זמין במכשיר זה.';

  @override
  String get openIosRoutePicker => 'פתח את בורר המסלולים של iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'בורר המסלולים של AirPlay אינו זמין במכשיר זה.';

  @override
  String get videos => 'סרטונים';

  @override
  String get trailers => 'טריילרים';

  @override
  String get programs => 'תוכניות';

  @override
  String get songs => 'שירים';

  @override
  String get photoAlbums => 'אלבומי תמונות';

  @override
  String get photos => 'תמונות';

  @override
  String get people => 'אנשים';

  @override
  String get recentlyReleasedEpisodes => 'פרקים ששוחררו לאחרונה';

  @override
  String get watchAgain => 'צפה שוב';

  @override
  String get guestAppearances => 'הופעות אורח';

  @override
  String get appearancesSeerr => 'הופעות';

  @override
  String get crewContributionsSeerr => 'תרומות צוות';

  @override
  String get watchWithGroup => 'צפה עם קבוצה';

  @override
  String get errors => 'שגיאות';

  @override
  String get warnings => 'אזהרות';

  @override
  String get disk => 'דיסק';

  @override
  String get openInBrowser => 'פתח בדפדפן';

  @override
  String get embeddedBrowserNotAvailable =>
      'דפדפן מוטמע אינו זמין בפלטפורמה זו.';

  @override
  String get adminRestartServerConfirmation =>
      'האם אתה בטוח שברצונך להפעיל מחדש את השרת?';

  @override
  String get adminShutdownServerConfirmation =>
      'האם אתה בטוח שברצונך לכבות את השרת? תצטרך להפעיל אותו מחדש באופן ידני.';

  @override
  String get internal => 'פנימי';

  @override
  String get idle => 'לא פעיל';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'לא נמצאו משתמשים';

  @override
  String get adminNoUsersMatchSearch => 'אין משתמשים התואמים לחיפוש שלך';

  @override
  String get adminNoDevicesFound => 'לא נמצאו מכשירים';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'אין מכשירים התואמים למסננים הנוכחיים';

  @override
  String get passwordSet => 'סיסמה הוגדרה';

  @override
  String get noPasswordConfigured => 'לא הוגדרה סיסמה';

  @override
  String get remoteAccess => 'גישה מרחוק';

  @override
  String get localOnly => 'מקומי בלבד';

  @override
  String get adminMediaAnalyticsLoadFailed => 'טעינת ניתוח המדיה נכשלה';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'ניתוח משולב מכל ספריות המדיה.';

  @override
  String get analyticsTopArtists => 'אמנים מובילים';

  @override
  String get analyticsTopAuthors => 'סופרים מובילים';

  @override
  String get analyticsTopContributors => 'תורמים מובילים';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ספריות',
      two: 'שתי ספריות',
      one: 'ספרייה אחת',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'עדיין אין סיכומי מדיה מאונדקסת עבור בחירה זו.';

  @override
  String get analyticsLibraryDetails => 'פרטי הספרייה';

  @override
  String get analyticsLibraryBreakdown => 'פילוח לפי ספרייה';

  @override
  String get analyticsNoLibrariesAvailable => 'אין ספריות זמינות.';

  @override
  String get adminServerAdministrationTitle => 'ניהול השרת';

  @override
  String get adminServerPathData => 'נתונים';

  @override
  String get adminServerPathImageCache => 'מטמון תמונות';

  @override
  String get adminServerPathCache => 'מטמון';

  @override
  String get adminServerPathLogs => 'יומנים';

  @override
  String get adminServerPathMetadata => 'מטא-נתונים';

  @override
  String get adminServerPathTranscode => 'המרת קידוד';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned => 'שרת זה לא החזיר נתיבי שרת.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% בשימוש';
  }

  @override
  String get userActivity => 'פעילות משתמשים';

  @override
  String get systemEvents => 'אירועי מערכת';

  @override
  String get needsAttention => 'דורש טיפול';

  @override
  String get adminDrawerSectionServer => 'שרת';

  @override
  String get adminDrawerSectionPlayback => 'הפעלה';

  @override
  String get adminDrawerSectionDevices => 'מכשירים';

  @override
  String get adminDrawerSectionAdvanced => 'מתקדם';

  @override
  String get adminDrawerSectionPlugins => 'תוספים';

  @override
  String get adminDrawerSectionLiveTv => 'טלוויזיה בשידור חי';

  @override
  String get homeVideos => 'סרטוני בית';

  @override
  String get mixedContent => 'תוכן מעורב';

  @override
  String get homeVideosAndPhotos => 'סרטוני בית ותמונות';

  @override
  String get mixedMoviesAndShows => 'סרטים וסדרות מעורבים';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'לא נמצאו הקלטות';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'לא נמצאו עמודי תמונה בארכיון .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'מנוע הרינדור המוטמע נכשל ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'מנוע הרינדור של EPUB נכשל ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'חסר קובץ מקומי עבור הקורא: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status בעת פתיחת נתוני הספר מ-$uri';
  }

  @override
  String get noReadableBookEndpointAvailable => 'לא זמינה נקודת קצה קריאה לספר';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'פורמט ארכיון קומיקס שאינו נתמך: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'תוסף החילוץ של CBR אינו זמין בפלטפורמה זו.';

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
  String get failedToExtractCbrArchive => 'חילוץ ארכיון .cbr נכשל.';

  @override
  String get cb7ExtractionUnavailable => 'חילוץ CB7 אינו זמין בפלטפורמה זו.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'תוסף החילוץ של CB7 אינו זמין בפלטפורמה זו.';

  @override
  String get closeGenrePanel => 'סגור את פאנל הז\'אנרים';

  @override
  String get loadingShuffle => 'טוען ערבוב...';

  @override
  String get libraryShuffleLabel => 'ערבוב ספרייה';

  @override
  String get randomShuffleLabel => 'ערבוב אקראי';

  @override
  String get genresShuffleLabel => 'ערבוב ז\'אנרים';

  @override
  String get autoHdrSwitching => 'מעבר אוטומטי ל-HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'הפעל אוטומטית HDR בהפעלת וידאו HDR ושחזר את מצב התצוגה ביציאה.';

  @override
  String get whenFullscreen => 'במסך מלא';

  @override
  String get changeArtwork => 'החלף גרפיקה';

  @override
  String get missing => 'חסר';

  @override
  String get transcodingLimits => 'מגבלות המרת קידוד';

  @override
  String get clearAllArtworkButton => 'לנקות את כל הגרפיקה?';

  @override
  String get clearAllArtworkWarning =>
      'האם אתה בטוח שברצונך לנקות את כל הגרפיקה שהורדה?';

  @override
  String get confirmClear => 'אישור ניקוי';

  @override
  String confirmClearMessage(String itemType) {
    return 'האם אתה בטוח שברצונך לנקות את $itemType?';
  }

  @override
  String get uploadButton => 'להעלות?';

  @override
  String get resolutionLabel => 'רזולוציה: ';

  @override
  String get onlyShowInterfaceLanguage => 'הצג גרפיקה בשפת הממשק בלבד';

  @override
  String get confirmClearAll => 'אישור ניקוי הכול';

  @override
  String get imageUploadSuccess => 'התמונה הועלתה בהצלחה!';

  @override
  String imageUploadFailed(String error) {
    return 'העלאת התמונה נכשלה: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'הגדרת התמונה נכשלה: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'מחיקת התמונה נכשלה: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'ניקוי כל הגרפיקה נכשל: $error';
  }

  @override
  String get yes => 'כן';

  @override
  String get posterCategory => 'פוסטר';

  @override
  String get backdropsCategory => 'רקעים';

  @override
  String get bannerCategory => 'באנר';

  @override
  String get logoCategory => 'לוגו';

  @override
  String get thumbnailCategory => 'תמונה ממוזערת';

  @override
  String get artCategory => 'גרפיקה';

  @override
  String get discArtCategory => 'גרפיקת דיסק';

  @override
  String get screenshotCategory => 'צילום מסך';

  @override
  String get boxCoverCategory => 'עטיפת קופסה';

  @override
  String get boxRearCoverCategory => 'עטיפה אחורית של קופסה';

  @override
  String get menuArtCategory => 'גרפיקת תפריט';

  @override
  String get confirmItemPoster => 'הפוסטר';

  @override
  String get confirmItemBackdrop => 'הרקע';

  @override
  String get confirmItemBanner => 'הבאנר';

  @override
  String get confirmItemLogo => 'הלוגו';

  @override
  String get confirmItemThumbnail => 'התמונה הממוזערת';

  @override
  String get confirmItemArt => 'הגרפיקה';

  @override
  String get confirmItemDiscArt => 'גרפיקת הדיסק';

  @override
  String get confirmItemScreenshot => 'צילום המסך';

  @override
  String get confirmItemBoxCover => 'עטיפת הקופסה';

  @override
  String get confirmItemBoxRearCover => 'העטיפה האחורית של הקופסה';

  @override
  String get confirmItemMenuArt => 'גרפיקת התפריט';

  @override
  String get resolutionAll => 'הכול';

  @override
  String get resolutionHigh => 'גבוהה (1080p+)';

  @override
  String get resolutionMedium => 'בינונית (720p)';

  @override
  String get resolutionLow => 'נמוכה (מתחת ל-720p)';

  @override
  String get sources => 'מקורות';

  @override
  String get audiobookChapters => 'פרקים';

  @override
  String get audiobookBookmarks => 'סימניות';

  @override
  String get audiobookNotes => 'הערות';

  @override
  String get audiobookQueue => 'תור';

  @override
  String get audiobookTimeline => 'ציר זמן';

  @override
  String get audiobookTimelineEmpty => 'ציר הזמן ריק';

  @override
  String get audiobookFocusedTimeline => 'ציר זמן ממוקד';

  @override
  String get audiobookExportBookmarks => 'ייצוא סימניות';

  @override
  String get audiobookExportNotes => 'ייצוא הערות';

  @override
  String get audiobookExportAll => 'ייצוא הכול';

  @override
  String audiobookExportSuccess(String path) {
    return 'הייצוא נשמר ב-$path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'הייצוא נכשל: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'מילות השיר';

  @override
  String get audiobookAddBookmark => 'הוסף סימנייה';

  @override
  String get audiobookAddNote => 'הוסף הערה';

  @override
  String get audiobookEditNote => 'ערוך הערה';

  @override
  String get audiobookNoteHint => 'כתוב הערה לרגע הזה';

  @override
  String get audiobookSleepTimer => 'טיימר שינה';

  @override
  String get audiobookSleepOff => 'כבוי';

  @override
  String get audiobookSleepEndOfChapter => 'סוף הפרק';

  @override
  String get audiobookSleepCustom => 'מותאם אישית';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'נותרו $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count דקות',
      two: 'שתי דקות',
      one: 'דקה אחת',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'מהירות הפעלה';

  @override
  String get audiobookRemainingTime => 'נותר';

  @override
  String get audiobookElapsedTime => 'חלף';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'אחורה $seconds שניות';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'קדימה $seconds שניות';
  }

  @override
  String get audiobookPreviousChapter => 'הפרק הקודם';

  @override
  String get audiobookNextChapter => 'הפרק הבא';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'פרק $current מתוך $total';
  }

  @override
  String get audiobookNoChapters => 'אין פרקים';

  @override
  String get audiobookNoBookmarks => 'אין עדיין סימניות';

  @override
  String get audiobookNoNotes => 'אין עדיין הערות';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'סימנייה נוספה ב-$position';
  }

  @override
  String get audiobookSpeedReset => 'איפוס ל-1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'שמור';

  @override
  String get audiobookCancel => 'בטל';

  @override
  String get audiobookDelete => 'מחק';

  @override
  String get subtitlePreferences => 'העדפות כתוביות';

  @override
  String get subtitlePreferencesDescription =>
      'שנה מצבי כתוביות, שפות ברירת מחדל, מראה ואפשרויות רינדור.';

  @override
  String get subtitleRendering => 'רינדור כתוביות';

  @override
  String get displayOptions => 'אפשרויות תצוגה';

  @override
  String get releaseDateAscending => 'תאריך יציאה (מהישן לחדש)';

  @override
  String get releaseDateDescending => 'תאריך יציאה (מהחדש לישן)';

  @override
  String get groupContributions => 'קיבוץ תרומות';

  @override
  String get groupMultipleRoles => 'קבץ תפקידים מרובים';

  @override
  String get libraryWriteAccessWarningTitle => 'אזהרת הרשאת כתיבה לספרייה';

  @override
  String get libraryWriteAccessHowToFix => 'איך לתקן זאת:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. הענק הרשאות כתיבה למשתמש השירות של Jellyfin (למשל jellyfin או PUID/PGID של Docker) לתיקיות ספריית המדיה שלך בשרת.\n\n2. לחלופין, עבור אל לוח הבקרה של Jellyfin -> ספריות, ערוך את הספרייה הזו והשבת את \'שמירת גרפיקה בתיקיות המדיה\' כדי לאחסן את הגרפיקה במסד הנתונים הפנימי של Jellyfin.';

  @override
  String get dismiss => 'סגור';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'הספרייה \'$libraryName\' שלך מוגדרת לשמור גרפיקה ישירות בתיקיות המדיה (האפשרות \'שמירת גרפיקה בתיקיות המדיה\' מופעלת). עם זאת, Jellyfin בדק את הרשאות הכתיבה ואין לו הרשאה לכתוב קבצים לתיקייה הזו:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'נראה ש-Jellyfin לא הצליח לעדכן את הגרפיקה. הספרייה שלך מוגדרת לשמור גרפיקה ישירות בתיקיות המדיה (האפשרות \'שמירת גרפיקה בתיקיות המדיה\' מופעלת). שגיאה זו מתרחשת בדרך כלל כאשר לתהליך שרת Jellyfin אין הרשאה לכתוב קבצים לתיקיות המדיה שלך.';

  @override
  String get externalLists => 'רשימות חיצוניות';

  @override
  String get replay => 'הפעל שוב';

  @override
  String get fileInformation => 'פרטי הקובץ';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'גודל: $size  •  פורמט: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'הצג את כל רצועות השמע ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'הצג את כל רצועות הכתוביות ($count)';
  }

  @override
  String get checkingDirectPlay => 'בודק יכולת הפעלה ישירה...';

  @override
  String get directPlayCapabilityLabel => 'יכולת הפעלה ישירה: ';

  @override
  String get forced => 'כפוי';

  @override
  String get transcodeContainerNotSupported =>
      'פורמט המכל אינו נתמך על ידי הנגן.';

  @override
  String get transcodeVideoCodecNotSupported => 'קודק הווידאו אינו נתמך.';

  @override
  String get transcodeAudioCodecNotSupported => 'קודק השמע אינו נתמך.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'פורמט הכתוביות אינו נתמך (נדרשת צריבה).';

  @override
  String get transcodeAudioProfileNotSupported => 'פרופיל השמע אינו נתמך.';

  @override
  String get transcodeVideoProfileNotSupported => 'פרופיל הווידאו אינו נתמך.';

  @override
  String get transcodeVideoLevelNotSupported => 'רמת הווידאו אינה נתמכת.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'רזולוציית הווידאו אינה נתמכת במכשיר זה.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'עומק הסיביות של הווידאו אינו נתמך.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'קצב הפריימים של הווידאו אינו נתמך.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'קצב הסיביות של הקובץ חורג ממגבלת ההזרמה של הנגן.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'קצב הסיביות של הווידאו חורג ממגבלת ההזרמה.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'קצב הסיביות של השמע חורג ממגבלת ההזרמה.';

  @override
  String get transcodeAudioChannelsNotSupported => 'מספר ערוצי השמע אינו נתמך.';

  @override
  String get sortAlphabetical => 'לפי סדר האלפבית';

  @override
  String get sortReleaseAscending => 'סדר יציאה (מהישן לחדש)';

  @override
  String get sortReleaseDescending => 'סדר יציאה (מהחדש לישן)';

  @override
  String get sortCustomDragDrop => 'מותאם אישית (גרירה ושחרור)';

  @override
  String get playlistSortOptions => 'אפשרויות מיון של רשימת ההשמעה';

  @override
  String get resetSort => 'אפס מיון';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'צפה שוב בעונה $season פרק $episode';
  }

  @override
  String get rewatchPlaylist => 'צפה שוב ברשימת ההשמעה';

  @override
  String get noSubtitlesFound => 'לא נמצאו כתוביות.';

  @override
  String get adminControls => 'בקרות מנהל';

  @override
  String get impellerRendering => 'מנוע רינדור (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller הוא מנוע ה-GPU המודרני של Flutter, לאנימציות חלקות יותר ולפחות קפיצות. בחלק ממכשירי הטלוויזיה ובמעבדים גרפיים ישנים הוא עלול לגרום לתקלות תצוגה או לווידאו שחור; כבה אותו אם אתה נתקל בכך. אוטומטי בוחר את ברירת המחדל הטובה ביותר עבור המכשיר שלך. הפעל מחדש את Moon TV כדי להחיל.';

  @override
  String get impellerAuto => 'אוטומטי';

  @override
  String get impellerOn => 'פועל';

  @override
  String get impellerOff => 'כבוי';

  @override
  String get impellerRestartTitle => 'נדרשת הפעלה מחדש';

  @override
  String get impellerRestartMessage =>
      'יש להפעיל מחדש את Moon TV כדי לשנות את מנוע הרינדור. סגור את האפליקציה עכשיו ופתח אותה שוב כדי להחיל.';

  @override
  String get impellerCloseNow => 'סגור את האפליקציה עכשיו';

  @override
  String get adminRefreshLibrary => 'רענן ספרייה';

  @override
  String get adminRefreshAllLibraries => 'רענן את כל הספריות';

  @override
  String get adminRepoSortDateOldest => 'תאריך הוספה (הישן ביותר תחילה)';

  @override
  String get adminRepoSortDateNewest => 'תאריך הוספה (החדש ביותר תחילה)';

  @override
  String get adminRepoSortNameAsc => 'לפי סדר האלפבית (א-ת)';

  @override
  String get adminRepoSortNameDesc => 'לפי סדר האלפבית (ת-א)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'טוען ניתוח שרת... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'התאם למקור';

  @override
  String get imdbTop250Movies => '250 הסרטים המובילים ב-IMDb';

  @override
  String get imdbTop250TvShows => '250 סדרות הטלוויזיה המובילות ב-IMDb';

  @override
  String get imdbMostPopularMovies => 'הסרטים הפופולריים ביותר ב-IMDb';

  @override
  String get imdbMostPopularTvShows =>
      'סדרות הטלוויזיה הפופולריות ביותר ב-IMDb';

  @override
  String get imdbLowestRatedMovies => 'הסרטים בעלי הדירוג הנמוך ביותר ב-IMDb';

  @override
  String get imdbTopEnglishMovies =>
      'הסרטים באנגלית עם הדירוג הגבוה ביותר ב-IMDb';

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
