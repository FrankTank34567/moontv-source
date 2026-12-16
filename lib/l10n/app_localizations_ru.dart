// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'НАСТРОЙКИ АККАУНТА';

  @override
  String get interfaceLanguage => 'Язык интерфейса';

  @override
  String get systemLanguageDefault => 'Как в системе';

  @override
  String get signIn => 'Войти';

  @override
  String get empty => 'Пусто';

  @override
  String connectingToServer(String serverName) {
    return 'Подключение к $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Пароль';

  @override
  String get username => 'Имя пользователя';

  @override
  String get email => 'Электронная почта';

  @override
  String get quickConnectInstruction =>
      'Введите этот код на веб-панели вашего сервера:';

  @override
  String get waitingForAuthorization => 'Ожидание авторизации...';

  @override
  String get back => 'Назад';

  @override
  String get serverUnavailable => 'Сервер недоступен';

  @override
  String get loginFailed => 'Ошибка входа';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect недоступен: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect недоступен ($status): $detail';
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
  String get whosWatching => 'Кто смотрит?';

  @override
  String get addUser => 'Добавить пользователя';

  @override
  String get selectServer => 'Выберите сервер';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV версии $version';
  }

  @override
  String get savedServers => 'Сохраненные серверы';

  @override
  String get discoveredServers => 'Обнаруженные серверы';

  @override
  String get noneFound => 'Ничего не найдено';

  @override
  String get unableToConnectToServer => 'Невозможно подключиться к серверу';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Добавить сервер';

  @override
  String get embyConnect => 'Emby Подключиться';

  @override
  String get removeServer => 'Удалить сервер';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Удалить «$serverName» из списка серверов?';
  }

  @override
  String get cancel => 'Отмена';

  @override
  String get remove => 'Удалить';

  @override
  String get connectToServer => 'Подключиться к серверу';

  @override
  String get serverAddress => 'Адрес сервера';

  @override
  String get serverAddressHint => 'https://ваш-сервер.example.com';

  @override
  String get connect => 'Соединять';

  @override
  String get secureStorageUnavailable => 'Безопасное хранилище недоступно';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV не удалось получить доступ к вашему системному набору ключей. Вход в систему может быть продолжен, но безопасное хранилище токенов может быть недоступно, пока брелок не будет разблокирован.';

  @override
  String get ok => 'ХОРОШО';

  @override
  String get settingsAppearanceTheme => 'Тема приложения';

  @override
  String get detailScreenStyle => 'Стиль экрана сведений';

  @override
  String get detailScreenStyleSubtitle =>
      '«Классический» — исходная центрированная компоновка Moon TV. «Современный» — адаптивная кинематографичная компоновка.';

  @override
  String get detailScreenStyleMoonfin => 'Классический';

  @override
  String get detailScreenStyleModern => 'Современный';

  @override
  String get expandedTabs => 'Развёрнутые вкладки';

  @override
  String get expandedTabsSubtitle =>
      'Автоматически показывать содержимое вкладки при её выборе. Отключите, чтобы открывать и закрывать вкладки вручную.';

  @override
  String get showTechnicalDetails => 'Показывать технические сведения?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Показывать кодек, разрешение и сведения о потоке в сводке баннера';

  @override
  String get recommendationSystem => 'Система рекомендаций';

  @override
  String get recommendationSystemSubtitle =>
      'Использовать алгоритм локальной библиотеки «Moon TV рекомендует» или онлайн-метрики схожести TMDb. Примечание: для онлайн-рекомендаций нужно настроить раздел «Обнаружить».';

  @override
  String get recommendationSystemMoonfin => 'Moon TV рекомендует';

  @override
  String get recommendationSystemTmdb => 'Схожесть TMDb';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Ограничивать по возрастному рейтингу?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Ограничивать подборку «Moon TV рекомендует» возрастным рейтингом выбранного медиа';

  @override
  String get interfaceStyle => 'Стиль интерфейса';

  @override
  String get interfaceStyleSubtitle =>
      '«Автоматически» подстраивается под ваше устройство. Выберите Apple или Material, чтобы задать вид принудительно.';

  @override
  String get interfaceStyleAutomatic => 'Автоматически';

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
  String get glassQuality => 'Качество стекла';

  @override
  String get oledMode => 'Режим OLED';

  @override
  String get oledModeSubtitle =>
      'Перевод: Углубляет чёрный цвет и делает изображение насыщеннее. Лучше всего работает на OLED-дисплеях.';

  @override
  String get oledModeSubtle => 'Subtle';

  @override
  String get oledModeVivid => 'Vivid';

  @override
  String get glassQualitySubtitle =>
      '«Авто» подбирает лучший эффект стекла для этого устройства. «Полное» включает настоящее размытие, «Упрощённое» — облегчённое стекло, экономящее ресурсы GPU.';

  @override
  String get glassQualityAuto => 'Авто';

  @override
  String get glassQualityFull => 'Полное';

  @override
  String get glassQualityReduced => 'Упрощённое';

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
      'Переключайтесь между Moonfin и Neon Pulse, не перезапуская приложение.';

  @override
  String get customThemeTitle => 'Своя тема';

  @override
  String get customThemeSubtitle =>
      'Пользовательские темы меняют оформление во всём Moon TV. Выберите вариант на свой вкус.';

  @override
  String get keyboardPreferSystemIme => 'Системная клавиатура';

  @override
  String get keyboardPreferSystemImeDescription =>
      'По умолчанию использовать способ ввода устройства для набора текста';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Классический';

  @override
  String get themeMoonfinSubtitle => 'Исходный чистый стандартный вид.';

  @override
  String get themeNeonPulse => 'Неоновый Пульс';

  @override
  String get themeNeonPulseSubtitle =>
      'Стиль Synthwave с пурпурным свечением, голубым текстом и более сильным хромированным контрастом.';

  @override
  String get themeGlass => 'Стекло';

  @override
  String get themeGlassSubtitle =>
      'Оформление в стиле жидкого стекла: плавающий градиентный фон, матовые поверхности и синий акцент Apple';

  @override
  String get theme8BitHero => '8-битный герой';

  @override
  String get theme8BitHeroSubtitle =>
      'Ретро-оформление в стиле пиксель-арта: контрастная палитра, блочные рамки, резкие тени и пиксельный шрифт';

  @override
  String get embyConnectSignInSubtitle =>
      'Войдите в свою учетную запись Emby Connect.';

  @override
  String get emailOrUsername => 'Электронная почта или имя пользователя';

  @override
  String get selectAServer => 'Выберите сервер';

  @override
  String get tryAgain => 'Попробуйте еще раз';

  @override
  String get noLinkedServers =>
      'Нет серверов, связанных с этой учетной записью Emby Connect.';

  @override
  String get invalidEmbyConnectCredentials =>
      'Неверные учетные данные Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Неверное имя пользователя или пароль Emby Connect.';

  @override
  String get embyConnectExchangeNotSupported =>
      'Сервер не поддерживает обмен Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Ошибка сети при обращении к Emby Connect или выбранному серверу';

  @override
  String get loadingLinkedServers => 'Загрузка связанных серверов...';

  @override
  String get connectingToServerEllipsis => 'Подключение к серверу...';

  @override
  String get noReachableAddress => 'Не указан доступный адрес';

  @override
  String get invalidServerExchangeResponse =>
      'Неверный ответ от конечной точки обмена сервером';

  @override
  String unableToConnectTo(String target) {
    return 'Не удалось подключиться к $target';
  }

  @override
  String get exitApp => 'Выход из Moon TV?';

  @override
  String get exitAppConfirmation => 'Вы уверены, что хотите выйти?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Выход';

  @override
  String get gameMenu => 'Меню';

  @override
  String get gamePaused => 'Пауза';

  @override
  String get gameSaveState => 'Сохранить состояние';

  @override
  String get games => 'Игры';

  @override
  String get gameLoadState => 'Загрузить состояние';

  @override
  String get gameFastForward => 'Ускорение';

  @override
  String get gameEmulatorSettings => 'Настройки эмулятора';

  @override
  String get gameNoCoreOptions => 'У этого ядра нет настраиваемых параметров.';

  @override
  String get gameHoldToOpenMenu => 'Удерживайте, чтобы открыть меню';

  @override
  String get gamePlaybackUnsupported =>
      'Запуск игр пока не поддерживается на этом устройстве.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Не удалось загрузить ни одну главную строку.';

  @override
  String get noHomeRowsHint =>
      'Попробуйте обновить или уменьшить количество активных разделов главной страницы.';

  @override
  String get retryHomeRows => 'Повторить исходные строки';

  @override
  String get guide => 'Гид';

  @override
  String get recordings => 'Записи';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Расписание';

  @override
  String get noItemsFound => 'Элементы не найдены';

  @override
  String get home => 'Главная';

  @override
  String get browseAll => 'Просмотреть все';

  @override
  String get genres => 'Жанры';

  @override
  String get collectionPlaceholder => 'Здесь появятся предметы коллекции';

  @override
  String get browseByLetter => 'Просмотр по буквам';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Здесь появится алфавитный просмотр';

  @override
  String get suggestions => 'Предложения';

  @override
  String get suggestionsPlaceholder => 'Здесь появятся предлагаемые товары.';

  @override
  String get failedToLoadLibraries => 'Не удалось загрузить библиотеки';

  @override
  String get noLibrariesFound => 'Библиотеки не найдены';

  @override
  String get library => 'Библиотека';

  @override
  String get displaySettings => 'Настройки дисплея';

  @override
  String get allGenres => 'Все жанры';

  @override
  String get noGenresFound => 'Жанры не найдены';

  @override
  String failedToLoadFolderError(String error) {
    return 'Не удалось загрузить папку: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Эта папка пуста';

  @override
  String itemCountLabel(int count) {
    return 'Элементов: $count';
  }

  @override
  String get failedToLoadFavorites => 'Не удалось загрузить избранное';

  @override
  String get retry => 'Повторить попытку';

  @override
  String get noFavoritesYet => 'Пока нет избранных';

  @override
  String get favorites => 'Избранное';

  @override
  String totalCountItems(int count) {
    return 'Элементов: $count';
  }

  @override
  String get continuing => 'Продолжение';

  @override
  String get ended => 'Закончено';

  @override
  String get sortAndFilter => 'Сортировать и фильтровать';

  @override
  String get sortBy => 'Сортировать по';

  @override
  String get display => 'Отображать';

  @override
  String get small => 'Маленький';

  @override
  String get medium => 'Середина';

  @override
  String get large => 'Большой';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — жанры';
  }

  @override
  String get views => 'Просмотры';

  @override
  String get albums => 'Альбомы';

  @override
  String get albumArtists => 'Исполнители альбомов';

  @override
  String get artists => 'Исполнители';

  @override
  String get bookmarks => 'Закладки';

  @override
  String get noSavedBookmarks =>
      'Для этого заголовка пока нет сохраненных закладок.';

  @override
  String get openBook => 'Открытая книга';

  @override
  String get chapter => 'Глава';

  @override
  String get page => 'Страница';

  @override
  String get bookmark => 'Закладка';

  @override
  String get justNow => 'Прямо сейчас';

  @override
  String minutesAgo(int count) {
    return '$count мин назад';
  }

  @override
  String hoursAgo(int count) {
    return '$count ч назад';
  }

  @override
  String daysAgo(int count) {
    return '$count дн назад';
  }

  @override
  String get discoverySubjects => 'Предметы открытия';

  @override
  String get pickDiscoverySubjects =>
      'Выберите, какие тематические каналы показывать в Discover.';

  @override
  String get apply => 'Применить';

  @override
  String get openLink => 'Открыть ссылку';

  @override
  String get scanWithYourPhone => 'Сканируйте с помощью телефона';

  @override
  String get audiobookGenres => 'Жанры аудиокниг';

  @override
  String get pickAudiobookGenres =>
      'Выберите, какие жанры показывать в Audiobook Discover.';

  @override
  String get discoverAudiobooks => 'Откройте для себя аудиокниги';

  @override
  String get librivoxDescription =>
      'Популярные общедоступные игры от LibriVox.';

  @override
  String titlesCount(int count) {
    return 'Наименований: $count';
  }

  @override
  String get scrollLeft => 'Прокрутить влево';

  @override
  String get scrollRight => 'Прокрутите вправо';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre =>
      'Не удалось загрузить этот жанр прямо сейчас.';

  @override
  String get continueReading => 'Продолжить чтение';

  @override
  String get savedHighlights => 'Сохраненные моменты';

  @override
  String get continueListening => 'Продолжить прослушивание';

  @override
  String get listen => 'Слушать';

  @override
  String get resume => 'Продолжить';

  @override
  String get failedToLoadLibrary => 'Не удалось загрузить библиотеку';

  @override
  String get popularNow => 'Популярно сейчас';

  @override
  String get savedForLater => 'Сохранено на потом';

  @override
  String get topListens => 'Топ прослушиваний';

  @override
  String get unreadDiscoveries => 'Непрочитанные открытия';

  @override
  String get pickUpAgain => 'Возьми трубку снова';

  @override
  String get bookHighlightsDescription =>
      'Ваши книги с основными моментами, избранными или прогрессом в чтении.';

  @override
  String get handPickedFromLibrary => 'Отобрано вручную из вашей библиотеки.';

  @override
  String get handPickedFromListeningQueue =>
      'Отобрано вручную из вашей очереди на прослушивание.';

  @override
  String get booksWithHighlights =>
      'Книги с основными моментами, избранным или прогрессом в чтении.';

  @override
  String get jumpBackNarration =>
      'Вернитесь к повествованию, не ища свое место.';

  @override
  String get unreadBooksReady =>
      'Непрочитанные книги готовы к следующему тихому часу.';

  @override
  String get quickAccessFavorites =>
      'Быстрый доступ к книгам, к которым вы постоянно возвращаетесь.';

  @override
  String get searchAudiobooks => 'Поиск аудиокниг';

  @override
  String get searchYourLibrary => 'Ищите в своей библиотеке';

  @override
  String get pickUpStory =>
      'Продолжайте историю с того места, где вы остановились';

  @override
  String get savedPlacesChapters =>
      'Ваши сохраненные места и незаконченные главы';

  @override
  String authorsCount(int count) {
    return 'Авторов: $count';
  }

  @override
  String genresCount(int count) {
    return 'Жанров: $count';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% завершено';
  }

  @override
  String get readyWhenYouAre => 'Готов, когда вы будете';

  @override
  String get details => 'Подробности';

  @override
  String get listeningRoom => 'Комната для прослушивания';

  @override
  String get bookmarksAndProgress => 'Закладки и прогресс';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'Библиотека из $count наименований, собранная для чтения.';
  }

  @override
  String get titles => 'Названия';

  @override
  String get allTitles => 'Все названия';

  @override
  String get authors => 'Авторы';

  @override
  String get browseByAuthor => 'Просмотр по автору';

  @override
  String get browseByGenre => 'Просмотр по жанру';

  @override
  String get discover => 'Обнаружить';

  @override
  String get trendingTitlesOpenLibrary =>
      'Популярные заголовки по темам из Open Library.';

  @override
  String get noBookmarkedItems => 'В закладках пока нет товаров';

  @override
  String get nothingMatchesSection =>
      'Пока ничего не соответствует этому разделу. Попробуйте другую вкладку или вернитесь после завершения синхронизации библиотеки.';

  @override
  String noLabelFound(String label) {
    return '$label: ничего не найдено';
  }

  @override
  String get folder => 'Папка';

  @override
  String get filters => 'Фильтры';

  @override
  String get readingStatus => 'Статус чтения';

  @override
  String get playedStatus => 'Статус игры';

  @override
  String get readStatus => 'Читать';

  @override
  String get watched => 'Просмотрено';

  @override
  String get unwatched => 'Не просмотрено';

  @override
  String get seriesStatus => 'Статус серии';

  @override
  String get allLibraries => 'Все библиотеки';

  @override
  String get books => 'Книги';

  @override
  String get latestBooks => 'Новые книги';

  @override
  String get latestAudiobooks => 'Новые аудиокниги';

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
  String get bookFormatAudiobook => 'Аудиокнига';

  @override
  String bookPercentRead(int percent) {
    return 'Прочитано $percent%';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Осталось $time';
  }

  @override
  String get bookHeroRead => 'Читать';

  @override
  String get bookHeroListen => 'Слушать';

  @override
  String get author => 'Автор';

  @override
  String get unknownAuthor => 'Неизвестный автор';

  @override
  String get uncategorized => 'Без категории';

  @override
  String get overview => 'Обзор';

  @override
  String get noLibrivoxDescription =>
      'LibriVox пока не предоставил описания для этой игры.';

  @override
  String get readers => 'Читатели';

  @override
  String get openLinks => 'Открытые ссылки';

  @override
  String get librivoxPage => 'Страница LibriVox';

  @override
  String get internetArchive => 'Интернет-архив';

  @override
  String get rssFeed => 'RSS-канал';

  @override
  String get downloadZip => 'Скачать ZIP';

  @override
  String sectionCountLabel(int count) {
    return 'Разделов: $count';
  }

  @override
  String get noOpenLibraryOverview =>
      'Для этого названия пока нет обзора от Open Library.';

  @override
  String get subjects => 'Предметы';

  @override
  String get all => 'Все';

  @override
  String booksCount(int count) {
    return 'Книг: $count';
  }

  @override
  String get couldNotLoadSubject =>
      'Не удалось загрузить эту тему прямо сейчас.';

  @override
  String get audiobookDetails => 'Подробности об аудиокниге';

  @override
  String authorsCountTitle(int count) {
    return 'Авторов: $count';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аудиокниги',
      many: '$count аудиокниг',
      few: '$count аудиокниги',
      one: '$count аудиокнига',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Список треков';

  @override
  String get itemListPlaceholder => 'Список товаров появится здесь';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Удалить';

  @override
  String get save => 'Сохранить';

  @override
  String get moreLikeThis => 'Больше подобного';

  @override
  String get castAndCrew => 'Актеры и съемочная группа';

  @override
  String get collection => 'Коллекция';

  @override
  String get episodes => 'Эпизоды';

  @override
  String get seasons => 'Сезоны';

  @override
  String get chapters => 'Главы';

  @override
  String get features => 'Функции';

  @override
  String get movies => 'Фильмы';

  @override
  String get musicVideos => 'Клипы';

  @override
  String get series => 'Сериалы';

  @override
  String get other => 'Другой';

  @override
  String get discography => 'Дискография';

  @override
  String get similarArtists => 'Похожие артисты';

  @override
  String get tableOfContents => 'Оглавление';

  @override
  String get tracklist => 'Треклист';

  @override
  String discNumber(int number) {
    return 'Диск $number';
  }

  @override
  String get biography => 'Биография';

  @override
  String get authorDetails => 'Сведения об авторе';

  @override
  String get noOverviewAvailable => 'Для этого названия пока нет обзора.';

  @override
  String get noBiographyAvailable => 'Биографии этого автора не существует.';

  @override
  String get noBooksFound => 'Книг этого автора не найдено.';

  @override
  String get unableToLoadAuthorDetails =>
      'Невозможно загрузить данные об авторе прямо сейчас.';

  @override
  String firstPublished(int year) {
    return 'Первое издание: $year';
  }

  @override
  String published(int year) {
    return 'Издано в $year';
  }

  @override
  String get publicationDateUnknown => 'Дата публикации неизвестна';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сезона',
      many: '$count сезонов',
      few: '$count сезона',
      one: '$count сезон',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Закончится в $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Элементы';

  @override
  String get extras => 'Дополнения';

  @override
  String get behindTheScenes => 'Со съёмок';

  @override
  String get deletedScenes => 'Удалённые сцены';

  @override
  String get featurettes => 'Дополнительные ролики';

  @override
  String get interviews => 'Интервью';

  @override
  String get scenes => 'Сцены';

  @override
  String get shorts => 'Короткометражки';

  @override
  String timeRemaining(String time) {
    return 'Осталось $time';
  }

  @override
  String endsIn(String time) {
    return 'Завершится через $time';
  }

  @override
  String get view => 'Вид';

  @override
  String get resumeReading => 'Возобновить чтение';

  @override
  String get read => 'Читать';

  @override
  String resumeFrom(String position) {
    return 'Продолжить с $position';
  }

  @override
  String get startOver => 'Начать сначала';

  @override
  String get restart => 'Перезапуск';

  @override
  String get readOffline => 'Читать оффлайн';

  @override
  String get playOffline => 'Играть в автономном режиме';

  @override
  String get audio => 'Аудио';

  @override
  String get subtitles => 'Субтитры';

  @override
  String get version => 'Версия';

  @override
  String get cast => 'Транслировать';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Трейлер';

  @override
  String get finished => 'Законченный';

  @override
  String get unread => 'Непрочитано';

  @override
  String get favorited => 'Избранное';

  @override
  String get favorite => 'Любимый';

  @override
  String get playlist => 'Плейлист';

  @override
  String get downloaded => 'Скачано';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Скачать все';

  @override
  String get download => 'Скачать';

  @override
  String get deleteDownloaded => 'Удалить скачанное';

  @override
  String get goToSeries => 'Перейти к серии';

  @override
  String get editMetadata => 'Редактировать метаданные';

  @override
  String get less => 'Меньше';

  @override
  String get more => 'Более';

  @override
  String get deleteItem => 'Удалить элемент';

  @override
  String get deletePlaylist => 'Удалить плейлист';

  @override
  String get deletePlaylistMessage => 'Удалить этот плейлист с сервера?';

  @override
  String get deleteItemMessage => 'Удалить этот объект с сервера?';

  @override
  String get failedToDeletePlaylist => 'Не удалось удалить плейлист';

  @override
  String get failedToDeleteItem => 'Не удалось удалить элемент';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Переименовать плейлист';

  @override
  String get playlistName => 'Название плейлиста';

  @override
  String get deleteDownloadedAlbum => 'Удалить загруженный альбом';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Удалить скачанные треки альбома «$title»?';
  }

  @override
  String get downloadedTracksDeleted => 'Скачанные треки удалены.';

  @override
  String get downloadedTracksDeleteFailed =>
      'Некоторые загруженные треки не удалось удалить.';

  @override
  String get noTracksLoaded => 'Нет загруженных треков';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel: ничего не загружено';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Скачивание «$title» (элементов: $count)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Удалить «$name» с сервера? Это действие нельзя отменить.';
  }

  @override
  String get itemDeleted => 'Объект удален.';

  @override
  String get noPlayableTrailerFound => 'Играбельного трейлера не найдено.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Формат книги не поддерживается: .$extension';
  }

  @override
  String get audioTrack => 'Аудио дорожка';

  @override
  String get subtitleTrack => 'Дорожка субтитров';

  @override
  String get none => 'Нет';

  @override
  String get downloadSubtitlesLabel => 'Скачать субтитры...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Поиск с помощью плагина OpenSubtitles';

  @override
  String get downloadSubtitles => 'Скачать субтитры';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Выбранный субтитр недействителен.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Субтитры скачаны и выбраны: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Субтитры скачаны. Появление может занять некоторое время, пока Jellyfin обновит элемент.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'В сети не найдено субтитров на языке $language.';
  }

  @override
  String get selectVersion => 'Выберите версию';

  @override
  String versionNumber(int number) {
    return 'Версия $number';
  }

  @override
  String get downloadAllQuality => 'Скачать все — Качество';

  @override
  String get downloadQuality => 'Качество загрузки';

  @override
  String get originalFileNoReencoding =>
      'Оригинальный файл, без перекодирования';

  @override
  String get originalFilesNoReencoding =>
      'Оригинальные файлы, без перекодирования';

  @override
  String get noEpisodesLoaded => 'Серии не загружены';

  @override
  String downloadingItem(String name, String quality) {
    return 'Скачивание $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Удалить загруженные файлы';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Удалить локальные файлы: $typeLabel?\n\nЭто освободит место в хранилище. Позже можно скачать заново.';
  }

  @override
  String get downloadedFilesDeleted => 'Загруженные файлы удалены';

  @override
  String get failedToDeleteFiles => 'Не удалось удалить файлы';

  @override
  String get deleteFiles => 'Удалить файлы';

  @override
  String get director => 'ДИРЕКТОР';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'РЕЖИССЁРЫ';

  @override
  String get writer => 'СЦЕНАРИСТ';

  @override
  String get writers => 'СЦЕНАРИСТЫ';

  @override
  String get studio => 'СТУДИЯ';

  @override
  String studioMoreCount(int count) {
    return '+$count ещё';
  }

  @override
  String totalEpisodes(int count) {
    return 'Эпизодов: $count';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Эпизод $number';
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
      other: '$count трека',
      many: '$count треков',
      few: '$count трека',
      one: '$count трек',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count главы',
      many: '$count глав',
      few: '$count главы',
      one: '$count глава',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Дата рождения: $date';
  }

  @override
  String died(String date) {
    return 'Дата смерти: $date';
  }

  @override
  String age(int age) {
    return 'Возраст: $age';
  }

  @override
  String get showLess => 'Показать меньше';

  @override
  String get readMore => 'Читать далее';

  @override
  String get shuffle => 'Перемешать';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Перемешать всю музыку';

  @override
  String get carSignInPrompt => 'Войдите в Moon TV на телефоне';

  @override
  String get carServerUnreachable => 'Сервер недоступен';

  @override
  String downloadsCount(int count) {
    return 'Скачиваний: $count';
  }

  @override
  String get perfectMatch => 'Идеальное совпадение';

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
    return 'Для действия «$action» с внешними субтитрами нужно разрешение Jellyfin на управление субтитрами для этого пользователя.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Не удалось выполнить «$action» для субтитров: это видео не найдено.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Не удалось выполнить «$action» для внешних субтитров: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Не удалось выполнить «$action» для субтитров. Попробуйте ещё раз чуть позже.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Не удалось выполнить «$action» для внешних субтитров.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'все скачанные эпизоды «$name»';
  }

  @override
  String get deleteSeasonFiles => 'все скачанные серии этого сезона';

  @override
  String get stillWatching => 'Все еще смотрите?';

  @override
  String get unableToLoadTrailerStream =>
      'Не удалось загрузить трансляцию трейлера.';

  @override
  String get trailerTimedOut => 'Тайм-аут прицепа во время загрузки.';

  @override
  String get playbackFailedForTrailer =>
      'Не удалось воспроизвести этот трейлер.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Трансляция недоступна во время автономного воспроизведения.';

  @override
  String castActionFailed(String label, String error) {
    return 'Не удалось выполнить действие $label: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Не удалось изменить громкость трансляции: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Управление $label';
  }

  @override
  String get deviceVolume => 'Громкость устройства';

  @override
  String get unavailable => 'Недоступно';

  @override
  String get syncPosition => 'Позиция синхронизации';

  @override
  String stopCast(String label) {
    return 'Остановить $label';
  }

  @override
  String get queueIsEmpty => 'Очередь пуста';

  @override
  String trackNumber(int number) {
    return 'Трек $number';
  }

  @override
  String get remotePlayback => 'Удаленное воспроизведение';

  @override
  String get castingToGoogleCast => 'Трансляция в Google Cast';

  @override
  String get castingViaAirPlay => 'Кастинг через AirPlay';

  @override
  String get castingViaDlna => 'Трансляция через DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds сек';
  }

  @override
  String get longPressToUnlock => 'Длительное нажатие, чтобы разблокировать';

  @override
  String get off => 'Выкл.';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Авто';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Мбит/с';
  }

  @override
  String get bitrateOverride => 'Переопределение битрейта';

  @override
  String get audioDelay => 'Задержка звука';

  @override
  String delayMinusMs(int value) {
    return '-$value мс';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value мс';
  }

  @override
  String get subtitleDelay => 'Задержка субтитров';

  @override
  String get reset => 'Сбросить';

  @override
  String get playbackInformation => 'Информация о воспроизведении';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Воспроизведение';

  @override
  String get playMethod => 'Метод игры';

  @override
  String get directPlay => 'Прямая игра';

  @override
  String get transcoding => 'Транскодирование';

  @override
  String get transcodeReasons => 'Причины перекодирования';

  @override
  String get player => 'Плеер';

  @override
  String get container => 'Контейнер';

  @override
  String get bitrate => 'Битрейт';

  @override
  String get video => 'Видео';

  @override
  String get resolution => 'Разрешение';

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
  String get videoBitrate => 'Битрейт видео';

  @override
  String get track => 'Дорожка';

  @override
  String get channels => 'Каналы';

  @override
  String get audioBitrate => 'Битрейт аудио';

  @override
  String get sampleRate => 'Частота дискретизации';

  @override
  String get format => 'Формат';

  @override
  String get type => 'Тип';

  @override
  String get external => 'Внешний';

  @override
  String get embedded => 'Встроенный';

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
    return 'Ошибка сеанса $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Не удалось загрузить сведения о книге: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Встроенное приложение для рендеринга EPUB пока недоступно на этой платформе.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Этот формат (.$extension) пока нельзя открыть в приложении.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'На этой платформе недоступен встроенный рендеринг документов.';

  @override
  String get couldNotOpenExternalViewer =>
      'Не удалось открыть внешнее средство просмотра.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Не удалось открыть встроенную читалку: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Закладка на «$label» уже сохранена.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Закладка добавлена: $label';
  }

  @override
  String get noBookmarksYet =>
      'Закладок пока нет.\nКоснитесь значка закладки во время чтения, чтобы сохранить свою позицию.';

  @override
  String get noTableOfContentsAvailable => 'Оглавление недоступно';

  @override
  String pageLabel(int number) {
    return 'Страница $number';
  }

  @override
  String get position => 'Позиция';

  @override
  String get bookReader => 'Читалка книг';

  @override
  String formatExtension(String extension) {
    return 'Формат: .$extension';
  }

  @override
  String percentRead(String percent) {
    return 'Прочитано $percent%';
  }

  @override
  String get updating => 'Обновление...';

  @override
  String get markUnread => 'Отметить как непрочитанное';

  @override
  String get markAsRead => 'Отметить как прочитанное';

  @override
  String get reloadReader => 'Перезагрузить читалку';

  @override
  String get noPagesFound => 'Страницы не найдены.';

  @override
  String get failedToDecodePageImage =>
      'Не удалось декодировать изображение страницы.';

  @override
  String resetZoom(String zoom) {
    return 'Сбросить масштаб (${zoom}x)';
  }

  @override
  String get singlePage => 'Одна страница';

  @override
  String get twoPageSpread => 'Двухстраничный разворот';

  @override
  String get addBookmark => 'Добавить закладку';

  @override
  String get bookmarksEllipsis => 'Закладки...';

  @override
  String get markedAsRead => 'Отмечено как прочитанное';

  @override
  String get markedAsUnread => 'Помечено как непрочитанное';

  @override
  String failedToUpdateReadState(String error) {
    return 'Не удалось изменить статус прочтения: $error';
  }

  @override
  String get themeSystem => 'Тема: Система';

  @override
  String get themeLight => 'Тема: Свет';

  @override
  String get themeDark => 'Тема: Темная';

  @override
  String get themeSepia => 'Тема: Сепия';

  @override
  String get invertColorsFixedLayout =>
      'Инвертировать цвета (фиксированный макет)';

  @override
  String get invertColorsPdf => 'Инвертировать цвета (PDF)';

  @override
  String get preparingInAppReader =>
      'Подготовка встроенной программы чтения...';

  @override
  String get pdfDataNotAvailable => 'Данные PDF недоступны.';

  @override
  String get readerFallbackModeActive => 'Резервный режим чтения активен';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Эта платформа не поддерживает встроенный движок документов для файлов $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Используйте Reload Reader после переключения на поддерживаемую целевую платформу (Android, iOS, macOS).';

  @override
  String get openExternally => 'Открыть внешне';

  @override
  String get noEpubChaptersFound => 'Главы EPUB не найдены.';

  @override
  String get readerNotReady => 'Читалка не готова.';

  @override
  String get seriesRecordings => 'Записи серий';

  @override
  String get now => 'Сейчас';

  @override
  String get sports => 'Спорт';

  @override
  String get news => 'Новости';

  @override
  String get kids => 'Дети';

  @override
  String get premiere => 'Премьера';

  @override
  String get guideTimeline => 'Руководство по временной шкале';

  @override
  String failedToLoadGuide(String error) {
    return 'Не удалось загрузить телепрограмму: $error';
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
  String get noChannelsFound => 'Каналы не найдены';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'ЖИТЬ';

  @override
  String guideNextProgram(String time, String title) {
    return 'Далее: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'Осталось $minutes мин';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'Осталось $hours ч';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'Осталось $hours ч $minutes мин';
  }

  @override
  String get movie => 'Фильм';

  @override
  String get removedFromFavoriteChannels => 'Удален из избранных каналов.';

  @override
  String get addedToFavoriteChannels => 'Добавлено в избранные каналы';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Не удалось обновить любимый канал.';

  @override
  String get unfavoriteChannel => 'Удалить любимый канал';

  @override
  String get favoriteChannel => 'Любимый канал';

  @override
  String get record => 'Записать';

  @override
  String get cancelRecordingAction => 'Отменить запись';

  @override
  String get programSetToRecord => 'Запись передачи запланирована';

  @override
  String get recordingCancelled => 'Запись отменена';

  @override
  String get unableToCreateRecording => 'Не удалось создать запись';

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
  String get watch => 'Смотреть';

  @override
  String get close => 'Закрыть';

  @override
  String failedToPlayChannel(String name) {
    return 'Не удалось воспроизвести $name';
  }

  @override
  String get failedToLoadRecordings => 'Не удалось загрузить записи.';

  @override
  String get scheduledInNext24Hours => 'Запланировано на ближайшие 24 часа';

  @override
  String get recentRecordings => 'Недавние записи';

  @override
  String get tvSeries => 'Сериал';

  @override
  String get failedToLoadSchedule => 'Не удалось загрузить расписание.';

  @override
  String get noScheduledRecordings => 'Нет запланированных записей';

  @override
  String get cancelRecording => 'Отменить запись?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Отменить запланированную запись «$name»?';
  }

  @override
  String get no => 'Нет';

  @override
  String get yesCancel => 'Да, отменить';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Не удалось отменить запись.';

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
      'Не удалось загрузить записи серии.';

  @override
  String get noSeriesRecordings => 'Нет записей серий';

  @override
  String get cancelSeriesRecording => 'Отменить запись серии';

  @override
  String get cancelSeriesRecordingQuestion => 'Отменить запись серии?';

  @override
  String stopRecordingName(String name) {
    return 'Остановить запись «$name»?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Не удалось отменить запись серии.';

  @override
  String get searchThisLibrary => 'Искать в этой библиотеке...';

  @override
  String get searchEllipsis => 'Поиск...';

  @override
  String noResultsForQuery(String query) {
    return 'Нет результатов по запросу «$query»';
  }

  @override
  String searchFailedError(String error) {
    return 'Ошибка поиска: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Тип учетной записи «Обнаружить»';

  @override
  String get jellyfinAccount => 'Учетная запись сервера';

  @override
  String get localAccount => 'Местный';

  @override
  String get savedMedia => 'Сохраненные медиа';

  @override
  String get tvShows => 'ТВ-шоу';

  @override
  String get music => 'Музыка';

  @override
  String get musicAlbums => 'Музыкальные альбомы';

  @override
  String get noMediaInFilter => 'В этом фильтре нет медиафайлов';

  @override
  String get noDownloadedMediaYet => 'Пока нет загруженных медиафайлов';

  @override
  String get browseLibrary => 'Просмотреть библиотеку';

  @override
  String get deleteDownload => 'Удалить загрузку';

  @override
  String removeItemAndFiles(String name) {
    return 'Удалить «$name» и его файлы?';
  }

  @override
  String tracksCount(int count) {
    return 'Треков: $count';
  }

  @override
  String get album => 'Альбом';

  @override
  String get playAlbum => 'Воспроизвести альбом';

  @override
  String failedToLoadAlbum(String error) {
    return 'Не удалось загрузить альбом: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Для «$name» нет скачанных треков.';
  }

  @override
  String get season => 'Сезон';

  @override
  String get errorLoadingEpisodes => 'Не удалось загрузить выпуски.';

  @override
  String get noDownloadedEpisodes => 'Нет загруженных серий';

  @override
  String get deleteEpisode => 'Удалить эпизод';

  @override
  String removeName(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'С$season Э$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'Эпизод $number';
  }

  @override
  String get seriesNotFound => 'Серия не найдена';

  @override
  String get errorLoadingSeries => 'Ошибка загрузки серии.';

  @override
  String get downloadedEpisodes => 'Скачанные эпизоды';

  @override
  String seasonNumber(int number) {
    return 'Сезон $number';
  }

  @override
  String seasonChip(int number) {
    return 'С$number';
  }

  @override
  String get specials => 'Специальные предложения';

  @override
  String get deleteSeason => 'Удалить сезон';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Удалить все скачанные эпизоды сезона «$season»?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count эпизода',
      many: '$count эпизодов',
      few: '$count эпизода',
      one: '$count эпизод',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Управление хранилищем';

  @override
  String get storageBreakdown => 'Распределение хранилища';

  @override
  String get downloadedItems => 'Загруженные элементы';

  @override
  String get deleteAllDownloads => 'Удалить все загрузки';

  @override
  String get deleteAllDownloadsWarning =>
      'При этом будут удалены все загруженные медиафайлы, и это действие нельзя будет отменить.';

  @override
  String get deleteAll => 'Удалить все';

  @override
  String get deleteSelected => 'Удалить выбранное';

  @override
  String deleteSelectedCount(int count) {
    return 'Удалить скачанные элементы ($count)?';
  }

  @override
  String get musicAndAudiobooks => 'Музыка и аудиокниги';

  @override
  String get images => 'Изображения';

  @override
  String get database => 'База данных';

  @override
  String ofStorageLimit(String limit) {
    return 'из лимита $limit';
  }

  @override
  String get settings => 'Настройки';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Аутентификация';

  @override
  String get autoLoginServerManagement =>
      'Автоматический вход, управление сервером';

  @override
  String get pinCode => 'ПИН-код';

  @override
  String get setUpPinCodeProtection => 'Настройте защиту PIN-кодом';

  @override
  String get parentalControls => 'Родительский контроль';

  @override
  String get contentRatingRestrictions => 'Ограничения по рейтингу контента';

  @override
  String get bitRateResolutionBehavior => 'Битрейт, разрешение, поведение';

  @override
  String get languageSizeAppearance => 'Язык, размер, внешний вид';

  @override
  String get qualityStorage => 'Качество, хранение';

  @override
  String get serverSyncAndPluginStatus =>
      'Синхронизация сервера и статус плагина';

  @override
  String get mediaRequestIntegration => 'Интеграция медиа-запросов';

  @override
  String get switchServer => 'Переключить сервер';

  @override
  String get signOut => 'Выход';

  @override
  String get versionLicenses => 'Версия, лицензии';

  @override
  String get account => 'Счет';

  @override
  String get signInAndSecurity => 'Вход и безопасность';

  @override
  String get administration => 'Администрация';

  @override
  String get serverSettingsUsersLibraries =>
      'Настройки сервера, пользователи, библиотеки';

  @override
  String get customization => 'Кастомизация';

  @override
  String get themeAndLayout => 'Тема и макет';

  @override
  String get videoAndSubtitles => 'Видео и субтитры';

  @override
  String get integrations => 'Интеграции';

  @override
  String get pluginAndRequests => 'Плагин и запросы';

  @override
  String get customizeAccountPlaybackInterface =>
      'Настройте учетную запись, воспроизведение и поведение интерфейса.';

  @override
  String optionsCount(int count) {
    return 'Параметров: $count';
  }

  @override
  String get themeAndAppearance => 'Тема и внешний вид';

  @override
  String get focusBorderColor => 'Цвет границы фокуса';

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
  String get watchedIndicators => 'Наблюдаемые индикаторы';

  @override
  String get always => 'Всегда';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Скрыть непросмотренные';

  @override
  String get episodesOnly => 'Только эпизоды';

  @override
  String get never => 'Никогда';

  @override
  String get focusExpansionAnimation => 'Анимация расширения фокуса';

  @override
  String get desktopUiScale =>
      'Масштаб пользовательского интерфейса рабочего стола';

  @override
  String get scaleFocusedCards =>
      'Масштабируйте сфокусированные или наведенные карты и плитки';

  @override
  String get backgroundBackdrops => 'Фоновые изображения';

  @override
  String get showBackdropImages =>
      'Показывать фоновые изображения позади контента';

  @override
  String get seriesThumbnails => 'Миниатюры серий';

  @override
  String get seriesThumbnailsDescription =>
      'Только эпизоды: используйте обложку серии, соответствующую каждому типу изображения строки.';

  @override
  String get homeRowInfoOverlay => 'Наложение информации о домашней строке';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Показывать заголовок и метаданные при просмотре главных строк';

  @override
  String get clockDisplay => 'Дисплей часов';

  @override
  String get inMenus => 'В меню';

  @override
  String get inVideo => 'В видео';

  @override
  String get seasonalEffects => 'Сезонные эффекты';

  @override
  String get seasonalEffectsDescription =>
      'Визуальные эффекты и сезонные украшения';

  @override
  String get snow => 'Снег';

  @override
  String get fireworks => 'Фейерверк';

  @override
  String get confetti => 'Конфетти';

  @override
  String get fallingLeaves => 'Падающие листья';

  @override
  String get themeMusic => 'Музыкальная тема';

  @override
  String get playThemeMusicOnDetailPages =>
      'Воспроизведение музыкальной темы на страницах сведений.';

  @override
  String get themeMusicVolume => 'Громкость музыкальной темы';

  @override
  String get themeMusicSettingsSubtitle =>
      'Страницы сведений, ряды на главной и громкость';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Музыкальная тема в домашних рядах';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Играть при просмотре главного экрана';

  @override
  String get loopThemeMusic => 'Зациклить заглавную музыку';

  @override
  String get loopThemeMusicSubtitle =>
      'Повторять трек, а не проигрывать его один раз';

  @override
  String get detailsBackgroundBlur => 'Детали размытия фона';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '$value пикс.';
  }

  @override
  String get browsingBackgroundBlur => 'Просмотр размытия фона';

  @override
  String get maxStreamingBitrate => 'Максимальный битрейт потоковой передачи';

  @override
  String get maxResolution => 'Максимальное разрешение';

  @override
  String get playerZoomMode => 'Режим масштабирования игрока';

  @override
  String get settingsScrollWheelAction => 'Колёсико мыши';

  @override
  String get settingsScrollWheelActionDescription =>
      'Выберите, что делает прокрутка колёсиком мыши поверх видео во время воспроизведения.';

  @override
  String get scrollWheelActionOff => 'Выкл.';

  @override
  String get scrollWheelActionSeek => 'Перемотка (вперёд / назад)';

  @override
  String get scrollWheelActionVolume => 'Громкость';

  @override
  String get playerTooltipVolume => 'Громкость';

  @override
  String get fit => 'Соответствовать';

  @override
  String get autoCrop => 'Автоматическая обрезка';

  @override
  String get stretch => 'Потягиваться';

  @override
  String get refreshRateSwitching => 'Переключение частоты обновления';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Масштабирование на ТВ';

  @override
  String get scaleOnDevice => 'Масштабирование на устройстве';

  @override
  String get trickPlay => 'Трюк-игра';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Показывать миниатюры предварительного просмотра при поиске';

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
  String get showDescriptionOnPause => 'Показать описание на паузе';

  @override
  String get dimVideoShowOverview =>
      'Затемнять видео и показывать обзорный текст во время паузы';

  @override
  String get osdLockButton => 'Кнопка блокировки экранного меню';

  @override
  String get osdLockButtonDescription =>
      'Показать кнопку блокировки, которая блокирует сенсорный ввод до длительного нажатия';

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
  String get audioBehavior => 'Звуковое поведение';

  @override
  String get directStream => 'Прямая трансляция';

  @override
  String get downmixToStereo => 'Сведение в стерео';

  @override
  String get defaultAudioLanguage => 'Язык аудио по умолчанию';

  @override
  String get fallbackAudioLanguage => 'Запасной язык звука';

  @override
  String get preferDefaultAudioTrack => 'Предпочитать дорожку по умолчанию';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Предпочитать оригинальную звуковую дорожку локализованному дубляжу.';

  @override
  String get preferAudioDescription => 'Предпочитать тифлокомментарии';

  @override
  String get preferAudioDescriptionDescription =>
      'Предпочитать дорожки с тифлокомментариями обычным.';

  @override
  String get transcodingAudio => 'Транскодирование (звук)';

  @override
  String get directStreamRemux => 'Прямой поток (ремукс)';

  @override
  String get transcodingBitrateOrResolution =>
      'Транскодирование (битрейт или разрешение)';

  @override
  String get transcodingVideoAndAudio => 'Транскодирование (видео и звук)';

  @override
  String get transcodingVideo => 'Транскодирование (видео)';

  @override
  String get autoServerDefault => 'Авто (по умолчанию для сервера)';

  @override
  String get english => 'Английский';

  @override
  String get spanish => 'испанский';

  @override
  String get french => 'Французский';

  @override
  String get german => 'немецкий';

  @override
  String get italian => 'итальянский';

  @override
  String get portuguese => 'португальский';

  @override
  String get japanese => 'японский';

  @override
  String get korean => 'корейский';

  @override
  String get chinese => 'китайский';

  @override
  String get russian => 'Русский';

  @override
  String get arabic => 'арабский';

  @override
  String get hindi => 'хинди';

  @override
  String get dutch => 'Голландский';

  @override
  String get swedish => 'Шведский';

  @override
  String get norwegian => 'норвежский';

  @override
  String get danish => 'датский';

  @override
  String get finnish => 'финский';

  @override
  String get polish => 'Польский';

  @override
  String get ac3Passthrough => 'Передача AC3';

  @override
  String get dtsPassthrough => 'Передача DTS';

  @override
  String get trueHdSupport => 'Поддержка TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Битовый поток звука DTS только для AVR; требуется поддержка ресивера и исходная дорожка DTS';

  @override
  String get settingsAudioFallbackCodec => 'Запасной аудиокодек';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Выберите формат для транскодирования многоканального звука, когда исходный поток нельзя воспроизвести напрямую или передать без обработки.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Автоопределение\n(рекомендуется)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(по умолчанию)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(только стерео)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(экономичный)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(без потерь)';

  @override
  String get settingsMaxAudioChannels => 'Максимум аудиоканалов';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Укажите максимальное число каналов вашей аудиосистемы. Звук с большим числом каналов будет сведён или преобразован под этот предел.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Автоопределение\n(по оборудованию)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 моно';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 стерео';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 объёмный';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 квадрофония';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 объёмный';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 объёмный';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 объёмный';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 объёмный';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (дополнительно)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough кодеков';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Включайте только форматы, которые поддерживает ваш ресивер или приёмник HDMI.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 Passthrough';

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
  String get settingsDetectedAudioCapabilities =>
      'Обнаруженные возможности звука';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Данные о текущих возможностях устройства пока недоступны.';

  @override
  String get settingsAudioRouteLabel => 'Маршрут';

  @override
  String get settingsAudioDecodeLabel => 'Декодирование';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'Маршрут HD-звука';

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
  String get settingsAudioRouteHeadphones => 'Наушники';

  @override
  String settingsAudioPcmChannels(int count) {
    return 'PCM, $count кан.';
  }

  @override
  String get settingsAudioDiagnostics => 'Диагностика';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Уровень видео';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Диапазон видео';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Кодек субтитров';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Разрешённые аудиокодеки';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'Аудиокодеки HLS MPEG-TS';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'Аудиокодеки HLS fMP4';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'audio-spdif passthrough';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute =>
      'Активный аудиомаршрут';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Поддержка HD-звука маршрутом';

  @override
  String get nightMode => 'Ночной режим';

  @override
  String get compressDynamicRange => 'Сжать динамический диапазон';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'Расширенный mpv';

  @override
  String get enableCustomMpvConf => 'Включить пользовательский mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Примените указанный пользователем файл mpv.conf перед началом воспроизведения.';

  @override
  String get unsafeAdvancedMpvOptions =>
      'Небезопасные дополнительные параметры mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'Разрешить более широкий набор параметров mpv. Может нарушить поведение воспроизведения.';

  @override
  String get hardwareDecoding => 'Аппаратное декодирование';

  @override
  String get hardwareDecodingSubtitle =>
      'Может улучшить производительность, но может вызвать проблемы с воспроизведением на некоторых устройствах.';

  @override
  String get nextUpAndQueuing => 'Далее и очередь';

  @override
  String get nextUpDisplay => 'Следующий дисплей';

  @override
  String get extended => 'Расширенный';

  @override
  String get minimal => 'Минимальный';

  @override
  String get nextUpTimeout => 'Следующий тайм-аут';

  @override
  String secondsValue(int value) {
    return '$value с';
  }

  @override
  String get mediaQueuing => 'Медиа-очередь';

  @override
  String get autoQueueNextEpisodes =>
      'Автоматическая постановка в очередь следующих выпусков';

  @override
  String get stillWatchingPrompt => 'Все еще смотрю Подсказка';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'После $episodes эпизодов / $hours ч';
  }

  @override
  String get resumeAndSkip => 'Возобновить и пропустить';

  @override
  String get resumeRewind => 'Возобновить перемотку назад';

  @override
  String get unpauseRewind => 'Возобновить перемотку назад';

  @override
  String get fiveSeconds => '5 секунд';

  @override
  String get tenSeconds => '10 секунд';

  @override
  String get fifteenSeconds => '15 секунд';

  @override
  String get thirtySeconds => '30 секунд';

  @override
  String get skipBackLength => 'Пропустить длину спины';

  @override
  String get skipForwardLength => 'Пропустить длину вперед';

  @override
  String get customMpvConfPath => 'Пользовательский путь к mpv.conf';

  @override
  String get notSetMpvConf =>
      'Не установлено. Moon TV попробует использовать mpv.conf по умолчанию в папках app/data.';

  @override
  String get selectMpvConf => 'Выберите mpv.conf';

  @override
  String get pathToMpvConf => '/путь/к/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Настройки стиля (размер, цвет, смещение) применяются к текстовым субтитрам (SRT, VTT, TTML). Субтитры ASS/SSA используют собственный встроенный стиль, если не отключена функция «ASS/SSA Direct Play». Растровые субтитры (PGS, DVB, VobSub) нельзя изменить.';

  @override
  String get defaultSubtitleLanguage => 'Язык субтитров по умолчанию';

  @override
  String get defaultToNoSubtitles => 'По умолчанию нет субтитров';

  @override
  String get turnOffSubtitlesByDefault => 'Отключить субтитры по умолчанию';

  @override
  String get subtitleSize => 'Размер субтитров';

  @override
  String get textFillColor => 'Цвет заливки текста';

  @override
  String get backgroundColor => 'Цвет фона';

  @override
  String get textStrokeColor => 'Цвет обводки текста';

  @override
  String get subtitleCustomization => 'Настройка субтитров';

  @override
  String get subtitleCustomizationDescription =>
      'Настройте внешний вид субтитров';

  @override
  String get subtitleMode => 'Режим субтитров';

  @override
  String get subtitleModeFlagged => 'По флагу';

  @override
  String get subtitleModeAlways => 'Всегда';

  @override
  String get subtitleModeForeign => 'Иностранные';

  @override
  String get subtitleModeForced => 'Форсированные';

  @override
  String get subtitleModeFlaggedDescription =>
      'Воспроизводит дорожки, помеченные в метаданных файла как «default» или «forced».';

  @override
  String get subtitleModeAlwaysDescription =>
      'Автоматически загружает и показывает субтитры при каждом запуске видео.';

  @override
  String get subtitleModeForeignDescription =>
      'Автоматически включает субтитры, если звуковая дорожка по умолчанию на иностранном языке.';

  @override
  String get subtitleModeForcedDescription =>
      'Загружает только субтитры с явным флагом «forced».';

  @override
  String get subtitleModeNoneDescription =>
      'Полностью отключает автоматическую загрузку субтитров.';

  @override
  String get fallbackSubtitleLanguage => 'Запасной язык субтитров';

  @override
  String get subtitleStream => 'Поток субтитров';

  @override
  String get subtitlePreviewText =>
      'Быстрая коричневая лиса перепрыгивает через ленивую собаку';

  @override
  String get verticalOffset => 'Вертикальное смещение';

  @override
  String get pgsDirectPlay => 'Прямая игра PGS';

  @override
  String get directPlayPgsSubtitles => 'Прямое воспроизведение субтитров PGS';

  @override
  String get assSsaDirectPlay => 'Прямое воспроизведение ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Субтитры прямого воспроизведения ASS/SSA';

  @override
  String get white => 'Белый';

  @override
  String get black => 'Черный';

  @override
  String get yellow => 'Желтый';

  @override
  String get green => 'Зеленый';

  @override
  String get cyan => 'Голубой';

  @override
  String get red => 'Красный';

  @override
  String get transparent => 'Прозрачный';

  @override
  String get semiTransparentBlack => 'Полупрозрачный черный';

  @override
  String get global => 'Глобальный';

  @override
  String get desktop => 'Рабочий стол';

  @override
  String get mobile => 'Мобильный';

  @override
  String get tv => 'ТВ';

  @override
  String loadedProfileSettings(String profile) {
    return 'Настройки профиля «$profile» загружены.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Не удалось загрузить настройки профиля «$profile».';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Локальные настройки синхронизированы с профилем «$profile».';
  }

  @override
  String get customizationProfile => 'Профиль настройки';

  @override
  String get customizationProfileDescription =>
      'Выберите профиль для загрузки, редактирования и синхронизации. Global применяется везде, если только профиль устройства не переопределяет его. Зеленая точка обозначает текущий профиль устройства.';

  @override
  String get loadProfile => 'Загрузить профиль';

  @override
  String get syncing => 'Синхронизация...';

  @override
  String get syncToProfile => 'Синхронизировать с профилем';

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
  String get profileSyncHidden => 'Синхронизация профиля скрыта';

  @override
  String get enablePluginSyncDescription =>
      'Включите синхронизацию серверных плагинов в настройках плагина, чтобы отобразить здесь элементы управления профилем.';

  @override
  String get quality => 'Качество';

  @override
  String get defaultDownloadQuality => 'Качество загрузки по умолчанию';

  @override
  String get network => 'Сеть';

  @override
  String get wifiOnlyDownloads => 'Загрузки только для Wi-Fi';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Показывать загрузки на сервере';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Разрешить администратору сервера видеть ваши транскодированные загрузки на панели управления';

  @override
  String get onlyDownloadOnWifi => 'Загрузка только при подключении к Wi-Fi';

  @override
  String get storage => 'Хранилище';

  @override
  String get storageUsed => 'Используемое хранилище';

  @override
  String get manage => 'Управлять';

  @override
  String get calculating => 'Расчет...';

  @override
  String get downloadLocation => 'Местоположение загрузки';

  @override
  String get defaultLabel => 'По умолчанию';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Сохранить в папку «Загрузки»';

  @override
  String get downloadsVisibleToOtherApps =>
      'Загрузки/MoonTV, видны другим приложениям';

  @override
  String get dangerZone => 'Опасная зона';

  @override
  String get clearAllDownloads => 'Очистить все загрузки';

  @override
  String get original => 'Оригинал';

  @override
  String get changeDownloadLocation => 'Изменить место загрузки';

  @override
  String get changeDownloadLocationDescription =>
      'Новые загрузки будут сохраняться в выбранную папку. Существующие загрузки останутся в своем текущем местоположении, и ими можно будет управлять в настройках хранилища.';

  @override
  String get confirm => 'Подтверждать';

  @override
  String get cannotWriteToFolder =>
      'Невозможно выполнить запись в выбранную папку. Пожалуйста, выберите другое место или предоставьте разрешения на хранение.';

  @override
  String get saveToDownloadsFolderQuestion => 'Сохранить в папку «Загрузки»?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Загруженные медиафайлы будут сохранены в папке «Загрузки/MoonTV» на вашем устройстве. Эти файлы будут видны другим приложениям, таким как ваша галерея или музыкальный проигрыватель.\n\nСуществующие загрузки останутся в своем текущем местоположении.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Давать возможность';

  @override
  String get clearAllDownloadsWarning =>
      'Это приведет к удалению всех загруженных медиафайлов, и это действие нельзя будет отменить.';

  @override
  String get clearAll => 'Очистить все';

  @override
  String get navigationStyle => 'Стиль навигации';

  @override
  String get topBar => 'Топ-бар';

  @override
  String get leftSidebar => 'Левая боковая панель';

  @override
  String get showShuffleButton => 'Показать кнопку «Перемешать»';

  @override
  String get showGenresButton => 'Кнопка «Показать жанры»';

  @override
  String get showFavoritesButton => 'Показать кнопку «Избранное»';

  @override
  String get showLibrariesInToolbar =>
      'Показать библиотеки на панели инструментов';

  @override
  String get navbarAlwaysExpanded =>
      'Всегда показывать подписи в панели навигации';

  @override
  String get showSeerrButton => 'Показывать кнопку «Обнаружить»';

  @override
  String get navbarOpacity => 'Непрозрачность панели навигации';

  @override
  String get navbarColor => 'Цвет панели навигации';

  @override
  String get gray => 'Серый';

  @override
  String get darkBlue => 'Темно-синий';

  @override
  String get purple => 'Фиолетовый';

  @override
  String get teal => 'Бирюзовый';

  @override
  String get navy => 'Военно-морской';

  @override
  String get charcoal => 'Древесный уголь';

  @override
  String get brown => 'Коричневый';

  @override
  String get darkRed => 'Темно-красный';

  @override
  String get darkGreen => 'Темно-зеленый';

  @override
  String get slate => 'Шифер';

  @override
  String get indigo => 'Индиго';

  @override
  String get libraryDisplay => 'Дисплей библиотеки';

  @override
  String get posterSize => 'Размер плаката';

  @override
  String get extraLarge => 'Очень большой';

  @override
  String get imageType => 'Тип изображения';

  @override
  String get posterLabel => 'Плакат';

  @override
  String get thumbnailLabel => 'Миниатюра';

  @override
  String get bannerLabel => 'Баннер';

  @override
  String get overridePerLibrarySettings =>
      'Переопределить настройки для каждой библиотеки';

  @override
  String get applyImageTypeToAllLibraries =>
      'Применить тип изображения ко всем библиотекам';

  @override
  String get multiServerLibraries => 'Многосерверные библиотеки';

  @override
  String get showLibrariesFromAllServers =>
      'Показать библиотеки со всех подключенных серверов';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Включить просмотр папок';

  @override
  String get showFolderBrowsingOption => 'Показать опцию просмотра папок';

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
  String get groupItemsIntoCollections => 'Группировать элементы в коллекции';

  @override
  String get hideCollectionAssociatedItems =>
      'Скрывать элементы, входящие в коллекции, при просмотре библиотек';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'О группировке библиотек';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Чтобы использовать эту настройку, убедитесь, что параметры «Группировать фильмы в коллекции» и (или) «Группировать сериалы в коллекции» включены в настройках отображения вашей библиотеки на сервере.';

  @override
  String get libraryVisibility => 'Видимость библиотеки';

  @override
  String get libraryVisibilityDescription =>
      'Переключить видимость домашней страницы для каждой библиотеки. Перезапустите Moon TV, чтобы изменения вступили в силу.';

  @override
  String get showInNavigation => 'Показать в навигации';

  @override
  String get showInLatestMedia => 'Показать в последних СМИ';

  @override
  String get sourceLibraries => 'Исходные библиотеки';

  @override
  String get unknown => 'Неизвестный';

  @override
  String get sourceCollections => 'Исходные коллекции';

  @override
  String get excludedGenres => 'Исключенные жанры';

  @override
  String get selectAll => 'Выбрать все';

  @override
  String itemsSelected(int count) {
    return 'Выбрано: $count';
  }

  @override
  String get mediaBar => 'Медиа-бар';

  @override
  String get mediaSources => 'Источники СМИ';

  @override
  String get behavior => 'Поведение';

  @override
  String get seconds => 'секунды';

  @override
  String get localPreviews => 'Локальные превью';

  @override
  String get localPreviewsDescription =>
      'Настройте предварительный просмотр трейлера, мультимедиа и аудио.';

  @override
  String get mediaBarMode => 'Стиль медиа-бара';

  @override
  String get mediaBarModeDescription =>
      'Выберите один из вариантов оформления панели управления медиафайлами или отключите её';

  @override
  String get mediaBarModeMoonfin => 'Классический';

  @override
  String get mediaBarModeMakd => 'МакД';

  @override
  String get mediaBarModeOff => 'Выкл.';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Включить медиа-панель';

  @override
  String get showFeaturedContentSlideshow =>
      'Показывать слайд-шоу избранного контента на главной странице';

  @override
  String get contentType => 'Тип контента';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Фильмы и телешоу';

  @override
  String get moviesOnly => 'Только фильмы';

  @override
  String get tvShowsOnly => 'Только телешоу';

  @override
  String get itemCount => 'Количество предметов';

  @override
  String get noneSelected => 'Ничего не выбрано';

  @override
  String get noneExcluded => 'Никто не исключен';

  @override
  String get autoAdvance => 'Авто Продвижение';

  @override
  String get autoAdvanceSlides => 'Автоматический переход к следующему слайду';

  @override
  String get autoAdvanceInterval => 'Интервал автоматического продвижения';

  @override
  String get trailerPreview => 'Предварительный просмотр трейлера';

  @override
  String get autoPlayTrailers =>
      'Автовоспроизведение трейлеров на медиабаре через 3 секунды.';

  @override
  String get trailerAudio => 'Звук трейлеров';

  @override
  String get enableTrailerAudio => 'Включить звук трейлеров в медиапанели';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'Предварительный просмотр эпизода';

  @override
  String get mediaPreview => 'Предварительный просмотр мультимедиа';

  @override
  String get episodePreviewDescription =>
      'Воспроизведите 30-секундный предварительный просмотр карточек с фокусом, наведением или длительным нажатием.';

  @override
  String get mediaPreviewDescription =>
      'Воспроизведите 30-секундный предварительный просмотр карточек с фокусом, наведением или длительным нажатием.';

  @override
  String get previewAudio => 'Предварительный просмотр аудио';

  @override
  String get enablePreviewAudio =>
      'Включить звук для превью трейлеров и эпизодов';

  @override
  String get latestMedia => 'Последние СМИ';

  @override
  String get recentlyReleased => 'Недавно выпущенный';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Мои медиа';

  @override
  String get myMediaSmall => 'Мои медиа (маленькие)';

  @override
  String get continueWatching => 'Продолжить просмотр';

  @override
  String get resumeAudio => 'Возобновить аудио';

  @override
  String get resumeBooks => 'Возобновить книги';

  @override
  String get activeRecordings => 'Активные записи';

  @override
  String get nextUp => 'Далее';

  @override
  String get playlists => 'Плейлисты';

  @override
  String get liveTV => 'Прямой эфир';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Главная Разделы';

  @override
  String get resetToDefaults => 'Сбросить настройки по умолчанию';

  @override
  String get homeRowPosterSize => 'Размер плаката домашнего ряда';

  @override
  String get perRowImageTypeSelection =>
      'Выбор типа изображения для каждой строки';

  @override
  String get configureImageTypeForEachRow =>
      'Настройте тип изображения для каждой включенной главной строки';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Объединить Продолжить просмотр и следующее';

  @override
  String get combineBothRows => 'Объедините оба ряда в один домашний раздел.';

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
  String get fullScreenRows => 'Развёрнутые ряды на главной';

  @override
  String get fullScreenRowsDescription =>
      'Показывать не больше одного ряда на экране';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Тип изображения по строкам';

  @override
  String get perRowSettings => 'Настройки для каждой строки';

  @override
  String get autoLogin => 'Автоматический вход';

  @override
  String get lastUser => 'Последний пользователь';

  @override
  String get currentUser => 'Текущий пользователь';

  @override
  String get alwaysAuthenticate => 'Всегда аутентифицироваться';

  @override
  String get requirePasswordWithToken =>
      'Требовать пароль даже с сохраненным токеном';

  @override
  String get confirmExit => 'Подтвердить выход';

  @override
  String get showConfirmationBeforeExiting =>
      'Показывать подтверждение перед выходом';

  @override
  String get blockContentWithRatings =>
      'Блокируйте контент со следующими рейтингами:';

  @override
  String get noContentRatingsFound =>
      'На этом сервере пока не найдено ни одного рейтинга контента.';

  @override
  String get couldNotLoadServerRatings =>
      'Не удалось загрузить рейтинги серверов. Показаны только сохраненные оценки.';

  @override
  String get couldNotRefreshRatings =>
      'Не удалось обновить рейтинги с сервера. Показаны сохраненные оценки.';

  @override
  String get enablePinCode => 'Включить PIN-код';

  @override
  String get requirePinToAccess =>
      'Требовать PIN-код для доступа к вашей учетной записи';

  @override
  String get changePin => 'Изменить ПИН-код';

  @override
  String get setNewPinCode => 'Установите новый PIN-код';

  @override
  String get removePin => 'Удалить PIN-код';

  @override
  String get removePinProtection => 'Удалить защиту PIN-кодом';

  @override
  String get screensaver => 'Заставка';

  @override
  String get inAppScreensaver => 'Заставка в приложении';

  @override
  String get enableBuiltInScreensaver => 'Включите встроенную заставку';

  @override
  String get mode => 'Режим';

  @override
  String get libraryArt => 'Библиотечное искусство';

  @override
  String get logo => 'Логотип';

  @override
  String get clock => 'Часы';

  @override
  String get timeout => 'Тайм-аут';

  @override
  String minutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String get dimmingLevel => 'Уровень затемнения';

  @override
  String get maxAgeRating => 'Максимальный возрастной рейтинг';

  @override
  String get any => 'Любой';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Требовать возрастной рейтинг';

  @override
  String get onlyShowRatedContent => 'Показывать только рейтинговый контент';

  @override
  String get showClock => 'Показать часы';

  @override
  String get displayClockDuringScreensaver =>
      'Отображать часы во время заставки';

  @override
  String get clockModeStatic => 'Статичные';

  @override
  String get clockModeBouncing => 'Прыгающие';

  @override
  String get rottenTomatoesCritics => 'Тухлые помидоры (критики)';

  @override
  String get rottenTomatoesAudience => 'Тухлые помидоры (Аудитория)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Метакритик';

  @override
  String get metacriticUser => 'Метакритик (Пользователь)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'почтовый ящик';

  @override
  String get myAnimeList => 'МойАнимеСписок';

  @override
  String get aniList => 'АниЛист';

  @override
  String get communityRating => 'Рейтинг сообщества';

  @override
  String get ratings => 'Рейтинги';

  @override
  String get additionalRatings => 'Дополнительные рейтинги';

  @override
  String get showMdbListAndTmdbRatings => 'Показать рейтинги MDBList и TMDB';

  @override
  String get ratingLabels => 'Рейтинговые этикетки';

  @override
  String get showLabelsNextToIcons =>
      'Показывать метки рядом со значками рейтинга';

  @override
  String get ratingBadges => 'Рейтинговые значки';

  @override
  String get showDecorativeBadges =>
      'Показывать декоративные значки позади оценок';

  @override
  String get episodeRatings => 'Рейтинги эпизодов';

  @override
  String get showRatingsOnEpisodes => 'Показывать рейтинги отдельных серий';

  @override
  String get ratingSources => 'Источники рейтинга';

  @override
  String get ratingSourcesDescription =>
      'Включите и измените порядок источников рейтингов, отображаемых в приложении.';

  @override
  String get pluginLabel => 'Плагин Moonbase';

  @override
  String get pluginDetected => 'Плагин обнаружен';

  @override
  String get pluginNotDetected => 'Плагин не обнаружен';

  @override
  String get pluginDetectedDescription =>
      'Обнаружен плагин сервера. Синхронизация включается автоматически при первом обнаружении плагина.';

  @override
  String get pluginNotDetectedDescription =>
      'Плагин сервера в настоящее время не обнаружен. Локальные настройки по-прежнему используют сохраненные значения или встроенные значения по умолчанию.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nВерсия: $version';
  }

  @override
  String get availableServices => 'Доступные услуги';

  @override
  String get serverPluginSync => 'Синхронизация серверных плагинов';

  @override
  String get syncSettingsWithPlugin =>
      'Синхронизация настроек с плагином сервера';

  @override
  String get whatSyncControls => 'Какие элементы управления синхронизацией';

  @override
  String get syncControlsDescription =>
      'Синхронизация только контролирует, будут ли настройки, поддерживаемые плагином, передаваться на сервер и извлекаться с него. Действия по выбору профиля и синхронизации профиля находятся в настройках настройки, если синхронизация плагинов включена.';

  @override
  String get recentRequests => 'Недавние запросы';

  @override
  String get recentlyAdded => 'Недавно добавлено';

  @override
  String get trending => 'Тенденции';

  @override
  String get popularMovies => 'Популярные фильмы';

  @override
  String get movieGenres => 'Жанры фильмов';

  @override
  String get upcomingMovies => 'Предстоящие фильмы';

  @override
  String get studios => 'Студии';

  @override
  String get popularSeries => 'Популярные сериалы';

  @override
  String get seriesGenres => 'Жанры сериалов';

  @override
  String get upcomingSeries => 'Предстоящая серия';

  @override
  String get networks => 'Сети';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Обнаружить';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Сбросить строки к значениям по умолчанию';

  @override
  String get enableSeerr => 'Включить «Обнаружить»';

  @override
  String get showSeerrInNavigation =>
      'Показать «Обнаружить» в навигации (требуется настройка на сервере)';

  @override
  String get seerrUnavailable =>
      'Недоступно, поскольку раздел «Обнаружить» отключён на сервере.';

  @override
  String get nsfwFilter => 'NSFW-фильтр';

  @override
  String get hideAdultContent => 'Скрыть контент для взрослых в результатах';

  @override
  String get seerrNotificationsSection => 'Уведомления';

  @override
  String get seerrNotifyNewRequestsTitle => 'Уведомления о новых запросах';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Оповещать, когда кто-то отправляет запрос';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Обновления запросов';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Одобрено, отклонено и добавлено в библиотеку';

  @override
  String get seerrNotifyIssuesTitle => 'Обновления проблем';

  @override
  String get seerrNotifyIssuesSubtitle => 'Новые проблемы, ответы и решения';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'Вход выполнен: $username';
  }

  @override
  String get discoverRows => 'Страница «Обнаружить»';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Выберите строки, которые будут отображаться на странице «Обнаружить». Перетащите, чтобы изменить порядок. Ваш порядок переносится на другие ваши устройства.';

  @override
  String get discoverRowsDescription =>
      'Выберите строки, которые будут отображаться на странице «Обнаружить». Перетащите, чтобы изменить порядок.';

  @override
  String get enabled => 'Включено';

  @override
  String get hidden => 'Скрытый';

  @override
  String get aboutTitle => 'О';

  @override
  String versionValue(String version) {
    return 'Версия $version';
  }

  @override
  String get openSourceLicenses => 'Лицензии с открытым исходным кодом';

  @override
  String get sourceCode => 'Исходный код';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Проверьте наличие обновлений сейчас';

  @override
  String get checksLatestDesktopRelease =>
      'Проверяет последнюю версию настольного компьютера для этой платформы.';

  @override
  String get youAreUpToDate => 'Вы в курсе событий.';

  @override
  String get couldNotCheckForUpdates =>
      'Не удалось проверить наличие обновлений прямо сейчас.';

  @override
  String get noCompatibleUpdate =>
      'Для этой платформы не найден совместимый пакет обновлений.';

  @override
  String get updateChecksNotSupported =>
      'Проверки обновлений не поддерживаются на этой платформе.';

  @override
  String get updateNotificationsDisabled =>
      'Уведомления об обновлениях отключены.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Пожалуйста, подождите, прежде чем проверять снова.';

  @override
  String get latestUpdateAlreadyShown =>
      'Последнее обновление уже было показано.';

  @override
  String get updateAvailable => 'Доступно обновление.';

  @override
  String updateAvailableVersion(String version) {
    return 'Доступно обновление: v$version';
  }

  @override
  String get updateNotifications => 'Уведомления об обновлениях';

  @override
  String get showWhenUpdatesAvailable =>
      'Показывать, когда доступны обновления';

  @override
  String updateAvailableTitle(String version) {
    return 'Доступна версия v$version';
  }

  @override
  String get readReleaseNotes => 'Прочтите примечания к выпуску';

  @override
  String get downloadingUpdate => 'Загрузка обновления...';

  @override
  String get updateDownloadFailed =>
      'Загрузка обновления не удалась. Пожалуйста, попробуйте еще раз.';

  @override
  String get openReleasesPage => 'Страница открытых релизов';

  @override
  String get navigation => 'Навигация';

  @override
  String get watchedIndicatorsBackdrops => 'Наблюдаемые индикаторы, фоны';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Цвет фокуса, наблюдаемые индикаторы, фоны';

  @override
  String get navbarStyleToolbarAppearance =>
      'Стиль навигационной панели, кнопки панели инструментов, внешний вид';

  @override
  String get reorderToggleHomeRows =>
      'Изменение порядка и переключение главных строк';

  @override
  String get featuredContentAppearance => 'Рекомендуемый контент, внешний вид';

  @override
  String get posterSizeImageTypeFolderView =>
      'Размер плаката, тип изображения, вид папки';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB и источники рейтингов';

  @override
  String get storageLimit => 'Лимит хранения';

  @override
  String get noLimit => 'Без ограничений';

  @override
  String gbValue(String value) {
    return '$value ГБ';
  }

  @override
  String mbValue(int value) {
    return '$value МБ';
  }

  @override
  String get imageCacheLimit => 'Лимит кэша изображений';

  @override
  String get clearImageCache => 'Очистить кэш изображений';

  @override
  String get imageCacheCleared => 'Кэш изображений очищен';

  @override
  String get clear => 'Очистить';

  @override
  String get browse => 'Просматривать';

  @override
  String get seerr => 'Обнаружить';

  @override
  String get noResults => 'Нет результатов';

  @override
  String get seerrAvailableStatus => 'Доступный';

  @override
  String get seerrRequestedStatus => 'Запрошено';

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
    return 'Скачивание · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Импорт';

  @override
  String itemsCount(int count) {
    return 'Элементов: $count';
  }

  @override
  String get seerrSettings => 'Настройки «Обнаружить»';

  @override
  String get requestMore => 'Запросить больше';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Запрос';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Отменить запрос';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Играйте в Moon TV';

  @override
  String requestedByName(String name) {
    return 'Запрос от $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Утвердить';

  @override
  String get declineAction => 'Отклонить';

  @override
  String get similar => 'Похожий';

  @override
  String get recommendations => 'Рекомендации';

  @override
  String cancelRequestForTitle(String title) {
    return 'Отменить запрос на «$title»?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Отменить запросы ($count) на «$title»?';
  }

  @override
  String get keep => 'Держать';

  @override
  String get itemNotFoundInLibrary =>
      'Предмет не найден в вашей библиотеке Moon TV.';

  @override
  String get errorSearchingLibrary => 'Ошибка поиска библиотеки';

  @override
  String budgetAmount(String amount) {
    return 'Бюджет: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Сборы: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Запросить: $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Отправить запрос';

  @override
  String get allSeasons => 'Все сезоны';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Дополнительные параметры';

  @override
  String get noServiceServersConfigured => 'Сервисные серверы не настроены';

  @override
  String get server => 'Сервер';

  @override
  String get qualityProfile => 'Профиль качества';

  @override
  String get rootFolder => 'Корневая папка';

  @override
  String get showMore => 'Показать больше';

  @override
  String get appearances => 'Появления';

  @override
  String get crewSection => 'Экипаж';

  @override
  String ageValue(int age) {
    return 'возраст $age';
  }

  @override
  String get noRequests => 'Нет запросов';

  @override
  String get pendingStatus => 'В ожидании';

  @override
  String get declinedStatus => 'Отклоненный';

  @override
  String get partiallyAvailable => 'Частично доступно';

  @override
  String get downloadingStatus => 'Загрузка';

  @override
  String get approvedStatus => 'Одобренный';

  @override
  String get notRequestedStatus => 'Не требуется';

  @override
  String get blocklistedStatus => 'В черном списке';

  @override
  String get deletedStatus => 'Удалено';

  @override
  String get failedStatus => 'Ошибка';

  @override
  String get processingStatus => 'В обработке';

  @override
  String modifiedByName(String name) {
    return 'Изменено: $name';
  }

  @override
  String get completedStatus => 'Завершено';

  @override
  String get requestErrorDuplicate => 'Этот запрос уже был отправлен';

  @override
  String get requestErrorQuota => 'Достигнут лимит запросов';

  @override
  String get requestErrorBlocklisted => 'Этот материал в чёрном списке';

  @override
  String get requestErrorNoSeasons => 'Нет сезонов, доступных для запроса';

  @override
  String get requestErrorPermission => 'У вас нет прав на такой запрос';

  @override
  String get seerrRequestsTitle => 'Запросы';

  @override
  String get seerrIssuesTitle => 'Проблемы';

  @override
  String get sortNewest => 'Сначала новые';

  @override
  String get sortLastModified => 'По дате изменения';

  @override
  String get noIssues => 'Проблем нет';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Осталось запросов фильмов: $remaining из $limit';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Осталось запросов сезонов: $remaining из $limit';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Входит в «$name»';
  }

  @override
  String get viewCollection => 'Открыть коллекцию';

  @override
  String get requestCollection => 'Запросить коллекцию';

  @override
  String collectionMoviesSummary(int total, int available) {
    return 'Фильмов: $total · доступно: $available';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Запросить фильмы ($count)';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Запрос $current из $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Запрошено фильмов: $count';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Запрошено $ok из $total фильмов';
  }

  @override
  String get collectionAllRequested => 'Все фильмы уже доступны или запрошены';

  @override
  String get reportIssue => 'Сообщить о проблеме';

  @override
  String get issueTypeVideo => 'Видео';

  @override
  String get issueTypeAudio => 'Звук';

  @override
  String get whatsWrong => 'Что не так?';

  @override
  String get allEpisodes => 'Все эпизоды';

  @override
  String get episode => 'Эпизод';

  @override
  String get openStatus => 'Открыта';

  @override
  String get resolvedStatus => 'Решена';

  @override
  String get resolveAction => 'Решить';

  @override
  String get reopenAction => 'Открыть заново';

  @override
  String reportedByName(String name) {
    return 'Сообщение от $name';
  }

  @override
  String commentsCount(int count) {
    return 'Комментариев: $count';
  }

  @override
  String get addComment => 'Добавить комментарий';

  @override
  String get deleteIssueConfirm => 'Удалить эту проблему?';

  @override
  String get submitReport => 'Отправить сообщение';

  @override
  String get tmdbScore => 'Оценка TMDB';

  @override
  String get releaseDateLabel => 'Дата выпуска';

  @override
  String get firstAirDateLabel => 'Дата первого эфира';

  @override
  String get revenueLabel => 'Доход';

  @override
  String get runtimeLabel => 'Время выполнения';

  @override
  String get budgetLabel => 'Бюджет';

  @override
  String get originalLanguageLabel => 'Исходный язык';

  @override
  String get seasonsLabel => 'Сезоны';

  @override
  String get episodesLabel => 'Эпизоды';

  @override
  String get access => 'Доступ';

  @override
  String get add => 'Добавить';

  @override
  String get address => 'Адрес';

  @override
  String get analytics => 'Аналитика';

  @override
  String get catalog => 'Каталог';

  @override
  String get content => 'Содержание';

  @override
  String get copy => 'Копировать';

  @override
  String get create => 'Создавать';

  @override
  String get disable => 'Запрещать';

  @override
  String get done => 'Готово';

  @override
  String get edit => 'Изменить';

  @override
  String get encoding => 'Кодирование';

  @override
  String get error => 'Ошибка';

  @override
  String get forward => 'Вперёд';

  @override
  String get general => 'Общие';

  @override
  String get go => 'Идти';

  @override
  String get install => 'Установить';

  @override
  String get installed => 'Установлено';

  @override
  String get interval => 'Интервал';

  @override
  String get name => 'Имя';

  @override
  String get networking => 'сеть';

  @override
  String get next => 'Далее';

  @override
  String get path => 'Путь';

  @override
  String get paused => 'Приостановлено';

  @override
  String get permissions => 'Разрешения';

  @override
  String get play => 'Воспроизвести';

  @override
  String get pause => 'Пауза';

  @override
  String get processing => 'Обработка';

  @override
  String get profile => 'Профиль';

  @override
  String get provider => 'Поставщик';

  @override
  String get refresh => 'Обновить';

  @override
  String get remote => 'Пульт';

  @override
  String get rename => 'Переименовать';

  @override
  String get revoke => 'Отозвать';

  @override
  String get role => 'Роль';

  @override
  String get root => 'Корень';

  @override
  String get run => 'Бегать';

  @override
  String get search => 'Поиск';

  @override
  String get select => 'Выбирать';

  @override
  String get send => 'Отправлять';

  @override
  String get sessions => 'Сессии';

  @override
  String get set => 'Набор';

  @override
  String get status => 'Статус';

  @override
  String get stop => 'Остановить';

  @override
  String get streaming => 'Потоковое вещание';

  @override
  String get time => 'Время';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Удалить';

  @override
  String get up => 'Вверх';

  @override
  String get update => 'Обновлять';

  @override
  String get upload => 'Загрузить';

  @override
  String get unmute => 'Включить звук';

  @override
  String get mute => 'Без звука';

  @override
  String get branding => 'Брендинг';

  @override
  String get adminDrawerDashboard => 'Панель управления';

  @override
  String get adminDrawerAnalytics => 'Аналитика';

  @override
  String get adminDrawerSettings => 'Настройки';

  @override
  String get adminDrawerBranding => 'Брендинг';

  @override
  String get adminDrawerUsers => 'Пользователи';

  @override
  String get adminDrawerLibraries => 'Библиотеки';

  @override
  String get adminDrawerDisplay => 'Отображение';

  @override
  String get adminDrawerMetadata => 'Метаданные';

  @override
  String get adminDrawerNfo => 'Настройки NFO';

  @override
  String get adminDrawerTranscoding => 'Транскодирование';

  @override
  String get adminDrawerResume => 'Продолжить';

  @override
  String get adminDrawerStreaming => 'Потоковое вещание';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Устройства';

  @override
  String get adminDrawerActivity => 'Активность';

  @override
  String get adminDrawerNetworking => 'сеть';

  @override
  String get adminDrawerApiKeys => 'API-ключи';

  @override
  String get adminDrawerBackups => 'Резервные копии';

  @override
  String get adminDrawerLogs => 'Журналы';

  @override
  String get adminDrawerScheduledTasks => 'Запланированные задачи';

  @override
  String get adminDrawerPlugins => 'Плагины';

  @override
  String get adminDrawerRepositories => 'Репозитории';

  @override
  String get adminDrawerLiveTv => 'Прямой эфир';

  @override
  String get adminExitTooltip => 'Выйти из администратора';

  @override
  String get adminDashboardLoadFailed =>
      'Не удалось загрузить панель мониторинга.';

  @override
  String get adminMediaOverview => 'Обзор СМИ';

  @override
  String get adminMediaTotalsError =>
      'Не удалось загрузить общие сведения о носителях сервера.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Краткое описание того, сколько контента находится на этом сервере.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Доступно обновлений плагинов: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Плагинов, требующих перезапуска: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Невыполненных запланированных задач: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Недавних предупреждений и ошибок: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Распространение СМИ';

  @override
  String get analyticsVideoCodecs => 'Видеокодеки';

  @override
  String get analyticsAudioCodecs => 'Аудиокодеки';

  @override
  String get analyticsContainers => 'Контейнеры';

  @override
  String get analyticsTopGenres => 'Лучшие жанры';

  @override
  String get analyticsReleaseYears => 'Годы выпуска';

  @override
  String get analyticsContentRatings => 'Рейтинги контента';

  @override
  String get analyticsRuntimeBuckets => 'Ведра времени выполнения';

  @override
  String get analyticsFileFormats => 'Форматы файлов';

  @override
  String get analyticsNoData => 'Нет доступных данных.';

  @override
  String get adminServerInfo => 'Информация о сервере';

  @override
  String get adminRestartPending => 'Ожидается перезапуск';

  @override
  String get adminServerPaths => 'Пути к серверу';

  @override
  String get adminServerActions => 'Действия сервера';

  @override
  String get adminRestartServer => 'Перезапустить сервер';

  @override
  String get adminShutdownServer => 'Выключение сервера';

  @override
  String get adminScanLibraries => 'Сканировать библиотеки';

  @override
  String get adminLibraryScanStarted => 'Сканирование библиотеки началось.';

  @override
  String errorGeneric(String error) {
    return 'Ошибка: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Идет перезагрузка сервера';

  @override
  String get adminServerRebootMessage =>
      'Выполняется перезагрузка сервера, перезапустите Moon TV';

  @override
  String get adminActiveSessions => 'Активные сессии';

  @override
  String get adminSessionsLoadFailed => 'Не удалось загрузить сеансы';

  @override
  String get adminNoActiveSessions => 'Нет активных сессий';

  @override
  String get adminRecentActivity => 'Недавняя активность';

  @override
  String get adminNoRecentActivity => 'Нет недавней активности';

  @override
  String adminCommandFailed(String error) {
    return 'Не удалось выполнить команду: $error';
  }

  @override
  String get adminSendMessage => 'Отправить сообщение';

  @override
  String get adminMessageTextHint => 'Текст сообщения';

  @override
  String get adminSetVolume => 'Установить громкость';

  @override
  String get sessionPrev => 'Предыдущий';

  @override
  String get sessionRewind => 'Перемотка назад';

  @override
  String get sessionForward => 'Вперёд';

  @override
  String get sessionNext => 'Следующий';

  @override
  String get sessionVolumeDown => 'Том –';

  @override
  String get sessionVolumeUp => 'Том +';

  @override
  String get uhd4k => '4К';

  @override
  String get nowPlaying => 'Сейчас играет';

  @override
  String get volume => 'Громкость';

  @override
  String get actions => 'Действия';

  @override
  String get videoCodec => 'Видеокодек';

  @override
  String get audioCodec => 'Аудиокодек';

  @override
  String get hwAccel => 'Аппаратное ускорение';

  @override
  String get completion => 'Завершение';

  @override
  String get direct => 'Прямой';

  @override
  String get adminDisconnect => 'Отключить';

  @override
  String get failedToLoad => 'Не удалось загрузить';

  @override
  String get adminClearDates => 'Очистить даты';

  @override
  String get adminActivitySeverityAll => 'Любая важность';

  @override
  String get adminActivityDateRange => 'Диапазон дат';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Не удалось загрузить журнал активности: $error';
  }

  @override
  String get adminNoActivityEntries => 'Нет записей о деятельности';

  @override
  String get adminEditDeviceName => 'Изменить имя устройства';

  @override
  String get adminCustomName => 'Пользовательское имя';

  @override
  String get adminDeviceNameUpdated => 'Имя устройства обновлено.';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Не удалось обновить устройство: $error';
  }

  @override
  String get adminDeleteDevice => 'Удалить устройство';

  @override
  String get adminDeviceDeleted => 'Устройство удалено';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Не удалось удалить устройство: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Удалить устройство «$name»? Пользователю придётся войти на нём заново.';
  }

  @override
  String get adminDeleteAllDevices => 'Удалить все устройства';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Удалить устройства ($count)? Затронутым пользователям придётся войти заново. Текущее устройство не будет удалено.';
  }

  @override
  String get adminDevicesDeletedAll => 'Устройства удалены';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Часть устройств удалена; не удалось удалить: $count.';
  }

  @override
  String get adminDevicesLoadFailed => 'Не удалось загрузить устройства.';

  @override
  String get adminSearchDevices => 'Поиск устройств';

  @override
  String get adminThisDevice => 'Это устройство';

  @override
  String get adminEditName => 'Изменить имя';

  @override
  String get adminLibrariesLoadFailed => 'Не удалось загрузить библиотеки';

  @override
  String get adminNoLibraries => 'Библиотеки не настроены';

  @override
  String get adminScanAllLibraries => 'Сканировать все библиотеки';

  @override
  String get adminAddLibrary => 'Добавить библиотеку';

  @override
  String adminScanFailed(String error) {
    return 'Не удалось запустить сканирование: $error';
  }

  @override
  String get adminRenameLibrary => 'Переименовать библиотеку';

  @override
  String get adminNewName => 'Новое имя';

  @override
  String adminLibraryRenamed(String name) {
    return 'Библиотека переименована в «$name»';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Не удалось переименовать: $error';
  }

  @override
  String get adminDeleteLibrary => 'Удалить библиотеку';

  @override
  String adminLibraryDeleted(String name) {
    return 'Библиотека «$name» удалена';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Не удалось удалить библиотеку: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Не удалось добавить путь: $error';
  }

  @override
  String get adminRemovePath => 'Удалить путь';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Удалить «$path» из этой библиотеки?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Не удалось удалить путь: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Параметры библиотеки сохранены.';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Не удалось сохранить параметры: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Не удалось загрузить библиотеку';

  @override
  String get adminNoMediaPaths => 'Не настроены пути к носителям';

  @override
  String get adminAddPath => 'Добавить путь';

  @override
  String get adminBrowseFilesystem => 'Просмотрите файловую систему сервера:';

  @override
  String get adminSaveOptions => 'Сохранить параметры';

  @override
  String get adminPreferredMetadataLanguage => 'Предпочитаемый язык метаданных';

  @override
  String get adminMetadataLanguageHint => 'например эн, де, фр.';

  @override
  String get adminMetadataCountryCode => 'Код страны метаданных';

  @override
  String get adminMetadataCountryHint => 'например США, Германия, Франция';

  @override
  String get adminLibraryTabPaths => 'Пути';

  @override
  String get adminLibraryTabOptions => 'Параметры';

  @override
  String get adminLibraryTabDownloaders => 'Загрузчики';

  @override
  String get adminLibMetadataSavers => 'Сохранение метаданных';

  @override
  String get adminLibSubtitleDownloaders => 'Загрузчики субтитров';

  @override
  String get adminLibLyricDownloaders => 'Загрузчики текстов песен';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Загрузчики метаданных: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Источники изображений: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Сервер не предоставляет загрузчиков для этого типа библиотеки.';

  @override
  String get adminLibrarySectionGeneral => 'Общие';

  @override
  String get adminLibrarySectionMetadata => 'Метаданные';

  @override
  String get adminLibrarySectionEmbedded => 'Встроенные данные';

  @override
  String get adminLibrarySectionSubtitles => 'Субтитры';

  @override
  String get adminLibrarySectionImages => 'Изображения';

  @override
  String get adminLibrarySectionSeries => 'Сериалы';

  @override
  String get adminLibrarySectionMusic => 'Музыка';

  @override
  String get adminLibrarySectionMovies => 'Фильмы';

  @override
  String get adminLibRealtimeMonitor => 'Отслеживание в реальном времени';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Обнаруживать изменения файлов и обрабатывать их автоматически.';

  @override
  String get adminLibArchiveMediaFiles => 'Считать архивы медиафайлами';

  @override
  String get adminLibEnablePhotos => 'Показывать фотографии';

  @override
  String get adminLibSaveLocalMetadata => 'Сохранять обложки в папки с медиа';

  @override
  String get adminLibRefreshInterval => 'Автоматическое обновление метаданных';

  @override
  String get adminLibRefreshNever => 'Никогда';

  @override
  String get adminLibDefault => 'По умолчанию';

  @override
  String get adminLibDisplayTitle => 'Отображение';

  @override
  String get adminLibDisplaySection => 'Отображение библиотеки';

  @override
  String get adminLibFolderView =>
      'Показывать обычные папки с медиа в виде каталога';

  @override
  String get adminLibSpecialsInSeasons =>
      'Показывать спецвыпуски в сезонах, в которых они вышли';

  @override
  String get adminLibGroupMovies => 'Группировать фильмы в коллекции';

  @override
  String get adminLibGroupShows => 'Группировать сериалы в коллекции';

  @override
  String get adminLibExternalSuggestions =>
      'Показывать внешний контент в рекомендациях';

  @override
  String get adminLibDateAddedSection => 'Определение даты добавления';

  @override
  String get adminLibDateAddedLabel => 'Брать дату добавления из';

  @override
  String get adminLibDateAddedImport => 'Дата сканирования в библиотеку';

  @override
  String get adminLibDateAddedFile => 'Дата создания файла';

  @override
  String get adminLibMetadataTitle => 'Метаданные и изображения';

  @override
  String get adminLibMetadataLangSection => 'Предпочитаемый язык метаданных';

  @override
  String get adminLibChaptersSection => 'Главы';

  @override
  String get adminLibDummyChapterDuration =>
      'Длительность фиктивной главы (сек)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Длительность глав, создаваемых для медиа без глав. 0 — отключить.';

  @override
  String get adminLibChapterImageResolution => 'Разрешение изображений глав';

  @override
  String get adminLibNfoTitle => 'Настройки NFO';

  @override
  String get adminLibNfoHelp =>
      'Метаданные NFO совместимы с Kodi и похожими клиентами. Настройки применяются ко всем библиотекам, которые сохраняют метаданные NFO.';

  @override
  String get adminLibKodiUser =>
      'Пользователь, чьи данные о просмотре сохраняются в файлы NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Сохранять пути к изображениям в файлах NFO';

  @override
  String get adminLibPathSubstitution =>
      'Включить подстановку путей для изображений в NFO';

  @override
  String get adminLibExtraThumbs =>
      'Копировать изображения extrafanart в папку extrathumbs';

  @override
  String get adminLibNone => 'Нет';

  @override
  String adminLibRefreshDays(int days) {
    return '$days дн.';
  }

  @override
  String get adminLibEmbeddedTitles => 'Использовать встроенные названия';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Использовать встроенные названия для дополнений';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Использовать встроенные сведения об эпизодах';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Разрешить встроенные субтитры';

  @override
  String get adminLibEmbeddedAllowAll => 'Разрешить все';

  @override
  String get adminLibEmbeddedAllowText => 'Только текстовые';

  @override
  String get adminLibEmbeddedAllowImage => 'Только графические';

  @override
  String get adminLibEmbeddedAllowNone => 'Нет';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Не скачивать, если есть встроенные субтитры';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Не скачивать, если язык звуковой дорожки совпадает с языком скачивания';

  @override
  String get adminLibRequirePerfectMatch =>
      'Требовать точного совпадения субтитров';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Сохранять субтитры в папки с медиа';

  @override
  String get adminLibChapterImageExtraction => 'Извлекать изображения глав';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Извлекать изображения глав во время сканирования библиотеки';

  @override
  String get adminLibTrickplayExtraction => 'Извлекать изображения trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Извлекать изображения trickplay во время сканирования библиотеки';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Сохранять изображения trickplay в папки с медиа';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Автоматически объединять сериалы, разбросанные по нескольким папкам';

  @override
  String get adminLibSeasonZeroName => 'Название нулевого сезона';

  @override
  String get adminLibLufsScan => 'Включить LUFS-анализ для нормализации звука';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Предпочитать нестандартный тег исполнителей';

  @override
  String get adminLibAutoAddToCollection =>
      'Автоматически добавлять фильмы в коллекции';

  @override
  String get adminLibraryNameRequired => 'Укажите название библиотеки.';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Не удалось создать библиотеку: $error';
  }

  @override
  String get adminLibraryName => 'Название библиотеки';

  @override
  String get adminSelectedPaths => 'Выбранные пути:';

  @override
  String get adminNoPathsAdded => 'Пути не добавлены (можно добавить позже)';

  @override
  String get adminCreateLibrary => 'Создать библиотеку';

  @override
  String get paths => 'Пути:';

  @override
  String get adminDisableUser => 'Отключить пользователя';

  @override
  String get adminEnableUser => 'Включить пользователя';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Отключить пользователя $name? Он не сможет войти.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Включить пользователя $name? Он снова сможет входить.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Пользователь «$name» отключён';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Пользователь «$name» включён';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Не удалось обновить политику пользователя: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Не удалось загрузить пользователей.';

  @override
  String get adminSearchUsers => 'Поиск пользователей';

  @override
  String get adminEditUser => 'Изменить пользователя';

  @override
  String get adminAddUser => 'Добавить пользователя';

  @override
  String adminUserCreateFailed(String error) {
    return 'Не удалось создать пользователя: $error';
  }

  @override
  String get adminCreateUser => 'Создать пользователя';

  @override
  String get adminPasswordOptional => 'Пароль (необязательно)';

  @override
  String get adminUsernameRequired => 'Имя пользователя не может быть пустым';

  @override
  String get adminNoProfileChanges =>
      'Нет изменений в профиле, которые можно было бы сохранить.';

  @override
  String get adminProfileSaved => 'Профиль сохранен.';

  @override
  String adminSaveFailed(String error) {
    return 'Не удалось сохранить: $error';
  }

  @override
  String get adminPermissionsSaved => 'Разрешения сохранены.';

  @override
  String get adminPasswordsMismatch => 'Пароли не совпадают';

  @override
  String adminFailed(String error) {
    return 'Ошибка: $error';
  }

  @override
  String get adminUserLoadFailed => 'Не удалось загрузить пользователя';

  @override
  String get adminBackToUsers => 'Вернуться к пользователям';

  @override
  String get adminSaveProfile => 'Сохранить профиль';

  @override
  String get adminDeleteUser => 'Удалить пользователя';

  @override
  String get admin => 'Админ';

  @override
  String get adminFullAccessWarning =>
      'Администраторы имеют полный доступ к серверу. Предоставляйте с осторожностью.';

  @override
  String get administrator => 'Администратор';

  @override
  String get adminHiddenUser => 'Скрытый пользователь';

  @override
  String get disabled => 'Отключено';

  @override
  String get adminAllowMediaPlayback => 'Разрешить воспроизведение мультимедиа';

  @override
  String get adminAllowAudioTranscoding => 'Разрешить перекодирование звука';

  @override
  String get adminAllowVideoTranscoding => 'Разрешить перекодирование видео';

  @override
  String get adminAllowRemuxing => 'Разрешить ремультиплексирование';

  @override
  String get adminForceRemoteTranscoding =>
      'Принудительное перекодирование удаленного источника';

  @override
  String get adminAllowContentDeletion => 'Разрешить удаление контента';

  @override
  String get adminAllowContentDownloading => 'Разрешить загрузку контента';

  @override
  String get adminAllowPublicSharing => 'Разрешить общий доступ';

  @override
  String get adminAllowRemoteControl =>
      'Разрешить удаленное управление другими пользователями';

  @override
  String get adminAllowSharedDeviceControl =>
      'Разрешить управление общим устройством';

  @override
  String get adminAllowRemoteAccess => 'Разрешить удаленный доступ';

  @override
  String get adminRemoteBitrateLimit =>
      'Ограничение скорости передачи данных удаленного клиента (бит/с)';

  @override
  String get adminLeaveEmptyNoLimit =>
      'Оставьте пустым, чтобы не было ограничений';

  @override
  String get adminMaxActiveSessions =>
      'Максимальное количество активных сессий';

  @override
  String get adminAllowLiveTvAccess => 'Разрешить доступ к прямому эфиру';

  @override
  String get adminAllowLiveTvManagement => 'Разрешить управление Live TV';

  @override
  String get adminAllowCollectionManagement =>
      'Разрешить управление коллекцией';

  @override
  String get adminAllowSubtitleManagement => 'Разрешить управление субтитрами';

  @override
  String get adminAllowLyricManagement => 'Разрешить управление текстами песен';

  @override
  String get adminSavePermissions => 'Сохранить разрешения';

  @override
  String get adminEnableAllLibraryAccess =>
      'Разрешить доступ ко всем библиотекам';

  @override
  String get adminSaveAccess => 'Сохранить доступ';

  @override
  String get adminChangePassword => 'Изменить пароль';

  @override
  String get adminNewPassword => 'Новый пароль';

  @override
  String get adminConfirmPassword => 'Подтвердите пароль';

  @override
  String get adminSetPassword => 'Установить пароль';

  @override
  String get adminResetPassword => 'Сбросить пароль';

  @override
  String get adminPasswordReset => 'Сброс пароля';

  @override
  String get adminPasswordUpdated => 'Пароль обновлен';

  @override
  String get adminUserSettings => 'Пользовательские настройки';

  @override
  String get adminLibraryAccess => 'Доступ к библиотеке';

  @override
  String get adminDeviceAndChannelAccess => 'Доступ к устройствам и каналам';

  @override
  String get adminEnableAllDevices => 'Разрешить доступ ко всем устройствам';

  @override
  String get adminEnableAllChannels => 'Включить доступ ко всем каналам';

  @override
  String get adminParentalControl => 'Родительский контроль';

  @override
  String get adminMaxParentalRating =>
      'Максимальный разрешённый возрастной рейтинг';

  @override
  String get adminMaxParentalRatingHint =>
      'Контент с более высоким рейтингом будет скрыт от этого пользователя.';

  @override
  String get adminParentalRatingNone => 'Нет';

  @override
  String get adminBlockUnratedItems =>
      'Блокировать материалы без рейтинга или с нераспознанным рейтингом';

  @override
  String get adminUnratedBook => 'Книги';

  @override
  String get adminUnratedChannelContent => 'Каналы';

  @override
  String get adminUnratedLiveTvChannel => 'Прямой эфир';

  @override
  String get adminUnratedMovie => 'Фильмы';

  @override
  String get adminUnratedMusic => 'Музыка';

  @override
  String get adminUnratedTrailer => 'Трейлеры';

  @override
  String get adminUnratedSeries => 'Сериалы';

  @override
  String get adminAccessSchedules => 'Расписание доступа';

  @override
  String get adminAccessSchedulesHint =>
      'Разрешать доступ только в указанное ниже время. Если расписание не задано, доступ открыт круглосуточно.';

  @override
  String get adminAddSchedule => 'Добавить расписание';

  @override
  String get adminScheduleDay => 'День';

  @override
  String get adminScheduleStart => 'Начало';

  @override
  String get adminScheduleEnd => 'Конец';

  @override
  String get adminDayEveryday => 'Ежедневно';

  @override
  String get adminDayWeekday => 'Будни';

  @override
  String get adminDayWeekend => 'Выходные';

  @override
  String get adminDaySunday => 'Воскресенье';

  @override
  String get adminDayMonday => 'Понедельник';

  @override
  String get adminDayTuesday => 'Вторник';

  @override
  String get adminDayWednesday => 'Среда';

  @override
  String get adminDayThursday => 'Четверг';

  @override
  String get adminDayFriday => 'Пятница';

  @override
  String get adminDaySaturday => 'Суббота';

  @override
  String get adminAllowedTags => 'Разрешённые теги';

  @override
  String get adminAllowedTagsHint =>
      'Показывается только контент с этими тегами. Оставьте пустым, чтобы разрешить всё.';

  @override
  String get adminBlockedTags => 'Заблокированные теги';

  @override
  String get adminBlockedTagsHint =>
      'Контент с этими тегами скрыт от этого пользователя.';

  @override
  String get adminAddTag => 'Добавить тег';

  @override
  String get adminEnabledDevices => 'Разрешённые устройства';

  @override
  String get adminEnabledChannels => 'Разрешённые каналы';

  @override
  String get adminAuthProvider => 'Провайдер аутентификации';

  @override
  String get adminPasswordResetProvider => 'Провайдер сброса пароля';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Максимум неудачных попыток входа до блокировки';

  @override
  String get adminLoginAttemptsHint =>
      '0 — значение по умолчанию, -1 — отключить блокировку.';

  @override
  String get adminSyncPlayAccess => 'Доступ к SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Разрешить создавать группы и присоединяться к ним';

  @override
  String get adminSyncPlayJoin => 'Разрешить присоединяться к группам';

  @override
  String get adminSyncPlayNone => 'Нет доступа';

  @override
  String get adminContentDeletionFolders => 'Разрешить удаление контента из';

  @override
  String get adminResetPasswordWarning =>
      'Это приведет к удалению пароля. Пользователь сможет войти в систему без пароля.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Сервер вернул HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Удалить пользователя $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Пользователь «$name» удалён';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Не удалось удалить пользователя: $error';
  }

  @override
  String get adminCreateApiKey => 'Создать ключ API';

  @override
  String get adminAppName => 'Название приложения';

  @override
  String get adminApiKeyCreated => 'Ключ API создан';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Ключ успешно создан. Сервер не вернул токен. Проверьте ключи API сервера.';

  @override
  String get adminKeyCopied => 'Ключ скопирован в буфер обмена';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Не удалось создать ключ: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Токен ключа отсутствует в ответе сервера';

  @override
  String get adminRevokeApiKey => 'Отозвать ключ API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Отозвать ключ для $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Ключ API отозван';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Не удалось отозвать ключ: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Не удалось загрузить ключи API.';

  @override
  String get adminApiKeysTitle => 'API-ключи';

  @override
  String get adminCreateKey => 'Создать ключ';

  @override
  String get adminNoApiKeys => 'Ключи API не найдены';

  @override
  String get adminUnknownApp => 'Неизвестное приложение';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Токен: $token\\nСоздан: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Создать резервную копию';

  @override
  String get adminBackupInclude => 'Выберите, что включить в резервную копию.';

  @override
  String get adminBackupDatabase => 'База данных';

  @override
  String get adminBackupDatabaseAlways => 'Включается всегда';

  @override
  String get adminBackupMetadata => 'Метаданные';

  @override
  String get adminBackupSubtitles => 'Субтитры';

  @override
  String get adminBackupTrickplay => 'Изображения trickplay';

  @override
  String get adminCreatingBackup => 'Создание резервной копии...';

  @override
  String get adminBackupCreated => 'Резервная копия успешно создана';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Не удалось создать резервную копию: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Путь к резервной копии отсутствует в ответе сервера';

  @override
  String adminBackupManifest(String name) {
    return 'Манифест: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Не удалось загрузить манифест: $error';
  }

  @override
  String get adminConfirmRestore => 'Подтвердить восстановление';

  @override
  String get adminRestoringBackup => 'Восстановление резервной копии...';

  @override
  String adminRestoreFailed(String error) {
    return 'Не удалось восстановить резервную копию: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Не удалось загрузить резервные копии';

  @override
  String get adminCreateBackup => 'Создать резервную копию';

  @override
  String get adminNoBackups => 'Резервные копии не найдены';

  @override
  String get adminViewDetails => 'Посмотреть детали';

  @override
  String get restore => 'Восстановить';

  @override
  String get adminLogsLoadFailed => 'Не удалось загрузить журналы сервера.';

  @override
  String get adminNoLogFiles => 'Файлы журналов не найдены';

  @override
  String get adminLogCopied => 'Журнал скопирован в буфер обмена';

  @override
  String get adminSaveLogFile => 'Сохранить файл журнала';

  @override
  String adminSavedTo(String path) {
    return 'Сохранено в $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Не удалось сохранить файл: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Не удалось загрузить $fileName';
  }

  @override
  String get adminSearchInLog => 'Искать в журнале';

  @override
  String get adminNoMatchingLines => 'Нет совпадающих строк';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Не удалось загрузить задачи: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Запланированных задач не найдено';

  @override
  String get adminNoTasksMatchFilter =>
      'Нет задач, соответствующих текущему фильтру.';

  @override
  String adminTaskStartFailed(String error) {
    return 'Не удалось запустить задачу: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Не удалось остановить задачу: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Не удалось загрузить задачу: $error';
  }

  @override
  String get adminRunNow => 'Беги сейчас';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Не удалось удалить триггер: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Не удалось добавить триггер: $error';
  }

  @override
  String get adminLastExecution => 'Последняя казнь';

  @override
  String get adminTriggers => 'Триггеры';

  @override
  String get adminAddTrigger => 'Добавить триггер';

  @override
  String get adminNoTriggers => 'Триггеры не настроены';

  @override
  String get adminTriggerType => 'Тип триггера';

  @override
  String get adminTimeLimit => 'Ограничение по времени (необязательно)';

  @override
  String get adminNoLimit => 'Без ограничений';

  @override
  String adminHours(String hours) {
    return '$hours ч';
  }

  @override
  String get adminDayOfWeek => 'День недели';

  @override
  String get adminSearchPlugins => 'Поиск плагинов...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Не удалось переключить плагин: $error';
  }

  @override
  String get adminUninstallPlugin => 'Удалить плагин';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Удалить плагин «$name»?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Не удалось удалить плагин: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Не удалось установить пакет: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Не удалось установить обновление: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Не удалось загрузить плагины: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Нет плагинов, соответствующих вашему запросу';

  @override
  String get adminNoPluginsInstalled => 'Плагины не установлены';

  @override
  String adminInstallUpdate(String version) {
    return 'Установить обновление (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Не удалось загрузить каталог: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Нет пакетов, соответствующих вашему запросу';

  @override
  String get adminNoPackagesAvailable => 'Нет доступных пакетов';

  @override
  String get adminExperimentalIntegration => 'Экспериментальная интеграция';

  @override
  String get adminExperimentalWarning =>
      'Интеграция настроек плагина все еще находится на стадии эксперимента. Некоторые страницы настроек могут отображаться неправильно.';

  @override
  String get continueAction => 'Продолжать';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '«$name» будет удалён после перезапуска сервера';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Не удалось удалить: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Обновление «$name» до v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'Невозможно открыть настройки: отсутствует токен аутентификации.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Не удалось загрузить плагин: $error';
  }

  @override
  String get adminPluginNotFound => 'Плагин не найден';

  @override
  String adminPluginVersion(String version) {
    return 'Версия $version';
  }

  @override
  String get adminEnablePlugin => 'Включить плагин';

  @override
  String get adminPluginSettingsPage => 'Страница настроек плагина';

  @override
  String get adminRevisionHistory => 'История изменений';

  @override
  String get adminNoChangelog => 'Журнал изменений не доступен.';

  @override
  String get adminRemoveRepository => 'Удалить репозиторий';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Не удалось сохранить репозитории: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Не удалось загрузить репозитории: $error';
  }

  @override
  String get adminRepositoryNameHint => 'например Jellyfin Стабильный';

  @override
  String get adminRepositoryUrl => 'URL-адрес репозитория';

  @override
  String get adminAddEntry => 'Добавить запись';

  @override
  String get adminInvalidUrl => 'Неверный URL-адрес';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Не удалось загрузить настройки плагина: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Не удалось открыть $uri';
  }

  @override
  String get adminOpenInBrowser => 'Открыть в браузере';

  @override
  String get adminOpenExternally => 'Открыть снаружи';

  @override
  String get adminGeneralSettings => 'Общие настройки';

  @override
  String get adminServerName => 'Имя сервера';

  @override
  String get adminPreferredMetadataCountry =>
      'Предпочтительная страна метаданных';

  @override
  String get adminCachePath => 'Путь к кэшу';

  @override
  String get adminMetadataPath => 'Путь метаданных';

  @override
  String get adminLibraryScanConcurrency =>
      'Параллельное сканирование библиотеки';

  @override
  String get adminParallelImageEncodingLimit =>
      'Ограничение параллельного кодирования изображений';

  @override
  String get adminSlowResponseThreshold => 'Порог медленного ответа (мс)';

  @override
  String get adminBrandingSaved => 'Настройки фирменного оформления сохранены.';

  @override
  String get adminBrandingLoadFailed =>
      'Не удалось загрузить настройки брендинга.';

  @override
  String get adminLoginDisclaimer => 'Отказ от ответственности за вход';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML-код, отображаемый под формой входа';

  @override
  String get adminCustomCss => 'Пользовательский CSS';

  @override
  String get adminCustomCssHint =>
      'Пользовательский CSS, примененный к веб-интерфейсу';

  @override
  String get adminEnableSplashScreen => 'Включить заставку';

  @override
  String get adminStreamingSaved => 'Настройки потоковой передачи сохранены.';

  @override
  String get adminStreamingLoadFailed =>
      'Не удалось загрузить настройки потоковой передачи.';

  @override
  String get adminStreamingDescription =>
      'Установите глобальные ограничения скорости потоковой передачи для удаленных подключений.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Ограничение скорости передачи удаленного клиента (Мбит/с)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Оставьте пустым или 0 для неограниченного количества';

  @override
  String get adminPlaybackSaved => 'Настройки воспроизведения сохранены.';

  @override
  String get adminPlaybackLoadFailed =>
      'Не удалось загрузить настройки воспроизведения.';

  @override
  String get adminPlaybackTranscoding => 'Воспроизведение/транскодирование';

  @override
  String get adminHardwareAcceleration => 'Аппаратное ускорение';

  @override
  String get adminVaapiDevice => 'Устройство ВА-API';

  @override
  String get adminEnableHardwareEncoding => 'Включить аппаратное кодирование';

  @override
  String get adminEnableHardwareDecoding =>
      'Включить аппаратное декодирование для:';

  @override
  String get adminEncodingThreads => 'Кодирование потоков';

  @override
  String get adminAutomatic => '0 = автоматический';

  @override
  String get adminTranscodingTempPath => 'Временной путь перекодирования';

  @override
  String get adminEnableFallbackFont => 'Включить резервный шрифт';

  @override
  String get adminFallbackFontPath => 'Резервный путь к шрифту';

  @override
  String get adminAllowSegmentDeletion => 'Разрешить удаление сегмента';

  @override
  String get adminSegmentKeepSeconds => 'Удержание сегмента (секунды)';

  @override
  String get adminThrottleBuffering => 'Буферизация дроссельной заслонки';

  @override
  String get adminTrickplaySaved => 'Настройки Trickplay сохранены';

  @override
  String get adminTrickplayLoadFailed =>
      'Не удалось загрузить настройки Trickplay';

  @override
  String get adminEnableHardwareAcceleration => 'Включить аппаратное ускорение';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Включить извлечение только ключевого кадра';

  @override
  String get adminKeyFrameSubtitle => 'Быстрее, но меньшая точность';

  @override
  String get adminScanBehavior => 'Поведение сканирования';

  @override
  String get adminProcessPriority => 'Приоритет процесса';

  @override
  String get adminImageSettings => 'Настройки изображения';

  @override
  String get adminIntervalMs => 'Интервал (мс)';

  @override
  String get adminCaptureFrameSubtitle => 'Как часто снимать кадры';

  @override
  String get adminWidthResolutions => 'Разрешение по ширине';

  @override
  String get adminTileWidth => 'Ширина плитки';

  @override
  String get adminTileHeight => 'Высота плитки';

  @override
  String get adminQualitySubtitle =>
      'Меньшие значения = лучшее качество, файлы большего размера.';

  @override
  String get adminProcessThreads => 'Потоки процесса';

  @override
  String get adminResumeSaved => 'Настройки возобновления сохранены.';

  @override
  String get adminResumeLoadFailed =>
      'Не удалось загрузить настройки возобновления.';

  @override
  String get adminResumeDescription =>
      'Настройте, когда контент должен быть отмечен как частично воспроизведенный или полностью воспроизведенный.';

  @override
  String get adminMinResumePercentage => 'Минимальный процент резюме';

  @override
  String get adminMinResumeSubtitle =>
      'Контент должен быть воспроизведен после этого процента, чтобы сохранить прогресс.';

  @override
  String get adminMaxResumePercentage => 'Максимальный процент резюме';

  @override
  String get adminMaxResumeSubtitle =>
      'После этого процента контент считается полностью воспроизведенным.';

  @override
  String get adminMinResumeDuration =>
      'Минимальная продолжительность возобновления (секунды)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Элементы короче этого значения не возобновляются.';

  @override
  String get audiobooks => 'Аудиокниги';

  @override
  String get adminMinAudiobookResume =>
      'Минимальный процент возобновления аудиокниги';

  @override
  String get adminMaxAudiobookResume =>
      'Максимальный процент возобновления аудиокниги';

  @override
  String get adminNetworkingSaved =>
      'Настройки сети сохранены. Может потребоваться перезагрузка сервера.';

  @override
  String get adminNetworkingLoadFailed =>
      'Не удалось загрузить настройки сети.';

  @override
  String get adminNetworkingWarning =>
      'Изменения сетевых настроек могут потребовать перезагрузки сервера.';

  @override
  String get adminEnableRemoteAccess => 'Включить удаленный доступ';

  @override
  String get ports => 'Порты';

  @override
  String get adminHttpPort => 'HTTP-порт';

  @override
  String get adminHttpsPort => 'HTTPS-порт';

  @override
  String get adminPublicHttpsPort => 'Публичный HTTPS-порт';

  @override
  String get adminBaseUrl => 'Базовый URL';

  @override
  String get adminBaseUrlHint => 'например /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Включить HTTPS';

  @override
  String get adminLocalNetwork => 'Локальная сеть';

  @override
  String get adminLocalNetworkAddresses => 'Адреса локальной сети';

  @override
  String get adminKnownProxies => 'Известные прокси';

  @override
  String get adminRemoteIpFilter => 'Удаленный IP-фильтр';

  @override
  String get adminRemoteIpFilterEntries => 'Удаленный IP-фильтр';

  @override
  String get adminCertificatePath => 'Путь сертификата';

  @override
  String get whitelist => 'Белый список';

  @override
  String get blacklist => 'Черный список';

  @override
  String get notSet => 'Не установлено';

  @override
  String get adminMetadataSaved => 'Метаданные сохранены.';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Не удалось загрузить метаданные: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Не удалось сохранить метаданные: $error';
  }

  @override
  String get adminRefreshMetadata => 'Обновить метаданные';

  @override
  String get recursive => 'Рекурсивный';

  @override
  String get adminReplaceAllMetadata => 'Заменить все метаданные';

  @override
  String get adminReplaceAllImages => 'Заменить все изображения';

  @override
  String get adminMetadataRefreshRequested => 'Запрошено обновление метаданных';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Не удалось обновить метаданные: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Удаленных совпадений не найдено';

  @override
  String get adminRemoteResults => 'Удаленные результаты';

  @override
  String get adminRemoteMetadataApplied => 'Применены удаленные метаданные';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Ошибка поиска в сети: $error';
  }

  @override
  String get adminUpdateContentType => 'Обновить тип контента';

  @override
  String get adminContentType => 'Тип контента';

  @override
  String get adminContentTypeUpdated => 'Тип контента обновлен.';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Не удалось изменить тип контента: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Не удалось загрузить редактор метаданных.';

  @override
  String get adminNoPeopleEntries => 'Нет записей о людях';

  @override
  String get adminNoExternalIds => 'Нет доступных внешних идентификаторов';

  @override
  String adminImageUpdated(String imageType) {
    return 'Изображение «$imageType» обновлено';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Не удалось скачать изображение: $error';
  }

  @override
  String get adminUnsupportedImageFormat =>
      'Неподдерживаемый формат изображения';

  @override
  String get adminImageReadFailed =>
      'Не удалось прочитать выбранное изображение.';

  @override
  String adminImageUploaded(String imageType) {
    return 'Изображение «$imageType» загружено';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Не удалось загрузить изображение: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Удалить изображение «$imageType»';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Изображение «$imageType» удалено';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Не удалось удалить изображение: $error';
  }

  @override
  String get adminAllProviders => 'Все провайдеры';

  @override
  String get adminNoRemoteImages => 'Удаленных изображений не найдено';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Не удалось найти тюнеры: $error';
  }

  @override
  String get adminAddTuner => 'Добавить тюнер';

  @override
  String get adminEditTuner => 'Изменить тюнер';

  @override
  String get adminTunerTypeM3u => 'M3U-тюнер';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Файл или URL';

  @override
  String get adminTunerIpAddress => 'IP-адрес тюнера';

  @override
  String get adminTunerFriendlyName => 'Понятное имя';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Лимит одновременных подключений';

  @override
  String get adminTunerCountHelp =>
      'Максимальное число потоков, которое тюнер допускает одновременно. 0 — без ограничений.';

  @override
  String get adminTunerFallbackBitrate =>
      'Запасной максимальный битрейт потока';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Импортировать только избранные каналы';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Разрешить аппаратное транскодирование';

  @override
  String get adminTunerAllowFmp4 => 'Разрешить контейнер транскодирования fMP4';

  @override
  String get adminTunerAllowStreamSharing =>
      'Разрешить совместное использование потока';

  @override
  String get adminTunerEnableStreamLooping => 'Включить зацикливание потока';

  @override
  String get adminTunerIgnoreDts => 'Игнорировать DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Читать входной поток с исходной частотой кадров';

  @override
  String get adminEditProvider => 'Изменить провайдера';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Файл или URL';

  @override
  String get adminXmltvMoviePrefix => 'Префикс фильмов';

  @override
  String get adminXmltvMovieCategories => 'Категории фильмов';

  @override
  String get adminXmltvCategoriesHelp =>
      'Разделяйте несколько категорий вертикальной чертой.';

  @override
  String get adminXmltvKidsCategories => 'Детские категории';

  @override
  String get adminXmltvNewsCategories => 'Категории новостей';

  @override
  String get adminXmltvSportsCategories => 'Спортивные категории';

  @override
  String get adminSdUsername => 'Имя пользователя';

  @override
  String get adminSdPassword => 'Пароль';

  @override
  String get adminSdCountry => 'Страна';

  @override
  String get adminSdCountrySelect => 'Выберите страну';

  @override
  String get adminSdPostalCode => 'Почтовый индекс';

  @override
  String get adminSdGetListings => 'Получить списки';

  @override
  String get adminSdListings => 'Списки';

  @override
  String get adminEnableAllTuners => 'Включить все тюнеры';

  @override
  String get adminTunerType => 'Тип тюнера';

  @override
  String get adminTunerAdded => 'Тюнер добавлен';

  @override
  String adminTunerAddFailed(String error) {
    return 'Не удалось добавить тюнер: $error';
  }

  @override
  String get adminAddGuideProvider => 'Добавить поставщика руководств';

  @override
  String get adminProviderType => 'Тип поставщика';

  @override
  String get adminProviderAdded => 'Провайдер добавлен';

  @override
  String adminProviderAddFailed(String error) {
    return 'Не удалось добавить провайдера: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Не удалось удалить тюнер: $error';
  }

  @override
  String get adminTunerResetRequested => 'Запрошен сброс настроек тюнера';

  @override
  String adminTunerResetFailed(String error) {
    return 'Не удалось сбросить тюнер: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Этот тип тюнера не поддерживает сброс.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Не удалось удалить провайдера: $error';
  }

  @override
  String get adminRecordingSettings => 'Настройки записи';

  @override
  String get adminPrePadding => 'Предварительное заполнение (минуты)';

  @override
  String get adminPostPadding => 'Пост-дополнение (минуты)';

  @override
  String get adminRecordingPath => 'Путь записи';

  @override
  String get adminSeriesRecordingPath => 'Путь записи серии';

  @override
  String get adminMovieRecordingPath => 'Путь для записи фильмов';

  @override
  String get adminGuideDays => 'Дней телепрограммы';

  @override
  String get adminGuideDaysAuto => 'Автоматически';

  @override
  String adminGuideDaysValue(int days) {
    return '$days дн.';
  }

  @override
  String get adminRecordingPostProcessor => 'Путь к приложению постобработки';

  @override
  String get adminRecordingPostProcessorArgs => 'Аргументы постобработчика';

  @override
  String get adminSaveRecordingNfo => 'Сохранять NFO-метаданные записей';

  @override
  String get adminSaveRecordingImages => 'Сохранять изображения записей';

  @override
  String get adminLiveTvSectionTiming => 'Время';

  @override
  String get adminLiveTvSectionPaths => 'Пути записи';

  @override
  String get adminLiveTvSectionPostProcessing => 'Постобработка';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Телепрограмма: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'Настройки записи сохранены.';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Не удалось сохранить настройки: $error';
  }

  @override
  String get adminSetChannelMappings => 'Установить сопоставления каналов';

  @override
  String get adminMappingJson => 'Сопоставление JSON';

  @override
  String get adminMappingJsonHint =>
      'Пример: сопоставление полезных данных JSON';

  @override
  String get adminChannelMappingsUpdated => 'Сопоставления каналов обновлены.';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Не удалось обновить сопоставления: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Не удалось загрузить администрацию Live TV.';

  @override
  String get adminTunerDevices => 'Тюнерные устройства';

  @override
  String get adminNoTunerHosts => 'Хосты тюнера не настроены';

  @override
  String get adminGuideProviders => 'Поставщики руководств';

  @override
  String get adminRefreshGuideData => 'Обновить телепрограмму';

  @override
  String get adminGuideRefreshStarted => 'Обновление телепрограммы запущено';

  @override
  String get adminGuideRefreshUnavailable =>
      'Задача обновления телепрограммы недоступна на этом сервере.';

  @override
  String get adminAddProvider => 'Добавить поставщика';

  @override
  String get adminNoListingProviders => 'Поставщики листинга не настроены';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Путь записи: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Путь сериалов: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Запас до: $minutes мин';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Запас после: $minutes мин';
  }

  @override
  String get adminTunerDiscovery => 'Тюнер Дискавери';

  @override
  String get adminChannelMappings => 'Сопоставления каналов';

  @override
  String get adminNoDiscoveredTuners => 'Тюнеров пока нет';

  @override
  String get adminSettingsSaved => 'Настройки сохранены.';

  @override
  String get adminBackupsNotAvailable =>
      'Резервные копии недоступны в этой сборке сервера.';

  @override
  String get adminRestoreWarning1 =>
      'При восстановлении ВСЕ текущие данные сервера будут заменены данными резервной копии.';

  @override
  String get adminRestoreWarning2 =>
      'Текущие настройки сервера, пользователи и данные библиотеки будут перезаписаны.';

  @override
  String get adminRestoreWarning3 =>
      'Сервер перезагрузится после восстановления.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Восстановить резервную копию $name сейчас?';
  }

  @override
  String get adminRestoreRequested =>
      'Запрос на восстановление. Перезапуск сервера может отключить этот сеанс.';

  @override
  String get adminBackupsTitle => 'Резервные копии';

  @override
  String get adminUnknownDate => 'Неизвестная дата';

  @override
  String get adminUnnamedBackup => 'Безымянное резервное копирование';

  @override
  String get adminLiveTvNotAvailable =>
      'Администрирование Live TV недоступно в этой сборке сервера.';

  @override
  String get adminLiveTvTitle => 'Администрация прямого эфира';

  @override
  String get adminApply => 'Применить';

  @override
  String get adminNotSet => 'Не установлено';

  @override
  String get adminReset => 'Сбросить';

  @override
  String get adminLogsTitle => 'Журналы сервера';

  @override
  String get adminLogsNewestFirst => 'Новейшие сначала';

  @override
  String get adminLogsOldestFirst => 'Сначала самый старый';

  @override
  String get adminLogsJustNow => 'Прямо сейчас';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes мин назад';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours ч назад';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days дн назад';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Не удалось загрузить $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return 'Совпадений: $count';
  }

  @override
  String get adminLogViewerNoMatches => 'Нет совпадающих строк';

  @override
  String get adminMetadataEditorTitle => 'Редактор метаданных';

  @override
  String get adminMetadataIdentify => 'Определить';

  @override
  String get adminMetadataType => 'Тип';

  @override
  String get adminMetadataDetails => 'Подробности';

  @override
  String get adminMetadataExternalIds => 'Внешние идентификаторы';

  @override
  String get adminMetadataImages => 'Изображения';

  @override
  String get adminMetadataFieldTitle => 'Название';

  @override
  String get adminMetadataFieldSortTitle => 'Сортировать заголовок';

  @override
  String get adminMetadataFieldOriginalTitle => 'Оригинальное название';

  @override
  String get adminMetadataFieldPremiereDate => 'Дата премьеры (ГГГГ-ММ-ДД)';

  @override
  String get adminMetadataFieldEndDate => 'Дата окончания (ГГГГ-ММ-ДД)';

  @override
  String get adminMetadataFieldProductionYear => 'Год производства';

  @override
  String get adminMetadataFieldOfficialRating => 'Официальный рейтинг';

  @override
  String get adminMetadataFieldCommunityRating => 'Рейтинг сообщества';

  @override
  String get adminMetadataFieldCriticRating => 'Критический рейтинг';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Слоган';

  @override
  String get adminMetadataFieldOverview => 'Обзор';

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
  String get adminMetadataGenres => 'Жанры';

  @override
  String get adminMetadataTags => 'Теги';

  @override
  String get adminMetadataStudios => 'Студии';

  @override
  String get adminMetadataPeople => 'Люди';

  @override
  String get adminMetadataAddGenre => 'Добавить жанр';

  @override
  String get adminMetadataAddTag => 'Добавить тег';

  @override
  String get adminMetadataAddStudio => 'Добавить студию';

  @override
  String get adminMetadataAddPerson => 'Добавить человека';

  @override
  String get adminMetadataEditPerson => 'Редактировать человека';

  @override
  String get adminMetadataRole => 'Роль';

  @override
  String get adminMetadataImagePrimary => 'Начальный';

  @override
  String get adminMetadataImageBackdrop => 'Фон';

  @override
  String get adminMetadataImageLogo => 'Логотип';

  @override
  String get adminMetadataImageBanner => 'Баннер';

  @override
  String get adminMetadataImageThumb => 'Большой палец';

  @override
  String get adminMetadataRecursive => 'Рекурсивный';

  @override
  String get adminMetadataProvider => 'Поставщик';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Изображение «$imageType» обновлено';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Изображение «$imageType» загружено';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Изображение «$imageType» удалено';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Не удалось скачать изображение: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Не удалось прочитать выбранное изображение.';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Не удалось загрузить изображение: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Удалить изображение «$imageType»';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Это удалит текущее изображение из элемента.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Не удалось удалить изображение: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Выбрать изображение «$imageType»';
  }

  @override
  String get adminMetadataUpload => 'Загрузить';

  @override
  String get adminMetadataUpdate => 'Обновлять';

  @override
  String get adminMetadataRemoteImage => 'Удаленное изображение';

  @override
  String get adminPluginsInstalled => 'Установлено';

  @override
  String get adminPluginsCatalog => 'Каталог';

  @override
  String get adminPluginsActive => 'Активный';

  @override
  String get adminPluginsRestart => 'Перезапуск';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Нет плагинов, соответствующих вашему запросу';

  @override
  String get adminPluginsNoneInstalled => 'Плагины не установлены';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Доступно обновление: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Доступно обновление';

  @override
  String get adminPluginsPendingRemoval =>
      'Ожидается удаление после перезапуска';

  @override
  String get adminPluginsChangesPending => 'Изменения ожидают перезапуска';

  @override
  String get adminPluginsEnable => 'Давать возможность';

  @override
  String get adminPluginsDisable => 'Запрещать';

  @override
  String get adminPluginsInstallUpdate => 'Установить обновление';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Установить обновление (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Нет пакетов, соответствующих вашему запросу';

  @override
  String get adminPluginsCatalogEmpty => 'Нет доступных пакетов';

  @override
  String adminPluginsInstalling(String name) {
    return 'Идёт установка «$name»...';
  }

  @override
  String get adminPluginDetailExperimental => 'Экспериментальная интеграция';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Интеграция настроек плагина все еще находится на стадии эксперимента. Некоторые поля или макеты могут отображаться неправильно.';

  @override
  String get adminPluginDetailToggle404 =>
      'Не удалось переключить плагин. Серверу не удалось найти эту версию плагина. Попробуйте обновить плагины, затем повторите попытку.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Не удалось переключить плагин. Пожалуйста, проверьте журналы сервера для получения подробной информации.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Настройки $name';
  }

  @override
  String get adminPluginDetailDetails => 'Подробности';

  @override
  String get adminPluginDetailDeveloper => 'Разработчик';

  @override
  String get adminPluginDetailRepository => 'Репозиторий';

  @override
  String get adminPluginDetailBundled => 'В комплекте';

  @override
  String get adminPluginDetailEnablePlugin => 'Включить плагин';

  @override
  String get adminPluginDetailRestartRequired =>
      'Чтобы изменения вступили в силу, требуется перезагрузка сервера.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Этот плагин будет удален после перезапуска сервера.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Этот плагин неисправен и может работать неправильно.';

  @override
  String get adminPluginDetailNotSupported =>
      'Этот плагин не поддерживается текущей версией сервера.';

  @override
  String get adminPluginDetailSuperseded =>
      'Этот плагин был заменен более новой версией.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Не удалось загрузить репозитории: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Удалить репозиторий';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get adminReposRemove => 'Удалить';

  @override
  String adminReposSaveFailed(String error) {
    return 'Не удалось сохранить репозитории: $error';
  }

  @override
  String get adminReposEmpty => 'Репозитории не настроены';

  @override
  String get adminReposEmptySubtitle =>
      'Добавьте репозиторий для просмотра доступных плагинов.';

  @override
  String get adminReposUnnamed => '(безымянный)';

  @override
  String get adminReposEditTitle => 'Редактировать репозиторий';

  @override
  String get adminReposAddTitle => 'Добавить репозиторий';

  @override
  String get adminReposUrl => 'URL-адрес репозитория';

  @override
  String get adminReposNameHint => 'например Jellyfin Стабильный';

  @override
  String get adminPluginSettingsInvalidUrl => 'Неверный URL-адрес';

  @override
  String get adminGeneralSettingsTitle => 'Общие настройки';

  @override
  String get adminGeneralMetadataLanguage => 'Предпочитаемый язык метаданных';

  @override
  String get adminGeneralMetadataLanguageHint => 'например эн, де, фр.';

  @override
  String get adminGeneralMetadataCountry =>
      'Предпочтительная страна метаданных';

  @override
  String get adminGeneralMetadataCountryHint =>
      'например США, Германия, Франция';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Параллельное сканирование библиотеки';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Ограничение параллельного кодирования изображений';

  @override
  String get adminUnknownError => 'Неизвестная ошибка';

  @override
  String get adminBrowse => 'Просматривать';

  @override
  String get adminCloseBrowser => 'Закрыть браузер';

  @override
  String get adminNetworkingTitle => 'сеть';

  @override
  String get adminNetworkingRestartWarning =>
      'Изменения сетевых настроек могут потребовать перезагрузки сервера.';

  @override
  String get adminNetworkingRemoteAccess => 'Включить удаленный доступ';

  @override
  String get adminNetworkingPorts => 'Порты';

  @override
  String get adminNetworkingHttpPort => 'HTTP-порт';

  @override
  String get adminNetworkingHttpsPort => 'HTTPS-порт';

  @override
  String get adminNetworkingEnableHttps => 'Включить HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Локальная сеть';

  @override
  String get adminNetworkingLocalAddresses => 'Адреса локальной сети';

  @override
  String get adminNetworkingAddressHint => 'например 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Известные прокси';

  @override
  String get adminNetworkingProxyHint => 'например 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Белый список';

  @override
  String get adminNetworkingBlacklist => 'Черный список';

  @override
  String get adminNetworkingAddEntry => 'Добавить запись';

  @override
  String get adminBrandingTitle => 'Брендинг';

  @override
  String get adminBrandingLoginDisclaimer => 'Отказ от ответственности за вход';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML-код, отображаемый под формой входа';

  @override
  String get adminBrandingCustomCss => 'Пользовательский CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Пользовательский CSS, примененный к веб-интерфейсу';

  @override
  String get adminBrandingEnableSplash => 'Включить заставку';

  @override
  String get adminBrandingSplashUpload => 'Загрузить изображение';

  @override
  String get adminBrandingSplashUploaded => 'Заставка обновлена';

  @override
  String get adminBrandingSplashUploadFailed => 'Не удалось загрузить заставку';

  @override
  String get adminBrandingSplashDeleted => 'Заставка удалена';

  @override
  String get adminBrandingNoSplash => 'Своя заставка не задана';

  @override
  String get adminPlaybackHwAccel => 'Аппаратное ускорение';

  @override
  String get adminPlaybackHwAccelLabel => 'Аппаратное ускорение';

  @override
  String get adminPlaybackEnableHwEncoding => 'Включить аппаратное кодирование';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Включить аппаратное декодирование для:';

  @override
  String get adminPlaybackQsvDevice => 'Устройство QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'Включить расширенный декодер NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Предпочитать системный аппаратный декодер';

  @override
  String get adminPlaybackColorDepth =>
      'Глубина цвета при аппаратном декодировании';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-битное декодирование HEVC';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-битное декодирование VP9';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'Декодирование HEVC RExt 8/10 бит';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'Декодирование HEVC RExt 12 бит';

  @override
  String get adminPlaybackHwEncodingSection => 'Аппаратное кодирование';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Разрешить кодирование HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Разрешить кодирование AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Включить энергоэффективный кодировщик Intel H.264';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Включить энергоэффективный кодировщик Intel HEVC';

  @override
  String get adminPlaybackToneMapping => 'Тональное отображение';

  @override
  String get adminPlaybackEnableTonemapping => 'Включить тональное отображение';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Включить тональное отображение VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Включить тональное отображение VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Алгоритм тонального отображения';

  @override
  String get adminPlaybackTonemappingMode => 'Режим тонального отображения';

  @override
  String get adminPlaybackTonemappingRange => 'Диапазон тонального отображения';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Десатурация тонального отображения';

  @override
  String get adminPlaybackTonemappingPeak => 'Пик тонального отображения';

  @override
  String get adminPlaybackTonemappingParam => 'Параметр тонального отображения';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Яркость тонального отображения VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Контраст тонального отображения VPP';

  @override
  String get adminPlaybackPresetsQuality => 'Пресеты и качество';

  @override
  String get adminPlaybackEncoderPreset => 'Пресет кодировщика';

  @override
  String get adminPlaybackH264Crf => 'CRF кодирования H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF кодирования H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Метод деинтерлейсинга';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Удваивать частоту кадров при деинтерлейсинге';

  @override
  String get adminPlaybackAudioSection => 'Звук';

  @override
  String get adminPlaybackEnableAudioVbr => 'Включить VBR-кодирование звука';

  @override
  String get adminPlaybackDownmixBoost => 'Усиление при сведении звука';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Алгоритм сведения в стерео';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Максимальный размер очереди мультиплексирования';

  @override
  String get adminPlaybackAutoOption => 'Авто';

  @override
  String get adminPlaybackEncoding => 'Кодирование';

  @override
  String get adminPlaybackEncodingThreads => 'Кодирование потоков';

  @override
  String get adminPlaybackFallbackFont => 'Включить резервный шрифт';

  @override
  String get adminPlaybackFallbackFontPath => 'Резервный путь к шрифту';

  @override
  String get adminPlaybackStreaming => 'Потоковое вещание';

  @override
  String get adminResumeVideo => 'Видео';

  @override
  String get adminResumeAudiobooks => 'Аудиокниги';

  @override
  String get adminResumeMinAudiobookPct =>
      'Минимальный процент возобновления аудиокниги';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Максимальный процент возобновления аудиокниги';

  @override
  String get adminStreamingBitrateLimit =>
      'Ограничение скорости передачи удаленного клиента (Мбит/с)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Оставьте пустым или 0 для неограниченного количества';

  @override
  String get adminTrickplayHwAccel => 'Включить аппаратное ускорение';

  @override
  String get adminTrickplayHwEncoding => 'Включить аппаратное кодирование';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Включить извлечение только ключевого кадра';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Быстрее, но меньшая точность';

  @override
  String get adminTrickplayNonBlocking => 'Неблокирующий';

  @override
  String get adminTrickplayBlocking => 'Блокировка';

  @override
  String get adminTrickplayPriorityHigh => 'Высокий';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Выше нормы';

  @override
  String get adminTrickplayPriorityNormal => 'Нормальный';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Ниже нормы';

  @override
  String get adminTrickplayPriorityIdle => 'Праздный';

  @override
  String get adminTrickplayImageSettings => 'Настройки изображения';

  @override
  String get adminTrickplayInterval => 'Интервал (мс)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Как часто снимать кадры';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Ширина пикселей, разделенная запятыми (например, 320).';

  @override
  String get adminTrickplayQuality => 'Качество';

  @override
  String get adminTrickplayQScale => 'Шкала качества';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Меньшие значения = лучшее качество, файлы большего размера.';

  @override
  String get adminTrickplayJpegQuality => 'JPEG-качество';

  @override
  String get adminTrickplayProcessing => 'Обработка';

  @override
  String get adminTasksEmpty => 'Запланированных задач не найдено';

  @override
  String get adminTasksNoFilterMatch =>
      'Нет задач, соответствующих текущему фильтру.';

  @override
  String get adminTaskCancelling => 'Отмена...';

  @override
  String get adminTaskRunning => 'Бег...';

  @override
  String get adminTaskNeverRun => 'Никогда не беги';

  @override
  String get adminTaskStop => 'Остановить';

  @override
  String get adminRunningTasks => 'Выполняемые задачи';

  @override
  String get adminTaskRun => 'Бегать';

  @override
  String get adminTaskDetailLastExecution => 'Последняя казнь';

  @override
  String get adminTaskDetailStarted => 'Началось';

  @override
  String get adminTaskDetailEnded => 'Закончено';

  @override
  String get adminTaskDetailDuration => 'Продолжительность';

  @override
  String get adminTaskDetailErrorLabel => 'Ошибка:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Ежедневно в $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Еженедельно: $day в $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Каждые $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'При запуске приложения';

  @override
  String get adminTaskTriggerTypeDaily => 'Ежедневно';

  @override
  String get adminTaskTriggerTypeWeekly => 'Еженедельно';

  @override
  String get adminTaskTriggerTypeInterval => 'На интервале';

  @override
  String get adminTaskTriggerIntervalLabel => 'Интервал';

  @override
  String get adminTaskTriggerEveryHour => 'Каждый час';

  @override
  String get adminTaskTriggerEvery6Hours => 'Каждые 6 часов';

  @override
  String get adminTaskTriggerEvery12Hours => 'Каждые 12 часов';

  @override
  String get adminTaskTriggerEvery24Hours => 'Каждые 24 часа';

  @override
  String get adminTaskTriggerEvery2Days => 'Каждые 2 дня';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count часа',
      many: '$count часов',
      few: '$count часа',
      one: '$count час',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Время';

  @override
  String get adminTaskTriggerNoLimit => 'Без ограничений';

  @override
  String get adminActivityJustNow => 'Прямо сейчас';

  @override
  String get adminActivityLastHour => 'Последний час';

  @override
  String get adminActivityToday => 'Сегодня';

  @override
  String get adminActivityYesterday => 'Вчера';

  @override
  String get adminActivityOlder => 'Старше';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days дн назад';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours ч назад';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes мин назад';
  }

  @override
  String get adminActivityNow => 'сейчас';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours ч';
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
      'Настройте создание изображений Trickplay для миниатюр предварительного просмотра при перемотке.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Публичный HTTPS-порт';

  @override
  String get adminNetworkingBaseUrl => 'Базовый URL';

  @override
  String get adminNetworkingBaseUrlHint => 'например /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Публичный порт HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Требовать HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Перенаправлять все удалённые запросы на HTTPS. Не действует, если у сервера нет действительного сертификата.';

  @override
  String get adminNetworkingCertPassword => 'Пароль сертификата';

  @override
  String get adminNetworkingIpSettings => 'Настройки IP';

  @override
  String get adminNetworkingEnableIpv4 => 'Включить IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Включить IPv6';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Включить автоматический проброс портов';

  @override
  String get adminNetworkingLocalSubnets => 'Сети LAN';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Список IP-адресов или подсетей CIDR через запятую или с новой строки, которые считаются локальной сетью.';

  @override
  String get adminNetworkingPublishedUris => 'Публикуемые URI сервера';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Сопоставьте подсеть или адрес с публикуемым URL, например all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Путь сертификата';

  @override
  String get adminNetworkingRemoteIpFilter => 'Удаленный IP-фильтр';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Удаленный IP-фильтр';

  @override
  String get adminPlaybackVaapiDevice => 'Устройство ВА-API';

  @override
  String get adminPlaybackAutomatic => '0 = автоматический';

  @override
  String get adminPlaybackTranscodeTempPath => 'Временной путь перекодирования';

  @override
  String get adminPlaybackSegmentDeletion => 'Разрешить удаление сегмента';

  @override
  String get adminPlaybackSegmentKeep => 'Удержание сегмента (секунды)';

  @override
  String get adminPlaybackThrottleBuffering =>
      'Буферизация дроссельной заслонки';

  @override
  String get adminPlaybackThrottleDelay => 'Задержка троттлинга (сек)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Разрешить извлечение субтитров на лету';

  @override
  String get adminResumeMinPct => 'Минимальный процент резюме';

  @override
  String get adminResumeMinPctSubtitle =>
      'Контент должен быть воспроизведен после этого процента, чтобы сохранить прогресс.';

  @override
  String get adminResumeMaxPct => 'Максимальный процент резюме';

  @override
  String get adminResumeMaxPctSubtitle =>
      'После этого процента контент считается полностью воспроизведенным.';

  @override
  String get adminResumeMinDuration =>
      'Минимальная продолжительность возобновления (секунды)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Элементы короче этого значения не возобновляются.';

  @override
  String get adminTrickplayScanBehavior => 'Поведение сканирования';

  @override
  String get adminTrickplayProcessPriority => 'Приоритет процесса';

  @override
  String get adminTrickplayTileWidth => 'Ширина плитки';

  @override
  String get adminTrickplayTileHeight => 'Высота плитки';

  @override
  String get adminTrickplayProcessThreads => 'Потоки процесса';

  @override
  String get adminTrickplayWidthResolutions => 'Разрешение по ширине';

  @override
  String get adminMetadataDefault => 'По умолчанию';

  @override
  String get adminMetadataContentTypeUpdated => 'Тип контента обновлен.';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Не удалось изменить тип контента: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Порог медленного ответа (мс)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Включить предупреждения о медленных ответах';

  @override
  String get adminGeneralQuickConnect => 'Включить Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Сервер';

  @override
  String get adminGeneralSectionMetadata => 'Метаданные';

  @override
  String get adminGeneralSectionPaths => 'Пути';

  @override
  String get adminGeneralSectionPerformance => 'Производительность';

  @override
  String get adminGeneralCachePath => 'Путь к кэшу';

  @override
  String get adminGeneralMetadataPath => 'Путь метаданных';

  @override
  String get adminGeneralServerName => 'Имя сервера';

  @override
  String get adminGeneralDisplayLanguage => 'Предпочитаемый язык интерфейса';

  @override
  String get adminSettingsLoadFailed => 'Не удалось загрузить настройки';

  @override
  String get adminDiscover => 'Обнаружить';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Не удалось обновить сопоставления: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Ограничение времени: $duration';
  }

  @override
  String get folders => 'Папки';

  @override
  String get libraries => 'Библиотеки';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay отключен';

  @override
  String get syncPlayDisabledMessage =>
      'Включите SyncPlay в настройках, чтобы использовать синхронизированное воспроизведение.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Сервер не поддерживается';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'Для SyncPlay требуется сервер Jellyfin. Текущий сервер его не поддерживает.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Группа';

  @override
  String get syncPlayGroupTooltip => 'Группа SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# участника',
      many: '# участников',
      few: '# участника',
      one: '# участник',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Игнорировать, подожди';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Не задерживайте группу, пока это устройство буферизуется.';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Продолжайте локально, не дожидаясь медленных участников';

  @override
  String get syncPlayRepeat => 'Повторить';

  @override
  String get syncPlayRepeatOne => 'Один';

  @override
  String get syncPlayShuffleModeShuffled => 'Перетасованный';

  @override
  String get syncPlayShuffleModeSorted => 'Отсортировано';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Синхронизировать текущую очередь воспроизведения';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Замените групповую очередь тем, что воспроизводится локально.';

  @override
  String get syncPlayLeaveGroup => 'Покинуть группу';

  @override
  String get syncPlayGroupQueue => 'Групповая очередь';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Элемент $index';
  }

  @override
  String get syncPlayPlayNow => 'Играть сейчас';

  @override
  String get syncPlayCreateNewGroup => 'Создать новую группу';

  @override
  String get syncPlayGroupName => 'Название группы';

  @override
  String get syncPlayDefaultGroupName => 'Моя группа SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Создать группу';

  @override
  String get syncPlayAvailableGroups => 'Доступные группы';

  @override
  String get syncPlayNoGroupsAvailable => 'Нет доступных групп';

  @override
  String get syncPlayJoinGroupQuestion => 'Присоединиться к группе SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Присоединение к группе SyncPlay может заменить вашу текущую очередь воспроизведения. Продолжать?';

  @override
  String get syncPlayJoin => 'Присоединиться';

  @override
  String get syncPlayStateIdle => 'Праздный';

  @override
  String get syncPlayStateWaiting => 'Ожидающий';

  @override
  String get syncPlayStatePaused => 'Приостановлено';

  @override
  String get syncPlayStatePlaying => 'Играя';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName присоединился к группе SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName покинул группу SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Доступ к SyncPlay запрещен';

  @override
  String get syncPlayAccessDeniedMessage =>
      'У вас нет доступа к одному или нескольким элементам в этой группе SyncPlay. Попросите владельца группы проверить разрешения библиотеки или выбрать другую очередь.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Синхронизация воспроизведения с «$groupName»';
  }

  @override
  String get voiceSearchUnavailable => 'Голосовой поиск недоступен.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Видео не запустилось';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Это видео в Dolby Vision не запустилось на этом устройстве. Попробовать ещё раз с версией, подготовленной для этого устройства?';

  @override
  String get retryWithTranscode => 'Воспроизвести совместимую версию';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision не поддерживается';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Это устройство не может показывать Dolby Vision напрямую. Включите видео в HDR10 или воспроизведите версию, подготовленную для этого устройства.';

  @override
  String get rememberMyChoice => 'Помни мой выбор';

  @override
  String get playHdr10Fallback => 'Воспроизвести резервный вариант HDR10';

  @override
  String get requestTranscode => 'Воспроизвести совместимую версию';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'обнаружено # ряда',
      many: 'обнаружено # рядов',
      few: 'обнаружено # ряда',
      one: 'обнаружен # ряд',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Посмотреть все';

  @override
  String get noItems => 'Нет товаров';

  @override
  String get switchUser => 'Сменить пользователя';

  @override
  String get remoteControl => 'Пульт дистанционного управления';

  @override
  String get mediaBarLoading => 'Загрузка панели мультимедиа...';

  @override
  String get mediaBarError => 'Медиа-бар не удалось загрузить';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Подключено к Интернету, но текущий сервер недоступен.';

  @override
  String get offlineNoInternet =>
      'Вы не в сети. Доступен только загруженный контент.';

  @override
  String get offlineFileNotAvailable => 'Файл недоступен';

  @override
  String get offlineSwitchServer => 'Переключить сервер';

  @override
  String get offlineSavedMedia => 'Сохраненные медиа';

  @override
  String get offlineBannerTitle => 'Нет подключения';

  @override
  String get offlineBannerSubtitle => 'Показаны ваши загрузки';

  @override
  String get offlineBannerAction => 'Загрузки';

  @override
  String get serverUnreachableBannerTitle => 'Сервер недоступен';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Пока он не восстановится, воспроизводятся загрузки';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Удаленное воспроизведение';

  @override
  String castControlFailed(String error) {
    return 'Не удалось выполнить команду трансляции: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Управление $kind';
  }

  @override
  String get castDeviceVolume => 'Громкость устройства';

  @override
  String get castVolumeUnavailable => 'Недоступно';

  @override
  String castStopKind(String kind) {
    return 'Остановить $kind';
  }

  @override
  String get audioLabel => 'Аудио';

  @override
  String get subtitlesLabel => 'Субтитры';

  @override
  String get pinConfirmTitle => 'Подтвердить PIN-код';

  @override
  String get pinSetTitle => 'Установить PIN-код';

  @override
  String get pinEnterTitle => 'Введите PIN-код';

  @override
  String get pinReenterToConfirm =>
      'Повторно введите свой PIN-код для подтверждения.';

  @override
  String pinEnterNDigit(int length) {
    return 'Введите PIN из $length цифр';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Введите свой PIN из $length цифр';
  }

  @override
  String get pinIncorrect => 'Неправильный PIN-код';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'PIN-коды не совпадают';

  @override
  String get pinForgot => 'Забыли PIN-код?';

  @override
  String get pinClear => 'Очистить';

  @override
  String get pinBackspace => 'Стереть';

  @override
  String get quickConnectAuthorized => 'Запрос Quick Connect одобрен.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Код Quick Connect недействителен или истек.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect не поддерживается на этом сервере.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Не удалось авторизовать код Quick Connect.';

  @override
  String get quickConnectDisabled => 'Quick Connect отключен на этом сервере.';

  @override
  String get quickConnectForbidden =>
      'Ваша учетная запись не может авторизовать этот запрос Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Код Quick Connect не найден. Попробуйте новый код.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Ошибка Quick Connect: $message';
  }

  @override
  String get quickConnectEnterCode => 'Введите код';

  @override
  String get quickConnectAuthorize => 'Авторизовать';

  @override
  String remoteCommandFailed(String error) {
    return 'Не удалось выполнить команду: $error';
  }

  @override
  String get remoteControlTitle => 'Пульт дистанционного управления';

  @override
  String get remoteFailedToLoadSessions => 'Не удалось загрузить сеансы';

  @override
  String get remoteNoSessions => 'Никаких контролируемых сессий';

  @override
  String get remoteStartPlayback =>
      'Начать воспроизведение на другом устройстве';

  @override
  String get unknownUser => 'Неизвестный';

  @override
  String get unknownItem => 'Неизвестный';

  @override
  String get remoteNothingPlaying => 'В этом сеансе ничего не воспроизводится';

  @override
  String get castingStarted => 'Трансляция началась на выбранном устройстве';

  @override
  String castingFailed(String error) {
    return 'Не удалось начать трансляцию: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices =>
      'Устройства удаленного воспроизведения недоступны.';

  @override
  String get noRemoteDevicesIos =>
      'Устройства удаленного воспроизведения недоступны.\n\nВ iOS цели AirPlay могут быть недоступны в симуляторе.';

  @override
  String get trackActionPlayNext => 'Играть дальше';

  @override
  String get trackActionAddToQueue => 'Добавить в очередь';

  @override
  String get trackActionAddToPlaylist => 'Добавить в плейлист';

  @override
  String get trackActionCancelDownload => 'Отменить загрузку';

  @override
  String get trackActionDeleteFromPlaylist => 'Удалить из плейлиста';

  @override
  String get trackActionMoveUp => 'Двигаться вверх';

  @override
  String get trackActionMoveDown => 'Вниз';

  @override
  String get trackActionRemoveFromFavorites => 'Удалить из избранного';

  @override
  String get trackActionAddToFavorites => 'Добавить в избранное';

  @override
  String get trackActionGoToAlbum => 'Перейти в альбом';

  @override
  String get trackActionGoToArtist => 'Перейти к исполнителю';

  @override
  String trackActionDownloading(String name) {
    return 'Скачивание $name...';
  }

  @override
  String get trackActionDeletedFile => 'Удален скачанный файл';

  @override
  String get trackActionDeleteFileFailed =>
      'Не удалось удалить загруженный файл';

  @override
  String get shuffleBy => 'В случайном порядке';

  @override
  String get shuffleSelectLibrary => 'Выбрать библиотеку';

  @override
  String get shuffleSelectGenre => 'Выберите жанр';

  @override
  String get shuffleLibrary => 'Библиотека';

  @override
  String get shuffleGenre => 'Жанр';

  @override
  String get shuffleNoLibraries => 'Нет совместимых библиотек.';

  @override
  String get shuffleNoGenres =>
      'Для этого режима произвольного воспроизведения жанры не найдены.';

  @override
  String get posterDisplayTitle => 'Отображать';

  @override
  String get posterImageType => 'Тип изображения';

  @override
  String get imageTypePoster => 'Плакат';

  @override
  String get imageTypeThumbnail => 'Миниатюра';

  @override
  String get imageTypeBanner => 'Баннер';

  @override
  String get playlistAddFailed => 'Не удалось добавить в плейлист';

  @override
  String get playlistCreateFailed => 'Не удалось создать плейлист';

  @override
  String get playlistNew => 'Новый плейлист';

  @override
  String get playlistCreate => 'Создавать';

  @override
  String get playlistCreateNew => 'Создать новый плейлист';

  @override
  String get playlistNoneFound => 'Плейлисты не найдены';

  @override
  String get addToPlaylist => 'Добавить в плейлист';

  @override
  String get lyricsNotAvailable => 'Нет доступных текстов';

  @override
  String get upNext => 'Далее';

  @override
  String get playNext => 'Играть дальше';

  @override
  String get stillWatchingContent =>
      'Воспроизведение приостановлено. Вы все еще смотрите?';

  @override
  String get stillWatchingStop => 'Остановить';

  @override
  String get stillWatchingContinue => 'Продолжать';

  @override
  String skipSegment(String segment) {
    return 'Пропустить: $segment';
  }

  @override
  String get liveTv => 'Прямой эфир';

  @override
  String get continueWatchingAndNextUp => 'Продолжить просмотр и следующее';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Скачивание $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Скачивание $fileName';
  }

  @override
  String get nextEpisode => 'Следующий эпизод';

  @override
  String get moreFromThisSeason => 'Еще из этого сезона';

  @override
  String get playerTooltipPlaybackSpeed => 'Скорость воспроизведения';

  @override
  String get playerTooltipCastControls => 'Управление трансляцией';

  @override
  String get playerTooltipPlaybackQuality => 'Битрейт';

  @override
  String get playerTooltipEnterFullscreen => 'Войти в полноэкранный режим';

  @override
  String get playerTooltipExitFullscreen => 'Выйти из полноэкранного режима';

  @override
  String get playerTooltipFloatOnTop => 'Плавать сверху';

  @override
  String get playerTooltipExitFloatOnTop => 'Отключить плавание сверху';

  @override
  String get playerTooltipLockLandscape => 'Блокировка ландшафта';

  @override
  String get playerTooltipUnlockOrientation => 'Разрешить вращение';

  @override
  String get playerTooltipPrevious => 'Предыдущий';

  @override
  String get playerTooltipSeekBack => 'Ищите назад';

  @override
  String get playerTooltipSeekForward => 'Ищи вперед';

  @override
  String get contextMenuMarkWatched => 'Отметить как просмотренное';

  @override
  String get contextMenuMarkUnwatched => 'Отметить как непросмотренное';

  @override
  String get contextMenuAddToFavorites => 'Добавить в избранное';

  @override
  String get contextMenuRemoveFromFavorites => 'Удалить из избранного';

  @override
  String get contextMenuGoToSeries => 'Перейти к серии';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Скрыть из «Продолжить просмотр»';

  @override
  String get contextMenuHideFromNextUp => 'Скрыть из «Далее»';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Добавить в коллекцию';

  @override
  String get settingsAdministrationSubtitle =>
      'Доступ к панели администрирования сервера';

  @override
  String get settingsAccountSecurity => 'Учетная запись и безопасность';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Аутентификация, PIN-код и родительский контроль';

  @override
  String get settingsPersonalization => 'Персонализация';

  @override
  String get settingsPersonalizationSubtitle =>
      'Тема, навигация, домашние строки и видимость библиотеки.';

  @override
  String get settingsDynamicContent => 'Динамический контент';

  @override
  String get settingsDynamicContentSubtitle =>
      'Медиа-панель и визуальные наложения';

  @override
  String get settingsPlaybackSyncplay => 'Воспроизведение и SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Настройки аудио/видео, субтитры, загрузки и элементы управления SyncPlay.';

  @override
  String get settingsIntegrationsSubtitle =>
      'Синхронизация настроек, «Обнаружить», рейтинги и многое другое';

  @override
  String get settingsAboutSubtitle =>
      'Версия приложения, юридическая информация и кредиты';

  @override
  String get settingsAuthenticationSection => 'АУТЕНТИФИКАЦИЯ';

  @override
  String get settingsSortServersBy => 'Сортировать серверы по';

  @override
  String get settingsLastUsed => 'Последнее использование';

  @override
  String get settingsAlphabetical => 'Алфавитный';

  @override
  String get settingsConnectionSection => 'ПОДКЛЮЧЕНИЕ';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Разрешить самоподписанные сертификаты';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Доверять серверам с самоподписанными сертификатами TLS или сертификатами частного центра. Включайте только для своих серверов: проверка сертификатов отключится для всех подключений.';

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
  String get settingsPrivacyAndSafetySection =>
      'КОНФИДЕНЦИАЛЬНОСТЬ И БЕЗОПАСНОСТЬ';

  @override
  String get settingsBlockedRatings => 'Заблокированные рейтинги';

  @override
  String get settingsGeneralStyle => 'Общий стиль';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Тематические акценты, фоны, индикаторы просмотра и музыкальная тема.';

  @override
  String get settingsDetailsScreen => 'Экран сведений';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Стиль, размытие фона и поведение вкладок';

  @override
  String get settingsHomePage => 'Домашняя страница';

  @override
  String get settingsHomePageSubtitle =>
      'Разделы, типы изображений, наложения и предварительный просмотр мультимедиа';

  @override
  String get settingsLibrariesSubtitle =>
      'Видимость библиотеки, просмотр папок и поведение на нескольких серверах';

  @override
  String get settingsTwentyFourHourClock => '24-часовой формат';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Используйте 24-часовой формат времени везде, где отображаются часы.';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Показывать кнопку перемешивания на панели навигации';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Показывать кнопку жанров на панели навигации';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Показывать кнопку избранного на панели навигации';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Показать кнопку «Библиотеки» на панели навигации.';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Показывать кнопку «Обнаружить» в панели навигации';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Всегда показывать подписи в верхней панели навигации';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Переключить видимость домашней страницы для каждой библиотеки. Перезапустите Moon TV, чтобы изменения вступили в силу.';

  @override
  String get settingsMediaBarAndLocalPreviews => 'Медиа-бар и локальные превью';

  @override
  String get settingsVisualOverlays => 'Визуальные наложения';

  @override
  String get settingsSeasonalSurprise => 'Сезонный сюрприз';

  @override
  String get settingsMetadataAndRatings => 'Метаданные и рейтинги';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase обеспечивает интеграцию на стороне сервера, включая дополнительные источники рейтингов, запросы через «Обнаружить» и синхронизированные настройки.';

  @override
  String get settingsOfflineDownloads => 'Офлайн-загрузки';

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
  String get settingsHigh => 'Высокий';

  @override
  String get settingsLow => 'Низкий';

  @override
  String get settingsCustomPath => 'Пользовательский путь';

  @override
  String get settingsEnterDownloadFolderPath => 'Введите путь к папке загрузки';

  @override
  String get settingsConcurrentDownloads => 'Одновременные загрузки';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Максимальное количество элементов для загрузки одновременно.';

  @override
  String get settingsAppInfo => 'ИНФОРМАЦИЯ О ПРИЛОЖЕНИИ';

  @override
  String get settingsJoinDiscord => 'Присоединяйтесь к Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Общайтесь с сообществом';

  @override
  String get settingsJoinTheDiscord => 'Присоединяйтесь к Discord';

  @override
  String get settingsSupportMoonfin => 'Поддержка Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Угостите разработчика чашкой кофе';

  @override
  String get settingsLegal => 'ЮРИДИЧЕСКИЙ';

  @override
  String get settingsLicenses => 'Лицензии';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Уведомления о лицензии с открытым исходным кодом';

  @override
  String get settingsPrivacyPolicy => 'политика конфиденциальности';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Как Moon TV обрабатывает ваши данные';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Проверьте наличие обновлений';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Проверьте наличие последней версии Moon TV';

  @override
  String get settingsPoweredByFlutter => 'При поддержке Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# лицензионных уведомления',
      many: '# лицензионных уведомлений',
      few: '# лицензионных уведомления',
      one: '# лицензионное уведомление',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Фильтр типов содержимого в случайном порядке';

  @override
  String get settingsVideoPlaybackPreferences =>
      'Настройки воспроизведения видео';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Основной видеодвижок и настройки качества потоковой передачи';

  @override
  String get settingsAudioPreferences => 'Аудио настройки';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Аудиодорожки, параметры обработки и передачи';

  @override
  String get settingsAutomationAndQueue => 'Автоматизация и очередь';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Автоматизированное воспроизведение и секвенирование';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Качество загрузки, ограничения хранилища и размер очереди';

  @override
  String get settingsSyncplaySubtitle =>
      'Логика синхронизации для групповых сеансов';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Специализированные функции игрока. Используйте с осторожностью, так как некоторые параметры могут вызвать проблемы с воспроизведением.';

  @override
  String get settingsSkipIntrosAndOutros => 'Пропустить интро и аутро?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Обратный отсчёт сегментов';

  @override
  String get settingsProgressBar => 'Полоса прогресса';

  @override
  String get settingsTimer => 'Таймер';

  @override
  String get settingsBoth => 'Оба';

  @override
  String get settingsNone => 'Нет';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Подскажите пользователю';

  @override
  String get settingsSkip => 'Пропускать';

  @override
  String get settingsDoNothing => 'Ничего не делать';

  @override
  String get settingsMaxBitrateDescription =>
      'Ограничьте битрейт потоковой передачи. Всё, что выше, будет преобразовано под этот предел.';

  @override
  String get settingsMaxResolutionDescription =>
      'Ограничьте максимальное разрешение, которое запрашивает плеер. Всё, что чётче, будет преобразовано до этого разрешения.';

  @override
  String get settingsPlayerZoomDescription =>
      'Как масштабировать видео по размеру экрана.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Механизм воспроизведения (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Выберите механизм воспроизведения по умолчанию на устройствах Android TV. Изменения применяются к следующему сеансу воспроизведения.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (рекомендуется)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (старый вариант)';

  @override
  String get settingsDolbyVisionFallback => 'Резервный режим Dolby Vision';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Поведение заголовков Dolby Vision на устройствах без декодирования Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Спрашивайте каждый раз';

  @override
  String get settingsPreferHdr10Fallback =>
      'Предпочитаю резервный вариант HDR10';

  @override
  String get settingsPreferServerTranscode => 'Предпочитать совместимую версию';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Профиль Dolby Vision 7 Прямое воспроизведение';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Определяет, должны ли потоки уровня улучшения Dolby Vision 7 напрямую воспроизводиться.';

  @override
  String get settingsAutoAftkrtEnabled => 'Авто (AFTKRT включен)';

  @override
  String get settingsEnabledOnThisDevice => 'Включено на этом устройстве';

  @override
  String get settingsDisabledPreferTranscode =>
      'Отключено (предпочитает перекодирование)';

  @override
  String get settingsResumeRewindDescription =>
      'При возобновлении воспроизведения (со страницы «Продолжить просмотр» или со страницы медиафайла) на сколько секунд следует перемотать назад?';

  @override
  String get settingsUnpauseRewindDescription =>
      'При возобновлении воспроизведения после нажатия кнопки паузы на сколько секунд должна перематываться?';

  @override
  String get settingsSkipBackLengthDescription =>
      'На сколько секунд вернуться назад после нажатия кнопки перемотки.';

  @override
  String get settingsOneSecond => '1 секунда';

  @override
  String get settingsThreeSeconds => '3 секунды';

  @override
  String get settingsFortyFiveSeconds => '45 секунд';

  @override
  String get settingsSixtySeconds => '60 секунд';

  @override
  String get settingsSkipForwardLengthDescription =>
      'На сколько секунд можно перейти вперед после нажатия кнопки быстрой перемотки вперед.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Битовый поток AC3 на внешний декодер';

  @override
  String get settingsCinemaMode => 'Режим кино';

  @override
  String get settingsCinemaModeSubtitle =>
      'Включайте трейлеры/прероллы перед основным фильмом';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'В расширенном режиме отображается полная карточка с обложкой и описанием эпизода. Минимальный показывает компактное наложение обратного отсчета. Отключено полностью скрывает подсказку.';

  @override
  String get settingsShort => 'Короткий';

  @override
  String get settingsLong => 'Длинный';

  @override
  String get settingsVeryLong => 'Очень длинный';

  @override
  String get settingsVideoStartDelay => 'Задержка начала видео';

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
  String get settingsLiveTvDirect => 'Прямой эфир';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Включить прямое воспроизведение для Live TV';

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
  String get settingsOpenGroups => 'Открытые группы';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Создавайте группы SyncPlay, присоединяйтесь к ним или управляйте ими.';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Включено';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Включить функции группового просмотра';

  @override
  String get settingsSyncplayButton => 'Кнопка SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Показывать кнопку SyncPlay на панели навигации.';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Расширенная коррекция';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Включить детальную логику синхронизации';

  @override
  String get settingsSyncplaySyncCorrection => 'Коррекция синхронизации';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Автоматически настраивайте воспроизведение, чтобы оставаться синхронизированным';

  @override
  String get settingsSyncplaySpeedToSync => 'Скорость синхронизации';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Используйте регулировку скорости воспроизведения для синхронизации';

  @override
  String get settingsSyncplaySkipToSync => 'Перейти к синхронизации';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Используйте поиск для синхронизации';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Минимальная задержка скорости';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Задержка максимальной скорости';

  @override
  String get settingsSyncplaySpeedDuration => 'Скорость Продолжительность';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Минимальная задержка пропуска';

  @override
  String get settingsSyncplayExtraOffset => 'Дополнительное смещение SyncPlay';

  @override
  String get onNow => 'Включено сейчас';

  @override
  String get collections => 'Коллекции';

  @override
  String get lastPlayed => 'Последняя игра';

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
    return 'Недавно вышедшее: $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Автовоспроизведение следующего эпизода';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Автоматически включать следующий эпизод, если он доступен.';

  @override
  String get skipSilenceTitle => 'Пропускать тишину';

  @override
  String get skipSilenceSubtitle =>
      'Автоматически пропускать участки тишины, если поток это поддерживает.';

  @override
  String get allowExternalAudioEffectsTitle => 'Разрешить внешние аудиоэффекты';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Разрешить приложениям эквалайзера и эффектов (например, Wavelet) подключаться к сеансам воспроизведения Media3.';

  @override
  String get disableTunnelingTitle => 'Отключить туннелирование';

  @override
  String get disableTunnelingSubtitle =>
      'Принудительно воспроизводить без туннелирования. Полезно на устройствах с разрывами звука и видео при туннелировании.';

  @override
  String get enableTunnelingTitle => 'Включить туннелирование';

  @override
  String get enableTunnelingSubtitle =>
      'Для опытных пользователей. Направляет звук и видео по связанному аппаратному тракту. Выключено по умолчанию, так как на некоторых устройствах вызывает выпадения звука и видео.';

  @override
  String get mapDolbyVisionP7Title =>
      'Преобразовывать Dolby Vision профиля 7 в HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Воспроизводить потоки Dolby Vision профиля 7 как HDR10-совместимый HEVC на устройствах без Dolby Vision.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Использовать встроенные стили субтитров';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Применять цвета, шрифты и позиционирование, встроенные в дорожку субтитров. Отключите, чтобы использовать ваши настройки стиля.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Использовать встроенные размеры шрифта субтитров';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Применять размеры шрифта, встроенные в дорожку субтитров. Отключите, чтобы использовать размер из ваших настроек стиля.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Показывать сведения о медиа';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Показывать сведения о выбранном элементе вверху страниц библиотеки.';

  @override
  String get hideBackdropsInLibraries => 'Скрывать фоны при просмотре?';

  @override
  String get useDetailedSubHeadings => 'Подробные подзаголовки';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Показывать подробный или минималистичный подзаголовок на страницах библиотеки.';

  @override
  String get savedThemesDeleteDialogTitle => 'Удалить сохранённую тему?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Удалить «$themeName» из кэша этого устройства?';
  }

  @override
  String get themeStore => 'Магазин тем';

  @override
  String get themeStoreSubtitle => 'Смотрите и сохраняйте темы сообщества';

  @override
  String get themeStoreDescription =>
      'Сохраните тему, чтобы пользоваться ей как остальными сохранёнными темами.';

  @override
  String get themeStoreEmpty => 'Сейчас нет доступных тем.';

  @override
  String get themeStoreLoadFailed =>
      'Не удалось загрузить магазин тем. Проверьте подключение и повторите попытку.';

  @override
  String get themeStoreSave => 'Сохранить';

  @override
  String get themeStoreSaveAndApply => 'Сохранить и применить';

  @override
  String get themeStoreSaved => 'Сохранено';

  @override
  String get themeStoreInvalidMessage => 'Не удалось загрузить эту тему.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Тема «$themeName» сохранена.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Тема «$themeName» удалена с этого устройства.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Не удалось удалить «$themeName».';
  }

  @override
  String get savedThemesTitle => 'Сохранённые темы';

  @override
  String get savedThemesDescription =>
      'Это темы, скачанные с текущего сервера. Удаление затрагивает только локальную копию.';

  @override
  String get savedThemesEmpty =>
      'Для этого сервера сохранённых тем не найдено.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • сейчас активна';
  }

  @override
  String get savedThemesDeleteTooltip => 'Удалить сохранённую тему';

  @override
  String get savedThemesManageSubtitle =>
      'Управление темами, скачанными на это устройство';

  @override
  String get themeEditor => 'Редактор тем';

  @override
  String get themeEditorSubtitle => 'Открыть редактор тем Moonfin в браузере';

  @override
  String get homeScreen => 'Главный экран';

  @override
  String get bottomBar => 'Нижняя панель';

  @override
  String get homeRowsStyleClassic => 'Классический';

  @override
  String get homeRowsStyleModern => 'Современный';

  @override
  String get homeRowsSection => 'Ряды на главной';

  @override
  String get homeRowDisplay => 'Отображение рядов на главной';

  @override
  String get homeRowSections => 'Разделы рядов на главной';

  @override
  String get homeRowToggles => 'Переключатели рядов';

  @override
  String get homeRowTogglesSubtitle =>
      'Включайте и отключайте категории рядов на основе библиотек';

  @override
  String get homeRowTogglesDescription =>
      'Включите переключатели ниже, чтобы ряды появились в разделах главной.';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      '«Классический» сохраняет тип изображения для каждого ряда и информационный оверлей. «Современный» использует ряды с переходом от постера к фону.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Показывать ряды избранного';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Показывать ряды с избранными фильмами, сериалами и другим в разделах главной.';

  @override
  String get favoritesRowSorting => 'Сортировка рядов избранного';

  @override
  String get favoritesRowSortingDescription =>
      'Сортируйте ряды избранного по дате добавления, дате выхода, алфавиту и не только.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Показывать ряды коллекций';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Показывать ряды коллекций в разделах главной.';

  @override
  String get collectionsRowSorting => 'Сортировка рядов коллекций';

  @override
  String get collectionsRowSortingDescription =>
      'Сортируйте ряды коллекций по дате добавления, дате выхода, алфавиту и не только.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Показывать ряды жанров';

  @override
  String get displayGenresRowsSubtitle =>
      'Показывать ряды жанров в разделах главной.';

  @override
  String get genresRowSorting => 'Сортировка рядов жанров';

  @override
  String get genresRowSortingDescription =>
      'Сортируйте ряды жанров по дате добавления, дате выхода, алфавиту и не только.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Содержимое рядов жанров';

  @override
  String get genresRowItemsDescription =>
      'Показывать в рядах жанров фильмы, сериалы или и то, и другое.';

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
  String get displayPlaylistsRows => 'Показывать ряды плейлистов';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Показывать ряды плейлистов в разделах главной.';

  @override
  String get playlistsRowSorting => 'Сортировка рядов плейлистов';

  @override
  String get playlistsRowSortingDescription =>
      'Сортируйте ряды плейлистов по дате добавления, дате выхода, алфавиту и не только.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Показывать аудиоряды';

  @override
  String get displayAudioRowsSubtitle =>
      'Показывать аудиоряды в разделах главной.';

  @override
  String get audioRowsSorting => 'Сортировка аудиорядов';

  @override
  String get audioRowsSortingDescription =>
      'Сортируйте аудиоряды по дате добавления, дате выхода, алфавиту и не только.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Аудиоплейлисты';

  @override
  String get appearance => 'Внешний вид';

  @override
  String get layout => 'Компоновка';

  @override
  String get theme => 'Тема';

  @override
  String get keyboard => 'Клавиатура';

  @override
  String get navButtons => 'Кнопки';

  @override
  String get rendering => 'Отрисовка';

  @override
  String get mpvConfiguration => 'Настройка MPV';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Внешний плеер';

  @override
  String get externalPlayerAppDescription =>
      'Выберите внешний плеер, чтобы включить запуск долгим нажатием';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Показывать выбор приложения при запуске воспроизведения.';

  @override
  String get loadingInstalledPlayers => 'Загрузка установленных плееров...';

  @override
  String get connection => 'Подключение';

  @override
  String get audioTranscodeTarget => 'Целевой формат транскодирования звука';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Поддерживается на этом устройстве';

  @override
  String get notSupportedOnThisDevice => 'Не поддерживается на этом устройстве';

  @override
  String get mediaPlayerBehavior => 'Поведение плеера';

  @override
  String get playbackEnhancements => 'Улучшения воспроизведения';

  @override
  String get alwaysOn => 'Всегда включено.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Заменять «Пропустить титры» на «Далее»';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Показывать оверлей «Далее» вместо кнопки «Пропустить титры».';

  @override
  String get playerRouting => 'Маршрутизация плеера';

  @override
  String get preferSoftwareDecoders => 'Предпочитать программные декодеры';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Использовать FFmpeg (звук) и libgav1 (AV1) вместо аппаратных декодеров. Отключите, если ломается passthrough звука по HDMI.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Открывать видео в выбранном внешнем приложении на Android TV.';

  @override
  String get automaticQueuing => 'Автоматическая очередь';

  @override
  String get preferSdhSubtitles => 'Предпочитать субтитры SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Отдавать приоритет дорожкам SDH/CC при автовыборе.';

  @override
  String get webDiagnostics => 'Веб-диагностика';

  @override
  String get webDiagnosticsTitle => 'Веб-диагностика Moon TV';

  @override
  String get webDiagnosticsIntro =>
      'Эта страница помогает диагностировать проблемы подключения в браузере (CORS, смешанное содержимое и настройки обнаружения).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Обнаружен сбой из-за смешанного содержимого';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Обнаружен сбой CORS/preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV обнаружил, что HTTPS-страница обращается к серверу по HTTP. Браузеры блокируют такой запрос ещё до того, как он дойдёт до сервера.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV обнаружил сбой запроса на уровне браузера. Обычно он вызван отсутствием заголовков CORS или preflight на медиасервере.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Целевой URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Подробности: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Текущий контекст выполнения';

  @override
  String get webDiagnosticsOrigin => 'Origin';

  @override
  String get webDiagnosticsScheme => 'Схема';

  @override
  String get webDiagnosticsPluginMode => 'Режим плагина';

  @override
  String get webDiagnosticsWebRtcScan => 'Сканирование WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'Принудительный URL сервера';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL сервера по умолчанию';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL прокси обнаружения';

  @override
  String get notConfigured => 'не настроено';

  @override
  String get webDiagnosticsMixedContent => 'Смешанное содержимое';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Эта страница загружена по HTTPS, но один или несколько заданных URL используют HTTP. Браузеры блокируют обращения HTTPS-страниц к HTTP-API.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Решение: используйте HTTPS для медиасервера или прокси либо открывайте Moon TV по HTTP только в доверенных локальных сетях.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'В текущих настройках явных признаков смешанного содержимого не обнаружено.';

  @override
  String get webDiagnosticsCorsChecklist => 'Чек-лист CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Разрешите источник браузера в Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Добавьте Authorization, X-Emby-Authorization и X-Emby-Token в Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Откройте Content-Range и Accept-Ranges для потоковой передачи и перемотки.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Отвечайте 204 на preflight-запросы OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Пример фрагмента заголовков (в стиле nginx)';

  @override
  String get note => 'Примечание';

  @override
  String get webDiagnosticsNonWebNote =>
      'Этот раздел диагностики предназначен для веб-сборок. Если вы видите его на другой платформе, проверки могут быть неприменимы.';

  @override
  String get backToServerSelect => 'Назад к выбору сервера';

  @override
  String get signOutAllUsers => 'Выйти из всех аккаунтов';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Доступ к микрофону запрещён навсегда. Включите его в системных настройках.';

  @override
  String get voiceSearchPermissionRequired =>
      'Для голосового поиска нужен доступ к микрофону.';

  @override
  String get voiceSearchNoMatch => 'Не удалось разобрать. Попробуйте ещё раз.';

  @override
  String get voiceSearchNoSpeechDetected => 'Речь не обнаружена.';

  @override
  String get voiceSearchMicrophoneError => 'Ошибка микрофона.';

  @override
  String get voiceSearchNeedsInternet =>
      'Для голосового поиска нужен интернет.';

  @override
  String get voiceSearchServiceBusy =>
      'Голосовая служба занята. Попробуйте ещё раз.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Доступ к микрофону запрещён навсегда.';

  @override
  String get microphonePermissionDenied => 'Доступ к микрофону запрещён.';

  @override
  String get speechRecognitionUnavailable =>
      'Распознавание речи недоступно на этом устройстве.';

  @override
  String get openIosRoutePicker => 'Открыть выбор устройства вывода iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Выбор устройства AirPlay недоступен на этом устройстве.';

  @override
  String get videos => 'Видео';

  @override
  String get trailers => 'Трейлеры';

  @override
  String get programs => 'Передачи';

  @override
  String get songs => 'Песни';

  @override
  String get photoAlbums => 'Фотоальбомы';

  @override
  String get photos => 'Фото';

  @override
  String get people => 'Люди';

  @override
  String get recentlyReleasedEpisodes => 'Недавно вышедшие эпизоды';

  @override
  String get watchAgain => 'Посмотреть снова';

  @override
  String get guestAppearances => 'Гостевые появления';

  @override
  String get appearancesSeerr => 'Появления';

  @override
  String get crewContributionsSeerr => 'Работа в съёмочной группе';

  @override
  String get watchWithGroup => 'Смотреть с группой';

  @override
  String get errors => 'Ошибки';

  @override
  String get warnings => 'Предупреждения';

  @override
  String get disk => 'Диск';

  @override
  String get openInBrowser => 'Открыть в браузере';

  @override
  String get embeddedBrowserNotAvailable =>
      'Встроенный браузер недоступен на этой платформе.';

  @override
  String get adminRestartServerConfirmation => 'Перезапустить сервер?';

  @override
  String get adminShutdownServerConfirmation =>
      'Выключить сервер? Запускать его придётся вручную.';

  @override
  String get internal => 'Внутренний';

  @override
  String get idle => 'Ожидание';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Пользователи не найдены';

  @override
  String get adminNoUsersMatchSearch => 'Нет пользователей по вашему запросу';

  @override
  String get adminNoDevicesFound => 'Устройства не найдены';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Нет устройств, подходящих под текущие фильтры';

  @override
  String get passwordSet => 'Пароль задан';

  @override
  String get noPasswordConfigured => 'Пароль не задан';

  @override
  String get remoteAccess => 'Удалённый доступ';

  @override
  String get localOnly => 'Только локально';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Не удалось загрузить аналитику медиа';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Сводная аналитика по всем медиабиблиотекам.';

  @override
  String get analyticsTopArtists => 'Топ исполнителей';

  @override
  String get analyticsTopAuthors => 'Топ авторов';

  @override
  String get analyticsTopContributors => 'Топ участников';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count библиотеки',
      many: '$count библиотек',
      few: '$count библиотеки',
      one: '$count библиотека',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Для этого выбора пока нет данных по проиндексированным медиа.';

  @override
  String get analyticsLibraryDetails => 'Сведения о библиотеке';

  @override
  String get analyticsLibraryBreakdown => 'Разбивка по библиотекам';

  @override
  String get analyticsNoLibrariesAvailable => 'Библиотеки недоступны.';

  @override
  String get adminServerAdministrationTitle => 'Администрирование сервера';

  @override
  String get adminServerPathData => 'Данные';

  @override
  String get adminServerPathImageCache => 'Кэш изображений';

  @override
  String get adminServerPathCache => 'Кэш';

  @override
  String get adminServerPathLogs => 'Журналы';

  @override
  String get adminServerPathMetadata => 'Метаданные';

  @override
  String get adminServerPathTranscode => 'Транскодирование';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned => 'Этот сервер не вернул пути.';

  @override
  String adminPercentUsed(int percent) {
    return 'Использовано $percent%';
  }

  @override
  String get userActivity => 'Активность пользователей';

  @override
  String get systemEvents => 'Системные события';

  @override
  String get needsAttention => 'Требует внимания';

  @override
  String get adminDrawerSectionServer => 'Сервер';

  @override
  String get adminDrawerSectionPlayback => 'Воспроизведение';

  @override
  String get adminDrawerSectionDevices => 'Устройства';

  @override
  String get adminDrawerSectionAdvanced => 'Дополнительно';

  @override
  String get adminDrawerSectionPlugins => 'Плагины';

  @override
  String get adminDrawerSectionLiveTv => 'Прямой эфир';

  @override
  String get homeVideos => 'Домашнее видео';

  @override
  String get mixedContent => 'Смешанный контент';

  @override
  String get homeVideosAndPhotos => 'Домашнее видео и фото';

  @override
  String get mixedMoviesAndShows => 'Фильмы и сериалы вместе';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Записи не найдены';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'В архиве .$extension не найдено страниц с изображениями.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Ошибка встроенного отображения ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Ошибка отображения EPUB ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Отсутствует локальный файл для читалки: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status при открытии данных книги из $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Нет доступной конечной точки для чтения книги';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Формат архива комикса не поддерживается: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Плагин распаковки CBR недоступен на этой платформе.';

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
  String get failedToExtractCbrArchive => 'Не удалось распаковать архив .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Распаковка CB7 недоступна на этой платформе.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Плагин распаковки CB7 недоступен на этой платформе.';

  @override
  String get closeGenrePanel => 'Закрыть панель жанров';

  @override
  String get loadingShuffle => 'Подготовка перемешивания...';

  @override
  String get libraryShuffleLabel => 'ПЕРЕМЕШАТЬ БИБЛИОТЕКУ';

  @override
  String get randomShuffleLabel => 'СЛУЧАЙНОЕ ПЕРЕМЕШИВАНИЕ';

  @override
  String get genresShuffleLabel => 'ПЕРЕМЕШАТЬ ПО ЖАНРАМ';

  @override
  String get autoHdrSwitching => 'Автопереключение HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Автоматически включать HDR при воспроизведении HDR-видео и восстанавливать режим экрана при выходе.';

  @override
  String get whenFullscreen => 'В полноэкранном режиме';

  @override
  String get changeArtwork => 'Изменить обложку';

  @override
  String get missing => 'Отсутствует';

  @override
  String get transcodingLimits => 'Ограничения транскодирования';

  @override
  String get clearAllArtworkButton => 'Очистить все обложки?';

  @override
  String get clearAllArtworkWarning => 'Очистить все скачанные обложки?';

  @override
  String get confirmClear => 'Подтвердите очистку';

  @override
  String confirmClearMessage(String itemType) {
    return 'Очистить: $itemType?';
  }

  @override
  String get uploadButton => 'Загрузить?';

  @override
  String get resolutionLabel => 'Разрешение: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Показывать обложки только на языке интерфейса';

  @override
  String get confirmClearAll => 'Подтвердите полную очистку';

  @override
  String get imageUploadSuccess => 'Изображение загружено!';

  @override
  String imageUploadFailed(String error) {
    return 'Не удалось загрузить изображение: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Не удалось установить изображение: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Не удалось удалить изображение: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Не удалось очистить все обложки: $error';
  }

  @override
  String get yes => 'Да';

  @override
  String get posterCategory => 'Постер';

  @override
  String get backdropsCategory => 'Фоны';

  @override
  String get bannerCategory => 'Баннер';

  @override
  String get logoCategory => 'Логотип';

  @override
  String get thumbnailCategory => 'Миниатюра';

  @override
  String get artCategory => 'Арт';

  @override
  String get discArtCategory => 'Арт диска';

  @override
  String get screenshotCategory => 'Скриншот';

  @override
  String get boxCoverCategory => 'Обложка коробки';

  @override
  String get boxRearCoverCategory => 'Задняя обложка коробки';

  @override
  String get menuArtCategory => 'Арт меню';

  @override
  String get confirmItemPoster => 'постер';

  @override
  String get confirmItemBackdrop => 'фон';

  @override
  String get confirmItemBanner => 'баннер';

  @override
  String get confirmItemLogo => 'логотип';

  @override
  String get confirmItemThumbnail => 'миниатюра';

  @override
  String get confirmItemArt => 'арт';

  @override
  String get confirmItemDiscArt => 'арт диска';

  @override
  String get confirmItemScreenshot => 'скриншот';

  @override
  String get confirmItemBoxCover => 'обложка коробки';

  @override
  String get confirmItemBoxRearCover => 'задняя обложка коробки';

  @override
  String get confirmItemMenuArt => 'арт меню';

  @override
  String get resolutionAll => 'Все';

  @override
  String get resolutionHigh => 'Высокое (1080p+)';

  @override
  String get resolutionMedium => 'Среднее (720p)';

  @override
  String get resolutionLow => 'Низкое (<720p)';

  @override
  String get sources => 'Источники';

  @override
  String get audiobookChapters => 'Главы';

  @override
  String get audiobookBookmarks => 'Закладки';

  @override
  String get audiobookNotes => 'Заметки';

  @override
  String get audiobookQueue => 'Очередь';

  @override
  String get audiobookTimeline => 'Хронология';

  @override
  String get audiobookTimelineEmpty => 'Хронология пуста';

  @override
  String get audiobookFocusedTimeline => 'Текущий фрагмент';

  @override
  String get audiobookExportBookmarks => 'Экспорт закладок';

  @override
  String get audiobookExportNotes => 'Экспорт заметок';

  @override
  String get audiobookExportAll => 'Экспорт всего';

  @override
  String audiobookExportSuccess(String path) {
    return 'Экспортировано в $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Ошибка экспорта: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Текст';

  @override
  String get audiobookAddBookmark => 'Добавить закладку';

  @override
  String get audiobookAddNote => 'Добавить заметку';

  @override
  String get audiobookEditNote => 'Изменить заметку';

  @override
  String get audiobookNoteHint => 'Напишите заметку к этому моменту';

  @override
  String get audiobookSleepTimer => 'Таймер сна';

  @override
  String get audiobookSleepOff => 'Выкл.';

  @override
  String get audiobookSleepEndOfChapter => 'Конец главы';

  @override
  String get audiobookSleepCustom => 'Свой';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Осталось $remaining';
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
  String get audiobookPlaybackSpeed => 'Скорость воспроизведения';

  @override
  String get audiobookRemainingTime => 'Осталось';

  @override
  String get audiobookElapsedTime => 'Прошло';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Назад $seconds с';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Вперёд $seconds с';
  }

  @override
  String get audiobookPreviousChapter => 'Предыдущая глава';

  @override
  String get audiobookNextChapter => 'Следующая глава';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Глава $current из $total';
  }

  @override
  String get audiobookNoChapters => 'Глав нет';

  @override
  String get audiobookNoBookmarks => 'Закладок пока нет';

  @override
  String get audiobookNoNotes => 'Заметок пока нет';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Закладка добавлена на $position';
  }

  @override
  String get audiobookSpeedReset => 'Сбросить до 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Сохранить';

  @override
  String get audiobookCancel => 'Отмена';

  @override
  String get audiobookDelete => 'Удалить';

  @override
  String get subtitlePreferences => 'Настройки субтитров';

  @override
  String get subtitlePreferencesDescription =>
      'Измените режимы субтитров, языки по умолчанию, оформление и параметры отрисовки.';

  @override
  String get subtitleRendering => 'Отрисовка субтитров';

  @override
  String get displayOptions => 'Параметры отображения';

  @override
  String get releaseDateAscending => 'Дата выхода (по возрастанию)';

  @override
  String get releaseDateDescending => 'Дата выхода (по убыванию)';

  @override
  String get groupContributions => 'Группировка работ';

  @override
  String get groupMultipleRoles => 'Объединять несколько ролей';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Предупреждение о доступе на запись';

  @override
  String get libraryWriteAccessHowToFix => 'Как это исправить:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Предоставьте пользователю службы Jellyfin (например, jellyfin или PUID/PGID в Docker) права на запись в папки вашей медиабиблиотеки на сервере.\n\n2. Либо откройте панель Jellyfin -> «Библиотеки», измените эту библиотеку и отключите параметр «Сохранять обложки в папки с медиа», чтобы обложки хранились во внутренней базе данных Jellyfin.';

  @override
  String get dismiss => 'Закрыть';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Библиотека «$libraryName» настроена на сохранение обложек прямо в папки с медиа (включён параметр «Сохранять обложки в папки с медиа»). Однако при проверке Jellyfin не смог записать файлы в этот каталог:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Похоже, Jellyfin не смог обновить обложку. Ваша библиотека настроена на сохранение обложек прямо в папки с медиа (включён параметр «Сохранять обложки в папки с медиа»). Обычно эта ошибка возникает, когда у процесса сервера Jellyfin нет прав на запись в ваши медиакаталоги.';

  @override
  String get externalLists => 'Внешние списки';

  @override
  String get replay => 'Смотреть заново';

  @override
  String get fileInformation => 'Сведения о файле';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Размер: $size  •  Формат: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Показать все аудиодорожки ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Показать все дорожки субтитров ($count)';
  }

  @override
  String get checkingDirectPlay => 'Проверка прямого воспроизведения...';

  @override
  String get directPlayCapabilityLabel => 'Прямое воспроизведение: ';

  @override
  String get forced => 'Форсированные';

  @override
  String get transcodeContainerNotSupported =>
      'Контейнер не поддерживается плеером.';

  @override
  String get transcodeVideoCodecNotSupported => 'Видеокодек не поддерживается.';

  @override
  String get transcodeAudioCodecNotSupported => 'Аудиокодек не поддерживается.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Формат субтитров не поддерживается (требуется вшивание).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Профиль звука не поддерживается.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Профиль видео не поддерживается.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Уровень видео не поддерживается.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Разрешение видео не поддерживается этим устройством.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Битовая глубина видео не поддерживается.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Частота кадров видео не поддерживается.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Битрейт файла превышает лимит потоковой передачи плеера.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Битрейт видео превышает лимит потоковой передачи.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Битрейт звука превышает лимит потоковой передачи.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Число аудиоканалов не поддерживается.';

  @override
  String get sortAlphabetical => 'По алфавиту';

  @override
  String get sortReleaseAscending => 'Порядок выхода (по возрастанию)';

  @override
  String get sortReleaseDescending => 'Порядок выхода (по убыванию)';

  @override
  String get sortCustomDragDrop => 'Свой (перетаскиванием)';

  @override
  String get playlistSortOptions => 'Сортировка плейлиста';

  @override
  String get resetSort => 'Сбросить сортировку';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Пересмотреть С$season:Э$episode';
  }

  @override
  String get rewatchPlaylist => 'Пересмотреть плейлист';

  @override
  String get noSubtitlesFound => 'Субтитры не найдены.';

  @override
  String get adminControls => 'Средства администратора';

  @override
  String get impellerRendering => 'Движок отрисовки (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller — современный GPU-рендерер Flutter: анимации плавнее, подтормаживаний меньше. На некоторых ТВ-приставках и старых GPU он может вызывать артефакты или чёрное видео — тогда выберите «Выкл». «Автоматически» подбирает лучший вариант для вашего устройства. Перезапустите Moon TV, чтобы применить.';

  @override
  String get impellerAuto => 'Автоматически';

  @override
  String get impellerOn => 'Вкл.';

  @override
  String get impellerOff => 'Выкл.';

  @override
  String get impellerRestartTitle => 'Требуется перезапуск';

  @override
  String get impellerRestartMessage =>
      'Чтобы сменить движок отрисовки, Moon TV нужно перезапустить. Закройте приложение и откройте его снова.';

  @override
  String get impellerCloseNow => 'Закрыть приложение';

  @override
  String get adminRefreshLibrary => 'Обновить библиотеку';

  @override
  String get adminRefreshAllLibraries => 'Обновить все библиотеки';

  @override
  String get adminRepoSortDateOldest => 'Дата добавления (сначала старые)';

  @override
  String get adminRepoSortDateNewest => 'Дата добавления (сначала новые)';

  @override
  String get adminRepoSortNameAsc => 'По алфавиту (А–Я)';

  @override
  String get adminRepoSortNameDesc => 'По алфавиту (Я–А)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Загрузка аналитики сервера... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Как в источнике';

  @override
  String get imdbTop250Movies => 'IMDb: топ-250 фильмов';

  @override
  String get imdbTop250TvShows => 'IMDb: топ-250 сериалов';

  @override
  String get imdbMostPopularMovies => 'IMDb: самые популярные фильмы';

  @override
  String get imdbMostPopularTvShows => 'IMDb: самые популярные сериалы';

  @override
  String get imdbLowestRatedMovies => 'IMDb: фильмы с худшим рейтингом';

  @override
  String get imdbTopEnglishMovies => 'IMDb: лучшие англоязычные фильмы';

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
