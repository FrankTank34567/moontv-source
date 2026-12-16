// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'ТІРКЕЛГІ ПАРАМЕТРЛЕРІ';

  @override
  String get interfaceLanguage => 'Интерфейс тілі';

  @override
  String get systemLanguageDefault => 'Жүйе бойынша';

  @override
  String get signIn => 'Кіру';

  @override
  String get empty => 'Бос';

  @override
  String connectingToServer(String serverName) {
    return '$serverName серверіне қосылуда';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Құпия сөз';

  @override
  String get username => 'Пайдаланушы аты';

  @override
  String get email => 'Электрондық пошта';

  @override
  String get quickConnectInstruction =>
      'Бұл кодты серверіңіздің веб-бақылау тақтасына енгізіңіз:';

  @override
  String get waitingForAuthorization => 'Авторизация күтілуде...';

  @override
  String get back => 'Артқа';

  @override
  String get serverUnavailable => 'Сервер қолжетімсіз';

  @override
  String get loginFailed => 'Логин кірмеді';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect қолжетімсіз: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect қолжетімсіз ($status): $detail';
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
  String get whosWatching => 'Кім қарап отыр?';

  @override
  String get addUser => 'Пайдаланушы қосу';

  @override
  String get selectServer => 'Серверді таңдаңыз';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV нұсқасы $version';
  }

  @override
  String get savedServers => 'Сақталған серверлер';

  @override
  String get discoveredServers => 'Табылған серверлер';

  @override
  String get noneFound => 'Ешқайсысы табылмады';

  @override
  String get unableToConnectToServer => 'Серверге қосылу мүмкін емес';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Сервер қосу';

  @override
  String get embyConnect => 'Emby Қосылу';

  @override
  String get removeServer => 'Серверді жою';

  @override
  String removeServerConfirmation(String serverName) {
    return '«$serverName» серверлер тізімінен жойылсын ба?';
  }

  @override
  String get cancel => 'Болдырмау';

  @override
  String get remove => 'Алып тастау';

  @override
  String get connectToServer => 'Серверге қосылу';

  @override
  String get serverAddress => 'Сервер мекенжайы';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Қосылу';

  @override
  String get secureStorageUnavailable => 'Қауіпсіз жад қолжетімсіз';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV жүйе кілттеріне қол жеткізе алмады. Жүйеге кіруді жалғастыруға болады, бірақ кілт сақинасының құлпы ашылғанша қауіпсіз таңбалауыш қоймасы қолжетімсіз болуы мүмкін.';

  @override
  String get ok => 'Жарайды';

  @override
  String get settingsAppearanceTheme => 'Қолданба тақырыбы';

  @override
  String get detailScreenStyle => 'Мәліметтер экранының стилі';

  @override
  String get detailScreenStyleSubtitle =>
      '«Классикалық» — Moon TV бағдарламасының бастапқы, ортаға тураланған қалыбы. «Заманауи» — бейімделгіш кинематографиялық қалып.';

  @override
  String get detailScreenStyleMoonfin => 'Классикалық';

  @override
  String get detailScreenStyleModern => 'Заманауи';

  @override
  String get expandedTabs => 'Жайылған қойындылар';

  @override
  String get expandedTabsSubtitle =>
      'Қойындыларды шолу кезінде олардың мазмұнын автоматты түрде көрсету. Әр қойындыны қолмен ашып-жабу үшін өшіріңіз.';

  @override
  String get showTechnicalDetails => 'Техникалық мәліметтер көрсетілсін бе?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Баннер түйіндемесінде кодек, ажыратымдылық және ағын туралы мәліметтерді көрсету';

  @override
  String get recommendationSystem => 'Ұсыныс жүйесі';

  @override
  String get recommendationSystemSubtitle =>
      'Moon TV ұсынады жергілікті кітапхана алгоритмін немесе TMDb ұсынатын желілік ұқсастық метрикаларын пайдаланыңыз. Ескертпе: желілік ұсыныстар үшін «Ашу» бөлімін баптау қажет.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV ұсынады';

  @override
  String get recommendationSystemTmdb => 'TMDb ұқсастығы';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Жас шектеуі бойынша шек қойылсын ба?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Moon TV ұсынады тізіміндегі ұсыныстарды таңдалған медиафайлдың жас шектеуі бойынша шектеу';

  @override
  String get interfaceStyle => 'Интерфейс стилі';

  @override
  String get interfaceStyleSubtitle =>
      '«Автоматты» құрылғыңызға сәйкес келеді. Белгілі бір көріністі мәжбүрлеп орнату үшін Apple немесе Material таңдаңыз.';

  @override
  String get interfaceStyleAutomatic => 'Автоматты';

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
  String get glassQuality => 'Шыны сапасы';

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
      '«Авто» осы құрылғыға ең қолайлы шыны әсерін таңдайды. «Толық» нақты бұлдырлатуды қосады, «Азайтылған» GPU қуатын үнемдейтін жеңіл шыныны пайдаланады.';

  @override
  String get glassQualityAuto => 'Авто';

  @override
  String get glassQualityFull => 'Толық';

  @override
  String get glassQualityReduced => 'Азайтылған';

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
      'Қолданбаны қайта іске қоспай, Moonfin және Neon Pulse арасында ауысыңыз';

  @override
  String get customThemeTitle => 'Жеке тақырып';

  @override
  String get customThemeSubtitle =>
      'Жеке тақырыптар Moon TV бойынша визуалды элементтерді өзгертеді. Өз стиліңізге сай нұсқаны таңдаңыз.';

  @override
  String get keyboardPreferSystemIme => 'Жүйелік пернетақтаны таңдау';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Мәтін енгізу үшін әдепкіде құрылғыңыздың енгізу әдісін пайдалану';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Классикалық';

  @override
  String get themeMoonfinSubtitle => 'Бастапқы таза әдепкі көрініс.';

  @override
  String get themeNeonPulse => 'Неон импульсі';

  @override
  String get themeNeonPulseSubtitle =>
      'Күлгін түсті жарқыл, көгілдір мәтін және күшті хром контрастымен Synthwave стилі';

  @override
  String get themeGlass => 'Шыны';

  @override
  String get themeGlassSubtitle =>
      'Сұйық шыны стилі: жылжымалы градиент фоны, күңгірт беттер және Apple көк екпіні';

  @override
  String get theme8BitHero => '8-биттік батыр';

  @override
  String get theme8BitHeroSubtitle =>
      'Ретро пиксель-арт стилі: ірі палитра, блокты жиектер, қатты көлеңкелер және пиксельдік қаріп';

  @override
  String get embyConnectSignInSubtitle =>
      'Emby Connect есептік жазбасымен кіріңіз';

  @override
  String get emailOrUsername => 'Электрондық пошта немесе пайдаланушы аты';

  @override
  String get selectAServer => 'Серверді таңдаңыз';

  @override
  String get tryAgain => 'Қайтадан байқап көріңіз';

  @override
  String get noLinkedServers =>
      'Осы Emby Connect тіркелгісімен байланыстырылған серверлер жоқ';

  @override
  String get invalidEmbyConnectCredentials =>
      'Жарамсыз Emby Connect тіркелгі деректері';

  @override
  String get invalidEmbyConnectLogin =>
      'Жарамсыз Emby Connect пайдаланушы аты немесе құпия сөз';

  @override
  String get embyConnectExchangeNotSupported =>
      'Сервер Emby Connect алмасуын қолдамайды';

  @override
  String get embyConnectNetworkError =>
      'Emby Connect немесе таңдалған сервермен байланысу кезінде желі қатесі';

  @override
  String get loadingLinkedServers => 'Байланыстырылған серверлер жүктелуде...';

  @override
  String get connectingToServerEllipsis => 'Серверге қосылуда...';

  @override
  String get noReachableAddress => 'Қолжетімді мекенжай көрсетілмеген';

  @override
  String get invalidServerExchangeResponse =>
      'Сервер алмасудың соңғы нүктесінен жарамсыз жауап';

  @override
  String unableToConnectTo(String target) {
    return '$target серверіне қосылу мүмкін болмады';
  }

  @override
  String get exitApp => 'Moon TV шығу керек пе?';

  @override
  String get exitAppConfirmation => 'Шығыңыз келетініне сенімдісіз бе?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Шығу';

  @override
  String get gameMenu => 'Мәзір';

  @override
  String get gamePaused => 'Кідіртілді';

  @override
  String get gameSaveState => 'Күйді сақтау';

  @override
  String get games => 'Ойындар';

  @override
  String get gameLoadState => 'Күйді жүктеу';

  @override
  String get gameFastForward => 'Жылдам алға';

  @override
  String get gameEmulatorSettings => 'Эмулятор параметрлері';

  @override
  String get gameNoCoreOptions => 'Бұл ядроның реттелетін параметрлері жоқ.';

  @override
  String get gameHoldToOpenMenu => 'Мәзірді ашу үшін басып тұрыңыз';

  @override
  String get gamePlaybackUnsupported =>
      'Ойындар бұл құрылғыда әзірге қолдау таппайды.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Ешбір негізгі жолдарды жүктеу мүмкін болмады';

  @override
  String get noHomeRowsHint =>
      'Белсенді үй бөлімдерін жаңартып немесе азайтып көріңіз.';

  @override
  String get retryHomeRows => 'Басты жолдарды қайталап көріңіз';

  @override
  String get guide => 'Гид';

  @override
  String get recordings => 'Жазбалар';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Кесте';

  @override
  String get noItemsFound => 'Ешбір элемент табылмады';

  @override
  String get home => 'Басты бет';

  @override
  String get browseAll => 'Барлығын шолу';

  @override
  String get genres => 'Жанрлар';

  @override
  String get collectionPlaceholder =>
      'Жинақ элементтері осы жерде пайда болады';

  @override
  String get browseByLetter => 'Хат бойынша шолу';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Мұнда алфавиттік шолу пайда болады';

  @override
  String get suggestions => 'Ұсыныстар';

  @override
  String get suggestionsPlaceholder =>
      'Ұсынылған элементтер осы жерде пайда болады';

  @override
  String get failedToLoadLibraries => 'Кітапханалар жүктелмеді';

  @override
  String get noLibrariesFound => 'Ешқандай кітапхана табылмады';

  @override
  String get library => 'Медиатека';

  @override
  String get displaySettings => 'Дисплей параметрлері';

  @override
  String get allGenres => 'Барлық жанрлар';

  @override
  String get noGenresFound => 'Жанрлар табылмады';

  @override
  String failedToLoadFolderError(String error) {
    return 'Қалтаны жүктеу мүмкін болмады: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Бұл қалта бос';

  @override
  String itemCountLabel(int count) {
    return '$count элемент';
  }

  @override
  String get failedToLoadFavorites => 'Таңдаулылар жүктелмеді';

  @override
  String get retry => 'Қайталап көріңіз';

  @override
  String get noFavoritesYet => 'Таңдаулылар әлі жоқ';

  @override
  String get favorites => 'Таңдаулылар';

  @override
  String totalCountItems(int count) {
    return '$count Элемент';
  }

  @override
  String get continuing => 'Жалғастыруда';

  @override
  String get ended => 'Аяқталды';

  @override
  String get sortAndFilter => 'Сұрыптау және сүзу';

  @override
  String get sortBy => 'Бойынша сұрыптау';

  @override
  String get display => 'Дисплей';

  @override
  String get small => 'Кішкентай';

  @override
  String get medium => 'Орташа';

  @override
  String get large => 'Үлкен';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Жанрлар';
  }

  @override
  String get views => 'Көрулер';

  @override
  String get albums => 'Альбомдар';

  @override
  String get albumArtists => 'Альбом әртістері';

  @override
  String get artists => 'Орындаушылар';

  @override
  String get bookmarks => 'Бетбелгілер';

  @override
  String get noSavedBookmarks =>
      'Бұл тақырып үшін әлі сақталған бетбелгілер жоқ.';

  @override
  String get openBook => 'Ашық кітап';

  @override
  String get chapter => 'тарау';

  @override
  String get page => 'Бет';

  @override
  String get bookmark => 'Бетбелгі';

  @override
  String get justNow => 'Жаңа ғана';

  @override
  String minutesAgo(int count) {
    return '$count мин бұрын';
  }

  @override
  String hoursAgo(int count) {
    return '$count сағ бұрын';
  }

  @override
  String daysAgo(int count) {
    return '$count күн бұрын';
  }

  @override
  String get discoverySubjects => 'Ашу тақырыптары';

  @override
  String get pickDiscoverySubjects =>
      'Discover қолданбасында көрсетілетін тақырып арналарын таңдаңыз.';

  @override
  String get apply => 'Қолдану';

  @override
  String get openLink => 'Сілтемені ашу';

  @override
  String get scanWithYourPhone => 'Телефонмен сканерлеңіз';

  @override
  String get audiobookGenres => 'Аудиокітап жанрлары';

  @override
  String get pickAudiobookGenres =>
      'Аудиокітапты табуда көрсетілетін жанрларды таңдаңыз.';

  @override
  String get discoverAudiobooks => 'Аудиокітаптарды ашыңыз';

  @override
  String get librivoxDescription =>
      'LibriVox ұсынған танымал қоғамдық домен атаулары.';

  @override
  String titlesCount(int count) {
    return '$count атау';
  }

  @override
  String get scrollLeft => 'Солға айналдырыңыз';

  @override
  String get scrollRight => 'Оңға айналдырыңыз';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Дәл қазір бұл жанрды жүктеу мүмкін емес.';

  @override
  String get continueReading => 'Оқуды жалғастыру';

  @override
  String get savedHighlights => 'Сақталған ерекшеліктер';

  @override
  String get continueListening => 'Тыңдауды жалғастыру';

  @override
  String get listen => 'Тыңда';

  @override
  String get resume => 'Жалғастыру';

  @override
  String get failedToLoadLibrary => 'Кітапхана жүктелмеді';

  @override
  String get popularNow => 'Қазір танымал';

  @override
  String get savedForLater => 'Кейінірек үшін сақталды';

  @override
  String get topListens => 'Үздік тыңдаушылар';

  @override
  String get unreadDiscoveries => 'Оқылмаған жаңалықтар';

  @override
  String get pickUpAgain => 'Қайтадан алыңыз';

  @override
  String get bookHighlightsDescription =>
      'Маңызды жерлері, таңдаулылары немесе оқылу барысы бар кітаптарыңыз.';

  @override
  String get handPickedFromLibrary => 'Кітапханаңыздан таңдалған.';

  @override
  String get handPickedFromListeningQueue =>
      'Тыңдау кезегінен қолмен таңдалды.';

  @override
  String get booksWithHighlights =>
      'Маңызды жерлері, таңдаулылары немесе оқылу барысы бар кітаптар.';

  @override
  String get jumpBackNarration => 'Орныңызды іздемей, әңгімеге қайта оралыңыз.';

  @override
  String get unreadBooksReady =>
      'Оқылмаған кітаптар келесі тыныш сағатқа дайын.';

  @override
  String get quickAccessFavorites =>
      'Қайта оралатын кітаптарға жылдам қол жеткізу.';

  @override
  String get searchAudiobooks => 'Аудиокітаптарды іздеу';

  @override
  String get searchYourLibrary => 'Кітапханаңызды іздеңіз';

  @override
  String get pickUpStory => 'Әңгімені тоқтаған жерден жалғастырыңыз';

  @override
  String get savedPlacesChapters =>
      'Сақталған орындарыңыз бен аяқталмаған тарауларыңыз';

  @override
  String authorsCount(int count) {
    return '$count автор';
  }

  @override
  String genresCount(int count) {
    return '$count жанр';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% аяқталды';
  }

  @override
  String get readyWhenYouAre => 'Бар кезде дайын';

  @override
  String get details => 'Мәліметтер';

  @override
  String get listeningRoom => 'Тыңдау бөлмесі';

  @override
  String get bookmarksAndProgress => 'Бетбелгілер және орындалу барысы';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'Оқуға бағытталған шолу үшін $count атау реттелген.';
  }

  @override
  String get titles => 'Атаулар';

  @override
  String get allTitles => 'Барлық тақырыптар';

  @override
  String get authors => 'Авторлар';

  @override
  String get browseByAuthor => 'Авторы бойынша шолу';

  @override
  String get browseByGenre => 'Жанр бойынша шолу';

  @override
  String get discover => 'Ашу';

  @override
  String get trendingTitlesOpenLibrary =>
      'Open Library тақырыбы бойынша танымал тақырыптар.';

  @override
  String get noBookmarkedItems => 'Әлі бетбелгі қойылған элементтер жоқ';

  @override
  String get nothingMatchesSection =>
      'Бұл бөлімге әлі ештеңе сәйкес келмейді. Басқа қойындыны қолданып көріңіз немесе кітапхана синхрондауы аяқталғаннан кейін қайта оралыңыз.';

  @override
  String noLabelFound(String label) {
    return '$label табылмады';
  }

  @override
  String get folder => 'Қалта';

  @override
  String get filters => 'Сүзгілер';

  @override
  String get readingStatus => 'Оқу күйі';

  @override
  String get playedStatus => 'Ойналған күй';

  @override
  String get readStatus => 'Оқы';

  @override
  String get watched => 'Қаралған';

  @override
  String get unwatched => 'Қаралмаған';

  @override
  String get seriesStatus => 'Серия күйі';

  @override
  String get allLibraries => 'Барлық кітапханалар';

  @override
  String get books => 'Кітаптар';

  @override
  String get latestBooks => 'Соңғы кітаптар';

  @override
  String get latestAudiobooks => 'Соңғы аудиокітаптар';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кітап',
      one: '$count кітап',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Кітап';

  @override
  String get bookFormatAudiobook => 'Аудиокітап';

  @override
  String bookPercentRead(int percent) {
    return '$percent% оқылды';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time қалды';
  }

  @override
  String get bookHeroRead => 'Оқу';

  @override
  String get bookHeroListen => 'Тыңдау';

  @override
  String get author => 'Автор';

  @override
  String get unknownAuthor => 'Белгісіз автор';

  @override
  String get uncategorized => 'Санатсыз';

  @override
  String get overview => 'Шолу';

  @override
  String get noLibrivoxDescription =>
      'Бұл тақырып үшін LibriVox әлі сипаттама бермеген.';

  @override
  String get readers => 'Оқырмандар';

  @override
  String get openLinks => 'Сілтемелерді ашу';

  @override
  String get librivoxPage => 'LibriVox беті';

  @override
  String get internetArchive => 'Интернет мұрағаты';

  @override
  String get rssFeed => 'RSS арнасы';

  @override
  String get downloadZip => 'Zip жүктеп алыңыз';

  @override
  String sectionCountLabel(int count) {
    return '$count бөлім';
  }

  @override
  String get noOpenLibraryOverview =>
      'Бұл тақырып үшін Open Library шолу әлі жоқ.';

  @override
  String get subjects => 'Тақырыптар';

  @override
  String get all => 'Барлығы';

  @override
  String booksCount(int count) {
    return '$count кітап';
  }

  @override
  String get couldNotLoadSubject =>
      'Бұл тақырыпты дәл қазір жүктеу мүмкін емес.';

  @override
  String get audiobookDetails => 'Аудиокітап туралы мәліметтер';

  @override
  String authorsCountTitle(int count) {
    return '$count Автор';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аудиокітап',
      one: '$count аудиокітап',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Трек тізімі';

  @override
  String get itemListPlaceholder => 'Элемент тізімі осы жерде пайда болады';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Жою';

  @override
  String get save => 'Сақтау';

  @override
  String get moreLikeThis => 'Осыған ұқсас';

  @override
  String get castAndCrew => 'Рөлдер және түсірілім тобы';

  @override
  String get collection => 'Жинақ';

  @override
  String get episodes => 'Эпизодтар';

  @override
  String get seasons => 'Маусымдар';

  @override
  String get chapters => 'тараулар';

  @override
  String get features => 'Ерекше өзгешеліктері';

  @override
  String get movies => 'Фильмдер';

  @override
  String get musicVideos => 'Музыкалық бейнелер';

  @override
  String get series => 'Сериалдар';

  @override
  String get other => 'Басқа';

  @override
  String get discography => 'Дискография';

  @override
  String get similarArtists => 'Ұқсас суретшілер';

  @override
  String get tableOfContents => 'Мазмұны';

  @override
  String get tracklist => 'Трек тізімі';

  @override
  String discNumber(int number) {
    return '$number-диск';
  }

  @override
  String get biography => 'Өмірбаяны';

  @override
  String get authorDetails => 'Автор туралы мәліметтер';

  @override
  String get noOverviewAvailable => 'Бұл тақырыпқа шолу әлі жоқ.';

  @override
  String get noBiographyAvailable => 'Бұл автордың өмірбаяны жоқ.';

  @override
  String get noBooksFound => 'Бұл авторға арналған кітаптар табылмады.';

  @override
  String get unableToLoadAuthorDetails =>
      'Дәл қазір автор туралы мәліметтерді жүктеу мүмкін емес.';

  @override
  String firstPublished(int year) {
    return 'Алғаш $year жылы жарық көрген';
  }

  @override
  String published(int year) {
    return '$year жылы жарық көрген';
  }

  @override
  String get publicationDateUnknown => 'Жарияланатын күні белгісіз';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Маусым',
      one: '$count Маусым',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return '$time аяқталады';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Элементтер';

  @override
  String get extras => 'Қосымшалар';

  @override
  String get behindTheScenes => 'Сахна артында';

  @override
  String get deletedScenes => 'Жойылған көріністер';

  @override
  String get featurettes => 'Қысқа сюжеттер';

  @override
  String get interviews => 'Сұхбаттар';

  @override
  String get scenes => 'Көріністер';

  @override
  String get shorts => 'Қысқаметражды фильмдер';

  @override
  String timeRemaining(String time) {
    return '$time қалды';
  }

  @override
  String endsIn(String time) {
    return '$time кейін аяқталады';
  }

  @override
  String get view => 'Көру';

  @override
  String get resumeReading => 'Оқуды жалғастыру';

  @override
  String get read => 'Оқы';

  @override
  String resumeFrom(String position) {
    return '$position орнынан жалғастыру';
  }

  @override
  String get startOver => 'Қайтадан бастау';

  @override
  String get restart => 'Қайтадан қосу';

  @override
  String get readOffline => 'Офлайн оқу';

  @override
  String get playOffline => 'Офлайн ойнаңыз';

  @override
  String get audio => 'Аудио';

  @override
  String get subtitles => 'Субтитрлер';

  @override
  String get version => 'Нұсқа';

  @override
  String get cast => 'Трансляциялау';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Трейлер';

  @override
  String get finished => 'Аяқталды';

  @override
  String get unread => 'Оқылмаған';

  @override
  String get favorited => 'Таңдаулы';

  @override
  String get favorite => 'Таңдаулы';

  @override
  String get playlist => 'Ойнату тізімі';

  @override
  String get downloaded => 'Жүктеп алынды';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Барлығын жүктеп алыңыз';

  @override
  String get download => 'Жүктеп алу';

  @override
  String get deleteDownloaded => 'Жүктеп алынғанды ​​жою';

  @override
  String get goToSeries => 'Серияға өтіңіз';

  @override
  String get editMetadata => 'Метадеректерді өңдеу';

  @override
  String get less => 'Аздау';

  @override
  String get more => 'Көбірек';

  @override
  String get deleteItem => 'Элементті жою';

  @override
  String get deletePlaylist => 'Ойнату тізімін жою';

  @override
  String get deletePlaylistMessage =>
      'Бұл ойнату тізімін серверден жою керек пе?';

  @override
  String get deleteItemMessage => 'Бұл элементті серверден жою керек пе?';

  @override
  String get failedToDeletePlaylist => 'Ойнату тізімін жою мүмкін болмады';

  @override
  String get failedToDeleteItem => 'Элементті жою мүмкін болмады';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Ойнату тізімінің атын өзгерту';

  @override
  String get playlistName => 'Ойнату тізімінің аты';

  @override
  String get deleteDownloadedAlbum => 'Жүктеп алынған альбомды жою';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '«$title» үшін жүктелген тректер жойылсын ба?';
  }

  @override
  String get downloadedTracksDeleted => 'Жүктеп алынған тректер жойылды';

  @override
  String get downloadedTracksDeleteFailed =>
      'Кейбір жүктеп алынған тректерді жою мүмкін болмады';

  @override
  String get noTracksLoaded => 'Жүктелген тректер жоқ';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel жүктелмеген';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title жүктелуде ($count элемент)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return '«$name» серверден жойылсын ба? Бұл әрекетті қайтару мүмкін емес.';
  }

  @override
  String get itemDeleted => 'Элемент жойылды';

  @override
  String get noPlayableTrailerFound => 'Ойналатын трейлер табылмады.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Қолдау көрсетілмейтін кітап пішімі: .$extension';
  }

  @override
  String get audioTrack => 'Аудио трек';

  @override
  String get subtitleTrack => 'Субтитр жолы';

  @override
  String get none => 'Жоқ';

  @override
  String get downloadSubtitlesLabel => 'Субтитрлерді жүктеп алу...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'OpenSubtitles плагинін пайдаланып іздеңіз';

  @override
  String get downloadSubtitles => 'Субтитрлерді жүктеп алыңыз';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Таңдалған субтитр жарамсыз.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Субтитр жүктелді және таңдалды: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Субтитр жүктеп алынды. Jellyfin элементті жаңартқанда пайда болуына біраз уақыт кетуі мүмкін.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language тілі үшін қашықтағы субтитрлер табылмады.';
  }

  @override
  String get selectVersion => 'Нұсқа таңдаңыз';

  @override
  String versionNumber(int number) {
    return '$number-нұсқа';
  }

  @override
  String get downloadAllQuality => 'Барлығын жүктеп алу — сапалы';

  @override
  String get downloadQuality => 'Жүктеп алу сапасы';

  @override
  String get originalFileNoReencoding => 'Түпнұсқа файл, қайта кодтау жоқ';

  @override
  String get originalFilesNoReencoding => 'Түпнұсқа файлдар, қайта кодтау жоқ';

  @override
  String get noEpisodesLoaded => 'Жүктелген эпизодтар жоқ';

  @override
  String downloadingItem(String name, String quality) {
    return '$name жүктелуде ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Жүктелген файлдарды жою';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabel үшін жергілікті файлдар жойылсын ба?\n\nБұл жад орнын босатады. Кейінірек қайта жүктей аласыз.';
  }

  @override
  String get downloadedFilesDeleted => 'Жүктеп алынған файлдар жойылды';

  @override
  String get failedToDeleteFiles => 'Файлдарды жою мүмкін болмады';

  @override
  String get deleteFiles => 'Файлдарды жою';

  @override
  String get director => 'ДИРЕКТОР';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'РЕЖИССЁРЛЕР';

  @override
  String get writer => 'СЦЕНАРИСТ';

  @override
  String get writers => 'СЦЕНАРИСТЕР';

  @override
  String get studio => 'СТУДИЯ';

  @override
  String studioMoreCount(int count) {
    return '+$count тағы';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Эпизод';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return '$number-эпизод';
  }

  @override
  String chapterNumber(int number) {
    return '$number-тарау';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трек',
      one: '$count трек',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тарау',
      one: '$count тарау',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Туған күні: $date';
  }

  @override
  String died(String date) {
    return 'Қайтыс болған күні: $date';
  }

  @override
  String age(int age) {
    return 'Жасы: $age';
  }

  @override
  String get showLess => 'Аз көрсету';

  @override
  String get readMore => 'Толығырақ оқу';

  @override
  String get shuffle => 'Араластыру';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Барлық музыканы араластыру';

  @override
  String get carSignInPrompt => 'Телефоныңызда Moon TV-ге кіріңіз';

  @override
  String get carServerUnreachable => 'Серверге қосылу мүмкін емес';

  @override
  String downloadsCount(int count) {
    return '$count жүктеу';
  }

  @override
  String get perfectMatch => 'Керемет сәйкестік';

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
    return '$count арна';
  }

  @override
  String get mono => 'Моно';

  @override
  String get stereo => 'Стерео';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Қашықтағы субтитрді $action үшін бұл пайдаланушыға Jellyfin субтитрлерін басқару рұқсаты қажет.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Субтитрлер үшін «$action» әрекеті орындалмады: бұл бейне табылмады.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Қашықтағы субтитрді $action орындалмады: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Субтитрлер үшін «$action» әрекеті қазір орындалмады. Сәлден кейін қайталап көріңіз.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Қашықтағы субтитрлерді $action мүмкін болмады.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '«$name» үшін жүктелген барлық эпизодтар';
  }

  @override
  String get deleteSeasonFiles =>
      'осы маусымдағы барлық жүктеп алынған эпизодтар';

  @override
  String get stillWatching => 'Әлі қарайсыз ба?';

  @override
  String get unableToLoadTrailerStream => 'Трейлер ағынын жүктеу мүмкін емес.';

  @override
  String get trailerTimedOut =>
      'Жүктеу кезінде трейлердің күту уақыты аяқталды.';

  @override
  String get playbackFailedForTrailer => 'Бұл трейлер ойнатылмады.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Офлайн ойнату кезінде трансляциялау мүмкін емес.';

  @override
  String castActionFailed(String label, String error) {
    return '$label әрекеті орындалмады: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Cast дыбыс деңгейін орнату мүмкін болмады: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label басқару элементтері';
  }

  @override
  String get deviceVolume => 'Құрылғының дыбыс деңгейі';

  @override
  String get unavailable => 'Қолжетімсіз';

  @override
  String get syncPosition => 'Синхрондау орны';

  @override
  String stopCast(String label) {
    return '$label тоқтату';
  }

  @override
  String get queueIsEmpty => 'Кезек бос';

  @override
  String trackNumber(int number) {
    return '$number-трек';
  }

  @override
  String get remotePlayback => 'Қашықтан ойнату';

  @override
  String get castingToGoogleCast => 'Google Cast қызметіне трансляциялау';

  @override
  String get castingViaAirPlay => 'AirPlay арқылы трансляциялау';

  @override
  String get castingViaDlna => 'DLNA арқылы трансляция';

  @override
  String secondsCount(int seconds) {
    return '$seconds секунд';
  }

  @override
  String get longPressToUnlock => 'Құлыпты ашу үшін ұзақ басыңыз';

  @override
  String get off => 'Өшірулі';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Авто';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'Бит жылдамдығын қайта анықтау';

  @override
  String get audioDelay => 'Дыбыс кідірісі';

  @override
  String delayMinusMs(int value) {
    return '-$value мс';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value мс';
  }

  @override
  String get subtitleDelay => 'Субтитрді кешіктіру';

  @override
  String get reset => 'Қалпына келтіру';

  @override
  String get playbackInformation => 'Ойнату туралы ақпарат';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Ойнату';

  @override
  String get playMethod => 'Ойын әдісі';

  @override
  String get directPlay => 'Тікелей ойнату';

  @override
  String get transcoding => 'Транскодтау';

  @override
  String get transcodeReasons => 'Транскодтың себептері';

  @override
  String get player => 'Ойнатқыш';

  @override
  String get container => 'Контейнер';

  @override
  String get bitrate => 'Бит жылдамдығы';

  @override
  String get video => 'Бейне';

  @override
  String get resolution => 'Ажыратымдылық';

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
  String get codec => 'Кодек';

  @override
  String get videoBitrate => 'Бейне бит жылдамдығы';

  @override
  String get track => 'Трек';

  @override
  String get channels => 'Арналар';

  @override
  String get audioBitrate => 'Аудио бит жылдамдығы';

  @override
  String get sampleRate => 'Үлгі жылдамдығы';

  @override
  String get format => 'Формат';

  @override
  String get type => 'Түр';

  @override
  String get external => 'Сыртқы';

  @override
  String get embedded => 'Ендірілген';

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
    return '$protocol сеансының қатесі';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Кітап мәліметтерін жүктеу мүмкін болмады: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Қолданбада EPUB көрсету бұл платформада әлі қолжетімді емес.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Бұл пішім (.$extension) қолданбада әзірге көрсетілмейді.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Бұл платформада ендірілген құжатты көрсету мүмкін емес.';

  @override
  String get couldNotOpenExternalViewer =>
      'Сыртқы қарау құралын ашу мүмкін болмады.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Кірістірілген оқу құралын ашу мүмкін болмады: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return '$label орнында бетбелгі бұрыннан сақталған.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Бетбелгі қосылды: $label';
  }

  @override
  String get noBookmarksYet =>
      'Әлі бетбелгілер жоқ.\nОрныңызды сақтау үшін оқу кезінде бетбелгі белгішесін түртіңіз.';

  @override
  String get noTableOfContentsAvailable => 'Мазмұны жоқ';

  @override
  String pageLabel(int number) {
    return '$number-бет';
  }

  @override
  String get position => 'Позиция';

  @override
  String get bookReader => 'Кітап оқу құралы';

  @override
  String formatExtension(String extension) {
    return 'Пішім: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% оқылды';
  }

  @override
  String get updating => 'Жаңарту...';

  @override
  String get markUnread => 'Оқылмаған деп белгілеу';

  @override
  String get markAsRead => 'Оқылған деп белгілеңіз';

  @override
  String get reloadReader => 'Оқу құралын қайта жүктеңіз';

  @override
  String get noPagesFound => 'Ешбір бет табылмады.';

  @override
  String get failedToDecodePageImage => 'Бет кескінін декодтау мүмкін болмады.';

  @override
  String resetZoom(String zoom) {
    return 'Масштабты ысыру (${zoom}x)';
  }

  @override
  String get singlePage => 'Бір бет';

  @override
  String get twoPageSpread => 'Екі беттік тарату';

  @override
  String get addBookmark => 'Бетбелгі қосу';

  @override
  String get bookmarksEllipsis => 'Бетбелгілер...';

  @override
  String get markedAsRead => 'Оқылған деп белгіленген';

  @override
  String get markedAsUnread => 'Оқылмаған деп белгіленді';

  @override
  String failedToUpdateReadState(String error) {
    return 'Оқылу күйін жаңарту мүмкін болмады: $error';
  }

  @override
  String get themeSystem => 'Тақырыбы: Жүйе';

  @override
  String get themeLight => 'Тақырыбы: Жарық';

  @override
  String get themeDark => 'Тақырыбы: Қараңғы';

  @override
  String get themeSepia => 'Тақырыбы: Сепия';

  @override
  String get invertColorsFixedLayout =>
      'Түстерді инверттеу (бекітілген орналасу)';

  @override
  String get invertColorsPdf => 'Түстерді өзгерту (PDF)';

  @override
  String get preparingInAppReader => 'Қолданбадағы оқу құралы дайындалуда...';

  @override
  String get pdfDataNotAvailable => 'PDF деректері қолжетімді емес.';

  @override
  String get readerFallbackModeActive =>
      'Оқырманның қалпына келтіру режимі белсенді';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Бұл платформа $extension файлдары үшін кірістірілген құжат жүйесін іске қоса алмайды.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Қолдау көрсетілетін платформа мақсатына (Android, iOS, macOS) ауысқаннан кейін Reload Reader бағдарламасын пайдаланыңыз.';

  @override
  String get openExternally => 'Сырттай ашу';

  @override
  String get noEpubChaptersFound => 'EPUB тараулары табылмады.';

  @override
  String get readerNotReady => 'Оқырман дайын емес.';

  @override
  String get seriesRecordings => 'Сериялық жазбалар';

  @override
  String get now => 'Қазір';

  @override
  String get sports => 'Спорт';

  @override
  String get news => 'Жаңалықтар';

  @override
  String get kids => 'Балалар';

  @override
  String get premiere => 'Премьера';

  @override
  String get guideTimeline => 'Нұсқаулық хронологиясы';

  @override
  String failedToLoadGuide(String error) {
    return 'Бағдарламаны жүктеу мүмкін болмады: $error';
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
  String get noChannelsFound => 'Ешбір арна табылмады';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'ТІКЕЛЕЙ ЭФИР';

  @override
  String guideNextProgram(String time, String title) {
    return 'Келесі: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes мин қалды';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours сағ қалды';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours сағ $minutes мин қалды';
  }

  @override
  String get movie => 'Фильм';

  @override
  String get removedFromFavoriteChannels => 'Таңдаулы арналардан жойылды';

  @override
  String get addedToFavoriteChannels => 'Таңдаулы арналарға қосылды';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Таңдаулы арнаны жаңарту мүмкін болмады';

  @override
  String get unfavoriteChannel => 'Таңдаулы емес арна';

  @override
  String get favoriteChannel => 'Сүйікті арна';

  @override
  String get record => 'Жазу';

  @override
  String get cancelRecordingAction => 'Жазуды болдырмау';

  @override
  String get programSetToRecord => 'Бағдарлама жазуға қойылды';

  @override
  String get recordingCancelled => 'Жазу болдырылмады';

  @override
  String get unableToCreateRecording => 'Жазу жасау мүмкін болмады';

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
  String get watch => 'Қарау';

  @override
  String get close => 'Жабу';

  @override
  String failedToPlayChannel(String name) {
    return '$name ойнату мүмкін болмады';
  }

  @override
  String get failedToLoadRecordings => 'Жазбалар жүктелмеді';

  @override
  String get scheduledInNext24Hours => 'Келесі 24 сағатта жоспарланған';

  @override
  String get recentRecordings => 'Соңғы жазбалар';

  @override
  String get tvSeries => 'Телехикая';

  @override
  String get failedToLoadSchedule => 'Кесте жүктелмеді';

  @override
  String get noScheduledRecordings => 'Жоспарланған жазбалар жоқ';

  @override
  String get cancelRecording => 'Жазуды тоқтату керек пе?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '«$name» жоспарланған жазуы болдырылмасын ба?';
  }

  @override
  String get no => 'Жоқ';

  @override
  String get yesCancel => 'Иә, Бас тарту';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Жазудан бас тарту мүмкін болмады';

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
  String get failedToLoadSeriesRecordings => 'Сериялық жазбалар жүктелмеді';

  @override
  String get noSeriesRecordings => 'Сериялық жазбалар жоқ';

  @override
  String get cancelSeriesRecording => 'Сериялық жазудан бас тарту';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Сериялық жазудан бас тарту керек пе?';

  @override
  String stopRecordingName(String name) {
    return '«$name» жазуы тоқтатылсын ба?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Сериялық жазудан бас тарту мүмкін болмады';

  @override
  String get searchThisLibrary => 'Осы кітапхананы іздеу...';

  @override
  String get searchEllipsis => 'Іздеу...';

  @override
  String noResultsForQuery(String query) {
    return '«$query» бойынша нәтиже жоқ';
  }

  @override
  String searchFailedError(String error) {
    return 'Іздеу орындалмады: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => '«Ашу» тіркелгі түрі';

  @override
  String get jellyfinAccount => 'Сервер тіркелгісі';

  @override
  String get localAccount => 'Жергілікті';

  @override
  String get savedMedia => 'Сақталған медиа';

  @override
  String get tvShows => 'Телешоулар';

  @override
  String get music => 'Музыка';

  @override
  String get musicAlbums => 'Музыкалық альбомдар';

  @override
  String get noMediaInFilter => 'Бұл сүзгіде медиа жоқ';

  @override
  String get noDownloadedMediaYet => 'Жүктеп алынған медиа әлі жоқ';

  @override
  String get browseLibrary => 'Кітапхананы шолу';

  @override
  String get deleteDownload => 'Жүктеп алуды жою';

  @override
  String removeItemAndFiles(String name) {
    return '«$name» және оның файлдары жойылсын ба?';
  }

  @override
  String tracksCount(int count) {
    return '$count трек';
  }

  @override
  String get album => 'Альбом';

  @override
  String get playAlbum => 'Альбомды ойнату';

  @override
  String failedToLoadAlbum(String error) {
    return 'Альбомды жүктеу мүмкін болмады: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name үшін жүктелген тректер табылмады.';
  }

  @override
  String get season => 'Маусым';

  @override
  String get errorLoadingEpisodes => 'Эпизодтарды жүктеу қатесі';

  @override
  String get noDownloadedEpisodes => 'Жүктеп алынған эпизодтар жоқ';

  @override
  String get deleteEpisode => 'Эпизодты жою';

  @override
  String removeName(String name) {
    return '«$name» жойылсын ба?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'М$season Э$episode';
  }

  @override
  String episodeNumber(int number) {
    return '$number-эпизод';
  }

  @override
  String get seriesNotFound => 'Серия табылмады';

  @override
  String get errorLoadingSeries => 'Серияларды жүктеу қатесі';

  @override
  String get downloadedEpisodes => 'Жүктеп алынған эпизодтар';

  @override
  String seasonNumber(int number) {
    return '$number-маусым';
  }

  @override
  String seasonChip(int number) {
    return 'М$number';
  }

  @override
  String get specials => 'Ерекшеліктер';

  @override
  String get deleteSeason => 'Маусымды жою';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$season ішіндегі барлық жүктелген эпизодтар жойылсын ба?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count эпизод',
      one: '$count эпизод',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Сақтауды басқару';

  @override
  String get storageBreakdown => 'Жадтың бұзылуы';

  @override
  String get downloadedItems => 'Жүктеп алынған элементтер';

  @override
  String get deleteAllDownloads => 'Барлық жүктеулерді жою';

  @override
  String get deleteAllDownloadsWarning =>
      'Бұл барлық жүктелген медиа файлдарды жояды және оны қайтару мүмкін емес.';

  @override
  String get deleteAll => 'Барлығын жою';

  @override
  String get deleteSelected => 'Таңдалғанды ​​жою';

  @override
  String deleteSelectedCount(int count) {
    return '$count жүктелген элемент жойылсын ба?';
  }

  @override
  String get musicAndAudiobooks => 'Музыка және аудиокітаптар';

  @override
  String get images => 'Суреттер';

  @override
  String get database => 'Мәліметтер қоры';

  @override
  String ofStorageLimit(String limit) {
    return '$limit шегінен';
  }

  @override
  String get settings => 'Параметрлер';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Аутентификация';

  @override
  String get autoLoginServerManagement =>
      'Автоматты түрде кіру, серверді басқару';

  @override
  String get pinCode => 'PIN коды';

  @override
  String get setUpPinCodeProtection => 'PIN кодты қорғауды орнатыңыз';

  @override
  String get parentalControls => 'Ата-ана бақылауы';

  @override
  String get contentRatingRestrictions => 'Мазмұнды бағалауға шектеулер';

  @override
  String get bitRateResolutionBehavior =>
      'Бит жылдамдығы, ажыратымдылық, мінез-құлық';

  @override
  String get languageSizeAppearance => 'Тілі, көлемі, сыртқы түрі';

  @override
  String get qualityStorage => 'Сапа, сақтау';

  @override
  String get serverSyncAndPluginStatus =>
      'Серверді синхрондау және плагин күйі';

  @override
  String get mediaRequestIntegration => 'Медиа сұранысты біріктіру';

  @override
  String get switchServer => 'Серверді ауыстыру';

  @override
  String get signOut => 'Шығу';

  @override
  String get versionLicenses => 'Нұсқа, лицензиялар';

  @override
  String get account => 'Есептік жазба';

  @override
  String get signInAndSecurity => 'Жүйеге кіру және қауіпсіздік';

  @override
  String get administration => 'Әкімшілік';

  @override
  String get serverSettingsUsersLibraries =>
      'Сервер параметрлері, пайдаланушылар, кітапханалар';

  @override
  String get customization => 'Баптау';

  @override
  String get themeAndLayout => 'Тақырып және орналасу';

  @override
  String get videoAndSubtitles => 'Бейне және субтитрлер';

  @override
  String get integrations => 'Интеграциялар';

  @override
  String get pluginAndRequests => 'Плагин және сұраулар';

  @override
  String get customizeAccountPlaybackInterface =>
      'Тіркелгіні, ойнатуды және интерфейс әрекетін теңшеңіз';

  @override
  String optionsCount(int count) {
    return '$count параметр';
  }

  @override
  String get themeAndAppearance => 'Тақырып және сыртқы түрі';

  @override
  String get focusBorderColor => 'Жиек түсі';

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
  String get watchedIndicators => 'Қаралған көрсеткіштер';

  @override
  String get always => 'Әрқашан';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Қаралмағандарды жасыру';

  @override
  String get episodesOnly => 'Тек эпизодтар';

  @override
  String get never => 'Ешқашан';

  @override
  String get focusExpansionAnimation => 'Фокусты кеңейту анимациясы';

  @override
  String get desktopUiScale =>
      'Жұмыс үстелінің пайдаланушы интерфейсі масштабы';

  @override
  String get scaleFocusedCards =>
      'Фокусталған немесе жылжытылған карталар мен тақтайшаларды масштабтаңыз';

  @override
  String get backgroundBackdrops => 'Фондық фон';

  @override
  String get showBackdropImages => 'Мазмұнның артындағы фон суреттерін көрсету';

  @override
  String get seriesThumbnails => 'Нобайлар сериясы';

  @override
  String get seriesThumbnailsDescription =>
      'Тек эпизодтар: әр жол кескін түріне сәйкес келетін сериялық өнер туындысын пайдаланыңыз';

  @override
  String get homeRowInfoOverlay => 'Басты жол ақпаратының қабаттасуы';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Негізгі жолдарды шолу кезінде тақырып пен метадеректерді көрсету';

  @override
  String get clockDisplay => 'Сағат дисплейі';

  @override
  String get inMenus => 'Мәзірлерде';

  @override
  String get inVideo => 'Бейнеде';

  @override
  String get seasonalEffects => 'Маусымдық әсерлер';

  @override
  String get seasonalEffectsDescription =>
      'Көрнекі әсерлер және маусымдық декорациялар';

  @override
  String get snow => 'Қар';

  @override
  String get fireworks => 'Отшашу';

  @override
  String get confetti => 'Конфетти';

  @override
  String get fallingLeaves => 'Жапырақтардың түсуі';

  @override
  String get themeMusic => 'Тақырыптық музыка';

  @override
  String get playThemeMusicOnDetailPages =>
      'Тақырыптық музыканы егжей-тегжейлі беттерде ойнатыңыз';

  @override
  String get themeMusicVolume => 'Тақырыптық музыка көлемі';

  @override
  String get themeMusicSettingsSubtitle =>
      'Мәліметтер беттері, негізгі бет жолдары және дыбыс деңгейі';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Негізгі қатарлардағы тақырыптық музыка';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Негізгі экранды шолу кезінде ойнату';

  @override
  String get loopThemeMusic => 'Тақырыптық музыканы қайталау';

  @override
  String get loopThemeMusicSubtitle =>
      'Тректі бір рет ойнатудың орнына циклмен қайталау';

  @override
  String get detailsBackgroundBlur => 'Мәліметтер Фонды бұлыңғырлау';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '$value пикс';
  }

  @override
  String get browsingBackgroundBlur => 'Шолуда фондық бұлыңғыр';

  @override
  String get maxStreamingBitrate => 'Ағынның максималды бит жылдамдығы';

  @override
  String get maxResolution => 'Максималды ажыратымдылық';

  @override
  String get playerZoomMode => 'Ойыншының масштабтау режимі';

  @override
  String get settingsScrollWheelAction => 'Тінтуір дөңгелегі';

  @override
  String get settingsScrollWheelActionDescription =>
      'Ойнату кезінде бейне үстінде тінтуір дөңгелегін айналдыру не істейтінін таңдаңыз.';

  @override
  String get scrollWheelActionOff => 'Өшірулі';

  @override
  String get scrollWheelActionSeek => 'Айналдыру (алға / артқа)';

  @override
  String get scrollWheelActionVolume => 'Дыбыс деңгейі';

  @override
  String get playerTooltipVolume => 'Дыбыс деңгейі';

  @override
  String get fit => 'Сәйкес';

  @override
  String get autoCrop => 'Автоматты қию';

  @override
  String get stretch => 'Созылу';

  @override
  String get refreshRateSwitching => 'Жаңарту жылдамдығын ауыстыру';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Теледидарда масштабтау';

  @override
  String get scaleOnDevice => 'Құрылғыдағы масштабтау';

  @override
  String get trickPlay => 'Трик ойнау';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Іздеу кезінде алдын ала қарау нобайларын көрсетіңіз';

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
  String get showDescriptionOnPause => 'Сипаттаманы кідіртуде көрсету';

  @override
  String get dimVideoShowOverview =>
      'Бейнені күңгірттеңіз және кідірту кезінде шолу мәтінін көрсетіңіз';

  @override
  String get osdLockButton => 'OSD құлыптау түймесі';

  @override
  String get osdLockButtonDescription =>
      'Ұзақ басылғанша сенсорлық енгізуді блоктайтын құлыптау түймесін көрсетіңіз';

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
  String get audioBehavior => 'Аудио мінез-құлық';

  @override
  String get directStream => 'Тікелей ағын';

  @override
  String get downmixToStereo => 'Стереоға дейін араластырыңыз';

  @override
  String get defaultAudioLanguage => 'Әдепкі аудио тілі';

  @override
  String get fallbackAudioLanguage => 'Резервтік аудио тілі';

  @override
  String get preferDefaultAudioTrack => 'Әдепкі аудиотрек таңдалсын';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Локализацияланған дубляждың орнына түпнұсқа аудиотректі таңдау.';

  @override
  String get preferAudioDescription => 'Аудиосипаттама тректері таңдалсын';

  @override
  String get preferAudioDescriptionDescription =>
      'Қарапайым тректердің орнына аудиосипаттама тректерін таңдау.';

  @override
  String get transcodingAudio => 'Транскодтау (аудио)';

  @override
  String get directStreamRemux => 'Тікелей ағын (ремукс)';

  @override
  String get transcodingBitrateOrResolution =>
      'Транскодтау (битрейт немесе ажыратымдылық)';

  @override
  String get transcodingVideoAndAudio => 'Транскодтау (бейне және аудио)';

  @override
  String get transcodingVideo => 'Транскодтау (бейне)';

  @override
  String get autoServerDefault => 'Авто (Сервердің әдепкі)';

  @override
  String get english => 'Ағылшын';

  @override
  String get spanish => 'испан';

  @override
  String get french => 'француз';

  @override
  String get german => 'неміс';

  @override
  String get italian => 'итальян';

  @override
  String get portuguese => 'португал';

  @override
  String get japanese => 'жапон';

  @override
  String get korean => 'корей';

  @override
  String get chinese => 'қытай';

  @override
  String get russian => 'орыс';

  @override
  String get arabic => 'араб';

  @override
  String get hindi => 'хинди';

  @override
  String get dutch => 'голланд';

  @override
  String get swedish => 'швед';

  @override
  String get norwegian => 'норвег';

  @override
  String get danish => 'дат';

  @override
  String get finnish => 'фин';

  @override
  String get polish => 'поляк';

  @override
  String get ac3Passthrough => 'AC3 өту жолы';

  @override
  String get dtsPassthrough => 'DTS өту жолы';

  @override
  String get trueHdSupport => 'TrueHD қолдауы';

  @override
  String get enableDtsPassthrough =>
      'DTS дыбысының биттік ағыны тек AVR үшін; ресивер қолдауын және DTS бастапқы жолын қажет етеді';

  @override
  String get settingsAudioFallbackCodec => 'Резервтік аудиокодек';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Бастапқы ағынды тікелей ойнату немесе транзитпен жіберу мүмкін болмағанда, көпарналы аудионы транскодтайтын мақсатты пішімді таңдаңыз.';

  @override
  String get settingsAudioFallbackCodecAuto => 'Автоанықтау\n(ұсынылады)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(әдепкі)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(тек стерео)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(үнемді)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(шығынсыз)';

  @override
  String get settingsMaxAudioChannels => 'Ең көп аудиоарна';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Аудиожүйеңіздің ең көп арна санын реттеңіз. Арнасы көбірек дыбыс сәйкес келетіндей араластырылады немесе түрлендіріледі.';

  @override
  String get settingsMaxAudioChannelsAuto => 'Автоанықтау\n(жабдық әдепкісі)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Моно';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Стерео';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Көлемді дыбыс';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Квадрофониялық';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Көлемді дыбыс';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Көлемді дыбыс';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Көлемді дыбыс';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Көлемді дыбыс';

  @override
  String get settingsAudioPassthroughAdvanced => 'Транзит (кеңейтілген)';

  @override
  String get settingsAudioCodecPassthrough => 'Кодек транзиті';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Тек AVR немесе HDMI қабылдағышыңыз қолдайтын пішімдерді қосыңыз.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 транзиті';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core транзиті';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA транзиті';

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
  String get settingsAudioTrueHdPassthrough => 'TrueHD транзиті';

  @override
  String get settingsDetectedAudioCapabilities =>
      'Анықталған аудио мүмкіндіктері';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Орындалу кезіндегі мүмкіндіктер туралы дерек әзірге жоқ.';

  @override
  String get settingsAudioRouteLabel => 'Бағыт';

  @override
  String get settingsAudioDecodeLabel => 'Декодтау';

  @override
  String get settingsAudioPassthroughLabel => 'Транзит';

  @override
  String get settingsAudioHdRoute => 'HD аудио бағыты';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Динамик';

  @override
  String get settingsAudioRouteHeadphones => 'Құлаққап';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count арна PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Диагностика';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Бейне деңгейі';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Бейне ауқымы';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Субтитр кодегі';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Рұқсат етілген аудиокодектер';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'HLS MPEG-TS аудиокодектері';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'HLS fMP4 аудиокодектері';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'audio-spdif транзиті';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute =>
      'Белсенді аудио бағыты';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Бағыттың HD аудио қолдауы';

  @override
  String get nightMode => 'Түнгі режим';

  @override
  String get compressDynamicRange => 'Динамикалық диапазонды қысу';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'Жетілдірілген mpv';

  @override
  String get enableCustomMpvConf => 'Custom mpv.conf мүмкіндігін қосыңыз';

  @override
  String get applyMpvConfBeforePlayback =>
      'Ойнату басталғанға дейін пайдаланушы көрсеткен mpv.conf файлын қолданыңыз';

  @override
  String get unsafeAdvancedMpvOptions => 'Қауіпті кеңейтілген mpv опциялары';

  @override
  String get unsafeMpvOptionsDescription =>
      'mpv опцияларының кеңірек жинағына рұқсат етіңіз. Ойнату әрекетін бұзуы мүмкін.';

  @override
  String get hardwareDecoding => 'Аппараттық құралдарды декодтау';

  @override
  String get hardwareDecodingSubtitle =>
      'Өнімділікті жақсартуы мүмкін, бірақ кейбір құрылғыларда ойнату мәселелерін тудыруы мүмкін.';

  @override
  String get nextUpAndQueuing => 'Келесі және кезек';

  @override
  String get nextUpDisplay => 'Келесі дисплей';

  @override
  String get extended => 'Ұзартылған';

  @override
  String get minimal => 'Минималды';

  @override
  String get nextUpTimeout => 'Келесі күту уақыты';

  @override
  String secondsValue(int value) {
    return '$value с';
  }

  @override
  String get mediaQueuing => 'БАҚ кезегі';

  @override
  String get autoQueueNextEpisodes =>
      'Келесі эпизодтарды автоматты түрде кезекке қою';

  @override
  String get stillWatchingPrompt => 'Сұрау әлі де қаралуда';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes эпизодтан / $hours сағаттан кейін';
  }

  @override
  String get resumeAndSkip => 'Жалғастыру және өткізіп жіберу';

  @override
  String get resumeRewind => 'Артқа айналдыруды жалғастыру';

  @override
  String get unpauseRewind => 'Артқа айналдыруды тоқтату';

  @override
  String get fiveSeconds => '5 секунд';

  @override
  String get tenSeconds => '10 секунд';

  @override
  String get fifteenSeconds => '15 секунд';

  @override
  String get thirtySeconds => '30 секунд';

  @override
  String get skipBackLength => 'Артқа ұзындықты өткізіп жіберу';

  @override
  String get skipForwardLength => 'Алға ұзындықты өткізіп жіберу';

  @override
  String get customMpvConfPath => 'Теңшелетін mpv.conf жолы';

  @override
  String get notSetMpvConf =>
      'Орнатылмаған. Moon TV қолданба/деректер қалталарында әдепкі mpv.conf файлын қолданып көреді.';

  @override
  String get selectMpvConf => 'mpv.conf таңдаңыз';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Мәнер параметрлері (өлшем, түс, офсет) мәтінге негізделген субтитрлерге (SRT, VTT, TTML) қолданылады. ASS/SSA субтитрлері \"ASS/SSA Direct Play\" өшірілмейінше, өздерінің кірістірілген стилін пайдаланады. Растрлық субтитрлерді (PGS, DVB, VobSub) қайта стильдеу мүмкін емес.';

  @override
  String get defaultSubtitleLanguage => 'Әдепкі субтитр тілі';

  @override
  String get defaultToNoSubtitles => 'Әдепкі бойынша Субтитрлер жоқ';

  @override
  String get turnOffSubtitlesByDefault =>
      'Әдепкі бойынша субтитрлерді өшіріңіз';

  @override
  String get subtitleSize => 'Субтитр өлшемі';

  @override
  String get textFillColor => 'Мәтінді толтыру түсі';

  @override
  String get backgroundColor => 'Фон түсі';

  @override
  String get textStrokeColor => 'Мәтін штрих түсі';

  @override
  String get subtitleCustomization => 'Субтитрді теңшеу';

  @override
  String get subtitleCustomizationDescription => 'Субтитр көрінісін реттеңіз';

  @override
  String get subtitleMode => 'Субтитр режимі';

  @override
  String get subtitleModeFlagged => 'Белгіленген';

  @override
  String get subtitleModeAlways => 'Әрқашан';

  @override
  String get subtitleModeForeign => 'Шет тіліндегі';

  @override
  String get subtitleModeForced => 'Мәжбүрлі';

  @override
  String get subtitleModeFlaggedDescription =>
      'Медиафайл метадеректерінде «default» немесе «forced» деп белгіленген тректерді ойнатады.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Бейне басталған сайын субтитрлерді автоматты түрде жүктеп көрсетеді.';

  @override
  String get subtitleModeForeignDescription =>
      'Әдепкі аудиотрек шет тілінде болса, субтитрлерді автоматты түрде қосады.';

  @override
  String get subtitleModeForcedDescription =>
      'Тек метадеректерде forced деп белгіленген субтитрлерді жүктейді.';

  @override
  String get subtitleModeNoneDescription =>
      'Субтитрлерді автоматты жүктеуді толығымен өшіреді.';

  @override
  String get fallbackSubtitleLanguage => 'Резервтік субтитр тілі';

  @override
  String get subtitleStream => 'Субтитр ағыны';

  @override
  String get subtitlePreviewText =>
      'Жылдам қоңыр түлкі жалқау иттің үстінен секіреді';

  @override
  String get verticalOffset => 'Тік ығысу';

  @override
  String get pgsDirectPlay => 'PGS тікелей ойнату';

  @override
  String get directPlayPgsSubtitles => 'PGS субтитрлерін тікелей ойнату';

  @override
  String get assSsaDirectPlay => 'ASS/SSA тікелей ойнату';

  @override
  String get directPlayAssSsaSubtitles => 'ASS/SSA субтитрлерін тікелей ойнату';

  @override
  String get white => 'Ақ';

  @override
  String get black => 'Қара';

  @override
  String get yellow => 'Сары';

  @override
  String get green => 'Жасыл';

  @override
  String get cyan => 'Көгілдір';

  @override
  String get red => 'Қызыл';

  @override
  String get transparent => 'Мөлдір';

  @override
  String get semiTransparentBlack => 'Жартылай мөлдір қара';

  @override
  String get global => 'Ғаламдық';

  @override
  String get desktop => 'Жұмыс үстелі';

  @override
  String get mobile => 'Ұялы';

  @override
  String get tv => 'теледидар';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile профилінің параметрлері жүктелді.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile профилінің параметрлерін жүктеу мүмкін болмады.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Жергілікті параметрлер $profile профиліне синхрондалды.';
  }

  @override
  String get customizationProfile => 'Теңшеу профилі';

  @override
  String get customizationProfileDescription =>
      'Жүктеу, өңдеу және синхрондау үшін профильді таңдаңыз. Құрылғы профилі оны қайта анықтамайынша, ғаламдық барлық жерде қолданылады. Жасыл нүкте ағымдағы құрылғы профилін белгілейді.';

  @override
  String get loadProfile => 'Профильді жүктеңіз';

  @override
  String get syncing => 'Синхрондалуда...';

  @override
  String get syncToProfile => 'Профильге синхрондау';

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
  String get profileSyncHidden => 'Профильді синхрондау жасырын';

  @override
  String get enablePluginSyncDescription =>
      'Профильді басқару элементтерін осы жерде көрсету үшін Плагин параметрлерінде Сервер плагинін синхрондауды қосыңыз.';

  @override
  String get quality => 'Сапасы';

  @override
  String get defaultDownloadQuality => 'Әдепкі жүктеп алу сапасы';

  @override
  String get network => 'Желі';

  @override
  String get wifiOnlyDownloads => 'Тек WiFi жүктеп алулар';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Жүктеулерді серверде көрсету';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Сервер әкімшісіне басқару тақтасында транскодталған жүктеулеріңізді көруге рұқсат ету';

  @override
  String get onlyDownloadOnWifi =>
      'WiFi желісіне қосылған кезде ғана жүктеп алыңыз';

  @override
  String get storage => 'Сақтау';

  @override
  String get storageUsed => 'Қолданылатын сақтау орны';

  @override
  String get manage => 'Басқару';

  @override
  String get calculating => 'Есептелуде...';

  @override
  String get downloadLocation => 'Орын жүктеп алыңыз';

  @override
  String get defaultLabel => 'Әдепкі';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Жүктеулер қалтасына сақтаңыз';

  @override
  String get downloadsVisibleToOtherApps =>
      'Жүктеулер/MoonTV, басқа қолданбаларға көрінеді';

  @override
  String get dangerZone => 'Қауіпті аймақ';

  @override
  String get clearAllDownloads => 'Барлық жүктеп алынғандарды өшіріңіз';

  @override
  String get original => 'Түпнұсқа';

  @override
  String get changeDownloadLocation => 'Жүктеп алу орнын өзгерту';

  @override
  String get changeDownloadLocationDescription =>
      'Жаңа жүктеп алынғандар таңдалған қалтаға сақталады. Бар жүктеп алынған файлдар ағымдағы орнында қалады және оларды Жад параметрлерінен басқаруға болады.';

  @override
  String get confirm => 'Растау';

  @override
  String get cannotWriteToFolder =>
      'Таңдалған қалтаға жазу мүмкін емес. Басқа орынды таңдаңыз немесе сақтау рұқсаттарын беріңіз.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Жүктеулер қалтасына сақтау керек пе?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Жүктеп алынған медиа құрылғыңыздағы Жүктеулер/MoonTV ішіне сақталады. Бұл файлдар галерея немесе музыка ойнатқышы сияқты басқа қолданбаларға көрінеді.\n\nБар жүктеп алынған файлдар ағымдағы орнында қалады.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Қосу';

  @override
  String get clearAllDownloadsWarning =>
      'Бұл барлық жүктеп алынған медианы жояды және оны кері қайтару мүмкін емес.';

  @override
  String get clearAll => 'Барлығын өшіру';

  @override
  String get navigationStyle => 'Навигация стилі';

  @override
  String get topBar => 'Жоғарғы жолақ';

  @override
  String get leftSidebar => 'Сол жақ бүйірлік тақта';

  @override
  String get showShuffleButton => 'Араластыру түймешігін көрсету';

  @override
  String get showGenresButton => 'Жанрларды көрсету түймесі';

  @override
  String get showFavoritesButton => 'Таңдаулыларды көрсету түймесі';

  @override
  String get showLibrariesInToolbar =>
      'Құралдар тақтасында кітапханаларды көрсету';

  @override
  String get navbarAlwaysExpanded =>
      'Навигация жолағының белгілері әрқашан жайылсын';

  @override
  String get showSeerrButton => '«Ашу» түймесін көрсету';

  @override
  String get navbarOpacity => 'Шарлау тақтасының мөлдірлігі';

  @override
  String get navbarColor => 'Шарлау тақтасының түсі';

  @override
  String get gray => 'Сұр';

  @override
  String get darkBlue => 'Қою көк';

  @override
  String get purple => 'Күлгін';

  @override
  String get teal => 'Қызғылт';

  @override
  String get navy => 'Әскери-теңіз күштері';

  @override
  String get charcoal => 'Көмір';

  @override
  String get brown => 'Қоңыр';

  @override
  String get darkRed => 'Қою қызыл';

  @override
  String get darkGreen => 'Қою жасыл';

  @override
  String get slate => 'Шифер';

  @override
  String get indigo => 'Индиго';

  @override
  String get libraryDisplay => 'Кітапхана дисплейі';

  @override
  String get posterSize => 'Постер өлшемі';

  @override
  String get extraLarge => 'Өте үлкен';

  @override
  String get imageType => 'Кескін түрі';

  @override
  String get posterLabel => 'Постер';

  @override
  String get thumbnailLabel => 'Нобай';

  @override
  String get bannerLabel => 'Баннер';

  @override
  String get overridePerLibrarySettings =>
      'Әр кітапхана параметрлерін қайта анықтау';

  @override
  String get applyImageTypeToAllLibraries =>
      'Кескін түрін барлық кітапханаларға қолданыңыз';

  @override
  String get multiServerLibraries => 'Көп серверлік кітапханалар';

  @override
  String get showLibrariesFromAllServers =>
      'Барлық қосылған серверлерден кітапханаларды көрсету';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Қалта көрінісін қосыңыз';

  @override
  String get showFolderBrowsingOption => 'Қалтаны шолу опциясын көрсету';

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
  String get groupItemsIntoCollections => 'Элементтерді жинақтарға топтау';

  @override
  String get hideCollectionAssociatedItems =>
      'Кітапханаларды шолу кезінде жинаққа байланысты элементтерді жасыру';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Кітапхананы топтау туралы ескертпе';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Бұл параметрді пайдалану үшін сервердегі кітапхананың «Көрсету» параметрлерінде «Фильмдерді жинақтарға топтау» және/немесе «Сериалдарды жинақтарға топтау» параметрлерінің қосулы екеніне көз жеткізіңіз.';

  @override
  String get libraryVisibility => 'Кітапхананың көрінуі';

  @override
  String get libraryVisibilityDescription =>
      'Әрбір кітапхананың басты бетінің көріну мүмкіндігін ауыстырып-қосқыш. Өзгерістердің күшіне енуі үшін Moon TV қолданбасын қайта іске қосыңыз.';

  @override
  String get showInNavigation => 'Навигацияда көрсету';

  @override
  String get showInLatestMedia => 'Соңғы медиада көрсету';

  @override
  String get sourceLibraries => 'Бастапқы кітапханалар';

  @override
  String get unknown => 'Белгісіз';

  @override
  String get sourceCollections => 'Бастапқы жинақтар';

  @override
  String get excludedGenres => 'Шығарылған жанрлар';

  @override
  String get selectAll => 'Барлығын таңдаңыз';

  @override
  String itemsSelected(int count) {
    return '$count таңдалды';
  }

  @override
  String get mediaBar => 'Медиа жолағы';

  @override
  String get mediaSources => 'БАҚ көздері';

  @override
  String get behavior => 'Мінез-құлық';

  @override
  String get seconds => 'секунд';

  @override
  String get localPreviews => 'Жергілікті алдын ала қараулар';

  @override
  String get localPreviewsDescription =>
      'Трейлер, медиа және аудио алдын ала қарауды конфигурациялаңыз.';

  @override
  String get mediaBarMode => 'Медиа жолақ стилі';

  @override
  String get mediaBarModeDescription =>
      'Түрлі медиа жолақ мәнерлерінің бірін таңдаңыз немесе медиа жолағын өшіріңіз';

  @override
  String get mediaBarModeMoonfin => 'Классикалық';

  @override
  String get mediaBarModeMakd => 'МакД';

  @override
  String get mediaBarModeOff => 'Өшірулі';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Медиа жолағын қосыңыз';

  @override
  String get showFeaturedContentSlideshow =>
      'Үйде таңдаулы мазмұн слайдшоуын көрсету';

  @override
  String get contentType => 'Мазмұн түрі';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Фильмдер мен телешоулар';

  @override
  String get moviesOnly => 'Тек фильмдер';

  @override
  String get tvShowsOnly => 'Тек телешоулар';

  @override
  String get itemCount => 'Элемент саны';

  @override
  String get noneSelected => 'Ешқайсысы таңдалмаған';

  @override
  String get noneExcluded => 'Ешқайсысы алынып тасталмаған';

  @override
  String get autoAdvance => 'Автоматты алға жылжыту';

  @override
  String get autoAdvanceSlides => 'Келесі слайдқа автоматты түрде жылжытыңыз';

  @override
  String get autoAdvanceInterval => 'Автоматты ілгерілету аралығы';

  @override
  String get trailerPreview => 'Трейлерді алдын ала қарау';

  @override
  String get autoPlayTrailers =>
      '3 секундтан кейін медиа жолағында трейлерлерді автоматты түрде ойнату';

  @override
  String get trailerAudio => 'Трейлер дыбысы';

  @override
  String get enableTrailerAudio =>
      'Медиажолақтағы трейлерлер үшін дыбысты қосу';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'Эпизодты алдын ала қарау';

  @override
  String get mediaPreview => 'Медиа алдын ала қарау';

  @override
  String get episodePreviewDescription =>
      'Фокусталған, меңзердегі немесе ұзақ басылған карталарда 30 секундтық кірістірілген алдын ала қарауды ойнатыңыз';

  @override
  String get mediaPreviewDescription =>
      'Фокусталған, жылжытылған немесе ұзақ басылған карталарда 30 секундтық кірістірілген алдын ала қарауды ойнатыңыз';

  @override
  String get previewAudio => 'Аудионы алдын ала қарау';

  @override
  String get enablePreviewAudio =>
      'Трейлер мен эпизодты алдын ала қарау үшін дыбысты қосыңыз';

  @override
  String get latestMedia => 'Соңғы БАҚ';

  @override
  String get recentlyReleased => 'Жақында шығарылған';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Менің медиам';

  @override
  String get myMediaSmall => 'Менің медиам (шағын)';

  @override
  String get continueWatching => 'Көруді жалғастыру';

  @override
  String get resumeAudio => 'Аудионы жалғастыру';

  @override
  String get resumeBooks => 'Түйіндеме кітаптары';

  @override
  String get activeRecordings => 'Белсенді жазбалар';

  @override
  String get nextUp => 'Келесі';

  @override
  String get playlists => 'Ойнату тізімдері';

  @override
  String get liveTV => 'Тікелей теледидар';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Үй бөлімдері';

  @override
  String get resetToDefaults => 'Әдепкі мәндерге қайта орнату';

  @override
  String get homeRowPosterSize => 'Негізгі қатардағы постер өлшемі';

  @override
  String get perRowImageTypeSelection => 'Әр жолдағы кескін түрін таңдау';

  @override
  String get configureImageTypeForEachRow =>
      'Әрбір қосылған басты жол үшін кескін түрін конфигурациялаңыз';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Біріктіру «Көруді жалғастыру» және «Келесі';

  @override
  String get combineBothRows => 'Екі жолды бір үй бөліміне біріктіріңіз';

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
  String get fullScreenRows => 'Жайылған негізгі бет жолдары';

  @override
  String get fullScreenRowsDescription =>
      'Негізгі бет жолдарын әр экранға бір жолмен шектеу';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Әр жолдағы кескін түрі';

  @override
  String get perRowSettings => 'Әр жол параметрлері';

  @override
  String get autoLogin => 'Автоматты түрде кіру';

  @override
  String get lastUser => 'Соңғы пайдаланушы';

  @override
  String get currentUser => 'Ағымдағы пайдаланушы';

  @override
  String get alwaysAuthenticate => 'Әрқашан аутентификация';

  @override
  String get requirePasswordWithToken =>
      'Сақталған таңбалауыш болса да құпия сөзді талап етіңіз';

  @override
  String get confirmExit => 'Шығуды растау';

  @override
  String get showConfirmationBeforeExiting =>
      'Шығу алдында растауды көрсетіңіз';

  @override
  String get blockContentWithRatings =>
      'Келесі рейтингтері бар мазмұнды блоктау:';

  @override
  String get noContentRatingsFound =>
      'Бұл серверде әлі мазмұн рейтингтері табылмады.';

  @override
  String get couldNotLoadServerRatings =>
      'Сервер рейтингтерін жүктеу мүмкін болмады. Тек сақталған рейтингтерді көрсету.';

  @override
  String get couldNotRefreshRatings =>
      'Серверден бағалауларды жаңарту мүмкін болмады. Сақталған рейтингтер көрсетілуде.';

  @override
  String get enablePinCode => 'PIN кодын қосыңыз';

  @override
  String get requirePinToAccess =>
      'Тіркелгіңізге кіру үшін PIN кодын талап етіңіз';

  @override
  String get changePin => 'PIN кодын өзгерту';

  @override
  String get setNewPinCode => 'Жаңа PIN кодын орнатыңыз';

  @override
  String get removePin => 'PIN кодын жою';

  @override
  String get removePinProtection => 'PIN кодты қорғауды алып тастаңыз';

  @override
  String get screensaver => 'Скринсейвер';

  @override
  String get inAppScreensaver => 'Қолданба ішіндегі скринсейвер';

  @override
  String get enableBuiltInScreensaver =>
      'Кірістірілген экран сақтағышын қосыңыз';

  @override
  String get mode => 'Режим';

  @override
  String get libraryArt => 'Кітапхана өнері';

  @override
  String get logo => 'Логотип';

  @override
  String get clock => 'Сағат';

  @override
  String get timeout => 'Үзіліс';

  @override
  String minutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String get dimmingLevel => 'Күңгірттеу деңгейі';

  @override
  String get maxAgeRating => 'Максималды жас рейтингі';

  @override
  String get any => 'Кез келген';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Жас рейтингін талап етеді';

  @override
  String get onlyShowRatedContent => 'Тек бағаланған мазмұнды көрсетіңіз';

  @override
  String get showClock => 'Сағатты көрсету';

  @override
  String get displayClockDuringScreensaver =>
      'Скринсейвер кезінде сағатты көрсету';

  @override
  String get clockModeStatic => 'Тұрақты';

  @override
  String get clockModeBouncing => 'Секіретін';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (сыншылар)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (аудитория)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Метакритикалық';

  @override
  String get metacriticUser => 'Metacritic (пайдаланушы)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Қауымдастық рейтингі';

  @override
  String get ratings => 'Рейтингтер';

  @override
  String get additionalRatings => 'Қосымша рейтингтер';

  @override
  String get showMdbListAndTmdbRatings =>
      'MDBList және TMDB рейтингтерін көрсету';

  @override
  String get ratingLabels => 'Бағалау белгілері';

  @override
  String get showLabelsNextToIcons =>
      'Бағалау белгішелерінің жанында белгілерді көрсетіңіз';

  @override
  String get ratingBadges => 'Баға белгілері';

  @override
  String get showDecorativeBadges =>
      'Бағалардың артында сәндік белгілерді көрсетіңіз';

  @override
  String get episodeRatings => 'Эпизод рейтингтері';

  @override
  String get showRatingsOnEpisodes =>
      'Жеке эпизодтар бойынша рейтингтерді көрсету';

  @override
  String get ratingSources => 'Бағалау көздері';

  @override
  String get ratingSourcesDescription =>
      'Қолданбада көрсетілген бағалау көздерін қосыңыз және қайта реттеңіз';

  @override
  String get pluginLabel => 'Moonbase плагині';

  @override
  String get pluginDetected => 'Плагин анықталды';

  @override
  String get pluginNotDetected => 'Плагин анықталмады';

  @override
  String get pluginDetectedDescription =>
      'Сервер плагині анықталды. Синхрондау плагин бірінші рет табылған кезде автоматты түрде қосылады.';

  @override
  String get pluginNotDetectedDescription =>
      'Сервер плагині қазір анықталмаған. Жергілікті параметрлер әлі де өздерінің сақталған мәндерін немесе кірістірілген әдепкі параметрлерді пайдаланады.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nНұсқасы: $version';
  }

  @override
  String get availableServices => 'Қолжетімді қызметтер';

  @override
  String get serverPluginSync => 'Сервер плагиндерін синхрондау';

  @override
  String get syncSettingsWithPlugin =>
      'Параметрлерді сервер плагинімен синхрондаңыз';

  @override
  String get whatSyncControls => 'Қандай синхрондауды басқарады';

  @override
  String get syncControlsDescription =>
      'Синхрондау тек плагин қолдайтын параметрлердің серверге итерілуін және серверден алынуын басқарады. Профильді таңдау және профильді синхрондау әрекеттері плагинді синхрондау қосылған кезде Теңшеу параметрлерінде болады.';

  @override
  String get recentRequests => 'Соңғы сұраулар';

  @override
  String get recentlyAdded => 'Жақында қосылған';

  @override
  String get trending => 'Тренд';

  @override
  String get popularMovies => 'Танымал фильмдер';

  @override
  String get movieGenres => 'Фильм жанрлары';

  @override
  String get upcomingMovies => 'Алдағы фильмдер';

  @override
  String get studios => 'Студиялар';

  @override
  String get popularSeries => 'Танымал сериялар';

  @override
  String get seriesGenres => 'Серия жанрлары';

  @override
  String get upcomingSeries => 'Алдағы серия';

  @override
  String get networks => 'Желілер';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Ашу';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Жолдарды әдепкі мәндерге қайтарыңыз';

  @override
  String get enableSeerr => '«Ашу» бөлімін қосыңыз';

  @override
  String get showSeerrInNavigation =>
      'Навигацияда «Ашу» бөлімін көрсету (серверде баптау қажет)';

  @override
  String get seerrUnavailable =>
      'Қолжетімсіз, себебі серверде «Ашу» бөлімі өшірілген.';

  @override
  String get nsfwFilter => 'NSFW сүзгісі';

  @override
  String get hideAdultContent =>
      'Нәтижелерде ересектерге арналған мазмұнды жасыру';

  @override
  String get seerrNotificationsSection => 'Хабарландырулар';

  @override
  String get seerrNotifyNewRequestsTitle => 'Жаңа сұраныс хабарландырулары';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Біреу сұраныс жібергенде маған хабарлау';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Сұраныс жаңартулары';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Мақұлданды, қабылданбады және кітапханаңызға қосылды';

  @override
  String get seerrNotifyIssuesTitle => 'Мәселе жаңартулары';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Жаңа мәселелер, жауаптар және шешімдер';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'Кірген пайдаланушы: $username';
  }

  @override
  String get discoverRows => '«Ашу» беті';

  @override
  String get discoverRowsDescriptionPlugin =>
      '«Ашу» бетінде көрсетілетін жолдарды таңдаңыз. Ретін өзгерту үшін сүйреңіз. Сіздің ретіңіз басқа құрылғыларыңызда да сақталады.';

  @override
  String get discoverRowsDescription =>
      '«Ашу» бетінде көрсетілетін жолдарды таңдаңыз. Ретін өзгерту үшін сүйреңіз.';

  @override
  String get enabled => 'Қосылған';

  @override
  String get hidden => 'Жасырын';

  @override
  String get aboutTitle => 'туралы';

  @override
  String versionValue(String version) {
    return '$version нұсқасы';
  }

  @override
  String get openSourceLicenses => 'Ашық бастапқы лицензиялар';

  @override
  String get sourceCode => 'Бастапқы код';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Қазір жаңартуларды тексеріңіз';

  @override
  String get checksLatestDesktopRelease =>
      'Осы платформа үшін соңғы жұмыс үстелі шығарылымын тексереді';

  @override
  String get youAreUpToDate => 'Сіз жаңасыз.';

  @override
  String get couldNotCheckForUpdates =>
      'Дәл қазір жаңартуларды тексеру мүмкін емес.';

  @override
  String get noCompatibleUpdate =>
      'Бұл платформа үшін үйлесімді жаңарту бумасы табылмады.';

  @override
  String get updateChecksNotSupported =>
      'Бұл платформада жаңартуды тексеруге қолдау көрсетілмейді.';

  @override
  String get updateNotificationsDisabled =>
      'Жаңарту хабарландырулары өшірілген.';

  @override
  String get pleaseWaitBeforeChecking => 'Қайта тексермес бұрын күте тұрыңыз.';

  @override
  String get latestUpdateAlreadyShown => 'Соңғы жаңарту әлдеқашан көрсетілді.';

  @override
  String get updateAvailable => 'Жаңарту қолжетімді.';

  @override
  String updateAvailableVersion(String version) {
    return 'Жаңарту қолжетімді: v$version';
  }

  @override
  String get updateNotifications => 'Хабарландыруларды жаңарту';

  @override
  String get showWhenUpdatesAvailable =>
      'Жаңартулар қолжетімді болған кезде көрсету';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version қолжетімді';
  }

  @override
  String get readReleaseNotes => 'Шығарылым жазбаларын оқыңыз';

  @override
  String get downloadingUpdate => 'Жаңарту жүктеп алынуда...';

  @override
  String get updateDownloadFailed => 'Жаңарту жүктелмеді. Қайталап көріңіз.';

  @override
  String get openReleasesPage => 'Шығармалар бетін ашыңыз';

  @override
  String get navigation => 'Навигация';

  @override
  String get watchedIndicatorsBackdrops => 'Қаралған көрсеткіштер, фон';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Фокус түсі, қаралған индикаторлар, фон';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar стилі, құралдар тақтасының түймелері, сыртқы түрі';

  @override
  String get reorderToggleHomeRows =>
      'Бастапқы жолдардың ретін өзгертіңіз және ауыстырыңыз';

  @override
  String get featuredContentAppearance => 'Таңдаулы мазмұн, сыртқы түрі';

  @override
  String get posterSizeImageTypeFolderView =>
      'Постер өлшемі, сурет түрі, қалта көрінісі';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB және бағалау көздері';

  @override
  String get storageLimit => 'Сақтау шегі';

  @override
  String get noLimit => 'Шектеу жоқ';

  @override
  String gbValue(String value) {
    return '$value ГБ';
  }

  @override
  String mbValue(int value) {
    return '$value МБ';
  }

  @override
  String get imageCacheLimit => 'Кескін кэшінің шегі';

  @override
  String get clearImageCache => 'Кескін кэшін тазалау';

  @override
  String get imageCacheCleared => 'Кескін кэші тазаланды';

  @override
  String get clear => 'Тазалау';

  @override
  String get browse => 'Шолу';

  @override
  String get seerr => 'Ашу';

  @override
  String get noResults => 'Нәтиже жоқ';

  @override
  String get seerrAvailableStatus => 'Қол жетімді';

  @override
  String get seerrRequestedStatus => 'Сұралған';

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
    return 'Жүктелуде · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Импортталуда';

  @override
  String itemsCount(int count) {
    return '$count Элемент';
  }

  @override
  String get seerrSettings => '«Ашу» параметрлері';

  @override
  String get requestMore => 'Қосымша сұрау';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Сұраныс';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Сұраныстан бас тарту';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Moon TV ойынында ойнаңыз';

  @override
  String requestedByName(String name) {
    return 'Сұраған: $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Мақұлдау';

  @override
  String get declineAction => 'Бас тарту';

  @override
  String get similar => 'Ұқсас';

  @override
  String get recommendations => 'Ұсыныстар';

  @override
  String cancelRequestForTitle(String title) {
    return '«$title» сұранысы болдырылмасын ба?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '«$title» үшін $count сұраныс болдырылмасын ба?';
  }

  @override
  String get keep => 'Сақтау';

  @override
  String get itemNotFoundInLibrary =>
      'Элемент Moon TV кітапханасынан табылмады';

  @override
  String get errorSearchingLibrary => 'Кітапхананы іздеу қатесі';

  @override
  String budgetAmount(String amount) {
    return 'Бюджеті: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Табысы: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return '$type сұрау';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Сұраныс жіберу';

  @override
  String get allSeasons => 'Барлық маусымдар';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Қосымша опциялар';

  @override
  String get noServiceServersConfigured =>
      'Ешбір қызмет серверлері конфигурацияланбаған';

  @override
  String get server => 'Сервер';

  @override
  String get qualityProfile => 'Сапа профилі';

  @override
  String get rootFolder => 'Түбірлік қалта';

  @override
  String get showMore => 'Көбірек көрсету';

  @override
  String get appearances => 'Фильмография';

  @override
  String get crewSection => 'Экипаж';

  @override
  String ageValue(int age) {
    return 'жасы $age';
  }

  @override
  String get noRequests => 'Сұраныс жоқ';

  @override
  String get pendingStatus => 'Күтуде';

  @override
  String get declinedStatus => 'Қабылданбады';

  @override
  String get partiallyAvailable => 'Ішінара қол жетімді';

  @override
  String get downloadingStatus => 'Жүктеп алынуда';

  @override
  String get approvedStatus => 'Бекітілді';

  @override
  String get notRequestedStatus => 'Сұралған жоқ';

  @override
  String get blocklistedStatus => 'Тізімге тыйым салынған';

  @override
  String get deletedStatus => 'Жойылды';

  @override
  String get failedStatus => 'Сәтсіз';

  @override
  String get processingStatus => 'Өңделуде';

  @override
  String modifiedByName(String name) {
    return 'Өзгерткен: $name';
  }

  @override
  String get completedStatus => 'Аяқталды';

  @override
  String get requestErrorDuplicate => 'Бұл атау бұрын сұралған';

  @override
  String get requestErrorQuota => 'Сұраныс шегіне жетті';

  @override
  String get requestErrorBlocklisted => 'Бұл атау бұғаттау тізімінде';

  @override
  String get requestErrorNoSeasons => 'Сұрауға маусым қалмады';

  @override
  String get requestErrorPermission => 'Бұл сұранысты жасауға рұқсатыңыз жоқ';

  @override
  String get seerrRequestsTitle => 'Сұраныстар';

  @override
  String get seerrIssuesTitle => 'Мәселелер';

  @override
  String get sortNewest => 'Ең жаңа';

  @override
  String get sortLastModified => 'Соңғы өзгертілген';

  @override
  String get noIssues => 'Мәселе жоқ';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$limit фильм сұранысының $remaining қалды';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$limit маусым сұранысының $remaining қалды';
  }

  @override
  String partOfCollectionName(String name) {
    return '$name құрамында';
  }

  @override
  String get viewCollection => 'Жинақты ашу';

  @override
  String get requestCollection => 'Жинақты сұрау';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total фильм · $available қолжетімді';
  }

  @override
  String requestMoviesCount(int count) {
    return '$count фильм сұрау';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$total ішінен $current сұралуда...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count фильм сұралды';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$total фильмнің $ok сұралды';
  }

  @override
  String get collectionAllRequested =>
      'Барлық фильмдер қолжетімді немесе сұралып қойған';

  @override
  String get reportIssue => 'Мәселе туралы хабарлау';

  @override
  String get issueTypeVideo => 'Бейне';

  @override
  String get issueTypeAudio => 'Аудио';

  @override
  String get whatsWrong => 'Не дұрыс емес?';

  @override
  String get allEpisodes => 'Барлық эпизодтар';

  @override
  String get episode => 'Эпизод';

  @override
  String get openStatus => 'Ашық';

  @override
  String get resolvedStatus => 'Шешілді';

  @override
  String get resolveAction => 'Шешу';

  @override
  String get reopenAction => 'Қайта ашу';

  @override
  String reportedByName(String name) {
    return 'Хабарлаған: $name';
  }

  @override
  String commentsCount(int count) {
    return '$count пікір';
  }

  @override
  String get addComment => 'Пікір қосу';

  @override
  String get deleteIssueConfirm => 'Бұл мәселе жойылсын ба?';

  @override
  String get submitReport => 'Хабарламаны жіберу';

  @override
  String get tmdbScore => 'TMDB ұпайы';

  @override
  String get releaseDateLabel => 'Шығарылған күні';

  @override
  String get firstAirDateLabel => 'Алғашқы эфир күні';

  @override
  String get revenueLabel => 'Кіріс';

  @override
  String get runtimeLabel => 'Орындалу уақыты';

  @override
  String get budgetLabel => 'Бюджет';

  @override
  String get originalLanguageLabel => 'Түпнұсқа тілі';

  @override
  String get seasonsLabel => 'Маусымдар';

  @override
  String get episodesLabel => 'Эпизодтар';

  @override
  String get access => 'Қол жеткізу';

  @override
  String get add => 'Қосу';

  @override
  String get address => 'Мекенжай';

  @override
  String get analytics => 'Аналитика';

  @override
  String get catalog => 'Каталог';

  @override
  String get content => 'Мазмұны';

  @override
  String get copy => 'Көшіру';

  @override
  String get create => 'Жасау';

  @override
  String get disable => 'Өшіру';

  @override
  String get done => 'Дайын';

  @override
  String get edit => 'Өңдеу';

  @override
  String get encoding => 'Кодтау';

  @override
  String get error => 'Қате';

  @override
  String get forward => 'Алға';

  @override
  String get general => 'Жалпы';

  @override
  String get go => 'Бар';

  @override
  String get install => 'Орнату';

  @override
  String get installed => 'Орнатылған';

  @override
  String get interval => 'Интервал';

  @override
  String get name => 'Аты';

  @override
  String get networking => 'Желі құру';

  @override
  String get next => 'Келесі';

  @override
  String get path => 'Жол';

  @override
  String get paused => 'Кідіртілді';

  @override
  String get permissions => 'Рұқсаттар';

  @override
  String get play => 'Ойнату';

  @override
  String get pause => 'Кідірту';

  @override
  String get processing => 'Өңдеу';

  @override
  String get profile => 'Профиль';

  @override
  String get provider => 'Провайдер';

  @override
  String get refresh => 'Жаңарту';

  @override
  String get remote => 'Қашықтағы';

  @override
  String get rename => 'Атын өзгерту';

  @override
  String get revoke => 'Күшін жою';

  @override
  String get role => 'Рөл';

  @override
  String get root => 'Түбір';

  @override
  String get run => 'Жүгіру';

  @override
  String get search => 'Іздеу';

  @override
  String get select => 'таңдаңыз';

  @override
  String get send => 'Жіберу';

  @override
  String get sessions => 'Сеанстар';

  @override
  String get set => 'Орнату';

  @override
  String get status => 'Күй';

  @override
  String get stop => 'Тоқтату';

  @override
  String get streaming => 'Ағын';

  @override
  String get time => 'Уақыт';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Жою';

  @override
  String get up => 'Жоғары';

  @override
  String get update => 'Жаңарту';

  @override
  String get upload => 'Жүктеп салу';

  @override
  String get unmute => 'Дыбысты қосу';

  @override
  String get mute => 'Дыбысты өшіру';

  @override
  String get branding => 'Брендинг';

  @override
  String get adminDrawerDashboard => 'Бақылау тақтасы';

  @override
  String get adminDrawerAnalytics => 'Аналитика';

  @override
  String get adminDrawerSettings => 'Параметрлер';

  @override
  String get adminDrawerBranding => 'Брендинг';

  @override
  String get adminDrawerUsers => 'Пайдаланушылар';

  @override
  String get adminDrawerLibraries => 'Медиатекалар';

  @override
  String get adminDrawerDisplay => 'Көрсету';

  @override
  String get adminDrawerMetadata => 'Метадеректер';

  @override
  String get adminDrawerNfo => 'NFO параметрлері';

  @override
  String get adminDrawerTranscoding => 'Транскодтау';

  @override
  String get adminDrawerResume => 'Жалғастыру';

  @override
  String get adminDrawerStreaming => 'Ағын';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Құрылғылар';

  @override
  String get adminDrawerActivity => 'Белсенділік';

  @override
  String get adminDrawerNetworking => 'Желі құру';

  @override
  String get adminDrawerApiKeys => 'API кілттері';

  @override
  String get adminDrawerBackups => 'Сақтық көшірмелер';

  @override
  String get adminDrawerLogs => 'Журналдар';

  @override
  String get adminDrawerScheduledTasks => 'Жоспарланған тапсырмалар';

  @override
  String get adminDrawerPlugins => 'Плагиндер';

  @override
  String get adminDrawerRepositories => 'Репозиторийлер';

  @override
  String get adminDrawerLiveTv => 'Тікелей теледидар';

  @override
  String get adminExitTooltip => 'Әкімшіден шығыңыз';

  @override
  String get adminDashboardLoadFailed => 'Бақылау тақтасы жүктелмеді';

  @override
  String get adminMediaOverview => 'Бұқаралық ақпарат құралдарына шолу';

  @override
  String get adminMediaTotalsError =>
      'Сервер медиасының жиынтықтары жүктелмеді.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Бұл серверде қанша мазмұн бар екенін жылдам оқу.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Қолжетімді плагин жаңартулары: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Қайта іске қосуды қажет ететін плагиндер: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Орындалмаған жоспарлы тапсырмалар: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Соңғы ескерту/қате жазбалары: $count';
  }

  @override
  String get analyticsMediaDistribution => 'БАҚ тарату';

  @override
  String get analyticsVideoCodecs => 'Бейне кодектер';

  @override
  String get analyticsAudioCodecs => 'Аудио кодектер';

  @override
  String get analyticsContainers => 'Контейнерлер';

  @override
  String get analyticsTopGenres => 'Үздік жанрлар';

  @override
  String get analyticsReleaseYears => 'Шығарылған жылдар';

  @override
  String get analyticsContentRatings => 'Мазмұн рейтингтері';

  @override
  String get analyticsRuntimeBuckets => 'Орындау уақыты шелектері';

  @override
  String get analyticsFileFormats => 'Файл пішімдері';

  @override
  String get analyticsNoData => 'Деректер жоқ.';

  @override
  String get adminServerInfo => 'Сервер ақпараты';

  @override
  String get adminRestartPending => 'Қайта бастау Күтуде';

  @override
  String get adminServerPaths => 'Сервер жолдары';

  @override
  String get adminServerActions => 'Сервер әрекеттері';

  @override
  String get adminRestartServer => 'Серверді қайта іске қосыңыз';

  @override
  String get adminShutdownServer => 'Серверді өшіру';

  @override
  String get adminScanLibraries => 'Кітапханаларды сканерлеу';

  @override
  String get adminLibraryScanStarted => 'Кітапхананы сканерлеу басталды';

  @override
  String errorGeneric(String error) {
    return 'Қате: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Серверді қайта жүктеу орындалуда';

  @override
  String get adminServerRebootMessage =>
      'Сервер қайта жүктелуде, Moon TV қайта іске қосыңыз';

  @override
  String get adminActiveSessions => 'Белсенді сессиялар';

  @override
  String get adminSessionsLoadFailed => 'Сеанстарды жүктеу сәтсіз аяқталды';

  @override
  String get adminNoActiveSessions => 'Белсенді сеанстар жоқ';

  @override
  String get adminRecentActivity => 'Соңғы әрекет';

  @override
  String get adminNoRecentActivity => 'Соңғы әрекет жоқ';

  @override
  String adminCommandFailed(String error) {
    return 'Пәрмен орындалмады: $error';
  }

  @override
  String get adminSendMessage => 'Хабар жіберу';

  @override
  String get adminMessageTextHint => 'Хабарлама мәтіні';

  @override
  String get adminSetVolume => 'Дыбыс деңгейін орнату';

  @override
  String get sessionPrev => 'Алдыңғы';

  @override
  String get sessionRewind => 'Артқа айналдыру';

  @override
  String get sessionForward => 'Алға айналдыру';

  @override
  String get sessionNext => 'Келесі';

  @override
  String get sessionVolumeDown => 'Том –';

  @override
  String get sessionVolumeUp => '+ том';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Қазір ойнатылады';

  @override
  String get volume => 'Дыбыс деңгейі';

  @override
  String get actions => 'Әрекеттер';

  @override
  String get videoCodec => 'Бейне кодек';

  @override
  String get audioCodec => 'Аудио кодек';

  @override
  String get hwAccel => 'Аппараттық үдету';

  @override
  String get completion => 'Аяқтау';

  @override
  String get direct => 'Тікелей';

  @override
  String get adminDisconnect => 'Ажырату';

  @override
  String get failedToLoad => 'Жүктелмеді';

  @override
  String get adminClearDates => 'Күндерді тазалау';

  @override
  String get adminActivitySeverityAll => 'Барлық деңгейлер';

  @override
  String get adminActivityDateRange => 'Күн ауқымы';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Әрекеттер журналын жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminNoActivityEntries => 'Әрекет жазбалары жоқ';

  @override
  String get adminEditDeviceName => 'Құрылғы атауын өңдеу';

  @override
  String get adminCustomName => 'Пайдаланушы аты';

  @override
  String get adminDeviceNameUpdated => 'Құрылғы атауы жаңартылды';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Құрылғыны жаңарту мүмкін болмады: $error';
  }

  @override
  String get adminDeleteDevice => 'Құрылғыны жою';

  @override
  String get adminDeviceDeleted => 'Құрылғы жойылды';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Құрылғыны жою мүмкін болмады: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return '«$name» құрылғысы жойылсын ба? Пайдаланушыға осы құрылғыда қайта кіру қажет болады.';
  }

  @override
  String get adminDeleteAllDevices => 'Барлық құрылғыны жою';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count құрылғы жойылсын ба? Тиісті пайдаланушыларға қайта кіру қажет болады. Ағымдағы құрылғыңызға әсер етпейді.';
  }

  @override
  String get adminDevicesDeletedAll => 'Құрылғылар жойылды';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Кейбір құрылғылар жойылды; $count құрылғыны жою мүмкін болмады.';
  }

  @override
  String get adminDevicesLoadFailed => 'Құрылғылар жүктелмеді';

  @override
  String get adminSearchDevices => 'Құрылғыларды іздеу';

  @override
  String get adminThisDevice => 'Бұл құрылғы';

  @override
  String get adminEditName => 'Атауды өңдеу';

  @override
  String get adminLibrariesLoadFailed => 'Кітапханалар жүктелмеді';

  @override
  String get adminNoLibraries => 'Бірде-бір кітапхана конфигурацияланбаған';

  @override
  String get adminScanAllLibraries => 'Барлық кітапханаларды сканерлеу';

  @override
  String get adminAddLibrary => 'Кітапхана қосу';

  @override
  String adminScanFailed(String error) {
    return 'Сканерлеуді бастау мүмкін болмады: $error';
  }

  @override
  String get adminRenameLibrary => 'Кітапхананың атын өзгерту';

  @override
  String get adminNewName => 'Жаңа атау';

  @override
  String adminLibraryRenamed(String name) {
    return 'Кітапхана «$name» деп өзгертілді';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Атын өзгерту мүмкін болмады: $error';
  }

  @override
  String get adminDeleteLibrary => 'Кітапхананы жою';

  @override
  String adminLibraryDeleted(String name) {
    return '«$name» кітапханасы жойылды';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Кітапхананы жою мүмкін болмады: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Жолды қосу мүмкін болмады: $error';
  }

  @override
  String get adminRemovePath => 'Жолды жою';

  @override
  String adminRemovePathConfirm(String path) {
    return '«$path» осы кітапханадан жойылсын ба?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Жолды жою мүмкін болмады: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Кітапхана опциялары сақталды';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Параметрлерді сақтау мүмкін болмады: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Кітапхана жүктелмеді';

  @override
  String get adminNoMediaPaths => 'Ешбір медиа жолы конфигурацияланбаған';

  @override
  String get adminAddPath => 'Жол қосу';

  @override
  String get adminBrowseFilesystem => 'Сервер файлдық жүйесін шолу:';

  @override
  String get adminSaveOptions => 'Параметрлерді сақтау';

  @override
  String get adminPreferredMetadataLanguage => 'Таңдаулы метадеректер тілі';

  @override
  String get adminMetadataLanguageHint => 'мысалы en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Метадеректер ел коды';

  @override
  String get adminMetadataCountryHint => 'мысалы АҚШ, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Жолдар';

  @override
  String get adminLibraryTabOptions => 'Параметрлер';

  @override
  String get adminLibraryTabDownloaders => 'Жүктеушілер';

  @override
  String get adminLibMetadataSavers => 'Метадеректерді сақтаушылар';

  @override
  String get adminLibSubtitleDownloaders => 'Субтитр жүктеушілері';

  @override
  String get adminLibLyricDownloaders => 'Ән мәтінін жүктеушілер';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Метадеректерді жүктеушілер: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Кескін көздері: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Бұл сервер кітапхананың осы түрі үшін жүктеушілер ұсынбайды.';

  @override
  String get adminLibrarySectionGeneral => 'Жалпы';

  @override
  String get adminLibrarySectionMetadata => 'Метадеректер';

  @override
  String get adminLibrarySectionEmbedded => 'Кірістірілген мәліметтер';

  @override
  String get adminLibrarySectionSubtitles => 'Субтитрлер';

  @override
  String get adminLibrarySectionImages => 'Кескіндер';

  @override
  String get adminLibrarySectionSeries => 'Сериалдар';

  @override
  String get adminLibrarySectionMusic => 'Музыка';

  @override
  String get adminLibrarySectionMovies => 'Фильмдер';

  @override
  String get adminLibRealtimeMonitor => 'Нақты уақыттағы бақылауды қосу';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Файл өзгерістерін анықтап, оларды автоматты түрде өңдеу.';

  @override
  String get adminLibArchiveMediaFiles =>
      'Архивтерді медиафайл ретінде қарастыру';

  @override
  String get adminLibEnablePhotos => 'Фотосуреттерді көрсету';

  @override
  String get adminLibSaveLocalMetadata => 'Мұқабаларды медиақалталарға сақтау';

  @override
  String get adminLibRefreshInterval => 'Метадеректерді автоматты жаңарту';

  @override
  String get adminLibRefreshNever => 'Ешқашан';

  @override
  String get adminLibDefault => 'Әдепкі';

  @override
  String get adminLibDisplayTitle => 'Көрсету';

  @override
  String get adminLibDisplaySection => 'Кітапхананы көрсету';

  @override
  String get adminLibFolderView =>
      'Қарапайым медиақалталарды көрсету үшін қалталар көрінісін пайдалану';

  @override
  String get adminLibSpecialsInSeasons =>
      'Арнайы шығарылымдарды шыққан маусымдарында көрсету';

  @override
  String get adminLibGroupMovies => 'Фильмдерді жинақтарға топтау';

  @override
  String get adminLibGroupShows => 'Сериалдарды жинақтарға топтау';

  @override
  String get adminLibExternalSuggestions =>
      'Ұсыныстарда сыртқы мазмұнды көрсету';

  @override
  String get adminLibDateAddedSection => 'Қосылған күн әрекеті';

  @override
  String get adminLibDateAddedLabel => 'Қосылған күнді мына көзден алу';

  @override
  String get adminLibDateAddedImport => 'Кітапханаға сканерленген күн';

  @override
  String get adminLibDateAddedFile => 'Файл жасалған күн';

  @override
  String get adminLibMetadataTitle => 'Метадеректер және кескіндер';

  @override
  String get adminLibMetadataLangSection => 'Қалаулы метадерек тілі';

  @override
  String get adminLibChaptersSection => 'Тараулар';

  @override
  String get adminLibDummyChapterDuration =>
      'Жасанды тараудың ұзақтығы (секунд)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Тараулары жоқ медиа үшін жасалатын тараулардың ұзақтығы. Өшіру үшін 0 мәнін қойыңыз.';

  @override
  String get adminLibChapterImageResolution =>
      'Тарау кескінінің ажыратымдылығы';

  @override
  String get adminLibNfoTitle => 'NFO параметрлері';

  @override
  String get adminLibNfoHelp =>
      'NFO метадеректері Kodi және ұқсас клиенттермен үйлесімді. Параметрлер NFO метадеректерін сақтайтын барлық кітапханаға қолданылады.';

  @override
  String get adminLibKodiUser =>
      'NFO файлдарында көру деректері сақталатын пайдаланушы';

  @override
  String get adminLibSaveImagePaths => 'Кескін жолдарын NFO файлдарында сақтау';

  @override
  String get adminLibPathSubstitution =>
      'NFO кескін жолдары үшін жолды алмастыруды қосу';

  @override
  String get adminLibExtraThumbs =>
      'extrafanart кескіндерін extrathumbs қалтасына көшіру';

  @override
  String get adminLibNone => 'Жоқ';

  @override
  String adminLibRefreshDays(int days) {
    return '$days күн';
  }

  @override
  String get adminLibEmbeddedTitles => 'Кірістірілген атауларды пайдалану';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Қосымшалар үшін кірістірілген атауларды пайдалану';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Кірістірілген эпизод мәліметтерін пайдалану';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Кірістірілген субтитрлерге рұқсат ету';

  @override
  String get adminLibEmbeddedAllowAll => 'Барлығына рұқсат ету';

  @override
  String get adminLibEmbeddedAllowText => 'Тек мәтіндік';

  @override
  String get adminLibEmbeddedAllowImage => 'Тек кескіндік';

  @override
  String get adminLibEmbeddedAllowNone => 'Жоқ';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Кірістірілген субтитрлер болса, жүктеуді өткізіп жіберу';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Аудиотрек жүктеу тіліне сәйкес келсе, жүктеуді өткізіп жіберу';

  @override
  String get adminLibRequirePerfectMatch =>
      'Субтитрлердің дәл сәйкестігін талап ету';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Субтитрлерді медиақалталарға сақтау';

  @override
  String get adminLibChapterImageExtraction => 'Тарау кескіндерін шығарып алу';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Кітапхананы сканерлеу кезінде тарау кескіндерін шығарып алу';

  @override
  String get adminLibTrickplayExtraction =>
      'trickplay кескіндерін шығарып алуды қосу';

  @override
  String get adminLibTrickplayDuringScan =>
      'Кітапхананы сканерлеу кезінде trickplay кескіндерін шығарып алу';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'trickplay кескіндерін медиақалталарға сақтау';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Бірнеше қалтаға таралған сериалдарды автоматты түрде біріктіру';

  @override
  String get adminLibSeasonZeroName => 'Нөлінші маусымның көрсетілетін атауы';

  @override
  String get adminLibLufsScan =>
      'Дыбысты қалыпқа келтіру үшін LUFS сканерлеуін қосу';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Стандартты емес орындаушылар тегін таңдау';

  @override
  String get adminLibAutoAddToCollection =>
      'Фильмдерді жинақтарға автоматты түрде қосу';

  @override
  String get adminLibraryNameRequired => 'Кітапхана атауы қажет';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Кітапхана жасау мүмкін болмады: $error';
  }

  @override
  String get adminLibraryName => 'Кітапхана аты';

  @override
  String get adminSelectedPaths => 'Таңдалған жолдар:';

  @override
  String get adminNoPathsAdded => 'Жолдар қосылмаған (кейінірек қосуға болады)';

  @override
  String get adminCreateLibrary => 'Кітапхана жасау';

  @override
  String get paths => 'Жолдар:';

  @override
  String get adminDisableUser => 'Пайдаланушыны өшіру';

  @override
  String get adminEnableUser => 'Пайдаланушыны қосыңыз';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name өшірілсін бе? Ол кіре алмайтын болады.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name қосылсын ба? Ол қайта кіре алатын болады.';
  }

  @override
  String adminUserDisabled(String name) {
    return '«$name» пайдаланушысы өшірілді';
  }

  @override
  String adminUserEnabled(String name) {
    return '«$name» пайдаланушысы қосылды';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Пайдаланушы саясатын жаңарту мүмкін болмады: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Пайдаланушыларды жүктеу мүмкін болмады';

  @override
  String get adminSearchUsers => 'Пайдаланушыларды іздеу';

  @override
  String get adminEditUser => 'Пайдаланушыны өңдеу';

  @override
  String get adminAddUser => 'Пайдаланушы қосу';

  @override
  String adminUserCreateFailed(String error) {
    return 'Пайдаланушы жасау мүмкін болмады: $error';
  }

  @override
  String get adminCreateUser => 'Пайдаланушы жасау';

  @override
  String get adminPasswordOptional => 'Құпия сөз (міндетті емес)';

  @override
  String get adminUsernameRequired => 'Пайдаланушы аты бос болмауы керек';

  @override
  String get adminNoProfileChanges => 'Сақталатын профиль өзгерістері жоқ';

  @override
  String get adminProfileSaved => 'Профиль сақталды';

  @override
  String adminSaveFailed(String error) {
    return 'Сақтау мүмкін болмады: $error';
  }

  @override
  String get adminPermissionsSaved => 'Рұқсаттар сақталды';

  @override
  String get adminPasswordsMismatch => 'Құпия сөздер сәйкес келмейді';

  @override
  String adminFailed(String error) {
    return 'Сәтсіз: $error';
  }

  @override
  String get adminUserLoadFailed => 'Пайдаланушы жүктелмеді';

  @override
  String get adminBackToUsers => 'Пайдаланушылар дегенге қайта келу';

  @override
  String get adminSaveProfile => 'Профильді сақтау';

  @override
  String get adminDeleteUser => 'Пайдаланушыны жою';

  @override
  String get admin => 'Админ';

  @override
  String get adminFullAccessWarning =>
      'Әкімшілер серверге толық қол жеткізе алады. Сақтықпен беріңіз.';

  @override
  String get administrator => 'Әкімші';

  @override
  String get adminHiddenUser => 'Жасырын пайдаланушы';

  @override
  String get disabled => 'Өшірілген';

  @override
  String get adminAllowMediaPlayback => 'Медиа ойнатуға рұқсат беріңіз';

  @override
  String get adminAllowAudioTranscoding =>
      'Дыбысты қайта кодтауға рұқсат етіңіз';

  @override
  String get adminAllowVideoTranscoding =>
      'Бейнені қайта кодтауға рұқсат беріңіз';

  @override
  String get adminAllowRemuxing => 'Ремукс жасауға рұқсат етіңіз';

  @override
  String get adminForceRemoteTranscoding =>
      'Қашықтағы дереккөзді қайта кодтауды мәжбүрлеу';

  @override
  String get adminAllowContentDeletion => 'Мазмұнды жоюға рұқсат беріңіз';

  @override
  String get adminAllowContentDownloading =>
      'Мазмұнды жүктеп алуға рұқсат беріңіз';

  @override
  String get adminAllowPublicSharing => 'Жалпыға ортақ бөлісуге рұқсат беріңіз';

  @override
  String get adminAllowRemoteControl =>
      'Басқа пайдаланушыларды қашықтан басқаруға рұқсат ету';

  @override
  String get adminAllowSharedDeviceControl =>
      'Ортақ құрылғыны басқаруға рұқсат етіңіз';

  @override
  String get adminAllowRemoteAccess => 'Қашықтан кіруге рұқсат беріңіз';

  @override
  String get adminRemoteBitrateLimit =>
      'Қашықтағы клиенттің бит жылдамдығының шегі (бит/с)';

  @override
  String get adminLeaveEmptyNoLimit => 'Шектеусіз бос қалдырыңыз';

  @override
  String get adminMaxActiveSessions => 'Максималды белсенді сеанстар';

  @override
  String get adminAllowLiveTvAccess =>
      'Тікелей теледидарға кіруге рұқсат беріңіз';

  @override
  String get adminAllowLiveTvManagement => 'Live TV басқаруына рұқсат беріңіз';

  @override
  String get adminAllowCollectionManagement =>
      'Коллекцияны басқаруға рұқсат етіңіз';

  @override
  String get adminAllowSubtitleManagement =>
      'Субтитрлерді басқаруға рұқсат беріңіз';

  @override
  String get adminAllowLyricManagement => 'Лириканы басқаруға рұқсат етіңіз';

  @override
  String get adminSavePermissions => 'Рұқсаттарды сақтау';

  @override
  String get adminEnableAllLibraryAccess =>
      'Барлық кітапханаларға кіру мүмкіндігін қосыңыз';

  @override
  String get adminSaveAccess => 'Access сақтау';

  @override
  String get adminChangePassword => 'Құпия сөзді өзгерту';

  @override
  String get adminNewPassword => 'Жаңа құпия сөз';

  @override
  String get adminConfirmPassword => 'Құпия сөзді Растау';

  @override
  String get adminSetPassword => 'Құпия сөзді орнату';

  @override
  String get adminResetPassword => 'Құпия сөзді қалпына келтіру';

  @override
  String get adminPasswordReset => 'Құпия сөзді қалпына келтіру';

  @override
  String get adminPasswordUpdated => 'Құпия сөз жаңартылды';

  @override
  String get adminUserSettings => 'Пайдаланушы параметрлері';

  @override
  String get adminLibraryAccess => 'Кітапханаға кіру';

  @override
  String get adminDeviceAndChannelAccess => 'Құрылғы мен арнаға кіру';

  @override
  String get adminEnableAllDevices =>
      'Барлық құрылғыларға кіру мүмкіндігін қосыңыз';

  @override
  String get adminEnableAllChannels => 'Барлық арналарға кіруді қосыңыз';

  @override
  String get adminParentalControl => 'Ата-ана бақылауы';

  @override
  String get adminMaxParentalRating => 'Рұқсат етілген ең жоғары жас шектеуі';

  @override
  String get adminMaxParentalRatingHint =>
      'Одан жоғары шектеуі бар мазмұн бұл пайдаланушыдан жасырылады.';

  @override
  String get adminParentalRatingNone => 'Жоқ';

  @override
  String get adminBlockUnratedItems =>
      'Шектеу туралы мәліметі жоқ немесе танылмаған элементтерді бұғаттау';

  @override
  String get adminUnratedBook => 'Кітаптар';

  @override
  String get adminUnratedChannelContent => 'Арналар';

  @override
  String get adminUnratedLiveTvChannel => 'Тікелей теледидар';

  @override
  String get adminUnratedMovie => 'Фильмдер';

  @override
  String get adminUnratedMusic => 'Музыка';

  @override
  String get adminUnratedTrailer => 'Трейлерлер';

  @override
  String get adminUnratedSeries => 'Сериалдар';

  @override
  String get adminAccessSchedules => 'Қатынау кестелері';

  @override
  String get adminAccessSchedulesHint =>
      'Қатынауға тек төмендегі кесте бойынша рұқсат ету. Кесте орнатылмаса, қатынауға күні бойы рұқсат етіледі.';

  @override
  String get adminAddSchedule => 'Кесте қосу';

  @override
  String get adminScheduleDay => 'Күн';

  @override
  String get adminScheduleStart => 'Басталуы';

  @override
  String get adminScheduleEnd => 'Аяқталуы';

  @override
  String get adminDayEveryday => 'Күн сайын';

  @override
  String get adminDayWeekday => 'Жұмыс күні';

  @override
  String get adminDayWeekend => 'Демалыс күні';

  @override
  String get adminDaySunday => 'Жексенбі';

  @override
  String get adminDayMonday => 'Дүйсенбі';

  @override
  String get adminDayTuesday => 'Сейсенбі';

  @override
  String get adminDayWednesday => 'Сәрсенбі';

  @override
  String get adminDayThursday => 'Бейсенбі';

  @override
  String get adminDayFriday => 'Жұма';

  @override
  String get adminDaySaturday => 'Сенбі';

  @override
  String get adminAllowedTags => 'Рұқсат етілген тегтер';

  @override
  String get adminAllowedTagsHint =>
      'Тек осы тегтері бар мазмұн көрсетіледі. Барлығына рұқсат ету үшін бос қалдырыңыз.';

  @override
  String get adminBlockedTags => 'Бұғатталған тегтер';

  @override
  String get adminBlockedTagsHint =>
      'Осы тегтері бар мазмұн бұл пайдаланушыдан жасырылады.';

  @override
  String get adminAddTag => 'Тег қосу';

  @override
  String get adminEnabledDevices => 'Қосылған құрылғылар';

  @override
  String get adminEnabledChannels => 'Қосылған арналар';

  @override
  String get adminAuthProvider => 'Аутентификация провайдері';

  @override
  String get adminPasswordResetProvider => 'Құпия сөзді ысыру провайдері';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Бұғаттауға дейінгі сәтсіз кіру әрекеттерінің ең көп саны';

  @override
  String get adminLoginAttemptsHint =>
      'Әдепкі мән үшін 0, бұғаттауды өшіру үшін -1 қойыңыз.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay қатынауы';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Топтар жасауға және оларға қосылуға рұқсат ету';

  @override
  String get adminSyncPlayJoin => 'Топтарға қосылуға рұқсат ету';

  @override
  String get adminSyncPlayNone => 'Қатынау жоқ';

  @override
  String get adminContentDeletionFolders => 'Мазмұнды жоюға рұқсат ету көзі';

  @override
  String get adminResetPasswordWarning =>
      'Бұл құпия сөзді жояды. Пайдаланушы парольсіз жүйеге кіре алады.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Сервер HTTP $status қайтарды';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return '$name жойылсын ба?';
  }

  @override
  String adminUserDeleted(String name) {
    return '«$name» пайдаланушысы жойылды';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Пайдаланушыны жою мүмкін болмады: $error';
  }

  @override
  String get adminCreateApiKey => 'API кілтін жасау';

  @override
  String get adminAppName => 'Қолданба атауы';

  @override
  String get adminApiKeyCreated => 'API кілті жасалды';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Кілт сәтті жасалды. Сервер таңбалауышты қайтармады. Сервер API кілттерін тексеріңіз.';

  @override
  String get adminKeyCopied => 'Перне алмасу буферіне көшірілді';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Кілт жасау мүмкін болмады: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Сервер жауабында кілт таңбалауышы жоқ';

  @override
  String get adminRevokeApiKey => 'API кілтін қайтарып алу';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name үшін кілт кері қайтарылсын ба?';
  }

  @override
  String get adminApiKeyRevoked => 'API кілті кері қайтарылды';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Кілтті кері қайтару мүмкін болмады: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API кілттері жүктелмеді';

  @override
  String get adminApiKeysTitle => 'API кілттері';

  @override
  String get adminCreateKey => 'Кілт жасау';

  @override
  String get adminNoApiKeys => 'API кілттері табылмады';

  @override
  String get adminUnknownApp => 'Белгісіз қолданба';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Токен: $token\\nЖасалды: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Сақтық көшірме жасау';

  @override
  String get adminBackupInclude => 'Сақтық көшірмеге не кіретінін таңдаңыз.';

  @override
  String get adminBackupDatabase => 'Дерекқор';

  @override
  String get adminBackupDatabaseAlways => 'Әрқашан қосылады';

  @override
  String get adminBackupMetadata => 'Метадеректер';

  @override
  String get adminBackupSubtitles => 'Субтитрлер';

  @override
  String get adminBackupTrickplay => 'Trickplay кескіндері';

  @override
  String get adminCreatingBackup => 'Сақтық көшірме жасалуда...';

  @override
  String get adminBackupCreated => 'Сақтық көшірме сәтті жасалды';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Сақтық көшірме жасау мүмкін болмады: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Сервер жауабында сақтық көшірме жолы жоқ';

  @override
  String adminBackupManifest(String name) {
    return 'Манифест: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Манифестті жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminConfirmRestore => 'Қалпына келтіруді растаңыз';

  @override
  String get adminRestoringBackup => 'Сақтық көшірме қалпына келтірілуде...';

  @override
  String adminRestoreFailed(String error) {
    return 'Сақтық көшірмеден қалпына келтіру мүмкін болмады: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Сақтық көшірмелер жүктелмеді';

  @override
  String get adminCreateBackup => 'Сақтық көшірме жасау';

  @override
  String get adminNoBackups => 'Сақтық көшірмелер табылмады';

  @override
  String get adminViewDetails => 'Мәліметтерді көру';

  @override
  String get restore => 'Қалпына келтіру';

  @override
  String get adminLogsLoadFailed => 'Сервер журналдарын жүктеу сәтсіз аяқталды';

  @override
  String get adminNoLogFiles => 'Ешбір журнал файлдары табылмады';

  @override
  String get adminLogCopied => 'Журнал алмасу буферіне көшірілді';

  @override
  String get adminSaveLogFile => 'Журнал файлын сақтаңыз';

  @override
  String adminSavedTo(String path) {
    return '$path орнына сақталды';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Файлды сақтау мүмкін болмады: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName жүктеу мүмкін болмады';
  }

  @override
  String get adminSearchInLog => 'Журналда іздеу';

  @override
  String get adminNoMatchingLines => 'Сәйкес сызықтар жоқ';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Тапсырмаларды жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Жоспарланған тапсырмалар табылмады';

  @override
  String get adminNoTasksMatchFilter =>
      'Ағымдағы сүзгіге сәйкес тапсырмалар жоқ';

  @override
  String adminTaskStartFailed(String error) {
    return 'Тапсырманы бастау мүмкін болмады: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Тапсырманы тоқтату мүмкін болмады: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Тапсырманы жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminRunNow => 'Қазір іске қосыңыз';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Триггерді жою мүмкін болмады: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Триггер қосу мүмкін болмады: $error';
  }

  @override
  String get adminLastExecution => 'Соңғы орындалу';

  @override
  String get adminTriggers => 'Триггерлер';

  @override
  String get adminAddTrigger => 'Триггерді қосыңыз';

  @override
  String get adminNoTriggers => 'Триггерлер конфигурацияланбаған';

  @override
  String get adminTriggerType => 'Триггер түрі';

  @override
  String get adminTimeLimit => 'Уақыт шегі (міндетті емес)';

  @override
  String get adminNoLimit => 'Шектеу жоқ';

  @override
  String adminHours(String hours) {
    return '$hours сағат';
  }

  @override
  String get adminDayOfWeek => 'Аптаның күні';

  @override
  String get adminSearchPlugins => 'Плагиндерді іздеу...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Плагинді ауыстыру мүмкін болмады: $error';
  }

  @override
  String get adminUninstallPlugin => 'Плагинді жою';

  @override
  String adminUninstallPluginConfirm(String name) {
    return '«$name» жойылсын ба?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Плагинді жою мүмкін болмады: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Пакетті орнату мүмкін болмады: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Жаңартуды орнату мүмкін болмады: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Плагиндерді жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Іздеуіңізге сәйкес келетін плагиндер жоқ';

  @override
  String get adminNoPluginsInstalled => 'Ешқандай плагин орнатылмаған';

  @override
  String adminInstallUpdate(String version) {
    return 'Жаңартуды орнату (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Каталогты жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'Іздеуіңізге сәйкес пакеттер жоқ';

  @override
  String get adminNoPackagesAvailable => 'Қолжетімді пакеттер жоқ';

  @override
  String get adminExperimentalIntegration => 'Эксперименттік интеграция';

  @override
  String get adminExperimentalWarning =>
      'Плагин параметрлерін біріктіру әлі эксперименталды. Кейбір параметрлер беттері дұрыс көрсетілмеуі мүмкін.';

  @override
  String get continueAction => 'Жалғастыру';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '«$name» сервер қайта іске қосылғаннан кейін жойылады';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Жою мүмкін болмады: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '«$name» v$version нұсқасына жаңартылуда...';
  }

  @override
  String get adminMissingAuthToken =>
      'Параметрлерді ашу мүмкін емес: аутентификация белгісі жоқ.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Плагинді жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminPluginNotFound => 'Плагин табылмады';

  @override
  String adminPluginVersion(String version) {
    return '$version нұсқасы';
  }

  @override
  String get adminEnablePlugin => 'Плагинді қосыңыз';

  @override
  String get adminPluginSettingsPage => 'Плагин параметрлері беті';

  @override
  String get adminRevisionHistory => 'Қайта қарау тарихы';

  @override
  String get adminNoChangelog => 'Өзгеріс журналы жоқ.';

  @override
  String get adminRemoveRepository => 'Репозиторийді жою';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return '«$name» жойылсын ба?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Репозиторийлерді сақтау мүмкін болмады: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Репозиторийлерді жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminRepositoryNameHint => 'мысалы Jellyfin Тұрақты';

  @override
  String get adminRepositoryUrl => 'Репозиторий URL';

  @override
  String get adminAddEntry => 'Жазба қосу';

  @override
  String get adminInvalidUrl => 'Жарамсыз URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Плагин параметрлерін жүктеу мүмкін емес: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri ашу мүмкін болмады';
  }

  @override
  String get adminOpenInBrowser => 'Браузерде ашыңыз';

  @override
  String get adminOpenExternally => 'Сырттай ашыңыз';

  @override
  String get adminGeneralSettings => 'Жалпы параметрлер';

  @override
  String get adminServerName => 'Сервер атауы';

  @override
  String get adminPreferredMetadataCountry => 'Таңдаулы метадеректер елі';

  @override
  String get adminCachePath => 'Кэш жолы';

  @override
  String get adminMetadataPath => 'Метадеректер жолы';

  @override
  String get adminLibraryScanConcurrency =>
      'Кітапхананы сканерлеудің параллельдігі';

  @override
  String get adminParallelImageEncodingLimit =>
      'Параллель кескінді кодтау шегі';

  @override
  String get adminSlowResponseThreshold => 'Баяу жауап шегі (мс)';

  @override
  String get adminBrandingSaved => 'Брендинг параметрлері сақталды';

  @override
  String get adminBrandingLoadFailed => 'Бренд параметрлері жүктелмеді';

  @override
  String get adminLoginDisclaimer => 'Жүйеге кіруден бас тарту';

  @override
  String get adminLoginDisclaimerHint =>
      'Жүйеге кіру пішінінің астында HTML көрсетіледі';

  @override
  String get adminCustomCss => 'Арнаулы CSS';

  @override
  String get adminCustomCssHint =>
      'Веб-интерфейске қолданылған пайдаланушы CSS';

  @override
  String get adminEnableSplashScreen => 'Экранды қосу';

  @override
  String get adminStreamingSaved => 'Трансляция параметрлері сақталды';

  @override
  String get adminStreamingLoadFailed =>
      'Ағындық параметрлерді жүктеу мүмкін болмады';

  @override
  String get adminStreamingDescription =>
      'Қашықтағы қосылымдар үшін жаһандық ағындық бит жылдамдығы шектеулерін орнатыңыз.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Қашықтағы клиенттің бит жылдамдығының шегі (Мбит/с)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Бос қалдырыңыз немесе шектеусіз үшін 0 қалдырыңыз';

  @override
  String get adminPlaybackSaved => 'Ойнату параметрлері сақталды';

  @override
  String get adminPlaybackLoadFailed => 'Ойнату параметрлері жүктелмеді';

  @override
  String get adminPlaybackTranscoding => 'Ойнату / қайта кодтау';

  @override
  String get adminHardwareAcceleration => 'Аппараттық жеделдету';

  @override
  String get adminVaapiDevice => 'VA-API құрылғысы';

  @override
  String get adminEnableHardwareEncoding => 'Аппараттық кодтауды қосыңыз';

  @override
  String get adminEnableHardwareDecoding =>
      'Аппараттық құралдардың декодтауын қосыңыз:';

  @override
  String get adminEncodingThreads => 'Жіптерді кодтау';

  @override
  String get adminAutomatic => '0 = автоматты';

  @override
  String get adminTranscodingTempPath => 'Транскодтау уақытша жол';

  @override
  String get adminEnableFallbackFont => 'Қосымша қаріпті қосыңыз';

  @override
  String get adminFallbackFontPath => 'Қайта қаріп жолы';

  @override
  String get adminAllowSegmentDeletion => 'Сегментті жоюға рұқсат ету';

  @override
  String get adminSegmentKeepSeconds => 'Сегменттерді сақтау (секундтар)';

  @override
  String get adminThrottleBuffering => 'Дроссельді буферлеу';

  @override
  String get adminTrickplaySaved => 'Trickplay параметрлері сақталды';

  @override
  String get adminTrickplayLoadFailed =>
      'Trickplay параметрлерін жүктеу мүмкін болмады';

  @override
  String get adminEnableHardwareAcceleration =>
      'Аппараттық жеделдетуді қосыңыз';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Тек негізгі кадрды шығаруды қосыңыз';

  @override
  String get adminKeyFrameSubtitle => 'Жылдамырақ, бірақ дәлдігі төмен';

  @override
  String get adminScanBehavior => 'Тәртіпті сканерлеу';

  @override
  String get adminProcessPriority => 'Процесс басымдығы';

  @override
  String get adminImageSettings => 'Кескін параметрлері';

  @override
  String get adminIntervalMs => 'Аралық (мс)';

  @override
  String get adminCaptureFrameSubtitle =>
      'Жақтауларды қаншалықты жиі түсіру керек';

  @override
  String get adminWidthResolutions => 'Ені ажыратымдылықтары';

  @override
  String get adminTileWidth => 'Плитка ені';

  @override
  String get adminTileHeight => 'Плитка биіктігі';

  @override
  String get adminQualitySubtitle =>
      'Төменгі мәндер = жақсы сапа, үлкенірек файлдар';

  @override
  String get adminProcessThreads => 'Жіптерді өңдеу';

  @override
  String get adminResumeSaved => 'Параметрлерді жалғастыру сақталды';

  @override
  String get adminResumeLoadFailed => 'Жалғастыру параметрлері жүктелмеді';

  @override
  String get adminResumeDescription =>
      'Мазмұнның қашан жартылай ойнатылатын немесе толық ойнатылатыны белгіленетінін конфигурациялаңыз.';

  @override
  String get adminMinResumePercentage => 'Резюменің минималды пайызы';

  @override
  String get adminMinResumeSubtitle =>
      'Прогрессті сақтау үшін мазмұн осы пайыздан жоғары ойнатылуы керек';

  @override
  String get adminMaxResumePercentage => 'Резюменің максималды пайызы';

  @override
  String get adminMaxResumeSubtitle =>
      'Осы пайыздан кейін мазмұн толығымен ойнатылды деп саналады';

  @override
  String get adminMinResumeDuration => 'Ең аз түйіндеме ұзақтығы (секунд)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Бұдан қысқа элементтерді қалпына келтіру мүмкін емес';

  @override
  String get audiobooks => 'Аудиокітаптар';

  @override
  String get adminMinAudiobookResume =>
      'Аудиокітап түйіндемесінің ең аз пайызы';

  @override
  String get adminMaxAudiobookResume =>
      'Аудиокітап түйіндемесінің максималды пайызы';

  @override
  String get adminNetworkingSaved =>
      'Желі параметрлері сақталды. Серверді қайта іске қосу қажет болуы мүмкін.';

  @override
  String get adminNetworkingLoadFailed => 'Желі параметрлері жүктелмеді';

  @override
  String get adminNetworkingWarning =>
      'Желі параметрлерін өзгерту серверді қайта іске қосуды қажет етуі мүмкін.';

  @override
  String get adminEnableRemoteAccess => 'Қашықтан қол жеткізуді қосыңыз';

  @override
  String get ports => 'Порттар';

  @override
  String get adminHttpPort => 'HTTP порты';

  @override
  String get adminHttpsPort => 'HTTPS порты';

  @override
  String get adminPublicHttpsPort => 'Қоғамдық HTTPS порты';

  @override
  String get adminBaseUrl => 'Негізгі URL';

  @override
  String get adminBaseUrlHint => 'мыс. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS қосыңыз';

  @override
  String get adminLocalNetwork => 'Жергілікті желі';

  @override
  String get adminLocalNetworkAddresses => 'Жергілікті желі мекенжайлары';

  @override
  String get adminKnownProxies => 'Белгілі проксилер';

  @override
  String get adminRemoteIpFilter => 'Қашықтағы IP сүзгісі';

  @override
  String get adminRemoteIpFilterEntries => 'Қашықтағы IP сүзгісі';

  @override
  String get adminCertificatePath => 'Сертификат жолы';

  @override
  String get whitelist => 'Ақ тізім';

  @override
  String get blacklist => 'Қара тізім';

  @override
  String get notSet => 'Орнатылмаған';

  @override
  String get adminMetadataSaved => 'Метадеректер сақталды';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Метадеректерді жүктеу мүмкін болмады: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Метадеректерді сақтау мүмкін болмады: $error';
  }

  @override
  String get adminRefreshMetadata => 'Метадеректерді жаңарту';

  @override
  String get recursive => 'Рекурсивті';

  @override
  String get adminReplaceAllMetadata => 'Барлық метадеректерді ауыстырыңыз';

  @override
  String get adminReplaceAllImages => 'Барлық кескіндерді ауыстырыңыз';

  @override
  String get adminMetadataRefreshRequested => 'Метадеректерді жаңарту сұралды';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Метадеректерді жаңарту мүмкін болмады: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Қашықтағы сәйкестіктер табылмады';

  @override
  String get adminRemoteResults => 'Қашықтағы нәтижелер';

  @override
  String get adminRemoteMetadataApplied => 'Қашықтағы метадеректер қолданылды';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Қашықтан іздеу орындалмады: $error';
  }

  @override
  String get adminUpdateContentType => 'Мазмұн түрін жаңарту';

  @override
  String get adminContentType => 'Мазмұн түрі';

  @override
  String get adminContentTypeUpdated => 'Мазмұн түрі жаңартылды';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Мазмұн түрін жаңарту мүмкін болмады: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Метадеректер өңдегішін жүктеу сәтсіз аяқталды';

  @override
  String get adminNoPeopleEntries => 'Ешқандай адам жоқ';

  @override
  String get adminNoExternalIds => 'Сыртқы идентификаторлар жоқ';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType кескіні жаңартылды';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Кескінді жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminUnsupportedImageFormat =>
      'Қолдау көрсетілмейтін кескін пішімі';

  @override
  String get adminImageReadFailed => 'Таңдалған кескінді оқу мүмкін болмады';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType кескіні жүктеп салынды';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Кескінді жүктеп салу мүмкін болмады: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType кескінін жою';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType кескіні жойылды';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Кескінді жою мүмкін болмады: $error';
  }

  @override
  String get adminAllProviders => 'Барлық провайдерлер';

  @override
  String get adminNoRemoteImages => 'Ешқандай қашықтағы кескіндер табылмады';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Тюнерді табу мүмкін болмады: $error';
  }

  @override
  String get adminAddTuner => 'Тюнер қосыңыз';

  @override
  String get adminEditTuner => 'Тюнерді өңдеу';

  @override
  String get adminTunerTypeM3u => 'M3U тюнері';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Файл немесе URL';

  @override
  String get adminTunerIpAddress => 'Тюнердің IP мекенжайы';

  @override
  String get adminTunerFriendlyName => 'Ыңғайлы атауы';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Бір мезгілдегі қосылым шегі';

  @override
  String get adminTunerCountHelp =>
      'Тюнер бір мезгілде рұқсат ететін ағындардың ең көп саны. Шектеусіз ету үшін 0 қойыңыз.';

  @override
  String get adminTunerFallbackBitrate => 'Резервтік ең жоғары ағын битрейті';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Тек таңдаулы арналарды импорттау';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Аппараттық транскодтауға рұқсат ету';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 транскодтау контейнеріне рұқсат ету';

  @override
  String get adminTunerAllowStreamSharing =>
      'Ағынды бірлесіп пайдалануға рұқсат ету';

  @override
  String get adminTunerEnableStreamLooping => 'Ағынды циклмен қайталауды қосу';

  @override
  String get adminTunerIgnoreDts => 'DTS елемеу';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Кірісті бастапқы кадр жиілігімен оқу';

  @override
  String get adminEditProvider => 'Провайдерді өңдеу';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Файл немесе URL';

  @override
  String get adminXmltvMoviePrefix => 'Фильм префиксі';

  @override
  String get adminXmltvMovieCategories => 'Фильм санаттары';

  @override
  String get adminXmltvCategoriesHelp =>
      'Бірнеше санатты тік сызықпен бөліңіз.';

  @override
  String get adminXmltvKidsCategories => 'Балалар санаттары';

  @override
  String get adminXmltvNewsCategories => 'Жаңалықтар санаттары';

  @override
  String get adminXmltvSportsCategories => 'Спорт санаттары';

  @override
  String get adminSdUsername => 'Пайдаланушы аты';

  @override
  String get adminSdPassword => 'Құпия сөз';

  @override
  String get adminSdCountry => 'Ел';

  @override
  String get adminSdCountrySelect => 'Елді таңдаңыз';

  @override
  String get adminSdPostalCode => 'Пошта индексі';

  @override
  String get adminSdGetListings => 'Бағдарламаны алу';

  @override
  String get adminSdListings => 'Бағдарлама';

  @override
  String get adminEnableAllTuners => 'Барлық тюнерді қосу';

  @override
  String get adminTunerType => 'Тюнер түрі';

  @override
  String get adminTunerAdded => 'Тюнер қосылды';

  @override
  String adminTunerAddFailed(String error) {
    return 'Тюнер қосу мүмкін болмады: $error';
  }

  @override
  String get adminAddGuideProvider => 'Гид провайдерін қосыңыз';

  @override
  String get adminProviderType => 'Провайдер түрі';

  @override
  String get adminProviderAdded => 'Провайдер қосылды';

  @override
  String adminProviderAddFailed(String error) {
    return 'Провайдер қосу мүмкін болмады: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Тюнерді жою мүмкін болмады: $error';
  }

  @override
  String get adminTunerResetRequested => 'Тюнерді қалпына келтіру сұралды';

  @override
  String adminTunerResetFailed(String error) {
    return 'Тюнерді ысыру мүмкін болмады: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Тюнердің бұл түрі ысыруды қолдамайды.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Провайдерді жою мүмкін болмады: $error';
  }

  @override
  String get adminRecordingSettings => 'Жазу параметрлері';

  @override
  String get adminPrePadding => 'Алдын ала толтыру (минут)';

  @override
  String get adminPostPadding => 'Толтырудан кейінгі (минут)';

  @override
  String get adminRecordingPath => 'Жазу жолы';

  @override
  String get adminSeriesRecordingPath => 'Сериялық жазу жолы';

  @override
  String get adminMovieRecordingPath => 'Фильм жазбасының жолы';

  @override
  String get adminGuideDays => 'Бағдарлама деректерінің күндері';

  @override
  String get adminGuideDaysAuto => 'Автоматты';

  @override
  String adminGuideDaysValue(int days) {
    return '$days күн';
  }

  @override
  String get adminRecordingPostProcessor => 'Кейінгі өңдеу қолданбасының жолы';

  @override
  String get adminRecordingPostProcessorArgs => 'Кейінгі өңдеу аргументтері';

  @override
  String get adminSaveRecordingNfo => 'Жазбаның NFO метадеректерін сақтау';

  @override
  String get adminSaveRecordingImages => 'Жазба кескіндерін сақтау';

  @override
  String get adminLiveTvSectionTiming => 'Уақыт';

  @override
  String get adminLiveTvSectionPaths => 'Жазба жолдары';

  @override
  String get adminLiveTvSectionPostProcessing => 'Кейінгі өңдеу';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Бағдарлама деректері: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'Жазу параметрлері сақталды';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Параметрлерді сақтау мүмкін болмады: $error';
  }

  @override
  String get adminSetChannelMappings => 'Арна салыстыруларын орнату';

  @override
  String get adminMappingJson => 'JSON салыстыру';

  @override
  String get adminMappingJsonHint =>
      'Мысал: JSON пайдалы жүктемесін салыстырады';

  @override
  String get adminChannelMappingsUpdated => 'Арналарды салыстыру жаңартылды';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Салыстыруларды жаңарту мүмкін болмады: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'Live TV әкімшілігі жүктелмеді';

  @override
  String get adminTunerDevices => 'Тюнер құрылғылары';

  @override
  String get adminNoTunerHosts => 'Тюнер хосттары конфигурацияланбаған';

  @override
  String get adminGuideProviders => 'Гид провайдерлері';

  @override
  String get adminRefreshGuideData => 'Бағдарлама деректерін жаңарту';

  @override
  String get adminGuideRefreshStarted =>
      'Бағдарлама деректерін жаңарту басталды';

  @override
  String get adminGuideRefreshUnavailable =>
      'Бағдарламаны жаңарту тапсырмасы бұл серверде қолжетімсіз.';

  @override
  String get adminAddProvider => 'Провайдерді қосу';

  @override
  String get adminNoListingProviders =>
      'Листинг провайдерлері конфигурацияланбаған';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Жазба жолы: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Сериал жолы: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Алдыңғы қор: $minutes мин';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Соңғы қор: $minutes мин';
  }

  @override
  String get adminTunerDiscovery => 'Тюнерді табу';

  @override
  String get adminChannelMappings => 'Арналарды салыстыру';

  @override
  String get adminNoDiscoveredTuners => 'Әлі табылған тюнер жоқ';

  @override
  String get adminSettingsSaved => 'Параметрлер сақталды';

  @override
  String get adminBackupsNotAvailable =>
      'Бұл сервер құрылымында сақтық көшірмелер қол жетімді емес.';

  @override
  String get adminRestoreWarning1 =>
      'Қалпына келтіру БАРЛЫҚ ағымдағы сервер деректерін сақтық көшірме деректерімен ауыстырады.';

  @override
  String get adminRestoreWarning2 =>
      'Ағымдағы сервер параметрлері, пайдаланушылар және кітапхана деректері қайта жазылады.';

  @override
  String get adminRestoreWarning3 =>
      'Қалпына келтіруден кейін сервер қайта іске қосылады.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return '$name сақтық көшірмесі қазір қалпына келтірілсін бе?';
  }

  @override
  String get adminRestoreRequested =>
      'Қалпына келтіру сұралды. Серверді қайта іске қосу бұл сеансты ажыратуы мүмкін.';

  @override
  String get adminBackupsTitle => 'Сақтық көшірмелер';

  @override
  String get adminUnknownDate => 'Белгісіз күн';

  @override
  String get adminUnnamedBackup => 'Аты жоқ сақтық көшірме';

  @override
  String get adminLiveTvNotAvailable =>
      'Тікелей теледидар әкімшілігі бұл сервер құрастыруында қолжетімді емес.';

  @override
  String get adminLiveTvTitle => 'Тікелей теледидар әкімшілігі';

  @override
  String get adminApply => 'Қолдану';

  @override
  String get adminNotSet => 'Орнатылмаған';

  @override
  String get adminReset => 'Қалпына келтіру';

  @override
  String get adminLogsTitle => 'Сервер журналдары';

  @override
  String get adminLogsNewestFirst => 'Ең жаңасы Бірінші';

  @override
  String get adminLogsOldestFirst => 'Ең ескі Бірінші';

  @override
  String get adminLogsJustNow => 'Жаңа ғана';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes мин бұрын';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours сағ бұрын';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days күн бұрын';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName жүктеу мүмкін болмады';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count сәйкестік';
  }

  @override
  String get adminLogViewerNoMatches => 'Сәйкес сызықтар жоқ';

  @override
  String get adminMetadataEditorTitle => 'Метадеректер редакторы';

  @override
  String get adminMetadataIdentify => 'Анықтау';

  @override
  String get adminMetadataType => 'Түр';

  @override
  String get adminMetadataDetails => 'Мәліметтер';

  @override
  String get adminMetadataExternalIds => 'Сыртқы идентификаторлар';

  @override
  String get adminMetadataImages => 'Суреттер';

  @override
  String get adminMetadataFieldTitle => 'Атауы';

  @override
  String get adminMetadataFieldSortTitle => 'Тақырыпты сұрыптау';

  @override
  String get adminMetadataFieldOriginalTitle => 'Түпнұсқа атауы';

  @override
  String get adminMetadataFieldPremiereDate => 'Премьера күні (ЖЖЖЖ-АА-КК)';

  @override
  String get adminMetadataFieldEndDate => 'Аяқталу күні (ЖЖЖЖ-АА-КК)';

  @override
  String get adminMetadataFieldProductionYear => 'Өндіріс жылы';

  @override
  String get adminMetadataFieldOfficialRating => 'Ресми рейтинг';

  @override
  String get adminMetadataFieldCommunityRating => 'Қауымдастық рейтингі';

  @override
  String get adminMetadataFieldCriticRating => 'Сыни бағалау';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Таглайн';

  @override
  String get adminMetadataFieldOverview => 'Шолу';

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
  String get adminMetadataGenres => 'Жанрлар';

  @override
  String get adminMetadataTags => 'Тегтер';

  @override
  String get adminMetadataStudios => 'Студиялар';

  @override
  String get adminMetadataPeople => 'Адамдар';

  @override
  String get adminMetadataAddGenre => 'Жанр қосыңыз';

  @override
  String get adminMetadataAddTag => 'Тег қосыңыз';

  @override
  String get adminMetadataAddStudio => 'Студия қосыңыз';

  @override
  String get adminMetadataAddPerson => 'Адам қосу';

  @override
  String get adminMetadataEditPerson => 'Адамды өңдеу';

  @override
  String get adminMetadataRole => 'Рөл';

  @override
  String get adminMetadataImagePrimary => 'Негізгі';

  @override
  String get adminMetadataImageBackdrop => 'Фон';

  @override
  String get adminMetadataImageLogo => 'Логотип';

  @override
  String get adminMetadataImageBanner => 'Баннер';

  @override
  String get adminMetadataImageThumb => 'Бас бармақ';

  @override
  String get adminMetadataRecursive => 'Рекурсивті';

  @override
  String get adminMetadataProvider => 'Провайдер';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType кескіні жаңартылды';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType кескіні жүктеп салынды';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType кескіні жойылды';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Кескінді жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Таңдалған кескінді оқу мүмкін болмады';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Кескінді жүктеп салу мүмкін болмады: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType кескінін жою';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Бұл элементтен ағымдағы кескінді жояды.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Кескінді жою мүмкін болмады: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType кескінін таңдау';
  }

  @override
  String get adminMetadataUpload => 'Жүктеп салу';

  @override
  String get adminMetadataUpdate => 'Жаңарту';

  @override
  String get adminMetadataRemoteImage => 'Қашықтағы кескін';

  @override
  String get adminPluginsInstalled => 'Орнатылған';

  @override
  String get adminPluginsCatalog => 'Каталог';

  @override
  String get adminPluginsActive => 'Белсенді';

  @override
  String get adminPluginsRestart => 'Қайтадан қосу';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Іздеуіңізге сәйкес келетін плагиндер жоқ';

  @override
  String get adminPluginsNoneInstalled => 'Ешқандай плагин орнатылмаған';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Жаңарту қолжетімді: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Жаңарту қолжетімді';

  @override
  String get adminPluginsPendingRemoval =>
      'Қайта іске қосқаннан кейін жою күтілуде';

  @override
  String get adminPluginsChangesPending =>
      'Қайта іске қосуды күткен өзгерістер';

  @override
  String get adminPluginsEnable => 'Қосу';

  @override
  String get adminPluginsDisable => 'Өшіру';

  @override
  String get adminPluginsInstallUpdate => 'Жаңартуды орнату';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Жаңартуды орнату (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Іздеуіңізге сәйкес пакеттер жоқ';

  @override
  String get adminPluginsCatalogEmpty => 'Қолжетімді пакеттер жоқ';

  @override
  String adminPluginsInstalling(String name) {
    return '«$name» орнатылуда...';
  }

  @override
  String get adminPluginDetailExperimental => 'Эксперименттік интеграция';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Плагин параметрлерін біріктіру әлі эксперименталды. Кейбір өрістер немесе орналасулар әлі дұрыс көрсетілмеуі мүмкін.';

  @override
  String get adminPluginDetailToggle404 =>
      'Плагинді ауыстырып қосу мүмкін болмады. Сервер бұл плагин нұсқасын таба алмады. Плагиндерді жаңартып көріңіз, содан кейін әрекетті қайталаңыз.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Плагинді ауыстырып қосу мүмкін болмады. Мәліметтер алу үшін сервер журналдарын тексеріңіз.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name параметрлері';
  }

  @override
  String get adminPluginDetailDetails => 'Мәліметтер';

  @override
  String get adminPluginDetailDeveloper => 'Әзірлеуші';

  @override
  String get adminPluginDetailRepository => 'Репозиторий';

  @override
  String get adminPluginDetailBundled => 'Жинақталған';

  @override
  String get adminPluginDetailEnablePlugin => 'Плагинді қосыңыз';

  @override
  String get adminPluginDetailRestartRequired =>
      'Өзгерістердің күшіне енуі үшін серверді қайта іске қосу қажет.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Бұл плагин серверді қайта іске қосқаннан кейін жойылады.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Бұл плагин дұрыс жұмыс істемеді және дұрыс жұмыс істемеуі мүмкін.';

  @override
  String get adminPluginDetailNotSupported =>
      'Бұл плагинге ағымдағы сервер нұсқасы қолдау көрсетпейді.';

  @override
  String get adminPluginDetailSuperseded =>
      'Бұл плагин жаңарақ нұсқасымен ауыстырылды.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Репозиторийлерді жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Репозиторийді жою';

  @override
  String adminReposRemoveConfirm(String name) {
    return '«$name» жойылсын ба?';
  }

  @override
  String get adminReposRemove => 'Алып тастау';

  @override
  String adminReposSaveFailed(String error) {
    return 'Репозиторийлерді сақтау мүмкін болмады: $error';
  }

  @override
  String get adminReposEmpty => 'Репозиторийлер конфигурацияланбаған';

  @override
  String get adminReposEmptySubtitle =>
      'Қол жетімді плагиндерді шолу үшін репозиторий қосыңыз';

  @override
  String get adminReposUnnamed => '(аты жоқ)';

  @override
  String get adminReposEditTitle => 'Репозиторийді өңдеу';

  @override
  String get adminReposAddTitle => 'Репозиторий қосу';

  @override
  String get adminReposUrl => 'Репозиторий URL';

  @override
  String get adminReposNameHint => 'мысалы Jellyfin Тұрақты';

  @override
  String get adminPluginSettingsInvalidUrl => 'Жарамсыз URL';

  @override
  String get adminGeneralSettingsTitle => 'Жалпы параметрлер';

  @override
  String get adminGeneralMetadataLanguage => 'Таңдаулы метадеректер тілі';

  @override
  String get adminGeneralMetadataLanguageHint => 'мысалы en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Таңдаулы метадеректер елі';

  @override
  String get adminGeneralMetadataCountryHint => 'мысалы АҚШ, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Кітапхананы сканерлеудің параллельдігі';

  @override
  String get adminGeneralImageEncodingLimit => 'Параллель кескінді кодтау шегі';

  @override
  String get adminUnknownError => 'Белгісіз қате';

  @override
  String get adminBrowse => 'Шолу';

  @override
  String get adminCloseBrowser => 'Браузерді жабыңыз';

  @override
  String get adminNetworkingTitle => 'Желі құру';

  @override
  String get adminNetworkingRestartWarning =>
      'Желі параметрлерін өзгерту серверді қайта іске қосуды қажет етуі мүмкін.';

  @override
  String get adminNetworkingRemoteAccess => 'Қашықтан қол жеткізуді қосыңыз';

  @override
  String get adminNetworkingPorts => 'Порттар';

  @override
  String get adminNetworkingHttpPort => 'HTTP порты';

  @override
  String get adminNetworkingHttpsPort => 'HTTPS порты';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS қосыңыз';

  @override
  String get adminNetworkingLocalNetwork => 'Жергілікті желі';

  @override
  String get adminNetworkingLocalAddresses => 'Жергілікті желі мекенжайлары';

  @override
  String get adminNetworkingAddressHint => 'мысалы 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Белгілі проксилер';

  @override
  String get adminNetworkingProxyHint => 'мысалы 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Ақ тізім';

  @override
  String get adminNetworkingBlacklist => 'Қара тізім';

  @override
  String get adminNetworkingAddEntry => 'Жазба қосу';

  @override
  String get adminBrandingTitle => 'Брендинг';

  @override
  String get adminBrandingLoginDisclaimer => 'Жүйеге кіруден бас тарту';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'Жүйеге кіру пішінінің астында HTML көрсетіледі';

  @override
  String get adminBrandingCustomCss => 'Арнаулы CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Веб-интерфейске қолданылған пайдаланушы CSS';

  @override
  String get adminBrandingEnableSplash => 'Экранды қосу';

  @override
  String get adminBrandingSplashUpload => 'Кескінді жүктеп салу';

  @override
  String get adminBrandingSplashUploaded => 'Бастау экраны жаңартылды';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Бастау экранын жүктеп салу мүмкін болмады';

  @override
  String get adminBrandingSplashDeleted => 'Бастау экраны жойылды';

  @override
  String get adminBrandingNoSplash => 'Жеке бастау экраны жоқ';

  @override
  String get adminPlaybackHwAccel => 'Аппараттық жеделдету';

  @override
  String get adminPlaybackHwAccelLabel => 'Аппараттық жеделдету';

  @override
  String get adminPlaybackEnableHwEncoding => 'Аппараттық кодтауды қосыңыз';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Аппараттық құралдардың декодтауын қосыңыз:';

  @override
  String get adminPlaybackQsvDevice => 'QSV құрылғысы';

  @override
  String get adminPlaybackEnhancedNvdec => 'Кеңейтілген NVDEC декодерін қосу';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Жүйенің өз аппараттық декодерін таңдау';

  @override
  String get adminPlaybackColorDepth => 'Аппараттық декодтаудың түс тереңдігі';

  @override
  String get adminPlaybackColorDepth10Hevc => '10 биттік HEVC декодтауы';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10 биттік VP9 декодтауы';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10 биттік декодтауы';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12 биттік декодтауы';

  @override
  String get adminPlaybackHwEncodingSection => 'Аппараттық кодтау';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC кодтауына рұқсат ету';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 кодтауына рұқсат ету';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel аз қуатты H.264 кодерін қосу';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel аз қуатты HEVC кодерін қосу';

  @override
  String get adminPlaybackToneMapping => 'Тон салыстыру';

  @override
  String get adminPlaybackEnableTonemapping => 'Тон салыстыруды қосу';

  @override
  String get adminPlaybackEnableVppTonemapping => 'VPP тон салыстыруын қосу';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox тон салыстыруын қосу';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Тон салыстыру алгоритмі';

  @override
  String get adminPlaybackTonemappingMode => 'Тон салыстыру режимі';

  @override
  String get adminPlaybackTonemappingRange => 'Тон салыстыру ауқымы';

  @override
  String get adminPlaybackTonemappingDesat => 'Тон салыстыру десатурациясы';

  @override
  String get adminPlaybackTonemappingPeak => 'Тон салыстыру шыңы';

  @override
  String get adminPlaybackTonemappingParam => 'Тон салыстыру параметрі';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP тон салыстыруының жарықтығы';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP тон салыстыруының контрасты';

  @override
  String get adminPlaybackPresetsQuality => 'Дайын баптаулар және сапа';

  @override
  String get adminPlaybackEncoderPreset => 'Кодер баптауы';

  @override
  String get adminPlaybackH264Crf => 'H.264 кодтауының CRF мәні';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) кодтауының CRF мәні';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Деинтерлейс әдісі';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Деинтерлейс кезінде кадр жиілігін екі есе арттыру';

  @override
  String get adminPlaybackAudioSection => 'Аудио';

  @override
  String get adminPlaybackEnableAudioVbr => 'VBR аудиокодтауын қосу';

  @override
  String get adminPlaybackDownmixBoost =>
      'Аудионы араластыру кезіндегі күшейту';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Стереоға араластыру алгоритмі';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Мультиплекстеу кезегінің ең үлкен өлшемі';

  @override
  String get adminPlaybackAutoOption => 'Авто';

  @override
  String get adminPlaybackEncoding => 'Кодтау';

  @override
  String get adminPlaybackEncodingThreads => 'Жіптерді кодтау';

  @override
  String get adminPlaybackFallbackFont => 'Қосымша қаріпті қосыңыз';

  @override
  String get adminPlaybackFallbackFontPath => 'Қайта қаріп жолы';

  @override
  String get adminPlaybackStreaming => 'Ағын';

  @override
  String get adminResumeVideo => 'Бейне';

  @override
  String get adminResumeAudiobooks => 'Аудиокітаптар';

  @override
  String get adminResumeMinAudiobookPct =>
      'Аудиокітап түйіндемесінің ең аз пайызы';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Аудиокітап түйіндемесінің максималды пайызы';

  @override
  String get adminStreamingBitrateLimit =>
      'Қашықтағы клиенттің бит жылдамдығының шегі (Мбит/с)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Бос қалдырыңыз немесе шектеусіз үшін 0 қалдырыңыз';

  @override
  String get adminTrickplayHwAccel => 'Аппараттық жеделдетуді қосыңыз';

  @override
  String get adminTrickplayHwEncoding => 'Аппараттық кодтауды қосыңыз';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Тек негізгі кадрды шығаруды қосыңыз';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Жылдамырақ, бірақ дәлдігі төмен';

  @override
  String get adminTrickplayNonBlocking => 'Блокталмайтын';

  @override
  String get adminTrickplayBlocking => 'Блоктау';

  @override
  String get adminTrickplayPriorityHigh => 'Жоғары';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Қалыптыдан жоғары';

  @override
  String get adminTrickplayPriorityNormal => 'Қалыпты';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Қалыптыдан төмен';

  @override
  String get adminTrickplayPriorityIdle => 'Бос';

  @override
  String get adminTrickplayImageSettings => 'Кескін параметрлері';

  @override
  String get adminTrickplayInterval => 'Аралық (мс)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Жақтауларды қаншалықты жиі түсіру керек';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Үтірмен бөлінген пиксель ені (мысалы, 320)';

  @override
  String get adminTrickplayQuality => 'Сапасы';

  @override
  String get adminTrickplayQScale => 'Сапа шкаласы';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Төменгі мәндер = жақсы сапа, үлкенірек файлдар';

  @override
  String get adminTrickplayJpegQuality => 'JPEG сапасы';

  @override
  String get adminTrickplayProcessing => 'Өңдеу';

  @override
  String get adminTasksEmpty => 'Жоспарланған тапсырмалар табылмады';

  @override
  String get adminTasksNoFilterMatch =>
      'Ағымдағы сүзгіге сәйкес тапсырмалар жоқ';

  @override
  String get adminTaskCancelling => 'Бас тартуда...';

  @override
  String get adminTaskRunning => 'Жүгіру...';

  @override
  String get adminTaskNeverRun => 'Ешқашан жүгірме';

  @override
  String get adminTaskStop => 'Тоқтату';

  @override
  String get adminRunningTasks => 'Орындалып жатқан тапсырмалар';

  @override
  String get adminTaskRun => 'Жүгіру';

  @override
  String get adminTaskDetailLastExecution => 'Соңғы орындалу';

  @override
  String get adminTaskDetailStarted => 'Басталды';

  @override
  String get adminTaskDetailEnded => 'Аяқталды';

  @override
  String get adminTaskDetailDuration => 'Ұзақтығы';

  @override
  String get adminTaskDetailErrorLabel => 'Қате:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Күн сайын $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Әр $day сайын $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Әр $duration сайын';
  }

  @override
  String get adminTaskTriggerStartup => 'Қолданбаны іске қосу кезінде';

  @override
  String get adminTaskTriggerTypeDaily => 'Күнделікті';

  @override
  String get adminTaskTriggerTypeWeekly => 'Апта сайын';

  @override
  String get adminTaskTriggerTypeInterval => 'Аралықта';

  @override
  String get adminTaskTriggerIntervalLabel => 'Интервал';

  @override
  String get adminTaskTriggerEveryHour => 'Әр сағат сайын';

  @override
  String get adminTaskTriggerEvery6Hours => 'Әр 6 сағат сайын';

  @override
  String get adminTaskTriggerEvery12Hours => 'Әр 12 сағат сайын';

  @override
  String get adminTaskTriggerEvery24Hours => 'Әр 24 сағат сайын';

  @override
  String get adminTaskTriggerEvery2Days => 'Әр 2 күн сайын';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сағат',
      one: '$count сағат',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Уақыт';

  @override
  String get adminTaskTriggerNoLimit => 'Шектеу жоқ';

  @override
  String get adminActivityJustNow => 'Жаңа ғана';

  @override
  String get adminActivityLastHour => 'Соңғы сағат';

  @override
  String get adminActivityToday => 'Бүгін';

  @override
  String get adminActivityYesterday => 'Кеше';

  @override
  String get adminActivityOlder => 'Үлкенірек';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days күн бұрын';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours сағ бұрын';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes мин бұрын';
  }

  @override
  String get adminActivityNow => 'қазір';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours сағ';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days күн';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day.$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Айналдыру кезіндегі алдын ала қарау нобайлары үшін trickplay кескіндерін жасауды реттеңіз.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Қоғамдық HTTPS порты';

  @override
  String get adminNetworkingBaseUrl => 'Негізгі URL';

  @override
  String get adminNetworkingBaseUrlHint => 'мыс. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Ашық HTTP порты';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS талап ету';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Барлық қашықтағы сұраныстарды HTTPS-ке бағыттау. Серверде жарамды сертификат болмаса, әсер етпейді.';

  @override
  String get adminNetworkingCertPassword => 'Сертификат құпия сөзі';

  @override
  String get adminNetworkingIpSettings => 'IP параметрлері';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 қосу';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 қосу';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Порттарды автоматты салыстыруды қосу';

  @override
  String get adminNetworkingLocalSubnets => 'LAN желілері';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Жергілікті желіде деп саналатын IP мекенжайлардың немесе CIDR ішкі желілерінің үтірмен не жол бойынша бөлінген тізімі.';

  @override
  String get adminNetworkingPublishedUris =>
      'Жарияланған сервер URI мекенжайлары';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Ішкі желіні немесе мекенжайды жарияланған URL-ге салыстырыңыз, мыс. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Сертификат жолы';

  @override
  String get adminNetworkingRemoteIpFilter => 'Қашықтағы IP сүзгісі';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Қашықтағы IP сүзгісі';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API құрылғысы';

  @override
  String get adminPlaybackAutomatic => '0 = автоматты';

  @override
  String get adminPlaybackTranscodeTempPath => 'Транскодтау уақытша жол';

  @override
  String get adminPlaybackSegmentDeletion => 'Сегментті жоюға рұқсат ету';

  @override
  String get adminPlaybackSegmentKeep => 'Сегменттерді сақтау (секундтар)';

  @override
  String get adminPlaybackThrottleBuffering => 'Дроссельді буферлеу';

  @override
  String get adminPlaybackThrottleDelay => 'Ағынды шектеу кідірісі (секунд)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Субтитрлерді жүріп жатқанда шығарып алуға рұқсат ету';

  @override
  String get adminResumeMinPct => 'Резюменің минималды пайызы';

  @override
  String get adminResumeMinPctSubtitle =>
      'Прогрессті сақтау үшін мазмұн осы пайыздан жоғары ойнатылуы керек';

  @override
  String get adminResumeMaxPct => 'Резюменің максималды пайызы';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Осы пайыздан кейін мазмұн толығымен ойнатылды деп саналады';

  @override
  String get adminResumeMinDuration => 'Ең аз түйіндеме ұзақтығы (секунд)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Бұдан қысқа элементтерді қалпына келтіру мүмкін емес';

  @override
  String get adminTrickplayScanBehavior => 'Тәртіпті сканерлеу';

  @override
  String get adminTrickplayProcessPriority => 'Процесс басымдығы';

  @override
  String get adminTrickplayTileWidth => 'Плитка ені';

  @override
  String get adminTrickplayTileHeight => 'Плитка биіктігі';

  @override
  String get adminTrickplayProcessThreads => 'Жіптерді өңдеу';

  @override
  String get adminTrickplayWidthResolutions => 'Ені ажыратымдылықтары';

  @override
  String get adminMetadataDefault => 'Әдепкі';

  @override
  String get adminMetadataContentTypeUpdated => 'Мазмұн түрі жаңартылды';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Мазмұн түрін жаңарту мүмкін болмады: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Баяу жауап шегі (мс)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Баяу жауап туралы ескертулерді қосу';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect қосу';

  @override
  String get adminGeneralSectionServer => 'Сервер';

  @override
  String get adminGeneralSectionMetadata => 'Метадеректер';

  @override
  String get adminGeneralSectionPaths => 'Жолдар';

  @override
  String get adminGeneralSectionPerformance => 'Өнімділік';

  @override
  String get adminGeneralCachePath => 'Кэш жолы';

  @override
  String get adminGeneralMetadataPath => 'Метадеректер жолы';

  @override
  String get adminGeneralServerName => 'Сервер атауы';

  @override
  String get adminGeneralDisplayLanguage => 'Қалаулы көрсету тілі';

  @override
  String get adminSettingsLoadFailed => 'Параметрлерді жүктеу сәтсіз аяқталды';

  @override
  String get adminDiscover => 'Ашу';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Салыстыруларды жаңарту мүмкін болмады: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Уақыт шегі: $duration';
  }

  @override
  String get folders => 'Қалталар';

  @override
  String get libraries => 'Медиатекалар';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay өшірілген';

  @override
  String get syncPlayDisabledMessage =>
      'Синхрондалған ойнатуды пайдалану үшін SyncPlay параметрін Параметрлерде қосыңыз.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Серверге қолдау көрсетілмейді';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay үшін Jellyfin сервері қажет. Ағымдағы сервер оны қолдамайды.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay тобы';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay тобы';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# қатысушы',
      one: '# қатысушы',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Күтуді елемеу';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Бұл құрылғы буферленген кезде топты жоғары ұстамаңыз';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Баяу мүшелерді күтпестен жергілікті жерде жалғастырыңыз';

  @override
  String get syncPlayRepeat => 'Қайталау';

  @override
  String get syncPlayRepeatOne => 'Бір';

  @override
  String get syncPlayShuffleModeShuffled => 'Аралас';

  @override
  String get syncPlayShuffleModeSorted => 'Сұрыпталған';

  @override
  String get syncPlaySyncCurrentQueue => 'Ағымдағы ойнату кезегін синхрондау';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Топтық кезекті жергілікті жерде ойнайтын нәрсемен ауыстырыңыз';

  @override
  String get syncPlayLeaveGroup => 'Топтан шығу';

  @override
  String get syncPlayGroupQueue => 'Топтық кезек';

  @override
  String syncPlayQueueItemFallback(int index) {
    return '$index-элемент';
  }

  @override
  String get syncPlayPlayNow => 'Қазір ойнаңыз';

  @override
  String get syncPlayCreateNewGroup => 'Жаңа топ құру';

  @override
  String get syncPlayGroupName => 'Топ аты';

  @override
  String get syncPlayDefaultGroupName => 'Менің SyncPlay тобым';

  @override
  String get syncPlayCreateGroup => 'Топ құру';

  @override
  String get syncPlayAvailableGroups => 'Қолжетімді топтар';

  @override
  String get syncPlayNoGroupsAvailable => 'Топтар жоқ';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay тобына қосылу керек пе?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay тобына қосылу ағымдағы ойнату кезегін ауыстыруы мүмкін. Жалғастыру керек пе?';

  @override
  String get syncPlayJoin => 'Қосылыңыз';

  @override
  String get syncPlayStateIdle => 'Бос';

  @override
  String get syncPlayStateWaiting => 'Күтуде';

  @override
  String get syncPlayStatePaused => 'Кідіртілді';

  @override
  String get syncPlayStatePlaying => 'Ойнап жатыр';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName SyncPlay тобына қосылды';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName SyncPlay тобынан шықты';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay кіруге тыйым салынды';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Осы SyncPlay тобындағы бір немесе бірнеше элементтерге кіру рұқсатыңыз жоқ. Топ иесінен кітапхана рұқсаттарын тексеруді немесе басқа кезекті таңдауды сұраңыз.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Ойнату $groupName тобымен синхрондалуда';
  }

  @override
  String get voiceSearchUnavailable => 'Дауыспен іздеу қолжетімсіз.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Бейне іске қосылмады';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Бұл Dolby Vision бейнесі осы құрылғыда іске қосылмады. Осы құрылғыға арналған нұсқамен қайталап көресіз бе?';

  @override
  String get retryWithTranscode => 'Үйлесімді нұсқаны ойнату';

  @override
  String get dolbyVisionNotSupportedTitle =>
      'Dolby Vision қолданбасына қолдау көрсетілмейді';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Бұл құрылғы Dolby Vision-ды тікелей көрсете алмайды. Бейнені HDR10 форматында ойнатыңыз немесе осы құрылғыға арналған нұсқаны ойнатыңыз.';

  @override
  String get rememberMyChoice => 'Менің таңдауымды есте сақтаңыз';

  @override
  String get playHdr10Fallback => 'HDR10 нұсқасын ойнату';

  @override
  String get requestTranscode => 'Үйлесімді нұсқаны ойнату';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# жол табылды',
      one: '# жол табылды',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Барлығын көру';

  @override
  String get noItems => 'Элементтер жоқ';

  @override
  String get switchUser => 'Пайдаланушыны ауыстыру';

  @override
  String get remoteControl => 'Қашықтан басқару құралы';

  @override
  String get mediaBarLoading => 'Медиа жолағы жүктелуде...';

  @override
  String get mediaBarError => 'Медиа жолақ жүктелмеді';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Интернетке қосылған, бірақ ағымдағы сервер қолжетімсіз.';

  @override
  String get offlineNoInternet =>
      'Сіз желіден тыссыз. Тек жүктеп алынған мазмұн қолжетімді.';

  @override
  String get offlineFileNotAvailable => 'Файл қолжетімді емес';

  @override
  String get offlineSwitchServer => 'Серверді ауыстыру';

  @override
  String get offlineSavedMedia => 'Сақталған медиа';

  @override
  String get offlineBannerTitle => 'Желіден тыссыз';

  @override
  String get offlineBannerSubtitle => 'Жүктеулеріңіз көрсетілуде';

  @override
  String get offlineBannerAction => 'Жүктеулер';

  @override
  String get serverUnreachableBannerTitle => 'Серверге қосылу мүмкін емес';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Ол қайта қосылғанша жүктеулерден ойнатылуда';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Қашықтан ойнату';

  @override
  String castControlFailed(String error) {
    return 'Cast басқаруы орындалмады: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind басқару элементтері';
  }

  @override
  String get castDeviceVolume => 'Құрылғының дыбыс деңгейі';

  @override
  String get castVolumeUnavailable => 'Қолжетімсіз';

  @override
  String castStopKind(String kind) {
    return '$kind тоқтату';
  }

  @override
  String get audioLabel => 'Аудио';

  @override
  String get subtitlesLabel => 'Субтитрлер';

  @override
  String get pinConfirmTitle => 'PIN кодын растаңыз';

  @override
  String get pinSetTitle => 'PIN кодын орнату';

  @override
  String get pinEnterTitle => 'PIN кодын енгізіңіз';

  @override
  String get pinReenterToConfirm => 'Растау үшін PIN кодын қайта енгізіңіз';

  @override
  String pinEnterNDigit(int length) {
    return '$length таңбалы PIN енгізіңіз';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return '$length таңбалы PIN кодыңызды енгізіңіз';
  }

  @override
  String get pinIncorrect => 'Қате PIN';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'PIN кодтары сәйкес келмейді';

  @override
  String get pinForgot => 'PIN кодын ұмыттыңыз ба?';

  @override
  String get pinClear => 'Тазалау';

  @override
  String get pinBackspace => 'Жою';

  @override
  String get quickConnectAuthorized => 'Quick Connect сұранысы расталды.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect коды жарамсыз немесе мерзімі өткен.';

  @override
  String get quickConnectNotSupported =>
      'Бұл серверде Quick Connect функциясына қолдау көрсетілмейді.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect кодын растау мүмкін болмады.';

  @override
  String get quickConnectDisabled => 'Бұл серверде Quick Connect өшірілген.';

  @override
  String get quickConnectForbidden =>
      'Тіркелгіңіз осы Quick Connect сұрауына рұқсат бере алмайды.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect коды табылмады. Жаңа кодты байқап көріңіз.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect қатесі: $message';
  }

  @override
  String get quickConnectEnterCode => 'Кодты енгізіңіз';

  @override
  String get quickConnectAuthorize => 'Рұқсат ету';

  @override
  String remoteCommandFailed(String error) {
    return 'Пәрмен орындалмады: $error';
  }

  @override
  String get remoteControlTitle => 'Қашықтан басқару құралы';

  @override
  String get remoteFailedToLoadSessions => 'Сеанстарды жүктеу сәтсіз аяқталды';

  @override
  String get remoteNoSessions => 'Басқарылатын сеанстар жоқ';

  @override
  String get remoteStartPlayback => 'Басқа құрылғыда ойнатуды бастаңыз';

  @override
  String get unknownUser => 'Белгісіз';

  @override
  String get unknownItem => 'Белгісіз';

  @override
  String get remoteNothingPlaying => 'Бұл сеанста ештеңе ойнамайды';

  @override
  String get castingStarted => 'Таңдалған құрылғыда трансляция басталды';

  @override
  String castingFailed(String error) {
    return 'Тасымалдауды бастау мүмкін болмады: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices => 'Қашықтан ойнату құрылғылары қолжетімді емес.';

  @override
  String get noRemoteDevicesIos =>
      'Қашықтан ойнату құрылғылары қолжетімді емес.\n\niOS жүйесінде AirPlay мақсаттары симуляторда қолжетімсіз болуы мүмкін.';

  @override
  String get trackActionPlayNext => 'Келесі ойнату';

  @override
  String get trackActionAddToQueue => 'Кезекке қосу';

  @override
  String get trackActionAddToPlaylist => 'Ойнату тізіміне қосу';

  @override
  String get trackActionCancelDownload => 'Жүктеп алудан бас тарту';

  @override
  String get trackActionDeleteFromPlaylist => 'Ойнату тізімінен жою';

  @override
  String get trackActionMoveUp => 'Жоғары жылжыту';

  @override
  String get trackActionMoveDown => 'Төменге жылжытыңыз';

  @override
  String get trackActionRemoveFromFavorites => 'Таңдаулылардан өшіру';

  @override
  String get trackActionAddToFavorites => 'Таңдаулыларға қосу';

  @override
  String get trackActionGoToAlbum => 'Альбомға өтіңіз';

  @override
  String get trackActionGoToArtist => 'Суретшіге өтіңіз';

  @override
  String trackActionDownloading(String name) {
    return '$name жүктелуде...';
  }

  @override
  String get trackActionDeletedFile => 'Жүктеп алынған файл жойылды';

  @override
  String get trackActionDeleteFileFailed =>
      'Жүктеп алынған файлды жою мүмкін болмады';

  @override
  String get shuffleBy => 'Араластыру';

  @override
  String get shuffleSelectLibrary => 'Кітапхана таңдаңыз';

  @override
  String get shuffleSelectGenre => 'Жанр таңдаңыз';

  @override
  String get shuffleLibrary => 'Медиатека';

  @override
  String get shuffleGenre => 'Жанр';

  @override
  String get shuffleNoLibraries => 'Үйлесімді кітапханалар жоқ.';

  @override
  String get shuffleNoGenres => 'Бұл араластыру режимі үшін жанрлар табылмады.';

  @override
  String get posterDisplayTitle => 'Дисплей';

  @override
  String get posterImageType => 'Кескін түрі';

  @override
  String get imageTypePoster => 'Постер';

  @override
  String get imageTypeThumbnail => 'Нобай';

  @override
  String get imageTypeBanner => 'Баннер';

  @override
  String get playlistAddFailed => 'Ойнату тізіміне қосу мүмкін болмады';

  @override
  String get playlistCreateFailed => 'Ойнату тізімі жасалмады';

  @override
  String get playlistNew => 'Жаңа ойнату тізімі';

  @override
  String get playlistCreate => 'Жасау';

  @override
  String get playlistCreateNew => 'Жаңа ойнату тізімін жасау';

  @override
  String get playlistNoneFound => 'Ойнату тізімдері табылмады';

  @override
  String get addToPlaylist => 'Ойнату тізіміне қосу';

  @override
  String get lyricsNotAvailable => 'Ән мәтіндері жоқ';

  @override
  String get upNext => 'Келесі';

  @override
  String get playNext => 'Келесі ойнату';

  @override
  String get stillWatchingContent =>
      'Ойнату кідіртілді. Сіз әлі қарап отырсыз ба?';

  @override
  String get stillWatchingStop => 'Тоқтату';

  @override
  String get stillWatchingContinue => 'Жалғастыру';

  @override
  String skipSegment(String segment) {
    return '$segment өткізіп жіберу';
  }

  @override
  String get liveTv => 'Тікелей теледидар';

  @override
  String get continueWatchingAndNextUp => 'Көруді және келесіні жалғастыру';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return '$total ішінен $current жүктелуде — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName жүктелуде';
  }

  @override
  String get nextEpisode => 'Келесі эпизод';

  @override
  String get moreFromThisSeason => 'Осы маусымнан көбірек';

  @override
  String get playerTooltipPlaybackSpeed => 'Ойнату жылдамдығы';

  @override
  String get playerTooltipCastControls => 'Трансляцияны басқару элементтері';

  @override
  String get playerTooltipPlaybackQuality => 'Бит жылдамдығы';

  @override
  String get playerTooltipEnterFullscreen => 'Толық экранға өтіңіз';

  @override
  String get playerTooltipExitFullscreen => 'Толық экраннан шығу';

  @override
  String get playerTooltipFloatOnTop => 'Үстінде қалқыңыз';

  @override
  String get playerTooltipExitFloatOnTop => 'Үстіңгі жағындағы қалқыманы өшіру';

  @override
  String get playerTooltipLockLandscape => 'Пейзажды құлыптау';

  @override
  String get playerTooltipUnlockOrientation => 'Айналдыруға рұқсат етіңіз';

  @override
  String get playerTooltipPrevious => 'Алдыңғы';

  @override
  String get playerTooltipSeekBack => 'Артқа іздеу';

  @override
  String get playerTooltipSeekForward => 'Алға ұмтыл';

  @override
  String get contextMenuMarkWatched => 'Қаралған деп белгілеу';

  @override
  String get contextMenuMarkUnwatched => 'Қаралмаған деп белгілеңіз';

  @override
  String get contextMenuAddToFavorites => 'Таңдаулыларға қосу';

  @override
  String get contextMenuRemoveFromFavorites => 'Таңдаулылардан өшіру';

  @override
  String get contextMenuGoToSeries => 'Серияға өтіңіз';

  @override
  String get contextMenuHideFromContinueWatching =>
      '«Көруді жалғастыру» бөлімінен жасыру';

  @override
  String get contextMenuHideFromNextUp => '«Келесі» бөлімінен жасыру';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Жинаққа қосу';

  @override
  String get settingsAdministrationSubtitle =>
      'Серверді басқару тақтасына қол жеткізіңіз';

  @override
  String get settingsAccountSecurity => 'Есептік жазба және қауіпсіздік';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Аутентификация, PIN коды және ата-ана бақылауы';

  @override
  String get settingsPersonalization => 'Жекелендіру';

  @override
  String get settingsPersonalizationSubtitle =>
      'Тақырып, шарлау, негізгі жолдар және кітапхананың көрінуі';

  @override
  String get settingsDynamicContent => 'Динамикалық мазмұн';

  @override
  String get settingsDynamicContentSubtitle =>
      'Медиа жолағы және көрнекі қабаттасмалар';

  @override
  String get settingsPlaybackSyncplay => 'Ойнату және SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Аудио/бейне параметрлері, субтитрлер, жүктеулер және SyncPlay басқару элементтері';

  @override
  String get settingsIntegrationsSubtitle =>
      'Параметрлерді синхрондау, «Ашу», рейтингтер және т.б.';

  @override
  String get settingsAboutSubtitle =>
      'Қолданба нұсқасы, заңды ақпарат және несиелер';

  @override
  String get settingsAuthenticationSection => 'АВТЕНТТЕУ';

  @override
  String get settingsSortServersBy => 'Серверлерді сұрыптау';

  @override
  String get settingsLastUsed => 'Соңғы пайдаланылған';

  @override
  String get settingsAlphabetical => 'Алфавиттік';

  @override
  String get settingsConnectionSection => 'ҚОСЫЛЫМ';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Өздігінен қол қойылған сертификаттарға рұқсат ету';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Өздігінен қол қойылған немесе жеке ЦС берген TLS сертификаттарын пайдаланатын серверлерге сену. Тек өзіңіз басқаратын серверлер үшін қосыңыз. Бұл барлық қосылым үшін сертификатты тексеруді өшіреді.';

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
  String get settingsPrivacyAndSafetySection => 'ҚҰПИЯЛЫҚ ЖӘНЕ ҚАУІПСІЗДІК';

  @override
  String get settingsBlockedRatings => 'Блокталған рейтингтер';

  @override
  String get settingsGeneralStyle => 'Жалпы стиль';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Тақырып екпіні, фон, қаралған индикаторлар және тақырыптық музыка';

  @override
  String get settingsDetailsScreen => 'Мәліметтер экраны';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Стиль, фонды бұлдырлату және қойынды әрекеті';

  @override
  String get settingsHomePage => 'Негізгі бет';

  @override
  String get settingsHomePageSubtitle =>
      'Бөлімдер, кескін түрлері, қабаттасулар және мультимедианы алдын ала қарау';

  @override
  String get settingsLibrariesSubtitle =>
      'Кітапхананың көрінуі, қалта көрінісі және көп сервер әрекеті';

  @override
  String get settingsTwentyFourHourClock => '24 сағаттық сағат';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Сағат көрсетілген жерде 24 сағаттық уақыт пішімдеуін пайдаланыңыз';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Шарлау жолағында араластыру түймесін көрсетіңіз';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Шарлау жолағында жанрлар түймесін көрсетіңіз';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Навигация жолағында таңдаулылар түймесін көрсетіңіз';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Шарлау жолағында кітапханалар түймесін көрсетіңіз';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Навигация жолағында «Ашу» түймесін көрсету';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Жоғарғы навигация жолағында мәтіндік белгілерді әрқашан көрсету';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Әрбір кітапхананың басты бетінің көріну мүмкіндігін ауыстырып-қосқыш. Өзгерістердің күшіне енуі үшін Moon TV қолданбасын қайта іске қосыңыз.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Медиа жолағы және жергілікті алдын ала қараулар';

  @override
  String get settingsVisualOverlays => 'Көрнекі қабаттасулар';

  @override
  String get settingsSeasonalSurprise => 'Маусымдық тосынсый';

  @override
  String get settingsMetadataAndRatings => 'Метадеректер және рейтингтер';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase қосымша бағалау көздерін, «Ашу» арқылы сұрауларды және синхрондалған теңшелімдерді қоса, серверлік интеграцияларға қуат береді.';

  @override
  String get settingsOfflineDownloads => 'Офлайн жүктеп алулар';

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
  String get settingsHigh => 'Жоғары';

  @override
  String get settingsLow => 'Төмен';

  @override
  String get settingsCustomPath => 'Теңшелетін жол';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Жүктеп алу қалтасының жолын енгізіңіз';

  @override
  String get settingsConcurrentDownloads => 'Бір мезгілде жүктеулер';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Бірден жүктеп алуға болатын элементтердің максималды саны.';

  @override
  String get settingsAppInfo => 'ҚОЛДАНБА АҚПАРАТЫ';

  @override
  String get settingsJoinDiscord => 'Discord-қа қосылыңыз';

  @override
  String get settingsJoinDiscordSubtitle => 'Қауымдастықпен сөйлесу';

  @override
  String get settingsJoinTheDiscord => 'Discord қосылыңыз';

  @override
  String get settingsSupportMoonfin => 'Қолдау Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Әзірлеушіге бір кесе кофеге қайыр беру';

  @override
  String get settingsLegal => 'ЗАҢДЫ';

  @override
  String get settingsLicenses => 'Лицензиялар';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Ашық бастапқы лицензия туралы ескертулер';

  @override
  String get settingsPrivacyPolicy => 'Құпиялылық саясаты';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Moon TV деректеріңізді қалай өңдейді';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Жаңартуларды тексеріңіз';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Соңғы Moon TV шығарылымын тексеріңіз';

  @override
  String get settingsPoweredByFlutter => 'Flutter арқылы қуатталған';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# лицензиялық ескертпе',
      one: '# лицензиялық ескертпе',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Мазмұн түрі сүзгісін араластыру';

  @override
  String get settingsVideoPlaybackPreferences => 'Бейнені ойнату теңшелімдері';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Негізгі бейне қозғалтқышы және ағын сапасының параметрлері';

  @override
  String get settingsAudioPreferences => 'Аудио теңшелімдері';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Аудио тректер, өңдеу және өту опциялары';

  @override
  String get settingsAutomationAndQueue => 'Автоматтандыру және кезек';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Автоматтандырылған ойнату және реттілік';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Жүктеп алу сапасы, жад шектеулері және кезек өлшемі';

  @override
  String get settingsSyncplaySubtitle =>
      'Топтық сеанстар үшін синхрондау логикасы';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Арнайы ойыншы мүмкіндіктері. Сақтықпен пайдаланыңыз, себебі кейбір опциялар ойнату мәселелерін тудыруы мүмкін';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Кіріспелер мен шығыстарды өткізіп жіберу керек пе?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Медиасегмент кері санағы';

  @override
  String get settingsProgressBar => 'Прогресс жолағы';

  @override
  String get settingsTimer => 'Таймер';

  @override
  String get settingsBoth => 'Екеуі де';

  @override
  String get settingsNone => 'Жоқ';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Шұғыл пайдаланушы';

  @override
  String get settingsSkip => 'Өткізіп жіберу';

  @override
  String get settingsDoNothing => 'Ештеңе жасама';

  @override
  String get settingsMaxBitrateDescription =>
      'Ағынның бит жылдамдығын шектеңіз. Одан жоғарысы сәйкес келетіндей түрлендіріледі.';

  @override
  String get settingsMaxResolutionDescription =>
      'Ойнатқыш сұрайтын максималды ажыратымдылықты шектеңіз. Одан анығырағы осы ажыратымдылыққа дейін түрлендіріледі.';

  @override
  String get settingsPlayerZoomDescription =>
      'Бейнені экранға сыйғызу үшін қалай масштабтау керек.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Ойнату механизмі (Android теледидары)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Android TV құрылғыларында әдепкі ойнату механизмін таңдаңыз. Өзгерістер келесі ойнату сеансына қолданылады.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (ұсынылады)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (мұра)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Қайта';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision декодтауы жоқ құрылғылардағы Dolby Vision тақырыптарының әрекеті.';

  @override
  String get settingsAskEachTime => 'Әр жолы сұраңыз';

  @override
  String get settingsPreferHdr10Fallback =>
      'HDR10 қалпына келтіруге артықшылық беріңіз';

  @override
  String get settingsPreferServerTranscode => 'Үйлесімді нұсқаға басымдық беру';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision профилі 7 тікелей ойнату';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Dolby Vision профилінің 7 жақсарту қабатының ағындарының тікелей ойнату қажеттігін басқарады.';

  @override
  String get settingsAutoAftkrtEnabled => 'Авто (AFTKRT қосылған)';

  @override
  String get settingsEnabledOnThisDevice => 'Бұл құрылғыда қосылған';

  @override
  String get settingsDisabledPreferTranscode => 'Өшірілген (транскодты таңдау)';

  @override
  String get settingsResumeRewindDescription =>
      'Ойнатуды жалғастырған кезде (Көруді жалғастыру немесе мультимедиа элементі бетінен) қанша секундты кері айналдыру керек?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Кідірту түймесін басқаннан кейін ойнатуды жалғастырған кезде, неше секунд қайта оралу керек?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Артқа айналдыру түймесін басқаннан кейін неше секунд артқа секіру керек.';

  @override
  String get settingsOneSecond => '1 секунд';

  @override
  String get settingsThreeSeconds => '3 секунд';

  @override
  String get settingsFortyFiveSeconds => '45 секунд';

  @override
  String get settingsSixtySeconds => '60 секунд';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Жылдам алға түймесін басқаннан кейін қанша секунд алға секіру керек.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'AC3 биттік ағыны сыртқы декодерге';

  @override
  String get settingsCinemaMode => 'Кинотеатр режимі';

  @override
  String get settingsCinemaModeSubtitle =>
      'Негізгі мүмкіндіктен бұрын трейлерлерді/алдын ала роликтерді ойнату';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Кеңейтілген эпизод суреті мен сипаттамасы бар толық картаны көрсетеді. Минималды ықшам кері санақ қабатын көрсетеді. Өшірулі болса шақыруды толығымен жасырады.';

  @override
  String get settingsShort => 'Қысқа';

  @override
  String get settingsLong => 'Ұзақ';

  @override
  String get settingsVeryLong => 'Өте ұзақ';

  @override
  String get settingsVideoStartDelay => 'Бейнені бастаудың кешігуі';

  @override
  String get nextUpTimeoutNoCountdown => 'No countdown';

  @override
  String get settingsVideoStartDelaySubtitle =>
      'A film or episode waits this long before it starts, so a TV or sound system that is still switching on does not miss the opening. Live TV and music start at once.';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value мс';
  }

  @override
  String get settingsLiveTvDirect => 'Тікелей тікелей эфир';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Live TV үшін тікелей ойнатуды қосыңыз';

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
  String get settingsOpenGroups => 'Топтарды ашыңыз';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay топтарын жасаңыз, қосылыңыз немесе басқарыңыз';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay қосулы';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Топтық көру мүмкіндіктерін қосыңыз';

  @override
  String get settingsSyncplayButton => 'SyncPlay түймесі';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Шарлау жолағында SyncPlay түймесін көрсетіңіз';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Жетілдірілген түзету';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Ұқсас синхрондау логикасын қосыңыз';

  @override
  String get settingsSyncplaySyncCorrection => 'Синхронды түзету';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Синхронда болу үшін ойнатуды автоматты түрде реттеңіз';

  @override
  String get settingsSyncplaySpeedToSync => 'Синхрондау жылдамдығы';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Синхрондау үшін ойнату жылдамдығын реттеуді пайдаланыңыз';

  @override
  String get settingsSyncplaySkipToSync => 'Синхрондауға өтіңіз';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Синхрондау үшін іздеуді пайдаланыңыз';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Ең аз жылдамдықты кешіктіру';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Максималды жылдамдықты кешіктіру';

  @override
  String get settingsSyncplaySpeedDuration => 'Жылдамдық ұзақтығы';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Ең аз өткізіп жіберу кешігуі';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay қосымша офсет';

  @override
  String get onNow => 'Қазір қосулы';

  @override
  String get collections => 'Жинақтар';

  @override
  String get lastPlayed => 'Соңғы ойналған';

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
    return 'Жақында шыққан: $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Келесі эпизодты автоойнату';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Қолжетімді болғанда келесі эпизодты автоматты түрде ойнату.';

  @override
  String get skipSilenceTitle => 'Үнсіздікті өткізіп жіберу';

  @override
  String get skipSilenceSubtitle =>
      'Ағын қолдаса, үнсіз аудиосегменттерді автоматты түрде өткізіп жіберу.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Сыртқы аудиоәсерлерге рұқсат ету';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Эквалайзер мен әсер қолданбаларына (мыс. Wavelet) Media3 ойнату сеанстарына қосылуға рұқсат ету.';

  @override
  String get disableTunnelingTitle => 'Туннельдеуді өшіру';

  @override
  String get disableTunnelingSubtitle =>
      'Туннельсіз ойнатуды мәжбүрлеу. Туннельдеу кезінде аудио/бейне үзілістері бар құрылғыларда пайдалы.';

  @override
  String get enableTunnelingTitle => 'Туннельдеуді қосу';

  @override
  String get enableTunnelingSubtitle =>
      'Кеңейтілген. Аудио мен бейнені байланысқан аппараттық жол арқылы бағыттайды. Кейбір құрылғыларда аудио/бейне үзілістерін тудыратындықтан әдепкіде өшірулі.';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision 7-профилін HEVC-ке салыстыру';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'DV емес құрылғыларда Dolby Vision 7-профиль ағындарын HDR10-үйлесімді HEVC ретінде ойнату.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Кірістірілген субтитр стильдерін пайдалану';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Субтитр трегіне кірістірілген түстерді, қаріптерді және орналасуды қолдану. Оның орнына өз субтитр стилі параметрлеріңізді пайдалану үшін өшіріңіз.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Кірістірілген субтитр қаріп өлшемдерін пайдалану';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Субтитр трегіне кірістірілген қаріп өлшемі кеңестерін қолдану. Стиль параметрлеріңіздегі субтитр өлшемін пайдалану үшін өшіріңіз.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Медиа мәліметтерін көрсету';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Таңдалған элементтің мәліметтерін кітапхана беттерінің жоғарғы жағында көрсету.';

  @override
  String get hideBackdropsInLibraries =>
      'Шолу кезінде фондық кескіндерді жасыру керек пе?';

  @override
  String get useDetailedSubHeadings => 'Толық ішкі тақырыптарды пайдалану';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Кітапхана беттерінде толық немесе қысқа ішкі жолды көрсету.';

  @override
  String get savedThemesDeleteDialogTitle => 'Сақталған тақырып жойылсын ба?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return '«$themeName» осы құрылғының кэшінен жойылсын ба?';
  }

  @override
  String get themeStore => 'Тақырыптар дүкені';

  @override
  String get themeStoreSubtitle => 'Қауымдастық тақырыптарын шолу және сақтау';

  @override
  String get themeStoreDescription =>
      'Тақырыпты басқа сақталған тақырыптарыңыздай пайдалану үшін оны сақтаңыз.';

  @override
  String get themeStoreEmpty => 'Қазір қолжетімді тақырыптар жоқ.';

  @override
  String get themeStoreLoadFailed =>
      'Тақырыптар дүкенін жүктеу мүмкін болмады. Қосылымыңызды тексеріп, қайталап көріңіз.';

  @override
  String get themeStoreSave => 'Сақтау';

  @override
  String get themeStoreSaveAndApply => 'Сақтап, қолдану';

  @override
  String get themeStoreSaved => 'Сақталды';

  @override
  String get themeStoreInvalidMessage => 'Бұл тақырыпты жүктеу мүмкін болмады.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '«$themeName» сақталды.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '«$themeName» осы құрылғыдан жойылды.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '«$themeName» жою мүмкін болмады.';
  }

  @override
  String get savedThemesTitle => 'Сақталған тақырыптар';

  @override
  String get savedThemesDescription =>
      'Бұл ағымдағы серверден жүктелген тақырыптар. Жою тек осы жергілікті көшірмені өшіреді.';

  @override
  String get savedThemesEmpty =>
      'Бұл сервер үшін сақталған тақырыптар табылмады.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Қазір белсенді';
  }

  @override
  String get savedThemesDeleteTooltip => 'Сақталған тақырыпты жою';

  @override
  String get savedThemesManageSubtitle =>
      'Осы құрылғыға жүктелген тақырыптарды басқару';

  @override
  String get themeEditor => 'Тақырып өңдегіші';

  @override
  String get themeEditorSubtitle => 'Браузерде Moonfin тақырып өңдегішін ашу';

  @override
  String get homeScreen => 'Негізгі экран';

  @override
  String get bottomBar => 'Төменгі жолақ';

  @override
  String get homeRowsStyleClassic => 'Классикалық';

  @override
  String get homeRowsStyleModern => 'Заманауи';

  @override
  String get homeRowsSection => 'Негізгі бет жолдары';

  @override
  String get homeRowDisplay => 'Негізгі бет жолын көрсету';

  @override
  String get homeRowSections => 'Негізгі бет жолы бөлімдері';

  @override
  String get homeRowToggles => 'Негізгі бет жолы қосқыштары';

  @override
  String get homeRowTogglesSubtitle =>
      'Кітапханаға негізделген негізгі бет жолы санаттарын қосу немесе өшіру';

  @override
  String get homeRowTogglesDescription =>
      'Негізгі бет бөлімдерінде жолдарды көрсету үшін мына қосқыштарды қосыңыз.';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      '«Классикалық» әр жолдың кескін түрі мен ақпарат қабатын сақтайды. «Заманауи» тік бағыттан фондық кескінге өтетін жолдарды пайдаланады.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Таңдаулылар жолдарын көрсету';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Негізгі бет бөлімдерінде таңдаулы фильмдер, сериалдар және басқа таңдаулы жолдарды көрсету.';

  @override
  String get favoritesRowSorting => 'Таңдаулылар жолын сұрыптау';

  @override
  String get favoritesRowSortingDescription =>
      'Таңдаулылар жолдарын қосылған күні, шығу күні, әліпби бойынша және басқаша сұрыптаңыз.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Жинақтар жолдарын көрсету';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Негізгі бет бөлімдерінде жинақтар жолдарын көрсету.';

  @override
  String get collectionsRowSorting => 'Жинақтар жолын сұрыптау';

  @override
  String get collectionsRowSortingDescription =>
      'Жинақтар жолдарын қосылған күні, шығу күні, әліпби бойынша және басқаша сұрыптаңыз.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Жанрлар жолдарын көрсету';

  @override
  String get displayGenresRowsSubtitle =>
      'Негізгі бет бөлімдерінде жанрлар жолдарын көрсету.';

  @override
  String get genresRowSorting => 'Жанрлар жолын сұрыптау';

  @override
  String get genresRowSortingDescription =>
      'Жанрлар жолдарын қосылған күні, шығу күні, әліпби бойынша және басқаша сұрыптаңыз.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Жанрлар жолының элементтері';

  @override
  String get genresRowItemsDescription =>
      'Жанрлар жолдарында фильмдерді, сериалдарды немесе екеуін де көрсету.';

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
  String get displayPlaylistsRows => 'Ойнату тізімі жолдарын көрсету';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Негізгі бет бөлімдерінде ойнату тізімі жолдарын көрсету.';

  @override
  String get playlistsRowSorting => 'Ойнату тізімі жолын сұрыптау';

  @override
  String get playlistsRowSortingDescription =>
      'Ойнату тізімі жолдарын қосылған күні, шығу күні, әліпби бойынша және басқаша сұрыптаңыз.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Аудио жолдарын көрсету';

  @override
  String get displayAudioRowsSubtitle =>
      'Негізгі бет бөлімдерінде аудио жолдарын көрсету.';

  @override
  String get audioRowsSorting => 'Аудио жолдарын сұрыптау';

  @override
  String get audioRowsSortingDescription =>
      'Аудио жолдарын қосылған күні, шығу күні, әліпби бойынша және басқаша сұрыптаңыз.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Аудио ойнату тізімдері';

  @override
  String get appearance => 'Сыртқы түрі';

  @override
  String get layout => 'Қалып';

  @override
  String get theme => 'Тақырып';

  @override
  String get keyboard => 'Пернетақта';

  @override
  String get navButtons => 'Түймелер';

  @override
  String get rendering => 'Рендеринг';

  @override
  String get mpvConfiguration => 'MPV конфигурациясы';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Сыртқы ойнатқыш қолданбасы';

  @override
  String get externalPlayerAppDescription =>
      'Ұзақ басу арқылы ойнату опциясын қосу үшін сыртқы ойнатқышты орнатыңыз';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Ойнату басталғанда қолданба таңдағышын көрсету.';

  @override
  String get loadingInstalledPlayers => 'Орнатылған ойнатқыштар жүктелуде...';

  @override
  String get connection => 'Қосылым';

  @override
  String get audioTranscodeTarget => 'Аудио транскодтау мақсаты';

  @override
  String get passthrough => 'Транзит';

  @override
  String get supportedOnThisDevice => 'Бұл құрылғыда қолдау көрсетіледі';

  @override
  String get notSupportedOnThisDevice => 'Бұл құрылғыда қолдау көрсетілмейді';

  @override
  String get mediaPlayerBehavior => 'Медиаойнатқыш әрекеті';

  @override
  String get playbackEnhancements => 'Ойнату жақсартулары';

  @override
  String get alwaysOn => 'Әрқашан қосулы.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      '«Титрді өткізу» орнына «Келесі» көрінісін қолдану';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      '«Титрді өткізу» түймесінің орнына «Келесі» қабатын көрсету.';

  @override
  String get playerRouting => 'Ойнатқыш бағыттауы';

  @override
  String get preferSoftwareDecoders => 'Бағдарламалық декодерлерді таңдау';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Аппараттық декодерлерден бұрын FFmpeg (аудио) және libgav1 (AV1) пайдалану. HDMI аудио транзиті бұзылса, өшіріңіз.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV-де бейнені таңдалған сыртқы қолданбада ойнату.';

  @override
  String get automaticQueuing => 'Автоматты кезекке қою';

  @override
  String get preferSdhSubtitles => 'SDH субтитрлерін таңдау';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Автоматты таңдау кезінде SDH/CC субтитр тректеріне басымдық беру.';

  @override
  String get webDiagnostics => 'Веб-диагностика';

  @override
  String get webDiagnosticsTitle => 'Moon TV веб-диагностикасы';

  @override
  String get webDiagnosticsIntro =>
      'Браузердің қосылым мәселелерін (CORS, аралас мазмұн және табу параметрлері) диагностикалау үшін осы бетті пайдаланыңыз.';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Аралас мазмұн қатесі анықталды';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS/Preflight қатесі анықталды';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV HTTPS бетінің HTTP сервер URL-іне қоңырау шалу әрекетін анықтады. Браузерлер бұл сұранысты серверіңізге жетпей тұрып бұғаттайды.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV браузер деңгейіндегі сұраныс қатесін анықтады, ол әдетте медиасервердегі CORS немесе preflight тақырыптарының болмауынан туындайды.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Мақсатты URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Мәлімет: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Ағымдағы орындалу контексті';

  @override
  String get webDiagnosticsOrigin => 'Бастапқы көзі';

  @override
  String get webDiagnosticsScheme => 'Схема';

  @override
  String get webDiagnosticsPluginMode => 'Плагин режимі';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC сканерлеуі';

  @override
  String get webDiagnosticsForcedServerUrl => 'Мәжбүрлі сервер URL-і';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Әдепкі сервер URL-і';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'Табу прокси URL-і';

  @override
  String get notConfigured => 'конфигурацияланбаған';

  @override
  String get webDiagnosticsMixedContent => 'Аралас мазмұн';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Бұл бет HTTPS арқылы жүктелген, бірақ бір немесе бірнеше конфигурацияланған URL — HTTP. Браузерлер HTTPS беттеріне HTTP API-ге қоңырау шалуды бұғаттайды.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Түзету: медиасерверіңізді немесе прокси нүктеңізді HTTPS арқылы ұсыныңыз, немесе Moon TV-ді HTTP арқылы тек сенімді жергілікті желілерде жүктеңіз.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Ағымдағы орындалу параметрлерінен айқын аралас мазмұн конфигурациясы анықталмады.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS тексеру тізімі';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Браузердің бастапқы көзіне Access-Control-Allow-Origin ішінде рұқсат етіңіз.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Access-Control-Allow-Headers ішіне Authorization, X-Emby-Authorization және X-Emby-Token қосыңыз.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Ағын мен айналдыру әрекеті үшін Content-Range және Accept-Ranges ашыңыз.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS preflight сұраныстарына 204 қайтарыңыз.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Тақырып үзіндісінің мысалы (nginx стилінде)';

  @override
  String get note => 'Ескертпе';

  @override
  String get webDiagnosticsNonWebNote =>
      'Бұл диагностика бағыты веб-құрастырылымдарға арналған. Мұны басқа платформада көріп тұрсаңыз, бұл тексерулер қолданылмауы мүмкін.';

  @override
  String get backToServerSelect => 'Сервер таңдауға оралу';

  @override
  String get signOutAllUsers => 'Барлық пайдаланушыны шығару';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Микрофон рұқсаты біржола қабылданбады. Оны жүйе параметрлерінде қосыңыз.';

  @override
  String get voiceSearchPermissionRequired =>
      'Дауыстық іздеу үшін микрофон рұқсаты қажет.';

  @override
  String get voiceSearchNoMatch => 'Түсінбедім. Қайталап көріңіз.';

  @override
  String get voiceSearchNoSpeechDetected => 'Сөйлеу анықталмады.';

  @override
  String get voiceSearchMicrophoneError => 'Микрофон қатесі.';

  @override
  String get voiceSearchNeedsInternet => 'Дауыстық іздеу үшін интернет қажет.';

  @override
  String get voiceSearchServiceBusy =>
      'Дауыстық қызмет бос емес. Қайталап көріңіз.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Микрофон рұқсаты біржола қабылданбады.';

  @override
  String get microphonePermissionDenied => 'Микрофон рұқсаты қабылданбады.';

  @override
  String get speechRecognitionUnavailable =>
      'Сөйлеуді тану бұл құрылғыда қолжетімсіз.';

  @override
  String get openIosRoutePicker => 'iOS бағыт таңдағышын ашу';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay бағыт таңдағышы бұл құрылғыда қолжетімсіз.';

  @override
  String get videos => 'Бейнелер';

  @override
  String get trailers => 'Трейлерлер';

  @override
  String get programs => 'Бағдарламалар';

  @override
  String get songs => 'Әндер';

  @override
  String get photoAlbums => 'Фотоальбомдар';

  @override
  String get photos => 'Фотосуреттер';

  @override
  String get people => 'Адамдар';

  @override
  String get recentlyReleasedEpisodes => 'Жақында шыққан эпизодтар';

  @override
  String get watchAgain => 'Қайта көру';

  @override
  String get guestAppearances => 'Қонақ ретінде қатысу';

  @override
  String get appearancesSeerr => 'Фильмография';

  @override
  String get crewContributionsSeerr => 'Түсіру тобының үлесі';

  @override
  String get watchWithGroup => 'Топпен бірге көру';

  @override
  String get errors => 'Қателер';

  @override
  String get warnings => 'Ескертулер';

  @override
  String get disk => 'Диск';

  @override
  String get openInBrowser => 'Браузерде ашу';

  @override
  String get embeddedBrowserNotAvailable =>
      'Кірістірілген браузер бұл платформада қолжетімсіз.';

  @override
  String get adminRestartServerConfirmation => 'Сервер қайта іске қосылсын ба?';

  @override
  String get adminShutdownServerConfirmation =>
      'Сервер өшірілсін бе? Оны қолмен қайта іске қосу қажет болады.';

  @override
  String get internal => 'Ішкі';

  @override
  String get idle => 'Бос';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Пайдаланушылар табылмады';

  @override
  String get adminNoUsersMatchSearch => 'Іздеуіңізге сәйкес пайдаланушы жоқ';

  @override
  String get adminNoDevicesFound => 'Құрылғылар табылмады';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Ағымдағы сүзгілерге сәйкес құрылғы жоқ';

  @override
  String get passwordSet => 'Құпия сөз орнатылған';

  @override
  String get noPasswordConfigured => 'Құпия сөз конфигурацияланбаған';

  @override
  String get remoteAccess => 'Қашықтан қатынау';

  @override
  String get localOnly => 'Тек жергілікті';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Медиа аналитикасын жүктеу мүмкін болмады';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Барлық медиакітапхана бойынша біріктірілген аналитика.';

  @override
  String get analyticsTopArtists => 'Үздік орындаушылар';

  @override
  String get analyticsTopAuthors => 'Үздік авторлар';

  @override
  String get analyticsTopContributors => 'Үздік үлес қосушылар';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Кітапхана',
      one: '$count Кітапхана',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Бұл таңдау үшін индекстелген медиа қосындылары әзірге қолжетімсіз.';

  @override
  String get analyticsLibraryDetails => 'Кітапхана мәліметтері';

  @override
  String get analyticsLibraryBreakdown => 'Кітапхана бөлінісі';

  @override
  String get analyticsNoLibrariesAvailable => 'Қолжетімді кітапханалар жоқ.';

  @override
  String get adminServerAdministrationTitle => 'Сервер әкімшілігі';

  @override
  String get adminServerPathData => 'Деректер';

  @override
  String get adminServerPathImageCache => 'Кескін кэші';

  @override
  String get adminServerPathCache => 'Кэш';

  @override
  String get adminServerPathLogs => 'Журналдар';

  @override
  String get adminServerPathMetadata => 'Метадеректер';

  @override
  String get adminServerPathTranscode => 'Транскодтау';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Бұл сервер сервер жолдарын қайтармады.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% пайдаланылды';
  }

  @override
  String get userActivity => 'Пайдаланушы әрекеті';

  @override
  String get systemEvents => 'Жүйелік оқиғалар';

  @override
  String get needsAttention => 'Назар аудару қажет';

  @override
  String get adminDrawerSectionServer => 'Сервер';

  @override
  String get adminDrawerSectionPlayback => 'Ойнату';

  @override
  String get adminDrawerSectionDevices => 'Құрылғылар';

  @override
  String get adminDrawerSectionAdvanced => 'Кеңейтілген';

  @override
  String get adminDrawerSectionPlugins => 'Плагиндер';

  @override
  String get adminDrawerSectionLiveTv => 'Тікелей теледидар';

  @override
  String get homeVideos => 'Үй бейнелері';

  @override
  String get mixedContent => 'Аралас мазмұн';

  @override
  String get homeVideosAndPhotos => 'Үй бейнелері мен фотосуреттер';

  @override
  String get mixedMoviesAndShows => 'Аралас фильмдер мен сериалдар';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Жазбалар табылмады';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension архивінің ішінен кескін беттері табылмады.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Кірістірілген рендерер сәтсіз болды ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB рендерері сәтсіз болды ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Оқу құралы үшін жергілікті файл жоқ: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return '$uri көзінен кітап деректерін ашу кезінде HTTP $status';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Оқуға болатын кітап нүктесі қолжетімсіз';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Қолдау көрсетілмейтін комикс архивінің пішімі: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR шығарып алу плагині бұл платформада қолжетімсіз.';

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
      '.cbr архивін шығарып алу мүмкін болмады.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7 шығарып алу бұл платформада қолжетімсіз.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7 шығарып алу плагині бұл платформада қолжетімсіз.';

  @override
  String get closeGenrePanel => 'Жанр панелін жабу';

  @override
  String get loadingShuffle => 'Араластыру жүктелуде...';

  @override
  String get libraryShuffleLabel => 'КІТАПХАНАНЫ АРАЛАСТЫРУ';

  @override
  String get randomShuffleLabel => 'КЕЗДЕЙСОҚ АРАЛАСТЫРУ';

  @override
  String get genresShuffleLabel => 'ЖАНРЛАРДЫ АРАЛАСТЫРУ';

  @override
  String get autoHdrSwitching => 'Автоматты HDR ауыстыру';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR бейнесін ойнату үшін HDR-ды автоматты түрде қосу және шыққанда дисплей режимін қалпына келтіру.';

  @override
  String get whenFullscreen => 'Толық экран кезінде';

  @override
  String get changeArtwork => 'Мұқабаны өзгерту';

  @override
  String get missing => 'Жоқ';

  @override
  String get transcodingLimits => 'Транскодтау шектеулері';

  @override
  String get clearAllArtworkButton => 'Барлық мұқаба тазалансын ба?';

  @override
  String get clearAllArtworkWarning =>
      'Барлық жүктелген мұқабаны тазалағыңыз келе ме?';

  @override
  String get confirmClear => 'Тазалауды растау';

  @override
  String confirmClearMessage(String itemType) {
    return 'Осы «$itemType» тазалағыңыз келе ме?';
  }

  @override
  String get uploadButton => 'Жүктеп салу керек пе?';

  @override
  String get resolutionLabel => 'Ажыратымдылық: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Мұқабаларды тек интерфейс тілінде көрсету';

  @override
  String get confirmClearAll => 'Барлығын тазалауды растау';

  @override
  String get imageUploadSuccess => 'Кескін сәтті жүктеп салынды!';

  @override
  String imageUploadFailed(String error) {
    return 'Кескінді жүктеп салу мүмкін болмады: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Кескінді орнату мүмкін болмады: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Кескінді жою мүмкін болмады: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Барлық мұқабаны тазалау мүмкін болмады: $error';
  }

  @override
  String get yes => 'Иә';

  @override
  String get posterCategory => 'Постер';

  @override
  String get backdropsCategory => 'Фондық кескіндер';

  @override
  String get bannerCategory => 'Баннер';

  @override
  String get logoCategory => 'Логотип';

  @override
  String get thumbnailCategory => 'Нобай';

  @override
  String get artCategory => 'Мұқаба';

  @override
  String get discArtCategory => 'Диск мұқабасы';

  @override
  String get screenshotCategory => 'Скриншот';

  @override
  String get boxCoverCategory => 'Қорап мұқабасы';

  @override
  String get boxRearCoverCategory => 'Қораптың артқы мұқабасы';

  @override
  String get menuArtCategory => 'Мәзір мұқабасы';

  @override
  String get confirmItemPoster => 'постер';

  @override
  String get confirmItemBackdrop => 'фондық кескін';

  @override
  String get confirmItemBanner => 'баннер';

  @override
  String get confirmItemLogo => 'логотип';

  @override
  String get confirmItemThumbnail => 'нобай';

  @override
  String get confirmItemArt => 'мұқаба';

  @override
  String get confirmItemDiscArt => 'диск мұқабасы';

  @override
  String get confirmItemScreenshot => 'скриншот';

  @override
  String get confirmItemBoxCover => 'қорап мұқабасы';

  @override
  String get confirmItemBoxRearCover => 'қораптың артқы мұқабасы';

  @override
  String get confirmItemMenuArt => 'мәзір мұқабасы';

  @override
  String get resolutionAll => 'Барлығы';

  @override
  String get resolutionHigh => 'Жоғары (1080p+)';

  @override
  String get resolutionMedium => 'Орташа (720p)';

  @override
  String get resolutionLow => 'Төмен (<720p)';

  @override
  String get sources => 'Көздер';

  @override
  String get audiobookChapters => 'Тараулар';

  @override
  String get audiobookBookmarks => 'Бетбелгілер';

  @override
  String get audiobookNotes => 'Ескертпелер';

  @override
  String get audiobookQueue => 'Кезек';

  @override
  String get audiobookTimeline => 'Уақыт шкаласы';

  @override
  String get audiobookTimelineEmpty => 'Уақыт шкаласы бос';

  @override
  String get audiobookFocusedTimeline => 'Фокустелген шкала';

  @override
  String get audiobookExportBookmarks => 'Бетбелгілерді экспорттау';

  @override
  String get audiobookExportNotes => 'Ескертпелерді экспорттау';

  @override
  String get audiobookExportAll => 'Барлығын экспорттау';

  @override
  String audiobookExportSuccess(String path) {
    return '$path орнына экспортталды';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Экспорттау мүмкін болмады: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Мәтін';

  @override
  String get audiobookAddBookmark => 'Бетбелгі қосу';

  @override
  String get audiobookAddNote => 'Ескертпе қосу';

  @override
  String get audiobookEditNote => 'Ескертпені өңдеу';

  @override
  String get audiobookNoteHint => 'Осы сәт үшін ескертпе жазыңыз';

  @override
  String get audiobookSleepTimer => 'Ұйқы таймері';

  @override
  String get audiobookSleepOff => 'Өшірулі';

  @override
  String get audiobookSleepEndOfChapter => 'Тарау соңы';

  @override
  String get audiobookSleepCustom => 'Реттелетін';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining қалды';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мин',
      one: '1 мин',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Ойнату жылдамдығы';

  @override
  String get audiobookRemainingTime => 'Қалды';

  @override
  String get audiobookElapsedTime => 'Өтті';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Артқа $seconds с';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Алға $seconds с';
  }

  @override
  String get audiobookPreviousChapter => 'Алдыңғы тарау';

  @override
  String get audiobookNextChapter => 'Келесі тарау';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return '$total ішінен $current-тарау';
  }

  @override
  String get audiobookNoChapters => 'Тараулар жоқ';

  @override
  String get audiobookNoBookmarks => 'Әзірге бетбелгілер жоқ';

  @override
  String get audiobookNoNotes => 'Әзірге ескертпелер жоқ';

  @override
  String audiobookBookmarkAdded(String position) {
    return '$position орнына бетбелгі қосылды';
  }

  @override
  String get audiobookSpeedReset => '1.0x-ке ысыру';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Сақтау';

  @override
  String get audiobookCancel => 'Болдырмау';

  @override
  String get audiobookDelete => 'Жою';

  @override
  String get subtitlePreferences => 'Субтитр параметрлері';

  @override
  String get subtitlePreferencesDescription =>
      'Субтитр режимдерін, әдепкі тілдерді, сыртқы түрін және көрсету параметрлерін өзгертіңіз.';

  @override
  String get subtitleRendering => 'Субтитрлерді көрсету';

  @override
  String get displayOptions => 'Көрсету параметрлері';

  @override
  String get releaseDateAscending => 'Шығу күні (өсу ретімен)';

  @override
  String get releaseDateDescending => 'Шығу күні (кему ретімен)';

  @override
  String get groupContributions => 'Үлесті топтау';

  @override
  String get groupMultipleRoles => 'Бірнеше рөлді топтау';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Кітапханаға жазу рұқсаты туралы ескерту';

  @override
  String get libraryWriteAccessHowToFix => 'Мұны қалай түзетуге болады:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Серверіңіздегі медиакітапхана қалталары үшін Jellyfin қызметінің пайдаланушысына (мыс. jellyfin немесе Docker PUID/PGID) жазу рұқсатын беріңіз.\n\n2. Немесе Jellyfin басқару тақтасы -> Кітапханалар бөліміне өтіп, осы кітапхананы өңдеп, мұқабаны Jellyfin ішкі дерекқорында сақтау үшін «Мұқабаларды медиақалталарға сақтау» параметрін өшіріңіз.';

  @override
  String get dismiss => 'Жабу';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return '«$libraryName» кітапханаңыз мұқабаларды тікелей медиақалталарға сақтауға конфигурацияланған («Мұқабаларды медиақалталарға сақтау» қосулы). Алайда Jellyfin жазу рұқсатын тексерді және осы каталогқа файлдар жазуға рұқсаты жоқ:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Jellyfin мұқабаны жаңарта алмаған сияқты. Кітапханаңыз мұқабаларды тікелей медиақалталарға сақтауға конфигурацияланған («Мұқабаларды медиақалталарға сақтау» қосулы). Бұл қате әдетте Jellyfin сервер процесінің медиакаталогтарыңызға файлдар жазуға рұқсаты болмағанда орын алады.';

  @override
  String get externalLists => 'Сыртқы тізімдер';

  @override
  String get replay => 'Қайта ойнату';

  @override
  String get fileInformation => 'Файл туралы мәлімет';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Өлшемі: $size  •  Пішімі: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Барлық ($count) аудиотректі көрсету';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Барлық ($count) субтитр трегін көрсету';
  }

  @override
  String get checkingDirectPlay => 'Тікелей ойнату мүмкіндігі тексерілуде...';

  @override
  String get directPlayCapabilityLabel => 'Тікелей ойнату мүмкіндігі: ';

  @override
  String get forced => 'Мәжбүрлі';

  @override
  String get transcodeContainerNotSupported =>
      'Контейнер пішімі ойнатқышта қолдау таппайды.';

  @override
  String get transcodeVideoCodecNotSupported => 'Видеокодек қолдау таппайды.';

  @override
  String get transcodeAudioCodecNotSupported => 'Аудиокодек қолдау таппайды.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Субтитр пішімі қолдау таппайды (қаттауды қажет етеді).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Аудиопрофиль қолдау таппайды.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Видеопрофиль қолдау таппайды.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Бейне деңгейі қолдау таппайды.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Бейне ажыратымдылығы бұл құрылғыда қолдау таппайды.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Бейне түс тереңдігі қолдау таппайды.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Бейне кадр жиілігі қолдау таппайды.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Файл битрейті ойнатқыштың ағын шегінен асады.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Бейне битрейті ағын шегінен асады.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Аудио битрейті ағын шегінен асады.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Аудиоарналар саны қолдау таппайды.';

  @override
  String get sortAlphabetical => 'Әліпби бойынша';

  @override
  String get sortReleaseAscending => 'Шығу реті (өсу ретімен)';

  @override
  String get sortReleaseDescending => 'Шығу реті (кему ретімен)';

  @override
  String get sortCustomDragDrop => 'Реттелетін (сүйреп апару)';

  @override
  String get playlistSortOptions => 'Ойнату тізімін сұрыптау параметрлері';

  @override
  String get resetSort => 'Сұрыптауды ысыру';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'М$season:Э$episode қайта көру';
  }

  @override
  String get rewatchPlaylist => 'Ойнату тізімін қайта көру';

  @override
  String get noSubtitlesFound => 'Субтитрлер табылмады.';

  @override
  String get adminControls => 'Әкімші басқаруы';

  @override
  String get impellerRendering => 'Рендеринг қозғалтқышы (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller — плавнырақ анимациялар мен азырақ кідірістер үшін Flutter-дің заманауи GPU рендерері. Кейбір ТД-приставкаларда және ескі GPU-ларда ол ақаулар немесе қара бейне тудыруы мүмкін; мұны көрсеңіз, өшіріңіз. «Автоматты» құрылғыңызға ең қолайлы әдепкіні таңдайды. Қолдану үшін Moon TV-ді қайта іске қосыңыз.';

  @override
  String get impellerAuto => 'Автоматты';

  @override
  String get impellerOn => 'Қосулы';

  @override
  String get impellerOff => 'Өшірулі';

  @override
  String get impellerRestartTitle => 'Қайта іске қосу қажет';

  @override
  String get impellerRestartMessage =>
      'Рендеринг қозғалтқышын өзгерту үшін Moon TV-ді қайта іске қосу қажет. Қолдану үшін қолданбаны қазір жауып, содан кейін қайта ашыңыз.';

  @override
  String get impellerCloseNow => 'Қолданбаны қазір жабу';

  @override
  String get adminRefreshLibrary => 'Кітапхананы жаңарту';

  @override
  String get adminRefreshAllLibraries => 'Барлық кітапхананы жаңарту';

  @override
  String get adminRepoSortDateOldest => 'Қосылған күні (алдымен ескілері)';

  @override
  String get adminRepoSortDateNewest => 'Қосылған күні (алдымен жаңалары)';

  @override
  String get adminRepoSortNameAsc => 'Әліпби бойынша (А-дан Я-ға)';

  @override
  String get adminRepoSortNameDesc => 'Әліпби бойынша (Я-дан А-ға)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Сервер аналитикасы жүктелуде... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Көзге сәйкес';

  @override
  String get imdbTop250Movies => 'IMDb үздік 250 фильм';

  @override
  String get imdbTop250TvShows => 'IMDb үздік 250 сериал';

  @override
  String get imdbMostPopularMovies => 'IMDb ең танымал фильмдер';

  @override
  String get imdbMostPopularTvShows => 'IMDb ең танымал сериалдар';

  @override
  String get imdbLowestRatedMovies => 'IMDb ең төмен бағаланған фильмдер';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb ең жоғары бағаланған ағылшын фильмдері';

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
