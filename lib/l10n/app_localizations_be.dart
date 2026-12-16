// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Belarusian (`be`).
class AppLocalizationsBe extends AppLocalizations {
  AppLocalizationsBe([String locale = 'be']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'НАЛАДЫ ЎЛІКОВАГА ЗАПІСУ';

  @override
  String get interfaceLanguage => 'Мова інтэрфейсу';

  @override
  String get systemLanguageDefault => 'Як у сістэме';

  @override
  String get signIn => 'Увайдзіце';

  @override
  String get empty => 'Пуста';

  @override
  String connectingToServer(String serverName) {
    return 'Падключэнне да $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Пароль';

  @override
  String get username => 'Імя карыстальніка';

  @override
  String get email => 'Электронная пошта';

  @override
  String get quickConnectInstruction =>
      'Увядзіце гэты код на вэб-панэлі вашага сервера:';

  @override
  String get waitingForAuthorization => 'Чаканне аўтарызацыі...';

  @override
  String get back => 'Назад';

  @override
  String get serverUnavailable => 'Сервер недаступны';

  @override
  String get loginFailed => 'Не атрымалася ўвайсці';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect недаступны: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect недаступны ($status): $detail';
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
  String get whosWatching => 'Хто глядзіць?';

  @override
  String get addUser => 'Дадаць карыстальніка';

  @override
  String get selectServer => 'Выберыце Сервер';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV версія $version';
  }

  @override
  String get savedServers => 'Захаваныя серверы';

  @override
  String get discoveredServers => 'Выяўленыя серверы';

  @override
  String get noneFound => 'Нічога не знойдзена';

  @override
  String get unableToConnectToServer => 'Немагчыма падключыцца да сервера';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Дадаць сервер';

  @override
  String get embyConnect => 'Emby Падключыцца';

  @override
  String get removeServer => 'Выдаліць сервер';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Выдаліць \"$serverName\" з вашых сервераў?';
  }

  @override
  String get cancel => 'Адмяніць';

  @override
  String get remove => 'Прыбраць';

  @override
  String get connectToServer => 'Падлучыцца да сервера';

  @override
  String get serverAddress => 'Адрас сервера';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Падключыць';

  @override
  String get secureStorageUnavailable => 'Бяспечнае сховішча недаступна';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV не можа атрымаць доступ да вашага сістэмнага бірулькі. Уваход можна працягваць, але бяспечнае сховішча токенаў можа быць недаступным, пакуль бірулька не будзе разблакіравана.';

  @override
  String get ok => 'добра';

  @override
  String get settingsAppearanceTheme => 'Тэма прыкладання';

  @override
  String get detailScreenStyle => 'Стыль экрана звестак';

  @override
  String get detailScreenStyleSubtitle =>
      '«Класічны» — арыгінальная цэнтраваная кампаноўка Moon TV. «Сучасны» — адаптыўная кінематаграфічная кампаноўка.';

  @override
  String get detailScreenStyleMoonfin => 'Класічны';

  @override
  String get detailScreenStyleModern => 'Сучасны';

  @override
  String get expandedTabs => 'Разгорнутыя ўкладкі';

  @override
  String get expandedTabsSubtitle =>
      'Аўтаматычна паказваць змесціва ўкладак пры пераглядзе. Выключыце, каб адкрываць і закрываць кожную ўкладку ўручную.';

  @override
  String get showTechnicalDetails => 'Паказваць тэхнічныя звесткі?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Паказваць кодэк, раздзяляльнасць і звесткі пра паток у кароткім апісанні банера';

  @override
  String get recommendationSystem => 'Сістэма рэкамендацый';

  @override
  String get recommendationSystemSubtitle =>
      'Выкарыстоўвайце алгарытм лакальнай бібліятэкі «Moon TV рэкамендуе» або сеціўныя метрыкі падабенства TMDb. Заўвага: для сеціўных рэкамендацый трэба наладзіць «Адкрыйце для сябе».';

  @override
  String get recommendationSystemMoonfin => 'Moon TV рэкамендуе';

  @override
  String get recommendationSystemTmdb => 'Падабенства TMDb';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Ужываць абмежаванне па ўзроставым рэйтынгу?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Абмяжоўваць прапановы «Moon TV рэкамендуе» паводле ўзроставага рэйтынгу выбранага медыя';

  @override
  String get interfaceStyle => 'Стыль інтэрфейсу';

  @override
  String get interfaceStyleSubtitle =>
      '«Аўтаматычна» адпавядае вашай прыладзе. Выберыце Apple або Material, каб задаць выгляд прымусова.';

  @override
  String get interfaceStyleAutomatic => 'Аўтаматычна';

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
  String get glassQuality => 'Якасць шкла';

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
      '«Аўта» выбірае найлепшы эфект шкла для гэтай прылады. «Поўная» уключае сапраўднае размыццё, «Зніжаная» выкарыстоўвае лёгкае шкло, якое эканоміць рэсурсы GPU.';

  @override
  String get glassQualityAuto => 'Аўта';

  @override
  String get glassQualityFull => 'Поўная';

  @override
  String get glassQualityReduced => 'Зніжаная';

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
      'Пераключайцеся паміж Moonfin і Neon Pulse без перазапуску праграмы';

  @override
  String get customThemeTitle => 'Уласная тэма';

  @override
  String get customThemeSubtitle =>
      'Уласныя тэмы змяняюць візуальныя элементы ва ўсім Moon TV. Выберыце адзін з варыянтаў пад свой густ.';

  @override
  String get keyboardPreferSystemIme => 'Аддаць перавагу сістэмнай клавіятуры';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Для ўводу тэксту па змаўчанні выкарыстоўвайце метад уводу сваёй прылады';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Класічны';

  @override
  String get themeMoonfinSubtitle => 'Арыгінальны чысты стандартны выгляд.';

  @override
  String get themeNeonPulse => 'Неонавы імпульс';

  @override
  String get themeNeonPulseSubtitle =>
      'Стыль Synthwave з пурпурным ззяннем, блакітным тэкстам і больш моцным храмаваным кантрастам';

  @override
  String get themeGlass => 'Шкло';

  @override
  String get themeGlassSubtitle =>
      'Аздабленне ў стылі вадкага шкла з плыўным градыентным фонам, матавымі паверхнямі і сінім акцэнтам Apple';

  @override
  String get theme8BitHero => '8-бітны герой';

  @override
  String get theme8BitHeroSubtitle =>
      'Рэтра-аздабленне ў стылі піксель-арт з грубай палітрай, блочнымі рамкамі, рэзкімі ценямі і піксельным шрыфтом';

  @override
  String get embyConnectSignInSubtitle =>
      'Увайдзіце ў свой уліковы запіс Emby Connect';

  @override
  String get emailOrUsername => 'Электронная пошта або імя карыстальніка';

  @override
  String get selectAServer => 'Выберыце сервер';

  @override
  String get tryAgain => 'Паспрабуйце яшчэ раз';

  @override
  String get noLinkedServers =>
      'Няма сервераў, звязаных з гэтым уліковым запісам Emby Connect';

  @override
  String get invalidEmbyConnectCredentials =>
      'Няправільныя ўліковыя даныя Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Няправільнае імя карыстальніка або пароль Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Сервер не падтрымлівае абмен Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Памылка сеткі пры звароце да Emby Connect або выбранага сервера';

  @override
  String get loadingLinkedServers => 'Загрузка звязаных сервераў...';

  @override
  String get connectingToServerEllipsis => 'Падключэнне да сервера...';

  @override
  String get noReachableAddress => 'Не пазначаны даступны адрас';

  @override
  String get invalidServerExchangeResponse =>
      'Няправільны адказ ад канчатковай кропкі абмену серверам';

  @override
  String unableToConnectTo(String target) {
    return 'Немагчыма падключыцца да $target';
  }

  @override
  String get exitApp => 'Выйсці з Moon TV?';

  @override
  String get exitAppConfirmation => 'Вы ўпэўнены, што хочаце выйсці?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Выхад';

  @override
  String get gameMenu => 'Меню';

  @override
  String get gamePaused => 'Паўза';

  @override
  String get gameSaveState => 'Захаваць стан';

  @override
  String get games => 'Гульні';

  @override
  String get gameLoadState => 'Загрузіць стан';

  @override
  String get gameFastForward => 'Паскарэнне';

  @override
  String get gameEmulatorSettings => 'Налады эмулятара';

  @override
  String get gameNoCoreOptions => 'Гэтае ядро не мае наладжвальных параметраў.';

  @override
  String get gameHoldToOpenMenu => 'Утрымлівайце, каб адкрыць меню';

  @override
  String get gamePlaybackUnsupported =>
      'Гульні пакуль не падтрымліваюцца на гэтай прыладзе.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Не ўдалося загрузіць хатнія радкі';

  @override
  String get noHomeRowsHint =>
      'Паспрабуйце абнавіць або паменшыць актыўныя хатнія раздзелы.';

  @override
  String get retryHomeRows => 'Паўтарыце хатнія радкі';

  @override
  String get guide => 'Кіраўніцтва';

  @override
  String get recordings => 'Запісы';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Расклад';

  @override
  String get noItemsFound => 'Элементы не знойдзены';

  @override
  String get home => 'Галоўная';

  @override
  String get browseAll => 'Праглядзець усе';

  @override
  String get genres => 'Жанры';

  @override
  String get collectionPlaceholder => 'Элементы калекцыі з\'явяцца тут';

  @override
  String get browseByLetter => 'Прагляд па літарах';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Тут з\'явіцца прагляд у алфавітным парадку';

  @override
  String get suggestions => 'Прапановы';

  @override
  String get suggestionsPlaceholder => 'Тут з\'явяцца прапанаваныя элементы';

  @override
  String get failedToLoadLibraries => 'Не ўдалося загрузіць бібліятэкі';

  @override
  String get noLibrariesFound => 'Бібліятэкі не знойдзены';

  @override
  String get library => 'Бібліятэка';

  @override
  String get displaySettings => 'Налады дысплея';

  @override
  String get allGenres => 'Усе жанры';

  @override
  String get noGenresFound => 'Жанры не знойдзены';

  @override
  String failedToLoadFolderError(String error) {
    return 'Не ўдалося загрузіць папку: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Гэтая папка пустая';

  @override
  String itemCountLabel(int count) {
    return '$count элементы';
  }

  @override
  String get failedToLoadFavorites => 'Не ўдалося загрузіць абранае';

  @override
  String get retry => 'Паўтарыць';

  @override
  String get noFavoritesYet => 'Пакуль няма абраных';

  @override
  String get favorites => 'Выбранае';

  @override
  String totalCountItems(int count) {
    return '$count Элементы';
  }

  @override
  String get continuing => 'Працягваецца';

  @override
  String get ended => 'Скончылася';

  @override
  String get sortAndFilter => 'Сартаваць і фільтраваць';

  @override
  String get sortBy => 'Сартаваць па';

  @override
  String get display => 'Дысплей';

  @override
  String get small => 'Маленькі';

  @override
  String get medium => 'Сярэдні';

  @override
  String get large => 'Вялікі';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Жанры';
  }

  @override
  String get views => 'Прагляды';

  @override
  String get albums => 'Альбомы';

  @override
  String get albumArtists => 'Выканаўцы альбома';

  @override
  String get artists => 'Выканаўцы';

  @override
  String get bookmarks => 'Закладкі';

  @override
  String get noSavedBookmarks =>
      'Пакуль няма захаваных закладак для гэтай назвы.';

  @override
  String get openBook => 'Адкрытая кніга';

  @override
  String get chapter => 'Кіраўнік';

  @override
  String get page => 'старонка';

  @override
  String get bookmark => 'Закладка';

  @override
  String get justNow => 'Толькі што';

  @override
  String minutesAgo(int count) {
    return '$countхв таму';
  }

  @override
  String hoursAgo(int count) {
    return '$countгадз таму';
  }

  @override
  String daysAgo(int count) {
    return '$countдзён таму';
  }

  @override
  String get discoverySubjects => 'Тэмы адкрыццяў';

  @override
  String get pickDiscoverySubjects =>
      'Выберыце, якія тэматычныя стужкі паказваць у Discover.';

  @override
  String get apply => 'Ужыць';

  @override
  String get openLink => 'Адкрыць спасылку';

  @override
  String get scanWithYourPhone => 'Сканаванне з дапамогай тэлефона';

  @override
  String get audiobookGenres => 'Жанры аўдыёкніжкі';

  @override
  String get pickAudiobookGenres =>
      'Выберыце, якія жанры паказаць у Discover аўдыякніг.';

  @override
  String get discoverAudiobooks => 'Адкрыйце для сябе аўдыякнігі';

  @override
  String get librivoxDescription =>
      'Папулярныя назвы грамадскага здабытку ад LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count назвы';
  }

  @override
  String get scrollLeft => 'Пракрутка ўлева';

  @override
  String get scrollRight => 'Пракрутка ўправа';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Не атрымалася загрузіць гэты жанр.';

  @override
  String get continueReading => 'Працягнуць чытанне';

  @override
  String get savedHighlights => 'Захаваныя моманты';

  @override
  String get continueListening => 'Працягвайце слухаць';

  @override
  String get listen => 'Слухай';

  @override
  String get resume => 'Працягнуць';

  @override
  String get failedToLoadLibrary => 'Не ўдалося загрузіць бібліятэку';

  @override
  String get popularNow => 'Папулярныя зараз';

  @override
  String get savedForLater => 'Захавана на потым';

  @override
  String get topListens => 'Лепшыя праслухоўванні';

  @override
  String get unreadDiscoveries => 'Непрачытаныя адкрыцці';

  @override
  String get pickUpAgain => 'Падбярыце зноў';

  @override
  String get bookHighlightsDescription =>
      'Вашы кнігі з адметнымі момантамі, абранымі або прагрэсам чытання.';

  @override
  String get handPickedFromLibrary => 'Падабранае ўручную з вашай бібліятэкі.';

  @override
  String get handPickedFromListeningQueue =>
      'Падабранае ўручную з вашай чаргі для праслухоўвання.';

  @override
  String get booksWithHighlights =>
      'Кнігі з адметнымі момантамі, абранымі або прагрэсам чытання.';

  @override
  String get jumpBackNarration => 'Вярніцеся да апавядання, не шукаючы месца.';

  @override
  String get unreadBooksReady =>
      'Непрачытаныя кнігі гатовыя да наступнай ціхай гадзіны.';

  @override
  String get quickAccessFavorites =>
      'Хуткі доступ да кніг, да якіх вы ўвесь час вяртаецеся.';

  @override
  String get searchAudiobooks => 'Пошук аўдыёкніг';

  @override
  String get searchYourLibrary => 'Пошук у вашай бібліятэцы';

  @override
  String get pickUpStory => 'Працягвайце гісторыю там, дзе вы спыніліся';

  @override
  String get savedPlacesChapters =>
      'Вашы захаваныя месцы і незавершаныя раздзелы';

  @override
  String authorsCount(int count) {
    return '$count аўтары';
  }

  @override
  String genresCount(int count) {
    return '$count жанры';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% выканана';
  }

  @override
  String get readyWhenYouAre => 'Гатовы, калі будзеце';

  @override
  String get details => 'Дэталі';

  @override
  String get listeningRoom => 'Пакой для праслухоўвання';

  @override
  String get bookmarksAndProgress => 'Закладкі і прагрэс';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count загалоўкі арганізаваны для прагляду спачатку для чытання.';
  }

  @override
  String get titles => 'Назвы';

  @override
  String get allTitles => 'Усе назвы';

  @override
  String get authors => 'Аўтары';

  @override
  String get browseByAuthor => 'Прагляд па аўтару';

  @override
  String get browseByGenre => 'Прагляд па жанры';

  @override
  String get discover => 'Адкрыйце для сябе';

  @override
  String get trendingTitlesOpenLibrary =>
      'Папулярныя назвы па тэмах ад Open Library.';

  @override
  String get noBookmarkedItems => 'Пакуль няма закладак';

  @override
  String get nothingMatchesSection =>
      'Пакуль нічога не адпавядае гэтаму раздзелу. Паспрабуйце іншую ўкладку або вярніцеся пасля завяршэння сінхранізацыі бібліятэкі.';

  @override
  String noLabelFound(String label) {
    return '$label не знойдзены';
  }

  @override
  String get folder => 'Папка';

  @override
  String get filters => 'Фільтры';

  @override
  String get readingStatus => 'Статус чытання';

  @override
  String get playedStatus => 'Згуляны статус';

  @override
  String get readStatus => 'Прачытайце';

  @override
  String get watched => 'Прагледжана';

  @override
  String get unwatched => 'Непрагледжана';

  @override
  String get seriesStatus => 'Статус серыі';

  @override
  String get allLibraries => 'Усе бібліятэкі';

  @override
  String get books => 'Кнігі';

  @override
  String get latestBooks => 'Апошнія кнігі';

  @override
  String get latestAudiobooks => 'Апошнія аўдыякнігі';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кнігі',
      many: '$count кніг',
      few: '$count кнігі',
      one: '$count кніга',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Кніга';

  @override
  String get bookFormatAudiobook => 'Аўдыякніга';

  @override
  String bookPercentRead(int percent) {
    return 'Прачытана $percent%';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Засталося $time';
  }

  @override
  String get bookHeroRead => 'Чытаць';

  @override
  String get bookHeroListen => 'Слухаць';

  @override
  String get author => 'Аўтар';

  @override
  String get unknownAuthor => 'Невядомы аўтар';

  @override
  String get uncategorized => 'Без катэгорыі';

  @override
  String get overview => 'Агляд';

  @override
  String get noLibrivoxDescription =>
      'LibriVox яшчэ не даў апісання гэтай назвы.';

  @override
  String get readers => 'Чытачы';

  @override
  String get openLinks => 'Адкрыйце спасылкі';

  @override
  String get librivoxPage => 'LibriVox Старонка';

  @override
  String get internetArchive => 'Інтэрнэт-архіў';

  @override
  String get rssFeed => 'RSS-канал';

  @override
  String get downloadZip => 'Спампаваць Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count раздзелы';
  }

  @override
  String get noOpenLibraryOverview =>
      'Для гэтай назвы яшчэ няма даступнага агляду ад Open Library.';

  @override
  String get subjects => 'Суб\'екты';

  @override
  String get all => 'Усе';

  @override
  String booksCount(int count) {
    return '$count кнігі';
  }

  @override
  String get couldNotLoadSubject => 'Немагчыма загрузіць гэтую тэму зараз.';

  @override
  String get audiobookDetails => 'Падрабязнасці аўдыёкнігі';

  @override
  String authorsCountTitle(int count) {
    return '$count Аўтары';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аўдыякнігі',
      many: '$count аўдыякніг',
      few: '$count аўдыякнігі',
      one: '$count аўдыякніга',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Спіс трэкаў';

  @override
  String get itemListPlaceholder => 'Тут з\'явіцца спіс прадметаў';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Выдаліць';

  @override
  String get save => 'Захаваць';

  @override
  String get moreLikeThis => 'Яшчэ падобнае';

  @override
  String get castAndCrew => 'Акцёры і здымачная група';

  @override
  String get collection => 'Калекцыя';

  @override
  String get episodes => 'Эпізоды';

  @override
  String get seasons => 'Сезоны';

  @override
  String get chapters => 'раздзелы';

  @override
  String get features => 'Асаблівасці';

  @override
  String get movies => 'Фільмы';

  @override
  String get musicVideos => 'Музычныя кліпы';

  @override
  String get series => 'Серыялы';

  @override
  String get other => 'Іншае';

  @override
  String get discography => 'Дыскаграфія';

  @override
  String get similarArtists => 'Падобныя выканаўцы';

  @override
  String get tableOfContents => 'Змест';

  @override
  String get tracklist => 'Трэк-ліст';

  @override
  String discNumber(int number) {
    return 'Дыск $number';
  }

  @override
  String get biography => 'Біяграфія';

  @override
  String get authorDetails => 'Даныя аб аўтары';

  @override
  String get noOverviewAvailable =>
      'Для гэтай назвы яшчэ няма даступнага агляду.';

  @override
  String get noBiographyAvailable => 'Біяграфія гэтага аўтара адсутнічае.';

  @override
  String get noBooksFound => 'Кнігі гэтага аўтара не знойдзены.';

  @override
  String get unableToLoadAuthorDetails =>
      'Зараз немагчыма загрузіць звесткі пра аўтара.';

  @override
  String firstPublished(int year) {
    return 'Упершыню апублікавана $year';
  }

  @override
  String published(int year) {
    return 'Апублікавана $year';
  }

  @override
  String get publicationDateUnknown => 'Дата публікацыі невядомая';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Сезона',
      many: '$count Сезонаў',
      few: '$count Сезоны',
      one: '$count Сезон',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Заканчваецца ў $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Элементы';

  @override
  String get extras => 'Дадаткі';

  @override
  String get behindTheScenes => 'За кадрам';

  @override
  String get deletedScenes => 'Выдаленыя сцэны';

  @override
  String get featurettes => 'Кароткія сюжэты';

  @override
  String get interviews => 'Інтэрв\'ю';

  @override
  String get scenes => 'Сцэны';

  @override
  String get shorts => 'Кароткаметражкі';

  @override
  String timeRemaining(String time) {
    return 'Засталося $time';
  }

  @override
  String endsIn(String time) {
    return 'Скончыцца праз $time';
  }

  @override
  String get view => 'Выгляд';

  @override
  String get resumeReading => 'Аднавіць чытанне';

  @override
  String get read => 'Прачытайце';

  @override
  String resumeFrom(String position) {
    return 'Аднавіць ад $position';
  }

  @override
  String get startOver => 'Пачаць спачатку';

  @override
  String get restart => 'Перазапуск';

  @override
  String get readOffline => 'Чытаць у аўтаномным рэжыме';

  @override
  String get playOffline => 'Гуляць у аўтаномным рэжыме';

  @override
  String get audio => 'Аўдыё';

  @override
  String get subtitles => 'субтытры';

  @override
  String get version => 'Версія';

  @override
  String get cast => 'Трансляваць';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Трэйлер';

  @override
  String get finished => 'Скончана';

  @override
  String get unread => 'Непрачытанае';

  @override
  String get favorited => 'Выбраны';

  @override
  String get favorite => 'Любімая';

  @override
  String get playlist => 'Плэйліст';

  @override
  String get downloaded => 'Спампавана';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Спампаваць усе';

  @override
  String get download => 'Спампаваць';

  @override
  String get deleteDownloaded => 'Выдаліць спампаванае';

  @override
  String get goToSeries => 'Перайсці да серыі';

  @override
  String get editMetadata => 'Рэдагаваць метаданыя';

  @override
  String get less => 'менш';

  @override
  String get more => 'больш';

  @override
  String get deleteItem => 'Выдаліць элемент';

  @override
  String get deletePlaylist => 'Выдаліць спіс прайгравання';

  @override
  String get deletePlaylistMessage => 'Выдаліць гэты плэйліст з сервера?';

  @override
  String get deleteItemMessage => 'Выдаліць гэты элемент з сервера?';

  @override
  String get failedToDeletePlaylist => 'Не ўдалося выдаліць спіс прайгравання';

  @override
  String get failedToDeleteItem => 'Не ўдалося выдаліць элемент';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Перайменаваць спіс прайгравання';

  @override
  String get playlistName => 'Назва плэйліста';

  @override
  String get deleteDownloadedAlbum => 'Выдаліць спампаваны альбом';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Выдаліць спампаваныя трэкі для \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Спампаваныя трэкі выдалены';

  @override
  String get downloadedTracksDeleteFailed =>
      'Не ўдалося выдаліць некаторыя спампаваныя трэкі';

  @override
  String get noTracksLoaded => 'Няма загружаных трэкаў';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel не загружаны';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Спампоўка $title ($count элементаў)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Вы ўпэўнены, што хочаце выдаліць \"$name\" з сервера? Гэта дзеянне нельга адмяніць.';
  }

  @override
  String get itemDeleted => 'Элемент выдалены';

  @override
  String get noPlayableTrailerFound => 'Трэйлер для прайгравання не знойдзены.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Фармат кнігі не падтрымліваецца: .$extension';
  }

  @override
  String get audioTrack => 'Гукавая дарожка';

  @override
  String get subtitleTrack => 'Трэк субтытраў';

  @override
  String get none => 'Няма';

  @override
  String get downloadSubtitlesLabel => 'Спампаваць субтытры...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Шукайце з дапамогай плагіна OpenSubtitles';

  @override
  String get downloadSubtitles => 'Спампаваць субтытры';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Выбраны несапраўдны субтытр.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Субтытры спампаваны і выбраны: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Субтытры спампаваны. З\'яўленне можа заняць некаторы час, пакуль Jellyfin абнаўляе элемент.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Аддаленыя субтытры для $language не знойдзены.';
  }

  @override
  String get selectVersion => 'Выберыце Версія';

  @override
  String versionNumber(int number) {
    return 'Версія $number';
  }

  @override
  String get downloadAllQuality => 'Спампаваць усё — якасць';

  @override
  String get downloadQuality => 'Спампаваць якасць';

  @override
  String get originalFileNoReencoding => 'Арыгінальны файл, без перакадзіроўкі';

  @override
  String get originalFilesNoReencoding =>
      'Арыгінальныя файлы, без перакадзіроўкі';

  @override
  String get noEpisodesLoaded => 'Няма загружаных серый';

  @override
  String downloadingItem(String name, String quality) {
    return 'Спампоўка $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Выдаліць спампаваныя файлы';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Выдаліць лакальныя файлы для $typeLabel?\n\nГэта вызваліць месца для захоўвання. Вы можаце паўторна спампаваць пазней.';
  }

  @override
  String get downloadedFilesDeleted => 'Спампаваныя файлы выдалены';

  @override
  String get failedToDeleteFiles => 'Не ўдалося выдаліць файлы';

  @override
  String get deleteFiles => 'Выдаліць файлы';

  @override
  String get director => 'ДЫРЭКТАР';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'РЭЖЫСЁРЫ';

  @override
  String get writer => 'СЦЭНАРЫСТ';

  @override
  String get writers => 'СЦЭНАРЫСТЫ';

  @override
  String get studio => 'СТУДЫЯ';

  @override
  String studioMoreCount(int count) {
    return '+$count больш';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Эпізоды';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Эпізод $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Раздзел $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трэка',
      many: '$count трэкаў',
      few: '$count трэкі',
      one: '$count трэк',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раздзела',
      many: '$count раздзелаў',
      few: '$count раздзелы',
      one: '$count раздзел',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Нарадзіўся $date';
  }

  @override
  String died(String date) {
    return 'Памёр $date';
  }

  @override
  String age(int age) {
    return 'Узрост $age';
  }

  @override
  String get showLess => 'Паказаць менш';

  @override
  String get readMore => 'Больш падрабязна';

  @override
  String get shuffle => 'Перамяшаць';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Перамяшаць усю музыку';

  @override
  String get carSignInPrompt => 'Увайдзіце ў Moon TV на тэлефоне';

  @override
  String get carServerUnreachable => 'Не ўдаецца звязацца з серверам';

  @override
  String downloadsCount(int count) {
    return 'Спампоўкі $count';
  }

  @override
  String get perfectMatch => 'Ідэальны матч';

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
  String get mono => 'Мона';

  @override
  String get stereo => 'Стэрэа';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Аддаленыя субцітры $action патрабуюць дазволу на кіраванне субтытрамі Jellyfin для гэтага карыстальніка.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Не ўдалося выканаць дзеянне «$action» для субтытраў: гэта відэа не знойдзена.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Збой выдаленага субтытра $action: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Не ўдалося выканаць дзеянне «$action» для субтытраў. Паспрабуйце яшчэ раз крыху пазней.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Не атрымалася $action аддаленых субтытраў.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'усе спампаваныя серыі для \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'усе спампаваныя серыі ў гэтым сезоне';

  @override
  String get stillWatching => 'Усё яшчэ глядзіце?';

  @override
  String get unableToLoadTrailerStream => 'Немагчыма загрузіць паток трэйлера.';

  @override
  String get trailerTimedOut => 'Час загрузкі трэйлера скончыўся.';

  @override
  String get playbackFailedForTrailer =>
      'Не атрымалася прайграць гэты трэйлер.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Трансляцыя недаступная падчас пазасеткавага прайгравання.';

  @override
  String castActionFailed(String label, String error) {
    return '$label дзеянне не атрымалася: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Не ўдалося ўсталяваць гучнасць трансляцыі: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Элементы кіравання';
  }

  @override
  String get deviceVolume => 'Гучнасць прылады';

  @override
  String get unavailable => 'Недаступны';

  @override
  String get syncPosition => 'Сінхранізацыя пазіцыі';

  @override
  String stopCast(String label) {
    return 'Спыніць $label';
  }

  @override
  String get queueIsEmpty => 'Чарга пустая';

  @override
  String trackNumber(int number) {
    return 'Трэк $number';
  }

  @override
  String get remotePlayback => 'Аддаленае прайграванне';

  @override
  String get castingToGoogleCast => 'Трансляцыя на Google Cast';

  @override
  String get castingViaAirPlay => 'Трансляцыя праз AirPlay';

  @override
  String get castingViaDlna => 'Трансляцыя праз DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds секунд';
  }

  @override
  String get longPressToUnlock => 'Доўгі націск, каб разблакіраваць';

  @override
  String get off => 'Выкл.';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Аўто';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Мбіт/с';
  }

  @override
  String get bitrateOverride => 'Перавызначэнне бітрэйту';

  @override
  String get audioDelay => 'Затрымка гуку';

  @override
  String delayMinusMs(int value) {
    return '-$value мс';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value мс';
  }

  @override
  String get subtitleDelay => 'Затрымка субтытраў';

  @override
  String get reset => 'Скінуць';

  @override
  String get playbackInformation => 'Інфармацыя аб прайграванні';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Прайграванне';

  @override
  String get playMethod => 'Метад гульні';

  @override
  String get directPlay => 'Прамая гульня';

  @override
  String get transcoding => 'Перакадзіроўка';

  @override
  String get transcodeReasons => 'Прычыны перакадзіравання';

  @override
  String get player => 'Прайгравальнік';

  @override
  String get container => 'Кантэйнер';

  @override
  String get bitrate => 'Бітрэйт';

  @override
  String get video => 'Відэа';

  @override
  String get resolution => 'дазвол';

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
  String get codec => 'Кодэк';

  @override
  String get videoBitrate => 'Бітрэйт відэа';

  @override
  String get track => 'Дарожка';

  @override
  String get channels => 'Каналы';

  @override
  String get audioBitrate => 'Бітрэйт аўдыя';

  @override
  String get sampleRate => 'Частата выбаркі';

  @override
  String get format => 'фармат';

  @override
  String get type => 'Тып';

  @override
  String get external => 'Знешні';

  @override
  String get embedded => 'Убудаваны';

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
    return '$protocol памылка сеанса';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Не ўдалося загрузіць звесткі пра кнігу: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Візуалізацыя EPUB у праграме пакуль недаступная на гэтай платформе.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Гэты фармат (.$extension) пакуль што немагчыма адлюстраваць у праграме.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Убудаваная візуалізацыя дакументаў недаступная на гэтай платформе.';

  @override
  String get couldNotOpenExternalViewer =>
      'Немагчыма адкрыць знешнюю праграму прагляду.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Не ўдалося адкрыць праграму для чытання ў праграме: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Закладка ўжо захавана на $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Дададзена закладка: $label';
  }

  @override
  String get noBookmarksYet =>
      'Пакуль няма закладак.\nНацісніце на значок закладкі падчас чытання, каб захаваць сваю пазіцыю.';

  @override
  String get noTableOfContentsAvailable => 'Няма даступнага зместу';

  @override
  String pageLabel(int number) {
    return 'Старонка $number';
  }

  @override
  String get position => 'Пазіцыя';

  @override
  String get bookReader => 'Чытанка кніг';

  @override
  String formatExtension(String extension) {
    return 'Фармат: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% прачытана';
  }

  @override
  String get updating => 'Ідзе абнаўленне...';

  @override
  String get markUnread => 'Пазначыць як непрачытанае';

  @override
  String get markAsRead => 'Пазначыць як прачытанае';

  @override
  String get reloadReader => 'Перазагрузіць Reader';

  @override
  String get noPagesFound => 'Старонак не знойдзена.';

  @override
  String get failedToDecodePageImage =>
      'Не ўдалося дэкадаваць відарыс старонкі.';

  @override
  String resetZoom(String zoom) {
    return 'Скінуць маштаб (${zoom}x)';
  }

  @override
  String get singlePage => 'Адна старонка';

  @override
  String get twoPageSpread => 'Двухстаронкавы разварот';

  @override
  String get addBookmark => 'Дадаць закладку';

  @override
  String get bookmarksEllipsis => 'Закладкі...';

  @override
  String get markedAsRead => 'Пазначана як прачытанае';

  @override
  String get markedAsUnread => 'Пазначана як непрачытанае';

  @override
  String failedToUpdateReadState(String error) {
    return 'Не ўдалося абнавіць стан чытання: $error';
  }

  @override
  String get themeSystem => 'Тэма: Сістэма';

  @override
  String get themeLight => 'Тэма: Святло';

  @override
  String get themeDark => 'Тэма: Цёмны';

  @override
  String get themeSepia => 'Тэма: Сэпія';

  @override
  String get invertColorsFixedLayout => 'Інвертаваць колеры (фіксаваны макет)';

  @override
  String get invertColorsPdf => 'Інвертаваць колеры (PDF)';

  @override
  String get preparingInAppReader =>
      'Падрыхтоўка ўбудаванай праграмы для чытання...';

  @override
  String get pdfDataNotAvailable => 'PDF-даныя недаступныя.';

  @override
  String get readerFallbackModeActive => 'Уключаны рэзервовы рэжым чытання';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'На гэтай платформе не можа быць убудаваны механізм дакументаў для файлаў $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Выкарыстоўвайце Reload Reader пасля пераключэння на мэтавую платформу, якая падтрымліваецца (Android, iOS, macOS).';

  @override
  String get openExternally => 'Адкрыты звонку';

  @override
  String get noEpubChaptersFound => 'Раздзелы EPUB не знойдзены.';

  @override
  String get readerNotReady => 'Чытач не гатовы.';

  @override
  String get seriesRecordings => 'Запісы серыялаў';

  @override
  String get now => 'зараз';

  @override
  String get sports => 'Спорт';

  @override
  String get news => 'Навіны';

  @override
  String get kids => 'Дзеці';

  @override
  String get premiere => 'Прэм\'ера';

  @override
  String get guideTimeline => 'Храналогія кіраўніцтва';

  @override
  String failedToLoadGuide(String error) {
    return 'Не ўдалося загрузіць кіраўніцтва: $error';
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
  String get noChannelsFound => 'Каналы не знойдзены';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'ЖЫВАЯ';

  @override
  String guideNextProgram(String time, String title) {
    return 'Далей: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'Засталося $minutes хв';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'Засталося $hours гадз';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'Засталося $hours гадз $minutes хв';
  }

  @override
  String get movie => 'Фільм';

  @override
  String get removedFromFavoriteChannels => 'Выдалены з любімых каналаў';

  @override
  String get addedToFavoriteChannels => 'Дададзены ў любімыя каналы';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Не ўдалося абнавіць любімы канал';

  @override
  String get unfavoriteChannel => 'Неабраны канал';

  @override
  String get favoriteChannel => 'Любімы канал';

  @override
  String get record => 'Запісаць';

  @override
  String get cancelRecordingAction => 'Адмяніць запіс';

  @override
  String get programSetToRecord => 'Праграма настроена на запіс';

  @override
  String get recordingCancelled => 'Запіс адменены';

  @override
  String get unableToCreateRecording => 'Немагчыма стварыць запіс';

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
  String get watch => 'Глядзець';

  @override
  String get close => 'Закрыць';

  @override
  String failedToPlayChannel(String name) {
    return 'Не ўдалося прайграць $name';
  }

  @override
  String get failedToLoadRecordings => 'Не ўдалося загрузіць запісы';

  @override
  String get scheduledInNext24Hours => 'Запланавана на наступныя 24 гадзіны';

  @override
  String get recentRecordings => 'Апошнія запісы';

  @override
  String get tvSeries => 'серыял';

  @override
  String get failedToLoadSchedule => 'Не ўдалося загрузіць расклад';

  @override
  String get noScheduledRecordings => 'Няма запланаваных запісаў';

  @override
  String get cancelRecording => 'Адмяніць запіс?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Адмяніць запланаваны запіс \"$name\"?';
  }

  @override
  String get no => 'Не';

  @override
  String get yesCancel => 'Так, адмяніць';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Не ўдалося адмяніць запіс';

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
      'Не ўдалося загрузіць запісы серыі';

  @override
  String get noSeriesRecordings => 'Няма запісаў серыялаў';

  @override
  String get cancelSeriesRecording => 'Адмяніць запіс серыі';

  @override
  String get cancelSeriesRecordingQuestion => 'Адмяніць запіс серыі?';

  @override
  String stopRecordingName(String name) {
    return 'Спыніць запіс \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording => 'Не ўдалося адмяніць запіс серыі';

  @override
  String get searchThisLibrary => 'Пошук у гэтай бібліятэцы...';

  @override
  String get searchEllipsis => 'Пошук...';

  @override
  String noResultsForQuery(String query) {
    return 'Няма вынікаў для \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Збой пошуку: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Тып уліковага запісу «Адкрыйце для сябе»';

  @override
  String get jellyfinAccount => 'Уліковы запіс сервера';

  @override
  String get localAccount => 'Мясцовы';

  @override
  String get savedMedia => 'Захаваныя носьбіты';

  @override
  String get tvShows => 'Тэлеперадачы';

  @override
  String get music => 'Музыка';

  @override
  String get musicAlbums => 'Музычныя альбомы';

  @override
  String get noMediaInFilter => 'У гэтым фільтры няма мультымедыя';

  @override
  String get noDownloadedMediaYet => 'Пакуль няма спампаваных мультымедыя';

  @override
  String get browseLibrary => 'Праглядзіце бібліятэку';

  @override
  String get deleteDownload => 'Выдаліць загрузку';

  @override
  String removeItemAndFiles(String name) {
    return 'Выдаліць \"$name\" і яго файлы?';
  }

  @override
  String tracksCount(int count) {
    return '$count трэкі';
  }

  @override
  String get album => 'Альбом';

  @override
  String get playAlbum => 'Прайграць альбом';

  @override
  String failedToLoadAlbum(String error) {
    return 'Не ўдалося загрузіць альбом: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Спампаваныя трэкі для $name не знойдзены.';
  }

  @override
  String get season => 'Сезон';

  @override
  String get errorLoadingEpisodes => 'Памылка загрузкі серый';

  @override
  String get noDownloadedEpisodes => 'Няма спампаваных серый';

  @override
  String get deleteEpisode => 'Выдаліць эпізод';

  @override
  String removeName(String name) {
    return 'Выдаліць \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes мін';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'С$season Э$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'Эпізод $number';
  }

  @override
  String get seriesNotFound => 'Серыял не знойдзены';

  @override
  String get errorLoadingSeries => 'Памылка загрузкі серыі';

  @override
  String get downloadedEpisodes => 'Спампаваныя серыі';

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
  String get deleteSeason => 'Выдаліць сезон';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Выдаліць усе спампаваныя серыі ў $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count эпізода',
      many: '$count эпізодаў',
      few: '$count эпізоды',
      one: '$count эпізод',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Кіраванне сховішчам';

  @override
  String get storageBreakdown => 'Паломка сховішча';

  @override
  String get downloadedItems => 'Спампаваныя элементы';

  @override
  String get deleteAllDownloads => 'Выдаліць усе спампоўкі';

  @override
  String get deleteAllDownloadsWarning =>
      'Гэта прывядзе да выдалення ўсіх спампаваных медыяфайлаў і не можа быць адменена.';

  @override
  String get deleteAll => 'Выдаліць усе';

  @override
  String get deleteSelected => 'Выдаліць выбранае';

  @override
  String deleteSelectedCount(int count) {
    return 'Выдаліць $count спампаваныя элементы?';
  }

  @override
  String get musicAndAudiobooks => 'Музыка і аўдыякнігі';

  @override
  String get images => 'Малюнкі';

  @override
  String get database => 'База дадзеных';

  @override
  String ofStorageLimit(String limit) {
    return 'ліміту $limit';
  }

  @override
  String get settings => 'Налады';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Аўтэнтыфікацыя';

  @override
  String get autoLoginServerManagement =>
      'Аўтаматычны ўваход, кіраванне серверам';

  @override
  String get pinCode => 'ПІН-код';

  @override
  String get setUpPinCodeProtection => 'Наладзьце абарону PIN-кодам';

  @override
  String get parentalControls => 'Бацькоўскі кантроль';

  @override
  String get contentRatingRestrictions => 'Абмежаванні па рэйтынгу кантэнту';

  @override
  String get bitRateResolutionBehavior => 'Бітрэйт, дазвол, паводзіны';

  @override
  String get languageSizeAppearance => 'Мова, памер, знешні выгляд';

  @override
  String get qualityStorage => 'Якасць, захоўванне';

  @override
  String get serverSyncAndPluginStatus =>
      'Сінхранізацыя сервера і стан плагіна';

  @override
  String get mediaRequestIntegration => 'Інтэграцыя медыя-запытаў';

  @override
  String get switchServer => 'Пераключыць сервер';

  @override
  String get signOut => 'Выйсці';

  @override
  String get versionLicenses => 'Версія, ліцэнзіі';

  @override
  String get account => 'Рахунак';

  @override
  String get signInAndSecurity => 'Уваход і бяспека';

  @override
  String get administration => 'Адміністрацыя';

  @override
  String get serverSettingsUsersLibraries =>
      'Налады сервера, карыстальнікі, бібліятэкі';

  @override
  String get customization => 'Налада';

  @override
  String get themeAndLayout => 'Тэма і макет';

  @override
  String get videoAndSubtitles => 'Відэа і субтытры';

  @override
  String get integrations => 'Інтэграцыі';

  @override
  String get pluginAndRequests => 'Убудова і запыты';

  @override
  String get customizeAccountPlaybackInterface =>
      'Наладзьце ўліковы запіс, прайграванне і паводзіны інтэрфейсу';

  @override
  String optionsCount(int count) {
    return 'Параметры $count';
  }

  @override
  String get themeAndAppearance => 'Тэма і знешні выгляд';

  @override
  String get focusBorderColor => 'Колер рамкі факусіроўкі';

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
  String get watchedIndicators => 'Глядзелі індыкатары';

  @override
  String get always => 'Заўсёды';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Схаваць неназіраныя';

  @override
  String get episodesOnly => 'Толькі эпізоды';

  @override
  String get never => 'ніколі';

  @override
  String get focusExpansionAnimation => 'Анімацыя пашырэння фокусу';

  @override
  String get desktopUiScale => 'Шкала працоўнага інтэрфейсу';

  @override
  String get scaleFocusedCards =>
      'Маштабуйце сфакусаваныя або наведзеныя карты і пліткі';

  @override
  String get backgroundBackdrops => 'Фонавыя застаўкі';

  @override
  String get showBackdropImages => 'Паказваць выявы фону за змесцівам';

  @override
  String get seriesThumbnails => 'Эскізы серыі';

  @override
  String get seriesThumbnailsDescription =>
      'Толькі эпізоды: выкарыстоўвайце ілюстрацыі серыі, якія адпавядаюць кожнаму тыпу відарыса радка';

  @override
  String get homeRowInfoOverlay => 'Накладанне інфармацыі на хатні радок';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Паказваць загаловак і метаданыя пры праглядзе хатніх радкоў';

  @override
  String get clockDisplay => 'Дысплей гадзін';

  @override
  String get inMenus => 'У меню';

  @override
  String get inVideo => 'У відэа';

  @override
  String get seasonalEffects => 'Сезонныя эфекты';

  @override
  String get seasonalEffectsDescription =>
      'Візуальныя эфекты і сезонныя ўпрыгажэнні';

  @override
  String get snow => 'Снег';

  @override
  String get fireworks => 'Феерверк';

  @override
  String get confetti => 'Канфеці';

  @override
  String get fallingLeaves => 'Ападае лісце';

  @override
  String get themeMusic => 'Тэматычная музыка';

  @override
  String get playThemeMusicOnDetailPages =>
      'Прайграйце тэматычную музыку на старонках падрабязных звестак';

  @override
  String get themeMusicVolume => 'Гучнасць тэматычнай музыкі';

  @override
  String get themeMusicSettingsSubtitle =>
      'Старонкі звестак, радкі на галоўнай і гучнасць';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Музычная тэма на Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Прайграванне падчас прагляду галоўнага экрана';

  @override
  String get loopThemeMusic => 'Паўтараць музычную тэму';

  @override
  String get loopThemeMusicSubtitle =>
      'Прайграваць трэк цыклічна, а не адзін раз';

  @override
  String get detailsBackgroundBlur => 'Размыццё фону дэталяў';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '$value пкс';
  }

  @override
  String get browsingBackgroundBlur => 'Размыццё фону прагляду';

  @override
  String get maxStreamingBitrate => 'Максімальны бітрэйт струменевай перадачы';

  @override
  String get maxResolution => 'Максімальнае дазвол';

  @override
  String get playerZoomMode => 'Рэжым маштабавання прайгравальніка';

  @override
  String get settingsScrollWheelAction => 'Кола пракруткі мышы';

  @override
  String get settingsScrollWheelActionDescription =>
      'Выберыце, што робіць пракрутка кола мышы над відэа падчас прайгравання.';

  @override
  String get scrollWheelActionOff => 'Выкл.';

  @override
  String get scrollWheelActionSeek => 'Перамотка (наперад / назад)';

  @override
  String get scrollWheelActionVolume => 'Гучнасць';

  @override
  String get playerTooltipVolume => 'Гучнасць';

  @override
  String get fit => 'Прыстасаваны';

  @override
  String get autoCrop => 'Аўтаматычнае абрэзка';

  @override
  String get stretch => 'Расцяжка';

  @override
  String get refreshRateSwitching => 'Пераключэнне частоты абнаўлення';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Шкала на ТБ';

  @override
  String get scaleOnDevice => 'Маштаб на прыладзе';

  @override
  String get trickPlay => 'Гульня на трукі';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Паказваць мініяцюры папярэдняга прагляду пры пошуку';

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
  String get showDescriptionOnPause => 'Паказаць апісанне на паўзе';

  @override
  String get dimVideoShowOverview =>
      'Прыглушыць відэа і паказаць аглядны тэкст падчас паўзы';

  @override
  String get osdLockButton => 'Кнопка блакіроўкі экраннага меню';

  @override
  String get osdLockButtonDescription =>
      'Паказаць кнопку блакіроўкі, якая блакуе сэнсарны ўвод, пакуль не будзе націснута доўга';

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
  String get audioBehavior => 'Аўдыё паводзіны';

  @override
  String get directStream => 'Прамы паток';

  @override
  String get downmixToStereo => 'Звесці ў стэрэа';

  @override
  String get defaultAudioLanguage => 'Мова гуку па змаўчанні';

  @override
  String get fallbackAudioLanguage => 'Рэзервовая мова аўдыё';

  @override
  String get preferDefaultAudioTrack =>
      'Аддаваць перавагу стандартнай аўдыядарожцы';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Аддаваць перавагу арыгінальнай аўдыядарожцы замест лакалізаванага дубляжу.';

  @override
  String get preferAudioDescription =>
      'Аддаваць перавагу дарожкам з аўдыяапісаннем';

  @override
  String get preferAudioDescriptionDescription =>
      'Аддаваць перавагу дарожкам з аўдыяапісаннем замест звычайных.';

  @override
  String get transcodingAudio => 'Транскадаванне (аўдыё)';

  @override
  String get directStreamRemux => 'Прамы паток (рэмультыплексаванне)';

  @override
  String get transcodingBitrateOrResolution =>
      'Транскадаванне (бітрэйт або раздзяляльнасць)';

  @override
  String get transcodingVideoAndAudio => 'Транскадаванне (відэа і аўдыё)';

  @override
  String get transcodingVideo => 'Транскадаванне (відэа)';

  @override
  String get autoServerDefault => 'Аўта (па змаўчанні сервера)';

  @override
  String get english => 'англійская';

  @override
  String get spanish => 'іспанскі';

  @override
  String get french => 'французскі';

  @override
  String get german => 'нямецкі';

  @override
  String get italian => 'італьянскі';

  @override
  String get portuguese => 'партугальская';

  @override
  String get japanese => 'Японскі';

  @override
  String get korean => 'карэйская';

  @override
  String get chinese => 'кітайскі';

  @override
  String get russian => 'рускі';

  @override
  String get arabic => 'арабская';

  @override
  String get hindi => 'хіндзі';

  @override
  String get dutch => 'галандскі';

  @override
  String get swedish => 'шведскі';

  @override
  String get norwegian => 'нарвежская';

  @override
  String get danish => 'дацкая';

  @override
  String get finnish => 'фінская';

  @override
  String get polish => 'польская';

  @override
  String get ac3Passthrough => 'AC3 скразны';

  @override
  String get dtsPassthrough => 'Праходжанне DTS';

  @override
  String get trueHdSupport => 'Падтрымка TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS audio to only to AVR; патрабуецца падтрымка прымача і зыходны трэк DTS';

  @override
  String get settingsAudioFallbackCodec => 'Аўдыязапасны кодэк';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Выберыце фармат для транскадавання шматканальнага гуку, калі зыходны паток нельга прайграць напрамую або перадаць транзітам.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Аўтавызначэнне\n(рэкамендуецца)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(стандартна)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(толькі стэрэа)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(эканомны)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(без страт)';

  @override
  String get settingsMaxAudioChannels => 'Максімум аўдыяканалаў';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Задайце максімальную колькасць каналаў вашай аўдыясістэмы. Гук з большай колькасцю каналаў будзе зведзены або пераўтвораны пад гэты ліміт.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Аўтавызначэнне\n(стандарт абсталявання)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Мона';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Стэрэа';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Аб\'ёмны гук';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Квадрафанічны';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Аб\'ёмны гук';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Аб\'ёмны гук';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Аб\'ёмны гук';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Аб\'ёмны гук';

  @override
  String get settingsAudioPassthroughAdvanced => 'Праходжанне (пашыраны)';

  @override
  String get settingsAudioCodecPassthrough => 'Праходжанне кодэка';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Уключыце толькі тыя фарматы, якія падтрымлівае ваш AVR або HDMI.';

  @override
  String get settingsAudioEac3Passthrough => 'Праходжанне EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'Транзіт ядра DTS';

  @override
  String get settingsAudioDtsHdPassthrough => 'Праходжанне DTS-HD MA';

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
  String get settingsAudioTrueHdPassthrough => 'Праходжанне TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'Выяўленыя магчымасці гуку';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Пакуль няма даступнага здымка магчымасці выканання.';

  @override
  String get settingsAudioRouteLabel => 'Маршрут';

  @override
  String get settingsAudioDecodeLabel => 'Дэкадзіраваць';

  @override
  String get settingsAudioPassthroughLabel => 'Прахадны';

  @override
  String get settingsAudioHdRoute => 'Маршрут HD-аўдыё';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Дакладчык';

  @override
  String get settingsAudioRouteHeadphones => 'Навушнікі';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count кан. PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Дыягностыка';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Узровень відэа';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Відэа дыяпазон';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Кодэк для субтытраў';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Дазволеныя аўдыякодэкі';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'Аўдыякодэкі HLS MPEG-TS';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'Аўдыёкодэкі HLS fMP4';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'праходжанне аўдыё-spdif';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute => 'Актыўны аўдыямаршрут';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Падтрымка Route HD Audio';

  @override
  String get nightMode => 'Начны рэжым';

  @override
  String get compressDynamicRange => 'Сціснуць дынамічны дыяпазон';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'Пашыраны mpv';

  @override
  String get enableCustomMpvConf => 'Уключыць карыстальніцкі mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Ужыце зададзены карыстальнікам mpv.conf перад пачаткам прайгравання';

  @override
  String get unsafeAdvancedMpvOptions => 'Небяспечныя дадатковыя параметры mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'Дазволіць больш шырокі набор опцый mpv. Можа парушыць паводзіны прайгравання.';

  @override
  String get hardwareDecoding => 'Апаратнае дэкадаванне';

  @override
  String get hardwareDecodingSubtitle =>
      'Можа палепшыць прадукцыйнасць, але можа выклікаць праблемы з прайграваннем на некаторых прыладах.';

  @override
  String get nextUpAndQueuing => 'Далей і ў чарзе';

  @override
  String get nextUpDisplay => 'Наступны дысплей';

  @override
  String get extended => 'Пашыраны';

  @override
  String get minimal => 'Мінімальны';

  @override
  String get nextUpTimeout => 'Наступны час чакання';

  @override
  String secondsValue(int value) {
    return '$value с';
  }

  @override
  String get mediaQueuing => 'Медыя чарга';

  @override
  String get autoQueueNextEpisodes => 'Аўтаматычная чарга наступных серый';

  @override
  String get stillWatchingPrompt => 'Усё яшчэ гляджу падказку';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Пасля $episodes эпізодаў / $hoursг';
  }

  @override
  String get resumeAndSkip => 'Узнавіць і прапусціць';

  @override
  String get resumeRewind => 'Перамотка рэзюмэ';

  @override
  String get unpauseRewind => 'Перамотка назад';

  @override
  String get fiveSeconds => '5 секунд';

  @override
  String get tenSeconds => '10 секунд';

  @override
  String get fifteenSeconds => '15 секунд';

  @override
  String get thirtySeconds => '30 секунд';

  @override
  String get skipBackLength => 'Прапусціць даўжыню спіны';

  @override
  String get skipForwardLength => 'Прапусціць даўжыню наперад';

  @override
  String get customMpvConfPath => 'Карыстальніцкі шлях mpv.conf';

  @override
  String get notSetMpvConf =>
      'Не ўстаноўлена. Moon TV паспрабуе стандартны mpv.conf у папках прыкладанняў/дадзеных.';

  @override
  String get selectMpvConf => 'Выберыце mpv.conf';

  @override
  String get pathToMpvConf => '/шлях/да/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Налады стылю (памер, колер, зрушэнне) прымяняюцца да тэкставых субтытраў (SRT, VTT, TTML). Субтытры ASS/SSA выкарыстоўваюць уласны ўбудаваны стыль, калі не выключана \"Прамое прайграванне ASS/SSA\". Растравыя субтытры (PGS, DVB, VobSub) не могуць быць перароблены.';

  @override
  String get defaultSubtitleLanguage => 'Мова субтытраў па змаўчанні';

  @override
  String get defaultToNoSubtitles => 'Па змаўчанні няма субтытраў';

  @override
  String get turnOffSubtitlesByDefault => 'Выключыць субтытры па змаўчанні';

  @override
  String get subtitleSize => 'Памер субтытраў';

  @override
  String get textFillColor => 'Колер запаўнення тэкстам';

  @override
  String get backgroundColor => 'Колер фону';

  @override
  String get textStrokeColor => 'Колер абводкі тэксту';

  @override
  String get subtitleCustomization => 'Налада субтытраў';

  @override
  String get subtitleCustomizationDescription => 'Наладзьце выгляд субтытраў';

  @override
  String get subtitleMode => 'Рэжым субтытраў';

  @override
  String get subtitleModeFlagged => 'Пазначаныя';

  @override
  String get subtitleModeAlways => 'Заўсёды';

  @override
  String get subtitleModeForeign => 'Замежныя';

  @override
  String get subtitleModeForced => 'Прымусовыя';

  @override
  String get subtitleModeFlaggedDescription =>
      'Прайграе дарожкі, пазначаныя ў метаданых медыяфайла як «default» або «forced».';

  @override
  String get subtitleModeAlwaysDescription =>
      'Аўтаматычна загружае і паказвае субтытры пры кожным запуску відэа.';

  @override
  String get subtitleModeForeignDescription =>
      'Аўтаматычна ўключае субтытры, калі стандартная аўдыядарожка на замежнай мове.';

  @override
  String get subtitleModeForcedDescription =>
      'Загружае толькі субтытры з яўнай пазнакай forced у метаданых.';

  @override
  String get subtitleModeNoneDescription =>
      'Цалкам адключае аўтаматычную загрузку субтытраў.';

  @override
  String get fallbackSubtitleLanguage => 'Рэзервовая мова субтытраў';

  @override
  String get subtitleStream => 'Паток субтытраў';

  @override
  String get subtitlePreviewText =>
      'Хуткая бурая лісіца пераскоквае лянівага сабаку';

  @override
  String get verticalOffset => 'Вертыкальнае зрушэнне';

  @override
  String get pgsDirectPlay => 'Прамая гульня PGS';

  @override
  String get directPlayPgsSubtitles => 'Прамое прайграванне субтытраў PGS';

  @override
  String get assSsaDirectPlay => 'Прамая гульня ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Прамое прайграванне субтытраў ASS/SSA';

  @override
  String get white => 'Белы';

  @override
  String get black => 'Чорны';

  @override
  String get yellow => 'Жоўты';

  @override
  String get green => 'Зялёны';

  @override
  String get cyan => 'Блакітны';

  @override
  String get red => 'Чырвоны';

  @override
  String get transparent => 'Празрысты';

  @override
  String get semiTransparentBlack => 'Напаўпразрысты чорны';

  @override
  String get global => 'Глабальны';

  @override
  String get desktop => 'Працоўны стол';

  @override
  String get mobile => 'Мабільны';

  @override
  String get tv => 'тэлевізар';

  @override
  String loadedProfileSettings(String profile) {
    return 'Загружаны налады профілю $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Не ўдалося загрузіць налады профілю $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Лакальныя налады сінхранізаваны з профілем $profile.';
  }

  @override
  String get customizationProfile => 'Профіль налады';

  @override
  String get customizationProfileDescription =>
      'Выберыце профіль для загрузкі, рэдагавання і сінхранізацыі. Global прымяняецца ўсюды, калі толькі профіль прылады не адмяняе яго. Зялёная кропка пазначае ваш бягучы профіль прылады.';

  @override
  String get loadProfile => 'Загрузіць профіль';

  @override
  String get syncing => 'Сінхранізацыя...';

  @override
  String get syncToProfile => 'Сінхранізацыя з профілем';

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
  String get profileSyncHidden => 'Сінхранізацыя профілю схавана';

  @override
  String get enablePluginSyncDescription =>
      'Уключыце сінхранізацыю плагіна сервера ў наладах плагіна, каб паказаць тут элементы кіравання профілем.';

  @override
  String get quality => 'Якасць';

  @override
  String get defaultDownloadQuality => 'Якасць загрузкі па змаўчанні';

  @override
  String get network => 'Сетка';

  @override
  String get wifiOnlyDownloads => 'Спампоўкі толькі па Wi-Fi';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Паказваць спампоўкі на серверы';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Дазволіць адміністратару сервера бачыць вашы транскадаваныя спампоўкі на панэлі кіравання';

  @override
  String get onlyDownloadOnWifi =>
      'Спампоўвайце толькі пры падключэнні да Wi-Fi';

  @override
  String get storage => 'Захоўванне';

  @override
  String get storageUsed => 'Сховішча выкарыстоўваецца';

  @override
  String get manage => 'Кіраваць';

  @override
  String get calculating => 'Разлік...';

  @override
  String get downloadLocation => 'Месцазнаходжанне спампоўкі';

  @override
  String get defaultLabel => 'Па змаўчанні';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Захаваць у папку \"Спампоўкі\".';

  @override
  String get downloadsVisibleToOtherApps =>
      'Спампоўкі/MoonTV, бачныя іншым праграмам';

  @override
  String get dangerZone => 'Небяспечная зона';

  @override
  String get clearAllDownloads => 'Ачысціць усе спампоўкі';

  @override
  String get original => 'Арыгінал';

  @override
  String get changeDownloadLocation => 'Змяніць месца загрузкі';

  @override
  String get changeDownloadLocationDescription =>
      'Новыя спампоўкі будуць захаваны ў выбраную папку. Існуючыя спампоўкі застануцца ў іх бягучым месцы, і імі можна кіраваць у наладах сховішча.';

  @override
  String get confirm => 'Пацвердзіць';

  @override
  String get cannotWriteToFolder =>
      'Немагчыма запісаць у выбраную папку. Выберыце іншае месца або дайце дазвол на захоўванне.';

  @override
  String get saveToDownloadsFolderQuestion => 'Захаваць у папку \"Спампоўкі\"?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Спампаваныя мультымедыя будуць захаваны ў Downloads/MoonTV на вашай прыладзе. Гэтыя файлы будуць бачныя для іншых праграм, такіх як галерэя або музычны прайгравальнік.\n\nІснуючыя спампоўкі застануцца ў іх бягучым месцы.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Уключыць';

  @override
  String get clearAllDownloadsWarning =>
      'Гэта прывядзе да выдалення ўсіх спампаваных мультымедыя, і дзеянне нельга адмяніць.';

  @override
  String get clearAll => 'Ачысціць усе';

  @override
  String get navigationStyle => 'Стыль навігацыі';

  @override
  String get topBar => 'Верхняя панэль';

  @override
  String get leftSidebar => 'Левая бакавая панэль';

  @override
  String get showShuffleButton => 'Паказаць кнопку перамешвання';

  @override
  String get showGenresButton => 'Паказаць кнопку жанраў';

  @override
  String get showFavoritesButton => 'Паказаць кнопку \"Выбранае\".';

  @override
  String get showLibrariesInToolbar =>
      'Паказаць бібліятэкі на панэлі інструментаў';

  @override
  String get navbarAlwaysExpanded =>
      'Заўсёды паказваць подпісы панэлі навігацыі';

  @override
  String get showSeerrButton => 'Паказваць кнопку «Адкрыйце для сябе»';

  @override
  String get navbarOpacity => 'Непразрыстасць панэлі навігацыі';

  @override
  String get navbarColor => 'Колер панэлі навігацыі';

  @override
  String get gray => 'Шэры';

  @override
  String get darkBlue => 'Цёмна-сіні';

  @override
  String get purple => 'Фіялетавы';

  @override
  String get teal => 'Чыркаваты';

  @override
  String get navy => 'ваенна-марскі флот';

  @override
  String get charcoal => 'драўняны вугаль';

  @override
  String get brown => 'Карычневы';

  @override
  String get darkRed => 'Цёмна-чырвоны';

  @override
  String get darkGreen => 'Цёмна-зялёны';

  @override
  String get slate => 'Шыфер';

  @override
  String get indigo => 'Індыга';

  @override
  String get libraryDisplay => 'Дысплей бібліятэкі';

  @override
  String get posterSize => 'Памер плаката';

  @override
  String get extraLarge => 'Вельмі вялікі';

  @override
  String get imageType => 'Тып выявы';

  @override
  String get posterLabel => 'Плакат';

  @override
  String get thumbnailLabel => 'Мініяцюра';

  @override
  String get bannerLabel => 'Расцяжка';

  @override
  String get overridePerLibrarySettings =>
      'Перавызначэнне налад для кожнай бібліятэкі';

  @override
  String get applyImageTypeToAllLibraries =>
      'Прымяніць тып выявы да ўсіх бібліятэк';

  @override
  String get multiServerLibraries => 'Мультысерверныя бібліятэкі';

  @override
  String get showLibrariesFromAllServers =>
      'Паказаць бібліятэкі з усіх падлучаных сервераў';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Уключыць прагляд тэчак';

  @override
  String get showFolderBrowsingOption => 'Паказаць параметр прагляду тэчак';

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
  String get groupItemsIntoCollections => 'Групаваць элементы ў калекцыі';

  @override
  String get hideCollectionAssociatedItems =>
      'Хаваць элементы бібліятэкі, звязаныя з калекцыямі, пры праглядзе бібліятэк';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Заўвага пра групаванне бібліятэкі';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Каб выкарыстоўваць гэтую наладу, пераканайцеся, што ў наладах адлюстравання вашай бібліятэкі на серверы ўключаны параметры «Групаваць фільмы ў калекцыі» і/або «Групаваць серыялы ў калекцыі».';

  @override
  String get libraryVisibility => 'Бачнасць бібліятэкі';

  @override
  String get libraryVisibilityDescription =>
      'Пераключыць бачнасць хатняй старонкі для кожнай бібліятэкі. Перазапусціце Moon TV, каб змены ўступілі ў сілу.';

  @override
  String get showInNavigation => 'Паказаць у навігацыі';

  @override
  String get showInLatestMedia => 'Паказаць у апошніх СМІ';

  @override
  String get sourceLibraries => 'Бібліятэкі зыходных кодаў';

  @override
  String get unknown => 'Невядомы';

  @override
  String get sourceCollections => 'Калекцыі крыніц';

  @override
  String get excludedGenres => 'Выключаныя жанры';

  @override
  String get selectAll => 'Выбраць усе';

  @override
  String itemsSelected(int count) {
    return '$count выбраны';
  }

  @override
  String get mediaBar => 'Панэль медыя';

  @override
  String get mediaSources => 'Крыніцы СМІ';

  @override
  String get behavior => 'Паводзіны';

  @override
  String get seconds => 'секунд';

  @override
  String get localPreviews => 'Мясцовыя папярэднія прагляды';

  @override
  String get localPreviewsDescription =>
      'Наладзьце папярэдні прагляд трэйлераў, мультымедыя і аўдыя.';

  @override
  String get mediaBarMode => 'Стыль медыябара';

  @override
  String get mediaBarModeDescription =>
      'Выбірайце паміж рознымі стылямі медыяпанэлі або адключайце медыяпанэль';

  @override
  String get mediaBarModeMoonfin => 'Класічны';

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
  String get enableMediaBar => 'Уключыць медыяпанэль';

  @override
  String get showFeaturedContentSlideshow =>
      'Паказваць слайд-шоу абранага змесціва на галоўнай старонцы';

  @override
  String get contentType => 'Тып кантэнту';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Фільмы і тэлеперадачы';

  @override
  String get moviesOnly => 'Толькі фільмы';

  @override
  String get tvShowsOnly => 'Толькі тэлеперадачы';

  @override
  String get itemCount => 'Колькасць прадметаў';

  @override
  String get noneSelected => 'Нічога не выбрана';

  @override
  String get noneExcluded => 'Нічога не выключана';

  @override
  String get autoAdvance => 'Аўтаматычнае прасоўванне';

  @override
  String get autoAdvanceSlides => 'Аўтаматычны пераход да наступнага слайда';

  @override
  String get autoAdvanceInterval => 'Інтэрвал аўтаматычнага прасоўвання';

  @override
  String get trailerPreview => 'Папярэдні прагляд трэйлера';

  @override
  String get autoPlayTrailers =>
      'Аўтаматычнае прайграванне трэйлераў на панэлі мультымедыя праз 3 секунды';

  @override
  String get trailerAudio => 'Гук трэйлераў';

  @override
  String get enableTrailerAudio => 'Уключыць гук трэйлераў у медыяпанэлі';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'Папярэдні прагляд эпізоду';

  @override
  String get mediaPreview => 'Папярэдні прагляд мультымедыя';

  @override
  String get episodePreviewDescription =>
      'Прайграванне 30-секунднага ўбудаванага папярэдняга прагляду на картах у фокусе, пры навядзенні курсора або пры доўгім націску';

  @override
  String get mediaPreviewDescription =>
      'Прайграванне 30-секунднага ўбудаванага папярэдняга прагляду на картах у фокусе, пры навядзенні курсора або пры доўгім націску';

  @override
  String get previewAudio => 'Папярэдні прагляд аўдыя';

  @override
  String get enablePreviewAudio =>
      'Уключыце гук для папярэдняга прагляду трэйлераў і серый';

  @override
  String get latestMedia => 'Апошнія медыя';

  @override
  String get recentlyReleased => 'Нядаўна выпушчаны';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Мае СМІ';

  @override
  String get myMediaSmall => 'Мае мультымедыя (маленькія)';

  @override
  String get continueWatching => 'Працягнуць прагляд';

  @override
  String get resumeAudio => 'Узнавіць гук';

  @override
  String get resumeBooks => 'Рэзюмэ Кнігі';

  @override
  String get activeRecordings => 'Актыўныя запісы';

  @override
  String get nextUp => 'Далей';

  @override
  String get playlists => 'Плэйлісты';

  @override
  String get liveTV => 'Жывое тэлебачанне';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Хатнія раздзелы';

  @override
  String get resetToDefaults => 'Скінуць налады па змаўчанні';

  @override
  String get homeRowPosterSize => 'Памер плаката Home Row';

  @override
  String get perRowImageTypeSelection => 'Выбар тыпу выявы ў радку';

  @override
  String get configureImageTypeForEachRow =>
      'Наладзьце тып выявы для кожнага ўключанага хатняга радка';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Аб\'яднаць Працягнуць прагляд і Далей';

  @override
  String get combineBothRows =>
      'Аб\'яднайце абодва шэрагу ў адну хатнюю секцыю';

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
  String get fullScreenRows => 'Разгорнутыя радкі галоўнай';

  @override
  String get fullScreenRowsDescription =>
      'Паказваць не больш за адзін радок галоўнай на экран';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Тып выявы ў радку';

  @override
  String get perRowSettings => 'Налады для кожнага радка';

  @override
  String get autoLogin => 'Аўтаматычны ўваход';

  @override
  String get lastUser => 'Апошні карыстальнік';

  @override
  String get currentUser => 'Бягучы карыстальнік';

  @override
  String get alwaysAuthenticate => 'Заўсёды правяраць сапраўднасць';

  @override
  String get requirePasswordWithToken =>
      'Патрабаваць пароль нават з захаваным маркерам';

  @override
  String get confirmExit => 'Пацвердзіце выхад';

  @override
  String get showConfirmationBeforeExiting =>
      'Паказаць пацвярджэнне перад выхадам';

  @override
  String get blockContentWithRatings =>
      'Блакіраваць кантэнт з наступнымі рэйтынгамі:';

  @override
  String get noContentRatingsFound =>
      'На гэтым серверы пакуль не знойдзены рэйтынгі кантэнту.';

  @override
  String get couldNotLoadServerRatings =>
      'Не атрымалася загрузіць рэйтынгі сервера. Паказваюцца толькі захаваныя ацэнкі.';

  @override
  String get couldNotRefreshRatings =>
      'Не ўдалося абнавіць рэйтынгі з сервера. Паказ захаваных рэйтынгаў.';

  @override
  String get enablePinCode => 'Уключыць PIN-код';

  @override
  String get requirePinToAccess =>
      'Патрабуйце PIN-код для доступу да ўліковага запісу';

  @override
  String get changePin => 'Змяніць PIN-код';

  @override
  String get setNewPinCode => 'Усталюйце новы PIN-код';

  @override
  String get removePin => 'Выдаліць PIN-код';

  @override
  String get removePinProtection => 'Зняць абарону PIN-кодам';

  @override
  String get screensaver => 'Застаўка';

  @override
  String get inAppScreensaver => 'Застаўка ў праграме';

  @override
  String get enableBuiltInScreensaver => 'Уключыць убудаваную застаўку';

  @override
  String get mode => 'Рэжым';

  @override
  String get libraryArt => 'Бібліятэчнае мастацтва';

  @override
  String get logo => 'Лагатып';

  @override
  String get clock => 'Гадзіннік';

  @override
  String get timeout => 'Тайм-аўт';

  @override
  String minutesShort(int minutes) {
    return '$minutes мін';
  }

  @override
  String get dimmingLevel => 'Узровень зацямнення';

  @override
  String get maxAgeRating => 'Максімальны ўзроставы рэйтынг';

  @override
  String get any => 'Любая';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Патрабаваць узроставы рэйтынг';

  @override
  String get onlyShowRatedContent => 'Паказваць толькі ацэнены кантэнт';

  @override
  String get showClock => 'Паказаць гадзіннік';

  @override
  String get displayClockDuringScreensaver =>
      'Паказаць гадзіннік падчас застаўкі';

  @override
  String get clockModeStatic => 'Нерухомы';

  @override
  String get clockModeBouncing => 'Скачучы';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (крытыкі)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (аўдыторыя)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Метакрытыка';

  @override
  String get metacriticUser => 'Metacritic (Карыстальнік)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Рэйтынг супольнасці';

  @override
  String get ratings => 'Ацэнкі';

  @override
  String get additionalRatings => 'Дадатковыя рэйтынгі';

  @override
  String get showMdbListAndTmdbRatings => 'Паказаць рэйтынгі MDBList і TMDB';

  @override
  String get ratingLabels => 'Рэйтынгавыя этыкеткі';

  @override
  String get showLabelsNextToIcons =>
      'Паказваць меткі побач са значкамі адзнак';

  @override
  String get ratingBadges => 'Рэйтынгавыя значкі';

  @override
  String get showDecorativeBadges =>
      'Паказваць дэкаратыўныя значкі за адзнакамі';

  @override
  String get episodeRatings => 'Рэйтынгі эпізодаў';

  @override
  String get showRatingsOnEpisodes => 'Паказваць рэйтынгі па асобных серыях';

  @override
  String get ratingSources => 'Крыніцы рэйтынгу';

  @override
  String get ratingSourcesDescription =>
      'Уключыце і змяніце парадак крыніц рэйтынгаў, паказаных ва ўсім дадатку';

  @override
  String get pluginLabel => 'Плагін Moonbase';

  @override
  String get pluginDetected => 'Убудова выяўлены';

  @override
  String get pluginNotDetected => 'Плагін не выяўлены';

  @override
  String get pluginDetectedDescription =>
      'Выяўлены серверны плагін. Сінхранізацыя ўключаецца аўтаматычна пры першым знойдзеным плагіне.';

  @override
  String get pluginNotDetectedDescription =>
      'Серверны плагін зараз не выяўлены. Лакальныя налады па-ранейшаму выкарыстоўваюць свае захаваныя значэнні або ўбудаваныя значэнні па змаўчанні.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nВерсія: $version';
  }

  @override
  String get availableServices => 'Даступныя паслугі';

  @override
  String get serverPluginSync => 'Сінхранізацыя плагіна сервера';

  @override
  String get syncSettingsWithPlugin => 'Сінхранізацыя налад з убудовай сервера';

  @override
  String get whatSyncControls => 'Якія элементы кіравання сінхранізацыяй';

  @override
  String get syncControlsDescription =>
      'Сінхранізацыя кантралюе толькі тое, ці будуць налады, якія падтрымліваюцца ўбудовамі, адпраўляцца на сервер і атрымліваць з яго. Выбар профілю і дзеянні сінхранізацыі профілю знаходзяцца ў наладах налады, калі ўключана сінхранізацыя плагіна.';

  @override
  String get recentRequests => 'Апошнія запыты';

  @override
  String get recentlyAdded => 'Нядаўна дададзены';

  @override
  String get trending => 'У трэндзе';

  @override
  String get popularMovies => 'Папулярныя фільмы';

  @override
  String get movieGenres => 'Жанры фільмаў';

  @override
  String get upcomingMovies => 'Будучыя фільмы';

  @override
  String get studios => 'Студыі';

  @override
  String get popularSeries => 'Папулярныя серыялы';

  @override
  String get seriesGenres => 'Жанры серыялаў';

  @override
  String get upcomingSeries => 'Будучыя серыі';

  @override
  String get networks => 'Сеткі';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Адкрыйце для сябе';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Скінуць радкі да значэнняў па змаўчанні';

  @override
  String get enableSeerr => 'Уключыць «Адкрыйце для сябе»';

  @override
  String get showSeerrInNavigation =>
      'Паказаць «Адкрыйце для сябе» у навігацыі (патрабуецца наладка на серверы)';

  @override
  String get seerrUnavailable =>
      'Недаступна, таму што раздзел «Адкрыйце для сябе» адключаны на серверы.';

  @override
  String get nsfwFilter => 'Фільтр NSFW';

  @override
  String get hideAdultContent => 'Схаваць змесціва для дарослых у выніках';

  @override
  String get seerrNotificationsSection => 'Апавяшчэнні';

  @override
  String get seerrNotifyNewRequestsTitle => 'Апавяшчэнні пра новыя запыты';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Паведамляць, калі хтосьці адпраўляе запыт';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Абнаўленні запытаў';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Ухвалена, адхілена і дададзена ў вашу бібліятэку';

  @override
  String get seerrNotifyIssuesTitle => 'Абнаўленні праблем';

  @override
  String get seerrNotifyIssuesSubtitle => 'Новыя праблемы, адказы і рашэнні';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'Вы ўвайшлі як: $username';
  }

  @override
  String get discoverRows => 'Старонка «Адкрыйце для сябе»';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Выберыце радкі, якія трэба паказваць на старонцы «Адкрыйце для сябе». Перацягвайце, каб змяніць парадак. Ваш парадак пераносіцца на іншыя вашы прылады.';

  @override
  String get discoverRowsDescription =>
      'Выберыце радкі, якія трэба паказваць на старонцы «Адкрыйце для сябе». Перацягвайце, каб змяніць парадак.';

  @override
  String get enabled => 'Уключана';

  @override
  String get hidden => 'Схаваны';

  @override
  String get aboutTitle => 'Аб';

  @override
  String versionValue(String version) {
    return 'Версія $version';
  }

  @override
  String get openSourceLicenses => 'Ліцэнзіі з адкрытым зыходным кодам';

  @override
  String get sourceCode => 'Зыходны код';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Праверце абнаўленні';

  @override
  String get checksLatestDesktopRelease =>
      'Правярае апошнюю версію настольнай версіі для гэтай платформы';

  @override
  String get youAreUpToDate => 'Вы ў курсе.';

  @override
  String get couldNotCheckForUpdates =>
      'Зараз немагчыма праверыць наяўнасць абнаўленняў.';

  @override
  String get noCompatibleUpdate =>
      'Для гэтай платформы не знойдзены сумяшчальны пакет абнаўленняў.';

  @override
  String get updateChecksNotSupported =>
      'Праверкі абнаўленняў не падтрымліваюцца на гэтай платформе.';

  @override
  String get updateNotificationsDisabled =>
      'Апавяшчэнні аб абнаўленнях адключаны.';

  @override
  String get pleaseWaitBeforeChecking => 'Пачакайце перад паўторнай праверкай.';

  @override
  String get latestUpdateAlreadyShown =>
      'Апошняе абнаўленне ўжо было паказана.';

  @override
  String get updateAvailable => 'Абнаўленне даступна.';

  @override
  String updateAvailableVersion(String version) {
    return 'Абнаўленне даступна: v$version';
  }

  @override
  String get updateNotifications => 'Апавяшчэнні аб абнаўленні';

  @override
  String get showWhenUpdatesAvailable => 'Паказаць, калі абнаўленні даступныя';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Даступны';
  }

  @override
  String get readReleaseNotes => 'Прачытайце заўвагі да выпуску';

  @override
  String get downloadingUpdate => 'Спампоўка абнаўлення...';

  @override
  String get updateDownloadFailed =>
      'Памылка спампоўкі абнаўлення. Калі ласка, паспрабуйце яшчэ раз.';

  @override
  String get openReleasesPage => 'Адкрыць старонку выпускаў';

  @override
  String get navigation => 'Навігацыя';

  @override
  String get watchedIndicatorsBackdrops => 'Глядзелі індыкатары, заднікі';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Колер фокусу, назіраныя індыкатары, фоны';

  @override
  String get navbarStyleToolbarAppearance =>
      'Стыль панэлі навігацыі, кнопкі панэлі інструментаў, знешні выгляд';

  @override
  String get reorderToggleHomeRows =>
      'Змяніць парадак і пераключыць хатнія радкі';

  @override
  String get featuredContentAppearance => 'Рэкамендаваны змест, знешні выгляд';

  @override
  String get posterSizeImageTypeFolderView =>
      'Памер плаката, тып выявы, выгляд папкі';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB і крыніцы рэйтынгаў';

  @override
  String get storageLimit => 'Ліміт захоўвання';

  @override
  String get noLimit => 'Няма абмежаванняў';

  @override
  String gbValue(String value) {
    return '$value ГБ';
  }

  @override
  String mbValue(int value) {
    return '$value МБ';
  }

  @override
  String get imageCacheLimit => 'Ліміт кэшу відарысаў';

  @override
  String get clearImageCache => 'Ачысціць кэш відарысаў';

  @override
  String get imageCacheCleared => 'Кэш відарысаў ачышчаны';

  @override
  String get clear => 'Ачысціць';

  @override
  String get browse => 'Праглядзіце';

  @override
  String get seerr => 'Адкрыйце для сябе';

  @override
  String get noResults => 'Няма вынікаў';

  @override
  String get seerrAvailableStatus => 'Даступны';

  @override
  String get seerrRequestedStatus => 'Запытаны';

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
    return 'Спампоўванне · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Імпартаванне';

  @override
  String itemsCount(int count) {
    return '$count Элементы';
  }

  @override
  String get seerrSettings => 'Налады «Адкрыйце для сябе»';

  @override
  String get requestMore => 'Запытаць больш';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Запыт';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Адмяніць запыт';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Гуляць у Moon TV';

  @override
  String requestedByName(String name) {
    return 'Запытаў $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Ухваліць';

  @override
  String get declineAction => 'адмовіцца';

  @override
  String get similar => 'Падобныя';

  @override
  String get recommendations => 'Рэкамендацыі';

  @override
  String cancelRequestForTitle(String title) {
    return 'Адмяніць запыт на \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Скасаваць запыты $count для «$title»?';
  }

  @override
  String get keep => 'Трымайце';

  @override
  String get itemNotFoundInLibrary =>
      'Элемент не знойдзены ў вашай бібліятэцы Moon TV';

  @override
  String get errorSearchingLibrary => 'Памылка пошуку ў бібліятэцы';

  @override
  String budgetAmount(String amount) {
    return 'Бюджэт: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Даход: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Запыт $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Адправіць запыт';

  @override
  String get allSeasons => 'Усе сезоны';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Дадатковыя параметры';

  @override
  String get noServiceServersConfigured => 'Серверы службы не настроены';

  @override
  String get server => 'Сервер';

  @override
  String get qualityProfile => 'Профіль якасці';

  @override
  String get rootFolder => 'Каранёвая тэчка';

  @override
  String get showMore => 'Паказаць больш';

  @override
  String get appearances => 'Ролі';

  @override
  String get crewSection => 'Экіпаж';

  @override
  String ageValue(int age) {
    return 'узрост $age';
  }

  @override
  String get noRequests => 'Запытаў няма';

  @override
  String get pendingStatus => 'У чаканні';

  @override
  String get declinedStatus => 'Адхілена';

  @override
  String get partiallyAvailable => 'Часткова даступны';

  @override
  String get downloadingStatus => 'Ідзе загрузка';

  @override
  String get approvedStatus => 'Зацверджаны';

  @override
  String get notRequestedStatus => 'Не запытаны';

  @override
  String get blocklistedStatus => 'Заблакіраваны';

  @override
  String get deletedStatus => 'Выдалены';

  @override
  String get failedStatus => 'Не ўдалося';

  @override
  String get processingStatus => 'Апрацоўка';

  @override
  String modifiedByName(String name) {
    return 'Зменена: $name';
  }

  @override
  String get completedStatus => 'Завершана';

  @override
  String get requestErrorDuplicate => 'Гэтая назва ўжо запытана';

  @override
  String get requestErrorQuota => 'Дасягнуты ліміт запытаў';

  @override
  String get requestErrorBlocklisted => 'Гэтая назва ў чорным спісе';

  @override
  String get requestErrorNoSeasons => 'Не засталося сезонаў для запыту';

  @override
  String get requestErrorPermission => 'У вас няма дазволу на гэты запыт';

  @override
  String get seerrRequestsTitle => 'Запыты';

  @override
  String get seerrIssuesTitle => 'Праблемы';

  @override
  String get sortNewest => 'Найноўшыя';

  @override
  String get sortLastModified => 'Апошнія змены';

  @override
  String get noIssues => 'Няма праблем';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Засталося $remaining з $limit запытаў на фільмы';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Засталося $remaining з $limit запытаў на сезоны';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Уваходзіць у $name';
  }

  @override
  String get viewCollection => 'Адкрыць калекцыю';

  @override
  String get requestCollection => 'Запытаць калекцыю';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total фільмаў · $available даступна';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Запытаць $count фільмаў';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Запыт $current з $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Запытана $count фільмаў';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Запытана $ok з $total фільмаў';
  }

  @override
  String get collectionAllRequested => 'Усе фільмы ўжо даступныя або запытаныя';

  @override
  String get reportIssue => 'Паведаміць пра праблему';

  @override
  String get issueTypeVideo => 'Відэа';

  @override
  String get issueTypeAudio => 'Аўдыё';

  @override
  String get whatsWrong => 'Што не так?';

  @override
  String get allEpisodes => 'Усе эпізоды';

  @override
  String get episode => 'Эпізод';

  @override
  String get openStatus => 'Адкрыта';

  @override
  String get resolvedStatus => 'Вырашана';

  @override
  String get resolveAction => 'Вырашыць';

  @override
  String get reopenAction => 'Адкрыць зноў';

  @override
  String reportedByName(String name) {
    return 'Паведаміў $name';
  }

  @override
  String commentsCount(int count) {
    return '$count каментарыяў';
  }

  @override
  String get addComment => 'Дадаць каментарый';

  @override
  String get deleteIssueConfirm => 'Выдаліць гэтую праблему?';

  @override
  String get submitReport => 'Адправіць паведамленне';

  @override
  String get tmdbScore => 'Ацэнка TMDB';

  @override
  String get releaseDateLabel => 'Дата выпуску';

  @override
  String get firstAirDateLabel => 'Дата першага эфіру';

  @override
  String get revenueLabel => 'даход';

  @override
  String get runtimeLabel => 'Час выканання';

  @override
  String get budgetLabel => 'Бюджэт';

  @override
  String get originalLanguageLabel => 'Мова арыгінала';

  @override
  String get seasonsLabel => 'Сезоны';

  @override
  String get episodesLabel => 'Эпізоды';

  @override
  String get access => 'Доступ';

  @override
  String get add => 'Дадаць';

  @override
  String get address => 'Адрас';

  @override
  String get analytics => 'Аналітыка';

  @override
  String get catalog => 'Каталог';

  @override
  String get content => 'Змест';

  @override
  String get copy => 'Копія';

  @override
  String get create => 'Ствараць';

  @override
  String get disable => 'Адключыць';

  @override
  String get done => 'Гатова';

  @override
  String get edit => 'Рэдагаваць';

  @override
  String get encoding => 'Кадзіроўка';

  @override
  String get error => 'Памылка';

  @override
  String get forward => 'Наперад';

  @override
  String get general => 'Агульныя';

  @override
  String get go => 'Ідзі';

  @override
  String get install => 'Усталяваць';

  @override
  String get installed => 'Усталяваны';

  @override
  String get interval => 'Інтэрвал';

  @override
  String get name => 'Імя';

  @override
  String get networking => 'Сеткавыя сувязі';

  @override
  String get next => 'Далей';

  @override
  String get path => 'шлях';

  @override
  String get paused => 'Прыпынена';

  @override
  String get permissions => 'Дазволы';

  @override
  String get play => 'Прайграць';

  @override
  String get pause => 'Паўза';

  @override
  String get processing => 'Апрацоўка';

  @override
  String get profile => 'Профіль';

  @override
  String get provider => 'Правайдэр';

  @override
  String get refresh => 'Абнавіць';

  @override
  String get remote => 'Пульт';

  @override
  String get rename => 'Перайменаваць';

  @override
  String get revoke => 'Адклікаць';

  @override
  String get role => 'Роля';

  @override
  String get root => 'Корань';

  @override
  String get run => 'Бегчы';

  @override
  String get search => 'Пошук';

  @override
  String get select => 'Выберыце';

  @override
  String get send => 'Адправіць';

  @override
  String get sessions => 'Сесіі';

  @override
  String get set => 'Набор';

  @override
  String get status => 'Статус';

  @override
  String get stop => 'Спыніць';

  @override
  String get streaming => 'Паток';

  @override
  String get time => 'Час';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Выдаліць';

  @override
  String get up => 'Уверх';

  @override
  String get update => 'Абнаўленне';

  @override
  String get upload => 'Загрузіць';

  @override
  String get unmute => 'Уключыць гук';

  @override
  String get mute => 'Без гуку';

  @override
  String get branding => 'Брэндынг';

  @override
  String get adminDrawerDashboard => 'Прыборная панэль';

  @override
  String get adminDrawerAnalytics => 'Аналітыка';

  @override
  String get adminDrawerSettings => 'Налады';

  @override
  String get adminDrawerBranding => 'Брэндынг';

  @override
  String get adminDrawerUsers => 'Карыстальнікі';

  @override
  String get adminDrawerLibraries => 'Бібліятэкі';

  @override
  String get adminDrawerDisplay => 'Адлюстраванне';

  @override
  String get adminDrawerMetadata => 'Метаданыя';

  @override
  String get adminDrawerNfo => 'Налады NFO';

  @override
  String get adminDrawerTranscoding => 'Перакадзіроўка';

  @override
  String get adminDrawerResume => 'Працягнуць';

  @override
  String get adminDrawerStreaming => 'Паток';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'прылады';

  @override
  String get adminDrawerActivity => 'актыўнасць';

  @override
  String get adminDrawerNetworking => 'Сеткавыя сувязі';

  @override
  String get adminDrawerApiKeys => 'Ключы API';

  @override
  String get adminDrawerBackups => 'Рэзервовыя копіі';

  @override
  String get adminDrawerLogs => 'Лагі';

  @override
  String get adminDrawerScheduledTasks => 'Запланаваныя заданні';

  @override
  String get adminDrawerPlugins => 'Убудовы';

  @override
  String get adminDrawerRepositories => 'Сховішчы';

  @override
  String get adminDrawerLiveTv => 'Жывое тэлебачанне';

  @override
  String get adminExitTooltip => 'Выйсці з адміністратара';

  @override
  String get adminDashboardLoadFailed =>
      'Не ўдалося загрузіць прыборную панэль';

  @override
  String get adminMediaOverview => 'Агляд СМІ';

  @override
  String get adminMediaTotalsError =>
      'Немагчыма загрузіць агульныя вынікі мультымедыя сервера.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Кароткае чытанне таго, колькі кантэнту знаходзіцца на гэтым серверы.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Даступныя абнаўленні плагінаў: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Убудовы, якія патрабуюць перазапуску: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Няўдалыя запланаваныя задачы: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Апошнія запісы папярэджанняў/памылак: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Распаўсюджванне СМІ';

  @override
  String get analyticsVideoCodecs => 'Відэа кодэкі';

  @override
  String get analyticsAudioCodecs => 'Аўдыё кодэкі';

  @override
  String get analyticsContainers => 'Кантэйнеры';

  @override
  String get analyticsTopGenres => 'Лепшыя жанры';

  @override
  String get analyticsReleaseYears => 'Гады выпуску';

  @override
  String get analyticsContentRatings => 'Рэйтынгі кантэнту';

  @override
  String get analyticsRuntimeBuckets => 'Кашыны часу выканання';

  @override
  String get analyticsFileFormats => 'Фарматы файлаў';

  @override
  String get analyticsNoData => 'Няма даступных даных.';

  @override
  String get adminServerInfo => 'Інфармацыя аб серверы';

  @override
  String get adminRestartPending => 'Чакаецца перазапуск';

  @override
  String get adminServerPaths => 'Шляхі да сервера';

  @override
  String get adminServerActions => 'Дзеянні сервера';

  @override
  String get adminRestartServer => 'Перазапусціце сервер';

  @override
  String get adminShutdownServer => 'Выключэнне сервера';

  @override
  String get adminScanLibraries => 'Бібліятэкі сканавання';

  @override
  String get adminLibraryScanStarted => 'Пачата сканаванне бібліятэкі';

  @override
  String errorGeneric(String error) {
    return 'Памылка: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Ідзе перазагрузка сервера';

  @override
  String get adminServerRebootMessage =>
      'Ідзе перазагрузка сервера, перазапусціце Moon TV';

  @override
  String get adminActiveSessions => 'Актыўныя сеансы';

  @override
  String get adminSessionsLoadFailed => 'Не ўдалося загрузіць сеансы';

  @override
  String get adminNoActiveSessions => 'Няма актыўных сеансаў';

  @override
  String get adminRecentActivity => 'Апошнія дзеянні';

  @override
  String get adminNoRecentActivity => 'Няма апошніх дзеянняў';

  @override
  String adminCommandFailed(String error) {
    return 'Збой каманды: $error';
  }

  @override
  String get adminSendMessage => 'Адправіць паведамленне';

  @override
  String get adminMessageTextHint => 'Тэкст паведамлення';

  @override
  String get adminSetVolume => 'Усталюйце гучнасць';

  @override
  String get sessionPrev => 'Папярэд';

  @override
  String get sessionRewind => 'Перамотка назад';

  @override
  String get sessionForward => 'Наперад';

  @override
  String get sessionNext => 'Далей';

  @override
  String get sessionVolumeDown => 'Том -';

  @override
  String get sessionVolumeUp => 'Аб\'ём +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Зараз іграе';

  @override
  String get volume => 'Гучнасць';

  @override
  String get actions => 'Дзеянні';

  @override
  String get videoCodec => 'Відэа кодэк';

  @override
  String get audioCodec => 'Аўдыё кодэк';

  @override
  String get hwAccel => 'Апаратнае паскарэнне';

  @override
  String get completion => 'Завяршэнне';

  @override
  String get direct => 'Прамая';

  @override
  String get adminDisconnect => 'Адключыцца';

  @override
  String get failedToLoad => 'Не ўдалося загрузіць';

  @override
  String get adminClearDates => 'Выразныя даты';

  @override
  String get adminActivitySeverityAll => 'Усе ўзроўні';

  @override
  String get adminActivityDateRange => 'Дыяпазон дат';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Не ўдалося загрузіць журнал актыўнасці: $error';
  }

  @override
  String get adminNoActivityEntries => 'Няма запісаў аб дзейнасці';

  @override
  String get adminEditDeviceName => 'Рэдагаваць назву прылады';

  @override
  String get adminCustomName => 'Карыстальніцкае імя';

  @override
  String get adminDeviceNameUpdated => 'Назва прылады абноўлена';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Не ўдалося абнавіць прыладу: $error';
  }

  @override
  String get adminDeleteDevice => 'Выдаліць прыладу';

  @override
  String get adminDeviceDeleted => 'Прылада выдалена';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Не ўдалося выдаліць прыладу: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Выдаліць прыладу «$name»? Карыстальніку спатрэбіцца ўвайсці зноў на гэтай прыладзе.';
  }

  @override
  String get adminDeleteAllDevices => 'Выдаліць усе прылады';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Выдаліць $count прылад? Закранутым карыстальнікам спатрэбіцца ўвайсці зноў. Вашай бягучай прылады гэта не тычыцца.';
  }

  @override
  String get adminDevicesDeletedAll => 'Прылады выдалены';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Некаторыя прылады выдалены; $count выдаліць не ўдалося.';
  }

  @override
  String get adminDevicesLoadFailed => 'Не ўдалося загрузіць прылады';

  @override
  String get adminSearchDevices => 'Пошук прылад';

  @override
  String get adminThisDevice => 'Гэта прылада';

  @override
  String get adminEditName => 'Рэдагаваць імя';

  @override
  String get adminLibrariesLoadFailed => 'Не ўдалося загрузіць бібліятэкі';

  @override
  String get adminNoLibraries => 'Бібліятэкі не настроены';

  @override
  String get adminScanAllLibraries => 'Сканаваць усе бібліятэкі';

  @override
  String get adminAddLibrary => 'Дадаць бібліятэку';

  @override
  String adminScanFailed(String error) {
    return 'Не ўдалося пачаць сканаванне: $error';
  }

  @override
  String get adminRenameLibrary => 'Перайменаваць бібліятэку';

  @override
  String get adminNewName => 'Новая назва';

  @override
  String adminLibraryRenamed(String name) {
    return 'Бібліятэка перайменавана ў \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Не ўдалося перайменаваць: $error';
  }

  @override
  String get adminDeleteLibrary => 'Выдаліць бібліятэку';

  @override
  String adminLibraryDeleted(String name) {
    return 'Бібліятэка \"$name\" выдалена';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Не ўдалося выдаліць бібліятэку: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Не ўдалося дадаць шлях: $error';
  }

  @override
  String get adminRemovePath => 'Выдаліць шлях';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Выдаліць \"$path\" з гэтай бібліятэкі?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Не ўдалося выдаліць шлях: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Параметры бібліятэкі захаваны';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Не ўдалося захаваць параметры: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Не ўдалося загрузіць бібліятэку';

  @override
  String get adminNoMediaPaths => 'Шляхі носьбітаў не настроены';

  @override
  String get adminAddPath => 'Дадаць шлях';

  @override
  String get adminBrowseFilesystem => 'Агляд файлавай сістэмы сервера:';

  @override
  String get adminSaveOptions => 'Параметры захавання';

  @override
  String get adminPreferredMetadataLanguage => 'Пераважная мова метададзеных';

  @override
  String get adminMetadataLanguageHint => 'напр. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Метададзеныя код краіны';

  @override
  String get adminMetadataCountryHint => 'напр. ЗША, Германія, Францыя';

  @override
  String get adminLibraryTabPaths => 'Шляхі';

  @override
  String get adminLibraryTabOptions => 'Параметры';

  @override
  String get adminLibraryTabDownloaders => 'Спампоўшчыкі';

  @override
  String get adminLibMetadataSavers => 'Захавальнікі метаданых';

  @override
  String get adminLibSubtitleDownloaders => 'Спампоўшчыкі субтытраў';

  @override
  String get adminLibLyricDownloaders => 'Спампоўшчыкі тэкстаў песень';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Спампоўшчыкі метаданых: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Крыніцы відарысаў: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Гэты сервер не прапануе спампоўшчыкаў для гэтага тыпу бібліятэкі.';

  @override
  String get adminLibrarySectionGeneral => 'Агульныя';

  @override
  String get adminLibrarySectionMetadata => 'Метаданыя';

  @override
  String get adminLibrarySectionEmbedded => 'Убудаваныя звесткі';

  @override
  String get adminLibrarySectionSubtitles => 'Субтытры';

  @override
  String get adminLibrarySectionImages => 'Відарысы';

  @override
  String get adminLibrarySectionSeries => 'Серыялы';

  @override
  String get adminLibrarySectionMusic => 'Музыка';

  @override
  String get adminLibrarySectionMovies => 'Фільмы';

  @override
  String get adminLibRealtimeMonitor => 'Уключыць маніторынг у рэальным часе';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Выяўляць змены файлаў і апрацоўваць іх аўтаматычна.';

  @override
  String get adminLibArchiveMediaFiles => 'Лічыць архівы медыяфайламі';

  @override
  String get adminLibEnablePhotos => 'Паказваць фота';

  @override
  String get adminLibSaveLocalMetadata => 'Захоўваць ілюстрацыі ў медыяпапках';

  @override
  String get adminLibRefreshInterval => 'Аўтаматычнае абнаўленне метаданых';

  @override
  String get adminLibRefreshNever => 'Ніколі';

  @override
  String get adminLibDefault => 'Стандартна';

  @override
  String get adminLibDisplayTitle => 'Адлюстраванне';

  @override
  String get adminLibDisplaySection => 'Адлюстраванне бібліятэкі';

  @override
  String get adminLibFolderView =>
      'Паказваць выгляд папак для звычайных медыяпапак';

  @override
  String get adminLibSpecialsInSeasons =>
      'Паказваць спецвыпускі ў сезонах, дзе яны выйшлі';

  @override
  String get adminLibGroupMovies => 'Групаваць фільмы ў калекцыі';

  @override
  String get adminLibGroupShows => 'Групаваць серыялы ў калекцыі';

  @override
  String get adminLibExternalSuggestions =>
      'Паказваць знешняе змесціва ў прапановах';

  @override
  String get adminLibDateAddedSection => 'Паводзіны даты дадання';

  @override
  String get adminLibDateAddedLabel => 'Браць дату дадання з';

  @override
  String get adminLibDateAddedImport => 'Дата сканавання ў бібліятэку';

  @override
  String get adminLibDateAddedFile => 'Дата стварэння файла';

  @override
  String get adminLibMetadataTitle => 'Метаданыя і відарысы';

  @override
  String get adminLibMetadataLangSection => 'Пажаданая мова метаданых';

  @override
  String get adminLibChaptersSection => 'Раздзелы';

  @override
  String get adminLibDummyChapterDuration =>
      'Працягласць фіктыўнага раздзела (секунды)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Даўжыня раздзелаў, якія ствараюцца для медыя без іх. Задайце 0, каб адключыць.';

  @override
  String get adminLibChapterImageResolution =>
      'Раздзяляльнасць відарысаў раздзелаў';

  @override
  String get adminLibNfoTitle => 'Налады NFO';

  @override
  String get adminLibNfoHelp =>
      'Метаданыя NFO сумяшчальныя з Kodi і падобнымі кліентамі. Налады прымяняюцца да ўсіх бібліятэк, якія захоўваюць метаданыя NFO.';

  @override
  String get adminLibKodiUser =>
      'Карыстальнік, чые звесткі пра прагляд захоўваюцца ў файлах NFO';

  @override
  String get adminLibSaveImagePaths => 'Захоўваць шляхі відарысаў у файлах NFO';

  @override
  String get adminLibPathSubstitution =>
      'Уключыць падмену шляхоў для відарысаў NFO';

  @override
  String get adminLibExtraThumbs =>
      'Капіраваць відарысы extrafanart у папку extrathumbs';

  @override
  String get adminLibNone => 'Няма';

  @override
  String adminLibRefreshDays(int days) {
    return '$days дзён';
  }

  @override
  String get adminLibEmbeddedTitles => 'Выкарыстоўваць убудаваныя назвы';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Выкарыстоўваць убудаваныя назвы для дадаткаў';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Выкарыстоўваць убудаваныя звесткі пра эпізоды';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Дазволіць убудаваныя субтытры';

  @override
  String get adminLibEmbeddedAllowAll => 'Дазволіць усе';

  @override
  String get adminLibEmbeddedAllowText => 'Толькі тэкставыя';

  @override
  String get adminLibEmbeddedAllowImage => 'Толькі відарысы';

  @override
  String get adminLibEmbeddedAllowNone => 'Няма';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Прапускаць спампоўку, калі ёсць убудаваныя субтытры';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Прапускаць спампоўку, калі аўдыядарожка адпавядае мове спампоўкі';

  @override
  String get adminLibRequirePerfectMatch =>
      'Патрабаваць дакладнае супадзенне субтытраў';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Захоўваць субтытры ў медыяпапках';

  @override
  String get adminLibChapterImageExtraction => 'Здабываць відарысы раздзелаў';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Здабываць відарысы раздзелаў падчас сканавання бібліятэкі';

  @override
  String get adminLibTrickplayExtraction =>
      'Уключыць здабыванне відарысаў trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Здабываць відарысы trickplay падчас сканавання бібліятэкі';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Захоўваць відарысы trickplay у медыяпапках';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Аўтаматычна аб\'ядноўваць серыялы, размеркаваныя па некалькіх папках';

  @override
  String get adminLibSeasonZeroName => 'Назва нулявога сезона';

  @override
  String get adminLibLufsScan =>
      'Уключыць сканаванне LUFS для нармалізацыі гуку';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Аддаваць перавагу нестандартнаму тэгу выканаўцаў';

  @override
  String get adminLibAutoAddToCollection =>
      'Аўтаматычна дадаваць фільмы ў калекцыі';

  @override
  String get adminLibraryNameRequired => 'Увядзіце назву бібліятэкі';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Не ўдалося стварыць бібліятэку: $error';
  }

  @override
  String get adminLibraryName => 'Назва бібліятэкі';

  @override
  String get adminSelectedPaths => 'Выбраныя шляхі:';

  @override
  String get adminNoPathsAdded => 'Шляхі не дададзены (можна дадаць пазней)';

  @override
  String get adminCreateLibrary => 'Стварыць бібліятэку';

  @override
  String get paths => 'Шляхі:';

  @override
  String get adminDisableUser => 'Адключыць карыстальніка';

  @override
  String get adminEnableUser => 'Уключыць карыстальніка';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Адключыць $name? Яны не змогуць увайсці.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Уключыць $name? Яны змогуць увайсці зноў.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Карыстальнік \"$name\" адключаны';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Карыстальнік \"$name\" уключаны';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Не ўдалося абнавіць палітыку карыстальніка: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Не ўдалося загрузіць карыстальнікаў';

  @override
  String get adminSearchUsers => 'Пошук карыстальнікаў';

  @override
  String get adminEditUser => 'Рэдагаваць карыстальніка';

  @override
  String get adminAddUser => 'Дадаць карыстальніка';

  @override
  String adminUserCreateFailed(String error) {
    return 'Не ўдалося стварыць карыстальніка: $error';
  }

  @override
  String get adminCreateUser => 'Стварыць карыстальніка';

  @override
  String get adminPasswordOptional => 'Пароль (неабавязкова)';

  @override
  String get adminUsernameRequired => 'Імя карыстальніка не можа быць пустым';

  @override
  String get adminNoProfileChanges => 'Няма змяненняў профілю для захавання';

  @override
  String get adminProfileSaved => 'Профіль захаваны';

  @override
  String adminSaveFailed(String error) {
    return 'Не ўдалося захаваць: $error';
  }

  @override
  String get adminPermissionsSaved => 'Дазволы захаваны';

  @override
  String get adminPasswordsMismatch => 'Паролі не супадаюць';

  @override
  String adminFailed(String error) {
    return 'Збой: $error';
  }

  @override
  String get adminUserLoadFailed => 'Не ўдалося загрузіць карыстальніка';

  @override
  String get adminBackToUsers => 'Вярнуцца да карыстальнікаў';

  @override
  String get adminSaveProfile => 'Захаваць профіль';

  @override
  String get adminDeleteUser => 'Выдаліць карыстальніка';

  @override
  String get admin => 'Адмін';

  @override
  String get adminFullAccessWarning =>
      'Адміністратары маюць поўны доступ да сервера. Грант з асцярожнасцю.';

  @override
  String get administrator => 'Адміністратар';

  @override
  String get adminHiddenUser => 'Схаваны карыстальнік';

  @override
  String get disabled => 'Адключана';

  @override
  String get adminAllowMediaPlayback => 'Дазволіць прайграванне мультымедыя';

  @override
  String get adminAllowAudioTranscoding => 'Дазволіць перакадзіраванне аўдыя';

  @override
  String get adminAllowVideoTranscoding => 'Дазволіць перакадзіраванне відэа';

  @override
  String get adminAllowRemuxing => 'Дазволіць рэмуксінг';

  @override
  String get adminForceRemoteTranscoding =>
      'Прымусовае перакадзіраванне аддаленай крыніцы';

  @override
  String get adminAllowContentDeletion => 'Дазволіць выдаленне кантэнту';

  @override
  String get adminAllowContentDownloading => 'Дазволіць спампоўку кантэнту';

  @override
  String get adminAllowPublicSharing => 'Дазволіць публічны доступ';

  @override
  String get adminAllowRemoteControl =>
      'Дазволіць дыстанцыйнае кіраванне іншымі карыстальнікамі';

  @override
  String get adminAllowSharedDeviceControl =>
      'Дазволіць агульнае кіраванне прыладай';

  @override
  String get adminAllowRemoteAccess => 'Дазволіць аддалены доступ';

  @override
  String get adminRemoteBitrateLimit =>
      'Ліміт бітрэйту аддаленага кліента (біт/с)';

  @override
  String get adminLeaveEmptyNoLimit =>
      'Пакіньце пустым, каб не было абмежаванняў';

  @override
  String get adminMaxActiveSessions => 'Максімальная колькасць актыўных сесій';

  @override
  String get adminAllowLiveTvAccess => 'Дазволіць доступ да ТБ у прамым эфіры';

  @override
  String get adminAllowLiveTvManagement =>
      'Дазволіць кіраванне ТБ у прамым эфіры';

  @override
  String get adminAllowCollectionManagement => 'Дазволіць кіраванне калекцыяй';

  @override
  String get adminAllowSubtitleManagement => 'Дазволіць кіраванне субтытрамі';

  @override
  String get adminAllowLyricManagement => 'Дазволіць кіраванне тэкстамі';

  @override
  String get adminSavePermissions => 'Захаваць дазволы';

  @override
  String get adminEnableAllLibraryAccess =>
      'Дазволіць доступ да ўсіх бібліятэк';

  @override
  String get adminSaveAccess => 'Захаваць доступ';

  @override
  String get adminChangePassword => 'Змяніць пароль';

  @override
  String get adminNewPassword => 'Новы пароль';

  @override
  String get adminConfirmPassword => 'Пацвердзіце пароль';

  @override
  String get adminSetPassword => 'Усталюйце пароль';

  @override
  String get adminResetPassword => 'Скінуць пароль';

  @override
  String get adminPasswordReset => 'Скід пароля';

  @override
  String get adminPasswordUpdated => 'Пароль абноўлены';

  @override
  String get adminUserSettings => 'Налады карыстальніка';

  @override
  String get adminLibraryAccess => 'Доступ да бібліятэкі';

  @override
  String get adminDeviceAndChannelAccess => 'Доступ да прылады і канала';

  @override
  String get adminEnableAllDevices => 'Уключыць доступ да ўсіх прылад';

  @override
  String get adminEnableAllChannels => 'Уключыць доступ да ўсіх каналаў';

  @override
  String get adminParentalControl => 'Бацькоўскі кантроль';

  @override
  String get adminMaxParentalRating =>
      'Максімальны дазволены ўзроставы рэйтынг';

  @override
  String get adminMaxParentalRatingHint =>
      'Змесціва з вышэйшым рэйтынгам будзе схавана ад гэтага карыстальніка.';

  @override
  String get adminParentalRatingNone => 'Няма';

  @override
  String get adminBlockUnratedItems =>
      'Блакаваць элементы без рэйтынгу або з нераспазнаным рэйтынгам';

  @override
  String get adminUnratedBook => 'Кнігі';

  @override
  String get adminUnratedChannelContent => 'Каналы';

  @override
  String get adminUnratedLiveTvChannel => 'Жывое тэлебачанне';

  @override
  String get adminUnratedMovie => 'Фільмы';

  @override
  String get adminUnratedMusic => 'Музыка';

  @override
  String get adminUnratedTrailer => 'Трэйлеры';

  @override
  String get adminUnratedSeries => 'Серыялы';

  @override
  String get adminAccessSchedules => 'Расклады доступу';

  @override
  String get adminAccessSchedulesHint =>
      'Дазваляць доступ толькі ў пазначаны ніжэй час. Калі расклад не зададзены, доступ дазволены цэлы дзень.';

  @override
  String get adminAddSchedule => 'Дадаць расклад';

  @override
  String get adminScheduleDay => 'Дзень';

  @override
  String get adminScheduleStart => 'Пачатак';

  @override
  String get adminScheduleEnd => 'Канец';

  @override
  String get adminDayEveryday => 'Кожны дзень';

  @override
  String get adminDayWeekday => 'Будні дзень';

  @override
  String get adminDayWeekend => 'Выхадныя';

  @override
  String get adminDaySunday => 'Нядзеля';

  @override
  String get adminDayMonday => 'Панядзелак';

  @override
  String get adminDayTuesday => 'Аўторак';

  @override
  String get adminDayWednesday => 'Серада';

  @override
  String get adminDayThursday => 'Чацвер';

  @override
  String get adminDayFriday => 'Пятніца';

  @override
  String get adminDaySaturday => 'Субота';

  @override
  String get adminAllowedTags => 'Дазволеныя тэгі';

  @override
  String get adminAllowedTagsHint =>
      'Паказваецца толькі змесціва з гэтымі тэгамі. Пакіньце пустым, каб дазволіць усё.';

  @override
  String get adminBlockedTags => 'Заблакаваныя тэгі';

  @override
  String get adminBlockedTagsHint =>
      'Змесціва з гэтымі тэгамі схавана ад гэтага карыстальніка.';

  @override
  String get adminAddTag => 'Дадаць тэг';

  @override
  String get adminEnabledDevices => 'Уключаныя прылады';

  @override
  String get adminEnabledChannels => 'Уключаныя каналы';

  @override
  String get adminAuthProvider => 'Пастаўшчык аўтэнтыфікацыі';

  @override
  String get adminPasswordResetProvider => 'Пастаўшчык скіду пароля';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Максімум няўдалых спроб уваходу да блакіроўкі';

  @override
  String get adminLoginAttemptsHint =>
      'Задайце 0 для стандартнага значэння або -1, каб адключыць блакіроўку.';

  @override
  String get adminSyncPlayAccess => 'Доступ да SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Дазволіць ствараць групы і далучацца да іх';

  @override
  String get adminSyncPlayJoin => 'Дазволіць далучацца да груп';

  @override
  String get adminSyncPlayNone => 'Няма доступу';

  @override
  String get adminContentDeletionFolders => 'Дазволіць выдаленне змесціва з';

  @override
  String get adminResetPasswordWarning =>
      'Гэта выдаліць пароль. Карыстальнік зможа ўвайсці без пароля.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Сервер вярнуў HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Вы ўпэўнены, што хочаце выдаліць $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Карыстальнік \"$name\" выдалены';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Не ўдалося выдаліць карыстальніка: $error';
  }

  @override
  String get adminCreateApiKey => 'Стварыць ключ API';

  @override
  String get adminAppName => 'Назва праграмы';

  @override
  String get adminApiKeyCreated => 'Ключ API створаны';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Ключ створаны паспяхова. Сервер не вярнуў токен. Праверце ключы API сервера.';

  @override
  String get adminKeyCopied => 'Ключ скапіраваны ў буфер абмену';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Не ўдалося стварыць ключ: $error';
  }

  @override
  String get adminKeyTokenMissing => 'У адказе сервера адсутнічае токен ключа';

  @override
  String get adminRevokeApiKey => 'Адклікаць ключ API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Адклікаць ключ для $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Ключ API ануляваны';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Не ўдалося адклікаць ключ: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Не ўдалося загрузіць ключы API';

  @override
  String get adminApiKeysTitle => 'Ключы API';

  @override
  String get adminCreateKey => 'Стварыць ключ';

  @override
  String get adminNoApiKeys => 'Ключы API не знойдзены';

  @override
  String get adminUnknownApp => 'Невядомая праграма';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Маркер: $token\\nСтвораны: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Стварыць рэзервовую копію';

  @override
  String get adminBackupInclude => 'Выберыце, што ўключыць у рэзервовую копію.';

  @override
  String get adminBackupDatabase => 'База даных';

  @override
  String get adminBackupDatabaseAlways => 'Уключаецца заўсёды';

  @override
  String get adminBackupMetadata => 'Метаданыя';

  @override
  String get adminBackupSubtitles => 'Субтытры';

  @override
  String get adminBackupTrickplay => 'Відарысы Trickplay';

  @override
  String get adminCreatingBackup => 'Стварэнне рэзервовай копіі...';

  @override
  String get adminBackupCreated => 'Рэзервовае капіраванне паспяхова створана';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Не ўдалося стварыць рэзервовую копію: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Рэзервовы шлях адсутнічае ў адказе сервера';

  @override
  String adminBackupManifest(String name) {
    return 'Маніфест: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Не ўдалося загрузіць маніфест: $error';
  }

  @override
  String get adminConfirmRestore => 'Пацвердзіце аднаўленне';

  @override
  String get adminRestoringBackup => 'Аднаўленне рэзервовай копіі...';

  @override
  String adminRestoreFailed(String error) {
    return 'Не ўдалося аднавіць рэзервовую копію: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Не ўдалося загрузіць рэзервовыя копіі';

  @override
  String get adminCreateBackup => 'Стварыць рэзервовую копію';

  @override
  String get adminNoBackups => 'Рэзервовыя копіі не знойдзены';

  @override
  String get adminViewDetails => 'Глядзець падрабязнасці';

  @override
  String get restore => 'Аднавіць';

  @override
  String get adminLogsLoadFailed => 'Не ўдалося загрузіць журналы сервера';

  @override
  String get adminNoLogFiles => 'Файлы часопісаў не знойдзены';

  @override
  String get adminLogCopied => 'Журнал скапіраваны ў буфер абмену';

  @override
  String get adminSaveLogFile => 'Захаваць файл журнала';

  @override
  String adminSavedTo(String path) {
    return 'Захавана ў $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Не ўдалося захаваць файл: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Не ўдалося загрузіць $fileName';
  }

  @override
  String get adminSearchInLog => 'Пошук у журнале';

  @override
  String get adminNoMatchingLines => 'Няма адпаведных радкоў';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Не ўдалося загрузіць задачы: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Запланаваных заданняў не знойдзена';

  @override
  String get adminNoTasksMatchFilter =>
      'Няма задач, якія адпавядаюць бягучаму фільтру';

  @override
  String adminTaskStartFailed(String error) {
    return 'Не ўдалося пачаць заданне: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Не ўдалося спыніць задачу: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Не ўдалося загрузіць задачу: $error';
  }

  @override
  String get adminRunNow => 'Бяжы зараз';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Не ўдалося выдаліць трыгер: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Не атрымалася дадаць трыгер: $error';
  }

  @override
  String get adminLastExecution => 'Апошняе пакаранне';

  @override
  String get adminTriggers => 'Трыгеры';

  @override
  String get adminAddTrigger => 'Дадаць трыгер';

  @override
  String get adminNoTriggers => 'Трыгеры не настроены';

  @override
  String get adminTriggerType => 'Тып трыгера';

  @override
  String get adminTimeLimit => 'Абмежаванне па часе (неабавязкова)';

  @override
  String get adminNoLimit => 'Няма абмежаванняў';

  @override
  String adminHours(String hours) {
    return '$hours гадзін(ы)';
  }

  @override
  String get adminDayOfWeek => 'Дзень тыдня';

  @override
  String get adminSearchPlugins => 'Пошук плагінаў...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Не ўдалося пераключыць плагін: $error';
  }

  @override
  String get adminUninstallPlugin => 'Выдаліць плагін';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Вы ўпэўнены, што хочаце выдаліць \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Не ўдалося выдаліць плагін: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Не ўдалося ўсталяваць пакет: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Не ўдалося ўсталяваць абнаўленне: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Не ўдалося загрузіць плагіны: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Няма плагінаў, якія адпавядаюць вашаму пошуку';

  @override
  String get adminNoPluginsInstalled => 'Убудоў не ўстаноўлена';

  @override
  String adminInstallUpdate(String version) {
    return 'Усталяваць абнаўленне (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Не ўдалося загрузіць каталог: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Няма пакетаў, якія адпавядаюць вашаму пошуку';

  @override
  String get adminNoPackagesAvailable => 'Няма даступных пакетаў';

  @override
  String get adminExperimentalIntegration => 'Эксперыментальная інтэграцыя';

  @override
  String get adminExperimentalWarning =>
      'Інтэграцыя налад плагіна ўсё яшчэ эксперыментальная. Некаторыя старонкі налад могуць адлюстроўвацца няправільна.';

  @override
  String get continueAction => 'Працягнуць';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" будзе выдалены пасля перазапуску сервера';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Не ўдалося выдаліць: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Абнаўленне \"$name\" да v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'Немагчыма адкрыць налады: адсутнічае маркер аўтарызацыі.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Не ўдалося загрузіць плагін: $error';
  }

  @override
  String get adminPluginNotFound => 'Плагін не знойдзены';

  @override
  String adminPluginVersion(String version) {
    return 'Версія $version';
  }

  @override
  String get adminEnablePlugin => 'Уключыць убудову';

  @override
  String get adminPluginSettingsPage => 'Старонка налад плагіна';

  @override
  String get adminRevisionHistory => 'Гісторыя версій';

  @override
  String get adminNoChangelog => 'Журнал змяненняў адсутнічае.';

  @override
  String get adminRemoveRepository => 'Выдаліць рэпазітар';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Вы ўпэўнены, што хочаце выдаліць \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Не ўдалося захаваць рэпазітары: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Не ўдалося загрузіць рэпазітары: $error';
  }

  @override
  String get adminRepositoryNameHint => 'напр. Jellyfin Стабільны';

  @override
  String get adminRepositoryUrl => 'URL рэпазітара';

  @override
  String get adminAddEntry => 'Дадаць запіс';

  @override
  String get adminInvalidUrl => 'Няправільны URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Немагчыма загрузіць налады плагіна: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Немагчыма адкрыць $uri';
  }

  @override
  String get adminOpenInBrowser => 'Адкрыць у браўзеры';

  @override
  String get adminOpenExternally => 'Адкрыты звонку';

  @override
  String get adminGeneralSettings => 'Агульныя налады';

  @override
  String get adminServerName => 'Імя сервера';

  @override
  String get adminPreferredMetadataCountry => 'Пераважная краіна метаданых';

  @override
  String get adminCachePath => 'Шлях кэша';

  @override
  String get adminMetadataPath => 'Шлях метаданых';

  @override
  String get adminLibraryScanConcurrency => 'Паралельнае сканаванне бібліятэкі';

  @override
  String get adminParallelImageEncodingLimit =>
      'Ліміт паралельнага кадавання выявы';

  @override
  String get adminSlowResponseThreshold => 'Парог павольнай рэакцыі (мс)';

  @override
  String get adminBrandingSaved => 'Налады брэндынгу захаваны';

  @override
  String get adminBrandingLoadFailed => 'Не ўдалося загрузіць налады брэндынгу';

  @override
  String get adminLoginDisclaimer => 'Адмова ад ўваходу';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML, які адлюстроўваецца пад формай уваходу';

  @override
  String get adminCustomCss => 'Карыстальніцкі CSS';

  @override
  String get adminCustomCssHint =>
      'Карыстальніцкі CSS, ужыты да вэб-інтэрфейсу';

  @override
  String get adminEnableSplashScreen => 'Уключыць застаўку';

  @override
  String get adminStreamingSaved => 'Налады патоку захаваны';

  @override
  String get adminStreamingLoadFailed =>
      'Не атрымалася загрузіць налады струменевай перадачы';

  @override
  String get adminStreamingDescription =>
      'Усталюйце глабальныя ліміты бітрэйту струменевай перадачы для аддаленых злучэнняў.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Ліміт бітрэйту аддаленага кліента (Мбіт/с)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Пакіньце пустым або 0 для неабмежаванага';

  @override
  String get adminPlaybackSaved => 'Налады прайгравання захаваны';

  @override
  String get adminPlaybackLoadFailed =>
      'Не ўдалося загрузіць налады прайгравання';

  @override
  String get adminPlaybackTranscoding => 'Прайграванне / перакадзіраванне';

  @override
  String get adminHardwareAcceleration => 'Апаратнае паскарэнне';

  @override
  String get adminVaapiDevice => 'Прылада VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Уключыць апаратнае кадзіраванне';

  @override
  String get adminEnableHardwareDecoding =>
      'Уключыць апаратнае дэкадаванне для:';

  @override
  String get adminEncodingThreads => 'Кадзіроўка нітак';

  @override
  String get adminAutomatic => '0 = аўтаматычны';

  @override
  String get adminTranscodingTempPath => 'Часовы шлях перакадзіравання';

  @override
  String get adminEnableFallbackFont => 'Уключыць рэзервовы шрыфт';

  @override
  String get adminFallbackFontPath => 'Шлях рэзервовага шрыфта';

  @override
  String get adminAllowSegmentDeletion => 'Дазволіць выдаленне сегмента';

  @override
  String get adminSegmentKeepSeconds => 'Працягласць сегмента (секунды)';

  @override
  String get adminThrottleBuffering => 'Буферызацыя дросельнай засланкі';

  @override
  String get adminTrickplaySaved => 'Налады Trickplay захаваны';

  @override
  String get adminTrickplayLoadFailed =>
      'Не ўдалося загрузіць налады trickplay';

  @override
  String get adminEnableHardwareAcceleration => 'Уключыць апаратнае паскарэнне';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Уключыць выманне толькі ключавых кадраў';

  @override
  String get adminKeyFrameSubtitle => 'Хутчэй, але з меншай дакладнасцю';

  @override
  String get adminScanBehavior => 'Паводзіны сканавання';

  @override
  String get adminProcessPriority => 'Прыярытэт працэсу';

  @override
  String get adminImageSettings => 'Налады выявы';

  @override
  String get adminIntervalMs => 'Інтэрвал (мс)';

  @override
  String get adminCaptureFrameSubtitle => 'Як часта здымаць кадры';

  @override
  String get adminWidthResolutions => 'Раздзяленні па шырыні';

  @override
  String get adminTileWidth => 'Шырыня пліткі';

  @override
  String get adminTileHeight => 'Вышыня пліткі';

  @override
  String get adminQualitySubtitle =>
      'Больш нізкія значэнні = лепшая якасць, большыя файлы';

  @override
  String get adminProcessThreads => 'Апрацаваць ніткі';

  @override
  String get adminResumeSaved => 'Налады рэзюмэ захаваны';

  @override
  String get adminResumeLoadFailed => 'Не ўдалося загрузіць налады рэзюмэ';

  @override
  String get adminResumeDescription =>
      'Наладзьце, калі змесціва павінна быць пазначана як прайгранае часткова або прайгранае цалкам.';

  @override
  String get adminMinResumePercentage => 'Мінімальны працэнт рэзюмэ';

  @override
  String get adminMinResumeSubtitle =>
      'Змесціва павінна быць прайграна пасля гэтага адсотка, каб захаваць прагрэс';

  @override
  String get adminMaxResumePercentage => 'Максімальны працэнт рэзюмэ';

  @override
  String get adminMaxResumeSubtitle =>
      'Кантэнт лічыцца цалкам прайграным пасля гэтага працэнта';

  @override
  String get adminMinResumeDuration =>
      'Мінімальная працягласць аднаўлення (секунды)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Элементы, карацейшыя за гэты, нельга аднавіць';

  @override
  String get audiobooks => 'Аўдыёкніжкі';

  @override
  String get adminMinAudiobookResume => 'Мінімальны працэнт рэзюмэ аўдыякніг';

  @override
  String get adminMaxAudiobookResume => 'Максімальны працэнт рэзюмэ аўдыякніг';

  @override
  String get adminNetworkingSaved =>
      'Налады сеткі захаваны. Можа спатрэбіцца перазапуск сервера.';

  @override
  String get adminNetworkingLoadFailed => 'Не ўдалося загрузіць налады сеткі';

  @override
  String get adminNetworkingWarning =>
      'Змены налад сеткі могуць запатрабаваць перазагрузкі сервера.';

  @override
  String get adminEnableRemoteAccess => 'Уключыць аддалены доступ';

  @override
  String get ports => 'Парты';

  @override
  String get adminHttpPort => 'Порт HTTP';

  @override
  String get adminHttpsPort => 'Порт HTTPS';

  @override
  String get adminPublicHttpsPort => 'Публічны порт HTTPS';

  @override
  String get adminBaseUrl => 'Базавы URL';

  @override
  String get adminBaseUrlHint => 'напр. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Уключыць HTTPS';

  @override
  String get adminLocalNetwork => 'Лакальная сетка';

  @override
  String get adminLocalNetworkAddresses => 'Адрасы лакальнай сеткі';

  @override
  String get adminKnownProxies => 'Вядомыя проксі';

  @override
  String get adminRemoteIpFilter => 'Аддалены IP-фільтр';

  @override
  String get adminRemoteIpFilterEntries => 'Аддалены IP-фільтр';

  @override
  String get adminCertificatePath => 'Шлях сертыфіката';

  @override
  String get whitelist => 'Белы спіс';

  @override
  String get blacklist => 'Чорны спіс';

  @override
  String get notSet => 'Не ўстаноўлена';

  @override
  String get adminMetadataSaved => 'Метададзеныя захаваны';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Не ўдалося загрузіць метаданыя: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Не ўдалося захаваць метаданыя: $error';
  }

  @override
  String get adminRefreshMetadata => 'Абнавіць метаданыя';

  @override
  String get recursive => 'Рэкурсіўны';

  @override
  String get adminReplaceAllMetadata => 'Замяніць усе метаданыя';

  @override
  String get adminReplaceAllImages => 'Замяніць усе выявы';

  @override
  String get adminMetadataRefreshRequested => 'Запытана абнаўленне метаданых';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Не ўдалося абнавіць метаданыя: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Аддаленых супадзенняў не знойдзена';

  @override
  String get adminRemoteResults => 'Аддаленыя вынікі';

  @override
  String get adminRemoteMetadataApplied => 'Ужытыя аддаленыя метаданыя';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Збой аддаленага пошуку: $error';
  }

  @override
  String get adminUpdateContentType => 'Абнавіць тып кантэнту';

  @override
  String get adminContentType => 'Тып кантэнту';

  @override
  String get adminContentTypeUpdated => 'Тып кантэнту абноўлены';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Не ўдалося абнавіць тып кантэнту: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Не ўдалося загрузіць рэдактар ​​метададзеных';

  @override
  String get adminNoPeopleEntries => 'Няма запісаў людзей';

  @override
  String get adminNoExternalIds => 'Няма даступных знешніх ідэнтыфікатараў';

  @override
  String adminImageUpdated(String imageType) {
    return 'Відарыс $imageType абноўлены';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Не ўдалося спампаваць выяву: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Фармат выявы не падтрымліваецца';

  @override
  String get adminImageReadFailed => 'Не ўдалося прачытаць выбраную выяву';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType выява запампавана';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Не ўдалося загрузіць выяву: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Выдаліць выяву $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Выява $imageType выдалена';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Не ўдалося выдаліць выяву: $error';
  }

  @override
  String get adminAllProviders => 'Усе правайдэры';

  @override
  String get adminNoRemoteImages => 'Аддаленыя выявы не знойдзены';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Памылка выяўлення цюнэра: $error';
  }

  @override
  String get adminAddTuner => 'Дадаць цюнэр';

  @override
  String get adminEditTuner => 'Змяніць цюнер';

  @override
  String get adminTunerTypeM3u => 'Цюнер M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Файл або URL';

  @override
  String get adminTunerIpAddress => 'IP-адрас цюнера';

  @override
  String get adminTunerFriendlyName => 'Зручная назва';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Ліміт адначасовых злучэнняў';

  @override
  String get adminTunerCountHelp =>
      'Максімальная колькасць патокаў, якія цюнер дазваляе адначасова. Задайце 0 для неабмежаванай колькасці.';

  @override
  String get adminTunerFallbackBitrate =>
      'Рэзервовы максімальны бітрэйт патоку';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Імпартаваць толькі выбраныя каналы';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Дазволіць апаратнае транскадаванне';

  @override
  String get adminTunerAllowFmp4 => 'Дазволіць кантэйнер транскадавання fMP4';

  @override
  String get adminTunerAllowStreamSharing =>
      'Дазволіць сумеснае выкарыстанне патоку';

  @override
  String get adminTunerEnableStreamLooping => 'Уключыць зацыкліванне патоку';

  @override
  String get adminTunerIgnoreDts => 'Ігнараваць DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Чытаць уваход з зыходнай частатой кадраў';

  @override
  String get adminEditProvider => 'Змяніць пастаўшчыка';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Файл або URL';

  @override
  String get adminXmltvMoviePrefix => 'Прэфікс фільмаў';

  @override
  String get adminXmltvMovieCategories => 'Катэгорыі фільмаў';

  @override
  String get adminXmltvCategoriesHelp =>
      'Раздзяляйце некалькі катэгорый вертыкальнай рыскай.';

  @override
  String get adminXmltvKidsCategories => 'Дзіцячыя катэгорыі';

  @override
  String get adminXmltvNewsCategories => 'Катэгорыі навін';

  @override
  String get adminXmltvSportsCategories => 'Спартыўныя катэгорыі';

  @override
  String get adminSdUsername => 'Імя карыстальніка';

  @override
  String get adminSdPassword => 'Пароль';

  @override
  String get adminSdCountry => 'Краіна';

  @override
  String get adminSdCountrySelect => 'Выберыце краіну';

  @override
  String get adminSdPostalCode => 'Паштовы індэкс';

  @override
  String get adminSdGetListings => 'Атрымаць праграму';

  @override
  String get adminSdListings => 'Праграма перадач';

  @override
  String get adminEnableAllTuners => 'Уключыць усе цюнеры';

  @override
  String get adminTunerType => 'Тып цюнэра';

  @override
  String get adminTunerAdded => 'Цюнэр дададзены';

  @override
  String adminTunerAddFailed(String error) {
    return 'Не атрымалася дадаць цюнэр: $error';
  }

  @override
  String get adminAddGuideProvider => 'Дадаць пастаўшчыка гіда';

  @override
  String get adminProviderType => 'Тып пастаўшчыка';

  @override
  String get adminProviderAdded => 'Пастаўшчык дададзены';

  @override
  String adminProviderAddFailed(String error) {
    return 'Не атрымалася дадаць пастаўшчыка: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Не ўдалося выдаліць цюнэр: $error';
  }

  @override
  String get adminTunerResetRequested => 'Запытаны скід цюнера';

  @override
  String adminTunerResetFailed(String error) {
    return 'Не ўдалося скінуць цюнэр: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Гэты тып цюнера не падтрымлівае скід.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Не ўдалося выдаліць пастаўшчыка: $error';
  }

  @override
  String get adminRecordingSettings => 'Налады запісу';

  @override
  String get adminPrePadding => 'Папярэдняя абіўка (хвілін)';

  @override
  String get adminPostPadding => 'Запаўненне (хвіліны)';

  @override
  String get adminRecordingPath => 'Шлях запісу';

  @override
  String get adminSeriesRecordingPath => 'Шлях запісу серыі';

  @override
  String get adminMovieRecordingPath => 'Шлях для запісу фільмаў';

  @override
  String get adminGuideDays => 'Дзён даных праграмы';

  @override
  String get adminGuideDaysAuto => 'Аўтаматычна';

  @override
  String adminGuideDaysValue(int days) {
    return '$days дзён';
  }

  @override
  String get adminRecordingPostProcessor => 'Шлях да праграмы постапрацоўкі';

  @override
  String get adminRecordingPostProcessorArgs => 'Аргументы постапрацоўшчыка';

  @override
  String get adminSaveRecordingNfo => 'Захоўваць метаданыя NFO для запісаў';

  @override
  String get adminSaveRecordingImages => 'Захоўваць відарысы запісаў';

  @override
  String get adminLiveTvSectionTiming => 'Час';

  @override
  String get adminLiveTvSectionPaths => 'Шляхі запісу';

  @override
  String get adminLiveTvSectionPostProcessing => 'Постапрацоўка';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Даныя праграмы: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'Налады запісу захаваны';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Не ўдалося захаваць налады: $error';
  }

  @override
  String get adminSetChannelMappings => 'Наладзіць супастаўленне каналаў';

  @override
  String get adminMappingJson => 'Адлюстраванне JSON';

  @override
  String get adminMappingJsonHint =>
      'Прыклад: адлюстраванне карыснай нагрузкі JSON';

  @override
  String get adminChannelMappingsUpdated => 'Адлюстраванні каналаў абноўлены';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Не ўдалося абнавіць супастаўленні: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Не ўдалося загрузіць адміністраванне Live TV';

  @override
  String get adminTunerDevices => 'Цюнэры прылад';

  @override
  String get adminNoTunerHosts => 'Хасты цюнэра не настроены';

  @override
  String get adminGuideProviders => 'Пастаўшчыкі гідаў';

  @override
  String get adminRefreshGuideData => 'Абнавіць даныя праграмы';

  @override
  String get adminGuideRefreshStarted => 'Абнаўленне даных праграмы пачалося';

  @override
  String get adminGuideRefreshUnavailable =>
      'Задача абнаўлення праграмы недаступная на гэтым серверы.';

  @override
  String get adminAddProvider => 'Дадаць пастаўшчыка';

  @override
  String get adminNoListingProviders => 'Пастаўшчыкі спісаў не настроены';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Шлях запісу: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Шлях серыі: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Папярэдняя абіўка: $minutes мін';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Запаўненне: $minutes мін';
  }

  @override
  String get adminTunerDiscovery => 'Адкрыццё цюнэра';

  @override
  String get adminChannelMappings => 'Адлюстраванне каналаў';

  @override
  String get adminNoDiscoveredTuners => 'Пакуль няма выяўленых цюнэраў';

  @override
  String get adminSettingsSaved => 'Налады захаваны';

  @override
  String get adminBackupsNotAvailable =>
      'Рэзервовыя копіі недаступныя на гэтай зборцы сервера.';

  @override
  String get adminRestoreWarning1 =>
      'Пры аднаўленні УСЕ бягучыя даныя сервера будуць заменены дадзенымі рэзервовай копіі.';

  @override
  String get adminRestoreWarning2 =>
      'Бягучыя налады сервера, карыстальнікі і дадзеныя бібліятэкі будуць перазапісаны.';

  @override
  String get adminRestoreWarning3 => 'Пасля аднаўлення сервер перазапусціцца.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Аднавіць рэзервовую копію $name зараз?';
  }

  @override
  String get adminRestoreRequested =>
      'Запыт на аднаўленне. Перазапуск сервера можа адключыць гэты сеанс.';

  @override
  String get adminBackupsTitle => 'Рэзервовыя копіі';

  @override
  String get adminUnknownDate => 'Невядомая дата';

  @override
  String get adminUnnamedBackup => 'Рэзервовае капіраванне без назвы';

  @override
  String get adminLiveTvNotAvailable =>
      'Адміністраванне Live TV недаступна на гэтай зборцы сервера.';

  @override
  String get adminLiveTvTitle => 'Адміністрацыя Live TV';

  @override
  String get adminApply => 'Ужыць';

  @override
  String get adminNotSet => 'Не ўстаноўлена';

  @override
  String get adminReset => 'Скінуць';

  @override
  String get adminLogsTitle => 'Журналы сервера';

  @override
  String get adminLogsNewestFirst => 'Спачатку найноўшыя';

  @override
  String get adminLogsOldestFirst => 'Спачатку самыя старыя';

  @override
  String get adminLogsJustNow => 'Толькі што';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutesхв таму';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hoursгадз таму';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$daysдзён таму';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Не ўдалося загрузіць $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return 'Супадзенні $count';
  }

  @override
  String get adminLogViewerNoMatches => 'Няма адпаведных радкоў';

  @override
  String get adminMetadataEditorTitle => 'Рэдактар ​​метададзеных';

  @override
  String get adminMetadataIdentify => 'Апазнаць';

  @override
  String get adminMetadataType => 'Тып';

  @override
  String get adminMetadataDetails => 'Дэталі';

  @override
  String get adminMetadataExternalIds => 'Знешнія ідэнтыфікатары';

  @override
  String get adminMetadataImages => 'Малюнкі';

  @override
  String get adminMetadataFieldTitle => 'Назва';

  @override
  String get adminMetadataFieldSortTitle => 'Назва сартавання';

  @override
  String get adminMetadataFieldOriginalTitle => 'Арыгінальная назва';

  @override
  String get adminMetadataFieldPremiereDate => 'Дата прэм\'еры (ГГГГ-ММ-ДД)';

  @override
  String get adminMetadataFieldEndDate => 'Дата заканчэння (ГГГГ-ММ-ДД)';

  @override
  String get adminMetadataFieldProductionYear => 'Год вытворчасці';

  @override
  String get adminMetadataFieldOfficialRating => 'Афіцыйны рэйтынг';

  @override
  String get adminMetadataFieldCommunityRating => 'Рэйтынг супольнасці';

  @override
  String get adminMetadataFieldCriticRating => 'Рэйтынг крытыкаў';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Слоган';

  @override
  String get adminMetadataFieldOverview => 'Агляд';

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
  String get adminMetadataTags => 'Тэгі';

  @override
  String get adminMetadataStudios => 'Студыі';

  @override
  String get adminMetadataPeople => 'Людзі';

  @override
  String get adminMetadataAddGenre => 'Дадаць жанр';

  @override
  String get adminMetadataAddTag => 'Дадаць тэг';

  @override
  String get adminMetadataAddStudio => 'Дадаць студыю';

  @override
  String get adminMetadataAddPerson => 'Дадаць чалавека';

  @override
  String get adminMetadataEditPerson => 'Рэдагаваць асобу';

  @override
  String get adminMetadataRole => 'Роля';

  @override
  String get adminMetadataImagePrimary => 'Першасны';

  @override
  String get adminMetadataImageBackdrop => 'Фон';

  @override
  String get adminMetadataImageLogo => 'Лагатып';

  @override
  String get adminMetadataImageBanner => 'Расцяжка';

  @override
  String get adminMetadataImageThumb => 'Вялікі палец';

  @override
  String get adminMetadataRecursive => 'Рэкурсіўны';

  @override
  String get adminMetadataProvider => 'Правайдэр';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Відарыс $imageType абноўлены';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType выява запампавана';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Выява $imageType выдалена';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Не ўдалося спампаваць выяву: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Не ўдалося прачытаць выбраную выяву';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Не ўдалося загрузіць выяву: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Выдаліць выяву $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Гэта выдаляе бягучую выяву з элемента.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Не ўдалося выдаліць выяву: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Выберыце выяву $imageType';
  }

  @override
  String get adminMetadataUpload => 'Загрузіць';

  @override
  String get adminMetadataUpdate => 'Абнаўленне';

  @override
  String get adminMetadataRemoteImage => 'Выдалены малюнак';

  @override
  String get adminPluginsInstalled => 'Усталяваны';

  @override
  String get adminPluginsCatalog => 'Каталог';

  @override
  String get adminPluginsActive => 'Актыўны';

  @override
  String get adminPluginsRestart => 'Перазапуск';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Няма плагінаў, якія адпавядаюць вашаму пошуку';

  @override
  String get adminPluginsNoneInstalled => 'Убудоў не ўстаноўлена';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Абнаўленне даступна: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Абнаўленне даступна';

  @override
  String get adminPluginsPendingRemoval => 'Чакае выдалення пасля перазапуску';

  @override
  String get adminPluginsChangesPending => 'Змены чакаюць перазапуску';

  @override
  String get adminPluginsEnable => 'Уключыць';

  @override
  String get adminPluginsDisable => 'Адключыць';

  @override
  String get adminPluginsInstallUpdate => 'Усталяваць абнаўленне';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Усталяваць абнаўленне (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Няма пакетаў, якія адпавядаюць вашаму пошуку';

  @override
  String get adminPluginsCatalogEmpty => 'Няма даступных пакетаў';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" усталёўваецца...';
  }

  @override
  String get adminPluginDetailExperimental => 'Эксперыментальная інтэграцыя';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Інтэграцыя налад плагіна ўсё яшчэ эксперыментальная. Некаторыя палі або макеты пакуль могуць адлюстроўвацца няправільна.';

  @override
  String get adminPluginDetailToggle404 =>
      'Не ўдалося пераключыць плагін. Сервер не можа знайсці гэту версію плагіна. Паспрабуйце абнавіць плагіны, а потым паўтарыце спробу.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Не ўдалося пераключыць плагін. Падрабязнасці праверце ў журналах сервера.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Налады';
  }

  @override
  String get adminPluginDetailDetails => 'Дэталі';

  @override
  String get adminPluginDetailDeveloper => 'Распрацоўшчык';

  @override
  String get adminPluginDetailRepository => 'Сховішча';

  @override
  String get adminPluginDetailBundled => 'У камплекце';

  @override
  String get adminPluginDetailEnablePlugin => 'Уключыць убудову';

  @override
  String get adminPluginDetailRestartRequired =>
      'Каб змены ўступілі ў сілу, патрабуецца перазапуск сервера.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Гэты плагін будзе выдалены пасля перазапуску сервера.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Гэты плагін працаваў няправільна і можа працаваць некарэктна.';

  @override
  String get adminPluginDetailNotSupported =>
      'Гэты плагін не падтрымліваецца бягучай версіяй сервера.';

  @override
  String get adminPluginDetailSuperseded =>
      'Гэты плагін быў заменены больш новай версіяй.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Не ўдалося загрузіць рэпазітары: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Выдаліць рэпазітар';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Вы ўпэўнены, што хочаце выдаліць \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Прыбраць';

  @override
  String adminReposSaveFailed(String error) {
    return 'Не ўдалося захаваць рэпазітары: $error';
  }

  @override
  String get adminReposEmpty => 'Рэпазітары не настроены';

  @override
  String get adminReposEmptySubtitle =>
      'Дадайце рэпазітар для прагляду даступных плагінаў';

  @override
  String get adminReposUnnamed => '(без назвы)';

  @override
  String get adminReposEditTitle => 'Рэдагаваць рэпазітар';

  @override
  String get adminReposAddTitle => 'Дадаць рэпазітар';

  @override
  String get adminReposUrl => 'URL рэпазітара';

  @override
  String get adminReposNameHint => 'напр. Jellyfin Стабільны';

  @override
  String get adminPluginSettingsInvalidUrl => 'Няправільны URL';

  @override
  String get adminGeneralSettingsTitle => 'Агульныя налады';

  @override
  String get adminGeneralMetadataLanguage => 'Пераважная мова метададзеных';

  @override
  String get adminGeneralMetadataLanguageHint => 'напр. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Пераважная краіна метаданых';

  @override
  String get adminGeneralMetadataCountryHint => 'напр. ЗША, Германія, Францыя';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Паралельнае сканаванне бібліятэкі';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Ліміт паралельнага кадавання выявы';

  @override
  String get adminUnknownError => 'Невядомая памылка';

  @override
  String get adminBrowse => 'Праглядзіце';

  @override
  String get adminCloseBrowser => 'Зачыніце браўзер';

  @override
  String get adminNetworkingTitle => 'Сеткавыя сувязі';

  @override
  String get adminNetworkingRestartWarning =>
      'Змены налад сеткі могуць запатрабаваць перазагрузкі сервера.';

  @override
  String get adminNetworkingRemoteAccess => 'Уключыць аддалены доступ';

  @override
  String get adminNetworkingPorts => 'Парты';

  @override
  String get adminNetworkingHttpPort => 'Порт HTTP';

  @override
  String get adminNetworkingHttpsPort => 'Порт HTTPS';

  @override
  String get adminNetworkingEnableHttps => 'Уключыць HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Лакальная сетка';

  @override
  String get adminNetworkingLocalAddresses => 'Адрасы лакальнай сеткі';

  @override
  String get adminNetworkingAddressHint => 'напр. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Вядомыя проксі';

  @override
  String get adminNetworkingProxyHint => 'напр. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Белы спіс';

  @override
  String get adminNetworkingBlacklist => 'Чорны спіс';

  @override
  String get adminNetworkingAddEntry => 'Дадаць запіс';

  @override
  String get adminBrandingTitle => 'Брэндынг';

  @override
  String get adminBrandingLoginDisclaimer => 'Адмова ад ўваходу';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML, які адлюстроўваецца пад формай уваходу';

  @override
  String get adminBrandingCustomCss => 'Карыстальніцкі CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Карыстальніцкі CSS, ужыты да вэб-інтэрфейсу';

  @override
  String get adminBrandingEnableSplash => 'Уключыць застаўку';

  @override
  String get adminBrandingSplashUpload => 'Загрузіць відарыс';

  @override
  String get adminBrandingSplashUploaded => 'Застаўка абноўлена';

  @override
  String get adminBrandingSplashUploadFailed => 'Не ўдалося загрузіць застаўку';

  @override
  String get adminBrandingSplashDeleted => 'Застаўка выдалена';

  @override
  String get adminBrandingNoSplash => 'Няма ўласнай застаўкі';

  @override
  String get adminPlaybackHwAccel => 'Апаратнае паскарэнне';

  @override
  String get adminPlaybackHwAccelLabel => 'Апаратнае паскарэнне';

  @override
  String get adminPlaybackEnableHwEncoding => 'Уключыць апаратнае кадзіраванне';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Уключыць апаратнае дэкадаванне для:';

  @override
  String get adminPlaybackQsvDevice => 'Прылада QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'Уключыць пашыраны дэкодэр NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Аддаваць перавагу сістэмнаму апаратнаму дэкодэру';

  @override
  String get adminPlaybackColorDepth => 'Глыбіня колеру апаратнага дэкадавання';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-бітнае дэкадаванне HEVC';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-бітнае дэкадаванне VP9';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      '8/10-бітнае дэкадаванне HEVC RExt';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      '12-бітнае дэкадаванне HEVC RExt';

  @override
  String get adminPlaybackHwEncodingSection => 'Апаратнае кадаванне';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Дазволіць кадаванне HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Дазволіць кадаванне AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Уключыць нізкаспажывальны кадавальнік Intel H.264';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Уключыць нізкаспажывальны кадавальнік Intel HEVC';

  @override
  String get adminPlaybackToneMapping => 'Танальнае адлюстраванне';

  @override
  String get adminPlaybackEnableTonemapping =>
      'Уключыць танальнае адлюстраванне';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Уключыць танальнае адлюстраванне VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Уключыць танальнае адлюстраванне VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Алгарытм танальнага адлюстравання';

  @override
  String get adminPlaybackTonemappingMode => 'Рэжым танальнага адлюстравання';

  @override
  String get adminPlaybackTonemappingRange =>
      'Дыяпазон танальнага адлюстравання';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Дэсатурацыя танальнага адлюстравання';

  @override
  String get adminPlaybackTonemappingPeak => 'Пік танальнага адлюстравання';

  @override
  String get adminPlaybackTonemappingParam =>
      'Параметр танальнага адлюстравання';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Яркасць танальнага адлюстравання VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Кантраст танальнага адлюстравання VPP';

  @override
  String get adminPlaybackPresetsQuality => 'Прэсеты і якасць';

  @override
  String get adminPlaybackEncoderPreset => 'Прэсет кадавальніка';

  @override
  String get adminPlaybackH264Crf => 'CRF кадавання H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF кадавання H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Метад дэінтэрлейсінгу';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Падвойваць частату кадраў пры дэінтэрлейсінгу';

  @override
  String get adminPlaybackAudioSection => 'Аўдыё';

  @override
  String get adminPlaybackEnableAudioVbr => 'Уключыць кадаванне аўдыё VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Узмацненне пры звядзенні аўдыё';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Алгарытм звядзення ў стэрэа';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Максімальны памер чаргі мультыплексавання';

  @override
  String get adminPlaybackAutoOption => 'Аўта';

  @override
  String get adminPlaybackEncoding => 'Кадзіроўка';

  @override
  String get adminPlaybackEncodingThreads => 'Кадзіроўка нітак';

  @override
  String get adminPlaybackFallbackFont => 'Уключыць рэзервовы шрыфт';

  @override
  String get adminPlaybackFallbackFontPath => 'Шлях рэзервовага шрыфта';

  @override
  String get adminPlaybackStreaming => 'Паток';

  @override
  String get adminResumeVideo => 'Відэа';

  @override
  String get adminResumeAudiobooks => 'Аўдыёкніжкі';

  @override
  String get adminResumeMinAudiobookPct =>
      'Мінімальны працэнт рэзюмэ аўдыякніг';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Максімальны працэнт рэзюмэ аўдыякніг';

  @override
  String get adminStreamingBitrateLimit =>
      'Ліміт бітрэйту аддаленага кліента (Мбіт/с)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Пакіньце пустым або 0 для неабмежаванага';

  @override
  String get adminTrickplayHwAccel => 'Уключыць апаратнае паскарэнне';

  @override
  String get adminTrickplayHwEncoding => 'Уключыць апаратнае кадзіраванне';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Уключыць выманне толькі ключавых кадраў';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Хутчэй, але з меншай дакладнасцю';

  @override
  String get adminTrickplayNonBlocking => 'Неблакіравальны';

  @override
  String get adminTrickplayBlocking => 'Блакаванне';

  @override
  String get adminTrickplayPriorityHigh => 'Высокі';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Вышэй за норму';

  @override
  String get adminTrickplayPriorityNormal => 'Нармальны';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Ніжэй нармальнага';

  @override
  String get adminTrickplayPriorityIdle => 'Бяздзейны';

  @override
  String get adminTrickplayImageSettings => 'Налады выявы';

  @override
  String get adminTrickplayInterval => 'Інтэрвал (мс)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Як часта здымаць кадры';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Шырыня пікселяў, падзеленыя коскамі (напрыклад, 320)';

  @override
  String get adminTrickplayQuality => 'Якасць';

  @override
  String get adminTrickplayQScale => 'Шкала якасці';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Больш нізкія значэнні = лепшая якасць, большыя файлы';

  @override
  String get adminTrickplayJpegQuality => 'Якасць JPEG';

  @override
  String get adminTrickplayProcessing => 'Апрацоўка';

  @override
  String get adminTasksEmpty => 'Запланаваных заданняў не знойдзена';

  @override
  String get adminTasksNoFilterMatch =>
      'Няма задач, якія адпавядаюць бягучаму фільтру';

  @override
  String get adminTaskCancelling => 'Адмена...';

  @override
  String get adminTaskRunning => 'Запуск...';

  @override
  String get adminTaskNeverRun => 'Ніколі не бегайце';

  @override
  String get adminTaskStop => 'Спыніць';

  @override
  String get adminRunningTasks => 'Задачы, што выконваюцца';

  @override
  String get adminTaskRun => 'Бегчы';

  @override
  String get adminTaskDetailLastExecution => 'Апошняе пакаранне';

  @override
  String get adminTaskDetailStarted => 'Пачалі';

  @override
  String get adminTaskDetailEnded => 'Скончылася';

  @override
  String get adminTaskDetailDuration => 'Працягласць';

  @override
  String get adminTaskDetailErrorLabel => 'Памылка:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Штодня ў $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Кожны $day у $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Кожныя $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'Пры запуску прыкладання';

  @override
  String get adminTaskTriggerTypeDaily => 'Штодня';

  @override
  String get adminTaskTriggerTypeWeekly => 'Штотыдзень';

  @override
  String get adminTaskTriggerTypeInterval => 'На інтэрвале';

  @override
  String get adminTaskTriggerIntervalLabel => 'Інтэрвал';

  @override
  String get adminTaskTriggerEveryHour => 'Кожную гадзіну';

  @override
  String get adminTaskTriggerEvery6Hours => 'Кожныя 6 гадзін';

  @override
  String get adminTaskTriggerEvery12Hours => 'Кожныя 12 гадзін';

  @override
  String get adminTaskTriggerEvery24Hours => 'Кожныя 24 гадзіны';

  @override
  String get adminTaskTriggerEvery2Days => 'Кожныя 2 дні';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гадзіны',
      many: '$count гадзін',
      few: '$count гадзіны',
      one: '$count гадзіна',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Час';

  @override
  String get adminTaskTriggerNoLimit => 'Няма абмежаванняў';

  @override
  String get adminActivityJustNow => 'Толькі што';

  @override
  String get adminActivityLastHour => 'Апошняя гадзіна';

  @override
  String get adminActivityToday => 'сёння';

  @override
  String get adminActivityYesterday => 'Учора';

  @override
  String get adminActivityOlder => 'Старэйшы';

  @override
  String adminActivityDaysAgo(int days) {
    return '$daysдзён таму';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hoursгадз таму';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutesхв таму';
  }

  @override
  String get adminActivityNow => 'зараз';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes хв';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours гадз';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days дз';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day.$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Наладзьце генерацыю відарысаў trickplay для эскізаў папярэдняга прагляду пры перамотцы.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Публічны порт HTTPS';

  @override
  String get adminNetworkingBaseUrl => 'Базавы URL';

  @override
  String get adminNetworkingBaseUrlHint => 'напр. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Публічны порт HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Патрабаваць HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Перанакіроўваць усе аддаленыя запыты на HTTPS. Не дзейнічае, калі ў сервера няма сапраўднага сертыфіката.';

  @override
  String get adminNetworkingCertPassword => 'Пароль сертыфіката';

  @override
  String get adminNetworkingIpSettings => 'Налады IP';

  @override
  String get adminNetworkingEnableIpv4 => 'Уключыць IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Уключыць IPv6';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Уключыць аўтаматычнае супастаўленне портаў';

  @override
  String get adminNetworkingLocalSubnets => 'Сеткі LAN';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Спіс IP-адрасоў або падсетак CIDR праз коску ці з новага радка, якія лічацца лакальнай сеткай.';

  @override
  String get adminNetworkingPublishedUris => 'Апублікаваныя URI сервера';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Супаставіце падсетку або адрас з апублікаваным URL, напр. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Шлях сертыфіката';

  @override
  String get adminNetworkingRemoteIpFilter => 'Аддалены IP-фільтр';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Аддалены IP-фільтр';

  @override
  String get adminPlaybackVaapiDevice => 'Прылада VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = аўтаматычны';

  @override
  String get adminPlaybackTranscodeTempPath => 'Часовы шлях перакадзіравання';

  @override
  String get adminPlaybackSegmentDeletion => 'Дазволіць выдаленне сегмента';

  @override
  String get adminPlaybackSegmentKeep => 'Працягласць сегмента (секунды)';

  @override
  String get adminPlaybackThrottleBuffering =>
      'Буферызацыя дросельнай засланкі';

  @override
  String get adminPlaybackThrottleDelay =>
      'Затрымка абмежавання патоку (секунды)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Дазволіць здабыванне субтытраў на ляту';

  @override
  String get adminResumeMinPct => 'Мінімальны працэнт рэзюмэ';

  @override
  String get adminResumeMinPctSubtitle =>
      'Змесціва павінна быць прайграна пасля гэтага адсотка, каб захаваць прагрэс';

  @override
  String get adminResumeMaxPct => 'Максімальны працэнт рэзюмэ';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Кантэнт лічыцца цалкам прайграным пасля гэтага працэнта';

  @override
  String get adminResumeMinDuration =>
      'Мінімальная працягласць аднаўлення (секунды)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Элементы, карацейшыя за гэты, нельга аднавіць';

  @override
  String get adminTrickplayScanBehavior => 'Паводзіны сканавання';

  @override
  String get adminTrickplayProcessPriority => 'Прыярытэт працэсу';

  @override
  String get adminTrickplayTileWidth => 'Шырыня пліткі';

  @override
  String get adminTrickplayTileHeight => 'Вышыня пліткі';

  @override
  String get adminTrickplayProcessThreads => 'Апрацаваць ніткі';

  @override
  String get adminTrickplayWidthResolutions => 'Раздзяленні па шырыні';

  @override
  String get adminMetadataDefault => 'Па змаўчанні';

  @override
  String get adminMetadataContentTypeUpdated => 'Тып кантэнту абноўлены';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Не ўдалося абнавіць тып кантэнту: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Парог павольнай рэакцыі (мс)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Уключыць папярэджанні пра павольны адказ';

  @override
  String get adminGeneralQuickConnect => 'Уключыць Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Сервер';

  @override
  String get adminGeneralSectionMetadata => 'Метаданыя';

  @override
  String get adminGeneralSectionPaths => 'Шляхі';

  @override
  String get adminGeneralSectionPerformance => 'Прадукцыйнасць';

  @override
  String get adminGeneralCachePath => 'Шлях кэша';

  @override
  String get adminGeneralMetadataPath => 'Шлях метаданых';

  @override
  String get adminGeneralServerName => 'Імя сервера';

  @override
  String get adminGeneralDisplayLanguage => 'Пажаданая мова адлюстравання';

  @override
  String get adminSettingsLoadFailed => 'Не ўдалося загрузіць налады';

  @override
  String get adminDiscover => 'Адкрыйце для сябе';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Не ўдалося абнавіць супастаўленні: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Ліміт часу: $duration';
  }

  @override
  String get folders => 'Папкі';

  @override
  String get libraries => 'Бібліятэкі';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay адключана';

  @override
  String get syncPlayDisabledMessage =>
      'Каб выкарыстоўваць сінхранізаванае прайграванне, уключыце SyncPlay у наладах.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Сервер не падтрымліваецца';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'Для SyncPlay патрабуецца сервер Jellyfin. Бягучы сервер не падтрымлівае гэта.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Група';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay група';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# удзельніка',
      many: '# удзельнікаў',
      few: '# удзельнікі',
      one: '# удзельнік',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ігнараваць чаканне';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Не затрымлівайце групу падчас буферызацыі гэтай прылады';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Працягвайце лакальна, не чакаючы павольных удзельнікаў';

  @override
  String get syncPlayRepeat => 'Паўтарыць';

  @override
  String get syncPlayRepeatOne => 'адзін';

  @override
  String get syncPlayShuffleModeShuffled => 'Ператасавалі';

  @override
  String get syncPlayShuffleModeSorted => 'Адсартавана';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Сінхранізаваць бягучую чаргу прайгравання';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Заменіце чаргу групы тым, што прайграваецца лакальна';

  @override
  String get syncPlayLeaveGroup => 'Пакінуць групу';

  @override
  String get syncPlayGroupQueue => 'Групавая чарга';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Элемент $index';
  }

  @override
  String get syncPlayPlayNow => 'Гуляць зараз';

  @override
  String get syncPlayCreateNewGroup => 'Стварыце новую групу';

  @override
  String get syncPlayGroupName => 'Назва групы';

  @override
  String get syncPlayDefaultGroupName => 'Мая група SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Стварыць групу';

  @override
  String get syncPlayAvailableGroups => 'Даступныя групы';

  @override
  String get syncPlayNoGroupsAvailable => 'Няма даступных груп';

  @override
  String get syncPlayJoinGroupQuestion => 'Далучыцца да групы SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Далучэнне да групы SyncPlay можа замяніць бягучую чаргу прайгравання. Працягнуць?';

  @override
  String get syncPlayJoin => 'Далучайцеся';

  @override
  String get syncPlayStateIdle => 'Бяздзейны';

  @override
  String get syncPlayStateWaiting => 'Чаканне';

  @override
  String get syncPlayStatePaused => 'Прыпынена';

  @override
  String get syncPlayStatePlaying => 'Гуляючы';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName далучыўся да групы SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName пакінуў групу SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay доступ забаронены';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Вы не маеце доступу да аднаго або некалькіх элементаў у гэтай SyncPlay групе. Папрасіце ўладальніка групы праверыць дазволы бібліятэкі або выбраць іншую чаргу.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Сінхранізацыя прайгравання з $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Галасавы пошук недаступны.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Не ўдалося запусціць відэа';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Не ўдалося запусціць гэта відэа Dolby Vision на гэтай прыладзе. Паспрабаваць яшчэ раз з версіяй, падрыхтаванай для гэтай прылады?';

  @override
  String get retryWithTranscode => 'Прайграць сумяшчальную версію';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Не падтрымліваецца';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Гэта прылада не можа паказваць Dolby Vision напрамую. Уключыце відэа ў HDR10 або прайграйце версію, падрыхтаваную для гэтай прылады.';

  @override
  String get rememberMyChoice => 'Запомні мой выбар';

  @override
  String get playHdr10Fallback => 'Гуляць HDR10 запасны';

  @override
  String get requestTranscode => 'Прайграць сумяшчальную версію';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'знойдзена # радка',
      many: 'знойдзена # радкоў',
      few: 'знойдзена # радкі',
      one: 'знойдзены # радок',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Глядзець усе';

  @override
  String get noItems => 'Няма элементаў';

  @override
  String get switchUser => 'Змяніць карыстальніка';

  @override
  String get remoteControl => 'Пульт дыстанцыйнага кіравання';

  @override
  String get mediaBarLoading => 'Загрузка медыяпанэлі...';

  @override
  String get mediaBarError => 'Не атрымалася загрузіць медыяпанэль';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Падключаны да Інтэрнэту, але бягучы сервер недаступны.';

  @override
  String get offlineNoInternet =>
      'Вы па-за сеткай. Даступны толькі спампаваны кантэнт.';

  @override
  String get offlineFileNotAvailable => 'Файл недаступны';

  @override
  String get offlineSwitchServer => 'Пераключыць сервер';

  @override
  String get offlineSavedMedia => 'Захаваныя носьбіты';

  @override
  String get offlineBannerTitle => 'Вы па-за сеткай';

  @override
  String get offlineBannerSubtitle => 'Паказваем вашы спампоўкі';

  @override
  String get offlineBannerAction => 'Спампоўкі';

  @override
  String get serverUnreachableBannerTitle => 'Не ўдаецца звязацца з серверам';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Прайграванне са спамповак, пакуль ён не вернецца';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Аддаленае прайграванне';

  @override
  String castControlFailed(String error) {
    return 'Збой кіравання трансляцыяй: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Элементы кіравання';
  }

  @override
  String get castDeviceVolume => 'Гучнасць прылады';

  @override
  String get castVolumeUnavailable => 'Недаступны';

  @override
  String castStopKind(String kind) {
    return 'Спыніць $kind';
  }

  @override
  String get audioLabel => 'Аўдыё';

  @override
  String get subtitlesLabel => 'субтытры';

  @override
  String get pinConfirmTitle => 'Пацвердзіце PIN-код';

  @override
  String get pinSetTitle => 'Усталюйце PIN-код';

  @override
  String get pinEnterTitle => 'Увядзіце PIN-код';

  @override
  String get pinReenterToConfirm =>
      'Паўторна ўвядзіце PIN-код для пацверджання';

  @override
  String pinEnterNDigit(int length) {
    return 'Увядзіце $length-значны PIN-код';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Увядзіце свой $length-значны PIN-код';
  }

  @override
  String get pinIncorrect => 'Няправільны PIN-код';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'PIN-коды не супадаюць';

  @override
  String get pinForgot => 'Забыўся PIN-код?';

  @override
  String get pinClear => 'Ачысціць';

  @override
  String get pinBackspace => 'Выдаліць';

  @override
  String get quickConnectAuthorized => 'Запыт Quick Connect дазволены.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Код Quick Connect несапраўдны або пратэрмінаваны.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect не падтрымліваецца на гэтым серверы.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Не ўдалося аўтарызаваць код Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect адключаны на гэтым серверы.';

  @override
  String get quickConnectForbidden =>
      'Ваш уліковы запіс не можа аўтарызаваць гэты запыт Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Код Quick Connect не знойдзены. Паспрабуйце новы код.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Памылка Quick Connect: $message';
  }

  @override
  String get quickConnectEnterCode => 'Увядзіце код';

  @override
  String get quickConnectAuthorize => 'Аўтарызаваць';

  @override
  String remoteCommandFailed(String error) {
    return 'Збой каманды: $error';
  }

  @override
  String get remoteControlTitle => 'Пульт дыстанцыйнага кіравання';

  @override
  String get remoteFailedToLoadSessions => 'Не ўдалося загрузіць сеансы';

  @override
  String get remoteNoSessions => 'Няма кантраляваных сеансаў';

  @override
  String get remoteStartPlayback => 'Пачаць прайграванне на іншай прыладзе';

  @override
  String get unknownUser => 'Невядомы';

  @override
  String get unknownItem => 'Невядомы';

  @override
  String get remoteNothingPlaying => 'У гэтым сеансе нічога не прайграваецца';

  @override
  String get castingStarted => 'Трансляцыя пачалася на выбранай прыладзе';

  @override
  String castingFailed(String error) {
    return 'Не атрымалася пачаць трансляцыю: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices =>
      'Няма даступных прылад аддаленага прайгравання.';

  @override
  String get noRemoteDevicesIos =>
      'Няма даступных прылад аддаленага прайгравання.\n\nНа iOS мэты AirPlay могуць быць недаступныя ў сімулятары.';

  @override
  String get trackActionPlayNext => 'Гуляць далей';

  @override
  String get trackActionAddToQueue => 'Дадаць у чаргу';

  @override
  String get trackActionAddToPlaylist => 'Дадаць у плэйліст';

  @override
  String get trackActionCancelDownload => 'Адмяніць загрузку';

  @override
  String get trackActionDeleteFromPlaylist => 'Выдаліць са спісу прайгравання';

  @override
  String get trackActionMoveUp => 'Рухацца ўверх';

  @override
  String get trackActionMoveDown => 'Рухацца ўніз';

  @override
  String get trackActionRemoveFromFavorites => 'Выдаліць з абранага';

  @override
  String get trackActionAddToFavorites => 'Дадаць у абранае';

  @override
  String get trackActionGoToAlbum => 'Перайдзіце ў альбом';

  @override
  String get trackActionGoToArtist => 'Перайсці да Выканаўца';

  @override
  String trackActionDownloading(String name) {
    return 'Спампоўка $name...';
  }

  @override
  String get trackActionDeletedFile => 'Спампаваны файл выдалены';

  @override
  String get trackActionDeleteFileFailed =>
      'Не атрымалася выдаліць спампаваны файл';

  @override
  String get shuffleBy => 'Ператасаваць па';

  @override
  String get shuffleSelectLibrary => 'Выберыце Бібліятэка';

  @override
  String get shuffleSelectGenre => 'Выберыце Жанр';

  @override
  String get shuffleLibrary => 'Бібліятэка';

  @override
  String get shuffleGenre => 'Жанр';

  @override
  String get shuffleNoLibraries => 'Няма даступных сумяшчальных бібліятэк.';

  @override
  String get shuffleNoGenres =>
      'Жанры для гэтага рэжыму ператасоўкі не знойдзены.';

  @override
  String get posterDisplayTitle => 'Дысплей';

  @override
  String get posterImageType => 'Тып выявы';

  @override
  String get imageTypePoster => 'Плакат';

  @override
  String get imageTypeThumbnail => 'Мініяцюра';

  @override
  String get imageTypeBanner => 'Расцяжка';

  @override
  String get playlistAddFailed => 'Не атрымалася дадаць у плэйліст';

  @override
  String get playlistCreateFailed => 'Не ўдалося стварыць спіс прайгравання';

  @override
  String get playlistNew => 'Новы спіс прайгравання';

  @override
  String get playlistCreate => 'Ствараць';

  @override
  String get playlistCreateNew => 'Стварыць новы спіс прайгравання';

  @override
  String get playlistNoneFound => 'Плэйлісты не знойдзены';

  @override
  String get addToPlaylist => 'Дадаць у плэйліст';

  @override
  String get lyricsNotAvailable => 'Тэксты песень адсутнічаюць';

  @override
  String get upNext => 'Далей';

  @override
  String get playNext => 'Гуляць далей';

  @override
  String get stillWatchingContent =>
      'Прайграванне прыпынена. Вы ўсё яшчэ глядзіце?';

  @override
  String get stillWatchingStop => 'Спыніць';

  @override
  String get stillWatchingContinue => 'Працягнуць';

  @override
  String skipSegment(String segment) {
    return 'Прапусціць $segment';
  }

  @override
  String get liveTv => 'Жывое тэлебачанне';

  @override
  String get continueWatchingAndNextUp => 'Працягнуць прагляд і далей';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Спампоўка $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Спампоўка $fileName';
  }

  @override
  String get nextEpisode => 'Наступны эпізод';

  @override
  String get moreFromThisSeason => 'Больш з гэтага сезона';

  @override
  String get playerTooltipPlaybackSpeed => 'Хуткасць прайгравання';

  @override
  String get playerTooltipCastControls => 'Элементы кіравання ролямі';

  @override
  String get playerTooltipPlaybackQuality => 'Бітрэйт';

  @override
  String get playerTooltipEnterFullscreen => 'Перайсці ў поўнаэкранны рэжым';

  @override
  String get playerTooltipExitFullscreen => 'Выйсці з поўнаэкраннага рэжыму';

  @override
  String get playerTooltipFloatOnTop => 'Паплавок зверху';

  @override
  String get playerTooltipExitFloatOnTop => 'Адключыць паплавок зверху';

  @override
  String get playerTooltipLockLandscape => 'Пейзаж замка';

  @override
  String get playerTooltipUnlockOrientation => 'Дазволіць кручэнне';

  @override
  String get playerTooltipPrevious => 'Папярэдні';

  @override
  String get playerTooltipSeekBack => 'Шукаць назад';

  @override
  String get playerTooltipSeekForward => 'Шукаць наперад';

  @override
  String get contextMenuMarkWatched => 'Пазначыць як прагледжанае';

  @override
  String get contextMenuMarkUnwatched => 'Пазначыць як непрагледжанае';

  @override
  String get contextMenuAddToFavorites => 'Дадаць у абранае';

  @override
  String get contextMenuRemoveFromFavorites => 'Выдаліць з абранага';

  @override
  String get contextMenuGoToSeries => 'Перайсці да серыі';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Схаваць з «Працягнуць прагляд»';

  @override
  String get contextMenuHideFromNextUp => 'Схаваць з «Далей»';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Дадаць у калекцыю';

  @override
  String get settingsAdministrationSubtitle =>
      'Доступ да панэлі адміністравання сервера';

  @override
  String get settingsAccountSecurity => 'Уліковы запіс і бяспека';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Аўтэнтыфікацыя, PIN-код і бацькоўскі кантроль';

  @override
  String get settingsPersonalization => 'Персаналізацыя';

  @override
  String get settingsPersonalizationSubtitle =>
      'Тэма, навігацыя, хатнія радкі і бачнасць бібліятэкі';

  @override
  String get settingsDynamicContent => 'Дынамічны кантэнт';

  @override
  String get settingsDynamicContentSubtitle =>
      'Медыяпанэль і візуальныя накладкі';

  @override
  String get settingsPlaybackSyncplay => 'Прайграванне і SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Налады аўдыё/відэа, субтытры, загрузкі і элементы кіравання SyncPlay';

  @override
  String get settingsIntegrationsSubtitle =>
      'Сінхранізацыя налад, «Адкрыйце для сябе», рэйтынгі і многае іншае';

  @override
  String get settingsAboutSubtitle =>
      'Версія праграмы, юрыдычная інфармацыя і крэдыты';

  @override
  String get settingsAuthenticationSection => 'аўтэнтыфікацыя';

  @override
  String get settingsSortServersBy => 'Сартаваць серверы па';

  @override
  String get settingsLastUsed => 'Апошняе выкарыстанне';

  @override
  String get settingsAlphabetical => 'Алфавітны';

  @override
  String get settingsConnectionSection => 'ЗЛУЧЭННЕ';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Дазволіць самападпісаныя сертыфікаты';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Давяраць серверам з самападпісанымі сертыфікатамі TLS або сертыфікатамі прыватнага ЦС. Уключайце толькі для сервераў, якімі вы кіруеце. Гэта адключае праверку сертыфікатаў для ўсіх злучэнняў.';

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
  String get settingsPrivacyAndSafetySection => 'КАНФІДЭНЦЫЯЛЬНАСЦЬ І БЯСПЕКА';

  @override
  String get settingsBlockedRatings => 'Заблакіраваныя рэйтынгі';

  @override
  String get settingsGeneralStyle => 'Агульны стыль';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Тэматычныя акцэнты, фоны, назіраныя індыкатары і тэматычная музыка';

  @override
  String get settingsDetailsScreen => 'Экран звестак';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Стыль, размыццё фону і паводзіны ўкладак';

  @override
  String get settingsHomePage => 'Галоўная старонка';

  @override
  String get settingsHomePageSubtitle =>
      'Раздзелы, тыпы малюнкаў, накладкі і папярэдні прагляд мультымедыя';

  @override
  String get settingsLibrariesSubtitle =>
      'Бачнасць бібліятэкі, прагляд тэчак і паводзіны на некалькіх серверах';

  @override
  String get settingsTwentyFourHourClock => '24-гадзінны фармат';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Выкарыстоўвайце 24-гадзіннае фарматаванне часу ўсюды, дзе паказаны гадзіннік';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Паказаць кнопку ператасавання на панэлі навігацыі';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Паказаць кнопку жанраў на панэлі навігацыі';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Паказаць кнопку абранага на панэлі навігацыі';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Паказаць кнопку бібліятэк на панэлі навігацыі';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Паказваць кнопку «Адкрыйце для сябе» на панэлі навігацыі';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Заўсёды паказваць тэкставыя подпісы на верхняй панэлі навігацыі';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Пераключыць бачнасць хатняй старонкі для кожнай бібліятэкі. Перазапусціце Moon TV, каб змены ўступілі ў сілу.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Медыяпанэль і лакальны папярэдні прагляд';

  @override
  String get settingsVisualOverlays => 'Візуальныя накладкі';

  @override
  String get settingsSeasonalSurprise => 'Сезонны сюрпрыз';

  @override
  String get settingsMetadataAndRatings => 'Метададзеныя і рэйтынгі';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase забяспечвае інтэграцыю на баку сервера, уключаючы дадатковыя крыніцы рэйтынгаў, запыты праз «Адкрыйце для сябе» і сінхранізаваныя налады.';

  @override
  String get settingsOfflineDownloads => 'Пазасеткавыя спампоўкі';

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
  String get settingsHigh => 'Высокі';

  @override
  String get settingsLow => 'Нізкі';

  @override
  String get settingsCustomPath => 'Карыстальніцкі шлях';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Увядзіце шлях да папкі загрузкі';

  @override
  String get settingsConcurrentDownloads => 'Адначасовыя спампоўкі';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Максімальная колькасць элементаў для адначасовай загрузкі.';

  @override
  String get settingsAppInfo => 'ІНФАРМАЦЫЯ ПРАГРАМЫ';

  @override
  String get settingsJoinDiscord => 'Далучайцеся да Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Чат з супольнасцю';

  @override
  String get settingsJoinTheDiscord => 'Далучайцеся да Discord';

  @override
  String get settingsSupportMoonfin => 'Падтрымка Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle => 'Ахвяруйце каву распрацоўніку';

  @override
  String get settingsLegal => 'ЗАКОННЫ';

  @override
  String get settingsLicenses => 'Ліцэнзіі';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Паведамленні аб ліцэнзіі з адкрытым зыходным кодам';

  @override
  String get settingsPrivacyPolicy => 'Палітыка прыватнасці';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Як Moon TV апрацоўвае вашы дадзеныя';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Праверце наяўнасць абнаўленняў';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Праверце апошнюю версію Moon TV';

  @override
  String get settingsPoweredByFlutter => 'Працуе на Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# ліцэнзійнай заўвагі',
      many: '# ліцэнзійных заўваг',
      few: '# ліцэнзійныя заўвагі',
      one: '# ліцэнзійная заўвага',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Ператасаваць фільтр тыпу змесціва';

  @override
  String get settingsVideoPlaybackPreferences => 'Параметры прайгравання відэа';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Асноўны рухавік відэа і налады якасці струменевай перадачы';

  @override
  String get settingsAudioPreferences => 'Параметры гуку';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Аўдыядарожкі, параметры апрацоўкі і перадачы';

  @override
  String get settingsAutomationAndQueue => 'Аўтаматызацыя і чарга';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Аўтаматызаванае прайграванне і паслядоўнасць';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Якасць спампоўкі, ліміты захоўвання і памер чаргі';

  @override
  String get settingsSyncplaySubtitle =>
      'Логіка сінхранізацыі для групавых сеансаў';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Спецыялізаваныя функцыі прайгравальніка. Выкарыстоўвайце з асцярожнасцю, бо некаторыя параметры могуць выклікаць праблемы з прайграваннем';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Прапусціць уводныя і канчатковыя часткі?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Адлік медыясегмента';

  @override
  String get settingsProgressBar => 'Панэль прагрэсу';

  @override
  String get settingsTimer => 'Таймер';

  @override
  String get settingsBoth => 'Абодва';

  @override
  String get settingsNone => 'Няма';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Запрасіць карыстальніка';

  @override
  String get settingsSkip => 'Прапусціць';

  @override
  String get settingsDoNothing => 'Нічога не рабіць';

  @override
  String get settingsMaxBitrateDescription =>
      'Абмежаваць бітрэйт струменевай перадачы. Усё, што вышэй, будзе пераўтворана пад гэты ліміт.';

  @override
  String get settingsMaxResolutionDescription =>
      'Абмяжуйце максімальную раздзяляльнасць, якую будзе запытваць плэер. Усё больш выразнае будзе пераўтворана да гэтай раздзяляльнасці.';

  @override
  String get settingsPlayerZoomDescription =>
      'Як відэа павінна быць маштабавана, каб адпавядаць экрану.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Механізм прайгравання (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Выберыце механізм прайгравання па змаўчанні на прыладах Android TV. Змены прымяняюцца да наступнага сеансу прайгравання.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (рэкамендуецца)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (спадчына)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Рэзервны варыянт';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Паводзіны загалоўкаў Dolby Vision на прыладах без дэкадавання Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Пытайцеся кожны раз';

  @override
  String get settingsPreferHdr10Fallback =>
      'Аддайце перавагу HDR10 рэзервовым варыянтам';

  @override
  String get settingsPreferServerTranscode =>
      'Аддаваць перавагу сумяшчальнай версіі';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Профіль 7 Прамая гульня';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Кантралюе, ці павінны патокі ўзроўню паляпшэння профілю 7 Dolby Vision накіроўваць прайграванне.';

  @override
  String get settingsAutoAftkrtEnabled => 'Аўта (AFTKRT уключаны)';

  @override
  String get settingsEnabledOnThisDevice => 'Уключана на гэтай прыладзе';

  @override
  String get settingsDisabledPreferTranscode =>
      'Адключана (пераважна перакадаваць)';

  @override
  String get settingsResumeRewindDescription =>
      'Пры аднаўленні прайгравання (са старонкі \"Працягнуць прагляд\" ці старонкі мультымедыя), на колькі секунд трэба пераматаць назад?';

  @override
  String get settingsUnpauseRewindDescription =>
      'На колькі секунд трэба пераматаць назад пры аднаўленні прайгравання пасля націску кнопкі паўзы?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Колькі секунд трэба перайсці назад пасля націску кнопкі перамоткі.';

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
      'На колькі секунд трэба перайсці наперад пасля націску кнопкі перамоткі наперад.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 на знешні дэкодэр';

  @override
  String get settingsCinemaMode => 'Рэжым кіно';

  @override
  String get settingsCinemaModeSubtitle =>
      'Прайграйце трэйлеры/пракат перад асноўнай функцыяй';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Пашыраны паказвае поўную картку з вокладкай эпізоду і апісаннем. Minimal паказвае кампактнае накладанне зваротнага адліку. Адключана цалкам хавае падказку.';

  @override
  String get settingsShort => 'Кароткі';

  @override
  String get settingsLong => 'Доўгі';

  @override
  String get settingsVeryLong => 'Вельмі доўга';

  @override
  String get settingsVideoStartDelay => 'Затрымка запуску відэа';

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
  String get settingsLiveTvDirect => 'ТБ у прамым эфіры';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Уключыць прамое прайграванне для Live TV';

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
  String get settingsOpenGroups => 'Адкрыйце Групы';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Стварайце, далучайцеся да SyncPlay груп або кіруйце імі';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Уключана';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Уключыць функцыі групавога прагляду';

  @override
  String get settingsSyncplayButton => 'SyncPlay Кнопка';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Паказаць кнопку SyncPlay на панэлі навігацыі';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Пашыраная карэкцыя';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Уключыць дэталёвую логіку сінхранізацыі';

  @override
  String get settingsSyncplaySyncCorrection => 'Выпраўленне сінхранізацыі';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Аўтаматычна наладжвайце прайграванне, каб заставацца сінхранізаваным';

  @override
  String get settingsSyncplaySpeedToSync => 'Хуткасць сінхранізацыі';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Для сінхранізацыі выкарыстоўвайце рэгуляванне хуткасці прайгравання';

  @override
  String get settingsSyncplaySkipToSync => 'Перайсці да сінхранізацыі';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Выкарыстоўвайце пошук для сінхранізацыі';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Затрымка мінімальнай хуткасці';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Затрымка максімальнай хуткасці';

  @override
  String get settingsSyncplaySpeedDuration => 'Хуткасць Працягласць';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Мінімальная затрымка пропуску';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Дадатковае зрушэнне';

  @override
  String get onNow => 'Зараз';

  @override
  String get collections => 'Зборнікі';

  @override
  String get lastPlayed => 'Апошняя гульня';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Апошні $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Нядаўна выйшлі: $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Аўтапрайграванне наступнага эпізоду';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Аўтаматычна прайграваць наступны эпізод, калі ён даступны.';

  @override
  String get skipSilenceTitle => 'Прапусціць цішыню';

  @override
  String get skipSilenceSubtitle =>
      'Аўтаматычна прапускаць бясшумныя гукавыя сегменты, калі гэта падтрымліваецца патокам.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Дазволіць знешнія гукавыя эфекты';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Дазволіць праграмам эквалайзера і эфектаў (напрыклад, Wavelet) далучацца да сеансаў прайгравання Media3.';

  @override
  String get disableTunnelingTitle => 'Адключыць тунэляванне';

  @override
  String get disableTunnelingSubtitle =>
      'Прымусовае нетунэляванае прайграванне. Карысна на прыладах з разрывамі тунэлявання аўдыё/відэа.';

  @override
  String get enableTunnelingTitle => 'Уключыць тунэляванне';

  @override
  String get enableTunnelingSubtitle =>
      'Для дасведчаных. Накіроўвае аўдыё і відэа праз звязаны апаратны шлях. Стандартна выключана, бо на некаторых прыладах выклікае перапынкі гуку і відэа.';

  @override
  String get mapDolbyVisionP7Title =>
      'Адлюструйце Dolby Vision профіль 7 да HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Прайгравайце 7 патокаў профілю Dolby Vision як HDR10-сумяшчальны HEVC на прыладах без DV.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Выкарыстоўвайце ўбудаваныя стылі субтытраў';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Ужывайце колеры, шрыфты і пазіцыянаванне, убудаваныя ў дарожку субтытраў. Адключыце, каб замест гэтага выкарыстоўваць свае налады стылю субцітраў.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Выкарыстоўвайце памеры шрыфтоў убудаваных субтытраў';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Прымяніць падказкі памеру шрыфта, убудаваныя ў дарожку субтытраў. Адключыце выкарыстанне памеру субтытраў з вашых налад стылю.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Паказваць звесткі пра медыя';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Паказваць звесткі пра выбраны элемент угары старонак бібліятэкі.';

  @override
  String get hideBackdropsInLibraries =>
      'Хаваць фонавыя відарысы пры праглядзе?';

  @override
  String get useDetailedSubHeadings =>
      'Выкарыстоўвайце падрабязныя падзагалоўкі';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Паказаць падрабязны або мінімальны падрадок на старонках бібліятэкі.';

  @override
  String get savedThemesDeleteDialogTitle => 'Выдаліць захаваную тэму?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Выдаліць \"$themeName\" з кэша гэтай прылады?';
  }

  @override
  String get themeStore => 'Крама тэм';

  @override
  String get themeStoreSubtitle => 'Праглядайце і захоўвайце тэмы супольнасці';

  @override
  String get themeStoreDescription =>
      'Захавайце тэму, каб карыстацца ёй, як іншымі захаванымі тэмамі.';

  @override
  String get themeStoreEmpty => 'Зараз няма даступных тэм.';

  @override
  String get themeStoreLoadFailed =>
      'Не ўдалося загрузіць Краму тэм. Праверце злучэнне і паспрабуйце зноў.';

  @override
  String get themeStoreSave => 'Захаваць';

  @override
  String get themeStoreSaveAndApply => 'Захаваць і ўжыць';

  @override
  String get themeStoreSaved => 'Захавана';

  @override
  String get themeStoreInvalidMessage => 'Не ўдалося загрузіць гэтую тэму.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Захавана «$themeName».';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Выдалены \"$themeName\" з гэтай прылады.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Немагчыма выдаліць \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Захаваныя тэмы';

  @override
  String get savedThemesDescription =>
      'Гэта тэмы, спампаваныя з бягучага сервера. Выдаленне выдаляе толькі гэтую лакальную копію.';

  @override
  String get savedThemesEmpty =>
      'Для гэтага сервера не знойдзена захаваных тэм.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • У цяперашні час актыўны';
  }

  @override
  String get savedThemesDeleteTooltip => 'Выдаліць захаваную тэму';

  @override
  String get savedThemesManageSubtitle =>
      'Кіруйце тэмамі, спампаванымі на гэтую прыладу';

  @override
  String get themeEditor => 'Рэдактар ​​тэм';

  @override
  String get themeEditorSubtitle =>
      'Адкрыйце рэдактар ​​тэм Moonfin у сваім браўзеры';

  @override
  String get homeScreen => 'Галоўны экран';

  @override
  String get bottomBar => 'Ніжняя панэль';

  @override
  String get homeRowsStyleClassic => 'Класіка';

  @override
  String get homeRowsStyleModern => 'Сучасны';

  @override
  String get homeRowsSection => 'Хатнія шэрагі';

  @override
  String get homeRowDisplay => 'Адлюстраванне радкоў галоўнай';

  @override
  String get homeRowSections => 'Раздзелы радкоў галоўнай';

  @override
  String get homeRowToggles => 'Пераключальнікі радкоў галоўнай';

  @override
  String get homeRowTogglesSubtitle =>
      'Уключыце або адключыце катэгорыі радкоў галоўнай на аснове бібліятэк';

  @override
  String get homeRowTogglesDescription =>
      'Уключыце наступныя пераключальнікі, каб паказваць радкі ў раздзелах галоўнай.';

  @override
  String get rowsType => 'Тып радкоў';

  @override
  String get rowsTypeDescription =>
      'Classic захоўвае тып выявы і накладанне інфармацыі для кожнага радка. У Modern выкарыстоўваюцца радкі з партрэтам на фон.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Адлюстраванне радкоў абранага';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Паказаць любімыя фільмы, серыялы і іншыя любімыя радкі ў галоўных раздзелах.';

  @override
  String get favoritesRowSorting => 'Сартаванне радкоў абранага';

  @override
  String get favoritesRowSortingDescription =>
      'Сартуйце радкі \"Выбранае\" па даце дадання, даце выпуску, у алфавітным парадку і іншым.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Адлюстраванне радкоў калекцый';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Паказваць радкі калекцый у галоўных раздзелах.';

  @override
  String get collectionsRowSorting => 'Сартаванне радкоў калекцый';

  @override
  String get collectionsRowSortingDescription =>
      'Сартуйце радкі калекцый па даце дадання, даце выпуску, у алфавітным парадку і іншым.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Адлюстраванне радкоў жанраў';

  @override
  String get displayGenresRowsSubtitle =>
      'Паказваць радкі жанраў у галоўных раздзелах.';

  @override
  String get genresRowSorting => 'Сартаванне радкоў па жанрах';

  @override
  String get genresRowSortingDescription =>
      'Сартуйце радкі жанраў па даце дадання, даце выпуску, у алфавітным парадку і г.д.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Элементы радка жанраў';

  @override
  String get genresRowItemsDescription =>
      'Паказаць фільмы, серыялы або абодва ў радках жанраў.';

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
  String get displayPlaylistsRows => 'Паказваць радкі плэйлістоў';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Паказваць радкі плэйлістоў у раздзелах галоўнай.';

  @override
  String get playlistsRowSorting => 'Сартаванне радкоў плэйлістоў';

  @override
  String get playlistsRowSortingDescription =>
      'Сартуйце радкі плэйлістоў па даце дадання, даце выхаду, алфавіце і іншым.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Паказваць радкі аўдыё';

  @override
  String get displayAudioRowsSubtitle =>
      'Паказваць радкі аўдыё ў раздзелах галоўнай.';

  @override
  String get audioRowsSorting => 'Сартаванне радкоў аўдыё';

  @override
  String get audioRowsSortingDescription =>
      'Сартуйце радкі аўдыё па даце дадання, даце выхаду, алфавіце і іншым.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Аўдыяплэйлісты';

  @override
  String get appearance => 'Знешні выгляд';

  @override
  String get layout => 'Кампаноўка';

  @override
  String get theme => 'Тэма';

  @override
  String get keyboard => 'Клавіятура';

  @override
  String get navButtons => 'Кнопкі';

  @override
  String get rendering => 'Рэндэрынг';

  @override
  String get mpvConfiguration => 'Канфігурацыя MPV';

  @override
  String get cardSize => 'Памер карты';

  @override
  String get externalPlayerApp => 'Прыкладанне для вонкавага прайгравальніка';

  @override
  String get externalPlayerAppDescription =>
      'Задайце знешні плэер, каб уключыць прайграванне праз доўгае націсканне';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Паказваць сродак выбару праграм, калі пачынаецца прайграванне.';

  @override
  String get loadingInstalledPlayers =>
      'Загрузка ўсталяваных прайгравальнікаў...';

  @override
  String get connection => 'Злучэнне';

  @override
  String get audioTranscodeTarget => 'Мэта перакадавання аўдыя';

  @override
  String get passthrough => 'Прахадны';

  @override
  String get supportedOnThisDevice => 'Падтрымліваецца на гэтай прыладзе';

  @override
  String get notSupportedOnThisDevice => 'Не падтрымліваецца на гэтай прыладзе';

  @override
  String get mediaPlayerBehavior => 'Паводзіны медыяплэера';

  @override
  String get playbackEnhancements => 'Паляпшэнні прайгравання';

  @override
  String get alwaysOn => 'Заўсёды ўключаны.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Заменіце Skip Outro на Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Паказваць накладанне Next Up замест кнопкі Skip Outro.';

  @override
  String get playerRouting => 'Маршрутызацыя гульцоў';

  @override
  String get preferSoftwareDecoders => 'Аддайце перавагу праграмным дэкодэрам';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Выкарыстоўвайце FFmpeg (аўдыё) і libgav1 (AV1) перад апаратнымі дэкодэрамі. Адключыць, калі парушаецца праходжанне гуку HDMI.';

  @override
  String get useExternalPlayer => 'Выкарыстоўвайце знешні прайгравальнік';

  @override
  String get useExternalPlayerSubtitle =>
      'Адкрыйце прайграванне відэа ў абраным знешнім дадатку на Android TV.';

  @override
  String get automaticQueuing => 'Аўтаматычная чарга';

  @override
  String get preferSdhSubtitles => 'Аддайце перавагу субтытрам SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Прыярытэзуйце дарожкі субтытраў SDH/CC пры аўтаматычным выбары.';

  @override
  String get webDiagnostics => 'Вэб дыягностыка';

  @override
  String get webDiagnosticsTitle => 'Moon TV Вэб-дыягностыка';

  @override
  String get webDiagnosticsIntro =>
      'Выкарыстоўвайце гэтую старонку для дыягностыкі праблем з падключэннем браўзера (CORS, змешаны кантэнт і налады выяўлення).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Выяўлены збой са змешаным зместам';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Выяўлены збой CORS/Preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV выявіў старонку HTTPS, якая спрабуе выклікаць URL-адрас сервера HTTP. Браўзеры блакіруюць гэты запыт, перш чым ён дасягне вашага сервера.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV выявіў памылку запыту на ўзроўні браўзера, якая звычайна ўзнікае з-за адсутнасці CORS або перадпалётных загалоўкаў на медыясерверы.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Мэтавы URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Падрабязнасці: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Бягучы кантэкст выканання';

  @override
  String get webDiagnosticsOrigin => 'Паходжанне';

  @override
  String get webDiagnosticsScheme => 'Схема';

  @override
  String get webDiagnosticsPluginMode => 'Рэжым плагіна';

  @override
  String get webDiagnosticsWebRtcScan => 'Сканаванне WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'Прымусовы URL-адрас сервера';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL-адрас сервера па змаўчанні';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'URL-адрас проксі-сервера выяўлення';

  @override
  String get notConfigured => 'не наладжана';

  @override
  String get webDiagnosticsMixedContent => 'Змешаны кантэнт';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Гэта старонка загружаецца праз HTTPS, але адзін або некалькі настроеных URL-адрасоў з\'яўляюцца HTTP. Браўзеры блакуюць HTTPS-старонкі ад выкліку HTTP API.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Выпраўленне: абслугоўванне вашага медыясервера або канчатковай кропкі проксі праз HTTPS або загрузка Moon TV праз HTTP толькі ў надзейных лакальных сетках.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'У бягучых наладах выканання не выяўлена відавочнай канфігурацыі змешанага змесціва.';

  @override
  String get webDiagnosticsCorsChecklist => 'Кантрольны спіс CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Дазволіць паходжанне браўзера ў Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Уключыце аўтарызацыю, X-Emby-аўтарызацыю і X-Emby-токен у Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Адкрываць Content-Range і Accept-Ranges для трансляцыі і пошуку.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Вярніце 204 да OPTIONS перадпалётных запытаў.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Прыклад фрагмента загалоўка (стыль nginx)';

  @override
  String get note => 'Заўвага';

  @override
  String get webDiagnosticsNonWebNote =>
      'Гэты маршрут дыягностыкі прызначаны для вэб-зборак. Калі вы бачыце гэта на іншай платформе, гэтыя праверкі могуць не прымяняцца.';

  @override
  String get backToServerSelect => 'Назад да выбару сервера';

  @override
  String get signOutAllUsers => 'Выйсці ўсіх карыстальнікаў';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Дазвол мікрафона забаронены назаўжды. Уключыце яго ў наладах сістэмы.';

  @override
  String get voiceSearchPermissionRequired =>
      'Для галасавога пошуку патрабуецца доступ да мікрафона.';

  @override
  String get voiceSearchNoMatch => 'Не зразумеў. Паспрабуйце яшчэ раз.';

  @override
  String get voiceSearchNoSpeechDetected => 'Гаворка не выяўлена.';

  @override
  String get voiceSearchMicrophoneError => 'Памылка мікрафона.';

  @override
  String get voiceSearchNeedsInternet =>
      'Для галасавога пошуку патрэбны інтэрнэт.';

  @override
  String get voiceSearchServiceBusy =>
      'Галасавы сэрвіс заняты. Паспрабуйце яшчэ раз.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Дазвол мікрафона забаронены назаўжды.';

  @override
  String get microphonePermissionDenied =>
      'У дазволе на выкарыстанне мікрафона адмоўлена.';

  @override
  String get speechRecognitionUnavailable =>
      'Распазнаванне маўлення недаступнае на гэтай прыладзе.';

  @override
  String get openIosRoutePicker => 'Адкрыйце сродак выбару маршруту iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay інструмент выбару маршруту недаступны на гэтай прыладзе.';

  @override
  String get videos => 'Відэа';

  @override
  String get trailers => 'Трэйлеры';

  @override
  String get programs => 'Праграмы';

  @override
  String get songs => 'песні';

  @override
  String get photoAlbums => 'Фотаальбомы';

  @override
  String get photos => 'Фатаграфіі';

  @override
  String get people => 'Людзі';

  @override
  String get recentlyReleasedEpisodes => 'Нядаўна выпушчаныя эпізоды';

  @override
  String get watchAgain => 'Глядзець яшчэ раз';

  @override
  String get guestAppearances => 'Выступленні гасцей';

  @override
  String get appearancesSeerr => 'Ролі';

  @override
  String get crewContributionsSeerr => 'Удзел здымачнай групы';

  @override
  String get watchWithGroup => 'Глядзіце з групай';

  @override
  String get errors => 'Памылкі';

  @override
  String get warnings => 'Папярэджанні';

  @override
  String get disk => 'Дыск';

  @override
  String get openInBrowser => 'Адкрыць у браўзеры';

  @override
  String get embeddedBrowserNotAvailable =>
      'Убудаваны браўзер недаступны на гэтай платформе.';

  @override
  String get adminRestartServerConfirmation =>
      'Вы ўпэўнены, што хочаце перазапусціць сервер?';

  @override
  String get adminShutdownServerConfirmation =>
      'Вы ўпэўнены, што хочаце закрыць сервер? Вам трэба будзе перазапусціць яго ўручную.';

  @override
  String get internal => 'Унутраны';

  @override
  String get idle => 'Бяздзейны';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Карыстальнікі не знойдзены';

  @override
  String get adminNoUsersMatchSearch =>
      'Няма карыстальнікаў, якія адпавядаюць вашаму пошуку';

  @override
  String get adminNoDevicesFound => 'Прылады не знойдзены';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Няма прылад, якія адпавядаюць бягучым фільтрам';

  @override
  String get passwordSet => 'Пароль усталяваны';

  @override
  String get noPasswordConfigured => 'Пароль не наладжаны';

  @override
  String get remoteAccess => 'Аддалены доступ';

  @override
  String get localOnly => 'Толькі мясцовыя';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Не ўдалося загрузіць медыяаналітыку';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Камбінаваная аналітыка па ўсіх медыятэках.';

  @override
  String get analyticsTopArtists => 'Лепшыя выканаўцы';

  @override
  String get analyticsTopAuthors => 'Лепшыя аўтары';

  @override
  String get analyticsTopContributors => 'Лепшыя ўдзельнікі';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Бібліятэкі',
      many: '$count Бібліятэк',
      few: '$count Бібліятэкі',
      one: '$count Бібліятэка',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Для гэтага выбару пакуль няма даступных праіндэксаваных медыя.';

  @override
  String get analyticsLibraryDetails => 'Падрабязнасці бібліятэкі';

  @override
  String get analyticsLibraryBreakdown => 'Разбіўка бібліятэкі';

  @override
  String get analyticsNoLibrariesAvailable => 'Няма даступных бібліятэк.';

  @override
  String get adminServerAdministrationTitle => 'Адміністраванне сервера';

  @override
  String get adminServerPathData => 'даныя';

  @override
  String get adminServerPathImageCache => 'Кэш малюнкаў';

  @override
  String get adminServerPathCache => 'Кэш';

  @override
  String get adminServerPathLogs => 'Лагі';

  @override
  String get adminServerPathMetadata => 'Метададзеныя';

  @override
  String get adminServerPathTranscode => 'Перакадзіраваць';

  @override
  String get adminServerPathWeb => 'Інтэрнэт';

  @override
  String get adminNoServerPathsReturned =>
      'Гэты сервер не вяртае шляхі да сервера.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% выкарыстана';
  }

  @override
  String get userActivity => 'Актыўнасць карыстальніка';

  @override
  String get systemEvents => 'Сістэмныя падзеі';

  @override
  String get needsAttention => 'Патрабуе ўвагі';

  @override
  String get adminDrawerSectionServer => 'Сервер';

  @override
  String get adminDrawerSectionPlayback => 'Прайграванне';

  @override
  String get adminDrawerSectionDevices => 'прылады';

  @override
  String get adminDrawerSectionAdvanced => 'Пашыраны';

  @override
  String get adminDrawerSectionPlugins => 'Убудовы';

  @override
  String get adminDrawerSectionLiveTv => 'Жывое тэлебачанне';

  @override
  String get homeVideos => 'Хатняе відэа';

  @override
  String get mixedContent => 'Змешаны кантэнт';

  @override
  String get homeVideosAndPhotos => 'Хатнія відэа і фота';

  @override
  String get mixedMoviesAndShows => 'Змешаныя фільмы і шоу';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Запісы не знойдзены';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'У архіве .$extension не знойдзена старонак малюнкаў.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Памылка ўбудаванага візуалізатара ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Памылка візуалізацыі EPUB ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Адсутнічае лакальны файл для чытача: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status падчас адкрыцця дадзеных кнігі з $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Няма даступнай канчатковай кропкі чытальнай кнігі';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Фармат архіва коміксаў не падтрымліваецца: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Убудова для здабывання CBR недаступны на гэтай платформе.';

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
  String get failedToExtractCbrArchive => 'Не ўдалося распакаваць архіў .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Здабыча CB7 недаступная на гэтай платформе.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Убудова для здабывання CB7 недаступны на гэтай платформе.';

  @override
  String get closeGenrePanel => 'Закрыць панэль жанраў';

  @override
  String get loadingShuffle => 'Загрузка перамешвання...';

  @override
  String get libraryShuffleLabel => 'ПЕРАМЯШАЦЬ БІБЛІЯТЭКУ';

  @override
  String get randomShuffleLabel => 'ВЫПАДКОВЫ ПАРАДАК';

  @override
  String get genresShuffleLabel => 'ПЕРАМЯШАЦЬ ЖАНРЫ';

  @override
  String get autoHdrSwitching => 'Аўтаматычнае пераключэнне HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Аўтаматычна ўключыць HDR для прайгравання HDR-відэа і аднавіць рэжым адлюстравання пры выхадзе.';

  @override
  String get whenFullscreen => 'У поўнаэкранным рэжыме';

  @override
  String get changeArtwork => 'Змяніць ілюстрацыю';

  @override
  String get missing => 'Адсутнічае';

  @override
  String get transcodingLimits => 'Абмежаванні перакадавання';

  @override
  String get clearAllArtworkButton => 'Ачысціць усе ілюстрацыі?';

  @override
  String get clearAllArtworkWarning =>
      'Вы сапраўды хочаце ачысціць усе спампаваныя ілюстрацыі?';

  @override
  String get confirmClear => 'Пацвердзіць ачыстку';

  @override
  String confirmClearMessage(String itemType) {
    return 'Вы сапраўды хочаце ачысціць элемент «$itemType»?';
  }

  @override
  String get uploadButton => 'Загрузіць?';

  @override
  String get resolutionLabel => 'Раздзяляльнасць: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Паказваць ілюстрацыі толькі на мове інтэрфейсу';

  @override
  String get confirmClearAll => 'Пацвердзіць ачыстку ўсяго';

  @override
  String get imageUploadSuccess => 'Відарыс паспяхова загружаны!';

  @override
  String imageUploadFailed(String error) {
    return 'Не ўдалося загрузіць відарыс: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Не ўдалося задаць відарыс: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Не ўдалося выдаліць відарыс: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Не ўдалося ачысціць усе ілюстрацыі: $error';
  }

  @override
  String get yes => 'Так';

  @override
  String get posterCategory => 'Плакат';

  @override
  String get backdropsCategory => 'Фонавыя відарысы';

  @override
  String get bannerCategory => 'Банер';

  @override
  String get logoCategory => 'Лагатып';

  @override
  String get thumbnailCategory => 'Эскіз';

  @override
  String get artCategory => 'Ілюстрацыя';

  @override
  String get discArtCategory => 'Ілюстрацыя дыска';

  @override
  String get screenshotCategory => 'Здымак экрана';

  @override
  String get boxCoverCategory => 'Вокладка';

  @override
  String get boxRearCoverCategory => 'Задняя вокладка';

  @override
  String get menuArtCategory => 'Ілюстрацыя меню';

  @override
  String get confirmItemPoster => 'плакат';

  @override
  String get confirmItemBackdrop => 'фонавы відарыс';

  @override
  String get confirmItemBanner => 'банер';

  @override
  String get confirmItemLogo => 'лагатып';

  @override
  String get confirmItemThumbnail => 'эскіз';

  @override
  String get confirmItemArt => 'ілюстрацыя';

  @override
  String get confirmItemDiscArt => 'ілюстрацыя дыска';

  @override
  String get confirmItemScreenshot => 'здымак экрана';

  @override
  String get confirmItemBoxCover => 'вокладка';

  @override
  String get confirmItemBoxRearCover => 'задняя вокладка';

  @override
  String get confirmItemMenuArt => 'ілюстрацыя меню';

  @override
  String get resolutionAll => 'Усе';

  @override
  String get resolutionHigh => 'Высокая (1080p+)';

  @override
  String get resolutionMedium => 'Сярэдняя (720p)';

  @override
  String get resolutionLow => 'Нізкая (<720p)';

  @override
  String get sources => 'Крыніцы';

  @override
  String get audiobookChapters => 'Раздзелы';

  @override
  String get audiobookBookmarks => 'Закладкі';

  @override
  String get audiobookNotes => 'Нататкі';

  @override
  String get audiobookQueue => 'Чарга';

  @override
  String get audiobookTimeline => 'Шкала часу';

  @override
  String get audiobookTimelineEmpty => 'Шкала часу пустая';

  @override
  String get audiobookFocusedTimeline => 'Сфакусаваная шкала';

  @override
  String get audiobookExportBookmarks => 'Экспартаваць закладкі';

  @override
  String get audiobookExportNotes => 'Экспартаваць нататкі';

  @override
  String get audiobookExportAll => 'Экспартаваць усё';

  @override
  String audiobookExportSuccess(String path) {
    return 'Экспартавана ў $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Не ўдалося экспартаваць: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Тэкст';

  @override
  String get audiobookAddBookmark => 'Дадаць закладку';

  @override
  String get audiobookAddNote => 'Дадаць нататку';

  @override
  String get audiobookEditNote => 'Змяніць нататку';

  @override
  String get audiobookNoteHint => 'Напішыце нататку для гэтага моманту';

  @override
  String get audiobookSleepTimer => 'Таймер сну';

  @override
  String get audiobookSleepOff => 'Выкл.';

  @override
  String get audiobookSleepEndOfChapter => 'Канец раздзела';

  @override
  String get audiobookSleepCustom => 'Свой';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Засталося $remaining';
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
  String get audiobookPlaybackSpeed => 'Хуткасць прайгравання';

  @override
  String get audiobookRemainingTime => 'Засталося';

  @override
  String get audiobookElapsedTime => 'Прайшло';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Назад $seconds с';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Наперад $seconds с';
  }

  @override
  String get audiobookPreviousChapter => 'Папярэдні раздзел';

  @override
  String get audiobookNextChapter => 'Наступны раздзел';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Раздзел $current з $total';
  }

  @override
  String get audiobookNoChapters => 'Няма раздзелаў';

  @override
  String get audiobookNoBookmarks => 'Пакуль няма закладак';

  @override
  String get audiobookNoNotes => 'Пакуль няма нататак';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Закладка дададзена на $position';
  }

  @override
  String get audiobookSpeedReset => 'Скінуць да 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Захаваць';

  @override
  String get audiobookCancel => 'Адмяніць';

  @override
  String get audiobookDelete => 'Выдаліць';

  @override
  String get subtitlePreferences => 'Налады субтытраў';

  @override
  String get subtitlePreferencesDescription =>
      'Змяніце рэжымы субтытраў, стандартныя мовы, выгляд і параметры адлюстравання.';

  @override
  String get subtitleRendering => 'Адлюстраванне субтытраў';

  @override
  String get displayOptions => 'Параметры адлюстравання';

  @override
  String get releaseDateAscending => 'Дата выхаду (па ўзрастанні)';

  @override
  String get releaseDateDescending => 'Дата выхаду (па спаданні)';

  @override
  String get groupContributions => 'Групаваць удзел';

  @override
  String get groupMultipleRoles => 'Групаваць некалькі роляў';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Папярэджанне пра доступ на запіс у бібліятэку';

  @override
  String get libraryWriteAccessHowToFix => 'Як гэта выправіць:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Дайце дазвол на запіс службоваму карыстальніку Jellyfin (напр., jellyfin або Docker PUID/PGID) для папак вашай медыябібліятэкі на серверы.\n\n2. Або перайдзіце ў Панэль кіравання Jellyfin -> Бібліятэкі, адрэдагуйце гэтую бібліятэку і адключыце «Захоўваць ілюстрацыі ў медыяпапках», каб захоўваць ілюстрацыі ва ўнутранай базе даных Jellyfin.';

  @override
  String get dismiss => 'Закрыць';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Ваша бібліятэка «$libraryName» настроена захоўваць ілюстрацыі непасрэдна ў медыяпапках (уключана «Захоўваць ілюстрацыі ў медыяпапках»). Аднак Jellyfin праверыў доступ на запіс і не мае дазволу запісваць файлы ў гэты каталог:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Здаецца, Jellyfin не змог абнавіць ілюстрацыю. Ваша бібліятэка настроена захоўваць ілюстрацыі непасрэдна ў медыяпапках (уключана «Захоўваць ілюстрацыі ў медыяпапках»). Гэтая памылка звычайна ўзнікае, калі працэс сервера Jellyfin не мае дазволу запісваць файлы ў вашы медыякаталогі.';

  @override
  String get externalLists => 'Знешнія спісы';

  @override
  String get replay => 'Прайграць зноў';

  @override
  String get fileInformation => 'Звесткі пра файл';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Памер: $size  •  Фармат: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Паказаць усе аўдыядарожкі ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Паказаць усе дарожкі субтытраў ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Праверка магчымасці прамога прайгравання...';

  @override
  String get directPlayCapabilityLabel => 'Магчымасць прамога прайгравання: ';

  @override
  String get forced => 'Прымусовыя';

  @override
  String get transcodeContainerNotSupported =>
      'Фармат кантэйнера не падтрымліваецца плэерам.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'Відэакодэк не падтрымліваецца.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Аўдыякодэк не падтрымліваецца.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Фармат субтытраў не падтрымліваецца (патрабуе ўпальвання).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Аўдыяпрофіль не падтрымліваецца.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Відэапрофіль не падтрымліваецца.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Узровень відэа не падтрымліваецца.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Раздзяляльнасць відэа не падтрымліваецца гэтай прыладай.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Глыбіня колеру відэа не падтрымліваецца.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Частата кадраў відэа не падтрымліваецца.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Бітрэйт файла перавышае ліміт патоку плэера.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Бітрэйт відэа перавышае ліміт патоку.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Бітрэйт аўдыё перавышае ліміт патоку.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Колькасць аўдыяканалаў не падтрымліваецца.';

  @override
  String get sortAlphabetical => 'Па алфавіце';

  @override
  String get sortReleaseAscending => 'Парадак выхаду (па ўзрастанні)';

  @override
  String get sortReleaseDescending => 'Парадак выхаду (па спаданні)';

  @override
  String get sortCustomDragDrop => 'Уласны (перацягванне)';

  @override
  String get playlistSortOptions => 'Параметры сартавання плэйліста';

  @override
  String get resetSort => 'Скінуць сартаванне';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Перагледзець С$season:Э$episode';
  }

  @override
  String get rewatchPlaylist => 'Перагледзець плэйліст';

  @override
  String get noSubtitlesFound => 'Субтытры не знойдзены.';

  @override
  String get adminControls => 'Кіраванне адміністратара';

  @override
  String get impellerRendering => 'Рухавік рэндэрынгу (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller — сучасны GPU-рэндэрар Flutter для плаўнейшых анімацый і меншых падтармажванняў. На некаторых ТБ-прыстаўках і старых GPU ён можа выклікаць артэфакты або чорнае відэа; выключыце яго, калі бачыце такое. «Аўтаматычна» выбірае найлепшы варыянт для вашай прылады. Перазапусціце Moon TV, каб ужыць.';

  @override
  String get impellerAuto => 'Аўтаматычна';

  @override
  String get impellerOn => 'Укл.';

  @override
  String get impellerOff => 'Выкл.';

  @override
  String get impellerRestartTitle => 'Патрэбны перазапуск';

  @override
  String get impellerRestartMessage =>
      'Каб змяніць рухавік рэндэрынгу, Moon TV трэба перазапусціць. Закрыйце праграму, а потым адкрыйце яе зноў, каб ужыць змены.';

  @override
  String get impellerCloseNow => 'Закрыць праграму зараз';

  @override
  String get adminRefreshLibrary => 'Абнавіць бібліятэку';

  @override
  String get adminRefreshAllLibraries => 'Абнавіць усе бібліятэкі';

  @override
  String get adminRepoSortDateOldest => 'Дата дадання (спачатку старыя)';

  @override
  String get adminRepoSortDateNewest => 'Дата дадання (спачатку новыя)';

  @override
  String get adminRepoSortNameAsc => 'Па алфавіце (ад А да Я)';

  @override
  String get adminRepoSortNameDesc => 'Па алфавіце (ад Я да А)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Загрузка аналітыкі сервера... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Як у крыніцы';

  @override
  String get imdbTop250Movies => 'IMDb Топ-250 фільмаў';

  @override
  String get imdbTop250TvShows => 'IMDb Топ-250 серыялаў';

  @override
  String get imdbMostPopularMovies => 'Самыя папулярныя фільмы IMDb';

  @override
  String get imdbMostPopularTvShows => 'Самыя папулярныя серыялы IMDb';

  @override
  String get imdbLowestRatedMovies => 'Фільмы з найніжэйшым рэйтынгам IMDb';

  @override
  String get imdbTopEnglishMovies => 'Найлепшыя англамоўныя фільмы IMDb';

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
