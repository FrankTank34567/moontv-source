// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'НАЛАШТУВАННЯ ОБЛІКОВОГО ЗАПИСУ';

  @override
  String get interfaceLanguage => 'Мова інтерфейсу';

  @override
  String get systemLanguageDefault => 'Як у системі';

  @override
  String get signIn => 'Увійти';

  @override
  String get empty => 'Порожньо';

  @override
  String connectingToServer(String serverName) {
    return 'Підключення до $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Пароль';

  @override
  String get username => 'Ім\'я користувача';

  @override
  String get email => 'Електронна пошта';

  @override
  String get quickConnectInstruction =>
      'Введіть цей код на веб-панелі вашого сервера:';

  @override
  String get waitingForAuthorization => 'Очікування авторизації...';

  @override
  String get back => 'Назад';

  @override
  String get serverUnavailable => 'Сервер недоступний';

  @override
  String get loginFailed => 'Помилка входу';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect недоступний: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect недоступний ($status): $detail';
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
  String get whosWatching => 'Хто дивиться?';

  @override
  String get addUser => 'Додати користувача';

  @override
  String get selectServer => 'Виберіть Сервер';

  @override
  String appVersionFooter(String version) {
    return 'Версія Moon TV $version';
  }

  @override
  String get savedServers => 'Збережені сервери';

  @override
  String get discoveredServers => 'Виявлені сервери';

  @override
  String get noneFound => 'Не знайдено';

  @override
  String get unableToConnectToServer => 'Не вдалося підключитися до сервера';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Додати сервер';

  @override
  String get embyConnect => 'Emby Підключитися';

  @override
  String get removeServer => 'Видалити сервер';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Видалити «$serverName» зі списку ваших серверів?';
  }

  @override
  String get cancel => 'Скасувати';

  @override
  String get remove => 'Прибрати';

  @override
  String get connectToServer => 'Підключитися до сервера';

  @override
  String get serverAddress => 'Адреса сервера';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Підключитися';

  @override
  String get secureStorageUnavailable => 'Захищене сховище недоступне';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV не може отримати доступ до вашого системного брелока. Вхід можна продовжити, але безпечне зберігання токенів може бути недоступним, доки брелок не буде розблоковано.';

  @override
  String get ok => 'добре';

  @override
  String get settingsAppearanceTheme => 'Тема програми';

  @override
  String get detailScreenStyle => 'Стиль екрана деталей';

  @override
  String get detailScreenStyleSubtitle =>
      '«Класичний» — це початковий центрований макет Moon TV. «Сучасний» — адаптивний кінематографічний макет.';

  @override
  String get detailScreenStyleMoonfin => 'Класичний';

  @override
  String get detailScreenStyleModern => 'Сучасний';

  @override
  String get expandedTabs => 'Розгорнуті вкладки';

  @override
  String get expandedTabsSubtitle =>
      'Автоматично показувати вміст вкладки під час її перегляду. Вимкніть, щоб відкривати й закривати кожну вкладку вручну.';

  @override
  String get showTechnicalDetails => 'Показувати технічні деталі?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Показувати кодек, роздільну здатність і відомості про потік у зведенні банера';

  @override
  String get recommendationSystem => 'Система рекомендацій';

  @override
  String get recommendationSystemSubtitle =>
      'Використовуйте локальний алгоритм «Moon TV рекомендує» або онлайн-метрики схожості TMDb. Примітка: для онлайн-рекомендацій потрібно налаштувати «Відкрийте для себе».';

  @override
  String get recommendationSystemMoonfin => 'Moon TV рекомендує';

  @override
  String get recommendationSystemTmdb => 'Схожість TMDb';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Обмежувати за віковим рейтингом?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Обмежувати пропозиції «Moon TV рекомендує» за віковим рейтингом цільового медіа';

  @override
  String get interfaceStyle => 'Стиль інтерфейсу';

  @override
  String get interfaceStyleSubtitle =>
      '«Автоматично» відповідає вашому пристрою. Виберіть Apple або Material, щоб задати вигляд примусово.';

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
  String get glassQuality => 'Якість скла';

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
      '«Авто» добирає найкращий ефект скла для цього пристрою. «Повна» вмикає справжнє розмиття; «Знижена» використовує полегшене скло, що заощаджує ресурс GPU.';

  @override
  String get glassQualityAuto => 'Авто';

  @override
  String get glassQualityFull => 'Повна';

  @override
  String get glassQualityReduced => 'Знижена';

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
      'Перемикайтеся між Moonfin і Neon Pulse без перезапуску програми';

  @override
  String get customThemeTitle => 'Власна тема';

  @override
  String get customThemeSubtitle =>
      'Власні теми змінюють візуальні елементи в усьому Moon TV. Виберіть один із варіантів на свій смак.';

  @override
  String get keyboardPreferSystemIme =>
      'Віддавати перевагу системній клавіатурі';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Типово використовувати метод введення вашого пристрою для введення тексту';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Класичний';

  @override
  String get themeMoonfinSubtitle => 'Оригінальний чистий стандартний вигляд.';

  @override
  String get themeNeonPulse => 'Неоновий пульс';

  @override
  String get themeNeonPulseSubtitle =>
      'Стиль Synthwave із пурпуровим сяйвом, блакитним текстом і сильнішим хромованим контрастом';

  @override
  String get themeGlass => 'Скло';

  @override
  String get themeGlassSubtitle =>
      'Стиль рідкого скла з плинним градієнтним тлом, матовими поверхнями та синім акцентом Apple';

  @override
  String get theme8BitHero => '8-бітний герой';

  @override
  String get theme8BitHeroSubtitle =>
      'Ретростиль піксель-арту з насиченою палітрою, масивними рамками, різкими тінями та піксельним шрифтом';

  @override
  String get embyConnectSignInSubtitle =>
      'Увійдіть за допомогою облікового запису Emby Connect';

  @override
  String get emailOrUsername => 'Електронна пошта або ім\'я користувача';

  @override
  String get selectAServer => 'Виберіть сервер';

  @override
  String get tryAgain => 'Спробуйте знову';

  @override
  String get noLinkedServers =>
      'Немає серверів, пов’язаних із цим обліковим записом Emby Connect';

  @override
  String get invalidEmbyConnectCredentials =>
      'Недійсні облікові дані Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Недійсне ім’я користувача або пароль Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Сервер не підтримує обмін Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Помилка мережі під час підключення до Emby Connect або вибраного сервера';

  @override
  String get loadingLinkedServers => 'Завантаження зв\'язаних серверів...';

  @override
  String get connectingToServerEllipsis => 'Підключення до сервера...';

  @override
  String get noReachableAddress => 'Не вказано доступну адресу';

  @override
  String get invalidServerExchangeResponse =>
      'Недійсна відповідь від кінцевої точки обміну сервером';

  @override
  String unableToConnectTo(String target) {
    return 'Не вдалося підключитися до $target';
  }

  @override
  String get exitApp => 'Вийти з Moon TV?';

  @override
  String get exitAppConfirmation => 'Ви впевнені, що бажаєте вийти?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Вихід';

  @override
  String get gameMenu => 'Меню';

  @override
  String get gamePaused => 'Призупинено';

  @override
  String get gameSaveState => 'Зберегти стан';

  @override
  String get games => 'Ігри';

  @override
  String get gameLoadState => 'Завантажити стан';

  @override
  String get gameFastForward => 'Перемотування вперед';

  @override
  String get gameEmulatorSettings => 'Налаштування емулятора';

  @override
  String get gameNoCoreOptions => 'Це ядро не має налаштовуваних параметрів.';

  @override
  String get gameHoldToOpenMenu => 'Утримуйте, щоб відкрити меню';

  @override
  String get gamePlaybackUnsupported =>
      'Запуск ігор поки що не підтримується на цьому пристрої.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Не вдалося завантажити домашні рядки';

  @override
  String get noHomeRowsHint =>
      'Спробуйте оновити або зменшити кількість активних розділів домашньої сторінки.';

  @override
  String get retryHomeRows => 'Повторити домашні рядки';

  @override
  String get guide => 'Гід';

  @override
  String get recordings => 'Записи';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'розклад';

  @override
  String get noItemsFound => 'Елементів не знайдено';

  @override
  String get home => 'Головна';

  @override
  String get browseAll => 'Переглянути все';

  @override
  String get genres => 'Жанри';

  @override
  String get collectionPlaceholder => 'Тут з’являться елементи колекції';

  @override
  String get browseByLetter => 'Перегляд за літерою';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Тут з’явиться перегляд в алфавітному порядку';

  @override
  String get suggestions => 'Пропозиції';

  @override
  String get suggestionsPlaceholder => 'Тут з’являться запропоновані елементи';

  @override
  String get failedToLoadLibraries => 'Не вдалося завантажити бібліотеки';

  @override
  String get noLibrariesFound => 'Бібліотеки не знайдено';

  @override
  String get library => 'Медіатека';

  @override
  String get displaySettings => 'Налаштування дисплея';

  @override
  String get allGenres => 'Всі жанри';

  @override
  String get noGenresFound => 'Жанри не знайдено';

  @override
  String failedToLoadFolderError(String error) {
    return 'Не вдалося завантажити теку: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Ця папка порожня';

  @override
  String itemCountLabel(int count) {
    return '$count елементів';
  }

  @override
  String get failedToLoadFavorites => 'Не вдалося завантажити вибране';

  @override
  String get retry => 'Повторіть спробу';

  @override
  String get noFavoritesYet => 'Вибраних ще немає';

  @override
  String get favorites => 'Вибране';

  @override
  String totalCountItems(int count) {
    return '$count елементів';
  }

  @override
  String get continuing => 'Продовження';

  @override
  String get ended => 'Закінчився';

  @override
  String get sortAndFilter => 'Сортування та фільтр';

  @override
  String get sortBy => 'Сортувати за';

  @override
  String get display => 'Дисплей';

  @override
  String get small => 'Маленький';

  @override
  String get medium => 'Середній';

  @override
  String get large => 'великий';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — жанри';
  }

  @override
  String get views => 'Перегляди';

  @override
  String get albums => 'Альбоми';

  @override
  String get albumArtists => 'Виконавці альбому';

  @override
  String get artists => 'Виконавці';

  @override
  String get bookmarks => 'Закладки';

  @override
  String get noSavedBookmarks =>
      'Для цього заголовка ще немає збережених закладок.';

  @override
  String get openBook => 'Відкрита книга';

  @override
  String get chapter => 'Розділ';

  @override
  String get page => 'Сторінка';

  @override
  String get bookmark => 'Закладка';

  @override
  String get justNow => 'Просто зараз';

  @override
  String minutesAgo(int count) {
    return '$count хв тому';
  }

  @override
  String hoursAgo(int count) {
    return '$count год тому';
  }

  @override
  String daysAgo(int count) {
    return '$count дн тому';
  }

  @override
  String get discoverySubjects => 'Предмети відкриття';

  @override
  String get pickDiscoverySubjects =>
      'Виберіть тематичні канали для показу в Discover.';

  @override
  String get apply => 'Застосувати';

  @override
  String get openLink => 'Відкрити посилання';

  @override
  String get scanWithYourPhone => 'Скануйте за допомогою телефону';

  @override
  String get audiobookGenres => 'Жанри аудіокниг';

  @override
  String get pickAudiobookGenres =>
      'Виберіть, які жанри показувати в Discover аудіокниг.';

  @override
  String get discoverAudiobooks => 'Відкрийте для себе аудіокниги';

  @override
  String get librivoxDescription =>
      'Популярні назви публічного домену від LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count назв';
  }

  @override
  String get scrollLeft => 'Прокрутіть вліво';

  @override
  String get scrollRight => 'Прокрутіть праворуч';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Зараз не вдалося завантажити цей жанр.';

  @override
  String get continueReading => 'Продовжити читання';

  @override
  String get savedHighlights => 'Збережені основні моменти';

  @override
  String get continueListening => 'Продовжуйте слухати';

  @override
  String get listen => 'Слухай';

  @override
  String get resume => 'Продовжити';

  @override
  String get failedToLoadLibrary => 'Не вдалося завантажити бібліотеку';

  @override
  String get popularNow => 'Популярні зараз';

  @override
  String get savedForLater => 'Збережено на потім';

  @override
  String get topListens => 'Найкращі прослуховування';

  @override
  String get unreadDiscoveries => 'Непрочитані відкриття';

  @override
  String get pickUpAgain => 'Підніміть ще раз';

  @override
  String get bookHighlightsDescription =>
      'Ваші книги з найкращими моментами, вибраними або прогресом читання.';

  @override
  String get handPickedFromLibrary => 'Вибране вручну з вашої бібліотеки.';

  @override
  String get handPickedFromListeningQueue =>
      'Вибране вручну з вашої черги прослуховування.';

  @override
  String get booksWithHighlights =>
      'Книги з найкращими моментами, вибраними або прогресом читання.';

  @override
  String get jumpBackNarration =>
      'Поверніться до розповіді, не шукаючи свого місця.';

  @override
  String get unreadBooksReady =>
      'Непрочитані книги готові до наступної тихої години.';

  @override
  String get quickAccessFavorites =>
      'Швидкий доступ до книг, до яких ви постійно повертаєтеся.';

  @override
  String get searchAudiobooks => 'Пошук аудіокниг';

  @override
  String get searchYourLibrary => 'Пошук у вашій бібліотеці';

  @override
  String get pickUpStory => 'Продовжуйте історію з того місця, де зупинилися';

  @override
  String get savedPlacesChapters =>
      'Ваші збережені місця та незакінчені розділи';

  @override
  String authorsCount(int count) {
    return '$count авторів';
  }

  @override
  String genresCount(int count) {
    return '$count жанрів';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% завершено';
  }

  @override
  String get readyWhenYouAre => 'Готові, коли будете';

  @override
  String get details => 'Подробиці';

  @override
  String get listeningRoom => 'Кімната для прослуховування';

  @override
  String get bookmarksAndProgress => 'Закладки та прогрес';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count назв, упорядкованих для перегляду з фокусом на читанні.';
  }

  @override
  String get titles => 'Назви';

  @override
  String get allTitles => 'Усі назви';

  @override
  String get authors => 'Автори';

  @override
  String get browseByAuthor => 'Пошук за автором';

  @override
  String get browseByGenre => 'Перегляд за жанром';

  @override
  String get discover => 'Відкрийте для себе';

  @override
  String get trendingTitlesOpenLibrary =>
      'Популярні назви за темами з Open Library.';

  @override
  String get noBookmarkedItems => 'Ще немає закладок';

  @override
  String get nothingMatchesSection =>
      'Ще нічого не відповідає цьому розділу. Спробуйте іншу вкладку або поверніться після завершення синхронізації бібліотеки.';

  @override
  String noLabelFound(String label) {
    return '$label не знайдено';
  }

  @override
  String get folder => 'Папка';

  @override
  String get filters => 'Фільтри';

  @override
  String get readingStatus => 'Статус читання';

  @override
  String get playedStatus => 'Статус зіграно';

  @override
  String get readStatus => 'Прочитайте';

  @override
  String get watched => 'Переглянуто';

  @override
  String get unwatched => 'Не переглянуто';

  @override
  String get seriesStatus => 'Статус серії';

  @override
  String get allLibraries => 'Усі бібліотеки';

  @override
  String get books => 'Книги';

  @override
  String get latestBooks => 'Найновіші книги';

  @override
  String get latestAudiobooks => 'Найновіші аудіокниги';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count книги',
      many: '$count книг',
      few: '$count книги',
      one: '$count книга',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Книга';

  @override
  String get bookFormatAudiobook => 'Аудіокнига';

  @override
  String bookPercentRead(int percent) {
    return '$percent% прочитано';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Залишилось $time';
  }

  @override
  String get bookHeroRead => 'Читати';

  @override
  String get bookHeroListen => 'Слухати';

  @override
  String get author => 'Автор';

  @override
  String get unknownAuthor => 'Невідомий автор';

  @override
  String get uncategorized => 'Без категорії';

  @override
  String get overview => 'Огляд';

  @override
  String get noLibrivoxDescription => 'LibriVox ще не надав опису цієї назви.';

  @override
  String get readers => 'Читачі';

  @override
  String get openLinks => 'Відкрийте посилання';

  @override
  String get librivoxPage => 'Сторінка LibriVox';

  @override
  String get internetArchive => 'Інтернет-архів';

  @override
  String get rssFeed => 'RSS-канал';

  @override
  String get downloadZip => 'Завантажити Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count розділів';
  }

  @override
  String get noOpenLibraryOverview =>
      'У Open Library ще немає огляду для цієї назви.';

  @override
  String get subjects => 'Предмети';

  @override
  String get all => 'всі';

  @override
  String booksCount(int count) {
    return '$count книг';
  }

  @override
  String get couldNotLoadSubject => 'Зараз не вдалося завантажити цю тему.';

  @override
  String get audiobookDetails => 'Деталі аудіокниги';

  @override
  String authorsCountTitle(int count) {
    return '$count авторів';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аудіокниги',
      many: '$count аудіокниг',
      few: '$count аудіокниги',
      one: '$count аудіокнига',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Список треків';

  @override
  String get itemListPlaceholder => 'Тут з’явиться список елементів';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Видалити';

  @override
  String get save => 'Зберегти';

  @override
  String get moreLikeThis => 'Більше подібного';

  @override
  String get castAndCrew => 'Актори та знімальна група';

  @override
  String get collection => 'Колекція';

  @override
  String get episodes => 'Епізоди';

  @override
  String get seasons => 'Сезони';

  @override
  String get chapters => 'Розділи';

  @override
  String get features => 'особливості';

  @override
  String get movies => 'фільми';

  @override
  String get musicVideos => 'Музичні відео';

  @override
  String get series => 'Серіали';

  @override
  String get other => 'інше';

  @override
  String get discography => 'Дискографія';

  @override
  String get similarArtists => 'Схожі виконавці';

  @override
  String get tableOfContents => 'Зміст';

  @override
  String get tracklist => 'Список треків';

  @override
  String discNumber(int number) {
    return 'Диск $number';
  }

  @override
  String get biography => 'біографія';

  @override
  String get authorDetails => 'Відомості про автора';

  @override
  String get noOverviewAvailable => 'Для цієї назви ще немає огляду.';

  @override
  String get noBiographyAvailable => 'Немає доступної біографії цього автора.';

  @override
  String get noBooksFound => 'Книг цього автора не знайдено.';

  @override
  String get unableToLoadAuthorDetails =>
      'Зараз неможливо завантажити відомості про автора.';

  @override
  String firstPublished(int year) {
    return 'Перше видання: $year';
  }

  @override
  String published(int year) {
    return 'Видано $year';
  }

  @override
  String get publicationDateUnknown => 'Дата публікації невідома';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сезону',
      many: '$count сезонів',
      few: '$count сезони',
      one: '$count сезон',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Закінчиться о $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Елементи';

  @override
  String get extras => 'Додаткові матеріали';

  @override
  String get behindTheScenes => 'За лаштунками';

  @override
  String get deletedScenes => 'Вилучені сцени';

  @override
  String get featurettes => 'Мініфільми';

  @override
  String get interviews => 'Інтерв\'ю';

  @override
  String get scenes => 'Сцени';

  @override
  String get shorts => 'Короткометражки';

  @override
  String timeRemaining(String time) {
    return 'Залишилось $time';
  }

  @override
  String endsIn(String time) {
    return 'Завершиться через $time';
  }

  @override
  String get view => 'Переглянути';

  @override
  String get resumeReading => 'Відновити читання';

  @override
  String get read => 'Прочитайте';

  @override
  String resumeFrom(String position) {
    return 'Продовжити з $position';
  }

  @override
  String get startOver => 'Почніть спочатку';

  @override
  String get restart => 'Перезапустіть';

  @override
  String get readOffline => 'Читайте офлайн';

  @override
  String get playOffline => 'Грати офлайн';

  @override
  String get audio => 'Аудіо';

  @override
  String get subtitles => 'Субтитри';

  @override
  String get version => 'Версія';

  @override
  String get cast => 'Транслювати';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Трейлер';

  @override
  String get finished => 'Готово';

  @override
  String get unread => 'Непрочитаний';

  @override
  String get favorited => 'Вибране';

  @override
  String get favorite => 'улюблений';

  @override
  String get playlist => 'Список відтворення';

  @override
  String get downloaded => 'Завантажено';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Завантажити все';

  @override
  String get download => 'Завантажити';

  @override
  String get deleteDownloaded => 'Видалити завантажене';

  @override
  String get goToSeries => 'Перейдіть до серії';

  @override
  String get editMetadata => 'Редагувати метадані';

  @override
  String get less => 'менше';

  @override
  String get more => 'більше';

  @override
  String get deleteItem => 'Видалити елемент';

  @override
  String get deletePlaylist => 'Видалити список відтворення';

  @override
  String get deletePlaylistMessage =>
      'Видалити цей список відтворення з сервера?';

  @override
  String get deleteItemMessage => 'Видалити цей елемент із сервера?';

  @override
  String get failedToDeletePlaylist => 'Не вдалося видалити список відтворення';

  @override
  String get failedToDeleteItem => 'Не вдалося видалити елемент';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Перейменувати список відтворення';

  @override
  String get playlistName => 'Назва списку відтворення';

  @override
  String get deleteDownloadedAlbum => 'Видалити завантажений альбом';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Видалити завантажені треки для «$title»?';
  }

  @override
  String get downloadedTracksDeleted => 'Завантажені треки видалено';

  @override
  String get downloadedTracksDeleteFailed =>
      'Деякі завантажені композиції не вдалося видалити';

  @override
  String get noTracksLoaded => 'Треків не завантажено';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel не завантажено';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Завантаження $title ($count елементів)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Ви впевнені, що хочете видалити «$name» із сервера? Цю дію неможливо скасувати.';
  }

  @override
  String get itemDeleted => 'Пункт видалено';

  @override
  String get noPlayableTrailerFound =>
      'Не знайдено трейлера, який можна відтворити.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Непідтримуваний формат книги: .$extension';
  }

  @override
  String get audioTrack => 'Аудіодоріжка';

  @override
  String get subtitleTrack => 'Доріжка субтитрів';

  @override
  String get none => 'Немає';

  @override
  String get downloadSubtitlesLabel => 'Завантажити субтитри...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Шукайте за допомогою плагіна OpenSubtitles';

  @override
  String get downloadSubtitles => 'Завантажити субтитри';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Вибрані субтитри недійсні.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Субтитри завантажено та вибрано: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Субтитри завантажено. Може знадобитися деякий час, поки Jellyfin оновить елемент.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Віддалених субтитрів для мови $language не знайдено.';
  }

  @override
  String get selectVersion => 'Виберіть Версія';

  @override
  String versionNumber(int number) {
    return 'Версія $number';
  }

  @override
  String get downloadAllQuality => 'Завантажити все — якість';

  @override
  String get downloadQuality => 'Якість завантаження';

  @override
  String get originalFileNoReencoding => 'Оригінальний файл, без перекодування';

  @override
  String get originalFilesNoReencoding =>
      'Оригінальні файли, без перекодування';

  @override
  String get noEpisodesLoaded => 'Немає завантажених епізодів';

  @override
  String downloadingItem(String name, String quality) {
    return 'Завантаження $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Видалити завантажені файли';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Видалити локальні файли для $typeLabel?\n\nЦе звільнить місце у сховищі. Ви зможете завантажити їх знову пізніше.';
  }

  @override
  String get downloadedFilesDeleted => 'Завантажені файли видалено';

  @override
  String get failedToDeleteFiles => 'Не вдалося видалити файли';

  @override
  String get deleteFiles => 'Видалити файли';

  @override
  String get director => 'ДИРЕКТОР';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'РЕЖИСЕРИ';

  @override
  String get writer => 'СЦЕНАРИСТ';

  @override
  String get writers => 'СЦЕНАРИСТИ';

  @override
  String get studio => 'СТУДІЯ';

  @override
  String studioMoreCount(int count) {
    return '+ще $count';
  }

  @override
  String totalEpisodes(int count) {
    return '$count епізодів';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Епізод $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Розділ $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count треку',
      many: '$count треків',
      few: '$count треки',
      one: '$count трек',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count розділу',
      many: '$count розділів',
      few: '$count розділи',
      one: '$count розділ',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Народження: $date';
  }

  @override
  String died(String date) {
    return 'Смерть: $date';
  }

  @override
  String age(int age) {
    return 'Вік: $age';
  }

  @override
  String get showLess => 'Показати менше';

  @override
  String get readMore => 'Детальніше';

  @override
  String get shuffle => 'Перемішати';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Перемішати всю музику';

  @override
  String get carSignInPrompt => 'Увійдіть у Moon TV на телефоні';

  @override
  String get carServerUnreachable => 'Не вдається зв\'язатися з вашим сервером';

  @override
  String downloadsCount(int count) {
    return '$count завантажень';
  }

  @override
  String get perfectMatch => 'Ідеальний матч';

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
    return '$count кан.';
  }

  @override
  String get mono => 'Моно';

  @override
  String get stereo => 'Стерео';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Для дії «$action» з віддаленими субтитрами цьому користувачеві потрібен дозвіл Jellyfin на керування субтитрами.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Не вдалося виконати дію «$action» із субтитрами: це відео не знайдено.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Не вдалося виконати дію «$action» з віддаленими субтитрами: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Не вдалося виконати дію «$action» із субтитрами. Спробуйте ще раз трохи згодом.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Не вдалося виконати дію «$action» з віддаленими субтитрами.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'усі завантажені епізоди для «$name»';
  }

  @override
  String get deleteSeasonFiles => 'усі завантажені серії цього сезону';

  @override
  String get stillWatching => 'Все ще дивитесь?';

  @override
  String get unableToLoadTrailerStream =>
      'Не вдалося завантажити потік трейлера.';

  @override
  String get trailerTimedOut =>
      'Під час завантаження трейлера минув час очікування.';

  @override
  String get playbackFailedForTrailer => 'Не вдалося відтворити цей трейлер.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Трансляція недоступна під час відтворення в автономному режимі.';

  @override
  String castActionFailed(String label, String error) {
    return 'Не вдалося виконати дію $label: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Не вдалося встановити гучність трансляції: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Керування $label';
  }

  @override
  String get deviceVolume => 'Гучність пристрою';

  @override
  String get unavailable => 'Недоступний';

  @override
  String get syncPosition => 'Позиція синхронізації';

  @override
  String stopCast(String label) {
    return 'Зупинити $label';
  }

  @override
  String get queueIsEmpty => 'Черга порожня';

  @override
  String trackNumber(int number) {
    return 'Трек $number';
  }

  @override
  String get remotePlayback => 'Віддалене відтворення';

  @override
  String get castingToGoogleCast => 'Трансляція в Google Cast';

  @override
  String get castingViaAirPlay => 'Трансляція через AirPlay';

  @override
  String get castingViaDlna => 'Трансляція через DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds секунд';
  }

  @override
  String get longPressToUnlock => 'Натисніть і утримуйте, щоб розблокувати';

  @override
  String get off => 'Вимкнено';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Авто';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Мбіт/с';
  }

  @override
  String get bitrateOverride => 'Перевизначення бітрейту';

  @override
  String get audioDelay => 'Затримка звуку';

  @override
  String delayMinusMs(int value) {
    return '-$value мс';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value мс';
  }

  @override
  String get subtitleDelay => 'Затримка субтитрів';

  @override
  String get reset => 'Скинути';

  @override
  String get playbackInformation => 'Інформація про відтворення';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Відтворення';

  @override
  String get playMethod => 'Метод гри';

  @override
  String get directPlay => 'Пряма гра';

  @override
  String get transcoding => 'Перекодування';

  @override
  String get transcodeReasons => 'Причини перекодування';

  @override
  String get player => 'Програвач';

  @override
  String get container => 'Контейнер';

  @override
  String get bitrate => 'Бітрейт';

  @override
  String get video => 'відео';

  @override
  String get resolution => 'роздільна здатність';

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
  String get videoBitrate => 'Бітрейт відео';

  @override
  String get track => 'Доріжка';

  @override
  String get channels => 'Канали';

  @override
  String get audioBitrate => 'Бітрейт аудіо';

  @override
  String get sampleRate => 'Частота вибірки';

  @override
  String get format => 'Формат';

  @override
  String get type => 'Тип';

  @override
  String get external => 'зовнішній';

  @override
  String get embedded => 'Вбудований';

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
    return 'Помилка сеансу $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Не вдалося завантажити відомості про книгу: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Відтворення EPUB у додатку ще не доступне на цій платформі.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Цей формат (.$extension) поки що не можна відобразити у програмі.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Вбудоване відтворення документів недоступне на цій платформі.';

  @override
  String get couldNotOpenExternalViewer =>
      'Не вдалося відкрити зовнішній засіб перегляду.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Не вдалося відкрити вбудовану читалку: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Закладку вже збережено на $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Закладку додано: $label';
  }

  @override
  String get noBookmarksYet =>
      'Закладок ще немає.\nТоркніться значка закладки під час читання, щоб зберегти свою позицію.';

  @override
  String get noTableOfContentsAvailable => 'Немає змісту';

  @override
  String pageLabel(int number) {
    return 'Сторінка $number';
  }

  @override
  String get position => 'Позиція';

  @override
  String get bookReader => 'Читачка книг';

  @override
  String formatExtension(String extension) {
    return 'Формат: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% прочитано';
  }

  @override
  String get updating => 'Оновлення...';

  @override
  String get markUnread => 'Позначити як непрочитане';

  @override
  String get markAsRead => 'Позначити як прочитане';

  @override
  String get reloadReader => 'Перезавантажити Reader';

  @override
  String get noPagesFound => 'Сторінок не знайдено.';

  @override
  String get failedToDecodePageImage =>
      'Не вдалося декодувати зображення сторінки.';

  @override
  String resetZoom(String zoom) {
    return 'Скинути масштаб (${zoom}x)';
  }

  @override
  String get singlePage => 'Одна сторінка';

  @override
  String get twoPageSpread => 'Двосторінковий розворот';

  @override
  String get addBookmark => 'Додати закладку';

  @override
  String get bookmarksEllipsis => 'Закладки...';

  @override
  String get markedAsRead => 'Позначено як прочитане';

  @override
  String get markedAsUnread => 'Позначено як непрочитане';

  @override
  String failedToUpdateReadState(String error) {
    return 'Не вдалося оновити стан прочитання: $error';
  }

  @override
  String get themeSystem => 'Тема: Система';

  @override
  String get themeLight => 'Тема: Світло';

  @override
  String get themeDark => 'Тема: Темний';

  @override
  String get themeSepia => 'Тема: сепія';

  @override
  String get invertColorsFixedLayout =>
      'Інвертувати кольори (фіксований макет)';

  @override
  String get invertColorsPdf => 'Інвертувати кольори (PDF)';

  @override
  String get preparingInAppReader =>
      'Підготовка програми для читання в програмі...';

  @override
  String get pdfDataNotAvailable => 'PDF-дані недоступні.';

  @override
  String get readerFallbackModeActive => 'Резервний режим Reader активний';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Ця платформа не підтримує вбудований рушій документів для файлів $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Використовуйте Reload Reader після переходу на підтримувану цільову платформу (Android, iOS, macOS).';

  @override
  String get openExternally => 'Відкрити ззовні';

  @override
  String get noEpubChaptersFound => 'Розділи EPUB не знайдено.';

  @override
  String get readerNotReady => 'Читач не готовий.';

  @override
  String get seriesRecordings => 'Записи серіалів';

  @override
  String get now => 'Зараз';

  @override
  String get sports => 'спорт';

  @override
  String get news => 'Новини';

  @override
  String get kids => 'діти';

  @override
  String get premiere => 'Прем\'єра';

  @override
  String get guideTimeline => 'Хронологія керівництва';

  @override
  String failedToLoadGuide(String error) {
    return 'Не вдалося завантажити телепрограму: $error';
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
  String get noChannelsFound => 'Канали не знайдено';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'НАЖИВО';

  @override
  String guideNextProgram(String time, String title) {
    return 'Далі: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'Залишилось $minutes хв';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'Залишилось $hours год';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'Залишилось $hours год $minutes хв';
  }

  @override
  String get movie => 'фільм';

  @override
  String get removedFromFavoriteChannels => 'Видалено з улюблених каналів';

  @override
  String get addedToFavoriteChannels => 'Додано до улюблених каналів';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Не вдалося оновити улюблений канал';

  @override
  String get unfavoriteChannel => 'Невибраний канал';

  @override
  String get favoriteChannel => 'Улюблений канал';

  @override
  String get record => 'Записати';

  @override
  String get cancelRecordingAction => 'Скасувати запис';

  @override
  String get programSetToRecord => 'Програму поставлено на запис';

  @override
  String get recordingCancelled => 'Запис скасовано';

  @override
  String get unableToCreateRecording => 'Не вдалося створити запис';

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
  String get watch => 'Дивитися';

  @override
  String get close => 'Закрити';

  @override
  String failedToPlayChannel(String name) {
    return 'Не вдалося відтворити $name';
  }

  @override
  String get failedToLoadRecordings => 'Не вдалося завантажити записи';

  @override
  String get scheduledInNext24Hours =>
      'Заплановано протягом наступних 24 годин';

  @override
  String get recentRecordings => 'Останні записи';

  @override
  String get tvSeries => 'серіал';

  @override
  String get failedToLoadSchedule => 'Не вдалося завантажити розклад';

  @override
  String get noScheduledRecordings => 'Немає запланованих записів';

  @override
  String get cancelRecording => 'Скасувати запис?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Скасувати запланований запис «$name»?';
  }

  @override
  String get no => 'Ні';

  @override
  String get yesCancel => 'Так, скасувати';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Не вдалося скасувати запис';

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
      'Не вдалося завантажити записи серії';

  @override
  String get noSeriesRecordings => 'Записів серіалів немає';

  @override
  String get cancelSeriesRecording => 'Скасувати запис серії';

  @override
  String get cancelSeriesRecordingQuestion => 'Скасувати запис серії?';

  @override
  String stopRecordingName(String name) {
    return 'Зупинити запис «$name»?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Не вдалося скасувати запис серії';

  @override
  String get searchThisLibrary => 'Пошук у цій бібліотеці...';

  @override
  String get searchEllipsis => 'пошук...';

  @override
  String noResultsForQuery(String query) {
    return 'Немає результатів за запитом «$query»';
  }

  @override
  String searchFailedError(String error) {
    return 'Помилка пошуку: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Тип облікового запису «Відкрийте для себе»';

  @override
  String get jellyfinAccount => 'Обліковий запис сервера';

  @override
  String get localAccount => 'Місцевий';

  @override
  String get savedMedia => 'Збережені медіа';

  @override
  String get tvShows => 'Телешоу';

  @override
  String get music => 'музика';

  @override
  String get musicAlbums => 'Музичні альбоми';

  @override
  String get noMediaInFilter => 'У цьому фільтрі немає медіа';

  @override
  String get noDownloadedMediaYet => 'Ще немає завантажених медіафайлів';

  @override
  String get browseLibrary => 'Огляд бібліотеки';

  @override
  String get deleteDownload => 'Видалити завантаження';

  @override
  String removeItemAndFiles(String name) {
    return 'Видалити «$name» та його файли?';
  }

  @override
  String tracksCount(int count) {
    return '$count треків';
  }

  @override
  String get album => 'Альбом';

  @override
  String get playAlbum => 'Відтворити альбом';

  @override
  String failedToLoadAlbum(String error) {
    return 'Не вдалося завантажити альбом: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Для $name не знайдено завантажених треків.';
  }

  @override
  String get season => 'Сезон';

  @override
  String get errorLoadingEpisodes => 'Помилка завантаження серій';

  @override
  String get noDownloadedEpisodes => 'Немає завантажених серій';

  @override
  String get deleteEpisode => 'Видалити епізод';

  @override
  String removeName(String name) {
    return 'Видалити «$name»?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes хв';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'С$season Е$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'Епізод $number';
  }

  @override
  String get seriesNotFound => 'Серія не знайдена';

  @override
  String get errorLoadingSeries => 'Помилка завантаження серії';

  @override
  String get downloadedEpisodes => 'Завантажені епізоди';

  @override
  String seasonNumber(int number) {
    return 'Сезон $number';
  }

  @override
  String seasonChip(int number) {
    return 'С$number';
  }

  @override
  String get specials => 'Спец';

  @override
  String get deleteSeason => 'Видалити сезон';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Видалити всі завантажені епізоди в $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епізоду',
      many: '$count епізодів',
      few: '$count епізоди',
      one: '$count епізод',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Управління зберіганням';

  @override
  String get storageBreakdown => 'Поломка зберігання';

  @override
  String get downloadedItems => 'Завантажені елементи';

  @override
  String get deleteAllDownloads => 'Видалити всі завантаження';

  @override
  String get deleteAllDownloadsWarning =>
      'Це призведе до видалення всіх завантажених мультимедійних файлів, і цю дію неможливо скасувати.';

  @override
  String get deleteAll => 'Видалити все';

  @override
  String get deleteSelected => 'Видалити вибране';

  @override
  String deleteSelectedCount(int count) {
    return 'Видалити $count завантажених елементів?';
  }

  @override
  String get musicAndAudiobooks => 'Музика та аудіокниги';

  @override
  String get images => 'Зображення';

  @override
  String get database => 'База даних';

  @override
  String ofStorageLimit(String limit) {
    return 'з ліміту $limit';
  }

  @override
  String get settings => 'Налаштування';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Автентифікація';

  @override
  String get autoLoginServerManagement =>
      'Автоматичний вхід, керування сервером';

  @override
  String get pinCode => 'ПІН-код';

  @override
  String get setUpPinCodeProtection => 'Налаштувати захист PIN-кодом';

  @override
  String get parentalControls => 'Батьківський контроль';

  @override
  String get contentRatingRestrictions => 'Обмеження рейтингу вмісту';

  @override
  String get bitRateResolutionBehavior =>
      'Бітрейт, роздільна здатність, поведінка';

  @override
  String get languageSizeAppearance => 'Мова, розмір, зовнішній вигляд';

  @override
  String get qualityStorage => 'Якість, зберігання';

  @override
  String get serverSyncAndPluginStatus =>
      'Синхронізація сервера та статус плагіна';

  @override
  String get mediaRequestIntegration => 'Інтеграція медіа-запитів';

  @override
  String get switchServer => 'Змінити сервер';

  @override
  String get signOut => 'Вийти';

  @override
  String get versionLicenses => 'Версія, ліцензії';

  @override
  String get account => 'Обліковий запис';

  @override
  String get signInAndSecurity => 'Вхід і безпека';

  @override
  String get administration => 'Адміністрація';

  @override
  String get serverSettingsUsersLibraries =>
      'Налаштування сервера, користувачі, бібліотеки';

  @override
  String get customization => 'Налаштування';

  @override
  String get themeAndLayout => 'Тема і макет';

  @override
  String get videoAndSubtitles => 'Відео та субтитри';

  @override
  String get integrations => 'Інтеграції';

  @override
  String get pluginAndRequests => 'Плагін і запити';

  @override
  String get customizeAccountPlaybackInterface =>
      'Налаштуйте поведінку облікового запису, відтворення та інтерфейсу';

  @override
  String optionsCount(int count) {
    return '$count параметрів';
  }

  @override
  String get themeAndAppearance => 'Тема та зовнішній вигляд';

  @override
  String get focusBorderColor => 'Колір межі фокуса';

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
  String get watchedIndicators => 'Переглянуті індикатори';

  @override
  String get always => 'Завжди';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Приховати непереглянуті';

  @override
  String get episodesOnly => 'Тільки епізоди';

  @override
  String get never => 'Ніколи';

  @override
  String get focusExpansionAnimation => 'Анімація розширення фокусу';

  @override
  String get desktopUiScale => 'Шкала робочого інтерфейсу';

  @override
  String get scaleFocusedCards =>
      'Масштабування сфокусованих або наведених карток і плиток';

  @override
  String get backgroundBackdrops => 'Фонові фони';

  @override
  String get showBackdropImages => 'Показувати зображення фону за вмістом';

  @override
  String get seriesThumbnails => 'Мініатюри серії';

  @override
  String get seriesThumbnailsDescription =>
      'Лише епізоди: використовуйте зображення серії, яке відповідає кожному типу зображення рядка';

  @override
  String get homeRowInfoOverlay => 'Накладення інформації про домашній рядок';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Показувати заголовок і метадані під час перегляду домашніх рядків';

  @override
  String get clockDisplay => 'Дисплей годинника';

  @override
  String get inMenus => 'У меню';

  @override
  String get inVideo => 'У відео';

  @override
  String get seasonalEffects => 'Сезонні ефекти';

  @override
  String get seasonalEffectsDescription =>
      'Візуальні ефекти та сезонні прикраси';

  @override
  String get snow => 'сніг';

  @override
  String get fireworks => 'Феєрверк';

  @override
  String get confetti => 'Конфетті';

  @override
  String get fallingLeaves => 'Падаюче листя';

  @override
  String get themeMusic => 'Тематична музика';

  @override
  String get playThemeMusicOnDetailPages =>
      'Увімкніть тематичну музику на сторінках інформації';

  @override
  String get themeMusicVolume => 'Гучність тематичної музики';

  @override
  String get themeMusicSettingsSubtitle =>
      'Сторінки деталей, рядки на головній та гучність';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Тематична музика на Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Грайте під час перегляду головного екрана';

  @override
  String get loopThemeMusic => 'Зациклити музичну тему';

  @override
  String get loopThemeMusicSubtitle =>
      'Повторювати трек, а не відтворювати його лише раз';

  @override
  String get detailsBackgroundBlur => 'Розмиття фону деталей';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '$value пкс';
  }

  @override
  String get browsingBackgroundBlur => 'Перегляд розмиття фону';

  @override
  String get maxStreamingBitrate => 'Макс. потоковий бітрейт';

  @override
  String get maxResolution => 'Максимальна роздільна здатність';

  @override
  String get playerZoomMode => 'Режим масштабування гравця';

  @override
  String get settingsScrollWheelAction => 'Коліщатко миші';

  @override
  String get settingsScrollWheelActionDescription =>
      'Виберіть, що робитиме прокручування коліщатком миші над відео під час відтворення.';

  @override
  String get scrollWheelActionOff => 'Вимкнено';

  @override
  String get scrollWheelActionSeek => 'Перемотування (вперед / назад)';

  @override
  String get scrollWheelActionVolume => 'Гучність';

  @override
  String get playerTooltipVolume => 'Гучність';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Автоматичне обрізання';

  @override
  String get stretch => 'Розтягнути';

  @override
  String get refreshRateSwitching => 'Перемикання частоти оновлення';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Шкала на ТБ';

  @override
  String get scaleOnDevice => 'Масштаб на пристрої';

  @override
  String get trickPlay => 'Трик Гра';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Показувати мініатюри попереднього перегляду під час пошуку';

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
  String get showDescriptionOnPause => 'Показати опис на паузі';

  @override
  String get dimVideoShowOverview =>
      'Зменшити відео та показати оглядовий текст під час паузи';

  @override
  String get osdLockButton => 'Кнопка блокування OSD';

  @override
  String get osdLockButtonDescription =>
      'Показати кнопку блокування, яка блокує сенсорне введення, поки не буде натиснуто довго';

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
  String get audioBehavior => 'Аудіо поведінка';

  @override
  String get directStream => 'Прямий потік';

  @override
  String get downmixToStereo => 'Зведення до стерео';

  @override
  String get defaultAudioLanguage => 'Мова аудіо за замовчуванням';

  @override
  String get fallbackAudioLanguage => 'Резервна мова аудіо';

  @override
  String get preferDefaultAudioTrack =>
      'Віддавати перевагу типовій аудіодоріжці';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Віддавати перевагу оригінальній аудіодоріжці замість локалізованого дубляжу.';

  @override
  String get preferAudioDescription => 'Віддавати перевагу доріжкам аудіоопису';

  @override
  String get preferAudioDescriptionDescription =>
      'Віддавати перевагу доріжкам аудіоопису замість звичайних доріжок.';

  @override
  String get transcodingAudio => 'Транскодування (аудіо)';

  @override
  String get directStreamRemux => 'Прямий потік (ремуксування)';

  @override
  String get transcodingBitrateOrResolution =>
      'Транскодування (бітрейт або роздільна здатність)';

  @override
  String get transcodingVideoAndAudio => 'Транскодування (відео та аудіо)';

  @override
  String get transcodingVideo => 'Транскодування (відео)';

  @override
  String get autoServerDefault => 'Автоматично (за умовчанням для сервера)';

  @override
  String get english => 'англійська';

  @override
  String get spanish => 'Іспанська';

  @override
  String get french => 'французька';

  @override
  String get german => 'Німецький';

  @override
  String get italian => 'італійська';

  @override
  String get portuguese => 'португальська';

  @override
  String get japanese => 'Японський';

  @override
  String get korean => 'корейська';

  @override
  String get chinese => 'китайський';

  @override
  String get russian => 'російська';

  @override
  String get arabic => 'арабська';

  @override
  String get hindi => 'Хінді';

  @override
  String get dutch => 'голландська';

  @override
  String get swedish => 'шведська';

  @override
  String get norwegian => 'норвезька';

  @override
  String get danish => 'датська';

  @override
  String get finnish => 'фінська';

  @override
  String get polish => 'польський';

  @override
  String get ac3Passthrough => 'Прохід AC3';

  @override
  String get dtsPassthrough => 'Передача DTS';

  @override
  String get trueHdSupport => 'Підтримка TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS audio тільки до AVR; вимагає підтримки приймача та вихідної доріжки DTS';

  @override
  String get settingsAudioFallbackCodec => 'Резервний аудіокодек';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Виберіть цільовий формат для транскодування багатоканального звуку, коли вихідний потік не можна відтворити напряму або передати без обробки.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Автовизначення\n(рекомендовано)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(типово)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(лише стерео)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(ефективний)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(без втрат)';

  @override
  String get settingsMaxAudioChannels => 'Максимум аудіоканалів';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Налаштуйте максимальну кількість каналів вашої аудіосистеми. Звук із більшою кількістю каналів буде змікшовано або перетворено під цю межу.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Автовизначення\n(типово для обладнання)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 моно';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 стерео';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 об\'ємний';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 квадрофонія';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 об\'ємний';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 об\'ємний';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 об\'ємний';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 об\'ємний';

  @override
  String get settingsAudioPassthroughAdvanced => 'Пряма передача (додатково)';

  @override
  String get settingsAudioCodecPassthrough => 'Пряма передача кодеків';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Вмикайте лише формати, які підтримує ваш AVR або HDMI-приймач.';

  @override
  String get settingsAudioEac3Passthrough => 'Пряма передача EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'Пряма передача DTS Core';

  @override
  String get settingsAudioDtsHdPassthrough => 'Пряма передача DTS-HD MA';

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
  String get settingsAudioTrueHdPassthrough => 'Пряма передача TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'Виявлені аудіоможливості';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Знімок можливостей середовища ще недоступний.';

  @override
  String get settingsAudioRouteLabel => 'Маршрут';

  @override
  String get settingsAudioDecodeLabel => 'Декодування';

  @override
  String get settingsAudioPassthroughLabel => 'Пряма передача';

  @override
  String get settingsAudioHdRoute => 'Маршрут HD-аудіо';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Динамік';

  @override
  String get settingsAudioRouteHeadphones => 'Навушники';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count кан. PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Діагностика';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Рівень відео';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Діапазон відео';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Кодек субтитрів';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Дозволені аудіокодеки';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'Аудіокодеки HLS MPEG-TS';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'Аудіокодеки HLS fMP4';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'пряма передача audio-spdif';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute =>
      'Активний аудіомаршрут';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Підтримка HD-аудіо маршрутом';

  @override
  String get nightMode => 'Нічний режим';

  @override
  String get compressDynamicRange => 'Стиснути динамічний діапазон';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'Розширений mpv';

  @override
  String get enableCustomMpvConf => 'Увімкнути Custom mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Застосуйте вказаний користувачем mpv.conf перед початком відтворення';

  @override
  String get unsafeAdvancedMpvOptions => 'Небезпечні додаткові параметри mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'Дозволити ширший набір параметрів mpv. Може порушити поведінку відтворення.';

  @override
  String get hardwareDecoding => 'Апаратне декодування';

  @override
  String get hardwareDecodingSubtitle =>
      'Може покращити продуктивність, але може викликати проблеми з відтворенням на деяких пристроях.';

  @override
  String get nextUpAndQueuing => 'Далі та в черзі';

  @override
  String get nextUpDisplay => 'Наступний дисплей';

  @override
  String get extended => 'Розширений';

  @override
  String get minimal => 'Мінімальний';

  @override
  String get nextUpTimeout => 'Час очікування наступного';

  @override
  String secondsValue(int value) {
    return '$value с';
  }

  @override
  String get mediaQueuing => 'Черга носіїв';

  @override
  String get autoQueueNextEpisodes =>
      'Автоматичне чергування наступних епізодів';

  @override
  String get stillWatchingPrompt => 'Все ще дивлюся підказку';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Після $episodes епізодів / $hours год';
  }

  @override
  String get resumeAndSkip => 'Відновити та пропустити';

  @override
  String get resumeRewind => 'Відновити перемотування';

  @override
  String get unpauseRewind => 'Відновити перемотування назад';

  @override
  String get fiveSeconds => '5 секунд';

  @override
  String get tenSeconds => '10 секунд';

  @override
  String get fifteenSeconds => '15 секунд';

  @override
  String get thirtySeconds => '30 секунд';

  @override
  String get skipBackLength => 'Пропустити довжину назад';

  @override
  String get skipForwardLength => 'Пропустити довжину вперед';

  @override
  String get customMpvConfPath => 'Користувацький шлях mpv.conf';

  @override
  String get notSetMpvConf =>
      'Не встановлено. Moon TV спробує стандартний mpv.conf у папках app/data.';

  @override
  String get selectMpvConf => 'Виберіть mpv.conf';

  @override
  String get pathToMpvConf => '/шлях/до/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Параметри стилю (розмір, колір, зсув) застосовуються до текстових субтитрів (SRT, VTT, TTML). Субтитри ASS/SSA використовують власний вбудований стиль, якщо не вимкнено «ASS/SSA Direct Play». Растрові субтитри (PGS, DVB, VobSub) не можна змінювати.';

  @override
  String get defaultSubtitleLanguage => 'Мова субтитрів за замовчуванням';

  @override
  String get defaultToNoSubtitles => 'За замовчуванням субтитрів немає';

  @override
  String get turnOffSubtitlesByDefault => 'Вимкніть субтитри за замовчуванням';

  @override
  String get subtitleSize => 'Розмір субтитрів';

  @override
  String get textFillColor => 'Колір заливки тексту';

  @override
  String get backgroundColor => 'Колір фону';

  @override
  String get textStrokeColor => 'Колір обведення тексту';

  @override
  String get subtitleCustomization => 'Налаштування субтитрів';

  @override
  String get subtitleCustomizationDescription => 'Налаштувати вигляд субтитрів';

  @override
  String get subtitleMode => 'Режим субтитрів';

  @override
  String get subtitleModeFlagged => 'Позначені';

  @override
  String get subtitleModeAlways => 'Завжди';

  @override
  String get subtitleModeForeign => 'Іншомовні';

  @override
  String get subtitleModeForced => 'Примусові';

  @override
  String get subtitleModeFlaggedDescription =>
      'Відтворює доріжки, позначені в метаданих медіафайлу як «default» або «forced».';

  @override
  String get subtitleModeAlwaysDescription =>
      'Автоматично завантажує й показує субтитри щоразу під час запуску відео.';

  @override
  String get subtitleModeForeignDescription =>
      'Автоматично вмикає субтитри, якщо типова аудіодоріжка іншою мовою.';

  @override
  String get subtitleModeForcedDescription =>
      'Завантажує лише субтитри з явною позначкою «forced» у метаданих.';

  @override
  String get subtitleModeNoneDescription =>
      'Повністю вимикає автоматичне завантаження субтитрів.';

  @override
  String get fallbackSubtitleLanguage => 'Резервна мова субтитрів';

  @override
  String get subtitleStream => 'Потік субтитрів';

  @override
  String get subtitlePreviewText =>
      'Швидка бура лисиця перестрибує ледачого пса';

  @override
  String get verticalOffset => 'Вертикальне зміщення';

  @override
  String get pgsDirectPlay => 'Пряме відтворення PGS';

  @override
  String get directPlayPgsSubtitles => 'Пряме відтворення субтитрів PGS';

  @override
  String get assSsaDirectPlay => 'Пряма гра ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles => 'Пряме відтворення субтитрів ASS/SSA';

  @override
  String get white => 'Білий';

  @override
  String get black => 'чорний';

  @override
  String get yellow => 'Жовтий';

  @override
  String get green => 'Зелений';

  @override
  String get cyan => 'Блакитний';

  @override
  String get red => 'Червоний';

  @override
  String get transparent => 'Прозорий';

  @override
  String get semiTransparentBlack => 'Напівпрозорий чорний';

  @override
  String get global => 'Глобальний';

  @override
  String get desktop => 'Робочий стіл';

  @override
  String get mobile => 'Мобільний';

  @override
  String get tv => 'телевізор';

  @override
  String loadedProfileSettings(String profile) {
    return 'Завантажено налаштування профілю $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Не вдалося завантажити налаштування профілю $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Локальні налаштування синхронізовано з профілем $profile.';
  }

  @override
  String get customizationProfile => 'Профіль налаштування';

  @override
  String get customizationProfileDescription =>
      'Виберіть профіль для завантаження, редагування та синхронізації. Глобальне застосовується скрізь, якщо профіль пристрою не замінює його. Зелена крапка позначає ваш поточний профіль пристрою.';

  @override
  String get loadProfile => 'Завантажити профіль';

  @override
  String get syncing => 'Синхронізація...';

  @override
  String get syncToProfile => 'Синхронізувати з профілем';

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
  String get profileSyncHidden => 'Синхронізація профілю прихована';

  @override
  String get enablePluginSyncDescription =>
      'Увімкніть синхронізацію плагіна сервера в налаштуваннях плагіна, щоб тут відобразити елементи керування профілем.';

  @override
  String get quality => 'якість';

  @override
  String get defaultDownloadQuality => 'Якість завантаження за умовчанням';

  @override
  String get network => 'Мережа';

  @override
  String get wifiOnlyDownloads => 'Завантаження лише через Wi-Fi';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Показувати завантаження на сервері';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Дозволити адміністратору сервера бачити ваші транскодовані завантаження на панелі керування';

  @override
  String get onlyDownloadOnWifi =>
      'Завантажуйте лише під час підключення до Wi-Fi';

  @override
  String get storage => 'Зберігання';

  @override
  String get storageUsed => 'Пам\'ять використано';

  @override
  String get manage => 'Керувати';

  @override
  String get calculating => 'Розрахунок...';

  @override
  String get downloadLocation => 'Місце завантаження';

  @override
  String get defaultLabel => 'За замовчуванням';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Зберегти в папку \"Завантаження\".';

  @override
  String get downloadsVisibleToOtherApps =>
      'Завантаження/MoonTV, видимі для інших програм';

  @override
  String get dangerZone => 'НЕБЕЗПЕЧНА ЗОНА';

  @override
  String get clearAllDownloads => 'Очистити всі завантаження';

  @override
  String get original => 'Оригінал';

  @override
  String get changeDownloadLocation => 'Змінити місце завантаження';

  @override
  String get changeDownloadLocationDescription =>
      'Нові завантаження будуть збережені у вибраній папці. Існуючі завантаження залишатимуться в поточному місці, і ними можна керувати в налаштуваннях пам’яті.';

  @override
  String get confirm => 'Підтвердити';

  @override
  String get cannotWriteToFolder =>
      'Неможливо записати у вибрану папку. Виберіть інше розташування або надайте дозвіл на зберігання.';

  @override
  String get saveToDownloadsFolderQuestion => 'Зберегти в папку завантажень?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Завантажені мультимедійні файли будуть збережені в розділі Downloads/MoonTV на вашому пристрої. Ці файли будуть видимі для інших програм, наприклад для вашої галереї чи музичного плеєра.\n\nІснуючі завантаження залишаться в поточному місці.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Увімкнути';

  @override
  String get clearAllDownloadsWarning =>
      'Це призведе до видалення всіх завантажених медіафайлів, і цю дію неможливо скасувати.';

  @override
  String get clearAll => 'Очистити все';

  @override
  String get navigationStyle => 'Стиль навігації';

  @override
  String get topBar => 'Верхня панель';

  @override
  String get leftSidebar => 'Ліва бічна панель';

  @override
  String get showShuffleButton => 'Показати кнопку перемішування';

  @override
  String get showGenresButton => 'Показати кнопку жанрів';

  @override
  String get showFavoritesButton => 'Показати кнопку «Вибране».';

  @override
  String get showLibrariesInToolbar =>
      'Показати бібліотеки на панелі інструментів';

  @override
  String get navbarAlwaysExpanded => 'Завжди показувати підписи в навігації';

  @override
  String get showSeerrButton => 'Показувати кнопку «Відкрийте для себе»';

  @override
  String get navbarOpacity => 'Непрозорість навігаційної панелі';

  @override
  String get navbarColor => 'Колір панелі навігації';

  @override
  String get gray => 'Сірий';

  @override
  String get darkBlue => 'Темно-синій';

  @override
  String get purple => 'Фіолетовий';

  @override
  String get teal => 'Чирок';

  @override
  String get navy => 'флот';

  @override
  String get charcoal => 'Деревне вугілля';

  @override
  String get brown => 'Коричневий';

  @override
  String get darkRed => 'Темно-червоний';

  @override
  String get darkGreen => 'Темно-зелений';

  @override
  String get slate => 'Шифер';

  @override
  String get indigo => 'Індиго';

  @override
  String get libraryDisplay => 'Дисплей бібліотеки';

  @override
  String get posterSize => 'Розмір плаката';

  @override
  String get extraLarge => 'Дуже великий';

  @override
  String get imageType => 'Тип зображення';

  @override
  String get posterLabel => 'Плакат';

  @override
  String get thumbnailLabel => 'Мініатюра';

  @override
  String get bannerLabel => 'банер';

  @override
  String get overridePerLibrarySettings =>
      'Перевизначити налаштування окремої бібліотеки';

  @override
  String get applyImageTypeToAllLibraries =>
      'Застосувати тип зображення до всіх бібліотек';

  @override
  String get multiServerLibraries => 'Багатосерверні бібліотеки';

  @override
  String get showLibrariesFromAllServers =>
      'Показати бібліотеки з усіх підключених серверів';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Увімкнути перегляд папок';

  @override
  String get showFolderBrowsingOption => 'Показати опцію перегляду папок';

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
  String get groupItemsIntoCollections => 'Групувати елементи в колекції';

  @override
  String get hideCollectionAssociatedItems =>
      'Приховувати елементи бібліотеки, що входять до колекцій, під час перегляду бібліотек';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Примітка щодо групування бібліотеки';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Щоб скористатися цим налаштуванням, переконайтеся, що параметри «Group movies into collections» та/або «Group shows into collections» увімкнено в налаштуваннях відображення вашої бібліотеки на сервері.';

  @override
  String get libraryVisibility => 'Видимість бібліотеки';

  @override
  String get libraryVisibilityDescription =>
      'Перемикання видимості домашньої сторінки для кожної бібліотеки. Перезапустіть Moon TV, щоб зміни набули чинності.';

  @override
  String get showInNavigation => 'Показати в навігації';

  @override
  String get showInLatestMedia => 'Показати в останніх ЗМІ';

  @override
  String get sourceLibraries => 'Бібліотеки вихідних кодів';

  @override
  String get unknown => 'Невідомий';

  @override
  String get sourceCollections => 'Колекції джерел';

  @override
  String get excludedGenres => 'Виключені жанри';

  @override
  String get selectAll => 'Виберіть усі';

  @override
  String itemsSelected(int count) {
    return 'Вибрано: $count';
  }

  @override
  String get mediaBar => 'Панель медіа';

  @override
  String get mediaSources => 'Джерела ЗМІ';

  @override
  String get behavior => 'Поведінка';

  @override
  String get seconds => 'секунд';

  @override
  String get localPreviews => 'Місцеві попередні перегляди';

  @override
  String get localPreviewsDescription =>
      'Налаштуйте попередній перегляд трейлерів, медіа та аудіо.';

  @override
  String get mediaBarMode => 'Стиль панелі медіа';

  @override
  String get mediaBarModeDescription =>
      'Виберіть Moonfin, MakD або вимкніть медіа-панель';

  @override
  String get mediaBarModeMoonfin => 'Класичний';

  @override
  String get mediaBarModeMakd => 'МакД';

  @override
  String get mediaBarModeOff => 'Вимкнено';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Увімкнути мультимедійну панель';

  @override
  String get showFeaturedContentSlideshow =>
      'Показати слайд-шоу рекомендованого вмісту на головній сторінці';

  @override
  String get contentType => 'Тип вмісту';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Фільми та телешоу';

  @override
  String get moviesOnly => 'Тільки фільми';

  @override
  String get tvShowsOnly => 'Тільки телешоу';

  @override
  String get itemCount => 'Кількість предметів';

  @override
  String get noneSelected => 'Не вибрано';

  @override
  String get noneExcluded => 'Нічого не виключено';

  @override
  String get autoAdvance => 'Автоматичний аванс';

  @override
  String get autoAdvanceSlides => 'Автоматичний перехід до наступного слайда';

  @override
  String get autoAdvanceInterval => 'Інтервал автоматичного просування';

  @override
  String get trailerPreview => 'Попередній перегляд трейлера';

  @override
  String get autoPlayTrailers =>
      'Автоматичне відтворення трейлерів на медіа-панелі через 3 секунди';

  @override
  String get trailerAudio => 'Звук трейлера';

  @override
  String get enableTrailerAudio => 'Увімкнути звук для трейлерів у медіапанелі';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'Попередній перегляд епізоду';

  @override
  String get mediaPreview => 'Попередній перегляд медіа';

  @override
  String get episodePreviewDescription =>
      'Відтворюйте 30-секундний вбудований попередній перегляд карток у фокусі, наведених курсором або натиснутих упродовж тривалого часу';

  @override
  String get mediaPreviewDescription =>
      'Відтворюйте 30-секундний вбудований попередній перегляд карток у фокусі, наведених курсором або натиснутих упродовж тривалого часу';

  @override
  String get previewAudio => 'Попередній перегляд аудіо';

  @override
  String get enablePreviewAudio =>
      'Увімкніть аудіо для попереднього перегляду трейлерів і епізодів';

  @override
  String get latestMedia => 'Останні ЗМІ';

  @override
  String get recentlyReleased => 'Нещодавно випущений';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Мої медіа';

  @override
  String get myMediaSmall => 'Мої медіа (малі)';

  @override
  String get continueWatching => 'Продовжити перегляд';

  @override
  String get resumeAudio => 'Відновити аудіо';

  @override
  String get resumeBooks => 'Резюме Книги';

  @override
  String get activeRecordings => 'Активні записи';

  @override
  String get nextUp => 'Далі';

  @override
  String get playlists => 'Списки відтворення';

  @override
  String get liveTV => 'Пряме телебачення';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Домашні розділи';

  @override
  String get resetToDefaults => 'Відновити налаштування за замовчуванням';

  @override
  String get homeRowPosterSize => 'Розмір плаката домашнього ряду';

  @override
  String get perRowImageTypeSelection => 'Вибір типу зображення на рядок';

  @override
  String get configureImageTypeForEachRow =>
      'Налаштуйте тип зображення для кожного ввімкненого домашнього рядка';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Об’єднати «Продовжити перегляд» і «Далі».';

  @override
  String get combineBothRows => 'Об’єднайте обидва ряди в одну домашню секцію';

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
  String get fullScreenRows => 'Розгорнуті рядки головної';

  @override
  String get fullScreenRowsDescription =>
      'Обмежити головну до 1 рядка на екран';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Тип зображення на рядок';

  @override
  String get perRowSettings => 'Параметри для кожного рядка';

  @override
  String get autoLogin => 'Автоматичний вхід';

  @override
  String get lastUser => 'Останній користувач';

  @override
  String get currentUser => 'Поточний користувач';

  @override
  String get alwaysAuthenticate => 'Завжди автентифікувати';

  @override
  String get requirePasswordWithToken =>
      'Вимагати пароль навіть із збереженим маркером';

  @override
  String get confirmExit => 'Підтвердити вихід';

  @override
  String get showConfirmationBeforeExiting =>
      'Показати підтвердження перед виходом';

  @override
  String get blockContentWithRatings => 'Блокувати вміст із такими рейтингами:';

  @override
  String get noContentRatingsFound =>
      'Рейтинг вмісту на цьому сервері ще не знайдено.';

  @override
  String get couldNotLoadServerRatings =>
      'Не вдалося завантажити рейтинги сервера. Показано лише збережені оцінки.';

  @override
  String get couldNotRefreshRatings =>
      'Не вдалося оновити оцінки з сервера. Показ збережених оцінок.';

  @override
  String get enablePinCode => 'Увімкнути PIN-код';

  @override
  String get requirePinToAccess =>
      'Вимагати PIN-код для доступу до облікового запису';

  @override
  String get changePin => 'Змінити PIN-код';

  @override
  String get setNewPinCode => 'Встановіть новий PIN-код';

  @override
  String get removePin => 'Видалити PIN-код';

  @override
  String get removePinProtection => 'Зняти захист PIN-кодом';

  @override
  String get screensaver => 'Заставка';

  @override
  String get inAppScreensaver => 'Внутрішня заставка';

  @override
  String get enableBuiltInScreensaver => 'Увімкніть вбудовану заставку';

  @override
  String get mode => 'Режим';

  @override
  String get libraryArt => 'Бібліотечне мистецтво';

  @override
  String get logo => 'логотип';

  @override
  String get clock => 'Годинник';

  @override
  String get timeout => 'Час очікування';

  @override
  String minutesShort(int minutes) {
    return '$minutes хв';
  }

  @override
  String get dimmingLevel => 'Рівень затемнення';

  @override
  String get maxAgeRating => 'Максимальний віковий рейтинг';

  @override
  String get any => 'Будь-який';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Потрібен віковий рейтинг';

  @override
  String get onlyShowRatedContent => 'Показувати лише оцінений вміст';

  @override
  String get showClock => 'Показати годинник';

  @override
  String get displayClockDuringScreensaver =>
      'Відображення годинника під час заставки';

  @override
  String get clockModeStatic => 'Статичний';

  @override
  String get clockModeBouncing => 'Рухомий';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Критики)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Аудиторія)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Метакритика';

  @override
  String get metacriticUser => 'Metacritic (користувач)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Рейтинг спільноти';

  @override
  String get ratings => 'Рейтинги';

  @override
  String get additionalRatings => 'Додаткові рейтинги';

  @override
  String get showMdbListAndTmdbRatings => 'Показати рейтинги MDBList і TMDB';

  @override
  String get ratingLabels => 'Рейтингові мітки';

  @override
  String get showLabelsNextToIcons =>
      'Показувати мітки поруч із значками оцінок';

  @override
  String get ratingBadges => 'Рейтингові значки';

  @override
  String get showDecorativeBadges =>
      'Показувати декоративні значки за оцінками';

  @override
  String get episodeRatings => 'Рейтинги епізодів';

  @override
  String get showRatingsOnEpisodes => 'Показати оцінки окремих епізодів';

  @override
  String get ratingSources => 'Джерела рейтингу';

  @override
  String get ratingSourcesDescription =>
      'Увімкніть і змініть порядок джерел рейтингів, які відображаються в додатку';

  @override
  String get pluginLabel => 'Плагін Moonbase';

  @override
  String get pluginDetected => 'Плагін виявлено';

  @override
  String get pluginNotDetected => 'Плагін не виявлено';

  @override
  String get pluginDetectedDescription =>
      'Виявлено плагін сервера. Синхронізація вмикається автоматично, коли плагін знайдено вперше.';

  @override
  String get pluginNotDetectedDescription =>
      'Плагін сервера наразі не виявлено. Локальні налаштування все ще використовують свої збережені значення або вбудовані параметри за замовчуванням.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nВерсія: $version';
  }

  @override
  String get availableServices => 'Доступні послуги';

  @override
  String get serverPluginSync => 'Синхронізація плагіна сервера';

  @override
  String get syncSettingsWithPlugin =>
      'Синхронізація налаштувань із плагіном сервера';

  @override
  String get whatSyncControls => 'Які елементи керування синхронізацією';

  @override
  String get syncControlsDescription =>
      'Синхронізація лише контролює, чи надсилаються налаштування, що підтримуються плагінами, на сервер і завантажуються з нього. Вибір профілю та дії синхронізації профілю знаходяться в налаштуваннях налаштування, коли синхронізацію плагіна ввімкнено.';

  @override
  String get recentRequests => 'Останні запити';

  @override
  String get recentlyAdded => 'Нещодавно додані';

  @override
  String get trending => 'В тренді';

  @override
  String get popularMovies => 'Популярні фільми';

  @override
  String get movieGenres => 'Жанри кіно';

  @override
  String get upcomingMovies => 'Майбутні фільми';

  @override
  String get studios => 'Студії';

  @override
  String get popularSeries => 'Популярні серіали';

  @override
  String get seriesGenres => 'Жанри серіалу';

  @override
  String get upcomingSeries => 'Майбутня серія';

  @override
  String get networks => 'мережі';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Відкрийте для себе';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Скинути рядки до значень за замовчуванням';

  @override
  String get enableSeerr => 'Увімкнути «Відкрийте для себе»';

  @override
  String get showSeerrInNavigation =>
      'Показати «Відкрийте для себе» у навігації (потрібно налаштувати на сервері)';

  @override
  String get seerrUnavailable =>
      'Недоступно, оскільки розділ «Відкрийте для себе» вимкнено на сервері.';

  @override
  String get nsfwFilter => 'Фільтр NSFW';

  @override
  String get hideAdultContent => 'Приховати вміст для дорослих у результатах';

  @override
  String get seerrNotificationsSection => 'Сповіщення';

  @override
  String get seerrNotifyNewRequestsTitle => 'Сповіщення про нові запити';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Повідомляти мене, коли хтось надсилає запит';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Оновлення запитів';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Схвалено, відхилено та додано до вашої бібліотеки';

  @override
  String get seerrNotifyIssuesTitle => 'Оновлення проблем';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Нові проблеми, відповіді та розв\'язання';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'Вхід виконано як: $username';
  }

  @override
  String get discoverRows => 'Сторінка «Відкрийте для себе»';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Виберіть рядки, які будуть показані на сторінці «Відкрийте для себе». Перетягніть, щоб змінити порядок. Ваш порядок переноситься на інші ваші пристрої.';

  @override
  String get discoverRowsDescription =>
      'Виберіть рядки, які будуть показані на сторінці «Відкрийте для себе». Перетягніть, щоб змінити порядок.';

  @override
  String get enabled => 'Увімкнено';

  @override
  String get hidden => 'Прихований';

  @override
  String get aboutTitle => 'про';

  @override
  String versionValue(String version) {
    return 'Версія $version';
  }

  @override
  String get openSourceLicenses => 'Ліцензії з відкритим кодом';

  @override
  String get sourceCode => 'Вихідний код';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Перевірте наявність оновлень зараз';

  @override
  String get checksLatestDesktopRelease =>
      'Перевіряє останню версію настільного ПК для цієї платформи';

  @override
  String get youAreUpToDate => 'Ви в курсі подій.';

  @override
  String get couldNotCheckForUpdates =>
      'Зараз не вдалося перевірити наявність оновлень.';

  @override
  String get noCompatibleUpdate =>
      'Для цієї платформи не знайдено сумісного пакета оновлень.';

  @override
  String get updateChecksNotSupported =>
      'Перевірки оновлень не підтримуються на цій платформі.';

  @override
  String get updateNotificationsDisabled =>
      'Сповіщення про оновлення вимкнено.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Зачекайте перед повторною перевіркою.';

  @override
  String get latestUpdateAlreadyShown => 'Останнє оновлення вже показано.';

  @override
  String get updateAvailable => 'Доступне оновлення.';

  @override
  String updateAvailableVersion(String version) {
    return 'Доступне оновлення: v$version';
  }

  @override
  String get updateNotifications => 'Сповіщення про оновлення';

  @override
  String get showWhenUpdatesAvailable => 'Показувати, коли доступні оновлення';

  @override
  String updateAvailableTitle(String version) {
    return 'Доступна v$version';
  }

  @override
  String get readReleaseNotes => 'Прочитайте примітки до випуску';

  @override
  String get downloadingUpdate => 'Завантаження оновлення...';

  @override
  String get updateDownloadFailed =>
      'Не вдалося завантажити оновлення. Спробуйте ще раз.';

  @override
  String get openReleasesPage => 'Відкрийте сторінку випусків';

  @override
  String get navigation => 'Навігація';

  @override
  String get watchedIndicatorsBackdrops => 'Дивилися індикатори, задники';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Колір фокусування, контрольовані індикатори, фони';

  @override
  String get navbarStyleToolbarAppearance =>
      'Стиль навігаційної панелі, кнопки панелі інструментів, зовнішній вигляд';

  @override
  String get reorderToggleHomeRows =>
      'Зміна порядку та перемикання головних рядків';

  @override
  String get featuredContentAppearance =>
      'Рекомендований вміст, зовнішній вигляд';

  @override
  String get posterSizeImageTypeFolderView =>
      'Розмір плаката, тип зображення, вид папки';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB і джерела оцінок';

  @override
  String get storageLimit => 'Ліміт зберігання';

  @override
  String get noLimit => 'Без обмежень';

  @override
  String gbValue(String value) {
    return '$value ГБ';
  }

  @override
  String mbValue(int value) {
    return '$value МБ';
  }

  @override
  String get imageCacheLimit => 'Ліміт кешу зображень';

  @override
  String get clearImageCache => 'Очистити кеш зображень';

  @override
  String get imageCacheCleared => 'Кеш зображень очищено';

  @override
  String get clear => 'Очистити';

  @override
  String get browse => 'переглядати';

  @override
  String get seerr => 'Відкрийте для себе';

  @override
  String get noResults => 'Результатів немає';

  @override
  String get seerrAvailableStatus => 'в наявності';

  @override
  String get seerrRequestedStatus => 'Просив';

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
    return 'Завантаження · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Імпортування';

  @override
  String itemsCount(int count) {
    return '$count елементів';
  }

  @override
  String get seerrSettings => 'Налаштування «Відкрийте для себе»';

  @override
  String get requestMore => 'Запит більше';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'запит';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Скасувати запит';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Грайте в Moon TV';

  @override
  String requestedByName(String name) {
    return 'Запит від $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Затвердити';

  @override
  String get declineAction => 'відхилити';

  @override
  String get similar => 'Схожі';

  @override
  String get recommendations => 'Рекомендації';

  @override
  String cancelRequestForTitle(String title) {
    return 'Скасувати запит на «$title»?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Скасувати $count запитів на «$title»?';
  }

  @override
  String get keep => 'Тримайте';

  @override
  String get itemNotFoundInLibrary =>
      'Предмет не знайдено у вашій бібліотеці Moon TV';

  @override
  String get errorSearchingLibrary => 'Помилка пошуку в бібліотеці';

  @override
  String budgetAmount(String amount) {
    return 'Бюджет: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Збори: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Запитати $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Надіслати запит';

  @override
  String get allSeasons => 'Всі сезони';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Додаткові параметри';

  @override
  String get noServiceServersConfigured =>
      'Немає налаштованих сервісних серверів';

  @override
  String get server => 'Сервер';

  @override
  String get qualityProfile => 'Профіль якості';

  @override
  String get rootFolder => 'Коренева папка';

  @override
  String get showMore => 'Показати більше';

  @override
  String get appearances => 'Фільмографія';

  @override
  String get crewSection => 'Екіпаж';

  @override
  String ageValue(int age) {
    return 'вік $age';
  }

  @override
  String get noRequests => 'Жодних запитів';

  @override
  String get pendingStatus => 'В очікуванні';

  @override
  String get declinedStatus => 'Відхилено';

  @override
  String get partiallyAvailable => 'Частково в наявності';

  @override
  String get downloadingStatus => 'Завантаження';

  @override
  String get approvedStatus => 'Затверджено';

  @override
  String get notRequestedStatus => 'Не запитувано';

  @override
  String get blocklistedStatus => 'Заблокований';

  @override
  String get deletedStatus => 'Видалено';

  @override
  String get failedStatus => 'Не вдалося';

  @override
  String get processingStatus => 'Обробляється';

  @override
  String modifiedByName(String name) {
    return 'Змінив $name';
  }

  @override
  String get completedStatus => 'Завершено';

  @override
  String get requestErrorDuplicate => 'Цю назву вже запитано';

  @override
  String get requestErrorQuota => 'Досягнуто ліміту запитів';

  @override
  String get requestErrorBlocklisted => 'Цю назву заблоковано';

  @override
  String get requestErrorNoSeasons => 'Не залишилось сезонів для запиту';

  @override
  String get requestErrorPermission =>
      'У вас немає дозволу надсилати цей запит';

  @override
  String get seerrRequestsTitle => 'Запити';

  @override
  String get seerrIssuesTitle => 'Проблеми';

  @override
  String get sortNewest => 'Найновіші';

  @override
  String get sortLastModified => 'Останні зміни';

  @override
  String get noIssues => 'Немає проблем';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Залишилось $remaining із $limit запитів на фільми';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Залишилось $remaining із $limit запитів на сезони';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Частина $name';
  }

  @override
  String get viewCollection => 'Переглянути колекцію';

  @override
  String get requestCollection => 'Запитати колекцію';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total фільмів · $available доступно';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Запитати $count фільмів';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Надсилання запиту $current з $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Запитано $count фільмів';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Запитано $ok із $total фільмів';
  }

  @override
  String get collectionAllRequested => 'Усі фільми вже доступні або запитані';

  @override
  String get reportIssue => 'Повідомити про проблему';

  @override
  String get issueTypeVideo => 'Відео';

  @override
  String get issueTypeAudio => 'Аудіо';

  @override
  String get whatsWrong => 'Що не так?';

  @override
  String get allEpisodes => 'Усі епізоди';

  @override
  String get episode => 'Епізод';

  @override
  String get openStatus => 'Відкрито';

  @override
  String get resolvedStatus => 'Розв\'язано';

  @override
  String get resolveAction => 'Розв\'язати';

  @override
  String get reopenAction => 'Відкрити знову';

  @override
  String reportedByName(String name) {
    return 'Повідомив $name';
  }

  @override
  String commentsCount(int count) {
    return '$count коментарів';
  }

  @override
  String get addComment => 'Додати коментар';

  @override
  String get deleteIssueConfirm => 'Видалити цю проблему?';

  @override
  String get submitReport => 'Надіслати звіт';

  @override
  String get tmdbScore => 'Оцінка TMDB';

  @override
  String get releaseDateLabel => 'Дата випуску';

  @override
  String get firstAirDateLabel => 'Дата першого ефіру';

  @override
  String get revenueLabel => 'Дохід';

  @override
  String get runtimeLabel => 'Час виконання';

  @override
  String get budgetLabel => 'Бюджет';

  @override
  String get originalLanguageLabel => 'Мова оригіналу';

  @override
  String get seasonsLabel => 'Сезони';

  @override
  String get episodesLabel => 'Епізоди';

  @override
  String get access => 'Доступ';

  @override
  String get add => 'Додати';

  @override
  String get address => 'Адреса';

  @override
  String get analytics => 'Аналітика';

  @override
  String get catalog => 'Каталог';

  @override
  String get content => 'Зміст';

  @override
  String get copy => 'Копія';

  @override
  String get create => 'Створити';

  @override
  String get disable => 'Вимкнути';

  @override
  String get done => 'Готово';

  @override
  String get edit => 'Редагувати';

  @override
  String get encoding => 'Кодування';

  @override
  String get error => 'Помилка';

  @override
  String get forward => 'Вперед';

  @override
  String get general => 'Загальні';

  @override
  String get go => 'Іди';

  @override
  String get install => 'встановити';

  @override
  String get installed => 'встановлено';

  @override
  String get interval => 'Інтервал';

  @override
  String get name => 'Ім\'я';

  @override
  String get networking => 'Мережа';

  @override
  String get next => 'Далі';

  @override
  String get path => 'шлях';

  @override
  String get paused => 'Призупинено';

  @override
  String get permissions => 'Дозволи';

  @override
  String get play => 'Відтворити';

  @override
  String get pause => 'Пауза';

  @override
  String get processing => 'Обробка';

  @override
  String get profile => 'Профіль';

  @override
  String get provider => 'Провайдер';

  @override
  String get refresh => 'Оновити';

  @override
  String get remote => 'Пульт';

  @override
  String get rename => 'Перейменувати';

  @override
  String get revoke => 'Відкликати';

  @override
  String get role => 'Роль';

  @override
  String get root => 'Корінь';

  @override
  String get run => 'бігти';

  @override
  String get search => 'Пошук';

  @override
  String get select => 'Виберіть';

  @override
  String get send => 'Надіслати';

  @override
  String get sessions => 'Сесії';

  @override
  String get set => 'встановити';

  @override
  String get status => 'Статус';

  @override
  String get stop => 'Зупинити';

  @override
  String get streaming => 'Потокове передавання';

  @override
  String get time => 'час';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Видалити';

  @override
  String get up => 'вгору';

  @override
  String get update => 'оновлення';

  @override
  String get upload => 'Завантажити';

  @override
  String get unmute => 'Увімкнути звук';

  @override
  String get mute => 'Вимкнути звук';

  @override
  String get branding => 'брендинг';

  @override
  String get adminDrawerDashboard => 'Приладова панель';

  @override
  String get adminDrawerAnalytics => 'Аналітика';

  @override
  String get adminDrawerSettings => 'Налаштування';

  @override
  String get adminDrawerBranding => 'брендинг';

  @override
  String get adminDrawerUsers => 'Користувачі';

  @override
  String get adminDrawerLibraries => 'Медіатеки';

  @override
  String get adminDrawerDisplay => 'Відображення';

  @override
  String get adminDrawerMetadata => 'Метадані';

  @override
  String get adminDrawerNfo => 'Налаштування NFO';

  @override
  String get adminDrawerTranscoding => 'Перекодування';

  @override
  String get adminDrawerResume => 'Відновлення';

  @override
  String get adminDrawerStreaming => 'Потокове передавання';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Пристрої';

  @override
  String get adminDrawerActivity => 'діяльність';

  @override
  String get adminDrawerNetworking => 'Мережа';

  @override
  String get adminDrawerApiKeys => 'Ключі API';

  @override
  String get adminDrawerBackups => 'Резервні копії';

  @override
  String get adminDrawerLogs => 'Журнали';

  @override
  String get adminDrawerScheduledTasks => 'Заплановані завдання';

  @override
  String get adminDrawerPlugins => 'Плагіни';

  @override
  String get adminDrawerRepositories => 'Репозиторії';

  @override
  String get adminDrawerLiveTv => 'Пряме телебачення';

  @override
  String get adminExitTooltip => 'Вийти з адміністратора';

  @override
  String get adminDashboardLoadFailed =>
      'Не вдалося завантажити інформаційну панель';

  @override
  String get adminMediaOverview => 'Огляд ЗМІ';

  @override
  String get adminMediaTotalsError =>
      'Не вдалося завантажити загальні дані сервера.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Короткий огляд того, скільки вмісту розміщено на цьому сервері.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Доступні оновлення плагінів: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Плагіни, що потребують перезапуску: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Невдалі заплановані завдання: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Нещодавні попередження/помилки: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Розповсюдження ЗМІ';

  @override
  String get analyticsVideoCodecs => 'Відеокодеки';

  @override
  String get analyticsAudioCodecs => 'Аудіокодеки';

  @override
  String get analyticsContainers => 'Контейнери';

  @override
  String get analyticsTopGenres => 'Найкращі жанри';

  @override
  String get analyticsReleaseYears => 'Роки випуску';

  @override
  String get analyticsContentRatings => 'Рейтинги вмісту';

  @override
  String get analyticsRuntimeBuckets => 'Відра часу виконання';

  @override
  String get analyticsFileFormats => 'Формати файлів';

  @override
  String get analyticsNoData => 'Немає даних.';

  @override
  String get adminServerInfo => 'Інформація про сервер';

  @override
  String get adminRestartPending => 'Очікується перезапуск';

  @override
  String get adminServerPaths => 'Шляхи до сервера';

  @override
  String get adminServerActions => 'Дії сервера';

  @override
  String get adminRestartServer => 'Перезапустіть сервер';

  @override
  String get adminShutdownServer => 'Вимкнути сервер';

  @override
  String get adminScanLibraries => 'Бібліотеки сканування';

  @override
  String get adminLibraryScanStarted => 'Розпочато сканування бібліотеки';

  @override
  String errorGeneric(String error) {
    return 'Помилка: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Триває перезавантаження сервера';

  @override
  String get adminServerRebootMessage =>
      'Триває перезавантаження сервера, перезапустіть Moon TV';

  @override
  String get adminActiveSessions => 'Активні сесії';

  @override
  String get adminSessionsLoadFailed => 'Не вдалося завантажити сеанси';

  @override
  String get adminNoActiveSessions => 'Немає активних сеансів';

  @override
  String get adminRecentActivity => 'Останні дії';

  @override
  String get adminNoRecentActivity => 'Немає останніх дій';

  @override
  String adminCommandFailed(String error) {
    return 'Не вдалося виконати команду: $error';
  }

  @override
  String get adminSendMessage => 'Надіслати повідомлення';

  @override
  String get adminMessageTextHint => 'Текст повідомлення';

  @override
  String get adminSetVolume => 'Встановити гучність';

  @override
  String get sessionPrev => 'попередня';

  @override
  String get sessionRewind => 'Перемотати назад';

  @override
  String get sessionForward => 'Вперед';

  @override
  String get sessionNext => 'Далі';

  @override
  String get sessionVolumeDown => 'том –';

  @override
  String get sessionVolumeUp => 'Гучність +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Зараз грає';

  @override
  String get volume => 'Гучність';

  @override
  String get actions => 'Дії';

  @override
  String get videoCodec => 'Відеокодек';

  @override
  String get audioCodec => 'Аудіокодек';

  @override
  String get hwAccel => 'Апаратне прискорення';

  @override
  String get completion => 'Завершення';

  @override
  String get direct => 'Прямий';

  @override
  String get adminDisconnect => 'Відключити';

  @override
  String get failedToLoad => 'Не вдалося завантажити';

  @override
  String get adminClearDates => 'Чіткі дати';

  @override
  String get adminActivitySeverityAll => 'Усі рівні';

  @override
  String get adminActivityDateRange => 'Діапазон дат';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Не вдалося завантажити журнал активності: $error';
  }

  @override
  String get adminNoActivityEntries => 'Немає записів про діяльність';

  @override
  String get adminEditDeviceName => 'Змінити назву пристрою';

  @override
  String get adminCustomName => 'Спеціальна назва';

  @override
  String get adminDeviceNameUpdated => 'Назву пристрою оновлено';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Не вдалося оновити пристрій: $error';
  }

  @override
  String get adminDeleteDevice => 'Видалити пристрій';

  @override
  String get adminDeviceDeleted => 'Пристрій видалено';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Не вдалося видалити пристрій: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Видалити пристрій «$name»? Користувачеві доведеться знову увійти на цьому пристрої.';
  }

  @override
  String get adminDeleteAllDevices => 'Видалити всі пристрої';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Видалити $count пристроїв? Відповідним користувачам доведеться увійти знову. Вашого поточного пристрою це не стосується.';
  }

  @override
  String get adminDevicesDeletedAll => 'Пристрої видалено';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Деякі пристрої видалено; $count видалити не вдалося.';
  }

  @override
  String get adminDevicesLoadFailed => 'Не вдалося завантажити пристрої';

  @override
  String get adminSearchDevices => 'Пошук пристроїв';

  @override
  String get adminThisDevice => 'Цей пристрій';

  @override
  String get adminEditName => 'Редагувати назву';

  @override
  String get adminLibrariesLoadFailed => 'Не вдалося завантажити бібліотеки';

  @override
  String get adminNoLibraries => 'Бібліотеки не налаштовано';

  @override
  String get adminScanAllLibraries => 'Сканувати всі бібліотеки';

  @override
  String get adminAddLibrary => 'Додати бібліотеку';

  @override
  String adminScanFailed(String error) {
    return 'Не вдалося почати сканування: $error';
  }

  @override
  String get adminRenameLibrary => 'Перейменувати бібліотеку';

  @override
  String get adminNewName => 'Нова назва';

  @override
  String adminLibraryRenamed(String name) {
    return 'Бібліотеку перейменовано на «$name»';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Не вдалося перейменувати: $error';
  }

  @override
  String get adminDeleteLibrary => 'Видалити бібліотеку';

  @override
  String adminLibraryDeleted(String name) {
    return 'Бібліотеку «$name» видалено';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Не вдалося видалити бібліотеку: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Не вдалося додати шлях: $error';
  }

  @override
  String get adminRemovePath => 'Видалити шлях';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Видалити «$path» з цієї бібліотеки?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Не вдалося видалити шлях: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Параметри бібліотеки збережено';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Не вдалося зберегти параметри: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Не вдалося завантажити бібліотеку';

  @override
  String get adminNoMediaPaths => 'Шляхи носіїв не налаштовано';

  @override
  String get adminAddPath => 'Додати шлях';

  @override
  String get adminBrowseFilesystem => 'Огляд файлової системи сервера:';

  @override
  String get adminSaveOptions => 'Параметри збереження';

  @override
  String get adminPreferredMetadataLanguage => 'Бажана мова метаданих';

  @override
  String get adminMetadataLanguageHint => 'напр. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Код країни метаданих';

  @override
  String get adminMetadataCountryHint => 'напр. США, Німеччина, Франція';

  @override
  String get adminLibraryTabPaths => 'Шляхи';

  @override
  String get adminLibraryTabOptions => 'Параметри';

  @override
  String get adminLibraryTabDownloaders => 'Завантажувачі';

  @override
  String get adminLibMetadataSavers => 'Збереження метаданих';

  @override
  String get adminLibSubtitleDownloaders => 'Завантажувачі субтитрів';

  @override
  String get adminLibLyricDownloaders => 'Завантажувачі текстів пісень';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Завантажувачі метаданих: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Джерела зображень: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Цей сервер не надає завантажувачів для цього типу бібліотеки.';

  @override
  String get adminLibrarySectionGeneral => 'Загальні';

  @override
  String get adminLibrarySectionMetadata => 'Метадані';

  @override
  String get adminLibrarySectionEmbedded => 'Вбудована інформація';

  @override
  String get adminLibrarySectionSubtitles => 'Субтитри';

  @override
  String get adminLibrarySectionImages => 'Зображення';

  @override
  String get adminLibrarySectionSeries => 'Серіали';

  @override
  String get adminLibrarySectionMusic => 'Музика';

  @override
  String get adminLibrarySectionMovies => 'Фільми';

  @override
  String get adminLibRealtimeMonitor => 'Увімкнути моніторинг у реальному часі';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Виявляти зміни файлів і обробляти їх автоматично.';

  @override
  String get adminLibArchiveMediaFiles => 'Вважати архіви медіафайлами';

  @override
  String get adminLibEnablePhotos => 'Показувати фотографії';

  @override
  String get adminLibSaveLocalMetadata => 'Зберігати обкладинки в теках медіа';

  @override
  String get adminLibRefreshInterval => 'Автоматичне оновлення метаданих';

  @override
  String get adminLibRefreshNever => 'Ніколи';

  @override
  String get adminLibDefault => 'Типово';

  @override
  String get adminLibDisplayTitle => 'Відображення';

  @override
  String get adminLibDisplaySection => 'Відображення бібліотеки';

  @override
  String get adminLibFolderView =>
      'Показувати вигляд тек для звичайних медіатек';

  @override
  String get adminLibSpecialsInSeasons =>
      'Показувати спецвипуски в сезонах, у яких вони виходили';

  @override
  String get adminLibGroupMovies => 'Групувати фільми в колекції';

  @override
  String get adminLibGroupShows => 'Групувати серіали в колекції';

  @override
  String get adminLibExternalSuggestions =>
      'Показувати зовнішній вміст у пропозиціях';

  @override
  String get adminLibDateAddedSection => 'Поведінка дати додавання';

  @override
  String get adminLibDateAddedLabel => 'Використовувати дату додавання з';

  @override
  String get adminLibDateAddedImport => 'Дата сканування до бібліотеки';

  @override
  String get adminLibDateAddedFile => 'Дата створення файлу';

  @override
  String get adminLibMetadataTitle => 'Метадані та зображення';

  @override
  String get adminLibMetadataLangSection => 'Бажана мова метаданих';

  @override
  String get adminLibChaptersSection => 'Розділи';

  @override
  String get adminLibDummyChapterDuration =>
      'Тривалість фіктивних розділів (секунди)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Довжина розділів, що генеруються для медіа без них. Установіть 0, щоб вимкнути.';

  @override
  String get adminLibChapterImageResolution =>
      'Роздільна здатність зображень розділів';

  @override
  String get adminLibNfoTitle => 'Налаштування NFO';

  @override
  String get adminLibNfoHelp =>
      'Метадані NFO сумісні з Kodi та подібними клієнтами. Налаштування застосовуються до всіх бібліотек, які зберігають метадані NFO.';

  @override
  String get adminLibKodiUser =>
      'Користувач, для якого зберігати дані перегляду у файлах NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Зберігати шляхи до зображень у файлах NFO';

  @override
  String get adminLibPathSubstitution =>
      'Увімкнути заміну шляхів для шляхів зображень NFO';

  @override
  String get adminLibExtraThumbs =>
      'Копіювати зображення extrafanart до теки extrathumbs';

  @override
  String get adminLibNone => 'Немає';

  @override
  String adminLibRefreshDays(int days) {
    return '$days днів';
  }

  @override
  String get adminLibEmbeddedTitles => 'Використовувати вбудовані назви';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Використовувати вбудовані назви для додаткових матеріалів';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Використовувати вбудовану інформацію про епізоди';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Дозволити вбудовані субтитри';

  @override
  String get adminLibEmbeddedAllowAll => 'Дозволити всі';

  @override
  String get adminLibEmbeddedAllowText => 'Лише текстові';

  @override
  String get adminLibEmbeddedAllowImage => 'Лише графічні';

  @override
  String get adminLibEmbeddedAllowNone => 'Немає';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Пропускати завантаження, якщо є вбудовані субтитри';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Пропускати завантаження, якщо аудіодоріжка збігається з мовою завантаження';

  @override
  String get adminLibRequirePerfectMatch => 'Вимагати точний збіг субтитрів';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Зберігати субтитри в теках медіа';

  @override
  String get adminLibChapterImageExtraction => 'Витягувати зображення розділів';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Витягувати зображення розділів під час сканування бібліотеки';

  @override
  String get adminLibTrickplayExtraction =>
      'Увімкнути витягування зображень trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Витягувати зображення trickplay під час сканування бібліотеки';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Зберігати зображення trickplay у теках медіа';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Автоматично об\'єднувати серіали, розподілені між кількома теками';

  @override
  String get adminLibSeasonZeroName => 'Назва нульового сезону';

  @override
  String get adminLibLufsScan =>
      'Увімкнути сканування LUFS для нормалізації гучності';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Віддавати перевагу нестандартному тегу виконавців';

  @override
  String get adminLibAutoAddToCollection =>
      'Автоматично додавати фільми до колекцій';

  @override
  String get adminLibraryNameRequired => 'Потрібно вказати назву бібліотеки';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Не вдалося створити бібліотеку: $error';
  }

  @override
  String get adminLibraryName => 'Назва бібліотеки';

  @override
  String get adminSelectedPaths => 'Вибрані шляхи:';

  @override
  String get adminNoPathsAdded => 'Шляхи не додано (можна додати пізніше)';

  @override
  String get adminCreateLibrary => 'Створити бібліотеку';

  @override
  String get paths => 'Шляхи:';

  @override
  String get adminDisableUser => 'Вимкнути користувача';

  @override
  String get adminEnableUser => 'Увімкнути користувача';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Вимкнути $name? Користувач не зможе увійти.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Увімкнути $name? Користувач знову зможе увійти.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Користувача «$name» вимкнено';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Користувача «$name» увімкнено';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Не вдалося оновити політику користувача: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Не вдалося завантажити користувачів';

  @override
  String get adminSearchUsers => 'Пошук користувачів';

  @override
  String get adminEditUser => 'Редагувати користувача';

  @override
  String get adminAddUser => 'Додати користувача';

  @override
  String adminUserCreateFailed(String error) {
    return 'Не вдалося створити користувача: $error';
  }

  @override
  String get adminCreateUser => 'Створити користувача';

  @override
  String get adminPasswordOptional => 'Пароль (необов\'язково)';

  @override
  String get adminUsernameRequired => 'Ім\'я користувача не може бути пустим';

  @override
  String get adminNoProfileChanges => 'Немає змін профілю для збереження';

  @override
  String get adminProfileSaved => 'Профіль збережено';

  @override
  String adminSaveFailed(String error) {
    return 'Не вдалося зберегти: $error';
  }

  @override
  String get adminPermissionsSaved => 'Дозволи збережено';

  @override
  String get adminPasswordsMismatch => 'Паролі не збігаються';

  @override
  String adminFailed(String error) {
    return 'Помилка: $error';
  }

  @override
  String get adminUserLoadFailed => 'Не вдалося завантажити користувача';

  @override
  String get adminBackToUsers => 'Назад до користувачів';

  @override
  String get adminSaveProfile => 'Зберегти профіль';

  @override
  String get adminDeleteUser => 'Видалити користувача';

  @override
  String get admin => 'адмін';

  @override
  String get adminFullAccessWarning =>
      'Адміністратори мають повний доступ до сервера. Даруйте з обережністю.';

  @override
  String get administrator => 'Адміністратор';

  @override
  String get adminHiddenUser => 'Прихований користувач';

  @override
  String get disabled => 'Вимкнено';

  @override
  String get adminAllowMediaPlayback => 'Дозволити відтворення медіа';

  @override
  String get adminAllowAudioTranscoding => 'Дозволити перекодування аудіо';

  @override
  String get adminAllowVideoTranscoding => 'Дозволити перекодування відео';

  @override
  String get adminAllowRemuxing => 'Дозволити повторне мультиплексування';

  @override
  String get adminForceRemoteTranscoding =>
      'Примусове перекодування віддаленого джерела';

  @override
  String get adminAllowContentDeletion => 'Дозволити видалення вмісту';

  @override
  String get adminAllowContentDownloading => 'Дозволити завантаження вмісту';

  @override
  String get adminAllowPublicSharing => 'Дозволити публічний доступ';

  @override
  String get adminAllowRemoteControl =>
      'Дозволити дистанційне керування іншими користувачами';

  @override
  String get adminAllowSharedDeviceControl =>
      'Дозволити спільне керування пристроєм';

  @override
  String get adminAllowRemoteAccess => 'Дозволити віддалений доступ';

  @override
  String get adminRemoteBitrateLimit =>
      'Ліміт бітрейту віддаленого клієнта (біт/с)';

  @override
  String get adminLeaveEmptyNoLimit => 'Залиште порожнім, щоб не було обмежень';

  @override
  String get adminMaxActiveSessions => 'Максимальна кількість активних сесій';

  @override
  String get adminAllowLiveTvAccess =>
      'Дозволити доступ до прямого телебачення';

  @override
  String get adminAllowLiveTvManagement =>
      'Дозволити керування ТБ у прямому ефірі';

  @override
  String get adminAllowCollectionManagement => 'Дозволити керування колекцією';

  @override
  String get adminAllowSubtitleManagement => 'Дозволити керування субтитрами';

  @override
  String get adminAllowLyricManagement => 'Дозволити керування текстами';

  @override
  String get adminSavePermissions => 'Зберегти дозволи';

  @override
  String get adminEnableAllLibraryAccess =>
      'Увімкнути доступ до всіх бібліотек';

  @override
  String get adminSaveAccess => 'Зберегти доступ';

  @override
  String get adminChangePassword => 'Змінити пароль';

  @override
  String get adminNewPassword => 'Новий пароль';

  @override
  String get adminConfirmPassword => 'Підтвердьте пароль';

  @override
  String get adminSetPassword => 'Встановити пароль';

  @override
  String get adminResetPassword => 'Скинути пароль';

  @override
  String get adminPasswordReset => 'Скидання пароля';

  @override
  String get adminPasswordUpdated => 'Пароль оновлено';

  @override
  String get adminUserSettings => 'Налаштування користувача';

  @override
  String get adminLibraryAccess => 'Доступ до бібліотеки';

  @override
  String get adminDeviceAndChannelAccess => 'Доступ до пристрою та каналу';

  @override
  String get adminEnableAllDevices => 'Увімкніть доступ до всіх пристроїв';

  @override
  String get adminEnableAllChannels => 'Увімкнути доступ до всіх каналів';

  @override
  String get adminParentalControl => 'Батьківський контроль';

  @override
  String get adminMaxParentalRating =>
      'Максимальний дозволений віковий рейтинг';

  @override
  String get adminMaxParentalRatingHint =>
      'Вміст із вищим рейтингом буде приховано від цього користувача.';

  @override
  String get adminParentalRatingNone => 'Немає';

  @override
  String get adminBlockUnratedItems =>
      'Блокувати елементи без рейтингу або з нерозпізнаним рейтингом';

  @override
  String get adminUnratedBook => 'Книги';

  @override
  String get adminUnratedChannelContent => 'Канали';

  @override
  String get adminUnratedLiveTvChannel => 'Пряме телебачення';

  @override
  String get adminUnratedMovie => 'Фільми';

  @override
  String get adminUnratedMusic => 'Музика';

  @override
  String get adminUnratedTrailer => 'Трейлери';

  @override
  String get adminUnratedSeries => 'Серіали';

  @override
  String get adminAccessSchedules => 'Розклади доступу';

  @override
  String get adminAccessSchedulesHint =>
      'Дозволяти доступ лише в зазначені нижче години. Якщо розклад не задано, доступ дозволено цілодобово.';

  @override
  String get adminAddSchedule => 'Додати розклад';

  @override
  String get adminScheduleDay => 'День';

  @override
  String get adminScheduleStart => 'Початок';

  @override
  String get adminScheduleEnd => 'Кінець';

  @override
  String get adminDayEveryday => 'Щодня';

  @override
  String get adminDayWeekday => 'Будній день';

  @override
  String get adminDayWeekend => 'Вихідні';

  @override
  String get adminDaySunday => 'Неділя';

  @override
  String get adminDayMonday => 'Понеділок';

  @override
  String get adminDayTuesday => 'Вівторок';

  @override
  String get adminDayWednesday => 'Середа';

  @override
  String get adminDayThursday => 'Четвер';

  @override
  String get adminDayFriday => 'П\'ятниця';

  @override
  String get adminDaySaturday => 'Субота';

  @override
  String get adminAllowedTags => 'Дозволені теги';

  @override
  String get adminAllowedTagsHint =>
      'Показується лише вміст із цими тегами. Залиште порожнім, щоб дозволити все.';

  @override
  String get adminBlockedTags => 'Заблоковані теги';

  @override
  String get adminBlockedTagsHint =>
      'Вміст із цими тегами приховано від цього користувача.';

  @override
  String get adminAddTag => 'Додати тег';

  @override
  String get adminEnabledDevices => 'Увімкнені пристрої';

  @override
  String get adminEnabledChannels => 'Увімкнені канали';

  @override
  String get adminAuthProvider => 'Постачальник автентифікації';

  @override
  String get adminPasswordResetProvider => 'Постачальник скидання пароля';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Максимум невдалих спроб входу до блокування';

  @override
  String get adminLoginAttemptsHint =>
      'Установіть 0 для типового значення або -1, щоб вимкнути блокування.';

  @override
  String get adminSyncPlayAccess => 'Доступ до SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Дозволити створювати групи та приєднуватися до них';

  @override
  String get adminSyncPlayJoin => 'Дозволити приєднуватися до груп';

  @override
  String get adminSyncPlayNone => 'Без доступу';

  @override
  String get adminContentDeletionFolders => 'Дозволити видалення вмісту з';

  @override
  String get adminResetPasswordWarning =>
      'Це видалить пароль. Користувач зможе увійти без пароля.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Сервер повернув HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Ви впевнені, що хочете видалити $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Користувача «$name» видалено';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Не вдалося видалити користувача: $error';
  }

  @override
  String get adminCreateApiKey => 'Створити ключ API';

  @override
  String get adminAppName => 'Назва програми';

  @override
  String get adminApiKeyCreated => 'Ключ API створено';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Ключ успішно створено. Сервер не повернув маркер. Перевірте ключі API сервера.';

  @override
  String get adminKeyCopied => 'Ключ скопійовано в буфер обміну';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Не вдалося створити ключ: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'У відповіді сервера відсутній маркер ключа';

  @override
  String get adminRevokeApiKey => 'Відкликати ключ API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Відкликати ключ для $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Ключ API відкликано';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Не вдалося відкликати ключ: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Не вдалося завантажити ключі API';

  @override
  String get adminApiKeysTitle => 'Ключі API';

  @override
  String get adminCreateKey => 'Створити ключ';

  @override
  String get adminNoApiKeys => 'Ключі API не знайдено';

  @override
  String get adminUnknownApp => 'Невідомий додаток';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Токен: $token\\nСтворено: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Створити резервну копію';

  @override
  String get adminBackupInclude => 'Виберіть, що включити до резервної копії.';

  @override
  String get adminBackupDatabase => 'База даних';

  @override
  String get adminBackupDatabaseAlways => 'Завжди включено';

  @override
  String get adminBackupMetadata => 'Метадані';

  @override
  String get adminBackupSubtitles => 'Субтитри';

  @override
  String get adminBackupTrickplay => 'Зображення trickplay';

  @override
  String get adminCreatingBackup => 'Створення резервної копії...';

  @override
  String get adminBackupCreated => 'Резервну копію створено успішно';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Не вдалося створити резервну копію: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Резервний шлях відсутній у відповіді сервера';

  @override
  String adminBackupManifest(String name) {
    return 'Маніфест: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Не вдалося завантажити маніфест: $error';
  }

  @override
  String get adminConfirmRestore => 'Підтвердити відновлення';

  @override
  String get adminRestoringBackup => 'Відновлення резервної копії...';

  @override
  String adminRestoreFailed(String error) {
    return 'Не вдалося відновити з резервної копії: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Не вдалося завантажити резервні копії';

  @override
  String get adminCreateBackup => 'Створити резервну копію';

  @override
  String get adminNoBackups => 'Резервні копії не знайдено';

  @override
  String get adminViewDetails => 'Переглянути деталі';

  @override
  String get restore => 'Відновити';

  @override
  String get adminLogsLoadFailed => 'Не вдалося завантажити журнали сервера';

  @override
  String get adminNoLogFiles => 'Файли журналів не знайдено';

  @override
  String get adminLogCopied => 'Журнал скопійовано в буфер обміну';

  @override
  String get adminSaveLogFile => 'Зберегти файл журналу';

  @override
  String adminSavedTo(String path) {
    return 'Збережено до $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Не вдалося зберегти файл: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Не вдалося завантажити $fileName';
  }

  @override
  String get adminSearchInLog => 'Пошук в журналі';

  @override
  String get adminNoMatchingLines => 'Немає відповідних рядків';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Не вдалося завантажити завдання: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Запланованих завдань не знайдено';

  @override
  String get adminNoTasksMatchFilter =>
      'Жодне завдання не відповідає поточному фільтру';

  @override
  String adminTaskStartFailed(String error) {
    return 'Не вдалося запустити завдання: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Не вдалося зупинити завдання: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Не вдалося завантажити завдання: $error';
  }

  @override
  String get adminRunNow => 'Біжи зараз';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Не вдалося видалити тригер: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Не вдалося додати тригер: $error';
  }

  @override
  String get adminLastExecution => 'Остання страта';

  @override
  String get adminTriggers => 'Тригери';

  @override
  String get adminAddTrigger => 'Додати тригер';

  @override
  String get adminNoTriggers => 'Тригери не налаштовано';

  @override
  String get adminTriggerType => 'Тип тригера';

  @override
  String get adminTimeLimit => 'Обмеження часу (необов\'язково)';

  @override
  String get adminNoLimit => 'Без обмежень';

  @override
  String adminHours(String hours) {
    return '$hours год';
  }

  @override
  String get adminDayOfWeek => 'День тижня';

  @override
  String get adminSearchPlugins => 'Пошук плагінів...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Не вдалося перемкнути плагін: $error';
  }

  @override
  String get adminUninstallPlugin => 'Видалити плагін';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Ви впевнені, що хочете видалити «$name»?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Не вдалося видалити плагін: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Не вдалося встановити пакет: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Не вдалося встановити оновлення: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Не вдалося завантажити плагіни: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Жоден плагін не відповідає вашому пошуку';

  @override
  String get adminNoPluginsInstalled => 'Плагіни не встановлено';

  @override
  String adminInstallUpdate(String version) {
    return 'Встановити оновлення (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Не вдалося завантажити каталог: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Немає пакетів, що відповідають вашому запиту';

  @override
  String get adminNoPackagesAvailable => 'Немає доступних пакетів';

  @override
  String get adminExperimentalIntegration => 'Експериментальна інтеграція';

  @override
  String get adminExperimentalWarning =>
      'Інтеграція налаштувань плагіна все ще експериментальна. Деякі сторінки налаштувань можуть не відображатися належним чином.';

  @override
  String get continueAction => 'Продовжити';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '«$name» буде видалено після перезапуску сервера';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Не вдалося видалити: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Оновлення «$name» до v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'Не вдалося відкрити налаштування: відсутній маркер авторизації.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Не вдалося завантажити плагін: $error';
  }

  @override
  String get adminPluginNotFound => 'Плагін не знайдено';

  @override
  String adminPluginVersion(String version) {
    return 'Версія $version';
  }

  @override
  String get adminEnablePlugin => 'Увімкнути плагін';

  @override
  String get adminPluginSettingsPage => 'Сторінка налаштувань плагіна';

  @override
  String get adminRevisionHistory => 'Історія версій';

  @override
  String get adminNoChangelog => 'Немає журналу змін.';

  @override
  String get adminRemoveRepository => 'Видалити репозиторій';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Ви впевнені, що хочете видалити «$name»?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Не вдалося зберегти репозиторії: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Не вдалося завантажити репозиторії: $error';
  }

  @override
  String get adminRepositoryNameHint => 'напр. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'URL-адреса сховища';

  @override
  String get adminAddEntry => 'Додати запис';

  @override
  String get adminInvalidUrl => 'Недійсний URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Не вдалося завантажити налаштування плагіна: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Не вдалося відкрити $uri';
  }

  @override
  String get adminOpenInBrowser => 'Відкрити в браузері';

  @override
  String get adminOpenExternally => 'Відкритий зовні';

  @override
  String get adminGeneralSettings => 'Загальні налаштування';

  @override
  String get adminServerName => 'Ім\'я сервера';

  @override
  String get adminPreferredMetadataCountry => 'Бажана країна метаданих';

  @override
  String get adminCachePath => 'Шлях до кешу';

  @override
  String get adminMetadataPath => 'Шлях метаданих';

  @override
  String get adminLibraryScanConcurrency =>
      'Паралельність сканування бібліотеки';

  @override
  String get adminParallelImageEncodingLimit =>
      'Ліміт паралельного кодування зображень';

  @override
  String get adminSlowResponseThreshold => 'Поріг повільної реакції (мс)';

  @override
  String get adminBrandingSaved => 'Налаштування брендингу збережено';

  @override
  String get adminBrandingLoadFailed =>
      'Не вдалося завантажити налаштування брендингу';

  @override
  String get adminLoginDisclaimer => 'Відмова від входу';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML, що відображається під формою входу';

  @override
  String get adminCustomCss => 'Спеціальний CSS';

  @override
  String get adminCustomCssHint =>
      'Спеціальний CSS, застосований до веб-інтерфейсу';

  @override
  String get adminEnableSplashScreen => 'Увімкнути заставку';

  @override
  String get adminStreamingSaved =>
      'Налаштування потокового передавання збережено';

  @override
  String get adminStreamingLoadFailed =>
      'Не вдалося завантажити налаштування потокового передавання';

  @override
  String get adminStreamingDescription =>
      'Встановіть глобальні обмеження потокової швидкості для віддалених з’єднань.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Ліміт бітрейту віддаленого клієнта (Мбіт/с)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Залиште порожнім або 0 для необмеженого';

  @override
  String get adminPlaybackSaved => 'Налаштування відтворення збережено';

  @override
  String get adminPlaybackLoadFailed =>
      'Не вдалося завантажити налаштування відтворення';

  @override
  String get adminPlaybackTranscoding => 'Відтворення / Перекодування';

  @override
  String get adminHardwareAcceleration => 'Апаратне прискорення';

  @override
  String get adminVaapiDevice => 'Пристрій VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Увімкнути апаратне кодування';

  @override
  String get adminEnableHardwareDecoding =>
      'Увімкнути апаратне декодування для:';

  @override
  String get adminEncodingThreads => 'Кодування потоків';

  @override
  String get adminAutomatic => '0 = автоматичний';

  @override
  String get adminTranscodingTempPath => 'Тимчасовий шлях перекодування';

  @override
  String get adminEnableFallbackFont => 'Увімкнути резервний шрифт';

  @override
  String get adminFallbackFontPath => 'Резервний шлях шрифту';

  @override
  String get adminAllowSegmentDeletion => 'Дозволити видалення сегмента';

  @override
  String get adminSegmentKeepSeconds => 'Тримання сегмента (секунди)';

  @override
  String get adminThrottleBuffering => 'Буферізація дросельної заслінки';

  @override
  String get adminTrickplaySaved => 'Налаштування Trickplay збережено';

  @override
  String get adminTrickplayLoadFailed =>
      'Не вдалося завантажити налаштування Trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Увімкніть апаратне прискорення';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Увімкнути вилучення лише ключових кадрів';

  @override
  String get adminKeyFrameSubtitle => 'Швидше, але нижча точність';

  @override
  String get adminScanBehavior => 'Поведінка сканування';

  @override
  String get adminProcessPriority => 'Пріоритет процесу';

  @override
  String get adminImageSettings => 'Налаштування зображення';

  @override
  String get adminIntervalMs => 'Інтервал (мс)';

  @override
  String get adminCaptureFrameSubtitle => 'Як часто знімати кадри';

  @override
  String get adminWidthResolutions => 'Роздільна здатність по ширині';

  @override
  String get adminTileWidth => 'Ширина плитки';

  @override
  String get adminTileHeight => 'Висота плитки';

  @override
  String get adminQualitySubtitle =>
      'Менші значення = краща якість, більші файли';

  @override
  String get adminProcessThreads => 'Обробляти потоки';

  @override
  String get adminResumeSaved => 'Налаштування відновлення збережено';

  @override
  String get adminResumeLoadFailed =>
      'Не вдалося завантажити налаштування відновлення';

  @override
  String get adminResumeDescription =>
      'Налаштуйте, коли вміст слід позначати як частково або повністю відтворений.';

  @override
  String get adminMinResumePercentage => 'Мінімальний відсоток резюме';

  @override
  String get adminMinResumeSubtitle =>
      'Вміст має бути відтворено понад цей відсоток, щоб зберегти прогрес';

  @override
  String get adminMaxResumePercentage => 'Максимальний відсоток резюме';

  @override
  String get adminMaxResumeSubtitle =>
      'Вміст вважається повністю відтвореним після цього відсотка';

  @override
  String get adminMinResumeDuration =>
      'Мінімальна тривалість відновлення (секунди)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Елементи, коротші за цей, не можна відновити';

  @override
  String get audiobooks => 'Аудіокниги';

  @override
  String get adminMinAudiobookResume =>
      'Мінімальний відсоток резюме аудіокниги';

  @override
  String get adminMaxAudiobookResume =>
      'Максимальний відсоток відновлення аудіокниги';

  @override
  String get adminNetworkingSaved =>
      'Налаштування мережі збережено. Може знадобитися перезапуск сервера.';

  @override
  String get adminNetworkingLoadFailed =>
      'Не вдалося завантажити налаштування мережі';

  @override
  String get adminNetworkingWarning =>
      'Зміни мережевих налаштувань можуть потребувати перезапуску сервера.';

  @override
  String get adminEnableRemoteAccess => 'Увімкнути віддалений доступ';

  @override
  String get ports => 'Порти';

  @override
  String get adminHttpPort => 'порт HTTP';

  @override
  String get adminHttpsPort => 'Порт HTTPS';

  @override
  String get adminPublicHttpsPort => 'Загальнодоступний порт HTTPS';

  @override
  String get adminBaseUrl => 'Базовий URL';

  @override
  String get adminBaseUrlHint => 'напр. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Увімкніть HTTPS';

  @override
  String get adminLocalNetwork => 'Локальна мережа';

  @override
  String get adminLocalNetworkAddresses => 'Адреси локальної мережі';

  @override
  String get adminKnownProxies => 'Відомі проксі';

  @override
  String get adminRemoteIpFilter => 'Віддалений IP-фільтр';

  @override
  String get adminRemoteIpFilterEntries => 'Віддалений IP-фільтр';

  @override
  String get adminCertificatePath => 'Шлях сертифіката';

  @override
  String get whitelist => 'Білий список';

  @override
  String get blacklist => 'Чорний список';

  @override
  String get notSet => 'Не встановлено';

  @override
  String get adminMetadataSaved => 'Метадані збережено';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Не вдалося завантажити метадані: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Не вдалося зберегти метадані: $error';
  }

  @override
  String get adminRefreshMetadata => 'Оновити метадані';

  @override
  String get recursive => 'рекурсивний';

  @override
  String get adminReplaceAllMetadata => 'Замінити всі метадані';

  @override
  String get adminReplaceAllImages => 'Замінити всі зображення';

  @override
  String get adminMetadataRefreshRequested =>
      'Надіслано запит на оновлення метаданих';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Не вдалося оновити метадані: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Віддалених збігів не знайдено';

  @override
  String get adminRemoteResults => 'Віддалені результати';

  @override
  String get adminRemoteMetadataApplied => 'Застосовано віддалені метадані';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Помилка віддаленого пошуку: $error';
  }

  @override
  String get adminUpdateContentType => 'Оновити тип вмісту';

  @override
  String get adminContentType => 'Тип вмісту';

  @override
  String get adminContentTypeUpdated => 'Оновлено тип вмісту';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Не вдалося оновити тип вмісту: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Не вдалося завантажити редактор метаданих';

  @override
  String get adminNoPeopleEntries => 'Немає записів людей';

  @override
  String get adminNoExternalIds => 'Немає зовнішніх ідентифікаторів';

  @override
  String adminImageUpdated(String imageType) {
    return 'Зображення $imageType оновлено';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Не вдалося завантажити зображення: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Непідтримуваний формат зображення';

  @override
  String get adminImageReadFailed => 'Не вдалося прочитати вибране зображення';

  @override
  String adminImageUploaded(String imageType) {
    return 'Зображення $imageType вивантажено';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Не вдалося вивантажити зображення: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Видалити зображення $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Зображення $imageType видалено';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Не вдалося видалити зображення: $error';
  }

  @override
  String get adminAllProviders => 'Всі провайдери';

  @override
  String get adminNoRemoteImages => 'Віддалених зображень не знайдено';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Не вдалося виявити тюнери: $error';
  }

  @override
  String get adminAddTuner => 'Додати тюнер';

  @override
  String get adminEditTuner => 'Редагувати тюнер';

  @override
  String get adminTunerTypeM3u => 'Тюнер M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Файл або URL';

  @override
  String get adminTunerIpAddress => 'IP-адреса тюнера';

  @override
  String get adminTunerFriendlyName => 'Зрозуміла назва';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Ліміт одночасних підключень';

  @override
  String get adminTunerCountHelp =>
      'Максимальна кількість потоків, які тюнер дозволяє одночасно. Установіть 0 для необмеженої кількості.';

  @override
  String get adminTunerFallbackBitrate =>
      'Резервний максимальний бітрейт потоку';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Імпортувати лише улюблені канали';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Дозволити апаратне транскодування';

  @override
  String get adminTunerAllowFmp4 => 'Дозволити контейнер транскодування fMP4';

  @override
  String get adminTunerAllowStreamSharing =>
      'Дозволити спільне використання потоку';

  @override
  String get adminTunerEnableStreamLooping => 'Увімкнути зациклення потоку';

  @override
  String get adminTunerIgnoreDts => 'Ігнорувати DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Читати вхідний потік із власною частотою кадрів';

  @override
  String get adminEditProvider => 'Редагувати постачальника';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Файл або URL';

  @override
  String get adminXmltvMoviePrefix => 'Префікс фільмів';

  @override
  String get adminXmltvMovieCategories => 'Категорії фільмів';

  @override
  String get adminXmltvCategoriesHelp =>
      'Розділяйте кілька категорій вертикальною рискою.';

  @override
  String get adminXmltvKidsCategories => 'Дитячі категорії';

  @override
  String get adminXmltvNewsCategories => 'Категорії новин';

  @override
  String get adminXmltvSportsCategories => 'Спортивні категорії';

  @override
  String get adminSdUsername => 'Ім\'я користувача';

  @override
  String get adminSdPassword => 'Пароль';

  @override
  String get adminSdCountry => 'Країна';

  @override
  String get adminSdCountrySelect => 'Виберіть країну';

  @override
  String get adminSdPostalCode => 'Поштовий індекс';

  @override
  String get adminSdGetListings => 'Отримати списки';

  @override
  String get adminSdListings => 'Списки';

  @override
  String get adminEnableAllTuners => 'Увімкнути всі тюнери';

  @override
  String get adminTunerType => 'Тип тюнера';

  @override
  String get adminTunerAdded => 'Додано тюнер';

  @override
  String adminTunerAddFailed(String error) {
    return 'Не вдалося додати тюнер: $error';
  }

  @override
  String get adminAddGuideProvider => 'Додати постачальника посібника';

  @override
  String get adminProviderType => 'Тип постачальника';

  @override
  String get adminProviderAdded => 'Провайдер доданий';

  @override
  String adminProviderAddFailed(String error) {
    return 'Не вдалося додати постачальника: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Не вдалося видалити тюнер: $error';
  }

  @override
  String get adminTunerResetRequested => 'Запит на скидання тюнера';

  @override
  String adminTunerResetFailed(String error) {
    return 'Не вдалося скинути тюнер: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Цей тип тюнера не підтримує скидання.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Не вдалося видалити постачальника: $error';
  }

  @override
  String get adminRecordingSettings => 'Налаштування запису';

  @override
  String get adminPrePadding => 'Попереднє доповнення (хвилини)';

  @override
  String get adminPostPadding => 'Доповнення (хвилини)';

  @override
  String get adminRecordingPath => 'Шлях запису';

  @override
  String get adminSeriesRecordingPath => 'Шлях запису серії';

  @override
  String get adminMovieRecordingPath => 'Шлях для запису фільмів';

  @override
  String get adminGuideDays => 'Кількість днів телепрограми';

  @override
  String get adminGuideDaysAuto => 'Автоматично';

  @override
  String adminGuideDaysValue(int days) {
    return '$days днів';
  }

  @override
  String get adminRecordingPostProcessor => 'Шлях до програми постобробки';

  @override
  String get adminRecordingPostProcessorArgs => 'Аргументи постобробника';

  @override
  String get adminSaveRecordingNfo => 'Зберігати метадані NFO для записів';

  @override
  String get adminSaveRecordingImages => 'Зберігати зображення записів';

  @override
  String get adminLiveTvSectionTiming => 'Час';

  @override
  String get adminLiveTvSectionPaths => 'Шляхи для записів';

  @override
  String get adminLiveTvSectionPostProcessing => 'Постобробка';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Дані телепрограми: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'Налаштування запису збережено';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Не вдалося зберегти налаштування: $error';
  }

  @override
  String get adminSetChannelMappings => 'Установити зіставлення каналів';

  @override
  String get adminMappingJson => 'Відображення JSON';

  @override
  String get adminMappingJsonHint =>
      'Приклад: відображення корисного навантаження JSON';

  @override
  String get adminChannelMappingsUpdated => 'Зіставлення каналів оновлено';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Не вдалося оновити зіставлення: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Не вдалося завантажити адміністрування Live TV';

  @override
  String get adminTunerDevices => 'Пристрої тюнера';

  @override
  String get adminNoTunerHosts => 'Немає налаштованих хостів тюнера';

  @override
  String get adminGuideProviders => 'Постачальники посібників';

  @override
  String get adminRefreshGuideData => 'Оновити дані телепрограми';

  @override
  String get adminGuideRefreshStarted =>
      'Оновлення даних телепрограми розпочато';

  @override
  String get adminGuideRefreshUnavailable =>
      'Завдання оновлення телепрограми недоступне на цьому сервері.';

  @override
  String get adminAddProvider => 'Додати постачальника';

  @override
  String get adminNoListingProviders =>
      'Немає налаштованих постачальників лістингу';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Шлях для записів: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Шлях для серіалів: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Запас на початку: $minutes хв';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Запас у кінці: $minutes хв';
  }

  @override
  String get adminTunerDiscovery => 'Відкриття тюнера';

  @override
  String get adminChannelMappings => 'Відображення каналів';

  @override
  String get adminNoDiscoveredTuners => 'Ще немає знайдених тюнерів';

  @override
  String get adminSettingsSaved => 'Налаштування збережено';

  @override
  String get adminBackupsNotAvailable =>
      'Резервне копіювання недоступне на цій версії сервера.';

  @override
  String get adminRestoreWarning1 =>
      'Під час відновлення ВСІ поточні дані сервера буде замінено даними резервної копії.';

  @override
  String get adminRestoreWarning2 =>
      'Поточні налаштування сервера, дані користувачів і бібліотеки буде перезаписано.';

  @override
  String get adminRestoreWarning3 =>
      'Після відновлення сервер перезавантажиться.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Відновити резервну копію $name зараз?';
  }

  @override
  String get adminRestoreRequested =>
      'Запит на відновлення. Перезапуск сервера може розірвати цей сеанс.';

  @override
  String get adminBackupsTitle => 'Резервні копії';

  @override
  String get adminUnknownDate => 'Невідома дата';

  @override
  String get adminUnnamedBackup => 'Безіменна резервна копія';

  @override
  String get adminLiveTvNotAvailable =>
      'Адміністрування прямого телебачення недоступне на цій версії сервера.';

  @override
  String get adminLiveTvTitle => 'Адміністрація прямого телебачення';

  @override
  String get adminApply => 'Застосувати';

  @override
  String get adminNotSet => 'Не встановлено';

  @override
  String get adminReset => 'Скинути';

  @override
  String get adminLogsTitle => 'Журнали сервера';

  @override
  String get adminLogsNewestFirst => 'Спочатку найновіші';

  @override
  String get adminLogsOldestFirst => 'Спочатку найстаріший';

  @override
  String get adminLogsJustNow => 'Просто зараз';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes хв тому';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours год тому';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days дн тому';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Не вдалося завантажити $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count збігів';
  }

  @override
  String get adminLogViewerNoMatches => 'Немає відповідних рядків';

  @override
  String get adminMetadataEditorTitle => 'Редактор метаданих';

  @override
  String get adminMetadataIdentify => 'Ідентифікувати';

  @override
  String get adminMetadataType => 'Тип';

  @override
  String get adminMetadataDetails => 'Подробиці';

  @override
  String get adminMetadataExternalIds => 'Зовнішні ідентифікатори';

  @override
  String get adminMetadataImages => 'Зображення';

  @override
  String get adminMetadataFieldTitle => 'Назва';

  @override
  String get adminMetadataFieldSortTitle => 'Назва сортування';

  @override
  String get adminMetadataFieldOriginalTitle => 'Оригінальна назва';

  @override
  String get adminMetadataFieldPremiereDate => 'Дата прем\'єри (РРРР-ММ-ДД)';

  @override
  String get adminMetadataFieldEndDate => 'Дата завершення (РРРР-ММ-ДД)';

  @override
  String get adminMetadataFieldProductionYear => 'Рік випуску';

  @override
  String get adminMetadataFieldOfficialRating => 'Офіційний рейтинг';

  @override
  String get adminMetadataFieldCommunityRating => 'Рейтинг спільноти';

  @override
  String get adminMetadataFieldCriticRating => 'Рейтинг критиків';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Слоган';

  @override
  String get adminMetadataFieldOverview => 'Огляд';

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
  String get adminMetadataGenres => 'Жанри';

  @override
  String get adminMetadataTags => 'Теги';

  @override
  String get adminMetadataStudios => 'Студії';

  @override
  String get adminMetadataPeople => 'люди';

  @override
  String get adminMetadataAddGenre => 'Додати жанр';

  @override
  String get adminMetadataAddTag => 'Додати тег';

  @override
  String get adminMetadataAddStudio => 'Додати студію';

  @override
  String get adminMetadataAddPerson => 'Додати особу';

  @override
  String get adminMetadataEditPerson => 'Редагувати особу';

  @override
  String get adminMetadataRole => 'Роль';

  @override
  String get adminMetadataImagePrimary => 'Первинний';

  @override
  String get adminMetadataImageBackdrop => 'Задник';

  @override
  String get adminMetadataImageLogo => 'логотип';

  @override
  String get adminMetadataImageBanner => 'банер';

  @override
  String get adminMetadataImageThumb => 'Великий палець';

  @override
  String get adminMetadataRecursive => 'рекурсивний';

  @override
  String get adminMetadataProvider => 'Провайдер';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Зображення $imageType оновлено';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Зображення $imageType вивантажено';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Зображення $imageType видалено';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Не вдалося завантажити зображення: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Не вдалося прочитати вибране зображення';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Не вдалося вивантажити зображення: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Видалити зображення $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Це видаляє поточне зображення з елемента.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Не вдалося видалити зображення: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Виберіть зображення $imageType';
  }

  @override
  String get adminMetadataUpload => 'Завантажити';

  @override
  String get adminMetadataUpdate => 'оновлення';

  @override
  String get adminMetadataRemoteImage => 'Віддалене зображення';

  @override
  String get adminPluginsInstalled => 'встановлено';

  @override
  String get adminPluginsCatalog => 'Каталог';

  @override
  String get adminPluginsActive => 'Активний';

  @override
  String get adminPluginsRestart => 'Перезапустіть';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Жоден плагін не відповідає вашому пошуку';

  @override
  String get adminPluginsNoneInstalled => 'Плагіни не встановлено';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Доступне оновлення: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Доступне оновлення';

  @override
  String get adminPluginsPendingRemoval =>
      'Очікує на видалення після перезапуску';

  @override
  String get adminPluginsChangesPending => 'Зміни очікують на перезапуск';

  @override
  String get adminPluginsEnable => 'Увімкнути';

  @override
  String get adminPluginsDisable => 'Вимкнути';

  @override
  String get adminPluginsInstallUpdate => 'Встановити оновлення';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Встановити оновлення (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Немає пакетів, що відповідають вашому запиту';

  @override
  String get adminPluginsCatalogEmpty => 'Немає доступних пакетів';

  @override
  String adminPluginsInstalling(String name) {
    return '«$name» встановлюється...';
  }

  @override
  String get adminPluginDetailExperimental => 'Експериментальна інтеграція';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Інтеграція налаштувань плагіна все ще експериментальна. Деякі поля чи макети можуть ще не відображатися належним чином.';

  @override
  String get adminPluginDetailToggle404 =>
      'Не вдалося перемкнути плагін. Сервер не може знайти цю версію плагіна. Спробуйте оновити плагіни, а потім повторіть спробу.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Не вдалося перемкнути плагін. Подробиці перевірте в журналах сервера.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Налаштування $name';
  }

  @override
  String get adminPluginDetailDetails => 'Подробиці';

  @override
  String get adminPluginDetailDeveloper => 'Розробник';

  @override
  String get adminPluginDetailRepository => 'Репозиторій';

  @override
  String get adminPluginDetailBundled => 'В комплекті';

  @override
  String get adminPluginDetailEnablePlugin => 'Увімкнути плагін';

  @override
  String get adminPluginDetailRestartRequired =>
      'Щоб зміни набули чинності, потрібно перезапустити сервер.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Цей плагін буде видалено після перезапуску сервера.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Цей плагін несправний і може не працювати належним чином.';

  @override
  String get adminPluginDetailNotSupported =>
      'Цей плагін не підтримується поточною версією сервера.';

  @override
  String get adminPluginDetailSuperseded =>
      'Цей плагін було замінено новішою версією.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Не вдалося завантажити репозиторії: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Видалити репозиторій';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Ви впевнені, що хочете видалити «$name»?';
  }

  @override
  String get adminReposRemove => 'Прибрати';

  @override
  String adminReposSaveFailed(String error) {
    return 'Не вдалося зберегти репозиторії: $error';
  }

  @override
  String get adminReposEmpty => 'Немає налаштованих репозиторіїв';

  @override
  String get adminReposEmptySubtitle =>
      'Додайте репозиторій для перегляду доступних плагінів';

  @override
  String get adminReposUnnamed => '(без імені)';

  @override
  String get adminReposEditTitle => 'Редагувати сховище';

  @override
  String get adminReposAddTitle => 'Додати репозиторій';

  @override
  String get adminReposUrl => 'URL-адреса сховища';

  @override
  String get adminReposNameHint => 'напр. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'Недійсний URL';

  @override
  String get adminGeneralSettingsTitle => 'Загальні налаштування';

  @override
  String get adminGeneralMetadataLanguage => 'Бажана мова метаданих';

  @override
  String get adminGeneralMetadataLanguageHint => 'напр. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Бажана країна метаданих';

  @override
  String get adminGeneralMetadataCountryHint => 'напр. США, Німеччина, Франція';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Паралельність сканування бібліотеки';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Ліміт паралельного кодування зображень';

  @override
  String get adminUnknownError => 'Невідома помилка';

  @override
  String get adminBrowse => 'переглядати';

  @override
  String get adminCloseBrowser => 'Закрити браузер';

  @override
  String get adminNetworkingTitle => 'Мережа';

  @override
  String get adminNetworkingRestartWarning =>
      'Зміни мережевих налаштувань можуть потребувати перезапуску сервера.';

  @override
  String get adminNetworkingRemoteAccess => 'Увімкнути віддалений доступ';

  @override
  String get adminNetworkingPorts => 'Порти';

  @override
  String get adminNetworkingHttpPort => 'порт HTTP';

  @override
  String get adminNetworkingHttpsPort => 'Порт HTTPS';

  @override
  String get adminNetworkingEnableHttps => 'Увімкніть HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Локальна мережа';

  @override
  String get adminNetworkingLocalAddresses => 'Адреси локальної мережі';

  @override
  String get adminNetworkingAddressHint => 'напр. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Відомі проксі';

  @override
  String get adminNetworkingProxyHint => 'напр. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Білий список';

  @override
  String get adminNetworkingBlacklist => 'Чорний список';

  @override
  String get adminNetworkingAddEntry => 'Додати запис';

  @override
  String get adminBrandingTitle => 'брендинг';

  @override
  String get adminBrandingLoginDisclaimer => 'Відмова від входу';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML, що відображається під формою входу';

  @override
  String get adminBrandingCustomCss => 'Спеціальний CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Спеціальний CSS, застосований до веб-інтерфейсу';

  @override
  String get adminBrandingEnableSplash => 'Увімкнути заставку';

  @override
  String get adminBrandingSplashUpload => 'Вивантажити зображення';

  @override
  String get adminBrandingSplashUploaded => 'Заставку оновлено';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Не вдалося вивантажити заставку';

  @override
  String get adminBrandingSplashDeleted => 'Заставку видалено';

  @override
  String get adminBrandingNoSplash => 'Немає власної заставки';

  @override
  String get adminPlaybackHwAccel => 'Апаратне прискорення';

  @override
  String get adminPlaybackHwAccelLabel => 'Апаратне прискорення';

  @override
  String get adminPlaybackEnableHwEncoding => 'Увімкнути апаратне кодування';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Увімкнути апаратне декодування для:';

  @override
  String get adminPlaybackQsvDevice => 'Пристрій QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'Увімкнути покращений декодер NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Віддавати перевагу системному апаратному декодеру';

  @override
  String get adminPlaybackColorDepth =>
      'Глибина кольору апаратного декодування';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-бітне декодування HEVC';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-бітне декодування VP9';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      '8/10-бітне декодування HEVC RExt';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      '12-бітне декодування HEVC RExt';

  @override
  String get adminPlaybackHwEncodingSection => 'Апаратне кодування';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Дозволити кодування HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Дозволити кодування AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Увімкнути енергоощадний кодер Intel H.264';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Увімкнути енергоощадний кодер Intel HEVC';

  @override
  String get adminPlaybackToneMapping => 'Тональне відображення';

  @override
  String get adminPlaybackEnableTonemapping =>
      'Увімкнути тональне відображення';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Увімкнути тональне відображення VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Увімкнути тональне відображення VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Алгоритм тонального відображення';

  @override
  String get adminPlaybackTonemappingMode => 'Режим тонального відображення';

  @override
  String get adminPlaybackTonemappingRange =>
      'Діапазон тонального відображення';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Знебарвлення тонального відображення';

  @override
  String get adminPlaybackTonemappingPeak => 'Пік тонального відображення';

  @override
  String get adminPlaybackTonemappingParam =>
      'Параметр тонального відображення';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Яскравість тонального відображення VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Контрастність тонального відображення VPP';

  @override
  String get adminPlaybackPresetsQuality => 'Пресети та якість';

  @override
  String get adminPlaybackEncoderPreset => 'Пресет кодера';

  @override
  String get adminPlaybackH264Crf => 'CRF кодування H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF кодування H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Метод деінтерлейсингу';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Подвоювати частоту кадрів під час деінтерлейсингу';

  @override
  String get adminPlaybackAudioSection => 'Аудіо';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'Увімкнути кодування аудіо зі змінним бітрейтом (VBR)';

  @override
  String get adminPlaybackDownmixBoost => 'Підсилення при мікшуванні аудіо';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Алгоритм мікшування в стерео';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Максимальний розмір черги мультиплексування';

  @override
  String get adminPlaybackAutoOption => 'Авто';

  @override
  String get adminPlaybackEncoding => 'Кодування';

  @override
  String get adminPlaybackEncodingThreads => 'Кодування потоків';

  @override
  String get adminPlaybackFallbackFont => 'Увімкнути резервний шрифт';

  @override
  String get adminPlaybackFallbackFontPath => 'Резервний шлях шрифту';

  @override
  String get adminPlaybackStreaming => 'Потокове передавання';

  @override
  String get adminResumeVideo => 'відео';

  @override
  String get adminResumeAudiobooks => 'Аудіокниги';

  @override
  String get adminResumeMinAudiobookPct =>
      'Мінімальний відсоток резюме аудіокниги';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Максимальний відсоток відновлення аудіокниги';

  @override
  String get adminStreamingBitrateLimit =>
      'Ліміт бітрейту віддаленого клієнта (Мбіт/с)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Залиште порожнім або 0 для необмеженого';

  @override
  String get adminTrickplayHwAccel => 'Увімкніть апаратне прискорення';

  @override
  String get adminTrickplayHwEncoding => 'Увімкнути апаратне кодування';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Увімкнути вилучення лише ключових кадрів';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'Швидше, але нижча точність';

  @override
  String get adminTrickplayNonBlocking => 'Неблокування';

  @override
  String get adminTrickplayBlocking => 'Блокування';

  @override
  String get adminTrickplayPriorityHigh => 'Високий';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Вище норми';

  @override
  String get adminTrickplayPriorityNormal => 'нормальний';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Нижче норми';

  @override
  String get adminTrickplayPriorityIdle => 'Бездіяльність';

  @override
  String get adminTrickplayImageSettings => 'Налаштування зображення';

  @override
  String get adminTrickplayInterval => 'Інтервал (мс)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Як часто знімати кадри';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Ширина пікселів, розділених комами (наприклад, 320)';

  @override
  String get adminTrickplayQuality => 'якість';

  @override
  String get adminTrickplayQScale => 'Шкала якості';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Менші значення = краща якість, більші файли';

  @override
  String get adminTrickplayJpegQuality => 'Якість JPEG';

  @override
  String get adminTrickplayProcessing => 'Обробка';

  @override
  String get adminTasksEmpty => 'Запланованих завдань не знайдено';

  @override
  String get adminTasksNoFilterMatch =>
      'Жодне завдання не відповідає поточному фільтру';

  @override
  String get adminTaskCancelling => 'Скасування...';

  @override
  String get adminTaskRunning => 'Біг...';

  @override
  String get adminTaskNeverRun => 'Ніколи не бігайте';

  @override
  String get adminTaskStop => 'Зупинити';

  @override
  String get adminRunningTasks => 'Активні завдання';

  @override
  String get adminTaskRun => 'бігти';

  @override
  String get adminTaskDetailLastExecution => 'Остання страта';

  @override
  String get adminTaskDetailStarted => 'розпочато';

  @override
  String get adminTaskDetailEnded => 'Завершено';

  @override
  String get adminTaskDetailDuration => 'Тривалість';

  @override
  String get adminTaskDetailErrorLabel => 'Помилка:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Щодня в $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Кожен $day о $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Кожен $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'При запуску програми';

  @override
  String get adminTaskTriggerTypeDaily => 'Щодня';

  @override
  String get adminTaskTriggerTypeWeekly => 'Щотижня';

  @override
  String get adminTaskTriggerTypeInterval => 'На інтервалі';

  @override
  String get adminTaskTriggerIntervalLabel => 'Інтервал';

  @override
  String get adminTaskTriggerEveryHour => 'Щогодини';

  @override
  String get adminTaskTriggerEvery6Hours => 'Кожні 6 годин';

  @override
  String get adminTaskTriggerEvery12Hours => 'Кожні 12 годин';

  @override
  String get adminTaskTriggerEvery24Hours => 'Кожні 24 години';

  @override
  String get adminTaskTriggerEvery2Days => 'Кожні 2 дні';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count години',
      many: '$count годин',
      few: '$count години',
      one: '$count година',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'час';

  @override
  String get adminTaskTriggerNoLimit => 'Без обмежень';

  @override
  String get adminActivityJustNow => 'Просто зараз';

  @override
  String get adminActivityLastHour => 'Остання година';

  @override
  String get adminActivityToday => 'Сьогодні';

  @override
  String get adminActivityYesterday => 'вчора';

  @override
  String get adminActivityOlder => 'Старший';

  @override
  String adminActivityDaysAgo(int days) {
    return '$daysдн. тому';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hoursгод тому';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutesхв тому';
  }

  @override
  String get adminActivityNow => 'тепер';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes хв';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours год';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days дн';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day.$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Налаштуйте створення зображень Trickplay для ескізів попереднього перегляду під час перемотування.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Загальнодоступний порт HTTPS';

  @override
  String get adminNetworkingBaseUrl => 'Базовий URL';

  @override
  String get adminNetworkingBaseUrlHint => 'напр. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Публічний порт HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Вимагати HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Перенаправляти всі віддалені запити на HTTPS. Не діє, якщо сервер не має дійсного сертифіката.';

  @override
  String get adminNetworkingCertPassword => 'Пароль сертифіката';

  @override
  String get adminNetworkingIpSettings => 'Налаштування IP';

  @override
  String get adminNetworkingEnableIpv4 => 'Увімкнути IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Увімкнути IPv6';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Увімкнути автоматичне зіставлення портів';

  @override
  String get adminNetworkingLocalSubnets => 'Мережі LAN';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Список IP-адрес або підмереж CIDR, розділених комами чи новими рядками, які вважаються локальною мережею.';

  @override
  String get adminNetworkingPublishedUris => 'Опубліковані URI сервера';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Зіставте підмережу або адресу з опублікованою URL-адресою, напр. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Шлях сертифіката';

  @override
  String get adminNetworkingRemoteIpFilter => 'Віддалений IP-фільтр';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Віддалений IP-фільтр';

  @override
  String get adminPlaybackVaapiDevice => 'Пристрій VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = автоматичний';

  @override
  String get adminPlaybackTranscodeTempPath => 'Тимчасовий шлях перекодування';

  @override
  String get adminPlaybackSegmentDeletion => 'Дозволити видалення сегмента';

  @override
  String get adminPlaybackSegmentKeep => 'Тримання сегмента (секунди)';

  @override
  String get adminPlaybackThrottleBuffering =>
      'Буферізація дросельної заслінки';

  @override
  String get adminPlaybackThrottleDelay => 'Затримка тротлінгу (секунди)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Дозволити витягування субтитрів на льоту';

  @override
  String get adminResumeMinPct => 'Мінімальний відсоток резюме';

  @override
  String get adminResumeMinPctSubtitle =>
      'Вміст має бути відтворено понад цей відсоток, щоб зберегти прогрес';

  @override
  String get adminResumeMaxPct => 'Максимальний відсоток резюме';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Вміст вважається повністю відтвореним після цього відсотка';

  @override
  String get adminResumeMinDuration =>
      'Мінімальна тривалість відновлення (секунди)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Елементи, коротші за цей, не можна відновити';

  @override
  String get adminTrickplayScanBehavior => 'Поведінка сканування';

  @override
  String get adminTrickplayProcessPriority => 'Пріоритет процесу';

  @override
  String get adminTrickplayTileWidth => 'Ширина плитки';

  @override
  String get adminTrickplayTileHeight => 'Висота плитки';

  @override
  String get adminTrickplayProcessThreads => 'Обробляти потоки';

  @override
  String get adminTrickplayWidthResolutions => 'Роздільна здатність по ширині';

  @override
  String get adminMetadataDefault => 'За замовчуванням';

  @override
  String get adminMetadataContentTypeUpdated => 'Оновлено тип вмісту';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Не вдалося оновити тип вмісту: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Поріг повільної реакції (мс)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Увімкнути попередження про повільну відповідь';

  @override
  String get adminGeneralQuickConnect => 'Увімкнути Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Сервер';

  @override
  String get adminGeneralSectionMetadata => 'Метадані';

  @override
  String get adminGeneralSectionPaths => 'Шляхи';

  @override
  String get adminGeneralSectionPerformance => 'Продуктивність';

  @override
  String get adminGeneralCachePath => 'Шлях до кешу';

  @override
  String get adminGeneralMetadataPath => 'Шлях метаданих';

  @override
  String get adminGeneralServerName => 'Ім\'я сервера';

  @override
  String get adminGeneralDisplayLanguage => 'Бажана мова відображення';

  @override
  String get adminSettingsLoadFailed => 'Не вдалося завантажити налаштування';

  @override
  String get adminDiscover => 'Відкрийте для себе';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Не вдалося оновити зіставлення: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Ліміт часу: $duration';
  }

  @override
  String get folders => 'Папки';

  @override
  String get libraries => 'Медіатеки';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay вимкнено';

  @override
  String get syncPlayDisabledMessage =>
      'Увімкніть SyncPlay у налаштуваннях, щоб використовувати синхронізоване відтворення.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Сервер не підтримується';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'Для SyncPlay потрібен сервер Jellyfin. Поточний сервер не підтримує це.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Група';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay група';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# учасника',
      many: '# учасників',
      few: '# учасники',
      one: '# учасник',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ігнорувати очікування';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Не затримуйте групу, поки цей пристрій буферизується';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Продовжуйте локально, не чекаючи повільних учасників';

  @override
  String get syncPlayRepeat => 'Повторіть';

  @override
  String get syncPlayRepeatOne => 'Один';

  @override
  String get syncPlayShuffleModeShuffled => 'Перетасували';

  @override
  String get syncPlayShuffleModeSorted => 'Відсортовано';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Синхронізувати поточну чергу відтворення';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Замініть групову чергу тим, що відтворюється локально';

  @override
  String get syncPlayLeaveGroup => 'Вийти з групи';

  @override
  String get syncPlayGroupQueue => 'Групова черга';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Товар $index';
  }

  @override
  String get syncPlayPlayNow => 'Грайте зараз';

  @override
  String get syncPlayCreateNewGroup => 'Створіть нову групу';

  @override
  String get syncPlayGroupName => 'Назва групи';

  @override
  String get syncPlayDefaultGroupName => 'Моя SyncPlay група';

  @override
  String get syncPlayCreateGroup => 'Створити групу';

  @override
  String get syncPlayAvailableGroups => 'Доступні групи';

  @override
  String get syncPlayNoGroupsAvailable => 'Немає доступних груп';

  @override
  String get syncPlayJoinGroupQuestion => 'Приєднатися до групи SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Приєднання до групи SyncPlay може замінити вашу поточну чергу відтворення. Продовжити?';

  @override
  String get syncPlayJoin => 'Приєднуйтесь';

  @override
  String get syncPlayStateIdle => 'Бездіяльність';

  @override
  String get syncPlayStateWaiting => 'Очікування';

  @override
  String get syncPlayStatePaused => 'Призупинено';

  @override
  String get syncPlayStatePlaying => 'Граючи';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName приєднався до групи SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName залишив групу SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay доступ заборонено';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Ви не маєте доступу до одного або кількох елементів у цій SyncPlay групі. Попросіть власника групи перевірити дозволи бібліотеки або вибрати іншу чергу.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Синхронізація відтворення з $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Голосовий пошук недоступний.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Відео не запустилося';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Це відео Dolby Vision не запустилося на цьому пристрої. Спробувати ще раз із версією, підготовленою для цього пристрою?';

  @override
  String get retryWithTranscode => 'Відтворити сумісну версію';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Не підтримується';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Цей пристрій не може показувати Dolby Vision напряму. Увімкніть відео в HDR10 або відтворіть версію, підготовлену для цього пристрою.';

  @override
  String get rememberMyChoice => 'Запам\'ятай мій вибір';

  @override
  String get playHdr10Fallback => 'Відтворити HDR10 запасний варіант';

  @override
  String get requestTranscode => 'Відтворити сумісну версію';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'виявлено # рядка',
      many: 'виявлено # рядків',
      few: 'виявлено # рядки',
      one: 'виявлено # рядок',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Переглянути всі';

  @override
  String get noItems => 'Немає елементів';

  @override
  String get switchUser => 'Змінити користувача';

  @override
  String get remoteControl => 'Пульт дистанційного керування';

  @override
  String get mediaBarLoading => 'Завантаження мультимедійної панелі...';

  @override
  String get mediaBarError => 'Не вдалося завантажити мультимедійну панель';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Підключено до Інтернету, але поточний сервер недоступний.';

  @override
  String get offlineNoInternet =>
      'Ви офлайн. Доступний лише завантажений вміст.';

  @override
  String get offlineFileNotAvailable => 'Файл недоступний';

  @override
  String get offlineSwitchServer => 'Змінити сервер';

  @override
  String get offlineSavedMedia => 'Збережені медіа';

  @override
  String get offlineBannerTitle => 'Ви офлайн';

  @override
  String get offlineBannerSubtitle => 'Показуємо ваші завантаження';

  @override
  String get offlineBannerAction => 'Завантаження';

  @override
  String get serverUnreachableBannerTitle =>
      'Не вдається зв\'язатися з вашим сервером';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Відтворюємо із завантажень, доки він не повернеться';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Віддалене відтворення';

  @override
  String castControlFailed(String error) {
    return 'Помилка керування трансляцією: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Елементи керування';
  }

  @override
  String get castDeviceVolume => 'Гучність пристрою';

  @override
  String get castVolumeUnavailable => 'Недоступний';

  @override
  String castStopKind(String kind) {
    return 'Зупинити $kind';
  }

  @override
  String get audioLabel => 'Аудіо';

  @override
  String get subtitlesLabel => 'Субтитри';

  @override
  String get pinConfirmTitle => 'Підтвердьте PIN-код';

  @override
  String get pinSetTitle => 'Встановити PIN-код';

  @override
  String get pinEnterTitle => 'Введіть PIN-код';

  @override
  String get pinReenterToConfirm =>
      'Повторно введіть PIN-код для підтвердження';

  @override
  String pinEnterNDigit(int length) {
    return 'Введіть $length-значний PIN-код';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Введіть свій $length-значний PIN-код';
  }

  @override
  String get pinIncorrect => 'Неправильний PIN-код';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'PIN-коди не збігаються';

  @override
  String get pinForgot => 'Забули PIN-код?';

  @override
  String get pinClear => 'Очистити';

  @override
  String get pinBackspace => 'Стерти';

  @override
  String get quickConnectAuthorized => 'Запит Quick Connect авторизовано.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Код Quick Connect недійсний або термін його дії минув.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect не підтримується на цьому сервері.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Не вдалося авторизувати код Quick Connect.';

  @override
  String get quickConnectDisabled => 'Quick Connect вимкнено на цьому сервері.';

  @override
  String get quickConnectForbidden =>
      'Ваш обліковий запис не може авторизувати цей запит Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Код Quick Connect не знайдено. Спробуйте новий код.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Помилка Quick Connect: $message';
  }

  @override
  String get quickConnectEnterCode => 'Введіть код';

  @override
  String get quickConnectAuthorize => 'Авторизувати';

  @override
  String remoteCommandFailed(String error) {
    return 'Помилка команди: $error';
  }

  @override
  String get remoteControlTitle => 'Пульт дистанційного керування';

  @override
  String get remoteFailedToLoadSessions => 'Не вдалося завантажити сеанси';

  @override
  String get remoteNoSessions => 'Немає контрольованих сеансів';

  @override
  String get remoteStartPlayback => 'Почніть відтворення на іншому пристрої';

  @override
  String get unknownUser => 'Невідомий';

  @override
  String get unknownItem => 'Невідомий';

  @override
  String get remoteNothingPlaying => 'У цьому сеансі нічого не відтворюється';

  @override
  String get castingStarted => 'Трансляцію розпочато на вибраному пристрої';

  @override
  String castingFailed(String error) {
    return 'Не вдалося почати трансляцію: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices =>
      'Немає доступних віддалених пристроїв для відтворення.';

  @override
  String get noRemoteDevicesIos =>
      'Немає доступних віддалених пристроїв для відтворення.\n\nВ iOS цілі AirPlay можуть бути недоступні в симуляторі.';

  @override
  String get trackActionPlayNext => 'Грати далі';

  @override
  String get trackActionAddToQueue => 'Додати в чергу';

  @override
  String get trackActionAddToPlaylist => 'Додати до списку відтворення';

  @override
  String get trackActionCancelDownload => 'Скасувати завантаження';

  @override
  String get trackActionDeleteFromPlaylist => 'Видалити зі списку відтворення';

  @override
  String get trackActionMoveUp => 'Рух вгору';

  @override
  String get trackActionMoveDown => 'Рух вниз';

  @override
  String get trackActionRemoveFromFavorites => 'Видалити з вибраного';

  @override
  String get trackActionAddToFavorites => 'Додати в обране';

  @override
  String get trackActionGoToAlbum => 'Перейдіть до альбому';

  @override
  String get trackActionGoToArtist => 'Перейдіть до Виконавця';

  @override
  String trackActionDownloading(String name) {
    return 'Завантаження $name...';
  }

  @override
  String get trackActionDeletedFile => 'Завантажений файл видалено';

  @override
  String get trackActionDeleteFileFailed =>
      'Не вдалося видалити завантажений файл';

  @override
  String get shuffleBy => 'Перемішати за';

  @override
  String get shuffleSelectLibrary => 'Виберіть Бібліотека';

  @override
  String get shuffleSelectGenre => 'Виберіть Жанр';

  @override
  String get shuffleLibrary => 'Медіатека';

  @override
  String get shuffleGenre => 'Жанр';

  @override
  String get shuffleNoLibraries => 'Немає доступних сумісних бібліотек.';

  @override
  String get shuffleNoGenres =>
      'Не знайдено жанрів для цього режиму перемішування.';

  @override
  String get posterDisplayTitle => 'Дисплей';

  @override
  String get posterImageType => 'Тип зображення';

  @override
  String get imageTypePoster => 'Плакат';

  @override
  String get imageTypeThumbnail => 'Мініатюра';

  @override
  String get imageTypeBanner => 'банер';

  @override
  String get playlistAddFailed => 'Не вдалося додати до списку відтворення';

  @override
  String get playlistCreateFailed => 'Не вдалося створити список відтворення';

  @override
  String get playlistNew => 'Новий список відтворення';

  @override
  String get playlistCreate => 'Створити';

  @override
  String get playlistCreateNew => 'Створити новий список відтворення';

  @override
  String get playlistNoneFound => 'Списків відтворення не знайдено';

  @override
  String get addToPlaylist => 'Додати до списку відтворення';

  @override
  String get lyricsNotAvailable => 'Тексти пісень відсутні';

  @override
  String get upNext => 'Далі';

  @override
  String get playNext => 'Грати далі';

  @override
  String get stillWatchingContent =>
      'Відтворення призупинено. Ви все ще дивитесь?';

  @override
  String get stillWatchingStop => 'Зупинити';

  @override
  String get stillWatchingContinue => 'Продовжити';

  @override
  String skipSegment(String segment) {
    return 'Пропустити $segment';
  }

  @override
  String get liveTv => 'Пряме телебачення';

  @override
  String get continueWatchingAndNextUp => 'Продовжити перегляд і далі';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Завантаження $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Завантаження $fileName';
  }

  @override
  String get nextEpisode => 'Наступний епізод';

  @override
  String get moreFromThisSeason => 'Більше з цього сезону';

  @override
  String get playerTooltipPlaybackSpeed => 'Швидкість відтворення';

  @override
  String get playerTooltipCastControls => 'Елементи керування трансляцією';

  @override
  String get playerTooltipPlaybackQuality => 'Бітрейт';

  @override
  String get playerTooltipEnterFullscreen => 'Перейти в повноекранний режим';

  @override
  String get playerTooltipExitFullscreen => 'Вийти з повноекранного режиму';

  @override
  String get playerTooltipFloatOnTop => 'Поплавок зверху';

  @override
  String get playerTooltipExitFloatOnTop => 'Вимкнути плаваючу поверхню';

  @override
  String get playerTooltipLockLandscape => 'Замок пейзаж';

  @override
  String get playerTooltipUnlockOrientation => 'Дозволити обертання';

  @override
  String get playerTooltipPrevious => 'Попередній';

  @override
  String get playerTooltipSeekBack => 'Шукати назад';

  @override
  String get playerTooltipSeekForward => 'Шукати вперед';

  @override
  String get contextMenuMarkWatched => 'Позначити як переглянуте';

  @override
  String get contextMenuMarkUnwatched => 'Позначити як непереглянуте';

  @override
  String get contextMenuAddToFavorites => 'Додати в обране';

  @override
  String get contextMenuRemoveFromFavorites => 'Видалити з вибраного';

  @override
  String get contextMenuGoToSeries => 'Перейдіть до серії';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Приховати з «Продовжити перегляд»';

  @override
  String get contextMenuHideFromNextUp => 'Приховати з «Далі»';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Додати до колекції';

  @override
  String get settingsAdministrationSubtitle =>
      'Доступ до панелі адміністрування сервера';

  @override
  String get settingsAccountSecurity => 'Обліковий запис і безпека';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Автентифікація, PIN-код і батьківський контроль';

  @override
  String get settingsPersonalization => 'Персоналізація';

  @override
  String get settingsPersonalizationSubtitle =>
      'Видимість теми, навігації, домашніх рядків і бібліотеки';

  @override
  String get settingsDynamicContent => 'Динамічний вміст';

  @override
  String get settingsDynamicContentSubtitle =>
      'Медіапанель і візуальні накладки';

  @override
  String get settingsPlaybackSyncplay => 'Відтворення та SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Налаштування аудіо/відео, субтитри, завантаження та елементи керування SyncPlay';

  @override
  String get settingsIntegrationsSubtitle =>
      'Синхронізація налаштувань, «Відкрийте для себе», рейтинги тощо';

  @override
  String get settingsAboutSubtitle =>
      'Версія програми, юридична інформація та кредити';

  @override
  String get settingsAuthenticationSection => 'АВТЕНТИФІКАЦІЯ';

  @override
  String get settingsSortServersBy => 'Сортувати сервери за';

  @override
  String get settingsLastUsed => 'Останнє використання';

  @override
  String get settingsAlphabetical => 'Алфавітний';

  @override
  String get settingsConnectionSection => 'ПІДКЛЮЧЕННЯ';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Дозволити самопідписані сертифікати';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Довіряти серверам із самопідписаними сертифікатами TLS або сертифікатами приватного ЦС. Вмикайте лише для серверів, які ви контролюєте. Це вимикає перевірку сертифікатів для всіх підключень.';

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
  String get settingsPrivacyAndSafetySection => 'КОНФІДЕНЦІЙНІСТЬ ТА БЕЗПЕКА';

  @override
  String get settingsBlockedRatings => 'Заблоковані рейтинги';

  @override
  String get settingsGeneralStyle => 'Загальний стиль';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Тематичні акценти, фони, індикатори спостереження та тематична музика';

  @override
  String get settingsDetailsScreen => 'Екран деталей';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Стиль, розмиття тла та поведінка вкладок';

  @override
  String get settingsHomePage => 'Домашня сторінка';

  @override
  String get settingsHomePageSubtitle =>
      'Розділи, типи зображень, накладання та попередній перегляд медіа';

  @override
  String get settingsLibrariesSubtitle =>
      'Видимість бібліотеки, перегляд папок і багатосерверна поведінка';

  @override
  String get settingsTwentyFourHourClock => '24-годинний формат';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Використовуйте 24-годинний формат часу всюди, де відображається годинник';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Показати кнопку перемішування на панелі навігації';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Показати кнопку жанрів на панелі навігації';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Показати кнопку вибраного на панелі навігації';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Показати кнопку бібліотек на панелі навігації';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Показувати кнопку «Відкрийте для себе» на панелі навігації';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Завжди показувати текстові підписи у верхній панелі навігації';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Перемикання видимості домашньої сторінки для кожної бібліотеки. Перезапустіть Moon TV, щоб зміни набули чинності.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Медіапанель і локальні попередній перегляд';

  @override
  String get settingsVisualOverlays => 'Візуальні накладення';

  @override
  String get settingsSeasonalSurprise => 'Сезонний сюрприз';

  @override
  String get settingsMetadataAndRatings => 'Метадані та рейтинги';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase забезпечує інтеграцію на стороні сервера, включаючи додаткові джерела оцінок, запити через «Відкрийте для себе» і синхронізовані налаштування.';

  @override
  String get settingsOfflineDownloads => 'Офлайн-завантаження';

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
  String get settingsHigh => 'Високий';

  @override
  String get settingsLow => 'Низький';

  @override
  String get settingsCustomPath => 'Спеціальний шлях';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Введіть шлях до папки для завантаження';

  @override
  String get settingsConcurrentDownloads => 'Паралельні завантаження';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Максимальна кількість елементів для одночасного завантаження.';

  @override
  String get settingsAppInfo => 'ІНФОРМАЦІЯ ПРО ДОДАТОК';

  @override
  String get settingsJoinDiscord => 'Приєднуйтесь до Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Спілкуйтеся зі спільнотою';

  @override
  String get settingsJoinTheDiscord => 'Приєднуйтесь до Discord';

  @override
  String get settingsSupportMoonfin => 'Підтримка Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle => 'Пригостіть розробника кавою';

  @override
  String get settingsLegal => 'ЮРИДИЧНИЙ';

  @override
  String get settingsLicenses => 'Ліцензії';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Повідомлення про ліцензію на відкрите програмне забезпечення';

  @override
  String get settingsPrivacyPolicy => 'Політика конфіденційності';

  @override
  String get settingsPrivacyPolicySubtitle => 'Як Moon TV обробляє ваші дані';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Перевірте наявність оновлень';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Перевірте останню версію Moon TV';

  @override
  String get settingsPoweredByFlutter => 'Технологія Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# ліцензійного повідомлення',
      many: '# ліцензійних повідомлень',
      few: '# ліцензійні повідомлення',
      one: '# ліцензійне повідомлення',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Перемішати фільтр типу вмісту';

  @override
  String get settingsVideoPlaybackPreferences => 'Параметри відтворення відео';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Основний механізм обробки відео та налаштування якості потокового передавання';

  @override
  String get settingsAudioPreferences => 'Параметри звуку';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Параметри звукових доріжок, обробки та пропуску';

  @override
  String get settingsAutomationAndQueue => 'Автоматизація та черга';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Автоматичне відтворення та секвенування';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Якість завантаження, обмеження пам’яті та розмір черги';

  @override
  String get settingsSyncplaySubtitle =>
      'Логіка синхронізації для групових сеансів';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Спеціалізовані функції гравця. Використовуйте з обережністю, оскільки деякі параметри можуть спричинити проблеми з відтворенням';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Пропустити введення та завершення?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Відлік медіасегментів';

  @override
  String get settingsProgressBar => 'Смуга прогресу';

  @override
  String get settingsTimer => 'Таймер';

  @override
  String get settingsBoth => 'Обидва';

  @override
  String get settingsNone => 'Немає';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Підказка користувача';

  @override
  String get settingsSkip => 'Пропустити';

  @override
  String get settingsDoNothing => 'Нічого не робити';

  @override
  String get settingsMaxBitrateDescription =>
      'Обмежте бітрейт потокової передачі. Усе, що перевищує цю межу, буде перетворено під неї.';

  @override
  String get settingsMaxResolutionDescription =>
      'Обмежте максимальну роздільну здатність, яку запитуватиме плеєр. Усе чіткіше буде перетворено до цієї роздільної здатності.';

  @override
  String get settingsPlayerZoomDescription =>
      'Як масштабувати відео, щоб воно відповідало розміру екрана.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Система відтворення (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Виберіть механізм відтворення за умовчанням на пристроях Android TV. Зміни застосовуються до наступного сеансу відтворення.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (рекомендовано)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (застаріле)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Запасний варіант';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Поведінка заголовків Dolby Vision на пристроях без декодування Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Запитуйте кожного разу';

  @override
  String get settingsPreferHdr10Fallback =>
      'Віддайте перевагу резервному варіанту HDR10';

  @override
  String get settingsPreferServerTranscode =>
      'Віддавати перевагу сумісній версії';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Профіль 7 Пряма гра';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Контролює, чи повинні потоки рівня покращення Dolby Vision направляти відтворення.';

  @override
  String get settingsAutoAftkrtEnabled => 'Автоматично (увімкнено AFTKRT)';

  @override
  String get settingsEnabledOnThisDevice => 'Увімкнено на цьому пристрої';

  @override
  String get settingsDisabledPreferTranscode =>
      'Вимкнено (бажано перекодувати)';

  @override
  String get settingsResumeRewindDescription =>
      'На скільки секунд слід перемотати назад під час відновлення відтворення (зі сторінки «Продовжити перегляд» або сторінки медіафайлу)?';

  @override
  String get settingsUnpauseRewindDescription =>
      'На скільки секунд потрібно перемотати назад при відновленні відтворення після натискання кнопки паузи?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Через скільки секунд повернутися назад після натискання кнопки перемотування.';

  @override
  String get settingsOneSecond => '1 секунда';

  @override
  String get settingsThreeSeconds => '3 секунди';

  @override
  String get settingsFortyFiveSeconds => '45 секунд';

  @override
  String get settingsSixtySeconds => '60 секунд';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Скільки секунд потрібно перейти вперед після натискання кнопки швидкого переходу вперед.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 на зовнішній декодер';

  @override
  String get settingsCinemaMode => 'Режим кіно';

  @override
  String get settingsCinemaModeSubtitle =>
      'Відтворюйте трейлери/попередні ролики перед головною функцією';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Розширено показує повну картку з обкладинкою епізоду та описом. Мінімальний показує компактне накладання зворотного відліку. Вимкнено повністю приховує підказку.';

  @override
  String get settingsShort => 'Короткий';

  @override
  String get settingsLong => 'довгий';

  @override
  String get settingsVeryLong => 'Дуже довго';

  @override
  String get settingsVideoStartDelay => 'Затримка запуску відео';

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
  String get settingsLiveTvDirect => 'Пряме ТБ';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Увімкніть пряме відтворення для прямого телебачення';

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
  String get settingsOpenGroups => 'Відкрийте групи';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Створюйте SyncPlay групи, приєднуйтеся до них або керуйте ними';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Увімкнено';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Увімкнути функції групового перегляду';

  @override
  String get settingsSyncplayButton => 'SyncPlay Кнопка';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Показати кнопку SyncPlay на панелі навігації';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Розширене виправлення';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Увімкнути детальну логіку синхронізації';

  @override
  String get settingsSyncplaySyncCorrection => 'Корекція синхронізації';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Автоматично налаштовуйте відтворення, щоб підтримувати синхронізацію';

  @override
  String get settingsSyncplaySpeedToSync => 'Швидкість синхронізації';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Використовуйте регулювання швидкості відтворення для синхронізації';

  @override
  String get settingsSyncplaySkipToSync => 'Перейти до синхронізації';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Використовуйте пошук для синхронізації';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Мінімальна затримка швидкості';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Затримка максимальної швидкості';

  @override
  String get settingsSyncplaySpeedDuration => 'Швидкість Тривалість';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Мінімальна затримка пропуску';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Додаткове зміщення';

  @override
  String get onNow => 'Зараз';

  @override
  String get collections => 'Колекції';

  @override
  String get lastPlayed => 'Остання гра';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Останні $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Нещодавно вийшло: $libraryName';
  }

  @override
  String get autoplayNextEpisode =>
      'Автоматичне відтворення наступного епізоду';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Автоматично відтворювати наступний епізод, коли він доступний.';

  @override
  String get skipSilenceTitle => 'Пропустити тишу';

  @override
  String get skipSilenceSubtitle =>
      'Автоматично пропускати тихі сегменти аудіо, якщо це підтримується потоком.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Дозволити зовнішні звукові ефекти';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Дозволити програмам еквалайзера та ефектів (наприклад, Wavelet) приєднуватися до Media3 сеансів відтворення.';

  @override
  String get disableTunnelingTitle => 'Вимкнути тунелювання';

  @override
  String get disableTunnelingSubtitle =>
      'Примусове нетунельоване відтворення. Корисно на пристроях з розривами аудіо/відео тунелювання.';

  @override
  String get enableTunnelingTitle => 'Увімкнути тунелювання';

  @override
  String get enableTunnelingSubtitle =>
      'Для досвідчених. Спрямовує аудіо та відео через спарений апаратний шлях. Типово вимкнено, бо на деяких пристроях спричиняє випадання аудіо/відео.';

  @override
  String get mapDolbyVisionP7Title => 'Зіставте Dolby Vision профіль 7 із HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Відтворюйте Dolby Vision потоки профілю 7 як HDR10-сумісний HEVC на пристроях, які не підтримують DV.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Використовуйте вбудовані стилі субтитрів';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Застосуйте кольори, шрифти та позиціонування, вбудовані в доріжку субтитрів. Вимкніть, щоб замість цього використовувати ваші налаштування стилю підписів.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Використовуйте розміри вбудованих субтитрів';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Застосуйте підказки щодо розміру шрифту, вбудовані в доріжку субтитрів. Вимкніть використання розміру субтитрів у ваших налаштуваннях стилю.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Показувати деталі медіа';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Показувати деталі вибраного елемента вгорі сторінок бібліотеки.';

  @override
  String get hideBackdropsInLibraries => 'Приховувати тла під час перегляду?';

  @override
  String get useDetailedSubHeadings => 'Використовуйте детальні підзаголовки';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Показати детальний або мінімальний підрядок на сторінках бібліотеки.';

  @override
  String get savedThemesDeleteDialogTitle => 'Видалити збережену тему?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Видалити \"$themeName\" з кешу цього пристрою?';
  }

  @override
  String get themeStore => 'Магазин тем';

  @override
  String get themeStoreSubtitle => 'Переглядайте та зберігайте теми спільноти';

  @override
  String get themeStoreDescription =>
      'Збережіть тему, щоб користуватися нею, як іншими збереженими темами.';

  @override
  String get themeStoreEmpty => 'Наразі немає доступних тем.';

  @override
  String get themeStoreLoadFailed =>
      'Не вдалося завантажити Магазин тем. Перевірте підключення та спробуйте ще раз.';

  @override
  String get themeStoreSave => 'Зберегти';

  @override
  String get themeStoreSaveAndApply => 'Зберегти й застосувати';

  @override
  String get themeStoreSaved => 'Збережено';

  @override
  String get themeStoreInvalidMessage => 'Не вдалося завантажити цю тему.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Збережено «$themeName».';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Видалено \"$themeName\" з цього пристрою.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Не вдалося видалити \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Збережені теми';

  @override
  String get savedThemesDescription =>
      'Це теми, завантажені з поточного сервера. Видалення видаляє лише цю локальну копію.';

  @override
  String get savedThemesEmpty =>
      'Для цього сервера не знайдено збережених тем.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Наразі активний';
  }

  @override
  String get savedThemesDeleteTooltip => 'Видалити збережену тему';

  @override
  String get savedThemesManageSubtitle =>
      'Керуйте темами, завантаженими на цей пристрій';

  @override
  String get themeEditor => 'Редактор тем';

  @override
  String get themeEditorSubtitle =>
      'Відкрийте редактор тем Moonfin у своєму браузері';

  @override
  String get homeScreen => 'Головний екран';

  @override
  String get bottomBar => 'Нижня панель';

  @override
  String get homeRowsStyleClassic => 'класичний';

  @override
  String get homeRowsStyleModern => 'Сучасний';

  @override
  String get homeRowsSection => 'Домашні ряди';

  @override
  String get homeRowDisplay => 'Відображення рядків головної';

  @override
  String get homeRowSections => 'Розділи рядків головної';

  @override
  String get homeRowToggles => 'Перемикачі рядків головної';

  @override
  String get homeRowTogglesSubtitle =>
      'Увімкніть або вимкніть категорії рядків головної на основі бібліотек';

  @override
  String get homeRowTogglesDescription =>
      'Увімкніть наведені нижче перемикачі, щоб показувати рядки в розділах головної.';

  @override
  String get rowsType => 'Тип рядків';

  @override
  String get rowsTypeDescription =>
      'Classic зберігає тип зображення та накладення інформації для кожного рядка. У Modern використовуються рядки з портретом на фон.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Відображення рядків уподобань';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Показати улюблені фільми, серіали та інші улюблені рядки в головних розділах.';

  @override
  String get favoritesRowSorting => 'Сортування рядків вибраного';

  @override
  String get favoritesRowSortingDescription =>
      'Сортуйте рядки вибраного за датою додавання, датою випуску, за алфавітом тощо.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Відображення рядків колекцій';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Показувати рядки колекцій у розділах «Домашня сторінка».';

  @override
  String get collectionsRowSorting => 'Сортування рядків колекцій';

  @override
  String get collectionsRowSortingDescription =>
      'Сортуйте рядки колекцій за датою додавання, датою випуску, за алфавітом тощо.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Відображення рядків жанрів';

  @override
  String get displayGenresRowsSubtitle =>
      'Показати рядки жанрів у головних розділах.';

  @override
  String get genresRowSorting => 'Сортування рядків жанрів';

  @override
  String get genresRowSortingDescription =>
      'Сортуйте рядки жанрів за датою додавання, датою випуску, за алфавітом тощо.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Елементи рядка жанрів';

  @override
  String get genresRowItemsDescription =>
      'Показувати фільми, серіали або обидва в рядках жанрів.';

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
  String get displayPlaylistsRows => 'Показувати рядки списків відтворення';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Показувати рядки списків відтворення в розділах головної.';

  @override
  String get playlistsRowSorting => 'Сортування рядків списків відтворення';

  @override
  String get playlistsRowSortingDescription =>
      'Сортуйте рядки списків відтворення за датою додавання, датою випуску, за алфавітом тощо.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Показувати аудіорядки';

  @override
  String get displayAudioRowsSubtitle =>
      'Показувати аудіорядки в розділах головної.';

  @override
  String get audioRowsSorting => 'Сортування аудіорядків';

  @override
  String get audioRowsSortingDescription =>
      'Сортуйте аудіорядки за датою додавання, датою випуску, за алфавітом тощо.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Аудіосписки відтворення';

  @override
  String get appearance => 'Зовнішній вигляд';

  @override
  String get layout => 'Макет';

  @override
  String get theme => 'Тема';

  @override
  String get keyboard => 'Клавіатура';

  @override
  String get navButtons => 'Кнопки';

  @override
  String get rendering => 'Рендеринг';

  @override
  String get mpvConfiguration => 'Конфігурація MPV';

  @override
  String get cardSize => 'Розмір картки';

  @override
  String get externalPlayerApp => 'Додаток зовнішнього плеєра';

  @override
  String get externalPlayerAppDescription =>
      'Установіть зовнішній програвач, щоб увімкнути відтворення довгим натисканням';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Показувати засіб вибору програм, коли починається відтворення.';

  @override
  String get loadingInstalledPlayers => 'Завантаження встановлених плеєрів...';

  @override
  String get connection => 'Підключення';

  @override
  String get audioTranscodeTarget => 'Мета транскодування аудіо';

  @override
  String get passthrough => 'Прохідний';

  @override
  String get supportedOnThisDevice => 'Підтримується на цьому пристрої';

  @override
  String get notSupportedOnThisDevice => 'Не підтримується на цьому пристрої';

  @override
  String get mediaPlayerBehavior => 'Поведінка медіаплеєра';

  @override
  String get playbackEnhancements => 'Покращення відтворення';

  @override
  String get alwaysOn => 'Завжди ввімкнено.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Замініть Skip Outro на Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Показати накладення Next Up замість кнопки Skip Outro.';

  @override
  String get playerRouting => 'Маршрутизація гравців';

  @override
  String get preferSoftwareDecoders =>
      'Віддавайте перевагу програмним декодерам';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Використовуйте FFmpeg (аудіо) і libgav1 (AV1) перед апаратними декодерами. Вимкніть, якщо порушується передача аудіо HDMI.';

  @override
  String get useExternalPlayer => 'Використовуйте зовнішній плеєр';

  @override
  String get useExternalPlayerSubtitle =>
      'Відкрийте відтворення відео у вибраній зовнішній програмі на Android TV.';

  @override
  String get automaticQueuing => 'Автоматична черга';

  @override
  String get preferSdhSubtitles => 'Віддавайте перевагу субтитрам SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Пріоритезуйте доріжки субтитрів SDH/CC під час автоматичного вибору.';

  @override
  String get webDiagnostics => 'Веб-діагностика';

  @override
  String get webDiagnosticsTitle => 'Moon TV Веб-діагностика';

  @override
  String get webDiagnosticsIntro =>
      'Використовуйте цю сторінку, щоб діагностувати проблеми з підключенням браузера (CORS, змішаний вміст і налаштування виявлення).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Виявлена ​​помилка зі змішаним вмістом';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Виявлено збій CORS/Preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV виявив сторінку HTTPS, яка намагається викликати URL-адресу сервера HTTP. Браузери блокують цей запит до того, як він досягне вашого сервера.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV виявлено помилку запиту на рівні браузера, яка зазвичай спричинена відсутністю CORS або заголовків попередньої перевірки на медіа-сервері.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Цільова URL-адреса: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Деталі: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Поточний контекст виконання';

  @override
  String get webDiagnosticsOrigin => 'Походження';

  @override
  String get webDiagnosticsScheme => 'схема';

  @override
  String get webDiagnosticsPluginMode => 'Режим плагіна';

  @override
  String get webDiagnosticsWebRtcScan => 'Сканування WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'Примусова URL-адреса сервера';

  @override
  String get webDiagnosticsDefaultServerUrl =>
      'URL-адреса сервера за замовчуванням';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'URL-адреса проксі-сервера виявлення';

  @override
  String get notConfigured => 'не налаштовано';

  @override
  String get webDiagnosticsMixedContent => 'Змішаний вміст';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Ця сторінка завантажується через HTTPS, але одна або кілька налаштованих URL-адрес є HTTP. Браузери блокують HTTPS-сторінки від викликів HTTP API.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Виправлення: обслуговуйте свій медіа-сервер або кінцеву точку проксі через HTTPS або завантажуйте Moon TV через HTTP лише в надійних локальних мережах.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'З поточних налаштувань середовища виконання не виявлено явної конфігурації змішаного вмісту.';

  @override
  String get webDiagnosticsCorsChecklist => 'Контрольний список CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Дозволити джерело браузера в Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Додайте авторизацію, X-Emby-авторизацію та X-Emby-токен у Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Відкрийте Content-Range і Accept-Ranges для потокової передачі та поведінки пошуку.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Повернути 204 до OPTIONS запитів перед друком.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Приклад фрагмента заголовка (стиль nginx)';

  @override
  String get note => 'Примітка';

  @override
  String get webDiagnosticsNonWebNote =>
      'Цей маршрут діагностики призначений для веб-складання. Якщо ви бачите це на іншій платформі, ці перевірки можуть не застосовуватися.';

  @override
  String get backToServerSelect => 'Назад до сервера Виберіть';

  @override
  String get signOutAllUsers => 'Вийти з усіх користувачів';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Дозвіл на мікрофон назавжди заборонено. Увімкніть його в налаштуваннях системи.';

  @override
  String get voiceSearchPermissionRequired =>
      'Для голосового пошуку потрібен доступ до мікрофона.';

  @override
  String get voiceSearchNoMatch => 'Не зрозумів. Спробуйте знову.';

  @override
  String get voiceSearchNoSpeechDetected => 'Мовлення не виявлено.';

  @override
  String get voiceSearchMicrophoneError => 'Помилка мікрофона.';

  @override
  String get voiceSearchNeedsInternet =>
      'Для голосового пошуку потрібен Інтернет.';

  @override
  String get voiceSearchServiceBusy =>
      'Голосовий сервіс зайнятий. Спробуйте знову.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Дозвіл на мікрофон назавжди заборонено.';

  @override
  String get microphonePermissionDenied => 'У дозволі на мікрофон відмовлено.';

  @override
  String get speechRecognitionUnavailable =>
      'Розпізнавання мовлення недоступне на цьому пристрої.';

  @override
  String get openIosRoutePicker => 'Відкрийте засіб вибору маршруту iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay засіб вибору маршруту недоступний на цьому пристрої.';

  @override
  String get videos => 'Відео';

  @override
  String get trailers => 'Трейлери';

  @override
  String get programs => 'Програми';

  @override
  String get songs => 'Пісні';

  @override
  String get photoAlbums => 'Фотоальбоми';

  @override
  String get photos => 'Фотографії';

  @override
  String get people => 'люди';

  @override
  String get recentlyReleasedEpisodes => 'Нещодавно випущені епізоди';

  @override
  String get watchAgain => 'Дивіться ще раз';

  @override
  String get guestAppearances => 'Виступ гостей';

  @override
  String get appearancesSeerr => 'Фільмографія';

  @override
  String get crewContributionsSeerr => 'Внесок знімальної групи';

  @override
  String get watchWithGroup => 'Дивіться з групою';

  @override
  String get errors => 'Помилки';

  @override
  String get warnings => 'Попередження';

  @override
  String get disk => 'диск';

  @override
  String get openInBrowser => 'Відкрити в браузері';

  @override
  String get embeddedBrowserNotAvailable =>
      'Вбудований браузер недоступний на цій платформі.';

  @override
  String get adminRestartServerConfirmation =>
      'Ви впевнені, що бажаєте перезапустити сервер?';

  @override
  String get adminShutdownServerConfirmation =>
      'Ви впевнені, що хочете вимкнути сервер? Вам потрібно буде перезапустити його вручну.';

  @override
  String get internal => 'внутрішній';

  @override
  String get idle => 'Бездіяльність';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Користувачів не знайдено';

  @override
  String get adminNoUsersMatchSearch =>
      'Жоден користувач не відповідає вашому запиту';

  @override
  String get adminNoDevicesFound => 'Пристроїв не знайдено';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Жоден пристрій не відповідає поточним фільтрам';

  @override
  String get passwordSet => 'Встановлено пароль';

  @override
  String get noPasswordConfigured => 'Пароль не налаштовано';

  @override
  String get remoteAccess => 'Віддалений доступ';

  @override
  String get localOnly => 'Тільки місцеві';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Не вдалося завантажити медіааналітику';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Об’єднана аналітика для всіх медіабібліотек.';

  @override
  String get analyticsTopArtists => 'Найкращі виконавці';

  @override
  String get analyticsTopAuthors => 'Найкращі автори';

  @override
  String get analyticsTopContributors => 'Найкращі учасники';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бібліотеки',
      many: '$count бібліотек',
      few: '$count бібліотеки',
      one: '$count бібліотека',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Для цього вибору ще немає доступних проіндексованих медіа-сум.';

  @override
  String get analyticsLibraryDetails => 'Відомості про бібліотеку';

  @override
  String get analyticsLibraryBreakdown => 'Розбивка бібліотеки';

  @override
  String get analyticsNoLibrariesAvailable => 'Немає доступних бібліотек.';

  @override
  String get adminServerAdministrationTitle => 'Адміністрування сервера';

  @override
  String get adminServerPathData => 'дані';

  @override
  String get adminServerPathImageCache => 'Кеш зображень';

  @override
  String get adminServerPathCache => 'Кеш';

  @override
  String get adminServerPathLogs => 'Журнали';

  @override
  String get adminServerPathMetadata => 'Метадані';

  @override
  String get adminServerPathTranscode => 'Перекодувати';

  @override
  String get adminServerPathWeb => 'Інтернет';

  @override
  String get adminNoServerPathsReturned =>
      'Цей сервер не повертає шляхи до сервера.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% використано';
  }

  @override
  String get userActivity => 'Активність користувача';

  @override
  String get systemEvents => 'Системні події';

  @override
  String get needsAttention => 'Потребує уваги';

  @override
  String get adminDrawerSectionServer => 'Сервер';

  @override
  String get adminDrawerSectionPlayback => 'Відтворення';

  @override
  String get adminDrawerSectionDevices => 'Пристрої';

  @override
  String get adminDrawerSectionAdvanced => 'Просунутий';

  @override
  String get adminDrawerSectionPlugins => 'Плагіни';

  @override
  String get adminDrawerSectionLiveTv => 'Пряме телебачення';

  @override
  String get homeVideos => 'Домашнє відео';

  @override
  String get mixedContent => 'Змішаний вміст';

  @override
  String get homeVideosAndPhotos => 'Домашнє відео та фото';

  @override
  String get mixedMoviesAndShows => 'Змішані фільми та шоу';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Записів не знайдено';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'В архіві .$extension не знайдено сторінок із зображеннями.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Помилка вбудованого рендерера ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Помилка візуалізації EPUB ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Відсутній локальний файл для читача: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status під час відкриття даних книги з $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Немає доступної кінцевої точки читаної книги';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Непідтримуваний формат архіву коміксів: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Плагін вилучення CBR недоступний на цій платформі.';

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
  String get failedToExtractCbrArchive => 'Не вдалося розпакувати архів .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Видобуток CB7 недоступний на цій платформі.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Плагін вилучення CB7 недоступний на цій платформі.';

  @override
  String get closeGenrePanel => 'Закрити панель жанрів';

  @override
  String get loadingShuffle => 'Завантаження перемішування...';

  @override
  String get libraryShuffleLabel => 'ПЕРЕМІШУВАННЯ БІБЛІОТЕКИ';

  @override
  String get randomShuffleLabel => 'ВИПАДКОВЕ ПЕРЕМІШУВАННЯ';

  @override
  String get genresShuffleLabel => 'ПЕРЕМІШУВАННЯ ЖАНРІВ';

  @override
  String get autoHdrSwitching => 'Автоматичне перемикання HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Автоматично вмикайте HDR для відтворення відео HDR і відновлюйте режим відображення після виходу.';

  @override
  String get whenFullscreen => 'У повноекранному режимі';

  @override
  String get changeArtwork => 'Змінити обкладинку';

  @override
  String get missing => 'Відсутнє';

  @override
  String get transcodingLimits => 'Обмеження перекодування';

  @override
  String get clearAllArtworkButton => 'Очистити всі обкладинки?';

  @override
  String get clearAllArtworkWarning =>
      'Ви впевнені, що хочете очистити всі завантажені обкладинки?';

  @override
  String get confirmClear => 'Підтвердити очищення';

  @override
  String confirmClearMessage(String itemType) {
    return 'Ви впевнені, що хочете очистити це зображення ($itemType)?';
  }

  @override
  String get uploadButton => 'Вивантажити?';

  @override
  String get resolutionLabel => 'Роздільна здатність: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Показувати лише обкладинки мовою інтерфейсу';

  @override
  String get confirmClearAll => 'Підтвердити очищення всього';

  @override
  String get imageUploadSuccess => 'Зображення успішно вивантажено!';

  @override
  String imageUploadFailed(String error) {
    return 'Не вдалося вивантажити зображення: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Не вдалося встановити зображення: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Не вдалося видалити зображення: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Не вдалося очистити всі обкладинки: $error';
  }

  @override
  String get yes => 'Так';

  @override
  String get posterCategory => 'Постер';

  @override
  String get backdropsCategory => 'Тла';

  @override
  String get bannerCategory => 'Банер';

  @override
  String get logoCategory => 'Логотип';

  @override
  String get thumbnailCategory => 'Мініатюра';

  @override
  String get artCategory => 'Ілюстрація';

  @override
  String get discArtCategory => 'Зображення диска';

  @override
  String get screenshotCategory => 'Знімок екрана';

  @override
  String get boxCoverCategory => 'Обкладинка коробки';

  @override
  String get boxRearCoverCategory => 'Задня обкладинка коробки';

  @override
  String get menuArtCategory => 'Ілюстрація меню';

  @override
  String get confirmItemPoster => 'постер';

  @override
  String get confirmItemBackdrop => 'тло';

  @override
  String get confirmItemBanner => 'банер';

  @override
  String get confirmItemLogo => 'логотип';

  @override
  String get confirmItemThumbnail => 'мініатюра';

  @override
  String get confirmItemArt => 'ілюстрація';

  @override
  String get confirmItemDiscArt => 'зображення диска';

  @override
  String get confirmItemScreenshot => 'знімок екрана';

  @override
  String get confirmItemBoxCover => 'обкладинка коробки';

  @override
  String get confirmItemBoxRearCover => 'задня обкладинка коробки';

  @override
  String get confirmItemMenuArt => 'ілюстрація меню';

  @override
  String get resolutionAll => 'Усі';

  @override
  String get resolutionHigh => 'Висока (1080p+)';

  @override
  String get resolutionMedium => 'Середня (720p)';

  @override
  String get resolutionLow => 'Низька (<720p)';

  @override
  String get sources => 'Джерела';

  @override
  String get audiobookChapters => 'Розділи';

  @override
  String get audiobookBookmarks => 'Закладки';

  @override
  String get audiobookNotes => 'Нотатки';

  @override
  String get audiobookQueue => 'Черга';

  @override
  String get audiobookTimeline => 'Хронологія';

  @override
  String get audiobookTimelineEmpty => 'Хронологія порожня';

  @override
  String get audiobookFocusedTimeline => 'Сфокусована хронологія';

  @override
  String get audiobookExportBookmarks => 'Експортувати закладки';

  @override
  String get audiobookExportNotes => 'Експортувати нотатки';

  @override
  String get audiobookExportAll => 'Експортувати все';

  @override
  String audiobookExportSuccess(String path) {
    return 'Експортовано до $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Помилка експорту: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Текст';

  @override
  String get audiobookAddBookmark => 'Додати закладку';

  @override
  String get audiobookAddNote => 'Додати нотатку';

  @override
  String get audiobookEditNote => 'Редагувати нотатку';

  @override
  String get audiobookNoteHint => 'Напишіть нотатку для цього моменту';

  @override
  String get audiobookSleepTimer => 'Таймер сну';

  @override
  String get audiobookSleepOff => 'Вимкнено';

  @override
  String get audiobookSleepEndOfChapter => 'Кінець розділу';

  @override
  String get audiobookSleepCustom => 'Власний';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Залишилось $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хв',
      one: '1 хв',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Швидкість відтворення';

  @override
  String get audiobookRemainingTime => 'Залишилось';

  @override
  String get audiobookElapsedTime => 'Минуло';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Назад $seconds с';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Вперед $seconds с';
  }

  @override
  String get audiobookPreviousChapter => 'Попередній розділ';

  @override
  String get audiobookNextChapter => 'Наступний розділ';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Розділ $current з $total';
  }

  @override
  String get audiobookNoChapters => 'Немає розділів';

  @override
  String get audiobookNoBookmarks => 'Поки що немає закладок';

  @override
  String get audiobookNoNotes => 'Поки що немає нотаток';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Закладку додано на $position';
  }

  @override
  String get audiobookSpeedReset => 'Скинути до 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Зберегти';

  @override
  String get audiobookCancel => 'Скасувати';

  @override
  String get audiobookDelete => 'Видалити';

  @override
  String get subtitlePreferences => 'Параметри субтитрів';

  @override
  String get subtitlePreferencesDescription =>
      'Змініть режими субтитрів, типові мови, вигляд і параметри рендерингу.';

  @override
  String get subtitleRendering => 'Рендеринг субтитрів';

  @override
  String get displayOptions => 'Параметри відображення';

  @override
  String get releaseDateAscending => 'Дата виходу (за зростанням)';

  @override
  String get releaseDateDescending => 'Дата виходу (за спаданням)';

  @override
  String get groupContributions => 'Групувати внески';

  @override
  String get groupMultipleRoles => 'Групувати кілька ролей';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Попередження про доступ на запис до бібліотеки';

  @override
  String get libraryWriteAccessHowToFix => 'Як це виправити:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Надайте службовому користувачу Jellyfin (напр., jellyfin або PUID/PGID у Docker) права на запис до тек вашої медіабібліотеки на сервері.\n\n2. Або відкрийте Jellyfin Dashboard -> Libraries, відредагуйте цю бібліотеку та вимкніть параметр «Save artwork into media folders», щоб зберігати обкладинки у внутрішній базі даних Jellyfin.';

  @override
  String get dismiss => 'Закрити';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Вашу бібліотеку «$libraryName» налаштовано зберігати обкладинки безпосередньо в теках медіа (параметр «Save artwork into media folders» увімкнено). Проте Jellyfin перевірив доступ на запис і не має дозволу записувати файли до цього каталогу:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Схоже, Jellyfin не вдалося оновити обкладинку. Вашу бібліотеку налаштовано зберігати обкладинки безпосередньо в теках медіа (параметр «Save artwork into media folders» увімкнено). Ця помилка зазвичай виникає, коли процес сервера Jellyfin не має дозволу записувати файли до ваших каталогів медіа.';

  @override
  String get externalLists => 'Зовнішні списки';

  @override
  String get replay => 'Відтворити знову';

  @override
  String get fileInformation => 'Інформація про файл';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Розмір: $size  •  Формат: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Показати всі аудіодоріжки ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Показати всі доріжки субтитрів ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Перевірка можливості прямого відтворення...';

  @override
  String get directPlayCapabilityLabel => 'Можливість прямого відтворення: ';

  @override
  String get forced => 'Примусові';

  @override
  String get transcodeContainerNotSupported =>
      'Формат контейнера не підтримується програвачем.';

  @override
  String get transcodeVideoCodecNotSupported => 'Відеокодек не підтримується.';

  @override
  String get transcodeAudioCodecNotSupported => 'Аудіокодек не підтримується.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Формат субтитрів не підтримується (потребує вшивання).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Аудіопрофіль не підтримується.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Відеопрофіль не підтримується.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Рівень відео не підтримується.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Роздільна здатність відео не підтримується цим пристроєм.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Глибина кольору відео не підтримується.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Частота кадрів відео не підтримується.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Бітрейт файлу перевищує ліміт потоку програвача.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Бітрейт відео перевищує ліміт потоку.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Бітрейт аудіо перевищує ліміт потоку.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Кількість аудіоканалів не підтримується.';

  @override
  String get sortAlphabetical => 'За алфавітом';

  @override
  String get sortReleaseAscending => 'Порядок виходу (за зростанням)';

  @override
  String get sortReleaseDescending => 'Порядок виходу (за спаданням)';

  @override
  String get sortCustomDragDrop => 'Власний (перетягуванням)';

  @override
  String get playlistSortOptions => 'Параметри сортування списку відтворення';

  @override
  String get resetSort => 'Скинути сортування';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Переглянути знову С$season:Е$episode';
  }

  @override
  String get rewatchPlaylist => 'Переглянути список відтворення знову';

  @override
  String get noSubtitlesFound => 'Субтитрів не знайдено.';

  @override
  String get adminControls => 'Керування адміністратора';

  @override
  String get impellerRendering => 'Рушій рендерингу (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller — це сучасний GPU-рендерер Flutter для плавніших анімацій і меншого підгальмовування. На деяких ТВ-боксах і старих GPU він може спричиняти артефакти або чорне відео; вимкніть його, якщо це помітите. «Автоматично» добирає найкраще значення для вашого пристрою. Перезапустіть Moon TV, щоб застосувати.';

  @override
  String get impellerAuto => 'Автоматично';

  @override
  String get impellerOn => 'Увімкнено';

  @override
  String get impellerOff => 'Вимкнено';

  @override
  String get impellerRestartTitle => 'Потрібен перезапуск';

  @override
  String get impellerRestartMessage =>
      'Moon TV потрібно перезапустити, щоб змінити рушій рендерингу. Закрийте програму зараз, а потім відкрийте її знову, щоб застосувати зміни.';

  @override
  String get impellerCloseNow => 'Закрити програму зараз';

  @override
  String get adminRefreshLibrary => 'Оновити бібліотеку';

  @override
  String get adminRefreshAllLibraries => 'Оновити всі бібліотеки';

  @override
  String get adminRepoSortDateOldest => 'Дата додавання (спочатку старі)';

  @override
  String get adminRepoSortDateNewest => 'Дата додавання (спочатку нові)';

  @override
  String get adminRepoSortNameAsc => 'За алфавітом (А–Я)';

  @override
  String get adminRepoSortNameDesc => 'За алфавітом (Я–А)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Завантаження аналітики сервера... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Як у джерелі';

  @override
  String get imdbTop250Movies => 'IMDb Топ-250 фільмів';

  @override
  String get imdbTop250TvShows => 'IMDb Топ-250 серіалів';

  @override
  String get imdbMostPopularMovies => 'IMDb Найпопулярніші фільми';

  @override
  String get imdbMostPopularTvShows => 'IMDb Найпопулярніші серіали';

  @override
  String get imdbLowestRatedMovies => 'IMDb Фільми з найнижчим рейтингом';

  @override
  String get imdbTopEnglishMovies => 'IMDb Найкращі англомовні фільми';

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
