// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Welsh (`cy`).
class AppLocalizationsCy extends AppLocalizations {
  AppLocalizationsCy([String locale = 'cy']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'DEWISIADAU CYFRIF';

  @override
  String get interfaceLanguage => 'Iaith y Rhyngwyneb';

  @override
  String get systemLanguageDefault => 'Rhagosodiad y System';

  @override
  String get signIn => 'Mewngofnodwch';

  @override
  String get empty => 'Gwag';

  @override
  String connectingToServer(String serverName) {
    return 'Yn cysylltu â $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Cyfrinair';

  @override
  String get username => 'Enw defnyddiwr';

  @override
  String get email => 'Ebost';

  @override
  String get quickConnectInstruction =>
      'Rhowch y cod hwn ar ddangosfwrdd gwe eich gweinydd:';

  @override
  String get waitingForAuthorization => 'Aros am awdurdodiad…';

  @override
  String get back => 'Yn ôl';

  @override
  String get serverUnavailable => 'Nid yw\'r gweinydd ar gael';

  @override
  String get loginFailed => 'Methodd mewngofnodi';

  @override
  String quickConnectUnavailable(String detail) {
    return 'Nid yw QuickConnect ar gael: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'Nid yw QuickConnect ar gael ($status): $detail';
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
  String get whosWatching => 'Pwy sy\'n gwylio?';

  @override
  String get addUser => 'Ychwanegu Defnyddiwr';

  @override
  String get selectServer => 'Dewiswch Gweinydd';

  @override
  String appVersionFooter(String version) {
    return 'fersiwn Moon TV $version';
  }

  @override
  String get savedServers => 'Gweinyddion Cadwedig';

  @override
  String get discoveredServers => 'Gweinyddion a Ddarganfyddwyd';

  @override
  String get noneFound => 'Dim wedi\'i ganfod';

  @override
  String get unableToConnectToServer => 'Methu cysylltu â\'r gweinydd';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Ychwanegu Gweinydd';

  @override
  String get embyConnect => 'Cyswllt Emby';

  @override
  String get removeServer => 'Dileu Gweinydd';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Tynnu \"$serverName\" o\'ch gweinyddwyr?';
  }

  @override
  String get cancel => 'Canslo';

  @override
  String get remove => 'Tynnu';

  @override
  String get connectToServer => 'Cysylltwch â\'r Gweinydd';

  @override
  String get serverAddress => 'Cyfeiriad y Gweinydd';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Cyswllt';

  @override
  String get secureStorageUnavailable => 'Storfa Ddiogel Ddim ar gael';

  @override
  String get secureStorageUnavailableMessage =>
      'Ni allai Moon TV gyrchu cylch allweddi eich system. Gall mewngofnodi barhau, ond mae\'n bosibl na fydd storfa docynnau ddiogel ar gael nes bod y cylch allweddi wedi\'i ddatgloi.';

  @override
  String get ok => 'iawn';

  @override
  String get settingsAppearanceTheme => 'Thema Ap';

  @override
  String get detailScreenStyle => 'Arddull y sgrin fanylion';

  @override
  String get detailScreenStyleSubtitle =>
      'Clasurol yw cynllun canolog gwreiddiol Moon TV. Modern yw cynllun sinematig ymatebol.';

  @override
  String get detailScreenStyleMoonfin => 'Clasurol';

  @override
  String get detailScreenStyleModern => 'Modern';

  @override
  String get expandedTabs => 'Tabiau Estynedig';

  @override
  String get expandedTabsSubtitle =>
      'Dangos cynnwys tab yn awtomatig wrth bori drwy\'r tabiau. Diffoddwch hyn i agor a chau pob tab â llaw.';

  @override
  String get showTechnicalDetails => 'Dangos Manylion Technegol?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Dangos gwybodaeth am y codec, y cydraniad a\'r ffrwd yng nghrynodeb y faner';

  @override
  String get recommendationSystem => 'System Argymell';

  @override
  String get recommendationSystemSubtitle =>
      'Defnyddiwch algorithm llyfrgell leol Moon TV Recommends neu Fetrigau Tebygrwydd ar-lein TMDb. Sylwer: mae angen gosod Darganfod ar gyfer argymhellion ar-lein.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV Recommends';

  @override
  String get recommendationSystemTmdb => 'Tebygrwydd TMDb';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Cyfyngu yn ôl y dosbarthiad oedran?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Cyfyngu awgrymiadau Moon TV Recommends yn ôl dosbarthiad oedran y cyfrwng targed';

  @override
  String get interfaceStyle => 'Arddull y Rhyngwyneb';

  @override
  String get interfaceStyleSubtitle =>
      'Mae Awtomatig yn cydweddu â\'ch dyfais. Dewiswch Apple neu Material i orfodi golwg benodol.';

  @override
  String get interfaceStyleAutomatic => 'Awtomatig';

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
  String get glassQuality => 'Ansawdd y Gwydr';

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
      'Mae Awto yn dewis yr effaith wydr orau ar gyfer y ddyfais hon. Mae Llawn yn gorfodi pylu go iawn; mae Gostyngedig yn defnyddio gwydr ysgafn sy\'n arbed pŵer y GPU.';

  @override
  String get glassQualityAuto => 'Awto';

  @override
  String get glassQualityFull => 'Llawn';

  @override
  String get glassQualityReduced => 'Gostyngedig';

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
      'Newid rhwng Moonfin a Neon Pulse heb ailgychwyn yr app';

  @override
  String get customThemeTitle => 'Thema Bersonol';

  @override
  String get customThemeSubtitle =>
      'Mae themâu personol yn newid elfennau gweledol ar draws Moon TV. Dewiswch un o\'r opsiynau hyn i weddu i\'ch arddull.';

  @override
  String get keyboardPreferSystemIme => 'Mae\'n well gennyf bysellfwrdd system';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Defnyddiwch eich dull mewnbwn dyfais yn ddiofyn ar gyfer mewnbynnu testun';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Clasurol';

  @override
  String get themeMoonfinSubtitle => 'Y rhagosodiad glân gwreiddiol.';

  @override
  String get themeNeonPulse => 'Pwls Neon';

  @override
  String get themeNeonPulseSubtitle =>
      'Arddull tonnau synth gyda llewyrch magenta, testun cyan, a chyferbyniad crôm cryfach';

  @override
  String get themeGlass => 'Gwydr';

  @override
  String get themeGlassSubtitle =>
      'Arddull gwydr hylifol gyda chefndir graddliw symudol, arwynebau barugog, ac acen glas Apple';

  @override
  String get theme8BitHero => 'Arwr 8-did';

  @override
  String get theme8BitHeroSubtitle =>
      'Arddull celf picsel retro gyda phalet trwchus, borderi bloclyd, cysgodion caled, a ffont picsel';

  @override
  String get embyConnectSignInSubtitle =>
      'Mewngofnodwch gyda\'ch cyfrif Emby Connect';

  @override
  String get emailOrUsername => 'E-bost neu Enw Defnyddiwr';

  @override
  String get selectAServer => 'Dewiswch Weinydd';

  @override
  String get tryAgain => 'Ceisiwch Eto';

  @override
  String get noLinkedServers =>
      'Dim gweinyddwyr sy\'n gysylltiedig â\'r cyfrif Emby Connect hwn';

  @override
  String get invalidEmbyConnectCredentials => 'Manylion annilys Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Enw defnyddiwr neu gyfrinair Emby Connect annilys';

  @override
  String get embyConnectExchangeNotSupported =>
      'Nid yw\'r gweinydd yn cefnogi cyfnewidfa Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Gwall rhwydwaith wrth gysylltu ag Emby Connect neu\'r gweinydd a ddewiswyd';

  @override
  String get loadingLinkedServers =>
      'Wrthi\'n llwytho gweinyddion cysylltiedig…';

  @override
  String get connectingToServerEllipsis => 'Wrthi\'n cysylltu â\'r gweinydd…';

  @override
  String get noReachableAddress => 'Ni ddarparwyd cyfeiriad cyraeddadwy';

  @override
  String get invalidServerExchangeResponse =>
      'Ymateb annilys o bwynt terfyn cyfnewid gweinydd';

  @override
  String unableToConnectTo(String target) {
    return 'Methu cysylltu â $target';
  }

  @override
  String get exitApp => 'Gadael Moon TV?';

  @override
  String get exitAppConfirmation => 'Ydych chi\'n siŵr eich bod am adael?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Ymadael';

  @override
  String get gameMenu => 'Dewislen';

  @override
  String get gamePaused => 'Wedi oedi';

  @override
  String get gameSaveState => 'Arbed cyflwr';

  @override
  String get games => 'Gemau';

  @override
  String get gameLoadState => 'Llwytho cyflwr';

  @override
  String get gameFastForward => 'Chwarae ymlaen';

  @override
  String get gameEmulatorSettings => 'Gosodiadau\'r efelychydd';

  @override
  String get gameNoCoreOptions =>
      'Nid oes gan y craidd hwn unrhyw opsiynau addasadwy.';

  @override
  String get gameHoldToOpenMenu => 'Daliwch i agor y ddewislen';

  @override
  String get gamePlaybackUnsupported =>
      'Nid yw chwarae gemau\'n cael ei gefnogi ar y ddyfais hon eto.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Nid oedd modd llwytho unrhyw resi cartref';

  @override
  String get noHomeRowsHint =>
      'Ceisiwch adnewyddu neu leihau adrannau cartref gweithredol.';

  @override
  String get retryHomeRows => 'Ailgynnig Rhesi Cartref';

  @override
  String get guide => 'Tywysydd';

  @override
  String get recordings => 'Recordiadau';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Atodlen';

  @override
  String get noItemsFound => 'Ni chanfuwyd unrhyw eitemau';

  @override
  String get home => 'Hafan';

  @override
  String get browseAll => 'Pori Pawb';

  @override
  String get genres => 'Genres';

  @override
  String get collectionPlaceholder => 'Bydd eitemau casglu yn ymddangos yma';

  @override
  String get browseByLetter => 'Pori trwy Lythyr';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Bydd pori yn nhrefn yr wyddor yn ymddangos yma';

  @override
  String get suggestions => 'Awgrymiadau';

  @override
  String get suggestionsPlaceholder =>
      'Bydd eitemau a awgrymir yn ymddangos yma';

  @override
  String get failedToLoadLibraries => 'Wedi methu llwytho llyfrgelloedd';

  @override
  String get noLibrariesFound => 'Ni ddaethpwyd o hyd i lyfrgelloedd';

  @override
  String get library => 'Llyfrgell';

  @override
  String get displaySettings => 'Gosodiadau Arddangos';

  @override
  String get allGenres => 'Pob Genres';

  @override
  String get noGenresFound => 'Heb ganfod genres';

  @override
  String failedToLoadFolderError(String error) {
    return 'Wedi methu llwytho ffolder: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Mae\'r ffolder hon yn wag';

  @override
  String itemCountLabel(int count) {
    return '$count eitem';
  }

  @override
  String get failedToLoadFavorites => 'Wedi methu llwytho ffefrynnau';

  @override
  String get retry => 'Ceisiwch eto';

  @override
  String get noFavoritesYet => 'Dim ffefrynnau eto';

  @override
  String get favorites => 'Ffefrynnau';

  @override
  String totalCountItems(int count) {
    return '$count Eitemau';
  }

  @override
  String get continuing => 'Yn parhau';

  @override
  String get ended => 'Wedi dod i ben';

  @override
  String get sortAndFilter => 'Trefnu a Hidlo';

  @override
  String get sortBy => 'Trefnu Yn ôl';

  @override
  String get display => 'Arddangos';

  @override
  String get small => 'Bach';

  @override
  String get medium => 'Canolig';

  @override
  String get large => 'Mawr';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Genres';
  }

  @override
  String get views => 'Golygfeydd';

  @override
  String get albums => 'Albymau';

  @override
  String get albumArtists => 'Artistiaid Albwm';

  @override
  String get artists => 'Artistiaid';

  @override
  String get bookmarks => 'Llyfrnodau';

  @override
  String get noSavedBookmarks =>
      'Dim nodau tudalen ar gyfer y teitl hwn wedi\'u cadw eto.';

  @override
  String get openBook => 'Llyfr Agored';

  @override
  String get chapter => 'Pennod';

  @override
  String get page => 'Tudalen';

  @override
  String get bookmark => 'Llyfrnod';

  @override
  String get justNow => 'Dim ond nawr';

  @override
  String minutesAgo(int count) {
    return '${count}m yn ôl';
  }

  @override
  String hoursAgo(int count) {
    return '${count}awr yn ôl';
  }

  @override
  String daysAgo(int count) {
    return '${count}d yn ôl';
  }

  @override
  String get discoverySubjects => 'Pynciau Darganfod';

  @override
  String get pickDiscoverySubjects =>
      'Dewiswch pa ffrydiau pwnc i\'w dangos yn Darganfod.';

  @override
  String get apply => 'Gweithredu';

  @override
  String get openLink => 'Agor Dolen';

  @override
  String get scanWithYourPhone => 'Sganiwch gyda\'ch ffôn';

  @override
  String get audiobookGenres => 'Genres Llyfrau Llafar';

  @override
  String get pickAudiobookGenres =>
      'Dewiswch pa genres i\'w dangos yn Audiobook Discover.';

  @override
  String get discoverAudiobooks => 'Darganfod Llyfrau Llafar';

  @override
  String get librivoxDescription =>
      'Teitlau parth cyhoeddus poblogaidd gan LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count teitl';
  }

  @override
  String get scrollLeft => 'Sgroliwch i\'r chwith';

  @override
  String get scrollRight => 'Sgroliwch i\'r dde';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Methu llwytho\'r genre hwn ar hyn o bryd.';

  @override
  String get continueReading => 'Parhau i Ddarllen';

  @override
  String get savedHighlights => 'Uchafbwyntiau wedi\'u Cadw';

  @override
  String get continueListening => 'Parhewch i Wrando';

  @override
  String get listen => 'Gwrandewch';

  @override
  String get resume => 'Parhau';

  @override
  String get failedToLoadLibrary => 'Wedi methu llwytho\'r llyfrgell';

  @override
  String get popularNow => 'Poblogaidd Nawr';

  @override
  String get savedForLater => 'Wedi\'i Gadw Ar Gyfer Yn Ddiweddarach';

  @override
  String get topListens => 'Top Yn gwrando';

  @override
  String get unreadDiscoveries => 'Darganfyddiadau Heb eu Darllen';

  @override
  String get pickUpAgain => 'Codwch Eto';

  @override
  String get bookHighlightsDescription =>
      'Eich llyfrau gydag uchafbwyntiau, ffefrynnau, neu gynnydd darllen.';

  @override
  String get handPickedFromLibrary => 'Wedi\'i ddewis â llaw o\'ch llyfrgell.';

  @override
  String get handPickedFromListeningQueue =>
      'Wedi\'i ddewis â llaw o\'ch ciw gwrando.';

  @override
  String get booksWithHighlights =>
      'Llyfrau gydag uchafbwyntiau, ffefrynnau, neu gynnydd darllen.';

  @override
  String get jumpBackNarration =>
      'Neidiwch yn ôl i\'r naratif heb hela am eich lle.';

  @override
  String get unreadBooksReady =>
      'Llyfrau heb eu darllen yn barod ar gyfer yr awr dawel nesaf.';

  @override
  String get quickAccessFavorites =>
      'Mynediad cyflym i\'r llyfrau rydych chi\'n dod yn ôl atynt o hyd.';

  @override
  String get searchAudiobooks => 'Chwilio llyfrau sain';

  @override
  String get searchYourLibrary => 'Chwiliwch eich llyfrgell';

  @override
  String get pickUpStory => 'Codwch y stori lle gwnaethoch chi adael';

  @override
  String get savedPlacesChapters =>
      'Eich lleoedd sydd wedi\'u cadw a\'ch penodau anorffenedig';

  @override
  String authorsCount(int count) {
    return '$count awduron';
  }

  @override
  String genresCount(int count) {
    return '$count genre';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% wedi\'i gwblhau';
  }

  @override
  String get readyWhenYouAre => 'Yn barod pan fyddwch chi';

  @override
  String get details => 'Manylion';

  @override
  String get listeningRoom => 'Ystafell Wrando';

  @override
  String get bookmarksAndProgress => 'Llyfrnodau a Chynnydd';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'Teitlau $count wedi\'u trefnu i\'w darllen - pori yn gyntaf.';
  }

  @override
  String get titles => 'Teitlau';

  @override
  String get allTitles => 'Pob Teitl';

  @override
  String get authors => 'Awduron';

  @override
  String get browseByAuthor => 'Pori Yn ôl Awdur';

  @override
  String get browseByGenre => 'Pori Yn ôl Genre';

  @override
  String get discover => 'Darganfod';

  @override
  String get trendingTitlesOpenLibrary =>
      'Teitlau tueddu fesul pwnc o Open Library.';

  @override
  String get noBookmarkedItems => 'Dim eitemau wedi\'u nod tudalen eto';

  @override
  String get nothingMatchesSection =>
      'Nid oes dim yn cyfateb i\'r adran hon eto. Rhowch gynnig ar dab arall neu dewch yn ôl ar ôl i gysoni\'r llyfrgell ddod i ben.';

  @override
  String noLabelFound(String label) {
    return 'Ni chanfuwyd $label';
  }

  @override
  String get folder => 'Ffolder';

  @override
  String get filters => 'Hidlau';

  @override
  String get readingStatus => 'Statws Darllen';

  @override
  String get playedStatus => 'Statws chwarae';

  @override
  String get readStatus => 'Darllen';

  @override
  String get watched => 'Gwyliwyd';

  @override
  String get unwatched => 'Heb ei wylio';

  @override
  String get seriesStatus => 'Statws y Gyfres';

  @override
  String get allLibraries => 'Pob Llyfrgell';

  @override
  String get books => 'Llyfrau';

  @override
  String get latestBooks => 'Llyfrau Diweddaraf';

  @override
  String get latestAudiobooks => 'Llyfrau Sain Diweddaraf';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count llyfr',
      two: '$count lyfr',
      zero: '$count o lyfrau',
      one: '1 llyfr',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Llyfr';

  @override
  String get bookFormatAudiobook => 'Llyfr sain';

  @override
  String bookPercentRead(int percent) {
    return '$percent% wedi\'i ddarllen';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time ar ôl';
  }

  @override
  String get bookHeroRead => 'Darllen';

  @override
  String get bookHeroListen => 'Gwrando';

  @override
  String get author => 'Awdur';

  @override
  String get unknownAuthor => 'Awdur Anhysbys';

  @override
  String get uncategorized => 'Heb gategori';

  @override
  String get overview => 'Trosolwg';

  @override
  String get noLibrivoxDescription =>
      'Ni ddarparwyd disgrifiad gan LibriVox ar gyfer y teitl hwn eto.';

  @override
  String get readers => 'Darllenwyr';

  @override
  String get openLinks => 'Agor Dolenni';

  @override
  String get librivoxPage => 'Tudalen LibriVox';

  @override
  String get internetArchive => 'Archif Rhyngrwyd';

  @override
  String get rssFeed => 'Porthiant RSS';

  @override
  String get downloadZip => 'Lawrlwythwch Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count adrannau';
  }

  @override
  String get noOpenLibraryOverview =>
      'Dim trosolwg ar gael gan Open Library ar gyfer y teitl hwn eto.';

  @override
  String get subjects => 'Pynciau';

  @override
  String get all => 'Pawb';

  @override
  String booksCount(int count) {
    return '$count llyfrau';
  }

  @override
  String get couldNotLoadSubject => 'Methu llwytho\'r pwnc hwn ar hyn o bryd.';

  @override
  String get audiobookDetails => 'Manylion Llyfrau Llafar';

  @override
  String authorsCountTitle(int count) {
    return '$count Awduron';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count llyfr sain',
      two: '$count lyfr sain',
      zero: '$count o lyfrau sain',
      one: '1 llyfr sain',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Rhestr Traciau';

  @override
  String get itemListPlaceholder => 'Bydd rhestr o eitemau yn ymddangos yma';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Dileu';

  @override
  String get save => 'Cadw';

  @override
  String get moreLikeThis => 'Mwy Fel Hyn';

  @override
  String get castAndCrew => 'Cast a Chriw';

  @override
  String get collection => 'Casgliad';

  @override
  String get episodes => 'Penodau';

  @override
  String get seasons => 'Tymhorau';

  @override
  String get chapters => 'Penodau';

  @override
  String get features => 'Nodweddion';

  @override
  String get movies => 'Ffilmiau';

  @override
  String get musicVideos => 'Fideos Cerddoriaeth';

  @override
  String get series => 'Cyfresi';

  @override
  String get other => 'Arall';

  @override
  String get discography => 'Disgograffi';

  @override
  String get similarArtists => 'Artistiaid tebyg';

  @override
  String get tableOfContents => 'Tabl Cynnwys';

  @override
  String get tracklist => 'Rhestr traciau';

  @override
  String discNumber(int number) {
    return 'Disg $number';
  }

  @override
  String get biography => 'Bywgraffiad Biography I thank Mr';

  @override
  String get authorDetails => 'Manylion Awdur';

  @override
  String get noOverviewAvailable =>
      'Nid oes trosolwg ar gael ar gyfer y teitl hwn eto.';

  @override
  String get noBiographyAvailable =>
      'Nid oes bywgraffiad ar gael i\'r awdur hwn.';

  @override
  String get noBooksFound => 'Ni chafwyd hyd i lyfrau ar gyfer yr awdur hwn.';

  @override
  String get unableToLoadAuthorDetails =>
      'Methu llwytho manylion yr awdur ar hyn o bryd.';

  @override
  String firstPublished(int year) {
    return 'Cyhoeddwyd gyntaf $year';
  }

  @override
  String published(int year) {
    return 'Wedi cyhoeddi $year';
  }

  @override
  String get publicationDateUnknown => 'Dyddiad cyhoeddi yn anhysbys';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tymhorau',
      one: '1 Tymor',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Yn gorffen yn $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Eitemau';

  @override
  String get extras => 'Ychwanegion';

  @override
  String get behindTheScenes => 'Y Tu Ôl i\'r Llenni';

  @override
  String get deletedScenes => 'Golygfeydd wedi\'u Dileu';

  @override
  String get featurettes => 'Featurettes';

  @override
  String get interviews => 'Cyfweliadau';

  @override
  String get scenes => 'Golygfeydd';

  @override
  String get shorts => 'Ffilmiau Byrion';

  @override
  String timeRemaining(String time) {
    return '$time ar ôl';
  }

  @override
  String endsIn(String time) {
    return 'Yn gorffen ymhen $time';
  }

  @override
  String get view => 'Golwg';

  @override
  String get resumeReading => 'Ail-ddechrau Darllen';

  @override
  String get read => 'Darllen';

  @override
  String resumeFrom(String position) {
    return 'Ail-ddechrau o $position';
  }

  @override
  String get startOver => 'Cychwyn Drosodd';

  @override
  String get restart => 'Ailgychwyn';

  @override
  String get readOffline => 'Darllenwch All-lein';

  @override
  String get playOffline => 'Chwarae All-lein';

  @override
  String get audio => 'Sain';

  @override
  String get subtitles => 'Isdeitlau';

  @override
  String get version => 'Fersiwn';

  @override
  String get cast => 'Castio';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Rhaghysbyseb';

  @override
  String get finished => 'Wedi gorffen';

  @override
  String get unread => 'Heb ei ddarllen';

  @override
  String get favorited => 'Ffafrio';

  @override
  String get favorite => 'Hoff';

  @override
  String get playlist => 'Rhestr chwarae';

  @override
  String get downloaded => 'Wedi\'i lawrlwytho';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Lawrlwythwch Pawb';

  @override
  String get download => 'Lawrlwythwch';

  @override
  String get deleteDownloaded => 'Dileu Wedi\'i Lawrlwytho';

  @override
  String get goToSeries => 'Ewch i Gyfres';

  @override
  String get editMetadata => 'Golygu Metadata';

  @override
  String get less => 'Llai';

  @override
  String get more => 'Mwy';

  @override
  String get deleteItem => 'Dileu Eitem';

  @override
  String get deletePlaylist => 'Dileu Rhestr Chwarae';

  @override
  String get deletePlaylistMessage =>
      'Dileu\'r rhestr chwarae hon o\'r gweinydd?';

  @override
  String get deleteItemMessage => 'Dileu\'r eitem hon o\'r gweinydd?';

  @override
  String get failedToDeletePlaylist => 'Wedi methu dileu rhestr chwarae';

  @override
  String get failedToDeleteItem => 'Wedi methu dileu\'r eitem';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Ailenwi Rhestr Chwarae';

  @override
  String get playlistName => 'Enw rhestr chwarae';

  @override
  String get deleteDownloadedAlbum => 'Dileu Albwm Wedi\'i Lawrlwytho';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Dileu traciau wedi\'u llwytho i lawr ar gyfer \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted =>
      'Traciau wedi\'u llwytho i lawr wedi\'u dileu';

  @override
  String get downloadedTracksDeleteFailed =>
      'Nid oedd modd dileu rhai traciau a lawrlwythwyd';

  @override
  String get noTracksLoaded => 'Dim traciau wedi\'u llwytho';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Na $itemLabel wedi\'i lwytho';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Wrthi\'n llwytho i lawr $title ($count items)…';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Ydych chi\'n siŵr eich bod am ddileu \"$name\" o\'r gweinydd? Ni ellir dadwneud y weithred hon.';
  }

  @override
  String get itemDeleted => 'Eitem wedi\'i dileu';

  @override
  String get noPlayableTrailerFound => 'Ni chanfuwyd trelar chwaraeadwy.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Fformat llyfr heb ei gefnogi: .$extension';
  }

  @override
  String get audioTrack => 'Trac Sain';

  @override
  String get subtitleTrack => 'Trac Isdeitl';

  @override
  String get none => 'Dim';

  @override
  String get downloadSubtitlesLabel => 'Lawrlwythwch isdeitlau…';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Chwiliwch gan ddefnyddio\'r ategyn OpenSubtitles';

  @override
  String get downloadSubtitles => 'Lawrlwythwch Isdeitlau';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid =>
      'Mae\'r is-deitl a ddewiswyd yn annilys.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Isdeitl wedi\'i lawrlwytho a\'i ddewis: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Isdeitl wedi\'i lawrlwytho. Gall gymryd eiliad i ymddangos tra bod Jellyfin yn adnewyddu\'r eitem.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Ni chanfuwyd unrhyw is-deitlau o bell ar gyfer $language.';
  }

  @override
  String get selectVersion => 'Dewiswch Fersiwn';

  @override
  String versionNumber(int number) {
    return 'Fersiwn $number';
  }

  @override
  String get downloadAllQuality => 'Lawrlwythwch Pawb - Ansawdd';

  @override
  String get downloadQuality => 'Ansawdd Lawrlwytho';

  @override
  String get originalFileNoReencoding => 'Ffeil wreiddiol, dim ail-godio';

  @override
  String get originalFilesNoReencoding => 'Ffeiliau gwreiddiol, dim ail-godio';

  @override
  String get noEpisodesLoaded => 'Dim penodau wedi\'u llwytho';

  @override
  String downloadingItem(String name, String quality) {
    return 'Wrthi\'n lawrlwytho $name ($quality)…';
  }

  @override
  String get deleteDownloadedFiles => 'Dileu Ffeiliau Wedi\'u Lawrlwytho';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Dileu ffeiliau lleol ar gyfer $typeLabel?\n\nBydd hyn yn rhyddhau lle storio. Gallwch ail-lwytho i lawr yn ddiweddarach.';
  }

  @override
  String get downloadedFilesDeleted =>
      'Ffeiliau wedi\'u llwytho i lawr wedi\'u dileu';

  @override
  String get failedToDeleteFiles => 'Wedi methu dileu ffeiliau';

  @override
  String get deleteFiles => 'Dileu Ffeiliau';

  @override
  String get director => 'CYFARWYDDWR';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'CYFARWYDDWYR';

  @override
  String get writer => 'AWDUR';

  @override
  String get writers => 'SGRIPTWYR';

  @override
  String get studio => 'STIWDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count mwy';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Penodau';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Pennod $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Pennod $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trac',
      many: '$count thrac',
      few: '$count thrac',
      two: '$count drac',
      zero: '$count o draciau',
      one: '1 trac',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pennod',
      many: '$count phennod',
      few: '$count pennod',
      two: '$count bennod',
      zero: '$count o benodau',
      one: '1 bennod',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Ganwyd $date';
  }

  @override
  String died(String date) {
    return 'Bu farw $date';
  }

  @override
  String age(int age) {
    return 'Oedran $age';
  }

  @override
  String get showLess => 'Dangos Llai';

  @override
  String get readMore => 'Darllen Mwy';

  @override
  String get shuffle => 'Cymysgu';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Hapchwarae\'r holl gerddoriaeth';

  @override
  String get carSignInPrompt => 'Mewngofnodwch i Moon TV ar eich ffôn';

  @override
  String get carServerUnreachable => 'Methu cyrraedd eich gweinydd';

  @override
  String downloadsCount(int count) {
    return '$count lawrlwythiadau';
  }

  @override
  String get perfectMatch => 'Cydweddiad perffaith';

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
  String get mono => 'Mono';

  @override
  String get stereo => 'Stereo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Mae angen caniatâd rheoli isdeitl Jellyfin ar gyfer y defnyddiwr hwn ar gyfer is-deitl o bell $action.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Methodd \"$action\" ar gyfer isdeitlau: ni chafwyd hyd i\'r teitl hwn.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Is-deitl o bell $action methu: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Methodd \"$action\" ar gyfer isdeitlau ar hyn o bryd. Rhowch gynnig arall arni mewn munud.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Wedi methu $action isdeitlau o bell.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'pob pennod wedi\'i lawrlwytho ar gyfer \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'pob pennod wedi\'i lawrlwytho yn y tymor hwn';

  @override
  String get stillWatching => 'Dal i Wylio?';

  @override
  String get unableToLoadTrailerStream => 'Methu llwytho ffrwd trelar.';

  @override
  String get trailerTimedOut => 'Trelar wedi dod i ben wrth lwytho.';

  @override
  String get playbackFailedForTrailer =>
      'Methodd chwarae ar gyfer y trelar hwn.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Nid yw castio ar gael yn ystod chwarae all-lein.';

  @override
  String castActionFailed(String label, String error) {
    return '$label methodd y weithred: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Wedi methu gosod cyfaint y cast: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Rheolaethau';
  }

  @override
  String get deviceVolume => 'Cyfrol Dyfais';

  @override
  String get unavailable => 'Ddim ar gael';

  @override
  String get syncPosition => 'Safle Cysoni';

  @override
  String stopCast(String label) {
    return 'Stopiwch $label';
  }

  @override
  String get queueIsEmpty => 'Mae\'r ciw yn wag';

  @override
  String trackNumber(int number) {
    return 'Traciwch $number';
  }

  @override
  String get remotePlayback => 'Chwarae o Bell';

  @override
  String get castingToGoogleCast => 'Castio i Google Cast';

  @override
  String get castingViaAirPlay => 'Castio trwy AirPlay';

  @override
  String get castingViaDlna => 'Castio trwy DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds eiliadau';
  }

  @override
  String get longPressToUnlock => 'Pwyswch hir i ddatgloi';

  @override
  String get off => 'I ffwrdd';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Awto';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'Diystyru Bitrate';

  @override
  String get audioDelay => 'Oedi Sain';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Oedi Isdeitl';

  @override
  String get reset => 'Ailosod';

  @override
  String get playbackInformation => 'Gwybodaeth Chwarae';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Chwarae yn ôl';

  @override
  String get playMethod => 'Dull Chwarae';

  @override
  String get directPlay => 'Chwarae Uniongyrchol';

  @override
  String get transcoding => 'Trawsgodio';

  @override
  String get transcodeReasons => 'Rhesymau Trawsgodio';

  @override
  String get player => 'Chwaraewr';

  @override
  String get container => 'Cynhwysydd';

  @override
  String get bitrate => 'Cyfradd didau';

  @override
  String get video => 'Fideo';

  @override
  String get resolution => 'Datrysiad';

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
  String get codec => 'Codec';

  @override
  String get videoBitrate => 'Cyfradd Fideo';

  @override
  String get track => 'Trac';

  @override
  String get channels => 'Sianeli';

  @override
  String get audioBitrate => 'Bitrate Sain';

  @override
  String get sampleRate => 'Cyfradd Sampl';

  @override
  String get format => 'Fformat';

  @override
  String get type => 'Math';

  @override
  String get external => 'Allanol';

  @override
  String get embedded => 'Gwreiddio';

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
    return '$protocol gwall sesiwn';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Wedi methu llwytho manylion y llyfr: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Nid yw mewn-app rendro EPUB ar gael ar y platfform hwn eto.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Ni all y fformat hwn (.$extension) gael ei rendro yn yr ap eto.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Nid yw rendrad dogfen wedi\'i fewnosod ar gael ar y platfform hwn.';

  @override
  String get couldNotOpenExternalViewer => 'Methu agor gwyliwr allanol.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Wedi methu ag agor darllenydd mewn-app: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Mae nod tudalen eisoes wedi\'i gadw yn $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Ychwanegwyd nod tudalen: $label';
  }

  @override
  String get noBookmarksYet =>
      'Dim nodau tudalen eto.\nTapiwch yr eicon nod tudalen wrth ddarllen i arbed eich safle.';

  @override
  String get noTableOfContentsAvailable => 'Dim tabl cynnwys ar gael';

  @override
  String pageLabel(int number) {
    return 'Tudalen $number';
  }

  @override
  String get position => 'Swydd';

  @override
  String get bookReader => 'Darllenydd Llyfrau';

  @override
  String formatExtension(String extension) {
    return 'Fformat: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent % darllen';
  }

  @override
  String get updating => 'Wrthi\'n diweddaru…';

  @override
  String get markUnread => 'Marcio Heb ei Ddarllen';

  @override
  String get markAsRead => 'Marciwch fel Darllen';

  @override
  String get reloadReader => 'Ail-lwytho Darllenydd';

  @override
  String get noPagesFound => 'Heb ganfod tudalennau.';

  @override
  String get failedToDecodePageImage =>
      'Wedi methu â dadgodio delwedd tudalen.';

  @override
  String resetZoom(String zoom) {
    return 'Ailosod Chwyddo (${zoom}x)';
  }

  @override
  String get singlePage => 'Tudalen Sengl';

  @override
  String get twoPageSpread => 'Lledaeniad Dwy Dudalen';

  @override
  String get addBookmark => 'Ychwanegu Nod tudalen';

  @override
  String get bookmarksEllipsis => 'Llyfrnodau…';

  @override
  String get markedAsRead => 'Wedi ei nodi fel wedi ei ddarllen';

  @override
  String get markedAsUnread => 'Wedi\'i farcio fel heb ei ddarllen';

  @override
  String failedToUpdateReadState(String error) {
    return 'Wedi methu â diweddaru cyflwr darllen: $error';
  }

  @override
  String get themeSystem => 'Thema: System';

  @override
  String get themeLight => 'Thema: Golau';

  @override
  String get themeDark => 'Thema: Tywyll';

  @override
  String get themeSepia => 'Thema: Sepia';

  @override
  String get invertColorsFixedLayout => 'Lliwiau Gwrthdro (cynllun sefydlog)';

  @override
  String get invertColorsPdf => 'Lliwiau Gwrthdro (PDF)';

  @override
  String get preparingInAppReader => 'Wrthi\'n paratoi darllenydd mewn-app…';

  @override
  String get pdfDataNotAvailable => 'Data PDF ddim ar gael.';

  @override
  String get readerFallbackModeActive =>
      'Modd wrth gefn darllenydd yn weithredol';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Ni all y platfform hwn gynnal y peiriant dogfennau wedi\'i fewnosod ar gyfer ffeiliau $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Defnyddiwch Reload Reader ar ôl newid i darged platfform â chymorth (Android, iOS, macOS).';

  @override
  String get openExternally => 'Agor yn Allanol';

  @override
  String get noEpubChaptersFound => 'Ni chafwyd hyd i benodau EPUB.';

  @override
  String get readerNotReady => 'Darllenydd ddim yn barod.';

  @override
  String get seriesRecordings => 'Recordiadau Cyfres';

  @override
  String get now => 'Yn awr';

  @override
  String get sports => 'Chwaraeon';

  @override
  String get news => 'Newyddion';

  @override
  String get kids => 'Plant';

  @override
  String get premiere => 'Première';

  @override
  String get guideTimeline => 'Llinell Amser Canllaw';

  @override
  String failedToLoadGuide(String error) {
    return 'Wedi methu llwytho\'r canllaw: $error';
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
  String get noChannelsFound => 'Heb ganfod sianeli';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'BYW';

  @override
  String guideNextProgram(String time, String title) {
    return 'Nesaf: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '${minutes}m ar ôl';
  }

  @override
  String guideHoursLeft(int hours) {
    return '${hours}h ar ôl';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '${hours}h ${minutes}m ar ôl';
  }

  @override
  String get movie => 'Ffilm';

  @override
  String get removedFromFavoriteChannels => 'Wedi\'i dynnu o hoff sianeli';

  @override
  String get addedToFavoriteChannels => 'Ychwanegwyd at hoff sianeli';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Wedi methu diweddaru hoff sianel';

  @override
  String get unfavoriteChannel => 'Sianel anffafriol';

  @override
  String get favoriteChannel => 'Hoff Sianel';

  @override
  String get record => 'Recordio';

  @override
  String get cancelRecordingAction => 'Canslo Recordio';

  @override
  String get programSetToRecord => 'Rhaglen wedi\'i gosod i gofnodi';

  @override
  String get recordingCancelled => 'Canslo\'r recordiad';

  @override
  String get unableToCreateRecording => 'Methu creu recordiad';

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
  String get watch => 'Gwylio';

  @override
  String get close => 'Cau';

  @override
  String failedToPlayChannel(String name) {
    return 'Wedi methu chwarae $name';
  }

  @override
  String get failedToLoadRecordings => 'Wedi methu llwytho recordiadau';

  @override
  String get scheduledInNext24Hours => 'Wedi\'i amserlennu yn y 24 awr nesaf';

  @override
  String get recentRecordings => 'Recordiadau Diweddar';

  @override
  String get tvSeries => 'Cyfres Deledu';

  @override
  String get failedToLoadSchedule => 'Wedi methu llwytho\'r amserlen';

  @override
  String get noScheduledRecordings => 'Dim recordiadau wedi\'u hamserlennu';

  @override
  String get cancelRecording => 'Canslo Recordio?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Canslo recordiad wedi\'i amserlennu o \"$name\"?';
  }

  @override
  String get no => 'Na';

  @override
  String get yesCancel => 'Ydw, Diddymu';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Wedi methu canslo recordiad';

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
      'Wedi methu llwytho recordiadau cyfres';

  @override
  String get noSeriesRecordings => 'Dim recordiadau cyfres';

  @override
  String get cancelSeriesRecording => 'Canslo Recordio Cyfres';

  @override
  String get cancelSeriesRecordingQuestion => 'Canslo Recordio Cyfres?';

  @override
  String stopRecordingName(String name) {
    return 'Stopio recordio \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Wedi methu canslo recordiad cyfres';

  @override
  String get searchThisLibrary => 'Chwiliwch y llyfrgell hon…';

  @override
  String get searchEllipsis => 'Chwilio…';

  @override
  String noResultsForQuery(String query) {
    return 'Dim canlyniadau ar gyfer \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Methodd y chwiliad: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Math o Gyfrif Darganfod';

  @override
  String get jellyfinAccount => 'Cyfrif gweinydd';

  @override
  String get localAccount => 'Lleol';

  @override
  String get savedMedia => 'Cyfryngau wedi\'u Cadw';

  @override
  String get tvShows => 'Sioeau Teledu';

  @override
  String get music => 'Cerddoriaeth';

  @override
  String get musicAlbums => 'Albymau Cerddoriaeth';

  @override
  String get noMediaInFilter => 'Dim cyfrwng yn yr hidlydd hwn';

  @override
  String get noDownloadedMediaYet => 'Dim cyfryngau wedi\'u llwytho i lawr eto';

  @override
  String get browseLibrary => 'Pori\'r Llyfrgell';

  @override
  String get deleteDownload => 'Dileu Dadlwythiad';

  @override
  String removeItemAndFiles(String name) {
    return 'Tynnu \"$name\" a\'i ffeiliau?';
  }

  @override
  String tracksCount(int count) {
    return '$count traciau';
  }

  @override
  String get album => 'Albwm';

  @override
  String get playAlbum => 'Chwarae Albwm';

  @override
  String failedToLoadAlbum(String error) {
    return 'Wedi methu llwytho albwm: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Ni chanfuwyd unrhyw draciau wedi\'u lawrlwytho ar gyfer $name.';
  }

  @override
  String get season => 'Tymor';

  @override
  String get errorLoadingEpisodes => 'Gwall wrth lwytho penodau';

  @override
  String get noDownloadedEpisodes => 'Dim penodau wedi\'u llwytho i lawr';

  @override
  String get deleteEpisode => 'Dileu Pennod';

  @override
  String removeName(String name) {
    return 'Tynnu \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes mun';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'T$season P$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'Pennod $number';
  }

  @override
  String get seriesNotFound => 'Cyfres heb ei chanfod';

  @override
  String get errorLoadingSeries => 'Gwall wrth lwytho\'r gyfres';

  @override
  String get downloadedEpisodes => 'Penodau wedi\'u Lawrlwytho';

  @override
  String seasonNumber(int number) {
    return 'Tymor $number';
  }

  @override
  String seasonChip(int number) {
    return 'T$number';
  }

  @override
  String get specials => 'Cwnstabliaid arbennig';

  @override
  String get deleteSeason => 'Dileu Tymor';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Dileu pob pennod sydd wedi\'i lawrlwytho yn $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pennod',
      many: '$count phennod',
      few: '$count pennod',
      two: '$count bennod',
      zero: '$count o benodau',
      one: '1 bennod',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Rheoli Storio';

  @override
  String get storageBreakdown => 'Chwalfa Storio';

  @override
  String get downloadedItems => 'Eitemau wedi\'u Lawrlwytho';

  @override
  String get deleteAllDownloads => 'Dileu Pob Lawrlwythiad';

  @override
  String get deleteAllDownloadsWarning =>
      'Bydd hyn yn cael gwared ar yr holl ffeiliau cyfryngau wedi\'u llwytho i lawr ac ni ellir eu dadwneud.';

  @override
  String get deleteAll => 'Dileu Pawb';

  @override
  String get deleteSelected => 'Dileu Wedi\'i Ddewis';

  @override
  String deleteSelectedCount(int count) {
    return 'Dileu eitemau wedi\'u llwytho i lawr $count?';
  }

  @override
  String get musicAndAudiobooks => 'Cerddoriaeth a Llyfrau Llafar';

  @override
  String get images => 'Delweddau';

  @override
  String get database => 'Cronfa Ddata';

  @override
  String ofStorageLimit(String limit) {
    return 'o derfyn $limit';
  }

  @override
  String get settings => 'Gosodiadau';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Dilysu';

  @override
  String get autoLoginServerManagement =>
      'Mewngofnodi awtomatig, rheoli gweinydd';

  @override
  String get pinCode => 'Cod PIN';

  @override
  String get setUpPinCodeProtection => 'Sefydlu amddiffyniad cod PIN';

  @override
  String get parentalControls => 'Rheolaethau Rhieni';

  @override
  String get contentRatingRestrictions => 'Cyfyngiadau graddio cynnwys';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, datrys, ymddygiad';

  @override
  String get languageSizeAppearance => 'Iaith, maint, ymddangosiad';

  @override
  String get qualityStorage => 'Ansawdd, storio';

  @override
  String get serverSyncAndPluginStatus => 'Statws cysoni gweinydd a ategyn';

  @override
  String get mediaRequestIntegration => 'Integreiddio ceisiadau cyfryngau';

  @override
  String get switchServer => 'Newid Gweinydd';

  @override
  String get signOut => 'Arwyddo Allan';

  @override
  String get versionLicenses => 'Fersiwn, trwyddedau';

  @override
  String get account => 'Cyfrif';

  @override
  String get signInAndSecurity => 'Mewngofnodi a diogelwch';

  @override
  String get administration => 'Gweinyddiaeth';

  @override
  String get serverSettingsUsersLibraries =>
      'Gosodiadau gweinydd, defnyddwyr, llyfrgelloedd';

  @override
  String get customization => 'Addasu';

  @override
  String get themeAndLayout => 'Thema a gosodiad';

  @override
  String get videoAndSubtitles => 'Fideo ac isdeitlau';

  @override
  String get integrations => 'Integreiddiadau';

  @override
  String get pluginAndRequests => 'Ategyn a cheisiadau';

  @override
  String get customizeAccountPlaybackInterface =>
      'Addasu cyfrif, chwarae, ac ymddygiad rhyngwyneb';

  @override
  String optionsCount(int count) {
    return 'opsiynau $count';
  }

  @override
  String get themeAndAppearance => 'Thema ac Ymddangosiad';

  @override
  String get focusBorderColor => 'Lliw Ffin Ffocws';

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
  String get watchedIndicators => 'Dangosyddion Gwylio';

  @override
  String get always => 'Bob amser';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Cuddio Heb ei wylio';

  @override
  String get episodesOnly => 'Penodau yn Unig';

  @override
  String get never => 'Byth';

  @override
  String get focusExpansionAnimation => 'Animeiddiad Ehangu Ffocws';

  @override
  String get desktopUiScale => 'Graddfa UI bwrdd gwaith';

  @override
  String get scaleFocusedCards =>
      'Cardiau a theils â ffocws ar raddfa neu hofran';

  @override
  String get backgroundBackdrops => 'Cefndir Cefndir';

  @override
  String get showBackdropImages =>
      'Dangos delweddau cefndir y tu ôl i\'r cynnwys';

  @override
  String get seriesThumbnails => 'Mân-luniau Cyfres';

  @override
  String get seriesThumbnailsDescription =>
      'Penodau yn unig: defnyddiwch waith celf cyfres sy\'n cyfateb i bob math o ddelwedd rhes';

  @override
  String get homeRowInfoOverlay => 'Troshaen Gwybodaeth Rhes Gartref';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Dangos teitl a metadata wrth bori rhesi cartref';

  @override
  String get clockDisplay => 'Arddangosfa Cloc';

  @override
  String get inMenus => 'Mewn Bwydlenni';

  @override
  String get inVideo => 'Mewn Fideo';

  @override
  String get seasonalEffects => 'Effeithiau Tymhorol';

  @override
  String get seasonalEffectsDescription =>
      'Effeithiau gweledol ac addurniadau tymhorol';

  @override
  String get snow => 'Eira';

  @override
  String get fireworks => 'Tân gwyllt';

  @override
  String get confetti => 'Conffeti';

  @override
  String get fallingLeaves => 'Dail yn Cwympo';

  @override
  String get themeMusic => 'Cerddoriaeth Thema';

  @override
  String get playThemeMusicOnDetailPages =>
      'Chwarae cerddoriaeth thema ar dudalennau manylion';

  @override
  String get themeMusicVolume => 'Cyfrol Cerddoriaeth Thema';

  @override
  String get themeMusicSettingsSubtitle =>
      'Tudalennau manylion, rhesi cartref, a lefel sain';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Cerddoriaeth Thema ar Rhesi Cartref';

  @override
  String get playWhenBrowsingHomeScreen => 'Chwarae wrth bori\'r sgrin gartref';

  @override
  String get loopThemeMusic => 'Dolennu\'r Gerddoriaeth Thema';

  @override
  String get loopThemeMusicSubtitle =>
      'Ailadrodd y trac yn hytrach na\'i chwarae unwaith';

  @override
  String get detailsBackgroundBlur => 'Manylion Blur Cefndir';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Blur Cefndir Pori';

  @override
  String get maxStreamingBitrate => 'Bitrate Ffrydio Uchaf';

  @override
  String get maxResolution => 'Cydraniad Uchaf';

  @override
  String get playerZoomMode => 'Modd Chwyddo Chwaraewr';

  @override
  String get settingsScrollWheelAction => 'Olwyn sgrolio\'r llygoden';

  @override
  String get settingsScrollWheelActionDescription =>
      'Dewiswch beth mae sgrolio olwyn y llygoden dros y fideo yn ei wneud wrth chwarae.';

  @override
  String get scrollWheelActionOff => 'I ffwrdd';

  @override
  String get scrollWheelActionSeek => 'Symud (ymlaen / yn ôl)';

  @override
  String get scrollWheelActionVolume => 'Lefel sain';

  @override
  String get playerTooltipVolume => 'Lefel sain';

  @override
  String get fit => 'Ffit';

  @override
  String get autoCrop => 'Cnwd Auto';

  @override
  String get stretch => 'Ymestyn';

  @override
  String get refreshRateSwitching => 'Newid Cyfradd Adnewyddu';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Graddfa ar y teledu';

  @override
  String get scaleOnDevice => 'Graddfa ar Ddychymyg';

  @override
  String get trickPlay => 'Chwarae Trick';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Dangos mân-luniau rhagolwg wrth geisio';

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
  String get showDescriptionOnPause => 'Dangos Disgrifiad ar Saib';

  @override
  String get dimVideoShowOverview =>
      'Pylu\'r fideo a dangos testun trosolwg wrth oedi';

  @override
  String get osdLockButton => 'Botwm Clo OSD';

  @override
  String get osdLockButtonDescription =>
      'Dangoswch fotwm clo sy\'n rhwystro mewnbwn cyffwrdd nes ei fod wedi\'i wasgu\'n hir';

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
  String get audioBehavior => 'Ymddygiad Clywedol';

  @override
  String get directStream => 'Ffrwd Uniongyrchol';

  @override
  String get downmixToStereo => 'Downmix i Stereo';

  @override
  String get defaultAudioLanguage => 'Iaith Sain Ragosodedig';

  @override
  String get fallbackAudioLanguage => 'Iaith Sain Wrth Gefn';

  @override
  String get preferDefaultAudioTrack => 'Ffafrio\'r Trac Sain Rhagosodedig';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Ffafrio\'r trac sain gwreiddiol yn hytrach na throsleisio wedi\'i leoleiddio.';

  @override
  String get preferAudioDescription => 'Ffafrio Traciau Disgrifiad Sain';

  @override
  String get preferAudioDescriptionDescription =>
      'Ffafrio traciau disgrifiad sain yn hytrach na thraciau arferol.';

  @override
  String get transcodingAudio => 'Trawsgodio (Sain)';

  @override
  String get directStreamRemux => 'Ffrwd Uniongyrchol (Remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Trawsgodio (Cyfradd Didau neu Gydraniad)';

  @override
  String get transcodingVideoAndAudio => 'Trawsgodio (Fideo a Sain)';

  @override
  String get transcodingVideo => 'Trawsgodio (Fideo)';

  @override
  String get autoServerDefault => 'Awto (Diofyn Gweinydd)';

  @override
  String get english => 'Saesneg';

  @override
  String get spanish => 'Sbaeneg';

  @override
  String get french => 'Ffrangeg';

  @override
  String get german => 'Almaeneg';

  @override
  String get italian => 'Eidaleg';

  @override
  String get portuguese => 'Portiwgaleg';

  @override
  String get japanese => 'Japaneaidd';

  @override
  String get korean => 'Corëeg';

  @override
  String get chinese => 'Tsieineaidd';

  @override
  String get russian => 'Rwsiaidd';

  @override
  String get arabic => 'Arabeg';

  @override
  String get hindi => 'Hindi';

  @override
  String get dutch => 'Iseldireg';

  @override
  String get swedish => 'Swedeg';

  @override
  String get norwegian => 'Norwyaidd';

  @override
  String get danish => 'Daneg';

  @override
  String get finnish => 'Ffinneg';

  @override
  String get polish => 'Pwyleg';

  @override
  String get ac3Passthrough => 'Llwybr trwodd AC3';

  @override
  String get dtsPassthrough => 'Llwybr DTS';

  @override
  String get trueHdSupport => 'Cefnogaeth TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Sain Bitstream DTS i AVR yn unig; angen cefnogaeth derbynnydd a thrac ffynhonnell DTS';

  @override
  String get settingsAudioFallbackCodec => 'Codec Sain Wrth Gefn';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Dewiswch y fformat targed ar gyfer trawsgodio sain aml-sianel pan na ellir chwarae\'r ffrwd ffynhonnell yn uniongyrchol na\'i throsglwyddo.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Canfod yn Awtomatig\n(Argymhellir)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Rhagosodedig)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Stereo yn Unig)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Effeithlon)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Di-golled)';

  @override
  String get settingsMaxAudioChannels => 'Uchafswm Sianeli Sain';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Ffurfweddwch uchafswm sianeli eich gosodiad sain. Bydd unrhyw beth â mwy o sianeli yn cael ei gymysgu i lawr neu ei drosi i ffitio.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Canfod yn Awtomatig\n(Rhagosodiad Caledwedd)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Amgylchynol';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Cwadroffonig';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Amgylchynol';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Amgylchynol';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Amgylchynol';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Amgylchynol';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (Uwch)';

  @override
  String get settingsAudioCodecPassthrough => 'Trosglwyddo Codec';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Galluogi dim ond fformatau y mae eich sinc AVR neu HDMI yn eu cefnogi.';

  @override
  String get settingsAudioEac3Passthrough => 'Llwybr EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'Llwybr Craidd DTS';

  @override
  String get settingsAudioDtsHdPassthrough => 'Llwybr drwodd MA DTS-HD';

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
  String get settingsAudioTrueHdPassthrough => 'Trosglwyddo TrueHD';

  @override
  String get settingsDetectedAudioCapabilities =>
      'Galluoedd Sain Wedi\'u Canfod';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Dim ciplun gallu runtime ar gael eto.';

  @override
  String get settingsAudioRouteLabel => 'Llwybr';

  @override
  String get settingsAudioDecodeLabel => 'Dadgodio';

  @override
  String get settingsAudioPassthroughLabel => 'Trosglwyddo';

  @override
  String get settingsAudioHdRoute => 'Llwybr sain HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Llefarydd';

  @override
  String get settingsAudioRouteHeadphones => 'Clustffonau';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Diagnosteg';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Lefel Fideo';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Ystod Fideo';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Is-deitl Codec';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Codecs Sain a Ganiateir';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'Codec Sain HLS MPEG-TS';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'Codec Sain HLS fMP4';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'sain-spdif passthrough';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute => 'Llwybr Sain Actif';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Cefnogaeth Sain Llwybr HD';

  @override
  String get nightMode => 'Modd Nos';

  @override
  String get compressDynamicRange => 'Cywasgu ystod ddeinamig';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'mpv uwch';

  @override
  String get enableCustomMpvConf => 'Galluogi Custom mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Defnyddiwch mpv.conf a bennir gan y defnyddiwr cyn dechrau chwarae';

  @override
  String get unsafeAdvancedMpvOptions => 'Opsiynau mpv Uwch Anniogel';

  @override
  String get unsafeMpvOptionsDescription =>
      'Caniatáu set ehangach o opsiynau mpv. Gall dorri ymddygiad chwarae yn ôl.';

  @override
  String get hardwareDecoding => 'Datgodio caledwedd';

  @override
  String get hardwareDecodingSubtitle =>
      'Gall wella perfformiad ond gall achosi problemau chwarae ar rai dyfeisiau.';

  @override
  String get nextUpAndQueuing => 'Nesaf Up & Ciwio';

  @override
  String get nextUpDisplay => 'Arddangosfa Nesaf Up';

  @override
  String get extended => 'Estynedig';

  @override
  String get minimal => 'Lleiaf';

  @override
  String get nextUpTimeout => 'Goramser Nesaf Up';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Ciwio Cyfryngau';

  @override
  String get autoQueueNextEpisodes => 'Awto-ciwio penodau nesaf';

  @override
  String get stillWatchingPrompt => 'Dal i Gwylio\'n Brydlon';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Ar ôl episodau $episodes / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Ail-ddechrau a Sgipio';

  @override
  String get resumeRewind => 'Ail-ddechrau Ailddirwyn';

  @override
  String get unpauseRewind => 'Unpause Ailddirwyn';

  @override
  String get fiveSeconds => '5 eiliad';

  @override
  String get tenSeconds => '10 eiliad';

  @override
  String get fifteenSeconds => '15 eiliad';

  @override
  String get thirtySeconds => '30 eiliad';

  @override
  String get skipBackLength => 'Nôl Hyd';

  @override
  String get skipForwardLength => 'Hepgor Hyd Ymlaen';

  @override
  String get customMpvConfPath => 'Llwybr mpv.conf Custom';

  @override
  String get notSetMpvConf =>
      'Heb ei osod. Bydd Moon TV yn ceisio mpv.conf rhagosodedig mewn ffolderi app/data.';

  @override
  String get selectMpvConf => 'Dewiswch mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Mae gosodiadau arddull (maint, lliw, gwrthbwyso) yn berthnasol i is-deitlau testun (SRT, VTT, TTML). Mae is-deitlau ASS/SSA yn defnyddio eu steilio wedi\'i fewnosod eu hunain oni bai bod \"ASS/SSA Direct Play\" wedi\'i ddiffodd. Ni ellir ail-steilio is-deitlau didfap (PGS, DVB, VobSub).';

  @override
  String get defaultSubtitleLanguage => 'Iaith Isdeitl Diofyn';

  @override
  String get defaultToNoSubtitles => 'Rhagosodedig i Dim Is-deitlau';

  @override
  String get turnOffSubtitlesByDefault => 'Diffoddwch isdeitlau yn ddiofyn';

  @override
  String get subtitleSize => 'Maint Isdeitl';

  @override
  String get textFillColor => 'Lliw Llenwch Testun';

  @override
  String get backgroundColor => 'Lliw Cefndir';

  @override
  String get textStrokeColor => 'Lliw Strôc Testun';

  @override
  String get subtitleCustomization => 'Addasu Is-deitl';

  @override
  String get subtitleCustomizationDescription => 'Addasu ymddangosiad is-deitl';

  @override
  String get subtitleMode => 'Modd Isdeitlau';

  @override
  String get subtitleModeFlagged => 'Wedi\'u Fflagio';

  @override
  String get subtitleModeAlways => 'Bob amser';

  @override
  String get subtitleModeForeign => 'Tramor';

  @override
  String get subtitleModeForced => 'Gorfodol';

  @override
  String get subtitleModeFlaggedDescription =>
      'Yn chwarae traciau sydd wedi\'u fflagio\'n fewnol ym metadata\'r ffeil gyfrwng fel \"default\" neu \"forced\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Yn llwytho ac yn dangos isdeitlau\'n awtomatig bob tro y bydd fideo\'n dechrau.';

  @override
  String get subtitleModeForeignDescription =>
      'Yn troi isdeitlau ymlaen yn awtomatig os yw\'r trac sain rhagosodedig mewn iaith dramor.';

  @override
  String get subtitleModeForcedDescription =>
      'Yn llwytho isdeitlau sydd wedi\'u tagio\'n benodol â\'r fflag metadata \"forced\" yn unig.';

  @override
  String get subtitleModeNoneDescription =>
      'Yn analluogi llwytho isdeitlau\'n awtomatig yn llwyr.';

  @override
  String get fallbackSubtitleLanguage => 'Iaith Isdeitlau Wrth Gefn';

  @override
  String get subtitleStream => 'Ffrwd Isdeitlau';

  @override
  String get subtitlePreviewText =>
      'Mae\'r llwynog brown cyflym yn neidio dros y ci diog';

  @override
  String get verticalOffset => 'Gwrthbwyso Fertigol';

  @override
  String get pgsDirectPlay => 'Chwarae Uniongyrchol PGS';

  @override
  String get directPlayPgsSubtitles => 'Isdeitlau PGS chwarae uniongyrchol';

  @override
  String get assSsaDirectPlay => 'Chwarae Uniongyrchol ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Chwarae uniongyrchol Isdeitlau ASS/SSA';

  @override
  String get white => 'Gwyn';

  @override
  String get black => 'Du';

  @override
  String get yellow => 'Melyn';

  @override
  String get green => 'Gwyrdd';

  @override
  String get cyan => 'Gwyrddlas';

  @override
  String get red => 'Coch';

  @override
  String get transparent => 'Tryloyw';

  @override
  String get semiTransparentBlack => 'Du lled-dryloyw';

  @override
  String get global => 'Byd-eang';

  @override
  String get desktop => 'Penbwrdd';

  @override
  String get mobile => 'Symudol';

  @override
  String get tv => 'teledu';

  @override
  String loadedProfileSettings(String profile) {
    return 'Wedi llwytho gosodiadau proffil $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Wedi methu llwytho gosodiadau proffil $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Wedi cysoni gosodiadau lleol i broffil $profile.';
  }

  @override
  String get customizationProfile => 'Proffil Addasu';

  @override
  String get customizationProfileDescription =>
      'Dewiswch y proffil i\'w lwytho, ei olygu a\'i gysoni. Mae Global yn berthnasol ym mhobman oni bai bod proffil dyfais yn ei ddiystyru. Mae\'r dot gwyrdd yn nodi proffil eich dyfais cyfredol.';

  @override
  String get loadProfile => 'Proffil Llwyth';

  @override
  String get syncing => 'Wrthi\'n cysoni…';

  @override
  String get syncToProfile => 'Cysoni i Broffil';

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
  String get profileSyncHidden => 'Proffil Cysoni Cudd';

  @override
  String get enablePluginSyncDescription =>
      'Galluogi Cysoni Ategion Gweinydd mewn gosodiadau Ategyn i ddangos rheolyddion proffil yma.';

  @override
  String get quality => 'Ansawdd';

  @override
  String get defaultDownloadQuality => 'Ansawdd Llwytho i Lawr Rhagosodedig';

  @override
  String get network => 'Rhwydwaith';

  @override
  String get wifiOnlyDownloads => 'Dadlwythiadau WiFi yn Unig';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Dangos lawrlwythiadau ar y gweinydd';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Gadael i weinyddwr y gweinydd weld eich lawrlwythiadau wedi\'u trawsgodio yn y dangosfwrdd';

  @override
  String get onlyDownloadOnWifi =>
      'Dim ond pan fyddwch wedi cysylltu â WiFi y gallwch chi lawrlwytho';

  @override
  String get storage => 'Storio';

  @override
  String get storageUsed => 'Storio a Ddefnyddir';

  @override
  String get manage => 'Rheoli';

  @override
  String get calculating => 'Wrthi\'n cyfrifo…';

  @override
  String get downloadLocation => 'Lleoliad Lawrlwytho';

  @override
  String get defaultLabel => 'Diofyn';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Cadw i ffolder Lawrlwythiadau';

  @override
  String get downloadsVisibleToOtherApps =>
      'Lawrlwythiadau / Moon TV - yn weladwy i apiau eraill';

  @override
  String get dangerZone => 'Parth Perygl';

  @override
  String get clearAllDownloads => 'Clirio Pob Lawrlwythiad';

  @override
  String get original => 'Gwreiddiol';

  @override
  String get changeDownloadLocation => 'Newid Lleoliad Lawrlwytho';

  @override
  String get changeDownloadLocationDescription =>
      'Bydd lawrlwythiadau newydd yn cael eu cadw i\'r ffolder a ddewiswyd. Bydd lawrlwythiadau presennol yn aros yn eu lleoliad presennol a gellir eu rheoli o osodiadau Storio.';

  @override
  String get confirm => 'Cadarnhau';

  @override
  String get cannotWriteToFolder =>
      'Methu ysgrifennu i\'r ffolder a ddewiswyd. Dewiswch leoliad gwahanol neu rhowch ganiatâd storio.';

  @override
  String get saveToDownloadsFolderQuestion => 'Cadw i ffolder Lawrlwythiadau?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Bydd cyfryngau wedi\'u lawrlwytho yn cael eu cadw i Lawrlwythiadau / Moon TV ar eich dyfais. Bydd y ffeiliau hyn yn weladwy i apiau eraill fel eich oriel neu chwaraewr cerddoriaeth.\n\nBydd lawrlwythiadau presennol yn aros yn eu lleoliad presennol.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Galluogi';

  @override
  String get clearAllDownloadsWarning =>
      'Bydd hyn yn dileu\'r holl gyfryngau sydd wedi\'u llwytho i lawr ac ni ellir eu dadwneud.';

  @override
  String get clearAll => 'Clirio Pawb';

  @override
  String get navigationStyle => 'Arddull Llywio';

  @override
  String get topBar => 'Bar Uchaf';

  @override
  String get leftSidebar => 'Bar Ochr Chwith';

  @override
  String get showShuffleButton => 'Dangos y Botwm Shuffle';

  @override
  String get showGenresButton => 'Botwm Dangos Genres';

  @override
  String get showFavoritesButton => 'Dangos y Botwm Ffefrynnau';

  @override
  String get showLibrariesInToolbar => 'Dangos Llyfrgelloedd yn y Bar Offer';

  @override
  String get navbarAlwaysExpanded => 'Dangos Labeli\'r Bar Llywio Bob Amser';

  @override
  String get showSeerrButton => 'Dangos Botwm Darganfod';

  @override
  String get navbarOpacity => 'Anhryloywder Navbar';

  @override
  String get navbarColor => 'Lliw Navbar';

  @override
  String get gray => 'Llwyd';

  @override
  String get darkBlue => 'Glas Tywyll';

  @override
  String get purple => 'Porffor';

  @override
  String get teal => 'Corhwyaid';

  @override
  String get navy => 'Llynges';

  @override
  String get charcoal => 'Golosg';

  @override
  String get brown => 'Brown';

  @override
  String get darkRed => 'Coch Tywyll';

  @override
  String get darkGreen => 'Gwyrdd Tywyll';

  @override
  String get slate => 'Llechen';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Arddangosfa Llyfrgell';

  @override
  String get posterSize => 'Maint Poster';

  @override
  String get extraLarge => 'Mawr Ychwanegol';

  @override
  String get imageType => 'Math o Ddelwedd';

  @override
  String get posterLabel => 'Poster';

  @override
  String get thumbnailLabel => 'Mân-lun';

  @override
  String get bannerLabel => 'Baner';

  @override
  String get overridePerLibrarySettings =>
      'Diystyru Gosodiadau Fesul Llyfrgell';

  @override
  String get applyImageTypeToAllLibraries =>
      'Cymhwyso math o ddelwedd i bob llyfrgell';

  @override
  String get multiServerLibraries => 'Llyfrgelloedd Aml-Gweinydd';

  @override
  String get showLibrariesFromAllServers =>
      'Dangos llyfrgelloedd o bob gweinydd cysylltiedig';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Galluogi Gweld Ffolder';

  @override
  String get showFolderBrowsingOption => 'Dangos opsiwn pori ffolder';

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
  String get groupItemsIntoCollections => 'Grwpio Eitemau\'n Gasgliadau';

  @override
  String get hideCollectionAssociatedItems =>
      'Cuddio eitemau llyfrgell sy\'n perthyn i gasgliad wrth bori drwy lyfrgelloedd';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Hysbysiad Grwpio Llyfrgell';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'I ddefnyddio\'r gosodiad hwn, gwnewch yn siŵr bod gosodiadau Llyfrgell \"Grwpio ffilmiau\'n gasgliadau\" a/neu \"Grwpio sioeau\'n gasgliadau\" wedi\'u galluogi o dan osodiadau Dangos eich llyfrgell ar y gweinydd.';

  @override
  String get libraryVisibility => 'Gwelededd Llyfrgell';

  @override
  String get libraryVisibilityDescription =>
      'Toglo gwelededd tudalen gartref fesul llyfrgell. Ailgychwyn Moon TV i newidiadau ddod i rym.';

  @override
  String get showInNavigation => 'Dangos yn llywio';

  @override
  String get showInLatestMedia => 'Dangoswch yn y cyfryngau diweddaraf';

  @override
  String get sourceLibraries => 'Llyfrgelloedd Ffynhonnell';

  @override
  String get unknown => 'Anhysbys';

  @override
  String get sourceCollections => 'Casgliadau Ffynonellau';

  @override
  String get excludedGenres => 'Genres Eithriedig';

  @override
  String get selectAll => 'Dewiswch Pawb';

  @override
  String itemsSelected(int count) {
    return '$count wedi\'i ddewis';
  }

  @override
  String get mediaBar => 'Bar Cyfryngau';

  @override
  String get mediaSources => 'Ffynonellau Cyfryngau';

  @override
  String get behavior => 'Ymddygiad';

  @override
  String get seconds => 'eiliadau';

  @override
  String get localPreviews => 'Rhagolygon Lleol';

  @override
  String get localPreviewsDescription =>
      'Ffurfweddu rhagolygiadau rhaghysbysebion trelar, cyfryngau a sain.';

  @override
  String get mediaBarMode => 'Arddull Bar Cyfryngau';

  @override
  String get mediaBarModeDescription =>
      'Dewiswch rhwng gwahanol arddulliau bar cyfryngau, neu diffoddwch y bar cyfryngau';

  @override
  String get mediaBarModeMoonfin => 'Clasurol';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'I ffwrdd';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Galluogi Media Bar';

  @override
  String get showFeaturedContentSlideshow =>
      'Dangos sioe sleidiau cynnwys dan sylw ar y cartref';

  @override
  String get contentType => 'Math o Gynnwys';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Ffilmiau a Sioeau Teledu';

  @override
  String get moviesOnly => 'Ffilmiau yn Unig';

  @override
  String get tvShowsOnly => 'Sioeau Teledu yn Unig';

  @override
  String get itemCount => 'Cyfrif Eitem';

  @override
  String get noneSelected => 'Dim wedi\'i ddewis';

  @override
  String get noneExcluded => 'Dim wedi\'u heithrio';

  @override
  String get autoAdvance => 'Auto Ymlaen';

  @override
  String get autoAdvanceSlides => 'Symud ymlaen yn awtomatig i\'r sleid nesaf';

  @override
  String get autoAdvanceInterval => 'Cyfwng Ymlaen Llaw';

  @override
  String get trailerPreview => 'Rhagolwg Trelar';

  @override
  String get autoPlayTrailers =>
      'Trelars chwarae\'n awtomatig yn y bar cyfryngau ar ôl 3 eiliad';

  @override
  String get trailerAudio => 'Sain Rhaghysbysebion';

  @override
  String get enableTrailerAudio =>
      'Galluogi sain ar gyfer rhaghysbysebion yn y bar cyfryngau';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'Rhagolwg o Bennod';

  @override
  String get mediaPreview => 'Rhagolwg Cyfryngau';

  @override
  String get episodePreviewDescription =>
      'Chwaraewch ragolwg mewn-lein 30 eiliad ar gardiau â ffocws, hofran neu bwysau hir';

  @override
  String get mediaPreviewDescription =>
      'Chwaraewch ragolwg mewn-lein 30 eiliad ar gardiau â ffocws, hofran neu bwysau hir';

  @override
  String get previewAudio => 'Rhagolwg Sain';

  @override
  String get enablePreviewAudio =>
      'Galluogi sain ar gyfer rhagolygiadau rhaghysbysebion a rhaghysbysebion';

  @override
  String get latestMedia => 'Cyfryngau Diweddaraf';

  @override
  String get recentlyReleased => 'Rhyddhawyd yn Ddiweddar';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Fy Cyfryngau';

  @override
  String get myMediaSmall => 'Fy Nghyfryngau (Bach)';

  @override
  String get continueWatching => 'Parhewch i Wylio';

  @override
  String get resumeAudio => 'Ail-ddechrau Sain';

  @override
  String get resumeBooks => 'Ail-ddechrau Llyfrau';

  @override
  String get activeRecordings => 'Recordiadau Gweithredol';

  @override
  String get nextUp => 'Nesaf Up';

  @override
  String get playlists => 'Rhestrau chwarae';

  @override
  String get liveTV => 'Teledu byw';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Adrannau Cartref';

  @override
  String get resetToDefaults => 'Ailosod i ragosodiadau';

  @override
  String get homeRowPosterSize => 'Maint Poster Rhes Gartref';

  @override
  String get perRowImageTypeSelection => 'Dewis Math Delwedd Fesul Rhes';

  @override
  String get configureImageTypeForEachRow =>
      'Ffurfweddu math o ddelwedd ar gyfer pob rhes gartref sydd wedi\'i galluogi';

  @override
  String get mergeContinueWatchingAndNextUp => 'Uno Parhau i Gwylio a Nesaf Up';

  @override
  String get combineBothRows => 'Cyfunwch y ddwy res yn un adran gartref';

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
  String get fullScreenRows => 'Rhesi Cartref Estynedig';

  @override
  String get fullScreenRowsDescription =>
      'Cyfyngu rhesi cartref i 1 rhes fesul sgrin';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Math Delwedd Fesul Rhes';

  @override
  String get perRowSettings => 'Gosodiadau Fesul Rhes';

  @override
  String get autoLogin => 'Mewngofnodi Awtomatig';

  @override
  String get lastUser => 'Defnyddiwr Diwethaf';

  @override
  String get currentUser => 'Defnyddiwr Cyfredol';

  @override
  String get alwaysAuthenticate => 'Dilysu bob amser';

  @override
  String get requirePasswordWithToken =>
      'Angen cyfrinair hyd yn oed gyda tocyn storio';

  @override
  String get confirmExit => 'Cadarnhau Ymadael';

  @override
  String get showConfirmationBeforeExiting => 'Dangos cadarnhad cyn gadael';

  @override
  String get blockContentWithRatings =>
      'Rhwystro cynnwys gyda\'r graddfeydd canlynol:';

  @override
  String get noContentRatingsFound =>
      'Ni chanfuwyd graddfeydd cynnwys ar y gweinydd hwn eto.';

  @override
  String get couldNotLoadServerRatings =>
      'Methu llwytho graddfeydd gweinydd. Yn dangos graddfeydd sydd wedi\'u cadw yn unig.';

  @override
  String get couldNotRefreshRatings =>
      'Methu ag adnewyddu graddfeydd o\'r gweinydd. Yn dangos graddfeydd sydd wedi\'u cadw.';

  @override
  String get enablePinCode => 'Galluogi Cod PIN';

  @override
  String get requirePinToAccess => 'Mae angen PIN i gael mynediad i\'ch cyfrif';

  @override
  String get changePin => 'Newid PIN';

  @override
  String get setNewPinCode => 'Gosod cod PIN newydd';

  @override
  String get removePin => 'Dileu PIN';

  @override
  String get removePinProtection => 'Dileu amddiffyniad cod PIN';

  @override
  String get screensaver => 'Arbedwr sgrin';

  @override
  String get inAppScreensaver => 'Arbedwr Sgrin Mewn-App';

  @override
  String get enableBuiltInScreensaver => 'Galluogi\'r arbedwr sgrin adeiledig';

  @override
  String get mode => 'Modd';

  @override
  String get libraryArt => 'Celf Llyfrgell';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Cloc';

  @override
  String get timeout => 'Goramser';

  @override
  String minutesShort(int minutes) {
    return '$minutes mun';
  }

  @override
  String get dimmingLevel => 'Lefel pylu';

  @override
  String get maxAgeRating => 'Sgôr Oed Uchaf';

  @override
  String get any => 'Unrhyw';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Angen Sgôr Oedran';

  @override
  String get onlyShowRatedContent => 'Dangos cynnwys sydd â sgôr yn unig';

  @override
  String get showClock => 'Dangos Cloc';

  @override
  String get displayClockDuringScreensaver =>
      'Arddangos cloc yn ystod arbedwr sgrin';

  @override
  String get clockModeStatic => 'Statig';

  @override
  String get clockModeBouncing => 'Yn bownsio';

  @override
  String get rottenTomatoesCritics => 'Tomatos pwdr (beirniaid)';

  @override
  String get rottenTomatoesAudience => 'Tomatos pwdr (Cynulleidfa)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritig';

  @override
  String get metacriticUser => 'Metacritig (Defnyddiwr)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Blwch llythyrau';

  @override
  String get myAnimeList => 'FyRhestr Anime';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Ardrethu Cymunedol';

  @override
  String get ratings => 'Graddfeydd';

  @override
  String get additionalRatings => 'Graddfeydd Ychwanegol';

  @override
  String get showMdbListAndTmdbRatings => 'Dangos graddfeydd MDBList a TMDB';

  @override
  String get ratingLabels => 'Labeli Graddio';

  @override
  String get showLabelsNextToIcons => 'Dangos labeli wrth ymyl eiconau graddio';

  @override
  String get ratingBadges => 'Bathodynnau Graddio';

  @override
  String get showDecorativeBadges =>
      'Dangos bathodynnau addurniadol y tu ôl i\'r sgôr';

  @override
  String get episodeRatings => 'Graddau Pennod';

  @override
  String get showRatingsOnEpisodes => 'Dangos graddfeydd ar benodau unigol';

  @override
  String get ratingSources => 'Ffynonellau Graddio';

  @override
  String get ratingSourcesDescription =>
      'Galluogi ac aildrefnu\'r ffynonellau graddio a ddangosir trwy\'r ap';

  @override
  String get pluginLabel => 'Ategyn Moonbase';

  @override
  String get pluginDetected => 'Ategyn Wedi\'i Ganfod';

  @override
  String get pluginNotDetected => 'Ategyn Heb ei Ganfod';

  @override
  String get pluginDetectedDescription =>
      'Wedi canfod ategyn gweinydd. Mae cysoni wedi\'i alluogi\'n awtomatig y tro cyntaf y darganfyddir yr ategyn.';

  @override
  String get pluginNotDetectedDescription =>
      'Nid yw ategyn gweinydd wedi\'i ganfod ar hyn o bryd. Mae gosodiadau lleol yn dal i ddefnyddio eu gwerthoedd sydd wedi\'u cadw neu eu rhagosodiadau adeiledig.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nFersiwn: $version';
  }

  @override
  String get availableServices => 'Gwasanaethau Sydd ar Gael';

  @override
  String get serverPluginSync => 'Cysoni Ategyn Gweinydd';

  @override
  String get syncSettingsWithPlugin =>
      'Cysoni gosodiadau gyda\'r ategyn gweinydd';

  @override
  String get whatSyncControls => 'Yr hyn sy\'n rheoli cysoni';

  @override
  String get syncControlsDescription =>
      'Mae Sync ond yn rheoli a yw gosodiadau gyda chefnogaeth ategyn yn cael eu gwthio i\'r gweinydd a\'u tynnu ohono. Mae dewis proffil a chamau cysoni proffil mewn gosodiadau Addasu pan fydd cysoni ategyn wedi\'i alluogi.';

  @override
  String get recentRequests => 'Ceisiadau Diweddar';

  @override
  String get recentlyAdded => 'Ychwanegwyd yn Ddiweddar';

  @override
  String get trending => 'Tueddu';

  @override
  String get popularMovies => 'Ffilmiau Poblogaidd';

  @override
  String get movieGenres => 'Genres Ffilm';

  @override
  String get upcomingMovies => 'Ffilmiau i ddod';

  @override
  String get studios => 'Stiwdios';

  @override
  String get popularSeries => 'Cyfres Boblogaidd';

  @override
  String get seriesGenres => 'Genres Cyfres';

  @override
  String get upcomingSeries => 'Cyfres i ddod';

  @override
  String get networks => 'Rhwydweithiau';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Darganfod';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Ailosod rhesi i ragosodiadau';

  @override
  String get enableSeerr => 'Galluogi Darganfod';

  @override
  String get showSeerrInNavigation =>
      'Dangos Darganfod wrth lywio (mae angen ei osod ar y gweinydd)';

  @override
  String get seerrUnavailable =>
      'Ddim ar gael oherwydd bod Darganfod wedi\'i ddiffodd ar y gweinydd.';

  @override
  String get nsfwFilter => 'Hidlydd NSFW';

  @override
  String get hideAdultContent => 'Cuddio cynnwys oedolion yn y canlyniadau';

  @override
  String get seerrNotificationsSection => 'Hysbysiadau';

  @override
  String get seerrNotifyNewRequestsTitle => 'Hysbysiadau cais newydd';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Rhoi gwybod i mi pan fydd rhywun yn cyflwyno cais';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Diweddariadau ceisiadau';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Wedi\'i gymeradwyo, ei wrthod, a\'i ychwanegu at eich llyfrgell';

  @override
  String get seerrNotifyIssuesTitle => 'Diweddariadau materion';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Materion newydd, atebion a datrysiadau';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'Wedi mewngofnodi fel: $username';
  }

  @override
  String get discoverRows => 'Tudalen Darganfod';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Dewiswch y rhesi i\'w dangos ar y dudalen Darganfod. Llusgwch i aildrefnu. Mae eich trefn yn eich dilyn i\'ch dyfeisiau eraill.';

  @override
  String get discoverRowsDescription =>
      'Dewiswch y rhesi i\'w dangos ar y dudalen Darganfod. Llusgwch i aildrefnu.';

  @override
  String get enabled => 'Wedi\'i alluogi';

  @override
  String get hidden => 'Cudd';

  @override
  String get aboutTitle => 'Ynghylch';

  @override
  String versionValue(String version) {
    return 'Fersiwn $version';
  }

  @override
  String get openSourceLicenses => 'Trwyddedau Ffynhonnell Agored';

  @override
  String get sourceCode => 'Cod Ffynhonnell';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Gwiriwch am Ddiweddariadau Nawr';

  @override
  String get checksLatestDesktopRelease =>
      'Yn gwirio\'r datganiad bwrdd gwaith diweddaraf ar gyfer y platfform hwn';

  @override
  String get youAreUpToDate => 'Rydych chi\'n gyfoes.';

  @override
  String get couldNotCheckForUpdates =>
      'Methu gwirio am ddiweddariadau ar hyn o bryd.';

  @override
  String get noCompatibleUpdate =>
      'Ni chanfuwyd pecyn diweddaru cydnaws ar gyfer y platfform hwn.';

  @override
  String get updateChecksNotSupported =>
      'Ni chefnogir gwiriadau diweddaru ar y platfform hwn.';

  @override
  String get updateNotificationsDisabled =>
      'Mae hysbysiadau diweddaru wedi\'u hanalluogi.';

  @override
  String get pleaseWaitBeforeChecking => 'Arhoswch cyn gwirio eto.';

  @override
  String get latestUpdateAlreadyShown =>
      'Mae\'r diweddariad diweddaraf eisoes wedi\'i ddangos.';

  @override
  String get updateAvailable => 'Diweddariad ar gael.';

  @override
  String updateAvailableVersion(String version) {
    return 'Diweddariad ar gael: v$version';
  }

  @override
  String get updateNotifications => 'Diweddaru Hysbysiadau';

  @override
  String get showWhenUpdatesAvailable =>
      'Dangos pryd mae diweddariadau ar gael';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Ar gael';
  }

  @override
  String get readReleaseNotes => 'Darllenwch Nodiadau Rhyddhau';

  @override
  String get downloadingUpdate => 'Wrthi\'n lawrlwytho diweddariad…';

  @override
  String get updateDownloadFailed =>
      'Wedi methu lawrlwytho\'r diweddariad. Ceisiwch eto.';

  @override
  String get openReleasesPage => 'Tudalen Rhyddhau Agored';

  @override
  String get navigation => 'Mordwyo';

  @override
  String get watchedIndicatorsBackdrops => 'Dangosyddion gwylio, cefndiroedd';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Lliw ffocws, dangosyddion gwylio, cefndiroedd';

  @override
  String get navbarStyleToolbarAppearance =>
      'Arddull bar llywio, botymau bar offer, ymddangosiad';

  @override
  String get reorderToggleHomeRows => 'Ail-archebu a toglo rhesi cartref';

  @override
  String get featuredContentAppearance => 'Cynnwys dan sylw, ymddangosiad';

  @override
  String get posterSizeImageTypeFolderView =>
      'Maint poster, math o ddelwedd, golwg ffolder';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB, a ffynonellau graddio';

  @override
  String get storageLimit => 'Terfyn Storio';

  @override
  String get noLimit => 'Dim terfyn';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Terfyn storfa ddelweddau';

  @override
  String get clearImageCache => 'Clirio\'r storfa ddelweddau';

  @override
  String get imageCacheCleared => 'Storfa ddelweddau wedi\'i chlirio';

  @override
  String get clear => 'Clirio';

  @override
  String get browse => 'Pori';

  @override
  String get seerr => 'Darganfod';

  @override
  String get noResults => 'Dim canlyniadau';

  @override
  String get seerrAvailableStatus => 'Ar gael';

  @override
  String get seerrRequestedStatus => 'Gofynwyd';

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
    return 'Wrthi\'n lawrlwytho · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Wrthi\'n mewnforio';

  @override
  String itemsCount(int count) {
    return '$count Eitemau';
  }

  @override
  String get seerrSettings => 'Gosodiadau Darganfod';

  @override
  String get requestMore => 'Cais Mwy';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Cais';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Canslo Cais';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Chwarae yn Moon TV';

  @override
  String requestedByName(String name) {
    return 'Cais gan $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Cymeradwyo';

  @override
  String get declineAction => 'Dirywiad';

  @override
  String get similar => 'Tebyg';

  @override
  String get recommendations => 'Argymhellion';

  @override
  String cancelRequestForTitle(String title) {
    return 'Canslo cais am \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Canslo ceisiadau $count am \"$title\"?';
  }

  @override
  String get keep => 'Cadw';

  @override
  String get itemNotFoundInLibrary =>
      'Ni chanfuwyd yr eitem yn eich llyfrgell Moon TV';

  @override
  String get errorSearchingLibrary => 'Gwall wrth chwilio\'r llyfrgell';

  @override
  String budgetAmount(String amount) {
    return 'Cyllideb: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Refeniw: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Cais $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Cyflwyno Cais';

  @override
  String get allSeasons => 'Pob Tymhorau';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Dewisiadau Uwch';

  @override
  String get noServiceServersConfigured =>
      'Dim gweinyddion gwasanaeth wedi\'u ffurfweddu';

  @override
  String get server => 'Gweinydd';

  @override
  String get qualityProfile => 'Proffil Ansawdd';

  @override
  String get rootFolder => 'Ffolder Gwraidd';

  @override
  String get showMore => 'Dangos Mwy';

  @override
  String get appearances => 'Ymddangosiadau';

  @override
  String get crewSection => 'Criw';

  @override
  String ageValue(int age) {
    return 'oed $age';
  }

  @override
  String get noRequests => 'Dim ceisiadau';

  @override
  String get pendingStatus => 'Arfaeth';

  @override
  String get declinedStatus => 'Gwrthod';

  @override
  String get partiallyAvailable => 'Ar Gael yn Rhannol';

  @override
  String get downloadingStatus => 'Wrthi\'n llwytho i lawr';

  @override
  String get approvedStatus => 'Cymeradwy';

  @override
  String get notRequestedStatus => 'Heb ei Ofyn';

  @override
  String get blocklistedStatus => 'Wedi\'i rwystro';

  @override
  String get deletedStatus => 'Wedi\'i ddileu';

  @override
  String get failedStatus => 'Wedi methu';

  @override
  String get processingStatus => 'Wrthi\'n prosesu';

  @override
  String modifiedByName(String name) {
    return 'Wedi\'i addasu gan $name';
  }

  @override
  String get completedStatus => 'Wedi\'i gwblhau';

  @override
  String get requestErrorDuplicate => 'Gwnaethpwyd cais am y teitl hwn eisoes';

  @override
  String get requestErrorQuota => 'Wedi cyrraedd y terfyn ceisiadau';

  @override
  String get requestErrorBlocklisted => 'Mae\'r teitl hwn ar y rhestr rwystro';

  @override
  String get requestErrorNoSeasons =>
      'Does dim tymhorau ar ôl i wneud cais amdanynt';

  @override
  String get requestErrorPermission =>
      'Does gennych chi ddim caniatâd i wneud y cais hwn';

  @override
  String get seerrRequestsTitle => 'Ceisiadau';

  @override
  String get seerrIssuesTitle => 'Materion';

  @override
  String get sortNewest => 'Diweddaraf';

  @override
  String get sortLastModified => 'Wedi\'i Addasu Ddiwethaf';

  @override
  String get noIssues => 'Dim materion';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining o $limit cais am ffilm ar ôl';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining o $limit cais am dymor ar ôl';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Rhan o $name';
  }

  @override
  String get viewCollection => 'Gweld y Casgliad';

  @override
  String get requestCollection => 'Gwneud Cais am y Casgliad';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total ffilm · $available ar gael';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Gwneud cais am $count ffilm';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Wrthi\'n gwneud cais am $current o $total…';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Wedi gwneud cais am $count ffilm';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Wedi gwneud cais am $ok o $total ffilm';
  }

  @override
  String get collectionAllRequested =>
      'Mae pob ffilm ar gael neu wedi\'i cheisio eisoes';

  @override
  String get reportIssue => 'Adrodd Mater';

  @override
  String get issueTypeVideo => 'Fideo';

  @override
  String get issueTypeAudio => 'Sain';

  @override
  String get whatsWrong => 'Beth sy\'n bod?';

  @override
  String get allEpisodes => 'Pob Pennod';

  @override
  String get episode => 'Pennod';

  @override
  String get openStatus => 'Ar agor';

  @override
  String get resolvedStatus => 'Wedi\'i ddatrys';

  @override
  String get resolveAction => 'Datrys';

  @override
  String get reopenAction => 'Ailagor';

  @override
  String reportedByName(String name) {
    return 'Wedi\'i adrodd gan $name';
  }

  @override
  String commentsCount(int count) {
    return '$count sylw';
  }

  @override
  String get addComment => 'Ychwanegu sylw';

  @override
  String get deleteIssueConfirm => 'Dileu\'r mater hwn?';

  @override
  String get submitReport => 'Cyflwyno\'r Adroddiad';

  @override
  String get tmdbScore => 'Sgôr TMDB';

  @override
  String get releaseDateLabel => 'Dyddiad Rhyddhau';

  @override
  String get firstAirDateLabel => 'Dyddiad Awyr Cyntaf';

  @override
  String get revenueLabel => 'Refeniw';

  @override
  String get runtimeLabel => 'Amser rhedeg';

  @override
  String get budgetLabel => 'Cyllideb';

  @override
  String get originalLanguageLabel => 'Iaith Wreiddiol';

  @override
  String get seasonsLabel => 'Tymhorau';

  @override
  String get episodesLabel => 'Penodau';

  @override
  String get access => 'Mynediad';

  @override
  String get add => 'Ychwanegu';

  @override
  String get address => 'Cyfeiriad';

  @override
  String get analytics => 'Dadansoddeg';

  @override
  String get catalog => 'Catalog';

  @override
  String get content => 'Cynnwys';

  @override
  String get copy => 'Copi';

  @override
  String get create => 'Creu';

  @override
  String get disable => 'Analluogi';

  @override
  String get done => 'Gorffen';

  @override
  String get edit => 'Golygu';

  @override
  String get encoding => 'Amgodio';

  @override
  String get error => 'Gwall';

  @override
  String get forward => 'Ymlaen';

  @override
  String get general => 'Cyffredinol';

  @override
  String get go => 'Ewch';

  @override
  String get install => 'Gosod';

  @override
  String get installed => 'Wedi\'i osod';

  @override
  String get interval => 'Cyfwng';

  @override
  String get name => 'Enw';

  @override
  String get networking => 'Rhwydweithio';

  @override
  String get next => 'Nesaf';

  @override
  String get path => 'Llwybr';

  @override
  String get paused => 'Wedi seibio';

  @override
  String get permissions => 'Caniatadau';

  @override
  String get play => 'Chwarae';

  @override
  String get pause => 'Oedi';

  @override
  String get processing => 'Prosesu';

  @override
  String get profile => 'Proffil';

  @override
  String get provider => 'Darparwr';

  @override
  String get refresh => 'Adnewyddu';

  @override
  String get remote => 'Rheolydd pell';

  @override
  String get rename => 'Ailenwi';

  @override
  String get revoke => 'Dirymu';

  @override
  String get role => 'Rôl';

  @override
  String get root => 'Gwraidd';

  @override
  String get run => 'Rhedeg';

  @override
  String get search => 'Chwilio';

  @override
  String get select => 'Dewiswch';

  @override
  String get send => 'Anfon';

  @override
  String get sessions => 'Sesiynau';

  @override
  String get set => 'Gosod';

  @override
  String get status => 'Statws';

  @override
  String get stop => 'Stopio';

  @override
  String get streaming => 'Ffrydio';

  @override
  String get time => 'Amser';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Dadosod';

  @override
  String get up => 'I fyny';

  @override
  String get update => 'Diweddariad';

  @override
  String get upload => 'Llwytho i fyny';

  @override
  String get unmute => 'Dad-dewi';

  @override
  String get mute => 'Distewi';

  @override
  String get branding => 'Brandio';

  @override
  String get adminDrawerDashboard => 'Dangosfwrdd';

  @override
  String get adminDrawerAnalytics => 'Dadansoddeg';

  @override
  String get adminDrawerSettings => 'Gosodiadau';

  @override
  String get adminDrawerBranding => 'Brandio';

  @override
  String get adminDrawerUsers => 'Defnyddwyr';

  @override
  String get adminDrawerLibraries => 'Llyfrgelloedd';

  @override
  String get adminDrawerDisplay => 'Dangos';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'Gosodiadau NFO';

  @override
  String get adminDrawerTranscoding => 'Trawsgodio';

  @override
  String get adminDrawerResume => 'Parhau';

  @override
  String get adminDrawerStreaming => 'Ffrydio';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Dyfeisiau';

  @override
  String get adminDrawerActivity => 'Gweithgaredd';

  @override
  String get adminDrawerNetworking => 'Rhwydweithio';

  @override
  String get adminDrawerApiKeys => 'Allweddi API';

  @override
  String get adminDrawerBackups => 'Copïau wrth gefn';

  @override
  String get adminDrawerLogs => 'Logiau';

  @override
  String get adminDrawerScheduledTasks => 'Tasgau wedi\'u Trefnu';

  @override
  String get adminDrawerPlugins => 'Ategion';

  @override
  String get adminDrawerRepositories => 'Storfeydd';

  @override
  String get adminDrawerLiveTv => 'Teledu byw';

  @override
  String get adminExitTooltip => 'Gadael Gweinyddol';

  @override
  String get adminDashboardLoadFailed => 'Wedi methu llwytho dangosfwrdd';

  @override
  String get adminMediaOverview => 'Trosolwg o\'r Cyfryngau';

  @override
  String get adminMediaTotalsError =>
      'Methu llwytho cyfansymiau cyfryngau gweinydd.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Darlleniad cyflym ar faint o gynnwys sydd ar y gweinydd hwn.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Diweddariadau ategyn ar gael: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Ategion sydd angen ailgychwyn: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Tasgau a drefnwyd wedi methu: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Cofnodion rhybudd/gwall diweddar: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Dosbarthu Cyfryngau';

  @override
  String get analyticsVideoCodecs => 'Codecs Fideo';

  @override
  String get analyticsAudioCodecs => 'Codecs Sain';

  @override
  String get analyticsContainers => 'Cynwysyddion';

  @override
  String get analyticsTopGenres => 'Genres Uchaf';

  @override
  String get analyticsReleaseYears => 'Blynyddoedd Rhyddhau';

  @override
  String get analyticsContentRatings => 'Sgôr Cynnwys';

  @override
  String get analyticsRuntimeBuckets => 'Bwcedi Amser Rhedeg';

  @override
  String get analyticsFileFormats => 'Fformatau Ffeil';

  @override
  String get analyticsNoData => 'Dim Data ar Gael.';

  @override
  String get adminServerInfo => 'Gwybodaeth Gweinydd';

  @override
  String get adminRestartPending => 'Ailgychwyn Arfaeth';

  @override
  String get adminServerPaths => 'Llwybrau Gweinydd';

  @override
  String get adminServerActions => 'Gweithredoedd Gweinydd';

  @override
  String get adminRestartServer => 'Ailgychwyn Gweinydd';

  @override
  String get adminShutdownServer => 'Gweinydd Diffodd';

  @override
  String get adminScanLibraries => 'Sganio Llyfrgelloedd';

  @override
  String get adminLibraryScanStarted => 'Sgan llyfrgell wedi dechrau';

  @override
  String errorGeneric(String error) {
    return 'Gwall: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Mae ailgychwyn gweinydd ar y gweill';

  @override
  String get adminServerRebootMessage =>
      'Ailgychwyn gweinydd ar y gweill, ailgychwynwch Moon TV';

  @override
  String get adminActiveSessions => 'Sesiynau Gweithredol';

  @override
  String get adminSessionsLoadFailed => 'Wedi methu llwytho sesiynau';

  @override
  String get adminNoActiveSessions => 'Dim sesiynau gweithredol';

  @override
  String get adminRecentActivity => 'Gweithgarwch Diweddar';

  @override
  String get adminNoRecentActivity => 'Dim gweithgaredd diweddar';

  @override
  String adminCommandFailed(String error) {
    return 'Methodd y gorchymyn: $error';
  }

  @override
  String get adminSendMessage => 'Anfon Neges';

  @override
  String get adminMessageTextHint => 'Neges testun';

  @override
  String get adminSetVolume => 'Gosod Cyfrol';

  @override
  String get sessionPrev => 'Cynt';

  @override
  String get sessionRewind => 'Ailddirwyn';

  @override
  String get sessionForward => 'Ymlaen';

  @override
  String get sessionNext => 'Nesaf';

  @override
  String get sessionVolumeDown => 'Vol -';

  @override
  String get sessionVolumeUp => 'Sain +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Yn Chwarae Nawr';

  @override
  String get volume => 'Lefel sain';

  @override
  String get actions => 'Gweithredoedd';

  @override
  String get videoCodec => 'Codec Fideo';

  @override
  String get audioCodec => 'Codec Sain';

  @override
  String get hwAccel => 'Cyflymu Caledwedd';

  @override
  String get completion => 'Cwblhau';

  @override
  String get direct => 'Uniongyrchol';

  @override
  String get adminDisconnect => 'Datgysylltu';

  @override
  String get failedToLoad => 'Wedi methu llwytho';

  @override
  String get adminClearDates => 'Dyddiadau clir';

  @override
  String get adminActivitySeverityAll => 'Pob difrifoldeb';

  @override
  String get adminActivityDateRange => 'Ystod dyddiadau';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Wedi methu llwytho\'r log gweithgarwch: $error';
  }

  @override
  String get adminNoActivityEntries => 'Dim cofnodion gweithgaredd';

  @override
  String get adminEditDeviceName => 'Golygu Enw\'r Dyfais';

  @override
  String get adminCustomName => 'Enw Personol';

  @override
  String get adminDeviceNameUpdated => 'Enw dyfais wedi\'i ddiweddaru';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Wedi methu diweddaru dyfais: $error';
  }

  @override
  String get adminDeleteDevice => 'Dileu Dyfais';

  @override
  String get adminDeviceDeleted => 'Dyfais wedi\'i dileu';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Wedi methu dileu dyfais: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Tynnu\'r ddyfais \'$name\'? Bydd angen i\'r defnyddiwr fewngofnodi eto ar y ddyfais hon.';
  }

  @override
  String get adminDeleteAllDevices => 'Dileu pob dyfais';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Tynnu $count dyfais? Bydd angen i\'r defnyddwyr yr effeithir arnynt fewngofnodi eto. Nid effeithir ar eich dyfais bresennol.';
  }

  @override
  String get adminDevicesDeletedAll => 'Dyfeisiau wedi\'u tynnu';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Tynnwyd rhai dyfeisiau; nid oedd modd tynnu $count.';
  }

  @override
  String get adminDevicesLoadFailed => 'Wedi methu llwytho dyfeisiau';

  @override
  String get adminSearchDevices => 'Chwilio dyfeisiau';

  @override
  String get adminThisDevice => 'Mae\'r Dyfais hon';

  @override
  String get adminEditName => 'Golygu Enw';

  @override
  String get adminLibrariesLoadFailed => 'Wedi methu llwytho llyfrgelloedd';

  @override
  String get adminNoLibraries => 'Dim llyfrgelloedd wedi\'u ffurfweddu';

  @override
  String get adminScanAllLibraries => 'Sganio Pob Llyfrgell';

  @override
  String get adminAddLibrary => 'Ychwanegu Llyfrgell';

  @override
  String adminScanFailed(String error) {
    return 'Wedi methu cychwyn y sgan: $error';
  }

  @override
  String get adminRenameLibrary => 'Ailenwi Llyfrgell';

  @override
  String get adminNewName => 'Enw newydd';

  @override
  String adminLibraryRenamed(String name) {
    return 'Ailenwyd y llyfrgell yn \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Wedi methu ag ailenwi: $error';
  }

  @override
  String get adminDeleteLibrary => 'Dileu Llyfrgell';

  @override
  String adminLibraryDeleted(String name) {
    return 'Llyfrgell \"$name\" wedi\'i dileu';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Wedi methu dileu\'r llyfrgell: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Wedi methu ag ychwanegu llwybr: $error';
  }

  @override
  String get adminRemovePath => 'Dileu Llwybr';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Tynnu \"$path\" o\'r llyfrgell hon?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Wedi methu tynnu\'r llwybr: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Dewisiadau llyfrgell wedi\'u cadw';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Wedi methu cadw opsiynau: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Wedi methu llwytho\'r llyfrgell';

  @override
  String get adminNoMediaPaths => 'Dim llwybrau cyfryngau wedi\'u ffurfweddu';

  @override
  String get adminAddPath => 'Ychwanegu Llwybr';

  @override
  String get adminBrowseFilesystem => 'Pori system ffeiliau gweinydd:';

  @override
  String get adminSaveOptions => 'Cadw Opsiynau';

  @override
  String get adminPreferredMetadataLanguage => 'Dewis iaith metadata';

  @override
  String get adminMetadataLanguageHint => 'e.e. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metadata cod gwlad';

  @override
  String get adminMetadataCountryHint => 'e.e. Unol Daleithiau, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Llwybrau';

  @override
  String get adminLibraryTabOptions => 'Opsiynau';

  @override
  String get adminLibraryTabDownloaders => 'Lawrlwythwyr';

  @override
  String get adminLibMetadataSavers => 'Cadwyr metadata';

  @override
  String get adminLibSubtitleDownloaders => 'Lawrlwythwyr isdeitlau';

  @override
  String get adminLibLyricDownloaders => 'Lawrlwythwyr geiriau caneuon';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Lawrlwythwyr metadata: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Estynwyr delweddau: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Nid yw\'r gweinydd hwn yn cynnig lawrlwythwyr ar gyfer y math hwn o lyfrgell.';

  @override
  String get adminLibrarySectionGeneral => 'Cyffredinol';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Gwybodaeth Fewnblanedig';

  @override
  String get adminLibrarySectionSubtitles => 'Isdeitlau';

  @override
  String get adminLibrarySectionImages => 'Delweddau';

  @override
  String get adminLibrarySectionSeries => 'Cyfresi';

  @override
  String get adminLibrarySectionMusic => 'Cerddoriaeth';

  @override
  String get adminLibrarySectionMovies => 'Ffilmiau';

  @override
  String get adminLibRealtimeMonitor => 'Galluogi monitro amser real';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Canfod newidiadau i ffeiliau a\'u prosesu\'n awtomatig.';

  @override
  String get adminLibArchiveMediaFiles =>
      'Trin archifau fel ffeiliau cyfryngau';

  @override
  String get adminLibEnablePhotos => 'Dangos lluniau';

  @override
  String get adminLibSaveLocalMetadata =>
      'Cadw gwaith celf yn y ffolderi cyfryngau';

  @override
  String get adminLibRefreshInterval => 'Adnewyddu metadata\'n awtomatig';

  @override
  String get adminLibRefreshNever => 'Byth';

  @override
  String get adminLibDefault => 'Rhagosodedig';

  @override
  String get adminLibDisplayTitle => 'Dangos';

  @override
  String get adminLibDisplaySection => 'Dangos y llyfrgell';

  @override
  String get adminLibFolderView =>
      'Dangos golwg ffolder i ddangos ffolderi cyfryngau plaen';

  @override
  String get adminLibSpecialsInSeasons =>
      'Dangos penodau arbennig o fewn y tymhorau y cawsant eu darlledu ynddynt';

  @override
  String get adminLibGroupMovies => 'Grwpio ffilmiau\'n gasgliadau';

  @override
  String get adminLibGroupShows => 'Grwpio sioeau\'n gasgliadau';

  @override
  String get adminLibExternalSuggestions =>
      'Dangos cynnwys allanol mewn awgrymiadau';

  @override
  String get adminLibDateAddedSection => 'Ymddygiad y dyddiad ychwanegu';

  @override
  String get adminLibDateAddedLabel => 'Defnyddio\'r dyddiad ychwanegu o';

  @override
  String get adminLibDateAddedImport =>
      'Y dyddiad y\'i sganiwyd i\'r llyfrgell';

  @override
  String get adminLibDateAddedFile => 'Y dyddiad y crëwyd y ffeil';

  @override
  String get adminLibMetadataTitle => 'Metadata a Delweddau';

  @override
  String get adminLibMetadataLangSection => 'Iaith fetadata ddewisol';

  @override
  String get adminLibChaptersSection => 'Penodau';

  @override
  String get adminLibDummyChapterDuration => 'Hyd penodau ffug (eiliadau)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Hyd y penodau a gynhyrchir ar gyfer cyfryngau heb rai. Gosodwch i 0 i\'w analluogi.';

  @override
  String get adminLibChapterImageResolution => 'Cydraniad delweddau penodau';

  @override
  String get adminLibNfoTitle => 'Gosodiadau NFO';

  @override
  String get adminLibNfoHelp =>
      'Mae metadata NFO yn gydnaws â Kodi a chleientiaid tebyg. Mae\'r gosodiadau\'n berthnasol i bob llyfrgell sy\'n cadw metadata NFO.';

  @override
  String get adminLibKodiUser =>
      'Y defnyddiwr y cedwir data gwylio ar ei gyfer mewn ffeiliau NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Cadw llwybrau delweddau o fewn ffeiliau NFO';

  @override
  String get adminLibPathSubstitution =>
      'Galluogi amnewid llwybrau ar gyfer llwybrau delweddau NFO';

  @override
  String get adminLibExtraThumbs =>
      'Copïo delweddau extrafanart i ffolder extrathumbs';

  @override
  String get adminLibNone => 'Dim';

  @override
  String adminLibRefreshDays(int days) {
    return '$days diwrnod';
  }

  @override
  String get adminLibEmbeddedTitles => 'Defnyddio teitlau mewnblanedig';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Defnyddio teitlau mewnblanedig ar gyfer ychwanegion';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Defnyddio gwybodaeth fewnblanedig am benodau';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Caniatáu isdeitlau mewnblanedig';

  @override
  String get adminLibEmbeddedAllowAll => 'Caniatáu pob un';

  @override
  String get adminLibEmbeddedAllowText => 'Testun yn unig';

  @override
  String get adminLibEmbeddedAllowImage => 'Delwedd yn unig';

  @override
  String get adminLibEmbeddedAllowNone => 'Dim';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Hepgor y lawrlwythiad os oes isdeitlau mewnblanedig yn bresennol';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Hepgor y lawrlwythiad os yw\'r trac sain yn cyfateb i iaith y lawrlwythiad';

  @override
  String get adminLibRequirePerfectMatch =>
      'Mynnu bod yr isdeitlau\'n cyfateb yn berffaith';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Cadw isdeitlau yn y ffolderi cyfryngau';

  @override
  String get adminLibChapterImageExtraction => 'Echdynnu delweddau penodau';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Echdynnu delweddau penodau yn ystod sgan y llyfrgell';

  @override
  String get adminLibTrickplayExtraction =>
      'Galluogi echdynnu delweddau Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Echdynnu delweddau Trickplay yn ystod sgan y llyfrgell';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Cadw delweddau Trickplay yn y ffolderi cyfryngau';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Uno cyfresi sydd wedi\'u gwasgaru ar draws sawl ffolder yn awtomatig';

  @override
  String get adminLibSeasonZeroName => 'Enw dangos tymor sero';

  @override
  String get adminLibLufsScan =>
      'Galluogi sgan LUFS ar gyfer normaleiddio sain';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Ffafrio\'r tag artistiaid ansafonol';

  @override
  String get adminLibAutoAddToCollection =>
      'Ychwanegu ffilmiau at gasgliadau\'n awtomatig';

  @override
  String get adminLibraryNameRequired => 'Mae angen enw\'r llyfrgell';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Wedi methu creu llyfrgell: $error';
  }

  @override
  String get adminLibraryName => 'Enw\'r Llyfrgell';

  @override
  String get adminSelectedPaths => 'Llwybrau a Ddewiswyd:';

  @override
  String get adminNoPathsAdded =>
      'Dim llwybrau wedi\'u hychwanegu (gellir eu hychwanegu\'n ddiweddarach)';

  @override
  String get adminCreateLibrary => 'Creu Llyfrgell';

  @override
  String get paths => 'Llwybrau:';

  @override
  String get adminDisableUser => 'Analluogi Defnyddiwr';

  @override
  String get adminEnableUser => 'Galluogi Defnyddiwr';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Analluogi $name? Ni fyddant yn gallu mewngofnodi.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Galluogi $name? Byddant yn gallu mewngofnodi eto.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Defnyddiwr \"$name\" wedi\'i analluogi';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Defnyddiwr \"$name\" wedi\'i alluogi';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Wedi methu diweddaru polisi defnyddwyr: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Wedi methu llwytho defnyddwyr';

  @override
  String get adminSearchUsers => 'Chwilio defnyddwyr';

  @override
  String get adminEditUser => 'Golygu Defnyddiwr';

  @override
  String get adminAddUser => 'Ychwanegu Defnyddiwr';

  @override
  String adminUserCreateFailed(String error) {
    return 'Wedi methu â chreu defnyddiwr: $error';
  }

  @override
  String get adminCreateUser => 'Creu Defnyddiwr';

  @override
  String get adminPasswordOptional => 'Cyfrinair (dewisol)';

  @override
  String get adminUsernameRequired => 'Ni all enw defnyddiwr fod yn wag';

  @override
  String get adminNoProfileChanges => 'Dim newidiadau proffil i\'w cadw';

  @override
  String get adminProfileSaved => 'Proffil wedi\'i gadw';

  @override
  String adminSaveFailed(String error) {
    return 'Wedi methu cadw: $error';
  }

  @override
  String get adminPermissionsSaved => 'Caniatadau wedi\'u cadw';

  @override
  String get adminPasswordsMismatch => 'Nid yw cyfrineiriau yn cyfateb';

  @override
  String adminFailed(String error) {
    return 'Wedi methu: $error';
  }

  @override
  String get adminUserLoadFailed => 'Wedi methu llwytho defnyddiwr';

  @override
  String get adminBackToUsers => 'Yn ôl i Ddefnyddwyr';

  @override
  String get adminSaveProfile => 'Cadw Proffil';

  @override
  String get adminDeleteUser => 'Dileu Defnyddiwr';

  @override
  String get admin => 'Gweinyddol';

  @override
  String get adminFullAccessWarning =>
      'Mae gan weinyddwyr fynediad cyflawn i\'r gweinydd. Caniatâ gyda gofal.';

  @override
  String get administrator => 'Gweinyddwr';

  @override
  String get adminHiddenUser => 'Defnyddiwr cudd';

  @override
  String get disabled => 'Wedi\'i analluogi';

  @override
  String get adminAllowMediaPlayback => 'Caniatáu chwarae cyfryngau yn ôl';

  @override
  String get adminAllowAudioTranscoding => 'Caniatáu trawsgodio sain';

  @override
  String get adminAllowVideoTranscoding => 'Caniatáu trawsgodio fideo';

  @override
  String get adminAllowRemuxing => 'Caniatáu remuxing';

  @override
  String get adminForceRemoteTranscoding =>
      'Gorfodi trawsgodio ffynhonnell bell';

  @override
  String get adminAllowContentDeletion => 'Caniatáu dileu cynnwys';

  @override
  String get adminAllowContentDownloading => 'Caniatáu lawrlwytho cynnwys';

  @override
  String get adminAllowPublicSharing => 'Caniatáu rhannu cyhoeddus';

  @override
  String get adminAllowRemoteControl =>
      'Caniatáu rheoli o bell o ddefnyddwyr eraill';

  @override
  String get adminAllowSharedDeviceControl => 'Caniatáu rheoli dyfais a rennir';

  @override
  String get adminAllowRemoteAccess => 'Caniatáu mynediad o bell';

  @override
  String get adminRemoteBitrateLimit =>
      'Terfyn cyfradd didau cleient o bell (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Gadael yn wag am ddim terfyn';

  @override
  String get adminMaxActiveSessions => 'Uchafswm sesiynau gweithredol';

  @override
  String get adminAllowLiveTvAccess => 'Caniatáu mynediad Live TV';

  @override
  String get adminAllowLiveTvManagement => 'Caniatáu rheoli Teledu Byw';

  @override
  String get adminAllowCollectionManagement => 'Caniatáu rheoli casgliadau';

  @override
  String get adminAllowSubtitleManagement => 'Caniatáu rheoli is-deitlau';

  @override
  String get adminAllowLyricManagement => 'Caniatáu rheoli telynegion';

  @override
  String get adminSavePermissions => 'Cadw Caniatâd';

  @override
  String get adminEnableAllLibraryAccess => 'Galluogi mynediad i bob llyfrgell';

  @override
  String get adminSaveAccess => 'Arbed Mynediad';

  @override
  String get adminChangePassword => 'Newid Cyfrinair';

  @override
  String get adminNewPassword => 'Cyfrinair Newydd';

  @override
  String get adminConfirmPassword => 'Cadarnhau Cyfrinair';

  @override
  String get adminSetPassword => 'Gosod Cyfrinair';

  @override
  String get adminResetPassword => 'Ailosod Cyfrinair';

  @override
  String get adminPasswordReset => 'Ailosod cyfrinair';

  @override
  String get adminPasswordUpdated => 'Cyfrinair wedi\'i ddiweddaru';

  @override
  String get adminUserSettings => 'Gosodiadau Defnyddiwr';

  @override
  String get adminLibraryAccess => 'Mynediad Llyfrgell';

  @override
  String get adminDeviceAndChannelAccess => 'Mynediad Dyfais a Sianel';

  @override
  String get adminEnableAllDevices => 'Galluogi mynediad i bob dyfais';

  @override
  String get adminEnableAllChannels => 'Galluogi mynediad i bob sianel';

  @override
  String get adminParentalControl => 'Rheolaeth Rieni';

  @override
  String get adminMaxParentalRating =>
      'Uchafswm y dosbarthiad oedran a ganiateir';

  @override
  String get adminMaxParentalRatingHint =>
      'Bydd cynnwys â dosbarthiad uwch yn cael ei guddio rhag y defnyddiwr hwn.';

  @override
  String get adminParentalRatingNone => 'Dim';

  @override
  String get adminBlockUnratedItems =>
      'Rhwystro eitemau heb wybodaeth ddosbarthu, neu â gwybodaeth annealladwy';

  @override
  String get adminUnratedBook => 'Llyfrau';

  @override
  String get adminUnratedChannelContent => 'Sianeli';

  @override
  String get adminUnratedLiveTvChannel => 'Teledu byw';

  @override
  String get adminUnratedMovie => 'Ffilmiau';

  @override
  String get adminUnratedMusic => 'Cerddoriaeth';

  @override
  String get adminUnratedTrailer => 'Rhaghysbysebion';

  @override
  String get adminUnratedSeries => 'Sioeau';

  @override
  String get adminAccessSchedules => 'Amserlenni Mynediad';

  @override
  String get adminAccessSchedulesHint =>
      'Caniatáu mynediad yn ystod yr amserau a drefnwyd isod yn unig. Caniateir mynediad drwy\'r dydd pan na fydd amserlen wedi\'i gosod.';

  @override
  String get adminAddSchedule => 'Ychwanegu Amserlen';

  @override
  String get adminScheduleDay => 'Diwrnod';

  @override
  String get adminScheduleStart => 'Dechrau';

  @override
  String get adminScheduleEnd => 'Diwedd';

  @override
  String get adminDayEveryday => 'Bob dydd';

  @override
  String get adminDayWeekday => 'Diwrnod gwaith';

  @override
  String get adminDayWeekend => 'Penwythnos';

  @override
  String get adminDaySunday => 'Dydd Sul';

  @override
  String get adminDayMonday => 'Dydd Llun';

  @override
  String get adminDayTuesday => 'Dydd Mawrth';

  @override
  String get adminDayWednesday => 'Dydd Mercher';

  @override
  String get adminDayThursday => 'Dydd Iau';

  @override
  String get adminDayFriday => 'Dydd Gwener';

  @override
  String get adminDaySaturday => 'Dydd Sadwrn';

  @override
  String get adminAllowedTags => 'Tagiau a ganiateir';

  @override
  String get adminAllowedTagsHint =>
      'Dim ond cynnwys â\'r tagiau hyn a ddangosir. Gadewch yn wag i ganiatáu pob un.';

  @override
  String get adminBlockedTags => 'Tagiau wedi\'u rhwystro';

  @override
  String get adminBlockedTagsHint =>
      'Mae cynnwys â\'r tagiau hyn yn cael ei guddio rhag y defnyddiwr hwn.';

  @override
  String get adminAddTag => 'Ychwanegu tag';

  @override
  String get adminEnabledDevices => 'Dyfeisiau wedi\'u galluogi';

  @override
  String get adminEnabledChannels => 'Sianeli wedi\'u galluogi';

  @override
  String get adminAuthProvider => 'Darparwr dilysu';

  @override
  String get adminPasswordResetProvider => 'Darparwr ailosod cyfrinair';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Uchafswm y ceisiadau mewngofnodi aflwyddiannus cyn cloi allan';

  @override
  String get adminLoginAttemptsHint =>
      'Gosodwch i 0 ar gyfer y rhagosodiad, neu -1 i analluogi cloi allan.';

  @override
  String get adminSyncPlayAccess => 'Mynediad SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Caniatáu creu grwpiau ac ymuno â nhw';

  @override
  String get adminSyncPlayJoin => 'Caniatáu ymuno â grwpiau';

  @override
  String get adminSyncPlayNone => 'Dim mynediad';

  @override
  String get adminContentDeletionFolders => 'Caniatáu dileu cynnwys o';

  @override
  String get adminResetPasswordWarning =>
      'Bydd hyn yn dileu\'r cyfrinair. Bydd y defnyddiwr yn gallu mewngofnodi heb gyfrinair.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Dychwelodd y gweinydd HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Ydych chi\'n siŵr eich bod am ddileu $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Defnyddiwr \"$name\" wedi\'i ddileu';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Wedi methu dileu defnyddiwr: $error';
  }

  @override
  String get adminCreateApiKey => 'Creu Allwedd API';

  @override
  String get adminAppName => 'Enw ap';

  @override
  String get adminApiKeyCreated => 'Allwedd API wedi\'i chreu';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Allwedd wedi\'i chreu\'n llwyddiannus. Ni ddychwelodd y gweinydd y tocyn. Gwiriwch allweddi API gweinydd.';

  @override
  String get adminKeyCopied => 'Copïwyd yr allwedd i\'r clipfwrdd';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Wedi methu creu allwedd: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Tocyn allwedd ar goll o ymateb y gweinydd';

  @override
  String get adminRevokeApiKey => 'Diddymu Allwedd API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Diddymu allwedd ar gyfer $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Allwedd API wedi\'i dirymu';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Wedi methu â dirymu\'r allwedd: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Wedi methu llwytho allweddi API';

  @override
  String get adminApiKeysTitle => 'Allweddi API';

  @override
  String get adminCreateKey => 'Creu Allwedd';

  @override
  String get adminNoApiKeys => 'Ni chanfuwyd allweddi API';

  @override
  String get adminUnknownApp => 'Ap Anhysbys';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Tocyn: $token\\nCrëwyd: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Creu Copi Wrth Gefn';

  @override
  String get adminBackupInclude =>
      'Dewiswch beth i\'w gynnwys yn y copi wrth gefn.';

  @override
  String get adminBackupDatabase => 'Cronfa ddata';

  @override
  String get adminBackupDatabaseAlways => 'Wedi\'i gynnwys bob amser';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Isdeitlau';

  @override
  String get adminBackupTrickplay => 'Delweddau Trickplay';

  @override
  String get adminCreatingBackup => 'Wrthi\'n creu copi wrth gefn…';

  @override
  String get adminBackupCreated => 'Crëwyd copi wrth gefn yn llwyddiannus';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Wedi methu creu copi wrth gefn: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Llwybr wrth gefn ar goll yn ymateb y gweinydd';

  @override
  String adminBackupManifest(String name) {
    return 'Maniffest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Wedi methu llwytho maniffest: $error';
  }

  @override
  String get adminConfirmRestore => 'Cadarnhau Adfer';

  @override
  String get adminRestoringBackup => 'Wrthi\'n adfer copi wrth gefn…';

  @override
  String adminRestoreFailed(String error) {
    return 'Wedi methu ag adfer copi wrth gefn: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Wedi methu llwytho copïau wrth gefn';

  @override
  String get adminCreateBackup => 'Creu copi wrth gefn';

  @override
  String get adminNoBackups => 'Heb ganfod copïau wrth gefn';

  @override
  String get adminViewDetails => 'Gweld Manylion';

  @override
  String get restore => 'Adfer';

  @override
  String get adminLogsLoadFailed => 'Wedi methu llwytho logiau gweinydd';

  @override
  String get adminNoLogFiles => 'Heb ganfod ffeiliau log';

  @override
  String get adminLogCopied => 'Copïwyd y log i\'r clipfwrdd';

  @override
  String get adminSaveLogFile => 'Cadw ffeil log';

  @override
  String adminSavedTo(String path) {
    return 'Wedi\'i gadw i $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Wedi methu cadw\'r ffeil: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Wedi methu llwytho $fileName';
  }

  @override
  String get adminSearchInLog => 'Chwilio mewn log';

  @override
  String get adminNoMatchingLines => 'Dim llinellau cyfatebol';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Wedi methu llwytho tasgau: $error';
  }

  @override
  String get adminNoScheduledTasks =>
      'Ni chanfuwyd unrhyw dasgau wedi\'u hamserlennu';

  @override
  String get adminNoTasksMatchFilter =>
      'Nid oes unrhyw dasgau yn cyfateb i\'r hidlydd cyfredol';

  @override
  String adminTaskStartFailed(String error) {
    return 'Wedi methu cychwyn tasg: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Wedi methu ag atal y dasg: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Wedi methu llwytho tasg: $error';
  }

  @override
  String get adminRunNow => 'Rhedwch Nawr';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Wedi methu cael gwared ar y sbardun: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Wedi methu ag ychwanegu sbardun: $error';
  }

  @override
  String get adminLastExecution => 'Dienyddiad Diweddaf';

  @override
  String get adminTriggers => 'Sbardunau';

  @override
  String get adminAddTrigger => 'Ychwanegu Sbardun';

  @override
  String get adminNoTriggers => 'Dim sbardunau wedi\'u ffurfweddu';

  @override
  String get adminTriggerType => 'Math Sbardun';

  @override
  String get adminTimeLimit => 'Terfyn amser (dewisol)';

  @override
  String get adminNoLimit => 'Dim terfyn';

  @override
  String adminHours(String hours) {
    return '$hours awr(au)';
  }

  @override
  String get adminDayOfWeek => 'Diwrnod yr wythnos';

  @override
  String get adminSearchPlugins => 'Chwilio ategion…';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Wedi methu toglo ategyn: $error';
  }

  @override
  String get adminUninstallPlugin => 'Dadosod Ategyn';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Ydych chi\'n siŵr eich bod am ddadosod \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Wedi methu dadosod yr ategyn: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Wedi methu gosod pecyn: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Wedi methu gosod diweddariad: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Wedi methu llwytho ategion: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Nid oes unrhyw ategion yn cyfateb i\'ch chwiliad';

  @override
  String get adminNoPluginsInstalled => 'Dim ategion wedi\'u gosod';

  @override
  String adminInstallUpdate(String version) {
    return 'Gosod diweddariad (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Wedi methu llwytho\'r catalog: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Nid oes unrhyw becynnau yn cyfateb i\'ch chwiliad';

  @override
  String get adminNoPackagesAvailable => 'Dim pecynnau ar gael';

  @override
  String get adminExperimentalIntegration => 'Integreiddio Arbrofol';

  @override
  String get adminExperimentalWarning =>
      'Mae integreiddio gosodiadau ategyn yn dal i fod yn arbrofol. Mae\'n bosibl na fydd rhai tudalennau gosodiadau yn gywir.';

  @override
  String get continueAction => 'Parhewch';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'Bydd \"$name\" yn cael ei ddileu ar ôl ailgychwyn y gweinydd';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Wedi methu â dadosod: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Wrthi\'n diweddaru \"$name\" i v$version…';
  }

  @override
  String get adminMissingAuthToken =>
      'Methu agor gosodiadau: tocyn awdur ar goll.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Wedi methu llwytho ategyn: $error';
  }

  @override
  String get adminPluginNotFound => 'Heb ganfod yr ategyn';

  @override
  String adminPluginVersion(String version) {
    return 'Fersiwn $version';
  }

  @override
  String get adminEnablePlugin => 'Galluogi Ategyn';

  @override
  String get adminPluginSettingsPage => 'Tudalen gosodiadau ategyn';

  @override
  String get adminRevisionHistory => 'Hanes Adolygu';

  @override
  String get adminNoChangelog => 'Dim changelog ar gael.';

  @override
  String get adminRemoveRepository => 'Dileu Cadwrfa';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Ydych chi\'n siŵr eich bod am ddileu \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Wedi methu cadw ystorfeydd: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Wedi methu llwytho storfeydd: $error';
  }

  @override
  String get adminRepositoryNameHint => 'e.e. Stabl Jellyfin';

  @override
  String get adminRepositoryUrl => 'URL y storfa';

  @override
  String get adminAddEntry => 'Ychwanegu cofnod';

  @override
  String get adminInvalidUrl => 'URL annilys';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Methu llwytho gosodiadau\'r ategyn: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Methu agor $uri';
  }

  @override
  String get adminOpenInBrowser => 'Agor yn Porwr';

  @override
  String get adminOpenExternally => 'Agor yn allanol';

  @override
  String get adminGeneralSettings => 'Gosodiadau Cyffredinol';

  @override
  String get adminServerName => 'Enw gweinydd';

  @override
  String get adminPreferredMetadataCountry => 'Y wlad metadata a ffefrir';

  @override
  String get adminCachePath => 'Llwybr storfa';

  @override
  String get adminMetadataPath => 'Llwybr metadata';

  @override
  String get adminLibraryScanConcurrency => 'Llyfrgell sgan arian cyfred';

  @override
  String get adminParallelImageEncodingLimit =>
      'Terfyn amgodio delwedd gyfochrog';

  @override
  String get adminSlowResponseThreshold => 'Trothwy ymateb araf (ms)';

  @override
  String get adminBrandingSaved => 'Gosodiadau brandio wedi\'u cadw';

  @override
  String get adminBrandingLoadFailed => 'Wedi methu llwytho gosodiadau brandio';

  @override
  String get adminLoginDisclaimer => 'Ymwadiad mewngofnodi';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML wedi\'i arddangos o dan y ffurflen mewngofnodi';

  @override
  String get adminCustomCss => 'CSS personol';

  @override
  String get adminCustomCssHint =>
      'Cymhwyswyd CSS personol i\'r rhyngwyneb gwe';

  @override
  String get adminEnableSplashScreen => 'Galluogi sgrin sblash';

  @override
  String get adminStreamingSaved => 'Gosodiadau ffrydio wedi\'u cadw';

  @override
  String get adminStreamingLoadFailed =>
      'Wedi methu llwytho gosodiadau ffrydio';

  @override
  String get adminStreamingDescription =>
      'Gosod terfynau cyfradd didau ffrydio byd-eang ar gyfer cysylltiadau o bell.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Terfyn cyfradd didau cleient o bell (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Gadael yn wag neu 0 am anghyfyngedig';

  @override
  String get adminPlaybackSaved => 'Gosodiadau chwarae wedi\'u cadw';

  @override
  String get adminPlaybackLoadFailed =>
      'Wedi methu llwytho gosodiadau chwarae yn ôl';

  @override
  String get adminPlaybackTranscoding => 'Chwarae / Trawsgodio';

  @override
  String get adminHardwareAcceleration => 'Cyflymiad caledwedd';

  @override
  String get adminVaapiDevice => 'dyfais VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Galluogi amgodio caledwedd';

  @override
  String get adminEnableHardwareDecoding =>
      'Galluogi dadgodio caledwedd ar gyfer:';

  @override
  String get adminEncodingThreads => 'Edau amgodio';

  @override
  String get adminAutomatic => '0 = awtomatig';

  @override
  String get adminTranscodingTempPath => 'Trawsgodio llwybr dros dro';

  @override
  String get adminEnableFallbackFont => 'Galluogi ffont wrth gefn';

  @override
  String get adminFallbackFontPath => 'Llwybr ffont wrth gefn';

  @override
  String get adminAllowSegmentDeletion => 'Caniatáu dileu segment';

  @override
  String get adminSegmentKeepSeconds => 'Cadw segment (eiliadau)';

  @override
  String get adminThrottleBuffering => 'Byffro throttle';

  @override
  String get adminTrickplaySaved => 'Gosodiadau Trickplay wedi\'u cadw';

  @override
  String get adminTrickplayLoadFailed =>
      'Wedi methu llwytho gosodiadau trickplay';

  @override
  String get adminEnableHardwareAcceleration => 'Galluogi cyflymiad caledwedd';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Galluogi echdynnu ffrâm allweddol yn unig';

  @override
  String get adminKeyFrameSubtitle => 'Cywirdeb cyflymach ond is';

  @override
  String get adminScanBehavior => 'Sganio ymddygiad';

  @override
  String get adminProcessPriority => 'Blaenoriaeth proses';

  @override
  String get adminImageSettings => 'Gosodiadau Delwedd';

  @override
  String get adminIntervalMs => 'cyfwng (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Pa mor aml i ddal fframiau';

  @override
  String get adminWidthResolutions => 'Datrysiadau lled';

  @override
  String get adminTileWidth => 'Lled teils';

  @override
  String get adminTileHeight => 'Uchder teils';

  @override
  String get adminQualitySubtitle =>
      'Gwerthoedd is = ansawdd gwell, ffeiliau mwy';

  @override
  String get adminProcessThreads => 'edafedd proses';

  @override
  String get adminResumeSaved => 'Ail-ddechrau gosodiadau wedi\'u cadw';

  @override
  String get adminResumeLoadFailed =>
      'Wedi methu llwytho gosodiadau ailddechrau';

  @override
  String get adminResumeDescription =>
      'Ffurfweddu pryd y dylid marcio cynnwys wedi\'i chwarae\'n rhannol neu wedi\'i chwarae\'n llawn.';

  @override
  String get adminMinResumePercentage => 'Isafswm canran ailddechrau';

  @override
  String get adminMinResumeSubtitle =>
      'Rhaid chwarae cynnwys y tu hwnt i\'r ganran hon i arbed cynnydd';

  @override
  String get adminMaxResumePercentage => 'Canran ailddechrau uchaf';

  @override
  String get adminMaxResumeSubtitle =>
      'Ystyrir bod y cynnwys wedi\'i chwarae\'n llawn ar ôl y ganran hon';

  @override
  String get adminMinResumeDuration => 'Hyd ailddechrau lleiaf (eiliadau)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Ni ellir ailgodi eitemau sy\'n fyrrach na hyn';

  @override
  String get audiobooks => 'Llyfrau llafar';

  @override
  String get adminMinAudiobookResume =>
      'Isafswm canran ailddechrau llyfrau sain';

  @override
  String get adminMaxAudiobookResume =>
      'Uchafswm canran ailddechrau llyfrau sain';

  @override
  String get adminNetworkingSaved =>
      'Gosodiadau rhwydweithio wedi\'u cadw. Efallai y bydd angen ailgychwyn gweinydd.';

  @override
  String get adminNetworkingLoadFailed =>
      'Wedi methu llwytho gosodiadau rhwydweithio';

  @override
  String get adminNetworkingWarning =>
      'Mae\'n bosibl y bydd angen ailgychwyn gweinydd ar gyfer newidiadau i osodiadau rhwydweithio.';

  @override
  String get adminEnableRemoteAccess => 'Galluogi mynediad o bell';

  @override
  String get ports => 'Porthladdoedd';

  @override
  String get adminHttpPort => 'Porth HTTP';

  @override
  String get adminHttpsPort => 'Porth HTTPS';

  @override
  String get adminPublicHttpsPort => 'Porthladd HTTPS cyhoeddus';

  @override
  String get adminBaseUrl => 'URL sylfaen';

  @override
  String get adminBaseUrlHint => 'e.e. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Galluogi HTTPS';

  @override
  String get adminLocalNetwork => 'Rhwydwaith Lleol';

  @override
  String get adminLocalNetworkAddresses => 'Cyfeiriadau rhwydwaith lleol';

  @override
  String get adminKnownProxies => 'Dirprwyon hysbys';

  @override
  String get adminRemoteIpFilter => 'Hidlo IP o Bell';

  @override
  String get adminRemoteIpFilterEntries => 'Hidlydd IP o bell';

  @override
  String get adminCertificatePath => 'Llwybr tystysgrif';

  @override
  String get whitelist => 'Rhestr wen';

  @override
  String get blacklist => 'Rhestr ddu';

  @override
  String get notSet => 'Heb ei osod';

  @override
  String get adminMetadataSaved => 'Metadata wedi\'i gadw';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Wedi methu llwytho metadata: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Wedi methu cadw metadata: $error';
  }

  @override
  String get adminRefreshMetadata => 'Adnewyddu Metadata';

  @override
  String get recursive => 'Atgyrchol';

  @override
  String get adminReplaceAllMetadata => 'Disodli\'r holl fetadata';

  @override
  String get adminReplaceAllImages => 'Amnewid pob delwedd';

  @override
  String get adminMetadataRefreshRequested => 'Gofynnwyd am adnewyddu metadata';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Wedi methu ag adnewyddu metadata: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Ni chanfuwyd unrhyw barau o bell';

  @override
  String get adminRemoteResults => 'Canlyniadau o Bell';

  @override
  String get adminRemoteMetadataApplied => 'Cymhwyswyd metadata o bell';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Methodd chwiliad o bell: $error';
  }

  @override
  String get adminUpdateContentType => 'Diweddaru Math o Gynnwys';

  @override
  String get adminContentType => 'Math o gynnwys';

  @override
  String get adminContentTypeUpdated => 'Math o gynnwys wedi\'i ddiweddaru';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Wedi methu diweddaru\'r math o gynnwys: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Wedi methu llwytho golygydd metadata';

  @override
  String get adminNoPeopleEntries => 'Dim cofnodion pobl';

  @override
  String get adminNoExternalIds => 'Dim IDau allanol ar gael';

  @override
  String adminImageUpdated(String imageType) {
    return 'delwedd $imageType wedi\'i diweddaru';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Wedi methu llwytho delwedd: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Fformat delwedd heb ei gefnogi';

  @override
  String get adminImageReadFailed =>
      'Wedi methu darllen y ddelwedd a ddewiswyd';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType delwedd wedi\'i huwchlwytho';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Wedi methu uwchlwytho delwedd: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Dileu delwedd $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'delwedd $imageType wedi\'i dileu';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Wedi methu dileu delwedd: $error';
  }

  @override
  String get adminAllProviders => 'Pob darparwr';

  @override
  String get adminNoRemoteImages => 'Heb ganfod delweddau o bell';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Methwyd darganfod tiwniwr: $error';
  }

  @override
  String get adminAddTuner => 'Ychwanegu Tuner';

  @override
  String get adminEditTuner => 'Golygu\'r Tiwniwr';

  @override
  String get adminTunerTypeM3u => 'Tiwniwr M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Ffeil neu URL';

  @override
  String get adminTunerIpAddress => 'Cyfeiriad IP y tiwniwr';

  @override
  String get adminTunerFriendlyName => 'Enw cyfeillgar';

  @override
  String get adminTunerUserAgent => 'Asiant defnyddiwr';

  @override
  String get adminTunerCount => 'Terfyn cysylltiadau ar yr un pryd';

  @override
  String get adminTunerCountHelp =>
      'Yr uchafswm o ffrydiau y mae\'r tiwniwr yn eu caniatáu ar yr un pryd. Gosodwch i 0 ar gyfer diderfyn.';

  @override
  String get adminTunerFallbackBitrate =>
      'Uchafswm cyfradd didau ffrydio wrth gefn';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Mewnforio sianeli ffefryn yn unig';

  @override
  String get adminTunerAllowHwTranscoding => 'Caniatáu trawsgodio caledwedd';

  @override
  String get adminTunerAllowFmp4 => 'Caniatáu\'r cynhwysydd trawsgodio fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Caniatáu rhannu ffrydiau';

  @override
  String get adminTunerEnableStreamLooping => 'Galluogi dolennu ffrydiau';

  @override
  String get adminTunerIgnoreDts => 'Anwybyddu DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Darllen y mewnbwn ar y gyfradd fframiau frodorol';

  @override
  String get adminEditProvider => 'Golygu\'r Darparwr';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Ffeil neu URL';

  @override
  String get adminXmltvMoviePrefix => 'Rhagddodiad ffilmiau';

  @override
  String get adminXmltvMovieCategories => 'Categorïau ffilmiau';

  @override
  String get adminXmltvCategoriesHelp =>
      'Gwahanwch sawl categori â bar fertigol.';

  @override
  String get adminXmltvKidsCategories => 'Categorïau plant';

  @override
  String get adminXmltvNewsCategories => 'Categorïau newyddion';

  @override
  String get adminXmltvSportsCategories => 'Categorïau chwaraeon';

  @override
  String get adminSdUsername => 'Enw defnyddiwr';

  @override
  String get adminSdPassword => 'Cyfrinair';

  @override
  String get adminSdCountry => 'Gwlad';

  @override
  String get adminSdCountrySelect => 'Dewiswch wlad';

  @override
  String get adminSdPostalCode => 'Cod post';

  @override
  String get adminSdGetListings => 'Nôl y rhestrau';

  @override
  String get adminSdListings => 'Rhestrau';

  @override
  String get adminEnableAllTuners => 'Galluogi pob tiwniwr';

  @override
  String get adminTunerType => 'Math Tiwniwr';

  @override
  String get adminTunerAdded => 'Ychwanegodd tuner';

  @override
  String adminTunerAddFailed(String error) {
    return 'Wedi methu ag ychwanegu tiwniwr: $error';
  }

  @override
  String get adminAddGuideProvider => 'Ychwanegu Darparwr Canllaw';

  @override
  String get adminProviderType => 'Math o Ddarparwr';

  @override
  String get adminProviderAdded => 'Ychwanegodd y darparwr';

  @override
  String adminProviderAddFailed(String error) {
    return 'Wedi methu ag ychwanegu darparwr: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Wedi methu tynnu\'r tiwniwr: $error';
  }

  @override
  String get adminTunerResetRequested => 'Gofynnwyd am ailosod tiwniwr';

  @override
  String adminTunerResetFailed(String error) {
    return 'Wedi methu ag ailosod tiwniwr: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Nid yw\'r math hwn o diwniwr yn cefnogi ailosod.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Wedi methu dileu darparwr: $error';
  }

  @override
  String get adminRecordingSettings => 'Gosodiadau Recordio';

  @override
  String get adminPrePadding => 'Padin ymlaen llaw (munudau)';

  @override
  String get adminPostPadding => 'Post-padin (munudau)';

  @override
  String get adminRecordingPath => 'Llwybr cofnodi';

  @override
  String get adminSeriesRecordingPath => 'Llwybr recordio cyfres';

  @override
  String get adminMovieRecordingPath => 'Llwybr recordio ffilmiau';

  @override
  String get adminGuideDays => 'Diwrnodau o ddata\'r canllaw';

  @override
  String get adminGuideDaysAuto => 'Awtomatig';

  @override
  String adminGuideDaysValue(int days) {
    return '$days diwrnod';
  }

  @override
  String get adminRecordingPostProcessor => 'Llwybr y rhaglen ôl-brosesu';

  @override
  String get adminRecordingPostProcessorArgs => 'Ymresymiadau\'r ôl-broseswr';

  @override
  String get adminSaveRecordingNfo => 'Cadw metadata NFO recordiadau';

  @override
  String get adminSaveRecordingImages => 'Cadw delweddau recordiadau';

  @override
  String get adminLiveTvSectionTiming => 'Amseru';

  @override
  String get adminLiveTvSectionPaths => 'Llwybrau recordio';

  @override
  String get adminLiveTvSectionPostProcessing => 'Ôl-brosesu';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Data\'r canllaw: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'Gosodiadau recordio wedi\'u cadw';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Wedi methu cadw gosodiadau: $error';
  }

  @override
  String get adminSetChannelMappings => 'Gosod Mapiau Sianel';

  @override
  String get adminMappingJson => 'Mapio JSON';

  @override
  String get adminMappingJsonHint => 'Enghraifft: mapiadau llwyth cyflog JSON';

  @override
  String get adminChannelMappingsUpdated => 'Mapiau sianel wedi\'u diweddaru';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Wedi methu diweddaru mapiau: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Wedi methu llwytho gweinyddiaeth Live TV';

  @override
  String get adminTunerDevices => 'Dyfeisiau Tiwniwr';

  @override
  String get adminNoTunerHosts => 'Dim gwesteiwr tiwniwr wedi\'i ffurfweddu';

  @override
  String get adminGuideProviders => 'Darparwyr Arweinwyr';

  @override
  String get adminRefreshGuideData => 'Adnewyddu Data\'r Canllaw';

  @override
  String get adminGuideRefreshStarted => 'Dechreuwyd adnewyddu data\'r canllaw';

  @override
  String get adminGuideRefreshUnavailable =>
      'Nid yw\'r dasg adnewyddu\'r canllaw ar gael ar y gweinydd hwn.';

  @override
  String get adminAddProvider => 'Ychwanegu Darparwr';

  @override
  String get adminNoListingProviders =>
      'Dim darparwyr rhestru wedi\'u ffurfweddu';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Llwybr recordio: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Llwybr cyfres: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Rhag-padio: $minutes min';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Post-padin: $minutes min';
  }

  @override
  String get adminTunerDiscovery => 'Darganfod Tiwniwr';

  @override
  String get adminChannelMappings => 'Mapiau Sianel';

  @override
  String get adminNoDiscoveredTuners => 'Dim tiwnwyr wedi\'u darganfod eto';

  @override
  String get adminSettingsSaved => 'Gosodiadau wedi\'u cadw';

  @override
  String get adminBackupsNotAvailable =>
      'Nid oes copïau wrth gefn ar gael ar y gosodiad gweinydd hwn.';

  @override
  String get adminRestoreWarning1 =>
      'Bydd adfer yn disodli POB data gweinydd presennol gyda\'r data wrth gefn.';

  @override
  String get adminRestoreWarning2 =>
      'Bydd gosodiadau gweinydd presennol, defnyddwyr, a data llyfrgell yn cael eu trosysgrifo.';

  @override
  String get adminRestoreWarning3 =>
      'Bydd y gweinydd yn ailgychwyn ar ôl ei adfer.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Adfer copi wrth gefn $name nawr?';
  }

  @override
  String get adminRestoreRequested =>
      'Cais adfer. Mae\'n bosibl y bydd ailgychwyn gweinydd yn datgysylltu\'r sesiwn hon.';

  @override
  String get adminBackupsTitle => 'Copïau wrth gefn';

  @override
  String get adminUnknownDate => 'Dyddiad anhysbys';

  @override
  String get adminUnnamedBackup => 'Copi Wrth Gefn Dienw';

  @override
  String get adminLiveTvNotAvailable =>
      'Nid yw gweinyddiaeth teledu byw ar gael ar y gosodiad gweinydd hwn.';

  @override
  String get adminLiveTvTitle => 'Gweinyddu teledu byw';

  @override
  String get adminApply => 'Gweithredu';

  @override
  String get adminNotSet => 'Heb ei osod';

  @override
  String get adminReset => 'Ailosod';

  @override
  String get adminLogsTitle => 'Logiau Gweinydd';

  @override
  String get adminLogsNewestFirst => 'Diweddaraf yn Gyntaf';

  @override
  String get adminLogsOldestFirst => 'Hynaf yn Gyntaf';

  @override
  String get adminLogsJustNow => 'Dim ond nawr';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}m yn ôl';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h yn ôl';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d yn ôl';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Wedi methu llwytho $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count yn cyfateb';
  }

  @override
  String get adminLogViewerNoMatches => 'Dim llinellau cyfatebol';

  @override
  String get adminMetadataEditorTitle => 'Golygydd Metadata';

  @override
  String get adminMetadataIdentify => 'Adnabod';

  @override
  String get adminMetadataType => 'Math';

  @override
  String get adminMetadataDetails => 'Manylion';

  @override
  String get adminMetadataExternalIds => 'IDau allanol';

  @override
  String get adminMetadataImages => 'Delweddau';

  @override
  String get adminMetadataFieldTitle => 'Teitl';

  @override
  String get adminMetadataFieldSortTitle => 'Teitl didoli';

  @override
  String get adminMetadataFieldOriginalTitle => 'Teitl gwreiddiol';

  @override
  String get adminMetadataFieldPremiereDate => 'Dyddiad premiere (BBBB-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Dyddiad gorffen (BBBB-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Blwyddyn gynhyrchu';

  @override
  String get adminMetadataFieldOfficialRating => 'Sgôr swyddogol';

  @override
  String get adminMetadataFieldCommunityRating => 'Sgôr gymunedol';

  @override
  String get adminMetadataFieldCriticRating => 'Gradd feirniadol';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Slogan';

  @override
  String get adminMetadataFieldOverview => 'Trosolwg';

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
  String get adminMetadataGenres => 'Genres';

  @override
  String get adminMetadataTags => 'Tagiau';

  @override
  String get adminMetadataStudios => 'Stiwdios';

  @override
  String get adminMetadataPeople => 'Pobl';

  @override
  String get adminMetadataAddGenre => 'Ychwanegu genre';

  @override
  String get adminMetadataAddTag => 'Ychwanegu tag';

  @override
  String get adminMetadataAddStudio => 'Ychwanegu stiwdio';

  @override
  String get adminMetadataAddPerson => 'Ychwanegu Person';

  @override
  String get adminMetadataEditPerson => 'Golygu Person';

  @override
  String get adminMetadataRole => 'Rôl';

  @override
  String get adminMetadataImagePrimary => 'Cynradd';

  @override
  String get adminMetadataImageBackdrop => 'Cefndir';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Baner';

  @override
  String get adminMetadataImageThumb => 'Bawd';

  @override
  String get adminMetadataRecursive => 'Atgyrchol';

  @override
  String get adminMetadataProvider => 'Darparwr';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'delwedd $imageType wedi\'i diweddaru';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType delwedd wedi\'i huwchlwytho';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'delwedd $imageType wedi\'i dileu';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Wedi methu llwytho delwedd: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Wedi methu darllen y ddelwedd a ddewiswyd';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Wedi methu uwchlwytho delwedd: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Dileu delwedd $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Mae hyn yn tynnu\'r ddelwedd gyfredol o\'r eitem.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Wedi methu dileu delwedd: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Dewiswch ddelwedd $imageType';
  }

  @override
  String get adminMetadataUpload => 'Llwytho i fyny';

  @override
  String get adminMetadataUpdate => 'Diweddariad';

  @override
  String get adminMetadataRemoteImage => 'Delwedd o bell';

  @override
  String get adminPluginsInstalled => 'Wedi\'i osod';

  @override
  String get adminPluginsCatalog => 'Catalog';

  @override
  String get adminPluginsActive => 'Actif';

  @override
  String get adminPluginsRestart => 'Ailgychwyn';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Nid oes unrhyw ategion yn cyfateb i\'ch chwiliad';

  @override
  String get adminPluginsNoneInstalled => 'Dim ategion wedi\'u gosod';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Diweddariad ar gael: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Diweddariad ar gael';

  @override
  String get adminPluginsPendingRemoval =>
      'Yn aros i gael ei dynnu ar ôl ailgychwyn';

  @override
  String get adminPluginsChangesPending => 'Newidiadau wrth aros am ailgychwyn';

  @override
  String get adminPluginsEnable => 'Galluogi';

  @override
  String get adminPluginsDisable => 'Analluogi';

  @override
  String get adminPluginsInstallUpdate => 'Gosod diweddariad';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Gosod diweddariad (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Nid oes unrhyw becynnau yn cyfateb i\'ch chwiliad';

  @override
  String get adminPluginsCatalogEmpty => 'Dim pecynnau ar gael';

  @override
  String adminPluginsInstalling(String name) {
    return 'Mae \"$name\" yn cael ei osod…';
  }

  @override
  String get adminPluginDetailExperimental => 'Integreiddio Arbrofol';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Mae integreiddio gosodiadau ategyn yn dal i fod yn arbrofol. Mae\'n bosibl na fydd rhai meysydd neu gynlluniau yn gywir eto.';

  @override
  String get adminPluginDetailToggle404 =>
      'Wedi methu toglo ategyn. Ni allai\'r gweinydd ddod o hyd i\'r fersiwn ategyn hwn. Ceisiwch adnewyddu ategion, yna ceisiwch eto.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Wedi methu toglo ategyn. Gwiriwch logiau gweinyddwyr am fanylion.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Gosodiadau';
  }

  @override
  String get adminPluginDetailDetails => 'Manylion';

  @override
  String get adminPluginDetailDeveloper => 'Datblygwr';

  @override
  String get adminPluginDetailRepository => 'Ystorfa';

  @override
  String get adminPluginDetailBundled => 'Wedi\'i bwndelu';

  @override
  String get adminPluginDetailEnablePlugin => 'Galluogi Ategyn';

  @override
  String get adminPluginDetailRestartRequired =>
      'Mae angen ailgychwyn gweinydd er mwyn i\'r newidiadau ddod i rym.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Bydd yr ategyn hwn yn cael ei dynnu ar ôl ailgychwyn y gweinydd.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Mae\'r ategyn hwn wedi camweithio ac efallai na fydd yn gweithio\'n gywir.';

  @override
  String get adminPluginDetailNotSupported =>
      'Nid yw fersiwn cyfredol y gweinydd yn cefnogi\'r ategyn hwn.';

  @override
  String get adminPluginDetailSuperseded =>
      'Mae\'r ategyn hwn wedi\'i ddisodli gan fersiwn mwy diweddar.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Wedi methu llwytho storfeydd: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Dileu Cadwrfa';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Ydych chi\'n siŵr eich bod am ddileu \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Tynnu';

  @override
  String adminReposSaveFailed(String error) {
    return 'Wedi methu cadw ystorfeydd: $error';
  }

  @override
  String get adminReposEmpty => 'Dim cadwrfeydd wedi\'u ffurfweddu';

  @override
  String get adminReposEmptySubtitle =>
      'Ychwanegu ystorfa i bori\'r ategion sydd ar gael';

  @override
  String get adminReposUnnamed => '(dienw)';

  @override
  String get adminReposEditTitle => 'Golygu Cadwrfa';

  @override
  String get adminReposAddTitle => 'Ychwanegu Cadwrfa';

  @override
  String get adminReposUrl => 'URL y storfa';

  @override
  String get adminReposNameHint => 'e.e. Stabl Jellyfin';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL annilys';

  @override
  String get adminGeneralSettingsTitle => 'Gosodiadau Cyffredinol';

  @override
  String get adminGeneralMetadataLanguage => 'Dewis iaith metadata';

  @override
  String get adminGeneralMetadataLanguageHint => 'e.e. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Y wlad metadata a ffefrir';

  @override
  String get adminGeneralMetadataCountryHint => 'e.e. Unol Daleithiau, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Llyfrgell sgan arian cyfred';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Terfyn amgodio delwedd gyfochrog';

  @override
  String get adminUnknownError => 'Gwall anhysbys';

  @override
  String get adminBrowse => 'Pori';

  @override
  String get adminCloseBrowser => 'Cau porwr';

  @override
  String get adminNetworkingTitle => 'Rhwydweithio';

  @override
  String get adminNetworkingRestartWarning =>
      'Mae\'n bosibl y bydd angen ailgychwyn gweinydd ar gyfer newidiadau i osodiadau rhwydweithio.';

  @override
  String get adminNetworkingRemoteAccess => 'Galluogi mynediad o bell';

  @override
  String get adminNetworkingPorts => 'Porthladdoedd';

  @override
  String get adminNetworkingHttpPort => 'Porth HTTP';

  @override
  String get adminNetworkingHttpsPort => 'Porth HTTPS';

  @override
  String get adminNetworkingEnableHttps => 'Galluogi HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Rhwydwaith Lleol';

  @override
  String get adminNetworkingLocalAddresses => 'Cyfeiriadau rhwydwaith lleol';

  @override
  String get adminNetworkingAddressHint => 'e.e. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Dirprwyon hysbys';

  @override
  String get adminNetworkingProxyHint => 'e.e. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Rhestr wen';

  @override
  String get adminNetworkingBlacklist => 'Rhestr ddu';

  @override
  String get adminNetworkingAddEntry => 'Ychwanegu cofnod';

  @override
  String get adminBrandingTitle => 'Brandio';

  @override
  String get adminBrandingLoginDisclaimer => 'Ymwadiad mewngofnodi';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML wedi\'i arddangos o dan y ffurflen mewngofnodi';

  @override
  String get adminBrandingCustomCss => 'CSS personol';

  @override
  String get adminBrandingCustomCssHint =>
      'Cymhwyswyd CSS personol i\'r rhyngwyneb gwe';

  @override
  String get adminBrandingEnableSplash => 'Galluogi sgrin sblash';

  @override
  String get adminBrandingSplashUpload => 'Uwchlwytho delwedd';

  @override
  String get adminBrandingSplashUploaded => 'Sgrin gychwyn wedi\'i diweddaru';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Wedi methu uwchlwytho\'r sgrin gychwyn';

  @override
  String get adminBrandingSplashDeleted => 'Sgrin gychwyn wedi\'i thynnu';

  @override
  String get adminBrandingNoSplash => 'Dim sgrin gychwyn bersonol';

  @override
  String get adminPlaybackHwAccel => 'Cyflymiad Caledwedd';

  @override
  String get adminPlaybackHwAccelLabel => 'Cyflymiad caledwedd';

  @override
  String get adminPlaybackEnableHwEncoding => 'Galluogi amgodio caledwedd';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Galluogi dadgodio caledwedd ar gyfer:';

  @override
  String get adminPlaybackQsvDevice => 'Dyfais QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'Galluogi\'r dadgodiwr NVDEC gwell';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Ffafrio dadgodiwr caledwedd brodorol y system';

  @override
  String get adminPlaybackColorDepth => 'Dyfnder lliw dadgodio caledwedd';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Dadgodio HEVC 10-did';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Dadgodio VP9 10-did';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'Dadgodio HEVC RExt 8/10-did';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'Dadgodio HEVC RExt 12-did';

  @override
  String get adminPlaybackHwEncodingSection => 'Amgodio caledwedd';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Caniatáu amgodio HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Caniatáu amgodio AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Galluogi amgodiwr H.264 pŵer isel Intel';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Galluogi amgodiwr HEVC pŵer isel Intel';

  @override
  String get adminPlaybackToneMapping => 'Mapio Tôn';

  @override
  String get adminPlaybackEnableTonemapping => 'Galluogi mapio tôn';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Galluogi mapio tôn VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Galluogi mapio tôn VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algorithm mapio tôn';

  @override
  String get adminPlaybackTonemappingMode => 'Modd mapio tôn';

  @override
  String get adminPlaybackTonemappingRange => 'Ystod mapio tôn';

  @override
  String get adminPlaybackTonemappingDesat => 'Dadddirlawnder mapio tôn';

  @override
  String get adminPlaybackTonemappingPeak => 'Brig mapio tôn';

  @override
  String get adminPlaybackTonemappingParam => 'Paramedr mapio tôn';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Disgleirdeb mapio tôn VPP';

  @override
  String get adminPlaybackVppTonemappingContrast => 'Cyferbyniad mapio tôn VPP';

  @override
  String get adminPlaybackPresetsQuality => 'Rhagosodiadau ac Ansawdd';

  @override
  String get adminPlaybackEncoderPreset => 'Rhagosodiad yr amgodiwr';

  @override
  String get adminPlaybackH264Crf => 'CRF amgodio H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF amgodio H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Dull dadgydblethu';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Dyblu\'r gyfradd fframiau wrth ddadgydblethu';

  @override
  String get adminPlaybackAudioSection => 'Sain';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'Galluogi amgodio VBR ar gyfer sain';

  @override
  String get adminPlaybackDownmixBoost => 'Hwb cymysgu sain i lawr';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algorithm cymysgu stereo i lawr';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Uchafswm maint y ciw muxio';

  @override
  String get adminPlaybackAutoOption => 'Awto';

  @override
  String get adminPlaybackEncoding => 'Amgodio';

  @override
  String get adminPlaybackEncodingThreads => 'Edau amgodio';

  @override
  String get adminPlaybackFallbackFont => 'Galluogi ffont wrth gefn';

  @override
  String get adminPlaybackFallbackFontPath => 'Llwybr ffont wrth gefn';

  @override
  String get adminPlaybackStreaming => 'Ffrydio';

  @override
  String get adminResumeVideo => 'Fideo';

  @override
  String get adminResumeAudiobooks => 'Llyfrau llafar';

  @override
  String get adminResumeMinAudiobookPct =>
      'Isafswm canran ailddechrau llyfrau sain';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Uchafswm canran ailddechrau llyfrau sain';

  @override
  String get adminStreamingBitrateLimit =>
      'Terfyn cyfradd didau cleient o bell (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Gadael yn wag neu 0 am anghyfyngedig';

  @override
  String get adminTrickplayHwAccel => 'Galluogi cyflymiad caledwedd';

  @override
  String get adminTrickplayHwEncoding => 'Galluogi amgodio caledwedd';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Galluogi echdynnu ffrâm allweddol yn unig';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'Cywirdeb cyflymach ond is';

  @override
  String get adminTrickplayNonBlocking => 'Di-rwystro';

  @override
  String get adminTrickplayBlocking => 'Blocio';

  @override
  String get adminTrickplayPriorityHigh => 'Uchel';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Uwchben Normal';

  @override
  String get adminTrickplayPriorityNormal => 'Arferol';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Islaw Normal';

  @override
  String get adminTrickplayPriorityIdle => 'Segur';

  @override
  String get adminTrickplayImageSettings => 'Gosodiadau Delwedd';

  @override
  String get adminTrickplayInterval => 'cyfwng (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Pa mor aml i ddal fframiau';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Lled picsel wedi\'u gwahanu gan goma (e.e. 320)';

  @override
  String get adminTrickplayQuality => 'Ansawdd';

  @override
  String get adminTrickplayQScale => 'Graddfa ansawdd';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Gwerthoedd is = ansawdd gwell, ffeiliau mwy';

  @override
  String get adminTrickplayJpegQuality => 'Ansawdd JPEG';

  @override
  String get adminTrickplayProcessing => 'Prosesu';

  @override
  String get adminTasksEmpty =>
      'Ni chanfuwyd unrhyw dasgau wedi\'u hamserlennu';

  @override
  String get adminTasksNoFilterMatch =>
      'Nid oes unrhyw dasgau yn cyfateb i\'r hidlydd cyfredol';

  @override
  String get adminTaskCancelling => 'Wrthi\'n canslo…';

  @override
  String get adminTaskRunning => 'Yn rhedeg…';

  @override
  String get adminTaskNeverRun => 'Peidiwch byth â rhedeg';

  @override
  String get adminTaskStop => 'Stopio';

  @override
  String get adminRunningTasks => 'Tasgau\'n Rhedeg';

  @override
  String get adminTaskRun => 'Rhedeg';

  @override
  String get adminTaskDetailLastExecution => 'Dienyddiad Diweddaf';

  @override
  String get adminTaskDetailStarted => 'Dechreuwyd';

  @override
  String get adminTaskDetailEnded => 'Wedi dod i ben';

  @override
  String get adminTaskDetailDuration => 'Hyd';

  @override
  String get adminTaskDetailErrorLabel => 'Gwall:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Bob dydd yn $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Pob $day yn $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Pob $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'Wrth gychwyn cais';

  @override
  String get adminTaskTriggerTypeDaily => 'Dyddiol';

  @override
  String get adminTaskTriggerTypeWeekly => 'Wythnosol';

  @override
  String get adminTaskTriggerTypeInterval => 'Ar egwyl';

  @override
  String get adminTaskTriggerIntervalLabel => 'Cyfwng';

  @override
  String get adminTaskTriggerEveryHour => 'Bob awr';

  @override
  String get adminTaskTriggerEvery6Hours => 'Bob 6 awr';

  @override
  String get adminTaskTriggerEvery12Hours => 'Bob 12 awr';

  @override
  String get adminTaskTriggerEvery24Hours => 'Bob 24 awr';

  @override
  String get adminTaskTriggerEvery2Days => 'Bob 2 ddiwrnod';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count awr',
      zero: '$count o oriau',
      one: '1 awr',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Amser';

  @override
  String get adminTaskTriggerNoLimit => 'Dim terfyn';

  @override
  String get adminActivityJustNow => 'Dim ond nawr';

  @override
  String get adminActivityLastHour => 'Awr olaf';

  @override
  String get adminActivityToday => 'Heddiw';

  @override
  String get adminActivityYesterday => 'Ddoe';

  @override
  String get adminActivityOlder => 'Hynach';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d yn ôl';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h yn ôl';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}m yn ôl';
  }

  @override
  String get adminActivityNow => 'yn awr';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '${hours}h';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '${days}d';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Ffurfweddu cynhyrchu delwedd trickplay ar gyfer ceisio rhagolwg mân-luniau.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Porthladd HTTPS cyhoeddus';

  @override
  String get adminNetworkingBaseUrl => 'URL sylfaen';

  @override
  String get adminNetworkingBaseUrlHint => 'e.e. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Porth HTTP cyhoeddus';

  @override
  String get adminNetworkingRequireHttps => 'Mynnu HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Ailgyfeirio pob cais o bell i HTTPS. Nid yw\'n cael unrhyw effaith os nad oes gan y gweinydd dystysgrif ddilys.';

  @override
  String get adminNetworkingCertPassword => 'Cyfrinair y dystysgrif';

  @override
  String get adminNetworkingIpSettings => 'Gosodiadau IP';

  @override
  String get adminNetworkingEnableIpv4 => 'Galluogi IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Galluogi IPv6';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Galluogi mapio pyrth yn awtomatig';

  @override
  String get adminNetworkingLocalSubnets => 'Rhwydweithiau LAN';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Rhestr o gyfeiriadau IP neu is-rwydweithiau CIDR, wedi\'u gwahanu gan gomas neu linellau, sy\'n cael eu trin fel rhai ar y rhwydwaith lleol.';

  @override
  String get adminNetworkingPublishedUris => 'URIau gweinydd cyhoeddedig';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Mapio is-rwydwaith neu gyfeiriad i URL cyhoeddedig, e.e. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Llwybr tystysgrif';

  @override
  String get adminNetworkingRemoteIpFilter => 'Hidlo IP o Bell';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Hidlydd IP o bell';

  @override
  String get adminPlaybackVaapiDevice => 'dyfais VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = awtomatig';

  @override
  String get adminPlaybackTranscodeTempPath => 'Trawsgodio llwybr dros dro';

  @override
  String get adminPlaybackSegmentDeletion => 'Caniatáu dileu segment';

  @override
  String get adminPlaybackSegmentKeep => 'Cadw segment (eiliadau)';

  @override
  String get adminPlaybackThrottleBuffering => 'Byffro throttle';

  @override
  String get adminPlaybackThrottleDelay => 'Oedi cyn cyfyngu (eiliadau)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Caniatáu echdynnu isdeitlau ar y pryd';

  @override
  String get adminResumeMinPct => 'Isafswm canran ailddechrau';

  @override
  String get adminResumeMinPctSubtitle =>
      'Rhaid chwarae cynnwys y tu hwnt i\'r ganran hon i arbed cynnydd';

  @override
  String get adminResumeMaxPct => 'Canran ailddechrau uchaf';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Ystyrir bod y cynnwys wedi\'i chwarae\'n llawn ar ôl y ganran hon';

  @override
  String get adminResumeMinDuration => 'Hyd ailddechrau lleiaf (eiliadau)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Ni ellir ailgodi eitemau sy\'n fyrrach na hyn';

  @override
  String get adminTrickplayScanBehavior => 'Sganio ymddygiad';

  @override
  String get adminTrickplayProcessPriority => 'Blaenoriaeth proses';

  @override
  String get adminTrickplayTileWidth => 'Lled teils';

  @override
  String get adminTrickplayTileHeight => 'Uchder teils';

  @override
  String get adminTrickplayProcessThreads => 'edafedd proses';

  @override
  String get adminTrickplayWidthResolutions => 'Datrysiadau lled';

  @override
  String get adminMetadataDefault => 'Diofyn';

  @override
  String get adminMetadataContentTypeUpdated =>
      'Math o gynnwys wedi\'i ddiweddaru';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Wedi methu diweddaru\'r math o gynnwys: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Trothwy ymateb araf (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Galluogi rhybuddion ymateb araf';

  @override
  String get adminGeneralQuickConnect => 'Galluogi Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Gweinydd';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Llwybrau';

  @override
  String get adminGeneralSectionPerformance => 'Perfformiad';

  @override
  String get adminGeneralCachePath => 'Llwybr storfa';

  @override
  String get adminGeneralMetadataPath => 'Llwybr metadata';

  @override
  String get adminGeneralServerName => 'Enw gweinydd';

  @override
  String get adminGeneralDisplayLanguage => 'Iaith ddangos ddewisol';

  @override
  String get adminSettingsLoadFailed => 'Wedi methu llwytho gosodiadau';

  @override
  String get adminDiscover => 'Darganfod';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Wedi methu diweddaru mapiau: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Terfyn amser: $duration';
  }

  @override
  String get folders => 'Ffolderi';

  @override
  String get libraries => 'Llyfrgelloedd';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'Analluogwyd SyncPlay';

  @override
  String get syncPlayDisabledMessage =>
      'Galluogi SyncPlay mewn Gosodiadau i ddefnyddio chwarae cydamserol.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Gweinydd heb ei gefnogi';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'Mae angen gweinydd Jellyfin ar SyncPlay. Nid yw\'r gweinydd presennol yn ei gefnogi.';

  @override
  String get syncPlayGroupFallbackName => 'Grŵp SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'Grŵp SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# cyfranogwr',
      many: '# chyfranogwr',
      few: '# chyfranogwr',
      two: '# gyfranogwr',
      zero: '# o gyfranogwyr',
      one: '# cyfranogwr',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Anwybyddu aros';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Peidiwch â dal y grŵp i fyny tra bod y ddyfais hon yn clustogi';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Parhau yn lleol heb aros am aelodau araf';

  @override
  String get syncPlayRepeat => 'Ailadrodd';

  @override
  String get syncPlayRepeatOne => 'Un';

  @override
  String get syncPlayShuffleModeShuffled => 'Wedi\'i gymysgu';

  @override
  String get syncPlayShuffleModeSorted => 'Wedi\'i drefnu';

  @override
  String get syncPlaySyncCurrentQueue => 'Cysoni ciw chwarae cyfredol';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Gosodwch yr hyn sy\'n chwarae\'n lleol yn lle\'r ciw grŵp';

  @override
  String get syncPlayLeaveGroup => 'Gadael y grŵp';

  @override
  String get syncPlayGroupQueue => 'Ciw grŵp';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Eitem $index';
  }

  @override
  String get syncPlayPlayNow => 'Chwarae nawr';

  @override
  String get syncPlayCreateNewGroup => 'Creu grŵp newydd';

  @override
  String get syncPlayGroupName => 'Enw grŵp';

  @override
  String get syncPlayDefaultGroupName => 'Fy Ngrŵp SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Creu grŵp';

  @override
  String get syncPlayAvailableGroups => 'Grwpiau sydd ar gael';

  @override
  String get syncPlayNoGroupsAvailable => 'Dim grwpiau ar gael';

  @override
  String get syncPlayJoinGroupQuestion => 'Ymuno â grŵp SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Mae\'n bosibl y bydd ymuno â grŵp SyncPlay yn disodli eich ciw chwarae presennol. Parhau?';

  @override
  String get syncPlayJoin => 'Ymuno';

  @override
  String get syncPlayStateIdle => 'Segur';

  @override
  String get syncPlayStateWaiting => 'Aros';

  @override
  String get syncPlayStatePaused => 'Wedi seibio';

  @override
  String get syncPlayStatePlaying => 'Chwarae';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return 'Ymunodd $userName â grŵp SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return 'Gadawodd $userName grŵp SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Gwrthodwyd mynediad SyncPlay';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Nid oes gennych fynediad i un neu fwy o eitemau yn y grŵp SyncPlay hwn. Gofynnwch i berchennog y grŵp wirio caniatadau llyfrgell neu ddewis ciw gwahanol.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Wrthi\'n cysoni chwarae yn ôl i $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Nid yw chwiliad llais ar gael.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Ni ddechreuodd y fideo hwn';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Ni ddechreuodd y fideo Dolby Vision hwn ar y ddyfais hon. Rhoi cynnig arall arni gyda fersiwn wedi\'i gwneud ar gyfer y ddyfais hon?';

  @override
  String get retryWithTranscode => 'Chwarae fersiwn gydnaws';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Heb ei Gefnogi';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Ni all y ddyfais hon ddangos Dolby Vision yn uniongyrchol. Chwaraewch ef yn HDR10 yn lle hynny, neu chwaraewch fersiwn wedi\'i gwneud ar gyfer y ddyfais hon.';

  @override
  String get rememberMyChoice => 'Cofiwch fy newis';

  @override
  String get playHdr10Fallback => 'Chwarae HDR10 wrth gefn';

  @override
  String get requestTranscode => 'Chwarae fersiwn gydnaws';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# rhes wedi\'u darganfod',
      two: '# res wedi\'u darganfod',
      zero: '# o resi wedi\'u darganfod',
      one: '# rhes wedi\'i darganfod',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Gwel Pawb';

  @override
  String get noItems => 'Dim eitemau';

  @override
  String get switchUser => 'Newid Defnyddiwr';

  @override
  String get remoteControl => 'Rheolaeth Anghysbell';

  @override
  String get mediaBarLoading => 'Wrthi\'n llwytho bar cyfryngau…';

  @override
  String get mediaBarError => 'Methodd bar cyfryngau llwytho';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Wedi\'i gysylltu â\'r rhyngrwyd, ond nid yw\'r gweinydd presennol ar gael.';

  @override
  String get offlineNoInternet =>
      'Rydych chi all-lein. Dim ond cynnwys wedi\'i lawrlwytho sydd ar gael.';

  @override
  String get offlineFileNotAvailable => 'Ffeil ddim ar gael';

  @override
  String get offlineSwitchServer => 'Newid Gweinydd';

  @override
  String get offlineSavedMedia => 'Cyfryngau wedi\'u Cadw';

  @override
  String get offlineBannerTitle => 'Rydych chi all-lein';

  @override
  String get offlineBannerSubtitle => 'Yn dangos eich lawrlwythiadau';

  @override
  String get offlineBannerAction => 'Lawrlwythiadau';

  @override
  String get serverUnreachableBannerTitle => 'Methu cyrraedd eich gweinydd';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Yn chwarae o\'ch lawrlwythiadau nes iddo ddod yn ôl';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => '_ARB_TERM_0__';

  @override
  String get castRemotePlayback => 'Chwarae o Bell';

  @override
  String castControlFailed(String error) {
    return 'Methodd rheolaeth cast: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Rheolaethau';
  }

  @override
  String get castDeviceVolume => 'Cyfrol Dyfais';

  @override
  String get castVolumeUnavailable => 'Ddim ar gael';

  @override
  String castStopKind(String kind) {
    return 'Stopiwch $kind';
  }

  @override
  String get audioLabel => 'Sain';

  @override
  String get subtitlesLabel => 'Isdeitlau';

  @override
  String get pinConfirmTitle => 'Cadarnhau PIN';

  @override
  String get pinSetTitle => 'Gosod PIN';

  @override
  String get pinEnterTitle => 'Rhowch PIN';

  @override
  String get pinReenterToConfirm => 'Rhowch eich PIN eto i gadarnhau';

  @override
  String pinEnterNDigit(int length) {
    return 'Rhowch PIN $length-digid';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Rhowch eich PIN $length-digid';
  }

  @override
  String get pinIncorrect => 'PIN anghywir';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'Nid yw PINs yn cyfateb';

  @override
  String get pinForgot => 'Wedi anghofio PIN?';

  @override
  String get pinClear => 'Clirio';

  @override
  String get pinBackspace => 'Gofod cefn';

  @override
  String get quickConnectAuthorized => 'Awdurdodwyd y cais Quick Connect.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Mae cod Quick Connect yn annilys neu wedi dod i ben.';

  @override
  String get quickConnectNotSupported =>
      'Nid yw Quick Connect yn cael ei gefnogi ar y gweinydd hwn.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Wedi methu ag awdurdodi cod Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Mae Quick Connect wedi\'i analluogi ar y gweinydd hwn.';

  @override
  String get quickConnectForbidden =>
      'Ni all eich cyfrif awdurdodi\'r cais Quick Connect hwn.';

  @override
  String get quickConnectNotFound =>
      'Ni chanfuwyd cod Quick Connect. Rhowch gynnig ar god newydd.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Methodd Quick Connect: $message';
  }

  @override
  String get quickConnectEnterCode => 'Rhowch god';

  @override
  String get quickConnectAuthorize => 'Awdurdodi';

  @override
  String remoteCommandFailed(String error) {
    return 'Methodd y gorchymyn: $error';
  }

  @override
  String get remoteControlTitle => 'Rheolaeth Anghysbell';

  @override
  String get remoteFailedToLoadSessions => 'Wedi methu llwytho sesiynau';

  @override
  String get remoteNoSessions => 'Dim sesiynau y gellir eu rheoli';

  @override
  String get remoteStartPlayback => 'Dechreuwch chwarae ar ddyfais arall';

  @override
  String get unknownUser => 'Anhysbys';

  @override
  String get unknownItem => 'Anhysbys';

  @override
  String get remoteNothingPlaying => 'Dim byd yn chwarae ar y sesiwn yma';

  @override
  String get castingStarted => 'Dechreuodd y castio ar ddyfais a ddewiswyd';

  @override
  String castingFailed(String error) {
    return 'Wedi methu dechrau castio: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices => 'Dim dyfeisiau chwarae o bell ar gael.';

  @override
  String get noRemoteDevicesIos =>
      'Dim dyfeisiau chwarae o bell ar gael.\n\nAr iOS, efallai na fydd targedau AirPlay ar gael yn yr efelychydd.';

  @override
  String get trackActionPlayNext => 'Chwarae Nesaf';

  @override
  String get trackActionAddToQueue => 'Ychwanegu at Ciw';

  @override
  String get trackActionAddToPlaylist => 'Ychwanegu at y Rhestr Chwarae';

  @override
  String get trackActionCancelDownload => 'Canslo Lawrlwytho';

  @override
  String get trackActionDeleteFromPlaylist => 'Dileu o\'r Rhestr Chwarae';

  @override
  String get trackActionMoveUp => 'Symud i Fyny';

  @override
  String get trackActionMoveDown => 'Symud i Lawr';

  @override
  String get trackActionRemoveFromFavorites => 'Tynnu o Ffefrynnau';

  @override
  String get trackActionAddToFavorites => 'Ychwanegu at Ffefrynnau';

  @override
  String get trackActionGoToAlbum => 'Ewch i Albwm';

  @override
  String get trackActionGoToArtist => 'Ewch i Artist';

  @override
  String trackActionDownloading(String name) {
    return 'Wrthi\'n llwytho i lawr $name…';
  }

  @override
  String get trackActionDeletedFile => 'Ffeil wedi\'i lawrlwytho wedi\'i dileu';

  @override
  String get trackActionDeleteFileFailed =>
      'Methu dileu ffeil wedi\'i lawrlwytho';

  @override
  String get shuffleBy => 'Shuffle Erbyn';

  @override
  String get shuffleSelectLibrary => 'Dewiswch Llyfrgell';

  @override
  String get shuffleSelectGenre => 'Dewiswch Genre';

  @override
  String get shuffleLibrary => 'Llyfrgell';

  @override
  String get shuffleGenre => 'Genre';

  @override
  String get shuffleNoLibraries => 'Dim llyfrgelloedd cydnaws ar gael.';

  @override
  String get shuffleNoGenres =>
      'Ni chanfuwyd genres ar gyfer y modd siffrwd hwn.';

  @override
  String get posterDisplayTitle => 'Arddangos';

  @override
  String get posterImageType => 'Math o Ddelwedd';

  @override
  String get imageTypePoster => 'Poster';

  @override
  String get imageTypeThumbnail => 'Mân-lun';

  @override
  String get imageTypeBanner => 'Baner';

  @override
  String get playlistAddFailed => 'Wedi methu ag ychwanegu at y rhestr chwarae';

  @override
  String get playlistCreateFailed => 'Wedi methu creu rhestr chwarae';

  @override
  String get playlistNew => 'Rhestr Chwarae Newydd';

  @override
  String get playlistCreate => 'Creu';

  @override
  String get playlistCreateNew => 'Creu Rhestr Chwarae Newydd';

  @override
  String get playlistNoneFound => 'Heb ganfod rhestri chwarae';

  @override
  String get addToPlaylist => 'Ychwanegu at y Rhestr Chwarae';

  @override
  String get lyricsNotAvailable => 'Dim geiriau ar gael';

  @override
  String get upNext => 'Up Nesaf';

  @override
  String get playNext => 'Chwarae Nesaf';

  @override
  String get stillWatchingContent =>
      'Mae chwarae wedi\'i oedi. Ydych chi\'n dal i wylio?';

  @override
  String get stillWatchingStop => 'Stopio';

  @override
  String get stillWatchingContinue => 'Parhewch';

  @override
  String skipSegment(String segment) {
    return 'Hepiwch $segment';
  }

  @override
  String get liveTv => 'Teledu byw';

  @override
  String get continueWatchingAndNextUp => 'Parhewch i Gwylio a Nesaf';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Lawrlwytho $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Lawrlwytho $fileName';
  }

  @override
  String get nextEpisode => 'Pennod nesaf';

  @override
  String get moreFromThisSeason => 'Mwy o\'r Tymor Hwn';

  @override
  String get playerTooltipPlaybackSpeed => 'Cyflymder chwarae';

  @override
  String get playerTooltipCastControls => 'Rheolaethau cast';

  @override
  String get playerTooltipPlaybackQuality => 'Cyfradd didau';

  @override
  String get playerTooltipEnterFullscreen => 'Rhowch sgrin lawn';

  @override
  String get playerTooltipExitFullscreen => 'Gadael sgrin lawn';

  @override
  String get playerTooltipFloatOnTop => 'Arnofio ar ei ben';

  @override
  String get playerTooltipExitFloatOnTop => 'Analluogi fflôt ar ei ben';

  @override
  String get playerTooltipLockLandscape => 'Tirwedd clo';

  @override
  String get playerTooltipUnlockOrientation => 'Caniatáu cylchdroi';

  @override
  String get playerTooltipPrevious => 'Blaenorol';

  @override
  String get playerTooltipSeekBack => 'Ceisio yn ôl';

  @override
  String get playerTooltipSeekForward => 'Ceisio ymlaen';

  @override
  String get contextMenuMarkWatched => 'Marciwch fel y\'i Gwyliwyd';

  @override
  String get contextMenuMarkUnwatched => 'Marciwch fel Heb ei wylio';

  @override
  String get contextMenuAddToFavorites => 'Ychwanegu at Ffefrynnau';

  @override
  String get contextMenuRemoveFromFavorites => 'Tynnu o Ffefrynnau';

  @override
  String get contextMenuGoToSeries => 'Ewch i Gyfres';

  @override
  String get contextMenuHideFromContinueWatching => 'Cuddio o Parhewch i Wylio';

  @override
  String get contextMenuHideFromNextUp => 'Cuddio o Nesaf';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Ychwanegu at Gasgliad';

  @override
  String get settingsAdministrationSubtitle =>
      'Cyrchwch banel gweinyddu\'r gweinydd';

  @override
  String get settingsAccountSecurity => 'Cyfrif a Diogelwch';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Dilysu, cod PIN, a rheolaethau rhieni';

  @override
  String get settingsPersonalization => 'Personoli';

  @override
  String get settingsPersonalizationSubtitle =>
      'Thema, llywio, rhesi cartref, a gwelededd llyfrgell';

  @override
  String get settingsDynamicContent => 'Cynnwys Dynamig';

  @override
  String get settingsDynamicContentSubtitle =>
      'Bar Cyfryngau a throshaenau gweledol';

  @override
  String get settingsPlaybackSyncplay => 'Chwarae a SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Gosodiadau sain/fideo, isdeitlau, lawrlwythiadau, a rheolyddion SyncPlay';

  @override
  String get settingsIntegrationsSubtitle =>
      'Cysoni gosodiadau, Darganfod, graddfeydd, a mwy';

  @override
  String get settingsAboutSubtitle =>
      'Fersiwn ap, gwybodaeth gyfreithiol, a chredydau';

  @override
  String get settingsAuthenticationSection => 'AWDURDOD';

  @override
  String get settingsSortServersBy => 'Trefnu Gweinyddwyr Yn ôl';

  @override
  String get settingsLastUsed => 'Defnyddiwyd ddiwethaf';

  @override
  String get settingsAlphabetical => 'Yn nhrefn yr wyddor';

  @override
  String get settingsConnectionSection => 'CYSYLLTIAD';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Caniatáu tystysgrifau hunanlofnodedig';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Ymddiried mewn gweinyddion sy\'n defnyddio tystysgrifau TLS hunanlofnodedig neu rai o CA preifat. Galluogwch hyn ar gyfer gweinyddion rydych chi\'n eu rheoli yn unig. Mae hyn yn analluogi dilysu tystysgrifau ar gyfer pob cysylltiad.';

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
  String get settingsPrivacyAndSafetySection => 'PREIFATRWYDD A DIOGELWCH';

  @override
  String get settingsBlockedRatings => 'Graddfeydd wedi\'u Rhwystro';

  @override
  String get settingsGeneralStyle => 'Arddull Cyffredinol';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Acenion thema, cefndir, dangosyddion gwylio, a cherddoriaeth thema';

  @override
  String get settingsDetailsScreen => 'Sgrin Fanylion';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Arddull, pylu\'r cefndir, ac ymddygiad tabiau';

  @override
  String get settingsHomePage => 'Tudalen Gartref';

  @override
  String get settingsHomePageSubtitle =>
      'Adrannau, mathau o ddelweddau, troshaenau, a rhagolygon cyfryngau';

  @override
  String get settingsLibrariesSubtitle =>
      'Gwelededd llyfrgell, golwg ffolder, ac ymddygiad aml-weinydd';

  @override
  String get settingsTwentyFourHourClock => 'Cloc 24-Awr';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Defnyddiwch fformatio amser 24 awr lle bynnag y dangosir y cloc';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Dangoswch y botwm siffrwd yn y bar llywio';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Dangoswch y botwm genres yn y bar llywio';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Dangoswch y botwm ffefrynnau yn y bar llywio';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Dangoswch y botwm llyfrgelloedd yn y bar llywio';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Dangos y botwm Darganfod yn y bar llywio';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Dangos labeli testun yn y bar llywio uchaf bob amser';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Toglo gwelededd tudalen gartref fesul llyfrgell. Ailgychwyn Moon TV i newidiadau ddod i rym.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Bar Cyfryngau a Rhagolygon Lleol';

  @override
  String get settingsVisualOverlays => 'Troshaenau Gweledol';

  @override
  String get settingsSeasonalSurprise => 'Syndod Tymhorol';

  @override
  String get settingsMetadataAndRatings => 'Metadata a Graddfeydd';

  @override
  String get settingsPluginScreenDescription =>
      'Mae Moonbase yn pweru integreiddiadau ochr y gweinydd gan gynnwys ffynonellau graddio ychwanegol, ceisiadau Darganfod, a dewisiadau wedi\'u cysoni.';

  @override
  String get settingsOfflineDownloads => 'Lawrlwythiadau All-lein';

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
  String get settingsHigh => 'Uchel';

  @override
  String get settingsLow => 'Isel';

  @override
  String get settingsCustomPath => 'Llwybr Personol';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Rhowch lwybr ffolder lawrlwytho';

  @override
  String get settingsConcurrentDownloads => 'Lawrlwythiadau Cydamserol';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Uchafswm nifer yr eitemau i\'w llwytho i lawr ar unwaith.';

  @override
  String get settingsAppInfo => 'GWYBODAETH APP';

  @override
  String get settingsJoinDiscord => 'Ymunwch â Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Sgwrsio gyda\'r gymuned';

  @override
  String get settingsJoinTheDiscord => 'Ymunwch â\'r Discord';

  @override
  String get settingsSupportMoonfin => 'Cefnogwch Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle => 'Rhowch goffi i\'r datblygwr';

  @override
  String get settingsLegal => 'CYFREITHIOL';

  @override
  String get settingsLicenses => 'Trwyddedau';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Hysbysiadau trwydded ffynhonnell agored';

  @override
  String get settingsPrivacyPolicy => 'Polisi Preifatrwydd';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Sut mae Moon TV yn trin eich data';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Gwiriwch am Ddiweddariadau';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Gwiriwch am y datganiad Moon TV diweddaraf';

  @override
  String get settingsPoweredByFlutter => 'Wedi\'i bweru gan Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# hysbysiad trwydded',
      zero: '# o hysbysiadau trwydded',
      one: '# hysbysiad trwydded',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Cymysgwch Hidlydd Math Cynnwys';

  @override
  String get settingsVideoPlaybackPreferences => 'Dewisiadau Chwarae Fideo';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Peiriant fideo craidd a gosodiadau ansawdd ffrydio';

  @override
  String get settingsAudioPreferences => 'Dewisiadau Sain';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Traciau sain, prosesu, ac opsiynau pasio drwodd';

  @override
  String get settingsAutomationAndQueue => 'Awtomeiddio & Ciw';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Chwarae a dilyniannu awtomataidd';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Dadlwythwch ansawdd, terfynau storio, a maint y ciw';

  @override
  String get settingsSyncplaySubtitle =>
      'Rhesymeg cydamseru ar gyfer sesiynau grŵp';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Nodweddion chwaraewr arbenigol. Defnyddiwch yn ofalus, oherwydd gall rhai opsiynau achosi problemau chwarae';

  @override
  String get settingsSkipIntrosAndOutros => 'Hepgor Intros a Outros?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Cyfrif i Lawr Segment Cyfryngau';

  @override
  String get settingsProgressBar => 'Bar Cynnydd';

  @override
  String get settingsTimer => 'Amserydd';

  @override
  String get settingsBoth => 'Y ddau';

  @override
  String get settingsNone => 'Dim';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Defnyddiwr Prydlon';

  @override
  String get settingsSkip => 'Sgipio';

  @override
  String get settingsDoNothing => 'Gwneud Dim';

  @override
  String get settingsMaxBitrateDescription =>
      'Capio\'r gyfradd didau ffrydio. Bydd unrhyw beth uwchlaw hynny\'n cael ei drosi i ffitio.';

  @override
  String get settingsMaxResolutionDescription =>
      'Cyfyngu ar y cydraniad mwyaf y bydd y chwaraewr yn gofyn amdano. Bydd unrhyw beth â chydraniad uwch yn cael ei drosi i lawr iddo.';

  @override
  String get settingsPlayerZoomDescription =>
      'Sut y dylid graddio fideo i ffitio\'r sgrin.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Peiriant Chwarae (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Dewiswch yr injan chwarae ddiofyn ar ddyfeisiau Android TV. Mae newidiadau yn berthnasol i\'r sesiwn chwarae nesaf.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (argymhellir)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (etifeddiaeth)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision wrth gefn';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Ymddygiad ar gyfer teitlau Dolby Vision ar ddyfeisiau heb ddatgodio Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Gofynnwch bob tro';

  @override
  String get settingsPreferHdr10Fallback =>
      'Mae\'n well gennyf HDR10 wrth gefn';

  @override
  String get settingsPreferServerTranscode => 'Ffafrio fersiwn gydnaws';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Proffil Dolby Vision 7 Chwarae Uniongyrchol';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Yn rheoli a ddylai ffrydiau haen gwella proffil Dolby Vision 7 gyfeirio chwarae.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Wedi\'i alluogi ar y ddyfais hon';

  @override
  String get settingsDisabledPreferTranscode =>
      'Anabl (mae\'n well gennym drawsgod)';

  @override
  String get settingsResumeRewindDescription =>
      'Wrth ailddechrau chwarae (o Parhau i Gwylio neu dudalen eitem cyfryngau), sawl eiliad y dylid ei hailddirwyn?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Wrth ailddechrau chwarae ar ôl pwyso\'r botwm saib, sawl eiliad y dylid ei ail-ddirwyn?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Sawl eiliad i neidio yn ôl ar ôl pwyso\'r botwm ailddirwyn.';

  @override
  String get settingsOneSecond => '1 eiliad';

  @override
  String get settingsThreeSeconds => '3 eiliad';

  @override
  String get settingsFortyFiveSeconds => '45 eiliad';

  @override
  String get settingsSixtySeconds => '60 eiliad';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Sawl eiliad i neidio ymlaen ar ôl pwyso\'r botwm cyflym ymlaen.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 i ddatgodiwr allanol';

  @override
  String get settingsCinemaMode => 'Modd Sinema';

  @override
  String get settingsCinemaModeSubtitle =>
      'Chwarae trelars/rhaglenni cyn prif nodwedd';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Mae Estynedig yn dangos cerdyn llawn gyda gwaith celf pennod a disgrifiad. Mae lleiafswm yn dangos troshaen cyfrif i lawr cryno. Mae\'r anabl yn cuddio\'r anogwr yn gyfan gwbl.';

  @override
  String get settingsShort => 'Byr';

  @override
  String get settingsLong => 'Hir';

  @override
  String get settingsVeryLong => 'Hir iawn';

  @override
  String get settingsVideoStartDelay => 'Oedi Cychwyn Fideo';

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
  String get settingsLiveTvDirect => 'Teledu Uniongyrchol byw';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Galluogi chwarae uniongyrchol ar gyfer Teledu Byw';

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
  String get settingsOpenGroups => 'Grwpiau Agored';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Creu, ymuno, neu reoli grwpiau SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'Wedi galluogi SyncPlay';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Galluogi nodweddion gwylio grŵp';

  @override
  String get settingsSyncplayButton => 'Botwm SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Dangoswch y botwm SyncPlay ar y bar llywio';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Cywiriad Uwch';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Galluogi rhesymeg cysoni manwl';

  @override
  String get settingsSyncplaySyncCorrection => 'Cywiriad Cysoni';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Addasu chwarae yn awtomatig i aros mewn cydamseriad';

  @override
  String get settingsSyncplaySpeedToSync => 'Cyflymder Cysoni';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Defnyddiwch addasiad cyflymder chwarae i gysoni';

  @override
  String get settingsSyncplaySkipToSync => 'Neidio i Sync';

  @override
  String get settingsSyncplaySkipToSyncSubtitle => 'Defnyddio ceisio cysoni';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Isafswm Oedi Cyflymder';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Oedi Cyflymder Uchaf';

  @override
  String get settingsSyncplaySpeedDuration => 'Cyflymder Hyd';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Oedi Sgipio Lleiaf';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Gwrthbwyso Ychwanegol';

  @override
  String get onNow => 'Ar Nawr';

  @override
  String get collections => 'Casgliadau';

  @override
  String get lastPlayed => 'Chwaraewyd ddiwethaf';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Diweddaraf $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return '$libraryName a Ryddhawyd yn Ddiweddar';
  }

  @override
  String get autoplayNextEpisode => 'Awtochwarae\'r bennod nesaf';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Chwaraewch y bennod nesaf yn awtomatig pan fydd ar gael.';

  @override
  String get skipSilenceTitle => 'Hepgor distawrwydd';

  @override
  String get skipSilenceSubtitle =>
      'Sgipiwch segmentau sain tawel yn awtomatig pan fydd y ffrwd yn eu cefnogi.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Caniatáu effeithiau sain allanol';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Caniatáu i apiau cyfartalwr ac effeithiau (e.e. Wavelet) atodi i sesiynau chwarae Media3.';

  @override
  String get disableTunnelingTitle => 'Analluogi twnelu';

  @override
  String get disableTunnelingSubtitle =>
      'Gorfodi chwarae di-dwnnel. Defnyddiol ar ddyfeisiadau gyda diffyg parhad sain/fideo twnelu.';

  @override
  String get enableTunnelingTitle => 'Galluogi twnelu';

  @override
  String get enableTunnelingSubtitle =>
      'Uwch. Yn llwybro sain a fideo drwy lwybr caledwedd cyplysedig. I ffwrdd yn ddiofyn am ei fod yn achosi i sain/fideo dorri ar rai dyfeisiau.';

  @override
  String get mapDolbyVisionP7Title => 'Mapiwch Dolby Vision proffil 7 i HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Chwarae Dolby Vision proffil 7 ffrwd fel HDR10-compatible HEVC ar ddyfeisiau nad ydynt yn DV.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Defnyddiwch arddulliau is-deitl wedi\'u mewnosod';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Cymhwyso lliwiau, ffontiau a lleoliad sydd wedi\'u hymgorffori yn y trac is-deitl. Analluoga i ddefnyddio eich dewisiadau arddull capsiwn yn lle hynny.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Defnyddiwch feintiau ffontiau is-deitl wedi\'u mewnosod';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Cymhwyso awgrymiadau maint ffont sydd wedi\'u hymgorffori yn y trac is-deitl. Analluogi defnyddio maint yr is-deitl o\'ch dewisiadau arddull.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Dangos Manylion y Cyfrwng';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Dangos manylion yr eitem a ddewiswyd ar frig tudalennau\'r Llyfrgell.';

  @override
  String get hideBackdropsInLibraries => 'Cuddio Cefndiroedd wrth Bori?';

  @override
  String get useDetailedSubHeadings => 'Defnyddiwch Is-benawdau Manwl';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Dangos subrow manwl neu fach iawn ar dudalennau\'r Llyfrgell.';

  @override
  String get savedThemesDeleteDialogTitle => 'Dileu thema sydd wedi\'i chadw?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Tynnu \"$themeName\" o storfa\'r ddyfais hon?';
  }

  @override
  String get themeStore => 'Siop Themâu';

  @override
  String get themeStoreSubtitle => 'Pori a chadw themâu\'r gymuned';

  @override
  String get themeStoreDescription =>
      'Arbedwch thema i\'w defnyddio fel eich themâu eraill sydd wedi\'u harbed.';

  @override
  String get themeStoreEmpty => 'Does dim themâu ar gael ar hyn o bryd.';

  @override
  String get themeStoreLoadFailed =>
      'Methwyd â llwytho\'r Siop Themâu. Gwiriwch eich cysylltiad a rhowch gynnig arall arni.';

  @override
  String get themeStoreSave => 'Cadw';

  @override
  String get themeStoreSaveAndApply => 'Arbed a gosod';

  @override
  String get themeStoreSaved => 'Wedi\'i arbed';

  @override
  String get themeStoreInvalidMessage => 'Methwyd â llwytho\'r thema hon.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Wedi arbed \"$themeName\".';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Wedi dileu \"$themeName\" o\'r ddyfais hon.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Methu dileu \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Themâu wedi\'u cadw';

  @override
  String get savedThemesDescription =>
      'Mae\'r rhain yn themâu wedi\'u llwytho i lawr o\'r gweinydd presennol. Mae dileu yn dileu\'r copi lleol hwn yn unig.';

  @override
  String get savedThemesEmpty =>
      'Ni chanfuwyd unrhyw themâu sydd wedi\'u cadw ar gyfer y gweinydd hwn.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Yn weithredol ar hyn o bryd';
  }

  @override
  String get savedThemesDeleteTooltip => 'Dileu thema sydd wedi\'i chadw';

  @override
  String get savedThemesManageSubtitle =>
      'Rheoli\'r themâu sydd wedi\'u llwytho i lawr i\'r ddyfais hon';

  @override
  String get themeEditor => 'Golygydd Thema';

  @override
  String get themeEditorSubtitle =>
      'Agorwch y Golygydd Thema Moonfin yn eich porwr';

  @override
  String get homeScreen => 'Sgrin Cartref';

  @override
  String get bottomBar => 'Bar Gwaelod';

  @override
  String get homeRowsStyleClassic => 'Clasurol';

  @override
  String get homeRowsStyleModern => 'Modern';

  @override
  String get homeRowsSection => 'Rhesi Cartref';

  @override
  String get homeRowDisplay => 'Dangos y Rhesi Cartref';

  @override
  String get homeRowSections => 'Adrannau\'r Rhesi Cartref';

  @override
  String get homeRowToggles => 'Togls y Rhesi Cartref';

  @override
  String get homeRowTogglesSubtitle =>
      'Galluogi neu analluogi categorïau\'r rhesi cartref sy\'n seiliedig ar lyfrgelloedd';

  @override
  String get homeRowTogglesDescription =>
      'Galluogwch y togls canlynol i ddangos y rhesi yn yr Adrannau Cartref.';

  @override
  String get rowsType => 'Math Rhesi';

  @override
  String get rowsTypeDescription =>
      'Mae Classic yn cadw\'r math o ddelwedd fesul rhes a throshaen gwybodaeth. Mae Modern yn defnyddio rhesi portread-i-gefndir.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Dangos Rhesi Ffefrynnau';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Dangoswch Hoff Ffilmiau, Cyfres, a hoff resi eraill yn yr Adrannau Cartref.';

  @override
  String get favoritesRowSorting => 'Ffefrynnau Didoli Rhes';

  @override
  String get favoritesRowSortingDescription =>
      'Trefnu rhesi Ffefrynnau yn ôl dyddiad a ychwanegwyd, dyddiad rhyddhau, yn nhrefn yr wyddor, a mwy.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Rhesi Casgliadau Arddangos';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Dangos rhesi Casgliadau yn yr Adrannau Cartref.';

  @override
  String get collectionsRowSorting => 'Didoli Rhes Casgliadau';

  @override
  String get collectionsRowSortingDescription =>
      'Trefnu rhesi Casgliadau yn ôl dyddiad a ychwanegwyd, dyddiad rhyddhau, yn nhrefn yr wyddor, a mwy.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Rhesi Genres Arddangos';

  @override
  String get displayGenresRowsSubtitle =>
      'Dangos rhesi Genres yn Adrannau Cartref.';

  @override
  String get genresRowSorting => 'Didoli Rhes Genres';

  @override
  String get genresRowSortingDescription =>
      'Trefnu rhesi Genres yn ôl dyddiad a ychwanegwyd, dyddiad rhyddhau, yn nhrefn yr wyddor, a mwy.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Eitemau Rhes Genres';

  @override
  String get genresRowItemsDescription =>
      'Dangos Ffilmiau, Cyfresi, neu\'r ddau yn rhesi Genres.';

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
  String get displayPlaylistsRows => 'Dangos Rhesi Rhestrau Chwarae';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Dangos rhesi Rhestrau Chwarae yn yr Adrannau Cartref.';

  @override
  String get playlistsRowSorting => 'Trefnu Rhesi\'r Rhestrau Chwarae';

  @override
  String get playlistsRowSortingDescription =>
      'Trefnu rhesi\'r Rhestrau Chwarae yn ôl y dyddiad ychwanegu, y dyddiad rhyddhau, yn nhrefn yr wyddor, a mwy.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Dangos Rhesi Sain';

  @override
  String get displayAudioRowsSubtitle =>
      'Dangos rhesi Sain yn yr Adrannau Cartref.';

  @override
  String get audioRowsSorting => 'Trefnu\'r Rhesi Sain';

  @override
  String get audioRowsSortingDescription =>
      'Trefnu rhesi Sain yn ôl y dyddiad ychwanegu, y dyddiad rhyddhau, yn nhrefn yr wyddor, a mwy.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Rhestrau Chwarae Sain';

  @override
  String get appearance => 'Gwedd';

  @override
  String get layout => 'Cynllun';

  @override
  String get theme => 'Thema';

  @override
  String get keyboard => 'Bysellfwrdd';

  @override
  String get navButtons => 'Botymau';

  @override
  String get rendering => 'Rendro';

  @override
  String get mpvConfiguration => 'Ffurfweddiad MPV';

  @override
  String get cardSize => 'Maint Cerdyn';

  @override
  String get externalPlayerApp => 'Ap chwaraewr allanol';

  @override
  String get externalPlayerAppDescription =>
      'Gosodwch chwaraewr allanol i alluogi\'r opsiwn chwarae gwasg-hir';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Dangos dewisydd ap pan fydd chwarae yn dechrau.';

  @override
  String get loadingInstalledPlayers =>
      'Wrthi\'n llwytho chwaraewyr sydd wedi\'u gosod…';

  @override
  String get connection => 'Cysylltiad';

  @override
  String get audioTranscodeTarget => 'Targed Trawsnewid Sain';

  @override
  String get passthrough => 'Trosglwyddo';

  @override
  String get supportedOnThisDevice => 'Cefnogir ar y ddyfais hon';

  @override
  String get notSupportedOnThisDevice => 'Heb ei gefnogi ar y ddyfais hon';

  @override
  String get mediaPlayerBehavior => 'Ymddygiad Chwaraewr Cyfryngau';

  @override
  String get playbackEnhancements => 'Gwelliannau Chwarae';

  @override
  String get alwaysOn => 'Bob amser ymlaen.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Disodli Skip Outro gyda Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Dangoswch y troshaen Next Up yn lle\'r botwm Skip Outro.';

  @override
  String get playerRouting => 'Llwybro Chwaraewr';

  @override
  String get preferSoftwareDecoders => 'Gwell datgodyddion meddalwedd';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Defnyddiwch FFmpeg (sain) a libgav1 (AV1) cyn datgodyddion caledwedd. Analluoga os yw passthrough sain HDMI yn torri.';

  @override
  String get useExternalPlayer => 'Defnyddiwch chwaraewr allanol';

  @override
  String get useExternalPlayerSubtitle =>
      'Agorwch chwarae fideo yn eich ap allanol dethol ar Android TV.';

  @override
  String get automaticQueuing => 'Ciwio Awtomatig';

  @override
  String get preferSdhSubtitles => 'Gwell isdeitlau SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Blaenoriaethu traciau is-deitl SDH/CC wrth ddewis yn awtomatig.';

  @override
  String get webDiagnostics => 'Diagnosteg gwe';

  @override
  String get webDiagnosticsTitle => 'Moon TV Diagnosteg Gwe';

  @override
  String get webDiagnosticsIntro =>
      'Defnyddiwch y dudalen hon i wneud diagnosis o broblemau cysylltedd porwr (CORS, cynnwys cymysg, a gosodiadau darganfod).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Canfod Methiant Cynnwys Cymysg';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Wedi canfod CORS/Methiant Rhag Hedfan';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Canfu Moon TV dudalen HTTPS yn ceisio galw URL gweinydd HTTP. Mae porwyr yn rhwystro\'r cais hwn cyn iddo gyrraedd eich gweinydd.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Canfu Moon TV fethiant cais ar lefel porwr a achosir yn aml gan fod penawdau CORS neu rag-hedfan ar goll ar y gweinydd cyfryngau.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL targed: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Manylion: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Cyd-destun Amser Rhedeg Presennol';

  @override
  String get webDiagnosticsOrigin => 'Tarddiad';

  @override
  String get webDiagnosticsScheme => 'Cynllun';

  @override
  String get webDiagnosticsPluginMode => 'Modd Ategyn';

  @override
  String get webDiagnosticsWebRtcScan => 'Sgan WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL Gweinydd dan Orfod';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL Gweinydd Diofyn';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL Dirprwy Darganfod';

  @override
  String get notConfigured => 'heb ei ffurfweddu';

  @override
  String get webDiagnosticsMixedContent => 'Cynnwys Cymysg';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Mae\'r dudalen hon wedi\'i llwytho dros HTTPS, ond mae un neu fwy o URLau wedi\'u ffurfweddu yn HTTP. Mae porwyr yn rhwystro tudalennau HTTPS rhag galw APIs HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Trwsio: gwasanaethwch eich gweinydd cyfryngau neu bwynt terfyn dirprwy trwy HTTPS, neu llwythwch Moon TV dros HTTP ar rwydweithiau lleol dibynadwy yn unig.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Dim ffurfweddiad cynnwys cymysg amlwg wedi\'i ganfod o\'r gosodiadau amser rhedeg cyfredol.';

  @override
  String get webDiagnosticsCorsChecklist => 'Rhestr Wirio CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Caniatáu tarddiad y porwr yn Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Cynnwys Awdurdodi, X-Emby-Authorization, a X-Emby-Token yn Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Amrediad Cynnwys-Ystod a Derbyn-Ystod ar gyfer ffrydio a cheisio ymddygiad.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Dychwelwch 204 i geisiadau rhag-hedfan OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Darn Pennawd Enghreifftiol (arddull nginx)';

  @override
  String get note => 'Nodyn';

  @override
  String get webDiagnosticsNonWebNote =>
      'Mae\'r llwybr diagnosteg hwn wedi\'i fwriadu ar gyfer adeiladu gwe. Os ydych chi\'n gweld hwn ar lwyfan arall, efallai na fydd y gwiriadau hyn yn berthnasol.';

  @override
  String get backToServerSelect => 'Yn ôl i Dewis Gweinydd';

  @override
  String get signOutAllUsers => 'Allgofnodi Pob Defnyddiwr';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Gwrthodir caniatâd meicroffon yn barhaol. Ei alluogi mewn gosodiadau system.';

  @override
  String get voiceSearchPermissionRequired =>
      'Mae angen caniatâd meicroffon ar gyfer chwiliad llais.';

  @override
  String get voiceSearchNoMatch => 'Heb ddal hynny. Ceisiwch eto.';

  @override
  String get voiceSearchNoSpeechDetected => 'Dim lleferydd wedi\'i ganfod.';

  @override
  String get voiceSearchMicrophoneError => 'Gwall meicroffon.';

  @override
  String get voiceSearchNeedsInternet =>
      'Mae angen rhyngrwyd ar gyfer chwiliad llais.';

  @override
  String get voiceSearchServiceBusy =>
      'Mae gwasanaeth llais yn brysur. Ceisiwch eto.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Gwrthodir caniatâd meicroffon yn barhaol.';

  @override
  String get microphonePermissionDenied => 'Gwrthodir caniatâd meicroffon.';

  @override
  String get speechRecognitionUnavailable =>
      'Nid yw system adnabod llais ar gael ar y ddyfais hon.';

  @override
  String get openIosRoutePicker => 'Agor codwr llwybr iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Nid yw dewiswr llwybr AirPlay ar gael ar y ddyfais hon.';

  @override
  String get videos => 'Fideos';

  @override
  String get trailers => 'Rhaghysbysebion';

  @override
  String get programs => 'Rhaglenni';

  @override
  String get songs => 'Caneuon';

  @override
  String get photoAlbums => 'Albymau Lluniau';

  @override
  String get photos => 'Lluniau';

  @override
  String get people => 'Pobl';

  @override
  String get recentlyReleasedEpisodes => 'Pennodau a Ryddhawyd yn Ddiweddar';

  @override
  String get watchAgain => 'Gwyliwch Eto';

  @override
  String get guestAppearances => 'Ymddangosiadau Gwesteion';

  @override
  String get appearancesSeerr => 'Ymddangosiadau';

  @override
  String get crewContributionsSeerr => 'Cyfraniadau\'r Criw';

  @override
  String get watchWithGroup => 'Gwyliwch gyda\'r grŵp';

  @override
  String get errors => 'Gwallau';

  @override
  String get warnings => 'Rhybuddion';

  @override
  String get disk => 'Disg';

  @override
  String get openInBrowser => 'Agor yn Porwr';

  @override
  String get embeddedBrowserNotAvailable =>
      'Nid yw porwr wedi\'i fewnosod ar gael ar y platfform hwn.';

  @override
  String get adminRestartServerConfirmation =>
      'Ydych chi\'n siŵr eich bod am ailgychwyn y gweinydd?';

  @override
  String get adminShutdownServerConfirmation =>
      'Ydych chi\'n siŵr eich bod am gau\'r gweinydd? Bydd angen i chi ei ailgychwyn â llaw.';

  @override
  String get internal => 'Mewnol';

  @override
  String get idle => 'Segur';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Ni chanfuwyd unrhyw ddefnyddwyr';

  @override
  String get adminNoUsersMatchSearch =>
      'Nid oes unrhyw ddefnyddwyr yn cyfateb i\'ch chwiliad';

  @override
  String get adminNoDevicesFound => 'Heb ganfod dyfeisiau';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Nid oes unrhyw ddyfeisiau yn cyfateb i\'r hidlyddion cyfredol';

  @override
  String get passwordSet => 'Set cyfrinair';

  @override
  String get noPasswordConfigured => 'Dim cyfrinair wedi\'i ffurfweddu';

  @override
  String get remoteAccess => 'Mynediad o Bell';

  @override
  String get localOnly => 'Lleol yn Unig';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Wedi methu llwytho dadansoddeg cyfryngau';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Dadansoddeg gyfunol ar draws holl lyfrgelloedd y cyfryngau.';

  @override
  String get analyticsTopArtists => 'Artistiaid Gorau';

  @override
  String get analyticsTopAuthors => 'Prif Awduron';

  @override
  String get analyticsTopContributors => 'Cyfranwyr Gorau';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Llyfrgell',
      two: '$count Lyfrgell',
      zero: '$count o Lyfrgelloedd',
      one: '1 Llyfrgell',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Nid oes cyfansymiau cyfryngau mynegedig ar gael ar gyfer y detholiad hwn eto.';

  @override
  String get analyticsLibraryDetails => 'Manylion y Llyfrgell';

  @override
  String get analyticsLibraryBreakdown => 'Chwalfa Llyfrgell';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Nid oes unrhyw lyfrgelloedd ar gael.';

  @override
  String get adminServerAdministrationTitle => 'Gweinyddu Gweinydd';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Cache Delwedd';

  @override
  String get adminServerPathCache => 'Storfa';

  @override
  String get adminServerPathLogs => 'Logiau';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Trawsgod';

  @override
  String get adminServerPathWeb => 'Gwe';

  @override
  String get adminNoServerPathsReturned =>
      'Ni ddychwelwyd unrhyw lwybrau gweinydd gan y gweinydd hwn.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% wedi\'i ddefnyddio';
  }

  @override
  String get userActivity => 'Gweithgaredd Defnyddiwr';

  @override
  String get systemEvents => 'Digwyddiadau System';

  @override
  String get needsAttention => 'Angen Sylw';

  @override
  String get adminDrawerSectionServer => 'Gweinydd';

  @override
  String get adminDrawerSectionPlayback => 'Chwarae yn ôl';

  @override
  String get adminDrawerSectionDevices => 'Dyfeisiau';

  @override
  String get adminDrawerSectionAdvanced => 'Uwch';

  @override
  String get adminDrawerSectionPlugins => 'Ategion';

  @override
  String get adminDrawerSectionLiveTv => 'Teledu byw';

  @override
  String get homeVideos => 'Fideos Cartref';

  @override
  String get mixedContent => 'Cynnwys Cymysg';

  @override
  String get homeVideosAndPhotos => 'Fideos Cartref a Lluniau';

  @override
  String get mixedMoviesAndShows => 'Ffilmiau a Sioeau Cymysg';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Ni chanfuwyd unrhyw recordiadau';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Dim tudalennau delwedd wedi\'u canfod y tu mewn i .$extension archive.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Methodd rendr wedi\'i fewnosod ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Methodd rendr EPUB ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Ffeil leol ar goll ar gyfer darllenydd: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status wrth agor data llyfrau o $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Dim pwynt gorffen llyfr darllenadwy ar gael';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Fformat archif comic heb ei gefnogi: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Nid yw ategyn echdynnu CBR ar gael ar y platfform hwn.';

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
  String get failedToExtractCbrArchive => 'Wedi methu ag echdynnu archif .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Nid yw echdynnu CB7 ar gael ar y platfform hwn.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Nid yw ategyn echdynnu CB7 ar gael ar y platfform hwn.';

  @override
  String get closeGenrePanel => 'Panel genre agos';

  @override
  String get loadingShuffle => 'Wrthi\'n llwytho siffrwd…';

  @override
  String get libraryShuffleLabel => 'HAPCHWARAE\'R LLYFRGELL';

  @override
  String get randomShuffleLabel => 'HAPCHWARAE AR HAP';

  @override
  String get genresShuffleLabel => 'HAPCHWARAE GENRES';

  @override
  String get autoHdrSwitching => 'Newid HDR Auto';

  @override
  String get autoHdrSwitchingDescription =>
      'Galluogi HDR yn awtomatig ar gyfer chwarae fideo HDR ac adfer modd arddangos wrth ymadael.';

  @override
  String get whenFullscreen => 'Pan fydd sgrin lawn';

  @override
  String get changeArtwork => 'Newid y Gwaith Celf';

  @override
  String get missing => 'Ar goll';

  @override
  String get transcodingLimits => 'Terfynau Trawsgodio';

  @override
  String get clearAllArtworkButton => 'Clirio\'r holl waith celf?';

  @override
  String get clearAllArtworkWarning =>
      'Ydych chi\'n siŵr eich bod am glirio\'r holl waith celf a lawrlwythwyd?';

  @override
  String get confirmClear => 'Cadarnhau\'r Clirio';

  @override
  String confirmClearMessage(String itemType) {
    return 'Ydych chi\'n siŵr eich bod am glirio\'r $itemType hwn?';
  }

  @override
  String get uploadButton => 'Uwchlwytho?';

  @override
  String get resolutionLabel => 'Cydraniad: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Dangos gwaith celf yn iaith y rhyngwyneb yn unig';

  @override
  String get confirmClearAll => 'Cadarnhau Clirio\'r Cyfan';

  @override
  String get imageUploadSuccess => 'Uwchlwythwyd y ddelwedd yn llwyddiannus!';

  @override
  String imageUploadFailed(String error) {
    return 'Wedi methu uwchlwytho\'r ddelwedd: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Wedi methu gosod y ddelwedd: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Wedi methu dileu\'r ddelwedd: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Wedi methu clirio\'r holl waith celf: $error';
  }

  @override
  String get yes => 'Ie';

  @override
  String get posterCategory => 'Poster';

  @override
  String get backdropsCategory => 'Cefndiroedd';

  @override
  String get bannerCategory => 'Baner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Mân-lun';

  @override
  String get artCategory => 'Celf';

  @override
  String get discArtCategory => 'Celf y Ddisg';

  @override
  String get screenshotCategory => 'Sgrinlun';

  @override
  String get boxCoverCategory => 'Clawr y Blwch';

  @override
  String get boxRearCoverCategory => 'Clawr Cefn y Blwch';

  @override
  String get menuArtCategory => 'Celf y Ddewislen';

  @override
  String get confirmItemPoster => 'poster';

  @override
  String get confirmItemBackdrop => 'cefndir';

  @override
  String get confirmItemBanner => 'baner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'mân-lun';

  @override
  String get confirmItemArt => 'celf';

  @override
  String get confirmItemDiscArt => 'celf disg';

  @override
  String get confirmItemScreenshot => 'sgrinlun';

  @override
  String get confirmItemBoxCover => 'clawr blwch';

  @override
  String get confirmItemBoxRearCover => 'clawr cefn blwch';

  @override
  String get confirmItemMenuArt => 'celf dewislen';

  @override
  String get resolutionAll => 'Pob un';

  @override
  String get resolutionHigh => 'Uchel (1080p+)';

  @override
  String get resolutionMedium => 'Canolig (720p)';

  @override
  String get resolutionLow => 'Isel (<720p)';

  @override
  String get sources => 'Ffynonellau';

  @override
  String get audiobookChapters => 'Penodau';

  @override
  String get audiobookBookmarks => 'Nodau tudalen';

  @override
  String get audiobookNotes => 'Nodiadau';

  @override
  String get audiobookQueue => 'Ciw';

  @override
  String get audiobookTimeline => 'Llinell amser';

  @override
  String get audiobookTimelineEmpty => 'Mae\'r llinell amser yn wag';

  @override
  String get audiobookFocusedTimeline => 'Llinell Amser â Ffocws';

  @override
  String get audiobookExportBookmarks => 'Allforio\'r Nodau Tudalen';

  @override
  String get audiobookExportNotes => 'Allforio\'r Nodiadau';

  @override
  String get audiobookExportAll => 'Allforio\'r Cyfan';

  @override
  String audiobookExportSuccess(String path) {
    return 'Wedi\'i allforio i $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Methodd yr allforio: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Geiriau';

  @override
  String get audiobookAddBookmark => 'Ychwanegu nod tudalen';

  @override
  String get audiobookAddNote => 'Ychwanegu nodiad';

  @override
  String get audiobookEditNote => 'Golygu\'r nodiad';

  @override
  String get audiobookNoteHint => 'Ysgrifennwch nodiad ar gyfer y foment hon';

  @override
  String get audiobookSleepTimer => 'Amserydd cysgu';

  @override
  String get audiobookSleepOff => 'I ffwrdd';

  @override
  String get audiobookSleepEndOfChapter => 'Diwedd y bennod';

  @override
  String get audiobookSleepCustom => 'Personol';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining ar ôl';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mun',
      one: '1 mun',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Cyflymder chwarae';

  @override
  String get audiobookRemainingTime => 'Ar ôl';

  @override
  String get audiobookElapsedTime => 'Wedi mynd heibio';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Yn ôl ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Ymlaen ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Y bennod flaenorol';

  @override
  String get audiobookNextChapter => 'Y bennod nesaf';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Pennod $current o $total';
  }

  @override
  String get audiobookNoChapters => 'Dim penodau';

  @override
  String get audiobookNoBookmarks => 'Dim nodau tudalen eto';

  @override
  String get audiobookNoNotes => 'Dim nodiadau eto';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Ychwanegwyd nod tudalen ar $position';
  }

  @override
  String get audiobookSpeedReset => 'Ailosod i 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Cadw';

  @override
  String get audiobookCancel => 'Canslo';

  @override
  String get audiobookDelete => 'Dileu';

  @override
  String get subtitlePreferences => 'Dewisiadau Isdeitlau';

  @override
  String get subtitlePreferencesDescription =>
      'Newid moddau isdeitlau, ieithoedd rhagosodedig, golwg, ac opsiynau rendro.';

  @override
  String get subtitleRendering => 'Rendro Isdeitlau';

  @override
  String get displayOptions => 'Opsiynau Dangos';

  @override
  String get releaseDateAscending => 'Dyddiad Rhyddhau (Esgyn)';

  @override
  String get releaseDateDescending => 'Dyddiad Rhyddhau (Disgyn)';

  @override
  String get groupContributions => 'Grwpio Cyfraniadau';

  @override
  String get groupMultipleRoles => 'Grwpio sawl rôl';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Rhybudd Mynediad Ysgrifennu i\'r Llyfrgell';

  @override
  String get libraryWriteAccessHowToFix => 'Sut i drwsio hyn:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Rhowch ganiatâd ysgrifennu i ddefnyddiwr gwasanaeth Jellyfin (e.e. jellyfin neu PUID/PGID Docker) ar gyfer ffolderi eich llyfrgell gyfryngau ar y gweinydd.\n\n2. Neu, ewch i\'ch Dangosfwrdd Jellyfin -> Llyfrgelloedd, golygwch y llyfrgell hon, ac analluogwch \'Cadw gwaith celf yn y ffolderi cyfryngau\' i storio gwaith celf yng nghronfa ddata fewnol Jellyfin.';

  @override
  String get dismiss => 'Diystyru';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Mae eich llyfrgell \'$libraryName\' wedi\'i ffurfweddu i gadw gwaith celf yn uniongyrchol yn y ffolderi cyfryngau (mae \'Cadw gwaith celf yn y ffolderi cyfryngau\' wedi\'i alluogi). Fodd bynnag, mae Jellyfin wedi profi mynediad ysgrifennu ac nid oes ganddo ganiatâd i ysgrifennu ffeiliau i\'r cyfeiriadur hwn:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Mae\'n ymddangos bod Jellyfin wedi methu â diweddaru\'r gwaith celf. Mae eich llyfrgell wedi\'i ffurfweddu i gadw gwaith celf yn uniongyrchol yn y ffolderi cyfryngau (mae \'Cadw gwaith celf yn y ffolderi cyfryngau\' wedi\'i alluogi). Mae\'r gwall hwn fel arfer yn digwydd pan nad oes gan broses gweinydd Jellyfin ganiatâd i ysgrifennu ffeiliau i\'ch cyfeiriaduron cyfryngau.';

  @override
  String get externalLists => 'Rhestrau Allanol';

  @override
  String get replay => 'Ailchwarae';

  @override
  String get fileInformation => 'Gwybodaeth am y Ffeil';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Maint: $size  •  Fformat: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Dangos Pob Trac Sain ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Dangos Pob Trac Isdeitlau ($count)';
  }

  @override
  String get checkingDirectPlay => 'Yn gwirio\'r gallu Direct Play…';

  @override
  String get directPlayCapabilityLabel => 'Gallu Direct Play: ';

  @override
  String get forced => 'Gorfodol';

  @override
  String get transcodeContainerNotSupported =>
      'Nid yw\'r chwaraewr yn cefnogi fformat y cynhwysydd.';

  @override
  String get transcodeVideoCodecNotSupported => 'Ni chefnogir y codec fideo.';

  @override
  String get transcodeAudioCodecNotSupported => 'Ni chefnogir y codec sain.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Ni chefnogir fformat yr isdeitlau (mae angen eu llosgi i mewn).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Ni chefnogir y proffil sain.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Ni chefnogir y proffil fideo.';

  @override
  String get transcodeVideoLevelNotSupported => 'Ni chefnogir lefel y fideo.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Nid yw\'r ddyfais hon yn cefnogi cydraniad y fideo.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Ni chefnogir dyfnder didau\'r fideo.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Ni chefnogir cyfradd fframiau\'r fideo.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Mae cyfradd didau\'r ffeil yn uwch na therfyn ffrydio\'r chwaraewr.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Mae cyfradd didau\'r fideo yn uwch na\'r terfyn ffrydio.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Mae cyfradd didau\'r sain yn uwch na\'r terfyn ffrydio.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Ni chefnogir nifer y sianeli sain.';

  @override
  String get sortAlphabetical => 'Yn nhrefn yr wyddor';

  @override
  String get sortReleaseAscending => 'Trefn Rhyddhau (Esgyn)';

  @override
  String get sortReleaseDescending => 'Trefn Rhyddhau (Disgyn)';

  @override
  String get sortCustomDragDrop => 'Personol (Llusgo a Gollwng)';

  @override
  String get playlistSortOptions => 'Opsiynau Trefnu\'r Rhestr Chwarae';

  @override
  String get resetSort => 'Ailosod y Drefn';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Ailwylio T$season:P$episode';
  }

  @override
  String get rewatchPlaylist => 'Ailwylio\'r Rhestr Chwarae';

  @override
  String get noSubtitlesFound => 'Ni chanfuwyd unrhyw isdeitlau.';

  @override
  String get adminControls => 'Rheolyddion Gweinyddu';

  @override
  String get impellerRendering => 'Injan rendro (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller yw rendrwr GPU modern Flutter, ar gyfer animeiddiadau llyfnach a llai o hercian. Ar rai bocsys teledu a GPUau hŷn gall achosi namau neu fideo du; diffoddwch ef os gwelwch chi\'r rheini. Mae Awtomatig yn dewis y rhagosodiad gorau ar gyfer eich dyfais. Ailgychwynnwch Moon TV i\'w osod.';

  @override
  String get impellerAuto => 'Awtomatig';

  @override
  String get impellerOn => 'Ymlaen';

  @override
  String get impellerOff => 'I ffwrdd';

  @override
  String get impellerRestartTitle => 'Mae angen ailgychwyn';

  @override
  String get impellerRestartMessage =>
      'Mae angen i Moon TV ailgychwyn i newid yr injan rendro. Caewch yr ap nawr, yna ei ailagor i osod y newid.';

  @override
  String get impellerCloseNow => 'Cau\'r ap nawr';

  @override
  String get adminRefreshLibrary => 'Adnewyddu\'r Llyfrgell';

  @override
  String get adminRefreshAllLibraries => 'Adnewyddu Pob Llyfrgell';

  @override
  String get adminRepoSortDateOldest => 'Dyddiad Ychwanegu (Hynaf yn Gyntaf)';

  @override
  String get adminRepoSortDateNewest =>
      'Dyddiad Ychwanegu (Diweddaraf yn Gyntaf)';

  @override
  String get adminRepoSortNameAsc => 'Yn nhrefn yr wyddor (A i Z)';

  @override
  String get adminRepoSortNameDesc => 'Yn nhrefn yr wyddor (Z i A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Yn llwytho Dadansoddeg y Gweinydd... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource =>
      'Cydweddu â\'r ffynhonnell';

  @override
  String get imdbTop250Movies => '250 Ffilm Orau IMDb';

  @override
  String get imdbTop250TvShows => '250 Cyfres Deledu Orau IMDb';

  @override
  String get imdbMostPopularMovies => 'Ffilmiau Mwyaf Poblogaidd IMDb';

  @override
  String get imdbMostPopularTvShows => 'Cyfresi Teledu Mwyaf Poblogaidd IMDb';

  @override
  String get imdbLowestRatedMovies => 'Ffilmiau â\'r Sgôr Isaf ar IMDb';

  @override
  String get imdbTopEnglishMovies => 'Ffilmiau Saesneg â\'r Sgôr Uchaf ar IMDb';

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
