// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'ПРЕДПОЧИТАНИЯ ЗА АКАУНТА';

  @override
  String get interfaceLanguage => 'Език на интерфейса';

  @override
  String get systemLanguageDefault => 'Системен по подразбиране';

  @override
  String get signIn => 'Вход';

  @override
  String get empty => 'Празно';

  @override
  String connectingToServer(String serverName) {
    return 'Свързване към $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Парола';

  @override
  String get username => 'Потребителско име';

  @override
  String get email => 'Имейл';

  @override
  String get quickConnectInstruction =>
      'Въведете този код в уеб таблото за управление на вашия сървър:';

  @override
  String get waitingForAuthorization => 'Изчакване на разрешение...';

  @override
  String get back => 'Назад';

  @override
  String get serverUnavailable => 'Сървърът е недостъпен';

  @override
  String get loginFailed => 'Неуспешно влизане';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect не е наличен: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect не е наличен ($status): $detail';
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
  String get whosWatching => 'Кой гледа?';

  @override
  String get addUser => 'Добавяне на потребител';

  @override
  String get selectServer => 'Изберете Сървър';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV версия $version';
  }

  @override
  String get savedServers => 'Запазени сървъри';

  @override
  String get discoveredServers => 'Открити сървъри';

  @override
  String get noneFound => 'Няма намерени';

  @override
  String get unableToConnectToServer => 'Не може да се свърже със сървъра';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Добавете сървър';

  @override
  String get embyConnect => 'Emby Свържете се';

  @override
  String get removeServer => 'Премахване на сървъра';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Да се ​​премахне ли „$serverName“ от вашите сървъри?';
  }

  @override
  String get cancel => 'Отказ';

  @override
  String get remove => 'Премахване';

  @override
  String get connectToServer => 'Свържете се със сървъра';

  @override
  String get serverAddress => 'Адрес на сървъра';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Свържете се';

  @override
  String get secureStorageUnavailable => 'Сигурното хранилище не е налично';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV не можа да получи достъп до вашия системен ключодържател. Входът може да продължи, но защитеното съхранение на токени може да не е достъпно, докато ключодържателят не бъде отключен.';

  @override
  String get ok => 'добре';

  @override
  String get settingsAppearanceTheme => 'Тема на приложението';

  @override
  String get detailScreenStyle => 'Стил на екрана с детайли';

  @override
  String get detailScreenStyleSubtitle =>
      'Класически е оригиналното центрирано оформление на Moon TV. Модерен е адаптивно кинематографично оформление.';

  @override
  String get detailScreenStyleMoonfin => 'Класически';

  @override
  String get detailScreenStyleModern => 'Модерен';

  @override
  String get expandedTabs => 'Разгънати раздели';

  @override
  String get expandedTabsSubtitle =>
      'Автоматично показване на съдържанието на разделите при разглеждане. Изключете, за да отваряте и затваряте всеки раздел ръчно.';

  @override
  String get showTechnicalDetails => 'Показване на технически детайли?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Показване на кодек, резолюция и информация за потока в обобщението на банера';

  @override
  String get recommendationSystem => 'Система за препоръки';

  @override
  String get recommendationSystemSubtitle =>
      'Използвайте алгоритъма Moon TV Recommends за локалната библиотека или онлайн показателите за сходство на TMDb. Забележка: онлайн препоръките изискват разделът „Открийте“ да е настроен.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV Recommends';

  @override
  String get recommendationSystemTmdb => 'Сходство по TMDb';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Прилагане на ограничение по родителска оценка?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Ограничаване на предложенията на Moon TV Recommends според родителската оценка на целевата медия';

  @override
  String get interfaceStyle => 'Стил на интерфейса';

  @override
  String get interfaceStyleSubtitle =>
      'Автоматично съответства на вашето устройство. Изберете Apple или Material, за да наложите определен облик.';

  @override
  String get interfaceStyleAutomatic => 'Автоматично';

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
  String get glassQuality => 'Качество на стъклото';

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
      'Автоматично избира най-добрия стъклен ефект за това устройство. Пълно налага истинско размиване; Намалено използва олекотено стъкло, което пести GPU ресурси.';

  @override
  String get glassQualityAuto => 'Автоматично';

  @override
  String get glassQualityFull => 'Пълно';

  @override
  String get glassQualityReduced => 'Намалено';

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
      'Превключвайте между Moonfin и Neon Pulse без рестартиране на приложението';

  @override
  String get customThemeTitle => 'Персонализирана тема';

  @override
  String get customThemeSubtitle =>
      'Персонализираните теми променят визуалните елементи в Moon TV. Изберете една от тези опции според вашия стил.';

  @override
  String get keyboardPreferSystemIme => 'Предпочитам системна клавиатура';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Използвайте метода на въвеждане на вашето устройство по подразбиране за въвеждане на текст';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Класически';

  @override
  String get themeMoonfinSubtitle => 'Оригиналният изчистен стандартен вид.';

  @override
  String get themeNeonPulse => 'Неонов импулс';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave стил с пурпурно сияние, циан текст и по-силен хромиран контраст';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Стил с течно стъкло, плавно движещ се градиентен фон, матирани повърхности и акцент в Apple синьо';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Ретро пиксел-арт стил с плътна палитра, блокови рамки, резки сенки и пикселен шрифт';

  @override
  String get embyConnectSignInSubtitle => 'Влезте с вашия акаунт Emby Connect';

  @override
  String get emailOrUsername => 'Имейл или потребителско име';

  @override
  String get selectAServer => 'Изберете сървър';

  @override
  String get tryAgain => 'Опитайте отново';

  @override
  String get noLinkedServers =>
      'Няма сървъри, свързани с този Emby Connect акаунт';

  @override
  String get invalidEmbyConnectCredentials =>
      'Невалидни идентификационни данни за Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Невалидно потребителско име или парола за Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Сървърът не поддържа обмен на Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Мрежова грешка при свързване с Emby Свързване или избрания сървър';

  @override
  String get loadingLinkedServers => 'Свързаните сървъри се зареждат...';

  @override
  String get connectingToServerEllipsis => 'Свързване към сървър...';

  @override
  String get noReachableAddress => 'Не е предоставен достъпен адрес';

  @override
  String get invalidServerExchangeResponse =>
      'Невалиден отговор от крайната точка за обмен на сървъра';

  @override
  String unableToConnectTo(String target) {
    return 'Не може да се свърже с $target';
  }

  @override
  String get exitApp => 'Изход от Moon TV?';

  @override
  String get exitAppConfirmation => 'Сигурни ли сте, че искате да излезете?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Изход';

  @override
  String get gameMenu => 'Меню';

  @override
  String get gamePaused => 'На пауза';

  @override
  String get gameSaveState => 'Запазване на състоянието';

  @override
  String get games => 'Игри';

  @override
  String get gameLoadState => 'Зареждане на състоянието';

  @override
  String get gameFastForward => 'Превъртане напред';

  @override
  String get gameEmulatorSettings => 'Настройки на емулатора';

  @override
  String get gameNoCoreOptions => 'Това ядро няма настройваеми опции.';

  @override
  String get gameHoldToOpenMenu => 'Задръжте за меню';

  @override
  String get gamePlaybackUnsupported =>
      'Възпроизвеждането на игри още не се поддържа на това устройство.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Не можаха да бъдат заредени начални редове';

  @override
  String get noHomeRowsHint =>
      'Опитайте да обновите или намалите активните начални секции.';

  @override
  String get retryHomeRows => 'Повторен опит за начални редове';

  @override
  String get guide => 'Ръководство';

  @override
  String get recordings => 'Записи';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'График';

  @override
  String get noItemsFound => 'Няма намерени елементи';

  @override
  String get home => 'Начало';

  @override
  String get browseAll => 'Преглед на всички';

  @override
  String get genres => 'Жанрове';

  @override
  String get collectionPlaceholder =>
      'Елементите от колекцията ще се покажат тук';

  @override
  String get browseByLetter => 'Преглед по буква';

  @override
  String get alphabeticalBrowsePlaceholder => 'Тук ще се появи азбучен преглед';

  @override
  String get suggestions => 'Предложения';

  @override
  String get suggestionsPlaceholder => 'Предложените елементи ще се появят тук';

  @override
  String get failedToLoadLibraries => 'Неуспешно зареждане на библиотеки';

  @override
  String get noLibrariesFound => 'Няма намерени библиотеки';

  @override
  String get library => 'Библиотека';

  @override
  String get displaySettings => 'Настройки на дисплея';

  @override
  String get allGenres => 'Всички жанрове';

  @override
  String get noGenresFound => 'Няма намерени жанрове';

  @override
  String failedToLoadFolderError(String error) {
    return 'Неуспешно зареждане на папка: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Тази папка е празна';

  @override
  String itemCountLabel(int count) {
    return '$count елементи';
  }

  @override
  String get failedToLoadFavorites => 'Неуспешно зареждане на любими';

  @override
  String get retry => 'Опитайте отново';

  @override
  String get noFavoritesYet => 'Все още няма любими';

  @override
  String get favorites => 'Любими';

  @override
  String totalCountItems(int count) {
    return '$count Елементи';
  }

  @override
  String get continuing => 'Продължава';

  @override
  String get ended => 'Приключи';

  @override
  String get sortAndFilter => 'Сортиране и филтриране';

  @override
  String get sortBy => 'Сортиране по';

  @override
  String get display => 'Дисплей';

  @override
  String get small => 'малък';

  @override
  String get medium => 'Среден';

  @override
  String get large => 'Голям';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Жанрове';
  }

  @override
  String get views => 'Изгледи';

  @override
  String get albums => 'Албуми';

  @override
  String get albumArtists => 'Изпълнители на албуми';

  @override
  String get artists => 'Изпълнители';

  @override
  String get bookmarks => 'Отметки';

  @override
  String get noSavedBookmarks =>
      'Все още няма запазени отметки за това заглавие.';

  @override
  String get openBook => 'Отворете книгата';

  @override
  String get chapter => 'Глава';

  @override
  String get page => 'Страница';

  @override
  String get bookmark => 'Отметка';

  @override
  String get justNow => 'Току-що';

  @override
  String minutesAgo(int count) {
    return '$count преди мин';
  }

  @override
  String hoursAgo(int count) {
    return '$countпреди ч';
  }

  @override
  String daysAgo(int count) {
    return '$countпреди д';
  }

  @override
  String get discoverySubjects => 'Теми за откриване';

  @override
  String get pickDiscoverySubjects =>
      'Изберете кои тематични емисии да се показват в Discover.';

  @override
  String get apply => 'Прилагане';

  @override
  String get openLink => 'Отворете връзката';

  @override
  String get scanWithYourPhone => 'Сканирайте с телефона си';

  @override
  String get audiobookGenres => 'Жанрове аудиокниги';

  @override
  String get pickAudiobookGenres =>
      'Изберете кои жанрове да се показват в Audiobook Discover.';

  @override
  String get discoverAudiobooks => 'Открийте аудиокниги';

  @override
  String get librivoxDescription =>
      'Популярни обществени заглавия от LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count заглавия';
  }

  @override
  String get scrollLeft => 'Превъртете наляво';

  @override
  String get scrollRight => 'Превъртете надясно';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Не може да се зареди този жанр в момента.';

  @override
  String get continueReading => 'Продължете да четете';

  @override
  String get savedHighlights => 'Запазени акценти';

  @override
  String get continueListening => 'Продължете да слушате';

  @override
  String get listen => 'слушай';

  @override
  String get resume => 'Продължи';

  @override
  String get failedToLoadLibrary => 'Неуспешно зареждане на библиотеката';

  @override
  String get popularNow => 'Популярни сега';

  @override
  String get savedForLater => 'Запазено за по-късно';

  @override
  String get topListens => 'Най-добри слушания';

  @override
  String get unreadDiscoveries => 'Непрочетени открития';

  @override
  String get pickUpAgain => 'Вдигни отново';

  @override
  String get bookHighlightsDescription =>
      'Вашите книги с акценти, любими или напредък в четенето.';

  @override
  String get handPickedFromLibrary => 'Ръчно подбрани от вашата библиотека.';

  @override
  String get handPickedFromListeningQueue =>
      'Ръчно подбрани от вашата опашка за слушане.';

  @override
  String get booksWithHighlights =>
      'Книги с акценти, любими или напредък в четенето.';

  @override
  String get jumpBackNarration =>
      'Върнете се в разказ, без да търсите мястото си.';

  @override
  String get unreadBooksReady =>
      'Непрочетени книги, готови за следващия тих час.';

  @override
  String get quickAccessFavorites =>
      'Бърз достъп до книгите, към които се връщате.';

  @override
  String get searchAudiobooks => 'Търсете аудиокниги';

  @override
  String get searchYourLibrary => 'Търсете в библиотеката си';

  @override
  String get pickUpStory => 'Продължете историята от там, където сте я спрели';

  @override
  String get savedPlacesChapters => 'Вашите запазени места и недовършени глави';

  @override
  String authorsCount(int count) {
    return '$count автори';
  }

  @override
  String genresCount(int count) {
    return '$count жанрове';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% завършено';
  }

  @override
  String get readyWhenYouAre => 'Готови, когато сте';

  @override
  String get details => 'Подробности';

  @override
  String get listeningRoom => 'Стая за слушане';

  @override
  String get bookmarksAndProgress => 'Отметки и напредък';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count заглавия, подредени за сърфиране първо за четене.';
  }

  @override
  String get titles => 'Заглавия';

  @override
  String get allTitles => 'Всички заглавия';

  @override
  String get authors => 'автори';

  @override
  String get browseByAuthor => 'Преглед по автор';

  @override
  String get browseByGenre => 'Преглед по жанр';

  @override
  String get discover => 'Открийте';

  @override
  String get trendingTitlesOpenLibrary =>
      'Популярни заглавия по теми от Open Library.';

  @override
  String get noBookmarkedItems => 'Все още няма отбелязани елементи';

  @override
  String get nothingMatchesSection =>
      'Все още нищо не съответства на този раздел. Опитайте друг раздел или се върнете, след като синхронизирането на библиотеката приключи.';

  @override
  String noLabelFound(String label) {
    return 'Не е намерен $label';
  }

  @override
  String get folder => 'Папка';

  @override
  String get filters => 'Филтри';

  @override
  String get readingStatus => 'Състояние на четене';

  @override
  String get playedStatus => 'Играно състояние';

  @override
  String get readStatus => 'Прочетете';

  @override
  String get watched => 'Гледани';

  @override
  String get unwatched => 'Негледани';

  @override
  String get seriesStatus => 'Състояние на серията';

  @override
  String get allLibraries => 'Всички библиотеки';

  @override
  String get books => 'Книги';

  @override
  String get latestBooks => 'Последни книги';

  @override
  String get latestAudiobooks => 'Последни аудиокниги';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count книги',
      one: '1 книга',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Книга';

  @override
  String get bookFormatAudiobook => 'Аудиокнига';

  @override
  String bookPercentRead(int percent) {
    return '$percent% прочетено';
  }

  @override
  String bookTimeLeft(String time) {
    return 'остават $time';
  }

  @override
  String get bookHeroRead => 'Четене';

  @override
  String get bookHeroListen => 'Слушане';

  @override
  String get author => 'Автор';

  @override
  String get unknownAuthor => 'Неизвестен автор';

  @override
  String get uncategorized => 'Некатегоризиран';

  @override
  String get overview => 'Преглед';

  @override
  String get noLibrivoxDescription =>
      'Все още няма описание, предоставено от LibriVox за това заглавие.';

  @override
  String get readers => 'Читатели';

  @override
  String get openLinks => 'Отворете връзки';

  @override
  String get librivoxPage => 'LibriVox Страница';

  @override
  String get internetArchive => 'Интернет архив';

  @override
  String get rssFeed => 'RSS емисия';

  @override
  String get downloadZip => 'Изтеглете Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count секции';
  }

  @override
  String get noOpenLibraryOverview =>
      'Все още няма наличен преглед от Open Library за това заглавие.';

  @override
  String get subjects => 'Субекти';

  @override
  String get all => 'Всички';

  @override
  String booksCount(int count) {
    return '$count книги';
  }

  @override
  String get couldNotLoadSubject => 'Тази тема не можа да се зареди в момента.';

  @override
  String get audiobookDetails => 'Подробности за аудиокнигата';

  @override
  String authorsCountTitle(int count) {
    return '$count Автори';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аудиокниги',
      one: '1 аудиокнига',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Списък с песни';

  @override
  String get itemListPlaceholder => 'Тук ще се появи списък с артикули';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Изтриване';

  @override
  String get save => 'Запазване';

  @override
  String get moreLikeThis => 'Повече като това';

  @override
  String get castAndCrew => 'Актьори и екип';

  @override
  String get collection => 'Колекция';

  @override
  String get episodes => 'епизоди';

  @override
  String get seasons => 'Сезони';

  @override
  String get chapters => 'Глави';

  @override
  String get features => 'Характеристики';

  @override
  String get movies => 'Филми';

  @override
  String get musicVideos => 'Музикални видеоклипове';

  @override
  String get series => 'Сериали';

  @override
  String get other => 'други';

  @override
  String get discography => 'Дискография';

  @override
  String get similarArtists => 'Подобни изпълнители';

  @override
  String get tableOfContents => 'Съдържание';

  @override
  String get tracklist => 'Списък с песни';

  @override
  String discNumber(int number) {
    return 'Диск $number';
  }

  @override
  String get biography => 'Биография';

  @override
  String get authorDetails => 'Подробности за автора';

  @override
  String get noOverviewAvailable =>
      'Все още няма наличен преглед за това заглавие.';

  @override
  String get noBiographyAvailable => 'Няма налична биография за този автор.';

  @override
  String get noBooksFound => 'Няма намерени книги за този автор.';

  @override
  String get unableToLoadAuthorDetails =>
      'В момента не могат да се заредят подробности за автора.';

  @override
  String firstPublished(int year) {
    return 'Първо публикувано $year';
  }

  @override
  String published(int year) {
    return 'Публикувано $year';
  }

  @override
  String get publicationDateUnknown => 'Дата на публикуване неизвестна';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Сезона',
      one: '1 Сезон',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Завършва в $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Елементи';

  @override
  String get extras => 'Допълнения';

  @override
  String get behindTheScenes => 'Зад кулисите';

  @override
  String get deletedScenes => 'Изтрити сцени';

  @override
  String get featurettes => 'Кратки материали';

  @override
  String get interviews => 'Интервюта';

  @override
  String get scenes => 'Сцени';

  @override
  String get shorts => 'Късометражни филми';

  @override
  String timeRemaining(String time) {
    return 'остават $time';
  }

  @override
  String endsIn(String time) {
    return 'Завършва след $time';
  }

  @override
  String get view => 'Преглед';

  @override
  String get resumeReading => 'Възобновете четенето';

  @override
  String get read => 'Прочетете';

  @override
  String resumeFrom(String position) {
    return 'Възобновете от $position';
  }

  @override
  String get startOver => 'Започнете отначало';

  @override
  String get restart => 'Рестартирайте';

  @override
  String get readOffline => 'Четете офлайн';

  @override
  String get playOffline => 'Играйте офлайн';

  @override
  String get audio => 'аудио';

  @override
  String get subtitles => 'субтитри';

  @override
  String get version => 'Версия';

  @override
  String get cast => 'Предаване';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Трейлър';

  @override
  String get finished => 'Готово';

  @override
  String get unread => 'Непрочетено';

  @override
  String get favorited => 'Любими';

  @override
  String get favorite => 'Любима';

  @override
  String get playlist => 'Плейлист';

  @override
  String get downloaded => 'Изтеглено';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Изтегли всички';

  @override
  String get download => 'Изтегляне';

  @override
  String get deleteDownloaded => 'Изтриване на изтеглените';

  @override
  String get goToSeries => 'Отидете на Серия';

  @override
  String get editMetadata => 'Редактиране на метаданни';

  @override
  String get less => 'По-малко';

  @override
  String get more => 'повече';

  @override
  String get deleteItem => 'Изтриване на елемент';

  @override
  String get deletePlaylist => 'Изтриване на плейлист';

  @override
  String get deletePlaylistMessage =>
      'Да се ​​изтрие ли този плейлист от сървъра?';

  @override
  String get deleteItemMessage => 'Да се ​​изтрие ли този елемент от сървъра?';

  @override
  String get failedToDeletePlaylist => 'Неуспешно изтриване на плейлиста';

  @override
  String get failedToDeleteItem => 'Неуспешно изтриване на елемент';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Преименуване на плейлист';

  @override
  String get playlistName => 'Име на плейлиста';

  @override
  String get deleteDownloadedAlbum => 'Изтриване на изтегления албум';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Да се ​​изтрият ли изтеглените записи за „$title“?';
  }

  @override
  String get downloadedTracksDeleted => 'Изтеглените песни са изтрити';

  @override
  String get downloadedTracksDeleteFailed =>
      'Някои изтеглени песни не можаха да бъдат изтрити';

  @override
  String get noTracksLoaded => 'Няма заредени песни';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Не е зареден $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Изтегля се $title ($count елементи)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Сигурни ли сте, че искате да изтриете „$name“ от сървъра? Това действие не може да бъде отменено.';
  }

  @override
  String get itemDeleted => 'Елементът е изтрит';

  @override
  String get noPlayableTrailerFound =>
      'Няма намерен трейлър за възпроизвеждане.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Неподдържан формат на книгата: .$extension';
  }

  @override
  String get audioTrack => 'Аудио запис';

  @override
  String get subtitleTrack => 'Запис със субтитри';

  @override
  String get none => 'Без';

  @override
  String get downloadSubtitlesLabel => 'Изтегляне на субтитри...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Търсете с помощта на плъгина OpenSubtitles';

  @override
  String get downloadSubtitles => 'Изтегляне на субтитри';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Избраният субтитър е невалиден.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Изтеглени и избрани субтитри: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Субтитрите са изтеглени. Може да отнеме известно време, докато се появи, докато Jellyfin опреснява елемента.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Няма намерени отдалечени субтитри за $language.';
  }

  @override
  String get selectVersion => 'Изберете Версия';

  @override
  String versionNumber(int number) {
    return 'Версия $number';
  }

  @override
  String get downloadAllQuality => 'Изтеглете всички — качество';

  @override
  String get downloadQuality => 'Качество на изтегляне';

  @override
  String get originalFileNoReencoding =>
      'Оригинален файл, без повторно кодиране';

  @override
  String get originalFilesNoReencoding =>
      'Оригинални файлове, без повторно кодиране';

  @override
  String get noEpisodesLoaded => 'Няма заредени епизоди';

  @override
  String downloadingItem(String name, String quality) {
    return 'Изтегля се $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Изтриване на изтеглените файлове';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Изтриване на локални файлове за $typeLabel?\n\nТова ще освободи място за съхранение. Можете да изтеглите отново по-късно.';
  }

  @override
  String get downloadedFilesDeleted => 'Изтеглените файлове са изтрити';

  @override
  String get failedToDeleteFiles => 'Неуспешно изтриване на файлове';

  @override
  String get deleteFiles => 'Изтриване на файлове';

  @override
  String get director => 'ДИРЕКТОР';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'РЕЖИСЬОРИ';

  @override
  String get writer => 'СЦЕНАРИСТ';

  @override
  String get writers => 'СЦЕНАРИСТИ';

  @override
  String get studio => 'СТУДИО';

  @override
  String studioMoreCount(int count) {
    return '+$count още';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Епизоди';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Епизод $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Глава $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count песни',
      one: '1 песен',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count глави',
      one: '1 глава',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Роден $date';
  }

  @override
  String died(String date) {
    return 'Почина $date';
  }

  @override
  String age(int age) {
    return 'Възраст $age';
  }

  @override
  String get showLess => 'Покажи по-малко';

  @override
  String get readMore => 'Прочетете повече';

  @override
  String get shuffle => 'Разбъркай';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Разбъркване на цялата музика';

  @override
  String get carSignInPrompt => 'Влезте в Moon TV на телефона си';

  @override
  String get carServerUnreachable => 'Сървърът не е достъпен';

  @override
  String downloadsCount(int count) {
    return '$count изтегляния';
  }

  @override
  String get perfectMatch => 'Перфектно съвпадение';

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
  String get mono => 'Моно';

  @override
  String get stereo => 'Стерео';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Отдалечените субтитри $action изискват Jellyfin разрешение за управление на субтитри за този потребител.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Действието „$action“ за субтитрите не бе успешно: това видео не е намерено.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Отдалеченият субтитър $action не бе успешен: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Действието „$action“ за субтитрите не успя точно сега. Опитайте отново след малко.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Неуспешно $action отдалечени субтитри.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'всички изтеглени епизоди за „$name“';
  }

  @override
  String get deleteSeasonFiles => 'всички изтеглени епизоди през този сезон';

  @override
  String get stillWatching => 'Все още гледате?';

  @override
  String get unableToLoadTrailerStream =>
      'Не може да се зареди поток от трейлър.';

  @override
  String get trailerTimedOut =>
      'Времето за изчакване на трейлъра изтече при зареждане.';

  @override
  String get playbackFailedForTrailer =>
      'Неуспешно възпроизвеждане на този трейлър.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Предаването не е налично по време на офлайн възпроизвеждане.';

  @override
  String castActionFailed(String label, String error) {
    return 'Неуспешно действие $label: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Неуспешно задаване на звука на предаване: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Контроли';
  }

  @override
  String get deviceVolume => 'Сила на звука на устройството';

  @override
  String get unavailable => 'Недостъпен';

  @override
  String get syncPosition => 'Позиция за синхронизиране';

  @override
  String stopCast(String label) {
    return 'Спри $label';
  }

  @override
  String get queueIsEmpty => 'Опашката е празна';

  @override
  String trackNumber(int number) {
    return 'Проследяване на $number';
  }

  @override
  String get remotePlayback => 'Дистанционно възпроизвеждане';

  @override
  String get castingToGoogleCast => 'Предаване към Google Cast';

  @override
  String get castingViaAirPlay => 'Предаването чрез AirPlay';

  @override
  String get castingViaDlna => 'Предаването чрез DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds секунди';
  }

  @override
  String get longPressToUnlock => 'Натиснете дълго за отключване';

  @override
  String get off => 'Изкл.';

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
  String get bitrateOverride => 'Замяна на битрейт';

  @override
  String get audioDelay => 'Закъснение на звука';

  @override
  String delayMinusMs(int value) {
    return '-$valueмс';
  }

  @override
  String delayPlusMs(int value) {
    return '+$valueмс';
  }

  @override
  String get subtitleDelay => 'Забавяне на субтитрите';

  @override
  String get reset => 'Нулиране';

  @override
  String get playbackInformation => 'Информация за възпроизвеждане';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Възпроизвеждане';

  @override
  String get playMethod => 'Метод на игра';

  @override
  String get directPlay => 'Директна игра';

  @override
  String get transcoding => 'Транскодиране';

  @override
  String get transcodeReasons => 'Причини за прекодиране';

  @override
  String get player => 'Плейър';

  @override
  String get container => 'Контейнер';

  @override
  String get bitrate => 'Скорост на предаване';

  @override
  String get video => 'видео';

  @override
  String get resolution => 'Резолюция';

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
  String get videoBitrate => 'Видео битрейт';

  @override
  String get track => 'Писта';

  @override
  String get channels => 'Канали';

  @override
  String get audioBitrate => 'Аудио битрейт';

  @override
  String get sampleRate => 'Честота на извадка';

  @override
  String get format => 'Форматиране';

  @override
  String get type => 'Тип';

  @override
  String get external => 'Външен';

  @override
  String get embedded => 'Вграден';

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
    return '$protocol грешка в сесията';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Неуспешно зареждане на подробности за книгата: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Рендирането на EPUB в приложението все още не е налично на тази платформа.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Този формат (.$extension) все още не може да бъде изобразен в приложението.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Вграденото изобразяване на документи не е налично на тази платформа.';

  @override
  String get couldNotOpenExternalViewer =>
      'Не може да се отвори външен визуализатор.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Неуспешно отваряне на четеца в приложението: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Отметката вече е запазена в $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Добавена отметка: $label';
  }

  @override
  String get noBookmarksYet =>
      'Все още няма отметки.\nДокоснете иконата на отметка, докато четете, за да запазите позицията си.';

  @override
  String get noTableOfContentsAvailable => 'Няма налично съдържание';

  @override
  String pageLabel(int number) {
    return 'Страница $number';
  }

  @override
  String get position => 'Позиция';

  @override
  String get bookReader => 'Четец на книги';

  @override
  String formatExtension(String extension) {
    return 'Формат: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% прочетено';
  }

  @override
  String get updating => 'Актуализиране...';

  @override
  String get markUnread => 'Отбележете като непрочетено';

  @override
  String get markAsRead => 'Маркирайте като прочетено';

  @override
  String get reloadReader => 'Презаредете Reader';

  @override
  String get noPagesFound => 'Няма намерени страници.';

  @override
  String get failedToDecodePageImage =>
      'Неуспешно декодиране на изображението на страницата.';

  @override
  String resetZoom(String zoom) {
    return 'Нулиране на мащаба (${zoom}x)';
  }

  @override
  String get singlePage => 'Единична страница';

  @override
  String get twoPageSpread => 'Разширение от две страници';

  @override
  String get addBookmark => 'Добавяне на отметка';

  @override
  String get bookmarksEllipsis => 'Отметки...';

  @override
  String get markedAsRead => 'Означено като прочетено';

  @override
  String get markedAsUnread => 'Означено като непрочетено';

  @override
  String failedToUpdateReadState(String error) {
    return 'Неуспешно актуализиране на състоянието на четене: $error';
  }

  @override
  String get themeSystem => 'Тема: Система';

  @override
  String get themeLight => 'Тема: Светлина';

  @override
  String get themeDark => 'Тема: Тъмно';

  @override
  String get themeSepia => 'Тема: Сепия';

  @override
  String get invertColorsFixedLayout =>
      'Инвертиране на цветовете (фиксирано оформление)';

  @override
  String get invertColorsPdf => 'Инвертиране на цветовете (PDF)';

  @override
  String get preparingInAppReader => 'Подготвя се четец в приложението...';

  @override
  String get pdfDataNotAvailable => 'PDF данните не са налични.';

  @override
  String get readerFallbackModeActive => 'Резервният режим на четеца е активен';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Тази платформа не може да хоства вградената машина за документи за $extension файлове.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Използвайте Reload Reader след превключване към поддържана целева платформа (Android, iOS, macOS).';

  @override
  String get openExternally => 'Отворете външно';

  @override
  String get noEpubChaptersFound => 'Няма намерени EPUB глави.';

  @override
  String get readerNotReady => 'Читателят не е готов.';

  @override
  String get seriesRecordings => 'Записи от сериали';

  @override
  String get now => 'Сега';

  @override
  String get sports => 'Спорт';

  @override
  String get news => 'Новини';

  @override
  String get kids => 'деца';

  @override
  String get premiere => 'Премиера';

  @override
  String get guideTimeline => 'Ръководство Хронология';

  @override
  String failedToLoadGuide(String error) {
    return 'Неуспешно зареждане на ръководството: $error';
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
  String get noChannelsFound => 'Няма намерени канали';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'НА ЖИВО';

  @override
  String guideNextProgram(String time, String title) {
    return 'Следва: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'остават $minutes мин';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'остават $hours ч';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'остават $hours ч $minutes мин';
  }

  @override
  String get movie => 'Филм';

  @override
  String get removedFromFavoriteChannels => 'Премахнато от любимите канали';

  @override
  String get addedToFavoriteChannels => 'Добавен към любими канали';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Неуспешно актуализиране на любимия канал';

  @override
  String get unfavoriteChannel => 'Нелюбим канал';

  @override
  String get favoriteChannel => 'Любим канал';

  @override
  String get record => 'Запис';

  @override
  String get cancelRecordingAction => 'Отказ от записване';

  @override
  String get programSetToRecord => 'Програмата е настроена за запис';

  @override
  String get recordingCancelled => 'Записването е отменено';

  @override
  String get unableToCreateRecording => 'Не може да се създаде запис';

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
  String get watch => 'Гледай';

  @override
  String get close => 'Затвори';

  @override
  String failedToPlayChannel(String name) {
    return 'Неуспешно пускане на $name';
  }

  @override
  String get failedToLoadRecordings => 'Неуспешно зареждане на записи';

  @override
  String get scheduledInNext24Hours => 'Насрочено за следващите 24 часа';

  @override
  String get recentRecordings => 'Последни записи';

  @override
  String get tvSeries => 'Телевизионен сериал';

  @override
  String get failedToLoadSchedule => 'Неуспешно зареждане на графика';

  @override
  String get noScheduledRecordings => 'Няма планирани записи';

  @override
  String get cancelRecording => 'Отмяна на записа?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Да се ​​отмени ли планираният запис на „$name“?';
  }

  @override
  String get no => 'Не';

  @override
  String get yesCancel => 'Да, Отказ';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Анулирането на записа не бе успешно';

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
      'Неуспешно зареждане на записи на серии';

  @override
  String get noSeriesRecordings => 'Няма записи на сериали';

  @override
  String get cancelSeriesRecording => 'Отменете записа на серия';

  @override
  String get cancelSeriesRecordingQuestion => 'Анулиране на записа на серия?';

  @override
  String stopRecordingName(String name) {
    return 'Спиране на записа на „$name“?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Неуспешно отменяне на записа на серия';

  @override
  String get searchThisLibrary => 'Търсене в тази библиотека...';

  @override
  String get searchEllipsis => 'Търсене...';

  @override
  String noResultsForQuery(String query) {
    return 'Няма резултати за „$query“';
  }

  @override
  String searchFailedError(String error) {
    return 'Неуспешно търсене: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Тип акаунт за „Открийте“';

  @override
  String get jellyfinAccount => 'Акаунт на сървъра';

  @override
  String get localAccount => 'Местен';

  @override
  String get savedMedia => 'Запазени медии';

  @override
  String get tvShows => 'ТВ предавания';

  @override
  String get music => 'Музика';

  @override
  String get musicAlbums => 'Музикални албуми';

  @override
  String get noMediaInFilter => 'Няма медия в този филтър';

  @override
  String get noDownloadedMediaYet => 'Все още няма изтеглени медии';

  @override
  String get browseLibrary => 'Преглед на библиотеката';

  @override
  String get deleteDownload => 'Изтриване на изтеглянето';

  @override
  String removeItemAndFiles(String name) {
    return 'Да се ​​премахнат ли „$name“ и неговите файлове?';
  }

  @override
  String tracksCount(int count) {
    return '$count песни';
  }

  @override
  String get album => 'Албум';

  @override
  String get playAlbum => 'Възпроизвеждане на албум';

  @override
  String failedToLoadAlbum(String error) {
    return 'Неуспешно зареждане на албума: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Няма намерени изтеглени записи за $name.';
  }

  @override
  String get season => 'Сезон';

  @override
  String get errorLoadingEpisodes => 'Грешка при зареждане на епизоди';

  @override
  String get noDownloadedEpisodes => 'Няма изтеглени епизоди';

  @override
  String get deleteEpisode => 'Изтриване на епизод';

  @override
  String removeName(String name) {
    return 'Премахване на „$name“?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'С$season Е$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'Епизод $number';
  }

  @override
  String get seriesNotFound => 'Серията не е намерена';

  @override
  String get errorLoadingSeries => 'Грешка при зареждането на серията';

  @override
  String get downloadedEpisodes => 'Изтеглени епизоди';

  @override
  String seasonNumber(int number) {
    return 'Сезон $number';
  }

  @override
  String seasonChip(int number) {
    return 'С$number';
  }

  @override
  String get specials => 'Специални';

  @override
  String get deleteSeason => 'Изтриване на сезон';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Да се ​​изтрият ли всички изтеглени епизоди в $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епизода',
      one: '1 епизод',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Управление на съхранението';

  @override
  String get storageBreakdown => 'Разбивка на хранилището';

  @override
  String get downloadedItems => 'Изтеглени елементи';

  @override
  String get deleteAllDownloads => 'Изтриване на всички изтегляния';

  @override
  String get deleteAllDownloadsWarning =>
      'Това ще премахне всички изтеглени медийни файлове и не може да бъде отменено.';

  @override
  String get deleteAll => 'Изтриване на всички';

  @override
  String get deleteSelected => 'Изтриване на избраното';

  @override
  String deleteSelectedCount(int count) {
    return 'Да се ​​изтрият ли $count изтеглените елементи?';
  }

  @override
  String get musicAndAudiobooks => 'Музика и аудиокниги';

  @override
  String get images => 'Изображения';

  @override
  String get database => 'База данни';

  @override
  String ofStorageLimit(String limit) {
    return 'от $limit лимит';
  }

  @override
  String get settings => 'Настройки';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Удостоверяване';

  @override
  String get autoLoginServerManagement =>
      'Автоматично влизане, управление на сървъра';

  @override
  String get pinCode => 'PIN код';

  @override
  String get setUpPinCodeProtection => 'Настройте защита с ПИН код';

  @override
  String get parentalControls => 'Родителски контрол';

  @override
  String get contentRatingRestrictions =>
      'Ограничения за оценка на съдържанието';

  @override
  String get bitRateResolutionBehavior => 'Битрейт, резолюция, поведение';

  @override
  String get languageSizeAppearance => 'Език, размер, външен вид';

  @override
  String get qualityStorage => 'Качество, съхранение';

  @override
  String get serverSyncAndPluginStatus =>
      'Синхронизиране на сървъра и състояние на плъгина';

  @override
  String get mediaRequestIntegration => 'Интегриране на медийни заявки';

  @override
  String get switchServer => 'Превключване на сървър';

  @override
  String get signOut => 'Излезте';

  @override
  String get versionLicenses => 'Версия, лицензи';

  @override
  String get account => 'акаунт';

  @override
  String get signInAndSecurity => 'Вход и сигурност';

  @override
  String get administration => 'Администрация';

  @override
  String get serverSettingsUsersLibraries =>
      'Настройки на сървъра, потребители, библиотеки';

  @override
  String get customization => 'Персонализиране';

  @override
  String get themeAndLayout => 'Тема и оформление';

  @override
  String get videoAndSubtitles => 'Видео и субтитри';

  @override
  String get integrations => 'Интеграции';

  @override
  String get pluginAndRequests => 'Плъгин и заявки';

  @override
  String get customizeAccountPlaybackInterface =>
      'Персонализирайте поведението на акаунта, възпроизвеждането и интерфейса';

  @override
  String optionsCount(int count) {
    return '$count опции';
  }

  @override
  String get themeAndAppearance => 'Тема и външен вид';

  @override
  String get focusBorderColor => 'Цвят на рамката на фокуса';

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
  String get watchedIndicators => 'Наблюдавани индикатори';

  @override
  String get always => 'Винаги';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Скриване на ненаблюдавани';

  @override
  String get episodesOnly => 'Само епизоди';

  @override
  String get never => 'Никога';

  @override
  String get focusExpansionAnimation => 'Анимация за разширяване на фокуса';

  @override
  String get desktopUiScale =>
      'Мащаб на потребителския интерфейс на работния плот';

  @override
  String get scaleFocusedCards =>
      'Мащабирайте фокусирани или задържани карти и плочки';

  @override
  String get backgroundBackdrops => 'Фонови фонове';

  @override
  String get showBackdropImages =>
      'Показване на фонови изображения зад съдържанието';

  @override
  String get seriesThumbnails => 'Сериални миниатюри';

  @override
  String get seriesThumbnailsDescription =>
      'Само епизоди: използвайте произведения на серията, които съответстват на всеки тип изображение на ред';

  @override
  String get homeRowInfoOverlay => 'Наслагване с информация за начален ред';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Показване на заглавие и метаданни, когато преглеждате началните редове';

  @override
  String get clockDisplay => 'Дисплей на часовника';

  @override
  String get inMenus => 'В менюта';

  @override
  String get inVideo => 'Във видео';

  @override
  String get seasonalEffects => 'Сезонни ефекти';

  @override
  String get seasonalEffectsDescription =>
      'Визуални ефекти и сезонни декорации';

  @override
  String get snow => 'сняг';

  @override
  String get fireworks => 'Фойерверки';

  @override
  String get confetti => 'Конфети';

  @override
  String get fallingLeaves => 'Падащи листа';

  @override
  String get themeMusic => 'Тематична музика';

  @override
  String get playThemeMusicOnDetailPages =>
      'Пуснете тематична музика на страниците с подробности';

  @override
  String get themeMusicVolume => 'Сила на музиката на темата';

  @override
  String get themeMusicSettingsSubtitle =>
      'Страници с детайли, начални редове и сила на звука';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Тематична музика на Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Играйте, докато сърфирате в началния екран';

  @override
  String get loopThemeMusic => 'Повтаряне на тематичната музика';

  @override
  String get loopThemeMusicSubtitle =>
      'Повтаряне на записа вместо еднократно възпроизвеждане';

  @override
  String get detailsBackgroundBlur => 'Замъгляване на фона на детайлите';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Замъгляване на фона при сърфиране';

  @override
  String get maxStreamingBitrate => 'Макс. поточен битрейт';

  @override
  String get maxResolution => 'Максимална разделителна способност';

  @override
  String get playerZoomMode => 'Режим на мащабиране на играча';

  @override
  String get settingsScrollWheelAction => 'Колелце на мишката';

  @override
  String get settingsScrollWheelActionDescription =>
      'Изберете какво прави превъртането с колелцето на мишката върху видеото по време на възпроизвеждане.';

  @override
  String get scrollWheelActionOff => 'Изкл.';

  @override
  String get scrollWheelActionSeek => 'Превъртане (напред / назад)';

  @override
  String get scrollWheelActionVolume => 'Сила на звука';

  @override
  String get playerTooltipVolume => 'Сила на звука';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Автоматично изрязване';

  @override
  String get stretch => 'Разтягане';

  @override
  String get refreshRateSwitching => 'Превключване на скоростта на опресняване';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Мащаб по телевизията';

  @override
  String get scaleOnDevice => 'Мащаб на устройството';

  @override
  String get trickPlay => 'Игра на трикове';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Показване на миниатюри за визуализация при търсене';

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
  String get showDescriptionOnPause => 'Показване на описание на пауза';

  @override
  String get dimVideoShowOverview =>
      'Затъмняване на видеото и показване на общ текст, докато е на пауза';

  @override
  String get osdLockButton => 'Бутон за заключване на OSD';

  @override
  String get osdLockButtonDescription =>
      'Показване на бутон за заключване, който блокира въвеждането чрез докосване до дълго натискане';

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
  String get audioBehavior => 'Аудио поведение';

  @override
  String get directStream => 'Директен поток';

  @override
  String get downmixToStereo => 'Смесване към стерео';

  @override
  String get defaultAudioLanguage => 'Аудио език по подразбиране';

  @override
  String get fallbackAudioLanguage => 'Резервен език на звука';

  @override
  String get preferDefaultAudioTrack =>
      'Предпочитане на аудиозаписа по подразбиране';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Предпочитайте оригиналния аудиозапис пред локализирания дублаж.';

  @override
  String get preferAudioDescription => 'Предпочитане на записи с аудиоописание';

  @override
  String get preferAudioDescriptionDescription =>
      'Предпочитайте записите с аудиоописание пред обикновените.';

  @override
  String get transcodingAudio => 'Прекодиране (звук)';

  @override
  String get directStreamRemux => 'Директен поток (Remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Прекодиране (битрейт или резолюция)';

  @override
  String get transcodingVideoAndAudio => 'Прекодиране (видео и звук)';

  @override
  String get transcodingVideo => 'Прекодиране (видео)';

  @override
  String get autoServerDefault => 'Автоматично (по подразбиране на сървъра)';

  @override
  String get english => 'английски';

  @override
  String get spanish => 'испански';

  @override
  String get french => 'френски';

  @override
  String get german => 'немски';

  @override
  String get italian => 'италиански';

  @override
  String get portuguese => 'португалски';

  @override
  String get japanese => 'японски';

  @override
  String get korean => 'корейски';

  @override
  String get chinese => 'китайски';

  @override
  String get russian => 'руски';

  @override
  String get arabic => 'арабски';

  @override
  String get hindi => 'хинди';

  @override
  String get dutch => 'холандски';

  @override
  String get swedish => 'шведски';

  @override
  String get norwegian => 'норвежки';

  @override
  String get danish => 'датски';

  @override
  String get finnish => 'финландски';

  @override
  String get polish => 'полски';

  @override
  String get ac3Passthrough => 'AC3 преминаване';

  @override
  String get dtsPassthrough => 'DTS преминаване';

  @override
  String get trueHdSupport => 'Поддръжка на TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS аудио само към AVR; изисква поддръжка на приемник и DTS изходна песен';

  @override
  String get settingsAudioFallbackCodec => 'Аудио резервен кодек';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Изберете целевия формат за прекодиране на многоканален звук, когато изходният поток не може да се възпроизведе директно или да премине без обработка.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Автоматично разпознаване\n(Препоръчително)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(По подразбиране)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Само стерео)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Ефективен)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Без загуби)';

  @override
  String get settingsMaxAudioChannels => 'Максимален брой аудиоканали';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Задайте максималния брой канали на вашата аудиосистема. Звук с повече канали ще бъде смесен или преобразуван, за да се побере.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Автоматично разпознаване\n(Хардуер по подразбиране)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Моно';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Стерео';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Съраунд';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Квадрофоничен';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Съраунд';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Съраунд';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Съраунд';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Съраунд';

  @override
  String get settingsAudioPassthroughAdvanced => 'Преминаване (разширено)';

  @override
  String get settingsAudioCodecPassthrough => 'Кодек Passthrough';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Активирайте само формати, поддържани от вашия AVR или HDMI приемник.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 преминаване';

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
  String get settingsDetectedAudioCapabilities => 'Открити аудио възможности';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Все още няма налична моментна снимка на възможностите за изпълнение.';

  @override
  String get settingsAudioRouteLabel => 'Маршрут';

  @override
  String get settingsAudioDecodeLabel => 'Декодирай';

  @override
  String get settingsAudioPassthroughLabel => 'Преминаване';

  @override
  String get settingsAudioHdRoute => 'HD аудио маршрут';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Говорител';

  @override
  String get settingsAudioRouteHeadphones => 'Слушалки';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Диагностика';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Ниво на видео';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Видео диапазон';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Кодек за субтитри';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Разрешени аудио кодеци';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'HLS MPEG-TS аудио кодеци';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'HLS fMP4 аудио кодеци';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'аудио-spdif преминаване';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute =>
      'Активен аудио маршрут';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Поддръжка на Route HD Audio';

  @override
  String get nightMode => 'Нощен режим';

  @override
  String get compressDynamicRange => 'Компресирайте динамичния диапазон';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'Разширени mpv';

  @override
  String get enableCustomMpvConf => 'Активиране на потребителски mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Приложете указан от потребителя mpv.conf преди да започне възпроизвеждането';

  @override
  String get unsafeAdvancedMpvOptions => 'Небезопасни разширени mpv опции';

  @override
  String get unsafeMpvOptionsDescription =>
      'Позволете по-широк набор от mpv опции. Може да наруши поведението при възпроизвеждане.';

  @override
  String get hardwareDecoding => 'Хардуерно декодиране';

  @override
  String get hardwareDecodingSubtitle =>
      'Може да подобри производителността, но може да причини проблеми с възпроизвеждането на някои устройства.';

  @override
  String get nextUpAndQueuing => 'Следващ и на опашка';

  @override
  String get nextUpDisplay => 'Следващ дисплей';

  @override
  String get extended => 'Разширено';

  @override
  String get minimal => 'Минимална';

  @override
  String get nextUpTimeout => 'Време за изчакване на следващия';

  @override
  String secondsValue(int value) {
    return '$valueс';
  }

  @override
  String get mediaQueuing => 'Опашка за медии';

  @override
  String get autoQueueNextEpisodes =>
      'Автоматично нареждане на следващите епизоди';

  @override
  String get stillWatchingPrompt => 'Все още гледам подкана';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'След $episodes епизоди / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Възобновяване и пропускане';

  @override
  String get resumeRewind => 'Възобновяване Превъртане назад';

  @override
  String get unpauseRewind => 'Превъртане назад на пауза';

  @override
  String get fiveSeconds => '5 секунди';

  @override
  String get tenSeconds => '10 секунди';

  @override
  String get fifteenSeconds => '15 секунди';

  @override
  String get thirtySeconds => '30 секунди';

  @override
  String get skipBackLength => 'Пропускане на задната дължина';

  @override
  String get skipForwardLength => 'Прескачане на дължина напред';

  @override
  String get customMpvConfPath => 'Персонализиран mpv.conf път';

  @override
  String get notSetMpvConf =>
      'Не е зададено. Moon TV ще опита mpv.conf по подразбиране в папки app/data.';

  @override
  String get selectMpvConf => 'Изберете mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Настройките за стил (размер, цвят, отместване) се прилагат за базирани на текст субтитри (SRT, VTT, TTML). ASS/SSA субтитрите използват свой собствен вграден стил, освен ако „ASS/SSA Direct Play“ не е изключено. Растерните субтитри (PGS, DVB, VobSub) не могат да бъдат рестартирани.';

  @override
  String get defaultSubtitleLanguage => 'Език на субтитрите по подразбиране';

  @override
  String get defaultToNoSubtitles => 'По подразбиране няма субтитри';

  @override
  String get turnOffSubtitlesByDefault =>
      'Изключете субтитрите по подразбиране';

  @override
  String get subtitleSize => 'Размер на субтитрите';

  @override
  String get textFillColor => 'Цвят на запълване на текст';

  @override
  String get backgroundColor => 'Цвят на фона';

  @override
  String get textStrokeColor => 'Цвят на текста';

  @override
  String get subtitleCustomization => 'Персонализиране на субтитрите';

  @override
  String get subtitleCustomizationDescription =>
      'Персонализирайте външния вид на субтитрите';

  @override
  String get subtitleMode => 'Режим на субтитрите';

  @override
  String get subtitleModeFlagged => 'Маркирани';

  @override
  String get subtitleModeAlways => 'Винаги';

  @override
  String get subtitleModeForeign => 'Чуждоезични';

  @override
  String get subtitleModeForced => 'Принудителни';

  @override
  String get subtitleModeFlaggedDescription =>
      'Възпроизвежда записите, маркирани в метаданните на медийния файл като „по подразбиране“ или „принудителни“.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Автоматично зарежда и показва субтитри при всяко пускане на видео.';

  @override
  String get subtitleModeForeignDescription =>
      'Автоматично включва субтитрите, ако аудиозаписът по подразбиране е на чужд език.';

  @override
  String get subtitleModeForcedDescription =>
      'Зарежда само субтитрите, изрично маркирани с флага „принудителни“ в метаданните.';

  @override
  String get subtitleModeNoneDescription =>
      'Напълно изключва автоматичното зареждане на субтитри.';

  @override
  String get fallbackSubtitleLanguage => 'Резервен език на субтитрите';

  @override
  String get subtitleStream => 'Поток на субтитрите';

  @override
  String get subtitlePreviewText =>
      'Бързата кафява лисица прескача мързеливото куче';

  @override
  String get verticalOffset => 'Вертикално отместване';

  @override
  String get pgsDirectPlay => 'Директна игра на PGS';

  @override
  String get directPlayPgsSubtitles => 'Директно пускане на PGS субтитри';

  @override
  String get assSsaDirectPlay => 'ASS/SSA Директна игра';

  @override
  String get directPlayAssSsaSubtitles =>
      'Директно възпроизвеждане на ASS/SSA субтитри';

  @override
  String get white => 'Бяло';

  @override
  String get black => 'черен';

  @override
  String get yellow => 'Жълто';

  @override
  String get green => 'зелено';

  @override
  String get cyan => 'циан';

  @override
  String get red => 'червено';

  @override
  String get transparent => 'Прозрачен';

  @override
  String get semiTransparentBlack => 'Полупрозрачно черно';

  @override
  String get global => 'Глобален';

  @override
  String get desktop => 'Работен плот';

  @override
  String get mobile => 'Мобилен';

  @override
  String get tv => 'телевизор';

  @override
  String loadedProfileSettings(String profile) {
    return 'Заредени са настройките на $profile профил.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Неуспешно зареждане на настройките на профила $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Синхронизирани локални настройки към $profile профил.';
  }

  @override
  String get customizationProfile => 'Профил за персонализиране';

  @override
  String get customizationProfileDescription =>
      'Изберете профила за зареждане, редактиране и синхронизиране. Global се прилага навсякъде, освен ако профил на устройство не го замени. Зелената точка маркира текущия ви профил на устройството.';

  @override
  String get loadProfile => 'Заредете профил';

  @override
  String get syncing => 'Синхронизиране...';

  @override
  String get syncToProfile => 'Синхронизиране с профил';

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
  String get profileSyncHidden => 'Синхронизирането на профили е скрито';

  @override
  String get enablePluginSyncDescription =>
      'Активирайте синхронизирането на сървърни добавки в настройките на добавките, за да покажете контролите на профила тук.';

  @override
  String get quality => 'качество';

  @override
  String get defaultDownloadQuality => 'Качество на изтегляне по подразбиране';

  @override
  String get network => 'мрежа';

  @override
  String get wifiOnlyDownloads => 'Изтегляния само за WiFi';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Показване на изтеглянията на сървъра';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Позволете на администратора на сървъра да вижда вашите прекодирани изтегляния в таблото за управление';

  @override
  String get onlyDownloadOnWifi => 'Изтегляйте само когато сте свързани с WiFi';

  @override
  String get storage => 'Съхранение';

  @override
  String get storageUsed => 'Използвано място за съхранение';

  @override
  String get manage => 'Управлявайте';

  @override
  String get calculating => 'Изчислява се...';

  @override
  String get downloadLocation => 'Местоположение за изтегляне';

  @override
  String get defaultLabel => 'По подразбиране';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Запазване в папка за изтегляния';

  @override
  String get downloadsVisibleToOtherApps =>
      'Изтегляния/MoonTV, видими за други приложения';

  @override
  String get dangerZone => 'Опасна зона';

  @override
  String get clearAllDownloads => 'Изчистване на всички изтегляния';

  @override
  String get original => 'Оригинален';

  @override
  String get changeDownloadLocation =>
      'Промяна на местоположението за изтегляне';

  @override
  String get changeDownloadLocationDescription =>
      'Новите изтегляния ще бъдат запазени в избраната папка. Съществуващите изтегляния ще останат в текущото си местоположение и могат да се управляват от настройките за съхранение.';

  @override
  String get confirm => 'Потвърдете';

  @override
  String get cannotWriteToFolder =>
      'Не може да се записва в избраната папка. Моля, изберете друго местоположение или дайте разрешения за съхранение.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Запазване в папка за изтегляния?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Изтеглените медии ще бъдат запазени в Downloads/MoonTV на вашето устройство. Тези файлове ще бъдат видими за други приложения, като вашата галерия или музикален плейър.\n\nСъществуващите изтегляния ще останат в текущото си местоположение.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Активиране';

  @override
  String get clearAllDownloadsWarning =>
      'Това ще изтрие всички изтеглени медии и не може да бъде отменено.';

  @override
  String get clearAll => 'Изчистване на всички';

  @override
  String get navigationStyle => 'Стил на навигация';

  @override
  String get topBar => 'Горна лента';

  @override
  String get leftSidebar => 'Лява странична лента';

  @override
  String get showShuffleButton => 'Показване на бутона за разбъркване';

  @override
  String get showGenresButton => 'Показване на бутона за жанрове';

  @override
  String get showFavoritesButton => 'Показване на бутона за любими';

  @override
  String get showLibrariesInToolbar =>
      'Показване на библиотеки в лентата с инструменти';

  @override
  String get navbarAlwaysExpanded => 'Винаги разгънати надписи в навигацията';

  @override
  String get showSeerrButton => 'Показване на бутона „Открийте“';

  @override
  String get navbarOpacity => 'Непрозрачност на навигационната лента';

  @override
  String get navbarColor => 'Цвят на навигационната лента';

  @override
  String get gray => 'Сив';

  @override
  String get darkBlue => 'Тъмно синьо';

  @override
  String get purple => 'Лилаво';

  @override
  String get teal => 'Тил';

  @override
  String get navy => 'ВМС';

  @override
  String get charcoal => 'дървени въглища';

  @override
  String get brown => 'кафяво';

  @override
  String get darkRed => 'Тъмно червено';

  @override
  String get darkGreen => 'Тъмно зелено';

  @override
  String get slate => 'шисти';

  @override
  String get indigo => 'Индиго';

  @override
  String get libraryDisplay => 'Библиотечен дисплей';

  @override
  String get posterSize => 'Размер на плаката';

  @override
  String get extraLarge => 'Изключително голям';

  @override
  String get imageType => 'Тип изображение';

  @override
  String get posterLabel => 'Плакат';

  @override
  String get thumbnailLabel => 'Миниатюра';

  @override
  String get bannerLabel => 'Банер';

  @override
  String get overridePerLibrarySettings =>
      'Замяна на настройките за всяка библиотека';

  @override
  String get applyImageTypeToAllLibraries =>
      'Прилагане на тип изображение към всички библиотеки';

  @override
  String get multiServerLibraries => 'Мулти-сървърни библиотеки';

  @override
  String get showLibrariesFromAllServers =>
      'Показване на библиотеки от всички свързани сървъри';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Активиране на изглед на папка';

  @override
  String get showFolderBrowsingOption =>
      'Показване на опцията за разглеждане на папки';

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
  String get groupItemsIntoCollections => 'Групиране на елементите в колекции';

  @override
  String get hideCollectionAssociatedItems =>
      'Скриване на елементите, свързани с колекция, при разглеждане на библиотеките';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Бележка за групирането на библиотеката';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'За да използвате тази настройка, уверете се, че настройките на библиотеката „Групиране на филмите в колекции“ и/или „Групиране на сериалите в колекции“ са включени в настройките за показване на вашата библиотека на сървъра.';

  @override
  String get libraryVisibility => 'Видимост на библиотеката';

  @override
  String get libraryVisibilityDescription =>
      'Превключване на видимостта на началната страница за библиотека. Рестартирайте Moon TV, за да влязат в сила промените.';

  @override
  String get showInNavigation => 'Показване в навигацията';

  @override
  String get showInLatestMedia => 'Показване в най-новите медии';

  @override
  String get sourceLibraries => 'Библиотеки с източници';

  @override
  String get unknown => 'Неизвестен';

  @override
  String get sourceCollections => 'Изходни колекции';

  @override
  String get excludedGenres => 'Изключени жанрове';

  @override
  String get selectAll => 'Изберете Всички';

  @override
  String itemsSelected(int count) {
    return '$count избрано';
  }

  @override
  String get mediaBar => 'Медийна лента';

  @override
  String get mediaSources => 'Медийни източници';

  @override
  String get behavior => 'Поведение';

  @override
  String get seconds => 'секунди';

  @override
  String get localPreviews => 'Местни визуализации';

  @override
  String get localPreviewsDescription =>
      'Конфигурирайте визуализации на трейлъри, медии и аудио.';

  @override
  String get mediaBarMode => 'Стил на медийната лента';

  @override
  String get mediaBarModeDescription =>
      'Изберете между различни стилове на медийната лента или я изключете';

  @override
  String get mediaBarModeMoonfin => 'Класически';

  @override
  String get mediaBarModeMakd => 'МакД';

  @override
  String get mediaBarModeOff => 'Изкл.';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Активиране на медийната лента';

  @override
  String get showFeaturedContentSlideshow =>
      'Показване на слайдшоу с представено съдържание на началната страница';

  @override
  String get contentType => 'Тип съдържание';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Филми и телевизионни предавания';

  @override
  String get moviesOnly => 'Само филми';

  @override
  String get tvShowsOnly => 'Само телевизионни предавания';

  @override
  String get itemCount => 'Брой артикули';

  @override
  String get noneSelected => 'Няма избрани';

  @override
  String get noneExcluded => 'Никой не е изключен';

  @override
  String get autoAdvance => 'Автоматичен аванс';

  @override
  String get autoAdvanceSlides => 'Автоматично преминаване към следващия слайд';

  @override
  String get autoAdvanceInterval => 'Интервал за автоматично изпреварване';

  @override
  String get trailerPreview => 'Преглед на трейлър';

  @override
  String get autoPlayTrailers =>
      'Автоматично пускане на трейлъри в медийната лента след 3 секунди';

  @override
  String get trailerAudio => 'Звук на трейлърите';

  @override
  String get enableTrailerAudio =>
      'Включване на звука за трейлърите в медийната лента';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'Преглед на епизод';

  @override
  String get mediaPreview => 'Преглед на медиите';

  @override
  String get episodePreviewDescription =>
      'Възпроизвеждане на 30-секунден вграден преглед на фокусирани, задържани или дълго натиснати карти';

  @override
  String get mediaPreviewDescription =>
      'Възпроизвеждане на 30-секунден вграден преглед на фокусирани, задържани или дълго натиснати карти';

  @override
  String get previewAudio => 'Преглед на аудио';

  @override
  String get enablePreviewAudio =>
      'Активирайте аудио за визуализации на трейлъри и епизоди';

  @override
  String get latestMedia => 'Най-новите медии';

  @override
  String get recentlyReleased => 'Наскоро пуснат';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Моите медии';

  @override
  String get myMediaSmall => 'Моите медии (малки)';

  @override
  String get continueWatching => 'Продължете да гледате';

  @override
  String get resumeAudio => 'Възобновяване на звука';

  @override
  String get resumeBooks => 'Резюме Книги';

  @override
  String get activeRecordings => 'Активни записи';

  @override
  String get nextUp => 'Следващ';

  @override
  String get playlists => 'Плейлисти';

  @override
  String get liveTV => 'Телевизия на живо';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Начало Раздели';

  @override
  String get resetToDefaults => 'Възстановяване на настройките по подразбиране';

  @override
  String get homeRowPosterSize => 'Размер на постера на началния ред';

  @override
  String get perRowImageTypeSelection => 'Избор на тип изображение на ред';

  @override
  String get configureImageTypeForEachRow =>
      'Конфигурирайте типа на изображението за всеки активиран начален ред';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Обединете Продължете да гледате и Следващия';

  @override
  String get combineBothRows => 'Комбинирайте двата реда в една начална секция';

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
  String get fullScreenRows => 'Разгънати начални редове';

  @override
  String get fullScreenRowsDescription =>
      'Ограничаване до 1 начален ред на екран';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Тип изображение на ред';

  @override
  String get perRowSettings => 'Настройки за всеки ред';

  @override
  String get autoLogin => 'Автоматично влизане';

  @override
  String get lastUser => 'Последен потребител';

  @override
  String get currentUser => 'Текущ потребител';

  @override
  String get alwaysAuthenticate => 'Винаги удостоверявай';

  @override
  String get requirePasswordWithToken =>
      'Изискване на парола дори със съхранен токен';

  @override
  String get confirmExit => 'Потвърдете Изход';

  @override
  String get showConfirmationBeforeExiting =>
      'Показване на потвърждение преди излизане';

  @override
  String get blockContentWithRatings =>
      'Блокирайте съдържание със следните оценки:';

  @override
  String get noContentRatingsFound =>
      'Все още няма намерени оценки на съдържанието на този сървър.';

  @override
  String get couldNotLoadServerRatings =>
      'Оценките на сървъра не можаха да се заредят. Показват се само запазените оценки.';

  @override
  String get couldNotRefreshRatings =>
      'Оценките не можаха да се обновят от сървъра. Показване на запазени оценки.';

  @override
  String get enablePinCode => 'Активирайте PIN кода';

  @override
  String get requirePinToAccess => 'Изискване на ПИН за достъп до вашия акаунт';

  @override
  String get changePin => 'Промяна на PIN';

  @override
  String get setNewPinCode => 'Задайте нов ПИН код';

  @override
  String get removePin => 'Премахване на PIN';

  @override
  String get removePinProtection => 'Премахнете защитата с ПИН код';

  @override
  String get screensaver => 'Скрийнсейвър';

  @override
  String get inAppScreensaver => 'Скрийнсейвър в приложението';

  @override
  String get enableBuiltInScreensaver => 'Активирайте вградения скрийнсейвър';

  @override
  String get mode => 'Режим';

  @override
  String get libraryArt => 'Библиотечен чл';

  @override
  String get logo => 'Лого';

  @override
  String get clock => 'Часовник';

  @override
  String get timeout => 'Време за изчакване';

  @override
  String minutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String get dimmingLevel => 'Ниво на затъмняване';

  @override
  String get maxAgeRating => 'Максимална възрастова оценка';

  @override
  String get any => 'Всякакви';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Изискване на възрастова оценка';

  @override
  String get onlyShowRatedContent => 'Показвайте само оценено съдържание';

  @override
  String get showClock => 'Показване на часовник';

  @override
  String get displayClockDuringScreensaver =>
      'Показване на часовник по време на скрийнсейвър';

  @override
  String get clockModeStatic => 'Статичен';

  @override
  String get clockModeBouncing => 'Подскачащ';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Критика)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Публика)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Метакритичен';

  @override
  String get metacriticUser => 'Metacritic (потребител)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Пощенска кутияd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Рейтинг на общността';

  @override
  String get ratings => 'Оценки';

  @override
  String get additionalRatings => 'Допълнителни оценки';

  @override
  String get showMdbListAndTmdbRatings => 'Показване на MDBList и TMDB оценки';

  @override
  String get ratingLabels => 'Етикети за оценка';

  @override
  String get showLabelsNextToIcons =>
      'Показване на етикети до иконите за оценка';

  @override
  String get ratingBadges => 'Значки за оценка';

  @override
  String get showDecorativeBadges =>
      'Показване на декоративни значки зад оценките';

  @override
  String get episodeRatings => 'Оценки на епизодите';

  @override
  String get showRatingsOnEpisodes => 'Показване на оценки за отделни епизоди';

  @override
  String get ratingSources => 'Източници на рейтинг';

  @override
  String get ratingSourcesDescription =>
      'Активирайте и пренаредете източниците на оценка, показани в приложението';

  @override
  String get pluginLabel => 'Приставка Moonbase';

  @override
  String get pluginDetected => 'Добавката е открита';

  @override
  String get pluginNotDetected => 'Приставката не е открита';

  @override
  String get pluginDetectedDescription =>
      'Открит е сървърен плъгин. Синхронизирането се активира автоматично при първото намиране на приставката.';

  @override
  String get pluginNotDetectedDescription =>
      'Сървърният плъгин в момента не е открит. Локалните настройки все още използват своите запазени стойности или вградени настройки по подразбиране.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nВерсия: $version';
  }

  @override
  String get availableServices => 'Налични услуги';

  @override
  String get serverPluginSync => 'Синхронизиране на сървърни добавки';

  @override
  String get syncSettingsWithPlugin =>
      'Синхронизирайте настройките със сървърния плъгин';

  @override
  String get whatSyncControls => 'Какви контроли за синхронизиране';

  @override
  String get syncControlsDescription =>
      'Синхронизирането контролира само дали поддържаните от плъгини настройки се изпращат и изтеглят от сървъра. Изборът на профил и действията за синхронизиране на профил са в настройките за персонализиране, когато синхронизирането на плъгини е активирано.';

  @override
  String get recentRequests => 'Последни заявки';

  @override
  String get recentlyAdded => 'Наскоро добавени';

  @override
  String get trending => 'Тенденции';

  @override
  String get popularMovies => 'Популярни филми';

  @override
  String get movieGenres => 'Филмови жанрове';

  @override
  String get upcomingMovies => 'Предстоящи филми';

  @override
  String get studios => 'Студия';

  @override
  String get popularSeries => 'Популярни сериали';

  @override
  String get seriesGenres => 'Жанрове сериали';

  @override
  String get upcomingSeries => 'Предстоящи серии';

  @override
  String get networks => 'мрежи';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Открийте';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults =>
      'Възстановяване на редовете по подразбиране';

  @override
  String get enableSeerr => 'Активирайте „Открийте“';

  @override
  String get showSeerrInNavigation =>
      'Показване на „Открийте“ в навигацията (изисква настройка на сървъра)';

  @override
  String get seerrUnavailable =>
      'Недостъпно, тъй като разделът „Открийте“ е изключен на сървъра.';

  @override
  String get nsfwFilter => 'NSFW филтър';

  @override
  String get hideAdultContent =>
      'Скриване на съдържание за възрастни в резултатите';

  @override
  String get seerrNotificationsSection => 'Известия';

  @override
  String get seerrNotifyNewRequestsTitle => 'Известия за нови заявки';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Известие, когато някой подаде заявка';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Актуализации на заявките';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Одобрени, отхвърлени и добавени в библиотеката ви';

  @override
  String get seerrNotifyIssuesTitle => 'Актуализации на проблемите';

  @override
  String get seerrNotifyIssuesSubtitle => 'Нови проблеми, отговори и решения';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'Влезли сте като: $username';
  }

  @override
  String get discoverRows => 'Страница „Открийте“';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Изберете редовете, които да се показват на страницата „Открийте“. Плъзнете, за да пренаредите. Подредбата ви се пренася и на другите ви устройства.';

  @override
  String get discoverRowsDescription =>
      'Изберете редовете, които да се показват на страницата „Открийте“. Плъзнете, за да пренаредите.';

  @override
  String get enabled => 'Включено';

  @override
  String get hidden => 'Скрити';

  @override
  String get aboutTitle => 'За';

  @override
  String versionValue(String version) {
    return 'Версия $version';
  }

  @override
  String get openSourceLicenses => 'Лицензи за отворен код';

  @override
  String get sourceCode => 'Изходен код';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Проверете за актуализации сега';

  @override
  String get checksLatestDesktopRelease =>
      'Проверява най-новата версия за настолен компютър за тази платформа';

  @override
  String get youAreUpToDate => 'Вие сте в крак с времето.';

  @override
  String get couldNotCheckForUpdates =>
      'Не можах да проверя за актуализации в момента.';

  @override
  String get noCompatibleUpdate =>
      'Не е намерен съвместим пакет за актуализация за тази платформа.';

  @override
  String get updateChecksNotSupported =>
      'Проверките за актуализации не се поддържат на тази платформа.';

  @override
  String get updateNotificationsDisabled =>
      'Известията за актуализиране са деактивирани.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Моля, изчакайте, преди да проверите отново.';

  @override
  String get latestUpdateAlreadyShown =>
      'Последната актуализация вече беше показана.';

  @override
  String get updateAvailable => 'Налична актуализация.';

  @override
  String updateAvailableVersion(String version) {
    return 'Налична актуализация: v$version';
  }

  @override
  String get updateNotifications => 'Известия за актуализиране';

  @override
  String get showWhenUpdatesAvailable => 'Покажи кога са налични актуализации';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Наличен';
  }

  @override
  String get readReleaseNotes => 'Прочетете бележките по изданието';

  @override
  String get downloadingUpdate => 'Актуализацията се изтегля...';

  @override
  String get updateDownloadFailed =>
      'Изтеглянето на актуализацията не бе успешно. Моля, опитайте отново.';

  @override
  String get openReleasesPage => 'Отворете страницата за издания';

  @override
  String get navigation => 'Навигация';

  @override
  String get watchedIndicatorsBackdrops => 'Гледани индикатори, фонове';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Цвят на фокуса, наблюдавани индикатори, фонове';

  @override
  String get navbarStyleToolbarAppearance =>
      'Стил на навигационната лента, бутони на лентата с инструменти, външен вид';

  @override
  String get reorderToggleHomeRows =>
      'Пренаредете и превключете началните редове';

  @override
  String get featuredContentAppearance => 'Представено съдържание, външен вид';

  @override
  String get posterSizeImageTypeFolderView =>
      'Размер на плаката, тип изображение, изглед на папка';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB и източници на рейтинг';

  @override
  String get storageLimit => 'Лимит за съхранение';

  @override
  String get noLimit => 'Без ограничение';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Лимит на кеша за изображения';

  @override
  String get clearImageCache => 'Изчистване на кеша за изображения';

  @override
  String get imageCacheCleared => 'Кешът за изображения е изчистен';

  @override
  String get clear => 'Изчисти';

  @override
  String get browse => 'Прегледайте';

  @override
  String get seerr => 'Открийте';

  @override
  String get noResults => 'Няма резултати';

  @override
  String get seerrAvailableStatus => 'Наличен';

  @override
  String get seerrRequestedStatus => 'Поискано';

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
    return 'Изтегляне · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Импортиране';

  @override
  String itemsCount(int count) {
    return '$count Елементи';
  }

  @override
  String get seerrSettings => 'Настройки на „Открийте“';

  @override
  String get requestMore => 'Поискайте повече';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Заявка';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Отказ от заявка';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Играйте в Moon TV';

  @override
  String requestedByName(String name) {
    return 'Поискано от $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Одобряване';

  @override
  String get declineAction => 'Откажи';

  @override
  String get similar => 'подобни';

  @override
  String get recommendations => 'Препоръки';

  @override
  String cancelRequestForTitle(String title) {
    return 'Анулиране на заявка за „$title“?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Анулиране на $count заявки за „$title“?';
  }

  @override
  String get keep => 'Запазете';

  @override
  String get itemNotFoundInLibrary =>
      'Елементът не е намерен във вашата Moon TV библиотека';

  @override
  String get errorSearchingLibrary => 'Грешка при търсене на библиотека';

  @override
  String budgetAmount(String amount) {
    return 'Бюджет: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Приходи: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Заявка $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Изпратете заявка';

  @override
  String get allSeasons => 'Всички сезони';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Разширени опции';

  @override
  String get noServiceServersConfigured =>
      'Няма конфигурирани сервизни сървъри';

  @override
  String get server => 'сървър';

  @override
  String get qualityProfile => 'Качествен профил';

  @override
  String get rootFolder => 'Основна папка';

  @override
  String get showMore => 'Покажи повече';

  @override
  String get appearances => 'Участия';

  @override
  String get crewSection => 'Екипаж';

  @override
  String ageValue(int age) {
    return 'възраст $age';
  }

  @override
  String get noRequests => 'Няма заявки';

  @override
  String get pendingStatus => 'В очакване';

  @override
  String get declinedStatus => 'Отказано';

  @override
  String get partiallyAvailable => 'Частично наличен';

  @override
  String get downloadingStatus => 'Изтегля се';

  @override
  String get approvedStatus => 'Одобрено';

  @override
  String get notRequestedStatus => 'Не е поискано';

  @override
  String get blocklistedStatus => 'Блокиран';

  @override
  String get deletedStatus => 'Изтрито';

  @override
  String get failedStatus => 'Неуспешно';

  @override
  String get processingStatus => 'Обработва се';

  @override
  String modifiedByName(String name) {
    return 'Променено от $name';
  }

  @override
  String get completedStatus => 'Завършено';

  @override
  String get requestErrorDuplicate => 'Това заглавие вече е заявено';

  @override
  String get requestErrorQuota => 'Достигнат е лимитът на заявките';

  @override
  String get requestErrorBlocklisted => 'Това заглавие е в списъка с блокирани';

  @override
  String get requestErrorNoSeasons => 'Няма останали сезони за заявяване';

  @override
  String get requestErrorPermission =>
      'Нямате разрешение да направите тази заявка';

  @override
  String get seerrRequestsTitle => 'Заявки';

  @override
  String get seerrIssuesTitle => 'Проблеми';

  @override
  String get sortNewest => 'Най-нови';

  @override
  String get sortLastModified => 'Последно променени';

  @override
  String get noIssues => 'Няма проблеми';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Остават $remaining от $limit заявки за филми';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Остават $remaining от $limit заявки за сезони';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Част от $name';
  }

  @override
  String get viewCollection => 'Преглед на колекцията';

  @override
  String get requestCollection => 'Заявяване на колекцията';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total филма · $available налични';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Заявяване на $count филма';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Заявяване на $current от $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Заявени са $count филма';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Заявени са $ok от $total филма';
  }

  @override
  String get collectionAllRequested =>
      'Всички филми вече са налични или заявени';

  @override
  String get reportIssue => 'Докладване на проблем';

  @override
  String get issueTypeVideo => 'Видео';

  @override
  String get issueTypeAudio => 'Звук';

  @override
  String get whatsWrong => 'Какъв е проблемът?';

  @override
  String get allEpisodes => 'Всички епизоди';

  @override
  String get episode => 'Епизод';

  @override
  String get openStatus => 'Отворен';

  @override
  String get resolvedStatus => 'Решен';

  @override
  String get resolveAction => 'Разрешаване';

  @override
  String get reopenAction => 'Отваряне отново';

  @override
  String reportedByName(String name) {
    return 'Докладвано от $name';
  }

  @override
  String commentsCount(int count) {
    return '$count коментара';
  }

  @override
  String get addComment => 'Добавете коментар';

  @override
  String get deleteIssueConfirm => 'Изтриване на този проблем?';

  @override
  String get submitReport => 'Изпращане на доклада';

  @override
  String get tmdbScore => 'TMDB резултат';

  @override
  String get releaseDateLabel => 'Дата на издаване';

  @override
  String get firstAirDateLabel => 'Първа дата за ефир';

  @override
  String get revenueLabel => 'приходи';

  @override
  String get runtimeLabel => 'Време за изпълнение';

  @override
  String get budgetLabel => 'Бюджет';

  @override
  String get originalLanguageLabel => 'Оригинален език';

  @override
  String get seasonsLabel => 'Сезони';

  @override
  String get episodesLabel => 'епизоди';

  @override
  String get access => 'Достъп';

  @override
  String get add => 'Добавяне';

  @override
  String get address => 'Адрес';

  @override
  String get analytics => 'Анализ';

  @override
  String get catalog => 'Каталог';

  @override
  String get content => 'Съдържание';

  @override
  String get copy => 'копие';

  @override
  String get create => 'Създавайте';

  @override
  String get disable => 'Деактивиране';

  @override
  String get done => 'Готово';

  @override
  String get edit => 'Редактиране';

  @override
  String get encoding => 'Кодиране';

  @override
  String get error => 'Грешка';

  @override
  String get forward => 'Напред';

  @override
  String get general => 'Общи';

  @override
  String get go => 'върви';

  @override
  String get install => 'Инсталирайте';

  @override
  String get installed => 'Инсталиран';

  @override
  String get interval => 'Интервал';

  @override
  String get name => 'Име';

  @override
  String get networking => 'Работа в мрежа';

  @override
  String get next => 'Следващ';

  @override
  String get path => 'Пътека';

  @override
  String get paused => 'На пауза';

  @override
  String get permissions => 'Разрешения';

  @override
  String get play => 'Пусни';

  @override
  String get pause => 'Пауза';

  @override
  String get processing => 'Обработка';

  @override
  String get profile => 'Профил';

  @override
  String get provider => 'Доставчик';

  @override
  String get refresh => 'Опресняване';

  @override
  String get remote => 'Дистанционно';

  @override
  String get rename => 'Преименуване';

  @override
  String get revoke => 'Отмени';

  @override
  String get role => 'Роля';

  @override
  String get root => 'корен';

  @override
  String get run => 'Бягай';

  @override
  String get search => 'Търсене';

  @override
  String get select => 'Изберете';

  @override
  String get send => 'Изпратете';

  @override
  String get sessions => 'Сесии';

  @override
  String get set => 'Комплект';

  @override
  String get status => 'Статус';

  @override
  String get stop => 'Спри';

  @override
  String get streaming => 'Поточно предаване';

  @override
  String get time => 'време';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Деинсталиране';

  @override
  String get up => 'нагоре';

  @override
  String get update => 'Актуализация';

  @override
  String get upload => 'Качване';

  @override
  String get unmute => 'Включване на звука';

  @override
  String get mute => 'Без звук';

  @override
  String get branding => 'Брандиране';

  @override
  String get adminDrawerDashboard => 'Табло за управление';

  @override
  String get adminDrawerAnalytics => 'Анализ';

  @override
  String get adminDrawerSettings => 'Настройки';

  @override
  String get adminDrawerBranding => 'Брандиране';

  @override
  String get adminDrawerUsers => 'Потребители';

  @override
  String get adminDrawerLibraries => 'Библиотеки';

  @override
  String get adminDrawerDisplay => 'Показване';

  @override
  String get adminDrawerMetadata => 'Метаданни';

  @override
  String get adminDrawerNfo => 'NFO настройки';

  @override
  String get adminDrawerTranscoding => 'Транскодиране';

  @override
  String get adminDrawerResume => 'Продължаване';

  @override
  String get adminDrawerStreaming => 'Поточно предаване';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'устройства';

  @override
  String get adminDrawerActivity => 'активност';

  @override
  String get adminDrawerNetworking => 'Работа в мрежа';

  @override
  String get adminDrawerApiKeys => 'API ключове';

  @override
  String get adminDrawerBackups => 'Архивиране';

  @override
  String get adminDrawerLogs => 'трупи';

  @override
  String get adminDrawerScheduledTasks => 'Планирани задачи';

  @override
  String get adminDrawerPlugins => 'Плъгини';

  @override
  String get adminDrawerRepositories => 'Хранилища';

  @override
  String get adminDrawerLiveTv => 'Телевизия на живо';

  @override
  String get adminExitTooltip => 'Изход от администратора';

  @override
  String get adminDashboardLoadFailed =>
      'Неуспешно зареждане на таблото за управление';

  @override
  String get adminMediaOverview => 'Преглед на медиите';

  @override
  String get adminMediaTotalsError =>
      'Неуспешно зареждане на сървърни мултимедийни суми.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Бързо четене на това колко съдържание има на този сървър.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Налични актуализации на добавки: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Приставки, изискващи рестартиране: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Неуспешни планирани задачи: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Скорошни въведени предупреждения/грешки: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Медийно разпространение';

  @override
  String get analyticsVideoCodecs => 'Видео кодеци';

  @override
  String get analyticsAudioCodecs => 'Аудио кодеци';

  @override
  String get analyticsContainers => 'Контейнери';

  @override
  String get analyticsTopGenres => 'Топ жанрове';

  @override
  String get analyticsReleaseYears => 'Години на издаване';

  @override
  String get analyticsContentRatings => 'Оценки на съдържанието';

  @override
  String get analyticsRuntimeBuckets => 'Кофи за изпълнение';

  @override
  String get analyticsFileFormats => 'Файлови формати';

  @override
  String get analyticsNoData => 'Няма налични данни.';

  @override
  String get adminServerInfo => 'Информация за сървъра';

  @override
  String get adminRestartPending => 'Очаква се рестартиране';

  @override
  String get adminServerPaths => 'Пътища на сървъра';

  @override
  String get adminServerActions => 'Действия на сървъра';

  @override
  String get adminRestartServer => 'Рестартирайте сървъра';

  @override
  String get adminShutdownServer => 'Изключване на сървъра';

  @override
  String get adminScanLibraries => 'Сканиране на библиотеки';

  @override
  String get adminLibraryScanStarted => 'Сканирането на библиотеката започна';

  @override
  String errorGeneric(String error) {
    return 'Грешка: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Извършва се рестартиране на сървъра';

  @override
  String get adminServerRebootMessage =>
      'Извършва се рестартиране на сървъра, моля, рестартирайте Moon TV';

  @override
  String get adminActiveSessions => 'Активни сесии';

  @override
  String get adminSessionsLoadFailed => 'Неуспешно зареждане на сесии';

  @override
  String get adminNoActiveSessions => 'Няма активни сесии';

  @override
  String get adminRecentActivity => 'Скорошна активност';

  @override
  String get adminNoRecentActivity => 'Няма скорошна активност';

  @override
  String adminCommandFailed(String error) {
    return 'Неуспешна команда: $error';
  }

  @override
  String get adminSendMessage => 'Изпратете съобщение';

  @override
  String get adminMessageTextHint => 'Текст на съобщението';

  @override
  String get adminSetVolume => 'Задайте сила на звука';

  @override
  String get sessionPrev => 'предишна';

  @override
  String get sessionRewind => 'Превъртане назад';

  @override
  String get sessionForward => 'Напред';

  @override
  String get sessionNext => 'Следващ';

  @override
  String get sessionVolumeDown => 'том –';

  @override
  String get sessionVolumeUp => 'Звук +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Сега се играе';

  @override
  String get volume => 'Сила на звука';

  @override
  String get actions => 'Действия';

  @override
  String get videoCodec => 'Видео кодек';

  @override
  String get audioCodec => 'Аудио кодек';

  @override
  String get hwAccel => 'Хард. ускорение';

  @override
  String get completion => 'Завършване';

  @override
  String get direct => 'Директен';

  @override
  String get adminDisconnect => 'Прекъснете връзката';

  @override
  String get failedToLoad => 'Неуспешно зареждане';

  @override
  String get adminClearDates => 'Ясни дати';

  @override
  String get adminActivitySeverityAll => 'Всички нива';

  @override
  String get adminActivityDateRange => 'Период';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Неуспешно зареждане на регистъра на активността: $error';
  }

  @override
  String get adminNoActivityEntries => 'Няма записи за дейност';

  @override
  String get adminEditDeviceName => 'Редактиране на името на устройството';

  @override
  String get adminCustomName => 'Персонализирано име';

  @override
  String get adminDeviceNameUpdated => 'Името на устройството е актуализирано';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Неуспешно актуализиране на устройството: $error';
  }

  @override
  String get adminDeleteDevice => 'Изтриване на устройство';

  @override
  String get adminDeviceDeleted => 'Устройството е изтрито';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Неуспешно изтриване на устройство: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Да се премахне ли устройството „$name“? Потребителят ще трябва да влезе отново на това устройство.';
  }

  @override
  String get adminDeleteAllDevices => 'Изтриване на всички устройства';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Да се премахнат ли $count устройства? Засегнатите потребители ще трябва да влязат отново. Текущото ви устройство не е засегнато.';
  }

  @override
  String get adminDevicesDeletedAll => 'Устройствата са премахнати';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Някои устройства бяха премахнати; $count не можаха да бъдат премахнати.';
  }

  @override
  String get adminDevicesLoadFailed => 'Неуспешно зареждане на устройства';

  @override
  String get adminSearchDevices => 'Търсене на устройства';

  @override
  String get adminThisDevice => 'Това устройство';

  @override
  String get adminEditName => 'Редактиране на името';

  @override
  String get adminLibrariesLoadFailed => 'Неуспешно зареждане на библиотеки';

  @override
  String get adminNoLibraries => 'Няма конфигурирани библиотеки';

  @override
  String get adminScanAllLibraries => 'Сканирайте всички библиотеки';

  @override
  String get adminAddLibrary => 'Добавяне на библиотека';

  @override
  String adminScanFailed(String error) {
    return 'Неуспешно стартиране на сканирането: $error';
  }

  @override
  String get adminRenameLibrary => 'Преименуване на библиотека';

  @override
  String get adminNewName => 'Ново име';

  @override
  String adminLibraryRenamed(String name) {
    return 'Библиотеката е преименувана на „$name“';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Неуспешно преименуване: $error';
  }

  @override
  String get adminDeleteLibrary => 'Изтриване на библиотека';

  @override
  String adminLibraryDeleted(String name) {
    return 'Библиотеката „$name“ е изтрита';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Неуспешно изтриване на библиотека: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Неуспешно добавяне на път: $error';
  }

  @override
  String get adminRemovePath => 'Премахване на пътя';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Да се ​​премахне ли „$path“ от тази библиотека?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Неуспешно премахване на пътя: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Опциите на библиотеката са запазени';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Неуспешно запазване на опциите: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Неуспешно зареждане на библиотеката';

  @override
  String get adminNoMediaPaths => 'Няма конфигурирани пътища за медии';

  @override
  String get adminAddPath => 'Добавяне на път';

  @override
  String get adminBrowseFilesystem =>
      'Преглед на файловата система на сървъра:';

  @override
  String get adminSaveOptions => 'Опции за запазване';

  @override
  String get adminPreferredMetadataLanguage => 'Предпочитан език за метаданни';

  @override
  String get adminMetadataLanguageHint => 'напр. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Код на държавата с метаданни';

  @override
  String get adminMetadataCountryHint => 'напр. САЩ, Германия, Франция';

  @override
  String get adminLibraryTabPaths => 'Пътища';

  @override
  String get adminLibraryTabOptions => 'Опции';

  @override
  String get adminLibraryTabDownloaders => 'Модули за изтегляне';

  @override
  String get adminLibMetadataSavers => 'Модули за запис на метаданни';

  @override
  String get adminLibSubtitleDownloaders => 'Модули за изтегляне на субтитри';

  @override
  String get adminLibLyricDownloaders => 'Модули за изтегляне на текстове';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Модули за изтегляне на метаданни: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Модули за изображения: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Този сървър не предоставя модули за изтегляне за този тип библиотека.';

  @override
  String get adminLibrarySectionGeneral => 'Общи';

  @override
  String get adminLibrarySectionMetadata => 'Метаданни';

  @override
  String get adminLibrarySectionEmbedded => 'Вградена информация';

  @override
  String get adminLibrarySectionSubtitles => 'Субтитри';

  @override
  String get adminLibrarySectionImages => 'Изображения';

  @override
  String get adminLibrarySectionSeries => 'Сериали';

  @override
  String get adminLibrarySectionMusic => 'Музика';

  @override
  String get adminLibrarySectionMovies => 'Филми';

  @override
  String get adminLibRealtimeMonitor => 'Наблюдение в реално време';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Откриване на промени във файловете и автоматичната им обработка.';

  @override
  String get adminLibArchiveMediaFiles =>
      'Третиране на архивите като медийни файлове';

  @override
  String get adminLibEnablePhotos => 'Показване на снимки';

  @override
  String get adminLibSaveLocalMetadata =>
      'Запазване на обложките в медийните папки';

  @override
  String get adminLibRefreshInterval => 'Автоматично обновяване на метаданните';

  @override
  String get adminLibRefreshNever => 'Никога';

  @override
  String get adminLibDefault => 'По подразбиране';

  @override
  String get adminLibDisplayTitle => 'Показване';

  @override
  String get adminLibDisplaySection => 'Показване на библиотеката';

  @override
  String get adminLibFolderView =>
      'Показване на изглед с папки за обикновените медийни папки';

  @override
  String get adminLibSpecialsInSeasons =>
      'Показване на специалните епизоди в сезоните, в които са излъчени';

  @override
  String get adminLibGroupMovies => 'Групиране на филмите в колекции';

  @override
  String get adminLibGroupShows => 'Групиране на сериалите в колекции';

  @override
  String get adminLibExternalSuggestions =>
      'Показване на външно съдържание в предложенията';

  @override
  String get adminLibDateAddedSection => 'Поведение на датата на добавяне';

  @override
  String get adminLibDateAddedLabel => 'Използване на дата на добавяне от';

  @override
  String get adminLibDateAddedImport => 'Датата на сканиране в библиотеката';

  @override
  String get adminLibDateAddedFile => 'Датата на създаване на файла';

  @override
  String get adminLibMetadataTitle => 'Метаданни и изображения';

  @override
  String get adminLibMetadataLangSection => 'Предпочитан език на метаданните';

  @override
  String get adminLibChaptersSection => 'Глави';

  @override
  String get adminLibDummyChapterDuration =>
      'Продължителност на фиктивните глави (секунди)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Дължина на главите, генерирани за медия, която няма такива. Задайте 0, за да изключите.';

  @override
  String get adminLibChapterImageResolution =>
      'Резолюция на изображенията за главите';

  @override
  String get adminLibNfoTitle => 'NFO настройки';

  @override
  String get adminLibNfoHelp =>
      'NFO метаданните са съвместими с Kodi и подобни клиенти. Настройките важат за всички библиотеки, които записват NFO метаданни.';

  @override
  String get adminLibKodiUser =>
      'Потребител, за когото да се записват данните за гледане в NFO файловете';

  @override
  String get adminLibSaveImagePaths =>
      'Запазване на пътищата към изображенията в NFO файловете';

  @override
  String get adminLibPathSubstitution =>
      'Заместване на пътищата за изображенията в NFO файловете';

  @override
  String get adminLibExtraThumbs =>
      'Копиране на extrafanart изображенията в папка extrathumbs';

  @override
  String get adminLibNone => 'Няма';

  @override
  String adminLibRefreshDays(int days) {
    return '$days дни';
  }

  @override
  String get adminLibEmbeddedTitles => 'Използване на вградените заглавия';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Използване на вградените заглавия за допълненията';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Използване на вградената информация за епизодите';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Разрешаване на вградените субтитри';

  @override
  String get adminLibEmbeddedAllowAll => 'Всички';

  @override
  String get adminLibEmbeddedAllowText => 'Само текст';

  @override
  String get adminLibEmbeddedAllowImage => 'Само изображения';

  @override
  String get adminLibEmbeddedAllowNone => 'Няма';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Пропускане на изтеглянето, ако има вградени субтитри';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Пропускане на изтеглянето, ако аудиозаписът съвпада с езика за изтегляне';

  @override
  String get adminLibRequirePerfectMatch =>
      'Изискване на пълно съвпадение на субтитрите';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Запазване на субтитрите в медийните папки';

  @override
  String get adminLibChapterImageExtraction =>
      'Извличане на изображения за главите';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Извличане на изображенията за главите по време на сканирането на библиотеката';

  @override
  String get adminLibTrickplayExtraction =>
      'Извличане на Trickplay изображения';

  @override
  String get adminLibTrickplayDuringScan =>
      'Извличане на Trickplay изображенията по време на сканирането на библиотеката';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Запазване на Trickplay изображенията в медийните папки';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Автоматично обединяване на сериалите, разпределени в няколко папки';

  @override
  String get adminLibSeasonZeroName => 'Име на нулевия сезон';

  @override
  String get adminLibLufsScan => 'LUFS сканиране за нормализиране на звука';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Предпочитане на нестандартния таг за изпълнител';

  @override
  String get adminLibAutoAddToCollection =>
      'Автоматично добавяне на филмите към колекции';

  @override
  String get adminLibraryNameRequired => 'Името на библиотеката е задължително';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Неуспешно създаване на библиотека: $error';
  }

  @override
  String get adminLibraryName => 'Име на библиотеката';

  @override
  String get adminSelectedPaths => 'Избрани пътища:';

  @override
  String get adminNoPathsAdded =>
      'Няма добавени пътища (може да се добави по-късно)';

  @override
  String get adminCreateLibrary => 'Създаване на библиотека';

  @override
  String get paths => 'Пътища:';

  @override
  String get adminDisableUser => 'Деактивиране на потребителя';

  @override
  String get adminEnableUser => 'Активиране на потребителя';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Да се ​​деактивира ли $name? Те няма да могат да влязат.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Активиране на $name? Те ще могат да влязат отново.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Потребителят „$name“ е деактивиран';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Потребителят „$name“ е активиран';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Неуспешно актуализиране на потребителските правила: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Неуспешно зареждане на потребители';

  @override
  String get adminSearchUsers => 'Търсете потребители';

  @override
  String get adminEditUser => 'Редактиране на потребител';

  @override
  String get adminAddUser => 'Добавяне на потребител';

  @override
  String adminUserCreateFailed(String error) {
    return 'Неуспешно създаване на потребител: $error';
  }

  @override
  String get adminCreateUser => 'Създаване на потребител';

  @override
  String get adminPasswordOptional => 'Парола (по избор)';

  @override
  String get adminUsernameRequired =>
      'Потребителското име не може да бъде празно';

  @override
  String get adminNoProfileChanges => 'Няма промени в профила за запазване';

  @override
  String get adminProfileSaved => 'Профилът е запазен';

  @override
  String adminSaveFailed(String error) {
    return 'Неуспешно запазване: $error';
  }

  @override
  String get adminPermissionsSaved => 'Разрешенията са запазени';

  @override
  String get adminPasswordsMismatch => 'Паролите не съвпадат';

  @override
  String adminFailed(String error) {
    return 'Неуспешно: $error';
  }

  @override
  String get adminUserLoadFailed => 'Неуспешно зареждане на потребителя';

  @override
  String get adminBackToUsers => 'Назад към Потребители';

  @override
  String get adminSaveProfile => 'Запазване на профил';

  @override
  String get adminDeleteUser => 'Изтриване на потребител';

  @override
  String get admin => 'Админ';

  @override
  String get adminFullAccessWarning =>
      'Администраторите имат пълен достъп до сървъра. Давайте с повишено внимание.';

  @override
  String get administrator => 'Администратор';

  @override
  String get adminHiddenUser => 'Скрит потребител';

  @override
  String get disabled => 'Изключено';

  @override
  String get adminAllowMediaPlayback =>
      'Разрешете възпроизвеждане на мултимедия';

  @override
  String get adminAllowAudioTranscoding => 'Разрешаване на аудио транскодиране';

  @override
  String get adminAllowVideoTranscoding => 'Разрешете прекодиране на видео';

  @override
  String get adminAllowRemuxing => 'Разрешаване на повторното муксиране';

  @override
  String get adminForceRemoteTranscoding =>
      'Принудително транскодиране на отдалечен източник';

  @override
  String get adminAllowContentDeletion => 'Разрешете изтриване на съдържание';

  @override
  String get adminAllowContentDownloading =>
      'Разрешаване на изтегляне на съдържание';

  @override
  String get adminAllowPublicSharing => 'Разрешете публично споделяне';

  @override
  String get adminAllowRemoteControl =>
      'Разрешаване на дистанционно управление на други потребители';

  @override
  String get adminAllowSharedDeviceControl =>
      'Разрешаване на споделен контрол на устройството';

  @override
  String get adminAllowRemoteAccess => 'Разрешете отдалечен достъп';

  @override
  String get adminRemoteBitrateLimit =>
      'Ограничение за битрейт на отдалечен клиент (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Оставете празно за без ограничение';

  @override
  String get adminMaxActiveSessions => 'Макс. активни сесии';

  @override
  String get adminAllowLiveTvAccess => 'Разрешете достъп до телевизия на живо';

  @override
  String get adminAllowLiveTvManagement =>
      'Разрешете управление на телевизия на живо';

  @override
  String get adminAllowCollectionManagement =>
      'Разрешаване на управление на колекцията';

  @override
  String get adminAllowSubtitleManagement =>
      'Разрешаване на управление на субтитрите';

  @override
  String get adminAllowLyricManagement =>
      'Разрешаване на управление на текстове';

  @override
  String get adminSavePermissions => 'Запазване на разрешенията';

  @override
  String get adminEnableAllLibraryAccess =>
      'Разрешете достъп до всички библиотеки';

  @override
  String get adminSaveAccess => 'Запазване на достъпа';

  @override
  String get adminChangePassword => 'Промяна на паролата';

  @override
  String get adminNewPassword => 'Нова парола';

  @override
  String get adminConfirmPassword => 'Потвърдете паролата';

  @override
  String get adminSetPassword => 'Задайте парола';

  @override
  String get adminResetPassword => 'Нулиране на парола';

  @override
  String get adminPasswordReset => 'Нулиране на парола';

  @override
  String get adminPasswordUpdated => 'Паролата е актуализирана';

  @override
  String get adminUserSettings => 'Потребителски настройки';

  @override
  String get adminLibraryAccess => 'Достъп до библиотеката';

  @override
  String get adminDeviceAndChannelAccess => 'Достъп до устройство и канал';

  @override
  String get adminEnableAllDevices => 'Разрешете достъп до всички устройства';

  @override
  String get adminEnableAllChannels => 'Разрешете достъпа до всички канали';

  @override
  String get adminParentalControl => 'Родителски контрол';

  @override
  String get adminMaxParentalRating => 'Максимална разрешена родителска оценка';

  @override
  String get adminMaxParentalRatingHint =>
      'Съдържанието с по-висока оценка ще бъде скрито от този потребител.';

  @override
  String get adminParentalRatingNone => 'Няма';

  @override
  String get adminBlockUnratedItems =>
      'Блокиране на елементите без или с неразпозната информация за оценка';

  @override
  String get adminUnratedBook => 'Книги';

  @override
  String get adminUnratedChannelContent => 'Канали';

  @override
  String get adminUnratedLiveTvChannel => 'Телевизия на живо';

  @override
  String get adminUnratedMovie => 'Филми';

  @override
  String get adminUnratedMusic => 'Музика';

  @override
  String get adminUnratedTrailer => 'Трейлъри';

  @override
  String get adminUnratedSeries => 'Сериали';

  @override
  String get adminAccessSchedules => 'Графици за достъп';

  @override
  String get adminAccessSchedulesHint =>
      'Разрешаване на достъп само в посочените по-долу часове. Когато не е зададен график, достъпът е разрешен през целия ден.';

  @override
  String get adminAddSchedule => 'Добавяне на график';

  @override
  String get adminScheduleDay => 'Ден';

  @override
  String get adminScheduleStart => 'Начало';

  @override
  String get adminScheduleEnd => 'Край';

  @override
  String get adminDayEveryday => 'Всеки ден';

  @override
  String get adminDayWeekday => 'Делничен ден';

  @override
  String get adminDayWeekend => 'Уикенд';

  @override
  String get adminDaySunday => 'Неделя';

  @override
  String get adminDayMonday => 'Понеделник';

  @override
  String get adminDayTuesday => 'Вторник';

  @override
  String get adminDayWednesday => 'Сряда';

  @override
  String get adminDayThursday => 'Четвъртък';

  @override
  String get adminDayFriday => 'Петък';

  @override
  String get adminDaySaturday => 'Събота';

  @override
  String get adminAllowedTags => 'Разрешени тагове';

  @override
  String get adminAllowedTagsHint =>
      'Показва се само съдържание с тези тагове. Оставете празно, за да разрешите всички.';

  @override
  String get adminBlockedTags => 'Блокирани тагове';

  @override
  String get adminBlockedTagsHint =>
      'Съдържанието с тези тагове е скрито от този потребител.';

  @override
  String get adminAddTag => 'Добавяне на таг';

  @override
  String get adminEnabledDevices => 'Разрешени устройства';

  @override
  String get adminEnabledChannels => 'Разрешени канали';

  @override
  String get adminAuthProvider => 'Доставчик на удостоверяване';

  @override
  String get adminPasswordResetProvider => 'Доставчик за нулиране на паролата';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Максимален брой неуспешни опити за вход преди заключване';

  @override
  String get adminLoginAttemptsHint =>
      'Задайте 0 за стойността по подразбиране или -1, за да изключите заключването.';

  @override
  String get adminSyncPlayAccess => 'Достъп до SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Разрешаване на създаване и присъединяване към групи';

  @override
  String get adminSyncPlayJoin => 'Разрешаване на присъединяване към групи';

  @override
  String get adminSyncPlayNone => 'Без достъп';

  @override
  String get adminContentDeletionFolders =>
      'Разрешаване на изтриване на съдържание от';

  @override
  String get adminResetPasswordWarning =>
      'Това ще премахне паролата. Потребителят ще може да влезе без парола.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Сървърът върна HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Сигурни ли сте, че искате да изтриете $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Потребителят „$name“ е изтрит';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Неуспешно изтриване на потребител: $error';
  }

  @override
  String get adminCreateApiKey => 'Създайте API ключ';

  @override
  String get adminAppName => 'Име на приложението';

  @override
  String get adminApiKeyCreated => 'Ключът за API е създаден';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Ключът е създаден успешно. Сървърът не върна токена. Проверете ключовете за API на сървъра.';

  @override
  String get adminKeyCopied => 'Ключът е копиран в клипборда';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Неуспешно създаване на ключ: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Ключов токен липсва в отговора на сървъра';

  @override
  String get adminRevokeApiKey => 'Отмяна на API ключ';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Отмяна на ключа за $name?';
  }

  @override
  String get adminApiKeyRevoked => 'API ключът е отменен';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Неуспешно отмяна на ключа: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Неуспешно зареждане на API ключове';

  @override
  String get adminApiKeysTitle => 'API ключове';

  @override
  String get adminCreateKey => 'Създаване на ключ';

  @override
  String get adminNoApiKeys => 'Няма намерени API ключове';

  @override
  String get adminUnknownApp => 'Неизвестно приложение';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Токен: $token\\nСъздаден: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Създаване на резервно копие';

  @override
  String get adminBackupInclude =>
      'Изберете какво да бъде включено в резервното копие.';

  @override
  String get adminBackupDatabase => 'База данни';

  @override
  String get adminBackupDatabaseAlways => 'Винаги включена';

  @override
  String get adminBackupMetadata => 'Метаданни';

  @override
  String get adminBackupSubtitles => 'Субтитри';

  @override
  String get adminBackupTrickplay => 'Trickplay изображения';

  @override
  String get adminCreatingBackup => 'Създава се резервно копие...';

  @override
  String get adminBackupCreated => 'Архивирането е създадено успешно';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Неуспешно създаване на резервно копие: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'В отговора на сървъра липсва резервен път';

  @override
  String adminBackupManifest(String name) {
    return 'Манифест: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Неуспешно зареждане на манифеста: $error';
  }

  @override
  String get adminConfirmRestore => 'Потвърдете Възстановяване';

  @override
  String get adminRestoringBackup => 'Възстановява се резервно копие...';

  @override
  String adminRestoreFailed(String error) {
    return 'Неуспешно възстановяване на архива: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Неуспешно зареждане на резервни копия';

  @override
  String get adminCreateBackup => 'Създайте резервно копие';

  @override
  String get adminNoBackups => 'Няма намерени резервни копия';

  @override
  String get adminViewDetails => 'Вижте подробности';

  @override
  String get restore => 'Възстановяване';

  @override
  String get adminLogsLoadFailed =>
      'Неуспешно зареждане на регистрационни файлове на сървъра';

  @override
  String get adminNoLogFiles => 'Няма намерени регистрационни файлове';

  @override
  String get adminLogCopied => 'Дневникът е копиран в клипборда';

  @override
  String get adminSaveLogFile => 'Запазете лог файла';

  @override
  String adminSavedTo(String path) {
    return 'Запазено в $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Неуспешно запазване на файла: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Неуспешно зареждане на $fileName';
  }

  @override
  String get adminSearchInLog => 'Търсене в дневник';

  @override
  String get adminNoMatchingLines => 'Няма съответстващи редове';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Неуспешно зареждане на задачите: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Няма намерени планирани задачи';

  @override
  String get adminNoTasksMatchFilter =>
      'Няма задачи, които отговарят на текущия филтър';

  @override
  String adminTaskStartFailed(String error) {
    return 'Неуспешно стартиране на задача: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Неуспешно спиране на задачата: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Неуспешно зареждане на задача: $error';
  }

  @override
  String get adminRunNow => 'Бягай сега';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Неуспешно премахване на тригера: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Неуспешно добавяне на тригер: $error';
  }

  @override
  String get adminLastExecution => 'Последна екзекуция';

  @override
  String get adminTriggers => 'Тригери';

  @override
  String get adminAddTrigger => 'Добавете тригер';

  @override
  String get adminNoTriggers => 'Няма конфигурирани тригери';

  @override
  String get adminTriggerType => 'Тип тригер';

  @override
  String get adminTimeLimit => 'Времево ограничение (по избор)';

  @override
  String get adminNoLimit => 'Без ограничение';

  @override
  String adminHours(String hours) {
    return '$hours час(ове)';
  }

  @override
  String get adminDayOfWeek => 'Ден от седмицата';

  @override
  String get adminSearchPlugins => 'Търсене на добавки...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Неуспешно превключване на приставката: $error';
  }

  @override
  String get adminUninstallPlugin => 'Деинсталирайте приставката';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Сигурни ли сте, че искате да деинсталирате „$name“?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Неуспешно деинсталиране на приставката: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Неуспешно инсталиране на пакет: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Неуспешно инсталиране на актуализация: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Неуспешно зареждане на добавки: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Няма плъгини, отговарящи на вашето търсене';

  @override
  String get adminNoPluginsInstalled => 'Няма инсталирани добавки';

  @override
  String adminInstallUpdate(String version) {
    return 'Инсталиране на актуализация (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Неуспешно зареждане на каталога: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Няма пакети, отговарящи на вашето търсене';

  @override
  String get adminNoPackagesAvailable => 'Няма налични пакети';

  @override
  String get adminExperimentalIntegration => 'Експериментална интеграция';

  @override
  String get adminExperimentalWarning =>
      'Интегрирането на настройките на приставките все още е експериментално. Някои страници с настройки може да не се визуализират правилно.';

  @override
  String get continueAction => 'Продължи';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '„$name“ ще бъде премахнат след рестартиране на сървъра';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Неуспешно деинсталиране: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Актуализиране на „$name“ до v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'Настройките не могат да се отворят: липсва токен за удостоверяване.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Неуспешно зареждане на приставката: $error';
  }

  @override
  String get adminPluginNotFound => 'Приставката не е намерена';

  @override
  String adminPluginVersion(String version) {
    return 'Версия $version';
  }

  @override
  String get adminEnablePlugin => 'Активиране на приставката';

  @override
  String get adminPluginSettingsPage => 'Страница с настройки на плъгина';

  @override
  String get adminRevisionHistory => 'История на ревизиите';

  @override
  String get adminNoChangelog => 'Няма наличен регистър на промените.';

  @override
  String get adminRemoveRepository => 'Премахване на хранилище';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Сигурни ли сте, че искате да премахнете „$name“?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Неуспешно запазване на хранилища: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Неуспешно зареждане на хранилища: $error';
  }

  @override
  String get adminRepositoryNameHint => 'напр. Jellyfin Стабилен';

  @override
  String get adminRepositoryUrl => 'URL адрес на хранилището';

  @override
  String get adminAddEntry => 'Добавете запис';

  @override
  String get adminInvalidUrl => 'Невалиден URL адрес';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Не могат да се заредят настройките на приставката: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Не може да се отвори $uri';
  }

  @override
  String get adminOpenInBrowser => 'Отворете в браузъра';

  @override
  String get adminOpenExternally => 'Отворен външно';

  @override
  String get adminGeneralSettings => 'Общи настройки';

  @override
  String get adminServerName => 'Име на сървъра';

  @override
  String get adminPreferredMetadataCountry =>
      'Предпочитана държава за метаданни';

  @override
  String get adminCachePath => 'Път на кеша';

  @override
  String get adminMetadataPath => 'Път на метаданни';

  @override
  String get adminLibraryScanConcurrency =>
      'Едновременност на сканиране на библиотека';

  @override
  String get adminParallelImageEncodingLimit =>
      'Ограничение за паралелно кодиране на изображения';

  @override
  String get adminSlowResponseThreshold => 'Праг на бавна реакция (ms)';

  @override
  String get adminBrandingSaved => 'Настройките за брандиране са запазени';

  @override
  String get adminBrandingLoadFailed =>
      'Неуспешно зареждане на настройките за брандиране';

  @override
  String get adminLoginDisclaimer => 'Отказ от отговорност при влизане';

  @override
  String get adminLoginDisclaimerHint => 'HTML, показан под формата за влизане';

  @override
  String get adminCustomCss => 'Персонализиран CSS';

  @override
  String get adminCustomCssHint =>
      'Персонализиран CSS, приложен към уеб интерфейса';

  @override
  String get adminEnableSplashScreen => 'Активиране на началния екран';

  @override
  String get adminStreamingSaved =>
      'Настройките за поточно предаване са запазени';

  @override
  String get adminStreamingLoadFailed =>
      'Неуспешно зареждане на настройките за поточно предаване';

  @override
  String get adminStreamingDescription =>
      'Задайте глобални ограничения за поточно предаване на битрейт за отдалечени връзки.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Ограничение за битрейт на отдалечен клиент (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Оставете празно или 0 за неограничено';

  @override
  String get adminPlaybackSaved => 'Настройките за възпроизвеждане са запазени';

  @override
  String get adminPlaybackLoadFailed =>
      'Неуспешно зареждане на настройките за възпроизвеждане';

  @override
  String get adminPlaybackTranscoding => 'Възпроизвеждане / Транскодиране';

  @override
  String get adminHardwareAcceleration => 'Хардуерно ускорение';

  @override
  String get adminVaapiDevice => 'VA-API устройство';

  @override
  String get adminEnableHardwareEncoding => 'Активирайте хардуерното кодиране';

  @override
  String get adminEnableHardwareDecoding =>
      'Активирайте хардуерното декодиране за:';

  @override
  String get adminEncodingThreads => 'Кодиране на нишки';

  @override
  String get adminAutomatic => '0 = автоматично';

  @override
  String get adminTranscodingTempPath => 'Временен път на транскодиране';

  @override
  String get adminEnableFallbackFont => 'Активиране на резервен шрифт';

  @override
  String get adminFallbackFontPath => 'Резервен път на шрифта';

  @override
  String get adminAllowSegmentDeletion => 'Разрешете изтриването на сегмент';

  @override
  String get adminSegmentKeepSeconds => 'Запазване на сегмент (секунди)';

  @override
  String get adminThrottleBuffering => 'Буфериране на газта';

  @override
  String get adminTrickplaySaved => 'Настройките за Trickplay са запазени';

  @override
  String get adminTrickplayLoadFailed =>
      'Неуспешно зареждане на настройките за Trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Активирайте хардуерното ускорение';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Активирайте извличането само на ключови кадри';

  @override
  String get adminKeyFrameSubtitle => 'По-бързо, но с по-ниска точност';

  @override
  String get adminScanBehavior => 'Поведение при сканиране';

  @override
  String get adminProcessPriority => 'Приоритет на процеса';

  @override
  String get adminImageSettings => 'Настройки на изображението';

  @override
  String get adminIntervalMs => 'Интервал (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Колко често да се заснемат кадри';

  @override
  String get adminWidthResolutions => 'Резолюции по ширина';

  @override
  String get adminTileWidth => 'Ширина на плочката';

  @override
  String get adminTileHeight => 'Височина на плочката';

  @override
  String get adminQualitySubtitle =>
      'По-ниски стойности = по-добро качество, по-големи файлове';

  @override
  String get adminProcessThreads => 'Обработвайте нишки';

  @override
  String get adminResumeSaved => 'Настройките за възобновяване са запазени';

  @override
  String get adminResumeLoadFailed =>
      'Неуспешно зареждане на настройките за възобновяване';

  @override
  String get adminResumeDescription =>
      'Конфигурирайте кога съдържанието трябва да бъде маркирано като частично възпроизведено или напълно възпроизведено.';

  @override
  String get adminMinResumePercentage => 'Минимален процент на резюме';

  @override
  String get adminMinResumeSubtitle =>
      'Съдържанието трябва да бъде възпроизведено над този процент, за да се запази прогресът';

  @override
  String get adminMaxResumePercentage => 'Максимален процент на резюме';

  @override
  String get adminMaxResumeSubtitle =>
      'Съдържанието се счита за напълно възпроизведено след този процент';

  @override
  String get adminMinResumeDuration =>
      'Минимална продължителност на възобновяването (секунди)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Елементите, по-кратки от това, не могат да бъдат възобновени';

  @override
  String get audiobooks => 'Аудиокниги';

  @override
  String get adminMinAudiobookResume =>
      'Минимален процент възобновяване на аудиокнига';

  @override
  String get adminMaxAudiobookResume =>
      'Максимален процент възобновяване на аудиокнига';

  @override
  String get adminNetworkingSaved =>
      'Мрежовите настройки са запазени. Може да се наложи рестартиране на сървъра.';

  @override
  String get adminNetworkingLoadFailed =>
      'Неуспешно зареждане на мрежовите настройки';

  @override
  String get adminNetworkingWarning =>
      'Промените в мрежовите настройки може да изискват рестартиране на сървъра.';

  @override
  String get adminEnableRemoteAccess => 'Активиране на отдалечен достъп';

  @override
  String get ports => 'Портове';

  @override
  String get adminHttpPort => 'HTTP порт';

  @override
  String get adminHttpsPort => 'HTTPS порт';

  @override
  String get adminPublicHttpsPort => 'Обществен HTTPS порт';

  @override
  String get adminBaseUrl => 'Основен URL адрес';

  @override
  String get adminBaseUrlHint => 'напр. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Активирайте HTTPS';

  @override
  String get adminLocalNetwork => 'Локална мрежа';

  @override
  String get adminLocalNetworkAddresses => 'Адреси на локална мрежа';

  @override
  String get adminKnownProxies => 'Известни проксита';

  @override
  String get adminRemoteIpFilter => 'Отдалечен IP филтър';

  @override
  String get adminRemoteIpFilterEntries => 'Отдалечен IP филтър';

  @override
  String get adminCertificatePath => 'Път на сертификата';

  @override
  String get whitelist => 'Бял списък';

  @override
  String get blacklist => 'Черен списък';

  @override
  String get notSet => 'Не е зададено';

  @override
  String get adminMetadataSaved => 'Метаданните са запазени';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Неуспешно зареждане на метаданните: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Неуспешно запазване на метаданните: $error';
  }

  @override
  String get adminRefreshMetadata => 'Обновяване на метаданните';

  @override
  String get recursive => 'Рекурсивен';

  @override
  String get adminReplaceAllMetadata => 'Замяна на всички метаданни';

  @override
  String get adminReplaceAllImages => 'Заменете всички изображения';

  @override
  String get adminMetadataRefreshRequested =>
      'Поискано е опресняване на метаданни';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Неуспешно опресняване на метаданните: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Няма открити отдалечени съвпадения';

  @override
  String get adminRemoteResults => 'Дистанционни резултати';

  @override
  String get adminRemoteMetadataApplied => 'Приложени са отдалечени метаданни';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Неуспешно отдалечено търсене: $error';
  }

  @override
  String get adminUpdateContentType => 'Актуализиране на типа съдържание';

  @override
  String get adminContentType => 'Тип съдържание';

  @override
  String get adminContentTypeUpdated => 'Актуализиран тип съдържание';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Неуспешно актуализиране на типа съдържание: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Неуспешно зареждане на редактора на метаданни';

  @override
  String get adminNoPeopleEntries => 'Без запис на хора';

  @override
  String get adminNoExternalIds => 'Няма налични външни идентификатори';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType изображението е актуализирано';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Неуспешно изтегляне на изображение: $error';
  }

  @override
  String get adminUnsupportedImageFormat =>
      'Неподдържан формат на изображението';

  @override
  String get adminImageReadFailed =>
      'Неуспешно четене на избраното изображение';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType изображението е качено';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Неуспешно качване на изображение: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Изтриване на $imageType изображение';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType изображението е изтрито';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Неуспешно изтриване на изображение: $error';
  }

  @override
  String get adminAllProviders => 'Всички доставчици';

  @override
  String get adminNoRemoteImages => 'Няма намерени отдалечени изображения';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Неуспешно откриване на тунер: $error';
  }

  @override
  String get adminAddTuner => 'Добавете тунер';

  @override
  String get adminEditTuner => 'Редактиране на тунер';

  @override
  String get adminTunerTypeM3u => 'M3U тунер';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Файл или URL';

  @override
  String get adminTunerIpAddress => 'IP адрес на тунера';

  @override
  String get adminTunerFriendlyName => 'Показвано име';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Лимит на едновременните връзки';

  @override
  String get adminTunerCountHelp =>
      'Максималният брой потоци, които тунерът позволява едновременно. Задайте 0 за неограничено.';

  @override
  String get adminTunerFallbackBitrate =>
      'Резервен максимален битрейт за стрийминг';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Импортиране само на любимите канали';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Разрешаване на хардуерно прекодиране';

  @override
  String get adminTunerAllowFmp4 =>
      'Разрешаване на fMP4 контейнер за прекодиране';

  @override
  String get adminTunerAllowStreamSharing =>
      'Разрешаване на споделяне на потока';

  @override
  String get adminTunerEnableStreamLooping =>
      'Включване на зацикляне на потока';

  @override
  String get adminTunerIgnoreDts => 'Игнориране на DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Четене на входа с оригиналната честота на кадрите';

  @override
  String get adminEditProvider => 'Редактиране на доставчик';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Файл или URL';

  @override
  String get adminXmltvMoviePrefix => 'Префикс за филми';

  @override
  String get adminXmltvMovieCategories => 'Категории за филми';

  @override
  String get adminXmltvCategoriesHelp =>
      'Разделяйте няколко категории с вертикална черта.';

  @override
  String get adminXmltvKidsCategories => 'Категории за деца';

  @override
  String get adminXmltvNewsCategories => 'Категории за новини';

  @override
  String get adminXmltvSportsCategories => 'Категории за спорт';

  @override
  String get adminSdUsername => 'Потребителско име';

  @override
  String get adminSdPassword => 'Парола';

  @override
  String get adminSdCountry => 'Държава';

  @override
  String get adminSdCountrySelect => 'Изберете държава';

  @override
  String get adminSdPostalCode => 'Пощенски код';

  @override
  String get adminSdGetListings => 'Извличане на програмата';

  @override
  String get adminSdListings => 'Програма';

  @override
  String get adminEnableAllTuners => 'Включване на всички тунери';

  @override
  String get adminTunerType => 'Тип тунер';

  @override
  String get adminTunerAdded => 'Добавен тунер';

  @override
  String adminTunerAddFailed(String error) {
    return 'Неуспешно добавяне на тунер: $error';
  }

  @override
  String get adminAddGuideProvider => 'Добавете доставчик на ръководство';

  @override
  String get adminProviderType => 'Тип доставчик';

  @override
  String get adminProviderAdded => 'Доставчикът е добавен';

  @override
  String adminProviderAddFailed(String error) {
    return 'Неуспешно добавяне на доставчик: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Неуспешно премахване на тунера: $error';
  }

  @override
  String get adminTunerResetRequested => 'Иска се нулиране на тунера';

  @override
  String adminTunerResetFailed(String error) {
    return 'Неуспешно нулиране на тунера: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Този тип тунер не поддържа нулиране.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Неуспешно премахване на доставчик: $error';
  }

  @override
  String get adminRecordingSettings => 'Настройки за запис';

  @override
  String get adminPrePadding => 'Предварително пълнеж (минути)';

  @override
  String get adminPostPadding => 'Допълване (минути)';

  @override
  String get adminRecordingPath => 'Път на запис';

  @override
  String get adminSeriesRecordingPath => 'Път за запис на серия';

  @override
  String get adminMovieRecordingPath => 'Път за записите на филми';

  @override
  String get adminGuideDays => 'Дни с данни за програмата';

  @override
  String get adminGuideDaysAuto => 'Автоматично';

  @override
  String adminGuideDaysValue(int days) {
    return '$days дни';
  }

  @override
  String get adminRecordingPostProcessor =>
      'Път до приложението за последваща обработка';

  @override
  String get adminRecordingPostProcessorArgs =>
      'Аргументи за последващата обработка';

  @override
  String get adminSaveRecordingNfo => 'Запазване на NFO метаданни за записите';

  @override
  String get adminSaveRecordingImages => 'Запазване на изображения за записите';

  @override
  String get adminLiveTvSectionTiming => 'Време';

  @override
  String get adminLiveTvSectionPaths => 'Пътища за записите';

  @override
  String get adminLiveTvSectionPostProcessing => 'Последваща обработка';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Данни за програмата: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'Настройките за запис са запазени';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Неуспешно запазване на настройките: $error';
  }

  @override
  String get adminSetChannelMappings => 'Задаване на съпоставяне на канали';

  @override
  String get adminMappingJson => 'Картографиране на JSON';

  @override
  String get adminMappingJsonHint =>
      'Пример: съпоставяне на JSON полезен товар';

  @override
  String get adminChannelMappingsUpdated =>
      'Съпоставянията на каналите са актуализирани';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Неуспешно актуализиране на съпоставянията: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Неуспешно зареждане на администрацията на телевизия на живо';

  @override
  String get adminTunerDevices => 'Тунер устройства';

  @override
  String get adminNoTunerHosts => 'Няма конфигурирани хостове за тунер';

  @override
  String get adminGuideProviders => 'Доставчици на ръководства';

  @override
  String get adminRefreshGuideData => 'Обновяване на данните за програмата';

  @override
  String get adminGuideRefreshStarted =>
      'Обновяването на данните за програмата започна';

  @override
  String get adminGuideRefreshUnavailable =>
      'Задачата за обновяване на програмата не е налична на този сървър.';

  @override
  String get adminAddProvider => 'Добавяне на доставчик';

  @override
  String get adminNoListingProviders =>
      'Няма конфигурирани доставчици на обяви';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Път на запис: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Сериен път: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Предварително пълнеж: $minutes мин';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Допълване: $minutes мин';
  }

  @override
  String get adminTunerDiscovery => 'Откриване на тунер';

  @override
  String get adminChannelMappings => 'Картографиране на канали';

  @override
  String get adminNoDiscoveredTuners => 'Все още няма открити тунери';

  @override
  String get adminSettingsSaved => 'Настройките са запазени';

  @override
  String get adminBackupsNotAvailable =>
      'Резервните копия не са налични на тази сървърна компилация.';

  @override
  String get adminRestoreWarning1 =>
      'Възстановяването ще замени ВСИЧКИ текущи данни на сървъра с резервните данни.';

  @override
  String get adminRestoreWarning2 =>
      'Текущите настройки на сървъра, потребителите и библиотечните данни ще бъдат презаписани.';

  @override
  String get adminRestoreWarning3 =>
      'Сървърът ще се рестартира след възстановяване.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Да се ​​възстанови ли резервното копие $name сега?';
  }

  @override
  String get adminRestoreRequested =>
      'Поискано е възстановяване. Рестартирането на сървъра може да прекъсне тази сесия.';

  @override
  String get adminBackupsTitle => 'Архивиране';

  @override
  String get adminUnknownDate => 'Неизвестна дата';

  @override
  String get adminUnnamedBackup => 'Резервно копие без име';

  @override
  String get adminLiveTvNotAvailable =>
      'Администрирането на телевизия на живо не е налично на тази сървърна компилация.';

  @override
  String get adminLiveTvTitle => 'Администрация на телевизия на живо';

  @override
  String get adminApply => 'Прилагане';

  @override
  String get adminNotSet => 'Не е зададено';

  @override
  String get adminReset => 'Нулиране';

  @override
  String get adminLogsTitle => 'Сървърни регистрационни файлове';

  @override
  String get adminLogsNewestFirst => 'Първо най-новите';

  @override
  String get adminLogsOldestFirst => 'Първо най-старите';

  @override
  String get adminLogsJustNow => 'Току-що';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes преди мин';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hoursпреди ч';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$daysпреди д';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Неуспешно зареждане на $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count съвпадения';
  }

  @override
  String get adminLogViewerNoMatches => 'Няма съответстващи редове';

  @override
  String get adminMetadataEditorTitle => 'Редактор на метаданни';

  @override
  String get adminMetadataIdentify => 'Идентифициране';

  @override
  String get adminMetadataType => 'Тип';

  @override
  String get adminMetadataDetails => 'Подробности';

  @override
  String get adminMetadataExternalIds => 'Външни идентификатори';

  @override
  String get adminMetadataImages => 'Изображения';

  @override
  String get adminMetadataFieldTitle => 'Заглавие';

  @override
  String get adminMetadataFieldSortTitle => 'Сортиране на заглавие';

  @override
  String get adminMetadataFieldOriginalTitle => 'Оригинално заглавие';

  @override
  String get adminMetadataFieldPremiereDate => 'Премиерна дата (ГГГГ-ММ-ДД)';

  @override
  String get adminMetadataFieldEndDate => 'Крайна дата (ГГГГ-ММ-ДД)';

  @override
  String get adminMetadataFieldProductionYear => 'Година на производство';

  @override
  String get adminMetadataFieldOfficialRating => 'Официален рейтинг';

  @override
  String get adminMetadataFieldCommunityRating => 'Рейтинг на общността';

  @override
  String get adminMetadataFieldCriticRating => 'Критичен рейтинг';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Слоган';

  @override
  String get adminMetadataFieldOverview => 'Преглед';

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
  String get adminMetadataGenres => 'Жанрове';

  @override
  String get adminMetadataTags => 'Етикети';

  @override
  String get adminMetadataStudios => 'Студия';

  @override
  String get adminMetadataPeople => 'хора';

  @override
  String get adminMetadataAddGenre => 'Добавяне на жанр';

  @override
  String get adminMetadataAddTag => 'Добавете етикет';

  @override
  String get adminMetadataAddStudio => 'Добавете студио';

  @override
  String get adminMetadataAddPerson => 'Добавяне на човек';

  @override
  String get adminMetadataEditPerson => 'Редактиране на човек';

  @override
  String get adminMetadataRole => 'Роля';

  @override
  String get adminMetadataImagePrimary => 'Първичен';

  @override
  String get adminMetadataImageBackdrop => 'фон';

  @override
  String get adminMetadataImageLogo => 'Лого';

  @override
  String get adminMetadataImageBanner => 'Банер';

  @override
  String get adminMetadataImageThumb => 'Палец';

  @override
  String get adminMetadataRecursive => 'Рекурсивен';

  @override
  String get adminMetadataProvider => 'Доставчик';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType изображението е актуализирано';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType изображението е качено';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType изображението е изтрито';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Неуспешно изтегляне на изображение: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Неуспешно четене на избраното изображение';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Неуспешно качване на изображение: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Изтриване на $imageType изображение';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Това премахва текущото изображение от елемента.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Неуспешно изтриване на изображение: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Изберете $imageType изображение';
  }

  @override
  String get adminMetadataUpload => 'Качване';

  @override
  String get adminMetadataUpdate => 'Актуализация';

  @override
  String get adminMetadataRemoteImage => 'Дистанционно изображение';

  @override
  String get adminPluginsInstalled => 'Инсталиран';

  @override
  String get adminPluginsCatalog => 'Каталог';

  @override
  String get adminPluginsActive => 'Активен';

  @override
  String get adminPluginsRestart => 'Рестартирайте';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Няма плъгини, отговарящи на вашето търсене';

  @override
  String get adminPluginsNoneInstalled => 'Няма инсталирани добавки';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Налична актуализация: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Налична актуализация';

  @override
  String get adminPluginsPendingRemoval =>
      'Очаква премахване след рестартиране';

  @override
  String get adminPluginsChangesPending => 'Промени в очакване на рестартиране';

  @override
  String get adminPluginsEnable => 'Активиране';

  @override
  String get adminPluginsDisable => 'Деактивиране';

  @override
  String get adminPluginsInstallUpdate => 'Инсталирайте актуализация';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Инсталиране на актуализация (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Няма пакети, отговарящи на вашето търсене';

  @override
  String get adminPluginsCatalogEmpty => 'Няма налични пакети';

  @override
  String adminPluginsInstalling(String name) {
    return '„$name“ се инсталира...';
  }

  @override
  String get adminPluginDetailExperimental => 'Експериментална интеграция';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Интегрирането на настройките на приставките все още е експериментално. Някои полета или оформления може все още да не се визуализират правилно.';

  @override
  String get adminPluginDetailToggle404 =>
      'Неуспешно превключване на приставката. Сървърът не можа да намери тази версия на приставката. Опитайте да опресните приставките, след което опитайте отново.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Неуспешно превключване на приставката. Моля, проверете регистрационните файлове на сървъра за подробности.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Настройки';
  }

  @override
  String get adminPluginDetailDetails => 'Подробности';

  @override
  String get adminPluginDetailDeveloper => 'Разработчик';

  @override
  String get adminPluginDetailRepository => 'Хранилище';

  @override
  String get adminPluginDetailBundled => 'В пакет';

  @override
  String get adminPluginDetailEnablePlugin => 'Активиране на приставката';

  @override
  String get adminPluginDetailRestartRequired =>
      'Необходимо е рестартиране на сървъра, за да влязат в сила промените.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Този плъгин ще бъде премахнат след рестартиране на сървъра.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Този плъгин работи неправилно и може да не работи правилно.';

  @override
  String get adminPluginDetailNotSupported =>
      'Този плъгин не се поддържа от текущата версия на сървъра.';

  @override
  String get adminPluginDetailSuperseded =>
      'Този плъгин е заменен от по-нова версия.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Неуспешно зареждане на хранилища: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Премахване на хранилище';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Сигурни ли сте, че искате да премахнете „$name“?';
  }

  @override
  String get adminReposRemove => 'Премахване';

  @override
  String adminReposSaveFailed(String error) {
    return 'Неуспешно запазване на хранилища: $error';
  }

  @override
  String get adminReposEmpty => 'Няма конфигурирани хранилища';

  @override
  String get adminReposEmptySubtitle =>
      'Добавете хранилище, за да разглеждате наличните добавки';

  @override
  String get adminReposUnnamed => '(неназован)';

  @override
  String get adminReposEditTitle => 'Редактиране на хранилище';

  @override
  String get adminReposAddTitle => 'Добавяне на хранилище';

  @override
  String get adminReposUrl => 'URL адрес на хранилището';

  @override
  String get adminReposNameHint => 'напр. Jellyfin Стабилен';

  @override
  String get adminPluginSettingsInvalidUrl => 'Невалиден URL адрес';

  @override
  String get adminGeneralSettingsTitle => 'Общи настройки';

  @override
  String get adminGeneralMetadataLanguage => 'Предпочитан език за метаданни';

  @override
  String get adminGeneralMetadataLanguageHint => 'напр. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Предпочитана държава за метаданни';

  @override
  String get adminGeneralMetadataCountryHint => 'напр. САЩ, Германия, Франция';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Едновременност на сканиране на библиотека';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Ограничение за паралелно кодиране на изображения';

  @override
  String get adminUnknownError => 'Неизвестна грешка';

  @override
  String get adminBrowse => 'Прегледайте';

  @override
  String get adminCloseBrowser => 'Затворете браузъра';

  @override
  String get adminNetworkingTitle => 'Работа в мрежа';

  @override
  String get adminNetworkingRestartWarning =>
      'Промените в мрежовите настройки може да изискват рестартиране на сървъра.';

  @override
  String get adminNetworkingRemoteAccess => 'Активиране на отдалечен достъп';

  @override
  String get adminNetworkingPorts => 'Портове';

  @override
  String get adminNetworkingHttpPort => 'HTTP порт';

  @override
  String get adminNetworkingHttpsPort => 'HTTPS порт';

  @override
  String get adminNetworkingEnableHttps => 'Активирайте HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Локална мрежа';

  @override
  String get adminNetworkingLocalAddresses => 'Адреси на локална мрежа';

  @override
  String get adminNetworkingAddressHint => 'напр. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Известни проксита';

  @override
  String get adminNetworkingProxyHint => 'напр. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Бял списък';

  @override
  String get adminNetworkingBlacklist => 'Черен списък';

  @override
  String get adminNetworkingAddEntry => 'Добавете запис';

  @override
  String get adminBrandingTitle => 'Брандиране';

  @override
  String get adminBrandingLoginDisclaimer => 'Отказ от отговорност при влизане';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML, показан под формата за влизане';

  @override
  String get adminBrandingCustomCss => 'Персонализиран CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Персонализиран CSS, приложен към уеб интерфейса';

  @override
  String get adminBrandingEnableSplash => 'Активиране на началния екран';

  @override
  String get adminBrandingSplashUpload => 'Качване на изображение';

  @override
  String get adminBrandingSplashUploaded => 'Началният екран е обновен';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Неуспешно качване на началния екран';

  @override
  String get adminBrandingSplashDeleted => 'Началният екран е премахнат';

  @override
  String get adminBrandingNoSplash => 'Няма персонализиран начален екран';

  @override
  String get adminPlaybackHwAccel => 'Хардуерно ускорение';

  @override
  String get adminPlaybackHwAccelLabel => 'Хардуерно ускорение';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'Активирайте хардуерното кодиране';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Активирайте хардуерното декодиране за:';

  @override
  String get adminPlaybackQsvDevice => 'QSV устройство';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Включване на подобрения NVDEC декодер';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Предпочитане на системния хардуерен декодер';

  @override
  String get adminPlaybackColorDepth =>
      'Дълбочина на цвета при хардуерно декодиране';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-битово HEVC декодиране';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-битово VP9 декодиране';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-битово декодиране';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12-битово декодиране';

  @override
  String get adminPlaybackHwEncodingSection => 'Хардуерно кодиране';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Разрешаване на HEVC кодиране';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Разрешаване на AV1 кодиране';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Включване на Intel нискоенергийния H.264 кодер';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Включване на Intel нискоенергийния HEVC кодер';

  @override
  String get adminPlaybackToneMapping => 'Тонално преобразуване';

  @override
  String get adminPlaybackEnableTonemapping =>
      'Включване на тонално преобразуване';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Включване на VPP тонално преобразуване';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Включване на VideoToolbox тонално преобразуване';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Алгоритъм за тонално преобразуване';

  @override
  String get adminPlaybackTonemappingMode => 'Режим на тонално преобразуване';

  @override
  String get adminPlaybackTonemappingRange =>
      'Обхват на тоналното преобразуване';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Обезцветяване при тоналното преобразуване';

  @override
  String get adminPlaybackTonemappingPeak => 'Пик на тоналното преобразуване';

  @override
  String get adminPlaybackTonemappingParam =>
      'Параметър на тоналното преобразуване';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Яркост при VPP тонално преобразуване';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Контраст при VPP тонално преобразуване';

  @override
  String get adminPlaybackPresetsQuality => 'Профили и качество';

  @override
  String get adminPlaybackEncoderPreset => 'Профил на кодера';

  @override
  String get adminPlaybackH264Crf => 'CRF при H.264 кодиране';

  @override
  String get adminPlaybackH265Crf => 'CRF при H.265 (HEVC) кодиране';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Метод на деинтерлейсинг';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Удвояване на честотата на кадрите при деинтерлейсинг';

  @override
  String get adminPlaybackAudioSection => 'Звук';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'Включване на VBR кодиране на звука';

  @override
  String get adminPlaybackDownmixBoost => 'Усилване при смесване на звука';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Алгоритъм за стерео смесване';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Максимален размер на опашката за мултиплексиране';

  @override
  String get adminPlaybackAutoOption => 'Автоматично';

  @override
  String get adminPlaybackEncoding => 'Кодиране';

  @override
  String get adminPlaybackEncodingThreads => 'Кодиране на нишки';

  @override
  String get adminPlaybackFallbackFont => 'Активиране на резервен шрифт';

  @override
  String get adminPlaybackFallbackFontPath => 'Резервен път на шрифта';

  @override
  String get adminPlaybackStreaming => 'Поточно предаване';

  @override
  String get adminResumeVideo => 'видео';

  @override
  String get adminResumeAudiobooks => 'Аудиокниги';

  @override
  String get adminResumeMinAudiobookPct =>
      'Минимален процент възобновяване на аудиокнига';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Максимален процент възобновяване на аудиокнига';

  @override
  String get adminStreamingBitrateLimit =>
      'Ограничение за битрейт на отдалечен клиент (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Оставете празно или 0 за неограничено';

  @override
  String get adminTrickplayHwAccel => 'Активирайте хардуерното ускорение';

  @override
  String get adminTrickplayHwEncoding => 'Активирайте хардуерното кодиране';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Активирайте извличането само на ключови кадри';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'По-бързо, но с по-ниска точност';

  @override
  String get adminTrickplayNonBlocking => 'Неблокиращ';

  @override
  String get adminTrickplayBlocking => 'Блокиране';

  @override
  String get adminTrickplayPriorityHigh => 'високо';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Над нормалното';

  @override
  String get adminTrickplayPriorityNormal => 'нормално';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Под нормалното';

  @override
  String get adminTrickplayPriorityIdle => 'празен ход';

  @override
  String get adminTrickplayImageSettings => 'Настройки на изображението';

  @override
  String get adminTrickplayInterval => 'Интервал (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Колко често да се заснемат кадри';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Ширини на пиксели, разделени със запетаи (напр. 320)';

  @override
  String get adminTrickplayQuality => 'качество';

  @override
  String get adminTrickplayQScale => 'Качествена скала';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'По-ниски стойности = по-добро качество, по-големи файлове';

  @override
  String get adminTrickplayJpegQuality => 'JPEG качество';

  @override
  String get adminTrickplayProcessing => 'Обработка';

  @override
  String get adminTasksEmpty => 'Няма намерени планирани задачи';

  @override
  String get adminTasksNoFilterMatch =>
      'Няма задачи, които отговарят на текущия филтър';

  @override
  String get adminTaskCancelling => 'Отменя се...';

  @override
  String get adminTaskRunning => 'Работи...';

  @override
  String get adminTaskNeverRun => 'Никога не бягайте';

  @override
  String get adminTaskStop => 'Спри';

  @override
  String get adminRunningTasks => 'Изпълнявани задачи';

  @override
  String get adminTaskRun => 'Бягай';

  @override
  String get adminTaskDetailLastExecution => 'Последна екзекуция';

  @override
  String get adminTaskDetailStarted => 'започна';

  @override
  String get adminTaskDetailEnded => 'Приключи';

  @override
  String get adminTaskDetailDuration => 'Продължителност';

  @override
  String get adminTaskDetailErrorLabel => 'грешка:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Всеки ден в $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Всеки $day в $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Всеки $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'При стартиране на приложението';

  @override
  String get adminTaskTriggerTypeDaily => 'Ежедневно';

  @override
  String get adminTaskTriggerTypeWeekly => 'Ежеседмично';

  @override
  String get adminTaskTriggerTypeInterval => 'На интервал';

  @override
  String get adminTaskTriggerIntervalLabel => 'Интервал';

  @override
  String get adminTaskTriggerEveryHour => 'Всеки час';

  @override
  String get adminTaskTriggerEvery6Hours => 'На всеки 6 часа';

  @override
  String get adminTaskTriggerEvery12Hours => 'На всеки 12 часа';

  @override
  String get adminTaskTriggerEvery24Hours => 'На всеки 24 часа';

  @override
  String get adminTaskTriggerEvery2Days => 'На всеки 2 дни';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count часа',
      one: '1 час',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'време';

  @override
  String get adminTaskTriggerNoLimit => 'Без ограничение';

  @override
  String get adminActivityJustNow => 'Току-що';

  @override
  String get adminActivityLastHour => 'Последен час';

  @override
  String get adminActivityToday => 'Днес';

  @override
  String get adminActivityYesterday => 'Вчера';

  @override
  String get adminActivityOlder => 'По-стари';

  @override
  String adminActivityDaysAgo(int days) {
    return '$daysпреди д';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hoursпреди ч';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes преди мин';
  }

  @override
  String get adminActivityNow => 'сега';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutesм';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hoursч';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$daysд';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day.$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Конфигурирайте генерирането на Trickplay изображения за миниатюрите при превъртане.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Обществен HTTPS порт';

  @override
  String get adminNetworkingBaseUrl => 'Основен URL адрес';

  @override
  String get adminNetworkingBaseUrlHint => 'напр. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Публичен HTTP порт';

  @override
  String get adminNetworkingRequireHttps => 'Изискване на HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Пренасочва всички отдалечени заявки към HTTPS. Няма ефект, ако сървърът няма валиден сертификат.';

  @override
  String get adminNetworkingCertPassword => 'Парола на сертификата';

  @override
  String get adminNetworkingIpSettings => 'IP настройки';

  @override
  String get adminNetworkingEnableIpv4 => 'Включване на IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Включване на IPv6';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Включване на автоматично съпоставяне на портовете';

  @override
  String get adminNetworkingLocalSubnets => 'LAN мрежи';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Списък с IP адреси или CIDR подмрежи, разделени със запетая или нов ред, които се третират като част от локалната мрежа.';

  @override
  String get adminNetworkingPublishedUris =>
      'Публикувани URI адреси на сървъра';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Съпоставете подмрежа или адрес с публикуван URL, напр. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Път на сертификата';

  @override
  String get adminNetworkingRemoteIpFilter => 'Отдалечен IP филтър';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Отдалечен IP филтър';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API устройство';

  @override
  String get adminPlaybackAutomatic => '0 = автоматично';

  @override
  String get adminPlaybackTranscodeTempPath => 'Временен път на транскодиране';

  @override
  String get adminPlaybackSegmentDeletion => 'Разрешете изтриването на сегмент';

  @override
  String get adminPlaybackSegmentKeep => 'Запазване на сегмент (секунди)';

  @override
  String get adminPlaybackThrottleBuffering => 'Буфериране на газта';

  @override
  String get adminPlaybackThrottleDelay =>
      'Забавяне при ограничаване (секунди)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Разрешаване на извличане на субтитри в движение';

  @override
  String get adminResumeMinPct => 'Минимален процент на резюме';

  @override
  String get adminResumeMinPctSubtitle =>
      'Съдържанието трябва да бъде възпроизведено над този процент, за да се запази прогресът';

  @override
  String get adminResumeMaxPct => 'Максимален процент на резюме';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Съдържанието се счита за напълно възпроизведено след този процент';

  @override
  String get adminResumeMinDuration =>
      'Минимална продължителност на възобновяването (секунди)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Елементите, по-кратки от това, не могат да бъдат възобновени';

  @override
  String get adminTrickplayScanBehavior => 'Поведение при сканиране';

  @override
  String get adminTrickplayProcessPriority => 'Приоритет на процеса';

  @override
  String get adminTrickplayTileWidth => 'Ширина на плочката';

  @override
  String get adminTrickplayTileHeight => 'Височина на плочката';

  @override
  String get adminTrickplayProcessThreads => 'Обработвайте нишки';

  @override
  String get adminTrickplayWidthResolutions => 'Резолюции по ширина';

  @override
  String get adminMetadataDefault => 'По подразбиране';

  @override
  String get adminMetadataContentTypeUpdated => 'Актуализиран тип съдържание';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Неуспешно актуализиране на типа съдържание: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Праг на бавна реакция (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Включване на предупрежденията за бавен отговор';

  @override
  String get adminGeneralQuickConnect => 'Включване на Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Сървър';

  @override
  String get adminGeneralSectionMetadata => 'Метаданни';

  @override
  String get adminGeneralSectionPaths => 'Пътища';

  @override
  String get adminGeneralSectionPerformance => 'Производителност';

  @override
  String get adminGeneralCachePath => 'Път на кеша';

  @override
  String get adminGeneralMetadataPath => 'Път на метаданни';

  @override
  String get adminGeneralServerName => 'Име на сървъра';

  @override
  String get adminGeneralDisplayLanguage => 'Предпочитан език на показване';

  @override
  String get adminSettingsLoadFailed => 'Неуспешно зареждане на настройките';

  @override
  String get adminDiscover => 'Открийте';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Неуспешно актуализиране на съпоставянията: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Времево ограничение: $duration';
  }

  @override
  String get folders => 'Папки';

  @override
  String get libraries => 'Библиотеки';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay деактивиран';

  @override
  String get syncPlayDisabledMessage =>
      'Активирайте SyncPlay в Настройки, за да използвате синхронизирано възпроизвеждане.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Сървърът не се поддържа';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay изисква Jellyfin сървър. Текущият сървър не го поддържа.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Група';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay група';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# участници',
      one: '# участник',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Игнорирайте чакането';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Не задържайте групата, докато това устройство буферира';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Продължете локално, без да чакате бавни членове';

  @override
  String get syncPlayRepeat => 'Повторете';

  @override
  String get syncPlayRepeatOne => 'един';

  @override
  String get syncPlayShuffleModeShuffled => 'Разбъркано';

  @override
  String get syncPlayShuffleModeSorted => 'Сортирани';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Синхронизиране на текущата опашка за възпроизвеждане';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Заменете груповата опашка с това, което се възпроизвежда локално';

  @override
  String get syncPlayLeaveGroup => 'Напускане на групата';

  @override
  String get syncPlayGroupQueue => 'Групова опашка';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Артикул $index';
  }

  @override
  String get syncPlayPlayNow => 'Играйте сега';

  @override
  String get syncPlayCreateNewGroup => 'Създайте нова група';

  @override
  String get syncPlayGroupName => 'Име на групата';

  @override
  String get syncPlayDefaultGroupName => 'Моята SyncPlay група';

  @override
  String get syncPlayCreateGroup => 'Създайте група';

  @override
  String get syncPlayAvailableGroups => 'Налични групи';

  @override
  String get syncPlayNoGroupsAvailable => 'Няма налични групи';

  @override
  String get syncPlayJoinGroupQuestion => 'Присъединяване към SyncPlay група?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Присъединяването към SyncPlay група може да замени текущата ви опашка за възпроизвеждане. Продължаване?';

  @override
  String get syncPlayJoin => 'Присъединете се';

  @override
  String get syncPlayStateIdle => 'празен ход';

  @override
  String get syncPlayStateWaiting => 'Чакане';

  @override
  String get syncPlayStatePaused => 'На пауза';

  @override
  String get syncPlayStatePlaying => 'Играя';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName се присъедини към групата SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName напусна SyncPlay групата';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay достъпът е отказан';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Нямате достъп до един или повече елементи в тази SyncPlay група. Помолете собственика на групата да потвърди разрешенията на библиотеката или да изберете друга опашка.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Възпроизвеждането се синхронизира към $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Гласовото търсене не е налично.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Видеото не стартира';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Това видео с Dolby Vision не стартира на това устройство. Да опитаме ли отново с версия, подготвена за това устройство?';

  @override
  String get retryWithTranscode => 'Пусни съвместима версия';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Не се поддържа';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Това устройство не може да показва Dolby Vision директно. Пуснете видеото в HDR10 или пуснете версия, подготвена за това устройство.';

  @override
  String get rememberMyChoice => 'Запомни моя избор';

  @override
  String get playHdr10Fallback => 'Играйте HDR10 резервен вариант';

  @override
  String get requestTranscode => 'Пусни съвместима версия';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'открити # реда',
      one: 'открит # ред',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Вижте всички';

  @override
  String get noItems => 'Няма елементи';

  @override
  String get switchUser => 'Превключване на потребител';

  @override
  String get remoteControl => 'Дистанционно управление';

  @override
  String get mediaBarLoading => 'Медийната лента се зарежда...';

  @override
  String get mediaBarError => 'Медийната лента не успя да се зареди';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Свързан с интернет, но текущият сървър е недостъпен.';

  @override
  String get offlineNoInternet =>
      'Вие сте офлайн. Налично е само изтеглено съдържание.';

  @override
  String get offlineFileNotAvailable => 'Файлът не е наличен';

  @override
  String get offlineSwitchServer => 'Превключване на сървър';

  @override
  String get offlineSavedMedia => 'Запазени медии';

  @override
  String get offlineBannerTitle => 'Нямате връзка';

  @override
  String get offlineBannerSubtitle => 'Показват се изтеглянията ви';

  @override
  String get offlineBannerAction => 'Изтегляния';

  @override
  String get serverUnreachableBannerTitle => 'Сървърът не е достъпен';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Възпроизвеждане от изтеглянията, докато се възстанови';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Дистанционно възпроизвеждане';

  @override
  String castControlFailed(String error) {
    return 'Управлението на предаването е неуспешно: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Контроли';
  }

  @override
  String get castDeviceVolume => 'Сила на звука на устройството';

  @override
  String get castVolumeUnavailable => 'Недостъпен';

  @override
  String castStopKind(String kind) {
    return 'Спри $kind';
  }

  @override
  String get audioLabel => 'аудио';

  @override
  String get subtitlesLabel => 'субтитри';

  @override
  String get pinConfirmTitle => 'Потвърдете PIN';

  @override
  String get pinSetTitle => 'Задайте PIN';

  @override
  String get pinEnterTitle => 'Въведете PIN';

  @override
  String get pinReenterToConfirm => 'Въведете отново своя ПИН за потвърждение';

  @override
  String pinEnterNDigit(int length) {
    return 'Въведете $length-цифрен ПИН';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Въведете вашия $length-цифрен ПИН';
  }

  @override
  String get pinIncorrect => 'Неправилен ПИН';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'ПИН кодовете не съвпадат';

  @override
  String get pinForgot => 'Забравен ПИН?';

  @override
  String get pinClear => 'Изчисти';

  @override
  String get pinBackspace => 'Изтриване';

  @override
  String get quickConnectAuthorized => 'Заявката за Quick Connect е одобрена.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Кодът за Quick Connect е невалиден или изтекъл.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect не се поддържа на този сървър.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Неуспешно одобряване на кода за Quick Connect.';

  @override
  String get quickConnectDisabled => 'Quick Connect е изключен на този сървър.';

  @override
  String get quickConnectForbidden =>
      'Вашият акаунт не може да одобри тази заявка за Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Кодът за Quick Connect не е намерен. Опитайте с нов код.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect беше неуспешен: $message';
  }

  @override
  String get quickConnectEnterCode => 'Въведете код';

  @override
  String get quickConnectAuthorize => 'Упълномощаване';

  @override
  String remoteCommandFailed(String error) {
    return 'Неуспешна команда: $error';
  }

  @override
  String get remoteControlTitle => 'Дистанционно управление';

  @override
  String get remoteFailedToLoadSessions => 'Неуспешно зареждане на сесии';

  @override
  String get remoteNoSessions => 'Няма контролируеми сесии';

  @override
  String get remoteStartPlayback =>
      'Стартирайте възпроизвеждането на друго устройство';

  @override
  String get unknownUser => 'Неизвестен';

  @override
  String get unknownItem => 'Неизвестен';

  @override
  String get remoteNothingPlaying => 'Нищо не се играе в тази сесия';

  @override
  String get castingStarted => 'Предаването започна на избраното устройство';

  @override
  String castingFailed(String error) {
    return 'Неуспешно стартиране на предаване: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices =>
      'Няма налични устройства за отдалечено възпроизвеждане.';

  @override
  String get noRemoteDevicesIos =>
      'Няма налични устройства за отдалечено възпроизвеждане.\n\nВ iOS целите AirPlay може да не са налични в симулатора.';

  @override
  String get trackActionPlayNext => 'Възпроизвеждане Следващ';

  @override
  String get trackActionAddToQueue => 'Добавяне към опашката';

  @override
  String get trackActionAddToPlaylist => 'Добавяне към плейлист';

  @override
  String get trackActionCancelDownload => 'Отказ от изтеглянето';

  @override
  String get trackActionDeleteFromPlaylist => 'Изтриване от плейлиста';

  @override
  String get trackActionMoveUp => 'Преместване нагоре';

  @override
  String get trackActionMoveDown => 'Преместване надолу';

  @override
  String get trackActionRemoveFromFavorites => 'Премахване от любими';

  @override
  String get trackActionAddToFavorites => 'Добавяне към любими';

  @override
  String get trackActionGoToAlbum => 'Отидете на Албум';

  @override
  String get trackActionGoToArtist => 'Отидете на Художник';

  @override
  String trackActionDownloading(String name) {
    return 'Изтегля се $name...';
  }

  @override
  String get trackActionDeletedFile => 'Изтегленият файл е изтрит';

  @override
  String get trackActionDeleteFileFailed =>
      'Неуспешно изтриване на изтегления файл';

  @override
  String get shuffleBy => 'Разбъркване по';

  @override
  String get shuffleSelectLibrary => 'Изберете Библиотека';

  @override
  String get shuffleSelectGenre => 'Изберете Жанр';

  @override
  String get shuffleLibrary => 'Библиотека';

  @override
  String get shuffleGenre => 'Жанр';

  @override
  String get shuffleNoLibraries => 'Няма налични съвместими библиотеки.';

  @override
  String get shuffleNoGenres =>
      'Няма намерени жанрове за този режим на разбъркване.';

  @override
  String get posterDisplayTitle => 'Дисплей';

  @override
  String get posterImageType => 'Тип изображение';

  @override
  String get imageTypePoster => 'Плакат';

  @override
  String get imageTypeThumbnail => 'Миниатюра';

  @override
  String get imageTypeBanner => 'Банер';

  @override
  String get playlistAddFailed => 'Неуспешно добавяне към плейлиста';

  @override
  String get playlistCreateFailed => 'Неуспешно създаване на плейлист';

  @override
  String get playlistNew => 'Нов плейлист';

  @override
  String get playlistCreate => 'Създавайте';

  @override
  String get playlistCreateNew => 'Създайте нов плейлист';

  @override
  String get playlistNoneFound => 'Няма намерени плейлисти';

  @override
  String get addToPlaylist => 'Добавяне към плейлист';

  @override
  String get lyricsNotAvailable => 'Няма налични текстове';

  @override
  String get upNext => 'Следва';

  @override
  String get playNext => 'Възпроизвеждане Следващ';

  @override
  String get stillWatchingContent =>
      'Възпроизвеждането е поставено на пауза. Гледате ли още?';

  @override
  String get stillWatchingStop => 'Спри';

  @override
  String get stillWatchingContinue => 'Продължи';

  @override
  String skipSegment(String segment) {
    return 'Пропускане на $segment';
  }

  @override
  String get liveTv => 'Телевизия на живо';

  @override
  String get continueWatchingAndNextUp =>
      'Продължаване на гледането и следващо';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Изтегля се $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Изтегля се $fileName';
  }

  @override
  String get nextEpisode => 'Следващ епизод';

  @override
  String get moreFromThisSeason => 'Още от този сезон';

  @override
  String get playerTooltipPlaybackSpeed => 'Скорост на възпроизвеждане';

  @override
  String get playerTooltipCastControls => 'Контроли за предаване';

  @override
  String get playerTooltipPlaybackQuality => 'Скорост на предаване';

  @override
  String get playerTooltipEnterFullscreen => 'Въведете цял екран';

  @override
  String get playerTooltipExitFullscreen => 'Изход от цял ​​екран';

  @override
  String get playerTooltipFloatOnTop => 'Поплавък отгоре';

  @override
  String get playerTooltipExitFloatOnTop => 'Деактивирайте плуването отгоре';

  @override
  String get playerTooltipLockLandscape => 'Заключи пейзаж';

  @override
  String get playerTooltipUnlockOrientation => 'Разрешете въртене';

  @override
  String get playerTooltipPrevious => 'Предишен';

  @override
  String get playerTooltipSeekBack => 'Търсене назад';

  @override
  String get playerTooltipSeekForward => 'Търсене напред';

  @override
  String get contextMenuMarkWatched => 'Маркирайте като гледани';

  @override
  String get contextMenuMarkUnwatched => 'Маркирайте като ненаблюдаван';

  @override
  String get contextMenuAddToFavorites => 'Добавяне към любими';

  @override
  String get contextMenuRemoveFromFavorites => 'Премахване от любими';

  @override
  String get contextMenuGoToSeries => 'Отидете на Серия';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Скриване от „Продължете да гледате“';

  @override
  String get contextMenuHideFromNextUp => 'Скриване от „Следва“';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Добавяне към колекция';

  @override
  String get settingsAdministrationSubtitle =>
      'Влезте в административния панел на сървъра';

  @override
  String get settingsAccountSecurity => 'Акаунт и сигурност';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Удостоверяване, ПИН код и родителски контрол';

  @override
  String get settingsPersonalization => 'Персонализиране';

  @override
  String get settingsPersonalizationSubtitle =>
      'Тема, навигация, начални редове и видимост на библиотеката';

  @override
  String get settingsDynamicContent => 'Динамично съдържание';

  @override
  String get settingsDynamicContentSubtitle =>
      'Медийна лента и визуални наслагвания';

  @override
  String get settingsPlaybackSyncplay => 'Възпроизвеждане и SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Аудио/видео настройки, субтитри, изтегляния и SyncPlay контроли';

  @override
  String get settingsIntegrationsSubtitle =>
      'Синхронизиране на настройки, „Открийте“, оценки и още';

  @override
  String get settingsAboutSubtitle =>
      'Версия на приложението, правна информация и кредити';

  @override
  String get settingsAuthenticationSection => 'УДОСТОВЕРЯВАНЕ';

  @override
  String get settingsSortServersBy => 'Сортиране на сървъри по';

  @override
  String get settingsLastUsed => 'Последно използвано';

  @override
  String get settingsAlphabetical => 'Азбучен ред';

  @override
  String get settingsConnectionSection => 'ВРЪЗКА';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Разрешаване на самоподписани сертификати';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Доверявайте се на сървъри, използващи самоподписани TLS сертификати или такива от частен сертифициращ орган. Включвайте само за сървъри, които контролирате. Това изключва проверката на сертификатите за всички връзки.';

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
  String get settingsPrivacyAndSafetySection => 'ПОВЕРИТЕЛНОСТ И БЕЗОПАСНОСТ';

  @override
  String get settingsBlockedRatings => 'Блокирани оценки';

  @override
  String get settingsGeneralStyle => 'Общ стил';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Тематични акценти, фонове, наблюдавани индикатори и тематична музика';

  @override
  String get settingsDetailsScreen => 'Екран с детайли';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Стил, размиване на фона и поведение на разделите';

  @override
  String get settingsHomePage => 'Начална страница';

  @override
  String get settingsHomePageSubtitle =>
      'Секции, типове изображения, наслагвания и визуализации на медии';

  @override
  String get settingsLibrariesSubtitle =>
      'Видимост на библиотеката, изглед на папка и поведение на няколко сървъра';

  @override
  String get settingsTwentyFourHourClock => '24-часов часовник';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Използвайте 24-часово форматиране на времето навсякъде, където се показва часовникът';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Показване на бутона за разбъркване в лентата за навигация';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Показване на бутона за жанрове в лентата за навигация';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Показване на бутона за любими в лентата за навигация';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Показване на бутона за библиотеки в лентата за навигация';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Показване на бутона „Открийте“ в навигационната лента';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Винаги показване на текстовите надписи в горната навигационна лента';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Превключване на видимостта на началната страница за библиотека. Рестартирайте Moon TV, за да влязат в сила промените.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Медийна лента и локални визуализации';

  @override
  String get settingsVisualOverlays => 'Визуални наслагвания';

  @override
  String get settingsSeasonalSurprise => 'Сезонна изненада';

  @override
  String get settingsMetadataAndRatings => 'Метаданни и оценки';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase осигурява интеграции от страна на сървъра, включително допълнителни източници на оценка, заявки чрез „Открийте“ и синхронизирани предпочитания.';

  @override
  String get settingsOfflineDownloads => 'Офлайн изтегляния';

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
  String get settingsHigh => 'високо';

  @override
  String get settingsLow => 'ниско';

  @override
  String get settingsCustomPath => 'Персонализиран път';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Въведете пътя на папката за изтегляне';

  @override
  String get settingsConcurrentDownloads => 'Едновременни изтегляния';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Максимален брой елементи за изтегляне наведнъж.';

  @override
  String get settingsAppInfo => 'ИНФОРМАЦИЯ ЗА ПРИЛОЖЕНИЕТО';

  @override
  String get settingsJoinDiscord => 'Присъединете се към Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Разговаряйте с общността';

  @override
  String get settingsJoinTheDiscord => 'Присъединете се към Discord';

  @override
  String get settingsSupportMoonfin => 'Поддръжка Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle => 'Дарете кафе на разработчика';

  @override
  String get settingsLegal => 'ЗАКОННО';

  @override
  String get settingsLicenses => 'Лицензи';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Бележки за лиценз с отворен код';

  @override
  String get settingsPrivacyPolicy => 'Политика за поверителност';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Как Moon TV обработва вашите данни';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Проверете за актуализации';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Проверете за най-новата Moon TV версия';

  @override
  String get settingsPoweredByFlutter => 'Осъществено от Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# лицензионни известия',
      one: '# лицензионно известие',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Филтър за тип съдържание за разбъркване';

  @override
  String get settingsVideoPlaybackPreferences =>
      'Предпочитания за възпроизвеждане на видео';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Основен видео двигател и настройки за качество на поточно предаване';

  @override
  String get settingsAudioPreferences => 'Аудио предпочитания';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Аудио записи, обработка и опции за преминаване';

  @override
  String get settingsAutomationAndQueue => 'Автоматизация и опашка';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Автоматизирано възпроизвеждане и секвениране';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Качество на изтегляне, ограничения за съхранение и размер на опашката';

  @override
  String get settingsSyncplaySubtitle =>
      'Синхронизираща логика за групови сесии';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Специализирани функции на играча. Използвайте с повишено внимание, тъй като някои опции могат да причинят проблеми с възпроизвеждането';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Пропускане на въведения и изключения?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Обратно броене за медийните сегменти';

  @override
  String get settingsProgressBar => 'Лента за напредъка';

  @override
  String get settingsTimer => 'Таймер';

  @override
  String get settingsBoth => 'И двете';

  @override
  String get settingsNone => 'Няма';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Подкана на потребител';

  @override
  String get settingsSkip => 'Пропускане';

  @override
  String get settingsDoNothing => 'Не правете нищо';

  @override
  String get settingsMaxBitrateDescription =>
      'Ограничете битрейта на стрийминга. Всичко над него ще бъде преобразувано, за да се побере.';

  @override
  String get settingsMaxResolutionDescription =>
      'Ограничете максималната разделителна способност, която плейърът ще поиска. Всичко по-детайлно ще бъде преобразувано до нея.';

  @override
  String get settingsPlayerZoomDescription =>
      'Как видеото трябва да бъде мащабирано, за да пасне на екрана.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Механизъм за възпроизвеждане (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Изберете машината за възпроизвеждане по подразбиране на устройства с Android TV. Промените се прилагат към следващата сесия на възпроизвеждане.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (препоръчително)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (наследено)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Резервен вариант';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Поведение за Dolby Vision заглавия на устройства без Dolby Vision декодиране.';

  @override
  String get settingsAskEachTime => 'Питай всеки път';

  @override
  String get settingsPreferHdr10Fallback =>
      'Предпочитайте HDR10 резервен вариант';

  @override
  String get settingsPreferServerTranscode => 'Предпочитам съвместима версия';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Профил 7 Директна игра';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Контролира дали Dolby Vision потоците на слоя за подобрение на профил 7 трябва да насочват възпроизвеждането.';

  @override
  String get settingsAutoAftkrtEnabled => 'Автоматично (активиран AFTKRT)';

  @override
  String get settingsEnabledOnThisDevice => 'Активирано на това устройство';

  @override
  String get settingsDisabledPreferTranscode =>
      'Деактивиран (предпочитам прекодиране)';

  @override
  String get settingsResumeRewindDescription =>
      'При възобновяване на възпроизвеждането (от Продължаване на гледането или страница с медиен елемент), колко секунди трябва да се превъртят?';

  @override
  String get settingsUnpauseRewindDescription =>
      'При възобновяване на възпроизвеждането след натискане на бутона за пауза колко секунди трябва да се превъртят?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Колко секунди да се върнете назад след натискане на бутона за превъртане назад.';

  @override
  String get settingsOneSecond => '1 секунда';

  @override
  String get settingsThreeSeconds => '3 секунди';

  @override
  String get settingsFortyFiveSeconds => '45 секунди';

  @override
  String get settingsSixtySeconds => '60 секунди';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Колко секунди да прескочите напред след натискане на бутона за бързо превъртане напред.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 към външен декодер';

  @override
  String get settingsCinemaMode => 'Режим Кино';

  @override
  String get settingsCinemaModeSubtitle =>
      'Пуснете трейлъри/предварителни видеоклипове преди основна функция';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Разширеното показва пълна карта с обложка и описание на епизода. Minimal показва компактно наслагване за обратно броене. Disabled скрива подканата изцяло.';

  @override
  String get settingsShort => 'Кратко';

  @override
  String get settingsLong => 'Дълги';

  @override
  String get settingsVeryLong => 'Много дълго';

  @override
  String get settingsVideoStartDelay => 'Забавяне на стартиране на видео';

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
  String get settingsLiveTvDirect => 'Директна телевизия на живо';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Активирайте директно възпроизвеждане за телевизия на живо';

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
  String get settingsOpenGroups => 'Отворете Групи';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Създавайте, присъединявайте се или управлявайте SyncPlay групи';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Активирано';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Активирайте функциите за групово гледане';

  @override
  String get settingsSyncplayButton => 'Бутон SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Показване на бутона SyncPlay на лентата за навигация';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Разширена корекция';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Активиране на фина синхронизираща логика';

  @override
  String get settingsSyncplaySyncCorrection => 'Синхронизирана корекция';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Автоматично регулирайте възпроизвеждането, за да останете в синхрон';

  @override
  String get settingsSyncplaySpeedToSync => 'Скорост на синхронизиране';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Използвайте настройка на скоростта на възпроизвеждане за синхронизиране';

  @override
  String get settingsSyncplaySkipToSync => 'Преминете към синхронизиране';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Използвайте търсене за синхронизиране';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Минимално забавяне на скоростта';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Максимално забавяне на скоростта';

  @override
  String get settingsSyncplaySpeedDuration => 'Продължителност на скоростта';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Минимално забавяне при пропускане';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Допълнително отместване';

  @override
  String get onNow => 'Включено сега';

  @override
  String get collections => 'Колекции';

  @override
  String get lastPlayed => 'Последно играно';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Последни $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Наскоро издадени $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Автоматично пускане на следващия епизод';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Автоматично пускане на следващия епизод, когато е наличен.';

  @override
  String get skipSilenceTitle => 'Пропуснете мълчанието';

  @override
  String get skipSilenceSubtitle =>
      'Автоматично пропускане на тихи аудио сегменти, когато се поддържа от потока.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Разрешаване на външни аудио ефекти';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Разрешете на приложенията за еквалайзер и ефекти (напр. Wavelet) да се прикачват към Media3 сесиите за възпроизвеждане.';

  @override
  String get disableTunnelingTitle => 'Деактивирайте тунелирането';

  @override
  String get disableTunnelingSubtitle =>
      'Принудително нетунелирано възпроизвеждане. Полезно за устройства с прекъсвания на аудио/видео при тунелиране.';

  @override
  String get enableTunnelingTitle => 'Включване на тунелиране';

  @override
  String get enableTunnelingSubtitle =>
      'За напреднали. Насочва звука и видеото през свързан хардуерен път. Изключено по подразбиране, защото причинява прекъсвания на звука/видеото на някои устройства.';

  @override
  String get mapDolbyVisionP7Title => 'Карта Dolby Vision профил 7 към HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Възпроизвеждане на Dolby Vision профил 7 потока като HDR10-съвместим HEVC на не-DV устройства.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Използвайте вградени стилове на субтитри';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Прилагане на цветове, шрифтове и позициониране, вградени в пистата със субтитри. Деактивирайте, за да използвате вашите предпочитания за стил на надписи вместо това.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Използвайте размери на шрифта на вградените субтитри';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Прилагане на съвети за размера на шрифта, вградени в пистата със субтитри. Деактивирайте, за да използвате размера на субтитрите от вашите стилови предпочитания.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Показване на детайли за медията';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Показване на детайли за избрания елемент в горната част на страниците с библиотеки.';

  @override
  String get hideBackdropsInLibraries =>
      'Скриване на фоновете при разглеждане?';

  @override
  String get useDetailedSubHeadings => 'Използвайте подробни подзаглавия';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Показване на подробен или минимален подред на страниците на библиотеката.';

  @override
  String get savedThemesDeleteDialogTitle =>
      'Да се ​​изтрие ли запазената тема?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Да се ​​премахне ли „$themeName“ от кеша на това устройство?';
  }

  @override
  String get themeStore => 'Магазин за теми';

  @override
  String get themeStoreSubtitle =>
      'Разглеждайте и запазвайте теми от общността';

  @override
  String get themeStoreDescription =>
      'Запазете дадена тема, за да я използвате като другите си запазени теми.';

  @override
  String get themeStoreEmpty => 'В момента няма налични теми.';

  @override
  String get themeStoreLoadFailed =>
      'Магазинът за теми не можа да се зареди. Проверете връзката си и опитайте отново.';

  @override
  String get themeStoreSave => 'Запазване';

  @override
  String get themeStoreSaveAndApply => 'Запазване и прилагане';

  @override
  String get themeStoreSaved => 'Запазена';

  @override
  String get themeStoreInvalidMessage => 'Тази тема не можа да бъде заредена.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '„$themeName“ е запазена.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '„$themeName“ е изтрит от това устройство.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Не можа да се изтрие „$themeName“.';
  }

  @override
  String get savedThemesTitle => 'Запазени теми';

  @override
  String get savedThemesDescription =>
      'Това са теми, изтеглени от текущия сървър. Изтриването премахва само това локално копие.';

  @override
  String get savedThemesEmpty => 'Няма запазени теми за този сървър.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Активен в момента';
  }

  @override
  String get savedThemesDeleteTooltip => 'Изтриване на запазена тема';

  @override
  String get savedThemesManageSubtitle =>
      'Управлявайте темите, изтеглени на това устройство';

  @override
  String get themeEditor => 'Редактор на теми';

  @override
  String get themeEditorSubtitle =>
      'Отворете Moonfin редактора на теми във вашия браузър';

  @override
  String get homeScreen => 'Начален екран';

  @override
  String get bottomBar => 'Долна лента';

  @override
  String get homeRowsStyleClassic => 'Класически';

  @override
  String get homeRowsStyleModern => 'Модерен';

  @override
  String get homeRowsSection => 'Домашни редове';

  @override
  String get homeRowDisplay => 'Показване на началните редове';

  @override
  String get homeRowSections => 'Секции на началните редове';

  @override
  String get homeRowToggles => 'Превключватели за началните редове';

  @override
  String get homeRowTogglesSubtitle =>
      'Включване или изключване на категориите начални редове, базирани на библиотеки';

  @override
  String get homeRowTogglesDescription =>
      'Включете следните превключватели, за да се показват редовете в началните секции.';

  @override
  String get rowsType => 'Тип редове';

  @override
  String get rowsTypeDescription =>
      'Classic запазва типа на изображението на ред и наслагването на информация. Modern използва редове от портрет към фон.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Показване на редове с предпочитани';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Показване на любими филми, сериали и други любими редове в началните секции.';

  @override
  String get favoritesRowSorting => 'Сортиране на любими редове';

  @override
  String get favoritesRowSortingDescription =>
      'Сортирайте редовете с предпочитани по дата на добавяне, дата на издаване, по азбучен ред и др.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Показване на редове за колекции';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Показване на редове с колекции в началните секции.';

  @override
  String get collectionsRowSorting => 'Колекции Сортиране на редове';

  @override
  String get collectionsRowSortingDescription =>
      'Сортирайте редовете на колекциите по дата на добавяне, дата на издаване, по азбучен ред и др.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Показване на редове за жанрове';

  @override
  String get displayGenresRowsSubtitle =>
      'Показване на редове с жанрове в началните секции.';

  @override
  String get genresRowSorting => 'Сортиране на редове по жанрове';

  @override
  String get genresRowSortingDescription =>
      'Сортирайте редовете на жанровете по дата на добавяне, дата на издаване, по азбучен ред и др.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Елементи от редове на жанрове';

  @override
  String get genresRowItemsDescription =>
      'Показване на филми, сериали или и двете в редовете за жанрове.';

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
  String get displayPlaylistsRows => 'Показване на редовете с плейлисти';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Показване на редовете с плейлисти в началните секции.';

  @override
  String get playlistsRowSorting => 'Подреждане на редовете с плейлисти';

  @override
  String get playlistsRowSortingDescription =>
      'Подреждайте редовете с плейлисти по дата на добавяне, дата на издаване, по азбучен ред и други.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Показване на аудиоредовете';

  @override
  String get displayAudioRowsSubtitle =>
      'Показване на аудиоредовете в началните секции.';

  @override
  String get audioRowsSorting => 'Подреждане на аудиоредовете';

  @override
  String get audioRowsSortingDescription =>
      'Подреждайте аудиоредовете по дата на добавяне, дата на издаване, по азбучен ред и други.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Аудиоплейлисти';

  @override
  String get appearance => 'Външен вид';

  @override
  String get layout => 'Оформление';

  @override
  String get theme => 'Тема';

  @override
  String get keyboard => 'Клавиатура';

  @override
  String get navButtons => 'Бутони';

  @override
  String get rendering => 'Рендиране';

  @override
  String get mpvConfiguration => 'MPV конфигурация';

  @override
  String get cardSize => 'Размер на картата';

  @override
  String get externalPlayerApp => 'Приложение за външен плейър';

  @override
  String get externalPlayerAppDescription =>
      'Задайте външен плейър, за да включите опцията за възпроизвеждане при задържане';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Показване на инструмента за избор на приложение, когато възпроизвеждането започне.';

  @override
  String get loadingInstalledPlayers => 'Зареждат се инсталираните плейъри...';

  @override
  String get connection => 'Връзка';

  @override
  String get audioTranscodeTarget => 'Цел за аудио транскодиране';

  @override
  String get passthrough => 'Преминаване';

  @override
  String get supportedOnThisDevice => 'Поддържа се на това устройство';

  @override
  String get notSupportedOnThisDevice => 'Не се поддържа на това устройство';

  @override
  String get mediaPlayerBehavior => 'Поведение на медийния плейър';

  @override
  String get playbackEnhancements => 'Подобрения при възпроизвеждане';

  @override
  String get alwaysOn => 'Винаги включен.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Заменете Skip Outro със Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Показване на наслагването Next Up вместо бутона Skip Outro.';

  @override
  String get playerRouting => 'Насочване на играчи';

  @override
  String get preferSoftwareDecoders => 'Предпочитайте софтуерни декодери';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Използвайте FFmpeg (аудио) и libgav1 (AV1) преди хардуерните декодери. Деактивирайте, ако преминаването на аудио HDMI прекъсва.';

  @override
  String get useExternalPlayer => 'Използвайте външен плейър';

  @override
  String get useExternalPlayerSubtitle =>
      'Отворете възпроизвеждането на видео в избраното от вас външно приложение на Android TV.';

  @override
  String get automaticQueuing => 'Автоматично опашка';

  @override
  String get preferSdhSubtitles => 'Предпочитам SDH субтитри';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Дайте приоритет на SDH/CC песните на субтитрите при автоматичен избор.';

  @override
  String get webDiagnostics => 'Уеб диагностика';

  @override
  String get webDiagnosticsTitle => 'Moon TV Уеб диагностика';

  @override
  String get webDiagnosticsIntro =>
      'Използвайте тази страница, за да диагностицирате проблеми с връзката на браузъра (CORS, смесено съдържание и настройки за откриване).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Открита грешка със смесено съдържание';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Открита повреда на CORS/Предполет';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV откри HTTPS страница, която се опитва да извика URL адрес на HTTP сървър. Браузърите блокират тази заявка, преди да достигне вашия сървър.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV откри неуспешна заявка на ниво браузър, която обикновено се причинява от липсващ CORS или предполетни заглавки на медийния сървър.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Целеви URL адрес: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Подробности: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Текущ контекст на изпълнение';

  @override
  String get webDiagnosticsOrigin => 'Произход';

  @override
  String get webDiagnosticsScheme => 'Схема';

  @override
  String get webDiagnosticsPluginMode => 'Режим на приставки';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC сканиране';

  @override
  String get webDiagnosticsForcedServerUrl => 'Принуден URL адрес на сървъра';

  @override
  String get webDiagnosticsDefaultServerUrl =>
      'URL адрес на сървъра по подразбиране';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'URL адрес на прокси сървър за откриване';

  @override
  String get notConfigured => 'не е конфигуриран';

  @override
  String get webDiagnosticsMixedContent => 'Смесено съдържание';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Тази страница се зарежда през HTTPS, но един или повече конфигурирани URL адреси са HTTP. Браузърите блокират HTTPS страниците да извикват HTTP API.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Поправка: обслужвайте вашия медиен сървър или прокси крайна точка чрез HTTPS или заредете Moon TV през HTTP само в надеждни локални мрежи.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Не е открита очевидна конфигурация със смесено съдържание от текущите настройки по време на изпълнение.';

  @override
  String get webDiagnosticsCorsChecklist => 'Контролен списък на CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Разрешете произхода на браузъра в Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Включете Authorization, X-Emby-Authorization и X-Emby-Token в Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Изложете Content-Range и Accept-Ranges за стрийминг и търсене.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Върнете 204 към OPTIONS предполетни заявки.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Примерен фрагмент от заглавката (в стил nginx)';

  @override
  String get note => 'Забележка';

  @override
  String get webDiagnosticsNonWebNote =>
      'Този път за диагностика е предназначен за уеб компилации. Ако виждате това на друга платформа, тези проверки може да не се прилагат.';

  @override
  String get backToServerSelect => 'Назад към сървъра Изберете';

  @override
  String get signOutAllUsers => 'Излезте от всички потребители';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Разрешението за микрофон е отказано за постоянно. Активирайте го в системните настройки.';

  @override
  String get voiceSearchPermissionRequired =>
      'За гласово търсене се изисква разрешение за микрофон.';

  @override
  String get voiceSearchNoMatch => 'Не разбрах това. Опитайте отново.';

  @override
  String get voiceSearchNoSpeechDetected => 'Не е открита реч.';

  @override
  String get voiceSearchMicrophoneError => 'Грешка в микрофона.';

  @override
  String get voiceSearchNeedsInternet =>
      'Гласовото търсене се нуждае от интернет.';

  @override
  String get voiceSearchServiceBusy =>
      'Гласовата услуга е заета. Опитайте отново.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Разрешението за микрофон е отказано за постоянно.';

  @override
  String get microphonePermissionDenied =>
      'Разрешението за микрофон е отказано.';

  @override
  String get speechRecognitionUnavailable =>
      'Разпознаването на говор не е налично на това устройство.';

  @override
  String get openIosRoutePicker =>
      'Отворете инструмента за избор на маршрут на iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay инструментът за избор на маршрут не е наличен на това устройство.';

  @override
  String get videos => 'Видеоклипове';

  @override
  String get trailers => 'Трейлъри';

  @override
  String get programs => 'програми';

  @override
  String get songs => 'песни';

  @override
  String get photoAlbums => 'Фотоалбуми';

  @override
  String get photos => 'Снимки';

  @override
  String get people => 'хора';

  @override
  String get recentlyReleasedEpisodes => 'Наскоро излезли епизоди';

  @override
  String get watchAgain => 'Гледайте отново';

  @override
  String get guestAppearances => 'Гост изяви';

  @override
  String get appearancesSeerr => 'Участия';

  @override
  String get crewContributionsSeerr => 'Участие на екипа';

  @override
  String get watchWithGroup => 'Гледайте с група';

  @override
  String get errors => 'Грешки';

  @override
  String get warnings => 'Предупреждения';

  @override
  String get disk => 'диск';

  @override
  String get openInBrowser => 'Отворете в браузъра';

  @override
  String get embeddedBrowserNotAvailable =>
      'Вграденият браузър не е наличен на тази платформа.';

  @override
  String get adminRestartServerConfirmation =>
      'Сигурни ли сте, че искате да рестартирате сървъра?';

  @override
  String get adminShutdownServerConfirmation =>
      'Сигурни ли сте, че искате да изключите сървъра? Ще трябва да го рестартирате ръчно.';

  @override
  String get internal => 'Вътрешен';

  @override
  String get idle => 'празен ход';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Няма намерени потребители';

  @override
  String get adminNoUsersMatchSearch =>
      'Няма потребители, отговарящи на вашето търсене';

  @override
  String get adminNoDevicesFound => 'Няма намерени устройства';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Нито едно устройство не отговаря на текущите филтри';

  @override
  String get passwordSet => 'Зададена парола';

  @override
  String get noPasswordConfigured => 'Няма конфигурирана парола';

  @override
  String get remoteAccess => 'Отдалечен достъп';

  @override
  String get localOnly => 'Само местно';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Неуспешно зареждане на медиен анализ';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Комбиниран анализ във всички медийни библиотеки.';

  @override
  String get analyticsTopArtists => 'Топ изпълнители';

  @override
  String get analyticsTopAuthors => 'Топ автори';

  @override
  String get analyticsTopContributors => 'Най-активни сътрудници';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Библиотеки',
      one: '1 Библиотека',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'За тази селекция все още няма налични индексирани общи медии.';

  @override
  String get analyticsLibraryDetails => 'Подробности за библиотеката';

  @override
  String get analyticsLibraryBreakdown => 'Разбивка на библиотеката';

  @override
  String get analyticsNoLibrariesAvailable => 'Няма налични библиотеки.';

  @override
  String get adminServerAdministrationTitle => 'Сървърна администрация';

  @override
  String get adminServerPathData => 'данни';

  @override
  String get adminServerPathImageCache => 'Кеш изображения';

  @override
  String get adminServerPathCache => 'Кеш памет';

  @override
  String get adminServerPathLogs => 'трупи';

  @override
  String get adminServerPathMetadata => 'Метаданни';

  @override
  String get adminServerPathTranscode => 'Прекодиране';

  @override
  String get adminServerPathWeb => 'Мрежа';

  @override
  String get adminNoServerPathsReturned =>
      'Няма сървърни пътища, върнати от този сървър.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% използван';
  }

  @override
  String get userActivity => 'Потребителска активност';

  @override
  String get systemEvents => 'Системни събития';

  @override
  String get needsAttention => 'Нуждае се от внимание';

  @override
  String get adminDrawerSectionServer => 'сървър';

  @override
  String get adminDrawerSectionPlayback => 'Възпроизвеждане';

  @override
  String get adminDrawerSectionDevices => 'Устройства';

  @override
  String get adminDrawerSectionAdvanced => 'Разширено';

  @override
  String get adminDrawerSectionPlugins => 'Плъгини';

  @override
  String get adminDrawerSectionLiveTv => 'Телевизия на живо';

  @override
  String get homeVideos => 'Домашни видеоклипове';

  @override
  String get mixedContent => 'Смесено съдържание';

  @override
  String get homeVideosAndPhotos => 'Домашни видеоклипове и снимки';

  @override
  String get mixedMoviesAndShows => 'Смесени филми и предавания';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Няма намерени записи';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'В архива .$extension не са намерени страници с изображения.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Неуспешно вградено изобразяване ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Неуспешно изобразяване на EPUB ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Липсва локален файл за четец: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status при отваряне на данни за книги от $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Няма налична крайна точка за четима книга';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Неподдържан формат на комичен архив: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Плъгинът за извличане на CBR не е наличен на тази платформа.';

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
  String get failedToExtractCbrArchive => 'Неуспешно извличане на .cbr архив.';

  @override
  String get cb7ExtractionUnavailable =>
      'Извличането на CB7 не е налично на тази платформа.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Плъгинът за извличане на CB7 не е наличен на тази платформа.';

  @override
  String get closeGenrePanel => 'Затворете жанровия панел';

  @override
  String get loadingShuffle => 'Разбъркването се зарежда...';

  @override
  String get libraryShuffleLabel => 'РАЗБЪРКВАНЕ НА БИБЛИОТЕКАТА';

  @override
  String get randomShuffleLabel => 'СЛУЧАЙНО РАЗБЪРКВАНЕ';

  @override
  String get genresShuffleLabel => 'РАЗБЪРКВАНЕ ПО ЖАНРОВЕ';

  @override
  String get autoHdrSwitching => 'Автоматично превключване на HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Автоматично активиране на HDR за възпроизвеждане на HDR видео и възстановяване на режима на показване при излизане.';

  @override
  String get whenFullscreen => 'Когато е на цял екран';

  @override
  String get changeArtwork => 'Смяна на изображението';

  @override
  String get missing => 'Липсва';

  @override
  String get transcodingLimits => 'Ограничения за транскодиране';

  @override
  String get clearAllArtworkButton => 'Изчистване на всички изображения?';

  @override
  String get clearAllArtworkWarning =>
      'Сигурни ли сте, че искате да изчистите всички изтеглени изображения?';

  @override
  String get confirmClear => 'Потвърдете изчистването';

  @override
  String confirmClearMessage(String itemType) {
    return 'Сигурни ли сте, че искате да изчистите $itemType?';
  }

  @override
  String get uploadButton => 'Качване?';

  @override
  String get resolutionLabel => 'Резолюция: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Показване само на изображения на езика на интерфейса';

  @override
  String get confirmClearAll => 'Потвърдете изчистването на всичко';

  @override
  String get imageUploadSuccess => 'Изображението е качено успешно!';

  @override
  String imageUploadFailed(String error) {
    return 'Неуспешно качване на изображението: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Неуспешно задаване на изображението: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Неуспешно изтриване на изображението: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Неуспешно изчистване на всички изображения: $error';
  }

  @override
  String get yes => 'Да';

  @override
  String get posterCategory => 'Постер';

  @override
  String get backdropsCategory => 'Фонове';

  @override
  String get bannerCategory => 'Банер';

  @override
  String get logoCategory => 'Лого';

  @override
  String get thumbnailCategory => 'Миниатюра';

  @override
  String get artCategory => 'Изображение';

  @override
  String get discArtCategory => 'Изображение на диска';

  @override
  String get screenshotCategory => 'Екранна снимка';

  @override
  String get boxCoverCategory => 'Предна корица';

  @override
  String get boxRearCoverCategory => 'Задна корица';

  @override
  String get menuArtCategory => 'Изображение на менюто';

  @override
  String get confirmItemPoster => 'постера';

  @override
  String get confirmItemBackdrop => 'фона';

  @override
  String get confirmItemBanner => 'банера';

  @override
  String get confirmItemLogo => 'логото';

  @override
  String get confirmItemThumbnail => 'миниатюрата';

  @override
  String get confirmItemArt => 'изображението';

  @override
  String get confirmItemDiscArt => 'изображението на диска';

  @override
  String get confirmItemScreenshot => 'екранната снимка';

  @override
  String get confirmItemBoxCover => 'предната корица';

  @override
  String get confirmItemBoxRearCover => 'задната корица';

  @override
  String get confirmItemMenuArt => 'изображението на менюто';

  @override
  String get resolutionAll => 'Всички';

  @override
  String get resolutionHigh => 'Висока (1080p+)';

  @override
  String get resolutionMedium => 'Средна (720p)';

  @override
  String get resolutionLow => 'Ниска (<720p)';

  @override
  String get sources => 'Източници';

  @override
  String get audiobookChapters => 'Глави';

  @override
  String get audiobookBookmarks => 'Отметки';

  @override
  String get audiobookNotes => 'Бележки';

  @override
  String get audiobookQueue => 'Опашка';

  @override
  String get audiobookTimeline => 'Хронология';

  @override
  String get audiobookTimelineEmpty => 'Хронологията е празна';

  @override
  String get audiobookFocusedTimeline => 'Фокусирана хронология';

  @override
  String get audiobookExportBookmarks => 'Експортиране на отметките';

  @override
  String get audiobookExportNotes => 'Експортиране на бележките';

  @override
  String get audiobookExportAll => 'Експортиране на всичко';

  @override
  String audiobookExportSuccess(String path) {
    return 'Експортирано в $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Неуспешно експортиране: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Текст';

  @override
  String get audiobookAddBookmark => 'Добавяне на отметка';

  @override
  String get audiobookAddNote => 'Добавяне на бележка';

  @override
  String get audiobookEditNote => 'Редактиране на бележката';

  @override
  String get audiobookNoteHint => 'Напишете бележка за този момент';

  @override
  String get audiobookSleepTimer => 'Таймер за заспиване';

  @override
  String get audiobookSleepOff => 'Изкл.';

  @override
  String get audiobookSleepEndOfChapter => 'В края на главата';

  @override
  String get audiobookSleepCustom => 'Персонализиран';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'остават $remaining';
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
  String get audiobookPlaybackSpeed => 'Скорост на възпроизвеждане';

  @override
  String get audiobookRemainingTime => 'Оставащо';

  @override
  String get audiobookElapsedTime => 'Изминало';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Назад $secondsс';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Напред $secondsс';
  }

  @override
  String get audiobookPreviousChapter => 'Предишна глава';

  @override
  String get audiobookNextChapter => 'Следваща глава';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Глава $current от $total';
  }

  @override
  String get audiobookNoChapters => 'Няма глави';

  @override
  String get audiobookNoBookmarks => 'Все още няма отметки';

  @override
  String get audiobookNoNotes => 'Все още няма бележки';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Добавена е отметка на $position';
  }

  @override
  String get audiobookSpeedReset => 'Връщане на 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Запазване';

  @override
  String get audiobookCancel => 'Отказ';

  @override
  String get audiobookDelete => 'Изтриване';

  @override
  String get subtitlePreferences => 'Настройки на субтитрите';

  @override
  String get subtitlePreferencesDescription =>
      'Променете режимите на субтитрите, езиците по подразбиране, външния вид и опциите за изобразяване.';

  @override
  String get subtitleRendering => 'Изобразяване на субтитрите';

  @override
  String get displayOptions => 'Опции за показване';

  @override
  String get releaseDateAscending => 'Дата на издаване (възходящо)';

  @override
  String get releaseDateDescending => 'Дата на издаване (низходящо)';

  @override
  String get groupContributions => 'Групиране на участията';

  @override
  String get groupMultipleRoles => 'Групиране на няколко роли';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Предупреждение за достъп за запис в библиотеката';

  @override
  String get libraryWriteAccessHowToFix => 'Как да поправите това:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Дайте права за запис на потребителя на услугата Jellyfin (напр. jellyfin или Docker PUID/PGID) върху папките с медийната ви библиотека на сървъра.\n\n2. Или отидете в таблото за управление на Jellyfin -> Библиотеки, редактирайте тази библиотека и изключете „Запазване на обложките в медийните папки“, за да се съхраняват обложките във вътрешната база данни на Jellyfin.';

  @override
  String get dismiss => 'Отхвърляне';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Вашата библиотека „$libraryName“ е конфигурирана да запазва обложките директно в медийните папки (включено е „Запазване на обложките в медийните папки“). Jellyfin обаче провери достъпа за запис и няма права да записва файлове в тази директория:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Изглежда, че Jellyfin не успя да обнови обложката. Вашата библиотека е конфигурирана да запазва обложките директно в медийните папки (включено е „Запазване на обложките в медийните папки“). Тази грешка обикновено възниква, когато процесът на сървъра Jellyfin няма права да записва файлове в медийните ви директории.';

  @override
  String get externalLists => 'Външни списъци';

  @override
  String get replay => 'Възпроизвеждане отново';

  @override
  String get fileInformation => 'Информация за файла';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Размер: $size  •  Формат: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Показване на всички ($count) аудиозаписи';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Показване на всички ($count) субтитри';
  }

  @override
  String get checkingDirectPlay =>
      'Проверка на възможността за директно възпроизвеждане...';

  @override
  String get directPlayCapabilityLabel =>
      'Възможност за директно възпроизвеждане: ';

  @override
  String get forced => 'Принудителни';

  @override
  String get transcodeContainerNotSupported =>
      'Форматът на контейнера не се поддържа от плейъра.';

  @override
  String get transcodeVideoCodecNotSupported => 'Видеокодекът не се поддържа.';

  @override
  String get transcodeAudioCodecNotSupported => 'Аудиокодекът не се поддържа.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Форматът на субтитрите не се поддържа (изисква вграждане).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Аудиопрофилът не се поддържа.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Видеопрофилът не се поддържа.';

  @override
  String get transcodeVideoLevelNotSupported => 'Видеонивото не се поддържа.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Видеорезолюцията не се поддържа от това устройство.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Битовата дълбочина на видеото не се поддържа.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Честотата на кадрите не се поддържа.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Битрейтът на файла надвишава лимита за стрийминг на плейъра.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Битрейтът на видеото надвишава лимита за стрийминг.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Битрейтът на звука надвишава лимита за стрийминг.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Броят на аудиоканалите не се поддържа.';

  @override
  String get sortAlphabetical => 'По азбучен ред';

  @override
  String get sortReleaseAscending => 'Ред на издаване (възходящо)';

  @override
  String get sortReleaseDescending => 'Ред на издаване (низходящо)';

  @override
  String get sortCustomDragDrop => 'Персонализиран (с плъзгане)';

  @override
  String get playlistSortOptions => 'Опции за подреждане на плейлиста';

  @override
  String get resetSort => 'Нулиране на подреждането';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Гледай отново С$season:Е$episode';
  }

  @override
  String get rewatchPlaylist => 'Гледай отново плейлиста';

  @override
  String get noSubtitlesFound => 'Не са намерени субтитри.';

  @override
  String get adminControls => 'Административни контроли';

  @override
  String get impellerRendering => 'Двигател за изобразяване (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller е модерният GPU рендер на Flutter за по-плавни анимации и по-малко забавяния. На някои TV устройства и по-стари GPU може да причини дефекти или черно видео; изключете го, ако забележите такива. „Автоматично“ избира най-добрата настройка за вашето устройство. Рестартирайте Moon TV, за да приложите промяната.';

  @override
  String get impellerAuto => 'Автоматично';

  @override
  String get impellerOn => 'Вкл.';

  @override
  String get impellerOff => 'Изкл.';

  @override
  String get impellerRestartTitle => 'Изисква се рестартиране';

  @override
  String get impellerRestartMessage =>
      'Moon TV трябва да се рестартира, за да смени двигателя за изобразяване. Затворете приложението сега и след това го отворете отново, за да приложите промяната.';

  @override
  String get impellerCloseNow => 'Затвори приложението сега';

  @override
  String get adminRefreshLibrary => 'Обновяване на библиотеката';

  @override
  String get adminRefreshAllLibraries => 'Обновяване на всички библиотеки';

  @override
  String get adminRepoSortDateOldest => 'Дата на добавяне (първо най-старите)';

  @override
  String get adminRepoSortDateNewest => 'Дата на добавяне (първо най-новите)';

  @override
  String get adminRepoSortNameAsc => 'По азбучен ред (А до Я)';

  @override
  String get adminRepoSortNameDesc => 'По азбучен ред (Я до А)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Зареждане на анализите на сървъра... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Като източника';

  @override
  String get imdbTop250Movies => 'IMDb Топ 250 филми';

  @override
  String get imdbTop250TvShows => 'IMDb Топ 250 сериали';

  @override
  String get imdbMostPopularMovies => 'IMDb Най-популярни филми';

  @override
  String get imdbMostPopularTvShows => 'IMDb Най-популярни сериали';

  @override
  String get imdbLowestRatedMovies => 'IMDb Най-ниско оценени филми';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb Най-високо оценени филми на английски';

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
