// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'Preferències del compte';

  @override
  String get interfaceLanguage => 'Idioma de la interfície';

  @override
  String get systemLanguageDefault => 'Predeterminat del sistema';

  @override
  String get signIn => 'Iniciar sessió';

  @override
  String get empty => 'Buit';

  @override
  String connectingToServer(String serverName) {
    return 'S\'està connectant a $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Contrasenya';

  @override
  String get username => 'Nom d\'usuari';

  @override
  String get email => 'Correu electrònic';

  @override
  String get quickConnectInstruction =>
      'Introduïu aquest codi al tauler web del vostre servidor:';

  @override
  String get waitingForAuthorization => 'Esperant l\'autorització...';

  @override
  String get back => 'Enrere';

  @override
  String get serverUnavailable => 'El servidor no està disponible';

  @override
  String get loginFailed => 'No s\'ha pogut iniciar la sessió';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect no disponible: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect no disponible ($status): $detail';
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
  String get whosWatching => 'Qui està mirant?';

  @override
  String get addUser => 'Afegeix usuari';

  @override
  String get selectServer => 'Seleccioneu Servidor';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV versió $version';
  }

  @override
  String get savedServers => 'Servidors guardats';

  @override
  String get discoveredServers => 'Servidors descoberts';

  @override
  String get noneFound => 'No s\'ha trobat cap';

  @override
  String get unableToConnectToServer => 'No es pot connectar al servidor';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Afegeix servidor';

  @override
  String get embyConnect => 'Emby Connecta';

  @override
  String get removeServer => 'Elimina el servidor';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Vols suprimir \"$serverName\" dels teus servidors?';
  }

  @override
  String get cancel => 'Cancel·la';

  @override
  String get remove => 'Elimina';

  @override
  String get connectToServer => 'Connecteu-vos al servidor';

  @override
  String get serverAddress => 'Adreça del servidor';

  @override
  String get serverAddressHint => 'https://el-teu-servidor.exemple.com';

  @override
  String get connect => 'Connecta\'t';

  @override
  String get secureStorageUnavailable => 'Emmagatzematge segur no disponible';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV no ha pogut accedir al teu gestor de claus del sistema. L\'inici de sessió pot continuar, però és possible que l\'emmagatzematge de testimoni segur no estigui disponible fins que no es desbloquegi el gestor de claus.';

  @override
  String get ok => 'D\'acord';

  @override
  String get settingsAppearanceTheme => 'Tema de l\'aplicació';

  @override
  String get detailScreenStyle => 'Estil de la secció de detalls';

  @override
  String get detailScreenStyleSubtitle =>
      'Clàssic es el disseny original de Moon TV centrat. Modern es el disseny cinemàtic interactiu.';

  @override
  String get detailScreenStyleMoonfin => 'Clàssic';

  @override
  String get detailScreenStyleModern => 'Modern';

  @override
  String get expandedTabs => 'Pestanyes desplegades';

  @override
  String get expandedTabsSubtitle =>
      'Mostra automàticament el contingut de les pestanyes mentre hi navegues. Desactiva-ho per obrir i tancar cada pestanya manualment.';

  @override
  String get showTechnicalDetails => 'Mostrar els detalls tècnics?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Mostra el còdec, la resolució i la informació del flux al resum del bàner';

  @override
  String get recommendationSystem => 'Sistema de recomanacions';

  @override
  String get recommendationSystemSubtitle =>
      'Utilitza l\'algorisme local de recomanacions de Moon TV (Recomanacions Moon TV) o les mètriques de similitud en línia de TMDb. Nota: Les recomanacions en línia requereixen tenir configurat Descobreix.';

  @override
  String get recommendationSystemMoonfin => 'Recomanacions Moon TV';

  @override
  String get recommendationSystemTmdb => 'Similitud de TMDb';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Aplicar el límit de classificació parental?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Limita els suggeriments de Recomanacions Moon TV segons la classificació parental del contingut de destinació';

  @override
  String get interfaceStyle => 'Estil de l\'interfaç';

  @override
  String get interfaceStyleSubtitle =>
      'Automàtic s\'adapta al teu dispositiu. Tria Apple o Material per forçar un aspecte concret.';

  @override
  String get interfaceStyleAutomatic => 'Automàtic';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Disposició de la interfície';

  @override
  String get interfaceLayoutSubtitle =>
      'Canvia el tipus de disposicó detectada si el teu dispositiu no es reconeix correctament. Reinicia Moon TV per aplicar els canvis.';

  @override
  String get interfaceLayoutAutomatic => 'Automàtic';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Escriptori';

  @override
  String get interfaceLayoutPhone => 'Mòbil';

  @override
  String get glassQuality => 'Qualitat de Glass';

  @override
  String get oledMode => 'Mode OLED';

  @override
  String get oledModeSubtitle =>
      'Profunditza els negres i enriqueix l\'art. Millor en pantalles OLED.';

  @override
  String get oledModeSubtle => 'Subtil';

  @override
  String get oledModeVivid => 'Viu';

  @override
  String get glassQualitySubtitle =>
      'Auto tria el millor efecte Glass per a aquest dispositiu. Complet força un desenfocament real; Reduït utilitza un efecte lleuger que estalvia energia de la GPU.';

  @override
  String get glassQualityAuto => 'Auto';

  @override
  String get glassQualityFull => 'Complet';

  @override
  String get glassQualityReduced => 'Reduït';

  @override
  String get performanceMode => 'Rendiment';

  @override
  String get performanceModeSubtitle =>
      'El mode automàtic avalua aquest dispositiu i es modera en aquells que van justos de memòria, cosa que manté menys imatges a la memòria i deixa els tràilers com a imatges fixes. Té ple efecte a partir del següent inici.';

  @override
  String get performanceModeAuto => 'Automàtic';

  @override
  String get performanceModeStandard => 'Estàndard';

  @override
  String get performanceModeReduced => 'Reduït';

  @override
  String get trailerPreviewHeldBack =>
      'Desactivat perquè el Rendiment està configurat com a Reduït per a aquest dispositiu';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Aplica un tema totalment personalitzat i canvia entre una interfície d\'usuari inspirada en Apple o en Material.';

  @override
  String get customThemeTitle => 'Tema personalitzat';

  @override
  String get customThemeSubtitle =>
      'Els temes personalitzats modifiquen els elements visuals de tot Moon TV. Tria una d\'aquestes opcions segons el teu estil.';

  @override
  String get keyboardPreferSystemIme => 'Preferiu el teclat del sistema';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Utilitzeu el mètode d\'entrada del dispositiu de manera predeterminada per a l\'entrada de text';

  @override
  String get controller => 'Controlador';

  @override
  String get gamepadNavigation => 'Navegació amb comandament';

  @override
  String get gamepadNavigationDescription =>
      'Permet que un comandament de joc connectat mogui el focus i seleccioni elements';

  @override
  String get themeMoonfin => 'Clàssic';

  @override
  String get themeMoonfinSubtitle => 'L’aspecte predeterminat original i net.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Estil Synthwave amb resplendor magenta, text cian i contrast de crom més fort';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Estil Liquid Glass amb un fons de gradient en moviment, superfícies esmerilades i accent blau Apple';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Estil retro de pixel art amb una paleta contundent, vores quadrades, ombres marcades i una tipografia de píxels';

  @override
  String get embyConnectSignInSubtitle =>
      'Inicieu la sessió amb el vostre compte Emby Connect';

  @override
  String get emailOrUsername => 'Correu electrònic o nom d\'usuari';

  @override
  String get selectAServer => 'Seleccioneu un servidor';

  @override
  String get tryAgain => 'Torna-ho a provar';

  @override
  String get noLinkedServers =>
      'No hi ha cap servidor enllaçat a aquest compte Emby Connect';

  @override
  String get invalidEmbyConnectCredentials =>
      'Credencials Emby Connect no vàlides';

  @override
  String get invalidEmbyConnectLogin =>
      'El nom d\'usuari o la contrasenya de Emby Connect no són vàlids';

  @override
  String get embyConnectExchangeNotSupported =>
      'El servidor no admet l\'intercanvi Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Error de xarxa en contactar amb Emby Connect o amb el servidor seleccionat';

  @override
  String get loadingLinkedServers =>
      'S\'estan carregant servidors enllaçats...';

  @override
  String get connectingToServerEllipsis => 'S\'està connectant al servidor...';

  @override
  String get noReachableAddress =>
      'No s\'ha proporcionat cap adreça accessible';

  @override
  String get invalidServerExchangeResponse =>
      'Resposta no vàlida del punt final d\'intercanvi de servidors';

  @override
  String unableToConnectTo(String target) {
    return 'No es pot connectar a $target';
  }

  @override
  String get exitApp => 'Sortir de Moon TV?';

  @override
  String get exitAppConfirmation => 'Esteu segur que voleu sortir?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Sortida';

  @override
  String get gameMenu => 'Menú';

  @override
  String get gamePaused => 'En pausa';

  @override
  String get gameSaveState => 'Desa l’estat actual';

  @override
  String get games => 'Jocs';

  @override
  String get gameLoadState => 'Carregar estat';

  @override
  String get gameFastForward => 'Avançar';

  @override
  String get gameEmulatorSettings => 'Paràmetres de l\'emulador';

  @override
  String get gameNoCoreOptions => 'Aquest nucli no té opcions ajustables.';

  @override
  String get gameHoldToOpenMenu => 'Mantén premut per obrir el menú';

  @override
  String get gamePlaybackUnsupported =>
      'Encara no es poden executar jocs en aquest dispositiu.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'No s\'ha pogut carregar cap fila inicial';

  @override
  String get noHomeRowsHint =>
      'Proveu d\'actualitzar o reduir les seccions de casa actives.';

  @override
  String get retryHomeRows => 'Torneu a provar les files d\'inici';

  @override
  String get guide => 'Guia';

  @override
  String get recordings => 'Enregistraments';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Horari';

  @override
  String get noItemsFound => 'No s\'han trobat elements';

  @override
  String get home => 'Inici';

  @override
  String get browseAll => 'Exploreu-ho tot';

  @override
  String get genres => 'Gèneres';

  @override
  String get collectionPlaceholder =>
      'Els elements de la col·lecció apareixeran aquí';

  @override
  String get browseByLetter => 'Navega per lletra';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'La navegació alfabètica apareixerà aquí';

  @override
  String get suggestions => 'Suggeriments';

  @override
  String get suggestionsPlaceholder =>
      'Els elements suggerits apareixeran aquí';

  @override
  String get failedToLoadLibraries =>
      'No s\'han pogut carregar les biblioteques';

  @override
  String get noLibrariesFound => 'No s\'han trobat biblioteques';

  @override
  String get library => 'Biblioteca';

  @override
  String get displaySettings => 'Configuració de la pantalla';

  @override
  String get allGenres => 'Tots els Gèneres';

  @override
  String get noGenresFound => 'No s\'han trobat gèneres';

  @override
  String failedToLoadFolderError(String error) {
    return 'No s\'ha pogut carregar la carpeta: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Aquesta carpeta està buida';

  @override
  String itemCountLabel(int count) {
    return '$count elements';
  }

  @override
  String get failedToLoadFavorites => 'No s\'han pogut carregar els preferits';

  @override
  String get retry => 'Torna-ho a provar';

  @override
  String get noFavoritesYet => 'Encara no hi ha cap preferit';

  @override
  String get favorites => 'Preferits';

  @override
  String totalCountItems(int count) {
    return '$count Elements';
  }

  @override
  String get continuing => 'Continuant';

  @override
  String get ended => 'S\'ha acabat';

  @override
  String get sortAndFilter => 'Ordena i filtra';

  @override
  String get sortBy => 'Ordena per';

  @override
  String get display => 'Mostra';

  @override
  String get small => 'Petit';

  @override
  String get medium => 'Mitjana';

  @override
  String get large => 'Gran';

  @override
  String get scrollDirection => 'Direcció de desplaçament';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horitzontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Gèneres';
  }

  @override
  String get views => 'Vistes';

  @override
  String get albums => 'Àlbums';

  @override
  String get albumArtists => 'Artistes de l\'àlbum';

  @override
  String get artists => 'Artistes';

  @override
  String get bookmarks => 'Adreces d\'interès';

  @override
  String get noSavedBookmarks =>
      'Encara no hi ha cap marcador desat per a aquest títol.';

  @override
  String get openBook => 'Obrir llibre';

  @override
  String get chapter => 'Capítol';

  @override
  String get page => 'Pàgina';

  @override
  String get bookmark => 'Marcador';

  @override
  String get justNow => 'Just ara';

  @override
  String minutesAgo(int count) {
    return 'Fa ${count}m';
  }

  @override
  String hoursAgo(int count) {
    return 'Fa ${count}h';
  }

  @override
  String daysAgo(int count) {
    return 'Fa ${count}d';
  }

  @override
  String get discoverySubjects => 'Matèries de descoberta';

  @override
  String get pickDiscoverySubjects =>
      'Trieu quins feeds de temes voleu mostrar a Discover.';

  @override
  String get apply => 'Aplica';

  @override
  String get openLink => 'Obriu l\'enllaç';

  @override
  String get scanWithYourPhone => 'Escaneja amb el teu telèfon';

  @override
  String get audiobookGenres => 'Gèneres d\'audiollibres';

  @override
  String get pickAudiobookGenres =>
      'Trieu quins gèneres voleu mostrar a Audiobook Discover.';

  @override
  String get discoverAudiobooks => 'Descobreix Audiollibres';

  @override
  String get librivoxDescription =>
      'Títols de domini públic populars de LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count títols';
  }

  @override
  String get scrollLeft => 'Desplaça\'t cap a l\'esquerra';

  @override
  String get scrollRight => 'Desplaceu-vos cap a la dreta';

  @override
  String get scrollToTop => 'Torna a dalt';

  @override
  String get couldNotLoadGenre =>
      'No s\'ha pogut carregar aquest gènere en aquest moment.';

  @override
  String get continueReading => 'Continuar llegint';

  @override
  String get savedHighlights => 'Destacats';

  @override
  String get continueListening => 'Continuar escoltant';

  @override
  String get listen => 'Escolta';

  @override
  String get resume => 'Reprèn';

  @override
  String get failedToLoadLibrary => 'No s\'ha pogut carregar la biblioteca';

  @override
  String get popularNow => 'Populars ara';

  @override
  String get savedForLater => 'Guardat per a més tard';

  @override
  String get topListens => 'Àudiollibres populars';

  @override
  String get unreadDiscoveries => 'Descobriments no llegits';

  @override
  String get pickUpAgain => 'Tornar a recollir';

  @override
  String get bookHighlightsDescription =>
      'Els teus llibres amb els aspectes més destacats, els preferits o el progrés de la lectura.';

  @override
  String get handPickedFromLibrary => 'Triat a mà de la vostra biblioteca.';

  @override
  String get handPickedFromListeningQueue =>
      'Triat a mà de la vostra cua d\'escolta.';

  @override
  String get booksWithHighlights =>
      'Llibres amb aspectes destacats, preferits o progrés de lectura.';

  @override
  String get jumpBackNarration =>
      'Torna a la narració sense buscar el teu lloc.';

  @override
  String get unreadBooksReady =>
      'Llibres sense llegir preparats per a la propera hora tranquil·la.';

  @override
  String get quickAccessFavorites =>
      'Accés ràpid als llibres als quals continues tornant.';

  @override
  String get searchAudiobooks => 'Cerca audiollibres';

  @override
  String get searchYourLibrary => 'Cerca a la teva biblioteca';

  @override
  String get pickUpStory => 'Reprèn la història on ho vas deixar';

  @override
  String get savedPlacesChapters =>
      'Els vostres llocs desats i capítols sense acabar';

  @override
  String authorsCount(int count) {
    return '$count autors';
  }

  @override
  String genresCount(int count) {
    return '$count gèneres';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% completat';
  }

  @override
  String get readyWhenYouAre => 'A punt quan estiguis';

  @override
  String get details => 'Detalls';

  @override
  String get listeningRoom => 'Sala d\'escolta';

  @override
  String get bookmarksAndProgress => 'Adreces d\'interès i progrés';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count Títols disposats per a la primera lectura.';
  }

  @override
  String get titles => 'Títols';

  @override
  String get allTitles => 'Tots els títols';

  @override
  String get authors => 'Autors';

  @override
  String get browseByAuthor => 'Navega per autor';

  @override
  String get browseByGenre => 'Navega per gènere';

  @override
  String get discover => 'Descobreix';

  @override
  String get trendingTitlesOpenLibrary =>
      'Títols de tendència per assignatura d\'Open Library.';

  @override
  String get noBookmarkedItems => 'Encara no hi ha cap element marcat';

  @override
  String get nothingMatchesSection =>
      'Encara no hi ha res que coincideixi amb aquesta secció. Prova una altra pestanya o torna quan finalitzi la sincronització de la biblioteca.';

  @override
  String noLabelFound(String label) {
    return 'No s\'ha trobat cap $label';
  }

  @override
  String get folder => 'Carpeta';

  @override
  String get filters => 'Filtres';

  @override
  String get readingStatus => 'Estat de lectura';

  @override
  String get playedStatus => 'Estat de reproducció';

  @override
  String get readStatus => 'Llegeix';

  @override
  String get watched => 'Vist';

  @override
  String get unwatched => 'No vist';

  @override
  String get seriesStatus => 'Estat de la sèrie';

  @override
  String get allLibraries => 'Totes les Biblioteques';

  @override
  String get books => 'Llibres';

  @override
  String get latestBooks => 'Llibres afegits recentment';

  @override
  String get latestAudiobooks => 'Audiollibres afegits recentment';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count llibres',
      one: '1 llibre',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Llibre';

  @override
  String get bookFormatAudiobook => 'Audiollibre';

  @override
  String bookPercentRead(int percent) {
    return '$percent% llegit';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Queden $time';
  }

  @override
  String get bookHeroRead => 'Llegeix';

  @override
  String get bookHeroListen => 'Escolta';

  @override
  String get author => 'Autor';

  @override
  String get unknownAuthor => 'Autor desconegut';

  @override
  String get uncategorized => 'Sense categoria';

  @override
  String get overview => 'Visió general';

  @override
  String get noLibrivoxDescription =>
      'LibriVox encara no ha proporcionat cap descripció per a aquest títol.';

  @override
  String get readers => 'Lectors';

  @override
  String get openLinks => 'Obriu Enllaços';

  @override
  String get librivoxPage => 'Pàgina de LibriVox';

  @override
  String get internetArchive => 'Arxiu d\'Internet';

  @override
  String get rssFeed => 'Feed RSS';

  @override
  String get downloadZip => 'Descarrega Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count seccions';
  }

  @override
  String get noOpenLibraryOverview =>
      'Encara no hi ha cap visió general disponible a Open Library per a aquest títol.';

  @override
  String get subjects => 'Matèries';

  @override
  String get all => 'Tots';

  @override
  String booksCount(int count) {
    return '$count llibres';
  }

  @override
  String get couldNotLoadSubject =>
      'No s\'ha pogut carregar aquest tema ara mateix.';

  @override
  String get audiobookDetails => 'Detalls del audiollibre';

  @override
  String authorsCountTitle(int count) {
    return '$count Autors';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audiollibres',
      one: '1 audiollibre',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Llista de pistes';

  @override
  String get itemListPlaceholder => 'La llista d\'elements apareixerà aquí';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Suprimeix';

  @override
  String get save => 'Desa';

  @override
  String get moreLikeThis => 'Més així';

  @override
  String get castAndCrew => 'Repartiment i equip';

  @override
  String get collection => 'Col·lecció';

  @override
  String get episodes => 'Episodis';

  @override
  String get seasons => 'Temporades';

  @override
  String get chapters => 'Capítols';

  @override
  String get features => 'Característiques';

  @override
  String get movies => 'Pel·lícules';

  @override
  String get musicVideos => 'Vídeos musicals';

  @override
  String get series => 'Sèries';

  @override
  String get other => 'Altres';

  @override
  String get discography => 'Discografia';

  @override
  String get similarArtists => 'Artistes similars';

  @override
  String get tableOfContents => 'Taula de continguts';

  @override
  String get tracklist => 'Llista de cançons';

  @override
  String discNumber(int number) {
    return 'Disc $number';
  }

  @override
  String get biography => 'Biografia';

  @override
  String get authorDetails => 'Detalls de l\'autor';

  @override
  String get noOverviewAvailable =>
      'Encara no hi ha cap descripció general disponible per a aquest títol.';

  @override
  String get noBiographyAvailable =>
      'No hi ha biografia disponible per a aquest autor.';

  @override
  String get noBooksFound => 'No s\'han trobat llibres per a aquest autor.';

  @override
  String get unableToLoadAuthorDetails =>
      'No es poden carregar els detalls de l\'autor en aquest moment.';

  @override
  String firstPublished(int year) {
    return 'Publicat per primera vegada $year';
  }

  @override
  String published(int year) {
    return 'Publicat $year';
  }

  @override
  String get publicationDateUnknown => 'Data de publicació desconeguda';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count temporades',
      one: '1 temporada',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Acaba a $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Elements';

  @override
  String get extras => 'Extres';

  @override
  String get behindTheScenes => 'Darrere les càmeres';

  @override
  String get deletedScenes => 'Escenes eliminades';

  @override
  String get featurettes => 'Reportatges';

  @override
  String get interviews => 'Entrevistes';

  @override
  String get scenes => 'Escenes';

  @override
  String get shorts => 'Curtmetratges';

  @override
  String timeRemaining(String time) {
    return 'Queden $time';
  }

  @override
  String endsIn(String time) {
    return 'Finalitza en $time';
  }

  @override
  String get view => 'Veure';

  @override
  String get resumeReading => 'Reprendre la lectura';

  @override
  String get read => 'Llegeix';

  @override
  String resumeFrom(String position) {
    return 'Resum de $position';
  }

  @override
  String get startOver => 'Torna a començar';

  @override
  String get restart => 'Reinicieu';

  @override
  String get readOffline => 'Llegeix fora de línia';

  @override
  String get playOffline => 'Reproducció fora de línia';

  @override
  String get audio => 'Àudio';

  @override
  String get subtitles => 'Subtítols';

  @override
  String get version => 'Versió';

  @override
  String get cast => 'Emet';

  @override
  String get castMembers => 'Repartiment';

  @override
  String get trailer => 'Tràiler';

  @override
  String get finished => 'Acabat';

  @override
  String get unread => 'Sense llegir';

  @override
  String get favorited => 'Preferit';

  @override
  String get favorite => 'Preferit';

  @override
  String get playlist => 'Llista de reproducció';

  @override
  String get downloaded => 'Descarregat';

  @override
  String get finalizingDownload => 'Finalitzant…';

  @override
  String get queuedDownload => 'En cua';

  @override
  String get downloadAll => 'Descarrega-ho tot';

  @override
  String get download => 'Descarregar';

  @override
  String get deleteDownloaded => 'Suprimeix els descarregats';

  @override
  String get goToSeries => 'Ves a la sèrie';

  @override
  String get editMetadata => 'Edita les metadades';

  @override
  String get less => 'Menys';

  @override
  String get more => 'Més';

  @override
  String get deleteItem => 'Suprimeix l\'element';

  @override
  String get deletePlaylist => 'Suprimeix la llista de reproducció';

  @override
  String get deletePlaylistMessage =>
      'Vols suprimir aquesta llista de reproducció del servidor?';

  @override
  String get deleteItemMessage => 'Vols suprimir aquest element del servidor?';

  @override
  String get failedToDeletePlaylist =>
      'No s\'ha pogut suprimir la llista de reproducció';

  @override
  String get failedToDeleteItem => 'No s\'ha pogut suprimir l\'element';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'L\'operació d\'eliminació ha fallat amb l\'error següent: $error';
  }

  @override
  String get renamePlaylist => 'Canvia el nom de la llista de reproducció';

  @override
  String get playlistName => 'Nom de la llista de reproducció';

  @override
  String get deleteDownloadedAlbum => 'Suprimeix l\'àlbum baixat';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Vols suprimir les pistes baixades per a \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'S\'han suprimit les pistes baixades';

  @override
  String get downloadedTracksDeleteFailed =>
      'Algunes pistes baixades no s\'han pogut suprimir';

  @override
  String get noTracksLoaded => 'No s\'ha carregat cap pista';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'No s\'ha carregat $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'S\'estan baixant elements $title ($count)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Esteu segur que voleu suprimir \"$name\" del servidor? Aquesta acció no es pot desfer.';
  }

  @override
  String get itemDeleted => 'Element suprimit';

  @override
  String get noPlayableTrailerFound => 'No s\'ha trobat cap tràiler.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Format de llibre no compatible: .$extension';
  }

  @override
  String get audioTrack => 'Pista d\'àudio';

  @override
  String get subtitleTrack => 'Pista de subtítols';

  @override
  String get none => 'Cap';

  @override
  String get downloadSubtitlesLabel => 'Descarrega els subtítols...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Cerca amb el connector OpenSubtitles';

  @override
  String get downloadSubtitles => 'Descarrega els subtítols';

  @override
  String get searchingSubtitles => 'Cercant subtítols…';

  @override
  String get downloadingSubtitle => 'Descarregant subtítols…';

  @override
  String get selectedSubtitleInvalid => 'El subtítol seleccionat no és vàlid.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Subtítol baixat i seleccionat: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Subtítols descarregats. Pot trigar un moment a aparèixer mentre Jellyfin actualitza l\'element.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'No s\'han trobat subtítols remots per a $language.';
  }

  @override
  String get selectVersion => 'Seleccioneu Versió';

  @override
  String versionNumber(int number) {
    return 'Versió $number';
  }

  @override
  String get downloadAllQuality => 'Baixeu-ho tot — Qualitat';

  @override
  String get downloadQuality => 'Qualitat de descàrrega';

  @override
  String get originalFileNoReencoding => 'Fitxer original, sense recodificació';

  @override
  String get originalFilesNoReencoding =>
      'Fitxers originals, sense recodificació';

  @override
  String get noEpisodesLoaded => 'No s\'ha carregat cap capítol';

  @override
  String downloadingItem(String name, String quality) {
    return 'S\'està baixant $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Suprimeix els fitxers descarregats';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Vols suprimir els fitxers locals per a $typeLabel?\n\nAixò alliberarà espai d\'emmagatzematge. Podeu tornar a descarregar-lo més tard.';
  }

  @override
  String get downloadedFilesDeleted => 'S\'han suprimit els fitxers baixats';

  @override
  String get failedToDeleteFiles => 'No s\'han pogut suprimir els fitxers';

  @override
  String get deleteFiles => 'Suprimeix fitxers';

  @override
  String get director => 'DIRECTOR';

  @override
  String get starring => 'PROTAGONISTES';

  @override
  String get directors => 'DIRECTORS';

  @override
  String get writer => 'GUIONISTA';

  @override
  String get writers => 'GUIONISTES';

  @override
  String get studio => 'ESTUDI';

  @override
  String studioMoreCount(int count) {
    return '+$count més';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Episodis';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Episodi $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Capítol $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pistes',
      one: '1 pista',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count capítols',
      one: '1 capítol',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Nascut $date';
  }

  @override
  String died(String date) {
    return 'Mort $date';
  }

  @override
  String age(int age) {
    return 'Edat $age';
  }

  @override
  String get showLess => 'Mostra menys';

  @override
  String get readMore => 'Llegeix més';

  @override
  String get shuffle => 'Aleatori';

  @override
  String get shuffleAll => 'Barreja-ho tot';

  @override
  String get shuffleAllMusic => 'Barreja tota la música';

  @override
  String get carSignInPrompt => 'Inicia la sessió a Moon TV al teu telèfon';

  @override
  String get carServerUnreachable => 'No es pot connectar amb el teu servidor';

  @override
  String downloadsCount(int count) {
    return '$count descàrregues';
  }

  @override
  String get perfectMatch => 'Coincidència perfecte';

  @override
  String get aiTranslated => 'Traduït per IA';

  @override
  String get machineTranslated => 'Traduït automàticament';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String channelsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Canals',
      one: '1 Canal',
    );
    return '$_temp0';
  }

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Estèreo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'El subtítol remot $action requereix el permís de gestió de subtítols Jellyfin per a aquest usuari.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'No s\'ha pogut completar l\'operació de subtítols ($action): no s\'ha trobat aquest títol.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'El subtítol remot $action ha fallat: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'No s\'ha pogut completar l\'operació de subtítols ($action) ara mateix. Torna-ho a provar d\'aquí a un moment.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Error en $action subtítols remots.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'tots els episodis baixats per a \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'tots els episodis baixats d\'aquesta temporada';

  @override
  String get stillWatching => 'Encara estàs mirant?';

  @override
  String get unableToLoadTrailerStream =>
      'No es pot carregar el flux del tràiler.';

  @override
  String get trailerTimedOut => 'El tràiler s\'ha esgotat durant la càrrega.';

  @override
  String get playbackFailedForTrailer =>
      'La reproducció d\'aquest tràiler ha fallat.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'L\'emissió no està disponible durant la reproducció fora de línia.';

  @override
  String castActionFailed(String label, String error) {
    return 'L\'acció $label ha fallat: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'No s\'ha pogut establir el volum d\'emissió: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Controls de $label';
  }

  @override
  String get deviceVolume => 'Volum del dispositiu';

  @override
  String get unavailable => 'No disponible';

  @override
  String get syncPosition => 'Posició de sincronització';

  @override
  String stopCast(String label) {
    return 'Atura $label';
  }

  @override
  String get queueIsEmpty => 'La cua està buida';

  @override
  String trackNumber(int number) {
    return 'Seguiment $number';
  }

  @override
  String get remotePlayback => 'Reproducció remota';

  @override
  String get castingToGoogleCast => 'Emet a Google Cast';

  @override
  String get castingViaAirPlay => 'Emissió mitjançant AirPlay';

  @override
  String get castingViaDlna => 'Emissió mitjançant DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds segons';
  }

  @override
  String get longPressToUnlock => 'Mantingueu per a desbloquejar';

  @override
  String get off => 'Desactivat';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Automàtic';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'Taxa de bits (manual)';

  @override
  String get audioDelay => 'Retard d\'àudio';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Retard dels subtítols';

  @override
  String get reset => 'Restableix';

  @override
  String get playbackInformation => 'Informació de reproducció';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Reproducció';

  @override
  String get playMethod => 'Mètode de reproducció';

  @override
  String get directPlay => 'Reproducció nativa';

  @override
  String get transcoding => 'Transcodificació';

  @override
  String get transcodeReasons => 'Raons de transcodificació';

  @override
  String get player => 'Reproductor';

  @override
  String get container => 'Contenidor';

  @override
  String get bitrate => 'Taxa de bits';

  @override
  String get video => 'Vídeo';

  @override
  String get resolution => 'Resolució';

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
  String get codec => 'Còdec';

  @override
  String get videoBitrate => 'Velocitat de bits de vídeo';

  @override
  String get track => 'Pista';

  @override
  String get channels => 'Canals';

  @override
  String get audioBitrate => 'Taxa de bits d\'àudio';

  @override
  String get sampleRate => 'Freqüència de mostreig';

  @override
  String get format => 'Format';

  @override
  String get type => 'Tipus';

  @override
  String get external => 'Extern';

  @override
  String get embedded => 'Incrustat';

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
    return 'Error de sessió $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'No s\'han pogut carregar els detalls del llibre: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'La representació d\'EPUB a l\'aplicació encara no està disponible en aquesta plataforma.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Aquest format (.$extension) encara no es pot representar a l\'aplicació.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'La representació de documents incrustats no està disponible en aquesta plataforma.';

  @override
  String get couldNotOpenExternalViewer =>
      'No s\'ha pogut obrir el visualitzador extern.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'No s\'ha pogut obrir el lector de l\'aplicació: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'El marcador ja s\'ha desat a $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Marcador afegit: $label';
  }

  @override
  String get noBookmarksYet =>
      'Encara no hi ha cap marcador.\nToqueu la icona del marcador mentre llegiu per desar la vostra posició.';

  @override
  String get noTableOfContentsAvailable => 'No hi ha contingut disponible';

  @override
  String pageLabel(int number) {
    return 'Pàgina $number';
  }

  @override
  String get position => 'Posició';

  @override
  String get bookReader => 'Lector de llibres';

  @override
  String formatExtension(String extension) {
    return 'Format: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% llegit';
  }

  @override
  String get updating => 'S\'està actualitzant...';

  @override
  String get markUnread => 'Marca com no llegit';

  @override
  String get markAsRead => 'Marca com a llegit';

  @override
  String get reloadReader => 'Torna a carregar el lector';

  @override
  String get noPagesFound => 'No s\'han trobat pàgines.';

  @override
  String get failedToDecodePageImage =>
      'No s\'ha pogut descodificar la imatge de la pàgina.';

  @override
  String resetZoom(String zoom) {
    return 'Restableix el zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'Pàgina única';

  @override
  String get twoPageSpread => 'Difusió de dues pàgines';

  @override
  String get addBookmark => 'Afegeix un marcador';

  @override
  String get bookmarksEllipsis => 'Adreces d\'interès...';

  @override
  String get markedAsRead => 'Marcat com a llegit';

  @override
  String get markedAsUnread => 'Marcat com a no llegit';

  @override
  String failedToUpdateReadState(String error) {
    return 'No s\'ha pogut actualitzar l\'estat de lectura: $error';
  }

  @override
  String get themeSystem => 'Tema: Sistema';

  @override
  String get themeLight => 'Tema: Clar';

  @override
  String get themeDark => 'Tema: Fosc';

  @override
  String get themeSepia => 'Tema: Sèpia';

  @override
  String get invertColorsFixedLayout =>
      'Inverteix els colors (disposició fixa)';

  @override
  String get invertColorsPdf => 'Inverteix els colors (PDF)';

  @override
  String get preparingInAppReader =>
      'S\'està preparant el lector de l\'aplicació...';

  @override
  String get pdfDataNotAvailable => 'Dades PDF no disponibles.';

  @override
  String get readerFallbackModeActive => 'Mode de reserva del lector actiu';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Aquesta plataforma no pot allotjar el motor de documents incrustat per als fitxers $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Utilitzeu Reload Reader després de canviar a un objectiu de plataforma compatible (Android, iOS, macOS).';

  @override
  String get openExternally => 'Obrir Externament';

  @override
  String get noEpubChaptersFound => 'No s\'han trobat capítols EPUB.';

  @override
  String get readerNotReady => 'El lector no està preparat.';

  @override
  String get seriesRecordings => 'Enregistraments de sèries';

  @override
  String get now => 'Ara';

  @override
  String get sports => 'Esports';

  @override
  String get news => 'Notícies';

  @override
  String get kids => 'Infantil';

  @override
  String get premiere => 'Estrena';

  @override
  String get guideTimeline => 'Cronologia de la guia';

  @override
  String failedToLoadGuide(String error) {
    return 'No s\'ha pogut carregar la guia: $error';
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
  String get noChannelsFound => 'No s\'han trobat canals';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'En Viu';

  @override
  String guideNextProgram(String time, String title) {
    return 'A continuació: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes min restants';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours h restants';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours h $minutes min restants';
  }

  @override
  String get movie => 'Pel·lícula';

  @override
  String get removedFromFavoriteChannels =>
      'S\'ha eliminat dels canals preferits';

  @override
  String get addedToFavoriteChannels => 'S\'ha afegit als canals preferits';

  @override
  String get failedToUpdateFavoriteChannel =>
      'No s\'ha pogut actualitzar el canal preferit';

  @override
  String get unfavoriteChannel => 'Desafavoreix el canal';

  @override
  String get favoriteChannel => 'Canal preferit';

  @override
  String get record => 'Enregistra';

  @override
  String get cancelRecordingAction => 'Cancel·la la gravació';

  @override
  String get programSetToRecord => 'Programa configurat per gravar';

  @override
  String get recordingCancelled => 'Enregistrament cancel·lat';

  @override
  String get unableToCreateRecording => 'No es pot crear la gravació';

  @override
  String get recordSeries => 'Gravar Sèrie';

  @override
  String get seriesSetToRecord => 'Sèrie programada per gravar';

  @override
  String get seriesRecordingCancelled =>
      'S\'ha cancel·lat l\'enregistrament de la sèrie';

  @override
  String get unableToCreateSeriesRecording =>
      'No s\'ha pogut crear l\'enregistrament de sèrie';

  @override
  String get watch => 'Mira';

  @override
  String get close => 'Tanca';

  @override
  String failedToPlayChannel(String name) {
    return 'No s\'ha pogut reproduir $name';
  }

  @override
  String get failedToLoadRecordings =>
      'No s\'han pogut carregar les gravacions';

  @override
  String get scheduledInNext24Hours => 'Programat en les properes 24 hores';

  @override
  String get recentRecordings => 'Enregistraments recents';

  @override
  String get tvSeries => 'Sèrie de televisió';

  @override
  String get failedToLoadSchedule => 'No s\'ha pogut carregar la programació';

  @override
  String get noScheduledRecordings => 'No hi ha enregistraments programats';

  @override
  String get cancelRecording => 'Cancel·lar la gravació?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Cancel·lar l\'enregistrament programat de \"$name\"?';
  }

  @override
  String get no => 'No';

  @override
  String get yesCancel => 'Sí, cancel·la';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'No s\'ha pogut cancel·lar la gravació';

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
      'No s\'han pogut carregar els enregistraments de la sèrie';

  @override
  String get noSeriesRecordings => 'No hi ha enregistraments de sèrie';

  @override
  String get cancelSeriesRecording => 'Cancel·la la gravació de la sèrie';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Cancel·lar la gravació de la sèrie?';

  @override
  String stopRecordingName(String name) {
    return 'Voleu deixar de gravar \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'No s\'ha pogut cancel·lar la gravació de la sèrie';

  @override
  String get searchThisLibrary => 'Cerca en aquesta biblioteca...';

  @override
  String get searchEllipsis => 'Cerca...';

  @override
  String noResultsForQuery(String query) {
    return 'No hi ha resultats per a \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'La cerca ha fallat: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Tipus de compte de Descobreix';

  @override
  String get jellyfinAccount => 'Compte del servidor';

  @override
  String get localAccount => 'Local';

  @override
  String get savedMedia => 'Mitjans desats';

  @override
  String get tvShows => 'Sèries';

  @override
  String get music => 'Música';

  @override
  String get musicAlbums => 'Àlbums de música';

  @override
  String get noMediaInFilter =>
      'No hi ha contingut multimèdia en aquest filtre';

  @override
  String get noDownloadedMediaYet => 'Encara no s\'ha baixat cap mitjà';

  @override
  String get browseLibrary => 'Explora la biblioteca';

  @override
  String get deleteDownload => 'Suprimeix la descàrrega';

  @override
  String removeItemAndFiles(String name) {
    return 'Vols suprimir \"$name\" i els seus fitxers?';
  }

  @override
  String tracksCount(int count) {
    return '$count pistes';
  }

  @override
  String get album => 'Àlbum';

  @override
  String get playAlbum => 'Reprodueix l\'àlbum';

  @override
  String failedToLoadAlbum(String error) {
    return 'No s\'ha pogut carregar l\'àlbum: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'No s\'han trobat cançons baixades per a $name.';
  }

  @override
  String get season => 'Temporada';

  @override
  String get errorLoadingEpisodes =>
      'S\'ha produït un error en carregar els episodis';

  @override
  String get noDownloadedEpisodes => 'No s\'ha baixat cap episodi';

  @override
  String get deleteEpisode => 'Suprimeix l\'episodi';

  @override
  String removeName(String name) {
    return 'Eliminar \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'T$season E$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'Episodi $number';
  }

  @override
  String get seriesNotFound => 'No s\'ha trobat la sèrie';

  @override
  String get errorLoadingSeries =>
      'S\'ha produït un error en carregar la sèrie';

  @override
  String get downloadedEpisodes => 'Episodis descarregats';

  @override
  String seasonNumber(int number) {
    return 'Temporada $number';
  }

  @override
  String seasonChip(int number) {
    return 'T$number';
  }

  @override
  String get specials => 'Especials';

  @override
  String get deleteSeason => 'Suprimeix la temporada';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Vols suprimir tots els episodis baixats a $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodis',
      one: '1 episodi',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Gestió d\'emmagatzematge';

  @override
  String get storageBreakdown => 'Avaria de l\'emmagatzematge';

  @override
  String get downloadedItems => 'Elements descarregats';

  @override
  String get deleteAllDownloads => 'Suprimeix totes les descàrregues';

  @override
  String get deleteAllDownloadsWarning =>
      'Això eliminarà tots els fitxers multimèdia descarregats i no es pot desfer.';

  @override
  String get deleteAll => 'Suprimeix-ho tot';

  @override
  String get deleteSelected => 'Suprimeix el seleccionat';

  @override
  String deleteSelectedCount(int count) {
    return 'Vols suprimir $count els elements baixats?';
  }

  @override
  String get musicAndAudiobooks => 'Música i audiollibres';

  @override
  String get images => 'Imatges';

  @override
  String get database => 'Base de dades';

  @override
  String ofStorageLimit(String limit) {
    return 'del límit de $limit';
  }

  @override
  String get settings => 'Configuració';

  @override
  String get settingsSearchHint => 'Configuració de cerca';

  @override
  String get authentication => 'Autenticació';

  @override
  String get autoLoginServerManagement =>
      'Inici de sessió automàtic, gestió del servidor';

  @override
  String get pinCode => 'Codi PIN';

  @override
  String get setUpPinCodeProtection => 'Configura la protecció del codi PIN';

  @override
  String get parentalControls => 'Controls parentals';

  @override
  String get contentRatingRestrictions =>
      'Restriccions de classificació del contingut';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, resolució, comportament';

  @override
  String get languageSizeAppearance => 'Llengua, mida, aparença';

  @override
  String get qualityStorage => 'Qualitat, emmagatzematge';

  @override
  String get serverSyncAndPluginStatus =>
      'Sincronització del servidor i estat del connector';

  @override
  String get mediaRequestIntegration => 'Integració de sol·licituds de mitjans';

  @override
  String get switchServer => 'Canvia de servidor';

  @override
  String get signOut => 'Tanca la sessió';

  @override
  String get versionLicenses => 'Versió, llicències';

  @override
  String get account => 'Compte';

  @override
  String get signInAndSecurity => 'Inici de sessió i seguretat';

  @override
  String get administration => 'Administració';

  @override
  String get serverSettingsUsersLibraries =>
      'Configuració del servidor, usuaris, biblioteques';

  @override
  String get customization => 'Personalització';

  @override
  String get themeAndLayout => 'Tema i maquetació';

  @override
  String get videoAndSubtitles => 'Vídeo i subtítols';

  @override
  String get integrations => 'Integracions';

  @override
  String get pluginAndRequests => 'Connector i peticions';

  @override
  String get customizeAccountPlaybackInterface =>
      'Personalitza el comportament del compte, la reproducció i la interfície';

  @override
  String optionsCount(int count) {
    return '$count opcions';
  }

  @override
  String get themeAndAppearance => 'Tema i aparença';

  @override
  String get focusBorderColor => 'Color de la vora del focus';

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
  String get watchedIndicators => 'Indicadors observats';

  @override
  String get always => 'Sempre';

  @override
  String get mixedRowsOnly => 'Només files mixtes';

  @override
  String get hideUnwatched => 'Amaga sense veure';

  @override
  String get episodesOnly => 'Només episodis';

  @override
  String get never => 'Mai';

  @override
  String get focusExpansionAnimation => 'Animació d\'expansió del focus';

  @override
  String get desktopUiScale => 'Escala d\'interfície d\'usuari d\'escriptori';

  @override
  String get scaleFocusedCards =>
      'Escala targetes i fitxes enfocades o posades';

  @override
  String get backgroundBackdrops => 'Fons de fons';

  @override
  String get showBackdropImages =>
      'Mostra imatges de fons darrere del contingut';

  @override
  String get seriesThumbnails => 'Miniatures de la sèrie';

  @override
  String get seriesThumbnailsDescription =>
      'Per a les sèries, utilitza l\'obra artística principal de la sèrie en lloc de la miniatura de l\'episodi.';

  @override
  String get homeRowInfoOverlay =>
      'Superposició d\'informació de la fila inicial';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Mostra el títol i les metadades quan navegueu per les files d\'inici';

  @override
  String get clockDisplay => 'Visualització del rellotge';

  @override
  String get inMenus => 'En Menús';

  @override
  String get inVideo => 'En vídeo';

  @override
  String get seasonalEffects => 'Efectes estacionals';

  @override
  String get seasonalEffectsDescription =>
      'Efectes visuals i decoracions de temporada';

  @override
  String get snow => 'Neu';

  @override
  String get fireworks => 'Focs artificials';

  @override
  String get confetti => 'Confeti';

  @override
  String get fallingLeaves => 'Fulles que cauen';

  @override
  String get themeMusic => 'Tema Música';

  @override
  String get playThemeMusicOnDetailPages =>
      'Reprodueix música temàtica a les pàgines de detalls';

  @override
  String get themeMusicVolume => 'Tema Música Volum';

  @override
  String get themeMusicSettingsSubtitle =>
      'Pàgines de detall, files d\'inici i volum';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Música temàtica a Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Reprodueix quan navegues per la pantalla d\'inici';

  @override
  String get loopThemeMusic => 'Música del tema en bucle';

  @override
  String get loopThemeMusicSubtitle =>
      'Repeteix la pista en comptes de reproduir-la un sol cop';

  @override
  String get detailsBackgroundBlur => 'Detalls Desenfocament de fons';

  @override
  String get detailsBackgroundOpacity => 'Transparència de fons per a detalls';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Desenfocament de fons de navegació';

  @override
  String get maxStreamingBitrate => 'Taxa de bits de transmissió màxima';

  @override
  String get maxResolution => 'Resolució màxima';

  @override
  String get playerZoomMode => 'Mode de zoom del reproductor';

  @override
  String get settingsScrollWheelAction => 'rodeta del ratolí';

  @override
  String get settingsScrollWheelActionDescription =>
      'Escolliu què fa la rodeta del ratolí durant la reproducció del vídeo.';

  @override
  String get scrollWheelActionOff => 'Desactivat';

  @override
  String get scrollWheelActionSeek => 'Salta (endavant / enrere)';

  @override
  String get scrollWheelActionVolume => 'Volum';

  @override
  String get playerTooltipVolume => 'Volum';

  @override
  String get fit => 'Ajustar';

  @override
  String get autoCrop => 'Retall automàtic';

  @override
  String get stretch => 'Estirar';

  @override
  String get refreshRateSwitching => 'Canvi de freqüència d\'actualització';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Detecció automàtica';

  @override
  String get scaleOnTv => 'Escala a la televisió';

  @override
  String get scaleOnDevice => 'Escala al dispositiu';

  @override
  String get trickPlay => 'Previsualització';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Mostra les miniatures de previsualització quan cerques';

  @override
  String get trickplayDisplayStyleSingle => 'Miniatura única';

  @override
  String get trickplayDisplayStyleStrip => 'Tira de fotogrames';

  @override
  String get trickplayModeFull => 'Pantalla completa';

  @override
  String get trickplaySettingsPreviewHint =>
      'Arrossega el control lliscant per previsualitzar la cerca';

  @override
  String get trickplayPreviewScale => 'Mida de les previsualitzacions';

  @override
  String get trickplayVerticalOffset =>
      'Distància respecte a la barra de cerca';

  @override
  String get trickplayFollowScrubPosition => 'Segueix la posició de cerca';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'La previsualització es desplaça al llarg de la barra de cerca mentre cerques, en lloc de mantenir-se centrada';

  @override
  String get showDescriptionOnPause => 'Mostra la descripció a Pausa';

  @override
  String get dimVideoShowOverview =>
      'Atenua el vídeo i mostra el text general mentre estàs en pausa';

  @override
  String get osdLockButton => 'Botó de bloqueig OSD';

  @override
  String get osdLockButtonDescription =>
      'Mostra un botó de bloqueig que bloqueja l\'entrada tàctil fins que estigui premut durant molt de temps';

  @override
  String get playerLockControls => 'Lock the controls';

  @override
  String get playerSwipeGestures => 'Desplaçaments de volum i brillantor';

  @override
  String get playerSwipeGesturesDescription =>
      'Desplaça el controlador cap amunt o cap avall per canviar la brillantor a l\'esquerra i el volum a la dreta';

  @override
  String get osdButtons => 'Botons del reproductor';

  @override
  String get osdButtonsDescription => 'Tria quins botons mostra el reproductor';

  @override
  String get osdButtonsSectionDescription =>
      'Els controls de reproducció sempre es mostren. Tot el que hi ha a continuació depèn de tu, i cada tipus de dispositiu manté la seva pròpia llista.';

  @override
  String get detailButtons => 'Botons d\'acció';

  @override
  String get detailButtonsDescription =>
      'Tria quins botons mostra la pantalla de detalls';

  @override
  String get detailButtonsSectionDescription =>
      'El boto de reproduir sempre és el primer i els botons bloquejats sempre es mostren. La resta depèn de tu, i cada tipus de dispositiu manté la seva pròpia llista.';

  @override
  String get moveUp => 'Pujar';

  @override
  String get moveDown => 'Baixar';

  @override
  String get buttonOrderHint =>
      'Utilitza les fletxes per canviar l\'ordre. Amb el comandament a distància, mou cap a l\'esquerra i cap a la dreta el botó ressaltat. Apagar-ne un el fa caure per sota de la resta.';

  @override
  String get orientationLock => 'Bloqueig d\'orientació';

  @override
  String get fullscreen => 'Pantalla completa';

  @override
  String get audioBehavior => 'Comportament d\'àudio';

  @override
  String get directStream => 'Transmissió directa';

  @override
  String get downmixToStereo => 'Downmix a estèreo';

  @override
  String get defaultAudioLanguage => 'Idioma d\'àudio per defecte';

  @override
  String get fallbackAudioLanguage => 'Idioma d\'àudio alternatiu';

  @override
  String get preferDefaultAudioTrack =>
      'Prefereix la pista d\'àudio predeterminada';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Prefereix la pista d\'àudio original en comptes del doblatge localitzat.';

  @override
  String get preferAudioDescription =>
      'Prefereix les pistes d\'audiodescripció';

  @override
  String get preferAudioDescriptionDescription =>
      'Prefereix les pistes d\'audiodescripció en comptes de les normals.';

  @override
  String get transcodingAudio => 'Transcodificació (àudio)';

  @override
  String get directStreamRemux => 'Transmissió directa (Remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Transcodificació (taxa de bits o resolució)';

  @override
  String get transcodingVideoAndAudio => 'Transcodificació (vídeo i àudio)';

  @override
  String get transcodingVideo => 'Transcodificació (vídeo)';

  @override
  String get autoServerDefault => 'Automàtic (Servidor per defecte)';

  @override
  String get english => 'Anglès';

  @override
  String get spanish => 'espanyol';

  @override
  String get french => 'francès';

  @override
  String get german => 'alemany';

  @override
  String get italian => 'italià';

  @override
  String get portuguese => 'portuguès';

  @override
  String get japanese => 'japonès';

  @override
  String get korean => 'coreà';

  @override
  String get chinese => 'xinès';

  @override
  String get russian => 'rus';

  @override
  String get arabic => 'àrab';

  @override
  String get hindi => 'hindi';

  @override
  String get dutch => 'holandès';

  @override
  String get swedish => 'suec';

  @override
  String get norwegian => 'noruec';

  @override
  String get danish => 'danès';

  @override
  String get finnish => 'finès';

  @override
  String get polish => 'polonès';

  @override
  String get ac3Passthrough => 'Passthrough AC3';

  @override
  String get dtsPassthrough => 'Passthrough DTS';

  @override
  String get trueHdSupport => 'Suport TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS d\'àudio només a AVR; requereix suport de receptor i pista font DTS';

  @override
  String get settingsAudioFallbackCodec => 'Còdec de reserva d\'àudio';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Tria el format de destinació per transcodificar l\'àudio multicanal quan el flux d\'origen no es pot reproduir de manera nativa ni transmetre directament.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Detecció automàtica\n(Recomanat)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Predeterminat)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Només estèreo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Eficient)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Sense perdua)';

  @override
  String get settingsMaxAudioChannels => 'Màxim de canals d\'àudio';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Configura el nombre màxim de canals de la teva configuració d’àudio. El contingut amb més canals es mesclarà a menys canals o es convertirà per adaptar-s\'hi.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Detecció automàtica\n(Predeterminat del maquinari)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Estèreo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Quadrafònic';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Envolvent';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (avançat)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough del còdec';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Activa només els formats que admet el teu AVR o HDMI.';

  @override
  String get settingsAudioEac3Passthrough => 'Passthrough EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'Passthrough DTS Core';

  @override
  String get settingsAudioDtsHdPassthrough => 'Passthrough DTS-HD MA';

  @override
  String get settingsAudioPassthroughMode => 'Passthrough';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Com el so envoltant comprimit arriba al teu televisor o receptor.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Deshabilitat (descodifica sempre en aquest dispositiu)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automàtic (detecta el suport de dispositius)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Manual (trieu els formats a continuació)';

  @override
  String get settingsDownmixToStereoDescription =>
      'Mescla tot l\'àudio descodificat en dos canals (Stereo).';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Bitstream E-AC-3, incloent Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Bitstream DTS-HD, incloent DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Bitstream TrueHD, incloent Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'Passthrough TrueHD';

  @override
  String get settingsDetectedAudioCapabilities =>
      'Capacitats d\'àudio detectades';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Encara no hi ha cap instantània de la capacitat d\'execució disponible.';

  @override
  String get settingsAudioRouteLabel => 'Ruta';

  @override
  String get settingsAudioDecodeLabel => 'Descodificar';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'Ruta d\'àudio HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Altaveu';

  @override
  String get settingsAudioRouteHeadphones => 'Auriculars';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count can. PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Diagnòstics';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Nivell de vídeo';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Gamma de vídeo';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Còdec de subtítols';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Còdecs d\'àudio permesos';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'Còdecs d\'àudio HLS MPEG-TS';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'Còdecs d\'àudio HLS fMP4';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'pas d\'àudio-spdif';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute => 'Ruta d\'àudio actiu';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Ruta de suport d\'àudio HD';

  @override
  String get nightMode => 'Mode nocturn';

  @override
  String get compressDynamicRange => 'Comprimir el rang dinàmic';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'mpv avançat';

  @override
  String get enableCustomMpvConf => 'Activa mpv.conf personalitzat';

  @override
  String get applyMpvConfBeforePlayback =>
      'Apliqueu un mpv.conf especificat per l\'usuari abans que comenci la reproducció';

  @override
  String get unsafeAdvancedMpvOptions => 'Opcions avançades mpv no segures';

  @override
  String get unsafeMpvOptionsDescription =>
      'Permet un conjunt més ampli d\'opcions mpv. Pot trencar el comportament de reproducció.';

  @override
  String get hardwareDecoding => 'Descodificació de maquinari';

  @override
  String get hardwareDecodingSubtitle =>
      'Pot millorar el rendiment, però pot causar problemes de reproducció en alguns dispositius.';

  @override
  String get nextUpAndQueuing => 'Següent i fent cua';

  @override
  String get nextUpDisplay => 'Visualització següent';

  @override
  String get extended => 'Estesa';

  @override
  String get minimal => 'Mínim';

  @override
  String get nextUpTimeout => 'Següent temps d\'espera';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Cua de mitjans';

  @override
  String get autoQueueNextEpisodes =>
      'Posa en cua automàticament els propers episodis';

  @override
  String get stillWatchingPrompt => 'Encara està mirant el missatge';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Després dels episodis $episodes / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Reprendre i saltar';

  @override
  String get resumeRewind => 'Reprèn el rebobinat';

  @override
  String get unpauseRewind => 'Desactiva el rebobinat';

  @override
  String get fiveSeconds => '5 segons';

  @override
  String get tenSeconds => '10 segons';

  @override
  String get fifteenSeconds => '15 segons';

  @override
  String get thirtySeconds => '30 segons';

  @override
  String get skipBackLength => 'Saltar la longitud enrere';

  @override
  String get skipForwardLength => 'Saltar cap endavant';

  @override
  String get customMpvConfPath => 'Camí personalitzat mpv.conf';

  @override
  String get notSetMpvConf =>
      'No configurat. Moon TV provarà un mpv.conf predeterminat a les carpetes d\'aplicacions/dades.';

  @override
  String get selectMpvConf => 'Seleccioneu mpv.conf';

  @override
  String get pathToMpvConf => '/camí/a/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Els paràmetres d\'estil (mida, color, desplaçament) s\'apliquen als subtítols basats en text (SRT, VTT, TTML). Els subtítols ASS/SSA utilitzen el seu propi estil incrustat tret que \"ASS/SSA Direct Play\" estigui desactivat. Els subtítols de mapes de bits (PGS, DVB, VobSub) no es poden modificar.';

  @override
  String get defaultSubtitleLanguage => 'Idioma dels subtítols per defecte';

  @override
  String get defaultToNoSubtitles => 'Per defecte, Sense subtítols';

  @override
  String get turnOffSubtitlesByDefault =>
      'Desactiva els subtítols de manera predeterminada';

  @override
  String get subtitleSize => 'Mida del subtítol';

  @override
  String get textFillColor => 'Color de farciment de text';

  @override
  String get backgroundColor => 'Color de fons';

  @override
  String get textStrokeColor => 'Color del traç del text';

  @override
  String get subtitleCustomization => 'Personalització de subtítols';

  @override
  String get subtitleCustomizationDescription =>
      'Personalitza l\'aspecte dels subtítols';

  @override
  String get subtitleMode => 'Mode de subtítols';

  @override
  String get subtitleModeFlagged => 'Marcats';

  @override
  String get subtitleModeAlways => 'Sempre';

  @override
  String get subtitleModeForeign => 'Intel·ligent';

  @override
  String get subtitleModeForced => 'Forçat';

  @override
  String get subtitleModeFlaggedDescription =>
      'Reprodueix les pistes marcades internament a les metadades del fitxer com a \"predeterminada\" o \"forçada\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Carrega i mostra automàticament els subtítols cada vegada que comença un vídeo.';

  @override
  String get subtitleModeForeignDescription =>
      'Activa automàticament els subtítols si la pista d\'àudio predeterminada és en un idioma estranger.';

  @override
  String get subtitleModeForcedDescription =>
      'Només carrega els subtítols marcats explícitament amb l\'indicador de metadades \"forçat\".';

  @override
  String get subtitleModeNoneDescription =>
      'Desactiva completament la càrrega automàtica de subtítols.';

  @override
  String get fallbackSubtitleLanguage => 'Idioma de subtítols alternatiu';

  @override
  String get subtitleStream => 'Flux de subtítols';

  @override
  String get subtitlePreviewText =>
      'La ràpida guineu marró salta per sobre del gos mandrós';

  @override
  String get verticalOffset => 'Desplaçament vertical';

  @override
  String get pgsDirectPlay => 'Reproducció nativa de PGS';

  @override
  String get directPlayPgsSubtitles => 'Reproducció directa de subtítols PGS';

  @override
  String get assSsaDirectPlay => 'Reproducció nativa d\'ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Reproducció directa de subtítols ASS/SSA';

  @override
  String get white => 'Blanc';

  @override
  String get black => 'Negre';

  @override
  String get yellow => 'groc';

  @override
  String get green => 'Verd';

  @override
  String get cyan => 'Cian';

  @override
  String get red => 'Vermell';

  @override
  String get transparent => 'Transparent';

  @override
  String get semiTransparentBlack => 'Negre semitransparent';

  @override
  String get global => 'Global';

  @override
  String get desktop => 'Escriptori';

  @override
  String get mobile => 'Mòbil';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'S\'ha carregat la configuració del perfil $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'No s\'ha pogut carregar la configuració del perfil $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'S\'ha sincronitzat la configuració local amb el perfil $profile.';
  }

  @override
  String get customizationProfile => 'Perfil de personalització';

  @override
  String get customizationProfileDescription =>
      'Trieu el perfil per carregar, editar i sincronitzar. Global s\'aplica a tot arreu tret que un perfil de dispositiu el substitueixi. El punt verd marca el perfil actual del dispositiu.';

  @override
  String get loadProfile => 'Carrega el perfil';

  @override
  String get syncing => 'S\'està sincronitzant...';

  @override
  String get syncToProfile => 'Sincronitza amb el perfil';

  @override
  String get resetProfile => 'Restaurar el perfil';

  @override
  String resetProfileTitle(String profile) {
    return 'Restaurar $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Això elimina el perfil $profile del servidor i restableix a les predeterminades totes les configuracions sincronitzades d\'aquest dispositiu.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Això elimina tots els perfils desats del servidor i restableix a la configuració per defecte totes les configuracions sincronitzades en aquest dispositiu.';

  @override
  String profileReset(String profile) {
    return 'Restabliu el perfil $profile als valors per defecte.';
  }

  @override
  String get resetRatingsTitle => 'Restablir les valoracions?';

  @override
  String get resetRatingsDescription =>
      'Això restableix tots els paràmetres de classificació als valors per defecte, incloent-hi quines fonts es mostren i l\'ordre en què apareixen.';

  @override
  String get ratingsReset =>
      'Restabliu les valoracions als valors per defecte.';

  @override
  String failedToResetProfile(String profile) {
    return 'Restauració del perfil $profile fallida.';
  }

  @override
  String get profileSyncHidden => 'Sincronització de perfils amagat';

  @override
  String get enablePluginSyncDescription =>
      'Activeu la sincronització del connector del servidor a la configuració del connector per mostrar els controls del perfil aquí.';

  @override
  String get quality => 'Qualitat';

  @override
  String get defaultDownloadQuality => 'Qualitat de descàrrega per defecte';

  @override
  String get network => 'Xarxa';

  @override
  String get wifiOnlyDownloads => 'Descàrregues només per a WiFi';

  @override
  String get tvOfflineDownloads => 'Habilita descàrregues offline';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Mostra accions de descàrrega a les pàgines d\'ítems';

  @override
  String get reportDownloadsActivity => 'Mostra les descàrregues al servidor';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Permet que l\'administrador del servidor vegi les teves descàrregues transcodificades al tauler';

  @override
  String get onlyDownloadOnWifi => 'Baixa només quan està connectat a WiFi';

  @override
  String get storage => 'Emmagatzematge';

  @override
  String get storageUsed => 'Emmagatzematge utilitzat';

  @override
  String get manage => 'Gestionar';

  @override
  String get calculating => 'Calculant...';

  @override
  String get downloadLocation => 'Descarrega la ubicació';

  @override
  String get defaultLabel => 'Per defecte';

  @override
  String get sdCard => 'targeta SD';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android només permet que Moon TV escrigui a les carpetes que posseeix, i aquest dispositiu no té emmagatzematge extraïble. Activa la carpeta «Desar a Baixades» anterior per guardar les descàrregues en un lloc al qual les altres aplicacions puguin accedir.';

  @override
  String get saveToDownloadsFolder => 'Desa a la carpeta Baixades';

  @override
  String get downloadsVisibleToOtherApps =>
      'Descàrregues/MoonTV: visible per a altres aplicacions';

  @override
  String get dangerZone => 'Zona de perill';

  @override
  String get clearAllDownloads => 'Esborra totes les baixades';

  @override
  String get original => 'Original';

  @override
  String get changeDownloadLocation => 'Canvia la ubicació de descàrrega';

  @override
  String get changeDownloadLocationDescription =>
      'Les baixades noves es desaran a la carpeta seleccionada. Les baixades existents romandran a la seva ubicació actual i es podran gestionar des de la configuració d\'emmagatzematge.';

  @override
  String get confirm => 'Confirmeu';

  @override
  String get cannotWriteToFolder =>
      'No es pot escriure a la carpeta seleccionada. Si us plau, trieu una ubicació diferent o concediu permisos d\'emmagatzematge.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Vols desar a la carpeta Baixades?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Els mitjans descarregats es desaran a Descàrregues/MoonTV al vostre dispositiu. Aquests fitxers seran visibles per a altres aplicacions, com ara la galeria o el reproductor de música.\n\nLes baixades existents es mantindran a la seva ubicació actual.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcodificació: temps restant no disponible';

  @override
  String get enable => 'Activa';

  @override
  String get clearAllDownloadsWarning =>
      'Això suprimirà tots els mitjans descarregats i no es pot desfer.';

  @override
  String get clearAll => 'Esborra-ho tot';

  @override
  String get navigationStyle => 'Estil de navegació';

  @override
  String get topBar => 'Barra superior';

  @override
  String get leftSidebar => 'Barra lateral esquerra';

  @override
  String get showShuffleButton => 'Mostra el botó de barreja';

  @override
  String get showGenresButton => 'Botó Mostra els gèneres';

  @override
  String get showFavoritesButton => 'Mostra el botó de Preferits';

  @override
  String get showLibrariesInToolbar =>
      'Mostra les biblioteques a la barra d\'eines';

  @override
  String get navbarAlwaysExpanded =>
      'Mostra sempre les etiquetes de la barra de navegació';

  @override
  String get showSeerrButton => 'Mostra botó de Descobreix';

  @override
  String get navbarOpacity => 'Opacitat de la barra de navegació';

  @override
  String get navbarColor => 'Color de la barra de navegació';

  @override
  String get gray => 'Gris';

  @override
  String get darkBlue => 'Blau fosc';

  @override
  String get purple => 'Lila';

  @override
  String get teal => 'Verd blavós';

  @override
  String get navy => 'Marina';

  @override
  String get charcoal => 'Carbó vegetal';

  @override
  String get brown => 'Marró';

  @override
  String get darkRed => 'Vermell fosc';

  @override
  String get darkGreen => 'Verd fosc';

  @override
  String get slate => 'Pissarra';

  @override
  String get indigo => 'Indi';

  @override
  String get libraryDisplay => 'Exhibició de la biblioteca';

  @override
  String get posterSize => 'Mida del cartell';

  @override
  String get extraLarge => 'Extragran';

  @override
  String get imageType => 'Tipus d\'imatge';

  @override
  String get posterLabel => 'Cartell';

  @override
  String get thumbnailLabel => 'Miniatura';

  @override
  String get bannerLabel => 'Bàner';

  @override
  String get overridePerLibrarySettings =>
      'Substituïu la configuració per biblioteca';

  @override
  String get applyImageTypeToAllLibraries =>
      'Apliqueu el tipus d\'imatge a totes les biblioteques';

  @override
  String get multiServerLibraries => 'Biblioteques multiservidor';

  @override
  String get showLibrariesFromAllServers =>
      'Mostra les biblioteques de tots els servidors connectats';

  @override
  String get mergeRecentRowsByType => 'Fusiona les files recents per tipus';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combina biblioteques separades del mateix tipus per a les files d\'inici de «Afegit recentment» i «Publicat recentment».';

  @override
  String get libraryView => 'Vista de la biblioteca';

  @override
  String get enableFolderView => 'Activa la vista de carpetes';

  @override
  String get showFolderBrowsingOption =>
      'Mostra l\'opció de navegació de carpetes';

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
  String get groupItemsIntoCollections => 'Agrupa els elements en col·leccions';

  @override
  String get hideCollectionAssociatedItems =>
      'Amaga els elements associats a col·leccions en navegar per les biblioteques';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Avís sobre l\'agrupació de biblioteques';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Per utilitzar aquest paràmetre, assegura\'t que les opcions de biblioteca \"Agrupa les pel·lícules en col·leccions\" i/o \"Agrupa les sèries en col·leccions\" estiguin activades a la configuració de visualització de la teva biblioteca al servidor.';

  @override
  String get libraryVisibility => 'Visibilitat de la biblioteca';

  @override
  String get libraryVisibilityDescription =>
      'Commuta la visibilitat de la pàgina d\'inici per biblioteca. Reinicieu Moon TV perquè els canvis tinguin efecte.';

  @override
  String get showInNavigation => 'Mostra a la navegació';

  @override
  String get showInLatestMedia =>
      'Mostra a contingut afegit/estrenat recentment';

  @override
  String get sourceLibraries => 'Biblioteques font';

  @override
  String get unknown => 'Desconegut';

  @override
  String get sourceCollections => 'Col·leccions font';

  @override
  String get excludedGenres => 'Gèneres exclosos';

  @override
  String get selectAll => 'Seleccioneu Tot';

  @override
  String itemsSelected(int count) {
    return '$count seleccionat';
  }

  @override
  String get mediaBar => 'Barra de mitjans';

  @override
  String get mediaSources => 'Fonts de mitjans';

  @override
  String get behavior => 'Comportament';

  @override
  String get seconds => 'segons';

  @override
  String get localPreviews => 'Previsualitzacions locals';

  @override
  String get localPreviewsDescription =>
      'Configura les visualitzacions prèvies de tràiler, multimèdia i àudio.';

  @override
  String get mediaBarMode => 'Estil de barra multimèdia';

  @override
  String get mediaBarModeDescription =>
      'Trieu entre Moonfin, MakD o desactiva la barra multimèdia';

  @override
  String get mediaBarModeMoonfin => 'Clàssic';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Desactivat';

  @override
  String get mediaBarModeBookshelf => 'Llibreria';

  @override
  String get mediaBarModeGallery => 'Galeria';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Activa la barra multimèdia';

  @override
  String get showFeaturedContentSlideshow =>
      'Mostra la presentació de diapositives de contingut destacat a casa';

  @override
  String get contentType => 'Tipus de contingut';

  @override
  String get mediaBarSourceType => 'Font';

  @override
  String get mediaBarSourceRandom => 'Aleatori';

  @override
  String get moviesAndTvShows => 'Pel·lícules i Sèries';

  @override
  String get moviesOnly => 'Només pel·lícules';

  @override
  String get tvShowsOnly => 'Només Sèries';

  @override
  String get itemCount => 'Recompte d\'articles';

  @override
  String get noneSelected => 'Cap seleccionat';

  @override
  String get noneExcluded => 'Cap exclòs';

  @override
  String get autoAdvance => 'Avançament automàtic';

  @override
  String get autoAdvanceSlides =>
      'Avança automàticament a la diapositiva següent';

  @override
  String get autoAdvanceInterval => 'Interval d\'avanç automàtic';

  @override
  String get trailerPreview => 'Vista prèvia del tràiler';

  @override
  String get autoPlayTrailers =>
      'Reprodueix automàticament els tràilers a la barra multimèdia després de 3 segons';

  @override
  String get trailerAudio => 'Àudio dels tràilers';

  @override
  String get enableTrailerAudio =>
      'Activa l\'àudio dels tràilers a la barra multimèdia';

  @override
  String get trailerCaptions => 'Subtítols del Tràiler';

  @override
  String get trailerCaptionsDescription =>
      'Mostra els subtítols dels tràilers de YouTube a la barra de mitjans';

  @override
  String get episodePreview => 'Vista prèvia de l\'episodi';

  @override
  String get mediaPreview => 'Vista prèvia dels mitjans';

  @override
  String get episodePreviewDescription =>
      'Reprodueix una vista prèvia en línia de 30 segons en cartes centrades, posades al ratolí o premudes llargament';

  @override
  String get mediaPreviewDescription =>
      'Reprodueix una vista prèvia en línia de 30 segons en cartes centrades, posades al ratolí o premudes llargament';

  @override
  String get previewAudio => 'Vista prèvia d\'àudio';

  @override
  String get enablePreviewAudio =>
      'Activa l’àudio per a les previsualitzacions multimèdia';

  @override
  String get latestMedia => 'Continguts afegits recentment';

  @override
  String get recentlyReleased => 'Publicat recentment';

  @override
  String get recentlyReleasedSeriesType =>
      'Ordena per sèries recentment publicades';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Ordena les files de la pàgina d\'inici de les sèries recentment estrenades per sèrie, temporada o episodi més recent';

  @override
  String get myMedia => 'La meva biblioteca';

  @override
  String get myMediaSmall => 'La meva biblioteca (petit)';

  @override
  String get continueWatching => 'Continuar mirant';

  @override
  String get resumeAudio => 'Reprendre l\'àudio';

  @override
  String get resumeBooks => 'Continuar llegint';

  @override
  String get activeRecordings => 'Enregistraments actius';

  @override
  String get nextUp => 'A continuació';

  @override
  String get playlists => 'Llistes de reproducció';

  @override
  String get liveTV => 'TV en directe';

  @override
  String get favoriteChannels => 'Canals preferits';

  @override
  String get homeSections => 'Seccions d\'inici';

  @override
  String get resetToDefaults => 'Restableix els valors predeterminats';

  @override
  String get homeRowPosterSize => 'Mida del pòster de la fila d\'inici';

  @override
  String get perRowImageTypeSelection =>
      'Selecció del tipus d\'imatge per fila';

  @override
  String get configureImageTypeForEachRow =>
      'Configura el tipus d\'imatge per a cada fila d\'inici activada';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Combina Continua mirant i Següent';

  @override
  String get combineBothRows =>
      'Combina les dues files en una sola secció d\'inici';

  @override
  String get nextUpMaxDays => 'Màxim de dies a \"A continuació\"';

  @override
  String get nextUpMaxDaysDescription =>
      'Quant de temps un programa roman a \"A continuació\" després de l\'última vegada que el vas veure';

  @override
  String daysValue(int days) {
    return '$days dies';
  }

  @override
  String get fullScreenRows => 'Files d\'inici ampliades';

  @override
  String get fullScreenRowsDescription => 'Limita a una sola fila per pantalla';

  @override
  String get homeRowsPadding => 'Separació de les fileres d\'inici';

  @override
  String get homeRowsPaddingDescription =>
      'Personalitza la separació entre les fileres d\'inici';

  @override
  String get perRowImageType => 'Tipus d\'imatge per fila';

  @override
  String get perRowSettings => 'Configuració per fila';

  @override
  String get autoLogin => 'Inici de sessió automàtic';

  @override
  String get lastUser => 'Últim usuari';

  @override
  String get currentUser => 'Usuari actual';

  @override
  String get alwaysAuthenticate => 'Autenticar-se sempre';

  @override
  String get requirePasswordWithToken =>
      'Requereix contrasenya fins i tot amb el testimoni emmagatzemat';

  @override
  String get confirmExit => 'Confirmeu la sortida';

  @override
  String get showConfirmationBeforeExiting =>
      'Mostra la confirmació abans de sortir';

  @override
  String get blockContentWithRatings =>
      'Bloqueja el contingut amb les classificacions següents:';

  @override
  String get noContentRatingsFound =>
      'Encara no s\'han trobat classificacions de contingut en aquest servidor.';

  @override
  String get couldNotLoadServerRatings =>
      'No s\'han pogut carregar les puntuacions del servidor. Es mostren només les puntuacions desades.';

  @override
  String get couldNotRefreshRatings =>
      'No s\'han pogut actualitzar les puntuacions del servidor. Es mostren les puntuacions desades.';

  @override
  String get enablePinCode => 'Activa el codi PIN';

  @override
  String get requirePinToAccess => 'Requereix un PIN per accedir al teu compte';

  @override
  String get changePin => 'Canvia el PIN';

  @override
  String get setNewPinCode => 'Establiu un codi PIN nou';

  @override
  String get removePin => 'Elimina el PIN';

  @override
  String get removePinProtection => 'Elimina la protecció del codi PIN';

  @override
  String get screensaver => 'Salvapantalles';

  @override
  String get inAppScreensaver => 'Salvapantalles a l\'aplicació';

  @override
  String get enableBuiltInScreensaver =>
      'Activa l\'estalvi de pantalla integrat';

  @override
  String get mode => 'Mode';

  @override
  String get libraryArt => 'Art de la Biblioteca';

  @override
  String get logo => 'Logotip';

  @override
  String get clock => 'Rellotge';

  @override
  String get timeout => 'Temps mort';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Nivell d\'atenuació';

  @override
  String get maxAgeRating => 'Classificació d\'edat màxima';

  @override
  String get any => 'Qualsevol';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Requereix classificació d\'edat';

  @override
  String get onlyShowRatedContent => 'Mostra només contingut classificat';

  @override
  String get showClock => 'Mostra el rellotge';

  @override
  String get displayClockDuringScreensaver =>
      'Mostra el rellotge durant l\'estalvi de pantalla';

  @override
  String get clockModeStatic => 'Estàtic';

  @override
  String get clockModeBouncing => 'Oscil·lant';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (crítics)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Públic)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacrític';

  @override
  String get metacriticUser => 'Metacritic (usuari)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Bústia d';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Valoració de la comunitat';

  @override
  String get ratings => 'Valoracions';

  @override
  String get additionalRatings => 'Valoracions addicionals';

  @override
  String get showMdbListAndTmdbRatings =>
      'Mostra les classificacions MDBList i TMDB';

  @override
  String get ratingLabels => 'Etiquetes de qualificació';

  @override
  String get showLabelsNextToIcons =>
      'Mostra les etiquetes al costat de les icones de valoració';

  @override
  String get ratingBadges => 'Insígnies de valoració';

  @override
  String get showDecorativeBadges =>
      'Mostra insígnies decoratives darrere de les puntuacions';

  @override
  String get episodeRatings => 'Valoracions d\'episodis';

  @override
  String get showRatingsOnEpisodes =>
      'Mostra les puntuacions d\'episodis individuals';

  @override
  String get ratingSources => 'Fonts de valoració';

  @override
  String get ratingSourcesDescription =>
      'Activa i reordena les fonts de classificació que es mostren a l\'aplicació';

  @override
  String get pluginLabel => 'Connector Moonbase';

  @override
  String get pluginDetected => 'S\'ha detectat connector';

  @override
  String get pluginNotDetected => 'Connector no detectat';

  @override
  String get pluginDetectedDescription =>
      'S\'ha detectat un connector del servidor. La sincronització s\'activa automàticament la primera vegada que es troba el connector.';

  @override
  String get pluginNotDetectedDescription =>
      'Actualment no s\'ha detectat el connector del servidor. La configuració local encara utilitza els seus valors desats o els valors predeterminats integrats.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nVersió: $version';
  }

  @override
  String get availableServices => 'Serveis disponibles';

  @override
  String get serverPluginSync => 'Sincronització del connector del servidor';

  @override
  String get syncSettingsWithPlugin =>
      'Sincronitza la configuració amb el connector del servidor';

  @override
  String get whatSyncControls => 'Què controla la sincronització';

  @override
  String get syncControlsDescription =>
      'La sincronització només controla si la configuració amb una còpia de seguretat de connectors s\'envia i s\'extreu del servidor. La selecció de perfils i les accions de sincronització de perfils es troben a la configuració de personalització quan la sincronització dels connectors està activada.';

  @override
  String get recentRequests => 'Sol·licituds recents';

  @override
  String get recentlyAdded => 'Afegit recentment';

  @override
  String get trending => 'Tendències';

  @override
  String get popularMovies => 'Pel·lícules populars';

  @override
  String get movieGenres => 'Gèneres de pel·lícules';

  @override
  String get upcomingMovies => 'Pròximes pel·lícules';

  @override
  String get studios => 'Estudis';

  @override
  String get popularSeries => 'Sèrie Popular';

  @override
  String get seriesGenres => 'Gèneres de sèries';

  @override
  String get upcomingSeries => 'Pròximes Sèries';

  @override
  String get networks => 'Xarxes';

  @override
  String get tags => 'Etiquetes';

  @override
  String get genresAndTags => 'Gèneres i etiquetes';

  @override
  String get seerrDiscoveryRows => 'Descobreix';

  @override
  String get yourWatchlist => 'La teva llista de seguiment';

  @override
  String get resetRowsToDefaults =>
      'Restableix les files als valors predeterminats';

  @override
  String get enableSeerr => 'Activa Descobreix';

  @override
  String get showSeerrInNavigation =>
      'Mostra Descobreix a la navegació (cal configurar-ho al servidor)';

  @override
  String get seerrUnavailable =>
      'No disponible perquè Descobreix està desactivat al servidor.';

  @override
  String get nsfwFilter => 'Filtre NSFW';

  @override
  String get hideAdultContent => 'Amaga contingut per a adults als resultats';

  @override
  String get seerrNotificationsSection => 'Notificacions';

  @override
  String get seerrNotifyNewRequestsTitle =>
      'Notificacions de sol·licituds noves';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Avisa\'m quan algú enviï una sol·licitud';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Actualitzacions de sol·licituds';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Aprovades, rebutjades i afegides a la teva biblioteca';

  @override
  String get seerrNotifyIssuesTitle => 'Actualitzacions d\'incidències';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Incidències noves, respostes i resolucions';

  @override
  String get seerrNotifyNewMediaTitle => 'Nou contingut afegit';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Qualsevol novetat afegida a la biblioteca';

  @override
  String loggedInAs(String username) {
    return 'Inicieu sessió com a: $username';
  }

  @override
  String get discoverRows => 'Pàgina de Descobreix';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Trieu les files que voleu veure a la pàgina de Descobreix. Arrossegueu per reordenar. L\'ordre es manté als vostres altres dispositius.';

  @override
  String get discoverRowsDescription =>
      'Trieu les files que voleu veure a la pàgina de Descobreix. Arrossegueu per reordenar.';

  @override
  String get enabled => 'Activat';

  @override
  String get hidden => 'Ocult';

  @override
  String get aboutTitle => 'Sobre';

  @override
  String versionValue(String version) {
    return 'Versió $version';
  }

  @override
  String get openSourceLicenses => 'Llicències de codi obert';

  @override
  String get sourceCode => 'Codi font';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Comproveu si hi ha actualitzacions ara';

  @override
  String get checksLatestDesktopRelease =>
      'Comprova la darrera versió d\'escriptori d\'aquesta plataforma';

  @override
  String get youAreUpToDate => 'Estàs al dia.';

  @override
  String get couldNotCheckForUpdates =>
      'No s\'han pogut comprovar si hi ha actualitzacions en aquest moment.';

  @override
  String get noCompatibleUpdate =>
      'No s\'ha trobat cap paquet d\'actualització compatible per a aquesta plataforma.';

  @override
  String get updateChecksNotSupported =>
      'Les comprovacions d\'actualització no són compatibles amb aquesta plataforma.';

  @override
  String get updateNotificationsDisabled =>
      'Les notificacions d\'actualització estan desactivades.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Espereu abans de tornar a comprovar-ho.';

  @override
  String get latestUpdateAlreadyShown =>
      'Ja s\'ha mostrat la darrera actualització.';

  @override
  String get updateAvailable => 'Actualització disponible.';

  @override
  String updateAvailableVersion(String version) {
    return 'Actualització disponible: v$version';
  }

  @override
  String get updateNotifications => 'Notificacions d\'actualització';

  @override
  String get showWhenUpdatesAvailable =>
      'Mostra quan hi ha actualitzacions disponibles';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Disponible';
  }

  @override
  String get readReleaseNotes => 'Llegeix les notes de la versió';

  @override
  String get downloadingUpdate => 'S\'està baixant l\'actualització...';

  @override
  String get updateDownloadFailed =>
      'La descàrrega de l\'actualització ha fallat. Si us plau, torna-ho a provar.';

  @override
  String get openReleasesPage => 'Obriu la pàgina de versions';

  @override
  String get navigation => 'Navegació';

  @override
  String get watchedIndicatorsBackdrops =>
      'Indicadors observats, telons de fons';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Color del focus, indicadors observats, fons';

  @override
  String get navbarStyleToolbarAppearance =>
      'Estil de la barra de navegació, botons de la barra d\'eines, aspecte';

  @override
  String get reorderToggleHomeRows =>
      'Reordenar i alternar les files d\'inici de la biblioteca i les basades en recursos externs';

  @override
  String get featuredContentAppearance => 'Contingut destacat, aparença';

  @override
  String get posterSizeImageTypeFolderView =>
      'Mida del pòster, tipus d\'imatge, vista de carpeta';

  @override
  String get mdbListTmdbRatingSources =>
      'MDBList, TMDB i fonts de qualificació';

  @override
  String get storageLimit => 'Límit d\'emmagatzematge';

  @override
  String get noLimit => 'Sense límit';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Límit de la memòria cau d\'imatges';

  @override
  String get clearImageCache => 'Esborra la memòria cau d\'imatges';

  @override
  String get imageCacheCleared => 'S\'ha esborrat la memòria cau d\'imatges';

  @override
  String get clear => 'Neteja';

  @override
  String get browse => 'Navega';

  @override
  String get seerr => 'Descobreix';

  @override
  String get noResults => 'Sense resultats';

  @override
  String get seerrAvailableStatus => 'Disponible';

  @override
  String get seerrRequestedStatus => 'Sol·licitat';

  @override
  String get seerrDownloading => 'Descarregant';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Descarregant · $done / $total';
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
    return 'Descarregant · $percent%';
  }

  @override
  String get seerrImportingStatus => 'S\'està important';

  @override
  String itemsCount(int count) {
    return '$count Elements';
  }

  @override
  String get seerrSettings => 'Configuració de Descobreix';

  @override
  String get requestMore => 'Demana més';

  @override
  String get requestMore4k => 'Sol·licita més en 4K';

  @override
  String get request => 'Sol·licitud';

  @override
  String get request4k => 'Sol·licita en 4K';

  @override
  String get requested4k => '4K Sol·licitat';

  @override
  String get cancelRequest => 'Cancel·la la sol·licitud';

  @override
  String get cancelRequest4k => 'Cancel·la la sol·licitud de 4K';

  @override
  String get playInMoonfin => 'Reprodueix a Moon TV';

  @override
  String requestedByName(String name) {
    return 'Sol·licitat per $name';
  }

  @override
  String get manageRequests => 'Gestiona sol·licituds';

  @override
  String get watchlist => 'Llista de seguiment';

  @override
  String get onWatchlist => 'A la llista de seguiment';

  @override
  String get approve => 'Aprovar';

  @override
  String get declineAction => 'Declinar';

  @override
  String get similar => 'Similars';

  @override
  String get recommendations => 'Recomanacions';

  @override
  String cancelRequestForTitle(String title) {
    return 'Cancel·lar la sol·licitud de \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Cancel·lar $count les sol·licituds de \"$title\"?';
  }

  @override
  String get keep => 'Mantenir';

  @override
  String get itemNotFoundInLibrary =>
      'No s\'ha trobat l\'element a la vostra biblioteca de Moon TV';

  @override
  String get errorSearchingLibrary =>
      'S\'ha produït un error en cercar la biblioteca';

  @override
  String budgetAmount(String amount) {
    return 'Pressupost: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Ingressos: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Sol·licitud $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Sol·licitar $type 4K';
  }

  @override
  String get submitRequest => 'Enviar sol·licitud';

  @override
  String get allSeasons => 'Totes les temporades';

  @override
  String get seerrSeriesContinuing =>
      'La sèrie continua · Es poden sol·licitar temporades futures';

  @override
  String get advancedOptions => 'Opcions avançades';

  @override
  String get noServiceServersConfigured =>
      'No s\'ha configurat cap servidor de servei';

  @override
  String get server => 'Servidor';

  @override
  String get qualityProfile => 'Perfil de qualitat';

  @override
  String get rootFolder => 'Carpeta arrel';

  @override
  String get showMore => 'Mostra\'n més';

  @override
  String get appearances => 'Aparicions';

  @override
  String get crewSection => 'Equip';

  @override
  String ageValue(int age) {
    return 'edat $age';
  }

  @override
  String get noRequests => 'No hi ha peticions';

  @override
  String get pendingStatus => 'Pendent';

  @override
  String get declinedStatus => 'Declinat';

  @override
  String get partiallyAvailable => 'Disponible parcialment';

  @override
  String get downloadingStatus => 'Descàrrega';

  @override
  String get approvedStatus => 'Aprovat';

  @override
  String get notRequestedStatus => 'No sol·licitat';

  @override
  String get blocklistedStatus => 'A la llista de bloqueig';

  @override
  String get deletedStatus => 'S\'ha suprimit';

  @override
  String get failedStatus => 'Ha fallat';

  @override
  String get processingStatus => 'En procés';

  @override
  String modifiedByName(String name) {
    return 'Modificat per $name';
  }

  @override
  String get completedStatus => 'Completada';

  @override
  String get requestErrorDuplicate => 'Aquest títol ja s\'ha sol·licitat';

  @override
  String get requestErrorQuota => 'Has arribat al límit de sol·licituds';

  @override
  String get requestErrorBlocklisted =>
      'Aquest títol és a la llista de bloqueig';

  @override
  String get requestErrorNoSeasons => 'No queden temporades per sol·licitar';

  @override
  String get requestErrorPermission =>
      'No tens permís per fer aquesta sol·licitud';

  @override
  String get seerrRequestsTitle => 'Sol·licituds';

  @override
  String get seerrIssuesTitle => 'Incidències';

  @override
  String get sortNewest => 'Més recents';

  @override
  String get sortLastModified => 'Darrera modificació';

  @override
  String get noIssues => 'Cap incidència';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Et queden $remaining de $limit sol·licituds de pel·lícules';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Et queden $remaining de $limit sol·licituds de temporades';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Forma part de $name';
  }

  @override
  String get viewCollection => 'Veure la col·lecció';

  @override
  String get requestCollection => 'Sol·licitar la col·lecció';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total pel·lícules · $available disponibles';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Sol·licita $count pel·lícules';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'S\'està sol·licitant $current de $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'S\'han sol·licitat $count pel·lícules';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'S\'han sol·licitat $ok de $total pel·lícules';
  }

  @override
  String get collectionAllRequested =>
      'Totes les pel·lícules ja estan disponibles o sol·licitades';

  @override
  String get reportIssue => 'Informar d\'una incidència';

  @override
  String get issueTypeVideo => 'Vídeo';

  @override
  String get issueTypeAudio => 'Àudio';

  @override
  String get whatsWrong => 'Què passa?';

  @override
  String get allEpisodes => 'Tots els episodis';

  @override
  String get episode => 'Episodi';

  @override
  String get openStatus => 'Obert';

  @override
  String get resolvedStatus => 'Resolta';

  @override
  String get resolveAction => 'Resoldre';

  @override
  String get reopenAction => 'Reobrir';

  @override
  String reportedByName(String name) {
    return 'Informat per $name';
  }

  @override
  String commentsCount(int count) {
    return '$count comentaris';
  }

  @override
  String get addComment => 'Afegeix un comentari';

  @override
  String get deleteIssueConfirm => 'Vols suprimir aquesta incidència?';

  @override
  String get submitReport => 'Enviar l\'informe';

  @override
  String get tmdbScore => 'Puntuació TMDB';

  @override
  String get releaseDateLabel => 'Data d\'estrena';

  @override
  String get firstAirDateLabel => 'Primera cita d\'emissió';

  @override
  String get revenueLabel => 'Ingressos';

  @override
  String get runtimeLabel => 'Temps d\'execució';

  @override
  String get budgetLabel => 'Pressupost';

  @override
  String get originalLanguageLabel => 'Idioma original';

  @override
  String get seasonsLabel => 'Temporades';

  @override
  String get episodesLabel => 'Episodis';

  @override
  String get access => 'Accés';

  @override
  String get add => 'Afegeix';

  @override
  String get address => 'Adreça';

  @override
  String get analytics => 'Analítica';

  @override
  String get catalog => 'Catàleg';

  @override
  String get content => 'Contingut';

  @override
  String get copy => 'Còpia';

  @override
  String get create => 'Crear';

  @override
  String get disable => 'Desactivar';

  @override
  String get done => 'Fet';

  @override
  String get edit => 'Edita';

  @override
  String get encoding => 'Codificació';

  @override
  String get error => 'Error';

  @override
  String get forward => 'Endavant';

  @override
  String get general => 'General';

  @override
  String get go => 'Vés';

  @override
  String get install => 'Instal·lar';

  @override
  String get installed => 'Instal·lat';

  @override
  String get interval => 'Interval';

  @override
  String get name => 'Nom';

  @override
  String get networking => 'Treball en xarxa';

  @override
  String get next => 'Següent';

  @override
  String get path => 'Camí';

  @override
  String get paused => 'En pausa';

  @override
  String get permissions => 'Permisos';

  @override
  String get play => 'Reprodueix';

  @override
  String get pause => 'Pausa';

  @override
  String get processing => 'Tramitació';

  @override
  String get profile => 'Perfil';

  @override
  String get provider => 'Proveïdor';

  @override
  String get refresh => 'Actualitzar';

  @override
  String get remote => 'Comandament';

  @override
  String get rename => 'Canvia el nom';

  @override
  String get revoke => 'Revocar';

  @override
  String get role => 'Rol';

  @override
  String get root => 'Arrel';

  @override
  String get run => 'Corre';

  @override
  String get search => 'Cerca';

  @override
  String get select => 'Seleccioneu';

  @override
  String get send => 'Enviar';

  @override
  String get sessions => 'Sessions';

  @override
  String get set => 'Set';

  @override
  String get status => 'Estat';

  @override
  String get stop => 'Atura';

  @override
  String get streaming => 'Transmissió en continu';

  @override
  String get time => 'Temps';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Desinstal·la';

  @override
  String get up => 'Amunt';

  @override
  String get update => 'Actualització';

  @override
  String get upload => 'Carrega';

  @override
  String get unmute => 'Activa el so';

  @override
  String get mute => 'Silencia';

  @override
  String get branding => 'Marca';

  @override
  String get adminDrawerDashboard => 'Tauler de control';

  @override
  String get adminDrawerAnalytics => 'Analítica';

  @override
  String get adminDrawerSettings => 'Configuració';

  @override
  String get adminDrawerBranding => 'Marca';

  @override
  String get adminDrawerUsers => 'Usuaris';

  @override
  String get adminDrawerLibraries => 'Biblioteques';

  @override
  String get adminDrawerDisplay => 'Visualització';

  @override
  String get adminDrawerMetadata => 'Metadades';

  @override
  String get adminDrawerNfo => 'Configuració NFO';

  @override
  String get adminDrawerTranscoding => 'Transcodificació';

  @override
  String get adminDrawerResume => 'Reprèn';

  @override
  String get adminDrawerStreaming => 'Transmissió en continu';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Dispositius';

  @override
  String get adminDrawerActivity => 'Activitat';

  @override
  String get adminDrawerNetworking => 'Treball en xarxa';

  @override
  String get adminDrawerApiKeys => 'Claus API';

  @override
  String get adminDrawerBackups => 'Còpies de seguretat';

  @override
  String get adminDrawerLogs => 'Registres';

  @override
  String get adminDrawerScheduledTasks => 'Tasques programades';

  @override
  String get adminDrawerPlugins => 'Connectors';

  @override
  String get adminDrawerRepositories => 'Repositoris';

  @override
  String get adminDrawerLiveTv => 'TV en directe';

  @override
  String get adminExitTooltip => 'Sortir de l\'administrador';

  @override
  String get adminDashboardLoadFailed => 'No s\'ha pogut carregar el tauler';

  @override
  String get adminMediaOverview => 'Visió general dels mitjans';

  @override
  String get adminMediaTotalsError =>
      'No s\'han pogut carregar els totals dels mitjans del servidor.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Una lectura ràpida de quant de contingut hi ha en aquest servidor.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Actualitzacions del connector disponibles: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Connectors que requereixen reinici: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Tasques programades fallides: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Entrades d\'avís/error recents: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Distribució de mitjans';

  @override
  String get analyticsVideoCodecs => 'Còdecs de vídeo';

  @override
  String get analyticsAudioCodecs => 'Còdecs d\'àudio';

  @override
  String get analyticsContainers => 'Contenidors';

  @override
  String get analyticsTopGenres => 'Gèneres principals';

  @override
  String get analyticsReleaseYears => 'Anys de llançament';

  @override
  String get analyticsContentRatings => 'Classificacions de contingut';

  @override
  String get analyticsRuntimeBuckets => 'Cubs de temps d\'execució';

  @override
  String get analyticsFileFormats => 'Formats de fitxer';

  @override
  String get analyticsNoData => 'No hi ha dades disponibles.';

  @override
  String get adminServerInfo => 'Informació del servidor';

  @override
  String get adminRestartPending => 'Reiniciar pendent';

  @override
  String get adminServerPaths => 'Rutes del servidor';

  @override
  String get adminServerActions => 'Accions del servidor';

  @override
  String get adminRestartServer => 'Reinicieu el servidor';

  @override
  String get adminShutdownServer => 'Apagar el servidor';

  @override
  String get adminScanLibraries => 'Escaneja biblioteques';

  @override
  String get adminLibraryScanStarted =>
      'S\'ha iniciat l\'exploració de la biblioteca';

  @override
  String errorGeneric(String error) {
    return 'Error: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Reinici del servidor en curs';

  @override
  String get adminServerRebootMessage =>
      'S\'està reiniciant el servidor, reinicieu Moon TV';

  @override
  String get adminActiveSessions => 'Sessions actives';

  @override
  String get adminSessionsLoadFailed => 'No s\'han pogut carregar les sessions';

  @override
  String get adminNoActiveSessions => 'No hi ha sessions actives';

  @override
  String get adminRecentActivity => 'Activitat recent';

  @override
  String get adminNoRecentActivity => 'Cap activitat recent';

  @override
  String adminCommandFailed(String error) {
    return 'L\'ordre ha fallat: $error';
  }

  @override
  String get adminSendMessage => 'Enviar missatge';

  @override
  String get adminMessageTextHint => 'Text del missatge';

  @override
  String get adminSetVolume => 'Estableix el volum';

  @override
  String get sessionPrev => 'Anterior';

  @override
  String get sessionRewind => 'Rebobinar';

  @override
  String get sessionForward => 'Endavant';

  @override
  String get sessionNext => 'Següent';

  @override
  String get sessionVolumeDown => 'Vol -';

  @override
  String get sessionVolumeUp => 'Vol +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Reproduint';

  @override
  String get volume => 'Volum';

  @override
  String get actions => 'Accions';

  @override
  String get videoCodec => 'Còdec de vídeo';

  @override
  String get audioCodec => 'Còdec d\'àudio';

  @override
  String get hwAccel => 'Accel. HW';

  @override
  String get completion => 'Finalització';

  @override
  String get direct => 'Directe';

  @override
  String get adminDisconnect => 'Desconnecta';

  @override
  String get failedToLoad => 'No s\'ha pogut carregar';

  @override
  String get adminClearDates => 'Dates clares';

  @override
  String get adminActivitySeverityAll => 'Totes les gravetats';

  @override
  String get adminActivityDateRange => 'Interval de dates';

  @override
  String adminActivityLoadFailed(String error) {
    return 'No s\'ha pogut carregar el registre d\'activitat: $error';
  }

  @override
  String get adminNoActivityEntries => 'No hi ha entrades d\'activitat';

  @override
  String get adminEditDeviceName => 'Edita el nom del dispositiu';

  @override
  String get adminCustomName => 'Nom personalitzat';

  @override
  String get adminDeviceNameUpdated =>
      'S\'ha actualitzat el nom del dispositiu';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'No s\'ha pogut actualitzar el dispositiu: $error';
  }

  @override
  String get adminDeleteDevice => 'Suprimeix el dispositiu';

  @override
  String get adminDeviceDeleted => 'S\'ha suprimit el dispositiu';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'No s\'ha pogut suprimir el dispositiu: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Vols eliminar el dispositiu \'$name\'? L\'usuari haurà d\'iniciar la sessió de nou en aquest dispositiu.';
  }

  @override
  String get adminDeleteAllDevices => 'Suprimeix tots els dispositius';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Vols eliminar $count dispositius? Els usuaris afectats hauran d\'iniciar la sessió de nou. El teu dispositiu actual no es veurà afectat.';
  }

  @override
  String get adminDevicesDeletedAll => 'S\'han eliminat els dispositius';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'S\'han eliminat alguns dispositius; $count no s\'han pogut eliminar.';
  }

  @override
  String get adminDevicesLoadFailed =>
      'No s\'han pogut carregar els dispositius';

  @override
  String get adminSearchDevices => 'Dispositius de cerca';

  @override
  String get adminThisDevice => 'Aquest dispositiu';

  @override
  String get adminEditName => 'Edita el nom';

  @override
  String get adminLibrariesLoadFailed =>
      'No s\'han pogut carregar les biblioteques';

  @override
  String get adminNoLibraries => 'No s\'ha configurat cap biblioteca';

  @override
  String get adminScanAllLibraries => 'Escaneja totes les biblioteques';

  @override
  String get adminAddLibrary => 'Afegeix biblioteca';

  @override
  String adminScanFailed(String error) {
    return 'No s\'ha pogut iniciar l\'exploració: $error';
  }

  @override
  String get adminRenameLibrary => 'Canvia el nom de la biblioteca';

  @override
  String get adminNewName => 'Nou nom';

  @override
  String adminLibraryRenamed(String name) {
    return 'S\'ha canviat el nom de la biblioteca a \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'No s\'ha pogut canviar el nom: $error';
  }

  @override
  String get adminDeleteLibrary => 'Suprimeix la biblioteca';

  @override
  String adminLibraryDeleted(String name) {
    return 'S\'ha suprimit la biblioteca \"$name\"';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'No s\'ha pogut suprimir la biblioteca: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'No s\'ha pogut afegir el camí: $error';
  }

  @override
  String get adminRemovePath => 'Elimina el camí';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Vols suprimir \"$path\" d\'aquesta biblioteca?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'No s\'ha pogut eliminar el camí: $error';
  }

  @override
  String get adminLibraryOptionsSaved =>
      'S\'han desat les opcions de la biblioteca';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'No s\'han pogut desar les opcions: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'No s\'ha pogut carregar la biblioteca';

  @override
  String get adminNoMediaPaths => 'No s\'ha configurat cap camí multimèdia';

  @override
  String get adminAddPath => 'Afegeix un camí';

  @override
  String get adminBrowseFilesystem =>
      'Navega pel sistema de fitxers del servidor:';

  @override
  String get adminSaveOptions => 'Desa les opcions';

  @override
  String get adminPreferredMetadataLanguage => 'Idioma de metadades preferit';

  @override
  String get adminMetadataLanguageHint => 'p. ex. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Codi de país de metadades';

  @override
  String get adminMetadataCountryHint => 'p. ex. EUA, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Camins';

  @override
  String get adminLibraryTabOptions => 'Opcions';

  @override
  String get adminLibraryTabDownloaders => 'Descarregadors';

  @override
  String get adminLibMetadataSavers => 'Desadors de metadades';

  @override
  String get adminLibSubtitleDownloaders => 'Descarregadors de subtítols';

  @override
  String get adminLibLyricDownloaders => 'Descarregadors de lletres';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Descarregadors de metadades: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Obtenidors d\'imatges: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Aquest servidor no ofereix cap descarregador per a aquest tipus de biblioteca.';

  @override
  String get adminLibrarySectionGeneral => 'General';

  @override
  String get adminLibrarySectionMetadata => 'Metadades';

  @override
  String get adminLibrarySectionEmbedded => 'Informació incrustada';

  @override
  String get adminLibrarySectionSubtitles => 'Subtítols';

  @override
  String get adminLibrarySectionImages => 'Imatges';

  @override
  String get adminLibrarySectionSeries => 'Sèries';

  @override
  String get adminLibrarySectionMusic => 'Música';

  @override
  String get adminLibrarySectionMovies => 'Pel·lícules';

  @override
  String get adminLibRealtimeMonitor => 'Activa la supervisió en temps real';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Detecta els canvis als fitxers i processa\'ls automàticament.';

  @override
  String get adminLibArchiveMediaFiles =>
      'Tracta els arxius com a fitxers multimèdia';

  @override
  String get adminLibEnablePhotos => 'Mostra les fotos';

  @override
  String get adminLibSaveLocalMetadata =>
      'Desa les il·lustracions a les carpetes multimèdia';

  @override
  String get adminLibRefreshInterval => 'Actualització automàtica de metadades';

  @override
  String get adminLibRefreshNever => 'Mai';

  @override
  String get adminLibDefault => 'Predeterminat';

  @override
  String get adminLibDisplayTitle => 'Visualització';

  @override
  String get adminLibDisplaySection => 'Visualització de la biblioteca';

  @override
  String get adminLibFolderView =>
      'Mostra una vista de carpetes per veure les carpetes multimèdia simples';

  @override
  String get adminLibSpecialsInSeasons =>
      'Mostra els especials dins de les temporades en què es van emetre';

  @override
  String get adminLibGroupMovies => 'Agrupa les pel·lícules en col·leccions';

  @override
  String get adminLibGroupShows => 'Agrupa les sèries en col·leccions';

  @override
  String get adminLibExternalSuggestions =>
      'Mostra contingut extern als suggeriments';

  @override
  String get adminLibDateAddedSection => 'Comportament de la data d\'addició';

  @override
  String get adminLibDateAddedLabel => 'Utilitza la data d\'addició de';

  @override
  String get adminLibDateAddedImport => 'Data d\'exploració a la biblioteca';

  @override
  String get adminLibDateAddedFile => 'Data de creació del fitxer';

  @override
  String get adminLibMetadataTitle => 'Metadades i imatges';

  @override
  String get adminLibMetadataLangSection => 'Idioma preferit de les metadades';

  @override
  String get adminLibChaptersSection => 'Capítols';

  @override
  String get adminLibDummyChapterDuration =>
      'Durada dels capítols simulats (segons)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Durada dels capítols generats per al contingut que no en té. Estableix-ho a 0 per desactivar-ho.';

  @override
  String get adminLibChapterImageResolution =>
      'Resolució de les imatges dels capítols';

  @override
  String get adminLibNfoTitle => 'Configuració NFO';

  @override
  String get adminLibNfoHelp =>
      'Les metadades NFO són compatibles amb Kodi i clients similars. La configuració s\'aplica a totes les biblioteques que desen metadades NFO.';

  @override
  String get adminLibKodiUser =>
      'Usuari del qual es desaran les dades de visualització als fitxers NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Desa els camins de les imatges als fitxers NFO';

  @override
  String get adminLibPathSubstitution =>
      'Activa la substitució de camins per als camins d\'imatge dels NFO';

  @override
  String get adminLibExtraThumbs =>
      'Copia les imatges d\'extrafanart a una carpeta extrathumbs';

  @override
  String get adminLibNone => 'Cap';

  @override
  String adminLibRefreshDays(int days) {
    return '$days dies';
  }

  @override
  String get adminLibEmbeddedTitles => 'Utilitza els títols incrustats';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Utilitza els títols incrustats per als extres';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Utilitza la informació d\'episodi incrustada';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Permet els subtítols incrustats';

  @override
  String get adminLibEmbeddedAllowAll => 'Permet-ho tot';

  @override
  String get adminLibEmbeddedAllowText => 'Només text';

  @override
  String get adminLibEmbeddedAllowImage => 'Només imatge';

  @override
  String get adminLibEmbeddedAllowNone => 'Cap';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Omet la descàrrega si hi ha subtítols incrustats';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Omet la descàrrega si la pista d\'àudio coincideix amb l\'idioma de descàrrega';

  @override
  String get adminLibRequirePerfectMatch =>
      'Exigeix una coincidència perfecta dels subtítols';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Desa els subtítols a les carpetes multimèdia';

  @override
  String get adminLibChapterImageExtraction =>
      'Extreu les imatges dels capítols';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Extreu les imatges dels capítols durant l\'exploració de la biblioteca';

  @override
  String get adminLibTrickplayExtraction =>
      'Activa l\'extracció d\'imatges de trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Extreu les imatges de trickplay durant l\'exploració de la biblioteca';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Desa les imatges de trickplay a les carpetes multimèdia';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Combina automàticament les sèries repartides en diverses carpetes';

  @override
  String get adminLibSeasonZeroName =>
      'Nom que es mostra per a la temporada zero';

  @override
  String get adminLibLufsScan =>
      'Activa l\'anàlisi LUFS per a la normalització d\'àudio';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Prefereix l\'etiqueta d\'artistes no estàndard';

  @override
  String get adminLibAutoAddToCollection =>
      'Afegeix automàticament les pel·lícules a les col·leccions';

  @override
  String get adminLibraryNameRequired =>
      'El nom de la biblioteca és obligatori';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'No s\'ha pogut crear la biblioteca: $error';
  }

  @override
  String get adminLibraryName => 'Nom de la biblioteca';

  @override
  String get adminSelectedPaths => 'Camins seleccionats:';

  @override
  String get adminNoPathsAdded =>
      'No s\'ha afegit cap camí (es pot afegir més tard)';

  @override
  String get adminCreateLibrary => 'Crear biblioteca';

  @override
  String get paths => 'Camins:';

  @override
  String get adminDisableUser => 'Desactiva l\'usuari';

  @override
  String get adminEnableUser => 'Habilita l\'usuari';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Vols desactivar $name? No podran iniciar la sessió.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Habilitar $name? Podran tornar a iniciar la sessió.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Usuari \"$name\" desactivat';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Usuari \"$name\" habilitat';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'No s\'ha pogut actualitzar la política d\'usuari: $error';
  }

  @override
  String get adminUsersLoadFailed => 'No s\'han pogut carregar els usuaris';

  @override
  String get adminSearchUsers => 'Cerca usuaris';

  @override
  String get adminEditUser => 'Edita usuari';

  @override
  String get adminAddUser => 'Afegeix usuari';

  @override
  String adminUserCreateFailed(String error) {
    return 'No s\'ha pogut crear l\'usuari: $error';
  }

  @override
  String get adminCreateUser => 'Crea usuari';

  @override
  String get adminPasswordOptional => 'Contrasenya (opcional)';

  @override
  String get adminUsernameRequired => 'El nom d\'usuari no pot estar buit';

  @override
  String get adminNoProfileChanges => 'No hi ha canvis de perfil per desar';

  @override
  String get adminProfileSaved => 'S\'ha desat el perfil';

  @override
  String adminSaveFailed(String error) {
    return 'No s\'ha pogut desar: $error';
  }

  @override
  String get adminPermissionsSaved => 'Permisos desats';

  @override
  String get adminPasswordsMismatch => 'Les contrasenyes no coincideixen';

  @override
  String adminFailed(String error) {
    return 'Fallat: $error';
  }

  @override
  String get adminUserLoadFailed => 'No s\'ha pogut carregar l\'usuari';

  @override
  String get adminBackToUsers => 'Torna a Usuaris';

  @override
  String get adminSaveProfile => 'Desa el perfil';

  @override
  String get adminDeleteUser => 'Suprimeix l\'usuari';

  @override
  String get admin => 'Admin';

  @override
  String get adminFullAccessWarning =>
      'Els administradors tenen accés complet al servidor. Concediu amb precaució.';

  @override
  String get administrator => 'Administrador';

  @override
  String get adminHiddenUser => 'Usuari ocult';

  @override
  String get disabled => 'Desactivat';

  @override
  String get adminAllowMediaPlayback => 'Permet la reproducció multimèdia';

  @override
  String get adminAllowAudioTranscoding =>
      'Permet la transcodificació d\'àudio';

  @override
  String get adminAllowVideoTranscoding =>
      'Permet la transcodificació de vídeo';

  @override
  String get adminAllowRemuxing => 'Permet el remuxatge';

  @override
  String get adminForceRemoteTranscoding =>
      'Força la transcodificació de la font remota';

  @override
  String get adminAllowContentDeletion => 'Permet la supressió de contingut';

  @override
  String get adminAllowContentDownloading => 'Permet la baixada de contingut';

  @override
  String get adminAllowPublicSharing => 'Permet la compartició pública';

  @override
  String get adminAllowRemoteControl =>
      'Permetre el control remot d\'altres usuaris';

  @override
  String get adminAllowSharedDeviceControl =>
      'Permet el control compartit del dispositiu';

  @override
  String get adminAllowRemoteAccess => 'Permet l\'accés remot';

  @override
  String get adminRemoteBitrateLimit =>
      'Límit de bitrate del client remot (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Deixeu buit sense límit';

  @override
  String get adminMaxActiveSessions => 'Màxim de sessions actives';

  @override
  String get adminAllowLiveTvAccess =>
      'Permet l\'accés a la televisió en directe';

  @override
  String get adminAllowLiveTvManagement => 'Permet la gestió de TV en directe';

  @override
  String get adminAllowCollectionManagement =>
      'Permetre la gestió de la col·lecció';

  @override
  String get adminAllowSubtitleManagement => 'Permet la gestió de subtítols';

  @override
  String get adminAllowLyricManagement => 'Permetre la gestió de les lletres';

  @override
  String get adminSavePermissions => 'Desa els permisos';

  @override
  String get adminEnableAllLibraryAccess =>
      'Habilita l\'accés a totes les biblioteques';

  @override
  String get adminSaveAccess => 'Desa l\'accés';

  @override
  String get adminChangePassword => 'Canvia la contrasenya';

  @override
  String get adminNewPassword => 'Contrasenya nova';

  @override
  String get adminConfirmPassword => 'Confirmeu la contrasenya';

  @override
  String get adminSetPassword => 'Estableix la contrasenya';

  @override
  String get adminResetPassword => 'Restableix la contrasenya';

  @override
  String get adminPasswordReset => 'Restableix la contrasenya';

  @override
  String get adminPasswordUpdated => 'Contrasenya actualitzada';

  @override
  String get adminUserSettings => 'Configuració d\'usuari';

  @override
  String get adminLibraryAccess => 'Accés a la Biblioteca';

  @override
  String get adminDeviceAndChannelAccess => 'Accés al dispositiu i canal';

  @override
  String get adminEnableAllDevices => 'Activa l\'accés a tots els dispositius';

  @override
  String get adminEnableAllChannels => 'Activa l\'accés a tots els canals';

  @override
  String get adminParentalControl => 'Control parental';

  @override
  String get adminMaxParentalRating => 'Classificació parental màxima permesa';

  @override
  String get adminMaxParentalRatingHint =>
      'El contingut amb una classificació superior s\'amagarà a aquest usuari.';

  @override
  String get adminParentalRatingNone => 'Cap';

  @override
  String get adminBlockUnratedItems =>
      'Bloqueja els elements sense classificació o amb classificació no reconeguda';

  @override
  String get adminUnratedBook => 'Llibres';

  @override
  String get adminUnratedChannelContent => 'Canals';

  @override
  String get adminUnratedLiveTvChannel => 'TV en directe';

  @override
  String get adminUnratedMovie => 'Pel·lícules';

  @override
  String get adminUnratedMusic => 'Música';

  @override
  String get adminUnratedTrailer => 'Tràilers';

  @override
  String get adminUnratedSeries => 'Sèries';

  @override
  String get adminAccessSchedules => 'Horaris d\'accés';

  @override
  String get adminAccessSchedulesHint =>
      'Permet l\'accés només durant els horaris programats a continuació. Si no s\'ha definit cap horari, l\'accés es permet tot el dia.';

  @override
  String get adminAddSchedule => 'Afegeix un horari';

  @override
  String get adminScheduleDay => 'Dia';

  @override
  String get adminScheduleStart => 'Inici';

  @override
  String get adminScheduleEnd => 'Fi';

  @override
  String get adminDayEveryday => 'Cada dia';

  @override
  String get adminDayWeekday => 'Dia laborable';

  @override
  String get adminDayWeekend => 'Cap de setmana';

  @override
  String get adminDaySunday => 'Diumenge';

  @override
  String get adminDayMonday => 'Dilluns';

  @override
  String get adminDayTuesday => 'Dimarts';

  @override
  String get adminDayWednesday => 'Dimecres';

  @override
  String get adminDayThursday => 'Dijous';

  @override
  String get adminDayFriday => 'Divendres';

  @override
  String get adminDaySaturday => 'Dissabte';

  @override
  String get adminAllowedTags => 'Etiquetes permeses';

  @override
  String get adminAllowedTagsHint =>
      'Només es mostra el contingut amb aquestes etiquetes. Deixa-ho buit per permetre-ho tot.';

  @override
  String get adminBlockedTags => 'Etiquetes bloquejades';

  @override
  String get adminBlockedTagsHint =>
      'El contingut amb aquestes etiquetes s\'amaga a aquest usuari.';

  @override
  String get adminAddTag => 'Afegeix una etiqueta';

  @override
  String get adminEnabledDevices => 'Dispositius activats';

  @override
  String get adminEnabledChannels => 'Canals activats';

  @override
  String get adminAuthProvider => 'Proveïdor d\'autenticació';

  @override
  String get adminPasswordResetProvider =>
      'Proveïdor de restabliment de contrasenya';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Màxim d\'intents d\'inici de sessió fallits abans del bloqueig';

  @override
  String get adminLoginAttemptsHint =>
      'Estableix-ho a 0 per al valor predeterminat, o a -1 per desactivar el bloqueig.';

  @override
  String get adminSyncPlayAccess => 'Accés a SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin => 'Permet crear grups i unir-s\'hi';

  @override
  String get adminSyncPlayJoin => 'Permet unir-se a grups';

  @override
  String get adminSyncPlayNone => 'Sense accés';

  @override
  String get adminContentDeletionFolders =>
      'Permet la supressió de contingut de';

  @override
  String get adminResetPasswordWarning =>
      'Això eliminarà la contrasenya. L\'usuari podrà iniciar sessió sense contrasenya.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'El servidor ha retornat HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Esteu segur que voleu suprimir $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'S\'ha suprimit l\'usuari \"$name\"';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'No s\'ha pogut suprimir l\'usuari: $error';
  }

  @override
  String get adminCreateApiKey => 'Crea una clau d\'API';

  @override
  String get adminAppName => 'Nom de l\'aplicació';

  @override
  String get adminApiKeyCreated => 'S\'ha creat la clau de l\'API';

  @override
  String get adminApiKeyCreatedNoToken =>
      'La clau s\'ha creat correctament. El servidor no ha retornat el testimoni. Comproveu les claus de l\'API del servidor.';

  @override
  String get adminKeyCopied => 'S\'ha copiat la clau al porta-retalls';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'No s\'ha pogut crear la clau: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Falta el testimoni de clau a la resposta del servidor';

  @override
  String get adminRevokeApiKey => 'Revoca la clau de l\'API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Voleu revocar la clau per a $name?';
  }

  @override
  String get adminApiKeyRevoked => 'S\'ha revocat la clau de l\'API';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'No s\'ha pogut revocar la clau: $error';
  }

  @override
  String get adminApiKeysLoadFailed =>
      'No s\'han pogut carregar les claus de l\'API';

  @override
  String get adminApiKeysTitle => 'Claus API';

  @override
  String get adminCreateKey => 'Crea clau';

  @override
  String get adminNoApiKeys => 'No s\'han trobat claus API';

  @override
  String get adminUnknownApp => 'Aplicació desconeguda';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nCreat: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Crea una còpia de seguretat';

  @override
  String get adminBackupInclude =>
      'Tria què vols incloure a la còpia de seguretat.';

  @override
  String get adminBackupDatabase => 'Base de dades';

  @override
  String get adminBackupDatabaseAlways => 'Sempre inclosa';

  @override
  String get adminBackupMetadata => 'Metadades';

  @override
  String get adminBackupSubtitles => 'Subtítols';

  @override
  String get adminBackupTrickplay => 'Imatges de trickplay';

  @override
  String get adminCreatingBackup => 'S\'està creant una còpia de seguretat...';

  @override
  String get adminBackupCreated => 'Còpia de seguretat creada correctament';

  @override
  String adminBackupCreateFailed(String error) {
    return 'No s\'ha pogut crear una còpia de seguretat: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Falta la ruta de còpia de seguretat a la resposta del servidor';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'No s\'ha pogut carregar el manifest: $error';
  }

  @override
  String get adminConfirmRestore => 'Confirmeu la restauració';

  @override
  String get adminRestoringBackup =>
      'S\'està restaurant la còpia de seguretat...';

  @override
  String adminRestoreFailed(String error) {
    return 'No s\'ha pogut restaurar la còpia de seguretat: $error';
  }

  @override
  String get adminBackupsLoadFailed =>
      'No s\'han pogut carregar les còpies de seguretat';

  @override
  String get adminCreateBackup => 'Crea una còpia de seguretat';

  @override
  String get adminNoBackups => 'No s\'han trobat còpies de seguretat';

  @override
  String get adminViewDetails => 'Veure detalls';

  @override
  String get restore => 'Restaurar';

  @override
  String get adminLogsLoadFailed =>
      'No s\'han pogut carregar els registres del servidor';

  @override
  String get adminNoLogFiles => 'No s\'han trobat fitxers de registre';

  @override
  String get adminLogCopied => 'S\'ha copiat el registre al porta-retalls';

  @override
  String get adminSaveLogFile => 'Desa el fitxer de registre';

  @override
  String adminSavedTo(String path) {
    return 'Desat a $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'No s\'ha pogut desar el fitxer: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'No s\'ha pogut carregar $fileName';
  }

  @override
  String get adminSearchInLog => 'Cerca al registre';

  @override
  String get adminNoMatchingLines => 'No hi ha línies coincidents';

  @override
  String adminTasksLoadFailed(String error) {
    return 'No s\'han pogut carregar les tasques: $error';
  }

  @override
  String get adminNoScheduledTasks => 'No s\'han trobat tasques programades';

  @override
  String get adminNoTasksMatchFilter =>
      'Cap tasca coincideix amb el filtre actual';

  @override
  String adminTaskStartFailed(String error) {
    return 'No s\'ha pogut iniciar la tasca: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'No s\'ha pogut aturar la tasca: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'No s\'ha pogut carregar la tasca: $error';
  }

  @override
  String get adminRunNow => 'Corre ara';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'No s\'ha pogut eliminar l\'activador: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'No s\'ha pogut afegir l\'activador: $error';
  }

  @override
  String get adminLastExecution => 'Última Execució';

  @override
  String get adminTriggers => 'Disparadors';

  @override
  String get adminAddTrigger => 'Afegeix un disparador';

  @override
  String get adminNoTriggers => 'No s\'ha configurat cap activador';

  @override
  String get adminTriggerType => 'Tipus de disparador';

  @override
  String get adminTimeLimit => 'Límit de temps (opcional)';

  @override
  String get adminNoLimit => 'Sense límit';

  @override
  String adminHours(String hours) {
    return '$hours hora(es)';
  }

  @override
  String get adminDayOfWeek => 'Dia de la setmana';

  @override
  String get adminSearchPlugins => 'Cerca connectors...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'No s\'ha pogut canviar el connector: $error';
  }

  @override
  String get adminUninstallPlugin => 'Desinstal·leu el connector';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Esteu segur que voleu desinstal·lar \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'No s\'ha pogut desinstal·lar el connector: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'No s\'ha pogut instal·lar el paquet: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'No s\'ha pogut instal·lar l\'actualització: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'No s\'han pogut carregar els connectors: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Cap connector coincideix amb la vostra cerca';

  @override
  String get adminNoPluginsInstalled => 'No hi ha connectors instal·lats';

  @override
  String adminInstallUpdate(String version) {
    return 'Instal·la l\'actualització (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'No s\'ha pogut carregar el catàleg: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'No hi ha cap paquet que coincideixi amb la vostra cerca';

  @override
  String get adminNoPackagesAvailable => 'No hi ha paquets disponibles';

  @override
  String get adminExperimentalIntegration => 'Integració experimental';

  @override
  String get adminExperimentalWarning =>
      'La integració de la configuració del connector encara és experimental. És possible que algunes pàgines de configuració no es mostrin correctament.';

  @override
  String get continueAction => 'Continua';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" s\'eliminarà després de reiniciar el servidor';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'No s\'ha pogut desinstal·lar: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'S\'està actualitzant \"$name\" a v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'No es pot obrir la configuració: falta el testimoni d\'autenticació.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'No s\'ha pogut carregar el connector: $error';
  }

  @override
  String get adminPluginNotFound => 'No s\'ha trobat el connector';

  @override
  String adminPluginVersion(String version) {
    return 'Versió $version';
  }

  @override
  String get adminEnablePlugin => 'Activa el connector';

  @override
  String get adminPluginSettingsPage => 'Pàgina de configuració del connector';

  @override
  String get adminRevisionHistory => 'Historial de revisions';

  @override
  String get adminNoChangelog => 'No hi ha registre de canvis disponible.';

  @override
  String get adminRemoveRepository => 'Elimina el repositori';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Esteu segur que voleu eliminar \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'No s\'han pogut desar els dipòsits: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'No s\'han pogut carregar els dipòsits: $error';
  }

  @override
  String get adminRepositoryNameHint => 'p. ex. Jellyfin Estable';

  @override
  String get adminRepositoryUrl => 'URL del repositori';

  @override
  String get adminAddEntry => 'Afegeix una entrada';

  @override
  String get adminInvalidUrl => 'URL no vàlid';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'No es pot carregar la configuració del connector: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'No s\'ha pogut obrir $uri';
  }

  @override
  String get adminOpenInBrowser => 'Obre al navegador';

  @override
  String get adminOpenExternally => 'Obrir a l\'exterior';

  @override
  String get adminGeneralSettings => 'Configuració general';

  @override
  String get adminServerName => 'Nom del servidor';

  @override
  String get adminPreferredMetadataCountry => 'País de metadades preferit';

  @override
  String get adminCachePath => 'Camí de la memòria cau';

  @override
  String get adminMetadataPath => 'Camí de metadades';

  @override
  String get adminLibraryScanConcurrency =>
      'Concurrència d\'exploració de biblioteques';

  @override
  String get adminParallelImageEncodingLimit =>
      'Límit de codificació d\'imatges paral·leles';

  @override
  String get adminSlowResponseThreshold => 'Llindar de resposta lenta (ms)';

  @override
  String get adminBrandingSaved => 'S\'ha desat la configuració de la marca';

  @override
  String get adminBrandingLoadFailed =>
      'No s\'ha pogut carregar la configuració de marca';

  @override
  String get adminLoginDisclaimer =>
      'Exempció de responsabilitat d\'inici de sessió';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML que es mostra a sota del formulari d\'inici de sessió';

  @override
  String get adminCustomCss => 'CSS personalitzat';

  @override
  String get adminCustomCssHint =>
      'CSS personalitzat aplicat a la interfície web';

  @override
  String get adminEnableSplashScreen => 'Activa la pantalla de presentació';

  @override
  String get adminStreamingSaved =>
      'S\'ha desat la configuració de reproducció en temps real';

  @override
  String get adminStreamingLoadFailed =>
      'No s\'ha pogut carregar la configuració de transmissió';

  @override
  String get adminStreamingDescription =>
      'Estableix límits globals de velocitat de bits de transmissió per a connexions remotes.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Límit de velocitat de bits del client remot (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Deixeu buit o 0 per il·limitat';

  @override
  String get adminPlaybackSaved => 'S\'ha desat la configuració de reproducció';

  @override
  String get adminPlaybackLoadFailed =>
      'No s\'ha pogut carregar la configuració de reproducció';

  @override
  String get adminPlaybackTranscoding => 'Reproducció / Transcodificació';

  @override
  String get adminHardwareAcceleration => 'Acceleració de maquinari';

  @override
  String get adminVaapiDevice => 'Dispositiu VA-API';

  @override
  String get adminEnableHardwareEncoding =>
      'Activa la codificació de maquinari';

  @override
  String get adminEnableHardwareDecoding =>
      'Activa la descodificació de maquinari per a:';

  @override
  String get adminEncodingThreads => 'Codificació de fils';

  @override
  String get adminAutomatic => '0 = automàtic';

  @override
  String get adminTranscodingTempPath => 'Ruta temporal de transcodificació';

  @override
  String get adminEnableFallbackFont => 'Activa el tipus de lletra alternatiu';

  @override
  String get adminFallbackFontPath => 'Ruta de la font alternativa';

  @override
  String get adminAllowSegmentDeletion => 'Permet la supressió de segments';

  @override
  String get adminSegmentKeepSeconds => 'Manteniment del segment (segons)';

  @override
  String get adminThrottleBuffering => 'Amortiment de l\'accelerador';

  @override
  String get adminTrickplaySaved => 'S\'ha desat la configuració de Trickplay';

  @override
  String get adminTrickplayLoadFailed =>
      'No s\'ha pogut carregar la configuració de Trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Activa l\'acceleració de maquinari';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Activa l\'extracció només de fotogrames clau';

  @override
  String get adminKeyFrameSubtitle => 'Més ràpid però amb menor precisió';

  @override
  String get adminScanBehavior => 'Comportament d\'escaneig';

  @override
  String get adminProcessPriority => 'Prioritat del procés';

  @override
  String get adminImageSettings => 'Configuració de la imatge';

  @override
  String get adminIntervalMs => 'Interval (ms)';

  @override
  String get adminCaptureFrameSubtitle =>
      'Amb quina freqüència capturar fotogrames';

  @override
  String get adminWidthResolutions => 'Resolucions d\'amplada';

  @override
  String get adminTileWidth => 'Amplada de rajoles';

  @override
  String get adminTileHeight => 'Alçada de rajoles';

  @override
  String get adminQualitySubtitle =>
      'Valors més baixos = millor qualitat, fitxers més grans';

  @override
  String get adminProcessThreads => 'Processar fils';

  @override
  String get adminResumeSaved => 'Reprèn la configuració desada';

  @override
  String get adminResumeLoadFailed =>
      'No s\'ha pogut carregar la configuració del currículum';

  @override
  String get adminResumeDescription =>
      'Configureu quan s\'ha de marcar el contingut com a reproduït parcialment o totalment.';

  @override
  String get adminMinResumePercentage => 'Percentatge mínim de currículum';

  @override
  String get adminMinResumeSubtitle =>
      'El contingut s\'ha de reproduir més enllà d\'aquest percentatge per desar el progrés';

  @override
  String get adminMaxResumePercentage => 'Percentatge màxim de currículum';

  @override
  String get adminMaxResumeSubtitle =>
      'El contingut es considera que s\'ha reproduït completament després d\'aquest percentatge';

  @override
  String get adminMinResumeDuration => 'Durada mínima del currículum (segons)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Els elements més curts que aquest no es poden reprendre';

  @override
  String get audiobooks => 'Audiollibres';

  @override
  String get adminMinAudiobookResume =>
      'Percentatge mínim de currículum d\'audiollibre';

  @override
  String get adminMaxAudiobookResume =>
      'Percentatge màxim de currículum d\'audiollibres';

  @override
  String get adminNetworkingSaved =>
      'S\'ha desat la configuració de la xarxa. És possible que sigui necessari un reinici del servidor.';

  @override
  String get adminNetworkingLoadFailed =>
      'No s\'ha pogut carregar la configuració de xarxa';

  @override
  String get adminNetworkingWarning =>
      'Els canvis a la configuració de la xarxa poden requerir un reinici del servidor.';

  @override
  String get adminEnableRemoteAccess => 'Activa l\'accés remot';

  @override
  String get ports => 'Ports';

  @override
  String get adminHttpPort => 'Port HTTP';

  @override
  String get adminHttpsPort => 'Port HTTPS';

  @override
  String get adminPublicHttpsPort => 'Port HTTPS públic';

  @override
  String get adminBaseUrl => 'URL base';

  @override
  String get adminBaseUrlHint => 'p. ex. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Activa HTTPS';

  @override
  String get adminLocalNetwork => 'Xarxa local';

  @override
  String get adminLocalNetworkAddresses => 'Adreces de xarxa local';

  @override
  String get adminKnownProxies => 'Proxies coneguts';

  @override
  String get adminRemoteIpFilter => 'Filtre IP remot';

  @override
  String get adminRemoteIpFilterEntries => 'Filtre IP remot';

  @override
  String get adminCertificatePath => 'Ruta del certificat';

  @override
  String get whitelist => 'Llista blanca';

  @override
  String get blacklist => 'Llista negra';

  @override
  String get notSet => 'No configurat';

  @override
  String get adminMetadataSaved => 'Metadades desades';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'No s\'han pogut carregar les metadades: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'No s\'han pogut desar les metadades: $error';
  }

  @override
  String get adminRefreshMetadata => 'Actualitza les metadades';

  @override
  String get recursive => 'Recursiu';

  @override
  String get adminReplaceAllMetadata => 'Substituïu totes les metadades';

  @override
  String get adminReplaceAllImages => 'Substituïu totes les imatges';

  @override
  String get adminMetadataRefreshRequested =>
      'S\'ha sol·licitat l\'actualització de metadades';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'No s\'han pogut actualitzar les metadades: $error';
  }

  @override
  String get adminNoRemoteMatches => 'No s\'han trobat coincidències remotes';

  @override
  String get adminRemoteResults => 'Resultats a distància';

  @override
  String get adminRemoteMetadataApplied => 'S\'han aplicat metadades remotes';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'La cerca remota ha fallat: $error';
  }

  @override
  String get adminUpdateContentType => 'Actualitza el tipus de contingut';

  @override
  String get adminContentType => 'Tipus de contingut';

  @override
  String get adminContentTypeUpdated =>
      'S\'ha actualitzat el tipus de contingut';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'No s\'ha pogut actualitzar el tipus de contingut: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'No s\'ha pogut carregar l\'editor de metadades';

  @override
  String get adminNoPeopleEntries => 'No hi ha entrades de persones';

  @override
  String get adminNoExternalIds =>
      'No hi ha cap identificació externa disponible';

  @override
  String adminImageUpdated(String imageType) {
    return 'S\'ha actualitzat la imatge $imageType';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'No s\'ha pogut baixar la imatge: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Format d\'imatge no compatible';

  @override
  String get adminImageReadFailed =>
      'No s\'ha pogut llegir la imatge seleccionada';

  @override
  String adminImageUploaded(String imageType) {
    return 'S\'ha penjat la imatge $imageType';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'No s\'ha pogut carregar la imatge: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Suprimeix la imatge $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'S\'ha suprimit la imatge $imageType';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'No s\'ha pogut suprimir la imatge: $error';
  }

  @override
  String get adminAllProviders => 'Tots els proveïdors';

  @override
  String get adminNoRemoteImages => 'No s\'han trobat imatges remotes';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Ha fallat el descobriment del sintonitzador: $error';
  }

  @override
  String get adminAddTuner => 'Afegeix un sintonitzador';

  @override
  String get adminEditTuner => 'Edita el sintonitzador';

  @override
  String get adminTunerTypeM3u => 'Sintonitzador M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Fitxer o URL';

  @override
  String get adminTunerIpAddress => 'Adreça IP del sintonitzador';

  @override
  String get adminTunerFriendlyName => 'Nom descriptiu';

  @override
  String get adminTunerUserAgent => 'Agent d\'usuari';

  @override
  String get adminTunerCount => 'Límit de connexions simultànies';

  @override
  String get adminTunerCountHelp =>
      'Nombre màxim de fluxos que permet el sintonitzador alhora. Estableix-ho a 0 per il·limitat.';

  @override
  String get adminTunerFallbackBitrate =>
      'Taxa de bits màxima de transmissió alternativa';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Importa només els canals preferits';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Permet la transcodificació per maquinari';

  @override
  String get adminTunerAllowFmp4 =>
      'Permet el contenidor de transcodificació fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Permet compartir fluxos';

  @override
  String get adminTunerEnableStreamLooping => 'Activa la repetició de fluxos';

  @override
  String get adminTunerIgnoreDts => 'Ignora DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Llegeix l\'entrada a la velocitat de fotogrames nativa';

  @override
  String get adminEditProvider => 'Edita el proveïdor';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Fitxer o URL';

  @override
  String get adminXmltvMoviePrefix => 'Prefix de pel·lícula';

  @override
  String get adminXmltvMovieCategories => 'Categories de pel·lícules';

  @override
  String get adminXmltvCategoriesHelp =>
      'Separa les categories amb una barra vertical.';

  @override
  String get adminXmltvKidsCategories => 'Categories infantils';

  @override
  String get adminXmltvNewsCategories => 'Categories de notícies';

  @override
  String get adminXmltvSportsCategories => 'Categories d\'esports';

  @override
  String get adminSdUsername => 'Nom d\'usuari';

  @override
  String get adminSdPassword => 'Contrasenya';

  @override
  String get adminSdCountry => 'País';

  @override
  String get adminSdCountrySelect => 'Selecciona un país';

  @override
  String get adminSdPostalCode => 'Codi postal';

  @override
  String get adminSdGetListings => 'Obtén la programació';

  @override
  String get adminSdListings => 'Programació';

  @override
  String get adminEnableAllTuners => 'Activa tots els sintonitzadors';

  @override
  String get adminTunerType => 'Tipus de sintonitzador';

  @override
  String get adminTunerAdded => 'S\'ha afegit el sintonitzador';

  @override
  String adminTunerAddFailed(String error) {
    return 'No s\'ha pogut afegir el sintonitzador: $error';
  }

  @override
  String get adminAddGuideProvider => 'Afegeix un proveïdor de guia';

  @override
  String get adminProviderType => 'Tipus de proveïdor';

  @override
  String get adminProviderAdded => 'S\'ha afegit el proveïdor';

  @override
  String adminProviderAddFailed(String error) {
    return 'No s\'ha pogut afegir el proveïdor: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'No s\'ha pogut eliminar el sintonitzador: $error';
  }

  @override
  String get adminTunerResetRequested =>
      'S\'ha sol·licitat el restabliment del sintonitzador';

  @override
  String adminTunerResetFailed(String error) {
    return 'No s\'ha pogut restablir el sintonitzador: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Aquest tipus de sintonitzador no admet el restabliment.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'No s\'ha pogut eliminar el proveïdor: $error';
  }

  @override
  String get adminRecordingSettings => 'Configuració de gravació';

  @override
  String get adminPrePadding => 'Encoixinat previ (minuts)';

  @override
  String get adminPostPadding => 'Post-encoixinat (minuts)';

  @override
  String get adminRecordingPath => 'Ruta de gravació';

  @override
  String get adminSeriesRecordingPath => 'Ruta d\'enregistrament de la sèrie';

  @override
  String get adminMovieRecordingPath => 'Camí d\'enregistrament de pel·lícules';

  @override
  String get adminGuideDays => 'Dies de dades de la guia';

  @override
  String get adminGuideDaysAuto => 'Automàtic';

  @override
  String adminGuideDaysValue(int days) {
    return '$days dies';
  }

  @override
  String get adminRecordingPostProcessor =>
      'Camí de l\'aplicació de postprocessament';

  @override
  String get adminRecordingPostProcessorArgs => 'Arguments del postprocessador';

  @override
  String get adminSaveRecordingNfo =>
      'Desa les metadades NFO dels enregistraments';

  @override
  String get adminSaveRecordingImages =>
      'Desa les imatges dels enregistraments';

  @override
  String get adminLiveTvSectionTiming => 'Temporització';

  @override
  String get adminLiveTvSectionPaths => 'Camins d\'enregistrament';

  @override
  String get adminLiveTvSectionPostProcessing => 'Postprocessament';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Dades de la guia: $value';
  }

  @override
  String get adminRecordingSettingsSaved =>
      'S\'ha guardat la configuració de gravació';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'No s\'ha pogut desar la configuració: $error';
  }

  @override
  String get adminSetChannelMappings => 'Estableix mapes de canals';

  @override
  String get adminMappingJson => 'Mapeig JSON';

  @override
  String get adminMappingJsonHint => 'Exemple: mapes de càrrega útil JSON';

  @override
  String get adminChannelMappingsUpdated => 'Mapes de canals actualitzats';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'No s\'han pogut actualitzar els mapes: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'No s\'ha pogut carregar l\'administració de TV en directe';

  @override
  String get adminTunerDevices => 'Dispositius sintonitzadors';

  @override
  String get adminNoTunerHosts =>
      'No s\'ha configurat cap host de sintonitzador';

  @override
  String get adminGuideProviders => 'Proveïdors de guies';

  @override
  String get adminRefreshGuideData => 'Actualitza les dades de la guia';

  @override
  String get adminGuideRefreshStarted =>
      'S\'ha iniciat l\'actualització de les dades de la guia';

  @override
  String get adminGuideRefreshUnavailable =>
      'La tasca d\'actualització de la guia no està disponible en aquest servidor.';

  @override
  String get adminAddProvider => 'Afegeix un proveïdor';

  @override
  String get adminNoListingProviders =>
      'No s\'ha configurat cap proveïdor de llista';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Camí d\'enregistrament: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Camí de la sèrie: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Farciment previ: $minutes min';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Encoixinat posterior: $minutes min';
  }

  @override
  String get adminTunerDiscovery => 'Descobriment del sintonitzador';

  @override
  String get adminChannelMappings => 'Mapes de canals';

  @override
  String get adminNoDiscoveredTuners =>
      'Encara no s\'han trobat sintonitzadors';

  @override
  String get adminSettingsSaved => 'S\'ha desat la configuració';

  @override
  String get adminBackupsNotAvailable =>
      'Les còpies de seguretat no estan disponibles en aquesta compilació del servidor.';

  @override
  String get adminRestoreWarning1 =>
      'La restauració substituirà TOTES les dades actuals del servidor per les dades de còpia de seguretat.';

  @override
  String get adminRestoreWarning2 =>
      'La configuració actual del servidor, els usuaris i les dades de la biblioteca se sobreescriuran.';

  @override
  String get adminRestoreWarning3 =>
      'El servidor es reiniciarà després de la restauració.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Voleu restaurar la còpia de seguretat $name ara?';
  }

  @override
  String get adminRestoreRequested =>
      'S\'ha sol·licitat la restauració. El reinici del servidor pot desconnectar aquesta sessió.';

  @override
  String get adminBackupsTitle => 'Còpies de seguretat';

  @override
  String get adminUnknownDate => 'Data desconeguda';

  @override
  String get adminUnnamedBackup => 'Còpia de seguretat sense nom';

  @override
  String get adminLiveTvNotAvailable =>
      'L\'administració de TV en directe no està disponible en aquesta compilació de servidor.';

  @override
  String get adminLiveTvTitle => 'Administració de TV en directe';

  @override
  String get adminApply => 'Aplica';

  @override
  String get adminNotSet => 'No configurat';

  @override
  String get adminReset => 'Restableix';

  @override
  String get adminLogsTitle => 'Registres del servidor';

  @override
  String get adminLogsNewestFirst => 'El més nou primer';

  @override
  String get adminLogsOldestFirst => 'El més vell primer';

  @override
  String get adminLogsJustNow => 'Just ara';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'Fa ${minutes}m';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'Fa ${hours}h';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'Fa ${days}d';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'No s\'ha pogut carregar $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count coincideixen';
  }

  @override
  String get adminLogViewerNoMatches => 'No hi ha línies coincidents';

  @override
  String get adminMetadataEditorTitle => 'Editor de metadades';

  @override
  String get adminMetadataIdentify => 'Identifica';

  @override
  String get adminMetadataType => 'Tipus';

  @override
  String get adminMetadataDetails => 'Detalls';

  @override
  String get adminMetadataExternalIds => 'Identificadors externs';

  @override
  String get adminMetadataImages => 'Imatges';

  @override
  String get adminMetadataFieldTitle => 'Títol';

  @override
  String get adminMetadataFieldSortTitle => 'Ordena el títol';

  @override
  String get adminMetadataFieldOriginalTitle => 'Títol original';

  @override
  String get adminMetadataFieldPremiereDate => 'Data d\'estrena (AAAA-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Data de finalització (AAAA-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Any de producció';

  @override
  String get adminMetadataFieldOfficialRating => 'Classificació oficial';

  @override
  String get adminMetadataFieldCommunityRating => 'Valoració de la comunitat';

  @override
  String get adminMetadataFieldCriticRating => 'Valoració de la crítica';

  @override
  String get adminMetadataFieldCustomRating => 'Puntuació personalitzada';

  @override
  String get adminMetadataFieldTagline => 'Eslogan';

  @override
  String get adminMetadataFieldOverview => 'Visió general';

  @override
  String get adminMetadataFieldDisplayOrder => 'Ordre de visualització';

  @override
  String get adminMetadataDisplayOrderAired => 'Emès';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Data d\'emissió original';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolut';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digital';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Arc argumental';

  @override
  String get adminMetadataDisplayOrderProduction => 'Producció';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternatiu';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regional';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'DVD alternatiu';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Data de modificació';

  @override
  String get adminMetadataDisplayOrderSortName => 'Ordenar per nom';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Data de publicació';

  @override
  String get adminMetadataSettings => 'Configuració de metadades';

  @override
  String get adminMetadataDownloadLanguage => 'Idioma de descàrrega preferit';

  @override
  String get adminMetadataCountryRegion => 'País/Regió';

  @override
  String get adminMetadataInheritHelp =>
      'Deixa-ho com a Predeterminat per heretar la configuració d\'un element principal o de la configuració predeterminada del servidor.';

  @override
  String get adminMetadataField3DFormat => 'Format 3D';

  @override
  String get adminMetadataPersonKindUnknown => 'Desconegut';

  @override
  String get adminMetadataPersonKindActor => 'Actor';

  @override
  String get adminMetadataPersonKindDirector => 'Director';

  @override
  String get adminMetadataPersonKindComposer => 'Compositor';

  @override
  String get adminMetadataPersonKindWriter => 'Escriptor';

  @override
  String get adminMetadataPersonKindGuestStar => 'Estrella convidada';

  @override
  String get adminMetadataPersonKindProducer => 'Productor';

  @override
  String get adminMetadataPersonKindConductor => 'Director d\'orquestra';

  @override
  String get adminMetadataPersonKindLyricist => 'Lletrista';

  @override
  String get adminMetadataPersonKindArranger => 'Arranjador';

  @override
  String get adminMetadataPersonKindEngineer => 'Enginyer';

  @override
  String get adminMetadataPersonKindMixer => 'Mesclador';

  @override
  String get adminMetadataPersonKindRemixer => 'Remesclador';

  @override
  String get adminMetadataPersonKindCreator => 'Creador';

  @override
  String get adminMetadataPersonKindArtist => 'Artista';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Artista d\'àlbum';

  @override
  String get adminMetadataPersonKindAuthor => 'Autor';

  @override
  String get adminMetadataPersonKindIllustrator => 'Il·lustrador';

  @override
  String get adminMetadataPersonKindPenciller => 'Dibuixant';

  @override
  String get adminMetadataPersonKindInker => 'Entintador';

  @override
  String get adminMetadataPersonKindColorist => 'Colorista';

  @override
  String get adminMetadataPersonKindLetterer => 'Rotulista';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Artista de portada';

  @override
  String get adminMetadataPersonKindEditor => 'Editor';

  @override
  String get adminMetadataPersonKindTranslator => 'Traductor';

  @override
  String get adminMetadataPersonKindNarrator => 'Narrador';

  @override
  String get adminMetadataAirDays => 'Dies d\'emissió';

  @override
  String get adminMetadataLockItem =>
      'Bloqueja aquest element per evitar futurs canvis de metadades';

  @override
  String get adminMetadataEnabledFields => 'Camps habilitats';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Desselecciona un camp per bloquejar-lo i evitar que les seves dades siguin modificades.';

  @override
  String get adminMetadataLockFieldName => 'Nom';

  @override
  String get adminMetadataLockFieldOverview => 'Resum';

  @override
  String get adminMetadataLockFieldGenres => 'Gèneres';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Qualificació parental';

  @override
  String get adminMetadataLockFieldCast => 'Persones';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Ubicacions de producció';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Lloc de naixement';

  @override
  String get adminMetadataLockFieldRuntime => 'Duració';

  @override
  String get adminMetadataLockFieldStudios => 'Estudis';

  @override
  String get adminMetadataLockFieldTags => 'Etiquetes';

  @override
  String get adminMetadataGenres => 'Gèneres';

  @override
  String get adminMetadataTags => 'Etiquetes';

  @override
  String get adminMetadataStudios => 'Estudis';

  @override
  String get adminMetadataPeople => 'Gent';

  @override
  String get adminMetadataAddGenre => 'Afegeix gènere';

  @override
  String get adminMetadataAddTag => 'Afegeix una etiqueta';

  @override
  String get adminMetadataAddStudio => 'Afegeix estudi';

  @override
  String get adminMetadataAddPerson => 'Afegeix una persona';

  @override
  String get adminMetadataEditPerson => 'Edita la persona';

  @override
  String get adminMetadataRole => 'Rol';

  @override
  String get adminMetadataImagePrimary => 'primària';

  @override
  String get adminMetadataImageBackdrop => 'Teló de fons';

  @override
  String get adminMetadataImageLogo => 'Logotip';

  @override
  String get adminMetadataImageBanner => 'Bandera';

  @override
  String get adminMetadataImageThumb => 'Miniatura';

  @override
  String get adminMetadataRecursive => 'Recursiu';

  @override
  String get adminMetadataProvider => 'Proveïdor';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'S\'ha actualitzat la imatge $imageType';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'S\'ha penjat la imatge $imageType';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'S\'ha suprimit la imatge $imageType';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'No s\'ha pogut baixar la imatge: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'No s\'ha pogut llegir la imatge seleccionada';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'No s\'ha pogut carregar la imatge: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Suprimeix la imatge $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Això elimina la imatge actual de l\'element.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'No s\'ha pogut suprimir la imatge: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Trieu la imatge $imageType';
  }

  @override
  String get adminMetadataUpload => 'Carrega';

  @override
  String get adminMetadataUpdate => 'Actualització';

  @override
  String get adminMetadataRemoteImage => 'Imatge remota';

  @override
  String get adminPluginsInstalled => 'Instal·lat';

  @override
  String get adminPluginsCatalog => 'Catàleg';

  @override
  String get adminPluginsActive => 'Actius';

  @override
  String get adminPluginsRestart => 'Reinicieu';

  @override
  String get adminPluginsRestartRequired => 'Cal reiniciar';

  @override
  String get adminPluginsNoSearchResults =>
      'Cap connector coincideix amb la vostra cerca';

  @override
  String get adminPluginsNoneInstalled => 'No hi ha connectors instal·lats';

  @override
  String get adminPluginsNoneActive => 'Cap plugin actiu';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Cap plugin requereix un reinici del servidor';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Actualització disponible: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Actualització disponible';

  @override
  String get adminPluginsPendingRemoval =>
      'Pendent d\'eliminació després del reinici';

  @override
  String get adminPluginsChangesPending => 'Canvis pendents de reinici';

  @override
  String get adminPluginsEnable => 'Activa';

  @override
  String get adminPluginsDisable => 'Desactivar';

  @override
  String get adminPluginsInstallUpdate => 'Instal·leu l\'actualització';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Instal·la l\'actualització (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'No hi ha cap paquet que coincideixi amb la vostra cerca';

  @override
  String get adminPluginsCatalogEmpty => 'No hi ha paquets disponibles';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" s\'està instal·lant...';
  }

  @override
  String get adminPluginDetailExperimental => 'Integració experimental';

  @override
  String get adminPluginDetailExperimentalContent =>
      'La integració de la configuració del connector encara és experimental. És possible que alguns camps o dissenys encara no es representin correctament.';

  @override
  String get adminPluginDetailToggle404 =>
      'No s\'ha pogut canviar el connector. El servidor no ha pogut trobar aquesta versió del connector. Prova d\'actualitzar els connectors i, a continuació, torna-ho a provar.';

  @override
  String get adminPluginDetailToggleDioError =>
      'No s\'ha pogut canviar el connector. Si us plau, comproveu els registres del servidor per obtenir més informació.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Configuració';
  }

  @override
  String get adminPluginDetailDetails => 'Detalls';

  @override
  String get adminPluginDetailDeveloper => 'Desenvolupador';

  @override
  String get adminPluginDetailRepository => 'Repositori';

  @override
  String get adminPluginDetailBundled => 'Empaquetat';

  @override
  String get adminPluginDetailEnablePlugin => 'Activa el connector';

  @override
  String get adminPluginDetailRestartRequired =>
      'Cal reiniciar el servidor perquè els canvis tinguin efecte.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Aquest connector s\'eliminarà després de reiniciar el servidor.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Aquest connector ha funcionat malament i és possible que no funcioni correctament.';

  @override
  String get adminPluginDetailNotSupported =>
      'Aquest connector no és compatible amb la versió actual del servidor.';

  @override
  String get adminPluginDetailSuperseded =>
      'Aquest connector ha estat substituït per una versió més recent.';

  @override
  String adminReposLoadFailed(String error) {
    return 'No s\'han pogut carregar els dipòsits: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Elimina el repositori';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Esteu segur que voleu eliminar \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Elimina';

  @override
  String adminReposSaveFailed(String error) {
    return 'No s\'han pogut desar els dipòsits: $error';
  }

  @override
  String get adminReposEmpty => 'No s\'ha configurat cap repositori';

  @override
  String get adminReposEmptySubtitle =>
      'Afegiu un repositori per explorar els connectors disponibles';

  @override
  String get adminReposUnnamed => '(sense nom)';

  @override
  String get adminReposEditTitle => 'Edita el repositori';

  @override
  String get adminReposAddTitle => 'Afegeix un repositori';

  @override
  String get adminReposUrl => 'URL del repositori';

  @override
  String get adminReposNameHint => 'p. ex. Jellyfin Estable';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL no vàlid';

  @override
  String get adminGeneralSettingsTitle => 'Configuració general';

  @override
  String get adminGeneralMetadataLanguage => 'Idioma de metadades preferit';

  @override
  String get adminGeneralMetadataLanguageHint => 'p. ex. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'País de metadades preferit';

  @override
  String get adminGeneralMetadataCountryHint => 'p. ex. EUA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Concurrència d\'exploració de biblioteques';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Límit de codificació d\'imatges paral·leles';

  @override
  String get adminUnknownError => 'Error desconegut';

  @override
  String get adminBrowse => 'Navega';

  @override
  String get adminCloseBrowser => 'Tanca el navegador';

  @override
  String get adminNetworkingTitle => 'Treball en xarxa';

  @override
  String get adminNetworkingRestartWarning =>
      'Els canvis a la configuració de la xarxa poden requerir un reinici del servidor.';

  @override
  String get adminNetworkingRemoteAccess => 'Activa l\'accés remot';

  @override
  String get adminNetworkingPorts => 'Ports';

  @override
  String get adminNetworkingHttpPort => 'Port HTTP';

  @override
  String get adminNetworkingHttpsPort => 'Port HTTPS';

  @override
  String get adminNetworkingEnableHttps => 'Activa HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Xarxa local';

  @override
  String get adminNetworkingLocalAddresses => 'Adreces de xarxa local';

  @override
  String get adminNetworkingAddressHint => 'p. ex. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Proxies coneguts';

  @override
  String get adminNetworkingProxyHint => 'p. ex. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Llista blanca';

  @override
  String get adminNetworkingBlacklist => 'Llista negra';

  @override
  String get adminNetworkingAddEntry => 'Afegeix una entrada';

  @override
  String get adminBrandingTitle => 'Marca';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Exempció de responsabilitat d\'inici de sessió';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML que es mostra a sota del formulari d\'inici de sessió';

  @override
  String get adminBrandingCustomCss => 'CSS personalitzat';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS personalitzat aplicat a la interfície web';

  @override
  String get adminBrandingEnableSplash => 'Activa la pantalla de presentació';

  @override
  String get adminBrandingSplashUpload => 'Carrega una imatge';

  @override
  String get adminBrandingSplashUploaded =>
      'S\'ha actualitzat la pantalla de presentació';

  @override
  String get adminBrandingSplashUploadFailed =>
      'No s\'ha pogut carregar la pantalla de presentació';

  @override
  String get adminBrandingSplashDeleted =>
      'S\'ha eliminat la pantalla de presentació';

  @override
  String get adminBrandingNoSplash =>
      'Cap pantalla de presentació personalitzada';

  @override
  String get adminPlaybackHwAccel => 'Acceleració de maquinari';

  @override
  String get adminPlaybackHwAccelLabel => 'Acceleració de maquinari';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'Activa la codificació de maquinari';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Activa la descodificació de maquinari per a:';

  @override
  String get adminPlaybackQsvDevice => 'Dispositiu QSV';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Activa el descodificador NVDEC millorat';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Prefereix el descodificador per maquinari natiu del sistema';

  @override
  String get adminPlaybackColorDepth =>
      'Profunditat de color de la descodificació per maquinari';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Descodificació HEVC de 10 bits';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Descodificació VP9 de 10 bits';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'Descodificació HEVC RExt de 8/10 bits';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'Descodificació HEVC RExt de 12 bits';

  @override
  String get adminPlaybackHwEncodingSection => 'Codificació per maquinari';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Permet la codificació HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Permet la codificació AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Activa el codificador H.264 de baix consum d\'Intel';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Activa el codificador HEVC de baix consum d\'Intel';

  @override
  String get adminPlaybackToneMapping => 'Mapatge de tons';

  @override
  String get adminPlaybackEnableTonemapping => 'Activa el mapatge de tons';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Activa el mapatge de tons VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Activa el mapatge de tons de VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Algorisme de mapatge de tons';

  @override
  String get adminPlaybackTonemappingMode => 'Mode de mapatge de tons';

  @override
  String get adminPlaybackTonemappingRange => 'Interval de mapatge de tons';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Dessaturació del mapatge de tons';

  @override
  String get adminPlaybackTonemappingPeak => 'Pic del mapatge de tons';

  @override
  String get adminPlaybackTonemappingParam => 'Paràmetre del mapatge de tons';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Brillantor del mapatge de tons VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Contrast del mapatge de tons VPP';

  @override
  String get adminPlaybackPresetsQuality => 'Predefinits i qualitat';

  @override
  String get adminPlaybackEncoderPreset => 'Predefinit del codificador';

  @override
  String get adminPlaybackH264Crf => 'CRF de codificació H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF de codificació H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Mètode de desentrellaçat';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Duplica la velocitat de fotogrames en desentrellaçar';

  @override
  String get adminPlaybackAudioSection => 'Àudio';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'Activa la codificació d\'àudio VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Amplificació del downmix d\'àudio';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algorisme de downmix a estèreo';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Mida màxima de la cua de multiplexació';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Codificació';

  @override
  String get adminPlaybackEncodingThreads => 'Codificació de fils';

  @override
  String get adminPlaybackFallbackFont =>
      'Activa el tipus de lletra alternatiu';

  @override
  String get adminPlaybackFallbackFontPath => 'Ruta de la font alternativa';

  @override
  String get adminPlaybackStreaming => 'Transmissió en continu';

  @override
  String get adminResumeVideo => 'Vídeo';

  @override
  String get adminResumeAudiobooks => 'Audiollibres';

  @override
  String get adminResumeMinAudiobookPct =>
      'Percentatge mínim de currículum d\'audiollibre';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Percentatge màxim de currículum d\'audiollibres';

  @override
  String get adminStreamingBitrateLimit =>
      'Límit de velocitat de bits del client remot (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'Deixeu buit o 0 per il·limitat';

  @override
  String get adminTrickplayHwAccel => 'Activa l\'acceleració de maquinari';

  @override
  String get adminTrickplayHwEncoding => 'Activa la codificació de maquinari';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Activa l\'extracció només de fotogrames clau';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Més ràpid però amb menor precisió';

  @override
  String get adminTrickplayNonBlocking => 'Sense bloqueig';

  @override
  String get adminTrickplayBlocking => 'Bloqueig';

  @override
  String get adminTrickplayPriorityHigh => 'Alt';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Per sobre del normal';

  @override
  String get adminTrickplayPriorityNormal => 'Normal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Per sota de la normalitat';

  @override
  String get adminTrickplayPriorityIdle => 'Inactiu';

  @override
  String get adminTrickplayImageSettings => 'Configuració de la imatge';

  @override
  String get adminTrickplayInterval => 'Interval (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Amb quina freqüència capturar fotogrames';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Amplades de píxels separades per comes (p. ex., 320)';

  @override
  String get adminTrickplayQuality => 'Qualitat';

  @override
  String get adminTrickplayQScale => 'Escala de qualitat';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Valors més baixos = millor qualitat, fitxers més grans';

  @override
  String get adminTrickplayJpegQuality => 'Qualitat JPEG';

  @override
  String get adminTrickplayProcessing => 'Tramitació';

  @override
  String get adminTasksEmpty => 'No s\'han trobat tasques programades';

  @override
  String get adminTasksNoFilterMatch =>
      'Cap tasca coincideix amb el filtre actual';

  @override
  String get adminTaskCancelling => 'S\'està cancel·lant...';

  @override
  String get adminTaskRunning => 'Córrer...';

  @override
  String get adminTaskNeverRun => 'No córrer mai';

  @override
  String get adminTaskStop => 'Atura';

  @override
  String get adminRunningTasks => 'Tasques en execució';

  @override
  String get adminTaskRun => 'Corre';

  @override
  String get adminTaskDetailLastExecution => 'Última Execució';

  @override
  String get adminTaskDetailStarted => 'Començat';

  @override
  String get adminTaskDetailEnded => 'S\'ha acabat';

  @override
  String get adminTaskDetailDuration => 'Durada';

  @override
  String get adminTaskDetailErrorLabel => 'Error:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Cada dia a $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Cada $day a $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Cada $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'A l\'inici de l\'aplicació';

  @override
  String get adminTaskTriggerTypeDaily => 'Diàriament';

  @override
  String get adminTaskTriggerTypeWeekly => 'Setmanalment';

  @override
  String get adminTaskTriggerTypeInterval => 'En un interval';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interval';

  @override
  String get adminTaskTriggerEveryHour => 'Cada hora';

  @override
  String get adminTaskTriggerEvery6Hours => 'Cada 6 hores';

  @override
  String get adminTaskTriggerEvery12Hours => 'Cada 12 hores';

  @override
  String get adminTaskTriggerEvery24Hours => 'Cada 24 hores';

  @override
  String get adminTaskTriggerEvery2Days => 'Cada 2 dies';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hores',
      one: '1 hora',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Temps';

  @override
  String get adminTaskTriggerNoLimit => 'Sense límit';

  @override
  String get adminActivityJustNow => 'Just ara';

  @override
  String get adminActivityLastHour => 'Última hora';

  @override
  String get adminActivityToday => 'Avui';

  @override
  String get adminActivityYesterday => 'Ahir';

  @override
  String get adminActivityOlder => 'Més vell';

  @override
  String adminActivityDaysAgo(int days) {
    return 'Fa ${days}d';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'Fa ${hours}h';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'Fa ${minutes}m';
  }

  @override
  String get adminActivityNow => 'ara';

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
      'Configura la generació d\'imatges Trickplay per a les miniatures de previsualització de cerca.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Port HTTPS públic';

  @override
  String get adminNetworkingBaseUrl => 'URL base';

  @override
  String get adminNetworkingBaseUrlHint => 'p. ex. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Port HTTP públic';

  @override
  String get adminNetworkingRequireHttps => 'Exigeix HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Redirigeix totes les sol·licituds remotes a HTTPS. No té cap efecte si el servidor no té un certificat vàlid.';

  @override
  String get adminNetworkingCertPassword => 'Contrasenya del certificat';

  @override
  String get adminNetworkingIpSettings => 'Configuració d\'IP';

  @override
  String get adminNetworkingEnableIpv4 => 'Activa IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Activa IPv6';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Activa l\'assignació automàtica de ports';

  @override
  String get adminNetworkingLocalSubnets => 'Xarxes LAN';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Llista d\'adreces IP o subxarxes CIDR, separades per comes o salts de línia, que es consideren de la xarxa local.';

  @override
  String get adminNetworkingPublishedUris => 'URI publicats del servidor';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Assigna una subxarxa o adreça a una URL publicada, p. ex. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Ruta del certificat';

  @override
  String get adminNetworkingRemoteIpFilter => 'Filtre IP remot';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Filtre IP remot';

  @override
  String get adminPlaybackVaapiDevice => 'Dispositiu VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = automàtic';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Ruta temporal de transcodificació';

  @override
  String get adminPlaybackSegmentDeletion => 'Permet la supressió de segments';

  @override
  String get adminPlaybackSegmentKeep => 'Manteniment del segment (segons)';

  @override
  String get adminPlaybackThrottleBuffering => 'Amortiment de l\'accelerador';

  @override
  String get adminPlaybackThrottleDelay => 'Retard de limitació (segons)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Permet l\'extracció de subtítols sobre la marxa';

  @override
  String get adminResumeMinPct => 'Percentatge mínim de currículum';

  @override
  String get adminResumeMinPctSubtitle =>
      'El contingut s\'ha de reproduir més enllà d\'aquest percentatge per desar el progrés';

  @override
  String get adminResumeMaxPct => 'Percentatge màxim de currículum';

  @override
  String get adminResumeMaxPctSubtitle =>
      'El contingut es considera que s\'ha reproduït completament després d\'aquest percentatge';

  @override
  String get adminResumeMinDuration => 'Durada mínima del currículum (segons)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Els elements més curts que aquest no es poden reprendre';

  @override
  String get adminTrickplayScanBehavior => 'Comportament d\'escaneig';

  @override
  String get adminTrickplayProcessPriority => 'Prioritat del procés';

  @override
  String get adminTrickplayTileWidth => 'Amplada de rajoles';

  @override
  String get adminTrickplayTileHeight => 'Alçada de rajoles';

  @override
  String get adminTrickplayProcessThreads => 'Processar fils';

  @override
  String get adminTrickplayWidthResolutions => 'Resolucions d\'amplada';

  @override
  String get adminMetadataDefault => 'Per defecte';

  @override
  String get adminMetadataContentTypeUpdated =>
      'S\'ha actualitzat el tipus de contingut';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'No s\'ha pogut actualitzar el tipus de contingut: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Llindar de resposta lenta (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Activa els avisos de resposta lenta';

  @override
  String get adminGeneralQuickConnect => 'Activa Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Servidor';

  @override
  String get adminGeneralSectionMetadata => 'Metadades';

  @override
  String get adminGeneralSectionPaths => 'Camins';

  @override
  String get adminGeneralSectionPerformance => 'Rendiment';

  @override
  String get adminGeneralCachePath => 'Camí de la memòria cau';

  @override
  String get adminGeneralMetadataPath => 'Camí de metadades';

  @override
  String get adminGeneralServerName => 'Nom del servidor';

  @override
  String get adminGeneralDisplayLanguage => 'Idioma de visualització preferit';

  @override
  String get adminSettingsLoadFailed =>
      'No s\'ha pogut carregar la configuració';

  @override
  String get adminDiscover => 'Descobreix';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'No s\'han pogut actualitzar els mapes: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Límit de temps: $duration';
  }

  @override
  String get folders => 'Carpetes';

  @override
  String get libraries => 'Biblioteques';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay desactivat';

  @override
  String get syncPlayDisabledMessage =>
      'Activeu SyncPlay a Configuració per utilitzar la reproducció sincronitzada.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Servidor no compatible';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay requereix un servidor Jellyfin. El servidor actual no ho admet.';

  @override
  String get syncPlayGroupFallbackName => 'Grup SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'Grup SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# participants',
      one: '# participant',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignora l\'espera';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'No mantingueu el grup aixecat mentre aquest dispositiu es guarda a la memòria intermèdia';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Continueu localment sense esperar membres lents';

  @override
  String get syncPlayRepeat => 'Repetiu';

  @override
  String get syncPlayRepeatOne => 'Un';

  @override
  String get syncPlayShuffleModeShuffled => 'Remenat';

  @override
  String get syncPlayShuffleModeSorted => 'Ordenat';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Sincronitza la cua de reproducció actual';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Substituïu la cua del grup pel que es reprodueix localment';

  @override
  String get syncPlayLeaveGroup => 'Abandonar el grup';

  @override
  String get syncPlayGroupQueue => 'Cua de grup';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Element $index';
  }

  @override
  String get syncPlayPlayNow => 'Reprodueix';

  @override
  String get syncPlayCreateNewGroup => 'Crea un grup nou';

  @override
  String get syncPlayGroupName => 'Nom del grup';

  @override
  String get syncPlayDefaultGroupName => 'El meu grup de SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Crear grup';

  @override
  String get syncPlayAvailableGroups => 'Grups disponibles';

  @override
  String get syncPlayNoGroupsAvailable => 'No hi ha grups disponibles';

  @override
  String get syncPlayJoinGroupQuestion => 'Vols unir-te al grup de SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Unir-se a un grup de SyncPlay pot substituir la vostra cua de reproducció actual. Continuar?';

  @override
  String get syncPlayJoin => 'Uneix-te';

  @override
  String get syncPlayStateIdle => 'Inactiu';

  @override
  String get syncPlayStateWaiting => 'Esperant';

  @override
  String get syncPlayStatePaused => 'En pausa';

  @override
  String get syncPlayStatePlaying => 'Reproduint';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName s\'ha unit al grup SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName va sortir del grup SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Accés a SyncPlay denegat';

  @override
  String get syncPlayAccessDeniedMessage =>
      'No teniu accés a un o més elements d\'aquest grup de SyncPlay. Demaneu al propietari del grup que verifiqui els permisos de la biblioteca o escolliu una cua diferent.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'S\'està sincronitzant la reproducció amb $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'La cerca per veu no està disponible.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Aquest vídeo no s\'ha iniciat';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Aquest vídeo Dolby Vision no s\'ha iniciat en aquest dispositiu. Vols tornar-ho a provar amb una versió adaptada a aquest dispositiu?';

  @override
  String get retryWithTranscode => 'Reprodueix la versió compatible';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision no compatible';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Aquest dispositiu no pot mostrar Dolby Vision directament. Reprodueix-lo en HDR10 o reprodueix una versió adaptada a aquest dispositiu.';

  @override
  String get rememberMyChoice => 'Recordeu la meva elecció';

  @override
  String get playHdr10Fallback => 'Reprodueix HDR10 alternativa';

  @override
  String get requestTranscode => 'Reprodueix la versió compatible';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# files descobertes',
      one: '# fila descoberta',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Veure-ho tot';

  @override
  String get noItems => 'No hi ha articles';

  @override
  String get switchUser => 'Canvia d\'usuari';

  @override
  String get remoteControl => 'Control remot';

  @override
  String get mediaBarLoading => 'S\'està carregant la barra multimèdia...';

  @override
  String get mediaBarError => 'La barra multimèdia no s\'ha pogut carregar';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Connectat a Internet, però el servidor actual no està disponible.';

  @override
  String get offlineNoInternet =>
      'Estàs fora de línia. Només el contingut descarregat està disponible.';

  @override
  String get offlineFileNotAvailable => 'Fitxer no disponible';

  @override
  String get offlineSwitchServer => 'Canvia de servidor';

  @override
  String get offlineSavedMedia => 'Mitjans desats';

  @override
  String get offlineBannerTitle => 'No tens connexió';

  @override
  String get offlineBannerSubtitle => 'Es mostren les teves descàrregues';

  @override
  String get offlineBannerAction => 'Descàrregues';

  @override
  String get serverUnreachableBannerTitle =>
      'No es pot connectar amb el teu servidor';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Es reprodueix des de les descàrregues fins que torni';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Reproducció remota';

  @override
  String castControlFailed(String error) {
    return 'El control de l\'emissió ha fallat: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Controls de $kind';
  }

  @override
  String get castDeviceVolume => 'Volum del dispositiu';

  @override
  String get castVolumeUnavailable => 'No disponible';

  @override
  String castStopKind(String kind) {
    return 'Atura $kind';
  }

  @override
  String get audioLabel => 'Àudio';

  @override
  String get subtitlesLabel => 'Subtítols';

  @override
  String get pinConfirmTitle => 'Confirmeu el PIN';

  @override
  String get pinSetTitle => 'Estableix el PIN';

  @override
  String get pinEnterTitle => 'Introduïu el PIN';

  @override
  String get pinReenterToConfirm =>
      'Torna a introduir el teu PIN per confirmar';

  @override
  String pinEnterNDigit(int length) {
    return 'Introduïu un PIN de $length';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Introduïu el vostre PIN de dígits $length';
  }

  @override
  String get pinIncorrect => 'PIN incorrecte';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'Els PIN no coincideixen';

  @override
  String get pinForgot => 'Heu oblidat el PIN?';

  @override
  String get pinClear => 'Neteja';

  @override
  String get pinBackspace => 'Retrocés';

  @override
  String get quickConnectAuthorized =>
      'S\'ha autoritzat la sol·licitud de Quick Connect.';

  @override
  String get quickConnectInvalidOrExpired =>
      'El codi de Quick Connect no és vàlid o ha caducat.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect no és compatible amb aquest servidor.';

  @override
  String get quickConnectAuthorizeFailed =>
      'No s\'ha pogut autoritzar el codi de Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect està desactivat en aquest servidor.';

  @override
  String get quickConnectForbidden =>
      'El vostre compte no pot autoritzar aquesta sol·licitud de Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'No s\'ha trobat el codi de Quick Connect. Proveu amb un codi nou.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect ha fallat: $message';
  }

  @override
  String get quickConnectEnterCode => 'Introduïu el codi';

  @override
  String get quickConnectAuthorize => 'Autoritzar';

  @override
  String remoteCommandFailed(String error) {
    return 'L\'ordre ha fallat: $error';
  }

  @override
  String get remoteControlTitle => 'Control remot';

  @override
  String get remoteFailedToLoadSessions =>
      'No s\'han pogut carregar les sessions';

  @override
  String get remoteNoSessions => 'Sense sessions controlables';

  @override
  String get remoteStartPlayback =>
      'Inicia la reproducció en un altre dispositiu';

  @override
  String get unknownUser => 'Desconegut';

  @override
  String get unknownItem => 'Desconegut';

  @override
  String get remoteNothingPlaying => 'No es reprodueix res en aquesta sessió';

  @override
  String get castingStarted =>
      'L\'emissió ha començat al dispositiu seleccionat';

  @override
  String castingFailed(String error) {
    return 'No s\'ha pogut començar a emetre: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices =>
      'No hi ha cap dispositiu de reproducció remota disponible.';

  @override
  String get noRemoteDevicesIos =>
      'No hi ha cap dispositiu de reproducció remota disponible.\n\nA iOS, és possible que els objectius d\'AirPlay no estiguin disponibles al simulador.';

  @override
  String get trackActionPlayNext => 'Reproduir a continuació';

  @override
  String get trackActionAddToQueue => 'Afegeix a la cua';

  @override
  String get trackActionAddToPlaylist => 'Afegeix a la llista de reproducció';

  @override
  String get trackActionCancelDownload => 'Cancel·la la descàrrega';

  @override
  String get trackActionDeleteFromPlaylist =>
      'Suprimeix de la llista de reproducció';

  @override
  String get trackActionMoveUp => 'Mou cap amunt';

  @override
  String get trackActionMoveDown => 'Mou cap avall';

  @override
  String get trackActionRemoveFromFavorites => 'Elimina dels preferits';

  @override
  String get trackActionAddToFavorites => 'Afegeix a Preferits';

  @override
  String get trackActionGoToAlbum => 'Vés a l\'àlbum';

  @override
  String get trackActionGoToArtist => 'Vés a Artista';

  @override
  String trackActionDownloading(String name) {
    return 'S\'està baixant $name...';
  }

  @override
  String get trackActionDeletedFile => 'S\'ha suprimit el fitxer descarregat';

  @override
  String get trackActionDeleteFileFailed =>
      'No s\'ha pogut suprimir el fitxer baixat';

  @override
  String get shuffleBy => 'Barrejar per';

  @override
  String get shuffleSelectLibrary => 'Seleccioneu Biblioteca';

  @override
  String get shuffleSelectGenre => 'Seleccioneu Gènere';

  @override
  String get shuffleLibrary => 'Biblioteca';

  @override
  String get shuffleGenre => 'Gènere';

  @override
  String get shuffleNoLibraries =>
      'No hi ha biblioteques compatibles disponibles.';

  @override
  String get shuffleNoGenres =>
      'No s\'han trobat gèneres per a aquest mode aleatori.';

  @override
  String get posterDisplayTitle => 'Mostra';

  @override
  String get posterImageType => 'Tipus d\'imatge';

  @override
  String get imageTypePoster => 'Cartell';

  @override
  String get imageTypeThumbnail => 'Miniatura';

  @override
  String get imageTypeBanner => 'Bandera';

  @override
  String get playlistAddFailed =>
      'No s\'ha pogut afegir a la llista de reproducció';

  @override
  String get playlistCreateFailed =>
      'No s\'ha pogut crear la llista de reproducció';

  @override
  String get playlistNew => 'Nova llista de reproducció';

  @override
  String get playlistCreate => 'Crear';

  @override
  String get playlistCreateNew => 'Crea una nova llista de reproducció';

  @override
  String get playlistNoneFound => 'No s\'han trobat llistes de reproducció';

  @override
  String get addToPlaylist => 'Afegeix a la llista de reproducció';

  @override
  String get lyricsNotAvailable => 'No hi ha lletra disponible';

  @override
  String get upNext => 'A continuació';

  @override
  String get playNext => 'Reproduir a continuació';

  @override
  String get stillWatchingContent =>
      'La reproducció s\'ha posat en pausa. Encara estàs mirant?';

  @override
  String get stillWatchingStop => 'Atura';

  @override
  String get stillWatchingContinue => 'Continua';

  @override
  String skipSegment(String segment) {
    return 'Omet $segment';
  }

  @override
  String get liveTv => 'TV en directe';

  @override
  String get continueWatchingAndNextUp => 'Continueu mirant i a continuació';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'S\'està baixant $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'S\'està baixant $fileName';
  }

  @override
  String get nextEpisode => 'Següent episodi';

  @override
  String get moreFromThisSeason => 'Més d\'aquesta temporada';

  @override
  String get playerTooltipPlaybackSpeed => 'Velocitat de reproducció';

  @override
  String get playerTooltipCastControls => 'Controls d\'emissió';

  @override
  String get playerTooltipPlaybackQuality => 'Taxa de bits';

  @override
  String get playerTooltipEnterFullscreen => 'Entra a pantalla completa';

  @override
  String get playerTooltipExitFullscreen => 'Sortir de pantalla completa';

  @override
  String get playerTooltipFloatOnTop => 'Flota a sobre';

  @override
  String get playerTooltipExitFloatOnTop =>
      'Desactiva el flotador a la part superior';

  @override
  String get playerTooltipLockLandscape => 'Paisatge de bloqueig';

  @override
  String get playerTooltipUnlockOrientation => 'Permetre la rotació';

  @override
  String get playerTooltipPrevious => 'Anterior';

  @override
  String get playerTooltipSeekBack => 'Busca enrere';

  @override
  String get playerTooltipSeekForward => 'Busca endavant';

  @override
  String get contextMenuMarkWatched => 'Marca com a vist';

  @override
  String get contextMenuMarkUnwatched => 'Marca com a no observat';

  @override
  String get contextMenuAddToFavorites => 'Afegeix a Preferits';

  @override
  String get contextMenuRemoveFromFavorites => 'Elimina dels preferits';

  @override
  String get contextMenuGoToSeries => 'Vés a Sèrie';

  @override
  String get contextMenuHideFromContinueWatching => 'Amaga de Continuar mirant';

  @override
  String get contextMenuHideFromNextUp => 'Amaga d\'A continuació';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Afegeix a una col·lecció';

  @override
  String get settingsAdministrationSubtitle =>
      'Accediu al panell d\'administració del servidor';

  @override
  String get settingsAccountSecurity => 'Compte i seguretat';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Autenticació, codi PIN i controls parentals';

  @override
  String get settingsPersonalization => 'Personalització';

  @override
  String get settingsPersonalizationSubtitle =>
      'Tema, navegació, files d\'inici i visibilitat de la biblioteca';

  @override
  String get settingsDynamicContent => 'Contingut dinàmic';

  @override
  String get settingsDynamicContentSubtitle =>
      'Barra multimèdia i superposicions visuals';

  @override
  String get settingsPlaybackSyncplay => 'Reproducció i SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Configuració d\'àudio/vídeo, subtítols, descàrregues i controls de SyncPlay';

  @override
  String get settingsIntegrationsSubtitle =>
      'Sincronització de la configuració, Descobreix, puntuacions i molt més';

  @override
  String get settingsAboutSubtitle =>
      'Versió de l\'aplicació, informació legal i crèdits';

  @override
  String get settingsAuthenticationSection => 'Autenticació';

  @override
  String get settingsSortServersBy => 'Ordena servidors per';

  @override
  String get settingsLastUsed => 'Darrer ús';

  @override
  String get settingsAlphabetical => 'Alfabètic';

  @override
  String get settingsConnectionSection => 'CONNEXIÓ';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Permet els certificats autosignats';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Confia en els servidors que utilitzen certificats TLS autosignats o d\'una CA privada. Activa-ho només per als servidors que controlis. Això desactiva la validació de certificats per a totes les connexions.';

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
  String get settingsPrivacyAndSafetySection => 'PRIVACITAT I SEGURETAT';

  @override
  String get settingsBlockedRatings => 'Classificacions bloquejades';

  @override
  String get settingsGeneralStyle => 'Estil general';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Accents temàtics, fons i indicadors de visualització';

  @override
  String get settingsDetailsScreen => 'Pantalla de detalls';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Estil, desenfocament del fons i comportament de les pestanyes';

  @override
  String get settingsHomePage => 'Pàgina d\'inici';

  @override
  String get settingsHomePageSubtitle =>
      'Seccions, tipus d\'imatge, superposicions i previsualitzacions multimèdia';

  @override
  String get settingsLibrariesSubtitle =>
      'Visibilitat de la biblioteca, visualització de carpetes i comportament multiservidor';

  @override
  String get settingsTwentyFourHourClock => 'Rellotge de 24 hores';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Utilitzeu el format de 24 hores allà on es mostri el rellotge';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Mostra el botó de reproducció aleatòria a la barra de navegació';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Mostra el botó de gèneres a la barra de navegació';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Mostra el botó de preferits a la barra de navegació';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Mostra el botó de biblioteques a la barra de navegació';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Mostra el botó de Descobreix a la barra de navegació';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Mostra sempre les etiquetes de text a la barra de navegació superior';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Commuta la visibilitat de la pàgina d\'inici per biblioteca. Reinicieu Moon TV perquè els canvis tinguin efecte.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Barra multimèdia i visualitzacions prèvies locals';

  @override
  String get settingsVisualOverlays => 'Superposicions visuals';

  @override
  String get settingsSeasonalSurprise => 'Sorpresa de temporada';

  @override
  String get settingsMetadataAndRatings => 'Metadades i puntuacions';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase potencia les integracions del servidor, incloses fonts de qualificació addicionals, sol·licituds de Descobreix i preferències sincronitzades.';

  @override
  String get settingsOfflineDownloads => 'Descàrregues fora de línia';

  @override
  String get useNativeEmulator => 'Emulació nativa';

  @override
  String get useNativeEmulatorSubtitle =>
      'Juga a jocs amb nuclis natius en lloc del reproductor web d\'EmulatorJS';

  @override
  String get emulatorCores => 'Nuclis de l\'emulador';

  @override
  String get emulatorCoresSubtitle =>
      'Descargueu sistemes per jugar a jocs de manera nativa';

  @override
  String get emulatorCoresDescription =>
      'Tria quins sistemes vols instal·lar. Els nuclis els proporciona el projecte libretro i permeten que els jocs s’executin de manera nativa, en lloc de fer-ho dins d’una vista del navegador.';

  @override
  String get emulatorCoreDownloading => 'Descarregant';

  @override
  String get emulatorCoreUnavailable => 'No disponible per aquest dispositiu';

  @override
  String get emulatorCoreDownloadFailed =>
      'No s\'ha pogut descarregar el nucli. Verifica la connexió i torna-ho a provar.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Restabliu la configuració del $system als valors per defecte';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Configuració restablida als valors per defecte.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'No s\'ha pogut restablir la configuració. Verifiqueu la vostra connexió i torneu-ho a provar.';

  @override
  String get downloadedGames => 'Jocs descarregats';

  @override
  String get downloadedGamesSubtitle =>
      'Allibera espai ocupat pels fitxers del joc';

  @override
  String get downloadedGamesDescription =>
      'Els jocs es copien a aquest dispositiu abans d’executar-se. Elimina els que hagis acabat per alliberar espai. Les partides guardades es conserven al servidor i no s\'eliminen.';

  @override
  String get downloadedGamesEmpty =>
      'Encara no s\'ha descarregat cap joc en aquest dispositiu.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count jocs, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Elimina-ho tot';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Eliminar $title d\'aquest dispositiu? Es tornarà a descarregar la propera vegada que el juguis.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Eliminar tots els jocs descarregats d\'aquest dispositiu? Es tornaran a descarregar la propera vegada que els juguis.';

  @override
  String get settingsHigh => 'Alt';

  @override
  String get settingsLow => 'Baixa';

  @override
  String get settingsCustomPath => 'Camí personalitzat';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Introduïu el camí de la carpeta de descàrrega';

  @override
  String get settingsConcurrentDownloads => 'Descàrregues concurrents';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Nombre màxim d\'elements per descarregar alhora.';

  @override
  String get settingsAppInfo => 'INFORMACIÓ DE L\'APP';

  @override
  String get settingsJoinDiscord => 'Uneix-te a Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Xateja amb la comunitat';

  @override
  String get settingsJoinTheDiscord => 'Uneix-te al Discord';

  @override
  String get settingsSupportMoonfin => 'Suport Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle => 'Dona un cafè al desenvolupador';

  @override
  String get settingsLegal => 'LEGAL';

  @override
  String get settingsLicenses => 'Llicències';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Avisos de llicència de codi obert';

  @override
  String get settingsPrivacyPolicy => 'Política de privadesa';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Com Moon TV gestiona les vostres dades';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Comproveu si hi ha actualitzacions';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Comproveu l\'últim llançament de Moon TV';

  @override
  String get settingsPoweredByFlutter => 'Desenvolupat per Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# avisos de llicència',
      one: '# avís de llicència',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Barreja el filtre de tipus de contingut';

  @override
  String get settingsVideoPlaybackPreferences =>
      'Preferències de reproducció de vídeo';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Motor de vídeo bàsic i configuració de qualitat de transmissió';

  @override
  String get settingsAudioPreferences => 'Preferències d\'àudio';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Pistes d\'àudio, processament i opcions de transmissió';

  @override
  String get settingsAutomationAndQueue => 'Automatització i cua';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Reproducció i seqüenciació automàtica';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Qualitat de la baixada, límits d\'emmagatzematge i mida de la cua';

  @override
  String get settingsSyncplaySubtitle =>
      'Lògica de sincronització per a sessions de grup';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Característiques especialitzades del reproductor. Feu servir amb precaució, ja que algunes opcions poden causar problemes de reproducció';

  @override
  String get settingsSkipIntrosAndOutros => 'Ometeu introduccions i altres?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Compte enrere per els segments';

  @override
  String get settingsProgressBar => 'Barra de progrés';

  @override
  String get settingsTimer => 'Temporitzador';

  @override
  String get settingsBoth => 'Tots dos';

  @override
  String get settingsNone => 'Cap';

  @override
  String get settingsSkipButtonAutoHide =>
      'Amaga automàticament el botó per saltar';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Desactiva automàticament el botó per saltar l\'intro i l\'outro després de pocs segons.';

  @override
  String get settingsPromptUser => 'Usuari prompte';

  @override
  String get settingsSkip => 'Saltar';

  @override
  String get settingsDoNothing => 'No fer res';

  @override
  String get settingsMaxBitrateDescription =>
      'Limiteu la taxa de bits de transmissió. El contingut que la superi es convertirà per adaptar-s\'hi.';

  @override
  String get settingsMaxResolutionDescription =>
      'Limiteu la resolució màxima que demanarà el reproductor. El contingut amb més resolució es convertirà a aquesta resolució.';

  @override
  String get settingsPlayerZoomDescription =>
      'Com s\'ha d\'escalar el vídeo per adaptar-se a la pantalla.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Motor de reproducció (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Trieu el motor de reproducció predeterminat als dispositius Android TV. Els canvis s\'apliquen a la següent sessió de reproducció.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (recomanat)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (legat)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Alternativa';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Comportament dels títols Dolby Vision en dispositius sense descodificació Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Preguntar cada cop';

  @override
  String get settingsPreferHdr10Fallback => 'Preferiu la alternativa HDR10';

  @override
  String get settingsPreferServerTranscode => 'Prefereix una versió compatible';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Perfil 7 Direct Play';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Controla si els fluxos de capa de millora del perfil Dolby Vision 7 han de dirigir la reproducció.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Habilitat';

  @override
  String get settingsDisabledPreferTranscode => 'Desactivat';

  @override
  String get settingsResumeRewindDescription =>
      'Quan es reprèn la reproducció (des de Continuar mirant o des de la pàgina d\'un element multimèdia), quants segons s\'han de rebobinar?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Quan es reprèn la reproducció després de prémer el botó de pausa, quants segons s\'han de rebobinar?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Quants segons cal saltar enrere després de prémer el botó de rebobinar.';

  @override
  String get settingsOneSecond => '1 segon';

  @override
  String get settingsThreeSeconds => '3 segons';

  @override
  String get settingsFortyFiveSeconds => '45 segons';

  @override
  String get settingsSixtySeconds => '60 segons';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Quants segons cal saltar endavant després de prémer el botó d\'avançament ràpid.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 a descodificador extern';

  @override
  String get settingsCinemaMode => 'Mode cinema';

  @override
  String get settingsCinemaModeSubtitle =>
      'Reprodueix tràilers/prerolls abans d\'una funció principal';

  @override
  String get settingsCinemaModeEpisodes => 'Mode Cinema per a episodis';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'També reprodueix prerolls abans dels episodis de televisió';

  @override
  String get settingsNextUpDisplayDescription =>
      'Ampliat mostra una targeta completa amb il·lustració i descripció de l\'episodi. Minimal mostra una superposició de compte enrere compacta. Desactivat amaga completament el missatge.';

  @override
  String get settingsShort => 'Curta';

  @override
  String get settingsLong => 'Llarg';

  @override
  String get settingsVeryLong => 'Molt llarg';

  @override
  String get settingsVideoStartDelay => 'Retard d\'inici de vídeo';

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
  String get settingsLiveTvDirect => 'TV en directe';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Activa la reproducció directa per a la televisió en directe';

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
  String get settingsOpenGroups => 'Grups oberts';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Crea, uneix-te o gestiona grups de SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay habilitat';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Activa les funcions de visualització en grup';

  @override
  String get settingsSyncplayButton => 'Botó SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Mostra el botó SyncPlay a la barra de navegació';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Correcció avançada';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Activa la lògica de sincronització detallada';

  @override
  String get settingsSyncplaySyncCorrection => 'Correcció de sincronització';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Ajusta automàticament la reproducció per mantenir-se sincronitzat';

  @override
  String get settingsSyncplaySpeedToSync => 'Velocitat per sincronitzar';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Utilitzeu l\'ajust de velocitat de reproducció per sincronitzar';

  @override
  String get settingsSyncplaySkipToSync => 'Passeu a la sincronització';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Utilitzeu la cerca de sincronització';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Retard de velocitat mínima';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Retard de velocitat màxima';

  @override
  String get settingsSyncplaySpeedDuration => 'Velocitat Durada';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Retard mínim de salt';

  @override
  String get settingsSyncplayExtraOffset =>
      'Desplaçament addicional de SyncPlay';

  @override
  String get onNow => 'En Ara';

  @override
  String get collections => 'Col·leccions';

  @override
  String get lastPlayed => 'Última reproducció';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Novetats a $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Estrenes a $libraryName';
  }

  @override
  String get autoplayNextEpisode =>
      'Reprodueix automàticament el següent episodi';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Reprodueix automàticament el següent episodi quan estigui disponible.';

  @override
  String get skipSilenceTitle => 'Saltar el silenci';

  @override
  String get skipSilenceSubtitle =>
      'Omet automàticament els segments d\'àudio silenciosos quan el flux ho admet.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Permet efectes d\'àudio externs';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Permet que les aplicacions d\'equalitzador i efectes (per exemple, Wavelet) s\'adjuntin a les sessions de reproducció Media3.';

  @override
  String get disableTunnelingTitle => 'Desactiva el túnel';

  @override
  String get disableTunnelingSubtitle =>
      'Força la reproducció sense túnel. Útil en dispositius amb discontinuïtats d\'àudio/vídeo de túnel.';

  @override
  String get enableTunnelingTitle => 'Habilita tunneling';

  @override
  String get enableTunnelingSubtitle =>
      'Avançat. Envia àudio i vídeo a través d\'una ruta de maquinari acoblada. Desactivat per defecte perquè causa caigudes d\'àudio / vídeo en alguns dispositius.';

  @override
  String get mapDolbyVisionP7Title =>
      'Reprodueix el perfil 7 de Dolby Vision com a HDR10';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Omet la conversió al perfil 8 i converteix els fluxos del perfil Dolby Vision 7 a HEVC compatible amb HDR10. Utilitza-ho si els fluxos convertits es mostren incorrectament.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Utilitzeu estils de subtítols incrustats';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Apliqueu colors, tipus de lletra i posicionament incrustats a la pista de subtítols. Desactiva l\'ús de les teves preferències d\'estil de subtítols.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Utilitzeu mides de lletra de subtítols incrustades';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Apliqueu consells de mida de lletra incrustats a la pista de subtítols. Desactiveu l\'ús de la mida dels subtítols de les vostres preferències d\'estil.';

  @override
  String get showMediaDetailsOnLibraryPage =>
      'Mostra els detalls del contingut multimèdia';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Mostra els detalls de l\'item seleccionat a dalt la pàgina de Biblioteca.';

  @override
  String get hideBackdropsInLibraries =>
      'Amagar les imatges de fons mentre navegues?';

  @override
  String get useDetailedSubHeadings => 'Utilitzeu subtítols detallats';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Mostra una subfila detallada o mínima a les pàgines de la biblioteca.';

  @override
  String get savedThemesDeleteDialogTitle => 'Vols suprimir el tema desat?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Vols suprimir \"$themeName\" de la memòria cau d\'aquest dispositiu?';
  }

  @override
  String get themeStore => 'Botiga de temes';

  @override
  String get themeStoreSubtitle => 'Cerca i guarda temes de la comunitat';

  @override
  String get themeStoreDescription =>
      'Guarda un tema per a usarlo com els altres temes guardats.';

  @override
  String get themeStoreEmpty => 'No hi ha temes disponibles en aquest moment.';

  @override
  String get themeStoreLoadFailed =>
      'No s\'ha pogut carregar la botiga de temes. Verifica la teva conexió i intenta-ho de nou.';

  @override
  String get themeStoreSave => 'Desa';

  @override
  String get themeStoreSaveAndApply => 'Guardar i aplicar';

  @override
  String get themeStoreSaved => 'Guardat';

  @override
  String get themeStoreInvalidMessage => 'Aquest tema no s\'ha pogut carregar.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Guardat \"$themeName\".';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'S\'ha suprimit \"$themeName\" d\'aquest dispositiu.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'No s\'ha pogut suprimir \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Temes guardats';

  @override
  String get savedThemesDescription =>
      'Aquests són temes baixats del servidor actual. En suprimir-los, només s\'elimina aquesta còpia local.';

  @override
  String get savedThemesEmpty =>
      'No s\'ha trobat cap tema desat per a aquest servidor.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Actualment actiu';
  }

  @override
  String get savedThemesDeleteTooltip => 'Suprimeix el tema desat';

  @override
  String get savedThemesManageSubtitle =>
      'Gestiona els temes baixats en aquest dispositiu';

  @override
  String get themeEditor => 'Editor de temes';

  @override
  String get themeEditorSubtitle =>
      'Obriu l\'editor de temes Moonfin al vostre navegador';

  @override
  String get homeScreen => 'Pantalla d\'inici';

  @override
  String get bottomBar => 'Barra inferior';

  @override
  String get homeRowsStyleClassic => 'Clàssic';

  @override
  String get homeRowsStyleModern => 'Modern';

  @override
  String get homeRowsSection => 'Files d\'inici';

  @override
  String get homeRowDisplay => 'Visualització de les fileres d\'inici';

  @override
  String get homeRowSections => 'Seccions de les fileres d\'inici';

  @override
  String get homeRowToggles => 'Activació de les fileres d\'inici';

  @override
  String get homeRowTogglesSubtitle =>
      'Activa o desactiva les categories de files d\'inici basades en biblioteques';

  @override
  String get homeRowTogglesDescription =>
      'Activa els interruptors següents per mostrar les files a les seccions d\'inici.';

  @override
  String get rowsType => 'Tipus de files';

  @override
  String get rowsTypeDescription =>
      'El clàssic manté el tipus d\'imatge per fila i la superposició d\'informació. Modern utilitza files de retrat a fons.';

  @override
  String get sortOrder => 'Ordre de classificació';

  @override
  String get ascending => 'Ascendent';

  @override
  String get descending => 'Descendent';

  @override
  String get displayFavoritesRows => 'Mostra les files de preferits';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Mostra pel·lícules, sèries i altres files preferides a les seccions d\'inici.';

  @override
  String get favoritesRowSorting => 'Classificació de files de preferits';

  @override
  String get favoritesRowSortingDescription =>
      'Ordena les files de Preferits per data afegida, data de llançament, alfabèticament i molt més.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Ordena les files de favorits en ordre ascendent o descendent.';

  @override
  String get displayCollectionsRows => 'Mostra les files de les col·leccions';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Mostra les files de les col·leccions a les seccions d\'inici.';

  @override
  String get collectionsRowSorting => 'Classificació de files de col·leccions';

  @override
  String get collectionsRowSortingDescription =>
      'Ordena les files de les col·leccions per data afegida, data de llançament, alfabèticament i molt més.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Ordena les files de les col·leccions en ordre ascendent o descendent.';

  @override
  String get collectionsRowShowEpisodes => 'Mostra els episodis individuals';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expandir les sèries per mostrar cada episodi per separat.';

  @override
  String get displayGenresRows => 'Mostra les files de gèneres';

  @override
  String get displayGenresRowsSubtitle =>
      'Mostra les files de gèneres a les seccions d\'inici.';

  @override
  String get genresRowSorting => 'Classificació de files de gèneres';

  @override
  String get genresRowSortingDescription =>
      'Ordena les files de gèneres per data afegida, data de llançament, alfabèticament i molt més.';

  @override
  String get genresRowSortOrderDescription =>
      'Ordena les files de gèneres en ordre ascendent o descendent.';

  @override
  String get genresRowItems => 'Gèneres Elements de fila';

  @override
  String get genresRowItemsDescription =>
      'Mostra pel·lícules, sèries o totes dues a les files Gèneres.';

  @override
  String get displayStudiosRows => 'Mostra la fila de l\'estudi';

  @override
  String get displayStudiosRowsSubtitle =>
      'Mostra la fila de l\'estudi a les seccions d\'inici.';

  @override
  String get studiosRowSorting => 'Ordenació de files d\'estudi';

  @override
  String get studiosRowSortingDescription =>
      'Fila d\'estudi per nom, afegit recentment, i més.';

  @override
  String get studiosRowSortOrderDescription =>
      'Trieu l\'ordre de classificació ascendent o descendent.';

  @override
  String get selectStudiosToInclude => 'Selecciona estudis per incloure';

  @override
  String get selectStudiosToIncludeDescription =>
      'Seleccioneu quins estudis s\'han d\'incloure a la fila d\'inici.';

  @override
  String get selectAllStudios => 'Selecciona-ho tot';

  @override
  String get deselectAllStudios => 'Deselecciona-ho tot';

  @override
  String get tvStudiosFilter => 'Estudis de TV';

  @override
  String get movieStudiosFilter => 'Estudis de cinema';

  @override
  String get selectedStudiosFilter => 'Estudis seleccionats';

  @override
  String get unselectedStudiosFilter => 'Estudis no seleccionats';

  @override
  String get filtersHeader => 'Filtres';

  @override
  String get showHeader => 'Mostra';

  @override
  String get displayPlaylistsRows =>
      'Mostra les files de llistes de reproducció';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Mostra les files de llistes de reproducció a les seccions d\'inici.';

  @override
  String get playlistsRowSorting =>
      'Ordenació de les files de llistes de reproducció';

  @override
  String get playlistsRowSortingDescription =>
      'Ordena les files de llistes de reproducció per data d\'addició, data d\'estrena, alfabèticament i més.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Ordena les files de la llista de reproducció en ordre ascendent o descendent.';

  @override
  String get playlistsRowShowEpisodes => 'Mostrar els episodis individuals';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expandir les sèries per mostrar cada episodi per separat.';

  @override
  String get displayAudioRows => 'Mostra les files d\'àudio';

  @override
  String get displayAudioRowsSubtitle =>
      'Mostra les files d\'àudio a les seccions d\'inici.';

  @override
  String get audioRowsSorting => 'Ordenació de les files d\'àudio';

  @override
  String get audioRowsSortingDescription =>
      'Ordena les files d\'àudio per data d\'addició, data d\'estrena, alfabèticament i més.';

  @override
  String get audioRowsSortOrderDescription =>
      'Ordena les files d\'àudio en ordre ascendent o descendent.';

  @override
  String get audioPlaylists => 'Llistes de reproducció d\'àudio';

  @override
  String get appearance => 'Aparença';

  @override
  String get layout => 'Disposició';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Teclat';

  @override
  String get navButtons => 'Botons';

  @override
  String get rendering => 'Renderització';

  @override
  String get mpvConfiguration => 'Configuració d\'MPV';

  @override
  String get cardSize => 'Mida de la targeta';

  @override
  String get externalPlayerApp => 'Aplicació de reproductor extern';

  @override
  String get externalPlayerAppDescription =>
      'Defineix un reproductor extern per activar l\'opció de reproduir amb una pulsació llarga';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Mostra el selector d\'aplicacions quan s\'iniciï la reproducció.';

  @override
  String get loadingInstalledPlayers =>
      'S\'estan carregant els reproductors instal·lats...';

  @override
  String get connection => 'Connexió';

  @override
  String get audioTranscodeTarget => 'Destí de transcodificació d\'àudio';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Compatible amb aquest dispositiu';

  @override
  String get notSupportedOnThisDevice =>
      'No és compatible amb aquest dispositiu';

  @override
  String get mediaPlayerBehavior => 'Comportament del reproductor multimèdia';

  @override
  String get playbackEnhancements => 'Millores de reproducció';

  @override
  String get alwaysOn => 'Sempre encès.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Substituïu Skip Outro per Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Mostra la superposició Next Up en lloc del botó Salta Outro.';

  @override
  String get playerRouting => 'Encaminament del reproductor';

  @override
  String get preferSoftwareDecoders =>
      'Preferiu els descodificadors de programari';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Utilitzeu FFmpeg (àudio) i libgav1 (AV1) abans dels descodificadors de maquinari. Desactiveu-lo si es trenca el pas d\'àudio HDMI.';

  @override
  String get useExternalPlayer => 'Utilitzeu un reproductor extern';

  @override
  String get useExternalPlayerSubtitle =>
      'Obriu la reproducció de vídeo a l\'aplicació externa seleccionada a Android TV.';

  @override
  String get automaticQueuing => 'Cua automàtica';

  @override
  String get preferSdhSubtitles => 'Preferiu els subtítols SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Doneu prioritat a les pistes de subtítols SDH/CC quan feu la selecció automàtica.';

  @override
  String get webDiagnostics => 'Diagnòstic web';

  @override
  String get webDiagnosticsTitle => 'Moon TV Diagnòstic web';

  @override
  String get webDiagnosticsIntro =>
      'Utilitzeu aquesta pàgina per diagnosticar problemes de connectivitat del navegador (CORS, contingut mixt i configuració de descobriment).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'S\'ha detectat un error de contingut mixt';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'S\'ha detectat una fallada CORS/preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV ha detectat una pàgina HTTPS que intentava trucar a un URL de servidor HTTP. Els navegadors bloquegen aquesta sol·licitud abans que arribi al vostre servidor.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV ha detectat un error de sol·licitud a nivell de navegador que sol ser causat per la falta de capçaleres CORS o de comprovació prèvia al servidor multimèdia.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL de destinació: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detall: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Context d\'execució actual';

  @override
  String get webDiagnosticsOrigin => 'Origen';

  @override
  String get webDiagnosticsScheme => 'Esquema';

  @override
  String get webDiagnosticsPluginMode => 'Mode de connector';

  @override
  String get webDiagnosticsWebRtcScan => 'Escaneig WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL del servidor forçat';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL del servidor predeterminat';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'URL del servidor intermediari de descoberta';

  @override
  String get notConfigured => 'no configurat';

  @override
  String get webDiagnosticsMixedContent => 'Contingut mixt';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Aquesta pàgina es carrega mitjançant HTTPS, però un o més URL configurats són HTTP. Els navegadors impedeixen que les pàgines HTTPS cridin a les API HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Solució: doneu servei al vostre servidor multimèdia o punt final del servidor intermediari mitjançant HTTPS o carregueu Moon TV mitjançant HTTP només a xarxes locals de confiança.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'No s\'ha detectat cap configuració òbvia de contingut mixt des de la configuració actual del temps d\'execució.';

  @override
  String get webDiagnosticsCorsChecklist => 'Llista de verificació CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Permet l\'origen del navegador a Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Inclou Autorització, X-Emby-Autorització i X-Emby-Token a Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Exposa Content-Range i Accept-Ranges per a la transmissió i el comportament de recerca.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Retorna el 204 a les sol·licituds de vol previ a OPCIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Exemple de fragment de capçalera (estil nginx)';

  @override
  String get note => 'Nota';

  @override
  String get webDiagnosticsNonWebNote =>
      'Aquesta ruta de diagnòstic està pensada per a compilacions web. Si ho veieu en una altra plataforma, és possible que aquestes comprovacions no s\'apliquin.';

  @override
  String get backToServerSelect => 'Torna a la selecció del servidor';

  @override
  String get signOutAllUsers => 'Tanqueu la sessió de tots els usuaris';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'El permís del micròfon està denegat permanentment. Activeu-lo a la configuració del sistema.';

  @override
  String get voiceSearchPermissionRequired =>
      'Es requereix permís de micròfon per a la cerca per veu.';

  @override
  String get voiceSearchNoMatch => 'No ho vaig agafar. Torna-ho a provar.';

  @override
  String get voiceSearchNoSpeechDetected => 'No s\'ha detectat cap parla.';

  @override
  String get voiceSearchMicrophoneError => 'Error del micròfon.';

  @override
  String get voiceSearchNeedsInternet => 'La cerca per veu necessita Internet.';

  @override
  String get voiceSearchServiceBusy =>
      'El servei de veu està ocupat. Torna-ho a provar.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'El permís del micròfon està denegat permanentment.';

  @override
  String get microphonePermissionDenied =>
      'S\'ha denegat el permís del micròfon.';

  @override
  String get speechRecognitionUnavailable =>
      'El reconeixement de veu no està disponible en aquest dispositiu.';

  @override
  String get openIosRoutePicker => 'Obriu el selector de rutes d\'iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'El selector de rutes AirPlay no està disponible en aquest dispositiu.';

  @override
  String get videos => 'Vídeos';

  @override
  String get trailers => 'Tràilers';

  @override
  String get programs => 'Programes';

  @override
  String get songs => 'Cançons';

  @override
  String get photoAlbums => 'Àlbums de fotos';

  @override
  String get photos => 'Fotos';

  @override
  String get people => 'Gent';

  @override
  String get recentlyReleasedEpisodes => 'Episodis publicats recentment';

  @override
  String get watchAgain => 'Mira de nou';

  @override
  String get guestAppearances => 'Aparicions de convidats';

  @override
  String get appearancesSeerr => 'Aparicions';

  @override
  String get crewContributionsSeerr => 'Contribucions de l\'equip';

  @override
  String get watchWithGroup => 'Veure amb grup';

  @override
  String get errors => 'Errors';

  @override
  String get warnings => 'Avisos';

  @override
  String get disk => 'Disc';

  @override
  String get openInBrowser => 'Obre al navegador';

  @override
  String get embeddedBrowserNotAvailable =>
      'El navegador incrustat no està disponible en aquesta plataforma.';

  @override
  String get adminRestartServerConfirmation =>
      'Esteu segur que voleu reiniciar el servidor?';

  @override
  String get adminShutdownServerConfirmation =>
      'Esteu segur que voleu tancar el servidor? Haureu de reiniciar-lo manualment.';

  @override
  String get internal => 'Interna';

  @override
  String get idle => 'Inactiu';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'No s\'han trobat usuaris';

  @override
  String get adminNoUsersMatchSearch =>
      'Cap usuari coincideix amb la teva cerca';

  @override
  String get adminNoDevicesFound => 'No s\'ha trobat cap dispositiu';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Cap dispositiu coincideix amb els filtres actuals';

  @override
  String get passwordSet => 'Contrasenya establerta';

  @override
  String get noPasswordConfigured => 'No s\'ha configurat cap contrasenya';

  @override
  String get remoteAccess => 'Accés remot';

  @override
  String get localOnly => 'Només local';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'No s\'han pogut carregar les analítiques multimèdia';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Analítiques combinades a totes les biblioteques multimèdia.';

  @override
  String get analyticsTopArtists => 'Els millors artistes';

  @override
  String get analyticsTopAuthors => 'Autors principals';

  @override
  String get analyticsTopContributors => 'Col·laboradors principals';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biblioteques',
      one: '1 biblioteca',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Encara no hi ha cap total de mitjans indexats disponible per a aquesta selecció.';

  @override
  String get analyticsLibraryDetails => 'Detalls de la biblioteca';

  @override
  String get analyticsLibraryBreakdown => 'Desglossament de la biblioteca';

  @override
  String get analyticsNoLibrariesAvailable =>
      'No hi ha biblioteques disponibles.';

  @override
  String get adminServerAdministrationTitle => 'Administració del servidor';

  @override
  String get adminServerPathData => 'Dades';

  @override
  String get adminServerPathImageCache => 'Memòria cau d\'imatges';

  @override
  String get adminServerPathCache => 'Memòria cau';

  @override
  String get adminServerPathLogs => 'Registres';

  @override
  String get adminServerPathMetadata => 'Metadades';

  @override
  String get adminServerPathTranscode => 'Transcodificar';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Aquest servidor no ha retornat cap camí de servidor.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% utilitzat';
  }

  @override
  String get userActivity => 'Activitat de l\'usuari';

  @override
  String get systemEvents => 'Esdeveniments del sistema';

  @override
  String get needsAttention => 'Necessita atenció';

  @override
  String get adminDrawerSectionServer => 'Servidor';

  @override
  String get adminDrawerSectionPlayback => 'Reproducció';

  @override
  String get adminDrawerSectionDevices => 'Dispositius';

  @override
  String get adminDrawerSectionAdvanced => 'Avançat';

  @override
  String get adminDrawerSectionPlugins => 'Connectors';

  @override
  String get adminDrawerSectionLiveTv => 'TV en directe';

  @override
  String get homeVideos => 'Vídeos de la llar';

  @override
  String get mixedContent => 'Contingut mixt';

  @override
  String get homeVideosAndPhotos => 'Vídeos i fotos d\'inici';

  @override
  String get mixedMoviesAndShows => 'Pel·lícules i sèries barrejades';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'No s\'han trobat enregistraments';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'No s\'han trobat pàgines d\'imatge dins de l\'arxiu .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Ha fallat el renderitzador incrustat ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'El renderitzador EPUB ha fallat ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Falta el fitxer local per al lector: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status mentre obre les dades del llibre de $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'No hi ha cap punt final de llibre llegible disponible';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Format d\'arxiu de còmics no compatible: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'El connector d\'extracció CBR no està disponible en aquesta plataforma.';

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
      'No s\'ha pogut extreure l\'arxiu .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'L\'extracció CB7 no està disponible en aquesta plataforma.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'El connector d\'extracció CB7 no està disponible en aquesta plataforma.';

  @override
  String get closeGenrePanel => 'Tanca el tauler de gènere';

  @override
  String get loadingShuffle => 'S\'està carregant la reproducció aleatòria...';

  @override
  String get libraryShuffleLabel => 'BARREJA DE LA BIBLIOTECA';

  @override
  String get randomShuffleLabel => 'BARREJA ALEATÒRIA';

  @override
  String get genresShuffleLabel => 'BARREJA DE GÈNERES';

  @override
  String get autoHdrSwitching => 'Canvi automàtic HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Activa automàticament HDR per a la reproducció de vídeo HDR i restaura el mode de visualització en sortir.';

  @override
  String get whenFullscreen => 'Quan a pantalla completa';

  @override
  String get changeArtwork => 'Canvia la il·lustració';

  @override
  String get missing => 'Falta';

  @override
  String get transcodingLimits => 'Límits de transcodificació';

  @override
  String get clearAllArtworkButton => 'Esborrar totes les il·lustracions?';

  @override
  String get clearAllArtworkWarning =>
      'Segur que vols esborrar totes les il·lustracions descarregades?';

  @override
  String get confirmClear => 'Confirma l\'esborrat';

  @override
  String confirmClearMessage(String itemType) {
    return 'Segur que vols esborrar aquesta imatge ($itemType)?';
  }

  @override
  String get uploadButton => 'Carregar?';

  @override
  String get resolutionLabel => 'Resolució: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Mostra només les il·lustracions en l\'idioma de la interfície';

  @override
  String get confirmClearAll => 'Confirma l\'esborrat de tot';

  @override
  String get imageUploadSuccess => 'La imatge s\'ha carregat correctament!';

  @override
  String imageUploadFailed(String error) {
    return 'No s\'ha pogut carregar la imatge: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'No s\'ha pogut establir la imatge: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'No s\'ha pogut suprimir la imatge: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'No s\'han pogut esborrar totes les il·lustracions: $error';
  }

  @override
  String get yes => 'Sí';

  @override
  String get posterCategory => 'Pòster';

  @override
  String get backdropsCategory => 'Fons';

  @override
  String get bannerCategory => 'Bàner';

  @override
  String get logoCategory => 'Logotip';

  @override
  String get thumbnailCategory => 'Miniatura';

  @override
  String get artCategory => 'Art';

  @override
  String get discArtCategory => 'Art del disc';

  @override
  String get screenshotCategory => 'Captura de pantalla';

  @override
  String get boxCoverCategory => 'Portada de la caixa';

  @override
  String get boxRearCoverCategory => 'Contraportada de la caixa';

  @override
  String get menuArtCategory => 'Art del menú';

  @override
  String get confirmItemPoster => 'pòster';

  @override
  String get confirmItemBackdrop => 'fons';

  @override
  String get confirmItemBanner => 'bàner';

  @override
  String get confirmItemLogo => 'logotip';

  @override
  String get confirmItemThumbnail => 'miniatura';

  @override
  String get confirmItemArt => 'art';

  @override
  String get confirmItemDiscArt => 'art del disc';

  @override
  String get confirmItemScreenshot => 'captura de pantalla';

  @override
  String get confirmItemBoxCover => 'portada de la caixa';

  @override
  String get confirmItemBoxRearCover => 'contraportada de la caixa';

  @override
  String get confirmItemMenuArt => 'art del menú';

  @override
  String get resolutionAll => 'Totes';

  @override
  String get resolutionHigh => 'Alta (1080p+)';

  @override
  String get resolutionMedium => 'Mitjana (720p)';

  @override
  String get resolutionLow => 'Baixa (<720p)';

  @override
  String get sources => 'Fonts';

  @override
  String get audiobookChapters => 'Capítols';

  @override
  String get audiobookBookmarks => 'Marcadors';

  @override
  String get audiobookNotes => 'Notes';

  @override
  String get audiobookQueue => 'Cua';

  @override
  String get audiobookTimeline => 'Cronologia';

  @override
  String get audiobookTimelineEmpty => 'La cronologia és buida';

  @override
  String get audiobookFocusedTimeline => 'Cronologia enfocada';

  @override
  String get audiobookExportBookmarks => 'Exporta els marcadors';

  @override
  String get audiobookExportNotes => 'Exporta les notes';

  @override
  String get audiobookExportAll => 'Exporta-ho tot';

  @override
  String audiobookExportSuccess(String path) {
    return 'S\'ha exportat a $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'L\'exportació ha fallat: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Lletres';

  @override
  String get audiobookAddBookmark => 'Afegeix un marcador';

  @override
  String get audiobookAddNote => 'Afegeix una nota';

  @override
  String get audiobookEditNote => 'Edita la nota';

  @override
  String get audiobookNoteHint => 'Escriu una nota per a aquest moment';

  @override
  String get audiobookSleepTimer => 'Temporitzador de son';

  @override
  String get audiobookSleepOff => 'Desactivat';

  @override
  String get audiobookSleepEndOfChapter => 'Final del capítol';

  @override
  String get audiobookSleepCustom => 'Personalitzat';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Queden $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mins',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Velocitat de reproducció';

  @override
  String get audiobookRemainingTime => 'Restant';

  @override
  String get audiobookElapsedTime => 'Transcorregut';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Enrere ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Endavant ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Capítol anterior';

  @override
  String get audiobookNextChapter => 'Capítol següent';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Capítol $current de $total';
  }

  @override
  String get audiobookNoChapters => 'Cap capítol';

  @override
  String get audiobookNoBookmarks => 'Encara no hi ha cap marcador';

  @override
  String get audiobookNoNotes => 'Encara no hi ha cap nota';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Marcador afegit a $position';
  }

  @override
  String get audiobookSpeedReset => 'Restableix a 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Desa';

  @override
  String get audiobookCancel => 'Cancel·la';

  @override
  String get audiobookDelete => 'Suprimeix';

  @override
  String get subtitlePreferences => 'Preferències dels subtítols';

  @override
  String get subtitlePreferencesDescription =>
      'Canvia els modes de subtítols, els idiomes predeterminats, l\'aparença i les opcions de renderització.';

  @override
  String get subtitleRendering => 'Renderització dels subtítols';

  @override
  String get displayOptions => 'Opcions de visualització';

  @override
  String get releaseDateAscending => 'Data d\'estrena (Ascendent)';

  @override
  String get releaseDateDescending => 'Data d\'estrena (Descendent)';

  @override
  String get groupContributions => 'Agrupa les contribucions';

  @override
  String get groupMultipleRoles => 'Agrupa múltiples rols';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Avís d\'accés d\'escriptura a la biblioteca';

  @override
  String get libraryWriteAccessHowToFix => 'Com solucionar-ho:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Concedeix permisos d\'escriptura a l\'usuari del servei Jellyfin (p. ex., jellyfin o el PUID/PGID de Docker) per a les carpetes de la teva biblioteca multimèdia al servidor.\n\n2. O bé ves al tauler de control de Jellyfin -> Biblioteques, edita aquesta biblioteca i desactiva \'Desa les il·lustracions a les carpetes multimèdia\' per emmagatzemar-les a la base de dades interna de Jellyfin.';

  @override
  String get dismiss => 'Descarta';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'La teva biblioteca \'$libraryName\' està configurada per desar les il·lustracions directament a les carpetes multimèdia (\'Desa les il·lustracions a les carpetes multimèdia\' està activat). Tanmateix, Jellyfin ha comprovat l\'accés d\'escriptura i no té permís per escriure fitxers en aquest directori:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Sembla que Jellyfin no ha pogut actualitzar la il·lustració. La teva biblioteca està configurada per desar les il·lustracions directament a les carpetes multimèdia (\'Desa les il·lustracions a les carpetes multimèdia\' està activat). Aquest error normalment es produeix quan el procés del servidor Jellyfin no té permís per escriure fitxers als teus directoris multimèdia.';

  @override
  String get externalLists => 'Llistes externes';

  @override
  String get replay => 'Torna a reproduir';

  @override
  String get fileInformation => 'Informació del fitxer';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Mida: $size  •  Format: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Mostra totes les pistes d\'àudio ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Mostra totes les pistes de subtítols ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'S\'està comprovant la capacitat de reproducció nativa...';

  @override
  String get directPlayCapabilityLabel => 'Capacitat de reproducció nativa: ';

  @override
  String get forced => 'Forçat';

  @override
  String get transcodeContainerNotSupported =>
      'El reproductor no admet el format del contenidor.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'El còdec de vídeo no és compatible.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'El còdec d\'àudio no és compatible.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'El format dels subtítols no és compatible (cal incrustar-los al vídeo).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'El perfil d\'àudio no és compatible.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'El perfil de vídeo no és compatible.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'El nivell de vídeo no és compatible.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Aquest dispositiu no admet la resolució del vídeo.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'La profunditat de bits del vídeo no és compatible.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'La velocitat de fotogrames del vídeo no és compatible.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'La taxa de bits del fitxer supera el límit de transmissió del reproductor.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'La taxa de bits del vídeo supera el límit de transmissió.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'La taxa de bits de l\'àudio supera el límit de transmissió.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'El nombre de canals d\'àudio no és compatible.';

  @override
  String get sortAlphabetical => 'Alfabètic';

  @override
  String get sortReleaseAscending => 'Ordre d\'estrena (ascendent)';

  @override
  String get sortReleaseDescending => 'Ordre d\'estrena (Descendent)';

  @override
  String get sortCustomDragDrop => 'Personalitzat (arrossega i deixa anar)';

  @override
  String get playlistSortOptions =>
      'Opcions d\'ordenació de la llista de reproducció';

  @override
  String get resetSort => 'Restableix l\'ordenació';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Torna a veure T$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Torna a veure la llista de reproducció';

  @override
  String get noSubtitlesFound => 'No s\'han trobat subtítols.';

  @override
  String get adminControls => 'Controls d\'administració';

  @override
  String get impellerRendering => 'Motor de renderització (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller és el renderitzador de GPU modern de Flutter, per a animacions més fluides i menys interrupcions. En alguns descodificadors de TV i GPU antigues pot provocar defectes visuals o vídeo en negre; desactiva\'l si en detectes. Automàtic tria el millor valor predeterminat per al teu dispositiu. Reinicia Moon TV per aplicar-ho.';

  @override
  String get impellerAuto => 'Automàtic';

  @override
  String get impellerOn => 'Activat';

  @override
  String get impellerOff => 'Desactivat';

  @override
  String get impellerRestartTitle => 'Cal reiniciar';

  @override
  String get impellerRestartMessage =>
      'Moon TV s\'ha de reiniciar per canviar el motor de renderització. Tanca l\'aplicació ara i torna a obrir-la per aplicar-ho.';

  @override
  String get impellerCloseNow => 'Tanca l\'aplicació ara';

  @override
  String get adminRefreshLibrary => 'Actualitza la biblioteca';

  @override
  String get adminRefreshAllLibraries => 'Actualitza totes les biblioteques';

  @override
  String get adminRepoSortDateOldest => 'Data d\'addició (més antigues primer)';

  @override
  String get adminRepoSortDateNewest => 'Data d\'addició (més recents primer)';

  @override
  String get adminRepoSortNameAsc => 'Alfabètic (A a Z)';

  @override
  String get adminRepoSortNameDesc => 'Alfabètic (Z a A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'S\'està carregant l\'analítica del servidor... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Igual que l\'origen';

  @override
  String get imdbTop250Movies => 'Top 250 pel·lícules a IMDb';

  @override
  String get imdbTop250TvShows => 'Top 250 sèries a IMDb';

  @override
  String get imdbMostPopularMovies => 'Pel·lícules més populars a IMDb';

  @override
  String get imdbMostPopularTvShows => 'Sèries més populars a IMDb';

  @override
  String get imdbLowestRatedMovies => 'Pel·lícules pitjor valorades a IMDb';

  @override
  String get imdbTopEnglishMovies => 'Millors pel·lícules en anglès a IMDb';

  @override
  String get addToWatchlist => 'Afegir a la llista de seguiment';

  @override
  String get removeFromWatchlist => 'Treure de la llista de seguiment';

  @override
  String get watchlistUpdateFailed =>
      'No s\'ha pogut actualitzar la llista de seguiment';

  @override
  String get adminSearchParameters => 'Paràmetres de cerca';

  @override
  String get adminCurrentMetadata => 'Metadades actuals';

  @override
  String get adminLabelYear => 'Any';

  @override
  String get adminLabelImdbId => 'ID d\'IMDb';

  @override
  String get adminLabelTmdbMovieId => 'Id de pel·lícula de TheMovieDb';

  @override
  String get adminLabelTmdbBoxSetId => 'Id de la col·lecció de TheMovieDb';

  @override
  String get adminLabelTvdbBoxSetId => 'Id de la col·lecció de TheTVDB';

  @override
  String get adminLabelTvdbId => 'Id numèric de TheTVDB';

  @override
  String get adminLabelTvdbSlug => 'Id Slug de pel·lícula de TheTVDB';

  @override
  String get adminReplaceImages => 'Substitueix les imatges existents';

  @override
  String get adminBackToSearch => 'Tornar al formulari de cerca';

  @override
  String get grouping => 'Agrupament';

  @override
  String get groupByType => 'Grup per tipus';

  @override
  String get playlistTypes => 'Tipus de llistes de reproducció';

  @override
  String get playlistTypeVideo => 'Vídeo';

  @override
  String get playlistTypeAudio => 'Àudio (Música)';

  @override
  String get playlistTypeAudiobook => 'Audiollibre';

  @override
  String get playlistTypeBook => 'Llibre';

  @override
  String get playlistTypePhoto => 'Foto';

  @override
  String get playlistTypeMixed => 'Mesclat';

  @override
  String get videoPlaylistsSection => 'Llistes de reproducció de vídeo';

  @override
  String get audioPlaylistsSection => 'Llistes de reproducció de música';

  @override
  String get audiobookPlaylistsSection =>
      'Llistes de reproducció d\'audiollibres';

  @override
  String get bookPlaylistsSection => 'Llistes de reproducció de llibres';

  @override
  String get photoPlaylistsSection => 'Llistes de reproducció de fotos';

  @override
  String get mixedPlaylistsSection => 'Llistes de reproducció mixtes';

  @override
  String get playbackTimeDisplay => 'Temps a la barra de progrés';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Tria quines etiquetes de temps apareixen al voltant de la barra de progrés de reproducció.';

  @override
  String get playbackTimeTotal => 'Duració total';

  @override
  String get playbackTimeRemaining => 'Temps restant';

  @override
  String get playbackTimeEndsAt => 'Acaba a';

  @override
  String get playbackTimeElapsed => 'Temps transcorregut';

  @override
  String get playbackTimeVideoSection => 'Reproductor de vídeo';

  @override
  String get playbackTimeMusicSection => 'Reproductor de música';

  @override
  String get playbackTimeSlotDescription =>
      'Tria què es mostra aquí, o amaga-ho.';

  @override
  String get playbackTimeAboveBarLeft => 'Sobre la barra, a l\'esquerra';

  @override
  String get playbackTimeAboveBarCenter => 'Sobre la barra, al centre';

  @override
  String get playbackTimeAboveBarRight => 'Sobre la barra, a la dreta';

  @override
  String get playbackTimeBelowBarLeft => 'Sota la barra, a l\'esquerra';

  @override
  String get playbackTimeBelowBarCenter => 'Sota la barra, al centre';

  @override
  String get playbackTimeBelowBarRight => 'A sota de la barra, a la dreta';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Tria què es mostra al costat dret de la barra de progrés de la música.';

  @override
  String get groupByTitle => 'Agrupar per';

  @override
  String get groupByDecade => 'Dècada (Any)';

  @override
  String get groupByParentalRating => 'Qualificació parental';

  @override
  String get groupByStudio => 'Estudi';

  @override
  String get showAlphabeticalFilters => 'Mostra l\'alfabet';

  @override
  String get personalRatingStyle => 'Estil de puntuació personal';

  @override
  String get personalRatingThumbs => 'M\'agrada / no m\'agrada';

  @override
  String get personalRatingStars => '5 estrelles';

  @override
  String get personalRatingNumeric => 'Puntuació numèrica d\'1 a 10';

  @override
  String get rate => 'Puntuar';

  @override
  String get like => 'M\'agrada';

  @override
  String get dislike => 'No m\'agrada';

  @override
  String get personalRatingClear => 'Suprimir la puntuació';

  @override
  String get personalRatingRated => 'Puntuat';

  @override
  String get personalRatingMine => 'La meva valoració';

  @override
  String get personalRatingSaveFailed => 'No s\'ha pogut desar la valoració';

  @override
  String get increase => 'Incrementar';

  @override
  String get decrease => 'Disminuir';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'En progrés';

  @override
  String get filterUnreleased => 'No publicat';

  @override
  String get filterTrailers => 'Tràilers';

  @override
  String get filterExtras => 'Extres';

  @override
  String get filterThemeSongs => 'Cançons temàtiques';

  @override
  String get filterThemeVideos => 'Vídeos temàtics';

  @override
  String get source => 'Font';

  @override
  String get years => 'Anys';

  @override
  String get audioLanguage => 'Idioma de l\'àudio';

  @override
  String get subtitleLanguage => 'Idioma dels subtítols';

  @override
  String get clearFilters => 'Netejar filtres';

  @override
  String get seerrShortcutsRow => 'Navega';

  @override
  String get seerrReleased => 'Publicat';

  @override
  String get seerrMinRating => 'Puntuació mínima';

  @override
  String get seerrMinVotes => 'Vots mínims';

  @override
  String get seerrOriginalLanguage => 'Idioma Original';

  @override
  String get seerrRuntime => 'Duració';

  @override
  String get subtitleHdrSeparate => 'Estil HDR separat';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'El blanc és molt més brillant en HDR que en SDR, així que un estil més apagat aquí evita l\'enlluernament';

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
  String get scrollSensitivity => 'Sensibilitat del desplaçament';

  @override
  String get scrollSensitivitySubtitle =>
      'Quant es desplaça un clic de la roda del ratolí';

  @override
  String get mediaDetailsAndSpoilers => 'Detalls dels mitjans i spoilers';

  @override
  String get openTrailersExternally => 'Obre els tràilers en aplicació externa';

  @override
  String get openTrailersExternallySubtitle =>
      'Els tràilers s\'obren a l\'aplicació de YouTube o al navegador en lloc del reproductor integrat';

  @override
  String get hideDetailsMediaDescription =>
      'Amagar la descripció dels mitjans a la pàgina de detalls';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Amaga el text descriptiu de la pel·lícula o de l\'episodi.';

  @override
  String get detailUseSeriesThumbnails =>
      'Utilitzar miniatures de la sèrie a la pàgina de detalls';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Substitueix totes les miniatures a la pàgina de detalls clàssica per la miniatura de la sèrie';

  @override
  String get hideHomeMediaDescription =>
      'Amagar la descripció dels mitjans a la pantalla d\'inici';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Amaga el text descriptiu de la pel·lícula o de l\'episodi.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Continuar mirant i A continuació';

  @override
  String get setupSkip => 'Omet la configuració';

  @override
  String get setupNavbarQuestion => 'On hauria d\'anar la navegació?';

  @override
  String get setupMediaBarQuestion =>
      'Quin aspecte hauria de tenir la part superior de la pantalla d\'inici?';

  @override
  String get setupHomeRowsQuestion =>
      'Quin aspecte vols per a les teves files?';

  @override
  String get setupDetailQuestion =>
      'Com hauria de ser l\'aspecte d\'una pel·lícula o d\'una sèrie quan la obres?';

  @override
  String get setupTourQuestion =>
      'Ja està tot a punt. Aquí tens què més hi ha.';

  @override
  String get setupStyleClassic => 'Clàsic';

  @override
  String get setupStyleModern => 'Modern';

  @override
  String get setupRowsClassicHint =>
      'Compacte. Més files a la pantalla alhora.';

  @override
  String get setupRowsModernHint => 'Targetes més grans amb títols a sota.';

  @override
  String get setupDetailClassicHint => 'Tot està centrat en una sola columna.';

  @override
  String get setupDetailModernHint =>
      'Cinemàtic, amb pestanyes per al repartiment i els extres.';

  @override
  String get setupPickALook => 'Tria un aspecte';

  @override
  String get setupTourMoreHeader => 'Hi ha més esperant a Configuració';

  @override
  String get setupTourBulletRequests => 'Sol·licituds de pel·lícules i sèries';

  @override
  String get setupTourBulletSyncPlay => 'Grups de visualització de SyncPlay';

  @override
  String get setupTourBulletThemes => 'Temes personalitzats';

  @override
  String get setupTourBulletDownloads => 'Descàrregues offline';

  @override
  String get setupTourBulletMore => 'I molt més';

  @override
  String get runSetupAgain => 'Iniciar la configuració de nou';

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
  String get serverMessages => 'Missatges';

  @override
  String get serverMessagesEmpty =>
      'Encara no hi ha missatges del teu servidor';

  @override
  String get serverMessagesMarkAllRead => 'Marca-ho tot com a llegit';

  @override
  String get serverMessagesShowButton => 'Botó de mostrar missatges';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Afegeix un botó al menú per als missatges enviats per l\'administrador del teu servidor';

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
