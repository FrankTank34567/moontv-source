// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Galician (`gl`).
class AppLocalizationsGl extends AppLocalizations {
  AppLocalizationsGl([String locale = 'gl']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'PREFERENCIAS DA CONTA';

  @override
  String get interfaceLanguage => 'Idioma da interface';

  @override
  String get systemLanguageDefault => 'Predeterminado do sistema';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get empty => 'Baleiro';

  @override
  String connectingToServer(String serverName) {
    return 'Conectando a $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Contrasinal';

  @override
  String get username => 'Nome de usuario';

  @override
  String get email => 'Correo electrónico';

  @override
  String get quickConnectInstruction =>
      'Introduce este código no panel web do teu servidor:';

  @override
  String get waitingForAuthorization => 'Agardando autorización...';

  @override
  String get back => 'Atrás';

  @override
  String get serverUnavailable => 'O servidor non está dispoñible';

  @override
  String get loginFailed => 'Fallou o inicio de sesión';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect non dispoñible: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect non dispoñible ($status): $detail';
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
  String get whosWatching => 'Quen está mirando?';

  @override
  String get addUser => 'Engadir usuario';

  @override
  String get selectServer => 'Seleccione Servidor';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV versión $version';
  }

  @override
  String get savedServers => 'Servidores gardados';

  @override
  String get discoveredServers => 'Servidores descubertos';

  @override
  String get noneFound => 'Non se atopou ningún';

  @override
  String get unableToConnectToServer => 'Non se puido conectar ao servidor';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Engadir servidor';

  @override
  String get embyConnect => 'Emby Conectar';

  @override
  String get removeServer => 'Eliminar servidor';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Queres eliminar \"$serverName\" dos teus servidores?';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get remove => 'Retirar';

  @override
  String get connectToServer => 'Conectar ao servidor';

  @override
  String get serverAddress => 'Enderezo do servidor';

  @override
  String get serverAddressHint => 'https://o-teu-servidor.exemplo.com';

  @override
  String get connect => 'Conectar';

  @override
  String get secureStorageUnavailable => 'Almacenamento seguro non dispoñible';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV non puido acceder ao teu anel de chaves do sistema. O inicio de sesión pode continuar, pero é posible que o almacenamento seguro de tokens non estea dispoñible ata que se desbloquee o anel de chaves.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Tema da aplicación';

  @override
  String get detailScreenStyle => 'Estilo da pantalla de detalles';

  @override
  String get detailScreenStyleSubtitle =>
      'Clásico é a disposición centrada orixinal de Moon TV. Moderno é unha disposición cinematográfica adaptable.';

  @override
  String get detailScreenStyleMoonfin => 'Clásico';

  @override
  String get detailScreenStyleModern => 'Moderno';

  @override
  String get expandedTabs => 'Pestanas despregadas';

  @override
  String get expandedTabsSubtitle =>
      'Mostra automaticamente o contido das pestanas mentres navegas por elas. Desactívao para abrir e pechar cada pestana manualmente.';

  @override
  String get showTechnicalDetails => 'Mostrar os detalles técnicos?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Mostra o códec, a resolución e a información do fluxo no resumo do báner';

  @override
  String get recommendationSystem => 'Sistema de recomendacións';

  @override
  String get recommendationSystemSubtitle =>
      'Usa o algoritmo local de recomendacións de Moon TV (Recomendacións Moon TV) ou as métricas de similitude en liña de TMDb. Nota: as recomendacións en liña requiren ter configurado Descubrir.';

  @override
  String get recommendationSystemMoonfin => 'Recomendacións Moon TV';

  @override
  String get recommendationSystemTmdb => 'Similitude de TMDb';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Aplicar o límite de clasificación parental?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Limita as suxestións de Recomendacións Moon TV segundo a clasificación parental do contido de destino';

  @override
  String get interfaceStyle => 'Estilo da interface';

  @override
  String get interfaceStyleSubtitle =>
      'Automático adáptase ao teu dispositivo. Escolle Apple ou Material para forzar un aspecto concreto.';

  @override
  String get interfaceStyleAutomatic => 'Automático';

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
  String get glassQuality => 'Calidade de Glass';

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
      'Auto escolle o mellor efecto Glass para este dispositivo. Completo forza un desenfoque real; Reducido usa un efecto lixeiro que aforra enerxía da GPU.';

  @override
  String get glassQualityAuto => 'Auto';

  @override
  String get glassQualityFull => 'Completo';

  @override
  String get glassQualityReduced => 'Reducido';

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
      'Cambia entre Moonfin e Neon Pulse sen reiniciar a aplicación';

  @override
  String get customThemeTitle => 'Tema personalizado';

  @override
  String get customThemeSubtitle =>
      'Os temas personalizados modifican os elementos visuais de todo Moon TV. Escolle unha destas opcións segundo o teu estilo.';

  @override
  String get keyboardPreferSystemIme => 'Prefire o teclado do sistema';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Usa o método de entrada do teu dispositivo de forma predeterminada para introducir texto';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Clásico';

  @override
  String get themeMoonfinSubtitle =>
      'O aspecto predeterminado orixinal e limpo.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Estilo Synthwave con brillo magenta, texto cian e contraste cromado máis forte';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Estilo Liquid Glass cun fondo de degradado en movemento, superficies esmeriladas e acento azul Apple';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Estilo retro de pixel art cunha paleta contundente, bordos cadrados, sombras marcadas e unha tipografía de píxeles';

  @override
  String get embyConnectSignInSubtitle =>
      'Inicia sesión coa túa conta de Emby Connect';

  @override
  String get emailOrUsername => 'Correo electrónico ou nome de usuario';

  @override
  String get selectAServer => 'Seleccione un servidor';

  @override
  String get tryAgain => 'Téntao de novo';

  @override
  String get noLinkedServers =>
      'Non hai servidores vinculados a esta conta de Emby Connect';

  @override
  String get invalidEmbyConnectCredentials =>
      'As credenciais de Emby Connect non son válidas';

  @override
  String get invalidEmbyConnectLogin =>
      'Nome de usuario ou contrasinal de Emby Connect non válido';

  @override
  String get embyConnectExchangeNotSupported =>
      'O servidor non admite o intercambio Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Erro de rede ao contactar con Emby Connect ou co servidor seleccionado';

  @override
  String get loadingLinkedServers => 'Cargando servidores vinculados...';

  @override
  String get connectingToServerEllipsis => 'Conectando ao servidor...';

  @override
  String get noReachableAddress =>
      'Non se proporcionou ningún enderezo accesible';

  @override
  String get invalidServerExchangeResponse =>
      'Resposta non válida do punto final de intercambio do servidor';

  @override
  String unableToConnectTo(String target) {
    return 'Non se puido conectar a $target';
  }

  @override
  String get exitApp => 'Saír de Moon TV?';

  @override
  String get exitAppConfirmation => 'Estás seguro de que queres saír?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Saír';

  @override
  String get gameMenu => 'Menú';

  @override
  String get gamePaused => 'Pausado';

  @override
  String get gameSaveState => 'Gardar estado';

  @override
  String get games => 'Xogos';

  @override
  String get gameLoadState => 'Cargar estado';

  @override
  String get gameFastForward => 'Avance rápido';

  @override
  String get gameEmulatorSettings => 'Configuración do emulador';

  @override
  String get gameNoCoreOptions => 'Este núcleo non ten opcións axustables.';

  @override
  String get gameHoldToOpenMenu => 'Mantén premido para abrir o menú';

  @override
  String get gamePlaybackUnsupported =>
      'Aínda non se poden executar xogos neste dispositivo.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Non se puideron cargar filas de inicio';

  @override
  String get noHomeRowsHint =>
      'Proba a actualizar ou reducir as seccións de casa activas.';

  @override
  String get retryHomeRows => 'Volve tentar as filas de inicio';

  @override
  String get guide => 'Guía';

  @override
  String get recordings => 'Gravacións';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Horario';

  @override
  String get noItemsFound => 'Non se atoparon elementos';

  @override
  String get home => 'Inicio';

  @override
  String get browseAll => 'Explorar todo';

  @override
  String get genres => 'Xéneros';

  @override
  String get collectionPlaceholder =>
      'Os elementos da colección aparecerán aquí';

  @override
  String get browseByLetter => 'Navega por letra';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'A navegación alfabética aparecerá aquí';

  @override
  String get suggestions => 'Suxestións';

  @override
  String get suggestionsPlaceholder => 'Os elementos suxeridos aparecerán aquí';

  @override
  String get failedToLoadLibraries =>
      'Produciuse un erro ao cargar as bibliotecas';

  @override
  String get noLibrariesFound => 'Non se atoparon bibliotecas';

  @override
  String get library => 'Biblioteca';

  @override
  String get displaySettings => 'Configuración de visualización';

  @override
  String get allGenres => 'Todos os xéneros';

  @override
  String get noGenresFound => 'Non se atopou ningún xénero';

  @override
  String failedToLoadFolderError(String error) {
    return 'Produciuse un erro ao cargar o cartafol: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Este cartafol está baleiro';

  @override
  String itemCountLabel(int count) {
    return '$count elementos';
  }

  @override
  String get failedToLoadFavorites =>
      'Produciuse un erro ao cargar os favoritos';

  @override
  String get retry => 'Volve tentar';

  @override
  String get noFavoritesYet => 'Aínda non hai favoritos';

  @override
  String get favorites => 'Favoritos';

  @override
  String totalCountItems(int count) {
    return '$count Elementos';
  }

  @override
  String get continuing => 'Continuando';

  @override
  String get ended => 'Rematou';

  @override
  String get sortAndFilter => 'Ordenar e filtrar';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get display => 'Mostrar';

  @override
  String get small => 'Pequeno';

  @override
  String get medium => 'Medio';

  @override
  String get large => 'Grande';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Xéneros';
  }

  @override
  String get views => 'Vistas';

  @override
  String get albums => 'Álbums';

  @override
  String get albumArtists => 'Artistas do álbum';

  @override
  String get artists => 'Artistas';

  @override
  String get bookmarks => 'Marcadores';

  @override
  String get noSavedBookmarks =>
      'Aínda non se gardou ningún marcador para este título.';

  @override
  String get openBook => 'Libro Aberto';

  @override
  String get chapter => 'Capítulo';

  @override
  String get page => 'Páx';

  @override
  String get bookmark => 'Marcador';

  @override
  String get justNow => 'Xusto agora';

  @override
  String minutesAgo(int count) {
    return 'hai ${count}m';
  }

  @override
  String hoursAgo(int count) {
    return 'hai ${count}h';
  }

  @override
  String daysAgo(int count) {
    return '${count}d hai';
  }

  @override
  String get discoverySubjects => 'Materias de descubrimento';

  @override
  String get pickDiscoverySubjects =>
      'Escolle que fontes de temas queres mostrar en Discover.';

  @override
  String get apply => 'Aplicar';

  @override
  String get openLink => 'Abrir ligazón';

  @override
  String get scanWithYourPhone => 'Escanee co seu teléfono';

  @override
  String get audiobookGenres => 'Xéneros de audiolibros';

  @override
  String get pickAudiobookGenres =>
      'Escolle os xéneros que queres mostrar en Audiobook Discover.';

  @override
  String get discoverAudiobooks => 'Descubre os audiolibros';

  @override
  String get librivoxDescription =>
      'Títulos populares de dominio público de LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count títulos';
  }

  @override
  String get scrollLeft => 'Desprácese á esquerda';

  @override
  String get scrollRight => 'Desprácese á dereita';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre =>
      'Non se puido cargar este xénero neste momento.';

  @override
  String get continueReading => 'Continúe lendo';

  @override
  String get savedHighlights => 'Destacados gardados';

  @override
  String get continueListening => 'Seguir escoitando';

  @override
  String get listen => 'Escoita';

  @override
  String get resume => 'Retomar';

  @override
  String get failedToLoadLibrary => 'Produciuse un erro ao cargar a biblioteca';

  @override
  String get popularNow => 'Popular agora';

  @override
  String get savedForLater => 'Gardado para máis tarde';

  @override
  String get topListens => 'Principais escoitas';

  @override
  String get unreadDiscoveries => 'Descubrimentos sen ler';

  @override
  String get pickUpAgain => 'Recoller de novo';

  @override
  String get bookHighlightsDescription =>
      'Os teus libros con elementos destacados, favoritos ou progreso da lectura.';

  @override
  String get handPickedFromLibrary => 'Escollido a dedo da túa biblioteca.';

  @override
  String get handPickedFromListeningQueue =>
      'Escollido a dedo da túa cola de escoita.';

  @override
  String get booksWithHighlights =>
      'Libros con aspectos destacados, favoritos ou progreso da lectura.';

  @override
  String get jumpBackNarration => 'Volve á narración sen buscar o teu lugar.';

  @override
  String get unreadBooksReady =>
      'Libros sen ler listos para a próxima hora tranquila.';

  @override
  String get quickAccessFavorites =>
      'Acceso rápido aos libros aos que segues volvendo.';

  @override
  String get searchAudiobooks => 'Busca audiolibros';

  @override
  String get searchYourLibrary => 'Busca na túa biblioteca';

  @override
  String get pickUpStory => 'Retoma a historia onde a deixaches';

  @override
  String get savedPlacesChapters =>
      'Os teus lugares gardados e capítulos sen rematar';

  @override
  String authorsCount(int count) {
    return '$count autores';
  }

  @override
  String genresCount(int count) {
    return '$count xéneros';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent % completado';
  }

  @override
  String get readyWhenYouAre => 'Listo cando estea';

  @override
  String get details => 'Detalles';

  @override
  String get listeningRoom => 'Sala de audición';

  @override
  String get bookmarksAndProgress => 'Marcadores e progreso';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count títulos dispostos para a primeira lectura.';
  }

  @override
  String get titles => 'Títulos';

  @override
  String get allTitles => 'Todos os títulos';

  @override
  String get authors => 'Autores';

  @override
  String get browseByAuthor => 'Navegar por autor';

  @override
  String get browseByGenre => 'Buscar por xénero';

  @override
  String get discover => 'Descubrir';

  @override
  String get trendingTitlesOpenLibrary =>
      'Títulos de tendencia por materia de Open Library.';

  @override
  String get noBookmarkedItems =>
      'Aínda non hai elementos marcados como favoritos';

  @override
  String get nothingMatchesSection =>
      'Aínda non hai nada que coincida con esta sección. Proba con outra pestana ou volve despois de que remate a sincronización da biblioteca.';

  @override
  String noLabelFound(String label) {
    return 'Non se atopou $label';
  }

  @override
  String get folder => 'Cartafol';

  @override
  String get filters => 'Filtros';

  @override
  String get readingStatus => 'Estado de lectura';

  @override
  String get playedStatus => 'Estado de xogo';

  @override
  String get readStatus => 'Ler';

  @override
  String get watched => 'Visto';

  @override
  String get unwatched => 'Non visto';

  @override
  String get seriesStatus => 'Estado da serie';

  @override
  String get allLibraries => 'Todas as bibliotecas';

  @override
  String get books => 'Libros';

  @override
  String get latestBooks => 'Últimos libros';

  @override
  String get latestAudiobooks => 'Últimos audiolibros';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros',
      one: '1 libro',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Libro';

  @override
  String get bookFormatAudiobook => 'Audiolibro';

  @override
  String bookPercentRead(int percent) {
    return '$percent% lido';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Quedan $time';
  }

  @override
  String get bookHeroRead => 'Ler';

  @override
  String get bookHeroListen => 'Escoitar';

  @override
  String get author => 'Autor';

  @override
  String get unknownAuthor => 'Autor descoñecido';

  @override
  String get uncategorized => 'Sen categorizar';

  @override
  String get overview => 'Visión xeral';

  @override
  String get noLibrivoxDescription =>
      'LibriVox aínda non proporcionou ningunha descrición para este título.';

  @override
  String get readers => 'Lectores';

  @override
  String get openLinks => 'Abrir Ligazóns';

  @override
  String get librivoxPage => 'Páxina de LibriVox';

  @override
  String get internetArchive => 'Arquivo de Internet';

  @override
  String get rssFeed => 'Feed RSS';

  @override
  String get downloadZip => 'Descargar Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count seccións';
  }

  @override
  String get noOpenLibraryOverview =>
      'Aínda non hai unha visión xeral dispoñible en Open Library para este título.';

  @override
  String get subjects => 'Materias';

  @override
  String get all => 'Todos';

  @override
  String booksCount(int count) {
    return '$count libros';
  }

  @override
  String get couldNotLoadSubject =>
      'Non se puido cargar este asunto neste momento.';

  @override
  String get audiobookDetails => 'Detalles do audiolibro';

  @override
  String authorsCountTitle(int count) {
    return '$count Autores';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audiolibros',
      one: '1 audiolibro',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Lista de pistas';

  @override
  String get itemListPlaceholder => 'A lista de elementos aparecerá aquí';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Eliminar';

  @override
  String get save => 'Gardar';

  @override
  String get moreLikeThis => 'Máis así';

  @override
  String get castAndCrew => 'Elenco e equipo';

  @override
  String get collection => 'Colección';

  @override
  String get episodes => 'Episodios';

  @override
  String get seasons => 'Tempadas';

  @override
  String get chapters => 'Capítulos';

  @override
  String get features => 'Características';

  @override
  String get movies => 'Películas';

  @override
  String get musicVideos => 'Videos musicais';

  @override
  String get series => 'Series';

  @override
  String get other => 'Outros';

  @override
  String get discography => 'Discografía';

  @override
  String get similarArtists => 'Artistas similares';

  @override
  String get tableOfContents => 'Índice';

  @override
  String get tracklist => 'Lista de cancións';

  @override
  String discNumber(int number) {
    return 'Disco $number';
  }

  @override
  String get biography => 'Biografía';

  @override
  String get authorDetails => 'Detalles do autor';

  @override
  String get noOverviewAvailable =>
      'Aínda non hai unha visión xeral dispoñible para este título.';

  @override
  String get noBiographyAvailable =>
      'Non hai biografía dispoñible para este autor.';

  @override
  String get noBooksFound => 'Non se atoparon libros para este autor.';

  @override
  String get unableToLoadAuthorDetails =>
      'Non se poden cargar os detalles do autor neste momento.';

  @override
  String firstPublished(int year) {
    return 'Publicado por primeira vez $year';
  }

  @override
  String published(int year) {
    return 'Publicado $year';
  }

  @override
  String get publicationDateUnknown => 'Data de publicación descoñecida';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tempadas',
      one: '1 tempada',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Remata en $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Elementos';

  @override
  String get extras => 'Extras';

  @override
  String get behindTheScenes => 'Tras as cámaras';

  @override
  String get deletedScenes => 'Escenas eliminadas';

  @override
  String get featurettes => 'Reportaxes';

  @override
  String get interviews => 'Entrevistas';

  @override
  String get scenes => 'Escenas';

  @override
  String get shorts => 'Curtametraxes';

  @override
  String timeRemaining(String time) {
    return 'Quedan $time';
  }

  @override
  String endsIn(String time) {
    return 'Remata en $time';
  }

  @override
  String get view => 'Ver';

  @override
  String get resumeReading => 'Retomar a lectura';

  @override
  String get read => 'Ler';

  @override
  String resumeFrom(String position) {
    return 'Retomar de $position';
  }

  @override
  String get startOver => 'Comezar de novo';

  @override
  String get restart => 'Reiniciar';

  @override
  String get readOffline => 'Ler sen conexión';

  @override
  String get playOffline => 'Xoga sen conexión';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'Subtítulos';

  @override
  String get version => 'Versión';

  @override
  String get cast => 'Transmitir';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Tráiler';

  @override
  String get finished => 'Rematou';

  @override
  String get unread => 'Non lido';

  @override
  String get favorited => 'Favorito';

  @override
  String get favorite => 'Favorito';

  @override
  String get playlist => 'Lista de reprodución';

  @override
  String get downloaded => 'Descargado';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Descargar Todo';

  @override
  String get download => 'Descargar';

  @override
  String get deleteDownloaded => 'Eliminar descargado';

  @override
  String get goToSeries => 'Ir á Serie';

  @override
  String get editMetadata => 'Editar metadatos';

  @override
  String get less => 'Menos';

  @override
  String get more => 'Máis';

  @override
  String get deleteItem => 'Eliminar elemento';

  @override
  String get deletePlaylist => 'Eliminar lista de reprodución';

  @override
  String get deletePlaylistMessage =>
      'Queres eliminar esta lista de reprodución do servidor?';

  @override
  String get deleteItemMessage => 'Queres eliminar este elemento do servidor?';

  @override
  String get failedToDeletePlaylist =>
      'Produciuse un erro ao eliminar a lista de reprodución';

  @override
  String get failedToDeleteItem => 'Produciuse un erro ao eliminar o elemento';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Cambiar o nome da lista de reprodución';

  @override
  String get playlistName => 'Nome da lista de reprodución';

  @override
  String get deleteDownloadedAlbum => 'Eliminar o álbum descargado';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Queres eliminar as pistas descargadas para \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Elimináronse as pistas descargadas';

  @override
  String get downloadedTracksDeleteFailed =>
      'Non se puideron eliminar algunhas pistas descargadas';

  @override
  String get noTracksLoaded => 'Non se cargaron pistas';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Non se cargaron $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Descargando elementos $title ($count)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Estás seguro de que queres eliminar \"$name\" do servidor? Esta acción non se pode desfacer.';
  }

  @override
  String get itemDeleted => 'Elemento eliminado';

  @override
  String get noPlayableTrailerFound =>
      'Non se atopou ningún tráiler reproducible.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Formato de libro non compatible: .$extension';
  }

  @override
  String get audioTrack => 'Pista de audio';

  @override
  String get subtitleTrack => 'Pista de subtítulos';

  @override
  String get none => 'Ningún';

  @override
  String get downloadSubtitlesLabel => 'Descargar subtítulos...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Busca usando o complemento OpenSubtitles';

  @override
  String get downloadSubtitles => 'Descargar subtítulos';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid =>
      'O subtítulo seleccionado non é válido.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Subtítulo descargado e seleccionado: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Subtítulos descargados. Pode tardar un momento en aparecer mentres Jellyfin actualiza o elemento.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Non se atoparon subtítulos remotos para $language.';
  }

  @override
  String get selectVersion => 'Seleccione Versión';

  @override
  String versionNumber(int number) {
    return 'Versión $number';
  }

  @override
  String get downloadAllQuality => 'Descargar todo — Calidade';

  @override
  String get downloadQuality => 'Descargar Calidade';

  @override
  String get originalFileNoReencoding =>
      'Ficheiro orixinal, sen recodificación';

  @override
  String get originalFilesNoReencoding =>
      'Ficheiros orixinais, sen recodificación';

  @override
  String get noEpisodesLoaded => 'Non se cargaron episodios';

  @override
  String downloadingItem(String name, String quality) {
    return 'Descargando $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Eliminar ficheiros descargados';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Queres eliminar ficheiros locais para $typeLabel?\n\nIsto liberará espazo de almacenamento. Podes volver descargar máis tarde.';
  }

  @override
  String get downloadedFilesDeleted => 'Elimináronse os ficheiros descargados';

  @override
  String get failedToDeleteFiles =>
      'Produciuse un erro ao eliminar os ficheiros';

  @override
  String get deleteFiles => 'Eliminar ficheiros';

  @override
  String get director => 'DIRECTOR';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'DIRECTORES';

  @override
  String get writer => 'GUIONISTA';

  @override
  String get writers => 'GUIONISTAS';

  @override
  String get studio => 'ESTUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count máis';
  }

  @override
  String totalEpisodes(int count) {
    return 'Episodios de $count';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Episodio $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Capítulo $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pistas',
      one: '1 pista',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count capítulos',
      one: '1 capítulo',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Nacido $date';
  }

  @override
  String died(String date) {
    return 'Morreu $date';
  }

  @override
  String age(int age) {
    return 'Idade $age';
  }

  @override
  String get showLess => 'Mostrar menos';

  @override
  String get readMore => 'Ler máis';

  @override
  String get shuffle => 'Aleatorio';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Reproducir toda a música en modo aleatorio';

  @override
  String get carSignInPrompt => 'Inicia sesión en Moon TV no teu teléfono';

  @override
  String get carServerUnreachable => 'Non se pode conectar co teu servidor';

  @override
  String downloadsCount(int count) {
    return '$count descargas';
  }

  @override
  String get perfectMatch => 'Combinación perfecta';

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
    return '$count can.';
  }

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Estéreo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'O subtítulo remoto $action require o permiso de xestión de subtítulos Jellyfin para este usuario.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Non se puideron $action os subtítulos: non se atopou este título.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Fallou o subtítulo remoto $action: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Non se puideron $action os subtítulos agora mesmo. Téntao de novo nun momento.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Produciuse un erro aos subtítulos remotos de $action.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'todos os episodios descargados para \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'todos os episodios descargados desta tempada';

  @override
  String get stillWatching => 'Aínda estás vendo?';

  @override
  String get unableToLoadTrailerStream =>
      'Non se puido cargar a emisión do tráiler.';

  @override
  String get trailerTimedOut =>
      'Esgotouse o tempo de espera do tráiler durante a carga.';

  @override
  String get playbackFailedForTrailer =>
      'Produciuse un erro na reprodución deste tráiler.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'A emisión non está dispoñible durante a reprodución sen conexión.';

  @override
  String castActionFailed(String label, String error) {
    return 'Fallou a acción de $label: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Produciuse un erro ao establecer o volume de emisión: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Controis';
  }

  @override
  String get deviceVolume => 'Volume do dispositivo';

  @override
  String get unavailable => 'Non dispoñible';

  @override
  String get syncPosition => 'Posición de sincronización';

  @override
  String stopCast(String label) {
    return 'Detén $label';
  }

  @override
  String get queueIsEmpty => 'A cola está baleira';

  @override
  String trackNumber(int number) {
    return 'Seguimento $number';
  }

  @override
  String get remotePlayback => 'Reprodución remota';

  @override
  String get castingToGoogleCast => 'Emitindo a Google Cast';

  @override
  String get castingViaAirPlay => 'Emisión a través de AirPlay';

  @override
  String get castingViaDlna => 'Emisión a través de DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds segundos';
  }

  @override
  String get longPressToUnlock => 'Mantén presionado para desbloquear';

  @override
  String get off => 'Desactivado';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Automático';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'Anulación da taxa de bits';

  @override
  String get audioDelay => 'Retraso de audio';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Retraso de subtítulos';

  @override
  String get reset => 'Restablecer';

  @override
  String get playbackInformation => 'Información de reprodución';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Reprodución';

  @override
  String get playMethod => 'Método de xogo';

  @override
  String get directPlay => 'Xoga en directo';

  @override
  String get transcoding => 'Transcodificación';

  @override
  String get transcodeReasons => 'Razóns de transcodificación';

  @override
  String get player => 'Reprodutor';

  @override
  String get container => 'Recipiente';

  @override
  String get bitrate => 'Taxa de bits';

  @override
  String get video => 'Vídeo';

  @override
  String get resolution => 'Resolución';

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
  String get codec => 'Códec';

  @override
  String get videoBitrate => 'Bitrate de vídeo';

  @override
  String get track => 'Pista';

  @override
  String get channels => 'Canles';

  @override
  String get audioBitrate => 'Taxa de bits de audio';

  @override
  String get sampleRate => 'Frecuencia de mostraxe';

  @override
  String get format => 'Formato';

  @override
  String get type => 'Tipo';

  @override
  String get external => 'Externo';

  @override
  String get embedded => 'Incrustado';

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
    return 'Erro de sesión $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Produciuse un erro ao cargar os detalles do libro: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'A representación EPUB na aplicación aínda non está dispoñible nesta plataforma.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Este formato (.$extension) aínda non se pode renderizar na aplicación.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'A representación de documentos incorporados non está dispoñible nesta plataforma.';

  @override
  String get couldNotOpenExternalViewer =>
      'Non se puido abrir o visor externo.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Produciuse un erro ao abrir o lector na aplicación: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'O marcador xa se gardou en $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Engadiuse o marcador: $label';
  }

  @override
  String get noBookmarksYet =>
      'Aínda non hai marcadores.\nToca a icona do marcador mentres les para gardar a túa posición.';

  @override
  String get noTableOfContentsAvailable =>
      'Non hai táboa de contido dispoñible';

  @override
  String pageLabel(int number) {
    return 'Páxina $number';
  }

  @override
  String get position => 'Posición';

  @override
  String get bookReader => 'Lector de libros';

  @override
  String formatExtension(String extension) {
    return 'Formato: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% de lectura';
  }

  @override
  String get updating => 'Actualizando...';

  @override
  String get markUnread => 'Marcar como non lido';

  @override
  String get markAsRead => 'Marcar como lido';

  @override
  String get reloadReader => 'Recargar lector';

  @override
  String get noPagesFound => 'Non se atopou ningunha páxina.';

  @override
  String get failedToDecodePageImage =>
      'Produciuse un erro ao descodificar a imaxe da páxina.';

  @override
  String resetZoom(String zoom) {
    return 'Restablecer o zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'Páxina única';

  @override
  String get twoPageSpread => 'Difusión de dúas páxinas';

  @override
  String get addBookmark => 'Engadir marcador';

  @override
  String get bookmarksEllipsis => 'Marcadores...';

  @override
  String get markedAsRead => 'Marcado como lido';

  @override
  String get markedAsUnread => 'Marcado como non lido';

  @override
  String failedToUpdateReadState(String error) {
    return 'Produciuse un erro ao actualizar o estado de lectura: $error';
  }

  @override
  String get themeSystem => 'Tema: Sistema';

  @override
  String get themeLight => 'Tema: Luz';

  @override
  String get themeDark => 'Tema: Escuro';

  @override
  String get themeSepia => 'Temática: Sepia';

  @override
  String get invertColorsFixedLayout => 'Inverter cores (disposición fixa)';

  @override
  String get invertColorsPdf => 'Inverter cores (PDF)';

  @override
  String get preparingInAppReader => 'Preparando o lector na aplicación...';

  @override
  String get pdfDataNotAvailable => 'Datos PDF non dispoñibles.';

  @override
  String get readerFallbackModeActive => 'Modo alternativo do lector activo';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Esta plataforma non pode aloxar o motor de documentos incorporado para ficheiros $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Use Reload Reader despois de cambiar a unha plataforma de destino compatible (Android, iOS, macOS).';

  @override
  String get openExternally => 'Abrir Externamente';

  @override
  String get noEpubChaptersFound => 'Non se atoparon capítulos EPUB.';

  @override
  String get readerNotReady => 'O lector non está preparado.';

  @override
  String get seriesRecordings => 'Gravacións da serie';

  @override
  String get now => 'Agora';

  @override
  String get sports => 'Deportes';

  @override
  String get news => 'Novas';

  @override
  String get kids => 'Nenos';

  @override
  String get premiere => 'Estrea';

  @override
  String get guideTimeline => 'Cronoloxía da guía';

  @override
  String failedToLoadGuide(String error) {
    return 'Produciuse un erro ao cargar a guía: $error';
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
  String get noChannelsFound => 'Non se atopou ningunha canle';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'EN VIVO';

  @override
  String guideNextProgram(String time, String title) {
    return 'A continuación: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes min restantes';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours h restantes';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours h $minutes min restantes';
  }

  @override
  String get movie => 'Película';

  @override
  String get removedFromFavoriteChannels => 'Quitouse das canles favoritas';

  @override
  String get addedToFavoriteChannels => 'Engadida ás canles favoritas';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Produciuse un erro ao actualizar a canle favorita';

  @override
  String get unfavoriteChannel => 'Eliminar a canle de favoritos';

  @override
  String get favoriteChannel => 'Canal favorito';

  @override
  String get record => 'Gravar';

  @override
  String get cancelRecordingAction => 'Cancelar a gravación';

  @override
  String get programSetToRecord => 'Programa configurado para gravar';

  @override
  String get recordingCancelled => 'Cancelouse a gravación';

  @override
  String get unableToCreateRecording => 'Non se puido crear a gravación';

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
  String get watch => 'Ver';

  @override
  String get close => 'Pechar';

  @override
  String failedToPlayChannel(String name) {
    return 'Produciuse un erro ao xogar $name';
  }

  @override
  String get failedToLoadRecordings =>
      'Produciuse un erro ao cargar as gravacións';

  @override
  String get scheduledInNext24Hours => 'Programado nas próximas 24 horas';

  @override
  String get recentRecordings => 'Gravacións recentes';

  @override
  String get tvSeries => 'Serie de TV';

  @override
  String get failedToLoadSchedule =>
      'Produciuse un erro ao cargar a programación';

  @override
  String get noScheduledRecordings => 'Non hai gravacións programadas';

  @override
  String get cancelRecording => 'Cancelar a gravación?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Cancelar a gravación programada de \"$name\"?';
  }

  @override
  String get no => 'Non';

  @override
  String get yesCancel => 'Si, cancela';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording =>
      'Produciuse un erro ao cancelar a gravación';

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
      'Produciuse un erro ao cargar as gravacións da serie';

  @override
  String get noSeriesRecordings => 'Non hai gravacións en serie';

  @override
  String get cancelSeriesRecording => 'Cancelar a gravación da serie';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Queres cancelar a gravación da serie?';

  @override
  String stopRecordingName(String name) {
    return 'Queres deixar de gravar \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Produciuse un erro ao cancelar a gravación da serie';

  @override
  String get searchThisLibrary => 'Busca nesta biblioteca...';

  @override
  String get searchEllipsis => 'Busca...';

  @override
  String noResultsForQuery(String query) {
    return 'Non hai resultados para \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Produciuse un erro na busca: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Tipo de conta de Descubrir';

  @override
  String get jellyfinAccount => 'Conta do servidor';

  @override
  String get localAccount => 'Local';

  @override
  String get savedMedia => 'Medios gardados';

  @override
  String get tvShows => 'Programas de TV';

  @override
  String get music => 'Música';

  @override
  String get musicAlbums => 'Álbums musicais';

  @override
  String get noMediaInFilter => 'Non hai contido multimedia neste filtro';

  @override
  String get noDownloadedMediaYet =>
      'Aínda non hai ningún contido multimedia descargado';

  @override
  String get browseLibrary => 'Explorar biblioteca';

  @override
  String get deleteDownload => 'Eliminar a descarga';

  @override
  String removeItemAndFiles(String name) {
    return 'Queres eliminar \"$name\" e os seus ficheiros?';
  }

  @override
  String tracksCount(int count) {
    return '$count pistas';
  }

  @override
  String get album => 'Álbum';

  @override
  String get playAlbum => 'Reproducir álbum';

  @override
  String failedToLoadAlbum(String error) {
    return 'Produciuse un erro ao cargar o álbum: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Non se atoparon pistas descargadas para $name.';
  }

  @override
  String get season => 'Tempada';

  @override
  String get errorLoadingEpisodes =>
      'Produciuse un erro ao cargar os episodios';

  @override
  String get noDownloadedEpisodes => 'Non hai episodios descargados';

  @override
  String get deleteEpisode => 'Eliminar Episodio';

  @override
  String removeName(String name) {
    return 'Eliminar \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes mín';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'T$season E$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'Episodio $number';
  }

  @override
  String get seriesNotFound => 'Serie non atopada';

  @override
  String get errorLoadingSeries => 'Erro ao cargar a serie';

  @override
  String get downloadedEpisodes => 'Episodios descargados';

  @override
  String seasonNumber(int number) {
    return 'Tempada $number';
  }

  @override
  String seasonChip(int number) {
    return 'T$number';
  }

  @override
  String get specials => 'Especiais';

  @override
  String get deleteSeason => 'Eliminar tempada';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Queres eliminar todos os episodios descargados en $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodios',
      one: '1 episodio',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Xestión de almacenamento';

  @override
  String get storageBreakdown => 'Avaría de almacenamento';

  @override
  String get downloadedItems => 'Elementos descargados';

  @override
  String get deleteAllDownloads => 'Eliminar todas as descargas';

  @override
  String get deleteAllDownloadsWarning =>
      'Isto eliminará todos os ficheiros multimedia descargados e non se pode desfacer.';

  @override
  String get deleteAll => 'Eliminar todo';

  @override
  String get deleteSelected => 'Eliminar o seleccionado';

  @override
  String deleteSelectedCount(int count) {
    return 'Queres eliminar $count os elementos descargados?';
  }

  @override
  String get musicAndAudiobooks => 'Música e audiolibros';

  @override
  String get images => 'Imaxes';

  @override
  String get database => 'Base de datos';

  @override
  String ofStorageLimit(String limit) {
    return 'límite de $limit';
  }

  @override
  String get settings => 'Configuración';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Autenticación';

  @override
  String get autoLoginServerManagement =>
      'Inicio de sesión automático, xestión do servidor';

  @override
  String get pinCode => 'Código PIN';

  @override
  String get setUpPinCodeProtection => 'Configura a protección do código PIN';

  @override
  String get parentalControls => 'Controis parentais';

  @override
  String get contentRatingRestrictions =>
      'Restricións de clasificación do contido';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, resolución, comportamento';

  @override
  String get languageSizeAppearance => 'Lingua, tamaño, aparencia';

  @override
  String get qualityStorage => 'Calidade, almacenamento';

  @override
  String get serverSyncAndPluginStatus =>
      'Sincronización do servidor e estado do complemento';

  @override
  String get mediaRequestIntegration => 'Integración de solicitudes de medios';

  @override
  String get switchServer => 'Cambiar servidor';

  @override
  String get signOut => 'Pechar sesión';

  @override
  String get versionLicenses => 'Versión, licenzas';

  @override
  String get account => 'Conta';

  @override
  String get signInAndSecurity => 'Inicio de sesión e seguridade';

  @override
  String get administration => 'Administración';

  @override
  String get serverSettingsUsersLibraries =>
      'Configuración do servidor, usuarios, bibliotecas';

  @override
  String get customization => 'Personalización';

  @override
  String get themeAndLayout => 'Tema e maquetación';

  @override
  String get videoAndSubtitles => 'Vídeo e subtítulos';

  @override
  String get integrations => 'Integracións';

  @override
  String get pluginAndRequests => 'Plugin e solicitudes';

  @override
  String get customizeAccountPlaybackInterface =>
      'Personaliza a conta, a reprodución e o comportamento da interface';

  @override
  String optionsCount(int count) {
    return '$count opcións';
  }

  @override
  String get themeAndAppearance => 'Tema e aparencia';

  @override
  String get focusBorderColor => 'Cor do bordo do foco';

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
  String get watchedIndicators => 'Indicadores observados';

  @override
  String get always => 'Sempre';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Ocultar sen vixiar';

  @override
  String get episodesOnly => 'Só episodios';

  @override
  String get never => 'Nunca';

  @override
  String get focusExpansionAnimation => 'Animación de expansión de foco';

  @override
  String get desktopUiScale => 'Escala de IU de escritorio';

  @override
  String get scaleFocusedCards =>
      'Escala tarxetas e fichas enfocadas ou enfocadas';

  @override
  String get backgroundBackdrops => 'Fondos de fondo';

  @override
  String get showBackdropImages => 'Mostra imaxes de fondo detrás do contido';

  @override
  String get seriesThumbnails => 'Miniaturas da serie';

  @override
  String get seriesThumbnailsDescription =>
      'Só episodios: usa obras de arte da serie que coincidan con cada tipo de imaxe de fila';

  @override
  String get homeRowInfoOverlay =>
      'Superposición de información da fila de inicio';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Mostra o título e os metadatos ao explorar as filas de inicio';

  @override
  String get clockDisplay => 'Visualización do reloxo';

  @override
  String get inMenus => 'En Menús';

  @override
  String get inVideo => 'En Vídeo';

  @override
  String get seasonalEffects => 'Efectos estacionais';

  @override
  String get seasonalEffectsDescription =>
      'Efectos visuais e decoración estacional';

  @override
  String get snow => 'Neve';

  @override
  String get fireworks => 'Fogos artificiais';

  @override
  String get confetti => 'Confeti';

  @override
  String get fallingLeaves => 'Follas Caídas';

  @override
  String get themeMusic => 'Música temática';

  @override
  String get playThemeMusicOnDetailPages =>
      'Reproducir música temática nas páxinas de detalles';

  @override
  String get themeMusicVolume => 'Tema Musical Volume';

  @override
  String get themeMusicSettingsSubtitle =>
      'Páxinas de detalle, filas de inicio e volume';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Música temática en Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Xoga ao navegar pola pantalla de inicio';

  @override
  String get loopThemeMusic => 'Música do tema en bucle';

  @override
  String get loopThemeMusicSubtitle =>
      'Repite a pista en vez de reproducila unha soa vez';

  @override
  String get detailsBackgroundBlur => 'Detalles desenfoque de fondo';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Desenfoque de fondo de navegación';

  @override
  String get maxStreamingBitrate => 'Velocidade de bits de transmisión máxima';

  @override
  String get maxResolution => 'Resolución máxima';

  @override
  String get playerZoomMode => 'Modo de zoom do xogador';

  @override
  String get settingsScrollWheelAction => 'Roda do rato';

  @override
  String get settingsScrollWheelActionDescription =>
      'Escolle o que fai desprazar a roda do rato sobre o vídeo durante a reprodución.';

  @override
  String get scrollWheelActionOff => 'Desactivado';

  @override
  String get scrollWheelActionSeek => 'Buscar (adiante / atrás)';

  @override
  String get scrollWheelActionVolume => 'Volume';

  @override
  String get playerTooltipVolume => 'Volume';

  @override
  String get fit => 'Encaixar';

  @override
  String get autoCrop => 'Recorte automático';

  @override
  String get stretch => 'Estirar';

  @override
  String get refreshRateSwitching => 'Cambio da taxa de actualización';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Escala na TV';

  @override
  String get scaleOnDevice => 'Escala no dispositivo';

  @override
  String get trickPlay => 'Xogo de truco';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Mostrar miniaturas de vista previa ao buscar';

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
  String get showDescriptionOnPause => 'Mostrar a descrición en pausa';

  @override
  String get dimVideoShowOverview =>
      'Atenua o vídeo e mostra o texto xeral mentres está en pausa';

  @override
  String get osdLockButton => 'Botón de bloqueo OSD';

  @override
  String get osdLockButtonDescription =>
      'Mostra un botón de bloqueo que bloquea a entrada táctil ata que se preme durante moito tempo';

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
  String get audioBehavior => 'Comportamento de audio';

  @override
  String get directStream => 'Transmisión directa';

  @override
  String get downmixToStereo => 'Downmix a estéreo';

  @override
  String get defaultAudioLanguage => 'Idioma de audio predeterminado';

  @override
  String get fallbackAudioLanguage => 'Idioma de audio alternativo';

  @override
  String get preferDefaultAudioTrack =>
      'Preferir a pista de audio predeterminada';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Prefire a pista de audio orixinal en vez da dobraxe localizada.';

  @override
  String get preferAudioDescription => 'Preferir as pistas de audiodescrición';

  @override
  String get preferAudioDescriptionDescription =>
      'Prefire as pistas de audiodescrición en vez das normais.';

  @override
  String get transcodingAudio => 'Transcodificación (audio)';

  @override
  String get directStreamRemux => 'Transmisión directa (Remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Transcodificación (taxa de bits ou resolución)';

  @override
  String get transcodingVideoAndAudio => 'Transcodificación (vídeo e audio)';

  @override
  String get transcodingVideo => 'Transcodificación (vídeo)';

  @override
  String get autoServerDefault => 'Automático (Servidor predeterminado)';

  @override
  String get english => 'inglés';

  @override
  String get spanish => 'español';

  @override
  String get french => 'francés';

  @override
  String get german => 'alemán';

  @override
  String get italian => 'italiano';

  @override
  String get portuguese => 'portugués';

  @override
  String get japanese => 'xaponés';

  @override
  String get korean => 'coreano';

  @override
  String get chinese => 'chinés';

  @override
  String get russian => 'ruso';

  @override
  String get arabic => 'árabe';

  @override
  String get hindi => 'Hindi';

  @override
  String get dutch => 'holandés';

  @override
  String get swedish => 'sueco';

  @override
  String get norwegian => 'noruegués';

  @override
  String get danish => 'danés';

  @override
  String get finnish => 'finés';

  @override
  String get polish => 'polaco';

  @override
  String get ac3Passthrough => 'Paso AC3';

  @override
  String get dtsPassthrough => 'Paso DTS';

  @override
  String get trueHdSupport => 'Soporte TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Audio Bitstream DTS só para AVR; require soporte do receptor e pista fonte DTS';

  @override
  String get settingsAudioFallbackCodec => 'Codec alternativo de audio';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Escolle o formato de destino para transcodificar o audio multicanle cando o fluxo de orixe non se pode reproducir de forma nativa nin transmitir directamente.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Detección automática\n(Recomendado)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Predeterminado)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Só estéreo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Eficiente)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Sen perdas)';

  @override
  String get settingsMaxAudioChannels => 'Máximo de canles de audio';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Configura o número máximo de canles da túa configuración de audio. O contido con máis canles mesturarase a menos canles ou converterase para que se axuste.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Detección automática\n(Predeterminado do hardware)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Estéreo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Cuadrafónico';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Paso directo (avanzado)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough do códec';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Activa só os formatos compatibles coa túa receptora AVR ou HDMI.';

  @override
  String get settingsAudioEac3Passthrough => 'Paso EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'Passthrough DTS Core';

  @override
  String get settingsAudioDtsHdPassthrough => 'Paso DTS-HD MA';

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
  String get settingsAudioTrueHdPassthrough => 'Passthrough TrueHD';

  @override
  String get settingsDetectedAudioCapabilities =>
      'Capacidades de audio detectadas';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Aínda non hai ningunha captura de capacidades en tempo de execución.';

  @override
  String get settingsAudioRouteLabel => 'Ruta';

  @override
  String get settingsAudioDecodeLabel => 'Decodificación';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'Ruta de audio HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Altofalante';

  @override
  String get settingsAudioRouteHeadphones => 'Auriculares';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count can. PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Diagnóstico';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Nivel de vídeo';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Rango de vídeo';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Códec de subtítulos';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Códecs de audio permitidos';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'Códecs de audio HLS MPEG-TS';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'Códecs de audio HLS fMP4';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'passthrough audio-spdif';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute => 'Ruta de audio activa';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Compatibilidade de audio HD da ruta';

  @override
  String get nightMode => 'Modo nocturno';

  @override
  String get compressDynamicRange => 'Comprimir rango dinámico';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'mpv avanzado';

  @override
  String get enableCustomMpvConf => 'Activar mpv.conf personalizado';

  @override
  String get applyMpvConfBeforePlayback =>
      'Aplique un mpv.conf especificado polo usuario antes de comezar a reprodución';

  @override
  String get unsafeAdvancedMpvOptions => 'Opcións avanzadas de mpv non seguras';

  @override
  String get unsafeMpvOptionsDescription =>
      'Permitir un conxunto máis amplo de opcións mpv. Pode romper o comportamento de reprodución.';

  @override
  String get hardwareDecoding => 'Decodificación de hardware';

  @override
  String get hardwareDecodingSubtitle =>
      'Pode mellorar o rendemento, pero pode causar problemas de reprodución nalgúns dispositivos.';

  @override
  String get nextUpAndQueuing => 'Seguinte e cola';

  @override
  String get nextUpDisplay => 'Visualización seguinte';

  @override
  String get extended => 'Estendido';

  @override
  String get minimal => 'Mínimo';

  @override
  String get nextUpTimeout => 'Próximo tempo de espera';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Cola de medios';

  @override
  String get autoQueueNextEpisodes =>
      'Poñer en cola automaticamente os próximos episodios';

  @override
  String get stillWatchingPrompt => 'Aínda mirando o aviso';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Despois de $episodes episodios / $hours h';
  }

  @override
  String get resumeAndSkip => 'Reanudar e ignorar';

  @override
  String get resumeRewind => 'Reanudar o rebobinado';

  @override
  String get unpauseRewind => 'Desactivar o rebobinado';

  @override
  String get fiveSeconds => '5 segundos';

  @override
  String get tenSeconds => '10 segundos';

  @override
  String get fifteenSeconds => '15 segundos';

  @override
  String get thirtySeconds => '30 segundos';

  @override
  String get skipBackLength => 'Lonxitude de salto atrás';

  @override
  String get skipForwardLength => 'Lonxitude de salto adiante';

  @override
  String get customMpvConfPath => 'Ruta personalizada mpv.conf';

  @override
  String get notSetMpvConf =>
      'Non definido. Moon TV probará un mpv.conf predeterminado nos cartafoles aplicación/datos.';

  @override
  String get selectMpvConf => 'Seleccione mpv.conf';

  @override
  String get pathToMpvConf => '/ruta/a/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Os axustes de estilo (tamaño, cor, compensación) aplícanse aos subtítulos baseados en texto (SRT, VTT, TTML). Os subtítulos ASS/SSA usan o seu propio estilo incrustado a menos que se desactive a \"Reprodución directa ASS/SSA\". Os subtítulos de mapas de bits (PGS, DVB, VobSub) non se poden modificar.';

  @override
  String get defaultSubtitleLanguage => 'Idioma de subtítulos predeterminado';

  @override
  String get defaultToNoSubtitles => 'O predeterminado é Sen subtítulos';

  @override
  String get turnOffSubtitlesByDefault =>
      'Desactiva os subtítulos de forma predeterminada';

  @override
  String get subtitleSize => 'Tamaño do subtítulo';

  @override
  String get textFillColor => 'Cor de recheo do texto';

  @override
  String get backgroundColor => 'Cor de fondo';

  @override
  String get textStrokeColor => 'Cor do trazo do texto';

  @override
  String get subtitleCustomization => 'Personalización de subtítulos';

  @override
  String get subtitleCustomizationDescription =>
      'Personaliza o aspecto dos subtítulos';

  @override
  String get subtitleMode => 'Modo de subtítulos';

  @override
  String get subtitleModeFlagged => 'Marcados';

  @override
  String get subtitleModeAlways => 'Sempre';

  @override
  String get subtitleModeForeign => 'Estranxeiro';

  @override
  String get subtitleModeForced => 'Forzados';

  @override
  String get subtitleModeFlaggedDescription =>
      'Reproduce as pistas marcadas internamente nos metadatos do ficheiro como \"predeterminada\" ou \"forzada\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Carga e mostra automaticamente os subtítulos cada vez que comeza un vídeo.';

  @override
  String get subtitleModeForeignDescription =>
      'Activa automaticamente os subtítulos se a pista de audio predeterminada está nun idioma estranxeiro.';

  @override
  String get subtitleModeForcedDescription =>
      'Só carga os subtítulos marcados explicitamente co indicador de metadatos \"forzado\".';

  @override
  String get subtitleModeNoneDescription =>
      'Desactiva completamente a carga automática de subtítulos.';

  @override
  String get fallbackSubtitleLanguage => 'Idioma de subtítulos alternativo';

  @override
  String get subtitleStream => 'Fluxo de subtítulos';

  @override
  String get subtitlePreviewText =>
      'O raposo marrón rápido salta sobre o can preguiceiro';

  @override
  String get verticalOffset => 'Desfase vertical';

  @override
  String get pgsDirectPlay => 'Reprodución directa de PGS';

  @override
  String get directPlayPgsSubtitles => 'Subtítulos PGS de reprodución directa';

  @override
  String get assSsaDirectPlay => 'Reprodución directa de ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Reprodución directa de subtítulos ASS/SSA';

  @override
  String get white => 'Branco';

  @override
  String get black => 'Negro';

  @override
  String get yellow => 'Amarelo';

  @override
  String get green => 'Verde';

  @override
  String get cyan => 'Cian';

  @override
  String get red => 'Vermello';

  @override
  String get transparent => 'Transparente';

  @override
  String get semiTransparentBlack => 'Negro semitransparente';

  @override
  String get global => 'Global';

  @override
  String get desktop => 'Escritorio';

  @override
  String get mobile => 'Móbil';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Cargouse a configuración do perfil $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Non se puido cargar a configuración do perfil $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Sincronizouse a configuración local co perfil $profile.';
  }

  @override
  String get customizationProfile => 'Perfil de personalización';

  @override
  String get customizationProfileDescription =>
      'Escolla o perfil para cargar, editar e sincronizar. O global aplícase en todas partes a menos que un perfil de dispositivo o anule. O punto verde marca o teu perfil actual do dispositivo.';

  @override
  String get loadProfile => 'Cargar perfil';

  @override
  String get syncing => 'Sincronizando...';

  @override
  String get syncToProfile => 'Sincronizar co perfil';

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
  String get profileSyncHidden => 'Sincronización de perfil oculto';

  @override
  String get enablePluginSyncDescription =>
      'Activa a sincronización do complemento do servidor na configuración do complemento para mostrar aquí os controis do perfil.';

  @override
  String get quality => 'Calidade';

  @override
  String get defaultDownloadQuality => 'Calidade de descarga predeterminada';

  @override
  String get network => 'Rede';

  @override
  String get wifiOnlyDownloads => 'Descargas só para WiFi';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Mostrar as descargas no servidor';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Permite que o administrador do servidor vexa as túas descargas transcodificadas no panel';

  @override
  String get onlyDownloadOnWifi => 'Descarga só cando está conectado a WiFi';

  @override
  String get storage => 'Almacenamento';

  @override
  String get storageUsed => 'Almacenamento utilizado';

  @override
  String get manage => 'Xestionar';

  @override
  String get calculating => 'Calculando...';

  @override
  String get downloadLocation => 'Descargar Localización';

  @override
  String get defaultLabel => 'Por defecto';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Gardar no cartafol Descargas';

  @override
  String get downloadsVisibleToOtherApps =>
      'Descargas/MoonTV: visible para outras aplicacións';

  @override
  String get dangerZone => 'Zona de perigo';

  @override
  String get clearAllDownloads => 'Borrar todas as descargas';

  @override
  String get original => 'Orixinal';

  @override
  String get changeDownloadLocation => 'Cambiar a localización de descarga';

  @override
  String get changeDownloadLocationDescription =>
      'As novas descargas gardaranse no cartafol seleccionado. As descargas existentes permanecerán na súa localización actual e pódense xestionar desde a configuración de almacenamento.';

  @override
  String get confirm => 'Confirmar';

  @override
  String get cannotWriteToFolder =>
      'Non se pode escribir no cartafol seleccionado. Escolle unha localización diferente ou concede permisos de almacenamento.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Queres gardar no cartafol Descargas?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Os medios descargados gardaranse en Descargas/MoonTV no teu dispositivo. Estes ficheiros serán visibles para outras aplicacións, como a túa galería ou reprodutor de música.\n\nAs descargas existentes permanecerán na súa localización actual.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Activar';

  @override
  String get clearAllDownloadsWarning =>
      'Isto eliminará todos os medios descargados e non se pode desfacer.';

  @override
  String get clearAll => 'Borrar todo';

  @override
  String get navigationStyle => 'Estilo de navegación';

  @override
  String get topBar => 'Barra superior';

  @override
  String get leftSidebar => 'Barra lateral esquerda';

  @override
  String get showShuffleButton => 'Mostrar o botón Shuffle';

  @override
  String get showGenresButton => 'Botón Mostrar xéneros';

  @override
  String get showFavoritesButton => 'Mostrar botón de favoritos';

  @override
  String get showLibrariesInToolbar =>
      'Mostrar bibliotecas na barra de ferramentas';

  @override
  String get navbarAlwaysExpanded =>
      'Mostrar sempre as etiquetas da barra de navegación';

  @override
  String get showSeerrButton => 'Mostrar o botón de Descubrir';

  @override
  String get navbarOpacity => 'Opacidade da barra de navegación';

  @override
  String get navbarColor => 'Cor da barra de navegación';

  @override
  String get gray => 'Gris';

  @override
  String get darkBlue => 'Azul escuro';

  @override
  String get purple => 'Roxo';

  @override
  String get teal => 'Cerceta';

  @override
  String get navy => 'Mariña';

  @override
  String get charcoal => 'Carbón vexetal';

  @override
  String get brown => 'marrón';

  @override
  String get darkRed => 'Vermello Escuro';

  @override
  String get darkGreen => 'Verde escuro';

  @override
  String get slate => 'Lousa';

  @override
  String get indigo => 'Índigo';

  @override
  String get libraryDisplay => 'Exposición da biblioteca';

  @override
  String get posterSize => 'Tamaño do póster';

  @override
  String get extraLarge => 'Extra grande';

  @override
  String get imageType => 'Tipo de imaxe';

  @override
  String get posterLabel => 'Cartel';

  @override
  String get thumbnailLabel => 'Miniatura';

  @override
  String get bannerLabel => 'Bandeira';

  @override
  String get overridePerLibrarySettings =>
      'Anular a configuración por biblioteca';

  @override
  String get applyImageTypeToAllLibraries =>
      'Aplicar tipo de imaxe a todas as bibliotecas';

  @override
  String get multiServerLibraries => 'Bibliotecas multiservidor';

  @override
  String get showLibrariesFromAllServers =>
      'Mostra as bibliotecas de todos os servidores conectados';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Activar a vista de cartafoles';

  @override
  String get showFolderBrowsingOption =>
      'Mostrar a opción de navegación por cartafoles';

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
  String get groupItemsIntoCollections => 'Agrupar os elementos en coleccións';

  @override
  String get hideCollectionAssociatedItems =>
      'Ocultar os elementos asociados a coleccións ao navegar polas bibliotecas';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Aviso sobre a agrupación de bibliotecas';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Para usar esta opción, asegúrate de que as opcións de biblioteca \"Agrupar as películas en coleccións\" e/ou \"Agrupar as series en coleccións\" estean activadas na configuración de visualización da túa biblioteca no servidor.';

  @override
  String get libraryVisibility => 'Visibilidade da biblioteca';

  @override
  String get libraryVisibilityDescription =>
      'Alterna a visibilidade da páxina de inicio por biblioteca. Reinicia Moon TV para que os cambios teñan efecto.';

  @override
  String get showInNavigation => 'Mostrar na navegación';

  @override
  String get showInLatestMedia => 'Mostra nos últimos medios';

  @override
  String get sourceLibraries => 'Bibliotecas de orixe';

  @override
  String get unknown => 'Descoñecido';

  @override
  String get sourceCollections => 'Coleccións Fonte';

  @override
  String get excludedGenres => 'Xéneros excluídos';

  @override
  String get selectAll => 'Seleccione Todo';

  @override
  String itemsSelected(int count) {
    return '$count seleccionados';
  }

  @override
  String get mediaBar => 'Barra de medios';

  @override
  String get mediaSources => 'Fontes de medios';

  @override
  String get behavior => 'Comportamento';

  @override
  String get seconds => 'segundos';

  @override
  String get localPreviews => 'Vistas previas locais';

  @override
  String get localPreviewsDescription =>
      'Configura as vistas previas do tráiler, multimedia e audio.';

  @override
  String get mediaBarMode => 'Estilo de barra multimedia';

  @override
  String get mediaBarModeDescription =>
      'Escolla entre varios estilos de barra multimedia ou desactive a barra multimedia';

  @override
  String get mediaBarModeMoonfin => 'Clásico';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Desactivado';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Activar a barra multimedia';

  @override
  String get showFeaturedContentSlideshow =>
      'Mostrar presentación de diapositivas de contido destacado na casa';

  @override
  String get contentType => 'Tipo de contido';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Películas e programas de televisión';

  @override
  String get moviesOnly => 'Só películas';

  @override
  String get tvShowsOnly => 'Só programas de televisión';

  @override
  String get itemCount => 'Número de elementos';

  @override
  String get noneSelected => 'Ningún seleccionado';

  @override
  String get noneExcluded => 'Ningún excluído';

  @override
  String get autoAdvance => 'Avance automático';

  @override
  String get autoAdvanceSlides =>
      'Avanza automaticamente á seguinte diapositiva';

  @override
  String get autoAdvanceInterval => 'Intervalo de avance automático';

  @override
  String get trailerPreview => 'Vista previa do tráiler';

  @override
  String get autoPlayTrailers =>
      'Reproduce automaticamente tráilers na barra multimedia despois de 3 segundos';

  @override
  String get trailerAudio => 'Audio dos tráilers';

  @override
  String get enableTrailerAudio =>
      'Activar o audio dos tráilers na barra multimedia';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'Vista previa do episodio';

  @override
  String get mediaPreview => 'Vista previa multimedia';

  @override
  String get episodePreviewDescription =>
      'Xoga unha vista previa en liña de 30 segundos en tarxetas enfocadas, sobrepasadas ou presionadas durante moito tempo';

  @override
  String get mediaPreviewDescription =>
      'Xoga unha vista previa en liña de 30 segundos en tarxetas enfocadas, sobrepasadas ou presionadas durante moito tempo';

  @override
  String get previewAudio => 'Vista previa de audio';

  @override
  String get enablePreviewAudio =>
      'Activa o audio para as vistas previas do tráiler e dos episodios';

  @override
  String get latestMedia => 'Últimos Medios';

  @override
  String get recentlyReleased => 'Lanzado recentemente';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Os meus medios';

  @override
  String get myMediaSmall => 'Os meus medios (pequeno)';

  @override
  String get continueWatching => 'Seguir vendo';

  @override
  String get resumeAudio => 'Reanudar o audio';

  @override
  String get resumeBooks => 'Libros de curriculum vitae';

  @override
  String get activeRecordings => 'Gravacións activas';

  @override
  String get nextUp => 'A continuación';

  @override
  String get playlists => 'Listas de reprodución';

  @override
  String get liveTV => 'TV en directo';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Seccións de inicio';

  @override
  String get resetToDefaults => 'Restablecer os valores predeterminados';

  @override
  String get homeRowPosterSize => 'Tamaño do póster da fila de inicio';

  @override
  String get perRowImageTypeSelection => 'Selección de tipo de imaxe por fila';

  @override
  String get configureImageTypeForEachRow =>
      'Configure o tipo de imaxe para cada fila de inicio activada';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Combina Continuar vendo e Seguinte';

  @override
  String get combineBothRows =>
      'Combina ambas filas nunha única sección de inicio';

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
  String get fullScreenRows => 'Filas de inicio expandidas';

  @override
  String get fullScreenRowsDescription =>
      'Limita as filas de inicio a 1 fila por pantalla';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Tipo de imaxe por fila';

  @override
  String get perRowSettings => 'Configuración por fila';

  @override
  String get autoLogin => 'Inicio de sesión automático';

  @override
  String get lastUser => 'Último Usuario';

  @override
  String get currentUser => 'Usuario actual';

  @override
  String get alwaysAuthenticate => 'Autenticarse sempre';

  @override
  String get requirePasswordWithToken =>
      'Require contrasinal incluso co token almacenado';

  @override
  String get confirmExit => 'Confirmar a saída';

  @override
  String get showConfirmationBeforeExiting =>
      'Mostra a confirmación antes de saír';

  @override
  String get blockContentWithRatings =>
      'Bloquear contido coas seguintes clasificacións:';

  @override
  String get noContentRatingsFound =>
      'Aínda non se atoparon clasificacións de contido neste servidor.';

  @override
  String get couldNotLoadServerRatings =>
      'Non se puideron cargar as valoracións do servidor. Mostrando só as valoracións gardadas.';

  @override
  String get couldNotRefreshRatings =>
      'Non se puideron actualizar as valoracións do servidor. Mostrando valoracións gardadas.';

  @override
  String get enablePinCode => 'Activa o código PIN';

  @override
  String get requirePinToAccess => 'Solicita un PIN para acceder á túa conta';

  @override
  String get changePin => 'Cambiar o PIN';

  @override
  String get setNewPinCode => 'Establece un novo código PIN';

  @override
  String get removePin => 'Eliminar o PIN';

  @override
  String get removePinProtection => 'Eliminar a protección do código PIN';

  @override
  String get screensaver => 'Salvapantallas';

  @override
  String get inAppScreensaver => 'Salvapantallas na aplicación';

  @override
  String get enableBuiltInScreensaver =>
      'Activa o protector de pantalla integrado';

  @override
  String get mode => 'Modo';

  @override
  String get libraryArt => 'Biblioteca Arte';

  @override
  String get logo => 'Logotipo';

  @override
  String get clock => 'Reloxo';

  @override
  String get timeout => 'Tempo de espera';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Nivel de atenuación';

  @override
  String get maxAgeRating => 'Clasificación de idade máxima';

  @override
  String get any => 'Calquera';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Require clasificación de idade';

  @override
  String get onlyShowRatedContent => 'Mostra só contido clasificado';

  @override
  String get showClock => 'Mostrar o reloxo';

  @override
  String get displayClockDuringScreensaver =>
      'Mostra o reloxo durante o protector de pantalla';

  @override
  String get clockModeStatic => 'Estático';

  @override
  String get clockModeBouncing => 'Rebotando';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (críticos)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Público)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacrítico';

  @override
  String get metacriticUser => 'Metacritic (usuario)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Valoración da comunidade';

  @override
  String get ratings => 'Valoracións';

  @override
  String get additionalRatings => 'Valoracións adicionais';

  @override
  String get showMdbListAndTmdbRatings =>
      'Mostra as clasificacións de MDBList e TMDB';

  @override
  String get ratingLabels => 'Etiquetas de valoración';

  @override
  String get showLabelsNextToIcons =>
      'Mostra as etiquetas xunto ás iconas de valoración';

  @override
  String get ratingBadges => 'Insignias de valoración';

  @override
  String get showDecorativeBadges =>
      'Mostra distintivos decorativos detrás das valoracións';

  @override
  String get episodeRatings => 'Clasificación dos episodios';

  @override
  String get showRatingsOnEpisodes =>
      'Mostrar valoracións en episodios individuais';

  @override
  String get ratingSources => 'Fontes de valoración';

  @override
  String get ratingSourcesDescription =>
      'Activa e reordena as fontes de valoración que se mostran na aplicación';

  @override
  String get pluginLabel => 'Engadido Moonbase';

  @override
  String get pluginDetected => 'Complemento detectado';

  @override
  String get pluginNotDetected => 'Plugin non detectado';

  @override
  String get pluginDetectedDescription =>
      'Detectouse o complemento do servidor. A sincronización actívase automaticamente a primeira vez que se atopa o complemento.';

  @override
  String get pluginNotDetectedDescription =>
      'Actualmente non se detecta o complemento do servidor. A configuración local aínda usa os seus valores gardados ou os valores predeterminados integrados.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nVersión: $version';
  }

  @override
  String get availableServices => 'Servizos Dispoñibles';

  @override
  String get serverPluginSync => 'Sincronización do complemento do servidor';

  @override
  String get syncSettingsWithPlugin =>
      'Sincronizar a configuración co complemento do servidor';

  @override
  String get whatSyncControls => 'Que controla a sincronización';

  @override
  String get syncControlsDescription =>
      'A sincronización só controla se as configuracións respaldadas por complementos son enviadas ao servidor e extraídas do servidor. A selección de perfil e as accións de sincronización de perfil están na configuración de personalización cando a sincronización de complementos está activada.';

  @override
  String get recentRequests => 'Solicitudes recentes';

  @override
  String get recentlyAdded => 'Engadido recentemente';

  @override
  String get trending => 'Tendencias';

  @override
  String get popularMovies => 'Películas populares';

  @override
  String get movieGenres => 'Xéneros cinematográficos';

  @override
  String get upcomingMovies => 'Próximas películas';

  @override
  String get studios => 'Estudios';

  @override
  String get popularSeries => 'Serie Popular';

  @override
  String get seriesGenres => 'Xéneros da serie';

  @override
  String get upcomingSeries => 'Próxima serie';

  @override
  String get networks => 'Redes';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Descubrir';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults =>
      'Restablecer as filas aos valores predeterminados';

  @override
  String get enableSeerr => 'Activar Descubrir';

  @override
  String get showSeerrInNavigation =>
      'Mostrar Descubrir na navegación (debe configurarse no servidor)';

  @override
  String get seerrUnavailable =>
      'Non dispoñible porque Descubrir está desactivado no servidor.';

  @override
  String get nsfwFilter => 'Filtro NSFW';

  @override
  String get hideAdultContent => 'Ocultar contido para adultos nos resultados';

  @override
  String get seerrNotificationsSection => 'Notificacións';

  @override
  String get seerrNotifyNewRequestsTitle =>
      'Notificacións de solicitudes novas';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Avísame cando alguén envíe unha solicitude';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Actualizacións das solicitudes';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Aprobadas, rexeitadas e engadidas á túa biblioteca';

  @override
  String get seerrNotifyIssuesTitle => 'Actualizacións dos problemas';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Problemas novos, respostas e resolucións';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'Sesión iniciada como: $username';
  }

  @override
  String get discoverRows => 'Páxina de Descubrir';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Escolle as filas que queres ver na páxina de Descubrir. Arrastra para reordenar. A túa orde mantense nos teus outros dispositivos.';

  @override
  String get discoverRowsDescription =>
      'Escolle as filas que queres ver na páxina de Descubrir. Arrastra para reordenar.';

  @override
  String get enabled => 'Activado';

  @override
  String get hidden => 'Oculto';

  @override
  String get aboutTitle => 'Sobre';

  @override
  String versionValue(String version) {
    return 'Versión $version';
  }

  @override
  String get openSourceLicenses => 'Licenzas de código aberto';

  @override
  String get sourceCode => 'Código fonte';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Busca actualizacións agora';

  @override
  String get checksLatestDesktopRelease =>
      'Consulta a última versión de escritorio desta plataforma';

  @override
  String get youAreUpToDate => 'Estás ao día.';

  @override
  String get couldNotCheckForUpdates =>
      'Non se puideron buscar actualizacións neste momento.';

  @override
  String get noCompatibleUpdate =>
      'Non se atopou ningún paquete de actualización compatible para esta plataforma.';

  @override
  String get updateChecksNotSupported =>
      'As comprobacións de actualización non son compatibles nesta plataforma.';

  @override
  String get updateNotificationsDisabled =>
      'As notificacións de actualización están desactivadas.';

  @override
  String get pleaseWaitBeforeChecking => 'Agarde antes de comprobar de novo.';

  @override
  String get latestUpdateAlreadyShown =>
      'Xa se mostrou a última actualización.';

  @override
  String get updateAvailable => 'Actualización dispoñible.';

  @override
  String updateAvailableVersion(String version) {
    return 'Actualización dispoñible: v$version';
  }

  @override
  String get updateNotifications => 'Actualizar notificacións';

  @override
  String get showWhenUpdatesAvailable =>
      'Mostra cando hai actualizacións dispoñibles';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version dispoñible';
  }

  @override
  String get readReleaseNotes => 'Ler as notas da versión';

  @override
  String get downloadingUpdate => 'Descargando actualización...';

  @override
  String get updateDownloadFailed =>
      'Fallou a descarga da actualización. Téntao de novo.';

  @override
  String get openReleasesPage => 'Abre a páxina de lanzamentos';

  @override
  String get navigation => 'Navegación';

  @override
  String get watchedIndicatorsBackdrops => 'Indicadores observados, fondos';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Cor do foco, indicadores observados, fondos';

  @override
  String get navbarStyleToolbarAppearance =>
      'Estilo da barra de navegación, botóns da barra de ferramentas, aparencia';

  @override
  String get reorderToggleHomeRows => 'Reordena e alterna as filas de inicio';

  @override
  String get featuredContentAppearance => 'Contido destacado, aparencia';

  @override
  String get posterSizeImageTypeFolderView =>
      'Tamaño do póster, tipo de imaxe, vista do cartafol';

  @override
  String get mdbListTmdbRatingSources =>
      'MDBList, TMDB e fontes de clasificación';

  @override
  String get storageLimit => 'Límite de almacenamento';

  @override
  String get noLimit => 'Sen límite';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Límite da caché de imaxes';

  @override
  String get clearImageCache => 'Limpar a caché de imaxes';

  @override
  String get imageCacheCleared => 'Limpouse a caché de imaxes';

  @override
  String get clear => 'Limpar';

  @override
  String get browse => 'Explorar';

  @override
  String get seerr => 'Descubrir';

  @override
  String get noResults => 'Sen resultados';

  @override
  String get seerrAvailableStatus => 'Dispoñible';

  @override
  String get seerrRequestedStatus => 'Solicitado';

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
    return 'Descargando · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importando';

  @override
  String itemsCount(int count) {
    return '$count elementos';
  }

  @override
  String get seerrSettings => 'Configuración de Descubrir';

  @override
  String get requestMore => 'Solicita máis';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Solicitude';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Cancelar solicitude';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Xoga en Moon TV';

  @override
  String requestedByName(String name) {
    return 'Solicitado por $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Aprobar';

  @override
  String get declineAction => 'Declinar';

  @override
  String get similar => 'Semellante';

  @override
  String get recommendations => 'Recomendacións';

  @override
  String cancelRequestForTitle(String title) {
    return 'Cancelar a solicitude de \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Cancelar $count solicitudes de \"$title\"?';
  }

  @override
  String get keep => 'Manteña';

  @override
  String get itemNotFoundInLibrary =>
      'Non se atopou o elemento na túa biblioteca de Moon TV';

  @override
  String get errorSearchingLibrary =>
      'Produciuse un erro ao buscar na biblioteca';

  @override
  String budgetAmount(String amount) {
    return 'Orzamento: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Ingresos: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Solicitar $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Enviar solicitude';

  @override
  String get allSeasons => 'Todas as estacións';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Opcións avanzadas';

  @override
  String get noServiceServersConfigured =>
      'Non se configuraron servidores de servizo';

  @override
  String get server => 'Servidor';

  @override
  String get qualityProfile => 'Perfil de calidade';

  @override
  String get rootFolder => 'Cartafol raíz';

  @override
  String get showMore => 'Mostrar máis';

  @override
  String get appearances => 'Aparicións';

  @override
  String get crewSection => 'Tripulación';

  @override
  String ageValue(int age) {
    return 'idade $age';
  }

  @override
  String get noRequests => 'Sen solicitudes';

  @override
  String get pendingStatus => 'Pendente';

  @override
  String get declinedStatus => 'Rexeitou';

  @override
  String get partiallyAvailable => 'Dispoñible parcialmente';

  @override
  String get downloadingStatus => 'Descargando';

  @override
  String get approvedStatus => 'Aprobado';

  @override
  String get notRequestedStatus => 'Non solicitado';

  @override
  String get blocklistedStatus => 'Bloqueado';

  @override
  String get deletedStatus => 'Eliminado';

  @override
  String get failedStatus => 'Fallou';

  @override
  String get processingStatus => 'En proceso';

  @override
  String modifiedByName(String name) {
    return 'Modificado por $name';
  }

  @override
  String get completedStatus => 'Completada';

  @override
  String get requestErrorDuplicate => 'Este título xa se solicitou';

  @override
  String get requestErrorQuota => 'Acadaches o límite de solicitudes';

  @override
  String get requestErrorBlocklisted => 'Este título está na lista de bloqueo';

  @override
  String get requestErrorNoSeasons => 'Non quedan tempadas por solicitar';

  @override
  String get requestErrorPermission =>
      'Non tes permiso para facer esta solicitude';

  @override
  String get seerrRequestsTitle => 'Solicitudes';

  @override
  String get seerrIssuesTitle => 'Problemas';

  @override
  String get sortNewest => 'Máis recentes';

  @override
  String get sortLastModified => 'Última modificación';

  @override
  String get noIssues => 'Non hai problemas';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Quédanche $remaining de $limit solicitudes de películas';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Quédanche $remaining de $limit solicitudes de tempadas';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Forma parte de $name';
  }

  @override
  String get viewCollection => 'Ver a colección';

  @override
  String get requestCollection => 'Solicitar a colección';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total películas · $available dispoñibles';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Solicitar $count películas';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Solicitando $current de $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Solicitáronse $count películas';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Solicitáronse $ok de $total películas';
  }

  @override
  String get collectionAllRequested =>
      'Todas as películas xa están dispoñibles ou solicitadas';

  @override
  String get reportIssue => 'Informar dun problema';

  @override
  String get issueTypeVideo => 'Vídeo';

  @override
  String get issueTypeAudio => 'Audio';

  @override
  String get whatsWrong => 'Que ocorre?';

  @override
  String get allEpisodes => 'Todos os episodios';

  @override
  String get episode => 'Episodio';

  @override
  String get openStatus => 'Aberto';

  @override
  String get resolvedStatus => 'Resolto';

  @override
  String get resolveAction => 'Resolver';

  @override
  String get reopenAction => 'Reabrir';

  @override
  String reportedByName(String name) {
    return 'Informado por $name';
  }

  @override
  String commentsCount(int count) {
    return '$count comentarios';
  }

  @override
  String get addComment => 'Engadir un comentario';

  @override
  String get deleteIssueConfirm => 'Eliminar este problema?';

  @override
  String get submitReport => 'Enviar o informe';

  @override
  String get tmdbScore => 'Puntuación TMDB';

  @override
  String get releaseDateLabel => 'Data de lanzamento';

  @override
  String get firstAirDateLabel => 'Primeira cita de emisión';

  @override
  String get revenueLabel => 'Ingresos';

  @override
  String get runtimeLabel => 'Tempo de execución';

  @override
  String get budgetLabel => 'Orzamento';

  @override
  String get originalLanguageLabel => 'Lingua orixinal';

  @override
  String get seasonsLabel => 'Tempadas';

  @override
  String get episodesLabel => 'Episodios';

  @override
  String get access => 'Acceso';

  @override
  String get add => 'Engadir';

  @override
  String get address => 'Enderezo';

  @override
  String get analytics => 'Analítica';

  @override
  String get catalog => 'Catálogo';

  @override
  String get content => 'Contido';

  @override
  String get copy => 'Copiar';

  @override
  String get create => 'Crear';

  @override
  String get disable => 'Desactivar';

  @override
  String get done => 'Feito';

  @override
  String get edit => 'Editar';

  @override
  String get encoding => 'Codificación';

  @override
  String get error => 'Erro';

  @override
  String get forward => 'Avanzar';

  @override
  String get general => 'Xeral';

  @override
  String get go => 'Vaia';

  @override
  String get install => 'Instalar';

  @override
  String get installed => 'Instalado';

  @override
  String get interval => 'Intervalo';

  @override
  String get name => 'Nome';

  @override
  String get networking => 'Rede';

  @override
  String get next => 'Seguinte';

  @override
  String get path => 'Camiño';

  @override
  String get paused => 'En pausa';

  @override
  String get permissions => 'Permisos';

  @override
  String get play => 'Reproducir';

  @override
  String get pause => 'Pausa';

  @override
  String get processing => 'Procesamento';

  @override
  String get profile => 'Perfil';

  @override
  String get provider => 'Provedor';

  @override
  String get refresh => 'Actualizar';

  @override
  String get remote => 'Mando a distancia';

  @override
  String get rename => 'Cambiar o nome';

  @override
  String get revoke => 'Revogar';

  @override
  String get role => 'Papel';

  @override
  String get root => 'Raíz';

  @override
  String get run => 'Corre';

  @override
  String get search => 'Buscar';

  @override
  String get select => 'Seleccione';

  @override
  String get send => 'Enviar';

  @override
  String get sessions => 'Sesións';

  @override
  String get set => 'Establecer';

  @override
  String get status => 'Estado';

  @override
  String get stop => 'Deter';

  @override
  String get streaming => 'Transmisión en directo';

  @override
  String get time => 'Tempo';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Desinstalar';

  @override
  String get up => 'Arriba';

  @override
  String get update => 'Actualizar';

  @override
  String get upload => 'Cargar';

  @override
  String get unmute => 'Activar o silencio';

  @override
  String get mute => 'Silenciar';

  @override
  String get branding => 'Marca';

  @override
  String get adminDrawerDashboard => 'Panel de control';

  @override
  String get adminDrawerAnalytics => 'Analítica';

  @override
  String get adminDrawerSettings => 'Configuración';

  @override
  String get adminDrawerBranding => 'Marca';

  @override
  String get adminDrawerUsers => 'Usuarios';

  @override
  String get adminDrawerLibraries => 'Bibliotecas';

  @override
  String get adminDrawerDisplay => 'Visualización';

  @override
  String get adminDrawerMetadata => 'Metadatos';

  @override
  String get adminDrawerNfo => 'Configuración NFO';

  @override
  String get adminDrawerTranscoding => 'Transcodificación';

  @override
  String get adminDrawerResume => 'Retomar';

  @override
  String get adminDrawerStreaming => 'Transmisión en directo';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Dispositivos';

  @override
  String get adminDrawerActivity => 'Actividade';

  @override
  String get adminDrawerNetworking => 'Rede';

  @override
  String get adminDrawerApiKeys => 'Claves API';

  @override
  String get adminDrawerBackups => 'Copias de seguridade';

  @override
  String get adminDrawerLogs => 'Rexistros';

  @override
  String get adminDrawerScheduledTasks => 'Tarefas programadas';

  @override
  String get adminDrawerPlugins => 'Complementos';

  @override
  String get adminDrawerRepositories => 'Repositorios';

  @override
  String get adminDrawerLiveTv => 'TV en directo';

  @override
  String get adminExitTooltip => 'Saír do administrador';

  @override
  String get adminDashboardLoadFailed => 'Produciuse un erro ao cargar o panel';

  @override
  String get adminMediaOverview => 'Visión xeral dos medios';

  @override
  String get adminMediaTotalsError =>
      'Non se puideron cargar os totais de medios do servidor.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Unha lectura rápida sobre canto contido hai neste servidor.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Actualizacións de complementos dispoñibles: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Complementos que requiren reinicio: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Tarefas programadas fallidas: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Entradas recentes de aviso/erro: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Distribución de medios';

  @override
  String get analyticsVideoCodecs => 'Códecs de vídeo';

  @override
  String get analyticsAudioCodecs => 'Codecs de audio';

  @override
  String get analyticsContainers => 'Contenedores';

  @override
  String get analyticsTopGenres => 'Xéneros principais';

  @override
  String get analyticsReleaseYears => 'Anos de lanzamento';

  @override
  String get analyticsContentRatings => 'Valoracións do contido';

  @override
  String get analyticsRuntimeBuckets => 'Cubos de tempo de execución';

  @override
  String get analyticsFileFormats => 'Formatos de ficheiros';

  @override
  String get analyticsNoData => 'Non hai datos dispoñibles.';

  @override
  String get adminServerInfo => 'Información do servidor';

  @override
  String get adminRestartPending => 'Reiniciar pendente';

  @override
  String get adminServerPaths => 'Rutas do servidor';

  @override
  String get adminServerActions => 'Accións do servidor';

  @override
  String get adminRestartServer => 'Reinicie o servidor';

  @override
  String get adminShutdownServer => 'Apagar o servidor';

  @override
  String get adminScanLibraries => 'Escanear bibliotecas';

  @override
  String get adminLibraryScanStarted => 'Comezou a exploración da biblioteca';

  @override
  String errorGeneric(String error) {
    return 'Erro: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Reinicio do servidor en curso';

  @override
  String get adminServerRebootMessage =>
      'Reinicio do servidor en curso, reinicie Moon TV';

  @override
  String get adminActiveSessions => 'Sesións activas';

  @override
  String get adminSessionsLoadFailed =>
      'Produciuse un erro ao cargar as sesións';

  @override
  String get adminNoActiveSessions => 'Non hai sesións activas';

  @override
  String get adminRecentActivity => 'Actividade recente';

  @override
  String get adminNoRecentActivity => 'Non hai actividade recente';

  @override
  String adminCommandFailed(String error) {
    return 'Fallou o comando: $error';
  }

  @override
  String get adminSendMessage => 'Enviar mensaxe';

  @override
  String get adminMessageTextHint => 'Texto da mensaxe';

  @override
  String get adminSetVolume => 'Establecer volume';

  @override
  String get sessionPrev => 'Ant.';

  @override
  String get sessionRewind => 'Rebobinar';

  @override
  String get sessionForward => 'Avanzar';

  @override
  String get sessionNext => 'Seguinte';

  @override
  String get sessionVolumeDown => 'Vol -';

  @override
  String get sessionVolumeUp => 'Vol +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Agora xogando';

  @override
  String get volume => 'Volume';

  @override
  String get actions => 'Accións';

  @override
  String get videoCodec => 'Códec de vídeo';

  @override
  String get audioCodec => 'Codec de audio';

  @override
  String get hwAccel => 'Acel. HW';

  @override
  String get completion => 'Finalización';

  @override
  String get direct => 'Directo';

  @override
  String get adminDisconnect => 'Desconectar';

  @override
  String get failedToLoad => 'Produciuse un erro ao cargar';

  @override
  String get adminClearDates => 'Datas claras';

  @override
  String get adminActivitySeverityAll => 'Todas as gravidades';

  @override
  String get adminActivityDateRange => 'Intervalo de datas';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Produciuse un erro ao cargar o rexistro de actividade: $error';
  }

  @override
  String get adminNoActivityEntries => 'Non hai entradas de actividade';

  @override
  String get adminEditDeviceName => 'Editar o nome do dispositivo';

  @override
  String get adminCustomName => 'Nome personalizado';

  @override
  String get adminDeviceNameUpdated => 'Actualizouse o nome do dispositivo';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Produciuse un erro ao actualizar o dispositivo: $error';
  }

  @override
  String get adminDeleteDevice => 'Eliminar dispositivo';

  @override
  String get adminDeviceDeleted => 'Eliminouse o dispositivo';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Produciuse un erro ao eliminar o dispositivo: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Eliminar o dispositivo \'$name\'? O usuario terá que iniciar sesión de novo neste dispositivo.';
  }

  @override
  String get adminDeleteAllDevices => 'Eliminar todos os dispositivos';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Eliminar $count dispositivos? Os usuarios afectados terán que iniciar sesión de novo. O teu dispositivo actual non se verá afectado.';
  }

  @override
  String get adminDevicesDeletedAll => 'Elimináronse os dispositivos';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Elimináronse algúns dispositivos; $count non se puideron eliminar.';
  }

  @override
  String get adminDevicesLoadFailed =>
      'Produciuse un erro ao cargar os dispositivos';

  @override
  String get adminSearchDevices => 'Busca dispositivos';

  @override
  String get adminThisDevice => 'Este dispositivo';

  @override
  String get adminEditName => 'Editar o nome';

  @override
  String get adminLibrariesLoadFailed =>
      'Produciuse un erro ao cargar as bibliotecas';

  @override
  String get adminNoLibraries => 'Non hai bibliotecas configuradas';

  @override
  String get adminScanAllLibraries => 'Escanear todas as bibliotecas';

  @override
  String get adminAddLibrary => 'Engadir biblioteca';

  @override
  String adminScanFailed(String error) {
    return 'Produciuse un erro ao iniciar a exploración: $error';
  }

  @override
  String get adminRenameLibrary => 'Cambiar o nome da biblioteca';

  @override
  String get adminNewName => 'Novo nome';

  @override
  String adminLibraryRenamed(String name) {
    return 'Renomeouse a biblioteca como \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Produciuse un erro ao renomear: $error';
  }

  @override
  String get adminDeleteLibrary => 'Eliminar biblioteca';

  @override
  String adminLibraryDeleted(String name) {
    return 'Eliminouse a biblioteca \"$name\"';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Produciuse un erro ao eliminar a biblioteca: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Produciuse un erro ao engadir o camiño: $error';
  }

  @override
  String get adminRemovePath => 'Eliminar o camiño';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Quitar \"$path\" desta biblioteca?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Produciuse un erro ao quitar o camiño: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Gardáronse as opcións da biblioteca';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Produciuse un erro ao gardar as opcións: $error';
  }

  @override
  String get adminLibraryLoadFailed =>
      'Produciuse un erro ao cargar a biblioteca';

  @override
  String get adminNoMediaPaths => 'Non se configuraron rutas multimedia';

  @override
  String get adminAddPath => 'Engadir camiño';

  @override
  String get adminBrowseFilesystem =>
      'Explorar o sistema de ficheiros do servidor:';

  @override
  String get adminSaveOptions => 'Opcións de gardar';

  @override
  String get adminPreferredMetadataLanguage => 'Idioma de metadatos preferido';

  @override
  String get adminMetadataLanguageHint => 'p.ex. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Código de país de metadatos';

  @override
  String get adminMetadataCountryHint => 'p.ex. EU, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Camiños';

  @override
  String get adminLibraryTabOptions => 'Opcións';

  @override
  String get adminLibraryTabDownloaders => 'Descargadores';

  @override
  String get adminLibMetadataSavers => 'Gardadores de metadatos';

  @override
  String get adminLibSubtitleDownloaders => 'Descargadores de subtítulos';

  @override
  String get adminLibLyricDownloaders => 'Descargadores de letras';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Descargadores de metadatos: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Obtedores de imaxes: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Este servidor non ofrece ningún descargador para este tipo de biblioteca.';

  @override
  String get adminLibrarySectionGeneral => 'Xeral';

  @override
  String get adminLibrarySectionMetadata => 'Metadatos';

  @override
  String get adminLibrarySectionEmbedded => 'Información incrustada';

  @override
  String get adminLibrarySectionSubtitles => 'Subtítulos';

  @override
  String get adminLibrarySectionImages => 'Imaxes';

  @override
  String get adminLibrarySectionSeries => 'Series';

  @override
  String get adminLibrarySectionMusic => 'Música';

  @override
  String get adminLibrarySectionMovies => 'Películas';

  @override
  String get adminLibRealtimeMonitor => 'Activar a supervisión en tempo real';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Detecta os cambios nos ficheiros e procésaos automaticamente.';

  @override
  String get adminLibArchiveMediaFiles =>
      'Tratar os arquivos como ficheiros multimedia';

  @override
  String get adminLibEnablePhotos => 'Mostrar as fotos';

  @override
  String get adminLibSaveLocalMetadata =>
      'Gardar as ilustracións nos cartafoles multimedia';

  @override
  String get adminLibRefreshInterval =>
      'Actualización automática dos metadatos';

  @override
  String get adminLibRefreshNever => 'Nunca';

  @override
  String get adminLibDefault => 'Predeterminado';

  @override
  String get adminLibDisplayTitle => 'Visualización';

  @override
  String get adminLibDisplaySection => 'Visualización da biblioteca';

  @override
  String get adminLibFolderView =>
      'Mostrar unha vista de cartafoles para ver os cartafoles multimedia simples';

  @override
  String get adminLibSpecialsInSeasons =>
      'Mostrar os especiais dentro das tempadas nas que se emitiron';

  @override
  String get adminLibGroupMovies => 'Agrupar as películas en coleccións';

  @override
  String get adminLibGroupShows => 'Agrupar as series en coleccións';

  @override
  String get adminLibExternalSuggestions =>
      'Mostrar contido externo nas suxestións';

  @override
  String get adminLibDateAddedSection => 'Comportamento da data de engadido';

  @override
  String get adminLibDateAddedLabel => 'Usar a data de engadido de';

  @override
  String get adminLibDateAddedImport => 'Data de exploración na biblioteca';

  @override
  String get adminLibDateAddedFile => 'Data de creación do ficheiro';

  @override
  String get adminLibMetadataTitle => 'Metadatos e imaxes';

  @override
  String get adminLibMetadataLangSection => 'Idioma de metadatos preferido';

  @override
  String get adminLibChaptersSection => 'Capítulos';

  @override
  String get adminLibDummyChapterDuration =>
      'Duración dos capítulos simulados (segundos)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Duración dos capítulos xerados para o contido que non ten ningún. Establece 0 para desactivalo.';

  @override
  String get adminLibChapterImageResolution =>
      'Resolución das imaxes dos capítulos';

  @override
  String get adminLibNfoTitle => 'Configuración NFO';

  @override
  String get adminLibNfoHelp =>
      'Os metadatos NFO son compatibles con Kodi e clientes similares. A configuración aplícase a todas as bibliotecas que gardan metadatos NFO.';

  @override
  String get adminLibKodiUser =>
      'Usuario do que se gardarán os datos de visualización nos ficheiros NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Gardar os camiños das imaxes nos ficheiros NFO';

  @override
  String get adminLibPathSubstitution =>
      'Activar a substitución de camiños para os camiños de imaxe dos NFO';

  @override
  String get adminLibExtraThumbs =>
      'Copiar as imaxes de extrafanart nun cartafol extrathumbs';

  @override
  String get adminLibNone => 'Ningún';

  @override
  String adminLibRefreshDays(int days) {
    return '$days días';
  }

  @override
  String get adminLibEmbeddedTitles => 'Usar os títulos incrustados';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Usar os títulos incrustados para os extras';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Usar a información de episodio incrustada';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Permitir os subtítulos incrustados';

  @override
  String get adminLibEmbeddedAllowAll => 'Permitir todo';

  @override
  String get adminLibEmbeddedAllowText => 'Só texto';

  @override
  String get adminLibEmbeddedAllowImage => 'Só imaxe';

  @override
  String get adminLibEmbeddedAllowNone => 'Ningún';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Omitir a descarga se hai subtítulos incrustados';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Omitir a descarga se a pista de audio coincide co idioma de descarga';

  @override
  String get adminLibRequirePerfectMatch =>
      'Esixir unha coincidencia perfecta dos subtítulos';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Gardar os subtítulos nos cartafoles multimedia';

  @override
  String get adminLibChapterImageExtraction =>
      'Extraer as imaxes dos capítulos';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Extraer as imaxes dos capítulos durante a exploración da biblioteca';

  @override
  String get adminLibTrickplayExtraction =>
      'Activar a extracción de imaxes de Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Extraer as imaxes de Trickplay durante a exploración da biblioteca';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Gardar as imaxes de Trickplay nos cartafoles multimedia';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Combinar automaticamente as series repartidas en varios cartafoles';

  @override
  String get adminLibSeasonZeroName => 'Nome que se mostra para a tempada cero';

  @override
  String get adminLibLufsScan =>
      'Activar a análise LUFS para a normalización do audio';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Preferir a etiqueta de artistas non estándar';

  @override
  String get adminLibAutoAddToCollection =>
      'Engadir automaticamente as películas ás coleccións';

  @override
  String get adminLibraryNameRequired => 'O nome da biblioteca é necesario';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Produciuse un erro ao crear a biblioteca: $error';
  }

  @override
  String get adminLibraryName => 'Nome da biblioteca';

  @override
  String get adminSelectedPaths => 'Camiños seleccionados:';

  @override
  String get adminNoPathsAdded =>
      'Non se engadiron camiños (pódense engadir máis tarde)';

  @override
  String get adminCreateLibrary => 'Crear biblioteca';

  @override
  String get paths => 'Camiños:';

  @override
  String get adminDisableUser => 'Desactivar Usuario';

  @override
  String get adminEnableUser => 'Activar Usuario';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Desactivar a $name? Non poderá iniciar sesión.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Activar a $name? Poderá iniciar sesión de novo.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Desactivouse o usuario \"$name\"';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Activouse o usuario \"$name\"';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Produciuse un erro ao actualizar a política do usuario: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Produciuse un erro ao cargar os usuarios';

  @override
  String get adminSearchUsers => 'Busca usuarios';

  @override
  String get adminEditUser => 'Editar Usuario';

  @override
  String get adminAddUser => 'Engadir usuario';

  @override
  String adminUserCreateFailed(String error) {
    return 'Produciuse un erro ao crear o usuario: $error';
  }

  @override
  String get adminCreateUser => 'Crear usuario';

  @override
  String get adminPasswordOptional => 'Contrasinal (opcional)';

  @override
  String get adminUsernameRequired =>
      'O nome de usuario non pode estar baleiro';

  @override
  String get adminNoProfileChanges => 'Non hai cambios de perfil para gardar';

  @override
  String get adminProfileSaved => 'Perfil gardado';

  @override
  String adminSaveFailed(String error) {
    return 'Produciuse un erro ao gardar: $error';
  }

  @override
  String get adminPermissionsSaved => 'Permisos gardados';

  @override
  String get adminPasswordsMismatch => 'Os contrasinais non coinciden';

  @override
  String adminFailed(String error) {
    return 'Fallou: $error';
  }

  @override
  String get adminUserLoadFailed => 'Produciuse un erro ao cargar o usuario';

  @override
  String get adminBackToUsers => 'Volver a Usuarios';

  @override
  String get adminSaveProfile => 'Gardar o perfil';

  @override
  String get adminDeleteUser => 'Eliminar usuario';

  @override
  String get admin => 'Admin';

  @override
  String get adminFullAccessWarning =>
      'Os administradores teñen acceso completo ao servidor. Concede con precaución.';

  @override
  String get administrator => 'Administrador';

  @override
  String get adminHiddenUser => 'Usuario oculto';

  @override
  String get disabled => 'Desactivado';

  @override
  String get adminAllowMediaPlayback => 'Permitir a reprodución multimedia';

  @override
  String get adminAllowAudioTranscoding =>
      'Permitir a transcodificación de audio';

  @override
  String get adminAllowVideoTranscoding =>
      'Permitir a transcodificación de vídeo';

  @override
  String get adminAllowRemuxing => 'Permitir a remuxaxe';

  @override
  String get adminForceRemoteTranscoding =>
      'Forzar a transcodificación da fonte remota';

  @override
  String get adminAllowContentDeletion => 'Permitir a eliminación de contido';

  @override
  String get adminAllowContentDownloading => 'Permitir a descarga de contido';

  @override
  String get adminAllowPublicSharing => 'Permitir compartir en público';

  @override
  String get adminAllowRemoteControl =>
      'Permitir o control remoto doutros usuarios';

  @override
  String get adminAllowSharedDeviceControl =>
      'Permitir o control de dispositivos compartidos';

  @override
  String get adminAllowRemoteAccess => 'Permitir o acceso remoto';

  @override
  String get adminRemoteBitrateLimit =>
      'Límite de bitrate de cliente remoto (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Deixe baleiro sen límite';

  @override
  String get adminMaxActiveSessions => 'Máximo de sesións activas';

  @override
  String get adminAllowLiveTvAccess => 'Permitir o acceso á TV en directo';

  @override
  String get adminAllowLiveTvManagement =>
      'Permitir a xestión de TV en directo';

  @override
  String get adminAllowCollectionManagement =>
      'Permitir a xestión da recadación';

  @override
  String get adminAllowSubtitleManagement => 'Permitir a xestión de subtítulos';

  @override
  String get adminAllowLyricManagement => 'Permitir a xestión da letra';

  @override
  String get adminSavePermissions => 'Gardar permisos';

  @override
  String get adminEnableAllLibraryAccess =>
      'Activa o acceso a todas as bibliotecas';

  @override
  String get adminSaveAccess => 'Gardar acceso';

  @override
  String get adminChangePassword => 'Cambiar contrasinal';

  @override
  String get adminNewPassword => 'Contrasinal novo';

  @override
  String get adminConfirmPassword => 'Confirme o contrasinal';

  @override
  String get adminSetPassword => 'Establecer contrasinal';

  @override
  String get adminResetPassword => 'Restablecer o contrasinal';

  @override
  String get adminPasswordReset => 'Restablecer o contrasinal';

  @override
  String get adminPasswordUpdated => 'Contrasinal actualizado';

  @override
  String get adminUserSettings => 'Configuración de usuario';

  @override
  String get adminLibraryAccess => 'Acceso á biblioteca';

  @override
  String get adminDeviceAndChannelAccess => 'Acceso ao dispositivo e á canle';

  @override
  String get adminEnableAllDevices => 'Activa o acceso a todos os dispositivos';

  @override
  String get adminEnableAllChannels => 'Activa o acceso a todas as canles';

  @override
  String get adminParentalControl => 'Control parental';

  @override
  String get adminMaxParentalRating =>
      'Clasificación parental máxima permitida';

  @override
  String get adminMaxParentalRatingHint =>
      'O contido cunha clasificación superior ocultarase a este usuario.';

  @override
  String get adminParentalRatingNone => 'Ningunha';

  @override
  String get adminBlockUnratedItems =>
      'Bloquear os elementos sen clasificación ou con clasificación non recoñecida';

  @override
  String get adminUnratedBook => 'Libros';

  @override
  String get adminUnratedChannelContent => 'Canles';

  @override
  String get adminUnratedLiveTvChannel => 'TV en directo';

  @override
  String get adminUnratedMovie => 'Películas';

  @override
  String get adminUnratedMusic => 'Música';

  @override
  String get adminUnratedTrailer => 'Tráilers';

  @override
  String get adminUnratedSeries => 'Series';

  @override
  String get adminAccessSchedules => 'Horarios de acceso';

  @override
  String get adminAccessSchedulesHint =>
      'Permite o acceso só durante os horarios programados a continuación. Se non se define ningún horario, o acceso permítese todo o día.';

  @override
  String get adminAddSchedule => 'Engadir un horario';

  @override
  String get adminScheduleDay => 'Día';

  @override
  String get adminScheduleStart => 'Inicio';

  @override
  String get adminScheduleEnd => 'Fin';

  @override
  String get adminDayEveryday => 'Todos os días';

  @override
  String get adminDayWeekday => 'Día laborable';

  @override
  String get adminDayWeekend => 'Fin de semana';

  @override
  String get adminDaySunday => 'Domingo';

  @override
  String get adminDayMonday => 'Luns';

  @override
  String get adminDayTuesday => 'Martes';

  @override
  String get adminDayWednesday => 'Mércores';

  @override
  String get adminDayThursday => 'Xoves';

  @override
  String get adminDayFriday => 'Venres';

  @override
  String get adminDaySaturday => 'Sábado';

  @override
  String get adminAllowedTags => 'Etiquetas permitidas';

  @override
  String get adminAllowedTagsHint =>
      'Só se mostra o contido con estas etiquetas. Déixao baleiro para permitir todo.';

  @override
  String get adminBlockedTags => 'Etiquetas bloqueadas';

  @override
  String get adminBlockedTagsHint =>
      'O contido con estas etiquetas ocúltase a este usuario.';

  @override
  String get adminAddTag => 'Engadir unha etiqueta';

  @override
  String get adminEnabledDevices => 'Dispositivos activados';

  @override
  String get adminEnabledChannels => 'Canles activadas';

  @override
  String get adminAuthProvider => 'Provedor de autenticación';

  @override
  String get adminPasswordResetProvider =>
      'Provedor de restablecemento do contrasinal';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Máximo de intentos de inicio de sesión fallidos antes do bloqueo';

  @override
  String get adminLoginAttemptsHint =>
      'Establece 0 para o valor predeterminado, ou -1 para desactivar o bloqueo.';

  @override
  String get adminSyncPlayAccess => 'Acceso a SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Permitir crear grupos e unirse a eles';

  @override
  String get adminSyncPlayJoin => 'Permitir unirse a grupos';

  @override
  String get adminSyncPlayNone => 'Sen acceso';

  @override
  String get adminContentDeletionFolders =>
      'Permitir a eliminación de contido de';

  @override
  String get adminResetPasswordWarning =>
      'Isto eliminará o contrasinal. O usuario poderá iniciar sesión sen contrasinal.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'O servidor devolveu HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Seguro que queres eliminar a $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Eliminouse o usuario \"$name\"';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Produciuse un erro ao eliminar o usuario: $error';
  }

  @override
  String get adminCreateApiKey => 'Crear clave de API';

  @override
  String get adminAppName => 'Nome da aplicación';

  @override
  String get adminApiKeyCreated => 'Clave da API creada';

  @override
  String get adminApiKeyCreatedNoToken =>
      'A chave creouse correctamente. O servidor non devolveu o token. Comproba as claves da API do servidor.';

  @override
  String get adminKeyCopied => 'Copiouse a clave no portapapeis';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Produciuse un erro ao crear a clave: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Falta o token de chave na resposta do servidor';

  @override
  String get adminRevokeApiKey => 'Revogar a chave da API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Revogar a clave de $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Revogouse a chave da API';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Produciuse un erro ao revogar a clave: $error';
  }

  @override
  String get adminApiKeysLoadFailed =>
      'Produciuse un erro ao cargar as claves da API';

  @override
  String get adminApiKeysTitle => 'Claves API';

  @override
  String get adminCreateKey => 'Crear clave';

  @override
  String get adminNoApiKeys => 'Non se atoparon chaves API';

  @override
  String get adminUnknownApp => 'Aplicación descoñecida';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nCreada: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Crear unha copia de seguranza';

  @override
  String get adminBackupInclude =>
      'Escolle que queres incluír na copia de seguranza.';

  @override
  String get adminBackupDatabase => 'Base de datos';

  @override
  String get adminBackupDatabaseAlways => 'Sempre incluída';

  @override
  String get adminBackupMetadata => 'Metadatos';

  @override
  String get adminBackupSubtitles => 'Subtítulos';

  @override
  String get adminBackupTrickplay => 'Imaxes de Trickplay';

  @override
  String get adminCreatingBackup => 'Creando copia de seguranza...';

  @override
  String get adminBackupCreated => 'Creouse a copia de seguranza correctamente';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Produciuse un erro ao crear a copia de seguranza: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Falta a ruta da copia de seguranza na resposta do servidor';

  @override
  String adminBackupManifest(String name) {
    return 'Manifesto: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Produciuse un erro ao cargar o manifesto: $error';
  }

  @override
  String get adminConfirmRestore => 'Confirmar a restauración';

  @override
  String get adminRestoringBackup => 'Restaurando a copia de seguranza...';

  @override
  String adminRestoreFailed(String error) {
    return 'Produciuse un erro ao restaurar a copia de seguranza: $error';
  }

  @override
  String get adminBackupsLoadFailed =>
      'Produciuse un erro ao cargar as copias de seguranza';

  @override
  String get adminCreateBackup => 'Crear copia de seguranza';

  @override
  String get adminNoBackups => 'Non se atoparon copias de seguranza';

  @override
  String get adminViewDetails => 'Ver detalles';

  @override
  String get restore => 'Restaurar';

  @override
  String get adminLogsLoadFailed =>
      'Produciuse un erro ao cargar os rexistros do servidor';

  @override
  String get adminNoLogFiles => 'Non se atoparon ficheiros de rexistro';

  @override
  String get adminLogCopied => 'Copiouse o rexistro no portapapeis';

  @override
  String get adminSaveLogFile => 'Gardar ficheiro de rexistro';

  @override
  String adminSavedTo(String path) {
    return 'Gardouse en $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Produciuse un erro ao gardar o ficheiro: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Produciuse un erro ao cargar $fileName';
  }

  @override
  String get adminSearchInLog => 'Busca no rexistro';

  @override
  String get adminNoMatchingLines => 'Non hai liñas coincidentes';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Produciuse un erro ao cargar as tarefas: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Non se atoparon tarefas programadas';

  @override
  String get adminNoTasksMatchFilter =>
      'Ningunha tarefa coincide co filtro actual';

  @override
  String adminTaskStartFailed(String error) {
    return 'Produciuse un erro ao iniciar a tarefa: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Produciuse un erro ao deter a tarefa: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Produciuse un erro ao cargar a tarefa: $error';
  }

  @override
  String get adminRunNow => 'Corre agora';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Produciuse un erro ao quitar o disparador: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Produciuse un erro ao engadir o disparador: $error';
  }

  @override
  String get adminLastExecution => 'Última Execución';

  @override
  String get adminTriggers => 'Disparadores';

  @override
  String get adminAddTrigger => 'Engadir disparador';

  @override
  String get adminNoTriggers => 'Non hai activadores configurados';

  @override
  String get adminTriggerType => 'Tipo de disparador';

  @override
  String get adminTimeLimit => 'Límite de tempo (opcional)';

  @override
  String get adminNoLimit => 'Sen límite';

  @override
  String adminHours(String hours) {
    return '$hours hora(s)';
  }

  @override
  String get adminDayOfWeek => 'Día da semana';

  @override
  String get adminSearchPlugins => 'Busca complementos...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Produciuse un erro ao activar ou desactivar o complemento: $error';
  }

  @override
  String get adminUninstallPlugin => 'Desinstalar o complemento';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Seguro que queres desinstalar \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Produciuse un erro ao desinstalar o complemento: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Produciuse un erro ao instalar o paquete: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Produciuse un erro ao instalar a actualización: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Produciuse un erro ao cargar os complementos: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Ningún complemento coincide coa túa busca';

  @override
  String get adminNoPluginsInstalled => 'Non hai complementos instalados';

  @override
  String adminInstallUpdate(String version) {
    return 'Instalar a actualización (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Produciuse un erro ao cargar o catálogo: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Ningún paquete coincide coa túa busca';

  @override
  String get adminNoPackagesAvailable => 'Non hai paquetes dispoñibles';

  @override
  String get adminExperimentalIntegration => 'Integración experimental';

  @override
  String get adminExperimentalWarning =>
      'A integración da configuración do complemento aínda é experimental. É posible que algunhas páxinas de configuración non se mostren correctamente.';

  @override
  String get continueAction => 'Continuar';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" quitarase despois de reiniciar o servidor';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Produciuse un erro ao desinstalar: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Actualizando \"$name\" á v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'Non se puido abrir a configuración: falta o token de autenticación.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Produciuse un erro ao cargar o complemento: $error';
  }

  @override
  String get adminPluginNotFound => 'Non se atopou o complemento';

  @override
  String adminPluginVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get adminEnablePlugin => 'Activar o complemento';

  @override
  String get adminPluginSettingsPage =>
      'Páxina de configuración do complemento';

  @override
  String get adminRevisionHistory => 'Historial de revisións';

  @override
  String get adminNoChangelog => 'Non hai rexistro de cambios dispoñible.';

  @override
  String get adminRemoveRepository => 'Eliminar repositorio';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Seguro que queres quitar \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Produciuse un erro ao gardar os repositorios: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Produciuse un erro ao cargar os repositorios: $error';
  }

  @override
  String get adminRepositoryNameHint => 'p.ex. Establo Jellyfin';

  @override
  String get adminRepositoryUrl => 'URL do repositorio';

  @override
  String get adminAddEntry => 'Engadir entrada';

  @override
  String get adminInvalidUrl => 'URL non válido';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Non foi posible cargar a configuración do complemento: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Non foi posible abrir $uri';
  }

  @override
  String get adminOpenInBrowser => 'Abrir no navegador';

  @override
  String get adminOpenExternally => 'Abrir externamente';

  @override
  String get adminGeneralSettings => 'Configuración xeral';

  @override
  String get adminServerName => 'Nome do servidor';

  @override
  String get adminPreferredMetadataCountry => 'País de metadatos preferido';

  @override
  String get adminCachePath => 'Ruta da caché';

  @override
  String get adminMetadataPath => 'Camiño dos metadatos';

  @override
  String get adminLibraryScanConcurrency =>
      'Simultánea de exploración da biblioteca';

  @override
  String get adminParallelImageEncodingLimit =>
      'Límite de codificación de imaxes paralelas';

  @override
  String get adminSlowResponseThreshold => 'Limiar de resposta lenta (ms)';

  @override
  String get adminBrandingSaved => 'Gardouse a configuración de marca';

  @override
  String get adminBrandingLoadFailed =>
      'Produciuse un erro ao cargar a configuración de marca';

  @override
  String get adminLoginDisclaimer =>
      'Exención de responsabilidade de inicio de sesión';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML que aparece debaixo do formulario de inicio de sesión';

  @override
  String get adminCustomCss => 'CSS personalizado';

  @override
  String get adminCustomCssHint => 'CSS personalizado aplicado á interface web';

  @override
  String get adminEnableSplashScreen => 'Activar a pantalla de inicio';

  @override
  String get adminStreamingSaved => 'Gardouse a configuración de emisión';

  @override
  String get adminStreamingLoadFailed =>
      'Produciuse un erro ao cargar a configuración de streaming';

  @override
  String get adminStreamingDescription =>
      'Establece límites de bitrate de transmisión global para conexións remotas.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Límite de taxa de bits do cliente remoto (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Deixa baleiro ou 0 para ilimitado';

  @override
  String get adminPlaybackSaved => 'Gardouse a configuración de reprodución';

  @override
  String get adminPlaybackLoadFailed =>
      'Produciuse un erro ao cargar a configuración de reprodución';

  @override
  String get adminPlaybackTranscoding => 'Reproducción / Transcodificación';

  @override
  String get adminHardwareAcceleration => 'Aceleración de hardware';

  @override
  String get adminVaapiDevice => 'Dispositivo VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Activa a codificación de hardware';

  @override
  String get adminEnableHardwareDecoding =>
      'Activar a decodificación de hardware para:';

  @override
  String get adminEncodingThreads => 'Codificación de fíos';

  @override
  String get adminAutomatic => '0 = automático';

  @override
  String get adminTranscodingTempPath => 'Ruta temporal de transcodificación';

  @override
  String get adminEnableFallbackFont => 'Activa o tipo de letra alternativo';

  @override
  String get adminFallbackFontPath => 'Ruta de letra alternativa';

  @override
  String get adminAllowSegmentDeletion => 'Permitir a eliminación de segmentos';

  @override
  String get adminSegmentKeepSeconds => 'Mantemento de segmentos (segundos)';

  @override
  String get adminThrottleBuffering => 'Buffer do acelerador';

  @override
  String get adminTrickplaySaved => 'Gardouse a configuración de Trickplay';

  @override
  String get adminTrickplayLoadFailed =>
      'Produciuse un erro ao cargar a configuración de Trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Activa a aceleración de hardware';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Activa a extracción só de fotogramas clave';

  @override
  String get adminKeyFrameSubtitle => 'Máis rápido pero con menor precisión';

  @override
  String get adminScanBehavior => 'Comportamento da exploración';

  @override
  String get adminProcessPriority => 'Prioridade do proceso';

  @override
  String get adminImageSettings => 'Configuración da imaxe';

  @override
  String get adminIntervalMs => 'Intervalo (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Cantas veces capturar fotogramas';

  @override
  String get adminWidthResolutions => 'Resolucións de ancho';

  @override
  String get adminTileWidth => 'Ancho da tella';

  @override
  String get adminTileHeight => 'Altura da tella';

  @override
  String get adminQualitySubtitle =>
      'Valores máis baixos = mellor calidade, ficheiros máis grandes';

  @override
  String get adminProcessThreads => 'Procesar fíos';

  @override
  String get adminResumeSaved => 'Retomar a configuración gardada';

  @override
  String get adminResumeLoadFailed =>
      'Produciuse un erro ao cargar a configuración do currículo';

  @override
  String get adminResumeDescription =>
      'Configure cando se debe marcar o contido como reproducido parcialmente ou totalmente.';

  @override
  String get adminMinResumePercentage => 'Porcentaxe mínima de currículo';

  @override
  String get adminMinResumeSubtitle =>
      'O contido debe reproducirse por encima desta porcentaxe para gardar o progreso';

  @override
  String get adminMaxResumePercentage => 'Porcentaxe máxima de currículo';

  @override
  String get adminMaxResumeSubtitle =>
      'Considérase que o contido se reproduciu completamente despois desta porcentaxe';

  @override
  String get adminMinResumeDuration =>
      'Duración mínima do currículo (segundos)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Os elementos máis curtos que este non se poden retomar';

  @override
  String get audiobooks => 'Audiolibros';

  @override
  String get adminMinAudiobookResume =>
      'Porcentaxe mínima de currículo de audiolibro';

  @override
  String get adminMaxAudiobookResume =>
      'Porcentaxe máxima de currículo de audiolibro';

  @override
  String get adminNetworkingSaved =>
      'Gardouse a configuración da rede. Pode ser necesario reiniciar o servidor.';

  @override
  String get adminNetworkingLoadFailed =>
      'Produciuse un erro ao cargar a configuración de rede';

  @override
  String get adminNetworkingWarning =>
      'Os cambios na configuración de rede poden requirir un reinicio do servidor.';

  @override
  String get adminEnableRemoteAccess => 'Activa o acceso remoto';

  @override
  String get ports => 'Portos';

  @override
  String get adminHttpPort => 'Porto HTTP';

  @override
  String get adminHttpsPort => 'Porto HTTPS';

  @override
  String get adminPublicHttpsPort => 'Porto HTTPS público';

  @override
  String get adminBaseUrl => 'URL base';

  @override
  String get adminBaseUrlHint => 'p.ex. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Activa HTTPS';

  @override
  String get adminLocalNetwork => 'Rede local';

  @override
  String get adminLocalNetworkAddresses => 'Enderezos de redes locais';

  @override
  String get adminKnownProxies => 'Proxies coñecidos';

  @override
  String get adminRemoteIpFilter => 'Filtro IP remoto';

  @override
  String get adminRemoteIpFilterEntries => 'Filtro IP remoto';

  @override
  String get adminCertificatePath => 'Camiño do certificado';

  @override
  String get whitelist => 'Lista branca';

  @override
  String get blacklist => 'Lista negra';

  @override
  String get notSet => 'Non definido';

  @override
  String get adminMetadataSaved => 'Gardáronse os metadatos';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Produciuse un erro ao cargar os metadatos: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Produciuse un erro ao gardar os metadatos: $error';
  }

  @override
  String get adminRefreshMetadata => 'Actualizar metadatos';

  @override
  String get recursive => 'Recursiva';

  @override
  String get adminReplaceAllMetadata => 'Substitúe todos os metadatos';

  @override
  String get adminReplaceAllImages => 'Substitúe todas as imaxes';

  @override
  String get adminMetadataRefreshRequested =>
      'Solicitude de actualización de metadatos';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Produciuse un erro ao actualizar os metadatos: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Non se atoparon coincidencias remotas';

  @override
  String get adminRemoteResults => 'Resultados remotos';

  @override
  String get adminRemoteMetadataApplied => 'Aplicáronse metadatos remotos';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Fallou a busca remota: $error';
  }

  @override
  String get adminUpdateContentType => 'Actualizar o tipo de contido';

  @override
  String get adminContentType => 'Tipo de contido';

  @override
  String get adminContentTypeUpdated => 'Tipo de contido actualizado';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Produciuse un erro ao actualizar o tipo de contido: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Produciuse un erro ao cargar o editor de metadatos';

  @override
  String get adminNoPeopleEntries => 'Non hai entradas de persoas';

  @override
  String get adminNoExternalIds => 'Non hai ID externos dispoñibles';

  @override
  String adminImageUpdated(String imageType) {
    return 'Actualizouse a imaxe $imageType';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Produciuse un erro ao descargar a imaxe: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Formato de imaxe non compatible';

  @override
  String get adminImageReadFailed =>
      'Produciuse un erro ao ler a imaxe seleccionada';

  @override
  String adminImageUploaded(String imageType) {
    return 'Cargouse a imaxe $imageType';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Produciuse un erro ao cargar a imaxe: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Eliminar a imaxe $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Eliminouse a imaxe $imageType';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Produciuse un erro ao eliminar a imaxe: $error';
  }

  @override
  String get adminAllProviders => 'Todos os provedores';

  @override
  String get adminNoRemoteImages => 'Non se atoparon imaxes remotas';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Produciuse un erro no descubrimento do sintonizador: $error';
  }

  @override
  String get adminAddTuner => 'Engadir sintonizador';

  @override
  String get adminEditTuner => 'Editar o sintonizador';

  @override
  String get adminTunerTypeM3u => 'Sintonizador M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Ficheiro ou URL';

  @override
  String get adminTunerIpAddress => 'Enderezo IP do sintonizador';

  @override
  String get adminTunerFriendlyName => 'Nome descritivo';

  @override
  String get adminTunerUserAgent => 'Axente de usuario';

  @override
  String get adminTunerCount => 'Límite de conexións simultáneas';

  @override
  String get adminTunerCountHelp =>
      'Número máximo de fluxos que permite o sintonizador á vez. Establece 0 para ilimitado.';

  @override
  String get adminTunerFallbackBitrate =>
      'Taxa de bits máxima de transmisión alternativa';

  @override
  String get adminTunerImportFavoritesOnly => 'Importar só as canles favoritas';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Permitir a transcodificación por hardware';

  @override
  String get adminTunerAllowFmp4 =>
      'Permitir o contedor de transcodificación fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Permitir compartir fluxos';

  @override
  String get adminTunerEnableStreamLooping => 'Activar a repetición de fluxos';

  @override
  String get adminTunerIgnoreDts => 'Ignorar DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Ler a entrada á velocidade de fotogramas nativa';

  @override
  String get adminEditProvider => 'Editar o provedor';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Ficheiro ou URL';

  @override
  String get adminXmltvMoviePrefix => 'Prefixo de película';

  @override
  String get adminXmltvMovieCategories => 'Categorías de películas';

  @override
  String get adminXmltvCategoriesHelp =>
      'Separa as categorías cunha barra vertical.';

  @override
  String get adminXmltvKidsCategories => 'Categorías infantís';

  @override
  String get adminXmltvNewsCategories => 'Categorías de novas';

  @override
  String get adminXmltvSportsCategories => 'Categorías de deportes';

  @override
  String get adminSdUsername => 'Nome de usuario';

  @override
  String get adminSdPassword => 'Contrasinal';

  @override
  String get adminSdCountry => 'País';

  @override
  String get adminSdCountrySelect => 'Selecciona un país';

  @override
  String get adminSdPostalCode => 'Código postal';

  @override
  String get adminSdGetListings => 'Obter a programación';

  @override
  String get adminSdListings => 'Programación';

  @override
  String get adminEnableAllTuners => 'Activar todos os sintonizadores';

  @override
  String get adminTunerType => 'Tipo de sintonizador';

  @override
  String get adminTunerAdded => 'Engadiuse o sintonizador';

  @override
  String adminTunerAddFailed(String error) {
    return 'Produciuse un erro ao engadir o sintonizador: $error';
  }

  @override
  String get adminAddGuideProvider => 'Engadir provedor de guías';

  @override
  String get adminProviderType => 'Tipo de provedor';

  @override
  String get adminProviderAdded => 'Engadiuse o provedor';

  @override
  String adminProviderAddFailed(String error) {
    return 'Produciuse un erro ao engadir o provedor: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Produciuse un erro ao quitar o sintonizador: $error';
  }

  @override
  String get adminTunerResetRequested =>
      'Solicitouse o reinicio do sintonizador';

  @override
  String adminTunerResetFailed(String error) {
    return 'Produciuse un erro ao restablecer o sintonizador: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Este tipo de sintonizador non admite o restablecemento.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Produciuse un erro ao quitar o provedor: $error';
  }

  @override
  String get adminRecordingSettings => 'Configuración de gravación';

  @override
  String get adminPrePadding => 'Relleno previo (minutos)';

  @override
  String get adminPostPadding => 'Post-recheo (minutos)';

  @override
  String get adminRecordingPath => 'Camiño de gravación';

  @override
  String get adminSeriesRecordingPath => 'Camiño de gravación da serie';

  @override
  String get adminMovieRecordingPath => 'Camiño de gravación de películas';

  @override
  String get adminGuideDays => 'Días de datos da guía';

  @override
  String get adminGuideDaysAuto => 'Automático';

  @override
  String adminGuideDaysValue(int days) {
    return '$days días';
  }

  @override
  String get adminRecordingPostProcessor =>
      'Camiño da aplicación de posprocesamento';

  @override
  String get adminRecordingPostProcessorArgs => 'Argumentos do posprocesador';

  @override
  String get adminSaveRecordingNfo => 'Gardar os metadatos NFO das gravacións';

  @override
  String get adminSaveRecordingImages => 'Gardar as imaxes das gravacións';

  @override
  String get adminLiveTvSectionTiming => 'Temporización';

  @override
  String get adminLiveTvSectionPaths => 'Camiños de gravación';

  @override
  String get adminLiveTvSectionPostProcessing => 'Posprocesamento';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Datos da guía: $value';
  }

  @override
  String get adminRecordingSettingsSaved =>
      'Gardouse a configuración da gravación';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Produciuse un erro ao gardar a configuración: $error';
  }

  @override
  String get adminSetChannelMappings => 'Establecer asignacións de canles';

  @override
  String get adminMappingJson => 'Asignación de JSON';

  @override
  String get adminMappingJsonHint => 'Exemplo: asignacións de carga útil JSON';

  @override
  String get adminChannelMappingsUpdated =>
      'Actualizáronse as asignacións de canles';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Produciuse un erro ao actualizar as asignacións: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Produciuse un erro ao cargar a administración de TV en directo';

  @override
  String get adminTunerDevices => 'Dispositivos sintonizadores';

  @override
  String get adminNoTunerHosts => 'Non se configuraron hosts de sintonizador';

  @override
  String get adminGuideProviders => 'Provedores de guías';

  @override
  String get adminRefreshGuideData => 'Actualizar os datos da guía';

  @override
  String get adminGuideRefreshStarted =>
      'Comezou a actualización dos datos da guía';

  @override
  String get adminGuideRefreshUnavailable =>
      'A tarefa de actualización da guía non está dispoñible neste servidor.';

  @override
  String get adminAddProvider => 'Engadir provedor';

  @override
  String get adminNoListingProviders =>
      'Non se configuraron provedores de listas';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Camiño de gravación: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Camiño da serie: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Recheo previo: $minutes min';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Recheo posterior: $minutes min';
  }

  @override
  String get adminTunerDiscovery => 'Descubrimento do sintonizador';

  @override
  String get adminChannelMappings => 'Asignacións de canles';

  @override
  String get adminNoDiscoveredTuners =>
      'Aínda non se descubriu ningún sintonizador';

  @override
  String get adminSettingsSaved => 'Configuración gardada';

  @override
  String get adminBackupsNotAvailable =>
      'As copias de seguranza non están dispoñibles nesta compilación do servidor.';

  @override
  String get adminRestoreWarning1 =>
      'A restauración substituirá TODOS os datos actuais do servidor polos datos de copia de seguranza.';

  @override
  String get adminRestoreWarning2 =>
      'Sobrescribiranse a configuración actual do servidor, os usuarios e os datos da biblioteca.';

  @override
  String get adminRestoreWarning3 =>
      'O servidor reiniciarase despois da restauración.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Restaurar agora a copia de seguranza $name?';
  }

  @override
  String get adminRestoreRequested =>
      'Solicitude de restauración. O reinicio do servidor pode desconectar esta sesión.';

  @override
  String get adminBackupsTitle => 'Copias de seguridade';

  @override
  String get adminUnknownDate => 'Data descoñecida';

  @override
  String get adminUnnamedBackup => 'Copia de seguranza sen nome';

  @override
  String get adminLiveTvNotAvailable =>
      'A administración de TV en directo non está dispoñible nesta compilación de servidor.';

  @override
  String get adminLiveTvTitle => 'Administración de TV en directo';

  @override
  String get adminApply => 'Aplicar';

  @override
  String get adminNotSet => 'Non definido';

  @override
  String get adminReset => 'Restablecer';

  @override
  String get adminLogsTitle => 'Rexistros do servidor';

  @override
  String get adminLogsNewestFirst => 'O máis novo primeiro';

  @override
  String get adminLogsOldestFirst => 'Primeiro máis vello';

  @override
  String get adminLogsJustNow => 'Xusto agora';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'hai $minutes min';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'hai $hours h';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'hai $days d';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Produciuse un erro ao cargar $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count coincidencias';
  }

  @override
  String get adminLogViewerNoMatches => 'Non hai liñas coincidentes';

  @override
  String get adminMetadataEditorTitle => 'Editor de metadatos';

  @override
  String get adminMetadataIdentify => 'Identificar';

  @override
  String get adminMetadataType => 'Tipo';

  @override
  String get adminMetadataDetails => 'Detalles';

  @override
  String get adminMetadataExternalIds => 'Identificacións externas';

  @override
  String get adminMetadataImages => 'Imaxes';

  @override
  String get adminMetadataFieldTitle => 'Título';

  @override
  String get adminMetadataFieldSortTitle => 'Ordenar título';

  @override
  String get adminMetadataFieldOriginalTitle => 'Título orixinal';

  @override
  String get adminMetadataFieldPremiereDate => 'Data de estrea (AAAA-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Data de finalización (AAAA-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Ano de produción';

  @override
  String get adminMetadataFieldOfficialRating => 'Clasificación oficial';

  @override
  String get adminMetadataFieldCommunityRating => 'Valoración da comunidade';

  @override
  String get adminMetadataFieldCriticRating => 'Valoración da crítica';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Eslogan';

  @override
  String get adminMetadataFieldOverview => 'Visión xeral';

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
  String get adminMetadataGenres => 'Xéneros';

  @override
  String get adminMetadataTags => 'Etiquetas';

  @override
  String get adminMetadataStudios => 'Estudios';

  @override
  String get adminMetadataPeople => 'Persoas';

  @override
  String get adminMetadataAddGenre => 'Engadir xénero';

  @override
  String get adminMetadataAddTag => 'Engadir etiqueta';

  @override
  String get adminMetadataAddStudio => 'Engadir estudio';

  @override
  String get adminMetadataAddPerson => 'Engadir persoa';

  @override
  String get adminMetadataEditPerson => 'Editar persoa';

  @override
  String get adminMetadataRole => 'Papel';

  @override
  String get adminMetadataImagePrimary => 'Primaria';

  @override
  String get adminMetadataImageBackdrop => 'Fondo';

  @override
  String get adminMetadataImageLogo => 'Logotipo';

  @override
  String get adminMetadataImageBanner => 'Bandeira';

  @override
  String get adminMetadataImageThumb => 'Polgar';

  @override
  String get adminMetadataRecursive => 'Recursiva';

  @override
  String get adminMetadataProvider => 'Provedor';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Actualizouse a imaxe $imageType';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Cargouse a imaxe $imageType';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Eliminouse a imaxe $imageType';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Produciuse un erro ao descargar a imaxe: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Produciuse un erro ao ler a imaxe seleccionada';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Produciuse un erro ao cargar a imaxe: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Eliminar a imaxe $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Isto elimina a imaxe actual do elemento.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Produciuse un erro ao eliminar a imaxe: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Escoller a imaxe $imageType';
  }

  @override
  String get adminMetadataUpload => 'Cargar';

  @override
  String get adminMetadataUpdate => 'Actualizar';

  @override
  String get adminMetadataRemoteImage => 'Imaxe remota';

  @override
  String get adminPluginsInstalled => 'Instalado';

  @override
  String get adminPluginsCatalog => 'Catálogo';

  @override
  String get adminPluginsActive => 'Activo';

  @override
  String get adminPluginsRestart => 'Reiniciar';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Ningún complemento coincide coa túa busca';

  @override
  String get adminPluginsNoneInstalled => 'Non hai complementos instalados';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Actualización dispoñible: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Actualización dispoñible';

  @override
  String get adminPluginsPendingRemoval =>
      'Pendente de eliminación despois do reinicio';

  @override
  String get adminPluginsChangesPending => 'Cambios pendentes de reiniciar';

  @override
  String get adminPluginsEnable => 'Activar';

  @override
  String get adminPluginsDisable => 'Desactivar';

  @override
  String get adminPluginsInstallUpdate => 'Instalar actualización';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Instalar a actualización (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Ningún paquete coincide coa túa busca';

  @override
  String get adminPluginsCatalogEmpty => 'Non hai paquetes dispoñibles';

  @override
  String adminPluginsInstalling(String name) {
    return 'Estase instalando \"$name\"...';
  }

  @override
  String get adminPluginDetailExperimental => 'Integración experimental';

  @override
  String get adminPluginDetailExperimentalContent =>
      'A integración da configuración do complemento aínda é experimental. É posible que algúns campos ou deseños aínda non se mostren correctamente.';

  @override
  String get adminPluginDetailToggle404 =>
      'Produciuse un erro ao alternar o complemento. O servidor non puido atopar esta versión do complemento. Proba a actualizar os complementos e despois téntao de novo.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Produciuse un erro ao alternar o complemento. Consulte os rexistros do servidor para obter máis detalles.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Configuración de $name';
  }

  @override
  String get adminPluginDetailDetails => 'Detalles';

  @override
  String get adminPluginDetailDeveloper => 'Desenvolvedor';

  @override
  String get adminPluginDetailRepository => 'Repositorio';

  @override
  String get adminPluginDetailBundled => 'Empaquetado';

  @override
  String get adminPluginDetailEnablePlugin => 'Activar o complemento';

  @override
  String get adminPluginDetailRestartRequired =>
      'É necesario reiniciar o servidor para que os cambios teñan efecto.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Este complemento eliminarase despois de reiniciar o servidor.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Este complemento non funcionou correctamente e é posible que non funcione correctamente.';

  @override
  String get adminPluginDetailNotSupported =>
      'Este complemento non é compatible coa versión actual do servidor.';

  @override
  String get adminPluginDetailSuperseded =>
      'Este complemento foi substituído por unha versión máis recente.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Produciuse un erro ao cargar os repositorios: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Eliminar repositorio';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Seguro que queres quitar \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Retirar';

  @override
  String adminReposSaveFailed(String error) {
    return 'Produciuse un erro ao gardar os repositorios: $error';
  }

  @override
  String get adminReposEmpty => 'Non hai repositorios configurados';

  @override
  String get adminReposEmptySubtitle =>
      'Engade un repositorio para buscar complementos dispoñibles';

  @override
  String get adminReposUnnamed => '(sen nome)';

  @override
  String get adminReposEditTitle => 'Editar repositorio';

  @override
  String get adminReposAddTitle => 'Engadir repositorio';

  @override
  String get adminReposUrl => 'URL do repositorio';

  @override
  String get adminReposNameHint => 'p.ex. Establo Jellyfin';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL non válido';

  @override
  String get adminGeneralSettingsTitle => 'Configuración xeral';

  @override
  String get adminGeneralMetadataLanguage => 'Idioma de metadatos preferido';

  @override
  String get adminGeneralMetadataLanguageHint => 'p.ex. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'País de metadatos preferido';

  @override
  String get adminGeneralMetadataCountryHint => 'p.ex. EU, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Simultánea de exploración da biblioteca';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Límite de codificación de imaxes paralelas';

  @override
  String get adminUnknownError => 'Erro descoñecido';

  @override
  String get adminBrowse => 'Explorar';

  @override
  String get adminCloseBrowser => 'Pechar o navegador';

  @override
  String get adminNetworkingTitle => 'Rede';

  @override
  String get adminNetworkingRestartWarning =>
      'Os cambios na configuración de rede poden requirir un reinicio do servidor.';

  @override
  String get adminNetworkingRemoteAccess => 'Activa o acceso remoto';

  @override
  String get adminNetworkingPorts => 'Portos';

  @override
  String get adminNetworkingHttpPort => 'Porto HTTP';

  @override
  String get adminNetworkingHttpsPort => 'Porto HTTPS';

  @override
  String get adminNetworkingEnableHttps => 'Activa HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Rede local';

  @override
  String get adminNetworkingLocalAddresses => 'Enderezos de redes locais';

  @override
  String get adminNetworkingAddressHint => 'p.ex. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Proxies coñecidos';

  @override
  String get adminNetworkingProxyHint => 'p.ex. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Lista branca';

  @override
  String get adminNetworkingBlacklist => 'Lista negra';

  @override
  String get adminNetworkingAddEntry => 'Engadir entrada';

  @override
  String get adminBrandingTitle => 'Marca';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Exención de responsabilidade de inicio de sesión';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML que aparece debaixo do formulario de inicio de sesión';

  @override
  String get adminBrandingCustomCss => 'CSS personalizado';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS personalizado aplicado á interface web';

  @override
  String get adminBrandingEnableSplash => 'Activar a pantalla de inicio';

  @override
  String get adminBrandingSplashUpload => 'Cargar unha imaxe';

  @override
  String get adminBrandingSplashUploaded => 'Actualizouse a pantalla de inicio';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Produciuse un erro ao cargar a pantalla de inicio';

  @override
  String get adminBrandingSplashDeleted => 'Eliminouse a pantalla de inicio';

  @override
  String get adminBrandingNoSplash =>
      'Non hai ningunha pantalla de inicio personalizada';

  @override
  String get adminPlaybackHwAccel => 'Aceleración de hardware';

  @override
  String get adminPlaybackHwAccelLabel => 'Aceleración de hardware';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'Activa a codificación de hardware';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Activar a decodificación de hardware para:';

  @override
  String get adminPlaybackQsvDevice => 'Dispositivo QSV';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Activar o decodificador NVDEC mellorado';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Preferir o decodificador por hardware nativo do sistema';

  @override
  String get adminPlaybackColorDepth =>
      'Profundidade de cor da decodificación por hardware';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Decodificación HEVC de 10 bits';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Decodificación VP9 de 10 bits';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'Decodificación HEVC RExt de 8/10 bits';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'Decodificación HEVC RExt de 12 bits';

  @override
  String get adminPlaybackHwEncodingSection => 'Codificación por hardware';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Permitir a codificación HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Permitir a codificación AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Activar o codificador H.264 de baixo consumo de Intel';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Activar o codificador HEVC de baixo consumo de Intel';

  @override
  String get adminPlaybackToneMapping => 'Mapeamento de tons';

  @override
  String get adminPlaybackEnableTonemapping => 'Activar o mapeamento de tons';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Activar o mapeamento de tons VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Activar o mapeamento de tons de VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Algoritmo de mapeamento de tons';

  @override
  String get adminPlaybackTonemappingMode => 'Modo de mapeamento de tons';

  @override
  String get adminPlaybackTonemappingRange => 'Rango de mapeamento de tons';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Desaturación do mapeamento de tons';

  @override
  String get adminPlaybackTonemappingPeak => 'Pico do mapeamento de tons';

  @override
  String get adminPlaybackTonemappingParam => 'Parámetro do mapeamento de tons';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Brillo do mapeamento de tons VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Contraste do mapeamento de tons VPP';

  @override
  String get adminPlaybackPresetsQuality => 'Predefinicións e calidade';

  @override
  String get adminPlaybackEncoderPreset => 'Predefinición do codificador';

  @override
  String get adminPlaybackH264Crf => 'CRF de codificación H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF de codificación H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Método de desentrelazado';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Duplicar a velocidade de fotogramas ao desentrelazar';

  @override
  String get adminPlaybackAudioSection => 'Audio';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'Activar a codificación de audio VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Amplificación do downmix de audio';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algoritmo de downmix a estéreo';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Tamaño máximo da cola de multiplexación';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Codificación';

  @override
  String get adminPlaybackEncodingThreads => 'Codificación de fíos';

  @override
  String get adminPlaybackFallbackFont => 'Activa o tipo de letra alternativo';

  @override
  String get adminPlaybackFallbackFontPath => 'Ruta de letra alternativa';

  @override
  String get adminPlaybackStreaming => 'Transmisión en directo';

  @override
  String get adminResumeVideo => 'Vídeo';

  @override
  String get adminResumeAudiobooks => 'Audiolibros';

  @override
  String get adminResumeMinAudiobookPct =>
      'Porcentaxe mínima de currículo de audiolibro';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Porcentaxe máxima de currículo de audiolibro';

  @override
  String get adminStreamingBitrateLimit =>
      'Límite de taxa de bits do cliente remoto (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Deixa baleiro ou 0 para ilimitado';

  @override
  String get adminTrickplayHwAccel => 'Activa a aceleración de hardware';

  @override
  String get adminTrickplayHwEncoding => 'Activa a codificación de hardware';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Activa a extracción só de fotogramas clave';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Máis rápido pero con menor precisión';

  @override
  String get adminTrickplayNonBlocking => 'Sen bloqueo';

  @override
  String get adminTrickplayBlocking => 'Bloqueo';

  @override
  String get adminTrickplayPriorityHigh => 'Alto';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Por riba do normal';

  @override
  String get adminTrickplayPriorityNormal => 'Normal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Por debaixo do normal';

  @override
  String get adminTrickplayPriorityIdle => 'Inactivo';

  @override
  String get adminTrickplayImageSettings => 'Configuración da imaxe';

  @override
  String get adminTrickplayInterval => 'Intervalo (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Cantas veces capturar fotogramas';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Ancho de píxeles separados por comas (por exemplo, 320)';

  @override
  String get adminTrickplayQuality => 'Calidade';

  @override
  String get adminTrickplayQScale => 'Escala de calidade';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Valores máis baixos = mellor calidade, ficheiros máis grandes';

  @override
  String get adminTrickplayJpegQuality => 'Calidade JPEG';

  @override
  String get adminTrickplayProcessing => 'Procesamento';

  @override
  String get adminTasksEmpty => 'Non se atoparon tarefas programadas';

  @override
  String get adminTasksNoFilterMatch =>
      'Ningunha tarefa coincide co filtro actual';

  @override
  String get adminTaskCancelling => 'Cancelando...';

  @override
  String get adminTaskRunning => 'Correndo...';

  @override
  String get adminTaskNeverRun => 'Nunca corras';

  @override
  String get adminTaskStop => 'Deter';

  @override
  String get adminRunningTasks => 'Tarefas en execución';

  @override
  String get adminTaskRun => 'Corre';

  @override
  String get adminTaskDetailLastExecution => 'Última Execución';

  @override
  String get adminTaskDetailStarted => 'Comezou';

  @override
  String get adminTaskDetailEnded => 'Rematou';

  @override
  String get adminTaskDetailDuration => 'Duración';

  @override
  String get adminTaskDetailErrorLabel => 'Erro:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Diariamente ás $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Cada $day ás $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Cada $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'No inicio da aplicación';

  @override
  String get adminTaskTriggerTypeDaily => 'Diariamente';

  @override
  String get adminTaskTriggerTypeWeekly => 'Semanalmente';

  @override
  String get adminTaskTriggerTypeInterval => 'Nun intervalo';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervalo';

  @override
  String get adminTaskTriggerEveryHour => 'Cada hora';

  @override
  String get adminTaskTriggerEvery6Hours => 'Cada 6 horas';

  @override
  String get adminTaskTriggerEvery12Hours => 'Cada 12 horas';

  @override
  String get adminTaskTriggerEvery24Hours => 'Cada 24 horas';

  @override
  String get adminTaskTriggerEvery2Days => 'Cada 2 días';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count horas',
      one: '1 hora',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Tempo';

  @override
  String get adminTaskTriggerNoLimit => 'Sen límite';

  @override
  String get adminActivityJustNow => 'Xusto agora';

  @override
  String get adminActivityLastHour => 'Última hora';

  @override
  String get adminActivityToday => 'Hoxe';

  @override
  String get adminActivityYesterday => 'Onte';

  @override
  String get adminActivityOlder => 'Máis vello';

  @override
  String adminActivityDaysAgo(int days) {
    return 'hai $days d';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'hai $hours h';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'hai $minutes min';
  }

  @override
  String get adminActivityNow => 'agora';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours h';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days d';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Configura a xeración de imaxes de Trickplay para as miniaturas de vista previa ao buscar.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Porto HTTPS público';

  @override
  String get adminNetworkingBaseUrl => 'URL base';

  @override
  String get adminNetworkingBaseUrlHint => 'p.ex. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Porto HTTP público';

  @override
  String get adminNetworkingRequireHttps => 'Esixir HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Redirixe todas as solicitudes remotas a HTTPS. Non ten efecto se o servidor non ten un certificado válido.';

  @override
  String get adminNetworkingCertPassword => 'Contrasinal do certificado';

  @override
  String get adminNetworkingIpSettings => 'Configuración de IP';

  @override
  String get adminNetworkingEnableIpv4 => 'Activar IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Activar IPv6';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Activar a asignación automática de portos';

  @override
  String get adminNetworkingLocalSubnets => 'Redes LAN';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Lista de enderezos IP ou subredes CIDR, separados por comas ou saltos de liña, que se consideran da rede local.';

  @override
  String get adminNetworkingPublishedUris => 'URI publicados do servidor';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Asigna unha subrede ou enderezo a un URL publicado, p. ex. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Camiño do certificado';

  @override
  String get adminNetworkingRemoteIpFilter => 'Filtro IP remoto';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Filtro IP remoto';

  @override
  String get adminPlaybackVaapiDevice => 'Dispositivo VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = automático';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Ruta temporal de transcodificación';

  @override
  String get adminPlaybackSegmentDeletion =>
      'Permitir a eliminación de segmentos';

  @override
  String get adminPlaybackSegmentKeep => 'Mantemento de segmentos (segundos)';

  @override
  String get adminPlaybackThrottleBuffering => 'Buffer do acelerador';

  @override
  String get adminPlaybackThrottleDelay => 'Atraso de limitación (segundos)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Permitir a extracción de subtítulos sobre a marcha';

  @override
  String get adminResumeMinPct => 'Porcentaxe mínima de currículo';

  @override
  String get adminResumeMinPctSubtitle =>
      'O contido debe reproducirse por encima desta porcentaxe para gardar o progreso';

  @override
  String get adminResumeMaxPct => 'Porcentaxe máxima de currículo';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Considérase que o contido se reproduciu completamente despois desta porcentaxe';

  @override
  String get adminResumeMinDuration =>
      'Duración mínima do currículo (segundos)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Os elementos máis curtos que este non se poden retomar';

  @override
  String get adminTrickplayScanBehavior => 'Comportamento da exploración';

  @override
  String get adminTrickplayProcessPriority => 'Prioridade do proceso';

  @override
  String get adminTrickplayTileWidth => 'Ancho da tella';

  @override
  String get adminTrickplayTileHeight => 'Altura da tella';

  @override
  String get adminTrickplayProcessThreads => 'Procesar fíos';

  @override
  String get adminTrickplayWidthResolutions => 'Resolucións de ancho';

  @override
  String get adminMetadataDefault => 'Por defecto';

  @override
  String get adminMetadataContentTypeUpdated => 'Tipo de contido actualizado';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Produciuse un erro ao actualizar o tipo de contido: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Limiar de resposta lenta (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Activar os avisos de resposta lenta';

  @override
  String get adminGeneralQuickConnect => 'Activar Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Servidor';

  @override
  String get adminGeneralSectionMetadata => 'Metadatos';

  @override
  String get adminGeneralSectionPaths => 'Camiños';

  @override
  String get adminGeneralSectionPerformance => 'Rendemento';

  @override
  String get adminGeneralCachePath => 'Ruta da caché';

  @override
  String get adminGeneralMetadataPath => 'Camiño dos metadatos';

  @override
  String get adminGeneralServerName => 'Nome do servidor';

  @override
  String get adminGeneralDisplayLanguage => 'Idioma de visualización preferido';

  @override
  String get adminSettingsLoadFailed =>
      'Produciuse un erro ao cargar a configuración';

  @override
  String get adminDiscover => 'Descubrir';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Produciuse un erro ao actualizar as asignacións: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Límite de tempo: $duration';
  }

  @override
  String get folders => 'Cartafoles';

  @override
  String get libraries => 'Bibliotecas';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay desactivado';

  @override
  String get syncPlayDisabledMessage =>
      'Activa SyncPlay en Configuración para usar a reprodución sincronizada.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Servidor non compatible';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay require un servidor Jellyfin. O servidor actual non o admite.';

  @override
  String get syncPlayGroupFallbackName => 'Grupo SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'Grupo SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# participantes',
      one: '# participante',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignora esperar';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Non manteñas o grupo mentres este dispositivo se almacena no búfer';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Continúa localmente sen esperar membros lentos';

  @override
  String get syncPlayRepeat => 'Repetir';

  @override
  String get syncPlayRepeatOne => 'Un';

  @override
  String get syncPlayShuffleModeShuffled => 'Barallado';

  @override
  String get syncPlayShuffleModeSorted => 'Ordenado';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Sincronizar a cola de reprodución actual';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Substitúe a cola do grupo polo que se reproduce localmente';

  @override
  String get syncPlayLeaveGroup => 'Deixa o grupo';

  @override
  String get syncPlayGroupQueue => 'Fila de grupo';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Elemento $index';
  }

  @override
  String get syncPlayPlayNow => 'Xoga agora';

  @override
  String get syncPlayCreateNewGroup => 'Crear un novo grupo';

  @override
  String get syncPlayGroupName => 'Nome do grupo';

  @override
  String get syncPlayDefaultGroupName => 'O meu grupo SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Crear grupo';

  @override
  String get syncPlayAvailableGroups => 'Grupos dispoñibles';

  @override
  String get syncPlayNoGroupsAvailable => 'Non hai grupos dispoñibles';

  @override
  String get syncPlayJoinGroupQuestion => 'Queres unirte ao grupo de SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Ao unirte a un grupo de SyncPlay pode substituír a túa cola de reprodución actual. Queres continuar?';

  @override
  String get syncPlayJoin => 'Únete';

  @override
  String get syncPlayStateIdle => 'Inactivo';

  @override
  String get syncPlayStateWaiting => 'Agardando';

  @override
  String get syncPlayStatePaused => 'En pausa';

  @override
  String get syncPlayStatePlaying => 'Xogando';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName uniuse ao grupo de SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName saíu do grupo de SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Acceso a SyncPlay denegado';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Non tes acceso a un ou varios elementos deste grupo de SyncPlay. Pídalle ao propietario do grupo que verifique os permisos da biblioteca ou que elixa unha cola diferente.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Sincronizando a reprodución con $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'A busca por voz non está dispoñible.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Este vídeo non se iniciou';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Este vídeo Dolby Vision non se iniciou neste dispositivo. Queres tentalo de novo cunha versión adaptada a este dispositivo?';

  @override
  String get retryWithTranscode => 'Reproducir versión compatible';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision non é compatible';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Este dispositivo non pode mostrar Dolby Vision directamente. Reprodúceo en HDR10 ou reproduce unha versión adaptada a este dispositivo.';

  @override
  String get rememberMyChoice => 'Lembra a miña elección';

  @override
  String get playHdr10Fallback => 'Reproducir HDR10 alternativa';

  @override
  String get requestTranscode => 'Reproducir versión compatible';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# filas descubertas',
      one: '# fila descuberta',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Ver Todo';

  @override
  String get noItems => 'Non hai elementos';

  @override
  String get switchUser => 'Cambiar usuario';

  @override
  String get remoteControl => 'Control remoto';

  @override
  String get mediaBarLoading => 'Cargando barra multimedia...';

  @override
  String get mediaBarError => 'Non se puido cargar a barra multimedia';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Conectado a Internet, pero o servidor actual non está dispoñible.';

  @override
  String get offlineNoInternet =>
      'Estás sen conexión. Só está dispoñible o contido descargado.';

  @override
  String get offlineFileNotAvailable => 'Ficheiro non dispoñible';

  @override
  String get offlineSwitchServer => 'Cambiar servidor';

  @override
  String get offlineSavedMedia => 'Medios gardados';

  @override
  String get offlineBannerTitle => 'Non tes conexión';

  @override
  String get offlineBannerSubtitle => 'Móstranse as túas descargas';

  @override
  String get offlineBannerAction => 'Descargas';

  @override
  String get serverUnreachableBannerTitle =>
      'Non se pode conectar co teu servidor';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Reproducindo desde as descargas ata que volva';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Reprodución remota';

  @override
  String castControlFailed(String error) {
    return 'Fallou o control de Cast: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Controis de $kind';
  }

  @override
  String get castDeviceVolume => 'Volume do dispositivo';

  @override
  String get castVolumeUnavailable => 'Non dispoñible';

  @override
  String castStopKind(String kind) {
    return 'Deter $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'Subtítulos';

  @override
  String get pinConfirmTitle => 'Confirmar o PIN';

  @override
  String get pinSetTitle => 'Establecer PIN';

  @override
  String get pinEnterTitle => 'Introduce o PIN';

  @override
  String get pinReenterToConfirm => 'Volve introducir o teu PIN para confirmar';

  @override
  String pinEnterNDigit(int length) {
    return 'Introduce un PIN de $length díxitos';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Introduce o teu PIN de $length díxitos';
  }

  @override
  String get pinIncorrect => 'PIN incorrecto';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'Os PIN non coinciden';

  @override
  String get pinForgot => 'Esqueciches o PIN?';

  @override
  String get pinClear => 'Limpar';

  @override
  String get pinBackspace => 'Retroceso';

  @override
  String get quickConnectAuthorized =>
      'Solicitude de Quick Connect autorizada.';

  @override
  String get quickConnectInvalidOrExpired =>
      'O código de Quick Connect non é válido ou caducou.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect non é compatible neste servidor.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Produciuse un erro ao autorizar o código de Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect está desactivado neste servidor.';

  @override
  String get quickConnectForbidden =>
      'A túa conta non pode autorizar esta solicitude de Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Non se atopou o código de Quick Connect. Proba cun novo código.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Fallou Quick Connect: $message';
  }

  @override
  String get quickConnectEnterCode => 'Introduce o código';

  @override
  String get quickConnectAuthorize => 'Autorizar';

  @override
  String remoteCommandFailed(String error) {
    return 'Fallou o comando: $error';
  }

  @override
  String get remoteControlTitle => 'Control remoto';

  @override
  String get remoteFailedToLoadSessions =>
      'Produciuse un erro ao cargar as sesións';

  @override
  String get remoteNoSessions => 'Sen sesións controlables';

  @override
  String get remoteStartPlayback => 'Inicia a reprodución noutro dispositivo';

  @override
  String get unknownUser => 'Descoñecido';

  @override
  String get unknownItem => 'Descoñecido';

  @override
  String get remoteNothingPlaying => 'Non se xoga nada nesta sesión';

  @override
  String get castingStarted => 'A emisión comezou no dispositivo seleccionado';

  @override
  String castingFailed(String error) {
    return 'Produciuse un erro ao iniciar o Cast: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices =>
      'Non hai dispositivos de reprodución remota dispoñibles.';

  @override
  String get noRemoteDevicesIos =>
      'Non hai dispositivos de reprodución remota dispoñibles.\n\nEn iOS, os obxectivos de AirPlay poden non estar dispoñibles no simulador.';

  @override
  String get trackActionPlayNext => 'Xoga a seguinte';

  @override
  String get trackActionAddToQueue => 'Engadir á cola';

  @override
  String get trackActionAddToPlaylist => 'Engadir á lista de reprodución';

  @override
  String get trackActionCancelDownload => 'Cancelar a descarga';

  @override
  String get trackActionDeleteFromPlaylist =>
      'Eliminar da lista de reprodución';

  @override
  String get trackActionMoveUp => 'Mover arriba';

  @override
  String get trackActionMoveDown => 'Mover abaixo';

  @override
  String get trackActionRemoveFromFavorites => 'Eliminar dos favoritos';

  @override
  String get trackActionAddToFavorites => 'Engadir a Favoritos';

  @override
  String get trackActionGoToAlbum => 'Ir ao álbum';

  @override
  String get trackActionGoToArtist => 'Ir a Artista';

  @override
  String trackActionDownloading(String name) {
    return 'Descargando $name...';
  }

  @override
  String get trackActionDeletedFile => 'Ficheiro descargado eliminado';

  @override
  String get trackActionDeleteFileFailed =>
      'Non se puido eliminar o ficheiro descargado';

  @override
  String get shuffleBy => 'Barallar por';

  @override
  String get shuffleSelectLibrary => 'Seleccione Biblioteca';

  @override
  String get shuffleSelectGenre => 'Seleccione Xénero';

  @override
  String get shuffleLibrary => 'Biblioteca';

  @override
  String get shuffleGenre => 'Xénero';

  @override
  String get shuffleNoLibraries =>
      'Non hai bibliotecas compatibles dispoñibles.';

  @override
  String get shuffleNoGenres =>
      'Non se atopou ningún xénero para este modo aleatorio.';

  @override
  String get posterDisplayTitle => 'Mostrar';

  @override
  String get posterImageType => 'Tipo de imaxe';

  @override
  String get imageTypePoster => 'Cartel';

  @override
  String get imageTypeThumbnail => 'Miniatura';

  @override
  String get imageTypeBanner => 'Bandeira';

  @override
  String get playlistAddFailed =>
      'Produciuse un erro ao engadir á lista de reprodución';

  @override
  String get playlistCreateFailed =>
      'Produciuse un erro ao crear a lista de reprodución';

  @override
  String get playlistNew => 'Nova lista de reprodución';

  @override
  String get playlistCreate => 'Crear';

  @override
  String get playlistCreateNew => 'Crear unha nova lista de reprodución';

  @override
  String get playlistNoneFound => 'Non se atoparon listas de reprodución';

  @override
  String get addToPlaylist => 'Engadir á lista de reprodución';

  @override
  String get lyricsNotAvailable => 'Non hai letras dispoñibles';

  @override
  String get upNext => 'A continuación';

  @override
  String get playNext => 'Xoga a seguinte';

  @override
  String get stillWatchingContent =>
      'Detívose a reprodución. Aínda estás vendo?';

  @override
  String get stillWatchingStop => 'Deter';

  @override
  String get stillWatchingContinue => 'Continuar';

  @override
  String skipSegment(String segment) {
    return 'Omitir $segment';
  }

  @override
  String get liveTv => 'TV en directo';

  @override
  String get continueWatchingAndNextUp => 'Seguir vendo e seguinte';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Descargando $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Descargando $fileName';
  }

  @override
  String get nextEpisode => 'Próximo Episodio';

  @override
  String get moreFromThisSeason => 'Máis desta tempada';

  @override
  String get playerTooltipPlaybackSpeed => 'Velocidade de reprodución';

  @override
  String get playerTooltipCastControls => 'Controis de emisión';

  @override
  String get playerTooltipPlaybackQuality => 'Taxa de bits';

  @override
  String get playerTooltipEnterFullscreen => 'Entra en pantalla completa';

  @override
  String get playerTooltipExitFullscreen => 'Saír da pantalla completa';

  @override
  String get playerTooltipFloatOnTop => 'Flota enriba';

  @override
  String get playerTooltipExitFloatOnTop =>
      'Desactivar flotar na parte superior';

  @override
  String get playerTooltipLockLandscape => 'Bloquear paisaxe';

  @override
  String get playerTooltipUnlockOrientation => 'Permitir a rotación';

  @override
  String get playerTooltipPrevious => 'Anterior';

  @override
  String get playerTooltipSeekBack => 'Busca atrás';

  @override
  String get playerTooltipSeekForward => 'Busca adiante';

  @override
  String get contextMenuMarkWatched => 'Marcar como visto';

  @override
  String get contextMenuMarkUnwatched => 'Marcar como non vixiado';

  @override
  String get contextMenuAddToFavorites => 'Engadir a Favoritos';

  @override
  String get contextMenuRemoveFromFavorites => 'Eliminar dos favoritos';

  @override
  String get contextMenuGoToSeries => 'Ir á Serie';

  @override
  String get contextMenuHideFromContinueWatching => 'Ocultar de Seguir vendo';

  @override
  String get contextMenuHideFromNextUp => 'Ocultar de A continuación';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Engadir a unha colección';

  @override
  String get settingsAdministrationSubtitle =>
      'Acceda ao panel de administración do servidor';

  @override
  String get settingsAccountSecurity => 'Conta e Seguridade';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Autenticación, código PIN e controis parentais';

  @override
  String get settingsPersonalization => 'Personalización';

  @override
  String get settingsPersonalizationSubtitle =>
      'Tema, navegación, filas de inicio e visibilidade da biblioteca';

  @override
  String get settingsDynamicContent => 'Contido dinámico';

  @override
  String get settingsDynamicContentSubtitle =>
      'Barra multimedia e superposicións visuais';

  @override
  String get settingsPlaybackSyncplay => 'Reprodución e SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Configuración de audio/vídeo, subtítulos, descargas e controis de SyncPlay';

  @override
  String get settingsIntegrationsSubtitle =>
      'Sincronización da configuración, Descubrir, valoracións e moito máis';

  @override
  String get settingsAboutSubtitle =>
      'Versión da aplicación, información legal e créditos';

  @override
  String get settingsAuthenticationSection => 'AUTENTICACIÓN';

  @override
  String get settingsSortServersBy => 'Ordenar servidores por';

  @override
  String get settingsLastUsed => 'Último uso';

  @override
  String get settingsAlphabetical => 'Alfabético';

  @override
  String get settingsConnectionSection => 'CONEXIÓN';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Permitir os certificados autoasinados';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Confía nos servidores que usan certificados TLS autoasinados ou dunha CA privada. Actívao só para os servidores que controles. Isto desactiva a validación de certificados en todas as conexións.';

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
  String get settingsPrivacyAndSafetySection => 'PRIVACIDADE E SEGURIDADE';

  @override
  String get settingsBlockedRatings => 'Clasificacións bloqueadas';

  @override
  String get settingsGeneralStyle => 'Estilo xeral';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Acentos temáticos, fondos, indicadores vistos e música temática';

  @override
  String get settingsDetailsScreen => 'Pantalla de detalles';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Estilo, desenfoque do fondo e comportamento das pestanas';

  @override
  String get settingsHomePage => 'Páxina de inicio';

  @override
  String get settingsHomePageSubtitle =>
      'Seccións, tipos de imaxes, superposicións e previsualizacións multimedia';

  @override
  String get settingsLibrariesSubtitle =>
      'Visibilidade da biblioteca, vista de cartafoles e comportamento multiservidor';

  @override
  String get settingsTwentyFourHourClock => 'Reloxo de 24 horas';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Usa o formato de 24 horas onde se mostre o reloxo';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Mostra o botón aleatorio na barra de navegación';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Mostra o botón de xéneros na barra de navegación';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Mostra o botón de favoritos na barra de navegación';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Mostra o botón de bibliotecas na barra de navegación';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Mostrar o botón de Descubrir na barra de navegación';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Mostrar sempre as etiquetas de texto na barra de navegación superior';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Alterna a visibilidade da páxina de inicio por biblioteca. Reinicia Moon TV para que os cambios teñan efecto.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Barra multimedia e vistas previas locais';

  @override
  String get settingsVisualOverlays => 'Superposicións visuais';

  @override
  String get settingsSeasonalSurprise => 'Sorpresa estacional';

  @override
  String get settingsMetadataAndRatings => 'Metadatos e valoracións';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase potencia as integracións no servidor, incluíndo fontes de clasificación adicionais, solicitudes de Descubrir e preferencias sincronizadas.';

  @override
  String get settingsOfflineDownloads => 'Descargas sen conexión';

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
  String get settingsHigh => 'Alto';

  @override
  String get settingsLow => 'Baixo';

  @override
  String get settingsCustomPath => 'Camiño personalizado';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Introduza o camiño do cartafol de descarga';

  @override
  String get settingsConcurrentDownloads => 'Descargas simultáneas';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Número máximo de elementos para descargar á vez.';

  @override
  String get settingsAppInfo => 'INFORMACIÓN DA APLICACIÓN';

  @override
  String get settingsJoinDiscord => 'Únete a Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Chatea coa comunidade';

  @override
  String get settingsJoinTheDiscord => 'Únete ao Discord';

  @override
  String get settingsSupportMoonfin => 'Apoio Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Invita a un café ao desenvolvedor';

  @override
  String get settingsLegal => 'LEGAL';

  @override
  String get settingsLicenses => 'Licenzas';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Avisos de licenza de código aberto';

  @override
  String get settingsPrivacyPolicy => 'Política de privacidade';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Como manexa Moon TV os teus datos';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Consulta as actualizacións';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Consulta a última versión de Moon TV';

  @override
  String get settingsPoweredByFlutter => 'Impulsado por Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# avisos de licenza',
      one: '# aviso de licenza',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Filtro de tipo de contido aleatorio';

  @override
  String get settingsVideoPlaybackPreferences =>
      'Preferencias de reprodución de vídeo';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Motor de vídeo principal e configuración de calidade de transmisión';

  @override
  String get settingsAudioPreferences => 'Preferencias de audio';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Pistas de audio, procesamento e opcións de paso';

  @override
  String get settingsAutomationAndQueue => 'Automatización e cola';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Reproducción e secuenciación automatizadas';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Calidade de descarga, límites de almacenamento e tamaño da cola';

  @override
  String get settingsSyncplaySubtitle =>
      'Lóxica de sincronización para sesións de grupo';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Características de xogadores especializadas. Use con precaución, xa que algunhas opcións poden causar problemas de reprodución';

  @override
  String get settingsSkipIntrosAndOutros => 'Omitir intros e outros?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Conta atrás dos segmentos multimedia';

  @override
  String get settingsProgressBar => 'Barra de progreso';

  @override
  String get settingsTimer => 'Temporizador';

  @override
  String get settingsBoth => 'Ambos';

  @override
  String get settingsNone => 'Ningún';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Usuario avisado';

  @override
  String get settingsSkip => 'Saltar';

  @override
  String get settingsDoNothing => 'Non facer nada';

  @override
  String get settingsMaxBitrateDescription =>
      'Limita a taxa de bits de transmisión. O contido que a supere converterase para que se axuste.';

  @override
  String get settingsMaxResolutionDescription =>
      'Limita a resolución máxima que solicitará o reprodutor. O contido con máis resolución converterase a esa resolución.';

  @override
  String get settingsPlayerZoomDescription =>
      'Como se debe escalar o vídeo para que se axuste á pantalla.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Motor de reprodución (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Escolle o motor de reprodución predeterminado nos dispositivos Android TV. Os cambios aplícanse á seguinte sesión de reprodución.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (recomendado)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (herdado)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Alternativa';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Comportamento dos títulos Dolby Vision en dispositivos sen decodificación Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Pregunta cada vez';

  @override
  String get settingsPreferHdr10Fallback => 'Prefiro o HDR10 alternativo';

  @override
  String get settingsPreferServerTranscode =>
      'Preferir unha versión compatible';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Perfil 7 Reprodución directa';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Controla se os fluxos da capa de mellora do perfil Dolby Vision 7 deben reproducir directamente.';

  @override
  String get settingsAutoAftkrtEnabled => 'Automático (AFTKRT activado)';

  @override
  String get settingsEnabledOnThisDevice => 'Activado neste dispositivo';

  @override
  String get settingsDisabledPreferTranscode =>
      'Desactivado (preferir transcodificación)';

  @override
  String get settingsResumeRewindDescription =>
      'Ao retomar a reprodución (desde Continuar a visualización ou desde a páxina dun elemento multimedia), cantos segundos se deben rebobinar?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Ao retomar a reprodución despois de premer o botón de pausa, cantos segundos se deben rebobinar?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Cantos segundos para retroceder despois de premer o botón de rebobinado.';

  @override
  String get settingsOneSecond => '1 segundo';

  @override
  String get settingsThreeSeconds => '3 segundos';

  @override
  String get settingsFortyFiveSeconds => '45 segundos';

  @override
  String get settingsSixtySeconds => '60 segundos';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Cantos segundos para saltar cara adiante despois de premer o botón de avance rápido.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 ao decodificador externo';

  @override
  String get settingsCinemaMode => 'Modo Cine';

  @override
  String get settingsCinemaModeSubtitle =>
      'Reproduce tráilers/prerolls antes dunha función principal';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'A extensión ampliada mostra unha tarxeta completa con ilustración e descrición do episodio. Minimal mostra unha superposición de conta atrás compacta. Desactivado oculta o aviso por completo.';

  @override
  String get settingsShort => 'Curto';

  @override
  String get settingsLong => 'Longo';

  @override
  String get settingsVeryLong => 'Moi longo';

  @override
  String get settingsVideoStartDelay => 'Retraso de inicio do vídeo';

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
  String get settingsLiveTvDirect => 'TV en directo directo';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Activa a reprodución directa para a TV en directo';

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
  String get settingsOpenGroups => 'Grupos Abertos';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Crea, únete ou xestiona grupos de SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay activado';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Activa as funcións de visualización en grupo';

  @override
  String get settingsSyncplayButton => 'Botón SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Mostra o botón SyncPlay na barra de navegación';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Corrección avanzada';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Activa a lóxica de sincronización detallada';

  @override
  String get settingsSyncplaySyncCorrection => 'Corrección de sincronización';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Axusta automaticamente a reprodución para estar sincronizada';

  @override
  String get settingsSyncplaySpeedToSync => 'Velocidade para sincronizar';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Usa o axuste da velocidade de reprodución para sincronizar';

  @override
  String get settingsSyncplaySkipToSync => 'Saltar a Sincronización';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Usa a busca para sincronizar';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Retraso de velocidade mínima';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Retraso de velocidade máxima';

  @override
  String get settingsSyncplaySpeedDuration => 'Duración da velocidade';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Retraso mínimo de salto';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Compensación extra';

  @override
  String get onNow => 'En agora';

  @override
  String get collections => 'Coleccións';

  @override
  String get lastPlayed => 'Última xogada';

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
    return 'Lanzamentos recentes de $libraryName';
  }

  @override
  String get autoplayNextEpisode =>
      'Reproducir automaticamente o seguinte episodio';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Reproduce automaticamente o seguinte episodio cando estea dispoñible.';

  @override
  String get skipSilenceTitle => 'Omitir os silencios';

  @override
  String get skipSilenceSubtitle =>
      'Omite automaticamente os segmentos de audio silenciosos cando o fluxo o admita.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Permitir efectos de audio externos';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Permite que as aplicacións de ecualización e efectos (p. ex. Wavelet) se conecten ás sesións de reprodución de Media3.';

  @override
  String get disableTunnelingTitle => 'Desactivar a tunelización';

  @override
  String get disableTunnelingSubtitle =>
      'Forza a reprodución sen tunelización. Útil en dispositivos con descontinuidades de audio/vídeo ao tunelizar.';

  @override
  String get enableTunnelingTitle => 'Activar a tunelización';

  @override
  String get enableTunnelingSubtitle =>
      'Avanzado. Encamiña o audio e o vídeo por unha ruta de hardware acoplada. Está desactivado de forma predeterminada porque provoca cortes de audio/vídeo nalgúns dispositivos.';

  @override
  String get mapDolbyVisionP7Title =>
      'Asignar o perfil 7 de Dolby Vision a HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Reproduce os fluxos do perfil 7 de Dolby Vision como HEVC compatible con HDR10 en dispositivos sen Dolby Vision.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Usar os estilos de subtítulos incrustados';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Aplica as cores, os tipos de letra e a posición incrustados na pista de subtítulos. Desactívao para usar as túas preferencias de estilo.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Usar os tamaños de letra dos subtítulos incrustados';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Aplica as suxestións de tamaño de letra incrustadas na pista de subtítulos. Desactívao para usar o tamaño dos subtítulos das túas preferencias de estilo.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Mostrar os detalles do contido';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Mostra os detalles do elemento seleccionado na parte superior das páxinas de Biblioteca.';

  @override
  String get hideBackdropsInLibraries =>
      'Ocultar as imaxes de fondo mentres navegas?';

  @override
  String get useDetailedSubHeadings => 'Usar subcabeceiras detalladas';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Mostra unha subfila detallada ou mínima nas páxinas de Biblioteca.';

  @override
  String get savedThemesDeleteDialogTitle => 'Eliminar o tema gardado?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Quitar \"$themeName\" da caché deste dispositivo?';
  }

  @override
  String get themeStore => 'Tenda de temas';

  @override
  String get themeStoreSubtitle => 'Explora e garda temas da comunidade';

  @override
  String get themeStoreDescription =>
      'Garda un tema para usalo como os demais temas gardados.';

  @override
  String get themeStoreEmpty => 'Non hai ningún tema dispoñible neste momento.';

  @override
  String get themeStoreLoadFailed =>
      'Non foi posible cargar a Tenda de temas. Comproba a túa conexión e téntao de novo.';

  @override
  String get themeStoreSave => 'Gardar';

  @override
  String get themeStoreSaveAndApply => 'Gardar e aplicar';

  @override
  String get themeStoreSaved => 'Gardado';

  @override
  String get themeStoreInvalidMessage => 'Non foi posible cargar este tema.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Gardouse \"$themeName\".';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Eliminouse \"$themeName\" deste dispositivo.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Non foi posible eliminar \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Temas gardados';

  @override
  String get savedThemesDescription =>
      'Estes son os temas descargados do servidor actual. Ao eliminalos só se quita esta copia local.';

  @override
  String get savedThemesEmpty =>
      'Non se atopou ningún tema gardado para este servidor.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Activo actualmente';
  }

  @override
  String get savedThemesDeleteTooltip => 'Eliminar o tema gardado';

  @override
  String get savedThemesManageSubtitle =>
      'Xestiona os temas descargados neste dispositivo';

  @override
  String get themeEditor => 'Editor de temas';

  @override
  String get themeEditorSubtitle =>
      'Abre o Editor de temas de Moonfin no teu navegador';

  @override
  String get homeScreen => 'Pantalla de inicio';

  @override
  String get bottomBar => 'Barra inferior';

  @override
  String get homeRowsStyleClassic => 'Clásico';

  @override
  String get homeRowsStyleModern => 'Moderno';

  @override
  String get homeRowsSection => 'Filas de inicio';

  @override
  String get homeRowDisplay => 'Visualización das filas de inicio';

  @override
  String get homeRowSections => 'Seccións das filas de inicio';

  @override
  String get homeRowToggles => 'Interruptores das filas de inicio';

  @override
  String get homeRowTogglesSubtitle =>
      'Activa ou desactiva as categorías de filas de inicio baseadas en bibliotecas';

  @override
  String get homeRowTogglesDescription =>
      'Activa os seguintes interruptores para mostrar as filas nas seccións de inicio.';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Clásico mantén o tipo de imaxe e a superposición de información por fila. Moderno usa filas de retrato a imaxe de fondo.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Mostrar as filas de favoritos';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Mostra as filas de películas favoritas, series e outras filas de favoritos nas seccións de inicio.';

  @override
  String get favoritesRowSorting => 'Ordenación das filas de favoritos';

  @override
  String get favoritesRowSortingDescription =>
      'Ordena as filas de favoritos por data de engadido, data de lanzamento, alfabeticamente e máis.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Mostrar as filas de coleccións';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Mostra as filas de coleccións nas seccións de inicio.';

  @override
  String get collectionsRowSorting => 'Ordenación das filas de coleccións';

  @override
  String get collectionsRowSortingDescription =>
      'Ordena as filas de coleccións por data de engadido, data de lanzamento, alfabeticamente e máis.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Mostrar as filas de xéneros';

  @override
  String get displayGenresRowsSubtitle =>
      'Mostra as filas de xéneros nas seccións de inicio.';

  @override
  String get genresRowSorting => 'Ordenación das filas de xéneros';

  @override
  String get genresRowSortingDescription =>
      'Ordena as filas de xéneros por data de engadido, data de lanzamento, alfabeticamente e máis.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Elementos das filas de xéneros';

  @override
  String get genresRowItemsDescription =>
      'Mostra películas, series ou ambas nas filas de xéneros.';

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
  String get displayPlaylistsRows =>
      'Mostrar as filas de listas de reprodución';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Mostra as filas de listas de reprodución nas seccións de inicio.';

  @override
  String get playlistsRowSorting =>
      'Ordenación das filas de listas de reprodución';

  @override
  String get playlistsRowSortingDescription =>
      'Ordena as filas de listas de reprodución por data de engadido, data de lanzamento, alfabeticamente e máis.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Mostrar as filas de audio';

  @override
  String get displayAudioRowsSubtitle =>
      'Mostra as filas de audio nas seccións de inicio.';

  @override
  String get audioRowsSorting => 'Ordenación das filas de audio';

  @override
  String get audioRowsSortingDescription =>
      'Ordena as filas de audio por data de engadido, data de lanzamento, alfabeticamente e máis.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Listas de reprodución de audio';

  @override
  String get appearance => 'Aparencia';

  @override
  String get layout => 'Disposición';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Teclado';

  @override
  String get navButtons => 'Botóns';

  @override
  String get rendering => 'Renderización';

  @override
  String get mpvConfiguration => 'Configuración de MPV';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Aplicación de reprodutor externo';

  @override
  String get externalPlayerAppDescription =>
      'Define un reprodutor externo para activar a opción de reproducir cunha pulsación longa';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Mostra o selector de aplicacións cando comece a reprodución.';

  @override
  String get loadingInstalledPlayers =>
      'Cargando os reprodutores instalados...';

  @override
  String get connection => 'Conexión';

  @override
  String get audioTranscodeTarget => 'Destino da transcodificación de audio';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Compatible con este dispositivo';

  @override
  String get notSupportedOnThisDevice => 'Non compatible con este dispositivo';

  @override
  String get mediaPlayerBehavior => 'Comportamento do reprodutor multimedia';

  @override
  String get playbackEnhancements => 'Melloras da reprodución';

  @override
  String get alwaysOn => 'Sempre activo.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Substituír Omitir créditos pola vista de A continuación';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Mostra a superposición de A continuación en vez do botón Omitir créditos.';

  @override
  String get playerRouting => 'Encamiñamento do reprodutor';

  @override
  String get preferSoftwareDecoders =>
      'Preferir os decodificadores por software';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Usa FFmpeg (audio) e libgav1 (AV1) antes que os decodificadores por hardware. Desactívao se falla o passthrough de audio por HDMI.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Abre a reprodución de vídeo na aplicación externa seleccionada en Android TV.';

  @override
  String get automaticQueuing => 'Cola automática';

  @override
  String get preferSdhSubtitles => 'Preferir os subtítulos SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Prioriza as pistas de subtítulos SDH/CC ao seleccionar automaticamente.';

  @override
  String get webDiagnostics => 'Diagnóstico web';

  @override
  String get webDiagnosticsTitle => 'Diagnóstico web de Moon TV';

  @override
  String get webDiagnosticsIntro =>
      'Usa esta páxina para diagnosticar problemas de conectividade do navegador (CORS, contido mixto e configuración de descubrimento).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Detectouse un fallo de contido mixto';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Detectouse un fallo de CORS/preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV detectou unha páxina HTTPS que tenta chamar a un URL de servidor HTTP. Os navegadores bloquean esta solicitude antes de que chegue ao teu servidor.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV detectou un fallo de solicitude a nivel de navegador que adoita deberse á falta de cabeceiras CORS ou de preflight no servidor multimedia.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL de destino: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detalle: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Contexto de execución actual';

  @override
  String get webDiagnosticsOrigin => 'Orixe';

  @override
  String get webDiagnosticsScheme => 'Esquema';

  @override
  String get webDiagnosticsPluginMode => 'Modo de complemento';

  @override
  String get webDiagnosticsWebRtcScan => 'Exploración WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL de servidor forzado';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL de servidor predeterminado';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL do proxy de descubrimento';

  @override
  String get notConfigured => 'non configurado';

  @override
  String get webDiagnosticsMixedContent => 'Contido mixto';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Esta páxina cárgase por HTTPS, pero un ou máis URL configurados son HTTP. Os navegadores bloquean que as páxinas HTTPS chamen a API HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Solución: serve o teu servidor multimedia ou o punto final do proxy por HTTPS, ou carga Moon TV por HTTP só en redes locais de confianza.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Non se detectou ningunha configuración obvia de contido mixto na configuración de execución actual.';

  @override
  String get webDiagnosticsCorsChecklist => 'Lista de comprobación de CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Permite a orixe do navegador en Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Inclúe Authorization, X-Emby-Authorization e X-Emby-Token en Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Expón Content-Range e Accept-Ranges para o comportamento de transmisión e busca.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Devolve 204 ás solicitudes de preflight OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Exemplo de fragmento de cabeceiras (estilo nginx)';

  @override
  String get note => 'Nota';

  @override
  String get webDiagnosticsNonWebNote =>
      'Esta ruta de diagnóstico está pensada para compilacións web. Se ves isto noutra plataforma, é posible que estas comprobacións non se apliquen.';

  @override
  String get backToServerSelect => 'Volver á selección de servidor';

  @override
  String get signOutAllUsers => 'Pechar a sesión de todos os usuarios';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'O permiso do micrófono está denegado permanentemente. Actívao na configuración do sistema.';

  @override
  String get voiceSearchPermissionRequired =>
      'Requírese o permiso do micrófono para a busca por voz.';

  @override
  String get voiceSearchNoMatch => 'Non se entendeu. Téntao de novo.';

  @override
  String get voiceSearchNoSpeechDetected => 'Non se detectou ningunha fala.';

  @override
  String get voiceSearchMicrophoneError => 'Erro do micrófono.';

  @override
  String get voiceSearchNeedsInternet =>
      'A busca por voz precisa conexión a internet.';

  @override
  String get voiceSearchServiceBusy =>
      'O servizo de voz está ocupado. Téntao de novo.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'O permiso do micrófono está denegado permanentemente.';

  @override
  String get microphonePermissionDenied =>
      'O permiso do micrófono está denegado.';

  @override
  String get speechRecognitionUnavailable =>
      'O recoñecemento de voz non está dispoñible neste dispositivo.';

  @override
  String get openIosRoutePicker => 'Abrir o selector de rutas de iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'O selector de rutas de AirPlay non está dispoñible neste dispositivo.';

  @override
  String get videos => 'Vídeos';

  @override
  String get trailers => 'Tráilers';

  @override
  String get programs => 'Programas';

  @override
  String get songs => 'Cancións';

  @override
  String get photoAlbums => 'Álbums de fotos';

  @override
  String get photos => 'Fotos';

  @override
  String get people => 'Persoas';

  @override
  String get recentlyReleasedEpisodes => 'Episodios lanzados recentemente';

  @override
  String get watchAgain => 'Ver de novo';

  @override
  String get guestAppearances => 'Aparicións como convidado';

  @override
  String get appearancesSeerr => 'Aparicións';

  @override
  String get crewContributionsSeerr => 'Contribucións do equipo';

  @override
  String get watchWithGroup => 'Ver co grupo';

  @override
  String get errors => 'Erros';

  @override
  String get warnings => 'Avisos';

  @override
  String get disk => 'Disco';

  @override
  String get openInBrowser => 'Abrir no navegador';

  @override
  String get embeddedBrowserNotAvailable =>
      'O navegador incrustado non está dispoñible nesta plataforma.';

  @override
  String get adminRestartServerConfirmation =>
      'Seguro que queres reiniciar o servidor?';

  @override
  String get adminShutdownServerConfirmation =>
      'Seguro que queres apagar o servidor? Terás que reinicialo manualmente.';

  @override
  String get internal => 'Interno';

  @override
  String get idle => 'Inactivo';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Non se atopou ningún usuario';

  @override
  String get adminNoUsersMatchSearch => 'Ningún usuario coincide coa túa busca';

  @override
  String get adminNoDevicesFound => 'Non se atopou ningún dispositivo';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Ningún dispositivo coincide cos filtros actuais';

  @override
  String get passwordSet => 'Contrasinal definido';

  @override
  String get noPasswordConfigured => 'Non hai ningún contrasinal configurado';

  @override
  String get remoteAccess => 'Acceso remoto';

  @override
  String get localOnly => 'Só local';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Produciuse un erro ao cargar a analítica multimedia';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Analítica combinada de todas as bibliotecas multimedia.';

  @override
  String get analyticsTopArtists => 'Artistas principais';

  @override
  String get analyticsTopAuthors => 'Autores principais';

  @override
  String get analyticsTopContributors => 'Colaboradores principais';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bibliotecas',
      one: '1 biblioteca',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Aínda non hai totais de contido indexado para esta selección.';

  @override
  String get analyticsLibraryDetails => 'Detalles da biblioteca';

  @override
  String get analyticsLibraryBreakdown => 'Distribución por biblioteca';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Non hai ningunha biblioteca dispoñible.';

  @override
  String get adminServerAdministrationTitle => 'Administración do servidor';

  @override
  String get adminServerPathData => 'Datos';

  @override
  String get adminServerPathImageCache => 'Caché de imaxes';

  @override
  String get adminServerPathCache => 'Caché';

  @override
  String get adminServerPathLogs => 'Rexistros';

  @override
  String get adminServerPathMetadata => 'Metadatos';

  @override
  String get adminServerPathTranscode => 'Transcodificación';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Este servidor non devolveu ningún camiño.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% usado';
  }

  @override
  String get userActivity => 'Actividade dos usuarios';

  @override
  String get systemEvents => 'Eventos do sistema';

  @override
  String get needsAttention => 'Precisa atención';

  @override
  String get adminDrawerSectionServer => 'Servidor';

  @override
  String get adminDrawerSectionPlayback => 'Reprodución';

  @override
  String get adminDrawerSectionDevices => 'Dispositivos';

  @override
  String get adminDrawerSectionAdvanced => 'Avanzado';

  @override
  String get adminDrawerSectionPlugins => 'Complementos';

  @override
  String get adminDrawerSectionLiveTv => 'TV en directo';

  @override
  String get homeVideos => 'Vídeos caseiros';

  @override
  String get mixedContent => 'Contido mixto';

  @override
  String get homeVideosAndPhotos => 'Vídeos caseiros e fotos';

  @override
  String get mixedMoviesAndShows => 'Películas e series mixtas';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Non se atopou ningunha gravación';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Non se atoparon páxinas de imaxe no arquivo .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Fallou o renderizador incrustado ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Fallou o renderizador de EPUB ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Falta o ficheiro local para o lector: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status ao abrir os datos do libro desde $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Non hai ningún punto final de libro lexible dispoñible';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Formato de arquivo de banda deseñada non admitido: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'O complemento de extracción de CBR non está dispoñible nesta plataforma.';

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
      'Produciuse un erro ao extraer o arquivo .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'A extracción de CB7 non está dispoñible nesta plataforma.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'O complemento de extracción de CB7 non está dispoñible nesta plataforma.';

  @override
  String get closeGenrePanel => 'Pechar o panel de xéneros';

  @override
  String get loadingShuffle => 'Cargando a reprodución aleatoria...';

  @override
  String get libraryShuffleLabel => 'ALEATORIO POR BIBLIOTECA';

  @override
  String get randomShuffleLabel => 'ALEATORIO TOTAL';

  @override
  String get genresShuffleLabel => 'ALEATORIO POR XÉNEROS';

  @override
  String get autoHdrSwitching => 'Cambio automático a HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Activa automaticamente o HDR na reprodución de vídeo HDR e restaura o modo de pantalla ao saír.';

  @override
  String get whenFullscreen => 'En pantalla completa';

  @override
  String get changeArtwork => 'Cambiar a ilustración';

  @override
  String get missing => 'Falta';

  @override
  String get transcodingLimits => 'Límites de transcodificación';

  @override
  String get clearAllArtworkButton => 'Limpar todas as ilustracións?';

  @override
  String get clearAllArtworkWarning =>
      'Seguro que queres limpar todas as ilustracións descargadas?';

  @override
  String get confirmClear => 'Confirmar a limpeza';

  @override
  String confirmClearMessage(String itemType) {
    return 'Seguro que queres limpar esta imaxe ($itemType)?';
  }

  @override
  String get uploadButton => 'Cargar?';

  @override
  String get resolutionLabel => 'Resolución: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Mostrar só as ilustracións no idioma da interface';

  @override
  String get confirmClearAll => 'Confirmar a limpeza de todo';

  @override
  String get imageUploadSuccess => 'A imaxe cargouse correctamente!';

  @override
  String imageUploadFailed(String error) {
    return 'Produciuse un erro ao cargar a imaxe: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Produciuse un erro ao definir a imaxe: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Produciuse un erro ao eliminar a imaxe: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Produciuse un erro ao limpar todas as ilustracións: $error';
  }

  @override
  String get yes => 'Si';

  @override
  String get posterCategory => 'Cartel';

  @override
  String get backdropsCategory => 'Fondos';

  @override
  String get bannerCategory => 'Báner';

  @override
  String get logoCategory => 'Logotipo';

  @override
  String get thumbnailCategory => 'Miniatura';

  @override
  String get artCategory => 'Arte';

  @override
  String get discArtCategory => 'Arte do disco';

  @override
  String get screenshotCategory => 'Captura de pantalla';

  @override
  String get boxCoverCategory => 'Portada da caixa';

  @override
  String get boxRearCoverCategory => 'Contraportada da caixa';

  @override
  String get menuArtCategory => 'Arte do menú';

  @override
  String get confirmItemPoster => 'cartel';

  @override
  String get confirmItemBackdrop => 'fondo';

  @override
  String get confirmItemBanner => 'báner';

  @override
  String get confirmItemLogo => 'logotipo';

  @override
  String get confirmItemThumbnail => 'miniatura';

  @override
  String get confirmItemArt => 'arte';

  @override
  String get confirmItemDiscArt => 'arte do disco';

  @override
  String get confirmItemScreenshot => 'captura de pantalla';

  @override
  String get confirmItemBoxCover => 'portada da caixa';

  @override
  String get confirmItemBoxRearCover => 'contraportada da caixa';

  @override
  String get confirmItemMenuArt => 'arte do menú';

  @override
  String get resolutionAll => 'Todas';

  @override
  String get resolutionHigh => 'Alta (1080p+)';

  @override
  String get resolutionMedium => 'Media (720p)';

  @override
  String get resolutionLow => 'Baixa (<720p)';

  @override
  String get sources => 'Fontes';

  @override
  String get audiobookChapters => 'Capítulos';

  @override
  String get audiobookBookmarks => 'Marcadores';

  @override
  String get audiobookNotes => 'Notas';

  @override
  String get audiobookQueue => 'Cola';

  @override
  String get audiobookTimeline => 'Cronoloxía';

  @override
  String get audiobookTimelineEmpty => 'A cronoloxía está baleira';

  @override
  String get audiobookFocusedTimeline => 'Cronoloxía enfocada';

  @override
  String get audiobookExportBookmarks => 'Exportar os marcadores';

  @override
  String get audiobookExportNotes => 'Exportar as notas';

  @override
  String get audiobookExportAll => 'Exportar todo';

  @override
  String audiobookExportSuccess(String path) {
    return 'Exportouse a $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Fallou a exportación: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Letras';

  @override
  String get audiobookAddBookmark => 'Engadir un marcador';

  @override
  String get audiobookAddNote => 'Engadir unha nota';

  @override
  String get audiobookEditNote => 'Editar a nota';

  @override
  String get audiobookNoteHint => 'Escribe unha nota para este momento';

  @override
  String get audiobookSleepTimer => 'Temporizador de sono';

  @override
  String get audiobookSleepOff => 'Desactivado';

  @override
  String get audiobookSleepEndOfChapter => 'Fin do capítulo';

  @override
  String get audiobookSleepCustom => 'Personalizado';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Quedan $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Velocidade de reprodución';

  @override
  String get audiobookRemainingTime => 'Restante';

  @override
  String get audiobookElapsedTime => 'Transcorrido';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Atrás ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Adiante ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Capítulo anterior';

  @override
  String get audiobookNextChapter => 'Capítulo seguinte';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Capítulo $current de $total';
  }

  @override
  String get audiobookNoChapters => 'Non hai capítulos';

  @override
  String get audiobookNoBookmarks => 'Aínda non hai marcadores';

  @override
  String get audiobookNoNotes => 'Aínda non hai notas';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Marcador engadido en $position';
  }

  @override
  String get audiobookSpeedReset => 'Restablecer a 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Gardar';

  @override
  String get audiobookCancel => 'Cancelar';

  @override
  String get audiobookDelete => 'Eliminar';

  @override
  String get subtitlePreferences => 'Preferencias dos subtítulos';

  @override
  String get subtitlePreferencesDescription =>
      'Cambia os modos de subtítulos, os idiomas predeterminados, a aparencia e as opcións de renderización.';

  @override
  String get subtitleRendering => 'Renderización dos subtítulos';

  @override
  String get displayOptions => 'Opcións de visualización';

  @override
  String get releaseDateAscending => 'Data de lanzamento (ascendente)';

  @override
  String get releaseDateDescending => 'Data de lanzamento (descendente)';

  @override
  String get groupContributions => 'Agrupar as contribucións';

  @override
  String get groupMultipleRoles => 'Agrupar múltiples roles';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Aviso de acceso de escritura á biblioteca';

  @override
  String get libraryWriteAccessHowToFix => 'Como solucionalo:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Concede permisos de escritura ao usuario do servizo Jellyfin (p. ex., jellyfin ou o PUID/PGID de Docker) para os cartafoles da túa biblioteca multimedia no servidor.\n\n2. Ou ben vai ao panel de control de Jellyfin -> Bibliotecas, edita esta biblioteca e desactiva \'Gardar as ilustracións nos cartafoles multimedia\' para almacenalas na base de datos interna de Jellyfin.';

  @override
  String get dismiss => 'Descartar';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'A túa biblioteca \'$libraryName\' está configurada para gardar as ilustracións directamente nos cartafoles multimedia (\'Gardar as ilustracións nos cartafoles multimedia\' está activado). Non obstante, Jellyfin comprobou o acceso de escritura e non ten permiso para escribir ficheiros neste directorio:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Semella que Jellyfin non puido actualizar a ilustración. A túa biblioteca está configurada para gardar as ilustracións directamente nos cartafoles multimedia (\'Gardar as ilustracións nos cartafoles multimedia\' está activado). Este erro adoita producirse cando o proceso do servidor Jellyfin non ten permiso para escribir ficheiros nos teus directorios multimedia.';

  @override
  String get externalLists => 'Listas externas';

  @override
  String get replay => 'Reproducir de novo';

  @override
  String get fileInformation => 'Información do ficheiro';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Tamaño: $size  •  Formato: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Mostrar todas as pistas de audio ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Mostrar todas as pistas de subtítulos ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Comprobando a capacidade de reprodución directa...';

  @override
  String get directPlayCapabilityLabel => 'Capacidade de reprodución directa: ';

  @override
  String get forced => 'Forzado';

  @override
  String get transcodeContainerNotSupported =>
      'O reprodutor non admite o formato do contedor.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'O códec de vídeo non é compatible.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'O códec de audio non é compatible.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'O formato dos subtítulos non é compatible (require incrustalos no vídeo).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'O perfil de audio non é compatible.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'O perfil de vídeo non é compatible.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'O nivel de vídeo non é compatible.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Este dispositivo non admite a resolución do vídeo.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'A profundidade de bits do vídeo non é compatible.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'A velocidade de fotogramas do vídeo non é compatible.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'A taxa de bits do ficheiro supera o límite de transmisión do reprodutor.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'A taxa de bits do vídeo supera o límite de transmisión.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'A taxa de bits do audio supera o límite de transmisión.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'O número de canles de audio non é compatible.';

  @override
  String get sortAlphabetical => 'Alfabético';

  @override
  String get sortReleaseAscending => 'Orde de lanzamento (ascendente)';

  @override
  String get sortReleaseDescending => 'Orde de lanzamento (descendente)';

  @override
  String get sortCustomDragDrop => 'Personalizado (arrastrar e soltar)';

  @override
  String get playlistSortOptions =>
      'Opcións de ordenación da lista de reprodución';

  @override
  String get resetSort => 'Restablecer a ordenación';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Ver de novo T$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Ver de novo a lista de reprodución';

  @override
  String get noSubtitlesFound => 'Non se atoparon subtítulos.';

  @override
  String get adminControls => 'Controis de administración';

  @override
  String get impellerRendering => 'Motor de renderización (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller é o renderizador de GPU moderno de Flutter, para animacións máis fluídas e menos interrupcións. Nalgúns descodificadores de TV e GPU antigas pode provocar defectos visuais ou vídeo en negro; desactívao se os detectas. Automático escolle o mellor valor predeterminado para o teu dispositivo. Reinicia Moon TV para aplicalo.';

  @override
  String get impellerAuto => 'Automático';

  @override
  String get impellerOn => 'Activado';

  @override
  String get impellerOff => 'Desactivado';

  @override
  String get impellerRestartTitle => 'Cómpre reiniciar';

  @override
  String get impellerRestartMessage =>
      'Moon TV ten que reiniciarse para cambiar o motor de renderización. Pecha a aplicación agora e ábrea de novo para aplicalo.';

  @override
  String get impellerCloseNow => 'Pechar a aplicación agora';

  @override
  String get adminRefreshLibrary => 'Actualizar a biblioteca';

  @override
  String get adminRefreshAllLibraries => 'Actualizar todas as bibliotecas';

  @override
  String get adminRepoSortDateOldest =>
      'Data de engadido (máis antigas primeiro)';

  @override
  String get adminRepoSortDateNewest =>
      'Data de engadido (máis recentes primeiro)';

  @override
  String get adminRepoSortNameAsc => 'Alfabético (A a Z)';

  @override
  String get adminRepoSortNameDesc => 'Alfabético (Z a A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Cargando a analítica do servidor... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Igual que a orixe';

  @override
  String get imdbTop250Movies => 'Top 250 películas de IMDb';

  @override
  String get imdbTop250TvShows => 'Top 250 series de TV de IMDb';

  @override
  String get imdbMostPopularMovies => 'Películas máis populares de IMDb';

  @override
  String get imdbMostPopularTvShows => 'Series de TV máis populares de IMDb';

  @override
  String get imdbLowestRatedMovies => 'Películas peor valoradas de IMDb';

  @override
  String get imdbTopEnglishMovies => 'Mellores películas en inglés de IMDb';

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
